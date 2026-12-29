#include "lfrfid_protocols_i.h"
#include <core/common_defines.h>
#include "protocol_em4100.h"
#include "protocol_electra.h"
#include "protocol_h10301.h"
#include "protocol_idteck.h"
#include "protocol_indala26.h"
#include "protocol_indala224.h"
#include "protocol_io_prox_xsf.h"
#include "protocol_awid.h"
#include "protocol_fdx_a.h"
#include "protocol_fdx_b.h"
#include "protocol_hid_generic.h"
#include "protocol_hid_ex_generic.h"
#include "protocol_pyramid.h"
#include "protocol_viking.h"
#include "protocol_jablotron.h"
#include "protocol_paradox.h"
#include "protocol_pac_stanley.h"
#include "protocol_keri.h"
#include "protocol_gallagher.h"
#include "protocol_nexwatch.h"
#include "protocol_securakey.h"
#include "protocol_gproxii.h"
#include "protocol_noralsy.h"
#include "protocol_insta_fob.h"

const ProtocolBase* const lfrfid_protocols[] = {
    [LFRFIDProtocolEM4100] = &protocol_em4100,
    [LFRFIDProtocolEM410032] = &protocol_em4100_32,
    [LFRFIDProtocolEM410016] = &protocol_em4100_16,
    [LFRFIDProtocolElectra] = &protocol_electra,
    [LFRFIDProtocolH10301] = &protocol_h10301,
    [LFRFIDProtocolIdteck] = &protocol_idteck,
    [LFRFIDProtocolIndala26] = &protocol_indala26,
    [LFRFIDProtocolIndala224] = &protocol_indala224,
    [LFRFIDProtocolIOProxXSF] = &protocol_io_prox_xsf,
    [LFRFIDProtocolAwid] = &protocol_awid,
    [LFRFIDProtocolFDXA] = &protocol_fdx_a,
    [LFRFIDProtocolFDXB] = &protocol_fdx_b,
    [LFRFIDProtocolHidGeneric] = &protocol_hid_generic,
    [LFRFIDProtocolHidExGeneric] = &protocol_hid_ex_generic,
    [LFRFIDProtocolPyramid] = &protocol_pyramid,
    [LFRFIDProtocolViking] = &protocol_viking,
    [LFRFIDProtocolJablotron] = &protocol_jablotron,
    [LFRFIDProtocolParadox] = &protocol_paradox,
    [LFRFIDProtocolPACStanley] = &protocol_pac_stanley,
    [LFRFIDProtocolKeri] = &protocol_keri,
    [LFRFIDProtocolGallagher] = &protocol_gallagher,
    [LFRFIDProtocolNexwatch] = &protocol_nexwatch,
    [LFRFIDProtocolSecurakey] = &protocol_securakey,
    [LFRFIDProtocolGProxII] = &protocol_gproxii,
    [LFRFIDProtocolNoralsy] = &protocol_noralsy,
    [LFRFIDProtocolInstaFob] = &protocol_insta_fob,
};

bool lfrfid_protocol_write(void* data, uint32_t t5577, uint32_t em4305, const void* encoded_data) {
    LFRFIDWriteRequest* request = data;
    const uint8_t* words = encoded_data; // Not always aligned
    uint32_t count = (t5577 >> LFRFID_T5577_MAXBLOCK_SHIFT) & 7;

    if(request->write_type == LFRFIDWriteTypeT5577) {
        request->t5577.block[0] = t5577;
        for(uint32_t i = 0; i < count; i++) {
            request->t5577.block[i + 1] =
                __builtin_bswap32(__UNALIGNED_UINT32_READ(&words[i * sizeof(uint32_t)]));
        }
        request->t5577.blocks_to_write = count + 1;
        return true;
    }

    if(request->write_type != LFRFIDWriteTypeEM4305 || !em4305) return false;
    // An EM4305 sends the lowest bit first
    request->em4305.word[4] = em4305;
    for(uint32_t i = 0; i < count; i++) {
        request->em4305.word[i + 5] =
            __RBIT(__builtin_bswap32(__UNALIGNED_UINT32_READ(&words[i * sizeof(uint32_t)])));
    }
    request->em4305.mask = ((1 << (count + 1)) - 1) << 4;
    return true;
}
