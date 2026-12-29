#include "infrared_protocol_rca_i.h"

#include <core/check.h>

void infrared_encoder_rca_reset(void* encoder_ptr, const InfraredMessage* message) {
    furi_assert(encoder_ptr);
    furi_assert(message);

    InfraredCommonEncoder* encoder = encoder_ptr;
    infrared_common_encoder_reset(encoder);

    uint32_t* data = (void*)encoder->data;

    uint8_t address = message->address;
    uint8_t address_inverse = ~address;
    uint8_t command = message->command;
    uint8_t command_inverse = ~command;

    *data = address & 0xF;
    *data |= command << 4;
    *data |= (address_inverse & 0xF) << 12;
    *data |= command_inverse << 16;

    encoder->bits_to_encode = encoder->protocol->databit_len[0];
}
