#include "receiver.h"

#include "registry.h"
#include "blocks/decoder.h"
#include "protocols/protocol_items.h"

#include <m-array.h>

/* Most decoders wait for the first pulse of their signal nearly all the time (parser_step is 0), and
 * then do nothing at all with any other pulse. This list has the only pulses that matter to them in
 * that state, in us, so the receiver can skip the rest without calling every decoder for every pulse.
 *
 * Keep it in the order of subghz_protocol_registry_items. If a protocol is missing or the order is
 * different, all decoders get every pulse, which only costs time. But a range that is too small loses
 * signals: change it here too when the first step of a decoder changes. Use ALWAYS if in doubt, and
 * for decoders that do something with other pulses in step 0 or have no parser_step. */
#define FIRST_PULSES(X, ...)                           \
    X(__VA_ARGS__, gate_tx, LOW, 11751, 21149)         \
    X(__VA_ARGS__, keeloq, HIGH, 221, 579)             \
    X(__VA_ARGS__, nice_flo, LOW, 17951, 32449)        \
    X(__VA_ARGS__, came, LOW, 8471, 27369)             \
    X(__VA_ARGS__, faac_slh, HIGH, 891, 1489)          \
    X(__VA_ARGS__, nice_flor_s, LOW, 7601, 30399)      \
    X(__VA_ARGS__, came_twee, LOW, 9501, 55999)        \
    X(__VA_ARGS__, came_atomo, LOW, 7001, 81961)       \
    X(__VA_ARGS__, nero_sketch, HIGH, 181, 479)        \
    X(__VA_ARGS__, ido, HIGH, 3751, 5249)              \
    X(__VA_ARGS__, hormann, HIGH, 7201, 16799)         \
    X(__VA_ARGS__, nero_radio, HIGH, 121, 279)         \
    X(__VA_ARGS__, somfy_telis, HIGH, 1561, 3559)      \
    X(__VA_ARGS__, somfy_keytis, HIGH, 1561, 3559)     \
    X(__VA_ARGS__, princeton, LOW, 3241, 24839)        \
    X(__VA_ARGS__, raw, ALWAYS, 0, 0)                  \
    X(__VA_ARGS__, linear, LOW, 15751, 26249)          \
    X(__VA_ARGS__, secplus_v2, LOW, 54001, 75999)      \
    X(__VA_ARGS__, secplus_v1, LOW, 48001, 71999)      \
    X(__VA_ARGS__, megacode, LOW, 9601, 16399)         \
    X(__VA_ARGS__, holtek, LOW, 11881, 19079)          \
    X(__VA_ARGS__, chamb_code, LOW, 35001, 42999)      \
    X(__VA_ARGS__, power_smart, ALWAYS, 0, 0)          \
    X(__VA_ARGS__, marantec, LOW, 8401, 11599)         \
    X(__VA_ARGS__, bett, LOW, 12711, 17209)            \
    X(__VA_ARGS__, doitrand, LOW, 20301, 29299)        \
    X(__VA_ARGS__, phoenix_v2, LOW, 22621, 28619)      \
    X(__VA_ARGS__, honeywell, ALWAYS, 0, 0)            \
    X(__VA_ARGS__, honeywell_wdb, LOW, 421, 539)       \
    X(__VA_ARGS__, magellan, HIGH, 101, 299)           \
    X(__VA_ARGS__, intertechno_v3, LOW, 7926, 12424)   \
    X(__VA_ARGS__, clemsa, LOW, 15886, 23384)          \
    X(__VA_ARGS__, ansonic, LOW, 15226, 23624)         \
    X(__VA_ARGS__, smc5326, LOW, 4801, 9599)           \
    X(__VA_ARGS__, holtek_th12x, LOW, 4961, 12959)     \
    X(__VA_ARGS__, linear_delta3, LOW, 31401, 38599)   \
    X(__VA_ARGS__, dooya, LOW, 6397, 11195)            \
    X(__VA_ARGS__, alutech_at_4n, HIGH, 261, 539)      \
    X(__VA_ARGS__, kinggates_stylo_4k, HIGH, 261, 539) \
    X(__VA_ARGS__, bin_raw, ALWAYS, 0, 0)              \
    X(__VA_ARGS__, mastercode, LOW, 13831, 18329)      \
    X(__VA_ARGS__, legrand, LOW, 4801, 7199)           \
    X(__VA_ARGS__, dickert_mahs, ALWAYS, 0, 0)         \
    X(__VA_ARGS__, gangqi, LOW, 1801, 2999)            \
    X(__VA_ARGS__, marantec24, LOW, 13601, 15199)      \
    X(__VA_ARGS__, hollarm, LOW, 2001, 2799)           \
    X(__VA_ARGS__, hay21, LOW, 3751, 4649)             \
    X(__VA_ARGS__, revers_rb2, LOW, 441, 759)          \
    X(__VA_ARGS__, feron, LOW, 3901, 5099)             \
    X(__VA_ARGS__, roger, LOW, 8151, 10849)            \
    X(__VA_ARGS__, elplast, LOW, 10321, 14479)         \
    X(__VA_ARGS__, treadmill37, LOW, 5401, 6599)       \
    X(__VA_ARGS__, beninca_arc, LOW, 7276, 11924)      \
    X(__VA_ARGS__, jarolift, HIGH, 234, 566)           \
    X(__VA_ARGS__, ditec_gol4, LOW, 19801, 28599)      \
    X(__VA_ARGS__, keyfinder, LOW, 3251, 4749)         \
    X(__VA_ARGS__, nord_ice, LOW, 5851, 9149)          \
    X(__VA_ARGS__, allstar_firefly, LOW, 28501, 31499)

#define KNOWN_INDEX(_, name, level, a, b) SubGhzReceiverKnown_##name,
typedef enum {
    FIRST_PULSES(KNOWN_INDEX, 0) SubGhzReceiverKnownCount,
} SubGhzReceiverKnown;
_Static_assert(
    SubGhzReceiverKnownCount > 32 && SubGhzReceiverKnownCount <= 64,
    "A mask has 64 bits");

#define KNOWN_PROTOCOL(_, name, level, a, b) &subghz_protocol_##name,
static const SubGhzProtocol* const subghz_receiver_known[] = {FIRST_PULSES(KNOWN_PROTOCOL, 0)};

/* The same list as masks: which decoders want a pulse with this level and duration as first pulse?
 * There are 8 rows for each power of two from 64 us to 131 ms, the other pulses use row 0, where only
 * ALWAYS counts. A mask is two words, the first decoder is the highest bit of the first word. */
#define ROW_POWERS     11
#define ROW_COUNT      (1 + 8 * ROW_POWERS)
#define ROW_START(row) ((8 + ((row) - 1) % 8) << (((row) - 1) / 8 + 3))

#define IN_ROW(row, a, b)              ((a) < ROW_START((row) + 1) && (b) >= ROW_START(row))
#define WANTED_LOW(high, row, a, b)    (!(high) && IN_ROW(row, a, b))
#define WANTED_HIGH(high, row, a, b)   ((high) && IN_ROW(row, a, b))
#define WANTED_ALWAYS(high, row, a, b) 1
#define WANTED(word, high, row, name, level, a, b)                                              \
    | ((uint32_t)(SubGhzReceiverKnown_##name / 32 == (word) && WANTED_##level(high, row, a, b)) \
       << (31 - SubGhzReceiverKnown_##name % 32))

#define ROW(high, row) {0 FIRST_PULSES(WANTED, 0, high, row), 0 FIRST_PULSES(WANTED, 1, high, row)}
#define ROWS(high, n)                                                                         \
    ROW(high, n + 1), ROW(high, n + 2), ROW(high, n + 3), ROW(high, n + 4), ROW(high, n + 5), \
        ROW(high, n + 6), ROW(high, n + 7), ROW(high, n + 8)
// No LOW or HIGH range reaches the pulses of row 0: 1 us is not in any of them
#define ROW_0(high) {0 FIRST_PULSES(WANTED_0, 0, high), 0 FIRST_PULSES(WANTED_0, 1, high)}
#define WANTED_0(word, high, name, level, a, b)                          \
    | ((uint32_t)(SubGhzReceiverKnown_##name / 32 == (word) && (a) == 0) \
       << (31 - SubGhzReceiverKnown_##name % 32))
#define TABLE(high)  \
    {ROW_0(high),    \
     ROWS(high, 0),  \
     ROWS(high, 8),  \
     ROWS(high, 16), \
     ROWS(high, 24), \
     ROWS(high, 32), \
     ROWS(high, 40), \
     ROWS(high, 48), \
     ROWS(high, 56), \
     ROWS(high, 64), \
     ROWS(high, 72), \
     ROWS(high, 80)}

static const uint32_t subghz_receiver_first_pulses[2][ROW_COUNT][2] = {TABLE(0), TABLE(1)};

#define CHECK_RANGE(_, name, level, a, b) \
    _Static_assert((a) == 0 || ((a) >= ROW_START(1) && (b) < ROW_START(ROW_COUNT)), #name);
FIRST_PULSES(CHECK_RANGE, 0)

static const uint32_t* subghz_receiver_get_first_pulse_mask(bool level, uint32_t duration) {
    const uint32_t units = duration >> 3;
    size_t row = 0;
    if(units >= 8 && units < (8UL << ROW_POWERS)) {
        const uint32_t power = 28 - __builtin_clz(units);
        row = 1 + 8 * power + (units >> power) - 8;
    }
    return subghz_receiver_first_pulses[level][row];
}

// The start of every decoder in the list, except for some with ALWAYS
typedef struct {
    SubGhzProtocolDecoderBase base;
    SubGhzBlockDecoder decoder;
} SubGhzReceiverKnownDecoder;

typedef struct {
    SubGhzProtocolEncoderBase* base;
} SubGhzReceiverSlot;

ARRAY_DEF(SubGhzReceiverSlotArray, SubGhzReceiverSlot, M_POD_OPLIST); //-V658
#define M_OPL_SubGhzReceiverSlotArray_t() ARRAY_OPLIST(SubGhzReceiverSlotArray, M_POD_OPLIST)

struct SubGhzReceiver {
    SubGhzReceiverSlotArray_t slots;
    SubGhzProtocolFlag filter;
    SubGhzProtocolFilter ignore_filter;
    bool is_known; // The slots are the same as in subghz_receiver_known

    SubGhzReceiverCallback callback;
    void* context;

    // Decoders whose parser_step may not be 0, in the bit order of the masks. Only for is_known
    uint32_t active[2];
};

SubGhzReceiver* subghz_receiver_alloc_init(SubGhzEnvironment* environment) {
    SubGhzReceiver* instance = malloc(sizeof(SubGhzReceiver));
    SubGhzReceiverSlotArray_init(instance->slots);
    const SubGhzProtocolRegistry* protocol_registry_items =
        subghz_environment_get_protocol_registry(environment);

    for(size_t i = 0; i < subghz_protocol_registry_count(protocol_registry_items); ++i) {
        const SubGhzProtocol* protocol =
            subghz_protocol_registry_get_by_index(protocol_registry_items, i);

        if(protocol->decoder && protocol->decoder->alloc) {
            SubGhzReceiverSlot* slot = SubGhzReceiverSlotArray_push_new(instance->slots);
            slot->base = protocol->decoder->alloc(environment);
        }
    }

    bool is_known = SubGhzReceiverSlotArray_size(instance->slots) == SubGhzReceiverKnownCount;
    for(size_t i = 0; is_known && i < SubGhzReceiverKnownCount; ++i) {
        is_known = SubGhzReceiverSlotArray_cget(instance->slots, i)->base->protocol ==
                   subghz_receiver_known[i];
    }
    instance->is_known = is_known;

    instance->callback = NULL;
    instance->context = NULL;
    return instance;
}

void subghz_receiver_free(SubGhzReceiver* instance) {
    furi_check(instance);

    instance->callback = NULL;
    instance->context = NULL;

    // Release allocated slots
    for
        M_EACH(slot, instance->slots, SubGhzReceiverSlotArray_t) {
            slot->base->protocol->decoder->free(slot->base);
            slot->base = NULL;
        }
    SubGhzReceiverSlotArray_clear(instance->slots);

    free(instance);
}

static inline void
    subghz_receiver_feed(SubGhzReceiver* instance, void* decoder, bool level, uint32_t duration) {
    const SubGhzProtocol* protocol = ((SubGhzProtocolDecoderBase*)decoder)->protocol;
    if((protocol->flag & instance->filter) != 0 &&
       (protocol->filter & instance->ignore_filter) == 0) {
        protocol->decoder->feed(decoder, level, duration);
    }
}

void subghz_receiver_decode(SubGhzReceiver* instance, bool level, uint32_t duration) {
    furi_check(instance);
    furi_check(instance->slots);

    // The firmware uses the version in asm/hand, change both
    if(!instance->is_known) {
        for
            M_EACH(slot, instance->slots, SubGhzReceiverSlotArray_t) {
                subghz_receiver_feed(instance, slot->base, level, duration);
            }
        return;
    }

    /* Only a feed that is called here takes a decoder out of step 0, so there is no need to look at
     * all of them for every pulse. A reset does not clear the bit. Then the decoder gets one more pulse
     * in step 0, which does nothing, and the bit is right again. */
    const uint32_t* wanted = subghz_receiver_get_first_pulse_mask(level, duration);
    instance->active[0] |= wanted[0];
    instance->active[1] |= wanted[1];

    for(size_t word = 0; word < 2; word++) {
        uint32_t todo = instance->active[word];
        while(todo) {
            const uint32_t index = __builtin_clz(todo);
            const uint32_t bit = 0x80000000UL >> index;
            void* base = SubGhzReceiverSlotArray_get(instance->slots, word * 32 + index)->base;

            subghz_receiver_feed(instance, base, level, duration);
            if(((SubGhzReceiverKnownDecoder*)base)->decoder.parser_step == 0) {
                instance->active[word] &= ~bit;
            }
            todo &= ~bit;
        }
    }
}

void subghz_receiver_reset(SubGhzReceiver* instance) {
    furi_check(instance);
    furi_check(instance->slots);

    for
        M_EACH(slot, instance->slots, SubGhzReceiverSlotArray_t) {
            slot->base->protocol->decoder->reset(slot->base);
        }
}

static void subghz_receiver_rx_callback(SubGhzProtocolDecoderBase* decoder_base, void* context) {
    SubGhzReceiver* instance = context;
    if(instance->callback) {
        instance->callback(instance, decoder_base, instance->context);
    }
}

void subghz_receiver_set_rx_callback(
    SubGhzReceiver* instance,
    SubGhzReceiverCallback callback,
    void* context) {
    furi_check(instance);

    for
        M_EACH(slot, instance->slots, SubGhzReceiverSlotArray_t) {
            subghz_protocol_decoder_base_set_decoder_callback(
                (SubGhzProtocolDecoderBase*)slot->base, subghz_receiver_rx_callback, instance);
        }

    instance->callback = callback;
    instance->context = context;
}

void subghz_receiver_set_filter(SubGhzReceiver* instance, SubGhzProtocolFlag filter) {
    furi_check(instance);
    instance->filter = filter;
}

void subghz_receiver_set_ignore_filter(
    SubGhzReceiver* instance,
    SubGhzProtocolFilter ignore_filter) {
    furi_assert(instance);
    instance->ignore_filter = ignore_filter;
}

SubGhzProtocolDecoderBase* subghz_receiver_search_decoder_base_by_name(
    SubGhzReceiver* instance,
    const char* decoder_name) {
    furi_check(instance);

    SubGhzProtocolDecoderBase* result = NULL;

    // The caller may feed the decoder itself, so look at all of them again with the next pulse
    if(instance->is_known) {
        instance->active[0] = 0xFFFFFFFF;
        instance->active[1] = 0xFFFFFFFF << (64 - SubGhzReceiverKnownCount);
    }

    for
        M_EACH(slot, instance->slots, SubGhzReceiverSlotArray_t) {
            if(strcmp(slot->base->protocol->name, decoder_name) == 0) {
                result = (SubGhzProtocolDecoderBase*)slot->base;
                break;
            }
        }
    return result;
}
