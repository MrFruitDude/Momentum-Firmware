// ACRES Guardian (an ACRES NYC app) - a free, defensive Flipper Zero app.
// Designed and developed solely by H.E. Alex Judah (Alex Ben Judah). With thanks to HaShem, the Higher Power.
// Welcome all. World peace.
// SPDX-License-Identifier: MIT
#include "acres_guardian.h"

#include <stdarg.h>
#include <stdlib.h>

// ---------------------------------------------------------------- shared helpers

void ag_status(AgApp* app, const char* fmt, ...) {
    char buf[AG_LINE_LEN];
    va_list args;
    va_start(args, fmt);
    vsnprintf(buf, sizeof(buf), ag_translate(fmt), args);
    va_end(args);
    with_view_model(app->tool_view, AgModel * m, { strlcpy(m->status, buf, AG_LINE_LEN); }, true);
}

void ag_push_line(AgApp* app, const char* line) {
    with_view_model(
        app->tool_view,
        AgModel * m,
        {
            if(m->line_count < AG_LINES) {
                strlcpy(m->lines[m->line_count++], line, AG_LINE_LEN);
            } else {
                for(size_t i = 1; i < AG_LINES; i++) {
                    memcpy(m->lines[i - 1], m->lines[i], AG_LINE_LEN);
                }
                strlcpy(m->lines[AG_LINES - 1], line, AG_LINE_LEN);
            }
        },
        true);
}

void ag_log(AgApp* app, const char* tool, const char* text) {
    DateTime dt;
    furi_hal_rtc_get_datetime(&dt);
    FuriString* entry = furi_string_alloc_printf(
        "%04u-%02u-%02u %02u:%02u:%02u | %s | %s\n",
        dt.year,
        dt.month,
        dt.day,
        dt.hour,
        dt.minute,
        dt.second,
        tool,
        text);
    File* file = storage_file_alloc(app->storage);
    if(storage_file_open(file, AG_LOG_PATH, FSAM_WRITE, FSOM_OPEN_APPEND)) {
        storage_file_write(file, furi_string_get_cstr(entry), furi_string_size(entry));
    }
    storage_file_close(file);
    storage_file_free(file);
    furi_string_free(entry);
}

void ag_alert(AgApp* app, uint8_t level, const char* tool, const char* text) {
    uint32_t now = furi_get_tick();
    if(now - app->last_alert < furi_ms_to_ticks(3000) && app->last_alert != 0) return;
    ag_alert_always(app, level, tool, text);
}

// Distinct Sentry and Car Check events can arrive within the same three seconds.
void ag_alert_always(AgApp* app, uint8_t level, const char* tool, const char* text) {
    app->last_alert = furi_get_tick();
    ag_log(app, tool, text);
    if(ag_alerts_mode == AgAlertsSilent) return;
    if(level >= 2) {
        if(ag_alerts_mode == AgAlertsFull)
            notification_message(app->notif, &sequence_single_vibro);
        notification_message(app->notif, &sequence_blink_red_100);
    } else {
        notification_message(app->notif, &sequence_blink_blue_10);
    }
}

bool ag_wait(AgApp* app, uint32_t ms) {
    uint32_t start = furi_get_tick();
    while(furi_get_tick() - start < ms) {
        if(app->stop) return false;
        furi_delay_ms(50);
    }
    return !app->stop;
}

// ---------------------------------------------------------------- worker

static void ag_run_sweep(AgApp* app) {
    static const char* const stages[4] = {
        "Sub-GHz radio", "NFC readers", "125 kHz readers", "Infrared"};
    while(!app->stop) {
        with_view_model(
            app->tool_view,
            AgModel * m,
            {
                m->done = false;
                m->stage = 0;
                for(size_t i = 0; i < 4; i++) {
                    m->res[i][0] = '\0';
                    m->res_level[i] = 0;
                }
            },
            true);
        for(uint8_t s = 0; s < 4 && !app->stop; s++) {
            char summary[AG_LINE_LEN] = {0};
            uint8_t level = 0;
            with_view_model(app->tool_view, AgModel * m, { m->stage = s; }, true);
            ag_status(app, "Checking %s", ag_translate(stages[s]));
            switch(s) {
            case 0:
                ag_run_subghz(app, 6000, summary, &level);
                break;
            case 1:
                ag_run_nfc_field(app, 4000, summary, &level);
                break;
            case 2:
                ag_run_rfid_field(app, 4000, summary, &level);
                break;
            default:
                ag_run_ir(app, 4000, summary, &level);
                break;
            }
            with_view_model(
                app->tool_view,
                AgModel * m,
                {
                    strlcpy(m->res[s], summary, AG_LINE_LEN);
                    m->res_level[s] = level;
                },
                true);
        }
        if(app->stop) break;
        uint8_t worst = 0, marked = 0;
        with_view_model(
            app->tool_view,
            AgModel * m,
            {
                m->done = true;
                m->stage = 4;
                for(size_t i = 0; i < 4; i++) {
                    if(m->res_level[i] > worst) worst = m->res_level[i];
                    if(m->res_level[i]) marked++;
                }
                m->level = worst;
            },
            true);
        if(worst) {
            ag_status(app, "%u of 4 marked  OK=again", marked);
        } else {
            ag_status(app, "4 checks, all quiet  OK=again");
        }
        // one line per finished sweep, so the phone can show the Flipper's result next to its own
        char done_line[AG_LINE_LEN];
        if(worst) {
            snprintf(done_line, sizeof(done_line), "Done: %u of 4 checks marked", marked);
        } else {
            snprintf(done_line, sizeof(done_line), "Done: all 4 checks quiet");
        }
        ag_log(app, "Quick Sweep", done_line);
        if(ag_alerts_mode == AgAlertsFull) {
            // a clean sweep ends with a green blink only; sound is kept for something worth a look
            notification_message(
                app->notif, worst >= 2 ? &sequence_error : &sequence_blink_green_100);
        } else if(ag_alerts_mode == AgAlertsLight) {
            notification_message(
                app->notif, worst >= 2 ? &sequence_blink_red_100 : &sequence_blink_green_100);
        }
        app->ok_pressed = false;
        while(!app->stop && !app->ok_pressed)
            furi_delay_ms(50);
        app->ok_pressed = false;
    }
}

static int32_t ag_worker(void* context) {
    AgApp* app = context;
    switch(app->tool) {
    case AgToolSweep:
        ag_run_sweep(app);
        break;
    case AgToolBug:
        ag_run_bug(app);
        break;
    case AgToolSubGhz:
        ag_run_subghz(app, 0, NULL, NULL);
        break;
    case AgToolNfcField:
        ag_run_nfc_field(app, 0, NULL, NULL);
        break;
    case AgToolRfidField:
        ag_run_rfid_field(app, 0, NULL, NULL);
        break;
    case AgToolNfcCard:
        ag_run_nfc_card(app);
        break;
    case AgToolIr:
        ag_run_ir(app, 0, NULL, NULL);
        break;
    case AgToolWifi:
        ag_run_wifi(app);
        break;
    case AgToolGpio:
        ag_run_gpio(app);
        break;
    case AgToolSentry:
        ag_run_sentry(app);
        break;
    case AgToolCar:
        ag_run_car(app);
        break;
    case AgToolSleeve:
        ag_run_sleeve(app);
        break;
    case AgToolSpectrum:
        ag_run_spectrum(app);
        break;
    default:
        break;
    }
    return 0;
}

// ---------------------------------------------------------------- drawing

static const char* ag_tool_title(const AgModel* m) {
    switch(m->tool) {
    case AgToolSweep:
        return "Quick Sweep";
    case AgToolBug:
        return "Bug Sweep";
    case AgToolSubGhz:
        return "Sub-GHz Monitor";
    case AgToolNfcField:
        return "NFC Reader Detect";
    case AgToolRfidField:
        return "125kHz Reader Detect";
    case AgToolNfcCard:
        return "Check My NFC Card";
    case AgToolIr:
        return "IR Watch";
    case AgToolWifi:
        return ag_wifi_commands[m->wifi_cmd].label;
    case AgToolGpio:
        return "GPIO & 5V Power";
    case AgToolSentry:
        return "Sentry Mode";
    case AgToolCar:
        return "Car Check";
    case AgToolSleeve:
        return "Sleeve Test";
    case AgToolSpectrum:
        return "Spectrum";
    default:
        return "ACRES Guardian";
    }
}

static void
    ag_draw_line(Canvas* canvas, int x, int y, size_t width, const char* text, uint32_t tick) {
    if(canvas_string_width(canvas, text) <= width) {
        canvas_draw_str(canvas, x, y, text);
    } else {
        FuriString* line = furi_string_alloc_set_str(text);
        elements_scrollable_text_line(canvas, x, y, width, line, tick / 4, false);
        furi_string_free(line);
    }
}

static void ag_draw_header(Canvas* canvas, const AgModel* m) {
    canvas_set_color(canvas, ColorBlack);
    const char* badge = m->level >= 2 ? ag_translate("ALERT") :
                                        (m->level == 1 ? ag_translate("SEEN") : "OK");
    canvas_set_font(canvas, FontSecondary);
    uint16_t w = canvas_string_width(canvas, badge) + 4;
    canvas_set_font(canvas, FontPrimary);
    ag_draw_line(canvas, 1, 9, 124 - w, ag_translate(ag_tool_title(m)), m->tick);
    canvas_set_font(canvas, FontSecondary);
    if(m->level >= 2 && (m->tick & 2)) {
        canvas_draw_rbox(canvas, 127 - w, 0, w, 11, 2);
        canvas_set_color(canvas, ColorWhite);
    } else {
        canvas_draw_rframe(canvas, 127 - w, 0, w, 11, 2);
    }
    canvas_draw_str(canvas, 129 - w, 9, badge);
    canvas_set_color(canvas, ColorBlack);
    canvas_draw_line(canvas, 0, 12, 127, 12);
}

static void ag_draw_status(Canvas* canvas, const AgModel* m) {
    canvas_set_font(canvas, FontSecondary);
    canvas_draw_line(canvas, 0, 53, 127, 53);
    static const char* const spin[4] = {"|", "/", "-", "\\"};
    canvas_draw_str(canvas, 1, 63, spin[(m->tick / 2) & 3]);
    ag_draw_line(canvas, 8, 63, 120, m->status, m->tick);
}

static void ag_draw_subghz(Canvas* canvas, const AgModel* m) {
    // bars: -100 dBm -> 0 px, -30 dBm -> 38 px
    for(size_t i = 0; i < AG_SUB_FREQS; i++) {
        int h = (m->rssi[i] + 100) * 38 / 70;
        int p = (m->peak[i] + 100) * 38 / 70;
        if(h < 0) h = 0;
        if(h > 38) h = 38;
        if(p < 0) p = 0;
        if(p > 38) p = 38;
        int x = 2 + i * 10 + (i > 7 ? 2 : 0);
        if(h > 0) canvas_draw_box(canvas, x, 52 - h, 8, h);
        if(p > 0) canvas_draw_line(canvas, x, 52 - p, x + 7, 52 - p);
    }
    canvas_set_font(canvas, FontSecondary);
    char buf[40];
    if(m->jamming) {
        canvas_draw_rbox(canvas, 14, 15, 100, 11, 2);
        canvas_set_color(canvas, ColorWhite);
        canvas_draw_str_aligned(
            canvas, 64, 21, AlignCenter, AlignCenter, ag_translate("POSSIBLE JAMMING"));
        canvas_set_color(canvas, ColorBlack);
    } else if(m->best_rssi > -127) {
        uint32_t f = ag_sub_freqs[m->best_idx];
        snprintf(
            buf,
            sizeof(buf),
            "%lu.%02lu MHz %d dBm",
            f / 1000000,
            (f % 1000000) / 10000,
            m->best_rssi);
        canvas_draw_str_aligned(canvas, 126, 20, AlignRight, AlignBottom, buf);
    }
}

static void ag_draw_field(Canvas* canvas, const AgModel* m) {
    char buf[40];
    if(m->field) {
        canvas_draw_rbox(canvas, 6, 16, 116, 18, 3);
        canvas_set_color(canvas, ColorWhite);
        canvas_set_font(canvas, FontPrimary);
        canvas_draw_str_aligned(
            canvas, 64, 25, AlignCenter, AlignCenter, ag_translate("READER FIELD!"));
        canvas_set_color(canvas, ColorBlack);
    } else {
        canvas_draw_rframe(canvas, 6, 16, 116, 18, 3);
        canvas_set_font(canvas, FontSecondary);
        canvas_draw_str_aligned(
            canvas, 64, 25, AlignCenter, AlignCenter, ag_translate("No reader field"));
    }
    canvas_set_font(canvas, FontSecondary);
    if(m->tool == AgToolRfidField && m->field_freq) {
        snprintf(
            buf, sizeof(buf), ag_translate("Seen %lu times  %lu Hz"), m->count, m->field_freq);
    } else {
        snprintf(buf, sizeof(buf), ag_translate("Seen %lu times"), m->count);
    }
    canvas_draw_str(canvas, 4, 45, buf);
}

static void ag_draw_lines(Canvas* canvas, const AgModel* m, uint8_t top) {
    canvas_set_font(canvas, FontSecondary);
    uint8_t shown = 0;
    uint8_t max = (52 - top) / 9;
    uint8_t first = m->line_count > max ? m->line_count - max : 0;
    for(uint8_t i = first; i < m->line_count; i++) {
        ag_draw_line(canvas, 1, top + 8 + shown * 9, 127, m->lines[i], m->tick);
        shown++;
    }
}

static void ag_draw_wifi(Canvas* canvas, const AgModel* m) {
    char buf[40];
    canvas_set_font(canvas, FontSecondary);
    if(m->board_ok) {
        if(m->closest > -127 && m->count) {
            snprintf(
                buf, sizeof(buf), ag_translate("Found %lu  closest %d dBm"), m->count, m->closest);
        } else {
            snprintf(buf, sizeof(buf), ag_translate("Found %lu"), m->count);
        }
        canvas_draw_str(canvas, 1, 21, buf);
        ag_draw_lines(canvas, m, 22);
    } else {
        ag_draw_lines(canvas, m, 13);
    }
}

static void ag_draw_gpio(Canvas* canvas, const AgModel* m) {
    static const char* const names[8] = {"A7", "A6", "A4", "B3", "B2", "C3", "C1", "C0"};
    canvas_set_font(canvas, FontSecondary);
    for(size_t i = 0; i < 8; i++) {
        int x = 2 + i * 16;
        canvas_draw_str(canvas, x + 1, 22, names[i]);
        if(m->pins & (1 << i)) {
            canvas_draw_box(canvas, x, 25, 12, 10);
        } else {
            canvas_draw_frame(canvas, x, 25, 12, 10);
        }
    }
    canvas_draw_str(
        canvas,
        2,
        47,
        m->otg ? ag_translate("5V pin: ON (OK to turn off)") :
                 ag_translate("5V pin: off (OK to turn on)"));
}

static void ag_draw_sweep(Canvas* canvas, const AgModel* m) {
    canvas_set_font(canvas, FontSecondary);
    for(size_t i = 0; i < 4; i++) {
        int y = 21 + i * 9;
        if(m->res[i][0]) {
            canvas_draw_str(canvas, 1, y, m->res_level[i] ? "!" : "*");
            canvas_draw_str(canvas, 7, y, m->res[i]);
        } else if(m->stage == i) {
            canvas_draw_str(canvas, 7, y, ag_translate("checking..."));
        }
    }
}

static void ag_draw_bug(Canvas* canvas, const AgModel* m) {
    char buf[40];
    canvas_set_font(canvas, FontSecondary);
    if(m->bug_lock) {
        uint32_t f = m->bug_lock_f;
        canvas_set_font(canvas, FontPrimary);
        snprintf(buf, sizeof(buf), "%lu.%lu MHz", f / 1000000, (f % 1000000) / 100000);
        canvas_draw_str_aligned(canvas, 64, 22, AlignCenter, AlignBottom, buf);
        int w = (m->bug_now + 100) * 120 / 70;
        int p = (m->bug_peak + 100) * 120 / 70;
        if(w < 0) w = 0;
        if(w > 120) w = 120;
        if(p < 0) p = 0;
        if(p > 120) p = 120;
        canvas_draw_frame(canvas, 4, 26, 120, 10);
        if(w) canvas_draw_box(canvas, 4, 26, w, 10);
        if(p) canvas_draw_line(canvas, 4 + p - 1, 24, 4 + p - 1, 37);
        canvas_set_font(canvas, FontSecondary);
        const char* word = m->bug_now > -50 ? ag_translate("RIGHT HERE") :
                           m->bug_now > -65 ? ag_translate("close") :
                           m->bug_now > -78 ? ag_translate("nearby") :
                                              ag_translate("far");
        snprintf(buf, sizeof(buf), "%d dBm  %s", m->bug_now, word);
        canvas_draw_str_aligned(canvas, 64, 47, AlignCenter, AlignBottom, buf);
        return;
    }
    if(m->sentry)
        snprintf(buf, sizeof(buf), ag_translate("Pass %u  New: %u"), m->bug_pass, m->sentry_new);
    else
        snprintf(
            buf, sizeof(buf), ag_translate("Pass %u  %u steps 300-928"), m->bug_pass, m->bug_steps);
    canvas_draw_str(canvas, 1, 21, buf);
    if(m->bug_pass < 4) {
        canvas_draw_str(canvas, 1, 33, ag_translate("Listening on every band."));
        canvas_draw_str(canvas, 1, 42, ag_translate("Walk the room slowly."));
        return;
    }
    if(!m->bug_top_n) {
        canvas_draw_str(canvas, 1, 33, ag_translate("No always-on signals."));
        canvas_draw_str(canvas, 1, 42, ag_translate("Bugs that send nonstop"));
        canvas_draw_str(canvas, 1, 51, ag_translate("would show up here."));
        return;
    }
    for(uint8_t k = 0; k < m->bug_top_n && k < 3; k++) {
        uint32_t f = m->bug_top_f[k];
        bool normal = false;
        const char* kind = ag_translate(ag_band_kind(f, &normal));
        if(m->bug_top_mine[k]) {
            kind = m->bug_top_mine[k] == 2 ? ag_translate("usual") : ag_translate("yours");
            normal = true;
        }
        const char* word = m->bug_top_r[k] > -50 ? ag_translate("here") :
                           m->bug_top_r[k] > -65 ? ag_translate("close") :
                           m->bug_top_r[k] > -78 ? ag_translate("near") :
                                                   ag_translate("far");
        if(kind[0])
            snprintf(
                buf,
                sizeof(buf),
                "%lu.%lu %d %s",
                f / 1000000,
                (f % 1000000) / 100000,
                m->bug_top_r[k],
                kind);
        else
            snprintf(
                buf,
                sizeof(buf),
                "%lu.%lu MHz %d %s",
                f / 1000000,
                (f % 1000000) / 100000,
                m->bug_top_r[k],
                word);
        canvas_draw_str(
            canvas, 1, 31 + k * 9, (!normal && m->bug_top_r[k] > m->bug_alert_dbm) ? "!" : "*");
        canvas_draw_str(canvas, 7, 31 + k * 9, buf);
    }
}

// Spectrum: 128 columns across the three bands the radio hears, with a peak dot.
static void ag_draw_spectrum(Canvas* canvas, const AgModel* m) {
    canvas_set_font(canvas, FontSecondary);
    for(uint8_t x = 0; x < AG_SPEC_COLS; x++) {
        int v = m->spec[x];
        int h = (v + 110) * 38 / 80;
        if(h < 0) h = 0;
        if(h > 38) h = 38;
        if(h) canvas_draw_line(canvas, x, 52, x, 52 - h);
        int pk = (m->spec_peak[x] + 110) * 38 / 80;
        if(pk > 38) pk = 38;
        if(pk > 0) canvas_draw_dot(canvas, x, 52 - pk);
    }
    // band dividers: 300-348 (cols 0-21), 387-464 (22-57), 779-928 (58-127)
    canvas_draw_line(canvas, 22, 13, 22, 16);
    canvas_draw_line(canvas, 58, 13, 58, 16);
}

static void ag_tool_draw(Canvas* canvas, void* model) {
    AgModel* m = model;
    canvas_clear(canvas);
    ag_draw_header(canvas, m);
    switch(m->tool) {
    case AgToolSubGhz:
        ag_draw_subghz(canvas, m);
        break;
    case AgToolNfcField:
    case AgToolRfidField:
        ag_draw_field(canvas, m);
        break;
    case AgToolNfcCard:
    case AgToolIr: {
        char buf[32];
        canvas_set_font(canvas, FontSecondary);
        snprintf(
            buf,
            sizeof(buf),
            m->tool == AgToolNfcCard ? ag_translate("Cards checked: %lu") :
                                       ag_translate("Seen: %lu"),
            m->count);
        canvas_draw_str(canvas, 1, 21, buf);
        ag_draw_lines(canvas, m, 22);
        break;
    }
    case AgToolWifi:
        ag_draw_wifi(canvas, m);
        break;
    case AgToolGpio:
        ag_draw_gpio(canvas, m);
        break;
    case AgToolSweep:
        ag_draw_sweep(canvas, m);
        break;
    case AgToolBug:
    case AgToolSentry:
        ag_draw_bug(canvas, m);
        break;
    case AgToolCar:
    case AgToolSleeve: {
        char buf[32];
        canvas_set_font(canvas, FontSecondary);
        snprintf(
            buf,
            sizeof(buf),
            m->tool == AgToolCar ? ag_translate("Bursts: %lu") : ag_translate("Tests: %lu"),
            m->count);
        canvas_draw_str(canvas, 1, 21, buf);
        ag_draw_lines(canvas, m, 22);
        break;
    }
    case AgToolSpectrum:
        ag_draw_spectrum(canvas, m);
        break;
    default:
        break;
    }
    if(m->tool == AgToolSubGhz) {
        canvas_set_font(canvas, FontSecondary);
        canvas_draw_line(canvas, 0, 53, 127, 53);
        canvas_draw_str(
            canvas,
            1,
            63,
            m->ext_radio ? ag_translate("Ext radio  OK=reset peaks") :
                           ag_translate("300MHz .. 925MHz  OK=reset"));
    } else if(!(m->tool == AgToolSweep && m->done)) {
        ag_draw_status(canvas, m);
    } else {
        canvas_set_font(canvas, FontSecondary);
        canvas_draw_line(canvas, 0, 53, 127, 53);
        // alternate the result with a reminder about cameras, which use Wi-Fi or Bluetooth
        canvas_draw_str(
            canvas,
            1,
            63,
            ((m->tick / 30) & 1) ? ag_translate("Cameras? Use phone Sweep") : m->status);
    }
}

static bool ag_tool_input(InputEvent* event, void* context) {
    AgApp* app = context;
    if(event->type == InputTypeShort && event->key == InputKeyOk) {
        app->ok_pressed = true;
        return true;
    }
    return false;
}

static void ag_tool_enter(void* context) {
    AgApp* app = context;
    app->stop = false;
    app->ok_pressed = false;
    app->last_alert = 0;
    app->tool_active = true;
    with_view_model(
        app->tool_view,
        AgModel * m,
        {
            memset(m, 0, sizeof(AgModel));
            m->tool = app->tool;
            m->wifi_cmd = app->wifi_cmd;
            m->best_rssi = -127;
            m->closest = -127;
            strlcpy(m->status, ag_translate("Starting..."), AG_LINE_LEN);
        },
        true);
    app->worker = furi_thread_alloc_ex("AgWorker", 4096, ag_worker, app);
    furi_thread_start(app->worker);
}

static void ag_tool_exit(void* context) {
    AgApp* app = context;
    app->tool_active = false;
    app->stop = true;
    if(app->worker) {
        furi_thread_join(app->worker);
        furi_thread_free(app->worker);
        app->worker = NULL;
    }
}

static uint32_t ag_tool_previous(void* context) {
    AgApp* app = context;
    return app->tool == AgToolWifi ? AgViewWifiMenu : AgViewMenu;
}

// ---------------------------------------------------------------- texts

static const char ag_about_text[] = "ACRES Guardian v" AG_VERSION "\n"
                                    "An ACRES NYC app.\n"
                                    "Made by H.E. Alex Judah\n"
                                    "(Alex Ben Judah)\n"
                                    "Momentum port\n"
                                    "\n"
                                    "Welcome all. World peace.\n"
                                    "\n"
                                    "With thanks to HaShem,\n"
                                    "the Higher Power.\n"
                                    "\n"
                                    "A free, altruistic app made\n"
                                    "to help people protect\n"
                                    "themselves and know what's\n"
                                    "around them.\n"
                                    "\n"
                                    "For defensive use on your\n"
                                    "own surroundings and your\n"
                                    "own gear. It only listens:\n"
                                    "it never jams, spoofs,\n"
                                    "clones or attacks.\n"
                                    "\n"
                                    "Open source, MIT license.\n";

static void ag_show_text(AgApp* app, bool focus_end) {
    text_box_reset(app->text);
    text_box_set_font(app->text, TextBoxFontText);
    text_box_set_text(app->text, furi_string_get_cstr(app->text_buf));
    text_box_set_focus(app->text, focus_end ? TextBoxFocusEnd : TextBoxFocusStart);
    view_dispatcher_switch_to_view(app->vd, AgViewText);
}

static void ag_show_about(AgApp* app) {
    furi_string_set(app->text_buf, ag_about_text);
    const char* extra = ag_about_extra_lang();
    if(extra) {
        furi_string_cat_str(app->text_buf, "\n");
        furi_string_cat_str(app->text_buf, extra);
    }
    ag_show_text(app, false);
}

static void ag_show_log(AgApp* app) {
    furi_string_reset(app->text_buf);
    File* file = storage_file_alloc(app->storage);
    bool any = false;
    if(storage_file_open(file, AG_LOG_PATH, FSAM_READ, FSOM_OPEN_EXISTING)) {
        uint64_t size = storage_file_size(file);
        if(size > 2400) {
            storage_file_seek(file, size - 2400, true);
            furi_string_cat_str(app->text_buf, ag_translate("(older lines on SD card)\n"));
        }
        char buf[65];
        size_t got;
        while((got = storage_file_read(file, buf, 64)) > 0) {
            buf[got] = '\0';
            furi_string_cat_str(app->text_buf, buf);
            any = true;
        }
    }
    storage_file_close(file);
    storage_file_free(file);
    if(!any) {
        furi_string_set(
            app->text_buf,
            ag_translate(
                "No findings yet.\n\nRun a tool and anything it\nnotices is saved here.\n"));
    }
    ag_show_text(app, any);
}

// ---------------------------------------------------------------- menus

static void ag_start_tool(AgApp* app, AgTool tool) {
    app->tool = tool;
    view_dispatcher_switch_to_view(app->vd, AgViewTool);
}

static void ag_menu_callback(void* context, uint32_t index);
static void ag_wifi_menu_callback(void* context, uint32_t index);

static const struct {
    const char* label;
    uint32_t item;
} ag_menu_items[] = {
    {"Quick Sweep (start here)", AgMenuSweep},
    {"Bug Sweep: all bands", AgMenuBug},
    {"Sentry Mode", AgMenuSentry},
    {"Spectrum", AgMenuSpectrum},
    {"Car Check", AgMenuCar},
    {"Sub-GHz Monitor", AgMenuSubGhz},
    {"NFC Reader Detect", AgMenuNfcField},
    {"125kHz Reader Detect", AgMenuRfidField},
    {"Check My NFC Card", AgMenuNfcCard},
    {"Sleeve Test", AgMenuSleeve},
    {"IR Watch", AgMenuIr},
    {"Board alerts >", AgMenuWifi},
    {"GPIO & 5V Power", AgMenuGpio},
    {"Findings Log", AgMenuLog},
    {"Clear Findings Log", AgMenuClearLog},
    {"Settings & Language", AgMenuSettings},
    {"Help & Limits", AgMenuHelp},
    {"About", AgMenuAbout},
};

// (re)builds both menus in the chosen language
static void ag_build_menus(AgApp* app) {
    submenu_reset(app->menu);
    submenu_set_header(app->menu, "ACRES Guardian");
    for(size_t i = 0; i < COUNT_OF(ag_menu_items); i++) {
        submenu_add_item(
            app->menu,
            ag_translate(ag_menu_items[i].label),
            ag_menu_items[i].item,
            ag_menu_callback,
            app);
    }
    submenu_reset(app->wifi_menu);
    submenu_set_header(app->wifi_menu, ag_translate("Boards on the GPIO"));
    for(size_t i = 0; i < ag_wifi_command_count; i++) {
        submenu_add_item(
            app->wifi_menu, ag_translate(ag_wifi_commands[i].label), i, ag_wifi_menu_callback, app);
    }
}

// ---------------------------------------------------------------- settings

static void ag_dialog_texts(AgApp* app) {
    dialog_ex_set_header(
        app->confirm, ag_translate("Clear findings log?"), 64, 10, AlignCenter, AlignCenter);
    dialog_ex_set_text(
        app->confirm,
        ag_translate("This deletes the saved\nlist of findings."),
        64,
        32,
        AlignCenter,
        AlignCenter);
    dialog_ex_set_left_button_text(app->confirm, ag_translate("Keep"));
    dialog_ex_set_right_button_text(app->confirm, ag_translate("Clear"));
}

static void ag_settings_build(AgApp* app);

static void ag_set_lang(VariableItem* item) {
    AgApp* app = variable_item_get_context(item);
    ag_select_language(variable_item_get_current_value_index(item));
    ag_settings_save(app->storage);
    ag_build_menus(app);
    ag_dialog_texts(app);
    view_dispatcher_send_custom_event(app->vd, AgEventSettingsRebuild);
}

static void ag_set_region(VariableItem* item) {
    AgApp* app = variable_item_get_context(item);
    ag_region = variable_item_get_current_value_index(item);
    ag_region_apply();
    ag_settings_save(app->storage);
    variable_item_set_current_value_text(item, ag_region_name(ag_region));
}

static void ag_set_alerts(VariableItem* item) {
    AgApp* app = variable_item_get_context(item);
    ag_alerts_mode = variable_item_get_current_value_index(item);
    ag_settings_save(app->storage);
    variable_item_set_current_value_text(item, ag_alerts_name(ag_alerts_mode));
    if(ag_alerts_mode == AgAlertsFull) notification_message(app->notif, &sequence_single_vibro);
}

static void ag_settings_build(AgApp* app) {
    variable_item_list_reset(app->settings);
    VariableItem* it = variable_item_list_add(
        app->settings, ag_translate("Language"), AgLangCount, ag_set_lang, app);
    variable_item_set_current_value_index(it, ag_lang);
    variable_item_set_current_value_text(it, ag_lang_name(ag_lang));
    it = variable_item_list_add(
        app->settings, ag_translate("Region"), AgRegionCount, ag_set_region, app);
    variable_item_set_current_value_index(it, ag_region);
    variable_item_set_current_value_text(it, ag_region_name(ag_region));
    it = variable_item_list_add(
        app->settings, ag_translate("Alerts"), AgAlertsCount, ag_set_alerts, app);
    variable_item_set_current_value_index(it, ag_alerts_mode);
    variable_item_set_current_value_text(it, ag_alerts_name(ag_alerts_mode));
}

static void ag_menu_callback(void* context, uint32_t index) {
    AgApp* app = context;
    switch(index) {
    case AgMenuSweep:
        ag_start_tool(app, AgToolSweep);
        break;
    case AgMenuBug:
        ag_start_tool(app, AgToolBug);
        break;
    case AgMenuSubGhz:
        ag_start_tool(app, AgToolSubGhz);
        break;
    case AgMenuNfcField:
        ag_start_tool(app, AgToolNfcField);
        break;
    case AgMenuRfidField:
        ag_start_tool(app, AgToolRfidField);
        break;
    case AgMenuNfcCard:
        ag_start_tool(app, AgToolNfcCard);
        break;
    case AgMenuIr:
        ag_start_tool(app, AgToolIr);
        break;
    case AgMenuWifi:
        view_dispatcher_switch_to_view(app->vd, AgViewWifiMenu);
        break;
    case AgMenuGpio:
        ag_start_tool(app, AgToolGpio);
        break;
    case AgMenuSentry:
        ag_start_tool(app, AgToolSentry);
        break;
    case AgMenuCar:
        ag_start_tool(app, AgToolCar);
        break;
    case AgMenuSleeve:
        ag_start_tool(app, AgToolSleeve);
        break;
    case AgMenuSpectrum:
        ag_start_tool(app, AgToolSpectrum);
        break;
    case AgMenuLog:
        ag_show_log(app);
        break;
    case AgMenuClearLog:
        view_dispatcher_switch_to_view(app->vd, AgViewConfirm);
        break;
    case AgMenuHelp:
        ag_read_help(app->text_buf);
        ag_show_text(app, false);
        break;
    case AgMenuSettings:
        view_dispatcher_switch_to_view(app->vd, AgViewSettings);
        break;
    case AgMenuAbout:
        ag_show_about(app);
        break;
    default:
        break;
    }
}

static void ag_wifi_menu_callback(void* context, uint32_t index) {
    AgApp* app = context;
    app->wifi_cmd = (uint8_t)index;
    ag_start_tool(app, AgToolWifi);
}

static void ag_confirm_callback(DialogExResult result, void* context) {
    AgApp* app = context;
    view_dispatcher_send_custom_event(
        app->vd, result == DialogExResultRight ? AgEventClearLogYes : AgEventClearLogNo);
}

static uint32_t ag_to_menu(void* context) {
    UNUSED(context);
    return AgViewMenu;
}

static uint32_t ag_exit(void* context) {
    UNUSED(context);
    return VIEW_NONE;
}

// ---------------------------------------------------------------- dispatcher events

static bool ag_custom_event(void* context, uint32_t event) {
    AgApp* app = context;
    switch(event) {
    case AgEventClearLogYes:
        if(!storage_simply_remove(app->storage, AG_LOG_PATH)) {
            furi_string_set(app->text_buf, "Could not clear the log.\nCheck the SD card.");
            ag_show_text(app, false);
            return true;
        }
        if(ag_alerts_mode == AgAlertsFull) notification_message(app->notif, &sequence_success);
        if(ag_alerts_mode == AgAlertsLight)
            notification_message(app->notif, &sequence_blink_green_100);
        view_dispatcher_switch_to_view(app->vd, AgViewMenu);
        return true;
    case AgEventClearLogNo:
        view_dispatcher_switch_to_view(app->vd, AgViewMenu);
        return true;
    case AgEventSettingsRebuild:
        // new language: redraw the settings screen in it, keep the cursor on Language
        ag_settings_build(app);
        variable_item_list_set_selected_item(app->settings, 0);
        return true;
    default:
        return false;
    }
}

static bool ag_navigation(void* context) {
    UNUSED(context);
    return false;
}

static void ag_tick(void* context) {
    AgApp* app = context;
    if(app->tool_active) {
        with_view_model(app->tool_view, AgModel * m, { m->tick++; }, true);
    }
}

// ---------------------------------------------------------------- app lifecycle

static AgApp* ag_alloc(void) {
    AgApp* app = malloc(sizeof(AgApp));
    memset(app, 0, sizeof(AgApp));
    app->gui = furi_record_open(RECORD_GUI);
    app->notif = furi_record_open(RECORD_NOTIFICATION);
    app->storage = furi_record_open(RECORD_STORAGE);
    app->text_buf = furi_string_alloc();

    app->vd = view_dispatcher_alloc();
    view_dispatcher_set_event_callback_context(app->vd, app);
    view_dispatcher_set_custom_event_callback(app->vd, ag_custom_event);
    view_dispatcher_set_navigation_event_callback(app->vd, ag_navigation);
    view_dispatcher_set_tick_event_callback(app->vd, ag_tick, 100);

    // main menu
    app->menu = submenu_alloc();
    app->wifi_menu = submenu_alloc();
    ag_settings_load(app->storage);
    ag_build_menus(app);
    view_set_previous_callback(submenu_get_view(app->menu), ag_exit);
    view_dispatcher_add_view(app->vd, AgViewMenu, submenu_get_view(app->menu));

    // External board alerts
    view_set_previous_callback(submenu_get_view(app->wifi_menu), ag_to_menu);
    view_dispatcher_add_view(app->vd, AgViewWifiMenu, submenu_get_view(app->wifi_menu));

    // tool screen
    app->tool_view = view_alloc();
    view_allocate_model(app->tool_view, ViewModelTypeLocking, sizeof(AgModel));
    view_set_context(app->tool_view, app);
    view_set_draw_callback(app->tool_view, ag_tool_draw);
    view_set_input_callback(app->tool_view, ag_tool_input);
    view_set_enter_callback(app->tool_view, ag_tool_enter);
    view_set_exit_callback(app->tool_view, ag_tool_exit);
    view_set_previous_callback(app->tool_view, ag_tool_previous);
    view_dispatcher_add_view(app->vd, AgViewTool, app->tool_view);

    // text screen (About, Help, Log)
    app->text = text_box_alloc();
    view_set_previous_callback(text_box_get_view(app->text), ag_to_menu);
    view_dispatcher_add_view(app->vd, AgViewText, text_box_get_view(app->text));

    // clear log confirmation
    app->confirm = dialog_ex_alloc();
    ag_dialog_texts(app);
    dialog_ex_set_context(app->confirm, app);
    dialog_ex_set_result_callback(app->confirm, ag_confirm_callback);
    view_set_previous_callback(dialog_ex_get_view(app->confirm), ag_to_menu);
    view_dispatcher_add_view(app->vd, AgViewConfirm, dialog_ex_get_view(app->confirm));

    // settings: language, region, alerts
    app->settings = variable_item_list_alloc();
    ag_settings_build(app);
    view_set_previous_callback(variable_item_list_get_view(app->settings), ag_to_menu);
    view_dispatcher_add_view(app->vd, AgViewSettings, variable_item_list_get_view(app->settings));

    view_dispatcher_attach_to_gui(app->vd, app->gui, ViewDispatcherTypeFullscreen);
    return app;
}

static void ag_free(AgApp* app) {
    view_dispatcher_remove_view(app->vd, AgViewMenu);
    view_dispatcher_remove_view(app->vd, AgViewWifiMenu);
    view_dispatcher_remove_view(app->vd, AgViewTool);
    view_dispatcher_remove_view(app->vd, AgViewText);
    view_dispatcher_remove_view(app->vd, AgViewConfirm);
    view_dispatcher_remove_view(app->vd, AgViewSettings);
    variable_item_list_free(app->settings);
    submenu_free(app->menu);
    submenu_free(app->wifi_menu);
    view_free(app->tool_view);
    text_box_free(app->text);
    dialog_ex_free(app->confirm);
    view_dispatcher_free(app->vd);

    furi_string_free(app->text_buf);
    ag_select_language(AgLangEn);
    furi_record_close(RECORD_STORAGE);
    furi_record_close(RECORD_NOTIFICATION);
    furi_record_close(RECORD_GUI);
    free(app);
}

// The phone companion can start Guardian with a tool name (for example "sweep"),
// so a guided sweep on the phone opens the right tool here. Listening tools only.
static void ag_parse_launch(AgApp* app, const char* a) {
    app->launch_tool = AgToolNone;
    app->launch_log = false;
    app->launch_bug_f = 0;
    if(!a || !a[0]) return;
    static const struct {
        const char* name;
        AgTool tool;
    } names[] = {
        {"sweep", AgToolSweep},
        {"bug", AgToolBug},
        {"subghz", AgToolSubGhz},
        {"nfcfield", AgToolNfcField},
        {"rfidfield", AgToolRfidField},
        {"nfccard", AgToolNfcCard},
        {"ir", AgToolIr},
        {"gpio", AgToolGpio},
        {"sentry", AgToolSentry},
        {"car", AgToolCar},
        {"sleeve", AgToolSleeve},
        {"spectrum", AgToolSpectrum},
    };
    for(size_t i = 0; i < COUNT_OF(names); i++) {
        if(strcmp(a, names[i].name) == 0) {
            app->launch_tool = names[i].tool;
            return;
        }
    }
    if(strncmp(a, "bug:", 4) == 0) {
        char* end;
        uint32_t f = strtoul(a + 4, &end, 10);
        if(*end == '\0' && ag_sweep_frequency_valid(f)) {
            app->launch_tool = AgToolBug;
            app->launch_bug_f = f;
        }
        return;
    }
    if(strcmp(a, "log") == 0) {
        app->launch_log = true;
        return;
    }
    if(strncmp(a, "wifi:", 5) == 0) {
        // Use the companion's original IDs even when a mode isn't in this port.
        for(size_t i = 0; i < ag_wifi_command_count; i++) {
            if(strcmp(a + 5, ag_wifi_commands[i].launch_id) == 0) {
                app->launch_tool = AgToolWifi;
                app->wifi_cmd = i;
                return;
            }
        }
    }
}

int32_t acres_guardian_app(void* p) {
    AgApp* app = ag_alloc();
    ag_parse_launch(app, p);
    if(app->launch_log) {
        ag_show_log(app);
    } else if(app->launch_tool != AgToolNone) {
        ag_start_tool(app, app->launch_tool);
    } else {
        view_dispatcher_switch_to_view(app->vd, AgViewMenu);
    }
    view_dispatcher_run(app->vd);
    ag_free(app);
    return 0;
}
