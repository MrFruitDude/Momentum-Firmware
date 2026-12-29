@ int8_t u8g2_font_decode_glyph(u8g2_t*, const uint8_t* glyph_data)
@
@ The fonts of the firmware are stored as columns (scripts/u8g2_column_fonts.py describes the
@ format). If all of the glyph is visible on a display that is not turned, this draws 4 columns
@ at a time. The rest goes to the C functions.
@
@ The last 4 columns can reach up to 3 columns over the glyph. These are written back unchanged,
@ and only if they are inside of the window too, so never outside of the frame buffer.
@ Up to 4 bytes after the glyph are read and not used.
	.section	.text.u8g2_font_decode_glyph,"ax",%progbits
	.align	3
	.global	u8g2_font_decode_glyph
	.syntax unified
	.thumb
	.thumb_func
	.type	u8g2_font_decode_glyph, %function
u8g2_font_decode_glyph:
	ldrsb	r2, [r0, #117]		@ bbx_mode, bit 7: stored as columns
	cmp	r2, #0
	bge	7f
	ldr	r2, [r1]
	ands	ip, r2, #0xf0
	beq	6f			@ a space
	push	{r2, r4, r5, r6, r7, r8, r9, lr}
	lsr	ip, ip, #4		@ ip = columns
	ubfx	lr, r2, #8, #5		@ lr = lines
	ldrh	r3, [r0, #102]		@ target_y
	ldrh	r4, [r0, #100]		@ target_x
	ubfx	r5, r2, #13, #5
	ubfx	r6, r2, #18, #3
	subs	r3, r3, r5
	subs	r4, r4, #1
	add	r4, r4, r6
	uxth	r3, r3			@ r3 = first line
	uxth	r4, r4			@ r4 = first column

	ldrh	r5, [r0, #76]		@ user_y0
	ldrh	r6, [r0, #78]		@ user_y1
	add	r7, r3, lr
	cmp	r3, r5
	blo	8f
	cmp	r7, r6
	bhi	8f
	ldrh	r5, [r0, #72]		@ user_x0
	ldrh	r6, [r0, #74]		@ user_x1
	add	r7, ip, #3
	bic	r7, r7, #3
	add	r7, r7, r4
	cmp	r4, r5
	blo	8f
	cmp	r7, r6
	bhi	8f
	ldr	r5, [r0, #48]		@ cb
	movw	r6, #:lower16:u8g2_cb_r0
	movt	r6, #:upper16:u8g2_cb_r0
	ldrb	r7, [r0, #112]		@ dir
	ldrb	r8, [r0, #146]		@ draw_color
	cmp	r5, r6
	it	eq
	cmpeq	r7, #0
	bne	8f
	subs	r8, r8, #1		@ r8 = 0 for color 1, all ones for color 0
	bgt	8f

	ldr	r0, [r0, #52]		@ tile_buf_ptr
	bic	r5, r3, #7
	add	r0, r0, r4
	add	r0, r0, r5, lsl #4	@ r0 = frame buffer, 16 bytes for each line of pixels
	and	r3, r3, #7		@ r3 = lines to move down
	add	lr, lr, r3		@ lr = lines from the top of this page to the last one
	mov	r6, #0x01010101
	lsl	r7, r6, r3
	subs	r6, r7, r6		@ r6 = the lowest r3 bits of every byte
	rsb	r9, r3, #8
	adds	r1, r1, #3		@ r1 = pixels
1:	mov	r5, ip			@ r5 = columns left
	.p2align 3
2:	ldr	r2, [r1], #4
	subs	r5, r5, #4
	bhs	3f
	rsbs	r4, r5, #0		@ the last ones: remove what is behind the glyph
	lsls	r4, r4, #3
	lsls	r2, r2, r4
	lsrs	r2, r2, r4
3:	lsl	r4, r2, r3
	bics	r4, r4, r6
	ldr	r7, [r0]
	orrs	r7, r7, r4
	and	r4, r4, r8
	eors	r7, r7, r4
	str	r7, [r0], #4
	cmp	lr, #8
	bls	4f
	lsr	r4, r2, r9		@ the part in the next page
	ands	r4, r4, r6
	ldr	r7, [r0, #124]
	orrs	r7, r7, r4
	and	r4, r4, r8
	eors	r7, r7, r4
	str	r7, [r0, #124]
4:	cmp	r5, #0
	bgt	2b
	sub	lr, lr, #8		@ the next 8 lines of the glyph
	cmp	lr, r3
	ble	5f
	add	r1, r1, r5		@ r5 = -(columns that were too many)
	add	r0, r0, r5
	sub	r0, r0, ip
	adds	r0, r0, #128
	b	1b
5:	ldr	r0, [sp], #4
	and	r0, r0, #15		@ distance to the next glyph
	pop	{r4, r5, r6, r7, r8, r9, pc}

6:	and	r0, r2, #15
	bx	lr
7:	b	u8g2_font_decode_runs
8:	pop	{r2, r4, r5, r6, r7, r8, r9, lr}
	b	u8g2_font_draw_columns
	.size	u8g2_font_decode_glyph, .-u8g2_font_decode_glyph
