@ uint32_t crc32_calc_buffer(uint32_t crc, const void* buffer, size_t size)
@
@ 4 bytes at once and without a table. Let x be the CRC xor the next 4 bytes. Taking
@ multiples of the polynomial P away until the low 32 bits are 0 needs the
@ multiple q = x / P modulo y^32, and the upper part of q * P is the new CRC.
@ Both are a few shifts and exclusive ors. A single byte works in the same way
@ in the top 8 bits, where q has fewer terms.
@
@ r0	CRC
@ r1	data, may be at any address: only LDR and LDRB are used on it
@ r2	bytes left
@ r3, r12	free
	.section	.text.crc32_calc_buffer,"ax",%progbits
	.align	2
	.global	crc32_calc_buffer
	.syntax unified
	.thumb
	.thumb_func
	.type	crc32_calc_buffer, %function

	@ CRC = \crc ^ (upper part of r12 * P), with r12 = q. Uses r3.
	.macro	crc32_upper crc:vararg
	eor	r3, r12, r12, lsr #1
	eor	r12, r12, r12, lsr #14
	eor	r12, r3, r12, lsr #2
	.ifb	\crc
	eor	r12, r12, r12, lsr #10
	eor	r0, r12, r3, lsr #4
	.else
	eor	r0, r12, \crc
	eor	r0, r0, r12, lsr #10
	eor	r0, r0, r3, lsr #4
	.endif
	eor	r0, r0, r3, lsr #7
	eor	r0, r0, r3, lsr #22
	.endm

crc32_calc_buffer:
	mvns	r0, r0
	subs	r2, r2, #4
	blo	2f
	.align	3
1:	ldr	r3, [r1], #4
	eors	r0, r0, r3		@ x
	eor	r3, r0, r0, lsl #5
	eor	r12, r0, r3, lsl #16
	eor	r12, r12, r3, lsl #24
	eor	r0, r0, r12, lsl #4
	eor	r12, r12, r12, lsl #12
	eor	r0, r0, r12, lsl #3
	eor	r12, r12, r0, lsl #6	@ q
	crc32_upper
	subs	r2, r2, #4
	bhs	1b
2:	adds	r2, r2, #4		@ up to 3 bytes left
	beq	4f
3:	ldrb	r3, [r1], #1
	eors	r3, r3, r0
	lsls	r3, r3, #24
	eor	r12, r3, r3, lsl #6
	crc32_upper r0, lsr #8
	subs	r2, r2, #1
	bne	3b
4:	mvns	r0, r0
	bx	lr
	.purgem	crc32_upper
	.size	crc32_calc_buffer, .-crc32_calc_buffer
