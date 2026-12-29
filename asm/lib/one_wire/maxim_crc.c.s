@ Main firmware build of lib/one_wire/maxim_crc.c
@ hand-written: maxim_crc8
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
	.file	"maxim_crc.c"
	.text
@ uint8_t maxim_crc8(const uint8_t* data, const uint8_t data_size, const uint8_t crc_init)
@
@ One byte at once and without a table. Let x be the CRC xor the next byte.
@ Taking multiples of the polynomial P away until these 8 bits are 0 needs the
@ multiple q = x / P modulo y^8, and the upper part of q * P is the new CRC.
@ Both are a few shifts and exclusive ors.
@
@ r0	data
@ r1	bytes left
@ r2	CRC
@ r3	x << 24
@ r12	q << 24
	.section	.text.maxim_crc8,"ax",%progbits
	.align	2
	.global	maxim_crc8
	.syntax unified
	.thumb
	.thumb_func
	.type	maxim_crc8, %function

maxim_crc8:
	cbz	r0, 3f
	cbz	r1, 2f
	.align	3
1:	ldrb	r3, [r0], #1
	eors	r3, r3, r2
	lsls	r3, r3, #24
	eor	r12, r3, r3, lsl #3
	eor	r12, r12, r3, lsl #4
	eor	r12, r12, r3, lsl #6
	lsr	r2, r12, #24
	eor	r2, r2, r12, lsr #28
	eor	r2, r2, r12, lsr #29
	subs	r1, r1, #1
	bne	1b
2:	mov	r0, r2
	bx	lr

3:	mov	r12, #2			@ furi_check failed
	bl	__furi_crash_implementation	@ does not return
	.size	maxim_crc8, .-maxim_crc8
