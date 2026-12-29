@ Main firmware build of lib/u8g2/u8g2_hvline.c
@ hand-written: u8g2_DrawHVLine u8g2_DrawPixel
@ Made by scripts/asm_firmware.py. Edit asm/hand/ or the C source instead.
	.cpu cortex-m4
	.arch armv7e-m
	.fpu fpv4-sp-d16
	.eabi_attribute 27, 1
	.eabi_attribute 28, 1
	.eabi_attribute 20, 1
	.eabi_attribute 21, 1
	.eabi_attribute 23, 3
	.eabi_attribute 24, 1
	.eabi_attribute 25, 1
	.eabi_attribute 26, 1
	.eabi_attribute 30, 4
	.eabi_attribute 34, 1
	.eabi_attribute 18, 4
	.file	"u8g2_hvline.c"
	.text
	.section	.text.u8g2_draw_hv_line_2dir,"ax",%progbits
	.align	1
	.global	u8g2_draw_hv_line_2dir
	.syntax unified
	.thumb
	.thumb_func
	.type	u8g2_draw_hv_line_2dir, %function
u8g2_draw_hv_line_2dir:
	@ args = 4, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	push	{r4, r5, r6}
	ldrh	r6, [r0, #62]
	ldr	r4, [r0, #44]
	ldrb	r5, [sp, #12]	@ zero_extendqisi2
	str	r5, [sp, #12]
	subs	r2, r2, r6
	mov	ip, r4
	uxth	r2, r2
	pop	{r4, r5, r6}
	bx	ip	@ indirect register sibling call
	.size	u8g2_draw_hv_line_2dir, .-u8g2_draw_hv_line_2dir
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
	.section	.text.u8g2_DrawHLine,"ax",%progbits
	.align	1
	.global	u8g2_DrawHLine
	.syntax unified
	.thumb
	.thumb_func
	.type	u8g2_DrawHLine, %function
u8g2_DrawHLine:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r4, lr}
	movs	r4, #0
	str	r4, [sp]
	bl	u8g2_DrawHVLine
	add	sp, sp, #8
	@ sp needed
	pop	{r4, pc}
	.size	u8g2_DrawHLine, .-u8g2_DrawHLine
	.section	.text.u8g2_DrawVLine,"ax",%progbits
	.align	1
	.global	u8g2_DrawVLine
	.syntax unified
	.thumb
	.thumb_func
	.type	u8g2_DrawVLine, %function
u8g2_DrawVLine:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r4, lr}
	movs	r4, #1
	str	r4, [sp]
	bl	u8g2_DrawHVLine
	add	sp, sp, #8
	@ sp needed
	pop	{r4, pc}
	.size	u8g2_DrawVLine, .-u8g2_DrawVLine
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
	.section	.text.u8g2_SetDrawColor,"ax",%progbits
	.align	1
	.global	u8g2_SetDrawColor
	.syntax unified
	.thumb
	.thumb_func
	.type	u8g2_SetDrawColor, %function
u8g2_SetDrawColor:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	cmp	r1, #3
	it	cs
	movcs	r1, #1
	strb	r1, [r0, #146]
	bx	lr
	.size	u8g2_SetDrawColor, .-u8g2_SetDrawColor
