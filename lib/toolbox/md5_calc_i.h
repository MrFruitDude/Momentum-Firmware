/**
 * @file md5_calc_i.h
 * Internal API for calculating MD5 of a file with an option to stop early
 */

#pragma once

#include "md5_calc.h"

#ifdef __cplusplus
extern "C" {
#endif

/** Called before every read, return true to stop the calculation */
typedef bool (*Md5CalcShouldStopCallback)(void* context);

/** Same as md5_string_calc_file(), but returns false once should_stop returns true.
 * In that case file_error is FSE_OK and output is left untouched.
 */
bool md5_string_calc_file_ex(
    File* file,
    const char* path,
    FuriString* output,
    FS_Error* file_error,
    Md5CalcShouldStopCallback should_stop,
    void* context);

#ifdef __cplusplus
}
#endif
