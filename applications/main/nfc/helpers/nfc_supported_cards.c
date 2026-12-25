#include "nfc_supported_cards.h"

#include "../plugins/supported_cards/nfc_supported_card_plugin.h"

#include <flipper_application/flipper_application.h>
#include <flipper_application/plugins/plugin_manager.h>
#include <loader/firmware_api/firmware_api.h>

#include <furi.h>
#include <furi_hal_rtc.h>
#include <path.h>
#include <m-array.h>
#include <storage/filesystem_api_internal.h>
#include <toolbox/crc32_calc.h>
#include <toolbox/version.h>

#define TAG "NfcSupportedCards"

#define NFC_SUPPORTED_CARDS_PLUGINS_PATH  APP_DATA_PATH("plugins")
#define NFC_SUPPORTED_CARDS_PLUGIN_SUFFIX "_parser.fal"

// Must stay outside of the plugins folder: a file without the plugin suffix ends the scan
#define NFC_SUPPORTED_CARDS_INDEX_PATH      APP_DATA_PATH(".plugins.idx")
#define NFC_SUPPORTED_CARDS_INDEX_TEMP_PATH APP_DATA_PATH(".plugins.tmp")
#define NFC_SUPPORTED_CARDS_INDEX_MAX_FILES (128U)

typedef enum {
    NfcSupportedCardsPluginFeatureHasVerify = (1U << 0),
    NfcSupportedCardsPluginFeatureHasRead = (1U << 1),
    NfcSupportedCardsPluginFeatureHasParse = (1U << 2),
} NfcSupportedCardsPluginFeature;

typedef struct {
    FuriString* name;
    NfcProtocol protocol;
    NfcSupportedCardsPluginFeature feature;
} NfcSupportedCardsPluginCache;

ARRAY_DEF(NfcSupportedCardsPluginCache, NfcSupportedCardsPluginCache, M_POD_OPLIST); //-V658

// Result of a full scan, one entry per plugin file in folder order
typedef struct {
    uint32_t firmware_crc;
    uint32_t crc; // Firmware, folder listing and entries
    uint32_t count;
    struct {
        NfcProtocol protocol;
        NfcSupportedCardsPluginFeature feature;
    } entries[NFC_SUPPORTED_CARDS_INDEX_MAX_FILES];
} NfcSupportedCardsIndex;

typedef enum {
    NfcSupportedCardsLoadStateIdle,
    NfcSupportedCardsLoadStateInProgress,
    NfcSupportedCardsLoadStateSuccess,
    NfcSupportedCardsLoadStateFail,
} NfcSupportedCardsLoadState;

typedef struct {
    Storage* storage;
    File* directory;
    char file_name[256];
    FlipperApplication* app;
    uint32_t start_date;
    uint32_t listing_crc;
    bool dates_reliable;
} NfcSupportedCardsLoadContext;

struct NfcSupportedCards {
    CompositeApiResolver* api_resolver;
    NfcSupportedCardsPluginCache_t plugins_cache_arr;
    NfcSupportedCardsLoadState load_state;
    NfcSupportedCardsLoadContext* load_context;
    bool loaded_from_index;
    bool save_index;
    uint32_t listing_crc;
};

NfcSupportedCards* nfc_supported_cards_alloc(CompositeApiResolver* api_resolver) {
    NfcSupportedCards* instance = malloc(sizeof(NfcSupportedCards));
    instance->api_resolver = api_resolver;

    NfcSupportedCardsPluginCache_init(instance->plugins_cache_arr);

    return instance;
}

static void nfc_supported_cards_reset_cache(NfcSupportedCards* instance) {
    NfcSupportedCardsPluginCache_it_t iter;
    for(NfcSupportedCardsPluginCache_it(iter, instance->plugins_cache_arr);
        !NfcSupportedCardsPluginCache_end_p(iter);
        NfcSupportedCardsPluginCache_next(iter)) {
        NfcSupportedCardsPluginCache* plugin_cache = NfcSupportedCardsPluginCache_ref(iter);
        furi_string_free(plugin_cache->name);
    }
    NfcSupportedCardsPluginCache_reset(instance->plugins_cache_arr);
}

static uint32_t nfc_supported_cards_get_firmware_crc(void) {
    const Version* version = version_get();
    const char* strings[] = {
        version_get_githash(version),
        version_get_gitbranch(version),
        version_get_version(version),
        version_get_builddate(version),
        version_get_firmware_origin(version),
    };
    const uint32_t numbers[] = {
        NFC_SUPPORTED_CARD_PLUGIN_API_VERSION, version_get_dirty_flag(version)};

    uint32_t crc = crc32_calc_buffer(0, numbers, sizeof(numbers));
    for(size_t i = 0; i < COUNT_OF(strings); i++) {
        crc = crc32_calc_buffer(crc, strings[i], strlen(strings[i]) + 1);
    }
    return crc;
}

// Current time as storage writes it to a file. The seconds overlap the lowest bit of the minutes,
// so only dates from different 2 minute blocks are always different.
static uint32_t nfc_supported_cards_get_date(void) {
    DateTime now;
    furi_hal_rtc_get_datetime(&now);
    return ((uint32_t)(now.year - 1980) << 25) | now.month << 21 | now.day << 16 | now.hour << 11 |
           now.minute << 5;
}

static NfcSupportedCardsLoadContext* nfc_supported_cards_load_context_alloc(void) {
    NfcSupportedCardsLoadContext* instance = malloc(sizeof(NfcSupportedCardsLoadContext));

    instance->storage = furi_record_open(RECORD_STORAGE);
    instance->directory = storage_file_alloc(instance->storage);

    instance->start_date = nfc_supported_cards_get_date();
    instance->listing_crc = nfc_supported_cards_get_firmware_crc();
    instance->dates_reliable = true;

    if(!storage_dir_open(instance->directory, NFC_SUPPORTED_CARDS_PLUGINS_PATH)) {
        FURI_LOG_D(TAG, "Failed to open directory: %s", NFC_SUPPORTED_CARDS_PLUGINS_PATH);
    }

    return instance;
}

static void nfc_supported_cards_load_context_free(NfcSupportedCardsLoadContext* instance) {
    if(instance->app) {
        flipper_application_free(instance->app);
    }

    storage_dir_close(instance->directory);
    storage_file_free(instance->directory);

    furi_record_close(RECORD_STORAGE);
    free(instance);
}

static const NfcSupportedCardsPlugin* nfc_supported_cards_get_plugin(
    NfcSupportedCardsLoadContext* instance,
    const char* name,
    const ElfApiInterface* api_interface) {
    furi_assert(instance);
    furi_assert(name);

    const NfcSupportedCardsPlugin* plugin = NULL;
    FuriString* plugin_path = furi_string_alloc_printf(
        "%s/%s%s", NFC_SUPPORTED_CARDS_PLUGINS_PATH, name, NFC_SUPPORTED_CARDS_PLUGIN_SUFFIX);
    do {
        if(instance->app) flipper_application_free(instance->app);
        instance->app = flipper_application_alloc(instance->storage, api_interface);

        if(flipper_application_preload(instance->app, furi_string_get_cstr(plugin_path)) !=
           FlipperApplicationPreloadStatusSuccess)
            break;
        if(!flipper_application_is_plugin(instance->app)) break;
        if(flipper_application_map_to_memory(instance->app) != FlipperApplicationLoadStatusSuccess)
            break;
        const FlipperAppPluginDescriptor* descriptor =
            flipper_application_plugin_get_descriptor(instance->app);

        if(descriptor == NULL) break;

        if(strcmp(descriptor->appid, NFC_SUPPORTED_CARD_PLUGIN_APP_ID) != 0) break;
        if(descriptor->ep_api_version != NFC_SUPPORTED_CARD_PLUGIN_API_VERSION) break;

        plugin = descriptor->entry_point;
    } while(false);
    furi_string_free(plugin_path);

    return plugin;
}

static bool nfc_supported_cards_get_next_file(NfcSupportedCardsLoadContext* instance) {
    FileInfo file_info;

    if(!storage_file_is_open(instance->directory)) return false;
    if(!storage_dir_read(
           instance->directory, &file_info, instance->file_name, sizeof(instance->file_name)))
        return false;

    const size_t suffix_len = strlen(NFC_SUPPORTED_CARDS_PLUGIN_SUFFIX);
    const size_t file_name_len = strlen(instance->file_name);

    const uint32_t date = instance->directory->timestamp;
    const uint32_t numbers[] = {file_info.size, file_info.flags, date};
    instance->listing_crc = crc32_calc_buffer(instance->listing_crc, numbers, sizeof(numbers));
    instance->listing_crc =
        crc32_calc_buffer(instance->listing_crc, instance->file_name, file_name_len + 1);
    // Year 0 is 1980, the date of files unpacked from an archive without dates.
    // A file from before the start always gets another date when it is written again.
    if((date >> 25) == 0 || (date >> 6) >= (instance->start_date >> 6)) {
        instance->dates_reliable = false;
    }

    if(file_name_len <= suffix_len) return false;

    size_t suffix_start_pos = file_name_len - suffix_len;
    if(memcmp(
           &instance->file_name[suffix_start_pos],
           NFC_SUPPORTED_CARDS_PLUGIN_SUFFIX,
           suffix_len) != 0) //-V1051
        return false;

    // Trim suffix from file_name to save memory. The suffix will be concatenated on plugin load.
    instance->file_name[suffix_start_pos] = '\0';

    return true;
}

static NfcSupportedCardsPluginFeature
    nfc_supported_cards_get_feature(const NfcSupportedCardsPlugin* plugin) {
    NfcSupportedCardsPluginFeature feature = 0;
    if(plugin->verify) feature |= NfcSupportedCardsPluginFeatureHasVerify;
    if(plugin->read) feature |= NfcSupportedCardsPluginFeatureHasRead;
    if(plugin->parse) feature |= NfcSupportedCardsPluginFeatureHasParse;
    return feature;
}

static void nfc_supported_cards_add_to_cache(
    NfcSupportedCards* instance,
    NfcProtocol protocol,
    NfcSupportedCardsPluginFeature feature) {
    NfcSupportedCardsPluginCache plugin_cache = {
        .name = furi_string_alloc_set(instance->load_context->file_name),
        .protocol = protocol,
        .feature = feature,
    };
    NfcSupportedCardsPluginCache_push_back(instance->plugins_cache_arr, plugin_cache);
}

static void nfc_supported_cards_scan_plugins(NfcSupportedCards* instance) {
    NfcSupportedCardsLoadContext* load_context = instance->load_context;
    const ElfApiInterface* api_interface = composite_api_resolver_get(instance->api_resolver);
    bool all_loaded = true;

    nfc_supported_cards_reset_cache(instance);

    while(nfc_supported_cards_get_next_file(load_context)) {
        const NfcSupportedCardsPlugin* plugin =
            nfc_supported_cards_get_plugin(load_context, load_context->file_name, api_interface);
        if(plugin) {
            nfc_supported_cards_add_to_cache(
                instance, plugin->protocol, nfc_supported_cards_get_feature(plugin));
        } else {
            all_loaded = false;
        }
    }

    // A plugin that did not load may load next time, for example when more memory is free
    instance->save_index = all_loaded && load_context->dates_reliable;
    instance->loaded_from_index = false;
    instance->listing_crc = load_context->listing_crc;
}

static bool nfc_supported_cards_load_from_index(NfcSupportedCards* instance) {
    NfcSupportedCardsLoadContext* load_context = instance->load_context;
    const uint32_t firmware_crc = load_context->listing_crc;
    NfcSupportedCardsIndex* index = malloc(sizeof(NfcSupportedCardsIndex));
    File* file = storage_file_alloc(load_context->storage);
    size_t size = 0;

    if(storage_file_open(file, NFC_SUPPORTED_CARDS_INDEX_PATH, FSAM_READ, FSOM_OPEN_EXISTING)) {
        size = storage_file_read(file, index, sizeof(NfcSupportedCardsIndex));
    }
    storage_file_free(file);

    if(size >= offsetof(NfcSupportedCardsIndex, entries) && index->firmware_crc == firmware_crc &&
       index->count <= NFC_SUPPORTED_CARDS_INDEX_MAX_FILES &&
       size == offsetof(NfcSupportedCardsIndex, entries[index->count])) {
        size_t count = 0;
        while(nfc_supported_cards_get_next_file(load_context) && count++ < index->count) {
            nfc_supported_cards_add_to_cache(
                instance, index->entries[count - 1].protocol, index->entries[count - 1].feature);
        }

        instance->loaded_from_index =
            count == index->count &&
            index->crc ==
                crc32_calc_buffer(
                    load_context->listing_crc, index->entries, count * sizeof(index->entries[0]));
        if(!instance->loaded_from_index) {
            // Start again from the first file
            nfc_supported_cards_load_context_free(load_context);
            instance->load_context = nfc_supported_cards_load_context_alloc();
        }
    }

    free(index);
    return instance->loaded_from_index;
}

static void nfc_supported_cards_save_index(NfcSupportedCards* instance) {
    const size_t count = NfcSupportedCardsPluginCache_size(instance->plugins_cache_arr);
    if(!instance->save_index || count == 0 || count > NFC_SUPPORTED_CARDS_INDEX_MAX_FILES) return;

    // Storage can report a read error as the end of the folder, so the scan may have missed files.
    // List the folder again and only save if nothing is different.
    NfcSupportedCardsLoadContext* load_context = nfc_supported_cards_load_context_alloc();
    const uint32_t firmware_crc = load_context->listing_crc;
    while(nfc_supported_cards_get_next_file(load_context))
        ;

    if(load_context->listing_crc == instance->listing_crc) {
        NfcSupportedCardsIndex* index = malloc(sizeof(NfcSupportedCardsIndex));
        for(size_t i = 0; i < count; i++) {
            const NfcSupportedCardsPluginCache* plugin_cache =
                NfcSupportedCardsPluginCache_cget(instance->plugins_cache_arr, i);
            index->entries[i].protocol = plugin_cache->protocol;
            index->entries[i].feature = plugin_cache->feature;
        }
        index->firmware_crc = firmware_crc;
        index->crc = crc32_calc_buffer(
            instance->listing_crc, index->entries, count * sizeof(index->entries[0]));
        index->count = count;

        const size_t size = offsetof(NfcSupportedCardsIndex, entries[count]);
        const char* temp_path = NFC_SUPPORTED_CARDS_INDEX_TEMP_PATH;
        File* file = storage_file_alloc(load_context->storage);
        bool saved = storage_file_open(file, temp_path, FSAM_WRITE, FSOM_CREATE_ALWAYS) &&
                     storage_file_write(file, index, size) == size;
        saved = storage_file_close(file) && saved;
        storage_file_free(file);
        free(index);

        if(!saved ||
           storage_common_rename(
               load_context->storage, temp_path, NFC_SUPPORTED_CARDS_INDEX_PATH) != FSE_OK) {
            FURI_LOG_W(TAG, "Failed to save plugin index");
            storage_common_remove(load_context->storage, temp_path);
        }
    }

    nfc_supported_cards_load_context_free(load_context);
}

void nfc_supported_cards_free(NfcSupportedCards* instance) {
    furi_assert(instance);

    nfc_supported_cards_save_index(instance);

    nfc_supported_cards_reset_cache(instance);
    NfcSupportedCardsPluginCache_clear(instance->plugins_cache_arr);

    free(instance);
}

void nfc_supported_cards_load_cache(NfcSupportedCards* instance) {
    furi_assert(instance);

    do {
        if((instance->load_state == NfcSupportedCardsLoadStateSuccess) ||
           (instance->load_state == NfcSupportedCardsLoadStateFail))
            break;

        instance->load_context = nfc_supported_cards_load_context_alloc();

        if(!nfc_supported_cards_load_from_index(instance)) {
            nfc_supported_cards_scan_plugins(instance);
        }

        nfc_supported_cards_load_context_free(instance->load_context);

        size_t plugins_loaded = NfcSupportedCardsPluginCache_size(instance->plugins_cache_arr);
        if(plugins_loaded == 0) {
            FURI_LOG_D(TAG, "Plugins not found");
            instance->load_state = NfcSupportedCardsLoadStateFail;
        } else {
            FURI_LOG_D(TAG, "Loaded %zu plugins", plugins_loaded);
            instance->load_state = NfcSupportedCardsLoadStateSuccess;
        }

    } while(false);
}

// If a loaded plugin is not what the index says, drop the index and scan all plugins again.
// The caller has to start over. This happens only once, the new list is not from the index.
static bool nfc_supported_cards_fix_wrong_index(
    NfcSupportedCards* instance,
    const NfcSupportedCardsPluginCache* plugin_cache,
    const NfcSupportedCardsPlugin* plugin) {
    if(!instance->loaded_from_index) return false;
    if(plugin->protocol == plugin_cache->protocol &&
       nfc_supported_cards_get_feature(plugin) == plugin_cache->feature)
        return false;

    FURI_LOG_W(TAG, "Plugin index is wrong");
    storage_common_remove(instance->load_context->storage, NFC_SUPPORTED_CARDS_INDEX_PATH);
    nfc_supported_cards_scan_plugins(instance);
    return true;
}

bool nfc_supported_cards_read(NfcSupportedCards* instance, NfcDevice* device, Nfc* nfc) {
    furi_assert(instance);
    furi_assert(device);
    furi_assert(nfc);

    bool card_read = false;
    bool start_over = false;
    NfcProtocol protocol = nfc_device_get_protocol(device);

    do {
        if(instance->load_state != NfcSupportedCardsLoadStateSuccess) break;

        instance->load_context = nfc_supported_cards_load_context_alloc();

        NfcSupportedCardsPluginCache_it_t iter;
        for(NfcSupportedCardsPluginCache_it(iter, instance->plugins_cache_arr);
            !NfcSupportedCardsPluginCache_end_p(iter);
            NfcSupportedCardsPluginCache_next(iter)) {
            NfcSupportedCardsPluginCache* plugin_cache = NfcSupportedCardsPluginCache_ref(iter);
            if(plugin_cache->protocol != protocol) continue;
            if((plugin_cache->feature & NfcSupportedCardsPluginFeatureHasRead) == 0) continue;

            const ElfApiInterface* api_interface =
                composite_api_resolver_get(instance->api_resolver);
            const NfcSupportedCardsPlugin* plugin = nfc_supported_cards_get_plugin(
                instance->load_context, furi_string_get_cstr(plugin_cache->name), api_interface);
            if(plugin == NULL) continue;

            start_over = nfc_supported_cards_fix_wrong_index(instance, plugin_cache, plugin);
            if(start_over) break;

            if(plugin->verify) {
                if(!plugin->verify(nfc)) continue;
            }

            if(plugin->read) {
                if(plugin->read(nfc, device)) {
                    card_read = true;
                    break;
                }
            }
        }

        nfc_supported_cards_load_context_free(instance->load_context);
    } while(false);

    if(start_over) return nfc_supported_cards_read(instance, device, nfc);

    return card_read;
}

bool nfc_supported_cards_parse(
    NfcSupportedCards* instance,
    NfcDevice* device,
    FuriString* parsed_data) {
    furi_assert(instance);
    furi_assert(device);
    furi_assert(parsed_data);

    bool card_parsed = false;
    bool start_over = false;
    const size_t parsed_data_len = furi_string_size(parsed_data);
    NfcProtocol protocol = nfc_device_get_protocol(device);

    do {
        if(instance->load_state != NfcSupportedCardsLoadStateSuccess) break;

        instance->load_context = nfc_supported_cards_load_context_alloc();

        NfcSupportedCardsPluginCache_it_t iter;
        for(NfcSupportedCardsPluginCache_it(iter, instance->plugins_cache_arr);
            !NfcSupportedCardsPluginCache_end_p(iter);
            NfcSupportedCardsPluginCache_next(iter)) {
            NfcSupportedCardsPluginCache* plugin_cache = NfcSupportedCardsPluginCache_ref(iter);
            if(plugin_cache->protocol != protocol) continue;
            if((plugin_cache->feature & NfcSupportedCardsPluginFeatureHasParse) == 0) continue;

            const ElfApiInterface* api_interface =
                composite_api_resolver_get(instance->api_resolver);
            const NfcSupportedCardsPlugin* plugin = nfc_supported_cards_get_plugin(
                instance->load_context, furi_string_get_cstr(plugin_cache->name), api_interface);
            if(plugin == NULL) continue;

            start_over = nfc_supported_cards_fix_wrong_index(instance, plugin_cache, plugin);
            if(start_over) break;

            if(plugin->parse) {
                if(plugin->parse(device, parsed_data)) {
                    card_parsed = true;
                    break;
                }
            }
        }

        nfc_supported_cards_load_context_free(instance->load_context);
    } while(false);

    if(start_over) {
        furi_string_left(parsed_data, parsed_data_len);
        return nfc_supported_cards_parse(instance, device, parsed_data);
    }

    return card_parsed;
}
