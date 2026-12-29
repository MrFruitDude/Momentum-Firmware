#include "infrared_protocol_rc6_i.h"

#include <core/check.h>

void infrared_encoder_rc6_reset(void* encoder_ptr, const InfraredMessage* message) {
    furi_assert(encoder_ptr);

    InfraredCommonEncoder* common_encoder = encoder_ptr;
    infrared_common_encoder_reset(common_encoder);

    uint32_t* data = (void*)common_encoder->data;
    *data |= 0x01; // start bit
    (void)*data; // 3 bits for mode == 0
    *data |= common_encoder->context ? 0x10 : 0; // toggle bit
    *data |= reverse(message->address) << 5;
    *data |= reverse(message->command) << 13;

    common_encoder->bits_to_encode = common_encoder->protocol->databit_len[0];
    // The context only holds the toggle bit, it changes with every message
    common_encoder->context = (void*)(uint32_t)!common_encoder->context;
}

InfraredStatus infrared_encoder_rc6_encode_manchester(
    InfraredCommonEncoder* common_encoder,
    uint32_t* duration,
    bool* polarity) {
    InfraredStatus status = InfraredStatusError;

    bool toggle_bit = (common_encoder->bits_encoded == 4);
    status = infrared_common_encode_manchester(common_encoder, duration, polarity);
    if(toggle_bit) *duration *= 2;
    return status;
}
