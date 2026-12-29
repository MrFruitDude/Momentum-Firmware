@ void u8g2_DrawBox(u8g2_t*, uint16_t x, uint16_t y, uint16_t w, uint16_t h)
@
@ Display not turned: clips the box once and fills up to 8 lines at a time.
@ Everything else: line by line like the C version.
@ The frame buffer always has 128 bytes for 8 lines, see u8g2_DrawPixel.
	.section	.text.u8g2_DrawBox,"ax",%progbits
	.align	2
	.global	u8g2_DrawBox
	.syntax unified
	.thumb
	.thumb_func
	.type	u8g2_DrawBox, %function
u8g2_DrawBox:
	push	{r4, r5, r6, r7, r8, lr}
	ldrh	r8, [sp, #24]		@ h
	ldr	r4, [r0, #48]		@ cb
	movw	r5, #:lower16:u8g2_cb_r0
	movt	r5, #:upper16:u8g2_cb_r0
	cmp	r4, r5
	bne	.Lbox_lines
	ldrh	r5, [r0, #74]		@ user_x1
	ldrh	r7, [r0, #78]		@ user_y1
	@ Below 0x8000 a place above 0x7fff can only mean left of or above 0
	orr	r4, r5, r7
	orrs	r4, r4, r3
	orr	r4, r4, r8
	lsrs	r4, r4, #15
	bne	.Lbox_lines
	ldrh	r4, [r0, #72]		@ user_x0
	ldrh	r6, [r0, #76]		@ user_y0
	sxth	r1, r1
	sxth	r2, r2
	add	r3, r3, r1		@ end
	add	r8, r8, r2
	cmp	r1, r4
	it	lt
	movlt	r1, r4
	cmp	r3, r5
	it	gt
	movgt	r3, r5
	subs	r3, r3, r1		@ r3 = columns
	ble	.Lbox_done
	cmp	r2, r6
	it	lt
	movlt	r2, r6
	cmp	r8, r7
	it	gt
	movgt	r8, r7
	subs	r8, r8, r2		@ r8 = lines left
	ble	.Lbox_done

	ldr	r6, [r0, #52]		@ tile_buf_ptr
	bic	r4, r2, #7
	add	r1, r1, r6
	add	r1, r1, r4, lsl #4	@ r1 = first byte
	and	r2, r2, #7		@ r2 = first bit
	ldrb	r0, [r0, #146]		@ draw_color

	@ Every byte becomes (byte | r5) ^ r6. Color 0 uses both, 1 only or, 2 only xor.
1:	add	r7, r2, r8		@ end bit
	movs	r4, #255
	lsls	r4, r4, r2
	cmp	r7, #8
	ittt	lo
	movlo	r5, #-1
	lsllo	r5, r5, r7
	biclo	r4, r4, r5
	uxtb	r4, r4
	orr	r4, r4, r4, lsl #8
	orr	r4, r4, r4, lsl #16
	mov	r5, r4
	mov	r6, r4
	cmp	r0, #1
	it	hi
	movhi	r5, #0
	it	eq
	moveq	r6, #0
	mov	r7, r1
	subs	ip, r3, #4
	blo	3f
	.p2align 3
2:	ldr	r4, [r7]
	orrs	r4, r4, r5
	eors	r4, r4, r6
	str	r4, [r7], #4
	subs	ip, ip, #4
	bhs	2b
3:	adds	ip, ip, #4
	beq	5f
4:	ldrb	r4, [r7]
	orrs	r4, r4, r5
	eors	r4, r4, r6
	strb	r4, [r7], #1
	subs	ip, ip, #1
	bne	4b
5:	adds	r1, r1, #128		@ the next 8 lines
	rsb	r2, r2, #8
	subs	r8, r8, r2
	mov	r2, #0
	bhi	1b
.Lbox_done:
	pop	{r4, r5, r6, r7, r8, pc}

.Lbox_lines:
	sub	sp, sp, #8
	mov	r4, r0
	mov	r5, r1
	mov	r6, r2
	mov	r7, r3
	add	r3, r1, r3
	add	r8, r8, r2
	uxth	r3, r3
	uxth	r8, r8			@ r8 = y behind the box
	str	r8, [sp]
	bl	u8g2_IsIntersection
	cbz	r0, 7f
6:	cmp	r6, r8
	beq	7f
	movs	r0, #0
	str	r0, [sp]		@ again each time, the callee may change it
	mov	r0, r4
	mov	r1, r5
	mov	r2, r6
	mov	r3, r7
	bl	u8g2_DrawHVLine
	adds	r6, r6, #1
	uxth	r6, r6
	b	6b
7:	add	sp, sp, #8
	pop	{r4, r5, r6, r7, r8, pc}
	.size	u8g2_DrawBox, .-u8g2_DrawBox
