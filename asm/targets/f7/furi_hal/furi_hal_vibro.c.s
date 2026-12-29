@ Main firmware build of targets/f7/furi_hal/furi_hal_vibro.c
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
	.file	"furi_hal_vibro.c"
	.text
	.section	.rodata.furi_hal_vibro_init.str1.1,"aMS",%progbits,1
@ Furi log format
.LC0:
	.ascii	"Init OK\000"
.LC1:
	.ascii	"FuriHalVibro\000"
	.section	.text.furi_hal_vibro_init,"ax",%progbits
	.align	1
	.global	furi_hal_vibro_init
	.syntax unified
	.thumb
	.thumb_func
	.type	furi_hal_vibro_init, %function
furi_hal_vibro_init:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	ldr	r4, .L2
	movs	r3, #0
	mov	r2, r3
	mov	r0, r4
	movs	r1, #1
	bl	furi_hal_gpio_init
	ldrh	r3, [r4, #4]
	ldr	r2, [r4]
	ldr	r1, .L2+4
	lsls	r3, r3, #16
	str	r3, [r2, #24]
	pop	{r4, lr}
	ldr	r2, .L2+8
	movs	r0, #4
	b	furi_log_print_format
.L3:
	.align	2
.L2:
	.word	gpio_vibro
	.word	.LC1
	.word	.LC0
	.size	furi_hal_vibro_init, .-furi_hal_vibro_init
	.section	.text.furi_hal_vibro_on,"ax",%progbits
	.align	1
	.global	furi_hal_vibro_on
	.syntax unified
	.thumb
	.thumb_func
	.type	furi_hal_vibro_on, %function
furi_hal_vibro_on:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	ldr	r2, .L8
	ldrh	r3, [r2, #4]
	ldr	r2, [r2]
	cbz	r0, .L5
.L7:
	str	r3, [r2, #24]
	bx	lr
.L5:
	lsls	r3, r3, #16
	b	.L7
.L9:
	.align	2
.L8:
	.word	gpio_vibro
	.size	furi_hal_vibro_on, .-furi_hal_vibro_on
