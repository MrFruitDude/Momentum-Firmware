#include "linear.h"

#include "../blocks/const.h"
#include "../blocks/decoder.h"
#include "../blocks/encoder.h"
#include "../blocks/generic.h"
#include "../blocks/common_i.h"
#include "../blocks/math.h"

#define TAG "SubGhzProtocolLinear"

static const SubGhzBlockConst subghz_protocol_linear_const = {
    .te_short = 500,
    .te_long = 1500,
    .te_delta = 350,
    .min_count_bit_for_found = 10,
};

struct SubGhzProtocolDecoderLinear {
    SubGhzProtocolDecoderBase base;

    SubGhzBlockDecoder decoder;
    SubGhzBlockGeneric generic;
};

struct SubGhzProtocolEncoderLinear {
    SubGhzProtocolEncoderBase base;

    SubGhzProtocolBlockEncoder encoder;
    SubGhzBlockGeneric generic;
};

typedef enum {
    LinearDecoderStepReset = 0,
    LinearDecoderStepSaveDuration,
    LinearDecoderStepCheckDuration,
} LinearDecoderStep;

static const SubGhzBlockPwm subghz_protocol_linear_pwm = {
    .bits =
        {
            .pulse =
                {
                    {subghz_protocol_linear_const.te_short, subghz_protocol_linear_const.te_long},
                    {subghz_protocol_linear_const.te_long, subghz_protocol_linear_const.te_short},
                },
            .level = true,
        },
    .count_bit = subghz_protocol_linear_const.min_count_bit_for_found,
    .last =
        {
            subghz_protocol_linear_const.te_short * 44,
            subghz_protocol_linear_const.te_short * 42,
        },
};

SUBGHZ_ASSERT_DECODER(SubGhzProtocolDecoderLinear);
SUBGHZ_ASSERT_ENCODER(SubGhzProtocolEncoderLinear);

const SubGhzProtocolDecoder subghz_protocol_linear_decoder = {
    .alloc = subghz_protocol_decoder_linear_alloc,
    .free = subghz_protocol_decoder_linear_free,

    .feed = subghz_protocol_decoder_linear_feed,
    .reset = subghz_protocol_decoder_linear_reset,

    .get_hash_data = NULL,
    .get_hash_data_long = subghz_protocol_decoder_linear_get_hash_data,
    .serialize = subghz_protocol_decoder_linear_serialize,
    .deserialize = subghz_protocol_decoder_linear_deserialize,
    .get_string = subghz_protocol_decoder_linear_get_string,
    .get_string_brief = NULL,
};

const SubGhzProtocolEncoder subghz_protocol_linear_encoder = {
    .alloc = subghz_protocol_encoder_linear_alloc,
    .free = subghz_protocol_encoder_linear_free,

    .deserialize = subghz_protocol_encoder_linear_deserialize,
    .stop = subghz_protocol_encoder_linear_stop,
    .yield = subghz_protocol_encoder_linear_yield,
};

const SubGhzProtocol subghz_protocol_linear = {
    .name = SUBGHZ_PROTOCOL_LINEAR_NAME,
    .type = SubGhzProtocolTypeStatic,
    .flag = SubGhzProtocolFlag_315 | SubGhzProtocolFlag_AM | SubGhzProtocolFlag_Decodable |
            SubGhzProtocolFlag_Load | SubGhzProtocolFlag_Save | SubGhzProtocolFlag_Send,

    .decoder = &subghz_protocol_linear_decoder,
    .encoder = &subghz_protocol_linear_encoder,
};

void* subghz_protocol_encoder_linear_alloc(SubGhzEnvironment* environment) {
    UNUSED(environment);
    //max 10bit*2 + 2 (start, stop)
    return subghz_block_encoder_alloc(
        &subghz_protocol_linear, sizeof(SubGhzProtocolEncoderLinear), 28, 3);
}

void subghz_protocol_encoder_linear_free(void* context) {
    furi_assert(context);
    SubGhzProtocolEncoderLinear* instance = context;
    free(instance->encoder.upload);
    free(instance);
}

SubGhzProtocolStatus
    subghz_protocol_encoder_linear_deserialize(void* context, FlipperFormat* flipper_format) {
    furi_assert(context);
    return subghz_block_encoder_deserialize_pwm(
        context, flipper_format, &subghz_protocol_linear_pwm);
}

void subghz_protocol_encoder_linear_stop(void* context) {
    SubGhzProtocolEncoderLinear* instance = context;
    instance->encoder.is_running = false;
}

LevelDuration subghz_protocol_encoder_linear_yield(void* context) {
    SubGhzProtocolEncoderLinear* instance = context;

    if(instance->encoder.repeat == 0 || !instance->encoder.is_running) {
        instance->encoder.is_running = false;
        return level_duration_reset();
    }

    LevelDuration ret = instance->encoder.upload[instance->encoder.front];

    if(++instance->encoder.front == instance->encoder.size_upload) {
        if(!subghz_block_generic_global.endless_tx) instance->encoder.repeat--;
        instance->encoder.front = 0;
    }

    return ret;
}

void* subghz_protocol_decoder_linear_alloc(SubGhzEnvironment* environment) {
    UNUSED(environment);
    return subghz_block_decoder_alloc(
        &subghz_protocol_linear, sizeof(SubGhzProtocolDecoderLinear));
}

void subghz_protocol_decoder_linear_free(void* context) {
    furi_assert(context);
    SubGhzProtocolDecoderLinear* instance = context;
    free(instance);
}

void subghz_protocol_decoder_linear_reset(void* context) {
    furi_assert(context);
    SubGhzProtocolDecoderLinear* instance = context;
    instance->decoder.parser_step = LinearDecoderStepReset;
}

void subghz_protocol_decoder_linear_feed(void* context, bool level, uint32_t duration) {
    furi_assert(context);
    SubGhzProtocolDecoderLinear* instance = context;
    switch(instance->decoder.parser_step) {
    case LinearDecoderStepReset:
        if((!level) && (DURATION_DIFF(duration, subghz_protocol_linear_const.te_short * 42) <
                        subghz_protocol_linear_const.te_delta * 15)) {
            //Found header Linear
            instance->decoder.decode_data = 0;
            instance->decoder.decode_count_bit = 0;
            instance->decoder.parser_step = LinearDecoderStepSaveDuration;
        }
        break;
    case LinearDecoderStepSaveDuration:
        if(level) {
            instance->decoder.te_last = duration;
            instance->decoder.parser_step = LinearDecoderStepCheckDuration;
        } else {
            instance->decoder.parser_step = LinearDecoderStepReset;
        }
        break;
    case LinearDecoderStepCheckDuration:
        if(!level) { //save interval
            if(duration >= (subghz_protocol_linear_const.te_short * 5)) {
                instance->decoder.parser_step = LinearDecoderStepReset;
                //checking that the duration matches the guardtime
                if(DURATION_DIFF(duration, subghz_protocol_linear_const.te_short * 42) >
                   subghz_protocol_linear_const.te_delta * 15) {
                    break;
                }
                if(DURATION_DIFF(instance->decoder.te_last, subghz_protocol_linear_const.te_short) <
                   subghz_protocol_linear_const.te_delta) {
                    subghz_protocol_blocks_add_bit(&instance->decoder, 0);
                } else if(
                    DURATION_DIFF(instance->decoder.te_last, subghz_protocol_linear_const.te_long) <
                    subghz_protocol_linear_const.te_delta) {
                    subghz_protocol_blocks_add_bit(&instance->decoder, 1);
                }
                if(instance->decoder.decode_count_bit ==
                   subghz_protocol_linear_const.min_count_bit_for_found) {
                    instance->generic.serial = 0x0;
                    instance->generic.btn = 0x0;

                    instance->generic.data = instance->decoder.decode_data;
                    instance->generic.data_count_bit = instance->decoder.decode_count_bit;

                    if(instance->base.callback)
                        instance->base.callback(&instance->base, instance->base.context);
                }
                break;
            }

            if((DURATION_DIFF(instance->decoder.te_last, subghz_protocol_linear_const.te_short) <
                subghz_protocol_linear_const.te_delta) &&
               (DURATION_DIFF(duration, subghz_protocol_linear_const.te_long) <
                subghz_protocol_linear_const.te_delta)) {
                subghz_protocol_blocks_add_bit(&instance->decoder, 0);
                instance->decoder.parser_step = LinearDecoderStepSaveDuration;
            } else if(
                (DURATION_DIFF(instance->decoder.te_last, subghz_protocol_linear_const.te_long) <
                 subghz_protocol_linear_const.te_delta) &&
                (DURATION_DIFF(duration, subghz_protocol_linear_const.te_short) <
                 subghz_protocol_linear_const.te_delta)) {
                subghz_protocol_blocks_add_bit(&instance->decoder, 1);
                instance->decoder.parser_step = LinearDecoderStepSaveDuration;
            } else {
                instance->decoder.parser_step = LinearDecoderStepReset;
            }

        } else {
            instance->decoder.parser_step = LinearDecoderStepReset;
        }
        break;
    }
}

uint32_t subghz_protocol_decoder_linear_get_hash_data(void* context) {
    furi_assert(context);
    SubGhzProtocolDecoderLinear* instance = context;
    return subghz_protocol_blocks_get_hash_data_long(
        &instance->decoder, (instance->decoder.decode_count_bit / 8) + 1);
}

SubGhzProtocolStatus subghz_protocol_decoder_linear_serialize(
    void* context,
    FlipperFormat* flipper_format,
    SubGhzRadioPreset* preset) {
    furi_assert(context);
    SubGhzProtocolDecoderLinear* instance = context;
    return subghz_block_generic_serialize(&instance->generic, flipper_format, preset);
}

SubGhzProtocolStatus
    subghz_protocol_decoder_linear_deserialize(void* context, FlipperFormat* flipper_format) {
    furi_assert(context);
    SubGhzProtocolDecoderLinear* instance = context;
    return subghz_block_generic_deserialize_check_count_bit(
        &instance->generic, flipper_format, subghz_protocol_linear_const.min_count_bit_for_found);
}

void subghz_protocol_decoder_linear_get_string(void* context, FuriString* output) {
    furi_assert(context);
    SubGhzProtocolDecoderLinear* instance = context;

    // Protocol is actually implemented wrong way around, bits are inverted.
    // Instead of fixing it and breaking old saved remotes,
    // only the display here is inverted (~) to show correct values.
    uint32_t code_found_lo = ~instance->generic.data & 0x00000000000003ff;

    uint64_t code_found_reverse = subghz_protocol_blocks_reverse_key(
        ~instance->generic.data, instance->generic.data_count_bit);

    uint32_t code_found_reverse_lo = code_found_reverse & 0x00000000000003ff;

    furi_string_cat_printf(
        output,
        "%s %dbit\r\n"
        "Key:0x%03lX\r\n"
        "Yek:0x%03lX\r\n",
        instance->generic.protocol_name,
        instance->generic.data_count_bit,
        code_found_lo,
        code_found_reverse_lo);
    subghz_block_cat_dip(output, code_found_lo, "DIP:jihgfedcba\r\n");
}
