#include "nfc_supported_cards.h"

#include "../plugins/supported_cards/nfc_supported_card_plugin.h"

#include <flipper_application/flipper_application.h>
#include <flipper_application/plugins/plugin_manager.h>
#include <loader/firmware_api/firmware_api.h>

#include <furi.h>
#include <path.h>
#include <m-array.h>
#include <toolbox/crc32_calc.h>
#include <toolbox/version.h>

#define TAG "NfcSupportedCards"

#define NFC_SUPPORTED_CARDS_PLUGINS_PATH  APP_DATA_PATH("plugins")
#define NFC_SUPPORTED_CARDS_PLUGIN_SUFFIX "_parser.fal"

// Must stay outside of the plugins folder: a file without the plugin suffix ends the scan
#define NFC_SUPPORTED_CARDS_INDEX_PATH      APP_DATA_PATH(".plugins.idx")
#define NFC_SUPPORTED_CARDS_INDEX_TEMP_PATH APP_DATA_PATH(".plugins.tmp")
#define NFC_SUPPORTED_CARDS_INDEX_MAGIC     (0x3149504EUL) // "NPI1"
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

// Plugin could not be loaded, the reason may be temporary: try again every time
#define NFC_SUPPORTED_CARDS_INDEX_UNKNOWN (0xFFU)

typedef struct {
    NfcProtocol protocol;
    uint8_t feature;
} NfcSupportedCardsIndexEntry;

// Remembers what a full scan found, one entry per plugin file in folder order.
// The CRC covers the firmware build, the folder listing and the entries.
typedef struct {
    uint32_t magic;
    uint32_t crc;
    uint32_t count;
    NfcSupportedCardsIndexEntry entries[NFC_SUPPORTED_CARDS_INDEX_MAX_FILES];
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
} NfcSupportedCardsLoadContext;

struct NfcSupportedCards {
    CompositeApiResolver* api_resolver;
    NfcSupportedCardsPluginCache_t plugins_cache_arr;
    NfcSupportedCardsLoadState load_state;
    NfcSupportedCardsLoadContext* load_context;
    bool loaded_from_index;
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

void nfc_supported_cards_free(NfcSupportedCards* instance) {
    furi_assert(instance);

    nfc_supported_cards_reset_cache(instance);
    NfcSupportedCardsPluginCache_clear(instance->plugins_cache_arr);

    free(instance);
}

static void nfc_supported_cards_open_directory(NfcSupportedCardsLoadContext* instance) {
    if(!storage_dir_open(instance->directory, NFC_SUPPORTED_CARDS_PLUGINS_PATH)) {
        FURI_LOG_D(TAG, "Failed to open directory: %s", NFC_SUPPORTED_CARDS_PLUGINS_PATH);
    }
}

static void nfc_supported_cards_reopen_directory(NfcSupportedCardsLoadContext* instance) {
    storage_dir_close(instance->directory);
    nfc_supported_cards_open_directory(instance);
}

static NfcSupportedCardsLoadContext* nfc_supported_cards_load_context_alloc(void) {
    NfcSupportedCardsLoadContext* instance = malloc(sizeof(NfcSupportedCardsLoadContext));

    instance->storage = furi_record_open(RECORD_STORAGE);
    instance->directory = storage_file_alloc(instance->storage);

    nfc_supported_cards_open_directory(instance);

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

static uint32_t nfc_supported_cards_index_crc_string(uint32_t crc, const char* string) {
    return crc32_calc_buffer(crc, string, strlen(string) + 1);
}

// Everything besides the plugin files that can change the result of a scan
static uint32_t nfc_supported_cards_index_key(const ElfApiInterface* api_interface) {
    const Version* version = version_get();
    const uint32_t numbers[] = {
        NFC_SUPPORTED_CARD_PLUGIN_API_VERSION,
        api_interface->api_version_major,
        api_interface->api_version_minor,
        version_get_target(version),
        version_get_dirty_flag(version),
    };

    uint32_t key = crc32_calc_buffer(0, numbers, sizeof(numbers));
    key = nfc_supported_cards_index_crc_string(key, version_get_githash(version));
    key = nfc_supported_cards_index_crc_string(key, version_get_gitbranch(version));
    key = nfc_supported_cards_index_crc_string(key, version_get_version(version));
    key = nfc_supported_cards_index_crc_string(key, version_get_builddate(version));
    key = nfc_supported_cards_index_crc_string(key, version_get_firmware_origin(version));
    key = nfc_supported_cards_index_crc_string(key, version_get_git_origin(version));
    return key;
}

static uint32_t
    nfc_supported_cards_index_get_crc(const NfcSupportedCardsIndex* index, uint32_t key) {
    return crc32_calc_buffer(key, index->entries, index->count * sizeof(index->entries[0]));
}

static bool nfc_supported_cards_index_read(Storage* storage, NfcSupportedCardsIndex* index) {
    File* file = storage_file_alloc(storage);
    size_t size = 0;

    if(storage_file_open(file, NFC_SUPPORTED_CARDS_INDEX_PATH, FSAM_READ, FSOM_OPEN_EXISTING)) {
        size = storage_file_read(file, index, sizeof(NfcSupportedCardsIndex));
    }
    storage_file_free(file);

    return size >= offsetof(NfcSupportedCardsIndex, entries) &&
           index->magic == NFC_SUPPORTED_CARDS_INDEX_MAGIC &&
           index->count <= NFC_SUPPORTED_CARDS_INDEX_MAX_FILES &&
           size == offsetof(NfcSupportedCardsIndex, entries) +
                       index->count * sizeof(index->entries[0]);
}

static void
    nfc_supported_cards_index_write(Storage* storage, NfcSupportedCardsIndex* index, uint32_t key) {
    index->magic = NFC_SUPPORTED_CARDS_INDEX_MAGIC;
    index->crc = nfc_supported_cards_index_get_crc(index, key);

    const size_t size =
        offsetof(NfcSupportedCardsIndex, entries) + index->count * sizeof(index->entries[0]);
    File* file = storage_file_alloc(storage);
    bool success =
        storage_file_open(
            file, NFC_SUPPORTED_CARDS_INDEX_TEMP_PATH, FSAM_WRITE, FSOM_CREATE_ALWAYS) &&
        storage_file_write(file, index, size) == size;
    success = storage_file_close(file) && success;
    storage_file_free(file);

    if(!success ||
       storage_common_rename(
           storage, NFC_SUPPORTED_CARDS_INDEX_TEMP_PATH, NFC_SUPPORTED_CARDS_INDEX_PATH) !=
           FSE_OK) {
        FURI_LOG_W(TAG, "Failed to save plugin index");
        storage_common_remove(storage, NFC_SUPPORTED_CARDS_INDEX_TEMP_PATH);
    }
}

static NfcSupportedCardsIndexEntry
    nfc_supported_cards_describe_plugin(const NfcSupportedCardsPlugin* plugin) {
    NfcSupportedCardsIndexEntry entry = {.feature = NFC_SUPPORTED_CARDS_INDEX_UNKNOWN};

    if(plugin) {
        entry.protocol = plugin->protocol;
        entry.feature = 0;
        if(plugin->verify) entry.feature |= NfcSupportedCardsPluginFeatureHasVerify;
        if(plugin->read) entry.feature |= NfcSupportedCardsPluginFeatureHasRead;
        if(plugin->parse) entry.feature |= NfcSupportedCardsPluginFeatureHasParse;
    }

    return entry;
}

static void nfc_supported_cards_add_to_cache(
    NfcSupportedCards* instance,
    const char* name,
    const NfcSupportedCardsIndexEntry* entry) {
    NfcSupportedCardsPluginCache plugin_cache = {
        .name = furi_string_alloc_set(name),
        .protocol = entry->protocol,
        .feature = entry->feature,
    };
    NfcSupportedCardsPluginCache_push_back(instance->plugins_cache_arr, plugin_cache);
}

// Everything that was read from the folder is added to the key
static bool
    nfc_supported_cards_get_next_file(NfcSupportedCardsLoadContext* instance, uint32_t* key) {
    FileInfo file_info;

    if(!storage_file_is_open(instance->directory)) return false;
    if(!storage_dir_read(
           instance->directory, &file_info, instance->file_name, sizeof(instance->file_name)))
        return false;

    *key = nfc_supported_cards_index_crc_string(*key, instance->file_name);
    *key = crc32_calc_buffer(*key, &file_info.size, sizeof(file_info.size));
    *key = crc32_calc_buffer(*key, &file_info.flags, sizeof(file_info.flags));

    const size_t suffix_len = strlen(NFC_SUPPORTED_CARDS_PLUGIN_SUFFIX);
    const size_t file_name_len = strlen(instance->file_name);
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

// Storage can report a read error as the end of the folder, so a scan may have missed files
// without noticing. List the folder again and compare before the result is saved.
static bool
    nfc_supported_cards_is_listing_complete(NfcSupportedCards* instance, uint32_t expected_key) {
    NfcSupportedCardsLoadContext* load_context = instance->load_context;
    uint32_t key =
        nfc_supported_cards_index_key(composite_api_resolver_get(instance->api_resolver));

    nfc_supported_cards_reopen_directory(load_context);
    while(nfc_supported_cards_get_next_file(load_context, &key))
        ;

    const FS_Error error = storage_file_get_error(load_context->directory);
    return key == expected_key && (error == FSE_OK || error == FSE_NOT_EXIST);
}

static void nfc_supported_cards_scan_plugins(NfcSupportedCards* instance) {
    NfcSupportedCardsLoadContext* load_context = instance->load_context;
    const ElfApiInterface* api_interface = composite_api_resolver_get(instance->api_resolver);
    NfcSupportedCardsIndex* index = malloc(sizeof(NfcSupportedCardsIndex));

    nfc_supported_cards_reset_cache(instance);
    instance->loaded_from_index = false;

    uint32_t key = nfc_supported_cards_index_key(api_interface);
    while(nfc_supported_cards_get_next_file(load_context, &key)) {
        const NfcSupportedCardsPlugin* plugin =
            nfc_supported_cards_get_plugin(load_context, load_context->file_name, api_interface);
        const NfcSupportedCardsIndexEntry entry = nfc_supported_cards_describe_plugin(plugin);

        if(index->count < NFC_SUPPORTED_CARDS_INDEX_MAX_FILES) {
            index->entries[index->count] = entry;
        }
        index->count++;

        if(plugin) {
            nfc_supported_cards_add_to_cache(instance, load_context->file_name, &entry);
        }
    }

    if(index->count <= NFC_SUPPORTED_CARDS_INDEX_MAX_FILES &&
       !NfcSupportedCardsPluginCache_empty_p(instance->plugins_cache_arr) &&
       nfc_supported_cards_is_listing_complete(instance, key)) {
        nfc_supported_cards_index_write(load_context->storage, index, key);
    }

    free(index);
}

static void nfc_supported_cards_load_unknown_plugins(
    NfcSupportedCards* instance,
    NfcSupportedCardsIndex* index,
    uint32_t key) {
    const ElfApiInterface* api_interface = composite_api_resolver_get(instance->api_resolver);
    bool index_changed = false;

    NfcSupportedCardsPluginCache_it_t iter;
    NfcSupportedCardsPluginCache_it(iter, instance->plugins_cache_arr);
    for(size_t i = 0; i < index->count; i++) {
        NfcSupportedCardsPluginCache* plugin_cache = NfcSupportedCardsPluginCache_ref(iter);

        if(index->entries[i].feature == NFC_SUPPORTED_CARDS_INDEX_UNKNOWN) {
            const NfcSupportedCardsPlugin* plugin = nfc_supported_cards_get_plugin(
                instance->load_context, furi_string_get_cstr(plugin_cache->name), api_interface);

            if(plugin == NULL) {
                furi_string_free(plugin_cache->name);
                NfcSupportedCardsPluginCache_remove(instance->plugins_cache_arr, iter);
                continue;
            }

            index->entries[i] = nfc_supported_cards_describe_plugin(plugin);
            plugin_cache->protocol = index->entries[i].protocol;
            plugin_cache->feature = index->entries[i].feature;
            index_changed = true;
        }

        NfcSupportedCardsPluginCache_next(iter);
    }

    if(index_changed) {
        nfc_supported_cards_index_write(instance->load_context->storage, index, key);
    }
}

static bool nfc_supported_cards_load_from_index(NfcSupportedCards* instance) {
    NfcSupportedCardsLoadContext* load_context = instance->load_context;
    NfcSupportedCardsIndex* index = malloc(sizeof(NfcSupportedCardsIndex));
    bool success = false;

    if(nfc_supported_cards_index_read(load_context->storage, index)) {
        uint32_t key =
            nfc_supported_cards_index_key(composite_api_resolver_get(instance->api_resolver));
        size_t count = 0;
        while(nfc_supported_cards_get_next_file(load_context, &key)) {
            if(count++ == index->count) break;
            nfc_supported_cards_add_to_cache(
                instance, load_context->file_name, &index->entries[count - 1]);
        }

        success = count == index->count &&
                  index->crc == nfc_supported_cards_index_get_crc(index, key);
        if(success) {
            nfc_supported_cards_load_unknown_plugins(instance, index, key);
        } else {
            FURI_LOG_D(TAG, "Plugin index is outdated");
            nfc_supported_cards_reopen_directory(load_context);
        }
    }

    free(index);
    instance->loaded_from_index = success;
    return success;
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

// Load the next plugin that has the feature. If it is not what the index promised, the index is
// dropped, all plugins are scanned again and the search starts over. This can only happen once,
// because the new list does not come from the index.
static const NfcSupportedCardsPlugin* nfc_supported_cards_load_next_plugin(
    NfcSupportedCards* instance,
    NfcProtocol protocol,
    NfcSupportedCardsPluginFeature feature,
    size_t* position,
    bool* restarted) {
    const ElfApiInterface* api_interface = composite_api_resolver_get(instance->api_resolver);
    *restarted = false;

    while(*position < NfcSupportedCardsPluginCache_size(instance->plugins_cache_arr)) {
        const NfcSupportedCardsPluginCache* plugin_cache =
            NfcSupportedCardsPluginCache_cget(instance->plugins_cache_arr, (*position)++);
        if(plugin_cache->protocol != protocol) continue;
        if((plugin_cache->feature & feature) == 0) continue;

        const NfcSupportedCardsPlugin* plugin = nfc_supported_cards_get_plugin(
            instance->load_context, furi_string_get_cstr(plugin_cache->name), api_interface);
        if(plugin == NULL) continue;

        if(!instance->loaded_from_index) return plugin;

        const NfcSupportedCardsIndexEntry actual = nfc_supported_cards_describe_plugin(plugin);
        if(actual.protocol == plugin_cache->protocol && actual.feature == plugin_cache->feature) {
            return plugin;
        }

        FURI_LOG_W(TAG, "Plugin index is wrong, scanning again");
        storage_common_remove(instance->load_context->storage, NFC_SUPPORTED_CARDS_INDEX_PATH);
        nfc_supported_cards_scan_plugins(instance);
        *position = 0;
        *restarted = true;
    }

    return NULL;
}

bool nfc_supported_cards_read(NfcSupportedCards* instance, NfcDevice* device, Nfc* nfc) {
    furi_assert(instance);
    furi_assert(device);
    furi_assert(nfc);

    bool card_read = false;
    NfcProtocol protocol = nfc_device_get_protocol(device);

    do {
        if(instance->load_state != NfcSupportedCardsLoadStateSuccess) break;

        instance->load_context = nfc_supported_cards_load_context_alloc();

        const NfcSupportedCardsPlugin* plugin;
        size_t position = 0;
        bool restarted;
        while((
            plugin = nfc_supported_cards_load_next_plugin(
                instance, protocol, NfcSupportedCardsPluginFeatureHasRead, &position, &restarted))) {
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
    NfcProtocol protocol = nfc_device_get_protocol(device);

    do {
        if(instance->load_state != NfcSupportedCardsLoadStateSuccess) break;

        instance->load_context = nfc_supported_cards_load_context_alloc();

        const NfcSupportedCardsPlugin* plugin;
        const size_t parsed_data_len = furi_string_size(parsed_data);
        size_t position = 0;
        bool restarted;
        while(
            (plugin = nfc_supported_cards_load_next_plugin(
                 instance,
                 protocol,
                 NfcSupportedCardsPluginFeatureHasParse,
                 &position,
                 &restarted))) {
            // Drop leftovers of plugins that are about to run again
            if(restarted) furi_string_left(parsed_data, parsed_data_len);

            if(plugin->parse) {
                if(plugin->parse(device, parsed_data)) {
                    card_parsed = true;
                    break;
                }
            }
        }

        nfc_supported_cards_load_context_free(instance->load_context);
    } while(false);

    return card_parsed;
}
