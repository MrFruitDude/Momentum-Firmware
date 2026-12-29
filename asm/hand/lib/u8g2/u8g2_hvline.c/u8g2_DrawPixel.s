@ void u8g2_DrawPixel(u8g2_t*, uint16_t x, uint16_t y)
@
@ Changes the byte in the frame buffer right here. Other buffer layouts and
@ rotated displays go through u8g2_DrawHVLine.
	.section	.text.u8g2_DrawPixel,"ax",%progbits
	.align	2
	.global	u8g2_DrawPixel
	.syntax unified
	.thumb
	.thumb_func
	.type	u8g2_DrawPixel, %function
u8g2_DrawPixel:
	ldrh	r3, [r0, #76]		@ user_y0
	ldrh	ip, [r0, #78]		@ user_y1
	cmp	r2, r3
	blo	9f
	cmp	r2, ip
	bhs	9f
	ldrh	r3, [r0, #72]		@ user_x0
	ldrh	ip, [r0, #74]		@ user_x1
	cmp	r1, r3
	blo	9f
	cmp	r1, ip
	bhs	9f
	ldrb	r3, [r0, #140]		@ is_page_clip_window_intersection
	cbz	r3, 9f
	push	{r4, r5, r6, lr}
	ldr	r3, [r0, #48]		@ cb
	ldr	r4, [r0, #44]		@ ll_hvline
	ldr	r3, [r3, #8]		@ draw_l90
	ldr	r5, =u8g2_draw_l90_r0
	ldr	r6, =u8g2_ll_hvline_vertical_top_lsb
	cmp	r3, r5
	it	eq
	cmpeq	r4, r6
	bne	8f
	ldrh	r3, [r0, #62]		@ pixel_curr_row
	ldr	r5, [r0]		@ display_info
	ldr	r4, [r0, #52]		@ tile_buf_ptr
	subs	r2, r2, r3
	ldrb	r5, [r5, #16]		@ tile_width
	uxth	r2, r2
	bic	r3, r2, #7
	mul	r3, r3, r5
	add	r1, r1, r4
	uxtah	r1, r1, r3
	and	r2, r2, #7
	movs	r3, #1
	lsls	r3, r3, r2		@ r3 = mask
	ldrb	r0, [r0, #146]		@ draw_color
	ldrb	r2, [r1]
	cmp	r0, #1
	it	ls
	orrls	r2, r2, r3
	it	ne
	eorne	r2, r2, r3
	strb	r2, [r1]
	pop	{r4, r5, r6, pc}
8:	sub	sp, sp, #8
	movs	r3, #0
	str	r3, [sp]
	movs	r3, #1
	bl	u8g2_DrawHVLine
	add	sp, sp, #8
	pop	{r4, r5, r6, pc}
9:	bx	lr
	.ltorg
	.size	u8g2_DrawPixel, .-u8g2_DrawPixel
