#pragma once
#include "storage.h"

#ifdef __cplusplus
extern "C" {
#endif

/** Get the position of the entry returned by the last successful storage_dir_read()
 *
 * @param      file      pointer to an open directory
 * @param      revision  filled with the current revision of the storage, which changes every time
 *                       something is written to it or it is mounted. Can be NULL
 *
 * @return     position for storage_dir_seek()
 */
uint32_t storage_dir_tell(File* file, uint32_t* revision);

/** Go to a position in the directory, the next storage_dir_read() returns the entry found there
 *
 * The position is only checked to be inside of this directory. If it could have been changed since
 * storage_dir_tell(), pass the revision or check the entry that is read next.
 *
 * @param      file      pointer to an open directory
 * @param      position  position from storage_dir_tell()
 * @param      revision  fail if the storage is not at this revision anymore. Can be NULL
 *
 * @return     true on success, on failure the directory stays where it was
 */
bool storage_dir_seek(File* file, uint32_t position, const uint32_t* revision);

#ifdef __cplusplus
}
#endif
