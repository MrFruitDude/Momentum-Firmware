#include "archive_favorites.h"
#include "archive_files.h"
#include "archive_apps.h"
#include "archive_browser.h"

#include <dialogs/dialogs.h>

#define TAG "ArchiveFavorites"

#define ARCHIVE_FAV_FILE_BUF_LEN 512

typedef struct {
    File* file;
    uint8_t* buffer; // On heap, some callers have only 2 KB of stack
    size_t size;
    size_t position;
    bool is_open;
    bool failed;
} ArchiveFavoritesReader;

typedef struct {
    Storage* storage;
    File* file;
    FuriString* pending;
    bool has_lines;
    bool failed;
} ArchiveFavoritesWriter;

static bool archive_favorites_reader_open(ArchiveFavoritesReader* reader, Storage* storage) {
    memset(reader, 0, sizeof(ArchiveFavoritesReader));
    reader->file = storage_file_alloc(storage);
    reader->buffer = malloc(ARCHIVE_FAV_FILE_BUF_LEN);

    reader->is_open =
        storage_file_open(reader->file, ARCHIVE_FAV_PATH, FSAM_READ, FSOM_OPEN_EXISTING);

    if(!reader->is_open && storage_file_get_error(reader->file) == FSE_NOT_EXIST) {
        // A rewrite interrupted right before its rename leaves the only copy in the temp file
        storage_file_close(reader->file);
        if(storage_common_rename(storage, ARCHIVE_FAV_TEMP_PATH, ARCHIVE_FAV_PATH) == FSE_OK) {
            reader->is_open =
                storage_file_open(reader->file, ARCHIVE_FAV_PATH, FSAM_READ, FSOM_OPEN_EXISTING);
        }
    }

    return reader->is_open;
}

// Last line is ignored if it does not end with a newline
static bool archive_favorites_read_line(ArchiveFavoritesReader* reader, FuriString* str_result) {
    furi_string_reset(str_result);
    if(!reader->is_open) return false;

    while(true) {
        if(reader->position == reader->size) {
            reader->position = 0;
            reader->size =
                storage_file_read(reader->file, reader->buffer, ARCHIVE_FAV_FILE_BUF_LEN);
            if(storage_file_get_error(reader->file) != FSE_OK) {
                reader->size = 0;
                reader->failed = true;
            }
            if(reader->size == 0) return false;
        }

        while(reader->position < reader->size) {
            char c = reader->buffer[reader->position++];
            if(c == '\n') return true;
            furi_string_push_back(str_result, c);
        }
    }
}

// Returns true if the file was opened and there were no read errors
static bool archive_favorites_reader_close(ArchiveFavoritesReader* reader) {
    storage_file_free(reader->file);
    free(reader->buffer);
    return reader->is_open && !reader->failed;
}

static void archive_favorites_writer_init(ArchiveFavoritesWriter* writer, Storage* storage) {
    memset(writer, 0, sizeof(ArchiveFavoritesWriter));
    writer->storage = storage;
    writer->file = storage_file_alloc(storage);
    writer->pending = furi_string_alloc();
}

static void archive_favorites_writer_flush(ArchiveFavoritesWriter* writer) {
    size_t size = furi_string_size(writer->pending);
    if(!writer->failed && size > 0) {
        // Full SD card is not reported as an error, only as a short write
        writer->failed =
            storage_file_write(writer->file, furi_string_get_cstr(writer->pending), size) != size;
    }
    furi_string_reset(writer->pending);
}

static void archive_favorites_write_line(ArchiveFavoritesWriter* writer, const char* line) {
    if(writer->failed) return;

    if(!writer->has_lines) {
        writer->has_lines = true;
        // SD card errors can leave a damaged temp file that can be removed but not overwritten
        storage_common_remove(writer->storage, ARCHIVE_FAV_TEMP_PATH);
        writer->failed = !storage_file_open(
            writer->file, ARCHIVE_FAV_TEMP_PATH, FSAM_WRITE, FSOM_CREATE_ALWAYS);
    }

    furi_string_cat_printf(writer->pending, "%s\n", line);
    if(furi_string_size(writer->pending) >= ARCHIVE_FAV_FILE_BUF_LEN) {
        archive_favorites_writer_flush(writer);
    }
}

// Favorites file is replaced only once its new content is completely on the SD card
static void archive_favorites_writer_commit(ArchiveFavoritesWriter* writer, bool source_ok) {
    if(writer->has_lines) {
        archive_favorites_writer_flush(writer);
        if(!storage_file_close(writer->file)) writer->failed = true;
    }
    storage_file_free(writer->file);
    furi_string_free(writer->pending);

    if(writer->failed || !source_ok) {
        if(writer->has_lines) {
            FURI_LOG_E(TAG, "Rewrite failed, keeping old favorites");
            storage_common_remove(writer->storage, ARCHIVE_FAV_TEMP_PATH);
        }
    } else if(writer->has_lines) {
        // If this fails temp file must stay, it can be the only copy left
        storage_common_rename(writer->storage, ARCHIVE_FAV_TEMP_PATH, ARCHIVE_FAV_PATH);
    } else if(storage_simply_remove(writer->storage, ARCHIVE_FAV_TEMP_PATH)) {
        // Temp file goes first, otherwise it would be recovered as the favorites file
        storage_common_remove(writer->storage, ARCHIVE_FAV_PATH);
    }
}

// Unreadable SD card does not mean that the file is gone
static bool archive_favorites_is_missing(FS_Error error) {
    return error != FSE_OK && error != FSE_NOT_READY && error != FSE_INTERNAL;
}

bool archive_favorites_is_empty(void) {
    Storage* storage = furi_record_open(RECORD_STORAGE);
    FuriString* buffer = furi_string_alloc();
    ArchiveFavoritesReader reader;
    bool is_empty = true;

    archive_favorites_reader_open(&reader, storage);
    while(is_empty && archive_favorites_read_line(&reader, buffer)) {
        is_empty = furi_string_empty(buffer); // Skip empty lines
    }
    archive_favorites_reader_close(&reader);

    furi_string_free(buffer);
    furi_record_close(RECORD_STORAGE);

    return is_empty;
}

static void archive_favourites_rescan(void) {
    Storage* storage = furi_record_open(RECORD_STORAGE);
    FuriString* buffer = furi_string_alloc();
    ArchiveFavoritesReader reader;
    ArchiveFavoritesWriter writer;

    archive_favorites_reader_open(&reader, storage);
    archive_favorites_writer_init(&writer, storage);

    while(archive_favorites_read_line(&reader, buffer)) {
        if(furi_string_empty(buffer)) {
            continue;
        }

        const char* path = furi_string_get_cstr(buffer);
        bool keep;
        if(furi_string_search(buffer, "/app:") == 0) {
            keep = archive_app_is_available(NULL, path);
        } else {
            FileInfo file_info;
            FS_Error error = storage_common_stat(storage, path, &file_info);
            keep = error == FSE_OK ? !file_info_is_dir(&file_info) :
                                     !archive_favorites_is_missing(error);
        }

        if(keep) {
            archive_favorites_write_line(&writer, path);
        }
    }

    bool source_ok = archive_favorites_reader_close(&reader);
    archive_favorites_writer_commit(&writer, source_ok);

    furi_string_free(buffer);
    furi_record_close(RECORD_STORAGE);
}

bool archive_favorites_read(void* context) {
    furi_assert(context);

    ArchiveBrowserView* browser = context;
    Storage* storage = furi_record_open(RECORD_STORAGE);
    ArchiveFavoritesReader reader;

    FuriString* buffer;
    FileInfo file_info;
    buffer = furi_string_alloc();

    bool need_refresh = false;
    uint16_t file_count = 0;

    archive_file_array_rm_all(browser);

    bool result = archive_favorites_reader_open(&reader, storage);

    while(archive_favorites_read_line(&reader, buffer)) {
        if(furi_string_empty(buffer)) {
            continue;
        }

        if(furi_string_search(buffer, "/app:") == 0) {
            if(archive_app_is_available(browser, furi_string_get_cstr(buffer))) {
                archive_add_app_item(browser, furi_string_get_cstr(buffer));
                file_count++;
            } else {
                need_refresh = true;
            }
        } else {
            FS_Error error =
                storage_common_stat(storage, furi_string_get_cstr(buffer), &file_info);
            if(error == FSE_OK) {
                archive_add_file_item(
                    browser, file_info_is_dir(&file_info), furi_string_get_cstr(buffer));
                file_count++;
            } else if(archive_favorites_is_missing(error)) {
                need_refresh = true;
            }
        }
    }

    archive_favorites_reader_close(&reader);
    furi_string_free(buffer);
    furi_record_close(RECORD_STORAGE);

    archive_set_item_count(browser, file_count);

    if(need_refresh) { //-V547
        archive_favourites_rescan();
    }

    return result;
}

bool archive_favorites_delete(const char* format, ...) {
    FuriString* buffer;
    FuriString* filename;
    va_list args;
    va_start(args, format);
    filename = furi_string_alloc_vprintf(format, args);
    va_end(args);

    buffer = furi_string_alloc();
    Storage* fs_api = furi_record_open(RECORD_STORAGE);
    ArchiveFavoritesReader reader;
    ArchiveFavoritesWriter writer;

    bool result = archive_favorites_reader_open(&reader, fs_api);
    archive_favorites_writer_init(&writer, fs_api);

    while(archive_favorites_read_line(&reader, buffer)) {
        if(furi_string_empty(buffer)) {
            continue;
        }

        if(!furi_string_equal(buffer, filename)) {
            archive_favorites_write_line(&writer, furi_string_get_cstr(buffer));
        }
    }

    bool source_ok = archive_favorites_reader_close(&reader);
    archive_favorites_writer_commit(&writer, source_ok);

    furi_string_free(buffer);
    furi_string_free(filename);
    furi_record_close(RECORD_STORAGE);

    return result;
}

bool archive_is_favorite(const char* format, ...) {
    FuriString* buffer;
    FuriString* filename;
    va_list args;
    va_start(args, format);
    filename = furi_string_alloc_vprintf(format, args);
    va_end(args);

    buffer = furi_string_alloc();
    Storage* fs_api = furi_record_open(RECORD_STORAGE);
    ArchiveFavoritesReader reader;

    bool found = false;

    archive_favorites_reader_open(&reader, fs_api);
    while(!found && archive_favorites_read_line(&reader, buffer)) {
        found = !furi_string_empty(buffer) && furi_string_equal(buffer, filename);
    }
    archive_favorites_reader_close(&reader);

    furi_string_free(buffer);
    furi_string_free(filename);
    furi_record_close(RECORD_STORAGE);

    return found;
}

bool archive_favorites_rename(const char* src, const char* dst) {
    furi_assert(src);
    furi_assert(dst);

    Storage* fs_api = furi_record_open(RECORD_STORAGE);
    FuriString* path = furi_string_alloc_set(src);
    FuriString* buffer = furi_string_alloc();
    ArchiveFavoritesReader reader;
    ArchiveFavoritesWriter writer;

    bool result = archive_favorites_reader_open(&reader, fs_api);
    archive_favorites_writer_init(&writer, fs_api);

    while(archive_favorites_read_line(&reader, buffer)) {
        if(furi_string_empty(buffer)) {
            continue;
        }

        archive_favorites_write_line(
            &writer, !furi_string_equal(buffer, path) ? furi_string_get_cstr(buffer) : dst);
    }

    bool source_ok = archive_favorites_reader_close(&reader);
    archive_favorites_writer_commit(&writer, source_ok);

    furi_string_free(buffer);
    furi_string_free(path);
    furi_record_close(RECORD_STORAGE);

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
    ArchiveFavoritesWriter writer;

    archive_favorites_writer_init(&writer, fs_api);
    for(size_t i = 0; i < archive_file_get_array_size(browser); i++) {
        ArchiveFile_t* item = archive_get_file_at(browser, i);
        archive_favorites_write_line(&writer, furi_string_get_cstr(item->path));
    }
    archive_favorites_writer_commit(&writer, true);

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
