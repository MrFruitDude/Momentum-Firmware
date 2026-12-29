#include <furi_hal_sd.h>
#include <stm32wbxx_ll_gpio.h>
#include <furi.h>
#include <furi_hal.h>
#include "../fatfs/sector_cache.h"
#define TAG "SdSpi"

#ifdef FURI_HAL_SD_SPI_DEBUG
#define sd_spi_debug(...) FURI_LOG_I(TAG, __VA_ARGS__)
#else
#define sd_spi_debug(...)
#endif

#define SD_CMD_LENGTH         (6)
#define SD_DUMMY_BYTE         (0xFF)
#define SD_ANSWER_RETRY_COUNT (8)
#define SD_IDLE_RETRY_COUNT   (100)
#define SD_TIMEOUT_MS         (1000)
#define SD_STATUS_VALID_MS    (100)
#define SD_BLOCK_SIZE         (512)
#define SD_REGISTER_SIZE      (16)

// Read-ahead stops at a multiple of this. The size of SDHC and SDXC cards is a multiple of 1024
// blocks, so it never asks for blocks after the end of the card.
#define SD_AHEAD_GROUP (64)
#define SD_AHEAD_MAX   (4)

// Short reads in a row, each right after the last one, before the first read-ahead. App files and
// folders are read in short pieces with jumps in between, blocks that nobody needs would only cost
// time and push out useful ones. As many single blocks in a row have filled the sector cache anyway.
#define SD_AHEAD_RUN (8)

#define FLAG_SET(x, y) (((x) & (y)) == (y))

static bool sd_high_capacity = false;
static bool sd_single_block_only = false;
static uint32_t sd_last_ok = 0; // Time of the last good answer to CMD13, 0: unknown
static uint32_t sd_next_sector = 0; // Sector after the last read, to notice sequential reads
static uint8_t sd_run = 0; // Short reads in a row, from SD_AHEAD_RUN on read commands in a row
static uint8_t sd_ahead = 0; // Blocks that are read ahead, only changed with the bus locked
static bool sd_ahead_failed = false; // Not again before the next power reset

#define SD_DATA_RESPONSE_MASK (0x1F)
#define SD_DATA_RESPONSE_OK   (0x05)

/*
    SdSpiCmd and SdSpiToken use non-standard enum value names convention,
    because it is more convenient to look for documentation on a specific command.
    For example, to find out what the SD_CMD23_SET_BLOCK_COUNT command does, you need to look for
    SET_BLOCK_COUNT or CMD23 in the "Part 1 Physical Layer Simplified Specification".

    Do not use that naming convention in other places.
*/

typedef enum {
    SD_CMD0_GO_IDLE_STATE = 0,
    SD_CMD1_SEND_OP_COND = 1,
    SD_CMD8_SEND_IF_COND = 8,
    SD_CMD9_SEND_CSD = 9,
    SD_CMD10_SEND_CID = 10,
    SD_CMD12_STOP_TRANSMISSION = 12,
    SD_CMD13_SEND_STATUS = 13,
    SD_CMD16_SET_BLOCKLEN = 16,
    SD_CMD17_READ_SINGLE_BLOCK = 17,
    SD_CMD18_READ_MULT_BLOCK = 18,
    SD_CMD23_SET_BLOCK_COUNT = 23,
    SD_CMD24_WRITE_SINGLE_BLOCK = 24,
    SD_CMD25_WRITE_MULT_BLOCK = 25,
    SD_CMD27_PROG_CSD = 27,
    SD_CMD28_SET_WRITE_PROT = 28,
    SD_CMD29_CLR_WRITE_PROT = 29,
    SD_CMD30_SEND_WRITE_PROT = 30,
    SD_CMD32_SD_ERASE_GRP_START = 32,
    SD_CMD33_SD_ERASE_GRP_END = 33,
    SD_CMD34_UNTAG_SECTOR = 34,
    SD_CMD35_ERASE_GRP_START = 35,
    SD_CMD36_ERASE_GRP_END = 36,
    SD_CMD37_UNTAG_ERASE_GROUP = 37,
    SD_CMD38_ERASE = 38,
    SD_CMD41_SD_APP_OP_COND = 41,
    SD_CMD55_APP_CMD = 55,
    SD_CMD58_READ_OCR = 58,
} SdSpiCmd;

/** Data tokens */
typedef enum {
    SD_TOKEN_START_DATA_SINGLE_BLOCK_READ = 0xFE,
    SD_TOKEN_START_DATA_MULTIPLE_BLOCK_READ = 0xFE,
    SD_TOKEN_START_DATA_SINGLE_BLOCK_WRITE = 0xFE,
    SD_TOKEN_START_DATA_MULTIPLE_BLOCK_WRITE = 0xFC,
    SD_TOKEN_STOP_DATA_MULTIPLE_BLOCK_WRITE = 0xFD,
} SdSpiToken;

/** R1 answer value */
typedef enum {
    SdSpi_R1_NO_ERROR = 0x00,
    SdSpi_R1_IN_IDLE_STATE = 0x01,
    SdSpi_R1_ERASE_RESET = 0x02,
    SdSpi_R1_ILLEGAL_COMMAND = 0x04,
    SdSpi_R1_COM_CRC_ERROR = 0x08,
    SdSpi_R1_ERASE_SEQUENCE_ERROR = 0x10,
    SdSpi_R1_ADDRESS_ERROR = 0x20,
    SdSpi_R1_PARAMETER_ERROR = 0x40,
} SdSpiR1;

/** R2 answer value */
typedef enum {
    /* R2 answer value */
    SdSpi_R2_NO_ERROR = 0x00,
    SdSpi_R2_CARD_LOCKED = 0x01,
    SdSpi_R2_LOCKUNLOCK_ERROR = 0x02,
    SdSpi_R2_ERROR = 0x04,
    SdSpi_R2_CC_ERROR = 0x08,
    SdSpi_R2_CARD_ECC_FAILED = 0x10,
    SdSpi_R2_WP_VIOLATION = 0x20,
    SdSpi_R2_ERASE_PARAM = 0x40,
    SdSpi_R2_OUTOFRANGE = 0x80,
} SdSpiR2;

/** Pointer to currently used SPI Handle */
const FuriHalSpiBusHandle* furi_hal_sd_spi_handle = NULL;

static inline void sd_spi_select_card(void) {
    furi_hal_gpio_write(furi_hal_sd_spi_handle->cs, false);
    furi_delay_us(10); // Entry guard time for some SD cards
}

static inline void sd_spi_deselect_card(void) {
    furi_delay_us(10); // Exit guard time for some SD cards
    furi_hal_gpio_write(furi_hal_sd_spi_handle->cs, true);
}

static void sd_spi_init_pins(GpioMode mode, GpioPull pull, GpioAltFn alt_fn) {
    const GpioPin* const pins[] = {
        furi_hal_sd_spi_handle->miso, furi_hal_sd_spi_handle->mosi, furi_hal_sd_spi_handle->sck};
    for(size_t i = 0; i < COUNT_OF(pins); i++) {
        furi_hal_gpio_init_ex(pins[i], mode, pull, GpioSpeedVeryHigh, alt_fn);
    }
}

static void sd_spi_bus_to_ground(void) {
    sd_spi_init_pins(GpioModeOutputPushPull, GpioPullNo, GpioAltFnUnused);

    sd_spi_select_card();
    furi_hal_gpio_write(furi_hal_sd_spi_handle->miso, false);
    furi_hal_gpio_write(furi_hal_sd_spi_handle->mosi, false);
    furi_hal_gpio_write(furi_hal_sd_spi_handle->sck, false);
}

static void sd_spi_bus_rise_up(void) {
    sd_spi_deselect_card();
    sd_spi_init_pins(GpioModeAltFunctionPushPull, GpioPullUp, GpioAltFn5SPI2);
}

static inline uint8_t sd_spi_read_byte(void) {
    uint8_t responce;
    furi_check(furi_hal_spi_bus_trx(furi_hal_sd_spi_handle, NULL, &responce, 1, SD_TIMEOUT_MS));
    return responce;
}

// Same bytes on the bus as sd_spi_read_byte with less work around them.
// Only for places with a time limit or a fixed number of bytes: an answer that has to
// arrive within a number of bytes would have less time.
static uint8_t sd_spi_read_byte_fast(void) {
    SPI_TypeDef* spi = furi_hal_sd_spi_handle->bus->spi;

    while(!LL_SPI_IsActiveFlag_TXE(spi))
        ;
    LL_SPI_TransmitData8(spi, SD_DUMMY_BYTE);
    while(!LL_SPI_IsActiveFlag_RXNE(spi))
        ;
    const uint8_t responce = LL_SPI_ReceiveData8(spi);
    while(LL_SPI_IsActiveFlag_BSY(spi))
        ;

    return responce;
}

static inline void sd_spi_write_byte(uint8_t data) {
    furi_check(furi_hal_spi_bus_trx(furi_hal_sd_spi_handle, &data, NULL, 1, SD_TIMEOUT_MS));
}

static inline void sd_spi_write_bytes(uint8_t* data, uint32_t size) {
    furi_check(furi_hal_spi_bus_trx(furi_hal_sd_spi_handle, data, NULL, size, SD_TIMEOUT_MS));
}

static inline void sd_spi_write_bytes_dma(uint8_t* data, uint32_t size) {
    uint32_t timeout_mul = (size / 512) + 1;
    furi_check(furi_hal_spi_bus_trx_dma(
        furi_hal_sd_spi_handle, data, NULL, size, SD_TIMEOUT_MS * timeout_mul));
}

static inline void sd_spi_read_bytes_dma(uint8_t* data, uint32_t size) {
    uint32_t timeout_mul = (size / 512) + 1;
    furi_check(furi_hal_spi_bus_trx_dma(
        furi_hal_sd_spi_handle, NULL, data, size, SD_TIMEOUT_MS * timeout_mul));
}

static uint8_t sd_spi_wait_for_data_and_read(void) {
    uint8_t retry_count = SD_ANSWER_RETRY_COUNT;
    uint8_t responce;

    // Wait until we get a valid data
    do {
        responce = sd_spi_read_byte();
        retry_count--;

    } while((responce == SD_DUMMY_BYTE) && retry_count);

    return responce;
}

// Reads bytes until the card sends this one, with a time limit of SD_TIMEOUT_MS
static bool sd_spi_wait_for_data(uint8_t data) {
    const FuriHalCortexTimer timer = furi_hal_cortex_timer_get(SD_TIMEOUT_MS * 1000);
    uint8_t byte;

    do {
        byte = sd_spi_read_byte_fast();
        if(DWT->CYCCNT - timer.start >= timer.value) {
            return false;
        }
    } while(byte != data);

    return true;
}

static inline void sd_spi_deselect_card_and_purge(void) {
    sd_spi_deselect_card();
    sd_spi_read_byte_fast();
}

static inline void sd_spi_purge_crc(void) {
    sd_spi_read_byte_fast();
    sd_spi_read_byte_fast();
}

// Sends a command and reads R1 and the given number of bytes after it. The card stays selected.
// Returns R1 in the lowest 8 bits and the byte after it in the next 8 bits.
static uint32_t sd_spi_send_cmd(SdSpiCmd cmd, uint32_t arg, uint8_t crc, uint32_t more) {
    uint8_t frame[SD_CMD_LENGTH];

    // R1 Length = NCS(0)+ 6 Bytes command + NCR(min1 max8) + 1 Bytes answer + NEC(0) = 15bytes
    // R2 Length = NCS(0)+ 6 Bytes command + NCR(min1 max8) + 2 Bytes answer + NEC(0) = 16bytes

    frame[0] = ((uint8_t)cmd | 0x40);
    arg = __REV(arg);
    memcpy(&frame[1], &arg, sizeof(arg));
    frame[5] = crc;

    sd_spi_select_card();
    sd_spi_write_bytes(frame, sizeof(frame));

    uint32_t answer = sd_spi_wait_for_data_and_read();
    if(more) {
        answer |= sd_spi_read_byte() << 8;
        while(--more) {
            sd_spi_read_byte();
        }
    }
    return answer;
}

// The same for commands without data: deselects the card afterwards
static uint32_t sd_spi_short_cmd(SdSpiCmd cmd, uint32_t arg, uint8_t crc, uint32_t more) {
    const uint32_t answer = sd_spi_send_cmd(cmd, arg, crc, more);
    sd_spi_deselect_card_and_purge();
    return answer;
}

// Sends ACMD41 until the card is not idle any more and returns its last answer.
// SdSpi_R1_IN_IDLE_STATE: it took too long or, with check_app_cmd, CMD55 failed.
static uint32_t sd_spi_leave_idle_state(uint32_t arg, bool check_app_cmd) {
    uint8_t retry_count = 0;
    uint32_t r1;

    do {
        retry_count++;

        // CMD55 (APP_CMD) before any ACMD command: R1 response (0x00: no errors)
        r1 = sd_spi_short_cmd(SD_CMD55_APP_CMD, 0, 0xFF, 0);
        if(check_app_cmd && r1 != SdSpi_R1_IN_IDLE_STATE) {
            sd_spi_debug("CMD55 failed");
            return SdSpi_R1_IN_IDLE_STATE;
        }

        // ACMD41 (SD_APP_OP_COND) to initialize SDHC or SDXC cards: R1 response (0x00: no errors)
        r1 = sd_spi_short_cmd(SD_CMD41_SD_APP_OP_COND, arg, 0xFF, 0);

        if(retry_count >= SD_IDLE_RETRY_COUNT) {
            sd_spi_debug("ACMD41 failed");
            return SdSpi_R1_IN_IDLE_STATE;
        }
    } while(r1 == SdSpi_R1_IN_IDLE_STATE);

    return r1;
}

static FuriStatus sd_spi_init_spi_mode(void) {
    uint32_t response;
    uint8_t retry_count;

    // CMD0 (GO_IDLE_STATE) to put SD in SPI mode and
    // wait for In Idle State Response (R1 Format) equal to 0x01
    retry_count = 0;
    do {
        retry_count++;
        response = sd_spi_short_cmd(SD_CMD0_GO_IDLE_STATE, 0, 0x95, 0);

        if(retry_count >= SD_IDLE_RETRY_COUNT) {
            sd_spi_debug("CMD0 failed");
            return FuriStatusError;
        }
    } while(response != SdSpi_R1_IN_IDLE_STATE);

    // CMD8 (SEND_IF_COND) to check the power supply status
    // and wait until response (R7 Format) equal to 0xAA and
    response = sd_spi_short_cmd(SD_CMD8_SEND_IF_COND, 0x1AA, 0x87, 4) & 0xFF;

    if(FLAG_SET(response, SdSpi_R1_ILLEGAL_COMMAND)) {
        sd_spi_debug("Init SD card in SPI mode v1");
        if(sd_spi_leave_idle_state(0, false) == SdSpi_R1_IN_IDLE_STATE) {
            return FuriStatusError;
        }
        sd_high_capacity = 0;
    } else if(response == SdSpi_R1_IN_IDLE_STATE) {
        sd_spi_debug("Init SD card in SPI mode v2");
        response = sd_spi_leave_idle_state(0x40000000, false);
        if(FLAG_SET(response, SdSpi_R1_ILLEGAL_COMMAND)) {
            response = sd_spi_leave_idle_state(0, true);
        }
        if(response == SdSpi_R1_IN_IDLE_STATE) {
            return FuriStatusError;
        }

        // CMD58 (READ_OCR) to initialize SDHC or SDXC cards: R3 response
        response = sd_spi_short_cmd(SD_CMD58_READ_OCR, 0, 0xFF, 4);

        if((response & 0xFF) != SdSpi_R1_NO_ERROR) {
            sd_spi_debug("CMD58 failed");
            return FuriStatusError;
        }
        sd_high_capacity = (response >> 14) & 1; // Bit 6 of the byte after R1
    } else {
        return FuriStatusError;
    }

    // CMD16 (SET_BLOCKLEN): stays set until the next CMD0, so there is no need to repeat it
    if(sd_spi_short_cmd(SD_CMD16_SET_BLOCKLEN, SD_BLOCK_SIZE, 0xFF, 0) != SdSpi_R1_NO_ERROR) {
        sd_spi_debug("CMD16 failed");
        return FuriStatusError;
    }

    sd_spi_debug("SD card is %s", sd_high_capacity ? "SDHC or SDXC" : "SDSC");
    return FuriStatusOk;
}

// CMD9 (SEND_CSD) or CMD10 (SEND_CID)
static bool sd_spi_read_register(SdSpiCmd cmd, uint8_t* data) {
    bool success = sd_spi_send_cmd(cmd, 0, 0xFF, 0) == SdSpi_R1_NO_ERROR &&
                   sd_spi_wait_for_data(SD_TOKEN_START_DATA_SINGLE_BLOCK_READ);

    if(success) {
        for(uint32_t i = 0; i < SD_REGISTER_SIZE; i++) {
            data[i] = sd_spi_read_byte();
        }
        sd_spi_purge_crc();
    }

    sd_spi_deselect_card_and_purge();
    return success;
}

// The functions around this one are inlined to save stack: the wait for the DMA is the deepest place
static void sd_spi_read_block(uint8_t* data) {
    sd_spi_read_bytes_dma(data, SD_BLOCK_SIZE);
    sd_spi_purge_crc();
}

// Reads consecutive blocks with one command, the card prepares the next block during the transfer.
// The last sd_ahead blocks go to the sector cache, but nobody can find them there yet.
static FURI_ALWAYS_INLINE bool
    sd_spi_cmd_read_multiple_blocks(uint8_t* data, uint32_t block_address, uint32_t blocks) {
    // CMD18 (READ_MULT_BLOCK): R1 response (0x00: no errors)
    bool success = sd_spi_send_cmd(SD_CMD18_READ_MULT_BLOCK, block_address, 0xFF, 0) ==
                   SdSpi_R1_NO_ERROR;

    if(success) {
        do {
            uint8_t* place = blocks > sd_ahead ? data : sector_cache_claim(blocks);
            if(!place || !sd_spi_wait_for_data(SD_TOKEN_START_DATA_MULTIPLE_BLOCK_READ)) {
                // Everything that was asked for could be there already
                success = blocks <= sd_ahead;
                sd_ahead = 0;
                sd_ahead_failed = true;
                break;
            }
            sd_spi_read_block(place);
            data += SD_BLOCK_SIZE;
        } while(--blocks);

        // CMD12 (STOP_TRANSMISSION): the byte after the command is not the answer yet
        const uint8_t stop[SD_CMD_LENGTH + 1] = {
            SD_CMD12_STOP_TRANSMISSION | 0x40, 0, 0, 0, 0, 0xFF, SD_DUMMY_BYTE};
        sd_spi_write_bytes((uint8_t*)stop, sizeof(stop));
        sd_spi_wait_for_data_and_read();
        if(!sd_spi_wait_for_data(SD_DUMMY_BYTE)) success = false;
    }

    sd_spi_deselect_card_and_purge();
    return success;
}

static FURI_ALWAYS_INLINE bool
    sd_spi_cmd_read_blocks(uint8_t* data, uint32_t address, uint32_t blocks) {
    const uint32_t shift = sd_high_capacity ? 0 : 9; // Older cards count in bytes

    // Each command of a long run reads further ahead: 1, 2 and then always 4 blocks. Another thread
    // can change sd_run during the transfer
    uint32_t run = sd_run;
    if(run >= SD_AHEAD_RUN && run < SD_AHEAD_RUN + 3) sd_run = ++run;
    sd_ahead = (1UL << run) >> (SD_AHEAD_RUN + 1);

    if(!sd_single_block_only) {
        const uint32_t group_left = -(address + blocks) % SD_AHEAD_GROUP;
        if(sd_ahead > group_left) sd_ahead = group_left;

        if(blocks + sd_ahead > 1) {
            if(sd_spi_cmd_read_multiple_blocks(data, address << shift, blocks + sd_ahead)) {
                return true;
            }
            // Does not work with this card, read block by block from now on
            FURI_LOG_W(TAG, "CMD18 failed");
            sd_single_block_only = true;
        }
    }
    sd_ahead = 0;

    while(blocks--) {
        // CMD17 (READ_SINGLE_BLOCK): R1 response (0x00: no errors)
        const bool success =
            sd_spi_send_cmd(SD_CMD17_READ_SINGLE_BLOCK, address << shift, 0xFF, 0) ==
                SdSpi_R1_NO_ERROR &&
            sd_spi_wait_for_data(SD_TOKEN_START_DATA_SINGLE_BLOCK_READ);
        if(success) sd_spi_read_block(data);
        sd_spi_deselect_card_and_purge();
        if(!success) return false;

        data += SD_BLOCK_SIZE;
        address++;
    }

    return true;
}

static FURI_ALWAYS_INLINE bool
    sd_spi_cmd_write_blocks(const uint8_t* data, uint32_t address, uint32_t blocks) {
    const uint32_t shift = sd_high_capacity ? 0 : 9; // Older cards count in bytes

    while(blocks--) {
        // CMD24 (WRITE_SINGLE_BLOCK): R1 response (0x00: no errors)
        bool success = sd_spi_send_cmd(SD_CMD24_WRITE_SINGLE_BLOCK, address << shift, 0xFF, 0) ==
                       SdSpi_R1_NO_ERROR;

        if(success) {
            // Send dummy byte for NWR timing : one byte between CMD_WRITE and TOKEN
            // TODO FL-3509: check bytes count
            sd_spi_write_byte(SD_DUMMY_BYTE);
            sd_spi_write_byte(SD_DUMMY_BYTE);

            // Send the data start token
            sd_spi_write_byte(SD_TOKEN_START_DATA_SINGLE_BLOCK_WRITE);
            sd_spi_write_bytes_dma((uint8_t*)data, SD_BLOCK_SIZE);
            sd_spi_purge_crc();

            // Read data response
            success = (sd_spi_read_byte() & SD_DATA_RESPONSE_MASK) == SD_DATA_RESPONSE_OK;
            // read busy response byte
            sd_spi_read_byte();

            if(success) {
                // TODO FL-3508: check timings
                sd_spi_deselect_card();
                sd_spi_select_card();

                success = sd_spi_wait_for_data(0xFF);
            }
        }

        sd_spi_deselect_card_and_purge();
        if(!success) return false;

        data += SD_BLOCK_SIZE;
        address++;
    }

    return true;
}

static FuriStatus sd_spi_get_card_state(void) {
    // Send CMD13 (SEND_STATUS) to get SD status: R1 and R2 are 0 without errors
    if(sd_spi_short_cmd(SD_CMD13_SEND_STATUS, 0, 0xFF, 1) == 0) {
        sd_last_ok = furi_get_tick();
        return FuriStatusOk;
    }

    sd_last_ok = 0;
    return FuriStatusError;
}

static FuriStatus sd_device_access(uint32_t* buff, uint32_t sector, uint32_t count, bool write) {
    FuriStatus status = FuriStatusError;

    furi_hal_spi_acquire(&furi_hal_spi_bus_handle_sd_fast);
    furi_hal_sd_spi_handle = &furi_hal_spi_bus_handle_sd_fast;

    if(write ? sd_spi_cmd_write_blocks((const uint8_t*)buff, sector, count) :
               sd_spi_cmd_read_blocks((uint8_t*)buff, sector, count)) {
        FuriHalCortexTimer timer = furi_hal_cortex_timer_get(SD_TIMEOUT_MS * 1000);

        /* wait until the operation is finished */
        do {
            status = sd_spi_get_card_state();

            if(furi_hal_cortex_timer_is_expired(timer)) {
                if(write) sector_cache_init();

                status = FuriStatusErrorTimeout;
                break;
            }
        } while(status != FuriStatusOk);
    }

    // The cache always has the same data as the card, for others from the moment the bus is free
    const bool success = status == FuriStatusOk;
    if(!write) {
        // First the block itself, as long as it can't replace those that were read ahead. They are
        // only good if the card still answers after them.
        if(success && count == 1) sector_cache_put(sector, (const uint8_t*)buff);
        sector_cache_publish(sector + count + sd_ahead, success ? sd_ahead : 0);
    } else if(success) {
        // FatFs often reads the sectors of tables and folders again after writing them
        sector_cache_update_range(sector, count, (const uint8_t*)buff);
    } else {
        sector_cache_invalidate_range(sector, sector + count - 1);
    }

    furi_hal_sd_spi_handle = NULL;
    furi_hal_spi_release(&furi_hal_spi_bus_handle_sd_fast);

    return status;
}

void furi_hal_sd_presence_init(void) {
    // low speed input with pullup
    furi_hal_gpio_init(&gpio_sdcard_cd, GpioModeInput, GpioPullUp, GpioSpeedLow);
}

static void furi_hal_sd_present_pin_set_low(void) {
    // low speed input with pullup
    furi_hal_gpio_init_simple(&gpio_sdcard_cd, GpioModeOutputOpenDrain);
    furi_hal_gpio_write(&gpio_sdcard_cd, 0);
}

bool furi_hal_sd_is_present(void) {
    bool result = !furi_hal_gpio_read(&gpio_sdcard_cd);
    return result;
}

uint8_t furi_hal_sd_max_mount_retry_count(void) {
    return 10;
}

FuriStatus furi_hal_sd_init(bool power_reset) {
    sd_last_ok = 0;
    sd_run = 0; // Try again without read-ahead after an error

    // Slow speed init
    furi_hal_spi_acquire(&furi_hal_spi_bus_handle_sd_slow);
    furi_hal_sd_spi_handle = &furi_hal_spi_bus_handle_sd_slow;

    // We reset card in spi_lock context, so it is safe to disturb spi bus
    if(power_reset) {
        sd_spi_debug("Power reset");
        sd_single_block_only = false; // Could be another card
        sd_ahead_failed = false;

        // disable power and set low on all bus pins
        furi_hal_power_disable_external_3_3v();
        sd_spi_bus_to_ground();
        furi_hal_sd_present_pin_set_low();
        furi_delay_ms(250);

        // reinit bus and enable power
        sd_spi_bus_rise_up();
        furi_hal_sd_presence_init();
        furi_hal_power_enable_external_3_3v();
        furi_delay_ms(100);
    }

    FuriStatus status = FuriStatusError;

    // Send 80 dummy clocks with CS high
    sd_spi_deselect_card();
    for(uint8_t i = 0; i < 80; i++) {
        sd_spi_write_byte(SD_DUMMY_BYTE);
    }

    for(uint8_t i = 0; i < 128; i++) {
        status = sd_spi_init_spi_mode();
        if(status == FuriStatusOk) {
            // SD initialized and init to SPI mode properly
            sd_spi_debug("SD init OK after %d retries", i);
            break;
        }
    }

    // Init sector cache
    sector_cache_init();

    furi_hal_sd_spi_handle = NULL;
    furi_hal_spi_release(&furi_hal_spi_bus_handle_sd_slow);

    return status;
}

FuriStatus furi_hal_sd_get_card_state(void) {
    // FatFs asks before each access, there is no need to ask the card again right after an answer
    if(sd_last_ok && furi_get_tick() - sd_last_ok < SD_STATUS_VALID_MS &&
       furi_hal_sd_is_present()) {
        return FuriStatusOk;
    }

    furi_hal_spi_acquire(&furi_hal_spi_bus_handle_sd_fast);
    furi_hal_sd_spi_handle = &furi_hal_spi_bus_handle_sd_fast;

    FuriStatus status = sd_spi_get_card_state();

    furi_hal_sd_spi_handle = NULL;
    furi_hal_spi_release(&furi_hal_spi_bus_handle_sd_fast);

    return status;
}

static FuriStatus
    sd_access_with_retries(uint32_t* buff, uint32_t sector, uint32_t count, bool write) {
    FuriStatus status = sd_device_access(buff, sector, count, write);
    uint8_t counter = furi_hal_sd_max_mount_retry_count();

    while(status != FuriStatusOk && counter > 0 && furi_hal_sd_is_present()) {
        // power reset sd card every second time
        status = furi_hal_sd_init((counter % 2) == 0);

        if(status == FuriStatusOk) {
            status = sd_device_access(buff, sector, count, write);
        }
        counter--;
    }

    return status;
}

FuriStatus furi_hal_sd_read_blocks(uint32_t* buff, uint32_t sector, uint32_t count) {
    furi_check(buff);

    if(sector != sd_next_sector || count > SD_AHEAD_MAX || !sd_high_capacity || sd_ahead_failed) {
        sd_run = 0;
    } else if(sd_run < SD_AHEAD_RUN) {
        sd_run++;
    }
    const uint32_t end = sector + count;
    sd_next_sector = end;

    while(count && sector_cache_get(end - count, buff)) {
        buff += SD_BLOCK_SIZE / sizeof(uint32_t);
        if(--count == 0) return FuriStatusOk;
    }

    return sd_access_with_retries(buff, end - count, count, false);
}

FuriStatus furi_hal_sd_write_blocks(const uint32_t* buff, uint32_t sector, uint32_t count) {
    furi_check(buff);

    return sd_access_with_retries((uint32_t*)buff, sector, count, true);
}

FuriStatus furi_hal_sd_info(FuriHalSdInfo* info) {
    furi_check(info);

    FuriStatus status = FuriStatusError;
    uint8_t csd[SD_REGISTER_SIZE];
    uint8_t cid[SD_REGISTER_SIZE];

    furi_hal_spi_acquire(&furi_hal_spi_bus_handle_sd_fast);
    furi_hal_sd_spi_handle = &furi_hal_spi_bus_handle_sd_fast;

    if(sd_spi_read_register(SD_CMD9_SEND_CSD, csd) &&
       sd_spi_read_register(SD_CMD10_SEND_CID, cid)) {
        info->logical_block_size = SD_BLOCK_SIZE;
        if(sd_high_capacity) {
            // CSD version 2: C_SIZE has 22 bits and counts 512 KB
            const uint32_t size = ((csd[7] & 0x3F) << 16) | (csd[8] << 8) | csd[9];
            info->block_size = SD_BLOCK_SIZE;
            info->capacity = (uint64_t)(size + 1) << 19;
        } else {
            // CSD version 1: (C_SIZE + 1) << (C_SIZE_MULT + 2) blocks of 1 << READ_BL_LEN bytes
            const uint32_t size = ((csd[6] & 0x03) << 10) | (csd[7] << 2) | (csd[8] >> 6);
            const uint32_t size_mul = ((csd[9] & 0x03) << 1) | (csd[10] >> 7);
            const uint32_t block_len = csd[5] & 0x0F;
            info->block_size = 1UL << block_len;
            info->capacity = (uint64_t)(size + 1) << (size_mul + 2 + block_len);
        }
        info->logical_block_count = info->capacity / SD_BLOCK_SIZE;

        info->manufacturer_id = cid[0];

        memcpy(info->oem_id, &cid[1], sizeof(info->oem_id) - 1);
        info->oem_id[sizeof(info->oem_id) - 1] = '\0';

        memcpy(info->product_name, &cid[3], sizeof(info->product_name) - 1);
        info->product_name[sizeof(info->product_name) - 1] = '\0';

        info->product_revision_major = cid[8] >> 4;
        info->product_revision_minor = cid[8] & 0x0F;
        info->product_serial_number = (cid[9] << 24) | (cid[10] << 16) | (cid[11] << 8) | cid[12];
        info->manufacturing_year = 2000 + (((cid[13] & 0x0F) << 4) | (cid[14] >> 4));
        info->manufacturing_month = cid[14] & 0x0F;

        status = FuriStatusOk;
    }

    furi_hal_sd_spi_handle = NULL;
    furi_hal_spi_release(&furi_hal_spi_bus_handle_sd_fast);

    return status;
}
