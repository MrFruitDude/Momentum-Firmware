@ Main firmware build of targets/f7/furi_hal/furi_hal.c
@ hand-written: -
@ Made by scripts/asm_firmware.py. Edit asm/hand/ or the C source instead.
	.cpu cortex-m4
	.arch armv7e-m
	.fpu fpv4-sp-d16
	.eabi_attribute 27, 1
	.eabi_attribute 28, 1
	.eabi_attribute 20, 1
	.eabi_attribute 21, 1
	.eabi_attribute 23, 3
	.eabi_attribute 24, 1
	.eabi_attribute 25, 1
	.eabi_attribute 26, 1
	.eabi_attribute 30, 4
	.eabi_attribute 34, 1
	.eabi_attribute 18, 4
	.file	"furi_hal.c"
	.text
	.section	.text.furi_hal_set_is_normal_boot,"ax",%progbits
	.align	1
	.global	furi_hal_set_is_normal_boot
	.syntax unified
	.thumb
	.thumb_func
	.type	furi_hal_set_is_normal_boot, %function
furi_hal_set_is_normal_boot:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	ldr	r3, .L2
	strb	r0, [r3]
	bx	lr
.L3:
	.align	2
.L2:
	.word	normal_boot
	.size	furi_hal_set_is_normal_boot, .-furi_hal_set_is_normal_boot
	.section	.text.furi_hal_is_normal_boot,"ax",%progbits
	.align	1
	.global	furi_hal_is_normal_boot
	.syntax unified
	.thumb
	.thumb_func
	.type	furi_hal_is_normal_boot, %function
furi_hal_is_normal_boot:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	ldr	r3, .L5
	ldrb	r0, [r3]	@ zero_extendqisi2
	bx	lr
.L6:
	.align	2
.L5:
	.word	normal_boot
	.size	furi_hal_is_normal_boot, .-furi_hal_is_normal_boot
	.section	.text.furi_hal_init_early,"ax",%progbits
	.align	1
	.global	furi_hal_init_early
	.syntax unified
	.thumb
	.thumb_func
	.type	furi_hal_init_early, %function
furi_hal_init_early:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, lr}
	bl	furi_hal_cortex_init_early
	bl	furi_hal_clock_init_early
	bl	furi_hal_bus_init_early
	bl	furi_hal_dma_init_early
	bl	furi_hal_resources_init_early
	bl	furi_hal_os_init
	bl	furi_hal_spi_config_init_early
	bl	furi_hal_i2c_init_early
	bl	furi_hal_light_init
	bl	furi_hal_rtc_init_early
	pop	{r3, lr}
	b	furi_hal_version_init
	.size	furi_hal_init_early, .-furi_hal_init_early
	.section	.text.furi_hal_deinit_early,"ax",%progbits
	.align	1
	.global	furi_hal_deinit_early
	.syntax unified
	.thumb
	.thumb_func
	.type	furi_hal_deinit_early, %function
furi_hal_deinit_early:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, lr}
	bl	furi_hal_rtc_deinit_early
	bl	furi_hal_i2c_deinit_early
	bl	furi_hal_spi_config_deinit_early
	bl	furi_hal_resources_deinit_early
	bl	furi_hal_dma_deinit_early
	bl	furi_hal_bus_deinit_early
	pop	{r3, lr}
	b	furi_hal_clock_deinit_early
	.size	furi_hal_deinit_early, .-furi_hal_deinit_early
	.section	.text.furi_hal_init,"ax",%progbits
	.align	1
	.global	furi_hal_init
	.syntax unified
	.thumb
	.thumb_func
	.type	furi_hal_init, %function
furi_hal_init:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, lr}
	bl	furi_hal_mpu_init
	bl	furi_hal_adc_init
	bl	furi_hal_clock_init
	bl	furi_hal_random_init
	bl	furi_hal_serial_control_init
	bl	furi_hal_rtc_init
	bl	furi_hal_interrupt_init
	bl	furi_hal_flash_init
	bl	furi_hal_resources_init
	bl	furi_hal_region_init
	bl	furi_hal_spi_config_init
	bl	furi_hal_spi_dma_init
	bl	furi_hal_ibutton_init
	bl	furi_hal_speaker_init
	bl	furi_hal_crypto_init
	bl	furi_hal_i2c_init
	bl	furi_hal_power_init
	bl	furi_hal_light_init
	bl	furi_hal_bt_init
	bl	furi_hal_memory_init
	bl	furi_hal_usb_init
	bl	furi_hal_vibro_init
	bl	furi_hal_subghz_init
	bl	furi_hal_nfc_init
	pop	{r3, lr}
	b	furi_hal_rfid_init
	.size	furi_hal_init, .-furi_hal_init
	.section	.text.furi_hal_switch,"ax",%progbits
	.align	1
	.global	furi_hal_switch
	.syntax unified
	.thumb
	.thumb_func
	.type	furi_hal_switch, %function
furi_hal_switch:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	movs	r3, #0
	.syntax unified
	MSR basepri, r3
	.thumb
	.syntax unified
	adds	r2, r0, #4
	.syntax unified
	ldr    r3, [r0]    
msr    msp, r3     
ldr    r3, [r2]    
mov    pc, r3      

	.thumb
	.syntax unified
	bx	lr
	.size	furi_hal_switch, .-furi_hal_switch
	.global	normal_boot
	.section	.bss.normal_boot,"aw",%nobits
	.type	normal_boot, %object
	.size	normal_boot, 1
normal_boot:
	.space	1
