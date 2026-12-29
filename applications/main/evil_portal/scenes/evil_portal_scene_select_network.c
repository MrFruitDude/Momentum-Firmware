#include "../evil_portal_app_i.h"
#include "../helpers/evil_portal_storage.h"

static void evil_portal_scene_select_network_enter_callback(void* context, uint32_t index) {
    furi_assert(context);
    Evil_PortalApp* app = context;

    if(index < app->scan_ap_count) {
        strlcpy(app->text_store[0], app->scan_aps[index].ssid, sizeof(app->text_store[0]));
        evil_portal_write_ap_name(app);
    }

    app->selected_tx_string = SET_HTML_CMD;
    app->is_command = true;
    app->is_custom_tx_string = false;
    app->focus_console_start = false;
    app->show_stopscan_tip = true;
    view_dispatcher_send_custom_event(app->view_dispatcher, Evil_PortalEventStartConsole);
}

void evil_portal_scene_select_network_on_enter(void* context) {
    Evil_PortalApp* app = context;
    VariableItemList* var_item_list = app->var_item_list;

    variable_item_list_reset(var_item_list);
    variable_item_list_set_header(var_item_list, "Choose WiFi network");
    variable_item_list_set_enter_callback(
        var_item_list, evil_portal_scene_select_network_enter_callback, app);

    char rssi[16];
    for(uint8_t i = 0; i < app->scan_ap_count; ++i) {
        VariableItem* item =
            variable_item_list_add(var_item_list, app->scan_aps[i].ssid, 1, NULL, app);
        snprintf(rssi, sizeof(rssi), "%d dBm", app->scan_aps[i].rssi);
        variable_item_set_current_value_text(item, rssi);
    }

    variable_item_list_set_selected_item(var_item_list, 0);
    view_dispatcher_switch_to_view(app->view_dispatcher, Evil_PortalAppViewVarItemList);
}

bool evil_portal_scene_select_network_on_event(void* context, SceneManagerEvent event) {
    Evil_PortalApp* app = context;
    bool consumed = false;

    if(event.type == SceneManagerEventTypeCustom) {
        if(event.event == Evil_PortalEventStartConsole) {
            scene_manager_next_scene(app->scene_manager, Evil_PortalSceneConsoleOutput);
            consumed = true;
        }
    } else if(event.type == SceneManagerEventTypeBack) {
        scene_manager_search_and_switch_to_previous_scene(
            app->scene_manager, Evil_PortalSceneStart);
        consumed = true;
    }

    return consumed;
}

void evil_portal_scene_select_network_on_exit(void* context) {
    Evil_PortalApp* app = context;
    variable_item_list_reset(app->var_item_list);
}
