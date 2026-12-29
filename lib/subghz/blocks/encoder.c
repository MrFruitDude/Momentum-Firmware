#include "encoder.h"
#include "math.h"
#include "common_i.h"
#include <core/check.h>

#define TAG "SubGhzBlockEncoder"

void subghz_protocol_blocks_set_bit_array(
    bool bit_value,
    uint8_t data_array[],
    size_t set_index_bit,
    size_t max_size_array) {
    furi_check(set_index_bit < max_size_array * 8);
    bit_write(data_array[set_index_bit >> 3], 7 - (set_index_bit & 0x7), bit_value);
}

bool subghz_protocol_blocks_get_bit_array(uint8_t data_array[], size_t read_index_bit) {
    return bit_read(data_array[read_index_bit >> 3], 7 - (read_index_bit & 0x7));
}

size_t subghz_protocol_blocks_get_upload_from_bit_array(
    uint8_t data_array[],
    size_t count_bit_data_array,
    LevelDuration* upload,
    size_t max_size_upload,
    uint32_t duration_bit,
    SubGhzProtocolBlockAlignBit align_bit) {
    size_t bias_bit = 0;
    size_t size_upload = 0;
    uint32_t duration = duration_bit;

    if(align_bit == SubGhzProtocolBlockAlignBitRight) {
        if(count_bit_data_array & 0x7) {
            bias_bit = 8 - (count_bit_data_array & 0x7);
        }
    }
    size_t index_bit = bias_bit;

    bool last_bit = subghz_protocol_blocks_get_bit_array(data_array, index_bit++);
    for(size_t i = 1 + bias_bit; i < count_bit_data_array + bias_bit; i++) {
        if(last_bit == subghz_protocol_blocks_get_bit_array(data_array, index_bit)) {
            duration += duration_bit;
        } else {
            if(size_upload > max_size_upload) {
                furi_crash("SubGhz: Encoder buffer overflow");
            }
            upload[size_upload++] = level_duration_make(
                subghz_protocol_blocks_get_bit_array(data_array, index_bit - 1), duration);
            last_bit = !last_bit;
            duration = duration_bit;
        }
        index_bit++;
    }
    upload[size_upload++] = level_duration_make(
        subghz_protocol_blocks_get_bit_array(data_array, index_bit - 1), duration);
    return size_upload;
}

void* subghz_block_encoder_alloc(
    const SubGhzProtocol* protocol,
    size_t size,
    size_t size_upload,
    size_t repeat) {
    SubGhzBlockCommonEncoder* instance = malloc(size);
    instance->base.protocol = protocol;
    instance->generic.protocol_name = protocol->name;
    instance->encoder.repeat = repeat;
    instance->encoder.size_upload = size_upload;
    instance->encoder.upload = malloc(size_upload * sizeof(LevelDuration));
    return instance;
}

LevelDuration* subghz_block_upload_bits(
    LevelDuration* upload,
    const SubGhzBlockPwmBits* bits,
    uint64_t data,
    uint8_t count,
    uint32_t te) {
    while(count) {
        count--;
        const uint16_t* pulse = bits->pulse[bit_read(data, count)];
        *upload++ = level_duration_make(bits->level, pulse[0] * te);
        *upload++ = level_duration_make(!bits->level, pulse[1] * te);
    }
    return upload;
}

LevelDuration* subghz_block_upload_pairs(LevelDuration* upload, size_t count, uint32_t te) {
    while(count--) {
        *upload++ = level_duration_make(true, te);
        *upload++ = level_duration_make(false, te);
    }
    return upload;
}

LevelDuration* subghz_block_upload_edges(
    LevelDuration* upload,
    bool level,
    const uint16_t* edge,
    uint8_t count,
    uint32_t te) {
    while(count--) {
        *upload++ = level_duration_make(level, *edge++ * te);
        level = !level;
    }
    return upload;
}

LevelDuration* subghz_block_upload_manchester(
    LevelDuration* upload,
    uint8_t mode,
    uint64_t data,
    uint8_t count,
    uint32_t te) {
    while(count) {
        count--;
        bool level = bit_read(data, count) ^ (mode >> 1);
        for(size_t half = 0; half < 2; half++) {
            level = !level;
            if((mode & SubGhzBlockManchesterJoin) &&
               level_duration_get_level(upload[-1]) == level) {
                upload[-1].duration += te;
            } else {
                *upload++ = level_duration_make(level, te);
            }
            mode |= SubGhzBlockManchesterJoin;
        }
    }
    return upload;
}

LevelDuration* subghz_block_upload_pause(LevelDuration* upload, uint32_t duration) {
    if(!level_duration_get_level(upload[-1])) upload--;
    *upload++ = level_duration_make(false, duration);
    return upload;
}

bool subghz_block_encoder_upload(void* context, const SubGhzBlockPwm* pwm, uint32_t te) {
    SubGhzBlockCommonEncoder* instance = context;
    uint8_t count = instance->generic.data_count_bit;
    size_t size = pwm->pairs * 2 + pwm->head + instance->generic.data_count_bit * 2 + pwm->tail;
    if(size > instance->encoder.size_upload) {
        FURI_LOG_E(TAG, "Size upload exceeds allocated encoder buffer.");
        return false;
    }
    instance->encoder.size_upload = size;

    bool level = pwm->bits.level ^ (pwm->head & 1);
    LevelDuration* upload = subghz_block_upload_pairs(
        instance->encoder.upload, pwm->pairs, pwm->bits.pulse[0][0] * te);
    upload = subghz_block_upload_edges(upload, level, pwm->edge, pwm->head, te);
    upload = subghz_block_upload_bits(upload, &pwm->bits, instance->generic.data, count, te);
    uint32_t last = pwm->last[instance->generic.data & 1];
    if(last) upload[-1].duration = last * te;
    subghz_block_upload_edges(upload, pwm->bits.level, &pwm->edge[pwm->head], pwm->tail, te);
    return true;
}

void subghz_block_encoder_read_repeat(void* context, FlipperFormat* flipper_format) {
    SubGhzBlockCommonEncoder* instance = context;
    // Optional value
    flipper_format_read_uint32(flipper_format, "Repeat", (uint32_t*)&instance->encoder.repeat, 1);
}

// Inlined on purpose, one call level less keeps the stack as small as before
static inline SubGhzProtocolStatus subghz_block_encoder_load(
    SubGhzBlockCommonEncoder* instance,
    FlipperFormat* flipper_format,
    uint16_t count_bit) {
    SubGhzProtocolStatus ret =
        count_bit ? subghz_block_generic_deserialize_check_count_bit(
                        &instance->generic, flipper_format, count_bit) :
                    subghz_block_generic_deserialize(&instance->generic, flipper_format);
    if(ret == SubGhzProtocolStatusOk) {
        subghz_block_encoder_read_repeat(instance, flipper_format);
    }
    return ret;
}

SubGhzProtocolStatus subghz_block_encoder_deserialize(
    void* context,
    FlipperFormat* flipper_format,
    uint16_t count_bit) {
    return subghz_block_encoder_load(context, flipper_format, count_bit);
}

SubGhzProtocolStatus
    subghz_block_encoder_start(void* context, const SubGhzBlockPwm* pwm, uint32_t te) {
    SubGhzBlockCommonEncoder* instance = context;
    if(!subghz_block_encoder_upload(instance, pwm, te)) {
        return SubGhzProtocolStatusErrorEncoderGetUpload;
    }
    instance->encoder.is_running = true;
    return SubGhzProtocolStatusOk;
}

SubGhzProtocolStatus subghz_block_encoder_deserialize_pwm(
    void* context,
    FlipperFormat* flipper_format,
    const SubGhzBlockPwm* pwm) {
    SubGhzProtocolStatus ret = subghz_block_encoder_load(context, flipper_format, pwm->count_bit);
    if(ret == SubGhzProtocolStatusOk) ret = subghz_block_encoder_start(context, pwm, 1);
    return ret;
}

bool subghz_block_encoder_save(void* context, FlipperFormat* flipper_format) {
    SubGhzBlockCommonEncoder* instance = context;
    if(!subghz_block_rewind(flipper_format) ||
       !subghz_block_update_hex64(flipper_format, "Key", instance->generic.data)) {
        return false;
    }
    instance->encoder.is_running = true;
    return true;
}
