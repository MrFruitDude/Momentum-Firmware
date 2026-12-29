#include "generic.h"
#include "common_i.h"
#include <lib/toolbox/stream/stream.h>
#include <lib/flipper_format/flipper_format_i.h>
#include <furi_hal_subghz.h>

#define TAG "SubGhzBlockGeneric"

// Main things: subghz protocols working (serialize, deserialize, decode and encode)
// with flipper_format data isolated from upper level subghz functions and structures.
// So if we need change something inside of protocol data - we need use this API from protocols to get and set data

SubGhzBlockGenericGlobal subghz_block_generic_global; //global structure for subghz

void subghz_block_generic_global_counter_override_set(uint32_t counter) {
    subghz_block_generic_global.new_cnt = counter; // set global variable
    subghz_block_generic_global.cnt_need_override = true; // set flag for protocols
}

bool subghz_block_generic_global_counter_override_get(uint32_t* counter) {
    // if override flag was enabled then return succes TRUE and return overrided counter, else return success = FALSE
    // we cut counter bits length to available protocol bits length by the logical AND function
    if(subghz_block_generic_global.cnt_need_override) {
        *counter = subghz_block_generic_global.new_cnt &
                   ((0xFFFFFFFF >> (32 - subghz_block_generic_global.cnt_length_bit)));
        subghz_block_generic_global.cnt_need_override = false;
        return true;
    } else {
        return false;
    }
}

void subghz_block_generic_global_button_override_set(uint8_t button) {
    subghz_block_generic_global.new_btn = button; // set global variable
    subghz_block_generic_global.btn_need_override = true; // set flag for protocols
}

bool subghz_block_generic_global_button_override_get(uint8_t* button) {
    // if override flag was enabled then return succes TRUE and return overrided button, else return success = FALSE
    // we cut button bits length to available protocol bits length by the logical AND function
    if(subghz_block_generic_global.btn_need_override) {
        *button = subghz_block_generic_global.new_btn &
                  ((0xFF >> (8 - subghz_block_generic_global.btn_length_bit)));
        subghz_block_generic_global.btn_need_override = false;
        return true;
    } else {
        return false;
    }
}

void subghz_block_generic_global_reset(void* p) {
    UNUSED(p);
    // dont reset endless_tx, its used in protocols yield function to undless TX
    bool tmp = subghz_block_generic_global.endless_tx;
    memset(&subghz_block_generic_global, 0, sizeof(subghz_block_generic_global));
    subghz_block_generic_global.endless_tx = tmp;
}

void subghz_block_generic_get_preset_name(const char* preset_name, FuriString* preset_str) {
    const char* preset_name_temp;
    if(!strcmp(preset_name, "AM270")) {
        preset_name_temp = "FuriHalSubGhzPresetOok270Async";
    } else if(!strcmp(preset_name, "AM650")) {
        preset_name_temp = "FuriHalSubGhzPresetOok650Async";
    } else if(!strcmp(preset_name, "FM238")) {
        preset_name_temp = "FuriHalSubGhzPreset2FSKDev238Async";
    } else if(!strcmp(preset_name, "FM12K")) {
        preset_name_temp = "FuriHalSubGhzPreset2FSKDev12KAsync";
    } else if(!strcmp(preset_name, "FM476")) {
        preset_name_temp = "FuriHalSubGhzPreset2FSKDev476Async";
    } else {
        preset_name_temp = "FuriHalSubGhzPresetCustom";
    }
    furi_string_set(preset_str, preset_name_temp);
}

SubGhzProtocolStatus subghz_block_generic_serialize_common(
    const char* protocol_name,
    FlipperFormat* flipper_format,
    SubGhzRadioPreset* preset) {
    SubGhzProtocolStatus res = SubGhzProtocolStatusError;
    FuriString* temp_str;
    temp_str = furi_string_alloc();
    do {
        stream_clean(flipper_format_get_raw_stream(flipper_format));
        if(!flipper_format_write_header_cstr(
               flipper_format, SUBGHZ_KEY_FILE_TYPE, SUBGHZ_KEY_FILE_VERSION)) {
            FURI_LOG_E(TAG, "Unable to add header");
            res = SubGhzProtocolStatusErrorParserHeader;
            break;
        }

        if(!flipper_format_write_uint32(flipper_format, "Frequency", &preset->frequency, 1)) {
            FURI_LOG_E(TAG, "Unable to add Frequency");
            res = SubGhzProtocolStatusErrorParserFrequency;
            break;
        }

        subghz_block_generic_get_preset_name(furi_string_get_cstr(preset->name), temp_str);
        if(!flipper_format_write_string_cstr(
               flipper_format, "Preset", furi_string_get_cstr(temp_str))) {
            FURI_LOG_E(TAG, "Unable to add Preset");
            res = SubGhzProtocolStatusErrorParserPreset;
            break;
        }
        if(!strcmp(furi_string_get_cstr(temp_str), "FuriHalSubGhzPresetCustom")) {
            if(!flipper_format_write_string_cstr(
                   flipper_format, "Custom_preset_module", "CC1101")) {
                FURI_LOG_E(TAG, "Unable to add Custom_preset_module");
                res = SubGhzProtocolStatusErrorParserCustomPreset;
                break;
            }
            if(!flipper_format_write_hex(
                   flipper_format, "Custom_preset_data", preset->data, preset->data_size)) {
                FURI_LOG_E(TAG, "Unable to add Custom_preset_data");
                res = SubGhzProtocolStatusErrorParserCustomPreset;
                break;
            }
        }
        if(!flipper_format_write_float(flipper_format, "Lat", &preset->latitude, 1)) {
            FURI_LOG_E(TAG, "Unable to add Lat");
            res = SubGhzProtocolStatusErrorParserLatitude;
            break;
        }
        if(!flipper_format_write_float(flipper_format, "Lon", &preset->longitude, 1)) {
            FURI_LOG_E(TAG, "Unable to add Lon");
            res = SubGhzProtocolStatusErrorParserLongitude;
            break;
        }
        if(!flipper_format_write_string_cstr(flipper_format, "Protocol", protocol_name)) {
            FURI_LOG_E(TAG, "Unable to add Protocol");
            res = SubGhzProtocolStatusErrorParserProtocolName;
            break;
        }

        res = SubGhzProtocolStatusOk;
    } while(false);
    furi_string_free(temp_str);
    return res;
}

SubGhzProtocolStatus subghz_block_generic_serialize(
    SubGhzBlockGeneric* instance,
    FlipperFormat* flipper_format,
    SubGhzRadioPreset* preset) {
    furi_check(instance);
    SubGhzProtocolStatus res =
        subghz_block_generic_serialize_common(instance->protocol_name, flipper_format, preset);
    if(res != SubGhzProtocolStatusOk) return res;
    res = SubGhzProtocolStatusError;
    do {
        uint32_t temp = instance->data_count_bit;
        if(!flipper_format_write_uint32(flipper_format, "Bit", &temp, 1)) {
            FURI_LOG_E(TAG, "Unable to add Bit");
            res = SubGhzProtocolStatusErrorParserBitCount;
            break;
        }

        uint8_t key_data[sizeof(uint64_t)] = {0};
        for(size_t i = 0; i < sizeof(uint64_t); i++) {
            key_data[sizeof(uint64_t) - i - 1] = (instance->data >> (i * 8)) & 0xFF;
        }

        if(!flipper_format_write_hex(flipper_format, "Key", key_data, sizeof(uint64_t))) {
            FURI_LOG_E(TAG, "Unable to add Key");
            res = SubGhzProtocolStatusErrorParserKey;
            break;
        }

        // Nice One - Manual adding support
        if(instance->data_count_bit == 72 &&
           (strcmp(instance->protocol_name, "Nice FloR-S") == 0)) {
            uint32_t temp = (instance->data_2 >> 4) & 0xFFFFF;
            if(!flipper_format_write_uint32(flipper_format, "Data", &temp, 1)) {
                FURI_LOG_E(TAG, "Unable to add Data");
                break;
            }
        }
        res = SubGhzProtocolStatusOk;
    } while(false);
    return res;
}

bool subghz_block_rewind(FlipperFormat* flipper_format) {
    if(flipper_format_rewind(flipper_format)) return true;
    FURI_LOG_E(TAG, "Rewind error");
    return false;
}

SubGhzProtocolStatus
    subghz_block_generic_deserialize(SubGhzBlockGeneric* instance, FlipperFormat* flipper_format) {
    furi_check(instance);

    if(!subghz_block_rewind(flipper_format)) return SubGhzProtocolStatusErrorParserOthers;
    uint32_t count_bit;
    if(!flipper_format_read_uint32(flipper_format, "Bit", &count_bit, 1)) {
        FURI_LOG_E(TAG, "Missing Bit");
        return SubGhzProtocolStatusErrorParserBitCount;
    }
    instance->data_count_bit = (uint16_t)count_bit;

    uint64_t data;
    if(!flipper_format_read_hex(flipper_format, "Key", (uint8_t*)&data, sizeof(data))) {
        FURI_LOG_E(TAG, "Missing Key");
        return SubGhzProtocolStatusErrorParserKey;
    }
    instance->data = __builtin_bswap64(data);
    return SubGhzProtocolStatusOk;
}

SubGhzProtocolStatus subghz_block_generic_deserialize_check_count_bit(
    SubGhzBlockGeneric* instance,
    FlipperFormat* flipper_format,
    uint16_t count_bit) {
    furi_check(instance);
    SubGhzProtocolStatus ret = SubGhzProtocolStatusError;
    do {
        ret = subghz_block_generic_deserialize(instance, flipper_format);
        if(ret != SubGhzProtocolStatusOk) {
            break;
        }
        if(instance->data_count_bit != count_bit) {
            FURI_LOG_D(TAG, "Wrong number of bits in key");
            ret = SubGhzProtocolStatusErrorValueBitCount;
            break;
        }
    } while(false);
    return ret;
}

bool subghz_block_update_hex64(FlipperFormat* flipper_format, const char* key, uint64_t data) {
    data = __builtin_bswap64(data);
    if(flipper_format_update_hex(flipper_format, key, (uint8_t*)&data, sizeof(data))) return true;
    FURI_LOG_E(TAG, "Unable to update %s", key);
    return false;
}

SubGhzProtocolStatus subghz_block_read_te(FlipperFormat* flipper_format, uint32_t* te) {
    if(!subghz_block_rewind(flipper_format)) return SubGhzProtocolStatusErrorParserOthers;
    if(flipper_format_read_uint32(flipper_format, "TE", te, 1)) return SubGhzProtocolStatusOk;
    FURI_LOG_E(TAG, "Missing TE");
    return SubGhzProtocolStatusErrorParserTe;
}

bool subghz_block_read_counter_mode(FlipperFormat* flipper_format, uint8_t* mode) {
    if(!subghz_block_rewind(flipper_format)) return false;
    uint32_t value;
    if(!flipper_format_read_uint32(flipper_format, "CounterMode", &value, 1)) value = 0;
    *mode = value;
    return true;
}

bool subghz_block_read_data_2(SubGhzBlockGeneric* instance, FlipperFormat* flipper_format) {
    uint64_t data = 0;
    if(!subghz_block_rewind(flipper_format)) return false;
    if(!flipper_format_read_hex(flipper_format, "Data", (uint8_t*)&data, sizeof(data))) {
        FURI_LOG_E(TAG, "Missing Data");
        return false;
    }
    instance->data_2 = __builtin_bswap64(data);
    return true;
}

SubGhzProtocolStatus subghz_block_generic_serialize_data_2(
    SubGhzBlockGeneric* instance,
    FlipperFormat* flipper_format,
    SubGhzRadioPreset* preset) {
    SubGhzProtocolStatus ret = subghz_block_generic_serialize(instance, flipper_format, preset);
    uint64_t data = __builtin_bswap64(instance->data_2);
    if(!subghz_block_rewind(flipper_format)) {
        ret = SubGhzProtocolStatusErrorParserOthers;
    } else if(
        ret == SubGhzProtocolStatusOk &&
        !flipper_format_insert_or_update_hex(
            flipper_format, "Data", (uint8_t*)&data, sizeof(data))) {
        FURI_LOG_E(TAG, "Unable to add Data");
        ret = SubGhzProtocolStatusErrorParserOthers;
    }
    return ret;
}

bool subghz_block_counter_add(uint32_t* counter, uint32_t first, uint32_t last, bool bypass) {
    int32_t add = furi_hal_subghz_get_rolling_counter_mult();
    if(add == -0x7FFFFFFF && !bypass) return false;
    if(!subghz_block_generic_global_counter_override_get(counter)) {
        *counter += add;
        if(*counter > last) *counter = first;
    }
    if(*counter < first) *counter = first;
    return true;
}

void subghz_block_counter_jump(uint32_t* counter, uint32_t first, uint32_t last) {
    uint32_t value = *counter;
    if(value + 1 > last) {
        value = first;
    } else if(value && value >= first && value != last - 1) {
        value = last - 1;
    } else {
        value++;
    }
    *counter = value;
}

void subghz_block_counter_next(uint32_t* counter, uint32_t first, uint32_t last, bool bypass) {
    if(!subghz_block_counter_add(counter, first, last, bypass)) {
        subghz_block_counter_jump(counter, first, last);
    }
}

void* subghz_block_decoder_alloc(const SubGhzProtocol* protocol, size_t size) {
    SubGhzBlockCommonDecoder* instance = malloc(size);
    instance->base.protocol = protocol;
    instance->generic.protocol_name = protocol->name;
    return instance;
}

void subghz_block_cat_dip(FuriString* output, uint32_t data, const char* format) {
    for(; *format; format++) {
        char c = *format;
        if(c >= 'a' && c <= 'p') c = '0' + ((data >> (c - 'a')) & 1);
        furi_string_push_back(output, c);
    }
}

void subghz_block_cat_dip3_line(FuriString* output, uint32_t data, uint8_t count, char position) {
    furi_string_cat_printf(output, "  %c:   ", position);
    uint32_t value = (position == '+') ? 3 : (position == 'o') ? 2 : 0;
    while(count) {
        count--;
        furi_string_push_back(output, ((data >> (count * 2)) & 3) == value ? '*' : '_');
    }
}

void subghz_block_cat_dip3(FuriString* output, uint32_t data, uint8_t count) {
    for(const char* position = "+o-"; *position; position++) {
        subghz_block_cat_dip3_line(output, data, count, *position);
        furi_string_cat(output, "\r\n");
    }
}
