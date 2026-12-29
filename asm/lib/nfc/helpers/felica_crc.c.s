@ Main firmware build of lib/nfc/helpers/felica_crc.c
@ hand-written: felica_crc_calculate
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
	.file	"felica_crc.c"
	.text
@ uint16_t felica_crc_calculate(const uint8_t* data, size_t length)
@
@ One byte at once and without a table. Let x be the CRC xor the next byte.
@ Taking multiples of the polynomial P away until these 8 bits are 0 needs the
@ multiple q = x / P modulo y^8, and the upper part of q * P is the new CRC.
@ Both are a few shifts and exclusive ors.
@ This CRC starts with the top bit, so the CRC is kept in the top half and
@ everything moves in the other direction.
@
@ r0	data
@ r1	bytes left
@ r2	CRC << 16
@ r3	x, then q
	.section	.text.felica_crc_calculate,"ax",%progbits
	.align	2
	.global	felica_crc_calculate
	.syntax unified
	.thumb
	.thumb_func
	.type	felica_crc_calculate, %function

felica_crc_calculate:
	cbz	r0, 3f
	movs	r2, #0
	cbz	r1, 2f
	.align	3
1:	ldrb	r3, [r0], #1
	eor	r3, r3, r2, lsr #24
	eor	r3, r3, r3, lsr #4
	lsls	r2, r2, #8
	eor	r2, r2, r3, lsl #16
	eor	r2, r2, r3, lsl #21
	eor	r2, r2, r3, lsl #28
	subs	r1, r1, #1
	bne	1b
2:	rev	r0, r2			@ the result has its bytes swapped
	bx	lr

3:	mov	r12, #2			@ furi_check failed
	bl	__furi_crash_implementation	@ does not return
	.size	felica_crc_calculate, .-felica_crc_calculate
	.section	.text.felica_crc_append,"ax",%progbits
	.align	1
	.global	felica_crc_append
	.syntax unified
	.thumb
	.thumb_func
	.type	felica_crc_append, %function
felica_crc_append:
	@ args = 0, pretend = 0, frame = 8
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r2, r4, r5, lr}
	mov	r4, r0
	cbnz	r0, .L9
	mov	ip, #2
	.syntax unified
	sukima62:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L9:
	bl	bit_buffer_get_data
	mov	r5, r0
	mov	r0, r4
	bl	bit_buffer_get_size_bytes
	mov	r1, r0
	mov	r0, r5
	bl	felica_crc_calculate
	movs	r2, #2
	strh	r0, [sp, #6]	@ movhi
	add	r1, sp, #6
	mov	r0, r4
	bl	bit_buffer_append_bytes
	add	sp, sp, #12
	@ sp needed
	pop	{r4, r5, pc}
	.size	felica_crc_append, .-felica_crc_append
	.section	.text.felica_crc_check,"ax",%progbits
	.align	1
	.global	felica_crc_check
	.syntax unified
	.thumb
	.thumb_func
	.type	felica_crc_check, %function
felica_crc_check:
	@ args = 0, pretend = 0, frame = 8
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r2, r4, r5, lr}
	mov	r5, r0
	cbnz	r0, .L11
	mov	ip, #2
	.syntax unified
	sukima99:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L11:
	bl	bit_buffer_get_size_bytes
	cmp	r0, #2
	bls	.L13
	subs	r4, r0, #2
	movs	r3, #2
	mov	r2, r4
	add	r1, sp, #6
	mov	r0, r5
	bl	bit_buffer_write_bytes_mid
	mov	r0, r5
	bl	bit_buffer_get_data
	mov	r1, r4
	bl	felica_crc_calculate
	ldrh	r3, [sp, #6]
	subs	r3, r3, r0
	rsbs	r0, r3, #0
	adcs	r0, r0, r3
.L12:
	add	sp, sp, #12
	@ sp needed
	pop	{r4, r5, pc}
.L13:
	movs	r0, #0
	b	.L12
	.size	felica_crc_check, .-felica_crc_check
	.section	.text.felica_crc_trim,"ax",%progbits
	.align	1
	.global	felica_crc_trim
	.syntax unified
	.thumb
	.thumb_func
	.type	felica_crc_trim, %function
felica_crc_trim:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	mov	r4, r0
	cbnz	r0, .L15
	mov	ip, #2
	.syntax unified
	sukima151:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L15:
	bl	bit_buffer_get_size_bytes
	subs	r1, r0, #2
	mov	r0, r4
	pop	{r4, lr}
	b	bit_buffer_set_size_bytes
	.size	felica_crc_trim, .-felica_crc_trim
