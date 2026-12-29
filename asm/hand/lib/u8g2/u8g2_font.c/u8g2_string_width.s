@ static u8g2_long_t u8g2_string_width(u8g2_t*, const char*)
@
@ Plain characters go through without a call to next_cb.
	.section	.text.u8g2_string_width,"ax",%progbits
	.align	2
	.syntax unified
	.thumb
	.thumb_func
	.type	u8g2_string_width, %function
	@ r4 sum, r5 u8g2, r6 string, r7 width of the last character, r8 11 if next_cb is
	@ u8x8_utf8_next (its characters 11 to 127 stay as they are), otherwise above 255
u8g2_string_width:
	push	{r3, r4, r5, r6, r7, r8, r9, lr}
	movs	r4, #0
	strb	r4, [r0, #106]		@ glyph_width
	strb	r4, [r0, #38]		@ utf8_state
	mov	r5, r0
	mov	r6, r1
	mov	r7, r4
	ldr	r3, [r0, #4]		@ next_cb
	movw	r2, #:lower16:u8x8_utf8_next
	movt	r2, #:upper16:u8x8_utf8_next
	cmp	r3, r2
	ite	eq
	moveq	r8, #11
	movne	r8, #1024
1:	ldrb	r1, [r6], #1
	cmp	r1, r8
	blo	4f
	cmp	r1, #127
	bhi	4f
2:	mov	r0, r5
	bl	u8g2_GetGlyphWidth
	uxth	r7, r0
	add	r4, r4, r7
	b	1b

3:	ldrb	r1, [r6], #1		@ inside a longer character
4:	ldr	r3, [r5, #4]
	mov	r0, r5
	blx	r3
	mov	r1, r0
	movw	r2, #0xfffe
	cmp	r0, r2
	blo	2b
	beq	3b

	@ The last character counts with its real width
	ldrsb	r3, [r5, #106]
	cbz	r3, 5f
	subs	r4, r4, r7
	ldrsb	r2, [r5, #144]		@ glyph_x_offset
	add	r4, r4, r3
	add	r4, r4, r2
5:	mov	r0, r4
	pop	{r3, r4, r5, r6, r7, r8, r9, pc}
	.size	u8g2_string_width, .-u8g2_string_width
