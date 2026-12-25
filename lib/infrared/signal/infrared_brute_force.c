#include "infrared_brute_force.h"

#include <stdlib.h>
#include <m-dict.h>
#include <m-array.h>
#include <flipper_format/flipper_format.h>
#include <storage/storage.h>
#include <toolbox/hex.h>
#include <infrared.h>
#include <infrared_worker.h>
#include <furi_hal_infrared.h>

#include "infrared_signal.h"

#define TAG "InfraredBruteforce"

#define INFRARED_FILE_HEADER     "IR signals file"
#define INFRARED_LIBRARY_HEADER  "IR library file"
#define INFRARED_LIBRARY_VERSION (1)

ARRAY_DEF(SignalPositionArray, size_t, M_DEFAULT_OPLIST); //-V658

typedef struct {
    size_t index;
    SignalPositionArray_t signals;
} InfraredBruteForceRecord;

static inline void ir_bf_record_init(InfraredBruteForceRecord* record) {
    record->index = 0;
    SignalPositionArray_init(record->signals);
}
#define IR_BF_RECORD_INIT(r) (ir_bf_record_init(&(r)))

static inline void
    ir_bf_record_init_set(InfraredBruteForceRecord* dest, const InfraredBruteForceRecord* src) {
    dest->index = src->index;
    SignalPositionArray_init_set(dest->signals, src->signals);
}
#define IR_BF_RECORD_INIT_SET(d, s) (ir_bf_record_init_set(&(d), &(s)))

static inline void
    ir_bf_record_set(InfraredBruteForceRecord* dest, const InfraredBruteForceRecord* src) {
    dest->index = src->index;
    SignalPositionArray_set(dest->signals, src->signals);
}
#define IR_BF_RECORD_SET(d, s) (ir_bf_record_set(&(d), &(s)))

static inline void ir_bf_record_clear(InfraredBruteForceRecord* record) {
    SignalPositionArray_clear(record->signals);
}
#define IR_BF_RECORD_CLEAR(r) (ir_bf_record_clear(&(r)))

#define IR_BF_RECORD_OPLIST           \
    (INIT(IR_BF_RECORD_INIT),         \
     INIT_SET(IR_BF_RECORD_INIT_SET), \
     SET(IR_BF_RECORD_SET),           \
     CLEAR(IR_BF_RECORD_CLEAR))

DICT_DEF2(
    InfraredBruteForceRecordDict,
    FuriString*,
    FURI_STRING_OPLIST,
    InfraredBruteForceRecord,
    IR_BF_RECORD_OPLIST);

struct InfraredBruteForce {
    FlipperFormat* ff;
    const char* db_filename;
    FuriString* current_record_name;
    InfraredBruteForceRecord current_record;
    InfraredSignal* current_signal;
    InfraredBruteForceRecordDict_t records;
    bool is_started;
};

InfraredBruteForce* infrared_brute_force_alloc(void) {
    InfraredBruteForce* brute_force = malloc(sizeof(InfraredBruteForce));
    brute_force->ff = NULL;
    brute_force->db_filename = NULL;
    brute_force->current_signal = NULL;
    brute_force->is_started = false;
    brute_force->current_record_name = furi_string_alloc();
    InfraredBruteForceRecordDict_init(brute_force->records);
    return brute_force;
}

void infrared_brute_force_free(InfraredBruteForce* brute_force) {
    furi_check(brute_force);
    furi_assert(!brute_force->is_started);
    InfraredBruteForceRecordDict_clear(brute_force->records);
    furi_string_free(brute_force->current_record_name);
    free(brute_force);
}

void infrared_brute_force_set_db_filename(InfraredBruteForce* brute_force, const char* db_filename) {
    furi_check(brute_force);
    furi_assert(!brute_force->is_started);
    brute_force->db_filename = db_filename;
}

// Fast scanner for library files. It makes the same checks as infrared_signal_read_body(), but reads
// the file only once and keeps no signal data. It only knows the exact layout that library files are
// written in. For anything else it gives up, and the regular reader starts over.
#define SCANNER_FILE_START  "Filetype: " INFRARED_LIBRARY_HEADER "\nVersion: 1\n"
#define SCANNER_BLOCK_SIZE  (1024) // Whole sectors, same size as the stream cache
#define SCANNER_WINDOW_SIZE (128) // Enough for a name, and for everything from there to the data
#define SCANNER_MAX_DIGITS  (9) // Always fits in uint32_t

typedef struct {
    File* file;
    char* buffer; // Room for unread text (window), then one block, then the terminating zeros
    const char* pos;
    const char* end;
    size_t end_position; // Position of end in the file
} InfraredLibraryScanner;

// Text is parsed up to the terminating zero, so there are no other checks for the end of the buffer
static void infrared_library_scanner_fill(InfraredLibraryScanner* scanner) {
    const size_t unread = scanner->end - scanner->pos;
    if(unread >= SCANNER_WINDOW_SIZE) return;

    char* block = scanner->buffer + SCANNER_WINDOW_SIZE;
    scanner->pos = memmove(block - unread, scanner->pos, unread);
    const size_t size = storage_file_read(scanner->file, block, SCANNER_BLOCK_SIZE);
    block[size] = '\0';
    block[size + 1] = '\0'; // Hex digits are read in pairs
    scanner->end = block + size;
    scanner->end_position += size;
}

static bool infrared_library_scanner_skip(const char** pos, const char* text) {
    const char* current = *pos;
    while(*text) {
        if(*current++ != *text++) return false;
    }
    *pos = current;
    return true;
}

static bool infrared_library_scanner_skip_number(const char** pos, uint32_t* value) {
    const char* start = *pos;
    *value = 0;
    while(**pos >= '0' && **pos <= '9') {
        *value = *value * 10 + (*(*pos)++ - '0');
    }
    const size_t digits = *pos - start;
    return digits > 0 && digits <= SCANNER_MAX_DIGITS && *(*pos)++ == '\n';
}

static bool infrared_library_scanner_skip_hex(const char** pos, uint8_t bit_length) {
    uint32_t value = 0;
    for(size_t i = 0; i < 32; i += 8) {
        uint8_t byte;
        const char* text = *pos;
        if(!hex_char_to_uint8(text[0], text[1], &byte)) return false;
        if(text[2] != (i < 24 ? ' ' : '\n')) return false;
        value |= (uint32_t)byte << i;
        *pos += 3;
    }
    return bit_length >= 32 || (value >> bit_length) == 0;
}

static bool infrared_library_scanner_skip_message(const char** pos) {
    char protocol_name[16];
    size_t length = 0;
    while(**pos != '\n') {
        if(**pos == '\0' || length == sizeof(protocol_name) - 1) return false;
        protocol_name[length++] = *(*pos)++;
    }
    protocol_name[length] = '\0';

    const InfraredProtocol protocol = infrared_get_protocol_by_name(protocol_name);
    return infrared_is_protocol_valid(protocol) &&
           infrared_library_scanner_skip(pos, "\naddress: ") &&
           infrared_library_scanner_skip_hex(
               pos, infrared_get_protocol_address_length(protocol)) &&
           infrared_library_scanner_skip(pos, "command: ") &&
           infrared_library_scanner_skip_hex(pos, infrared_get_protocol_command_length(protocol));
}

static bool infrared_library_scanner_skip_timings(InfraredLibraryScanner* scanner) {
    const char* pos = scanner->pos;
    const char* number = pos;
    size_t count = 0;
    while(true) {
        // Most of the file goes through this line
        while(*pos >= '0' && *pos <= '9') {
            pos++;
        }

        const size_t digits = pos - number;
        if(digits > SCANNER_MAX_DIGITS) return false;

        if(pos == scanner->end) {
            // The number may continue in the next block
            scanner->pos = number;
            infrared_library_scanner_fill(scanner);
            number = scanner->pos;
            pos = number + digits;
            if(pos == scanner->end) return false;
            continue;
        }

        if(digits == 0) return false;
        count++;
        if(*pos != ' ') {
            scanner->pos = pos;
            return *pos == '\n' && count <= MAX_TIMINGS_AMOUNT;
        }
        number = ++pos;
    }
}

static bool infrared_library_scanner_skip_body(InfraredLibraryScanner* scanner) {
    infrared_library_scanner_fill(scanner);

    const char** pos = &scanner->pos;
    if(infrared_library_scanner_skip(pos, "\ntype: parsed\nprotocol: ")) {
        return infrared_library_scanner_skip_message(pos);
    }

    uint32_t frequency, duty_cycle;
    return infrared_library_scanner_skip(pos, "\ntype: raw\nfrequency: ") &&
           infrared_library_scanner_skip_number(pos, &frequency) &&
           frequency >= INFRARED_MIN_FREQUENCY && frequency <= INFRARED_MAX_FREQUENCY &&
           infrared_library_scanner_skip(pos, "duty_cycle: 0.") &&
           infrared_library_scanner_skip_number(pos, &duty_cycle) && duty_cycle > 0 &&
           infrared_library_scanner_skip(pos, "data: ") &&
           infrared_library_scanner_skip_timings(scanner);
}

static bool infrared_library_scanner_skip_comment(InfraredLibraryScanner* scanner) {
    const char* line_end;
    while(!(line_end = memchr(scanner->pos, '\n', scanner->end - scanner->pos))) {
        scanner->pos = scanner->end;
        infrared_library_scanner_fill(scanner);
        if(scanner->pos == scanner->end) return false;
    }
    scanner->pos = line_end;
    return true;
}

static bool infrared_library_scanner_read_name(InfraredLibraryScanner* scanner, FuriString* name) {
    if(!infrared_library_scanner_skip(&scanner->pos, "name: ")) return false;

    furi_string_reset(name);
    for(; *scanner->pos != '\n'; scanner->pos++) {
        if(*scanner->pos == '\0' || *scanner->pos == '\r') return false;
        furi_string_push_back(name, *scanner->pos);
    }
    return !furi_string_empty(name);
}

static bool infrared_brute_force_scan_signals(
    InfraredBruteForce* brute_force,
    InfraredLibraryScanner* scanner,
    FuriString* signal_name,
    bool auto_detect_buttons,
    bool ignore_unknown_buttons) {
    infrared_library_scanner_fill(scanner);
    if(!infrared_library_scanner_skip(&scanner->pos, SCANNER_FILE_START)) return false;

    uint32_t auto_detect_button_index = 0;
    while(true) {
        infrared_library_scanner_fill(scanner);
        if(scanner->pos == scanner->end) break;
        if(*scanner->pos == '\n') {
            scanner->pos++;
            continue;
        }
        if(*scanner->pos == '#') {
            if(!infrared_library_scanner_skip_comment(scanner)) break;
            continue;
        }

        if(!infrared_library_scanner_read_name(scanner, signal_name)) return false;
        // The regular reader also stops at the end of the name line
        const size_t signal_start = scanner->end_position - (scanner->end - scanner->pos);
        if(!infrared_library_scanner_skip_body(scanner)) return false;

        InfraredBruteForceRecord* record =
            InfraredBruteForceRecordDict_get(brute_force->records, signal_name);
        if(!record) {
            if(auto_detect_buttons) {
                infrared_brute_force_add_record(
                    brute_force, auto_detect_button_index++, furi_string_get_cstr(signal_name));
                record = InfraredBruteForceRecordDict_get(brute_force->records, signal_name);
            } else if(ignore_unknown_buttons) {
                continue;
            } else {
                return false;
            }
        }
        SignalPositionArray_push_back(record->signals, signal_start);
    }

    // Reading also stops when the card is pulled out
    return storage_file_get_error(scanner->file) == FSE_OK &&
           storage_file_size(scanner->file) == scanner->end_position;
}

// Returns false without having changed anything if the file has to be read by the regular reader
static bool infrared_brute_force_scan_library(
    InfraredBruteForce* brute_force,
    bool auto_detect_buttons,
    bool ignore_unknown_buttons) {
    // Undoing an unfinished scan is only possible if there was nothing before it
    if(auto_detect_buttons && InfraredBruteForceRecordDict_size(brute_force->records)) {
        return false;
    }
    InfraredBruteForceRecordDict_it_t it;
    for(InfraredBruteForceRecordDict_it(it, brute_force->records);
        !InfraredBruteForceRecordDict_end_p(it);
        InfraredBruteForceRecordDict_next(it)) {
        if(SignalPositionArray_size(InfraredBruteForceRecordDict_cref(it)->value.signals)) {
            return false;
        }
    }

    InfraredLibraryScanner scanner = {0};
    scanner.file = storage_file_alloc(furi_record_open(RECORD_STORAGE));
    scanner.buffer = malloc(SCANNER_WINDOW_SIZE + SCANNER_BLOCK_SIZE + 2);
    scanner.pos = scanner.end = scanner.buffer + SCANNER_WINDOW_SIZE;
    FuriString* signal_name = furi_string_alloc();

    // Same access mode as the regular reader, so that both can open the same files
    const bool success =
        storage_file_open(
            scanner.file, brute_force->db_filename, FSAM_READ_WRITE, FSOM_OPEN_EXISTING) &&
        infrared_brute_force_scan_signals(
            brute_force, &scanner, signal_name, auto_detect_buttons, ignore_unknown_buttons);

    furi_string_free(signal_name);
    free(scanner.buffer);
    storage_file_close(scanner.file);
    storage_file_free(scanner.file);
    furi_record_close(RECORD_STORAGE);

    if(!success) {
        // Clear and init also give the memory back to the regular reader, a reset would keep it
        if(auto_detect_buttons) {
            InfraredBruteForceRecordDict_clear(brute_force->records);
            InfraredBruteForceRecordDict_init(brute_force->records);
        } else {
            for(InfraredBruteForceRecordDict_it(it, brute_force->records);
                !InfraredBruteForceRecordDict_end_p(it);
                InfraredBruteForceRecordDict_next(it)) {
                InfraredBruteForceRecord* record = &InfraredBruteForceRecordDict_ref(it)->value;
                SignalPositionArray_clear(record->signals);
                SignalPositionArray_init(record->signals);
            }
        }
    }
    return success;
}

InfraredErrorCode infrared_brute_force_calculate_messages_ex(
    InfraredBruteForce* brute_force,
    bool auto_detect_buttons,
    bool ignore_unknown_buttons) {
    furi_check(brute_force);
    furi_assert(!brute_force->is_started);
    furi_assert(brute_force->db_filename);

    if(infrared_brute_force_scan_library(
           brute_force, auto_detect_buttons, ignore_unknown_buttons)) {
        return InfraredErrorCodeNone;
    }

    InfraredErrorCode error = InfraredErrorCodeNone;

    Storage* storage = furi_record_open(RECORD_STORAGE);
    FlipperFormat* ff = flipper_format_buffered_file_alloc(storage);
    FuriString* signal_name = furi_string_alloc();
    InfraredSignal* signal = infrared_signal_alloc();

    do {
        if(!flipper_format_buffered_file_open_existing(ff, brute_force->db_filename)) {
            error = InfraredErrorCodeFileOperationFailed;
            break;
        }

        uint32_t version;
        // Temporarily use signal_name to get header info
        if(!flipper_format_read_header(ff, signal_name, &version)) {
            error = InfraredErrorCodeFileOperationFailed;
            break;
        }

        if(furi_string_equal(signal_name, INFRARED_FILE_HEADER)) {
            FURI_LOG_E(TAG, "Remote file can't be loaded in this context");
            error = InfraredErrorCodeWrongFileType;
            break;
        }

        if(!furi_string_equal(signal_name, INFRARED_LIBRARY_HEADER)) {
            error = InfraredErrorCodeWrongFileType;
            FURI_LOG_E(TAG, "Filetype unknown");
            break;
        }

        if(version != INFRARED_LIBRARY_VERSION) {
            error = InfraredErrorCodeWrongFileVersion;
            FURI_LOG_E(TAG, "Wrong file version");
            break;
        }

        bool signal_valid = false;
        uint32_t auto_detect_button_index = 0;
        while(infrared_signal_read_name(ff, signal_name) == InfraredErrorCodeNone) {
            size_t signal_start = flipper_format_tell(ff);
            error = infrared_signal_read_body(signal, ff);
            signal_valid = (!INFRARED_ERROR_PRESENT(error)) && infrared_signal_is_valid(signal);
            if(!signal_valid) break;

            InfraredBruteForceRecord* record =
                InfraredBruteForceRecordDict_get(brute_force->records, signal_name);
            if(!record) {
                if(auto_detect_buttons) {
                    infrared_brute_force_add_record(
                        brute_force,
                        auto_detect_button_index++,
                        furi_string_get_cstr(signal_name));
                    record = InfraredBruteForceRecordDict_get(brute_force->records, signal_name);
                } else if(ignore_unknown_buttons) {
                    continue;
                } else {
                    FURI_LOG_E(TAG, "Unknown signal name: %s", furi_string_get_cstr(signal_name));
                    furi_crash("Unknown signal name");
                }
            }
            SignalPositionArray_push_back(record->signals, signal_start);
        }
        if(!signal_valid) break;
    } while(false);

    infrared_signal_free(signal);
    furi_string_free(signal_name);

    flipper_format_free(ff);
    furi_record_close(RECORD_STORAGE);
    return error;
}

InfraredErrorCode infrared_brute_force_calculate_messages(InfraredBruteForce* brute_force) {
    return infrared_brute_force_calculate_messages_ex(brute_force, false, false);
}

bool infrared_brute_force_start(
    InfraredBruteForce* brute_force,
    uint32_t index,
    uint32_t* record_count) {
    furi_check(brute_force);
    furi_assert(!brute_force->is_started);
    bool success = false;
    *record_count = 0;

    InfraredBruteForceRecordDict_it_t it;
    for(InfraredBruteForceRecordDict_it(it, brute_force->records);
        !InfraredBruteForceRecordDict_end_p(it);
        InfraredBruteForceRecordDict_next(it)) {
        const InfraredBruteForceRecordDict_itref_t* record = InfraredBruteForceRecordDict_cref(it);
        if(record->value.index == index) {
            *record_count = SignalPositionArray_size(record->value.signals);
            if(*record_count) {
                furi_string_set(brute_force->current_record_name, record->key);
                brute_force->current_record = record->value;
            }
            break;
        }
    }

    if(*record_count) {
        Storage* storage = furi_record_open(RECORD_STORAGE);
        brute_force->ff = flipper_format_buffered_file_alloc(storage);
        brute_force->current_signal = infrared_signal_alloc();
        brute_force->is_started = true;
        success =
            flipper_format_buffered_file_open_existing(brute_force->ff, brute_force->db_filename);
        if(!success) infrared_brute_force_stop(brute_force);
    }
    return success;
}

bool infrared_brute_force_is_started(const InfraredBruteForce* brute_force) {
    furi_check(brute_force);
    return brute_force->is_started;
}

void infrared_brute_force_stop(InfraredBruteForce* brute_force) {
    furi_check(brute_force);
    furi_assert(brute_force->is_started);
    furi_string_reset(brute_force->current_record_name);
    infrared_signal_free(brute_force->current_signal);
    flipper_format_free(brute_force->ff);
    brute_force->current_signal = NULL;
    brute_force->ff = NULL;
    brute_force->is_started = false;
    furi_record_close(RECORD_STORAGE);
}

bool infrared_brute_force_send(InfraredBruteForce* brute_force, uint32_t signal_index) {
    furi_check(brute_force);
    furi_assert(brute_force->is_started);

    if(signal_index >= SignalPositionArray_size(brute_force->current_record.signals)) return false;

    size_t signal_start =
        *SignalPositionArray_cget(brute_force->current_record.signals, signal_index);
    if(!flipper_format_seek(brute_force->ff, signal_start, FlipperFormatOffsetFromStart))
        return false;

    if(INFRARED_ERROR_PRESENT(
           infrared_signal_read_body(brute_force->current_signal, brute_force->ff)))
        return false;

    infrared_signal_transmit(brute_force->current_signal);
    return true;
}

void infrared_brute_force_add_record(
    InfraredBruteForce* brute_force,
    uint32_t index,
    const char* name) {
    InfraredBruteForceRecord value;
    ir_bf_record_init(&value);
    value.index = index;
    FuriString* key;
    key = furi_string_alloc_set(name);
    InfraredBruteForceRecordDict_set_at(brute_force->records, key, value);
    furi_string_free(key);
}

void infrared_brute_force_reset(InfraredBruteForce* brute_force) {
    furi_assert(!brute_force->is_started);
    InfraredBruteForceRecordDict_reset(brute_force->records);
}

size_t infrared_brute_force_get_button_count(const InfraredBruteForce* brute_force) {
    size_t size = InfraredBruteForceRecordDict_size(brute_force->records);
    return size;
}

const char*
    infrared_brute_force_get_button_name(const InfraredBruteForce* brute_force, size_t index) {
    if(index >= infrared_brute_force_get_button_count(brute_force)) {
        return NULL;
    }

    InfraredBruteForceRecordDict_it_t it;
    for(InfraredBruteForceRecordDict_it(it, brute_force->records);
        !InfraredBruteForceRecordDict_end_p(it);
        InfraredBruteForceRecordDict_next(it)) {
        // Dict elements are unordered, they may be shuffled while adding elements, so the
        // index used in add_record() may differ when iterating here, so we have to check
        // the stored index not "position" index
        const InfraredBruteForceRecordDict_itref_t* pair = InfraredBruteForceRecordDict_cref(it);
        if(pair->value.index == index) {
            const char* button_name = furi_string_get_cstr(pair->key);
            return button_name;
        }
    }

    return NULL; //just as fallback
}
