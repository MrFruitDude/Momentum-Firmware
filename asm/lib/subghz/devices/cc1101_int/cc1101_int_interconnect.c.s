@ Main firmware build of lib/subghz/devices/cc1101_int/cc1101_int_interconnect.c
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
	.file	"cc1101_int_interconnect.c"
	.text
	.section	.text.subghz_device_cc1101_int_interconnect_is_connect,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_device_cc1101_int_interconnect_is_connect, %function
subghz_device_cc1101_int_interconnect_is_connect:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	movs	r0, #1
	bx	lr
	.size	subghz_device_cc1101_int_interconnect_is_connect, .-subghz_device_cc1101_int_interconnect_is_connect
	.section	.text.subghz_device_cc1101_int_interconnect_start_async_rx,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_device_cc1101_int_interconnect_start_async_rx, %function
subghz_device_cc1101_int_interconnect_start_async_rx:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	b	furi_hal_subghz_start_async_rx
	.size	subghz_device_cc1101_int_interconnect_start_async_rx, .-subghz_device_cc1101_int_interconnect_start_async_rx
	.section	.text.subghz_device_cc1101_int_interconnect_start_async_tx,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_device_cc1101_int_interconnect_start_async_tx, %function
subghz_device_cc1101_int_interconnect_start_async_tx:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	b	furi_hal_subghz_start_async_tx
	.size	subghz_device_cc1101_int_interconnect_start_async_tx, .-subghz_device_cc1101_int_interconnect_start_async_tx
	.section	.text.subghz_device_cc1101_int_interconnect_load_preset,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_device_cc1101_int_interconnect_load_preset, %function
subghz_device_cc1101_int_interconnect_load_preset:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	mov	r3, r0
	subs	r3, r3, #1
	mov	r0, r1
	cmp	r3, #6
	bhi	.L5
	tbb	[pc, r3]
.L7:
	.byte	(.L13-.L7)/2
	.byte	(.L12-.L7)/2
	.byte	(.L11-.L7)/2
	.byte	(.L10-.L7)/2
	.byte	(.L9-.L7)/2
	.byte	(.L8-.L7)/2
	.byte	(.L6-.L7)/2
	.p2align 1
.L12:
	ldr	r0, .L14
.L5:
	b	furi_hal_subghz_load_custom_preset
.L13:
	ldr	r0, .L14+4
	b	.L5
.L11:
	ldr	r0, .L14+8
	b	.L5
.L10:
	ldr	r0, .L14+12
	b	.L5
.L9:
	ldr	r0, .L14+16
	b	.L5
.L8:
	ldr	r0, .L14+20
	b	.L5
.L6:
	ldr	r0, .L14+24
	b	.L5
.L15:
	.align	2
.L14:
	.word	subghz_device_cc1101_preset_ook_650khz_async_regs
	.word	subghz_device_cc1101_preset_ook_270khz_async_regs
	.word	subghz_device_cc1101_preset_2fsk_dev2_38khz_async_regs
	.word	subghz_device_cc1101_preset_2fsk_dev12khz_async_regs
	.word	subghz_device_cc1101_preset_2fsk_dev47_6khz_async_regs
	.word	subghz_device_cc1101_preset_msk_99_97kb_async_regs
	.word	subghz_device_cc1101_preset_gfsk_9_99kb_async_regs
	.size	subghz_device_cc1101_int_interconnect_load_preset, .-subghz_device_cc1101_int_interconnect_load_preset
	.section	.rodata.subghz_device_cc1101_int_interconnect_set_frequency.str1.1,"aMS",%progbits,1
.LC0:
	.ascii	"SubGhz: Incorrect frequency.\000"
	.section	.text.subghz_device_cc1101_int_interconnect_set_frequency,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_device_cc1101_int_interconnect_set_frequency, %function
subghz_device_cc1101_int_interconnect_set_frequency:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	mov	r4, r0
	bl	furi_hal_subghz_is_frequency_valid
	cbnz	r0, .L17
	ldr	ip, .L18
	.syntax unified
	sukima100:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L17:
	mov	r0, r4
	pop	{r4, lr}
	b	furi_hal_subghz_set_frequency_and_path
.L19:
	.align	2
.L18:
	.word	.LC0
	.size	subghz_device_cc1101_int_interconnect_set_frequency, .-subghz_device_cc1101_int_interconnect_set_frequency
	.global	subghz_device_cc1101_int
	.section	.rodata.str1.1,"aMS",%progbits,1
.LC1:
	.ascii	"cc1101_int\000"
	.section	.rodata.subghz_device_cc1101_int,"a"
	.align	2
	.type	subghz_device_cc1101_int, %object
	.size	subghz_device_cc1101_int, 8
subghz_device_cc1101_int:
	.word	.LC1
	.word	subghz_device_cc1101_int_interconnect
	.global	subghz_device_cc1101_int_interconnect
	.section	.rodata.subghz_device_cc1101_int_interconnect,"a"
	.align	2
	.type	subghz_device_cc1101_int_interconnect, %object
	.size	subghz_device_cc1101_int_interconnect, 108
subghz_device_cc1101_int_interconnect:
	.word	0
	.word	furi_hal_subghz_shutdown
	.word	subghz_device_cc1101_int_interconnect_is_connect
	.word	furi_hal_subghz_reset
	.word	furi_hal_subghz_sleep
	.word	furi_hal_subghz_idle
	.word	subghz_device_cc1101_int_interconnect_load_preset
	.word	subghz_device_cc1101_int_interconnect_set_frequency
	.word	furi_hal_subghz_is_frequency_valid
	.word	furi_hal_subghz_set_async_mirror_pin
	.word	furi_hal_subghz_get_data_gpio
	.word	furi_hal_subghz_tx
	.word	furi_hal_subghz_flush_tx
	.word	subghz_device_cc1101_int_interconnect_start_async_tx
	.word	furi_hal_subghz_is_async_tx_complete
	.word	furi_hal_subghz_stop_async_tx
	.word	furi_hal_subghz_rx
	.word	furi_hal_subghz_flush_rx
	.word	subghz_device_cc1101_int_interconnect_start_async_rx
	.word	furi_hal_subghz_stop_async_rx
	.word	furi_hal_subghz_get_rssi
	.word	furi_hal_subghz_get_lqi
	.word	furi_hal_subghz_rx_pipe_not_empty
	.word	furi_hal_subghz_is_rx_data_crc_valid
	.word	furi_hal_subghz_read_packet
	.word	furi_hal_subghz_write_packet
	.word	furi_hal_subghz_check_tx
