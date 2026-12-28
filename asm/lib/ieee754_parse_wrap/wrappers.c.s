@ Main firmware build of lib/ieee754_parse_wrap/wrappers.c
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
	.file	"wrappers.c"
	.text
	.section	.text.__wrap_strtof,"ax",%progbits
	.align	1
	.global	__wrap_strtof
	.syntax unified
	.thumb
	.thumb_func
	.type	__wrap_strtof, %function
__wrap_strtof:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	movs	r2, #0
	b	strtof_l
	.size	__wrap_strtof, .-__wrap_strtof
	.section	.text.__wrap_strtod,"ax",%progbits
	.align	1
	.global	__wrap_strtod
	.syntax unified
	.thumb
	.thumb_func
	.type	__wrap_strtod, %function
__wrap_strtod:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	movs	r2, #0
	b	strtod_l
	.size	__wrap_strtod, .-__wrap_strtod
