#include "raw_data_view.h"
#include "nfc/nfc_app_i.h"
#include "../helpers/protocol_support/nfc_protocol_support_gui_common.h"

#include <gui/elements.h>

// Same place on screen as a widget text scroll element with a button below
#define RAW_DATA_VIEW_WIDTH        (124)
#define RAW_DATA_VIEW_HEIGHT       (48)
#define RAW_DATA_VIEW_SCROLL_BAR_X (128)

// Same place on screen as a text box
#define RAW_DATA_VIEW_FRAMED_WIDTH  (120)
#define RAW_DATA_VIEW_FRAMED_HEIGHT (56)

#define RAW_DATA_VIEW_SPACE   (16)
#define RAW_DATA_VIEW_UNKNOWN (17)

static const char raw_data_view_chars[] = "0123456789ABCDEF ?";

typedef struct {
    const uint8_t* data;
    size_t size;
    RawDataViewIsReadCallback is_read;
    const void* is_read_context;
    size_t chars_total;
    size_t top_char; // Position of the first character on screen
    uint16_t top_line; // Line that top_char belongs to
    uint16_t scroll_pos_current;
    uint16_t scroll_pos_total;
    uint16_t held_ticks;
    bool framed; // Looks and scrolls like a text box, the text starts without the first space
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
    const uint8_t width_max = model->framed ? RAW_DATA_VIEW_FRAMED_WIDTH : RAW_DATA_VIEW_WIDTH;
    const size_t start = pos;
    bool is_read = true;
    size_t length = 0;
    uint8_t width = 0;
    while(pos < model->chars_total && length < RAW_DATA_VIEW_WIDTH) {
        const size_t digit = pos % 5;
        if(model->is_read && (digit == 1 || (digit > 1 && pos == start))) {
            is_read = model->is_read(model->is_read_context, pos / 5 * 2);
        }
        const uint8_t index = (is_read || digit == 0) ? raw_data_view_get_char(model, pos) :
                                                        RAW_DATA_VIEW_UNKNOWN;
        width += model->char_width[index];
        if(width > width_max && length > 0) break;
        pos++;
        // A font without "?" could put more of them in a line than fit in the buffer
        if(index == RAW_DATA_VIEW_UNKNOWN && model->char_width[index] == 0) continue;
        model->line[length++] = raw_data_view_chars[index];
    }
    model->line[length] = '\0';
    return pos;
}

static void raw_data_view_measure(Canvas* canvas, RawDataViewModel* model) {
    for(size_t i = 0; i < sizeof(model->char_width); i++) {
        model->char_width[i] = canvas_glyph_width(canvas, raw_data_view_chars[i]);
    }

    const CanvasFontParameters* params = canvas_get_font_params(canvas, FontKeyboard);
    size_t leading = params->leading_default;
    size_t bottom = params->height;
    size_t bottom_max = RAW_DATA_VIEW_HEIGHT;
    model->scroll_pos_total = 1;
    if(model->framed) {
        // A text box counts one more line and has no scroll bar block if all of them fit
        leading = canvas_current_font_height(canvas);
        bottom = leading * 2;
        bottom_max = RAW_DATA_VIEW_FRAMED_HEIGHT;
        model->scroll_pos_total = 0;
    }

    for(size_t pos = model->top_char; pos < model->chars_total; bottom += leading) {
        pos = raw_data_view_get_line(model, pos);
        if(bottom > bottom_max) model->scroll_pos_total++;
    }
}

static void raw_data_view_draw_framed(Canvas* canvas, RawDataViewModel* model) {
    const size_t font_height = canvas_current_font_height(canvas);

    elements_slightly_rounded_frame(canvas, 0, 0, 124, 64);
    elements_scrollbar(canvas, model->scroll_pos_current, model->scroll_pos_total);

    size_t pos = model->top_char;
    for(size_t y = 0; pos < model->chars_total && y + font_height <= RAW_DATA_VIEW_FRAMED_HEIGHT;
        y += font_height) {
        pos = raw_data_view_get_line(model, pos);
        canvas_draw_str(canvas, 3, 11 + y, model->line);
    }
}

static void raw_data_view_draw_callback(Canvas* canvas, void* context) {
    RawDataViewModel* model = context;
    if(model->framed && !model->data) return;

    canvas_clear(canvas);
    canvas_set_font(canvas, FontKeyboard);
    if(model->scroll_pos_total == 0) raw_data_view_measure(canvas, model);

    if(model->top_line > model->scroll_pos_current) {
        model->top_line = 0;
        model->top_char = model->framed;
    }
    for(; model->top_line < model->scroll_pos_current; model->top_line++) {
        model->top_char = raw_data_view_get_line(model, model->top_char);
    }

    if(model->framed) {
        raw_data_view_draw_framed(canvas, model);
        return;
    }

    const CanvasFontParameters* params = canvas_get_font_params(canvas, FontKeyboard);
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

// Lines to scroll for a key event, a text box gets faster while a key is held
static uint16_t raw_data_view_get_scroll_step(RawDataViewModel* model) {
    if(!model->framed) return 1;

    const uint16_t ticks = model->held_ticks++;
    if(ticks <= 5) return 1;
    if(ticks % 2) return 0;
    return (ticks > 9) ? 5 : 3;
}

static bool raw_data_view_input_callback(InputEvent* event, void* context) {
    NfcApp* instance = context;
    bool is_button = false;
    bool is_scroll = false;

    with_view_model(
        instance->raw_data_view,
        RawDataViewModel * model,
        {
            is_button = event->key == InputKeyLeft && !model->framed;
            if(event->type == InputTypeRelease) {
                model->held_ticks = 0;
            } else if(event->type == InputTypeShort || event->type == InputTypeRepeat) {
                const uint16_t step = raw_data_view_get_scroll_step(model);
                is_scroll = event->key == InputKeyUp || event->key == InputKeyDown;
                if(event->key == InputKeyUp) {
                    model->scroll_pos_current -= MIN(step, model->scroll_pos_current);
                } else if(event->key == InputKeyDown && model->scroll_pos_total > 0) {
                    model->scroll_pos_current =
                        MIN(model->scroll_pos_current + step, model->scroll_pos_total - 1);
                }
            }
        },
        is_scroll);

    if(is_button) {
        nfc_protocol_support_common_widget_callback(GuiButtonTypeLeft, event->type, instance);
    }
    return is_button || is_scroll;
}

View* raw_data_view_alloc(NfcApp* instance) {
    View* view = view_alloc();
    view_allocate_model(view, ViewModelTypeLocking, sizeof(RawDataViewModel));
    view_set_context(view, instance);
    view_set_draw_callback(view, raw_data_view_draw_callback);
    view_set_input_callback(view, raw_data_view_input_callback);
    return view;
}

static void raw_data_view_set(
    View* view,
    const uint8_t* data,
    size_t size,
    bool framed,
    RawDataViewIsReadCallback is_read,
    const void* context) {
    with_view_model(
        view,
        RawDataViewModel * model,
        {
            // The view can be drawn once more after its data is gone, keep the look until then
            const bool was_framed = model->framed;
            memset(model, 0, sizeof(*model));
            model->data = data;
            model->size = size;
            model->framed = data ? framed : was_framed;
            model->is_read = is_read;
            model->is_read_context = context;
            model->top_char = framed;
            // Every 4 bytes are 10 characters, spaces take the place of missing bytes
            model->chars_total = (size + 3) / 4 * 10 + framed;
        },
        false);
}

void raw_data_view_set_data(View* view, const uint8_t* data, size_t size) {
    raw_data_view_set(view, data, size, false, NULL, NULL);
}

void raw_data_view_set_framed_data(
    View* view,
    const uint8_t* data,
    size_t size,
    RawDataViewIsReadCallback is_read,
    const void* context) {
    raw_data_view_set(view, data, size, true, is_read, context);
}
