#include "stream.h"
#include "stream_i.h"
#include "file_stream.h"

// One SD card sector
#define FILE_STREAM_CACHE_SIZE     (512U)
// Work without the cache when memory is short, malloc does not return on failure
#define FILE_STREAM_CACHE_MIN_HEAP (4096U)
// Offsets are 32 bit, leave bigger files to the storage service
#define FILE_STREAM_MAX_TRACKED    ((uint32_t)INT32_MAX)

typedef enum {
    FileStreamStateUntracked, // Not open, not readable, too big or failed: always ask the service
    FileStreamStateOpen, // Position and size are not known yet
    FileStreamStateTracked, // Position and size are known, no need to ask
} FileStreamState;

/* Every question to the storage service is a round trip to another thread. The file object is
 * private to this stream, nothing else can move it or change its size, so both are remembered.
 *
 * Small reads load the rest of the current sector. Only seeks within these bytes are free, any
 * other seek goes to the file and drops them, so they never outlive the sector buffer that FatFS
 * keeps for every open file.
 *
 * Tell, size and eof must not modify the stream: progress displays call them from other threads.
 */
typedef struct {
    Stream stream_base;
    Storage* storage;
    File* file;
    FileStreamState state;
    uint32_t position; // Position of the stream
    uint32_t file_position; // Position of the file, ahead of the stream while the cache is in use
    uint32_t size;
    uint8_t* cache; // Allocated on first use
    uint32_t cache_start;
    uint32_t cache_size;
    bool fatfs_buffer_used; // FatFS may hold a sector in its own buffer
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

Stream* file_stream_alloc(Storage* storage) {
    furi_check(storage);

    FileStream* stream = malloc(sizeof(FileStream));
    stream->file = storage_file_alloc(storage);
    stream->storage = storage;
    stream->state = FileStreamStateUntracked;
    stream->cache = NULL;
    stream->cache_size = 0;

    stream->stream_base.vtable = &file_stream_vtable;
    return (Stream*)stream;
}

static void file_stream_reset(FileStream* stream) {
    stream->state = FileStreamStateUntracked;
    stream->cache_size = 0;
    stream->fatfs_buffer_used = false;
    free(stream->cache);
    stream->cache = NULL;
}

static void file_stream_track(FileStream* stream) {
    if(stream->state != FileStreamStateOpen) return;

    const uint64_t position = storage_file_tell(stream->file);
    const uint64_t size = storage_file_size(stream->file);

    if(size > FILE_STREAM_MAX_TRACKED) {
        stream->state = FileStreamStateUntracked;
        return;
    }

    stream->position = position;
    stream->file_position = position;
    stream->size = size;
    // Other threads may look at the values as soon as the state changes
    __atomic_store_n(&stream->state, FileStreamStateTracked, __ATOMIC_RELEASE);
}

// After an error always ask the storage service, so callers keep seeing the error of the file
static void file_stream_check_error(FileStream* stream) {
    if(stream->state == FileStreamStateTracked && stream->file_position == stream->position &&
       storage_file_get_error(stream->file) != FSE_OK) {
        stream->state = FileStreamStateUntracked;
        stream->cache_size = 0;
    }
}

static bool file_stream_is_cached(FileStream* stream, uint32_t position) {
    return position >= stream->cache_start && position - stream->cache_start < stream->cache_size;
}

// Move the file to the given position
static bool file_stream_move(FileStream* stream, uint32_t position) {
    stream->cache_size = 0;
    if(!storage_file_seek(stream->file, position, true)) return false;

    stream->fatfs_buffer_used = true;
    stream->position = position;
    stream->file_position = position;
    return true;
}

// Move the file to where the stream is, needed before the file is accessed
static bool file_stream_settle(FileStream* stream) {
    if(stream->state != FileStreamStateTracked) return true;
    if(stream->file_position == stream->position) return true;
    return file_stream_move(stream, stream->position);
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
    const bool result = storage_file_open(stream->file, path, access_mode, open_mode);
    if(result && (access_mode & FSAM_READ)) stream->state = FileStreamStateOpen;
    return result;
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
    if(stream->state == FileStreamStateTracked) return stream->position == stream->size;
    return storage_file_eof(stream->file);
}

static bool file_stream_truncate(FileStream* stream) {
    if(!file_stream_settle(stream)) return false;

    stream->cache_size = 0;
    const bool result = storage_file_truncate(stream->file);
    if(result) stream->size = stream->position;
    file_stream_check_error(stream);
    return result;
}

static void file_stream_clean(FileStream* stream) {
    file_stream_move(stream, 0);
    file_stream_truncate(stream);
}

static bool file_stream_seek(FileStream* stream, int32_t offset, StreamOffset offset_type) {
    file_stream_track(stream);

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
            seek_position = size;
            result = false;
        }
    } else {
        seek_position = 0;
    }

    // The end of the cache is where the file already is
    if(stream->cache_size &&
       (file_stream_is_cached(stream, seek_position) || seek_position == stream->file_position)) {
        stream->position = seek_position;
    } else if(!file_stream_move(stream, seek_position)) {
        result = false;
    }

    file_stream_check_error(stream);
    return result;
}

static size_t file_stream_tell(FileStream* stream) {
    if(stream->state == FileStreamStateTracked) return stream->position;
    return storage_file_tell(stream->file);
}

static size_t file_stream_size(FileStream* stream) {
    if(stream->state == FileStreamStateTracked) return stream->size;
    return storage_file_size(stream->file);
}

static size_t file_stream_write(FileStream* stream, const uint8_t* data, size_t size) {
    if(!file_stream_settle(stream)) return 0;

    stream->cache_size = 0;
    stream->fatfs_buffer_used = true;

    if(stream->state == FileStreamStateTracked &&
       size > FILE_STREAM_MAX_TRACKED - stream->position) {
        stream->state = FileStreamStateUntracked;
    }

    const size_t written = storage_file_write(stream->file, data, size);

    if(stream->state == FileStreamStateTracked) {
        const uint32_t position = stream->position + written;
        stream->size = MAX(stream->size, position);
        stream->position = position;
        stream->file_position = position;
    }

    file_stream_check_error(stream);
    return written;
}

static bool file_stream_alloc_cache(FileStream* stream) {
    if(!stream->cache && memmgr_heap_get_max_free_block() >= FILE_STREAM_CACHE_MIN_HEAP) {
        stream->cache = malloc(FILE_STREAM_CACHE_SIZE);
    }
    return stream->cache != NULL;
}

// Load everything from the current position to the end of the sector
static bool file_stream_fill_cache(FileStream* stream) {
    stream->cache_size = 0;
    if(!file_stream_settle(stream)) return false;

    const size_t to_read = FILE_STREAM_CACHE_SIZE - stream->position % FILE_STREAM_CACHE_SIZE;
    size_t was_read = 0;

    if(to_read < FILE_STREAM_CACHE_SIZE || to_read > stream->size - stream->position) {
        stream->fatfs_buffer_used = true;
    } else if(stream->fatfs_buffer_used) {
        // Whole sectors bypass the FatFS buffer, which would keep an old sector that way.
        // Reading a single byte first replaces it.
        was_read = storage_file_read(stream->file, stream->cache, 1);
        if(was_read == 0) return false;
    }

    was_read += storage_file_read(stream->file, stream->cache + was_read, to_read - was_read);

    stream->file_position = stream->position + was_read;
    stream->cache_start = stream->position;
    stream->cache_size = was_read;
    return was_read != 0;
}

static size_t file_stream_read_file(FileStream* stream, uint8_t* data, size_t size) {
    stream->cache_size = 0;
    if(!file_stream_settle(stream)) return 0;

    stream->fatfs_buffer_used = true;
    const size_t was_read = storage_file_read(stream->file, data, size);
    stream->position += was_read;
    stream->file_position = stream->position;
    return was_read;
}

static size_t file_stream_read(FileStream* stream, uint8_t* data, size_t size) {
    if(size == 0) return 0;

    file_stream_track(stream);
    if(stream->state != FileStreamStateTracked) {
        return storage_file_read(stream->file, data, size);
    }

    size_t total = 0;

    while(total < size && stream->position < stream->size) {
        const size_t to_read = size - total;
        const bool big_read = size >= FILE_STREAM_CACHE_SIZE;

        // Big reads never use the cache, whole sectors have always come straight from the card
        if(big_read || !file_stream_is_cached(stream, stream->position)) {
            // No need to fill the cache when reading up to the end of the file
            if(big_read || to_read >= stream->size - stream->position ||
               !file_stream_alloc_cache(stream)) {
                total += file_stream_read_file(stream, data + total, to_read);
                break;
            }

            if(!file_stream_fill_cache(stream)) break;
        }

        const size_t offset = stream->position - stream->cache_start;
        const size_t cached = MIN(to_read, stream->cache_size - offset);
        memcpy(data + total, stream->cache + offset, cached);
        stream->position += cached;
        total += cached;
    }

    file_stream_check_error(stream);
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
