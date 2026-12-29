/** Members of structs as values in a file. Only for the firmware, not for apps: it is not in SDK_HEADERS. */
#pragma once
#include "flipper_format.h"
#include "flipper_format_stream.h"

#ifdef __cplusplus
extern "C" {
#endif

/** One member of a struct that is stored under a key */
typedef struct {
    const char* key;
    uint8_t type; /**< FlipperStreamValue, not a string */
    uint8_t count; /**< Number of values */
    uint16_t offset; /**< Place in the struct */
} FlipperFormatField;

#define FLIPPER_FORMAT_FIELD(struct_type, member, key, type, count) \
    {key, FlipperStreamValue##type, count, offsetof(struct_type, member)}

/** Read one member of a struct, the key can differ from the one in the field */
bool flipper_format_read_field(
    FlipperFormat* flipper_format,
    const char* key,
    const FlipperFormatField* field,
    void* data);

/** Write one member of a struct, the key can differ from the one in the field */
bool flipper_format_write_field(
    FlipperFormat* flipper_format,
    const char* key,
    const FlipperFormatField* field,
    const void* data);

/** Read members of a struct in this order, stops at the first one that is missing or wrong */
bool flipper_format_read_fields(
    FlipperFormat* flipper_format,
    const FlipperFormatField* fields,
    size_t count,
    void* data);

/** Write members of a struct in this order, stops at the first error */
bool flipper_format_write_fields(
    FlipperFormat* flipper_format,
    const FlipperFormatField* fields,
    size_t count,
    const void* data);

#ifdef __cplusplus
}
#endif
