@ void u8g2_DrawPixel(u8g2_t*, uint16_t x, uint16_t y)
@
@ Changes the byte in the frame buffer right here, without using the stack. Rotated displays
@ go through u8g2_DrawHVLine. The firmware only ever sets up one display: 128 pixels wide, all
@ of it in one buffer, 8 lines per byte. So the layout is fixed here.
	.section	.text.u8g2_DrawPixel,"ax",%progbits
	.align	3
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
	ldr	r3, [r0, #48]		@ cb
	movw	ip, #:lower16:u8g2_cb_r0
	movt	ip, #:upper16:u8g2_cb_r0
	cmp	r3, ip
	bne	8f
	ldr	ip, [r0, #52]		@ tile_buf_ptr
	bic	r3, r2, #7
	add	r1, r1, r3, lsl #4	@ 16 bytes for each line of pixels
	and	r2, r2, #7
	movs	r3, #1
	lsls	r3, r3, r2		@ r3 = mask
	ldrb	r0, [r0, #146]		@ draw_color
	ldrb	r2, [ip, r1]
	cmp	r0, #1
	it	ls
	orrls	r2, r2, r3
	it	ne
	eorne	r2, r2, r3
	strb	r2, [ip, r1]
9:	bx	lr
8:	push	{r0, r1, r2, lr}	@ makes room for the argument on the stack
	movs	r3, #0
	str	r3, [sp]
	movs	r3, #1
	bl	u8g2_DrawHVLine
	add	sp, sp, #12
	pop	{pc}
	.size	u8g2_DrawPixel, .-u8g2_DrawPixel
