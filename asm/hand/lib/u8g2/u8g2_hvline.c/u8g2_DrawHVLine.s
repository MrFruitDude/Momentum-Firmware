@ void u8g2_DrawHVLine(u8g2_t*, uint16_t x, uint16_t y, uint16_t len, uint8_t dir)
@
@ Same clipping as the C version. Without display rotation it goes straight to
@ the function that draws, instead of through two more calls.
	.section	.text.u8g2_DrawHVLine,"ax",%progbits
	.align	2
	.global	u8g2_DrawHVLine
	.syntax unified
	.thumb
	.thumb_func
	.type	u8g2_DrawHVLine, %function
u8g2_DrawHVLine:
	push	{r4, r5, r6}
	ldrb	r5, [r0, #140]		@ is_page_clip_window_intersection
	ldrb	r4, [sp, #12]		@ dir
	cmp	r5, #0
	beq	9f
	cmp	r3, #0
	beq	9f
	cmp	r4, #1
	bhi	7f
1:	cbnz	r4, 4f

	ldrh	r5, [r0, #76]		@ user_y0
	ldrh	r6, [r0, #78]		@ user_y1
	cmp	r2, r5
	blo	9f
	cmp	r2, r6
	bhs	9f
	ldrh	r5, [r0, #72]		@ user_x0
	ldrh	r6, [r0, #74]		@ user_x1
	add	r3, r3, r1
	uxth	r3, r3			@ r3 = end
	cmp	r3, r1
	blo	5f
2:	cmp	r1, r6
	bhs	9f
	cmp	r3, r5
	bls	9f
	cmp	r1, r5
	it	lo
	movlo	r1, r5
	cmp	r3, r6
	it	hi
	movhi	r3, r6
	subs	r3, r3, r1
3:	ldr	r5, [r0, #48]		@ cb
	str	r4, [sp, #12]
	ldr	r5, [r5, #8]		@ draw_l90
	ldr	r6, =u8g2_draw_l90_r0
	cmp	r5, r6
	bne	8f
	ldrh	r6, [r0, #62]		@ pixel_curr_row
	ldr	r5, [r0, #44]		@ ll_hvline
	subs	r2, r2, r6
	uxth	r2, r2
8:	mov	ip, r5
	pop	{r4, r5, r6}
	bx	ip

4:	ldrh	r5, [r0, #72]		@ user_x0
	ldrh	r6, [r0, #74]		@ user_x1
	cmp	r1, r5
	blo	9f
	cmp	r1, r6
	bhs	9f
	ldrh	r5, [r0, #76]		@ user_y0
	ldrh	r6, [r0, #78]		@ user_y1
	add	r3, r3, r2
	uxth	r3, r3			@ r3 = end
	cmp	r3, r2
	blo	6f
10:	cmp	r2, r6
	bhs	9f
	cmp	r3, r5
	bls	9f
	cmp	r2, r5
	it	lo
	movlo	r2, r5
	cmp	r3, r6
	it	hi
	movhi	r3, r6
	subs	r3, r3, r2
	b	3b

	@ The end wrapped around: starts left of (above) the window, or is too long
5:	cmp	r1, r6
	ite	lo
	sublo	r3, r6, #1
	movhs	r1, r5
	b	2b
6:	cmp	r2, r6
	ite	lo
	sublo	r3, r6, #1
	movhs	r2, r5
	b	10b

7:	cmp	r4, #3			@ 2 and 3 go left and up, turn them around
	ittt	eq
	subeq	r2, r2, r3
	addeq	r2, r2, #1
	uxtheq	r2, r2
	cmp	r4, #2
	ittt	eq
	subeq	r1, r1, r3
	addeq	r1, r1, #1
	uxtheq	r1, r1
	and	r4, r4, #1
	b	1b

9:	pop	{r4, r5, r6}
	bx	lr
	.ltorg
	.size	u8g2_DrawHVLine, .-u8g2_DrawHVLine
