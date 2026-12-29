#pragma once

// Code that most protocols have in common. Not for apps.

#include "../protocols/base.h"
#include "decoder.h"
#include "encoder.h"
#include "generic.h"

#ifdef __cplusplus
extern "C" {
#endif

/** How the instance of a decoder starts */
typedef struct {
    SubGhzProtocolDecoderBase base;
    SubGhzBlockDecoder decoder;
    SubGhzBlockGeneric generic;
} SubGhzBlockCommonDecoder;

/** How the instance of an encoder starts */
typedef struct {
    SubGhzProtocolEncoderBase base;
    SubGhzProtocolBlockEncoder encoder;
    SubGhzBlockGeneric generic;
} SubGhzBlockCommonEncoder;

/** The structs of a protocol have to start like the common ones */
#define SUBGHZ_ASSERT_DECODER(type)                                                   \
    _Static_assert(                                                                   \
        offsetof(type, base) == offsetof(SubGhzBlockCommonDecoder, base) &&           \
            offsetof(type, decoder) == offsetof(SubGhzBlockCommonDecoder, decoder) && \
            offsetof(type, generic) == offsetof(SubGhzBlockCommonDecoder, generic) && \
            offsetof(type, generic.protocol_name) == offsetof(type, generic),         \
        "Not a common decoder")
#define SUBGHZ_ASSERT_ENCODER(type)                                                   \
    _Static_assert(                                                                   \
        offsetof(type, base) == offsetof(SubGhzBlockCommonEncoder, base) &&           \
            offsetof(type, encoder) == offsetof(SubGhzBlockCommonEncoder, encoder) && \
            offsetof(type, generic) == offsetof(SubGhzBlockCommonEncoder, generic) && \
            offsetof(type, generic.protocol_name) == offsetof(type, generic),         \
        "Not a common encoder")

/**
 * Allocate a decoder.
 * @param protocol the protocol
 * @param size size of its instance
 * @return the instance, all other fields are 0
 */
void* subghz_block_decoder_alloc(const SubGhzProtocol* protocol, size_t size);

/**
 * Allocate an encoder and its upload.
 * @param protocol the protocol
 * @param size size of its instance
 * @param size_upload pulses that fit into the upload
 * @param repeat how often the upload is sent
 * @return the instance, all other fields are 0
 */
void* subghz_block_encoder_alloc(
    const SubGhzProtocol* protocol,
    size_t size,
    size_t size_upload,
    size_t repeat);

/** Two pulses for every bit */
typedef struct {
    uint16_t pulse[2][2]; // Durations for 0 and for 1
    bool level; // Level of the first pulse, the second one is the opposite
} SubGhzBlockPwmBits;

/** A whole transmission. The level changes with every pulse */
typedef struct {
    SubGhzBlockPwmBits bits;
    uint8_t count_bit; // The only valid number of bits, 0: any
    uint8_t head; // Pulses in front of the bits
    uint8_t tail; // Pulses after the bits
    uint8_t pairs; // Pairs of a high and a low pulse at the start, as long as pulse[0][0]
    uint16_t last[2]; // Second pulse of the last bit if that is 0 and 1. 0: same as the others
    uint16_t edge[4]; // Durations of the head, then of the tail
} SubGhzBlockPwm;

/**
 * Add the pulses for bits, highest bit first.
 * @param upload where to write
 * @param bits the pulses
 * @param data the bits
 * @param count number of bits
 * @param te all durations are multiplied by this
 * @return end of what was written
 */
LevelDuration* subghz_block_upload_bits(
    LevelDuration* upload,
    const SubGhzBlockPwmBits* bits,
    uint64_t data,
    uint8_t count,
    uint32_t te);

/**
 * Add pairs of a high and a low pulse with the same duration.
 * @param upload where to write
 * @param count number of pairs
 * @param te duration of each pulse
 * @return end of what was written
 */
LevelDuration* subghz_block_upload_pairs(LevelDuration* upload, size_t count, uint32_t te);

/**
 * Add pulses with alternating levels.
 * @param upload where to write
 * @param level level of the first pulse
 * @param edge the durations
 * @param count number of pulses
 * @param te all durations are multiplied by this
 * @return end of what was written
 */
LevelDuration* subghz_block_upload_edges(
    LevelDuration* upload,
    bool level,
    const uint16_t* edge,
    uint8_t count,
    uint32_t te);

typedef enum {
    SubGhzBlockManchesterJoin =
        1, // The first pulse makes the one in front of it longer if both have the same level
    SubGhzBlockManchesterInvert = 2, // Low, high for 0 and high, low for 1
} SubGhzBlockManchesterMode;

/**
 * Add Manchester code, highest bit first: low, high for 1 and high, low for 0.
 * @param upload where to write
 * @param mode SubGhzBlockManchesterMode, any of them
 * @param data the bits
 * @param count number of bits
 * @param te duration of half a bit
 * @return end of what was written
 */
LevelDuration* subghz_block_upload_manchester(
    LevelDuration* upload,
    uint8_t mode,
    uint64_t data,
    uint8_t count,
    uint32_t te);

/**
 * Add a low pulse. A low pulse in front of it is replaced.
 * @param upload where to write
 * @param duration the duration
 * @return end of what was written
 */
LevelDuration* subghz_block_upload_pause(LevelDuration* upload, uint32_t duration);

/**
 * Fill the upload of an encoder from its data.
 * @param context encoder that starts like SubGhzBlockCommonEncoder
 * @param pwm the transmission
 * @param te all durations are multiplied by this
 * @return false if the upload is too small
 */
bool subghz_block_encoder_upload(void* context, const SubGhzBlockPwm* pwm, uint32_t te);

/**
 * Fill the upload of an encoder from its data and start it.
 * @return Status Error, the parameters are those of subghz_block_encoder_upload
 */
SubGhzProtocolStatus
    subghz_block_encoder_start(void* context, const SubGhzBlockPwm* pwm, uint32_t te);

/**
 * Read key and "Repeat", then start the encoder.
 * @param context encoder that starts like SubGhzBlockCommonEncoder
 * @param flipper_format Pointer to a FlipperFormat instance
 * @param pwm the transmission
 * @return Status Error
 */
SubGhzProtocolStatus subghz_block_encoder_deserialize_pwm(
    void* context,
    FlipperFormat* flipper_format,
    const SubGhzBlockPwm* pwm);

/**
 * Read key and "Repeat", as the first step of a deserialize function.
 * @param context encoder that starts like SubGhzBlockCommonEncoder
 * @param flipper_format Pointer to a FlipperFormat instance
 * @param count_bit The only valid number of bits, 0: any
 * @return Status Error
 */
SubGhzProtocolStatus subghz_block_encoder_deserialize(
    void* context,
    FlipperFormat* flipper_format,
    uint16_t count_bit);

/** Read the optional "Repeat" of an encoder */
void subghz_block_encoder_read_repeat(void* context, FlipperFormat* flipper_format);

/**
 * Write the key back and start the encoder, as the last step of a deserialize function.
 * @param context encoder that starts like SubGhzBlockCommonEncoder
 * @param flipper_format Pointer to a FlipperFormat instance
 * @return true On success
 */
bool subghz_block_encoder_save(void* context, FlipperFormat* flipper_format);

/** flipper_format_rewind with a message in the log */
bool subghz_block_rewind(FlipperFormat* flipper_format);

/** Replace a key of 8 bytes, highest byte first. Returns true on success */
bool subghz_block_update_hex64(FlipperFormat* flipper_format, const char* key, uint64_t data);

/** Read "TE" from anywhere in the file */
SubGhzProtocolStatus subghz_block_read_te(FlipperFormat* flipper_format, uint32_t* te);

/** Read the optional "CounterMode" from anywhere in the file. Returns false if that is not possible */
bool subghz_block_read_counter_mode(FlipperFormat* flipper_format, uint8_t* mode);

/** Read "Data" from anywhere in the file into data_2. Returns true on success */
bool subghz_block_read_data_2(SubGhzBlockGeneric* instance, FlipperFormat* flipper_format);

/** subghz_block_generic_serialize, then add data_2 as "Data" */
SubGhzProtocolStatus subghz_block_generic_serialize_data_2(
    SubGhzBlockGeneric* instance,
    FlipperFormat* flipper_format,
    SubGhzRadioPreset* preset);

/**
 * Next value of a rolling counter: from the user or with the step from the settings.
 * @param counter the counter
 * @param first value after the last one, also the smallest one
 * @param last highest value
 * @param bypass also in the overflow mode
 * @return false in the overflow mode, nothing is done then
 */
bool subghz_block_counter_add(uint32_t* counter, uint32_t first, uint32_t last, bool bypass);

/** Next value in the overflow mode: right before the last one, then last, first and so on */
void subghz_block_counter_jump(uint32_t* counter, uint32_t first, uint32_t last);

/** One of the two above, depending on the settings */
void subghz_block_counter_next(uint32_t* counter, uint32_t first, uint32_t last, bool bypass);

/**
 * Add the state of DIP switches to a text.
 * @param output the text
 * @param data the switches
 * @param format 'a' to 'p': bit 0 to 15 of data as 0 or 1. Everything else is added as it is
 */
void subghz_block_cat_dip(FuriString* output, uint32_t data, const char* format);

/**
 * Add one position of DIP switches with three positions to a text: "  +:   *__*____".
 * @param output the text
 * @param data the switches, two bits for each: 3 is +, 2 is o, 0 is -
 * @param count number of switches
 * @param position the position: '+', 'o' or '-'
 */
void subghz_block_cat_dip3_line(FuriString* output, uint32_t data, uint8_t count, char position);

/** The same for all three positions, with line ends */
void subghz_block_cat_dip3(FuriString* output, uint32_t data, uint8_t count);

#ifdef __cplusplus
}
#endif
