#include "infrared_protocol_rc5_i.h"

#include <core/check.h>

bool infrared_decoder_rc5_interpret(InfraredCommonDecoder* decoder) {
    furi_assert(decoder);

    bool result = false;
    uint32_t* data = (void*)&decoder->data[0];
    /* Manchester (inverse):
     *      0->1 : 1
     *      1->0 : 0
     */
    decoder->data[0] = ~decoder->data[0];
    decoder->data[1] = ~decoder->data[1];

    // MSB first
    uint8_t address = reverse((uint8_t)decoder->data[0]) & 0x1F;
    uint8_t command = (reverse((uint8_t)decoder->data[1]) >> 2) & 0x3F;
    bool start_bit1 = *data & 0x01;
    bool start_bit2 = *data & 0x02;
    bool toggle = !!(*data & 0x04);

    if(start_bit1 == 1) {
        InfraredProtocol protocol = start_bit2 ? InfraredProtocolRC5 : InfraredProtocolRC5X;
        InfraredMessage* message = &decoder->message;
        const bool prev_toggle = decoder->context != NULL;
        if((message->address == address) && (message->command == command) &&
           (message->protocol == protocol)) {
            message->repeat = (toggle == prev_toggle);
        } else {
            message->repeat = false;
        }
        decoder->context = (void*)(uint32_t)toggle; // only needs this flag
        message->command = command;
        message->address = address;
        message->protocol = protocol;

        result = true;
    }

    return result;
}
