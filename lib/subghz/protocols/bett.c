#include "bett.h"

#include "../blocks/const.h"
#include "../blocks/decoder.h"
#include "../blocks/encoder.h"
#include "../blocks/generic.h"
#include "../blocks/common_i.h"
#include "../blocks/math.h"

// protocol BERNER / ELKA / TEDSEN / TELETASTER
#define TAG "SubGhzProtocolBett"

static const SubGhzBlockConst subghz_protocol_bett_const = {
    .te_short = 340,
    .te_long = 2000,
    .te_delta = 150,
    .min_count_bit_for_found = 18,
};

struct SubGhzProtocolDecoderBETT {
    SubGhzProtocolDecoderBase base;

    SubGhzBlockDecoder decoder;
    SubGhzBlockGeneric generic;
};

struct SubGhzProtocolEncoderBETT {
    SubGhzProtocolEncoderBase base;

    SubGhzProtocolBlockEncoder encoder;
    SubGhzBlockGeneric generic;
};

typedef enum {
    BETTDecoderStepReset = 0,
    BETTDecoderStepSaveDuration,
    BETTDecoderStepCheckDuration,
} BETTDecoderStep;

static const SubGhzBlockPwm subghz_protocol_bett_pwm = {
    .bits =
        {
            .pulse =
                {
                    {subghz_protocol_bett_const.te_short, subghz_protocol_bett_const.te_long},
                    {subghz_protocol_bett_const.te_long, subghz_protocol_bett_const.te_short},
                },
            .level = true,
        },
    .count_bit = subghz_protocol_bett_const.min_count_bit_for_found,
    .last =
        {
            subghz_protocol_bett_const.te_long + subghz_protocol_bett_const.te_long * 7,
            subghz_protocol_bett_const.te_short + subghz_protocol_bett_const.te_long * 7,
        },
};

SUBGHZ_ASSERT_DECODER(SubGhzProtocolDecoderBETT);
SUBGHZ_ASSERT_ENCODER(SubGhzProtocolEncoderBETT);

const SubGhzProtocolDecoder subghz_protocol_bett_decoder = {
    .alloc = subghz_protocol_decoder_bett_alloc,
    .free = subghz_protocol_decoder_bett_free,

    .feed = subghz_protocol_decoder_bett_feed,
    .reset = subghz_protocol_decoder_bett_reset,

    .get_hash_data = NULL,
    .get_hash_data_long = subghz_protocol_decoder_bett_get_hash_data,
    .serialize = subghz_protocol_decoder_bett_serialize,
    .deserialize = subghz_protocol_decoder_bett_deserialize,
    .get_string = subghz_protocol_decoder_bett_get_string,
    .get_string_brief = NULL,
};

const SubGhzProtocolEncoder subghz_protocol_bett_encoder = {
    .alloc = subghz_protocol_encoder_bett_alloc,
    .free = subghz_protocol_encoder_bett_free,

    .deserialize = subghz_protocol_encoder_bett_deserialize,
    .stop = subghz_protocol_encoder_bett_stop,
    .yield = subghz_protocol_encoder_bett_yield,
};

const SubGhzProtocol subghz_protocol_bett = {
    .name = SUBGHZ_PROTOCOL_BETT_NAME,
    .type = SubGhzProtocolTypeStatic,
    .flag = SubGhzProtocolFlag_433 | SubGhzProtocolFlag_AM | SubGhzProtocolFlag_Decodable |
            SubGhzProtocolFlag_Load | SubGhzProtocolFlag_Save | SubGhzProtocolFlag_Send,

    .decoder = &subghz_protocol_bett_decoder,
    .encoder = &subghz_protocol_bett_encoder,
};

void* subghz_protocol_encoder_bett_alloc(SubGhzEnvironment* environment) {
    UNUSED(environment);
    return subghz_block_encoder_alloc(
        &subghz_protocol_bett, sizeof(SubGhzProtocolEncoderBETT), 52, 3);
}

void subghz_protocol_encoder_bett_free(void* context) {
    furi_assert(context);
    SubGhzProtocolEncoderBETT* instance = context;
    free(instance->encoder.upload);
    free(instance);
}

SubGhzProtocolStatus
    subghz_protocol_encoder_bett_deserialize(void* context, FlipperFormat* flipper_format) {
    furi_assert(context);
    SubGhzProtocolStatus ret =
        subghz_block_encoder_deserialize_pwm(context, flipper_format, &subghz_protocol_bett_pwm);
    if(ret != SubGhzProtocolStatusOk) {
        FURI_LOG_E(TAG, "Deserialize error");
    }
    return ret;
}

void subghz_protocol_encoder_bett_stop(void* context) {
    SubGhzProtocolEncoderBETT* instance = context;
    instance->encoder.is_running = false;
}

LevelDuration subghz_protocol_encoder_bett_yield(void* context) {
    SubGhzProtocolEncoderBETT* instance = context;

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

void* subghz_protocol_decoder_bett_alloc(SubGhzEnvironment* environment) {
    UNUSED(environment);
    return subghz_block_decoder_alloc(&subghz_protocol_bett, sizeof(SubGhzProtocolDecoderBETT));
}

void subghz_protocol_decoder_bett_free(void* context) {
    furi_assert(context);
    SubGhzProtocolDecoderBETT* instance = context;
    free(instance);
}

void subghz_protocol_decoder_bett_reset(void* context) {
    furi_assert(context);
    SubGhzProtocolDecoderBETT* instance = context;
    instance->decoder.parser_step = BETTDecoderStepReset;
}

void subghz_protocol_decoder_bett_feed(void* context, bool level, uint32_t duration) {
    furi_assert(context);
    SubGhzProtocolDecoderBETT* instance = context;

    switch(instance->decoder.parser_step) {
    case BETTDecoderStepReset:
        if((!level) && (DURATION_DIFF(duration, subghz_protocol_bett_const.te_short * 44) <
                        (subghz_protocol_bett_const.te_delta * 15))) {
            instance->decoder.decode_data = 0;
            instance->decoder.decode_count_bit = 0;
            instance->decoder.parser_step = BETTDecoderStepCheckDuration;
        }
        break;
    case BETTDecoderStepSaveDuration:
        if(!level) {
            if(DURATION_DIFF(duration, subghz_protocol_bett_const.te_short * 44) <
               (subghz_protocol_bett_const.te_delta * 15)) {
                if(instance->decoder.decode_count_bit ==
                   subghz_protocol_bett_const.min_count_bit_for_found) {
                    instance->generic.data = instance->decoder.decode_data;
                    instance->generic.data_count_bit = instance->decoder.decode_count_bit;

                    if(instance->base.callback)
                        instance->base.callback(&instance->base, instance->base.context);
                } else {
                    instance->decoder.parser_step = BETTDecoderStepReset;
                }
                instance->decoder.decode_data = 0;
                instance->decoder.decode_count_bit = 0;
                break;
            } else {
                if((DURATION_DIFF(duration, subghz_protocol_bett_const.te_short) <
                    subghz_protocol_bett_const.te_delta) ||
                   (DURATION_DIFF(duration, subghz_protocol_bett_const.te_long) <
                    subghz_protocol_bett_const.te_delta * 3)) {
                    instance->decoder.parser_step = BETTDecoderStepCheckDuration;
                } else {
                    instance->decoder.parser_step = BETTDecoderStepReset;
                }
            }
        }
        break;
    case BETTDecoderStepCheckDuration:
        if(level) {
            if(DURATION_DIFF(duration, subghz_protocol_bett_const.te_long) <
               subghz_protocol_bett_const.te_delta * 3) {
                subghz_protocol_blocks_add_bit(&instance->decoder, 1);
                instance->decoder.parser_step = BETTDecoderStepSaveDuration;
            } else if(
                DURATION_DIFF(duration, subghz_protocol_bett_const.te_short) <
                subghz_protocol_bett_const.te_delta) {
                subghz_protocol_blocks_add_bit(&instance->decoder, 0);
                instance->decoder.parser_step = BETTDecoderStepSaveDuration;
            } else {
                instance->decoder.parser_step = BETTDecoderStepReset;
            }
        } else {
            instance->decoder.parser_step = BETTDecoderStepReset;
        }
        break;
    }
}

uint32_t subghz_protocol_decoder_bett_get_hash_data(void* context) {
    furi_assert(context);
    SubGhzProtocolDecoderBETT* instance = context;
    return subghz_protocol_blocks_get_hash_data_long(
        &instance->decoder, (instance->decoder.decode_count_bit / 8) + 1);
}

SubGhzProtocolStatus subghz_protocol_decoder_bett_serialize(
    void* context,
    FlipperFormat* flipper_format,
    SubGhzRadioPreset* preset) {
    furi_assert(context);
    SubGhzProtocolDecoderBETT* instance = context;
    return subghz_block_generic_serialize(&instance->generic, flipper_format, preset);
}

SubGhzProtocolStatus
    subghz_protocol_decoder_bett_deserialize(void* context, FlipperFormat* flipper_format) {
    furi_assert(context);
    SubGhzProtocolDecoderBETT* instance = context;
    return subghz_block_generic_deserialize_check_count_bit(
        &instance->generic, flipper_format, subghz_protocol_bett_const.min_count_bit_for_found);
}

void subghz_protocol_decoder_bett_get_string(void* context, FuriString* output) {
    furi_assert(context);
    SubGhzProtocolDecoderBETT* instance = context;
    uint32_t data = (uint32_t)(instance->generic.data & 0x3FFFF);
    furi_string_cat_printf(
        output,
        "%s %dbit\r\n"
        "Key:%05lX\r\n",
        instance->generic.protocol_name,
        instance->generic.data_count_bit,
        data);
    subghz_block_cat_dip3(output, data, 9);
}
