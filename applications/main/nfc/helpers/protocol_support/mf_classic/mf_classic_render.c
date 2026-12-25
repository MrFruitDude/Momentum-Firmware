#include "mf_classic_render.h"

#include "../iso14443_3a/iso14443_3a_render.h"

void nfc_render_mf_classic_info(
    const MfClassicData* data,
    NfcProtocolFormatType format_type,
    FuriString* str) {
    nfc_render_iso14443_3a_info(data->iso14443_3a_data, format_type, str);

    uint8_t sectors_total = mf_classic_get_total_sectors_num(data->type);
    uint8_t keys_total = sectors_total * 2;
    uint8_t keys_found = 0;
    uint8_t sectors_read = 0;
    mf_classic_get_read_sectors_and_keys(data, &sectors_read, &keys_found);

    furi_string_cat_printf(str, "\nKeys Found: %u/%u", keys_found, keys_total);
    furi_string_cat_printf(str, "\nSectors Read: %u/%u", sectors_read, sectors_total);
}

bool nfc_render_mf_classic_is_read(const void* context, size_t index) {
    const MfClassicData* data = context;
    const uint8_t block_num = index / MF_CLASSIC_BLOCK_SIZE;
    const uint8_t byte_num = index % MF_CLASSIC_BLOCK_SIZE;

    if(mf_classic_is_sector_trailer(block_num)) {
        // Key A, access bits, key B
        const uint8_t sector_num = mf_classic_get_sector_by_block(block_num);
        if(byte_num < MF_CLASSIC_KEY_SIZE) {
            return mf_classic_is_key_found(data, sector_num, MfClassicKeyTypeA);
        } else if(byte_num >= MF_CLASSIC_KEY_SIZE + MF_CLASSIC_ACCESS_BYTES_SIZE) {
            return mf_classic_is_key_found(data, sector_num, MfClassicKeyTypeB);
        }
    }

    return mf_classic_is_block_read(data, block_num);
}
