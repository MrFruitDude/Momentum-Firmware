@ void u8g2_ll_hvline_vertical_top_lsb(u8g2_t*, uint16_t x, uint16_t y, uint16_t len, uint8_t dir)
@
@ Horizontal: 4 pixels at a time. Vertical: up to 8 pixels at a time.
@ Every byte becomes (byte | or) ^ xor. Color 0 uses both, 1 only or, 2 only xor.
	.section	.text.u8g2_ll_hvline_vertical_top_lsb,"ax",%progbits
	.align	2
	.global	u8g2_ll_hvline_vertical_top_lsb
	.syntax unified
	.thumb
	.thumb_func
	.type	u8g2_ll_hvline_vertical_top_lsb, %function
u8g2_ll_hvline_vertical_top_lsb:
	push	{r4, r5, r6, r7, lr}
	ldr	r7, [r0]		@ display_info
	ldr	r6, [r0, #52]		@ tile_buf_ptr
	ldrb	r7, [r7, #16]		@ tile_width
	ldrb	r5, [r0, #146]		@ draw_color
	bic	r4, r2, #7
	mul	r7, r7, r4
	add	r1, r1, r6
	uxtah	r1, r1, r7		@ r1 = first byte
	and	r2, r2, #7		@ r2 = first bit
	ldrb	r7, [sp, #20]		@ dir
	cbz	r3, 9f
	@ r4 = or, r5 = xor, each all ones or zero
	cmp	r5, #1
	ite	ls
	movls	r4, #-1
	movhi	r4, #0
	ite	ne
	movne	r5, #-1
	moveq	r5, #0
	cbnz	r7, 5f

	mov	r6, #0x01010101
	lsls	r6, r6, r2		@ same bit in 4 bytes
	ands	r4, r4, r6
	ands	r5, r5, r6
	cmp	r3, #8
	bhs	2f
1:	ldrb	r2, [r1]
	orrs	r2, r2, r4
	eors	r2, r2, r5
	strb	r2, [r1], #1
	subs	r3, r3, #1
	bne	1b
9:	pop	{r4, r5, r6, r7, pc}

2:	tst	r1, #3
	beq	3f
	ldrb	r2, [r1]
	orrs	r2, r2, r4
	eors	r2, r2, r5
	strb	r2, [r1], #1
	subs	r3, r3, #1
	b	2b
3:	subs	r3, r3, #4
4:	ldr	r2, [r1]
	orrs	r2, r2, r4
	eors	r2, r2, r5
	str	r2, [r1], #4
	subs	r3, r3, #4
	bhs	4b
	adds	r3, r3, #4
	bne	1b
	pop	{r4, r5, r6, r7, pc}

5:	ldrh	r0, [r0, #58]		@ pixel_buf_width
	add	r3, r3, r2		@ r3 = end bit, counted from this byte
	movs	r6, #255
	lsls	r6, r6, r2		@ r6 = bits to draw in this byte
	mov	ip, #-1
6:	cmp	r3, #8
	bhs	7f
	lsl	r2, ip, r3
	bics	r6, r6, r2
7:	and	lr, r6, r4
	ldrb	r2, [r1]
	and	r7, r6, r5
	orr	r2, r2, lr
	eors	r2, r2, r7
	strb	r2, [r1]
	add	r1, r1, r0
	movs	r6, #255
	subs	r3, r3, #8
	bhi	6b
	pop	{r4, r5, r6, r7, pc}
	.size	u8g2_ll_hvline_vertical_top_lsb, .-u8g2_ll_hvline_vertical_top_lsb
