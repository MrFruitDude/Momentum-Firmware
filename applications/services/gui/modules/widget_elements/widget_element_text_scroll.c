#include "widget_element_i.h"
#include <gui/elements.h>
#include <m-array.h>

#define WIDGET_ELEMENT_TEXT_SCROLL_BAR_OFFSET (4)

// Where a line starts in the text and how to draw it, the text itself is stored only once.
// 24 bits of offset are 16 MB of text, far more than the RAM can hold.
typedef struct {
    uint32_t offset     : 24;
    uint32_t font       : 4;
    uint32_t horizontal : 4;
} TextScrollLine;

static_assert(sizeof(TextScrollLine) == sizeof(uint32_t));
static_assert(FontTotalNumber <= 16);

ARRAY_DEF(TextScrollLineArray, TextScrollLine, M_POD_OPLIST) //-V658

typedef struct {
    TextScrollLineArray_t line_array;
    uint8_t x;
    uint8_t y;
    uint8_t width;
    uint8_t height;
    char* text;
    uint16_t scroll_pos_total;
    uint16_t scroll_pos_current;
    bool text_formatted;
} WidgetElementTextScrollModel;

static void widget_element_text_scroll_fill_lines(Canvas* canvas, WidgetElement* element) {
    WidgetElementTextScrollModel* model = element->model;
    char* text = model->text;
    size_t pos = 0;
    TextScrollLine line = {0};
    bool all_text_processed = false;
    bool reached_new_line = true;
    uint16_t total_height = 0;

    while(!all_text_processed) {
        if(reached_new_line) {
            // Set default line properties
            line.font = FontSecondary;
            line.horizontal = AlignLeft;
            // Process control symbols
            while(text[pos] == '\e') {
                pos++;
                if(text[pos] == 'c') {
                    line.horizontal = AlignCenter;
                } else if(text[pos] == 'r') {
                    line.horizontal = AlignRight;
                } else if(text[pos] == '#') {
                    line.font = FontPrimary;
                } else if(text[pos] == '*') {
                    line.font = FontKeyboard;
                }
                if(text[pos] != '\0') pos++;
            }
        }
        line.offset = pos;
        TextScrollLineArray_push_back(model->line_array, line);

        // Set canvas font
        canvas_set_font(canvas, line.font);
        const CanvasFontParameters* params = canvas_get_font_params(canvas, line.font);
        total_height += params->height;
        if(total_height > model->height) {
            model->scroll_pos_total++;
        }
        total_height += params->leading_default - params->height;

        uint8_t line_width = 0;
        while(true) {
            const char next_char = text[pos];
            if(next_char == '\0') {
                all_text_processed = true;
                break;
            } else if(next_char == '\n') {
                text[pos++] = '\0';
                reached_new_line = true;
                break;
            }
            line_width += canvas_glyph_width(canvas, next_char);
            if(line_width > model->width) {
                reached_new_line = false;
                break;
            }
            pos++;
        }
    }
}

static void widget_element_text_scroll_draw(Canvas* canvas, WidgetElement* element) {
    furi_assert(canvas);
    furi_assert(element);

    furi_mutex_acquire(element->model_mutex, FuriWaitForever);

    WidgetElementTextScrollModel* model = element->model;
    if(!model->text_formatted) {
        widget_element_text_scroll_fill_lines(canvas, element);
        model->text_formatted = true;
    }

    uint8_t y = model->y;
    uint8_t x = model->x;
    uint16_t curr_line = 0;
    if(TextScrollLineArray_size(model->line_array)) {
        TextScrollLineArray_it_t it;
        for(TextScrollLineArray_it(it, model->line_array); !TextScrollLineArray_end_p(it);
            TextScrollLineArray_next(it), curr_line++) {
            if(curr_line < model->scroll_pos_current) continue;
            const TextScrollLine* line = TextScrollLineArray_cref(it);
            const CanvasFontParameters* params = canvas_get_font_params(canvas, line->font);
            if(y + params->descender > model->y + model->height) break;
            canvas_set_font(canvas, line->font);
            if(line->horizontal == AlignLeft) {
                x = model->x;
            } else if(line->horizontal == AlignCenter) {
                x = (model->x + model->width) / 2;
            } else if(line->horizontal == AlignRight) {
                x = model->x + model->width;
            }
            // A wrapped line runs into the next one, end it there while it is drawn
            char* next_line = NULL;
            char next_char = '\0';
            if(!TextScrollLineArray_last_p(it)) {
                next_line = &model->text[line[1].offset];
                next_char = *next_line;
                *next_line = '\0';
            }
            canvas_draw_str_aligned(
                canvas, x, y, line->horizontal, AlignTop, &model->text[line->offset]);
            if(next_line) *next_line = next_char;
            y += params->leading_default;
        }
        // Draw scroll bar
        if(model->scroll_pos_total > 1) {
            elements_scrollbar_pos(
                canvas,
                model->x + model->width + WIDGET_ELEMENT_TEXT_SCROLL_BAR_OFFSET,
                model->y,
                model->height,
                model->scroll_pos_current,
                model->scroll_pos_total);
        }
    }

    furi_mutex_release(element->model_mutex);
}

static bool widget_element_text_scroll_input(InputEvent* event, WidgetElement* element) {
    furi_assert(event);
    furi_assert(element);

    furi_mutex_acquire(element->model_mutex, FuriWaitForever);

    WidgetElementTextScrollModel* model = element->model;
    bool consumed = false;

    if((event->type == InputTypeShort) || (event->type == InputTypeRepeat)) {
        if(event->key == InputKeyUp) {
            if(model->scroll_pos_current > 0) {
                model->scroll_pos_current--;
            }
            consumed = true;
        } else if(event->key == InputKeyDown) {
            if((model->scroll_pos_total > 1) &&
               (model->scroll_pos_current < model->scroll_pos_total - 1)) {
                model->scroll_pos_current++;
            }
            consumed = true;
        }
    }

    furi_mutex_release(element->model_mutex);

    return consumed;
}

static void widget_element_text_scroll_free(WidgetElement* text_scroll) {
    furi_assert(text_scroll);

    WidgetElementTextScrollModel* model = text_scroll->model;
    TextScrollLineArray_clear(model->line_array);
    free(model->text);
    free(text_scroll->model);
    furi_mutex_free(text_scroll->model_mutex);
    free(text_scroll);
}

WidgetElement* widget_element_text_scroll_create(
    uint8_t x,
    uint8_t y,
    uint8_t width,
    uint8_t height,
    const char* text) {
    furi_assert(text);

    // Allocate and init model
    WidgetElementTextScrollModel* model = malloc(sizeof(WidgetElementTextScrollModel));
    model->x = x;
    model->y = y;
    model->width = width - WIDGET_ELEMENT_TEXT_SCROLL_BAR_OFFSET;
    model->height = height;
    model->scroll_pos_current = 0;
    model->scroll_pos_total = 1;
    TextScrollLineArray_init(model->line_array);
    model->text = strdup(text);

    WidgetElement* text_scroll = malloc(sizeof(WidgetElement));
    text_scroll->parent = NULL;
    text_scroll->draw = widget_element_text_scroll_draw;
    text_scroll->input = widget_element_text_scroll_input;
    text_scroll->free = widget_element_text_scroll_free;
    text_scroll->model = model;
    text_scroll->model_mutex = furi_mutex_alloc(FuriMutexTypeNormal);

    return text_scroll;
} //-V773
