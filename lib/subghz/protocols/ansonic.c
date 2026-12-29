#include "ansonic.h"
#include "../blocks/const.h"
#include "../blocks/decoder.h"
#include "../blocks/encoder.h"
#include "../blocks/generic.h"
#include "../blocks/common_i.h"
#include "../blocks/math.h"

#define TAG "SubGhzProtocolAnsonic"

static const SubGhzBlockConst subghz_protocol_ansonic_const = {
    .te_short = 555,
    .te_long = 1111,
    .te_delta = 120,
    .min_count_bit_for_found = 12,
};

struct SubGhzProtocolDecoderAnsonic {
    SubGhzProtocolDecoderBase base;

    SubGhzBlockDecoder decoder;
    SubGhzBlockGeneric generic;
};

struct SubGhzProtocolEncoderAnsonic {
    SubGhzProtocolEncoderBase base;

    SubGhzProtocolBlockEncoder encoder;
    SubGhzBlockGeneric generic;
};

typedef enum {
    AnsonicDecoderStepReset = 0,
    AnsonicDecoderStepFoundStartBit,
    AnsonicDecoderStepSaveDuration,
    AnsonicDecoderStepCheckDuration,
} AnsonicDecoderStep;

SUBGHZ_ASSERT_DECODER(SubGhzProtocolDecoderAnsonic);
SUBGHZ_ASSERT_ENCODER(SubGhzProtocolEncoderAnsonic);

const SubGhzProtocolDecoder subghz_protocol_ansonic_decoder = {
    .alloc = subghz_protocol_decoder_ansonic_alloc,
    .free = subghz_protocol_decoder_ansonic_free,

    .feed = subghz_protocol_decoder_ansonic_feed,
    .reset = subghz_protocol_decoder_ansonic_reset,

    .get_hash_data = NULL,
    .get_hash_data_long = subghz_protocol_decoder_ansonic_get_hash_data,
    .serialize = subghz_protocol_decoder_ansonic_serialize,
    .deserialize = subghz_protocol_decoder_ansonic_deserialize,
    .get_string = subghz_protocol_decoder_ansonic_get_string,
    .get_string_brief = NULL,
};

const SubGhzProtocolEncoder subghz_protocol_ansonic_encoder = {
    .alloc = subghz_protocol_encoder_ansonic_alloc,
    .free = subghz_protocol_encoder_ansonic_free,

    .deserialize = subghz_protocol_encoder_ansonic_deserialize,
    .stop = subghz_protocol_encoder_ansonic_stop,
    .yield = subghz_protocol_encoder_ansonic_yield,
};

const SubGhzProtocol subghz_protocol_ansonic = {
    .name = SUBGHZ_PROTOCOL_ANSONIC_NAME,
    .type = SubGhzProtocolTypeStatic,
    .flag = SubGhzProtocolFlag_433 | SubGhzProtocolFlag_315 | SubGhzProtocolFlag_FM |
            SubGhzProtocolFlag_Decodable | SubGhzProtocolFlag_Load | SubGhzProtocolFlag_Save |
            SubGhzProtocolFlag_Send,

    .decoder = &subghz_protocol_ansonic_decoder,
    .encoder = &subghz_protocol_ansonic_encoder,
};

void* subghz_protocol_encoder_ansonic_alloc(SubGhzEnvironment* environment) {
    UNUSED(environment);
    return subghz_block_encoder_alloc(
        &subghz_protocol_ansonic, sizeof(SubGhzProtocolEncoderAnsonic), 52, 3);
}

void subghz_protocol_encoder_ansonic_free(void* context) {
    furi_assert(context);
    SubGhzProtocolEncoderAnsonic* instance = context;
    free(instance->encoder.upload);
    free(instance);
}

static const SubGhzBlockPwm subghz_protocol_ansonic_pwm = {
    .bits =
        {
            .pulse =
                {{subghz_protocol_ansonic_const.te_long, subghz_protocol_ansonic_const.te_short},
                 {subghz_protocol_ansonic_const.te_short, subghz_protocol_ansonic_const.te_long}},
        },
    .count_bit = subghz_protocol_ansonic_const.min_count_bit_for_found,
    .head = 2,
    .edge = {subghz_protocol_ansonic_const.te_short * 35, subghz_protocol_ansonic_const.te_short},
};

SubGhzProtocolStatus
    subghz_protocol_encoder_ansonic_deserialize(void* context, FlipperFormat* flipper_format) {
    return subghz_block_encoder_deserialize_pwm(
        context, flipper_format, &subghz_protocol_ansonic_pwm);
}

void subghz_protocol_encoder_ansonic_stop(void* context) {
    SubGhzProtocolEncoderAnsonic* instance = context;
    instance->encoder.is_running = false;
}

LevelDuration subghz_protocol_encoder_ansonic_yield(void* context) {
    SubGhzProtocolEncoderAnsonic* instance = context;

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

void* subghz_protocol_decoder_ansonic_alloc(SubGhzEnvironment* environment) {
    UNUSED(environment);
    return subghz_block_decoder_alloc(
        &subghz_protocol_ansonic, sizeof(SubGhzProtocolDecoderAnsonic));
}

void subghz_protocol_decoder_ansonic_free(void* context) {
    furi_assert(context);
    SubGhzProtocolDecoderAnsonic* instance = context;
    free(instance);
}

void subghz_protocol_decoder_ansonic_reset(void* context) {
    furi_assert(context);
    SubGhzProtocolDecoderAnsonic* instance = context;
    instance->decoder.parser_step = AnsonicDecoderStepReset;
}

void subghz_protocol_decoder_ansonic_feed(void* context, bool level, uint32_t duration) {
    furi_assert(context);
    SubGhzProtocolDecoderAnsonic* instance = context;

    switch(instance->decoder.parser_step) {
    case AnsonicDecoderStepReset:
        if((!level) && (DURATION_DIFF(duration, subghz_protocol_ansonic_const.te_short * 35) <
                        subghz_protocol_ansonic_const.te_delta * 35)) {
            //Found header Ansonic
            instance->decoder.parser_step = AnsonicDecoderStepFoundStartBit;
        }
        break;
    case AnsonicDecoderStepFoundStartBit:
        if(!level) {
            break;
        } else if(
            DURATION_DIFF(duration, subghz_protocol_ansonic_const.te_short) <
            subghz_protocol_ansonic_const.te_delta) {
            //Found start bit Ansonic
            instance->decoder.parser_step = AnsonicDecoderStepSaveDuration;
            instance->decoder.decode_data = 0;
            instance->decoder.decode_count_bit = 0;
        } else {
            instance->decoder.parser_step = AnsonicDecoderStepReset;
        }
        break;
    case AnsonicDecoderStepSaveDuration:
        if(!level) { //save interval
            if(duration >= (subghz_protocol_ansonic_const.te_short * 4)) {
                instance->decoder.parser_step = AnsonicDecoderStepFoundStartBit;
                if(instance->decoder.decode_count_bit >=
                   subghz_protocol_ansonic_const.min_count_bit_for_found) {
                    instance->generic.serial = 0x0;
                    instance->generic.btn = 0x0;

                    instance->generic.data = instance->decoder.decode_data;
                    instance->generic.data_count_bit = instance->decoder.decode_count_bit;
                    if(instance->base.callback)
                        instance->base.callback(&instance->base, instance->base.context);
                }
                break;
            }
            instance->decoder.te_last = duration;
            instance->decoder.parser_step = AnsonicDecoderStepCheckDuration;
        } else {
            instance->decoder.parser_step = AnsonicDecoderStepReset;
        }
        break;
    case AnsonicDecoderStepCheckDuration:
        if(level) {
            if((DURATION_DIFF(instance->decoder.te_last, subghz_protocol_ansonic_const.te_short) <
                subghz_protocol_ansonic_const.te_delta) &&
               (DURATION_DIFF(duration, subghz_protocol_ansonic_const.te_long) <
                subghz_protocol_ansonic_const.te_delta)) {
                subghz_protocol_blocks_add_bit(&instance->decoder, 1);
                instance->decoder.parser_step = AnsonicDecoderStepSaveDuration;
            } else if(
                (DURATION_DIFF(instance->decoder.te_last, subghz_protocol_ansonic_const.te_long) <
                 subghz_protocol_ansonic_const.te_delta) &&
                (DURATION_DIFF(duration, subghz_protocol_ansonic_const.te_short) <
                 subghz_protocol_ansonic_const.te_delta)) {
                subghz_protocol_blocks_add_bit(&instance->decoder, 0);
                instance->decoder.parser_step = AnsonicDecoderStepSaveDuration;
            } else
                instance->decoder.parser_step = AnsonicDecoderStepReset;
        } else {
            instance->decoder.parser_step = AnsonicDecoderStepReset;
        }
        break;
    }
}

/** 
 * Analysis of received data
 * @param instance Pointer to a SubGhzBlockGeneric* instance
 */
static void subghz_protocol_ansonic_check_remote_controller(SubGhzBlockGeneric* instance) {
    /*
 *        12345678(10) k   9                    
 * AAA => 10101010 1   01  0
 *
 * 1...10 - DIP
 * k- KEY
 */
    instance->cnt = instance->data & 0xFFF;
    instance->btn = ((instance->data >> 1) & 0x3);
}

uint32_t subghz_protocol_decoder_ansonic_get_hash_data(void* context) {
    furi_assert(context);
    SubGhzProtocolDecoderAnsonic* instance = context;
    return subghz_protocol_blocks_get_hash_data_long(
        &instance->decoder, (instance->decoder.decode_count_bit / 8) + 1);
}

SubGhzProtocolStatus subghz_protocol_decoder_ansonic_serialize(
    void* context,
    FlipperFormat* flipper_format,
    SubGhzRadioPreset* preset) {
    furi_assert(context);
    SubGhzProtocolDecoderAnsonic* instance = context;
    return subghz_block_generic_serialize(&instance->generic, flipper_format, preset);
}

SubGhzProtocolStatus
    subghz_protocol_decoder_ansonic_deserialize(void* context, FlipperFormat* flipper_format) {
    furi_assert(context);
    SubGhzProtocolDecoderAnsonic* instance = context;
    return subghz_block_generic_deserialize_check_count_bit(
        &instance->generic, flipper_format, subghz_protocol_ansonic_const.min_count_bit_for_found);
}

void subghz_protocol_decoder_ansonic_get_string(void* context, FuriString* output) {
    furi_assert(context);
    SubGhzProtocolDecoderAnsonic* instance = context;
    subghz_protocol_ansonic_check_remote_controller(&instance->generic);

    // push protocol data to global variable
    subghz_block_generic_global.btn_is_available = false;
    subghz_block_generic_global.current_btn = instance->generic.btn;
    subghz_block_generic_global.btn_length_bit = 2;
    //

    furi_string_cat_printf(
        output,
        "%s %dbit\r\n"
        "Key:%03lX\r\n"
        "Btn:%X\r\n",
        instance->generic.protocol_name,
        instance->generic.data_count_bit,
        (uint32_t)(instance->generic.data & 0xFFFFFFFF),
        instance->generic.btn);
    subghz_block_cat_dip(output, instance->generic.cnt, "DIP:lkjihgfead\r\n");
}
