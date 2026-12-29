#include "archive_favorites.h"
#include "archive_files.h"
#include "archive_apps.h"
#include "archive_browser.h"

#include <dialogs/dialogs.h>

#define ARCHIVE_FAV_FILE_BUF_LEN 512

typedef struct {
    Storage* storage;
    File* file;
    bool is_leftover;
    bool failed;
} ArchiveFavoritesTemp;

static void archive_favorites_temp_init(ArchiveFavoritesTemp* temp, Storage* storage) {
    FileInfo file_info;
    FS_Error error = storage_common_stat(storage, ARCHIVE_FAV_TEMP_PATH, &file_info);

    temp->storage = storage;
    temp->file = storage_file_alloc(storage);
    // Interrupted save can leave entries here that are nowhere else
    temp->is_leftover = error == FSE_OK ? file_info.size > 0 : error != FSE_NOT_EXIST;
    temp->failed = false;
}

static void archive_favorites_temp_append(ArchiveFavoritesTemp* temp, const char* path) {
    if(temp->failed) return;

    FuriString* line = furi_string_alloc_printf("%s\n", path);
    size_t size = furi_string_size(line);

    // Full SD card is not an error, it only writes less
    temp->failed =
        (!storage_file_is_open(temp->file) &&
         !storage_file_open(temp->file, ARCHIVE_FAV_TEMP_PATH, FSAM_WRITE, FSOM_OPEN_APPEND)) ||
        storage_file_write(temp->file, furi_string_get_cstr(line), size) != size;

    furi_string_free(line);
}

// Old favorites are removed only when all of the new ones are on the SD card
static void archive_favorites_temp_finish(ArchiveFavoritesTemp* temp, FS_Error read_error) {
    if(storage_file_is_open(temp->file) && !storage_file_close(temp->file)) temp->failed = true;
    storage_file_free(temp->file);

    if(!temp->failed && (read_error == FSE_OK || read_error == FSE_NOT_EXIST)) {
        storage_common_remove(temp->storage, ARCHIVE_FAV_PATH);
        FS_Error error =
            storage_common_rename(temp->storage, ARCHIVE_FAV_TEMP_PATH, ARCHIVE_FAV_PATH);
        // Old favorites are still there, after any other error temp file can be the only copy
        if(error == FSE_EXIST) storage_common_remove(temp->storage, ARCHIVE_FAV_TEMP_PATH);
    } else if(!temp->is_leftover && storage_file_exists(temp->storage, ARCHIVE_FAV_PATH)) {
        storage_common_remove(temp->storage, ARCHIVE_FAV_TEMP_PATH);
    }
}

// Goes through the lines of the favorites, can write them to the temp file for a new list
typedef struct {
    Storage* storage;
    File* file;
    FuriString* line;
    bool is_open;
    bool is_rewrite;
    ArchiveFavoritesTemp temp;
    size_t size;
    size_t position;
    uint8_t buffer[ARCHIVE_FAV_FILE_BUF_LEN];
} ArchiveFavoritesReader;

static ArchiveFavoritesReader* archive_favorites_reader_alloc(bool is_rewrite) {
    ArchiveFavoritesReader* reader = malloc(sizeof(ArchiveFavoritesReader));
    reader->storage = furi_record_open(RECORD_STORAGE);
    reader->file = storage_file_alloc(reader->storage);
    reader->line = furi_string_alloc();
    reader->is_rewrite = is_rewrite;
    if(is_rewrite) archive_favorites_temp_init(&reader->temp, reader->storage);
    reader->is_open =
        storage_file_open(reader->file, ARCHIVE_FAV_PATH, FSAM_READ, FSOM_OPEN_EXISTING);
    return reader;
}

// Returns true if there were favorites to read
static bool archive_favorites_reader_free(ArchiveFavoritesReader* reader) {
    bool is_open = reader->is_open;
    FS_Error read_error = storage_file_get_error(reader->file);
    storage_file_close(reader->file);
    if(reader->is_rewrite) archive_favorites_temp_finish(&reader->temp, read_error);
    storage_file_free(reader->file);
    furi_record_close(RECORD_STORAGE);
    furi_string_free(reader->line);
    free(reader);
    return is_open;
}

static bool archive_favorites_read_line(ArchiveFavoritesReader* reader) {
    furi_string_reset(reader->line);

    while(true) {
        while(reader->position < reader->size) {
            char c = reader->buffer[reader->position++];
            if(c == '\n') return true;
            furi_string_push_back(reader->line, c);
        }

        reader->position = 0;
        reader->size = storage_file_read(reader->file, reader->buffer, ARCHIVE_FAV_FILE_BUF_LEN);
        if(storage_file_get_error(reader->file) != FSE_OK || reader->size == 0) {
            reader->size = 0;
            return false;
        }
    }
}

// Next line that is not empty, NULL at the end
static const char* archive_favorites_reader_next(ArchiveFavoritesReader* reader) {
    if(!reader->is_open) return NULL;

    do {
        if(!archive_favorites_read_line(reader)) return NULL;
    } while(!furi_string_size(reader->line));

    return furi_string_get_cstr(reader->line);
}

static bool archive_favorites_is_app(const char* path) {
    return strncmp(path, "/app:", strlen("/app:")) == 0;
}

uint16_t archive_favorites_count(void* context) {
    furi_assert(context);

    ArchiveFavoritesReader* reader = archive_favorites_reader_alloc(false);
    uint16_t lines = 0;

    while(archive_favorites_reader_next(reader)) {
        ++lines;
    }

    archive_favorites_reader_free(reader);

    return lines;
}

static bool archive_favourites_rescan(void) {
    ArchiveFavoritesReader* reader = archive_favorites_reader_alloc(true);
    const char* path;

    while((path = archive_favorites_reader_next(reader))) {
        if(archive_favorites_is_app(path) ? archive_app_is_available(NULL, path) :
                                            storage_file_exists(reader->storage, path)) {
            archive_favorites_temp_append(&reader->temp, path);
        }
    }

    return archive_favorites_reader_free(reader);
}

bool archive_favorites_read(void* context) {
    furi_assert(context);

    ArchiveBrowserView* browser = context;
    FileInfo file_info;
    bool need_refresh = false;
    uint16_t file_count = 0;

    archive_file_array_rm_all(browser);

    ArchiveFavoritesReader* reader = archive_favorites_reader_alloc(false);
    const char* path;

    while((path = archive_favorites_reader_next(reader))) {
        if(archive_favorites_is_app(path)) {
            if(!archive_app_is_available(browser, path)) {
                need_refresh = true;
                continue;
            }
            archive_add_app_item(browser, path);
        } else {
            if(storage_common_stat(reader->storage, path, &file_info) != FSE_OK) {
                need_refresh = true;
                continue;
            }
            archive_add_file_item(browser, file_info_is_dir(&file_info), path);
        }
        file_count++;
    }

    bool result = archive_favorites_reader_free(reader);

    archive_set_item_count(browser, file_count);

    if(need_refresh) { //-V547
        archive_favourites_rescan();
    }

    return result;
}

// Writes all favorites except one, which gets a new path or is left out
static bool archive_favorites_replace(const FuriString* old_path, const char* new_path) {
    ArchiveFavoritesReader* reader = archive_favorites_reader_alloc(true);
    const char* path;

    while((path = archive_favorites_reader_next(reader))) {
        if(furi_string_equal(reader->line, old_path)) path = new_path;
        if(path) archive_favorites_temp_append(&reader->temp, path);
    }

    return archive_favorites_reader_free(reader);
}

bool archive_favorites_delete(const char* format, ...) {
    va_list args;
    va_start(args, format);
    FuriString* filename = furi_string_alloc_vprintf(format, args);
    va_end(args);

    bool result = archive_favorites_replace(filename, NULL);

    furi_string_free(filename);

    return result;
}

bool archive_is_favorite(const char* format, ...) {
    va_list args;
    va_start(args, format);
    FuriString* filename = furi_string_alloc_vprintf(format, args);
    va_end(args);

    ArchiveFavoritesReader* reader = archive_favorites_reader_alloc(false);
    const char* path;

    do {
        path = archive_favorites_reader_next(reader);
    } while(path && !furi_string_equal(reader->line, filename));

    archive_favorites_reader_free(reader);
    furi_string_free(filename);

    return path != NULL;
}

bool archive_favorites_rename(const char* src, const char* dst) {
    furi_assert(src);
    furi_assert(dst);

    FuriString* path = furi_string_alloc_set_str(src);
    bool result = archive_favorites_replace(path, dst);
    furi_string_free(path);

    return result;
}

void archive_add_to_favorites(const char* file_path) {
    furi_assert(file_path);

    archive_file_append(ARCHIVE_FAV_PATH, "%s\n", file_path);
}

void archive_favorites_save(void* context) {
    furi_assert(context);

    ArchiveBrowserView* browser = context;
    Storage* fs_api = furi_record_open(RECORD_STORAGE);
    ArchiveFavoritesTemp temp;
    archive_favorites_temp_init(&temp, fs_api);

    for(size_t i = 0; i < archive_file_get_array_size(browser); i++) {
        ArchiveFile_t* item = archive_get_file_at(browser, i);
        archive_favorites_temp_append(&temp, furi_string_get_cstr(item->path));
    }

    archive_favorites_temp_finish(&temp, FSE_OK);

    furi_record_close(RECORD_STORAGE);
}

void archive_favorites_handle_setting_pin_unpin(const char* app_name, const char* setting) {
    DialogMessage* message = dialog_message_alloc();

    FuriString* setting_path = furi_string_alloc_set_str(app_name);
    if(setting) {
        furi_string_push_back(setting_path, '/');
        furi_string_cat_str(setting_path, setting);
    }
    const char* setting_path_str = furi_string_get_cstr(setting_path);

    bool is_favorite = archive_is_favorite("/app:setting/%s", setting_path_str);
    dialog_message_set_header(
        message,
        is_favorite ? "Unpin This Setting?" : "Pin This Setting?",
        64,
        0,
        AlignCenter,
        AlignTop);
    dialog_message_set_text(
        message,
        is_favorite ? "It will no longer be\naccessible from the\nFavorites menu" :
                      "It will be accessible from the\nFavorites menu",
        64,
        32,
        AlignCenter,
        AlignCenter);
    dialog_message_set_buttons(
        message, is_favorite ? "Unpin" : "Go back", NULL, is_favorite ? "Keep pinned" : "Pin");

    DialogsApp* dialogs = furi_record_open(RECORD_DIALOGS);
    DialogMessageButton button = dialog_message_show(dialogs, message);
    furi_record_close(RECORD_DIALOGS);

    if(is_favorite && button == DialogMessageButtonLeft) {
        archive_favorites_delete("/app:setting/%s", setting_path_str);
    } else if(!is_favorite && button == DialogMessageButtonRight) {
        archive_file_append(ARCHIVE_FAV_PATH, "/app:setting/%s\n", setting_path_str);
    }

    furi_string_free(setting_path);
    dialog_message_free(message);
}
