#include "../evil_portal_app_i.h"
#include "../helpers/evil_portal_storage.h"
#include <m-string.h>

void evil_portal_console_output_handle_rx_data_cb(uint8_t* buf, size_t len, void* context) {
    furi_assert(context);
    Evil_PortalApp* app = context;

    // Null-terminate buf and append to text box store
    buf[len] = '\0';
    if(!app->quiet_console) {
        app->text_box_store_strlen += len;
        if(app->text_box_store_strlen >= EVIL_PORTAL_TEXT_BOX_STORE_SIZE - 1) {
            furi_string_right(app->text_box_store, app->text_box_store_strlen / 2);
            app->text_box_store_strlen = furi_string_size(app->text_box_store) + len;
        }

        furi_string_cat_printf(app->text_box_store, "%s", buf);
    }

    if(app->capture_line) {
        furi_string_cat_printf(app->captured_line, "%s", buf);
    }

    if(!app->quiet_console) {
        text_box_set_text(app->text_box, furi_string_get_cstr(app->text_box_store));
    }
}

static inline bool captured(Evil_PortalApp* app, const char* str) {
    return furi_string_search_str(app->captured_line, str) != STRING_FAILURE;
}

static void evil_portal_console_progress(Evil_PortalApp* app, const char* step, uint8_t percent) {
    if(percent > 100) percent = 100;
    uint8_t filled = (uint8_t)((percent * 10 + 50) / 100);
    char bar[13];
    bar[0] = '[';
    for(uint8_t i = 0; i < 10; ++i)
        bar[1 + i] = (i < filled) ? '#' : '-';
    bar[11] = ']';
    bar[12] = '\0';
    furi_string_printf(
        app->text_box_store, "Evil Portal\n%s\n%s %u%%\n\nPlease wait...", step, bar, percent);
    app->text_box_store_strlen = furi_string_size(app->text_box_store);
    text_box_set_text(app->text_box, furi_string_get_cstr(app->text_box_store));
}

static void evil_portal_scan_parse(Evil_PortalApp* app) {
    app->scan_ap_count = 0;
    const char* text = furi_string_get_cstr(app->captured_line);
    while(text && *text) {
        const char* nl = strchr(text, '\n');
        size_t len = nl ? (size_t)(nl - text) : strlen(text);
        if(len > 0 && len < 160) {
            char line[160];
            memcpy(line, text, len);
            line[len] = '\0';
            while(len > 0 && (line[len - 1] == '\r' || line[len - 1] == ' ')) {
                line[--len] = '\0';
            }
            if(line[0] == '[') {
                char* ch = strstr(line, "][CH:");
                char* rest = ch ? strstr(ch, "] ") : NULL;
                if(ch && rest) {
                    int channel = atoi(ch + 5);
                    rest += 2;
                    char* last = strrchr(rest, ' ');
                    if(last && last > rest) {
                        int rssi = atoi(last + 1);
                        size_t ssid_len = (size_t)(last - rest);
                        if(ssid_len <= 32) {
                            char ssid[33];
                            memcpy(ssid, rest, ssid_len);
                            ssid[ssid_len] = '\0';
                            bool blank = true;
                            for(size_t i = 0; i < ssid_len; ++i) {
                                if(ssid[i] != ' ') {
                                    blank = false;
                                    break;
                                }
                            }
                            if(!blank) {
                                int found = -1;
                                for(uint8_t i = 0; i < app->scan_ap_count; ++i) {
                                    if(strcmp(app->scan_aps[i].ssid, ssid) == 0) {
                                        found = i;
                                        break;
                                    }
                                }
                                if(found >= 0) {
                                    if(rssi > app->scan_aps[found].rssi) {
                                        app->scan_aps[found].rssi = rssi;
                                        app->scan_aps[found].channel = (uint8_t)channel;
                                    }
                                } else if(app->scan_ap_count < MAX_SCAN_APS) {
                                    EvilPortalScanAp* ap = &app->scan_aps[app->scan_ap_count++];
                                    strlcpy(ap->ssid, ssid, sizeof(ap->ssid));
                                    ap->rssi = rssi;
                                    ap->channel = (uint8_t)channel;
                                }
                            }
                        }
                    }
                }
            }
        }
        if(!nl) break;
        text = nl + 1;
    }

    for(uint8_t i = 1; i < app->scan_ap_count; ++i) {
        EvilPortalScanAp key = app->scan_aps[i];
        int j = (int)i - 1;
        while(j >= 0 && app->scan_aps[j].rssi < key.rssi) {
            app->scan_aps[j + 1] = app->scan_aps[j];
            --j;
        }
        app->scan_aps[j + 1] = key;
    }
}

void evil_portal_scene_console_output_on_enter(void* context) {
    Evil_PortalApp* app = context;

    TextBox* text_box = app->text_box;
    text_box_reset(app->text_box);
    text_box_set_font(text_box, TextBoxFontText);
    if(app->focus_console_start) {
        text_box_set_focus(text_box, TextBoxFocusStart);
    } else {
        text_box_set_focus(text_box, TextBoxFocusEnd);
    }

    if(app->is_command) {
        furi_string_reset(app->text_box_store);
        app->text_box_store_strlen = 0;
        app->sent_reset = false;

        if(0 == strncmp("help", app->selected_tx_string, strlen("help"))) {
            const char* help_msg = "BLUE = Waiting\nGREEN = Good\nRED = Bad\n\n"
                                   "Submitted data appears here:\nu: user p: pass\n\n"
                                   "Save logs writes to SD:\n/ext/apps_data/evil_portal/logs\n\n"
                                   "Press BACK to return\n";
            furi_string_cat_str(app->text_box_store, help_msg);
            app->text_box_store_strlen += strlen(help_msg);
        }

        if(0 == strncmp("savelogs", app->selected_tx_string, strlen("savelogs"))) {
            const char* help_msg =
                "Logs saved to\n/ext/apps_data/evil_portal/logs\n\nPress BACK to return\n";
            furi_string_cat_str(app->text_box_store, help_msg);
            app->text_box_store_strlen += strlen(help_msg);
            furi_mutex_acquire(app->portal_logs_mutex, FuriWaitForever);
            write_logs(app->portal_logs);
            furi_string_reset(app->portal_logs);
            furi_mutex_release(app->portal_logs_mutex);
        }

        if(0 == strncmp("setapname", app->selected_tx_string, strlen("setapname"))) {
            scene_manager_next_scene(app->scene_manager, Evil_PortalSceneRename);
            return;
        }

        if(0 == strncmp("selecthtml", app->selected_tx_string, strlen("selecthtml"))) {
            scene_manager_next_scene(app->scene_manager, Evil_PortalSceneSelectHtml);
            return;
        }

        if(0 == strncmp(SCAN_START_CMD, app->selected_tx_string, strlen(SCAN_START_CMD))) {
            const char* msg = "Scanning for WiFi networks...\n";
            furi_string_cat_str(app->text_box_store, msg);
            app->text_box_store_strlen += strlen(msg);
        }

        if(0 == strncmp(RESET_CMD, app->selected_tx_string, strlen(RESET_CMD))) {
            app->sent_reset = true;
            if(app->show_stopscan_tip) {
                const char* msg = "Reseting portal\nPress BACK to return\n\n\n\n";
                furi_string_cat_str(app->text_box_store, msg);
                app->text_box_store_strlen += strlen(msg);
            }
        }
    }

    text_box_set_text(app->text_box, furi_string_get_cstr(app->text_box_store));

    scene_manager_set_scene_state(app->scene_manager, Evil_PortalSceneConsoleOutput, 0);
    view_dispatcher_switch_to_view(app->view_dispatcher, Evil_PortalAppViewConsoleOutput);

    // Register callback to receive data
    evil_portal_uart_set_handle_rx_data_cb(
        app->uart, evil_portal_console_output_handle_rx_data_cb);

    if(app->is_command && app->selected_tx_string) {
        if(0 == strncmp(SCAN_START_CMD, app->selected_tx_string, strlen(SCAN_START_CMD))) {
            app->capture_line = true;
            furi_string_reset(app->captured_line);
            evil_portal_uart_tx(app->uart, (uint8_t*)"stopscan\n", strlen("stopscan\n"));
            for(uint8_t t = 0; t < 20 && !captured(app, "\n>"); t++)
                furi_delay_ms(100);
            furi_string_reset(app->captured_line);
            evil_portal_uart_tx(app->uart, (uint8_t*)"scanall\n", strlen("scanall\n"));
            for(uint8_t t = 0; t < 80; t++)
                furi_delay_ms(100);
            furi_string_reset(app->captured_line);
            evil_portal_uart_tx(app->uart, (uint8_t*)"stopscan\n", strlen("stopscan\n"));
            for(uint8_t t = 0; t < 30 && !captured(app, "\n>"); t++)
                furi_delay_ms(100);
            furi_string_reset(app->captured_line);
            evil_portal_uart_tx(app->uart, (uint8_t*)"list -a\n", strlen("list -a\n"));
            for(uint8_t t = 0; t < 30 && !captured(app, "\n>"); t++)
                furi_delay_ms(100);
            evil_portal_scan_parse(app);
            app->capture_line = false;
            furi_string_reset(app->captured_line);
            if(app->scan_ap_count > 0) {
                scene_manager_next_scene(app->scene_manager, Evil_PortalSceneSelectNetwork);
            } else {
                const char* msg = "No WiFi networks found.\nPress BACK to return\n";
                furi_string_cat_str(app->text_box_store, msg);
                app->text_box_store_strlen += strlen(msg);
                text_box_set_text(app->text_box, furi_string_get_cstr(app->text_box_store));
            }
            return;
        }

        if(0 == strncmp(SET_HTML_CMD, app->selected_tx_string, strlen(SET_HTML_CMD))) {
            FuriString* data = furi_string_alloc();
            app->capture_line = true;
            app->quiet_console = true;
            app->sent_reset = true;
            furi_string_reset(app->captured_line);
            evil_portal_console_progress(app, "Restarting board", 5);
            // A scan stops the WiFi driver in Marauder; restart it so the portal can start
            evil_portal_uart_tx(app->uart, (uint8_t*)"reboot\n", strlen("reboot\n"));
            for(uint8_t t = 0; t < 150 && !captured(app, "\n>"); t++) {
                furi_delay_ms(100);
                if(t % 10 == 9) {
                    evil_portal_console_progress(app, "Restarting board", 5 + (t / 10) * 3);
                }
            }
            furi_string_reset(app->captured_line);

            evil_portal_console_progress(app, "Configuring portal", 55);
            evil_portal_read_ap_name(context);
            // Test evil portal syntax and response, marauder ignores it
            furi_string_printf(data, "setap=%s\n", (char*)app->ap_name);
            furi_string_reset(app->captured_line);
            evil_portal_uart_tx(
                app->uart, (uint8_t*)(furi_string_get_cstr(data)), furi_string_size(data));
            // TODO: move timeouts and commands elsewhere, can't block input cycle
            for(uint8_t t = 0; t < 69 && !captured(app, "ap set") && !captured(app, "\n>"); t++) {
                furi_delay_ms(100);
                if(t % 10 == 9) {
                    evil_portal_console_progress(app, "Configuring portal", 55 + (t / 10) * 2);
                }
            }
            bool icanhazmarauder = !captured(app, "ap set") && // Evil portal didn't respond
                                   captured(app, "\n>"); // Marauder did respond
            // Not evil portal, set up marauder
            if(icanhazmarauder) {
                furi_string_printf(data, "clearlist -a -s -c\nssid -a -n '%s'\n", app->ap_name);
                furi_string_reset(app->captured_line);
                evil_portal_uart_tx(
                    app->uart, (uint8_t*)(furi_string_get_cstr(data)), furi_string_size(data));
                // Marauder echoes the command, maybe still init so wait a while for echo
                for(uint8_t t = 0; t < 10 && !captured(app, (char*)app->ap_name); t++)
                    furi_delay_ms(100);
            }
            free(app->ap_name);

            evil_portal_console_progress(app, "Loading page", 75);
            evil_portal_read_index_html(context);
            if(icanhazmarauder) {
                furi_string_reset(app->captured_line);
                evil_portal_uart_tx(
                    app->uart,
                    (uint8_t*)("evilportal -c sethtmlstr\n"),
                    strlen("evilportal -c sethtmlstr\n"));
                for(uint8_t t = 0; t < 10 && !captured(app, "\n>") &&
                                   !captured(app, "Setting HTML from serial...");
                    t++)
                    furi_delay_ms(100);
                // Check for active attack
                if(!(captured(app, "\n>") && !captured(app, "Setting HTML from serial..."))) {
                    furi_string_reset(app->captured_line);
                    evil_portal_console_progress(app, "Sending page", 85);
                    evil_portal_uart_tx(
                        app->uart, app->index_html, strlen((char*)app->index_html));
                    evil_portal_uart_tx(app->uart, (uint8_t*)("\n"), 1);
                    for(uint8_t t = 0; t < 20 && !captured(app, "html set"); t++)
                        furi_delay_ms(100);
                    evil_portal_console_progress(app, "Starting portal", 95);
                    evil_portal_uart_tx(
                        app->uart,
                        (uint8_t*)("evilportal -c start\n"),
                        strlen("evilportal -c start\n"));
                    for(uint8_t t = 0; t < 40 && !captured(app, "Evil Portal READY"); t++)
                        furi_delay_ms(100);
                }
            } else {
                furi_string_set(data, "sethtml=");
                furi_string_cat(data, (char*)app->index_html);
                evil_portal_uart_tx(
                    app->uart,
                    (uint8_t*)(furi_string_get_cstr(data)),
                    strlen(furi_string_get_cstr(data)));
                evil_portal_uart_tx(app->uart, (uint8_t*)("\n"), 1);
            }

            free(app->index_html);
            app->capture_line = false;
            app->sent_reset = false;
            furi_string_reset(app->captured_line);
            if(icanhazmarauder) {
                furi_string_printf(
                    app->text_box_store,
                    "Portal ready\nSSID: %s\n\nLive data:\n",
                    app->text_store[0]);
            } else {
                furi_string_printf(app->text_box_store, "Evil Portal\nPortal started\n");
            }
            app->text_box_store_strlen = furi_string_size(app->text_box_store);
            text_box_set_text(app->text_box, furi_string_get_cstr(app->text_box_store));
            app->quiet_console = false;
            furi_string_free(data);
        } else if(0 == strncmp(RESET_CMD, app->selected_tx_string, strlen(RESET_CMD))) {
            evil_portal_uart_tx(
                app->uart, (uint8_t*)(app->selected_tx_string), strlen(app->selected_tx_string));
            evil_portal_uart_tx(app->uart, (uint8_t*)("\nstopscan\n"), strlen("\nstopscan\n"));
        } else if(1 == strncmp("help", app->selected_tx_string, strlen("help"))) {
            evil_portal_uart_tx(
                app->uart, (uint8_t*)(app->selected_tx_string), strlen(app->selected_tx_string));
            evil_portal_uart_tx(app->uart, (uint8_t*)("\n"), 1);
        }
    }
}

bool evil_portal_scene_console_output_on_event(void* context, SceneManagerEvent event) {
    UNUSED(context);

    bool consumed = false;

    if(event.type == SceneManagerEventTypeTick) {
        consumed = true;
    }

    return consumed;
}

void evil_portal_scene_console_output_on_exit(void* context) {
    Evil_PortalApp* app = context;

    app->quiet_console = false;
    app->capture_line = false;

    // Unregister rx callback
    evil_portal_uart_set_handle_rx_data_cb(app->uart, NULL);
}
