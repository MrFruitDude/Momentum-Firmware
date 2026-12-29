@ int8_t u8g2_GetGlyphWidth(u8g2_t*, uint16_t encoding)
@
@ Leaves the values in glyph_width and glyph_x_offset that the width of a string is made from.
	.section	.text.u8g2_GetGlyphWidth,"ax",%progbits
	.align	2
	.global	u8g2_GetGlyphWidth
	.syntax unified
	.thumb
	.thumb_func
	.type	u8g2_GetGlyphWidth, %function
u8g2_GetGlyphWidth:
	push	{r3, r4, r5, lr}
	mov	r4, r0
	bl	u8g2_font_get_glyph_data
	cbz	r0, 9f
	ldrsb	r3, [r4, #117]		@ bbx_mode, bit 7: stored as columns
	cmp	r3, #0
	bge	8f
	ldr	r0, [r0]
	ubfx	r1, r0, #4, #4
	ubfx	r2, r0, #21, #3
	ubfx	r3, r0, #18, #3
	add	r1, r1, r2
	subs	r3, r3, #1
	strb	r1, [r4, #106]		@ glyph_width
	strb	r3, [r4, #144]		@ glyph_x_offset
	and	r0, r0, #15
9:	pop	{r3, r4, r5, pc}

	@ Other fonts: width, height, x, y and distance, each with its own number of bits
8:	mov	r5, r0			@ r5 = glyph
	ldrb	r0, [r4, #120]		@ bits of the width
	ldr	r3, [r5]
	movs	r2, #1
	lsls	r2, r2, r0
	subs	r2, r2, #1
	ands	r3, r3, r2
	strb	r3, [r4, #106]
	ldrb	r2, [r4, #121]		@ bits of the height
	ldrb	r1, [r4, #122]		@ bits of x
	add	r0, r0, r2
	bl	1f
	strb	r3, [r4, #144]
	ldrb	r2, [r4, #123]		@ bits of y
	ldrb	r1, [r4, #124]		@ bits of the distance
	add	r0, r0, r2
	bl	1f
	mov	r0, r3
	pop	{r3, r4, r5, pc}

	@ r3 = the r1 bits from bit r0 on, less half of their range. r0 moves behind them
1:	lsrs	r2, r0, #3
	ldr	r3, [r5, r2]
	and	r2, r0, #7
	lsrs	r3, r3, r2
	add	r0, r0, r1
	movs	r2, #1
	lsls	r2, r2, r1
	subs	r1, r2, #1
	ands	r3, r3, r1
	sub	r3, r3, r2, lsr #1
	sxtb	r3, r3
	bx	lr
	.size	u8g2_GetGlyphWidth, .-u8g2_GetGlyphWidth
