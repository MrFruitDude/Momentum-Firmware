#include "infrared_protocol_rca_i.h"
#include <core/check.h>

bool infrared_decoder_rca_interpret(InfraredCommonDecoder* decoder) {
    furi_assert(decoder);

    uint32_t* data = (void*)&decoder->data;

    uint8_t address = (*data & 0xF);
    uint8_t command = (*data >> 4) & 0xFF;
    uint8_t address_inverse = (*data >> 12) & 0xF;
    uint8_t command_inverse = (*data >> 16) & 0xFF;
    uint8_t inverse_address_inverse = (uint8_t)~address_inverse & 0xF;
    uint8_t inverse_command_inverse = (uint8_t)~command_inverse;

    if((command == inverse_command_inverse) && (address == inverse_address_inverse)) {
        decoder->message.protocol = InfraredProtocolRCA;
        decoder->message.address = address;
        decoder->message.command = command;
        decoder->message.repeat = false;
        return true;
    }

    return false;
}
