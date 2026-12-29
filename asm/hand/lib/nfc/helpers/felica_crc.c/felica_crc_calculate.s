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
