#include <furi.h>
#include <toolbox/protocols/protocol.h>
#include <bit_lib/bit_lib.h>
#include "lfrfid_protocols_i.h"

#define INDALA26_PREAMBLE_BIT_SIZE  (33)
#define INDALA26_PREAMBLE_DATA_SIZE (5)

#define INDALA26_ENCODED_BIT_SIZE (64)
#define INDALA26_ENCODED_DATA_SIZE \
    (((INDALA26_ENCODED_BIT_SIZE) / 8) + INDALA26_PREAMBLE_DATA_SIZE)
#define INDALA26_ENCODED_DATA_LAST ((INDALA26_ENCODED_BIT_SIZE) / 8)

#define INDALA26_DECODED_BIT_SIZE  (28)
#define INDALA26_DECODED_DATA_SIZE (4)

#define INDALA26_US_PER_BIT             (255)
#define INDALA26_ENCODER_PULSES_PER_BIT (16)

typedef struct {
    uint8_t data_index;
    uint8_t bit_clock_index;
    bool last_bit;
    bool current_polarity;
    bool pulse_phase;
} ProtocolIndalaEncoder;

typedef struct {
    uint8_t encoded_data[INDALA26_ENCODED_DATA_SIZE];
    uint8_t negative_encoded_data[INDALA26_ENCODED_DATA_SIZE];
    uint8_t corrupted_encoded_data[INDALA26_ENCODED_DATA_SIZE];
    uint8_t corrupted_negative_encoded_data[INDALA26_ENCODED_DATA_SIZE];

    uint8_t data[INDALA26_DECODED_DATA_SIZE];
    ProtocolIndalaEncoder encoder;
} ProtocolIndala;

ProtocolIndala* protocol_indala26_alloc(void) {
    ProtocolIndala* protocol = malloc(sizeof(ProtocolIndala));
    return protocol;
}

void protocol_indala26_free(ProtocolIndala* protocol) {
    free(protocol);
}

uint8_t* protocol_indala26_get_data(ProtocolIndala* protocol) {
    return protocol->data;
}

void protocol_indala26_decoder_start(ProtocolIndala* protocol) {
    memset(protocol->encoded_data, 0, INDALA26_ENCODED_DATA_SIZE);
    memset(protocol->negative_encoded_data, 0, INDALA26_ENCODED_DATA_SIZE);
    memset(protocol->corrupted_encoded_data, 0, INDALA26_ENCODED_DATA_SIZE);
    memset(protocol->corrupted_negative_encoded_data, 0, INDALA26_ENCODED_DATA_SIZE);
}

static bool protocol_indala26_check_preamble(uint8_t* data, size_t bit_index) {
    // Preamble 10100000 00000000 00000000 00000000 1
    if(*(uint32_t*)&data[bit_index / 8] != 0b00000000000000000000000010100000) return false;
    if(bit_lib_get_bit(data, bit_index + 32) != 1) return false;
    return true;
}

static bool protocol_indala26_can_be_decoded(uint8_t* data) {
    if(!protocol_indala26_check_preamble(data, 0)) return false;
    if(!protocol_indala26_check_preamble(data, 64)) return false;
    if(bit_lib_get_bit(data, 61) != 0) return false;
    if(bit_lib_get_bit(data, 60) != 0) return false;
    return true;
}

static bool protocol_indala26_decoder_feed_internal(bool polarity, uint32_t time, uint8_t* data) {
    time += (INDALA26_US_PER_BIT / 2);

    size_t bit_count = (time / INDALA26_US_PER_BIT);
    bool result = false;

    if(bit_count < INDALA26_ENCODED_BIT_SIZE) {
        for(size_t i = 0; i < bit_count; i++) {
            bit_lib_push_bit(data, INDALA26_ENCODED_DATA_SIZE, polarity);
            if(protocol_indala26_can_be_decoded(data)) {
                result = true;
                break;
            }
        }
    }

    return result;
}

static void protocol_indala26_decoder_save(uint8_t* data_to, const uint8_t* data_from) {
    bit_lib_copy_bits(data_to, 0, 22, data_from, 33);
    bit_lib_copy_bits(data_to, 22, 5, data_from, 55);
    bit_lib_copy_bits(data_to, 27, 2, data_from, 62);
}

bool protocol_indala26_decoder_feed(ProtocolIndala* protocol, bool level, uint32_t duration) {
    bool result = false;

    if(duration > (INDALA26_US_PER_BIT / 2)) {
        if(protocol_indala26_decoder_feed_internal(level, duration, protocol->encoded_data)) {
            protocol_indala26_decoder_save(protocol->data, protocol->encoded_data);
            FURI_LOG_D("Indala26", "Positive");
            result = true;
            return result;
        }

        if(protocol_indala26_decoder_feed_internal(
               !level, duration, protocol->negative_encoded_data)) {
            protocol_indala26_decoder_save(protocol->data, protocol->negative_encoded_data);
            FURI_LOG_D("Indala26", "Negative");
            result = true;
            return result;
        }
    }

    if(duration > (INDALA26_US_PER_BIT / 4)) {
        // Try to decode wrong phase synced data
        if(level) {
            duration += 120;
        } else {
            if(duration > 120) {
                duration -= 120;
            }
        }

        if(protocol_indala26_decoder_feed_internal(
               level, duration, protocol->corrupted_encoded_data)) {
            protocol_indala26_decoder_save(protocol->data, protocol->corrupted_encoded_data);
            FURI_LOG_D("Indala26", "Positive Corrupted");

            result = true;
            return result;
        }

        if(protocol_indala26_decoder_feed_internal(
               !level, duration, protocol->corrupted_negative_encoded_data)) {
            protocol_indala26_decoder_save(
                protocol->data, protocol->corrupted_negative_encoded_data);
            FURI_LOG_D("Indala26", "Negative Corrupted");

            result = true;
            return result;
        }
    }

    return result;
}

bool protocol_indala26_encoder_start(ProtocolIndala* protocol) {
    memset(protocol->encoded_data, 0, INDALA26_ENCODED_DATA_SIZE);
    *(uint32_t*)&protocol->encoded_data[0] = 0b00000000000000000000000010100000;
    bit_lib_set_bit(protocol->encoded_data, 32, 1);
    bit_lib_copy_bits(protocol->encoded_data, 33, 22, protocol->data, 0);
    bit_lib_copy_bits(protocol->encoded_data, 55, 5, protocol->data, 22);
    bit_lib_copy_bits(protocol->encoded_data, 62, 2, protocol->data, 27);

    protocol->encoder.last_bit =
        bit_lib_get_bit(protocol->encoded_data, INDALA26_ENCODED_BIT_SIZE - 1);
    protocol->encoder.data_index = 0;
    protocol->encoder.current_polarity = true;
    protocol->encoder.pulse_phase = true;
    protocol->encoder.bit_clock_index = 0;

    return true;
}

LevelDuration protocol_indala26_encoder_yield(ProtocolIndala* protocol) {
    LevelDuration level_duration;
    ProtocolIndalaEncoder* encoder = &protocol->encoder;

    if(encoder->pulse_phase) {
        level_duration = level_duration_make(encoder->current_polarity, 1);
        encoder->pulse_phase = false;
    } else {
        level_duration = level_duration_make(!encoder->current_polarity, 1);
        encoder->pulse_phase = true;

        encoder->bit_clock_index++;
        if(encoder->bit_clock_index >= INDALA26_ENCODER_PULSES_PER_BIT) {
            encoder->bit_clock_index = 0;

            bool current_bit = bit_lib_get_bit(protocol->encoded_data, encoder->data_index);

            if(current_bit != encoder->last_bit) {
                encoder->current_polarity = !encoder->current_polarity;
            }

            encoder->last_bit = current_bit;

            bit_lib_increment_index(encoder->data_index, INDALA26_ENCODED_BIT_SIZE);
        }
    }

    return level_duration;
}

// Where the bits are in the data
const uint8_t protocol_indala26_card_bits[24] = {
    24, 16, 11, 14, 15, 20, 6, 25, // facility code
    9,  12, 10, 7,  19, 3,  2, 18, 13, 0, 4, 21, 23, 26, 17, 8, // card number
};

void protocol_indala26_render_data_internal(
    ProtocolIndala* protocol,
    FuriString* result,
    bool brief) {
    uint32_t fc_and_card = 0;
    for(size_t i = 0; i < sizeof(protocol_indala26_card_bits); i++) {
        fc_and_card = fc_and_card << 1 |
                      bit_lib_get_bit(protocol->data, protocol_indala26_card_bits[i]);
    }
    const uint8_t fc = fc_and_card >> 16;
    const uint16_t card = fc_and_card;
    const uint8_t checksum = bit_lib_get_bit(protocol->data, 27) << 1 |
                             bit_lib_get_bit(protocol->data, 28);
    const bool even_parity = bit_lib_get_bit(protocol->data, 1);
    const bool odd_parity = bit_lib_get_bit(protocol->data, 5);

    const bool checksum_correct =
        checksum == (__builtin_parity(fc_and_card & INDALA26_CHECKSUM_BITS) ? 0b01 : 0b10);
    const bool wiegand_correct = __builtin_parity(fc_and_card >> 12) == even_parity &&
                                 __builtin_parity(fc_and_card & 0xFFF) != odd_parity;

    if(brief) {
        furi_string_printf(
            result,
            "FC: %u\n"
            "Card: %u",
            fc,
            card);
    } else {
        furi_string_printf(
            result,
            "FC: %u\n"
            "Card: %u\n"
            "Parity: %c\n"
            "Checksum: %c",
            fc,
            card,
            (wiegand_correct ? '+' : '-'),
            (checksum_correct ? '+' : '-'));
    }
}
void protocol_indala26_render_data(ProtocolIndala* protocol, FuriString* result) {
    protocol_indala26_render_data_internal(protocol, result, false);
}
void protocol_indala26_render_brief_data(ProtocolIndala* protocol, FuriString* result) {
    protocol_indala26_render_data_internal(protocol, result, true);
}

bool protocol_indala26_write_data(ProtocolIndala* protocol, void* data) {
    protocol_indala26_encoder_start(protocol);

    return lfrfid_protocol_write(
        data,
        LFRFID_T5577_BITRATE_RF_32 | LFRFID_T5577_MODULATION_PSK1 |
            (2 << LFRFID_T5577_MAXBLOCK_SHIFT),
        0,
        protocol->encoded_data);
}

const ProtocolBase protocol_indala26 = {
    .name = "Indala26",
    .manufacturer = "Motorola",
    .data_size = INDALA26_DECODED_DATA_SIZE,
    .features = LFRFIDFeaturePSK,
    .validate_count = 6,
    .alloc = (ProtocolAlloc)protocol_indala26_alloc,
    .free = (ProtocolFree)protocol_indala26_free,
    .get_data = (ProtocolGetData)protocol_indala26_get_data,
    .decoder =
        {
            .start = (ProtocolDecoderStart)protocol_indala26_decoder_start,
            .feed = (ProtocolDecoderFeed)protocol_indala26_decoder_feed,
        },
    .encoder =
        {
            .start = (ProtocolEncoderStart)protocol_indala26_encoder_start,
            .yield = (ProtocolEncoderYield)protocol_indala26_encoder_yield,
        },
    .render_data = (ProtocolRenderData)protocol_indala26_render_data,
    .render_brief_data = (ProtocolRenderData)protocol_indala26_render_brief_data,
    .write_data = (ProtocolWriteData)protocol_indala26_write_data,
};
