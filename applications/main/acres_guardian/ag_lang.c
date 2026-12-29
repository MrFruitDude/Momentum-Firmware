// ACRES Guardian - languages, region and alert settings.
// The Flipper's screen fonts are plain ASCII, so accents are left out on purpose.
// SPDX-License-Identifier: MIT
#include "acres_guardian.h"

#include <stdlib.h>
#include <toolbox/compress.h>

uint8_t ag_lang = AgLangEn;
uint8_t ag_region = AgRegionAmericas;
uint8_t ag_alerts_mode = AgAlertsFull;

#define AG_SETTINGS_PATH APP_DATA_PATH("settings.txt")

typedef struct {
    const uint8_t* bytes;
    uint16_t packed_size;
    uint16_t size;
} AgTextPack;

#include <ag_text.h>

typedef struct {
    const uint8_t* next;
    size_t left;
} AgTextReader;

static int32_t ag_text_read(void* context, uint8_t* buffer, size_t size) {
    AgTextReader* reader = context;
    size = MIN(size, reader->left);
    memcpy(buffer, reader->next, size);
    reader->next += size;
    reader->left -= size;
    return size;
}

static CompressStreamDecoder* ag_text_open(const AgTextPack* pack, AgTextReader* reader) {
    static const CompressConfigGzip config = {.dict_sz = AG_TEXT_WINDOW, .input_buffer_sz = 128};
    reader->next = pack->bytes;
    reader->left = pack->packed_size;
    return compress_stream_decoder_alloc(CompressTypeGzip, &config, ag_text_read, reader);
}

// Only the selected non-English language stays in memory while Guardian runs.
// Menus copy their labels. The worker is stopped before a language can change.
typedef struct {
    uint16_t offset[COUNT_OF(ag_keys)];
    char data[];
} AgTranslations;

static AgTranslations* translations;

void ag_select_language(uint8_t lang) {
    free(translations);
    translations = NULL;
    ag_lang = AgLangEn;
    if(lang == AgLangEn || lang >= AgLangCount) return;

    const AgTextPack* pack = &ag_labels[lang];
    AgTextReader reader;
    CompressStreamDecoder* decoder = ag_text_open(pack, &reader);
    if(!decoder) return;
    AgTranslations* words = malloc(sizeof(AgTranslations) + pack->size);
    bool valid = compress_stream_decoder_read(decoder, (uint8_t*)words->data, pack->size);
    compress_stream_decoder_free(decoder);

    size_t pos = 0;
    for(size_t i = 0; valid && i < COUNT_OF(ag_keys); ++i) {
        words->offset[i] = pos;
        const char* end = memchr(words->data + pos, 0, pack->size - pos);
        valid = end != NULL;
        if(valid) pos = end - words->data + 1;
    }
    if(valid && pos == pack->size) {
        translations = words;
        ag_lang = lang;
    } else {
        free(words);
    }
}

const char* ag_translate(const char* en) {
    if(!en || !translations) return en;
    size_t lo = 0, hi = COUNT_OF(ag_keys);
    while(lo < hi) {
        size_t i = lo + (hi - lo) / 2;
        int cmp = strcmp(en, ag_keys[i]);
        if(cmp == 0) return translations->data + translations->offset[i];
        if(cmp < 0)
            hi = i;
        else
            lo = i + 1;
    }
    return en;
}

void ag_read_help(FuriString* text) {
    const AgTextPack* pack = &ag_help[ag_lang];
    AgTextReader reader;
    CompressStreamDecoder* decoder = ag_text_open(pack, &reader);
    furi_string_reset(text);
    if(decoder) {
        furi_string_reserve(text, pack->size);
        // Stream into the existing text box buffer, without a second copy of the help.
        char chunk[97];
        size_t left = pack->size - 1;
        while(left) {
            size_t size = MIN(left, sizeof(chunk) - 1);
            if(!compress_stream_decoder_read(decoder, (uint8_t*)chunk, size)) break;
            chunk[size] = 0;
            furi_string_cat_str(text, chunk);
            left -= size;
        }
        compress_stream_decoder_free(decoder);
        if(!left) return;
    }
    furi_string_set(text, "Help unavailable");
}

const char* ag_lang_name(uint8_t lang) {
    static const char* const names[AgLangCount] = {"English", "Espanol", "Francais", "Portugues"};
    return lang < AgLangCount ? names[lang] : names[0];
}

const char* ag_region_name(uint8_t region) {
    return region == AgRegionEurope ? ag_translate("Europe/UK") : ag_translate("Americas");
}

const char* ag_alerts_name(uint8_t mode) {
    return mode == AgAlertsLight  ? ag_translate("Light only") :
           mode == AgAlertsSilent ? ag_translate("Silent") :
                                    ag_translate("Buzz+light");
}

const char* ag_about_extra_lang(void) {
    switch(ag_lang) {
    case AgLangEs:
        return "\nUna app gratuita y\naltruista para que la gente\nse proteja. Solo escucha:\nnunca bloquea ni ataca.\n";
    case AgLangFr:
        return "\nUne app gratuite et\naltruiste pour aider chacun\na se proteger. Ecoute\nseulement: n'attaque jamais.\n";
    case AgLangPt:
        return "\nUm app gratuito e\naltruista para as pessoas\nse protegerem. So escuta:\nnunca bloqueia nem ataca.\n";
    default:
        return "";
    }
}

void ag_settings_load(Storage* storage) {
    // Firmware globals survive app exits. Never inherit another SD card's settings.
    uint8_t lang = AgLangEn;
    ag_region = AgRegionAmericas;
    ag_alerts_mode = AgAlertsFull;
    File* file = storage_file_alloc(storage);
    char buf[96] = {0};
    if(storage_file_open(file, AG_SETTINGS_PATH, FSAM_READ, FSOM_OPEN_EXISTING)) {
        size_t n = storage_file_read(file, buf, sizeof(buf) - 1);
        buf[n] = 0;
        const char* p;
        if((p = strstr(buf, "lang=")) != NULL) lang = (uint8_t)atoi(p + 5) % AgLangCount;
        if((p = strstr(buf, "region=")) != NULL) ag_region = (uint8_t)atoi(p + 7) % AgRegionCount;
        if((p = strstr(buf, "alerts=")) != NULL)
            ag_alerts_mode = (uint8_t)atoi(p + 7) % AgAlertsCount;
    }
    storage_file_close(file);
    storage_file_free(file);
    ag_select_language(lang);
    ag_region_apply();
}

void ag_settings_save(Storage* storage) {
    char buf[64];
    int n = snprintf(
        buf, sizeof(buf), "lang=%u\nregion=%u\nalerts=%u\n", ag_lang, ag_region, ag_alerts_mode);
    File* file = storage_file_alloc(storage);
    if(storage_file_open(file, AG_SETTINGS_PATH, FSAM_WRITE, FSOM_CREATE_ALWAYS)) {
        storage_file_write(file, buf, (size_t)n);
    }
    storage_file_close(file);
    storage_file_free(file);
}

// The bands the Sub-GHz monitor watches. Both lists are receive-only.
static const uint32_t ag_freqs_americas[AG_SUB_FREQS] = {
    300000000,
    303875000,
    310000000,
    315000000,
    318000000,
    390000000,
    418000000,
    433920000,
    434420000,
    868350000,
    915000000,
    925000000,
};
static const uint32_t ag_freqs_europe[AG_SUB_FREQS] = {
    315000000,
    390000000,
    433075000,
    433420000,
    433920000,
    434420000,
    434775000,
    446000000,
    868000000,
    868350000,
    868950000,
    869850000,
};

uint32_t ag_sub_freqs[AG_SUB_FREQS];

void ag_region_apply(void) {
    memcpy(
        ag_sub_freqs,
        ag_region == AgRegionEurope ? ag_freqs_europe : ag_freqs_americas,
        sizeof(ag_sub_freqs));
}
