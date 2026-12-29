#include <furi.h>
#include <furi_hal_spi.h>
#include <furi_hal_resources.h>
#include <furi_hal_power.h>
#include <furi_hal_interrupt.h>

#include <stm32wbxx_ll_dma.h>
#include <stm32wbxx_ll_spi.h>
#include <stm32wbxx_ll_utils.h>
#include <stm32wbxx_ll_cortex.h>

#define TAG "FuriHalSpi"

#define SPI_DMA            DMA2
#define SPI_DMA_RX_CHANNEL LL_DMA_CHANNEL_6
#define SPI_DMA_TX_CHANNEL LL_DMA_CHANNEL_7
#define SPI_DMA_RX_IRQ     FuriHalInterruptIdDma2Ch6
#define SPI_DMA_TX_IRQ     FuriHalInterruptIdDma2Ch7
#define SPI_DMA_RX_DEF     SPI_DMA, SPI_DMA_RX_CHANNEL
#define SPI_DMA_TX_DEF     SPI_DMA, SPI_DMA_TX_CHANNEL
#define SPI_DMA_RX         DMA2_Channel6
#define SPI_DMA_TX         DMA2_Channel7
#define SPI_DMA_RX_MUX     DMAMUX1_Channel12
#define SPI_DMA_TX_MUX     DMAMUX1_Channel13

static_assert(LL_DMAMUX_REQ_SPI1_TX == LL_DMAMUX_REQ_SPI1_RX + 1);
static_assert(LL_DMAMUX_REQ_SPI2_TX == LL_DMAMUX_REQ_SPI2_RX + 1);

// For simplicity, I assume that only one SPI DMA transaction can occur at a time.
static FuriSemaphore* spi_dma_lock = NULL;
// Released by the interrupt at the end of a transfer, empty at all other times
static FuriSemaphore* spi_dma_completed = NULL;

void furi_hal_spi_dma_init(void) {
    spi_dma_lock = furi_semaphore_alloc(1, 1);
    spi_dma_completed = furi_semaphore_alloc(1, 0);
}

void furi_hal_spi_bus_init(FuriHalSpiBus* bus) {
    furi_check(bus);
    bus->callback(bus, FuriHalSpiBusEventInit);
}

void furi_hal_spi_bus_deinit(FuriHalSpiBus* bus) {
    furi_check(bus);
    bus->callback(bus, FuriHalSpiBusEventDeinit);
}

void furi_hal_spi_bus_handle_init(const FuriHalSpiBusHandle* handle) {
    furi_check(handle);
    handle->callback(handle, FuriHalSpiBusHandleEventInit);
}

void furi_hal_spi_bus_handle_deinit(const FuriHalSpiBusHandle* handle) {
    furi_check(handle);
    handle->callback(handle, FuriHalSpiBusHandleEventDeinit);
}

void furi_hal_spi_acquire(const FuriHalSpiBusHandle* handle) {
    furi_check(handle);

    furi_hal_power_insomnia_enter();

    handle->bus->callback(handle->bus, FuriHalSpiBusEventLock);
    handle->bus->callback(handle->bus, FuriHalSpiBusEventActivate);

    furi_check(handle->bus->current_handle == NULL);

    handle->bus->current_handle = handle;
    handle->callback(handle, FuriHalSpiBusHandleEventActivate);
}

void furi_hal_spi_release(const FuriHalSpiBusHandle* handle) {
    furi_check(handle);
    furi_check(handle->bus->current_handle == handle);

    // Handle event and unset handle
    handle->callback(handle, FuriHalSpiBusHandleEventDeactivate);
    handle->bus->current_handle = NULL;

    // Bus events
    handle->bus->callback(handle->bus, FuriHalSpiBusEventDeactivate);
    handle->bus->callback(handle->bus, FuriHalSpiBusEventUnlock);

    furi_hal_power_insomnia_exit();
}

static void furi_hal_spi_bus_end_txrx(const FuriHalSpiBusHandle* handle, uint32_t timeout) {
    UNUSED(timeout); // FIXME
    while(LL_SPI_GetTxFIFOLevel(handle->bus->spi) != LL_SPI_TX_FIFO_EMPTY)
        ;
    while(LL_SPI_IsActiveFlag_BSY(handle->bus->spi))
        ;
    while(LL_SPI_GetRxFIFOLevel(handle->bus->spi) != LL_SPI_RX_FIFO_EMPTY) {
        LL_SPI_ReceiveData8(handle->bus->spi);
    }
}

bool furi_hal_spi_bus_rx(
    const FuriHalSpiBusHandle* handle,
    uint8_t* buffer,
    size_t size,
    uint32_t timeout) {
    furi_check(handle);
    furi_check(handle->bus->current_handle == handle);
    furi_check(buffer);
    furi_check(size > 0);

    return furi_hal_spi_bus_trx(handle, buffer, buffer, size, timeout);
}

bool furi_hal_spi_bus_tx(
    const FuriHalSpiBusHandle* handle,
    const uint8_t* buffer,
    size_t size,
    uint32_t timeout) {
    furi_check(handle);
    furi_check(handle->bus->current_handle == handle);
    furi_check(buffer);
    furi_check(size > 0);

    bool ret = true;

    while(size > 0) {
        if(LL_SPI_IsActiveFlag_TXE(handle->bus->spi)) {
            LL_SPI_TransmitData8(handle->bus->spi, *buffer);
            buffer++;
            size--;
        }
    }

    furi_hal_spi_bus_end_txrx(handle, timeout);
    LL_SPI_ClearFlag_OVR(handle->bus->spi);

    return ret;
}

bool furi_hal_spi_bus_trx(
    const FuriHalSpiBusHandle* handle,
    const uint8_t* tx_buffer,
    uint8_t* rx_buffer,
    size_t size,
    uint32_t timeout) {
    furi_check(handle);
    furi_check(handle->bus->current_handle == handle);
    furi_check(size > 0);

    SPI_TypeDef* spi = handle->bus->spi;
    size_t tx_size = size;
    bool tx_allowed = true;

    while(size > 0) {
        if(tx_size > 0 && LL_SPI_IsActiveFlag_TXE(spi) && tx_allowed) {
            if(tx_buffer) {
                LL_SPI_TransmitData8(spi, *tx_buffer);
                tx_buffer++;
            } else {
                LL_SPI_TransmitData8(spi, 0xFF);
            }
            tx_size--;
            tx_allowed = false;
        }

        if(LL_SPI_IsActiveFlag_RXNE(spi)) {
            if(rx_buffer) {
                *rx_buffer = LL_SPI_ReceiveData8(spi);
                rx_buffer++;
            } else {
                LL_SPI_ReceiveData8(spi);
            }
            size--;
            tx_allowed = true;
        }
    }

    furi_hal_spi_bus_end_txrx(handle, timeout);

    return true;
}

static void spi_dma_isr(void* context) {
    UNUSED(context);
#if SPI_DMA_RX_CHANNEL == LL_DMA_CHANNEL_6
    if(LL_DMA_IsActiveFlag_TC6(SPI_DMA) && LL_DMA_IsEnabledIT_TC(SPI_DMA_RX_DEF)) {
        LL_DMA_ClearFlag_TC6(SPI_DMA);
        furi_check(furi_semaphore_release(spi_dma_completed) == FuriStatusOk);
    }
#else
#error Update this code. Would you kindly?
#endif

#if SPI_DMA_TX_CHANNEL == LL_DMA_CHANNEL_7
    if(LL_DMA_IsActiveFlag_TC7(SPI_DMA) && LL_DMA_IsEnabledIT_TC(SPI_DMA_TX_DEF)) {
        LL_DMA_ClearFlag_TC7(SPI_DMA);
        furi_check(furi_semaphore_release(spi_dma_completed) == FuriStatusOk);
    }
#else
#error Update this code. Would you kindly?
#endif
}

// Same registers in the same order as LL_DMA_Init, the length and the request come after this
static __attribute__((noinline)) void spi_dma_channel_init(
    DMA_Channel_TypeDef* channel,
    uint32_t direction_and_increment,
    const void* memory,
    SPI_TypeDef* spi) {
    MODIFY_REG(
        channel->CCR,
        DMA_CCR_DIR | DMA_CCR_MEM2MEM | DMA_CCR_CIRC | DMA_CCR_PINC | DMA_CCR_MINC |
            DMA_CCR_PSIZE | DMA_CCR_MSIZE | DMA_CCR_PL,
        direction_and_increment | LL_DMA_MODE_NORMAL | LL_DMA_PERIPH_NOINCREMENT |
            LL_DMA_PDATAALIGN_BYTE | LL_DMA_MDATAALIGN_BYTE | LL_DMA_PRIORITY_MEDIUM);
    WRITE_REG(channel->CMAR, (uint32_t)memory);
    WRITE_REG(channel->CPAR, (uint32_t)&spi->DR);
}

// Same registers in the same order as LL_DMA_DeInit, without clearing the flags
static __attribute__((noinline)) void
    spi_dma_channel_deinit(DMA_Channel_TypeDef* channel, DMAMUX_Channel_TypeDef* mux) {
    WRITE_REG(channel->CCR, 0U);
    WRITE_REG(channel->CNDTR, 0U);
    WRITE_REG(channel->CPAR, 0U);
    WRITE_REG(channel->CMAR, 0U);
    MODIFY_REG(mux->CCR, DMAMUX_CxCR_DMAREQ_ID, LL_DMAMUX_REQ_MEM2MEM);
}

// Waits for the interrupt at the end of the transfer, other threads can run during that time
static bool spi_dma_wait(uint32_t timeout_ms) {
    if(furi_semaphore_acquire(spi_dma_completed, timeout_ms) != FuriStatusOk) {
        FURI_LOG_E(TAG, "DMA timeout\r\n");
        return false;
    }
    return true;
}

bool furi_hal_spi_bus_trx_dma(
    const FuriHalSpiBusHandle* handle,
    uint8_t* tx_buffer,
    uint8_t* rx_buffer,
    size_t size,
    uint32_t timeout_ms) {
    furi_check(handle);
    furi_check(handle->bus->current_handle == handle);
    furi_check(size > 0);

    // If scheduler is not running, use blocking mode
    if(!furi_kernel_is_running()) {
        return furi_hal_spi_bus_trx(handle, tx_buffer, rx_buffer, size, timeout_ms);
    }

    // Lock DMA
    furi_check(furi_semaphore_acquire(spi_dma_lock, FuriWaitForever) == FuriStatusOk);

    const uint32_t dma_dummy_u32 = 0xFFFFFFFF;

    SPI_TypeDef* spi = handle->bus->spi;
    uint32_t dma_rx_req;

    if(spi == SPI1) {
        dma_rx_req = LL_DMAMUX_REQ_SPI1_RX; // TX is the next number
    } else if(spi == SPI2) {
        dma_rx_req = LL_DMAMUX_REQ_SPI2_RX;
    } else {
        furi_crash();
    }

    // The RX channel is only used if there is a buffer for it. It is the last one to finish then,
    // so its interrupt ends the transfer. Otherwise the interrupt of the TX channel does.
    const bool use_rx = rx_buffer != NULL;
    uint32_t tx_mem_increase_mode = LL_DMA_MEMORY_INCREMENT;
    if(use_rx && tx_buffer == NULL) {
        // RX mode, use dummy data instead of TX buffer
        tx_buffer = (uint8_t*)&dma_dummy_u32;
        tx_mem_increase_mode = LL_DMA_MEMORY_NOINCREMENT;
    }

    spi_dma_channel_init(
        SPI_DMA_TX, LL_DMA_DIRECTION_MEMORY_TO_PERIPH | tx_mem_increase_mode, tx_buffer, spi);
    MODIFY_REG(SPI_DMA_TX->CNDTR, DMA_CNDTR_NDT, size);
    MODIFY_REG(SPI_DMA_TX_MUX->CCR, DMAMUX_CxCR_DMAREQ_ID, dma_rx_req + 1);

    DMA_Channel_TypeDef* last_channel;
    FuriHalInterruptId last_irq;
    if(use_rx) {
        spi_dma_channel_init(
            SPI_DMA_RX,
            LL_DMA_DIRECTION_PERIPH_TO_MEMORY | LL_DMA_MEMORY_INCREMENT,
            rx_buffer,
            spi);
        MODIFY_REG(SPI_DMA_RX->CNDTR, DMA_CNDTR_NDT, size);
        MODIFY_REG(SPI_DMA_RX_MUX->CCR, DMAMUX_CxCR_DMAREQ_ID, dma_rx_req);
        last_channel = SPI_DMA_RX;
        last_irq = SPI_DMA_RX_IRQ;
#if SPI_DMA_RX_CHANNEL == LL_DMA_CHANNEL_6
        LL_DMA_ClearFlag_TC6(SPI_DMA);
#else
#error Update this code. Would you kindly?
#endif
    } else {
        last_channel = SPI_DMA_TX;
        last_irq = SPI_DMA_TX_IRQ;
#if SPI_DMA_TX_CHANNEL == LL_DMA_CHANNEL_7
        LL_DMA_ClearFlag_TC7(SPI_DMA);
#else
#error Update this code. Would you kindly?
#endif
    }

    furi_hal_interrupt_set_isr(last_irq, spi_dma_isr, NULL);

    const bool dma_tx_was_enabled = LL_SPI_IsEnabledDMAReq_TX(spi);
    // Without RX its request is left alone
    const bool dma_rx_was_enabled = !use_rx || LL_SPI_IsEnabledDMAReq_RX(spi);

    if(!dma_tx_was_enabled) {
        LL_SPI_EnableDMAReq_TX(spi);
    }
    if(!dma_rx_was_enabled) {
        LL_SPI_EnableDMAReq_RX(spi);
    }

    SET_BIT(last_channel->CCR, DMA_CCR_TCIE);
    if(use_rx) {
        SET_BIT(SPI_DMA_RX->CCR, DMA_CCR_EN);
    }
    SET_BIT(SPI_DMA_TX->CCR, DMA_CCR_EN);

    const bool ret = spi_dma_wait(timeout_ms);

    CLEAR_BIT(last_channel->CCR, DMA_CCR_TCIE);
    CLEAR_BIT(SPI_DMA_TX->CCR, DMA_CCR_EN);
    if(use_rx) {
        CLEAR_BIT(SPI_DMA_RX->CCR, DMA_CCR_EN);
    }

    if(!dma_tx_was_enabled) {
        LL_SPI_DisableDMAReq_TX(spi);
    }
    if(!dma_rx_was_enabled) {
        LL_SPI_DisableDMAReq_RX(spi);
    }

    furi_hal_interrupt_set_isr(last_irq, NULL, NULL);

    spi_dma_channel_deinit(SPI_DMA_TX, SPI_DMA_TX_MUX);
    LL_DMA_ClearFlag_GI7(SPI_DMA);
    if(use_rx) {
        spi_dma_channel_deinit(SPI_DMA_RX, SPI_DMA_RX_MUX);
        LL_DMA_ClearFlag_GI6(SPI_DMA);
    }

    if(!ret) {
        // The interrupt is off now, but it could have come just after the timeout
        furi_semaphore_acquire(spi_dma_completed, 0);
    }

    furi_hal_spi_bus_end_txrx(handle, timeout_ms);

    furi_check(furi_semaphore_release(spi_dma_lock) == FuriStatusOk);

    return ret;
}
