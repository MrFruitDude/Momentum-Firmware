#pragma once
#include <furi.h>
#include <furi_hal.h>
#include <gui/gui.h>
#include "storage_glue.h"
#include "storage_sd_api.h"
#include "filesystem_api_internal.h"

#ifdef __cplusplus
extern "C" {
#endif

#define STORAGE_COUNT (ST_ERROR - 1)

#define APPS_DATA_PATH   EXT_PATH("apps_data")
#define APPS_ASSETS_PATH EXT_PATH("apps_assets")

typedef struct {
    ViewPort* view_port;
    bool enabled;
} StorageSDGui;

struct Storage {
    FuriMessageQueue* message_queue;
    StorageData storage[STORAGE_COUNT];
    StorageSDGui sd_gui;
    FuriPubSub* pubsub;
};

/** Same as storage_file_seek() from the start and storage_file_read(), but with one request to the
 * storage service instead of two.
 *
 * @param      file    pointer to the file instance
 * @param      offset  position to read from
 * @param      buff    pointer to the buffer to be filled
 * @param      size    number of bytes to read, 1 to 65535
 * @return     number of bytes read, 0 if the position could not be set
 */
uint16_t storage_file_read_at(File* file, uint32_t offset, void* buff, uint16_t size);

#ifdef __cplusplus
}
#endif
