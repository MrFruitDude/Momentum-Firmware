#pragma once

#include <nfc/protocols/mf_classic/mf_classic.h>

#include "../nfc_protocol_support_render_common.h"

void nfc_render_mf_classic_info(
    const MfClassicData* data,
    NfcProtocolFormatType format_type,
    FuriString* str);

// Tells if the bytes at index in the card's blocks are known, context is MfClassicData
bool nfc_render_mf_classic_is_read(const void* context, size_t index);
