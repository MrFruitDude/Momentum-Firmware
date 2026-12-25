#include "raw_data_view.h"
#include "nfc_protocol_support_gui_common.h"

#include <gui/elements.h>

// Same place on screen as a widget text scroll element with a button below
#define RAW_DATA_VIEW_WIDTH         (124)
#define RAW_DATA_VIEW_HEIGHT        (48)
#define RAW_DATA_VIEW_SCROLL_BAR_X  (128)
#define RAW_DATA_VIEW_BYTES_PER_ROW (4)
#define RAW_DATA_VIEW_SPACE         (16)

static const char raw_data_view_chars[] = "0123456789ABCDEF ";

typedef struct {
    const uint8_t* data;
    size_t size;
    size_t chars_total;
    size_t top_char; // Position of the first character on screen
    uint16_t top_line; // Line that top_char belongs to
    uint16_t scroll_pos_current;
    uint16_t scroll_pos_total;
    uint8_t char_width[sizeof(raw_data_view_chars) - 1]; // The font can be replaced by asset packs
    char line[RAW_DATA_VIEW_WIDTH + 1]; // Enough for characters of 1 pixel
} RawDataViewModel;

// The text is " XXXX" for every 2 bytes, returns an index in raw_data_view_chars
static uint8_t raw_data_view_get_char(const RawDataViewModel* model, size_t pos) {
    const size_t digit = pos % 5;
    const size_t index = pos / 5 * 2 + (digit > 2);
    if(digit == 0 || index >= model->size) return RAW_DATA_VIEW_SPACE;
    return (digit & 1) ? model->data[index] >> 4 : model->data[index] & 0xF;
}

// Puts the line that starts at pos in model->line, returns where the next line starts
static size_t raw_data_view_get_line(RawDataViewModel* model, size_t pos) {
    size_t length = 0;
    uint8_t width = 0;
    while(pos < model->chars_total && length < RAW_DATA_VIEW_WIDTH) {
        const uint8_t index = raw_data_view_get_char(model, pos);
        width += model->char_width[index];
        if(width > RAW_DATA_VIEW_WIDTH && length > 0) break;
        model->line[length++] = raw_data_view_chars[index];
        pos++;
    }
    model->line[length] = '\0';
    return pos;
}

static void raw_data_view_measure(Canvas* canvas, RawDataViewModel* model) {
    for(size_t i = 0; i < sizeof(model->char_width); i++) {
        model->char_width[i] = canvas_glyph_width(canvas, raw_data_view_chars[i]);
    }

    const CanvasFontParameters* params = canvas_get_font_params(canvas, FontKeyboard);
    size_t y = 0;
    model->scroll_pos_total = 1;
    for(size_t pos = 0; pos < model->chars_total; y += params->leading_default) {
        pos = raw_data_view_get_line(model, pos);
        if(y + params->height > RAW_DATA_VIEW_HEIGHT) model->scroll_pos_total++;
    }
}

static void raw_data_view_draw_callback(Canvas* canvas, void* context) {
    RawDataViewModel* model = context;
    const CanvasFontParameters* params = canvas_get_font_params(canvas, FontKeyboard);

    canvas_clear(canvas);
    canvas_set_font(canvas, FontKeyboard);
    if(model->scroll_pos_total == 0) raw_data_view_measure(canvas, model);

    if(model->top_line > model->scroll_pos_current) {
        model->top_line = 0;
        model->top_char = 0;
    }
    for(; model->top_line < model->scroll_pos_current; model->top_line++) {
        model->top_char = raw_data_view_get_line(model, model->top_char);
    }

    size_t pos = model->top_char;
    for(size_t y = 0; pos < model->chars_total && y + params->descender <= RAW_DATA_VIEW_HEIGHT;
        y += params->leading_default) {
        pos = raw_data_view_get_line(model, pos);
        canvas_draw_str_aligned(canvas, 0, y, AlignLeft, AlignTop, model->line);
    }

    if(model->scroll_pos_total > 1) {
        elements_scrollbar_pos(
            canvas,
            RAW_DATA_VIEW_SCROLL_BAR_X,
            0,
            RAW_DATA_VIEW_HEIGHT,
            model->scroll_pos_current,
            model->scroll_pos_total);
    }

    canvas_set_font(canvas, FontSecondary);
    elements_button_left(canvas, "ASCII");
}

static bool raw_data_view_input_callback(InputEvent* event, void* context) {
    NfcApp* instance = context;

    if(event->key == InputKeyLeft) {
        nfc_protocol_support_common_widget_callback(GuiButtonTypeLeft, event->type, instance);
        return true;
    }

    if((event->key != InputKeyUp && event->key != InputKeyDown) ||
       (event->type != InputTypeShort && event->type != InputTypeRepeat)) {
        return false;
    }

    with_view_model(
        instance->raw_data_view,
        RawDataViewModel * model,
        {
            if(event->key == InputKeyUp) {
                if(model->scroll_pos_current > 0) model->scroll_pos_current--;
            } else if(model->scroll_pos_current + 1 < model->scroll_pos_total) {
                model->scroll_pos_current++;
            }
        },
        true);
    return true;
}

void nfc_raw_data_view_show(NfcApp* instance, const uint8_t* data, size_t size) {
    furi_assert(!instance->raw_data_view);

    View* view = view_alloc();
    view_allocate_model(view, ViewModelTypeLocking, sizeof(RawDataViewModel));
    view_set_context(view, instance);
    view_set_draw_callback(view, raw_data_view_draw_callback);
    view_set_input_callback(view, raw_data_view_input_callback);
    with_view_model(
        view,
        RawDataViewModel * model,
        {
            model->data = data;
            model->size = size;
            // Rows are always complete, spaces take the place of missing bytes
            model->chars_total = (size + RAW_DATA_VIEW_BYTES_PER_ROW - 1) /
                                 RAW_DATA_VIEW_BYTES_PER_ROW * RAW_DATA_VIEW_BYTES_PER_ROW / 2 * 5;
        },
        false);

    instance->raw_data_view = view;
    view_dispatcher_add_view(instance->view_dispatcher, NfcViewRawData, view);
    view_dispatcher_switch_to_view(instance->view_dispatcher, NfcViewRawData);
}
