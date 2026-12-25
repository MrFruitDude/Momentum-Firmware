#include "gzip_inflate.h"

#include <furi.h>

/* Formats: RFC 1951 (deflate), RFC 1952 (gzip) */

#define GZIP_FLAG_HEADER_CRC (1 << 1)
#define GZIP_FLAG_EXTRA      (1 << 2)
#define GZIP_FLAG_NAME       (1 << 3)
#define GZIP_FLAG_COMMENT    (1 << 4)
#define GZIP_FLAGS_RESERVED  (0xE0)

#define CODE_LENGTH_MAX       (15)
#define LITERAL_CODES_MAX     (288)
#define DISTANCE_CODES_MAX    (32)
#define CODE_LENGTH_CODES_MAX (19)

/* Codes up to this length are decoded with a single table lookup */
#define LITERAL_LOOKUP_BITS  (8)
#define DISTANCE_LOOKUP_BITS (5)

/* Lookup table entry: symbol and code length, 0 for longer and for unused codes */
#define LOOKUP_ENTRY(symbol, length) (((symbol) << 4) | (length))
#define LOOKUP_LENGTH(entry)         ((entry) & 0xF)
#define LOOKUP_SYMBOL(entry)         ((entry) >> 4)

#define SYMBOL_END_OF_BLOCK (256)
#define SYMBOL_INVALID      (0xFFFF)

typedef enum {
    InflateStateBlockStart,
    InflateStateStored,
    InflateStateCompressed,
    InflateStateStopped, /* End of data or error */
} InflateState;

/* Bits above `count` are always 0. Negative `count`: used more bits than the input has. */
typedef struct {
    const uint8_t* input;
    const uint8_t* input_end;
    uint32_t bits;
    int32_t count;
} BitReader;

typedef struct {
    uint16_t* lookup;
    uint16_t* symbols; /* Sorted by code */
    uint32_t lookup_bits;
    /* Per code length: first code that is too big for it, padded with 0 to the maximum length */
    uint16_t code_limit[CODE_LENGTH_MAX + 1];
    /* Per code length: add to the code to get its index in symbols */
    int16_t symbol_offset[CODE_LENGTH_MAX + 1];
} CodeTable;

struct GzipInflate {
    BitReader reader;
    GzipInflateReadCallback read_callback;
    void* read_context;
    uint8_t* input_buffer;
    size_t input_buffer_size;

    InflateState state;
    bool input_ended;
    bool last_block;
    bool window_filled;
    uint32_t copy_length; /* Left of the current stored block or match */
    uint32_t copy_distance;

    CodeTable literals;
    CodeTable distances;
    uint16_t literal_lookup[1 << LITERAL_LOOKUP_BITS];
    uint16_t distance_lookup[1 << DISTANCE_LOOKUP_BITS];
    uint16_t literal_symbols[LITERAL_CODES_MAX];
    uint16_t distance_symbols[DISTANCE_CODES_MAX];

    size_t window_size;
    size_t window_position;
    uint8_t window[];
};

static const uint8_t length_extra_bits[] = {
    0, 0, 0, 0, 0, 0, 0, 0, 1, 1, 1, 1, 2, 2, 2, 2, 3, 3, 3, 3, 4, 4, 4, 4, 5, 5, 5, 5, 0,
};
static const uint16_t length_base[] = {
    3,  4,  5,  6,  7,  8,  9,  10, 11,  13,  15,  17,  19,  23,  27,
    31, 35, 43, 51, 59, 67, 83, 99, 115, 131, 163, 195, 227, 258,
};
static const uint8_t distance_extra_bits[] = {
    0, 0, 0, 0, 1, 1, 2, 2,  3,  3,  4,  4,  5,  5,  6,
    6, 7, 7, 8, 8, 9, 9, 10, 10, 11, 11, 12, 12, 13, 13,
};
static const uint16_t distance_base[] = {
    1,   2,   3,   4,   5,   7,    9,    13,   17,   25,   33,   49,   65,    97,    129,
    193, 257, 385, 513, 769, 1025, 1537, 2049, 3073, 4097, 6145, 8193, 12289, 16385, 24577,
};
_Static_assert(COUNT_OF(length_extra_bits) == COUNT_OF(length_base), "Wrong table");
_Static_assert(COUNT_OF(distance_extra_bits) == COUNT_OF(distance_base), "Wrong table");

/* Returned by value, so the decoding loop can keep its reader in registers */
static __attribute__((noinline)) BitReader
    inflate_refill_slow(GzipInflate* instance, BitReader reader) {
    while(reader.count >= 0 && reader.count < 16) {
        if(reader.input == reader.input_end) {
            int32_t size = 0;
            if(!instance->input_ended) {
                size = instance->read_callback(
                    instance->read_context, instance->input_buffer, instance->input_buffer_size);
            }
            if(size <= 0) {
                instance->input_ended = true;
                break;
            }
            reader.input = instance->input_buffer;
            reader.input_end = instance->input_buffer + size;
        }
        reader.bits |= (uint32_t)*reader.input++ << reader.count;
        reader.count += 8;
    }
    return reader;
}

/* Get at least 16 bits, or everything that is left in the input */
static FURI_ALWAYS_INLINE BitReader inflate_refill(GzipInflate* instance, BitReader reader) {
    if(reader.count < 16) {
        if(reader.count >= 0 && reader.input_end - reader.input >= 2) {
            uint16_t next;
            memcpy(&next, reader.input, sizeof(next));
            reader.input += sizeof(next);
            reader.bits |= (uint32_t)next << reader.count;
            reader.count += 16;
        } else {
            reader = inflate_refill_slow(instance, reader);
        }
    }
    return reader;
}

static FURI_ALWAYS_INLINE uint32_t bit_reader_take(BitReader* reader, uint32_t count) {
    uint32_t value = reader->bits & ((1UL << count) - 1);
    reader->bits >>= count;
    reader->count -= count;
    return value;
}

/* Up to 16 bits */
static uint32_t inflate_read_bits(GzipInflate* instance, uint32_t count) {
    instance->reader = inflate_refill(instance, instance->reader);
    return bit_reader_take(&instance->reader, count);
}

static bool inflate_input_overrun(const GzipInflate* instance) {
    return instance->reader.count < 0;
}

static bool code_table_build(CodeTable* table, const uint8_t* lengths, size_t lengths_count) {
    uint16_t length_count[CODE_LENGTH_MAX + 1] = {0};
    for(size_t i = 0; i < lengths_count; i++) {
        length_count[lengths[i]]++;
    }

    uint16_t next_code[CODE_LENGTH_MAX + 1];
    uint32_t code = 0;
    uint32_t index = 0;
    for(size_t length = 1; length <= CODE_LENGTH_MAX; length++) {
        code <<= 1;
        next_code[length] = code;
        table->symbol_offset[length] = index - code;
        code += length_count[length];
        index += length_count[length];
        /* More codes than fit in this many bits */
        if(code > (1UL << length)) return false;
        table->code_limit[length] = code << (CODE_LENGTH_MAX - length);
    }

    memset(table->lookup, 0, sizeof(uint16_t) << table->lookup_bits);
    for(size_t symbol = 0; symbol < lengths_count; symbol++) {
        const uint32_t length = lengths[symbol];
        if(length == 0) continue;

        code = next_code[length]++;
        table->symbols[code + table->symbol_offset[length]] = symbol;

        if(length > table->lookup_bits) continue;
        /* Codes are stored starting from the highest bit */
        uint32_t position = __RBIT(code) >> (32 - length);
        for(; position < (1UL << table->lookup_bits); position += 1UL << length) {
            table->lookup[position] = LOOKUP_ENTRY(symbol, length);
        }
    }

    return true;
}

/* For codes that are not in the lookup table. Returns lookup table entry. */
static __attribute__((noinline)) uint32_t code_table_search(const CodeTable* table, uint32_t bits) {
    const uint32_t code = __RBIT(bits) >> (32 - CODE_LENGTH_MAX);
    for(size_t length = table->lookup_bits + 1; length <= CODE_LENGTH_MAX; length++) {
        if(code < table->code_limit[length]) {
            const uint32_t index =
                (code >> (CODE_LENGTH_MAX - length)) + table->symbol_offset[length];
            return LOOKUP_ENTRY(table->symbols[index], length);
        }
    }
    return LOOKUP_ENTRY(SYMBOL_INVALID, 0);
}

/* Needs 15 bits in the reader, or the end of the input */
static FURI_ALWAYS_INLINE uint32_t
    code_table_decode(const CodeTable* table, uint32_t lookup_bits, BitReader* reader) {
    uint32_t entry = table->lookup[reader->bits & ((1UL << lookup_bits) - 1)];
    if(LOOKUP_LENGTH(entry) == 0) {
        entry = code_table_search(table, reader->bits);
    }
    bit_reader_take(reader, LOOKUP_LENGTH(entry));
    return LOOKUP_SYMBOL(entry);
}

static bool inflate_load_fixed_codes(GzipInflate* instance) {
    uint8_t lengths[LITERAL_CODES_MAX];
    memset(&lengths[0], 8, 144);
    memset(&lengths[144], 9, 112);
    memset(&lengths[256], 7, 24);
    memset(&lengths[280], 8, 8);
    if(!code_table_build(&instance->literals, lengths, LITERAL_CODES_MAX)) return false;

    memset(lengths, 5, DISTANCE_CODES_MAX);
    return code_table_build(&instance->distances, lengths, DISTANCE_CODES_MAX);
}

static bool inflate_load_dynamic_codes(GzipInflate* instance) {
    static const uint8_t order[CODE_LENGTH_CODES_MAX] = {
        16, 17, 18, 0, 8, 7, 9, 6, 10, 5, 11, 4, 12, 3, 13, 2, 14, 1, 15};

    const size_t literals_count = inflate_read_bits(instance, 5) + 257;
    const size_t distances_count = inflate_read_bits(instance, 5) + 1;
    const size_t order_count = inflate_read_bits(instance, 4) + 4;
    const size_t total_count = literals_count + distances_count;

    uint8_t lengths[LITERAL_CODES_MAX + DISTANCE_CODES_MAX];
    memset(lengths, 0, CODE_LENGTH_CODES_MAX);
    for(size_t i = 0; i < order_count; i++) {
        lengths[order[i]] = inflate_read_bits(instance, 3);
    }

    /* Code lengths are compressed too, borrow literals table to read them */
    if(!code_table_build(&instance->literals, lengths, CODE_LENGTH_CODES_MAX)) return false;

    size_t position = 0;
    while(position < total_count) {
        instance->reader = inflate_refill(instance, instance->reader);
        const uint32_t symbol =
            code_table_decode(&instance->literals, LITERAL_LOOKUP_BITS, &instance->reader);

        uint8_t value = 0;
        size_t repeat = 1;
        if(symbol < 16) {
            value = symbol;
        } else if(symbol == 16) {
            if(position == 0) return false;
            value = lengths[position - 1];
            repeat = inflate_read_bits(instance, 2) + 3;
        } else if(symbol == 17) {
            repeat = inflate_read_bits(instance, 3) + 3;
        } else if(symbol == 18) {
            repeat = inflate_read_bits(instance, 7) + 11;
        } else {
            return false;
        }

        if(inflate_input_overrun(instance) || repeat > total_count - position) return false;
        memset(&lengths[position], value, repeat);
        position += repeat;
    }

    return code_table_build(&instance->literals, lengths, literals_count) &&
           code_table_build(&instance->distances, &lengths[literals_count], distances_count);
}

static bool inflate_start_block(GzipInflate* instance) {
    instance->last_block = inflate_read_bits(instance, 1);
    const uint32_t type = inflate_read_bits(instance, 2);

    if(type == 0) {
        /* Starts at the next whole byte */
        bit_reader_take(&instance->reader, instance->reader.count & 7);
        const uint32_t length = inflate_read_bits(instance, 16);
        const uint32_t length_inverted = inflate_read_bits(instance, 16);
        if(length != (length_inverted ^ 0xFFFF)) return false;
        instance->copy_length = length;
        instance->state = InflateStateStored;
    } else if(type == 1 || type == 2) {
        const bool loaded = (type == 1) ? inflate_load_fixed_codes(instance) :
                                          inflate_load_dynamic_codes(instance);
        if(!loaded) return false;
        instance->copy_length = 0;
        instance->state = InflateStateCompressed;
    } else {
        return false;
    }

    return !inflate_input_overrun(instance);
}

/* Library memcpy goes byte by byte. Safe for overlap when `to - from` is at least 4 or negative. */
static FURI_ALWAYS_INLINE void
    inflate_copy_words(uint8_t** to, const uint8_t** from, size_t* size) {
    while(*size >= sizeof(uint32_t)) {
        uint32_t word;
        memcpy(&word, *from, sizeof(word));
        memcpy(*to, &word, sizeof(word));
        *from += sizeof(word);
        *to += sizeof(word);
        *size -= sizeof(word);
    }
}

static void inflate_copy(uint8_t* to, const uint8_t* from, size_t size) {
    inflate_copy_words(&to, &from, &size);
    while(size--) {
        *to++ = *from++;
    }
}

/* Next `size` bytes or less of a stored block to the window, there must be enough space */
static bool inflate_decode_stored(GzipInflate* instance, size_t size) {
    size = MIN(size, instance->copy_length);
    instance->copy_length -= size;

    while(size) {
        BitReader* reader = &instance->reader;
        uint8_t* output = &instance->window[instance->window_position];
        size_t chunk_size = 1;

        if(reader->count > 0) {
            /* Whole bytes left in the reader, no refill or it would never get empty */
            *output = reader->bits;
            bit_reader_take(reader, 8);
        } else if(reader->count == 0 && reader->input != reader->input_end) {
            chunk_size = MIN(size, (size_t)(reader->input_end - reader->input));
            inflate_copy(output, reader->input, chunk_size);
            reader->input += chunk_size;
        } else {
            *output = inflate_read_bits(instance, 8);
            if(inflate_input_overrun(instance)) return false;
        }

        instance->window_position += chunk_size;
        size -= chunk_size;
    }

    if(instance->copy_length == 0) instance->state = InflateStateBlockStart;
    return true;
}

/* Next `size` bytes of a compressed block to the window, or less if the block ends.
 * There must be enough space. */
static bool inflate_decode_compressed(GzipInflate* instance, size_t size) {
    BitReader reader = instance->reader;
    uint8_t* const window = instance->window;
    uint8_t* output = window + instance->window_position;
    uint8_t* const output_end = output + size;
    uint32_t copy_length = instance->copy_length;
    uint32_t copy_distance = instance->copy_distance;
    bool success = false;

    while(true) {
        while(copy_length && output != output_end) {
            const size_t position = output - window;
            size_t chunk_size = MIN(copy_length, (size_t)(output_end - output));
            const uint8_t* from = output - copy_distance;
            if(copy_distance > position) {
                /* Begins before the end of the window */
                from += instance->window_size;
                chunk_size = MIN(chunk_size, copy_distance - position);
            }
            copy_length -= chunk_size;

            if(copy_distance >= sizeof(uint32_t)) {
                inflate_copy_words(&output, &from, &chunk_size);
            }
            while(chunk_size--) {
                *output++ = *from++;
            }
        }

        if(output == output_end) {
            success = true;
            break;
        }

        reader = inflate_refill(instance, reader);
        uint32_t symbol = code_table_decode(&instance->literals, LITERAL_LOOKUP_BITS, &reader);
        if(reader.count < 0) break;

        if(symbol < SYMBOL_END_OF_BLOCK) {
            *output++ = symbol;
            continue;
        }

        if(symbol == SYMBOL_END_OF_BLOCK) {
            instance->state = InflateStateBlockStart;
            success = true;
            break;
        }

        symbol -= SYMBOL_END_OF_BLOCK + 1;
        if(symbol >= COUNT_OF(length_base)) break;
        reader = inflate_refill(instance, reader);
        copy_length = length_base[symbol] + bit_reader_take(&reader, length_extra_bits[symbol]);

        reader = inflate_refill(instance, reader);
        symbol = code_table_decode(&instance->distances, DISTANCE_LOOKUP_BITS, &reader);
        if(symbol >= COUNT_OF(distance_base)) break;
        reader = inflate_refill(instance, reader);
        copy_distance =
            distance_base[symbol] + bit_reader_take(&reader, distance_extra_bits[symbol]);

        if(reader.count < 0 || copy_distance > instance->window_size) break;
        /* Points to before the first byte of data */
        if(copy_distance > (size_t)(output - window) && !instance->window_filled) break;
    }

    instance->reader = reader;
    instance->copy_length = copy_length;
    instance->copy_distance = copy_distance;
    instance->window_position = output - window;
    return success;
}

GzipInflate* gzip_inflate_alloc(
    size_t window_size,
    uint8_t* input_buffer,
    size_t input_buffer_size,
    GzipInflateReadCallback read_callback,
    void* read_context) {
    furi_check(window_size);
    furi_check(input_buffer);
    furi_check(read_callback);

    GzipInflate* instance = malloc(sizeof(GzipInflate) + window_size);
    instance->window_size = window_size;
    instance->input_buffer = input_buffer;
    instance->input_buffer_size = input_buffer_size;
    instance->read_callback = read_callback;
    instance->read_context = read_context;
    instance->literals.lookup = instance->literal_lookup;
    instance->literals.lookup_bits = LITERAL_LOOKUP_BITS;
    instance->literals.symbols = instance->literal_symbols;
    instance->distances.lookup = instance->distance_lookup;
    instance->distances.lookup_bits = DISTANCE_LOOKUP_BITS;
    instance->distances.symbols = instance->distance_symbols;
    instance->state = InflateStateStopped;
    return instance;
}

void gzip_inflate_free(GzipInflate* instance) {
    furi_check(instance);
    free(instance);
}

bool gzip_inflate_start(GzipInflate* instance) {
    furi_check(instance);

    memset(&instance->reader, 0, sizeof(instance->reader));
    instance->input_ended = false;
    instance->last_block = false;
    instance->window_filled = false;
    instance->window_position = 0;
    instance->state = InflateStateStopped;

    if(inflate_read_bits(instance, 8) != 0x1F) return false;
    if(inflate_read_bits(instance, 8) != 0x8B) return false;
    if(inflate_read_bits(instance, 8) != 8) return false;
    const uint32_t flags = inflate_read_bits(instance, 8);
    if(flags & GZIP_FLAGS_RESERVED) return false;

    /* Time, compression level, operating system */
    size_t skip_size = 6;
    for(; skip_size; skip_size--) {
        inflate_read_bits(instance, 8);
    }

    if(flags & GZIP_FLAG_EXTRA) {
        skip_size = inflate_read_bits(instance, 16);
        for(; skip_size && !inflate_input_overrun(instance); skip_size--) {
            inflate_read_bits(instance, 8);
        }
    }
    if(flags & GZIP_FLAG_NAME) {
        while(inflate_read_bits(instance, 8)) {
        }
    }
    if(flags & GZIP_FLAG_COMMENT) {
        while(inflate_read_bits(instance, 8)) {
        }
    }
    if(flags & GZIP_FLAG_HEADER_CRC) {
        inflate_read_bits(instance, 16);
    }

    if(inflate_input_overrun(instance)) return false;
    instance->state = InflateStateBlockStart;
    return true;
}

bool gzip_inflate_read(GzipInflate* instance, uint8_t* data, size_t size) {
    furi_check(instance);
    furi_check(data);

    while(size) {
        if(instance->state == InflateStateStopped) return false;

        if(instance->state == InflateStateBlockStart) {
            if(instance->last_block || !inflate_start_block(instance)) {
                instance->state = InflateStateStopped;
                return false;
            }
        }

        /* Decode to the window, so that matches have one place to copy from */
        const size_t start = instance->window_position;
        const size_t chunk_size = MIN(size, instance->window_size - start);
        const bool success = (instance->state == InflateStateStored) ?
                                 inflate_decode_stored(instance, chunk_size) :
                                 inflate_decode_compressed(instance, chunk_size);
        if(!success) {
            instance->state = InflateStateStopped;
            return false;
        }

        const size_t decoded_size = instance->window_position - start;
        inflate_copy(data, &instance->window[start], decoded_size);
        data += decoded_size;
        size -= decoded_size;

        if(instance->window_position == instance->window_size) {
            instance->window_position = 0;
            instance->window_filled = true;
        }
    }

    return true;
}
