/**
 * @file menu_i.h
 * GUI: internal Menu API
 */

#pragma once

#include "menu.h"

#ifdef __cplusplus
extern "C" {
#endif

/** Add item to menu, with a temporary label and icon that are replaced later
 *
 * Same parameters as menu_add_item()
 */
void menu_add_placeholder(
    Menu* menu,
    const char* label,
    const Icon* icon,
    uint32_t index,
    MenuItemCallback callback,
    void* context);

/** Find the placeholder to replace next: visible ones first, then the closest to the selected item
 *
 * @param      menu          Menu instance
 * @param      visible_only  only consider items that are on screen with the current menu style
 * @param      index         index of the found item
 *
 * @return     true if there is one
 */
bool menu_find_placeholder(Menu* menu, bool visible_only, uint32_t* index);

/** Replace label and icon of a placeholder
 *
 * Nothing uses the old label and icon anymore after this returns.
 * Does not redraw, since this can be called from any thread.
 *
 * @param      menu   Menu instance
 * @param      index  menu item index
 * @param      label  menu item string label
 * @param      icon   Icon instance
 *
 * @return     true if the item is on screen and needs a redraw
 */
bool menu_replace_placeholder(Menu* menu, uint32_t index, const char* label, const Icon* icon);

#ifdef __cplusplus
}
#endif
