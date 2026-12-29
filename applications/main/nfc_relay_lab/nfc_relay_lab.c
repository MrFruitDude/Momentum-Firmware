/*
 * NFC Relay Lab — Flipper Zero (Momentum) lab FAP
 *
 * Minimal ISO14443-4A listener that reports received APDU blocks to a phone
 * over the Flipper BLE serial profile and sends back the phone's response.
 *
 * Wire format over BLE serial (ASCII lines, '\n' terminated):
 *   Flipper -> phone:  "E <hex>\n"  (block received from the reader)
 *   phone -> Flipper:  "R <hex>\n"  (response bytes to send back)
 *   phone -> Flipper:  "PING\n"     -> "PONG\n"
 *
 * For lab / interoperability testing with your own cards and equipment only.
 */

#include <furi.h>
#include <furi_hal.h>
#include <furi_hal_bt.h>
#include <bt/bt_service/bt.h>
#include <gui/gui.h>
#include <input/input.h>
#include <notification/notification_messages.h>

#include <lib/nfc/nfc.h>
#include <nfc/nfc_listener.h>
#include <lib/nfc/protocols/iso14443_4a/iso14443_4a.h>
#include <lib/nfc/protocols/iso14443_4a/iso14443_4a_listener.h>

#include "helpers/ble_serial.h"

#define TAG                "NfcRelayLab"
#define BLE_RX_BUF_SIZE    1024
#define APDU_MAX           256
#define RESPONSE_TIMEOUT   4500

typedef struct {
    uint16_t len;
    uint8_t data[APDU_MAX];
} RelayResponse;

typedef struct {
    Gui* gui;
    ViewPort* view_port;
    FuriMessageQueue* input_queue;
    FuriMessageQueue* response_queue;
    FuriMutex* mutex;

    Bt* bt;
    FuriHalBleProfileBase* ble_profile;

    Nfc* nfc;
    NfcListener* listener;
    Iso14443_4aData* card_data;

    char ble_line[BLE_RX_BUF_SIZE];
    size_t ble_line_len;

    char status_line[40];
    char rx_line[80];
    char tx_line[80];
} App;

static int hex_nibble(char c) {
    if(c >= '0' && c <= '9') return c - '0';
    if(c >= 'a' && c <= 'f') return c - 'a' + 10;
    if(c >= 'A' && c <= 'F') return c - 'A' + 10;
    return -1;
}

static void bytes_to_hex(const uint8_t* data, size_t len, char* out, size_t out_size, size_t max_bytes) {
    if(len > max_bytes) len = max_bytes;
    size_t pos = 0;
    for(size_t i = 0; i < len && pos + 3 < out_size; i++) {
        static const char hex[] = "0123456789abcdef";
        out[pos++] = hex[data[i] >> 4];
        out[pos++] = hex[data[i] & 0x0F];
    }
    out[pos] = '\0';
}

/* Parse hex after an optional 'R'/'r' prefix and whitespace. Returns byte count or -1. */
static int parse_hex_response(const char* line, uint8_t* out, size_t out_size) {
    while(*line == ' ' || *line == '\t') line++;
    if(*line == 'R' || *line == 'r') line++;
    while(*line == ' ' || *line == '\t') line++;

    size_t nibbles = 0;
    uint8_t cur = 0;
    size_t count = 0;
    for(; *line && *line != '\r' && *line != '\n'; line++) {
        if(*line == ' ' || *line == '\t') continue;
        int n = hex_nibble(*line);
        if(n < 0) return -1;
        cur = (uint8_t)((cur << 4) | n);
        nibbles++;
        if(nibbles == 2) {
            if(count >= out_size) return -1;
            out[count++] = cur;
            cur = 0;
            nibbles = 0;
        }
    }
    return (nibbles == 0) ? (int)count : -1;
}

static void ble_send_text(App* app, const char* text) {
    if(!app->ble_profile) return;
    size_t len = strlen(text);
    size_t off = 0;
    while(off < len) {
        uint16_t chunk = (uint16_t)MIN((size_t)200, len - off);
        nfc_relay_ble_profile_serial_tx(app->ble_profile, (uint8_t*)(text + off), chunk);
        off += chunk;
        furi_delay_ms(2);
    }
}

static uint16_t bt_serial_callback(SerialServiceEvent event, void* ctx) {
    App* app = ctx;
    if(event.event != SerialServiceEventTypeDataReceived) return 0;

    for(uint16_t i = 0; i < event.data.size; i++) {
        char c = (char)event.data.buffer[i];
        if(c == '\n') {
            app->ble_line[app->ble_line_len] = '\0';
            const char* line = app->ble_line;
            if(strncmp(line, "PING", 4) == 0) {
                ble_send_text(app, "PONG\n");
            } else {
                RelayResponse resp = {0};
                int n = parse_hex_response(line, resp.data, sizeof(resp.data));
                if(n >= 0) {
                    resp.len = (uint16_t)n;
                    furi_message_queue_put(app->response_queue, &resp, 0);
                    FURI_LOG_D(TAG, "BLE response queued (%d bytes)", n);
                }
            }
            app->ble_line_len = 0;
        } else if(c != '\r') {
            if(app->ble_line_len + 1 < sizeof(app->ble_line)) {
                app->ble_line[app->ble_line_len++] = c;
            } else {
                app->ble_line_len = 0;
            }
        }
    }
    return 0;
}

static NfcCommand nfc_listener_callback(NfcGenericEvent event, void* ctx) {
    App* app = ctx;
    if(event.protocol != NfcProtocolIso14443_4a || !event.event_data) {
        return NfcCommandContinue;
    }

    Iso14443_4aListenerEvent* ev = event.event_data;
    Iso14443_4aListener* listener = event.instance;

    if(ev->type == Iso14443_4aListenerEventTypeReceivedData) {
        BitBuffer* rx = ev->data->buffer;
        size_t len = bit_buffer_get_size_bytes(rx);
        const uint8_t* data = bit_buffer_get_data(rx);

        char hex[2 * APDU_MAX + 8];
        bytes_to_hex(data, len, hex, sizeof(hex), APDU_MAX);

        if(furi_mutex_acquire(app->mutex, 50) == FuriStatusOk) {
            snprintf(app->rx_line, sizeof(app->rx_line), "RX %.72s", hex);
            furi_mutex_release(app->mutex);
        }
        view_port_update(app->view_port);

        /* Drop stale responses before sending the event. */
        furi_message_queue_reset(app->response_queue);

        char line[2 * APDU_MAX + 16];
        snprintf(line, sizeof(line), "E %s\n", hex);
        ble_send_text(app, line);

        /* Wait for the phone's response. */
        RelayResponse resp = {0};
        bool got = false;
        if(furi_message_queue_get(
               app->response_queue, &resp, furi_ms_to_ticks(RESPONSE_TIMEOUT)) == FuriStatusOk) {
            got = true;
        } else {
            /* Fallback status: no phone response. */
            resp.data[0] = 0x6F;
            resp.data[1] = 0x00;
            resp.len = 2;
        }
        (void)got;

        char txhex[2 * APDU_MAX + 8];
        bytes_to_hex(resp.data, resp.len, txhex, sizeof(txhex), APDU_MAX);
        if(furi_mutex_acquire(app->mutex, 50) == FuriStatusOk) {
            snprintf(app->tx_line, sizeof(app->tx_line), "TX %.72s", txhex);
            furi_mutex_release(app->mutex);
        }
        view_port_update(app->view_port);

        BitBuffer* tx = bit_buffer_alloc(APDU_MAX + 16);
        bit_buffer_reset(tx);
        bit_buffer_append_bytes(tx, resp.data, resp.len);
        iso14443_4a_listener_send_block(listener, tx);
        bit_buffer_free(tx);
    } else if(ev->type == Iso14443_4aListenerEventTypeHalted ||
              ev->type == Iso14443_4aListenerEventTypeFieldOff) {
        if(furi_mutex_acquire(app->mutex, 50) == FuriStatusOk) {
            snprintf(app->rx_line, sizeof(app->rx_line), "%s", "RX --");
            snprintf(app->tx_line, sizeof(app->tx_line), "%s", "TX --");
            furi_mutex_release(app->mutex);
        }
        view_port_update(app->view_port);
    }
    return NfcCommandContinue;
}

static void render_callback(Canvas* canvas, void* ctx) {
    App* app = ctx;
    canvas_clear(canvas);
    canvas_set_font(canvas, FontPrimary);
    canvas_draw_str(canvas, 2, 10, "NFC Relay Lab");
    canvas_set_font(canvas, FontSecondary);
    canvas_draw_str(canvas, 2, 22, app->status_line);

    if(furi_mutex_acquire(app->mutex, 50) == FuriStatusOk) {
        char rx[36], tx[36];
        snprintf(rx, sizeof(rx), "%.35s", app->rx_line);
        snprintf(tx, sizeof(tx), "%.35s", app->tx_line);
        furi_mutex_release(app->mutex);
        canvas_draw_str(canvas, 2, 36, rx);
        canvas_draw_str(canvas, 2, 48, tx);
    }
    canvas_draw_str(canvas, 2, 62, "Back = exit");
}

static void input_callback(InputEvent* event, void* ctx) {
    App* app = ctx;
    furi_message_queue_put(app->input_queue, event, FuriWaitForever);
}

static void app_setup_nfc(App* app) {
    app->nfc = nfc_alloc();

    app->card_data = iso14443_4a_alloc();
    iso14443_4a_reset(app->card_data);

    static const uint8_t uid[7] = {0x04, 0x11, 0x22, 0x33, 0x44, 0x55, 0x66};
    iso14443_3a_set_uid(app->card_data->iso14443_3a_data, uid, sizeof(uid));
    static const uint8_t atqa[2] = {0x44, 0x03};
    iso14443_3a_set_atqa(app->card_data->iso14443_3a_data, atqa);
    iso14443_3a_set_sak(app->card_data->iso14443_3a_data, 0x20);

    /* ATS: TL=6, T0=0x78 (FSCI=8 => FSC 256, TA1/TB1/TC1 present), TA1, TB1, TC1, T1.
     * TA1=0x00: 106 kbit/s only (the BLE relay is far slower than the RF link).
     * TB1=0xE1: FWI=14 => FWT ~4.95 s so the reader waits for the BLE/CoreNFC round trip.
     * TC1=0x02: CID supported. */
    app->card_data->ats_data.tl = 6;
    app->card_data->ats_data.t0 = 0x78;
    app->card_data->ats_data.ta_1 = 0x00;
    app->card_data->ats_data.tb_1 = 0xE1;
    app->card_data->ats_data.tc_1 = 0x02;
    simple_array_init(app->card_data->ats_data.t1_tk, 1);
    uint8_t* hist = simple_array_get_data(app->card_data->ats_data.t1_tk);
    hist[0] = 0x80;

    app->listener = nfc_listener_alloc(app->nfc, NfcProtocolIso14443_4a, app->card_data);
    nfc_listener_start(app->listener, nfc_listener_callback, app);
}

static void app_setup_ble(App* app) {
    app->bt = furi_record_open(RECORD_BT);
    bt_disconnect(app->bt);
    furi_delay_ms(200);
    bt_keys_storage_set_storage_path(app->bt, APP_DATA_PATH(".bt_serial.keys"));

    BleProfileSerialParams params = {
        .device_name_prefix = "NfcRelay",
        .mac_xor = 0x0004,
    };
    app->ble_profile = bt_profile_start(app->bt, nfc_relay_ble_profile_serial, &params);
    if(!app->ble_profile) {
        FURI_LOG_E(TAG, "BLE profile start failed");
        snprintf(app->status_line, sizeof(app->status_line), "BLE start failed");
        return;
    }
    nfc_relay_ble_profile_serial_set_event_callback(
        app->ble_profile, BLE_SVC_SERIAL_DATA_LEN_MAX, bt_serial_callback, app);
    furi_hal_bt_start_advertising();
    snprintf(app->status_line, sizeof(app->status_line), "BLE advertising...");
}

static void app_cleanup(App* app) {
    if(app->listener) {
        nfc_listener_stop(app->listener);
        nfc_listener_free(app->listener);
        app->listener = NULL;
    }
    if(app->card_data) {
        iso14443_4a_free(app->card_data);
        app->card_data = NULL;
    }
    if(app->nfc) {
        nfc_free(app->nfc);
        app->nfc = NULL;
    }

    if(app->bt) {
        if(app->ble_profile) {
            nfc_relay_ble_profile_serial_set_event_callback(app->ble_profile, 0, NULL, NULL);
            bt_disconnect(app->bt);
            furi_delay_ms(200);
            bt_keys_storage_set_default_path(app->bt);
        }
        if(!bt_profile_restore_default(app->bt)) {
            FURI_LOG_E(TAG, "Failed to restore default BLE profile");
        }
        app->ble_profile = NULL;
        furi_record_close(RECORD_BT);
        app->bt = NULL;
    }

    gui_remove_view_port(app->gui, app->view_port);
    view_port_free(app->view_port);
    furi_message_queue_free(app->input_queue);
    furi_message_queue_free(app->response_queue);
    furi_mutex_free(app->mutex);
    furi_record_close(RECORD_GUI);
    free(app);
}

int32_t nfc_relay_lab_app(void* p) {
    UNUSED(p);
    App* app = malloc(sizeof(App));
    memset(app, 0, sizeof(App));

    app->mutex = furi_mutex_alloc(FuriMutexTypeNormal);
    app->input_queue = furi_message_queue_alloc(8, sizeof(InputEvent));
    app->response_queue = furi_message_queue_alloc(4, sizeof(RelayResponse));
    app->view_port = view_port_alloc();
    app->gui = furi_record_open(RECORD_GUI);
    snprintf(app->status_line, sizeof(app->status_line), "Starting...");
    snprintf(app->rx_line, sizeof(app->rx_line), "RX --");
    snprintf(app->tx_line, sizeof(app->tx_line), "TX --");

    view_port_draw_callback_set(app->view_port, render_callback, app);
    view_port_input_callback_set(app->view_port, input_callback, app);
    gui_add_view_port(app->gui, app->view_port, GuiLayerFullscreen);

    app_setup_ble(app);
    app_setup_nfc(app);
    view_port_update(app->view_port);

    InputEvent event;
    while(true) {
        if(furi_message_queue_get(app->input_queue, &event, furi_ms_to_ticks(100)) ==
           FuriStatusOk) {
            if(event.type == InputTypeShort && event.key == InputKeyBack) break;
        }
    }

    app_cleanup(app);
    return 0;
}
