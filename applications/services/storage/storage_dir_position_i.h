#pragma once
#include "storage.h"

#ifdef __cplusplus
extern "C" {
#endif

/** Position of an entry in a directory, only valid until any directory is changed */
typedef struct {
    uint32_t revision;
    uint32_t offset;
    uint32_t checksum;
} StorageDirPosition;

/** Get the position of the entry returned by the last storage_dir_read()
 *
 * @param      file      pointer to an open directory
 * @param      position  filled with the position, which is never valid on failure
 *
 * @return     false if any directory was changed since this one was opened or rewound
 */
bool storage_dir_tell(File* file, StorageDirPosition* position);

/** Continue after the entry at a position in the same directory
 *
 * @param      file      pointer to an open directory
 * @param      position  position from storage_dir_tell()
 *
 * @return     false if the position is not valid anymore, the directory is rewound then
 */
bool storage_dir_seek(File* file, const StorageDirPosition* position);

#ifdef __cplusplus
}
#endif
