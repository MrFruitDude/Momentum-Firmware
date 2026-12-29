@ static uint16_t iso14443_crc_calculate(Iso14443CrcType type, const uint8_t* data, size_t data_size)
@
@ One byte at once and without a table. Let x be the CRC xor the next byte.
@ Taking multiples of the polynomial P away until these 8 bits are 0 needs the
@ multiple q = x / P modulo y^8, and the upper part of q * P is the new CRC.
@ Both are a few shifts and exclusive ors.
@
@ r0	type: 0 is A, 1 is B
@ r1	data
@ r2	bytes left
@ r3	CRC
@ r12	x << 24, then q << 24
	.section	.text.iso14443_crc_calculate,"ax",%progbits
	.align	2
	.syntax unified
	.thumb
	.thumb_func
	.type	iso14443_crc_calculate, %function

iso14443_crc_calculate:
	cmp	r0, #1
	bhi	4f
	ite	eq
	movweq	r3, #0xffff
	movwne	r3, #0x6363
	cbz	r2, 2f
	.align	3
1:	ldrb	r12, [r1], #1
	eor	r12, r12, r3
	lsl	r12, r12, #24
	eor	r12, r12, r12, lsl #4
	lsrs	r3, r3, #8
	eor	r3, r3, r12, lsr #16
	eor	r3, r3, r12, lsr #21
	eor	r3, r3, r12, lsr #28
	subs	r2, r2, #1
	bne	1b
2:	cbz	r0, 3f			@ type B is inverted
	mvns	r3, r3
3:	uxth	r0, r3
	bx	lr

4:	adr	r12, 5f
	bl	__furi_crash_implementation	@ does not return
	.align	2
5:	.asciz	"Wrong ISO14443 CRC type"
	.align	1
	.size	iso14443_crc_calculate, .-iso14443_crc_calculate
