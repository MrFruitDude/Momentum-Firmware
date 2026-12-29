#include "infrared_protocol_rc5_i.h"

#include <core/check.h>

void infrared_encoder_rc5_reset(void* encoder_ptr, const InfraredMessage* message) {
    furi_assert(encoder_ptr);

    InfraredCommonEncoder* common_encoder = encoder_ptr;
    infrared_common_encoder_reset(common_encoder);

    uint32_t* data = (void*)common_encoder->data;
    /* RC5 */
    *data |= 0x01; // start bit
    if(message->protocol == InfraredProtocolRC5) {
        *data |= 0x02; // start bit
    }
    *data |= common_encoder->context ? 0x04 : 0; // toggle bit
    *data |= (reverse(message->address) >> 3) << 3; /* address 5 bit */
    *data |= (reverse(message->command) >> 2) << 8; /* command 6 bit */

    common_encoder->data[0] = ~common_encoder->data[0];
    common_encoder->data[1] = ~common_encoder->data[1];

    common_encoder->bits_to_encode = common_encoder->protocol->databit_len[0];
    // The context only holds the toggle bit, it changes with every message
    common_encoder->context = (void*)(uint32_t)!common_encoder->context;
}
