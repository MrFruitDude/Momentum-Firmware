@ void u8g2_font_decode_len(u8g2_t*, uint8_t len, uint8_t is_foreground)
@
@ Transparent background only moves the position. Nothing is called for it.
	.section	.text.u8g2_font_decode_len,"ax",%progbits
	.align	2
	.global	u8g2_font_decode_len
	.syntax unified
	.thumb
	.thumb_func
	.type	u8g2_font_decode_len, %function
u8g2_font_decode_len:
	push	{r4, r5, r6, r7, r8, r9, r10, lr}
	mov	r4, r0
	mov	r5, r1			@ r5 = pixels left
	ldrb	r6, [r0, #104]		@ r6 = x inside the glyph
	ldrb	r7, [r0, #105]		@ r7 = y inside the glyph
	ldrb	r8, [r0, #106]		@ r8 = glyph width
	cbz	r2, 7f
	ldrb	r3, [r0, #110]		@ fg_color
1:	strb	r3, [r0, #146]		@ draw_color
	ldrb	r9, [r0, #112]		@ r9 = dir
	sub	sp, sp, #8

2:	sub	r10, r8, r6
	uxtb	r10, r10		@ r10 = pixels to the right edge
	cmp	r5, r10
	ite	lo
	movlo	r3, r5
	movhs	r3, r10
	ldrh	r1, [r4, #100]		@ target_x
	ldrh	r2, [r4, #102]		@ target_y
	cmp	r9, #0
	bne	4f
	sxtab	r1, r1, r6
	sxtab	r2, r2, r7
3:	uxth	r1, r1
	uxth	r2, r2
	mov	r0, r4
	str	r9, [sp]		@ again each time, the callee may change it
	bl	u8g2_DrawHVLine
	cmp	r5, r10
	blo	6f
	sub	r5, r5, r10
	movs	r6, #0
	adds	r7, r7, #1
	uxtb	r7, r7
	b	2b

4:	sxtb	r0, r6
	sxtb	ip, r7
	cmp	r9, #2
	beq	5f
	itete	lo
	sublo	r1, r1, ip		@ 1
	addhs	r1, r1, ip		@ 3
	addlo	r2, r2, r0
	subhs	r2, r2, r0
	b	3b
5:	subs	r1, r1, r0
	sub	r2, r2, ip
	b	3b

6:	add	sp, sp, #8
	b	9f

7:	ldrb	r2, [r0, #109]		@ is_transparent
	ldrb	r3, [r0, #111]		@ bg_color
	cmp	r2, #0
	beq	1b
8:	sub	r3, r8, r6
	uxtb	r3, r3
	cmp	r5, r3
	blo	9f
	subs	r5, r5, r3
	movs	r6, #0
	adds	r7, r7, #1
	b	8b

9:	add	r6, r6, r5
	strb	r6, [r4, #104]
	strb	r7, [r4, #105]
	pop	{r4, r5, r6, r7, r8, r9, r10, pc}
	.size	u8g2_font_decode_len, .-u8g2_font_decode_len
