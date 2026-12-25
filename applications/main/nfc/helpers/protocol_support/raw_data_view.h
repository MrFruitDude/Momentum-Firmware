/**
 * @file raw_data_view.h
 * @brief Scrolling hex view of tag data, it only formats the lines on screen.
 */
#pragma once

#include "nfc/nfc_app_i.h"

/**
 * @brief Show tag data as hex, with an "ASCII" button on the left.
 *
 * The scene common code removes the view when the scene is left.
 *
 * @param[in,out] instance pointer to the NFC application instance.
 * @param[in] data pointer to the data, must stay valid while the view is shown.
 * @param[in] size size of the data in bytes.
 */
void nfc_raw_data_view_show(NfcApp* instance, const uint8_t* data, size_t size);
