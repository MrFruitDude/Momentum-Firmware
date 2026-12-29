#include <furi.h>
#include <furi_hal_gpio.h>
#include <furi_hal_version.h>
#include <furi_hal_resources.h>
#include <stm32wbxx_ll_comp.h>
#include <stm32wbxx_ll_pwr.h>

FURI_NORETURN static void furi_hal_gpio_invalid_argument_crash(void) {
    furi_crash("Invalid argument");
}

// The settings of a pin are looked up by these numbers instead of comparing it with every pin
static_assert(LL_SYSCFG_EXTI_PORTE == 4 && LL_SYSCFG_EXTI_PORTH == 7);
static_assert((GPIOE_BASE - GPIOA_BASE) == 4 * (GPIOB_BASE - GPIOA_BASE));
static_assert((GPIOH_BASE - GPIOA_BASE) == 7 * (GPIOB_BASE - GPIOA_BASE));
static_assert(offsetof(PWR_TypeDef, PUCRH) - offsetof(PWR_TypeDef, PUCRA) == 7 * 8);
static_assert(LL_GPIO_PIN_15 == 1 << 15 && LL_EXTI_LINE_15 == 1 << 15);
static_assert(LL_PWR_GPIO_BIT_0 == 1 << 0 && LL_PWR_GPIO_BIT_15 == 1 << 15);

/** Number of a port, A is 0 and H is 7. There is no port F and G. */
static inline uint32_t furi_hal_gpio_get_port_num(const GPIO_TypeDef* port) {
    const uint32_t offset = (uint32_t)port - GPIOA_BASE;
    const uint32_t port_num = offset / (GPIOB_BASE - GPIOA_BASE);
    if(offset % (GPIOB_BASE - GPIOA_BASE) || port_num > 7 || port_num == 5 || port_num == 6) {
        furi_hal_gpio_invalid_argument_crash();
    }
    return port_num;
}

/** Bit of a pin, which is also its bit in the EXTI and PWR registers. Only one pin is allowed. */
static inline uint32_t furi_hal_gpio_get_pin_bit(uint32_t pin) {
    if(pin == 0 || (pin & (pin - 1))) {
        furi_hal_gpio_invalid_argument_crash();
    }
    return pin;
}

#define GET_EXTI_LINE(pin) furi_hal_gpio_get_pin_bit(pin)

static volatile GpioInterrupt gpio_interrupt[GPIO_NUMBER];

static uint8_t furi_hal_gpio_get_pin_num(const GpioPin* gpio) {
    uint8_t pin_num = 0;
    for(pin_num = 0; pin_num < GPIO_NUMBER; pin_num++) {
        if(gpio->pin & (1 << pin_num)) break;
    }
    return pin_num;
}

void furi_hal_gpio_init_simple(const GpioPin* gpio, const GpioMode mode) {
    furi_hal_gpio_init(gpio, mode, GpioPullNo, GpioSpeedLow);
}

void furi_hal_gpio_init(
    const GpioPin* gpio,
    const GpioMode mode,
    const GpioPull pull,
    const GpioSpeed speed) {
    // we cannot set alternate mode in this function
    furi_check(mode != GpioModeAltFunctionPushPull);
    furi_check(mode != GpioModeAltFunctionOpenDrain);

    furi_hal_gpio_init_ex(gpio, mode, pull, speed, GpioAltFnUnused);
}

void furi_hal_gpio_init_ex(
    const GpioPin* gpio,
    const GpioMode mode,
    const GpioPull pull,
    const GpioSpeed speed,
    const GpioAltFn alt_fn) {
    GPIO_TypeDef* port = gpio->port;
    const uint32_t port_num = furi_hal_gpio_get_port_num(port);
    const uint32_t pin_bit = furi_hal_gpio_get_pin_bit(gpio->pin);
    const uint32_t pin_num = __builtin_ctz(pin_bit);

    // Configure gpio with interrupts disabled
    FURI_CRITICAL_ENTER();

    // Place of the pin in registers with 2 bits for each pin
    const uint32_t shift_2 = pin_num * 2;
    // Place of the pin in the interrupt source registers
    __IO uint32_t* exti_source = &SYSCFG->EXTICR[pin_num / 4];
    const uint32_t exti_shift = (pin_num % 4) * 4;

    // Set gpio speed, the values are the same as in the register
    if(speed <= GpioSpeedVeryHigh) {
        MODIFY_REG(port->OSPEEDR, 3UL << shift_2, (uint32_t)speed << shift_2);
    }

    // Set gpio pull mode, the values are the same as in the register
    if(pull > GpioPullDown) {
        furi_crash("Incorrect GpioPull");
    }
    MODIFY_REG(port->PUPDR, 3UL << shift_2, (uint32_t)pull << shift_2);
    const uint32_t pwr_port = LL_PWR_GPIO_A + port_num * 8;
    if(pull == GpioPullUp) {
        LL_PWR_DisableGPIOPullDown(pwr_port, pin_bit);
        LL_PWR_EnableGPIOPullUp(pwr_port, pin_bit);
    } else {
        LL_PWR_DisableGPIOPullUp(pwr_port, pin_bit);
        if(pull == GpioPullDown) {
            LL_PWR_EnableGPIOPullDown(pwr_port, pin_bit);
        } else {
            LL_PWR_DisableGPIOPullDown(pwr_port, pin_bit);
        }
    }

    // Set gpio mode
    if(mode >= GpioModeInterruptRise) {
        // Set pin in interrupt mode
        MODIFY_REG(port->MODER, 3UL << shift_2, LL_GPIO_MODE_INPUT << shift_2);
        MODIFY_REG(*exti_source, 0xFUL << exti_shift, port_num << exti_shift);
        if(mode == GpioModeInterruptRise || mode == GpioModeInterruptRiseFall) {
            LL_EXTI_EnableRisingTrig_0_31(pin_bit);
        }
        if(mode == GpioModeInterruptFall || mode == GpioModeInterruptRiseFall) {
            LL_EXTI_EnableFallingTrig_0_31(pin_bit);
        }
        if(mode == GpioModeEventRise || mode == GpioModeEventRiseFall) {
            LL_EXTI_EnableEvent_0_31(pin_bit);
            LL_EXTI_EnableRisingTrig_0_31(pin_bit);
        }
        if(mode == GpioModeEventFall || mode == GpioModeEventRiseFall) {
            LL_EXTI_EnableEvent_0_31(pin_bit);
            LL_EXTI_EnableFallingTrig_0_31(pin_bit);
        }
    } else {
        // Disable interrupts if set
        if(((*exti_source >> exti_shift) & 0xF) == port_num && LL_EXTI_IsEnabledIT_0_31(pin_bit)) {
            LL_EXTI_DisableIT_0_31(pin_bit);
            LL_EXTI_ClearFlag_0_31(pin_bit);
            LL_EXTI_DisableRisingTrig_0_31(pin_bit);
            LL_EXTI_DisableFallingTrig_0_31(pin_bit);
        }

        // Prepare alternative part if any
        if(mode == GpioModeAltFunctionPushPull || mode == GpioModeAltFunctionOpenDrain) {
            // set alternate function
            const uint32_t shift_4 = (pin_num % 8) * 4;
            MODIFY_REG(port->AFR[pin_num / 8], 0xFUL << shift_4, (uint32_t)alt_fn << shift_4);
        }

        // Set not interrupt pin modes
        uint32_t pin_mode;
        switch(mode) {
        case GpioModeInput:
            pin_mode = LL_GPIO_MODE_INPUT;
            break;
        case GpioModeOutputPushPull:
            LL_GPIO_SetPinOutputType(port, pin_bit, LL_GPIO_OUTPUT_PUSHPULL);
            pin_mode = LL_GPIO_MODE_OUTPUT;
            break;
        case GpioModeAltFunctionPushPull:
            LL_GPIO_SetPinOutputType(port, pin_bit, LL_GPIO_OUTPUT_PUSHPULL);
            pin_mode = LL_GPIO_MODE_ALTERNATE;
            break;
        case GpioModeOutputOpenDrain:
            LL_GPIO_SetPinOutputType(port, pin_bit, LL_GPIO_OUTPUT_OPENDRAIN);
            pin_mode = LL_GPIO_MODE_OUTPUT;
            break;
        case GpioModeAltFunctionOpenDrain:
            LL_GPIO_SetPinOutputType(port, pin_bit, LL_GPIO_OUTPUT_OPENDRAIN);
            pin_mode = LL_GPIO_MODE_ALTERNATE;
            break;
        case GpioModeAnalog:
            pin_mode = LL_GPIO_MODE_ANALOG;
            break;
        default:
            furi_crash("Incorrect GpioMode");
        }
        MODIFY_REG(port->MODER, 3UL << shift_2, pin_mode << shift_2);
    }
    FURI_CRITICAL_EXIT();
}

void furi_hal_gpio_add_int_callback(const GpioPin* gpio, GpioExtiCallback cb, void* ctx) {
    furi_check(gpio);
    furi_check(cb);

    FURI_CRITICAL_ENTER();

    uint8_t pin_num = furi_hal_gpio_get_pin_num(gpio);
    furi_check(gpio_interrupt[pin_num].callback == NULL);
    gpio_interrupt[pin_num].callback = cb;
    gpio_interrupt[pin_num].context = ctx;

    const uint32_t exti_line = GET_EXTI_LINE(gpio->pin);
    LL_EXTI_EnableIT_0_31(exti_line);

    FURI_CRITICAL_EXIT();
}

void furi_hal_gpio_enable_int_callback(const GpioPin* gpio) {
    furi_check(gpio);

    FURI_CRITICAL_ENTER();

    const uint32_t exti_line = GET_EXTI_LINE(gpio->pin);
    LL_EXTI_EnableIT_0_31(exti_line);

    FURI_CRITICAL_EXIT();
}

void furi_hal_gpio_disable_int_callback(const GpioPin* gpio) {
    furi_check(gpio);

    FURI_CRITICAL_ENTER();

    const uint32_t exti_line = GET_EXTI_LINE(gpio->pin);
    LL_EXTI_DisableIT_0_31(exti_line);
    LL_EXTI_ClearFlag_0_31(exti_line);

    FURI_CRITICAL_EXIT();
}

void furi_hal_gpio_remove_int_callback(const GpioPin* gpio) {
    furi_check(gpio);

    FURI_CRITICAL_ENTER();

    const uint32_t exti_line = GET_EXTI_LINE(gpio->pin);
    LL_EXTI_DisableIT_0_31(exti_line);
    LL_EXTI_ClearFlag_0_31(exti_line);

    uint8_t pin_num = furi_hal_gpio_get_pin_num(gpio);
    gpio_interrupt[pin_num].callback = NULL;
    gpio_interrupt[pin_num].context = NULL;

    FURI_CRITICAL_EXIT();
}

FURI_ALWAYS_INLINE static void furi_hal_gpio_int_call(uint16_t pin_num) {
    if(gpio_interrupt[pin_num].callback) {
        gpio_interrupt[pin_num].callback(gpio_interrupt[pin_num].context);
    }
}

/* Interrupt handlers */
void EXTI0_IRQHandler(void) {
    if(LL_EXTI_IsActiveFlag_0_31(LL_EXTI_LINE_0)) {
        LL_EXTI_ClearFlag_0_31(LL_EXTI_LINE_0);
        furi_hal_gpio_int_call(0);
    }
}

void EXTI1_IRQHandler(void) {
    if(LL_EXTI_IsActiveFlag_0_31(LL_EXTI_LINE_1)) {
        LL_EXTI_ClearFlag_0_31(LL_EXTI_LINE_1);
        furi_hal_gpio_int_call(1);
    }
}

void EXTI2_IRQHandler(void) {
    if(LL_EXTI_IsActiveFlag_0_31(LL_EXTI_LINE_2)) {
        LL_EXTI_ClearFlag_0_31(LL_EXTI_LINE_2);
        furi_hal_gpio_int_call(2);
    }
}

void EXTI3_IRQHandler(void) {
    if(LL_EXTI_IsActiveFlag_0_31(LL_EXTI_LINE_3)) {
        LL_EXTI_ClearFlag_0_31(LL_EXTI_LINE_3);
        furi_hal_gpio_int_call(3);
    }
}

void EXTI4_IRQHandler(void) {
    if(LL_EXTI_IsActiveFlag_0_31(LL_EXTI_LINE_4)) {
        LL_EXTI_ClearFlag_0_31(LL_EXTI_LINE_4);
        furi_hal_gpio_int_call(4);
    }
}

void EXTI9_5_IRQHandler(void) {
    if(LL_EXTI_IsActiveFlag_0_31(LL_EXTI_LINE_5)) {
        LL_EXTI_ClearFlag_0_31(LL_EXTI_LINE_5);
        furi_hal_gpio_int_call(5);
    }
    if(LL_EXTI_IsActiveFlag_0_31(LL_EXTI_LINE_6)) {
        LL_EXTI_ClearFlag_0_31(LL_EXTI_LINE_6);
        furi_hal_gpio_int_call(6);
    }
    if(LL_EXTI_IsActiveFlag_0_31(LL_EXTI_LINE_7)) {
        LL_EXTI_ClearFlag_0_31(LL_EXTI_LINE_7);
        furi_hal_gpio_int_call(7);
    }
    if(LL_EXTI_IsActiveFlag_0_31(LL_EXTI_LINE_8)) {
        LL_EXTI_ClearFlag_0_31(LL_EXTI_LINE_8);
        furi_hal_gpio_int_call(8);
    }
    if(LL_EXTI_IsActiveFlag_0_31(LL_EXTI_LINE_9)) {
        LL_EXTI_ClearFlag_0_31(LL_EXTI_LINE_9);
        furi_hal_gpio_int_call(9);
    }
}

void EXTI15_10_IRQHandler(void) {
    if(LL_EXTI_IsActiveFlag_0_31(LL_EXTI_LINE_10)) {
        LL_EXTI_ClearFlag_0_31(LL_EXTI_LINE_10);
        furi_hal_gpio_int_call(10);
    }
    if(LL_EXTI_IsActiveFlag_0_31(LL_EXTI_LINE_11)) {
        LL_EXTI_ClearFlag_0_31(LL_EXTI_LINE_11);
        furi_hal_gpio_int_call(11);
    }
    if(LL_EXTI_IsActiveFlag_0_31(LL_EXTI_LINE_12)) {
        LL_EXTI_ClearFlag_0_31(LL_EXTI_LINE_12);
        furi_hal_gpio_int_call(12);
    }
    if(LL_EXTI_IsActiveFlag_0_31(LL_EXTI_LINE_13)) {
        LL_EXTI_ClearFlag_0_31(LL_EXTI_LINE_13);
        furi_hal_gpio_int_call(13);
    }
    if(LL_EXTI_IsActiveFlag_0_31(LL_EXTI_LINE_14)) {
        LL_EXTI_ClearFlag_0_31(LL_EXTI_LINE_14);
        furi_hal_gpio_int_call(14);
    }
    if(LL_EXTI_IsActiveFlag_0_31(LL_EXTI_LINE_15)) {
        LL_EXTI_ClearFlag_0_31(LL_EXTI_LINE_15);
        furi_hal_gpio_int_call(15);
    }
}
