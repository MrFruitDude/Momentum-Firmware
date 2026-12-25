#pragma once
#include "storage.h"

#ifdef __cplusplus
extern "C" {
#endif

/** Open files faster while going through a directory
 *
 * Opening an existing file for reading looks at the entry that was last read from
 * the directory first, and searches the whole directory only if that is not the file.
 *
 * @param      file  file object, not opened yet
 * @param      dir   open directory, must not be freed before the last file is opened
 */
void storage_file_set_dir(File* file, File* dir);

#ifdef __cplusplus
}
#endif
