#include "nfc_data_generator.h"

#include <furi/furi.h>
#include <furi_hal_random.h>
#include <nfc/protocols/iso14443_3a/iso14443_3a.h>
#include <nfc/protocols/mf_classic/mf_classic.h>
#include <nfc/protocols/mf_ultralight/mf_ultralight.h>

#define NXP_MANUFACTURER_ID (0x04)

typedef enum {
    // Config pages at the end: AUTH0, STRG_MOD_EN, VCTID and the default password
    NfcDataGeneratorFlagConfig = (1 << 0),
    // The three counters have their tearing flags
    NfcDataGeneratorFlagCounters = (1 << 1),
    // Low capacitance version, does not have STRG_MOD_EN
    NfcDataGeneratorFlagLowCapacitance = (1 << 2),
    // Internal byte of the NTAG2xx
    NfcDataGeneratorFlagInternal = (1 << 3),
    // Empty NDEF message after the capability container
    NfcDataGeneratorFlagEmptyNdef = (1 << 4),
    // Lock control TLV before the empty NDEF message
    NfcDataGeneratorFlagLockControl = (1 << 5),
    // Config and session registers, UID in the first pages
    NfcDataGeneratorFlagI2C = (1 << 6),
    NfcDataGeneratorFlagI2CPlus = (1 << 7),
} NfcDataGeneratorFlag;

typedef struct {
    const char* name;
    uint16_t size; // MIFARE Ultralight and NTAG: pages, MIFARE Classic: length of the UID
    uint8_t type; // MfUltralightType or MfClassicType
    uint8_t flags;
    uint8_t version[5]; // prod_type to storage_size, all 0 when the tag has no version
    uint8_t container_size; // Size of tag in the capability container, 0 without container
} NfcDataGenerator;

static const uint8_t default_data_lock_control[] = {0x01, 0x03, 0xA0, 0x0C, 0x34};
static const uint8_t default_data_empty_ndef[] = {0x03, 0x00, 0xFE};
static const uint8_t default_config_ntag_i2c[] = {0x01, 0x00, 0xF8, 0x48, 0x08, 0x01, 0x00, 0x00};

static void nfc_generate_mf_ul_uid(uint8_t* uid) {
    uid[0] = NXP_MANUFACTURER_ID;
    furi_hal_random_fill_buf(&uid[1], 6);
    uid[3] |= 0x01; // To avoid forbidden 0x88 value
    // I'm not sure how this is generated, but the upper nybble always seems to be 8
    uid[6] &= 0x0F;
    uid[6] |= 0x80;
}

static void nfc_generate_mf_ul_common(MfUltralightData* mfu_data) {
    uint8_t uid[7];
    mfu_data->iso14443_3a_data->uid_len = 7;
    nfc_generate_mf_ul_uid(uid);
    mf_ultralight_set_uid(mfu_data, uid, 7);

    mfu_data->iso14443_3a_data->atqa[0] = 0x44;
    mfu_data->iso14443_3a_data->atqa[1] = 0x00;
    mfu_data->iso14443_3a_data->sak = 0x00;
}

static void nfc_generate_mf_ul(NfcDevice* nfc_device, const NfcDataGenerator* generator) {
    MfUltralightData* mfu_data = mf_ultralight_alloc();
    MfUltralightPage* page = mfu_data->page;
    const uint32_t flags = generator->flags;
    const uint32_t num_pages = generator->size;

    nfc_generate_mf_ul_common(mfu_data);

    mfu_data->type = generator->type;
    mfu_data->pages_total = num_pages;
    mfu_data->pages_read = num_pages;

    if(generator->version[0]) {
        mfu_data->version.vendor_id = NXP_MANUFACTURER_ID;
        memcpy(&mfu_data->version.prod_type, generator->version, sizeof(generator->version));
        mfu_data->version.protocol_type = 0x03;
    }

    if(mfu_data->type == MfUltralightTypeOrigin) {
        memset(&page[4], 0xff, sizeof(MfUltralightPage));
    }

    if(flags & NfcDataGeneratorFlagConfig) {
        MfUltralightPage* config = &page[num_pages - 4];
        if(!(flags & NfcDataGeneratorFlagLowCapacitance)) {
            config[0].data[0] = 0x04; // STRG_MOD_EN
        }
        config[0].data[3] = 0xff; // AUTH0
        config[1].data[1] = 0x05; // VCTID
        memset(&config[2], 0xff, sizeof(MfUltralightPage)); // Default PWD
        if(num_pages > 20) {
            config[-1].data[3] = MF_ULTRALIGHT_TEARING_FLAG_DEFAULT;
        }
    }

    if(flags & NfcDataGeneratorFlagCounters) {
        for(size_t i = 0; i < 3; ++i) {
            mfu_data->tearing_flag[i].data = MF_ULTRALIGHT_TEARING_FLAG_DEFAULT;
        }
    }

    if(flags & NfcDataGeneratorFlagInternal) {
        page[2].data[1] = 0x48; // Internal byte
    }

    if(flags & NfcDataGeneratorFlagI2C) {
        const Iso14443_3aData* iso14443_3a_data = mfu_data->iso14443_3a_data;
        memcpy(page[0].data, iso14443_3a_data->uid, iso14443_3a_data->uid_len);
        page[1].data[3] = iso14443_3a_data->sak;
        page[2].data[0] = iso14443_3a_data->atqa[0];
        page[2].data[1] = iso14443_3a_data->atqa[1];

        // Sync with mifare_ultralight.c
        uint32_t config_register_page = num_pages - 4;
        if(flags & NfcDataGeneratorFlagI2CPlus) {
            config_register_page = 232;
            page[227].data[3] = 0xff; // AUTH0
            memset(&page[229], 0xff, sizeof(MfUltralightPage)); // Default PWD
        }

        // The session registers are behind the config registers
        for(size_t i = 0; i < 2; i++) {
            memcpy(
                &page[config_register_page + 2 * i],
                default_config_ntag_i2c,
                sizeof(default_config_ntag_i2c));
        }
    }

    if(generator->container_size) {
        page[3].data[0] = 0xE1;
        page[3].data[1] = 0x10;
        page[3].data[2] = generator->container_size;
    }

    uint8_t* contents = page[4].data;
    if(flags & NfcDataGeneratorFlagLockControl) {
        memcpy(contents, default_data_lock_control, sizeof(default_data_lock_control));
        contents += sizeof(default_data_lock_control);
    }
    if(flags & NfcDataGeneratorFlagEmptyNdef) {
        memcpy(contents, default_data_empty_ndef, sizeof(default_data_empty_ndef));
    }

    nfc_device_set_data(nfc_device, NfcProtocolMfUltralight, mfu_data);
    mf_ultralight_free(mfu_data);
}

static void nfc_generate_mf_classic_uid(uint8_t* uid, uint8_t length) {
    uid[0] = NXP_MANUFACTURER_ID;
    furi_hal_random_fill_buf(&uid[1], length - 1);
    uid[3] |= 0x01; // To avoid forbidden 0x88 value
}

static void
    nfc_generate_mf_classic_common(MfClassicData* data, uint8_t uid_len, MfClassicType type) {
    data->iso14443_3a_data->uid_len = uid_len;
    data->iso14443_3a_data->atqa[0] = 0x00;
    data->iso14443_3a_data->atqa[1] = 0x00;
    data->iso14443_3a_data->sak = 0x00;
    // Calculate the proper ATQA and SAK
    if(uid_len == 7) {
        data->iso14443_3a_data->atqa[0] |= 0x40;
    }
    if(type == MfClassicType1k) {
        data->iso14443_3a_data->atqa[0] |= 0x04;
        data->iso14443_3a_data->sak = 0x08;
    } else if(type == MfClassicType4k) {
        data->iso14443_3a_data->atqa[0] |= 0x02;
        data->iso14443_3a_data->sak = 0x18;
    } else if(type == MfClassicTypeMini) {
        data->iso14443_3a_data->atqa[0] |= 0x08;
        data->iso14443_3a_data->sak = 0x09;
    }
    data->type = type;
}

static void nfc_generate_mf_classic_sector_trailer(MfClassicData* data, uint8_t block) {
    // All keys are set to FFFF FFFF FFFFh at chip delivery and the bytes 6, 7 and 8 are set to FF0780h.
    MfClassicSectorTrailer* sec_tr = (MfClassicSectorTrailer*)data->block[block].data;
    sec_tr->access_bits.data[0] = 0xFF;
    sec_tr->access_bits.data[1] = 0x07;
    sec_tr->access_bits.data[2] = 0x80;
    sec_tr->access_bits.data[3] = 0x69; // Nice

    for(int i = 0; i < 6; i++) {
        sec_tr->key_a.data[i] = 0xFF;
        sec_tr->key_b.data[i] = 0xFF;
    }

    mf_classic_set_block_read(data, block, &data->block[block]);
    mf_classic_set_key_found(
        data, mf_classic_get_sector_by_block(block), MfClassicKeyTypeA, 0xFFFFFFFFFFFF);
    mf_classic_set_key_found(
        data, mf_classic_get_sector_by_block(block), MfClassicKeyTypeB, 0xFFFFFFFFFFFF);
}

static void nfc_generate_mf_classic_block_0(
    uint8_t* block,
    uint8_t uid_len,
    uint8_t sak,
    uint8_t atqa0,
    uint8_t atqa1) {
    // Block length is always 16 bytes, and the UID can be either 4 or 7 bytes
    furi_assert(uid_len == 4 || uid_len == 7);
    furi_assert(block);

    if(uid_len == 7) {
        uid_len -= 1;
    }

    block[uid_len + 1] = sak;
    block[uid_len + 2] = atqa0;
    block[uid_len + 3] = atqa1;

    for(int i = uid_len + 4; i < 16; i++) {
        block[i] = 0xFF;
    }
}

static void nfc_generate_mf_classic(NfcDevice* nfc_device, uint8_t uid_len, MfClassicType type) {
    MfClassicData* mfc_data = mf_classic_alloc();

    uint8_t uid[ISO14443_3A_MAX_UID_SIZE];

    nfc_generate_mf_classic_uid(uid, uid_len);
    mf_classic_set_uid(mfc_data, uid, uid_len);

    nfc_generate_mf_classic_common(mfc_data, uid_len, type);

    mf_classic_set_block_read(mfc_data, 0, &mfc_data->block[0]);

    // Set every block to 0x00
    uint16_t block_num = mf_classic_get_total_block_num(type);
    for(uint16_t i = 1; i < block_num; i++) {
        if(mf_classic_is_sector_trailer(i)) {
            nfc_generate_mf_classic_sector_trailer(mfc_data, i);
        } else {
            memset(&mfc_data->block[i].data, 0x00, MF_CLASSIC_BLOCK_SIZE);
        }
        mf_classic_set_block_read(mfc_data, i, &mfc_data->block[i]);
    }

    nfc_generate_mf_classic_block_0(
        mfc_data->block[0].data,
        uid_len,
        mfc_data->iso14443_3a_data->sak,
        mfc_data->iso14443_3a_data->atqa[0],
        mfc_data->iso14443_3a_data->atqa[1]);

    mfc_data->type = type;

    nfc_device_set_data(nfc_device, NfcProtocolMfClassic, mfc_data);
    mf_classic_free(mfc_data);
}

static const NfcDataGenerator nfc_data_generator[NfcDataGeneratorTypeNum] = {
    [NfcDataGeneratorTypeMfUltralight] =
        {
            .name = "Mifare Ultralight",
            .size = 16,
            .type = MfUltralightTypeOrigin,
        },
    [NfcDataGeneratorTypeMfUltralightEV1_11] =
        {
            .name = "Mifare Ultralight EV1 11",
            .size = 20,
            .type = MfUltralightTypeUL11,
            .flags = NfcDataGeneratorFlagConfig | NfcDataGeneratorFlagCounters |
                     NfcDataGeneratorFlagLowCapacitance,
            .version = {0x03, 0x01, 0x01, 0x00, 0x0B},
        },
    [NfcDataGeneratorTypeMfUltralightEV1_H11] =
        {
            .name = "Mifare Ultralight EV1 H11",
            .size = 20,
            .type = MfUltralightTypeUL11,
            .flags = NfcDataGeneratorFlagConfig | NfcDataGeneratorFlagCounters,
            .version = {0x03, 0x02, 0x01, 0x00, 0x0B},
        },
    [NfcDataGeneratorTypeMfUltralightEV1_21] =
        {
            .name = "Mifare Ultralight EV1 21",
            .size = 41,
            .type = MfUltralightTypeUL21,
            .flags = NfcDataGeneratorFlagConfig | NfcDataGeneratorFlagCounters |
                     NfcDataGeneratorFlagLowCapacitance,
            .version = {0x03, 0x01, 0x01, 0x00, 0x0E},
        },
    [NfcDataGeneratorTypeMfUltralightEV1_H21] =
        {
            .name = "Mifare Ultralight EV1 H21",
            .size = 41,
            .type = MfUltralightTypeUL21,
            .flags = NfcDataGeneratorFlagConfig | NfcDataGeneratorFlagCounters,
            .version = {0x03, 0x02, 0x01, 0x00, 0x0E},
        },
    [NfcDataGeneratorTypeNTAG203] =
        {
            .name = "NTAG203",
            .size = 42,
            .type = MfUltralightTypeNTAG203,
            .flags = NfcDataGeneratorFlagInternal,
            .container_size = 0x12,
        },
    [NfcDataGeneratorTypeNTAG213] =
        {
            .name = "NTAG213",
            .size = 45,
            .type = MfUltralightTypeNTAG213,
            .flags = NfcDataGeneratorFlagConfig | NfcDataGeneratorFlagInternal |
                     NfcDataGeneratorFlagLockControl | NfcDataGeneratorFlagEmptyNdef,
            .version = {0x04, 0x02, 0x01, 0x00, 0x0F},
            .container_size = 0x12,
        },
    [NfcDataGeneratorTypeNTAG215] =
        {
            .name = "NTAG215",
            .size = 135,
            .type = MfUltralightTypeNTAG215,
            .flags = NfcDataGeneratorFlagConfig | NfcDataGeneratorFlagInternal |
                     NfcDataGeneratorFlagEmptyNdef,
            .version = {0x04, 0x02, 0x01, 0x00, 0x11},
            .container_size = 0x3E,
        },
    [NfcDataGeneratorTypeNTAG216] =
        {
            .name = "NTAG216",
            .size = 231,
            .type = MfUltralightTypeNTAG216,
            .flags = NfcDataGeneratorFlagConfig | NfcDataGeneratorFlagInternal |
                     NfcDataGeneratorFlagEmptyNdef,
            .version = {0x04, 0x02, 0x01, 0x00, 0x13},
            .container_size = 0x6D,
        },
    [NfcDataGeneratorTypeNTAGI2C1k] =
        {
            .name = "NTAG I2C 1k",
            .size = 231,
            .type = MfUltralightTypeNTAGI2C1K,
            .flags = NfcDataGeneratorFlagI2C | NfcDataGeneratorFlagEmptyNdef,
            .version = {0x04, 0x05, 0x02, 0x01, 0x13},
            .container_size = 0x6D,
        },
    [NfcDataGeneratorTypeNTAGI2C2k] =
        {
            .name = "NTAG I2C 2k",
            .size = 485,
            .type = MfUltralightTypeNTAGI2C2K,
            .flags = NfcDataGeneratorFlagI2C | NfcDataGeneratorFlagEmptyNdef,
            .version = {0x04, 0x05, 0x02, 0x01, 0x15},
            .container_size = 0xEA,
        },
    [NfcDataGeneratorTypeNTAGI2CPlus1k] =
        {
            .name = "NTAG I2C Plus 1k",
            .size = 236,
            .type = MfUltralightTypeNTAGI2CPlus1K,
            .flags = NfcDataGeneratorFlagI2C | NfcDataGeneratorFlagI2CPlus,
            .version = {0x04, 0x05, 0x02, 0x02, 0x13},
        },
    [NfcDataGeneratorTypeNTAGI2CPlus2k] =
        {
            .name = "NTAG I2C Plus 2k",
            .size = 492,
            .type = MfUltralightTypeNTAGI2CPlus2K,
            .flags = NfcDataGeneratorFlagI2C | NfcDataGeneratorFlagI2CPlus,
            .version = {0x04, 0x05, 0x02, 0x02, 0x15},
        },
    [NfcDataGeneratorTypeMfClassicMini] =
        {
            .name = "Mifare Mini",
            .size = 4,
            .type = MfClassicTypeMini,
        },
    [NfcDataGeneratorTypeMfClassic1k_4b] =
        {
            .name = "Mifare Classic 1k 4byte UID",
            .size = 4,
            .type = MfClassicType1k,
        },
    [NfcDataGeneratorTypeMfClassic1k_7b] =
        {
            .name = "Mifare Classic 1k 7byte UID",
            .size = 7,
            .type = MfClassicType1k,
        },
    [NfcDataGeneratorTypeMfClassic4k_4b] =
        {
            .name = "Mifare Classic 4k 4byte UID",
            .size = 4,
            .type = MfClassicType4k,
        },
    [NfcDataGeneratorTypeMfClassic4k_7b] =
        {
            .name = "Mifare Classic 4k 7byte UID",
            .size = 7,
            .type = MfClassicType4k,
        },
};

const char* nfc_data_generator_get_name(NfcDataGeneratorType type) {
    furi_check(type < NfcDataGeneratorTypeNum);

    return nfc_data_generator[type].name;
}

void nfc_data_generator_fill_data(NfcDataGeneratorType type, NfcDevice* nfc_device) {
    furi_check(type < NfcDataGeneratorTypeNum);
    furi_check(nfc_device);

    const NfcDataGenerator* generator = &nfc_data_generator[type];
    if(type < NfcDataGeneratorTypeMfClassicMini) {
        nfc_generate_mf_ul(nfc_device, generator);
    } else {
        nfc_generate_mf_classic(nfc_device, generator->size, generator->type);
    }
}
