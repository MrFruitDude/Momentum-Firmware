@ uint8_t u8g2_font_decode_get_unsigned_bits(u8g2_font_decode_t*, uint8_t cnt)
	.section	.text.u8g2_font_decode_get_unsigned_bits,"ax",%progbits
	.align	2
	.global	u8g2_font_decode_get_unsigned_bits
	.syntax unified
	.thumb
	.thumb_func
	.type	u8g2_font_decode_get_unsigned_bits, %function
u8g2_font_decode_get_unsigned_bits:
	push	{r4, lr}
	ldr	r2, [r0]		@ decode_ptr
	ldrb	r4, [r0, #12]		@ decode_bit_pos
	ldrb	r3, [r2]
	lsrs	r3, r3, r4
	add	r4, r4, r1
	uxtb	r4, r4			@ r4 = bit position after this
	cmp	r4, #8
	bhs	2f
1:	strb	r4, [r0, #12]
	mov	r0, #-1
	lsls	r0, r0, r1
	bic	r0, r3, r0
	uxtb	r0, r0
	pop	{r4, pc}
2:	ldrb	ip, [r2, #1]!
	str	r2, [r0]
	subs	r4, r4, #8		@ cnt - r4 = bits that came from the first byte
	subs	r2, r1, r4
	lsl	ip, ip, r2
	orr	r3, r3, ip
	b	1b
	.size	u8g2_font_decode_get_unsigned_bits, .-u8g2_font_decode_get_unsigned_bits
