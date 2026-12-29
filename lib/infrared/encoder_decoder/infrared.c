#include "infrared.h"

#include <stdlib.h>
#include <string.h>
#include <core/check.h>
#include <core/common_defines.h>

#include "nec/infrared_protocol_nec_i.h"
#include "nec/infrared_protocol_nec.h"
#include "samsung/infrared_protocol_samsung_i.h"
#include "samsung/infrared_protocol_samsung.h"
#include "rc5/infrared_protocol_rc5_i.h"
#include "rc5/infrared_protocol_rc5.h"
#include "rc6/infrared_protocol_rc6_i.h"
#include "rc6/infrared_protocol_rc6.h"
#include "sirc/infrared_protocol_sirc_i.h"
#include "sirc/infrared_protocol_sirc.h"
#include "kaseikyo/infrared_protocol_kaseikyo_i.h"
#include "kaseikyo/infrared_protocol_kaseikyo.h"
#include "rca/infrared_protocol_rca_i.h"
#include "rca/infrared_protocol_rca.h"
#include "pioneer/infrared_protocol_pioneer_i.h"
#include "pioneer/infrared_protocol_pioneer.h"

typedef struct {
    const InfraredCommonProtocolSpec* spec;
    InfraredEncoderReset encoder_reset;
    InfraredCommonEncode encode;
    InfraredGetProtocolVariant get_protocol_variant;
} InfraredEncoderDecoder;

static const InfraredEncoderDecoder infrared_encoder_decoder[] = {
    {
        .spec = &infrared_protocol_nec,
        .encoder_reset = infrared_encoder_nec_reset,
        .encode = infrared_common_encode,
        .get_protocol_variant = infrared_protocol_nec_get_variant,
    },
    {
        .spec = &infrared_protocol_samsung32,
        .encoder_reset = infrared_encoder_samsung32_reset,
        .encode = infrared_common_encode,
        .get_protocol_variant = infrared_protocol_samsung32_get_variant,
    },
    {
        .spec = &infrared_protocol_rc5,
        .encoder_reset = infrared_encoder_rc5_reset,
        .encode = infrared_common_encode,
        .get_protocol_variant = infrared_protocol_rc5_get_variant,
    },
    {
        .spec = &infrared_protocol_rc6,
        .encoder_reset = infrared_encoder_rc6_reset,
        .encode = infrared_common_encode,
        .get_protocol_variant = infrared_protocol_rc6_get_variant,
    },
    {
        .spec = &infrared_protocol_sirc,
        .encoder_reset = infrared_encoder_sirc_reset,
        .encode = infrared_encoder_sirc_encode,
        .get_protocol_variant = infrared_protocol_sirc_get_variant,
    },
    {
        .spec = &infrared_protocol_pioneer,
        .encoder_reset = infrared_encoder_pioneer_reset,
        .encode = infrared_encoder_pioneer_encode,
        .get_protocol_variant = infrared_protocol_pioneer_get_variant,
    },
    {
        .spec = &infrared_protocol_kaseikyo,
        .encoder_reset = infrared_encoder_kaseikyo_reset,
        .encode = infrared_common_encode,
        .get_protocol_variant = infrared_protocol_kaseikyo_get_variant,
    },
    {
        .spec = &infrared_protocol_rca,
        .encoder_reset = infrared_encoder_rca_reset,
        .encode = infrared_common_encode,
        .get_protocol_variant = infrared_protocol_rca_get_variant,
    },
};

struct InfraredDecoderHandler {
    InfraredCommonDecoder* ctx[COUNT_OF(infrared_encoder_decoder)];
};

struct InfraredEncoderHandler {
    InfraredCommonEncoder* handler;
    const InfraredEncoderDecoder* encoder;
};

static int infrared_find_index_by_protocol(InfraredProtocol protocol);
static const InfraredProtocolVariant* infrared_get_variant_by_protocol(InfraredProtocol protocol);

const InfraredMessage*
    infrared_decode(InfraredDecoderHandler* handler, bool level, uint32_t duration) {
    furi_check(handler);

    InfraredMessage* result = NULL;

    // Every decoder needs every timing, the first one with a message wins
    for(size_t i = 0; i < COUNT_OF(infrared_encoder_decoder); ++i) {
        InfraredMessage* message = infrared_common_decode(handler->ctx[i], level, duration);
        if(!result) result = message;
    }

    return result;
}

InfraredDecoderHandler* infrared_alloc_decoder(void) {
    InfraredDecoderHandler* handler = malloc(sizeof(InfraredDecoderHandler));

    for(size_t i = 0; i < COUNT_OF(infrared_encoder_decoder); ++i) {
        handler->ctx[i] = infrared_common_decoder_alloc(infrared_encoder_decoder[i].spec);
    }

    infrared_reset_decoder(handler);
    return handler;
}

void infrared_free_decoder(InfraredDecoderHandler* handler) {
    furi_check(handler);

    for(size_t i = 0; i < COUNT_OF(infrared_encoder_decoder); ++i) {
        infrared_common_decoder_free(handler->ctx[i]);
    }

    free(handler);
}

void infrared_reset_decoder(InfraredDecoderHandler* handler) {
    furi_check(handler);

    for(size_t i = 0; i < COUNT_OF(infrared_encoder_decoder); ++i) {
        infrared_common_decoder_reset(handler->ctx[i]);
    }
}

const InfraredMessage* infrared_check_decoder_ready(InfraredDecoderHandler* handler) {
    furi_check(handler);

    InfraredMessage* result = NULL;

    for(size_t i = 0; i < COUNT_OF(infrared_encoder_decoder); ++i) {
        InfraredMessage* message = infrared_common_decoder_check_ready(handler->ctx[i]);
        if(!result) result = message;
    }

    return result;
}

InfraredEncoderHandler* infrared_alloc_encoder(void) {
    InfraredEncoderHandler* handler = malloc(sizeof(InfraredEncoderHandler));
    handler->handler = NULL;
    handler->encoder = NULL;
    return handler;
}

void infrared_free_encoder(InfraredEncoderHandler* handler) {
    furi_check(handler);

    if(handler->handler) infrared_common_encoder_free(handler->handler);

    free(handler);
}

static int infrared_find_index_by_protocol(InfraredProtocol protocol) {
    for(size_t i = 0; i < COUNT_OF(infrared_encoder_decoder); ++i) {
        if(infrared_encoder_decoder[i].get_protocol_variant(protocol)) {
            return i;
        }
    }

    return -1;
}

void infrared_reset_encoder(InfraredEncoderHandler* handler, const InfraredMessage* message) {
    furi_check(handler);
    furi_check(message);
    int index = infrared_find_index_by_protocol(message->protocol);
    furi_check(index >= 0);

    const InfraredEncoderDecoder* required_encoder = &infrared_encoder_decoder[index];

    /* Realloc encoder if different protocol set */
    if(required_encoder != handler->encoder) {
        if(handler->handler) infrared_common_encoder_free(handler->handler);
        handler->encoder = required_encoder;
        handler->handler = infrared_common_encoder_alloc(required_encoder->spec);
    }

    required_encoder->encoder_reset(handler->handler, message);
}

InfraredStatus infrared_encode(InfraredEncoderHandler* handler, uint32_t* duration, bool* level) {
    furi_check(handler);
    furi_check(duration);
    furi_check(level);

    const InfraredEncoderDecoder* encoder = handler->encoder;
    furi_check(encoder);

    InfraredStatus status = encoder->encode(handler->handler, duration, level);
    furi_check(status != InfraredStatusError);

    return status;
}

bool infrared_is_protocol_valid(InfraredProtocol protocol) {
    return infrared_find_index_by_protocol(protocol) >= 0;
}

InfraredProtocol infrared_get_protocol_by_name(const char* protocol_name) {
    furi_check(protocol_name);

    for(InfraredProtocol protocol = 0; protocol < InfraredProtocolMAX; ++protocol) {
        const char* name = infrared_get_protocol_name(protocol);
        if(!strcmp(name, protocol_name)) return protocol;
    }
    return InfraredProtocolUnknown;
}

static const InfraredProtocolVariant* infrared_get_variant_by_protocol(InfraredProtocol protocol) {
    int index = infrared_find_index_by_protocol(protocol);
    const InfraredProtocolVariant* variant = NULL;
    if(index >= 0) {
        variant = infrared_encoder_decoder[index].get_protocol_variant(protocol);
    }

    furi_check(variant);
    return variant;
}

const char* infrared_get_protocol_name(InfraredProtocol protocol) {
    return infrared_get_variant_by_protocol(protocol)->name;
}

uint8_t infrared_get_protocol_address_length(InfraredProtocol protocol) {
    return infrared_get_variant_by_protocol(protocol)->address_length;
}

uint8_t infrared_get_protocol_command_length(InfraredProtocol protocol) {
    return infrared_get_variant_by_protocol(protocol)->command_length;
}

uint32_t infrared_get_protocol_frequency(InfraredProtocol protocol) {
    return infrared_get_variant_by_protocol(protocol)->frequency;
}

float infrared_get_protocol_duty_cycle(InfraredProtocol protocol) {
    return infrared_get_variant_by_protocol(protocol)->duty_cycle;
}

size_t infrared_get_protocol_min_repeat_count(InfraredProtocol protocol) {
    return infrared_get_variant_by_protocol(protocol)->repeat_count;
}
