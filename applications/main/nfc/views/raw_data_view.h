#pragma once

#include "../nfc_app.h"
#include <gui/view.h>

#ifdef __cplusplus
extern "C" {
#endif

// Tells if the 2 bytes at index (always even) were read from the tag, others are shown as "????"
typedef bool (*RawDataViewIsReadCallback)(const void* context, size_t index);

// Scrolling hex view of tag data with an "ASCII" button, it only formats the lines on screen
View* raw_data_view_alloc(NfcApp* instance);

// The data is not copied. Pass NULL and 0 before it goes away, the scene common code does so on exit
void raw_data_view_set_data(View* view, const uint8_t* data, size_t size);

// Same, but looks like a text box: a frame around the text and no button
void raw_data_view_set_framed_data(
    View* view,
    const uint8_t* data,
    size_t size,
    RawDataViewIsReadCallback is_read,
    const void* context);

#ifdef __cplusplus
}
#endif
