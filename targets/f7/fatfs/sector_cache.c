#include "sector_cache.h"

#include <stddef.h>
#include <stdio.h>
#include <string.h>
#include <furi.h>
#include <furi_hal_memory.h>
#include <cmsis_compiler.h>

#define SECTOR_SIZE 512
#define N_SECTORS   8

// Slot numbers with 4 bits each, the lowest bits are the slot that was used last
#define ORDER_START 0x01234567UL

// Higher numbers are places that are claimed for a running read. No card has that many sectors.
#define SECTOR_CLAIMED 0xFFFFFFF0UL

typedef struct {
    uint32_t order;
    volatile uint32_t sectors[N_SECTORS]; // 0: empty
    uint8_t sector_data[N_SECTORS][SECTOR_SIZE];
    volatile uint32_t changes; // Goes up each time before data is replaced
} SectorCache;

static SectorCache* cache = NULL;

static void sector_cache_set_last_used(uint32_t slot) {
    const uint32_t order = cache->order;
    // The 4 bits with the slot are 0 in this, the lowest bit that is left in found is their highest
    const uint32_t zero = order ^ (slot * 0x11111111UL);
    const uint32_t found = (zero - 0x11111111UL) & ~zero & 0x88888888UL;
    // Slots used after this one move up, slots used before it stay where they are
    const uint32_t newer = ((found & -found) >> 3) - 1;
    const uint32_t older = ~((newer << 4) | 0xF);
    cache->order = (order & older) | ((order & newer) << 4) | slot;
}

// The number has to go before the data changes and may only come back after it, because
// sector_cache_get can be called in between and can be interrupted by all other functions
static uint8_t* sector_cache_open(uint32_t slot, uint32_t mark) {
    cache->sectors[slot] = mark;
    cache->changes++;
    __COMPILER_BARRIER();
    return cache->sector_data[slot];
}

static void sector_cache_close(uint32_t slot, uint32_t n_sector) {
    __COMPILER_BARRIER();
    cache->sectors[slot] = n_sector;
}

// The slot that was not used for the longest time after skipping some even older ones. Claimed slots
// do not count. There are never more than 4 of them, so the search ends.
static uint32_t sector_cache_find_oldest(uint32_t skip) {
    uint32_t order = cache->order;
    for(;; order <<= 4) {
        if(cache->sectors[order >> 28] < SECTOR_CLAIMED && skip-- == 0) return order >> 28;
    }
}

void sector_cache_init(void) {
    if(cache == NULL) {
        cache = memmgr_alloc_from_pool(sizeof(SectorCache));
        if(cache == NULL) return;
        cache->order = ORDER_START;
    }

    for(uint32_t slot = 0; slot < N_SECTORS; slot++) {
        sector_cache_open(slot, 0);
    }
}

bool sector_cache_get(uint32_t n_sector, void* data) {
    SectorCache* const c = cache;
    if(c == NULL || n_sector == 0 || n_sector >= SECTOR_CLAIMED) return false;

    const uint32_t changes = c->changes;
    const volatile uint32_t* next = c->sectors;
    do {
        if(*next++ == n_sector) {
            const uint32_t slot = next - c->sectors - 1;
            __COMPILER_BARRIER();
            memcpy(data, c->sector_data[slot], SECTOR_SIZE);
            __COMPILER_BARRIER();
            // Another thread was faster, the card has the right data
            if(c->changes != changes) return false;
            sector_cache_set_last_used(slot);
            return true;
        }
    } while(next != &c->sectors[N_SECTORS]);
    return false;
}

void sector_cache_put(uint32_t n_sector, const uint8_t* data) {
    if(cache == NULL) return;

    const uint32_t slot = sector_cache_find_oldest(0);
    memcpy(sector_cache_open(slot, 0), data, SECTOR_SIZE);
    sector_cache_close(slot, n_sector);
    sector_cache_set_last_used(slot);
}

uint8_t* sector_cache_claim(uint32_t left) {
    if(cache == NULL) return NULL;
    // The oldest slot is for the last sector, so the one that is needed last is replaced first
    return sector_cache_open(sector_cache_find_oldest(left - 1), SECTOR_CLAIMED + left);
}

void sector_cache_publish(uint32_t end_sector, uint32_t count) {
    SectorCache* const c = cache;
    if(c == NULL) return;

    __COMPILER_BARRIER();
    volatile uint32_t* next = c->sectors;
    do {
        const uint32_t mark = *next;
        if(mark >= SECTOR_CLAIMED) {
            const uint32_t left = mark - SECTOR_CLAIMED;
            *next = left <= count ? end_sector - left : 0;
        }
    } while(++next != &c->sectors[N_SECTORS]);
}

void sector_cache_update_range(uint32_t start_sector, uint32_t count, const uint8_t* data) {
    if(cache == NULL) return;
    for(uint32_t slot = 0; slot < N_SECTORS; slot++) {
        const uint32_t n_sector = cache->sectors[slot];
        if(n_sector != 0 && n_sector - start_sector < count) {
            memcpy(
                sector_cache_open(slot, 0),
                data + (n_sector - start_sector) * SECTOR_SIZE,
                SECTOR_SIZE);
            sector_cache_close(slot, n_sector);
        }
    }
}

void sector_cache_invalidate_range(uint32_t start_sector, uint32_t end_sector) {
    if(cache == NULL) return;
    for(uint32_t slot = 0; slot < N_SECTORS; slot++) {
        const uint32_t n_sector = cache->sectors[slot];
        if(n_sector >= start_sector && n_sector <= end_sector) cache->sectors[slot] = 0;
    }
}
