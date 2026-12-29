#pragma once

#include "helpers/subghz_types.h"
#include "helpers/subghz_gen_info.h"
#include <lib/subghz/types.h>
#include "subghz.h"
#include "views/receiver.h"
#include "views/transmitter.h"
#include "views/subghz_frequency_analyzer.h"
#include "views/subghz_read_raw.h"

#include <gui/gui.h>
#include <assets_icons.h>
#include <dialogs/dialogs.h>
#include <gui/scene_manager.h>
#include <notification/notification_messages.h>
#include <gui/view_dispatcher.h>
#include <gui/modules/submenu.h>
#include <gui/modules/popup.h>
#include <gui/modules/text_input.h>
#include <gui/modules/byte_input.h>
#include <gui/modules/widget.h>

#include <subghz/scenes/subghz_scene.h>
#include <lib/subghz/subghz_worker.h>
#include <lib/subghz/subghz_file_encoder_worker.h>
#include <lib/subghz/subghz_setting.h>
#include <lib/subghz/receiver.h>
#include <lib/subghz/transmitter.h>

#include "subghz_history.h"
#include "subghz_last_settings.h"

#include <gui/modules/variable_item_list.h>
#include <lib/toolbox/path.h>

#include "rpc/rpc_app.h"

#include <power/power_service/power.h>

#include "helpers/subghz_threshold_rssi.h"

#include "helpers/subghz_txrx.h"
#include "helpers/subghz_gps.h"

#define SUBGHZ_MAX_LEN_NAME    64
#define SUBGHZ_EXT_PRESET_NAME true
#define SUBGHZ_MEASURE_LOADING false

struct SubGhz {
    Gui* gui;
    NotificationApp* notifications;

    SubGhzTxRx* txrx;

    SceneManager* scene_manager;
    ViewDispatcher* view_dispatcher;

    Submenu* submenu;
    Popup* popup;
    TextInput* text_input;
    ByteInput* byte_input;
    Widget* widget;
    DialogsApp* dialogs;
    FuriString* file_path;
    FuriString* file_path_tmp;
    char file_name_tmp[SUBGHZ_MAX_LEN_NAME];
    SubGhzNotificationState state_notifications;

    SubGhzViewReceiver* subghz_receiver;
    SubGhzViewTransmitter* subghz_transmitter;
    VariableItemList* variable_item_list;

    SubGhzFrequencyAnalyzer* subghz_frequency_analyzer;
    SubGhzReadRAW* subghz_read_raw;
    bool raw_send_only;

    bool save_datetime_set;
    DateTime save_datetime;

    SubGhzLastSettings* last_settings;

    SubGhzProtocolFlag filter;
    SubGhzProtocolFilter ignore_filter;
    bool remove_duplicates;
    FuriString* error_str;
    SubGhzLock lock;

    GenInfo* gen_info;

    SubGhzFileEncoderWorker* decode_raw_file_worker_encoder;
    FuriEventLoopTimer* decode_raw_timer;
    int32_t decode_raw_skipped_ms;
    uint32_t decode_raw_next_tick;

    SubGhzThresholdRssi* threshold_rssi;
    SubGhzRxKeyState rx_key_state;
    SubGhzHistory* history;
    SubGhzGPS* gps;
    SubGhzRepeaterState repeater;
    bool repeater_bin_raw_was_off;

    uint16_t idx_menu_chosen;
    SubGhzLoadTypeFile load_type_file;

    bool fav_timeout;
    FuriTimer* timer;

    uint8_t tx_power;
    void* rpc_ctx;
};

void subghz_blink_start(SubGhz* subghz);
void subghz_blink_stop(SubGhz* subghz);

bool subghz_tx_start(SubGhz* subghz, FlipperFormat* flipper_format);
void subghz_dialog_message_freq_error(SubGhz* subghz, SubGhzTx can_tx);

bool subghz_key_load(SubGhz* subghz, const char* file_path, bool show_dialog);
bool subghz_get_next_name_file(SubGhz* subghz, uint8_t max_len);
bool subghz_save_protocol_to_file(
    SubGhz* subghz,
    FlipperFormat* flipper_format,
    const char* dev_file_name);
void subghz_save_to_file(void* context);
bool subghz_load_protocol_from_file(SubGhz* subghz);
bool subghz_rename_file(SubGhz* subghz);
bool subghz_file_available(SubGhz* subghz);
bool subghz_delete_file(SubGhz* subghz);
void subghz_file_name_clear(SubGhz* subghz);
bool subghz_path_is_file(FuriString* path);
SubGhzLoadTypeFile subghz_get_load_type_file(SubGhz* subghz);

void subghz_lock(SubGhz* subghz);
void subghz_unlock(SubGhz* subghz);
bool subghz_is_locked(SubGhz* subghz);

void subghz_rx_key_state_set(SubGhz* subghz, SubGhzRxKeyState state);
SubGhzRxKeyState subghz_rx_key_state_get(SubGhz* subghz);

// Shared by the receiver and Decode RAW scenes
void subghz_scene_receiver_callback(SubGhzCustomEvent event, void* context);
void subghz_scene_receiver_add_item_to_menu(
    SubGhz* subghz,
    FuriString* item_name,
    FuriString* item_time,
    uint16_t idx);
SubGhzRadioPreset subghz_scene_receiver_get_preset(SubGhz* subghz);
uint16_t subghz_scene_receiver_delete_old_signals(SubGhz* subghz, uint16_t idx);
uint16_t subghz_scene_receiver_remove_duplicates(
    SubGhz* subghz,
    SubGhzProtocolDecoderBase* decoder_base,
    uint16_t idx);

extern const NotificationSequence subghz_sequence_rx;
extern const NotificationSequence subghz_sequence_rx_locked;

// Adds a setting that shows texts[index]
VariableItem* subghz_setting_item_add(
    SubGhz* subghz,
    const char* label,
    uint8_t values_count,
    VariableItemChangeCallback change_callback,
    uint8_t index,
    const char* const* texts);

// Shows the text for the chosen value and returns its index
uint8_t subghz_setting_item_changed(VariableItem* item, const char* const* texts);
