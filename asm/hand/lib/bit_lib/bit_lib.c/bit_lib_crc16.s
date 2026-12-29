@ uint16_t bit_lib_crc16(uint8_t const* data, size_t data_size, uint16_t polynom,
@	uint16_t init, bool ref_in, bool ref_out, uint16_t xor_out)
@
@ The CRC and the polynomial are kept in the top bits, so that the bit that
@ decides about the exclusive or falls into the carry flag.
@
@ r0	data
@ r1	bytes left
@ r2	polynomial << 16
@ r3	CRC << 16
@ r4	ref_in
@ r12	next byte << 24
	.section	.text.bit_lib_crc16,"ax",%progbits
	.align	2
	.global	bit_lib_crc16
	.syntax unified
	.thumb
	.thumb_func
	.type	bit_lib_crc16, %function

bit_lib_crc16:
	push	{r4, lr}
	ldrb	r4, [sp, #8]
	lsls	r2, r2, #16
	lsls	r3, r3, #16
	cbz	r1, 2f
	.align	3
1:	ldrb	r12, [r0], #1
	cmp	r4, #0
	ite	ne
	rbitne	r12, r12
	reveq	r12, r12
	eor	r3, r3, r12
	.rept	8
	lsls	r3, r3, #1
	it	cs
	eorcs	r3, r3, r2
	.endr
	subs	r1, r1, #1
	bne	1b
2:	ldrb	r4, [sp, #12]		@ ref_out
	ldrh	r2, [sp, #16]		@ xor_out
	lsrs	r0, r3, #16
	cbz	r4, 3f
	rbit	r0, r3			@ the top bits, reversed, are the low bits
3:	eors	r0, r0, r2
	pop	{r4, pc}
	.size	bit_lib_crc16, .-bit_lib_crc16
