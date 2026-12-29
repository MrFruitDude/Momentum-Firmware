#pragma once
#include <stdbool.h>
#include <stdint.h>

#ifdef __cplusplus
extern "C" {
#endif

/*
 * Only sector_cache_get may be called at any time. The caller of all other functions has to keep the
 * SPI bus of the card locked, from the access to the card until the cache is up to date again.
 */

/**
 * @brief Init sector cache system, all sectors in it are dropped
 */
void sector_cache_init(void);

/**
 * @brief Copy sector data from cache
 * @param n_sector Sector number
 * @param data Pointer to memory for the data, can be changed even when nothing was found
 * @return true if the sector was found
 */
bool sector_cache_get(uint32_t n_sector, void* data);

/**
 * @brief Put sector data to cache
 * @param n_sector Sector number
 * @param data Pointer to sector data
 */
void sector_cache_put(uint32_t n_sector, const uint8_t* data);

/**
 * @brief Take a place for data that is read ahead, what was there is dropped
 *
 * Nobody can find or replace it before sector_cache_publish.
 * @param left Number of sectors that are read ahead from this one on, 1 for the last one. At most 4
 * @return Pointer to the place for the sector data, NULL without cache
 */
uint8_t* sector_cache_claim(uint32_t left);

/**
 * @brief Make all claimed places available, always needed after sector_cache_claim
 * @param end_sector Number of the sector after the last one that was read ahead
 * @param count Number of sectors that are good, 0 to drop the data
 */
void sector_cache_publish(uint32_t end_sector, uint32_t count);

/**
 * @brief Replace the data of sectors that are in the cache, others are not added
 * @param start_sector First sector number
 * @param count Number of sectors
 * @param data Pointer to the data of all sectors
 */
void sector_cache_update_range(uint32_t start_sector, uint32_t count, const uint8_t* data);

/**
 * @brief Invalidate sector cache for given range
 * @param start_sector Start sector number
 * @param end_sector Last sector number
 */
void sector_cache_invalidate_range(uint32_t start_sector, uint32_t end_sector);

#ifdef __cplusplus
}
#endif
