@ Main firmware build of lib/u8g2/u8x8_gpio.c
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
	.file	"u8x8_gpio.c"
	.text
	.section	.text.u8x8_gpio_call,"ax",%progbits
	.align	1
	.global	u8x8_gpio_call
	.syntax unified
	.thumb
	.thumb_func
	.type	u8x8_gpio_call, %function
u8x8_gpio_call:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	push	{r4}
	ldr	r4, [r0, #20]
	movs	r3, #0
	mov	ip, r4
	ldr	r4, [sp], #4
	bx	ip
	.size	u8x8_gpio_call, .-u8x8_gpio_call
