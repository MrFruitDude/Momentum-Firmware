#include "../subghz_i.h"

#define TAG "SubGhzDecodeRaw"

#define SAMPLES_TO_READ_PER_TICK 400
#define DECODE_RAW_TICK_MS       100

// Pause after a block of samples, for the file worker, the display and the keys
#define DECODE_RAW_PAUSE_MS 15
// The next block starts when no other thread has been working for this time. Longer than a slow
// SD card needs for one sector, otherwise the file worker seems to be done while it waits.
#define DECODE_RAW_IDLE_MS  5
#define DECODE_RAW_IDLE_US  50

static void subghz_scene_receiver_update_statusbar(void* context) {
    SubGhz* subghz = context;
    FuriString* history_stat_str = furi_string_alloc();
    bool show_sats = subghz->gps && furi_hal_rtc_get_timestamp() % 2;
    if(!subghz_history_get_text_space_left(
           subghz->history,
           history_stat_str,
           subghz->last_settings->delete_old_signals,
           show_sats,
           show_sats ? subghz->gps->satellites : 0)) {
        FuriString* frequency_str = furi_string_alloc();
        FuriString* modulation_str = furi_string_alloc();

        subghz_txrx_get_frequency_and_modulation(
            subghz->txrx, frequency_str, modulation_str, false);

        subghz_view_receiver_add_data_statusbar(
            subghz->subghz_receiver,
            furi_string_get_cstr(frequency_str),
            furi_string_get_cstr(modulation_str),
            furi_string_get_cstr(history_stat_str),
            subghz_txrx_hopper_get_state(subghz->txrx) != SubGhzHopperStateOFF,
            READ_BIT(subghz->filter, SubGhzProtocolFlag_BinRAW) > 0,
            show_sats,
            subghz->repeater);

        furi_string_free(frequency_str);
        furi_string_free(modulation_str);
    } else {
        subghz_view_receiver_add_data_statusbar(
            subghz->subghz_receiver,
            furi_string_get_cstr(history_stat_str),
            "",
            "",
            subghz_txrx_hopper_get_state(subghz->txrx) != SubGhzHopperStateOFF,
            READ_BIT(subghz->filter, SubGhzProtocolFlag_BinRAW) > 0,
            show_sats,
            subghz->repeater);
    }
    furi_string_free(history_stat_str);
}

static void subghz_scene_add_to_history_callback(
    SubGhzReceiver* receiver,
    SubGhzProtocolDecoderBase* decoder_base,
    void* context) {
    furi_assert(context);
    SubGhz* subghz = context;
    FuriString* item_name = furi_string_alloc();
    FuriString* item_time = furi_string_alloc();
    uint16_t idx = subghz_history_get_item(subghz->history);
    SubGhzRadioPreset preset = subghz_scene_receiver_get_preset(subghz);

    if(subghz->last_settings->delete_old_signals && subghz_history_full(subghz->history)) {
        idx = subghz_scene_receiver_delete_old_signals(subghz, idx);
        subghz_scene_receiver_update_statusbar(subghz);
        subghz->idx_menu_chosen = subghz_view_receiver_get_idx_menu(subghz->subghz_receiver);
    }

    if(subghz_history_add_to_history(
           subghz->history, decoder_base, &preset, subghz->decode_raw_skipped_ms)) {
        subghz->state_notifications = SubGhzNotificationStateRxDone;

        if(subghz->remove_duplicates) {
            idx = subghz_scene_receiver_remove_duplicates(subghz, decoder_base, idx);
        }

        subghz_scene_receiver_add_item_to_menu(subghz, item_name, item_time, idx);
        subghz_scene_receiver_update_statusbar(subghz);
    }
    subghz_receiver_reset(receiver);
    furi_string_free(item_name);
    furi_string_free(item_time);
}

bool subghz_scene_decode_raw_start(SubGhz* subghz) {
    FuriString* file_name = furi_string_alloc();
    bool success = false;
    do {
        if(!flipper_format_rewind(subghz_txrx_get_fff_data(subghz->txrx))) {
            FURI_LOG_E(TAG, "Rewind error");
            break;
        }

        if(!flipper_format_read_string(
               subghz_txrx_get_fff_data(subghz->txrx), "File_name", file_name)) {
            FURI_LOG_E(TAG, "Missing File_name");
            break;
        }

        success = true;
    } while(false);

    if(success) {
        //FURI_LOG_I(TAG, "Listening at \033[0;33m%s\033[0m.", furi_string_get_cstr(file_name));

        subghz->decode_raw_file_worker_encoder = subghz_file_encoder_worker_alloc();
        if(subghz_file_encoder_worker_start(
               subghz->decode_raw_file_worker_encoder,
               furi_string_get_cstr(file_name),
               subghz_txrx_radio_device_get_name(subghz->txrx))) {
            //the worker needs a file in order to open and read part of the file
            furi_delay_ms(100);
        } else {
            success = false;
        }

        if(!success) {
            subghz_file_encoder_worker_free(subghz->decode_raw_file_worker_encoder);
        }
    }

    furi_string_free(file_name);
    return success;
}

bool subghz_scene_decode_raw_next(SubGhz* subghz) {
    LevelDuration level_duration;
    SubGhzReceiver* receiver = subghz_txrx_get_receiver(subghz->txrx);
    for(uint32_t read = SAMPLES_TO_READ_PER_TICK; read > 0; --read) {
        level_duration =
            subghz_file_encoder_worker_get_level_duration(subghz->decode_raw_file_worker_encoder);
        if(!level_duration_is_reset(level_duration)) {
            if(level_duration_is_wait(level_duration)) {
                FURI_LOG_W(TAG, "LD tells wait!");
                return true;
            }
            bool level = level_duration_get_level(level_duration);
            uint32_t duration = level_duration_get_duration(level_duration);
            if(duration > 1000000) {
                FURI_LOG_E(TAG, "LD came with overflow: %ld", duration);
                return true;
            }
            subghz_receiver_decode(receiver, level, duration);
        } else {
            scene_manager_set_scene_state(
                subghz->scene_manager, SubGhzSceneDecodeRAW, SubGhzDecodeRawStateLoaded);
            subghz->state_notifications = SubGhzNotificationStateIDLE;

            subghz_view_receiver_add_data_progress(subghz->subghz_receiver, "Done!");
            return false; // No more samples available
        }
    }

    // Update progress info
    FuriString* progress_str = furi_string_alloc();
    subghz_file_encoder_worker_get_text_progress(
        subghz->decode_raw_file_worker_encoder, progress_str);

    subghz_view_receiver_add_data_progress(
        subghz->subghz_receiver, furi_string_get_cstr(progress_str));

    furi_string_free(progress_str);

    return true; // More samples available
}

static bool subghz_scene_decode_raw_is_key_down(void) {
    for(size_t i = 0; i < input_pins_count; i++) {
        if(furi_hal_gpio_read(input_pins[i].gpio) != input_pins[i].inverted) return true;
    }
    return false;
}

// True if no other thread is working, for example the file worker or the display
static bool subghz_scene_decode_raw_is_idle(void) {
    for(size_t i = 0; i < DECODE_RAW_IDLE_MS; i++) {
        furi_delay_tick(1);
        // Let the others run, this only takes time if one of them has work to do
        const FuriHalCortexTimer timer = furi_hal_cortex_timer_get(DECODE_RAW_IDLE_US);
        furi_thread_yield();
        furi_thread_yield();
        furi_thread_yield();
        furi_thread_yield();
        if(furi_hal_cortex_timer_is_expired(timer)) return false;
    }
    return true;
}

static void subghz_scene_decode_raw_timer_callback(void* context) {
    SubGhz* subghz = context;
    uint32_t time = furi_get_tick();
    int32_t wait = subghz->decode_raw_next_tick - time;

    if(wait >= DECODE_RAW_IDLE_MS) {
        if(subghz_scene_decode_raw_is_key_down()) {
            // Keys go first, as long as this is not slower than waiting for every tick
            if(subghz->decode_raw_skipped_ms >= DECODE_RAW_IDLE_MS) {
                subghz->decode_raw_next_tick += DECODE_RAW_IDLE_MS;
                subghz->decode_raw_skipped_ms -= DECODE_RAW_IDLE_MS;
            }
        } else if(subghz_scene_decode_raw_is_idle()) {
            // Nothing else is going on, so the next block can start before its tick. Merging of
            // repeated signals and the shown time depend on the clock, so the history gets the
            // time that waiting would have taken.
            time = furi_get_tick();
            subghz->decode_raw_skipped_ms += subghz->decode_raw_next_tick - time;
            subghz->decode_raw_next_tick = time;
            wait = 0;
        }
    }

    int32_t pause = DECODE_RAW_IDLE_MS;
    if(wait <= 0) {
        subghz->decode_raw_next_tick += DECODE_RAW_TICK_MS;
        if(!subghz_scene_decode_raw_next(subghz)) return;
        pause = subghz->decode_raw_next_tick - furi_get_tick();
        pause = CLAMP(pause, DECODE_RAW_PAUSE_MS, 1);
    }
    furi_event_loop_timer_start(subghz->decode_raw_timer, pause);
}

void subghz_scene_decode_raw_on_enter(void* context) {
    SubGhz* subghz = context;

    FuriString* item_name = furi_string_alloc();
    FuriString* item_time = furi_string_alloc();

    subghz_view_receiver_set_mode(subghz->subghz_receiver, SubGhzViewReceiverModeFile);
    subghz_view_receiver_set_callback(
        subghz->subghz_receiver, subghz_scene_receiver_callback, subghz);

    subghz_txrx_set_rx_callback(subghz->txrx, subghz_scene_add_to_history_callback, subghz);

    subghz_txrx_receiver_set_filter(subghz->txrx, SubGhzProtocolFlag_Decodable);

    if(scene_manager_get_scene_state(subghz->scene_manager, SubGhzSceneDecodeRAW) ==
       SubGhzDecodeRawStateStart) {
        //Decode RAW to history
        subghz_history_reset(subghz->history);
        if(subghz_scene_decode_raw_start(subghz)) {
            scene_manager_set_scene_state(
                subghz->scene_manager, SubGhzSceneDecodeRAW, SubGhzDecodeRawStateLoading);
            subghz->state_notifications = SubGhzNotificationStateRx;
            subghz->decode_raw_next_tick = furi_get_tick() + DECODE_RAW_TICK_MS;
            subghz->decode_raw_skipped_ms = 0;
        }
    } else {
        //Load history to receiver
        subghz_view_receiver_exit(subghz->subghz_receiver);
        for(uint16_t i = 0; i < subghz_history_get_item(subghz->history); i++) {
            subghz_scene_receiver_add_item_to_menu(subghz, item_name, item_time, i);
        }
        subghz_view_receiver_set_idx_menu(subghz->subghz_receiver, subghz->idx_menu_chosen);

        // Ticks that passed in the other scene
        while((int32_t)(subghz->decode_raw_next_tick - furi_get_tick()) < 0) {
            subghz->decode_raw_next_tick += DECODE_RAW_TICK_MS;
        }
    }

    furi_string_free(item_name);
    furi_string_free(item_time);

    subghz->decode_raw_timer = furi_event_loop_timer_alloc(
        view_dispatcher_get_event_loop(subghz->view_dispatcher),
        subghz_scene_decode_raw_timer_callback,
        FuriEventLoopTimerTypeOnce,
        subghz);
    if(scene_manager_get_scene_state(subghz->scene_manager, SubGhzSceneDecodeRAW) ==
       SubGhzDecodeRawStateLoading) {
        furi_event_loop_timer_start(subghz->decode_raw_timer, DECODE_RAW_PAUSE_MS);
    }

    subghz_scene_receiver_update_statusbar(subghz);

    view_dispatcher_switch_to_view(subghz->view_dispatcher, SubGhzViewIdReceiver);
}

bool subghz_scene_decode_raw_on_event(void* context, SceneManagerEvent event) {
    SubGhz* subghz = context;
    bool consumed = false;
    if(event.type == SceneManagerEventTypeCustom) {
        switch(event.event) {
        case SubGhzCustomEventViewReceiverBack:
            scene_manager_set_scene_state(
                subghz->scene_manager, SubGhzSceneDecodeRAW, SubGhzDecodeRawStateStart);
            subghz->idx_menu_chosen = 0;

            subghz_txrx_set_rx_callback(subghz->txrx, NULL, subghz);

            if(subghz_file_encoder_worker_is_running(subghz->decode_raw_file_worker_encoder)) {
                subghz_file_encoder_worker_stop(subghz->decode_raw_file_worker_encoder);
            }
            subghz_file_encoder_worker_free(subghz->decode_raw_file_worker_encoder);

            subghz->state_notifications = SubGhzNotificationStateIDLE;
            scene_manager_set_scene_state(
                subghz->scene_manager, SubGhzSceneReadRAW, SubGhzCustomEventManagerNoSet);
            scene_manager_search_and_switch_to_previous_scene(
                subghz->scene_manager, SubGhzSceneMoreRAW);
            consumed = true;
            break;
        case SubGhzCustomEventViewReceiverOK:
            subghz->idx_menu_chosen = subghz_view_receiver_get_idx_menu(subghz->subghz_receiver);
            subghz->state_notifications = SubGhzNotificationStateIDLE;
            scene_manager_next_scene(subghz->scene_manager, SubGhzSceneReceiverInfo);
            consumed = true;
            break;
        case SubGhzCustomEventViewReceiverConfig:
            FURI_LOG_W(TAG, "No config options");
            consumed = true;
            break;
        case SubGhzCustomEventViewReceiverOffDisplay:
            notification_message(subghz->notifications, &sequence_display_backlight_off);
            consumed = true;
            break;
        default:
            break;
        }
    } else if(event.type == SceneManagerEventTypeTick) {
        switch(subghz->state_notifications) {
        case SubGhzNotificationStateRx:
            notification_message(subghz->notifications, &sequence_blink_cyan_10);
            break;
        case SubGhzNotificationStateRxDone:
            notification_message(subghz->notifications, &subghz_sequence_rx);
            subghz->state_notifications = SubGhzNotificationStateRx;
            break;
        default:
            break;
        }
    }
    return consumed;
}

void subghz_scene_decode_raw_on_exit(void* context) {
    SubGhz* subghz = context;
    furi_event_loop_timer_free(subghz->decode_raw_timer);
}
