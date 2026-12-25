#include "dir_walk.h"
#include <storage/storage_dir_position_i.h>
#include <m-list.h>

#define MAX_NAME_LEN 254

typedef struct {
    uint32_t index;
    uint32_t position;
} DirIndex;

LIST_DEF(DirIndexList, DirIndex, M_POD_OPLIST);

struct DirWalk {
    File* file;
    FuriString* path;
    DirIndexList_t index_list;
    uint32_t current_index;
    bool recursive;
    DirWalkFilterCb filter_cb;
    void* filter_context;
    const char** recurse_filter;
    size_t recurse_filter_count;
};

DirWalk* dir_walk_alloc(Storage* storage) {
    furi_check(storage);

    DirWalk* dir_walk = malloc(sizeof(DirWalk));
    dir_walk->path = furi_string_alloc();
    dir_walk->file = storage_file_alloc(storage);
    DirIndexList_init(dir_walk->index_list);
    dir_walk->recursive = true;
    dir_walk->filter_cb = NULL;
    dir_walk->recurse_filter = NULL;
    dir_walk->recurse_filter_count = 0;
    return dir_walk;
}

void dir_walk_free(DirWalk* dir_walk) {
    furi_check(dir_walk);

    storage_file_free(dir_walk->file);
    furi_string_free(dir_walk->path);
    DirIndexList_clear(dir_walk->index_list);
    free(dir_walk);
}

void dir_walk_set_recursive(DirWalk* dir_walk, bool recursive) {
    furi_check(dir_walk);
    dir_walk->recursive = recursive;
}

void dir_walk_set_filter_cb(DirWalk* dir_walk, DirWalkFilterCb cb, void* context) {
    furi_check(dir_walk);
    dir_walk->filter_cb = cb;
    dir_walk->filter_context = context;
}

void dir_walk_set_recurse_filter(DirWalk* dir_walk, const char** array, size_t count) {
    dir_walk->recurse_filter = array;
    dir_walk->recurse_filter_count = count;
}

bool dir_walk_open(DirWalk* dir_walk, const char* path) {
    furi_check(dir_walk);
    furi_string_set(dir_walk->path, path);
    dir_walk->current_index = 0;
    return storage_dir_open(dir_walk->file, path);
}

static bool dir_walk_filter(DirWalk* dir_walk, const char* name, FileInfo* fileinfo) {
    if(dir_walk->filter_cb) {
        return dir_walk->filter_cb(name, fileinfo, dir_walk->filter_context);
    } else {
        return true;
    }
}

// Go back to right after the folder that was stepped into, without reading everything before it
static bool dir_walk_resume(DirWalk* dir_walk, uint32_t position, const char* folder, char* name) {
    if(storage_dir_seek(dir_walk->file, position, NULL) &&
       storage_dir_read(dir_walk->file, NULL, name, MAX_NAME_LEN) && strcmp(name, folder) == 0) {
        return true;
    }

    // Parent folder was changed in the meantime
    storage_dir_rewind(dir_walk->file);
    return false;
}

static DirWalkResult
    dir_walk_iter(DirWalk* dir_walk, FuriString* return_path, FileInfo* fileinfo) {
    DirWalkResult result = DirWalkError;
    char* name = malloc(MAX_NAME_LEN);
    FileInfo info;
    bool end = false;

    while(!end) {
        storage_dir_read(dir_walk->file, &info, name, MAX_NAME_LEN);

        if(storage_file_get_error(dir_walk->file) == FSE_OK) {
            result = DirWalkOK;
            dir_walk->current_index++;

            if(dir_walk_filter(dir_walk, name, &info)) {
                if(return_path != NULL) {
                    furi_string_printf( //-V576
                        return_path,
                        "%s/%s",
                        furi_string_get_cstr(dir_walk->path),
                        name);
                }

                if(fileinfo != NULL) {
                    memcpy(fileinfo, &info, sizeof(FileInfo));
                }

                end = true;
            }

            if(file_info_is_dir(&info) && dir_walk->recursive) {
                furi_string_cat_printf(dir_walk->path, "/%s", name);

                bool filter = false;
                for(size_t i = 0; i < dir_walk->recurse_filter_count; i++) {
                    if(furi_string_equal_str(dir_walk->path, dir_walk->recurse_filter[i])) {
                        filter = true;
                        break;
                    }
                }

                if(filter) {
                    // reset path
                    size_t last_char = furi_string_search_rchar(dir_walk->path, '/');
                    if(last_char != FURI_STRING_FAILURE) {
                        furi_string_left(dir_walk->path, last_char);
                    }

                } else {
                    // step into
                    DirIndex index = {
                        .index = dir_walk->current_index,
                        .position = storage_dir_tell(dir_walk->file, NULL),
                    };
                    DirIndexList_push_back(dir_walk->index_list, index);
                    dir_walk->current_index = 0;
                    storage_dir_close(dir_walk->file);
                    storage_dir_open(dir_walk->file, furi_string_get_cstr(dir_walk->path));
                }
            }
        } else if(storage_file_get_error(dir_walk->file) == FSE_NOT_EXIST) {
            if(DirIndexList_size(dir_walk->index_list) == 0) {
                // last
                result = DirWalkLast;
                end = true;
            } else {
                // step out
                DirIndex index;
                DirIndexList_pop_back(&index, dir_walk->index_list);
                dir_walk->current_index = 0;

                storage_dir_close(dir_walk->file);

                FuriString* folder = furi_string_alloc();
                size_t last_char = furi_string_search_rchar(dir_walk->path, '/');
                if(last_char != FURI_STRING_FAILURE) {
                    furi_string_set(folder, furi_string_get_cstr(dir_walk->path) + last_char + 1);
                    furi_string_left(dir_walk->path, last_char);
                }

                storage_dir_open(dir_walk->file, furi_string_get_cstr(dir_walk->path));

                if(dir_walk_resume(dir_walk, index.position, furi_string_get_cstr(folder), name)) {
                    dir_walk->current_index = index.index;
                }
                furi_string_free(folder);

                // rewind
                while(true) {
                    if(index.index == dir_walk->current_index) {
                        result = DirWalkOK;
                        break;
                    }

                    if(!storage_dir_read(dir_walk->file, &info, name, MAX_NAME_LEN)) {
                        result = DirWalkError;
                        end = true;
                        break;
                    }

                    dir_walk->current_index++;
                }
            }
        } else {
            result = DirWalkError;
            end = true;
        }
    }

    free(name);
    return result;
}

FS_Error dir_walk_get_error(DirWalk* dir_walk) {
    furi_check(dir_walk);
    return storage_file_get_error(dir_walk->file);
}

DirWalkResult dir_walk_read(DirWalk* dir_walk, FuriString* return_path, FileInfo* fileinfo) {
    furi_check(dir_walk);
    return dir_walk_iter(dir_walk, return_path, fileinfo);
}

void dir_walk_close(DirWalk* dir_walk) {
    furi_check(dir_walk);
    if(storage_file_is_open(dir_walk->file)) {
        storage_dir_close(dir_walk->file);
    }

    DirIndexList_reset(dir_walk->index_list);
    furi_string_reset(dir_walk->path);
    dir_walk->current_index = 0;
}
