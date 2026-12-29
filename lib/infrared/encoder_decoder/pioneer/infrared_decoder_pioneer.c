#include "infrared_protocol_pioneer_i.h"
#include <core/check.h>

bool infrared_decoder_pioneer_interpret(InfraredCommonDecoder* decoder) {
    furi_assert(decoder);

    uint32_t* data = (void*)&decoder->data[0];
    uint8_t address = 0;
    uint8_t command = 0;
    InfraredProtocol protocol = InfraredProtocolUnknown;

    if(decoder->databit_cnt == decoder->protocol->databit_len[0] ||
       decoder->databit_cnt == decoder->protocol->databit_len[1]) {
        address = *data & 0xFF;
        uint8_t real_address_checksum = ~address;
        uint8_t address_checksum = (*data >> 8) & 0xFF;
        command = (*data >> 16) & 0xFF;
        uint8_t real_command_checksum = ~command;
        uint8_t command_checksum = (*data >> 24) & 0xFF;
        if(address_checksum != real_address_checksum) {
            return false;
        }
        if(command_checksum != real_command_checksum) {
            return false;
        }
        protocol = InfraredProtocolPioneer;
    } else {
        return false;
    }

    decoder->message.protocol = protocol;
    decoder->message.address = address;
    decoder->message.command = command;
    decoder->message.repeat = false;

    return true;
}
