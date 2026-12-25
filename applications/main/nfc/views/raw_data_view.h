#pragma once

#include "../nfc_app.h"
#include <gui/view.h>

#ifdef __cplusplus
extern "C" {
#endif

// Scrolling hex view of tag data with an "ASCII" button, it only formats the lines on screen
View* raw_data_view_alloc(NfcApp* instance);

// The data is not copied. Pass NULL and 0 before it goes away, the scene common code does so on exit
void raw_data_view_set_data(View* view, const uint8_t* data, size_t size);

#ifdef __cplusplus
}
#endif
