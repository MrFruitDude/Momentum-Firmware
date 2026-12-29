/**
 * @file lfrfid_protocols_i.h
 * What the LF RFID protocols share. Not for apps.
 */
#pragma once
#include "lfrfid_protocols.h"

/** Where the 8 bits of the facility code and the 16 bits of the card number are in Indala 26 data */
extern const uint8_t protocol_indala26_card_bits[24];

/** Bits of facility code and card number that are in the Indala 26 checksum */
#define INDALA26_CHECKSUM_BITS (0x5365)

/** Fill a write request with a config and the encoded bits of a card.
 * The number of blocks comes from the T5577 config.
 * @param      request  LFRFIDWriteRequest with the write type set
 * @param      t5577    Config block of a T5577
 * @param      em4305   Config word of an EM4305, 0 if this protocol cannot be written to one
 * @param      data     Encoded bits, first bit first
 * @return     false if the chip is not supported
 */
bool lfrfid_protocol_write(void* request, uint32_t t5577, uint32_t em4305, const void* data);
