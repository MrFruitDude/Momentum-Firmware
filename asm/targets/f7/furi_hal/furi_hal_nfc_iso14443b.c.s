@ Main firmware build of targets/f7/furi_hal/furi_hal_nfc_iso14443b.c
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
	.file	"furi_hal_nfc_iso14443b.c"
	.text
	.section	.text.furi_hal_nfc_iso14443b_poller_deinit,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	furi_hal_nfc_iso14443b_poller_deinit, %function
furi_hal_nfc_iso14443b_poller_deinit:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	movs	r0, #0
	bx	lr
	.size	furi_hal_nfc_iso14443b_poller_deinit, .-furi_hal_nfc_iso14443b_poller_deinit
	.section	.text.furi_hal_nfc_iso14443b_poller_init,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	furi_hal_nfc_iso14443b_poller_init, %function
furi_hal_nfc_iso14443b_poller_init:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	movs	r3, #20
	mov	r4, r0
	movs	r2, #124
	movs	r1, #3
	bl	st25r3916_change_reg_bits
	movs	r3, #80
	mov	r0, r4
	movs	r2, #240
	movs	r1, #40
	bl	st25r3916_change_reg_bits
	mov	r0, r4
	movs	r2, #136
	movs	r1, #104
	bl	st25r3916_clear_reg_bits
	mov	r0, r4
	movs	r3, #0
	movs	r2, #252
	movs	r1, #6
	bl	st25r3916_change_reg_bits
	movs	r3, #0
	mov	r0, r4
	movs	r2, #240
	movs	r1, #7
	bl	st25r3916_change_reg_bits
	mov	r0, r4
	movs	r2, #4
	movs	r1, #11
	bl	st25r3916_write_reg
	mov	r0, r4
	movs	r2, #63
	movs	r1, #12
	bl	st25r3916_write_reg
	mov	r0, r4
	movs	r2, #0
	movs	r1, #13
	bl	st25r3916_write_reg
	mov	r0, r4
	movs	r2, #0
	movs	r1, #14
	bl	st25r3916_write_reg
	mov	r0, r4
	movs	r2, #27
	movs	r1, #76
	bl	st25r3916_write_reg
	mov	r0, r4
	movs	r2, #0
	movs	r1, #77
	bl	st25r3916_write_reg
	movs	r0, #0
	pop	{r4, pc}
	.size	furi_hal_nfc_iso14443b_poller_init, .-furi_hal_nfc_iso14443b_poller_init
	.global	furi_hal_nfc_iso14443b
	.section	.rodata.furi_hal_nfc_iso14443b,"a"
	.align	2
	.type	furi_hal_nfc_iso14443b, %object
	.size	furi_hal_nfc_iso14443b, 60
furi_hal_nfc_iso14443b:
	.word	-500
	.word	-500
	.word	furi_hal_nfc_iso14443b_poller_init
	.word	furi_hal_nfc_iso14443b_poller_deinit
	.word	furi_hal_nfc_wait_event_common
	.word	furi_hal_nfc_poller_tx_common
	.word	furi_hal_nfc_common_fifo_rx
	.space	32
