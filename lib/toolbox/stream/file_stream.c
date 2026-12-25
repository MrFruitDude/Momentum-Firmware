#include "stream.h"
#include "stream_i.h"
#include "file_stream.h"
#include <furi_hal_sd.h>

#define SD_SECTOR_SIZE             (512U)
// One byte less than a sector, so that every load goes through the sector buffer that FatFS has
// for each open file. The cache then only holds what FatFS would have returned as well.
#define FILE_STREAM_CACHE_SIZE     (SD_SECTOR_SIZE - 1U)
// Too short to swap the card unnoticed
#define FILE_STREAM_CACHE_TICKS    (200U)
// Work without the cache when memory is short, malloc does not return on failure
#define FILE_STREAM_CACHE_MIN_HEAP (4096U)

/* Every question to the storage service is a round trip to another thread. Nothing else can move
 * the file object of this stream or change its size, so both are remembered while tracked.
 * Loaded bytes end where the file is, the stream is anywhere inside them.
 */
typedef struct {
    Stream stream_base;
    Storage* storage;
    File* file;
    bool tracked; // Position and size are known, otherwise ask the storage service
    uint32_t size;
    uint32_t position; // Position of the stream
    uint32_t file_position; // Position of the file, differs only while tracked
    uint8_t* cache; // Allocated on first use
    uint32_t cache_size; // Loaded bytes
    uint32_t cache_tick; // Time of loading
} FileStream;

static void file_stream_free(FileStream* stream);
static bool file_stream_eof(FileStream* stream);
static void file_stream_clean(FileStream* stream);
static bool file_stream_seek(FileStream* stream, int32_t offset, StreamOffset offset_type);
static size_t file_stream_tell(FileStream* stream);
static size_t file_stream_size(FileStream* stream);
static size_t file_stream_write(FileStream* stream, const uint8_t* data, size_t size);
static size_t file_stream_read(FileStream* stream, uint8_t* data, size_t size);
static bool file_stream_delete_and_insert(
    FileStream* stream,
    size_t delete_size,
    StreamWriteCB write_callback,
    const void* ctx);

const StreamVTable file_stream_vtable = {
    .free = (StreamFreeFn)file_stream_free,
    .eof = (StreamEOFFn)file_stream_eof,
    .clean = (StreamCleanFn)file_stream_clean,
    .seek = (StreamSeekFn)file_stream_seek,
    .tell = (StreamTellFn)file_stream_tell,
    .size = (StreamSizeFn)file_stream_size,
    .write = (StreamWriteFn)file_stream_write,
    .read = (StreamReadFn)file_stream_read,
    .delete_and_insert = (StreamDeleteAndInsertFn)file_stream_delete_and_insert,
};

static void file_stream_reset(FileStream* stream) {
    stream->tracked = false;
    stream->position = 0;
    stream->file_position = 0;
    stream->cache_size = 0;
    free(stream->cache);
    stream->cache = NULL;
}

Stream* file_stream_alloc(Storage* storage) {
    furi_check(storage);

    FileStream* stream = malloc(sizeof(FileStream));
    stream->file = storage_file_alloc(storage);
    stream->storage = storage;
    stream->cache = NULL;
    file_stream_reset(stream);

    stream->stream_base.vtable = &file_stream_vtable;
    return (Stream*)stream;
}

// After an error ask the storage service again, so callers keep seeing the error of the file
static void file_stream_check_error(FileStream* stream) {
    if(stream->file_position == stream->position &&
       storage_file_get_error(stream->file) != FSE_OK) {
        stream->tracked = false;
    }
}

static bool file_stream_is_tracked(FileStream* stream) {
    // Any question clears the last error, keep it that way
    if(stream->tracked && storage_file_get_error(stream->file) != FSE_OK) {
        storage_file_tell(stream->file);
    }
    return stream->tracked;
}

static bool file_stream_move_file(FileStream* stream, uint32_t position) {
    stream->cache_size = 0;
    if(!storage_file_seek(stream->file, position, true)) return false;
    stream->file_position = position;
    return true;
}

// Needed before the file is used
static bool file_stream_drop_cache(FileStream* stream) {
    stream->cache_size = 0;
    return stream->file_position == stream->position ||
           file_stream_move_file(stream, stream->position);
}

// When the card is gone or was swapped, the storage service has to report the error
static bool file_stream_is_cached(FileStream* stream, uint32_t position) {
    return stream->cache_size && position <= stream->file_position &&
           stream->file_position - position <= stream->cache_size && furi_hal_sd_is_present() &&
           furi_get_tick() - stream->cache_tick < FILE_STREAM_CACHE_TICKS;
}

static bool file_stream_move(FileStream* stream, uint32_t position) {
    if(!file_stream_is_cached(stream, position) && !file_stream_move_file(stream, position)) {
        return false;
    }
    stream->position = position;
    return true;
}

static bool file_stream_truncate(FileStream* stream) {
    if(!file_stream_drop_cache(stream)) return false;
    const bool result = storage_file_truncate(stream->file);
    if(result) stream->size = stream->position;
    file_stream_check_error(stream);
    return result;
}

bool file_stream_open(
    Stream* _stream,
    const char* path,
    FS_AccessMode access_mode,
    FS_OpenMode open_mode) {
    furi_check(_stream);
    FileStream* stream = (FileStream*)_stream;
    furi_check(stream->stream_base.vtable == &file_stream_vtable);
    file_stream_reset(stream);
    if(!storage_file_open(stream->file, path, access_mode, open_mode)) return false;

    if(access_mode & FSAM_READ) {
        const uint64_t size = storage_file_size(stream->file);
        stream->size = size;
        stream->position = storage_file_tell(stream->file);
        stream->file_position = stream->position;
        // Offsets are 32 bit, leave bigger files to the storage service
        stream->tracked = size <= INT32_MAX;
    }
    return true;
}

bool file_stream_close(Stream* _stream) {
    furi_check(_stream);
    FileStream* stream = (FileStream*)_stream;
    furi_check(stream->stream_base.vtable == &file_stream_vtable);
    file_stream_reset(stream);
    return storage_file_close(stream->file);
}

FS_Error file_stream_get_error(Stream* _stream) {
    furi_check(_stream);
    FileStream* stream = (FileStream*)_stream;
    furi_check(stream->stream_base.vtable == &file_stream_vtable);
    return storage_file_get_error(stream->file);
}

static void file_stream_free(FileStream* stream) {
    storage_file_free(stream->file);
    free(stream->cache);
    free(stream);
}

static bool file_stream_eof(FileStream* stream) {
    if(file_stream_is_tracked(stream)) return stream->position == stream->size;
    return storage_file_eof(stream->file);
}

static void file_stream_clean(FileStream* stream) {
    file_stream_move(stream, 0);
    file_stream_truncate(stream);
}

static bool file_stream_seek(FileStream* stream, int32_t offset, StreamOffset offset_type) {
    bool result = false;
    size_t seek_position = 0;
    size_t current_position = file_stream_tell(stream);
    size_t size = file_stream_size(stream);

    // calc offset and limit to bottom
    switch(offset_type) {
    case StreamOffsetFromCurrent: {
        if((int32_t)(current_position + offset) >= 0) {
            seek_position = current_position + offset;
            result = true;
        }
    } break;
    case StreamOffsetFromStart: {
        if(offset >= 0) {
            seek_position = offset;
            result = true;
        }
    } break;
    case StreamOffsetFromEnd: {
        if((int32_t)(size + offset) >= 0) {
            seek_position = size + offset;
            result = true;
        }
    } break;
    }

    if(result) {
        // limit to top
        if((int32_t)(seek_position - size) > 0) {
            file_stream_move(stream, size);
            result = false;
        } else {
            result = file_stream_move(stream, seek_position);
        }
    } else {
        file_stream_move(stream, 0);
    }

    file_stream_check_error(stream);
    return result;
}

static size_t file_stream_tell(FileStream* stream) {
    if(file_stream_is_tracked(stream)) return stream->position;
    return storage_file_tell(stream->file);
}

static size_t file_stream_size(FileStream* stream) {
    if(file_stream_is_tracked(stream)) return stream->size;
    return storage_file_size(stream->file);
}

static size_t file_stream_write(FileStream* stream, const uint8_t* data, size_t size) {
    if(!file_stream_drop_cache(stream)) return 0;
    const size_t written = storage_file_write(stream->file, data, size);
    stream->position += written;
    stream->file_position = stream->position;
    stream->size = MAX(stream->size, stream->position);
    if(stream->size > INT32_MAX) stream->tracked = false;
    file_stream_check_error(stream);
    return written;
}

// Load the rest of the current sector, if more is left in the file than is wanted
static bool file_stream_fill_cache(FileStream* stream, size_t wanted) {
    const uint32_t left = stream->size - stream->position;
    if(left <= wanted) return false;

    if(!stream->cache) {
        if(memmgr_heap_get_max_free_block() < FILE_STREAM_CACHE_MIN_HEAP) return false;
        stream->cache = malloc(FILE_STREAM_CACHE_SIZE);
    }

    if(!file_stream_drop_cache(stream)) return false;
    size_t to_read = SD_SECTOR_SIZE - stream->position % SD_SECTOR_SIZE;
    to_read = MIN(MIN(to_read, FILE_STREAM_CACHE_SIZE), left);
    stream->cache_tick = furi_get_tick();
    stream->cache_size = storage_file_read(stream->file, stream->cache, to_read);
    stream->file_position = stream->position + stream->cache_size;
    file_stream_check_error(stream);
    return stream->cache_size != 0;
}

static size_t file_stream_read(FileStream* stream, uint8_t* data, size_t size) {
    size_t total = 0;

    while(stream->tracked && size < FILE_STREAM_CACHE_SIZE && total < size) {
        if(stream->position == stream->file_position ||
           !file_stream_is_cached(stream, stream->position)) {
            if(!file_stream_fill_cache(stream, size - total)) break;
        }

        const uint32_t cached = stream->file_position - stream->position;
        const size_t to_copy = MIN(size - total, cached);
        memcpy(data + total, stream->cache + stream->cache_size - cached, to_copy);
        stream->position += to_copy;
        total += to_copy;
    }

    if(total < size && file_stream_drop_cache(stream)) {
        const size_t was_read = storage_file_read(stream->file, data + total, size - total);
        stream->position += was_read;
        stream->file_position = stream->position;
        total += was_read;
        file_stream_check_error(stream);
    }

    return total;
}

static bool file_stream_delete_and_insert(
    FileStream* _stream,
    size_t delete_size,
    StreamWriteCB write_callback,
    const void* ctx) {
    bool result = false;
    Stream* stream = (Stream*)_stream;

    // open scratchpad
    Stream* scratch_stream = file_stream_alloc(_stream->storage);

    // TODO FL-3546: we need something like "storage_open_tmpfile and storage_close_tmpfile"
    FuriString* scratch_name;
    FuriString* tmp_name;
    tmp_name = furi_string_alloc();
    storage_get_next_filename(
        _stream->storage, STORAGE_EXT_PATH_PREFIX, ".scratch", ".pad", tmp_name, 255);
    scratch_name = furi_string_alloc_printf(EXT_PATH("%s.pad"), furi_string_get_cstr(tmp_name));
    furi_string_free(tmp_name);

    do {
        if(!file_stream_open(
               scratch_stream,
               furi_string_get_cstr(scratch_name),
               FSAM_READ_WRITE,
               FSOM_CREATE_NEW))
            break;

        size_t current_position = stream_tell(stream);
        size_t file_size = stream_size(stream);

        size_t size_to_delete = file_size - current_position;
        size_to_delete = MIN(delete_size, size_to_delete);

        size_t size_to_copy_before = current_position;
        size_t size_to_copy_after = file_size - current_position - size_to_delete;

        // copy file from 0 to insert position to scratchpad
        if(!stream_rewind(stream)) break;
        if(stream_copy(stream, scratch_stream, size_to_copy_before) != size_to_copy_before) break;

        if(write_callback) {
            if(!write_callback(scratch_stream, ctx)) break;
        }
        size_t new_position = stream_tell(scratch_stream);

        // copy key file after insert position + size_to_delete to scratchpad
        if(!stream_seek(stream, size_to_delete, StreamOffsetFromCurrent)) break;
        if(stream_copy(stream, scratch_stream, size_to_copy_after) != size_to_copy_after) break;

        size_t new_file_size = stream_size(scratch_stream);

        // copy whole scratchpad file to the original file
        if(!stream_rewind(stream)) break;
        if(!stream_rewind(scratch_stream)) break;
        if(stream_copy(scratch_stream, stream, new_file_size) != new_file_size) break;

        // and truncate original file
        if(!file_stream_truncate(_stream)) break;

        // move seek pointer at insert end
        if(!stream_seek(stream, new_position, StreamOffsetFromStart)) break;

        result = true;
    } while(false);

    stream_free(scratch_stream);
    storage_common_remove(_stream->storage, furi_string_get_cstr(scratch_name));
    furi_string_free(scratch_name);

    return result;
}
