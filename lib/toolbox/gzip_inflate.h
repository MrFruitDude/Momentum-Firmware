/**
 * @file gzip_inflate.h
 * Streaming gzip decompressor
 *
 * Internal to toolbox: use compress.h or tar/tar_archive.h instead.
 */
#pragma once

#include <stdbool.h>
#include <stddef.h>
#include <stdint.h>

#ifdef __cplusplus
extern "C" {
#endif

typedef struct GzipInflate GzipInflate;

/** Read compressed data
 *
 * @param      context  The context
 * @param      buffer   The buffer to fill
 * @param      size     The buffer size
 *
 * @return     number of bytes read, 0 or less at the end of the input or on error
 */
typedef int32_t (*GzipInflateReadCallback)(void* context, uint8_t* buffer, size_t size);

/** Allocate decompressor
 *
 * @param      window_size        The history size, 32 KB to be able to read any archive
 * @param      input_buffer       The buffer for compressed data, must outlive the instance
 * @param      input_buffer_size  The input buffer size
 * @param      read_callback      The callback that reads compressed data
 * @param      read_context       The callback context
 *
 * @return     GzipInflate instance
 */
GzipInflate* gzip_inflate_alloc(
    size_t window_size,
    uint8_t* input_buffer,
    size_t input_buffer_size,
    GzipInflateReadCallback read_callback,
    void* read_context);

/** Free decompressor
 *
 * @param      instance  The GzipInflate instance
 */
void gzip_inflate_free(GzipInflate* instance);

/** Start from the beginning: drop all state and read gzip header
 *
 * Has to be called once before the first read. The caller rewinds the input.
 *
 * @param      instance  The GzipInflate instance
 *
 * @return     true if the header is valid
 */
bool gzip_inflate_start(GzipInflate* instance);

/** Decompress exactly `size` bytes
 *
 * Fails if the archive is damaged or has less data left. Content of `data` is
 * undefined after a failure, and all following reads fail too.
 *
 * Does not calculate the checksum: it can only be compared after the last byte,
 * and that point is reported as a failure anyway.
 *
 * @param      instance  The GzipInflate instance
 * @param      data      The output buffer
 * @param      size      The number of bytes to produce
 *
 * @return     true on success
 */
bool gzip_inflate_read(GzipInflate* instance, uint8_t* data, size_t size);

#ifdef __cplusplus
}
#endif
