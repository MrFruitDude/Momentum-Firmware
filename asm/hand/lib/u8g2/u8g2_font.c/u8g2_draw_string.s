@ static uint16_t u8g2_draw_string(u8g2_t*, uint16_t x, uint16_t y, const char*)
@
@ Text from left to right, UTF-8 and with y at the baseline does the work of u8g2_DrawGlyph
@ here and takes plain characters without a call to next_cb. Everything else goes like in C.
	.section	.text.u8g2_draw_string,"ax",%progbits
	.align	2
	.syntax unified
	.thumb
	.thumb_func
	.type	u8g2_draw_string, %function
	@ r4 x, r5 y, r6 string, r7 u8g2, r8 sum
u8g2_draw_string:
	push	{r4, r5, r6, r7, r8, r9, r10, lr}
	mov	r7, r0
	mov	r4, r1
	mov	r5, r2
	mov	r6, r3
	mov	r8, #0
	strb	r8, [r0, #38]		@ utf8_state
	ldr	r0, [r7, #4]		@ next_cb
	movw	r2, #:lower16:u8x8_utf8_next
	movt	r2, #:upper16:u8x8_utf8_next
	cmp	r0, r2
	bne	6f
	ldr	r0, [r7, #92]		@ font_calc_vref
	movw	r2, #:lower16:u8g2_font_calc_vref_font
	movt	r2, #:upper16:u8g2_font_calc_vref_font
	cmp	r0, r2
	bne	6f
	ldrb	r0, [r7, #112]		@ dir
	cbnz	r0, 6f

1:	ldrb	r1, [r6], #1
	sub	r0, r1, #11
	cmp	r0, #116
	bhi	4f			@ not 11 to 127
2:	strh	r4, [r7, #100]		@ target_x
	strh	r5, [r7, #102]		@ target_y
	mov	r0, r7
	bl	u8g2_font_get_glyph_data
	cmp	r0, #0
	beq	1b
	mov	r1, r0
	mov	r0, r7
	bl	u8g2_font_decode_glyph
	add	r4, r4, r0
	add	r8, r8, r0
	uxth	r4, r4
	b	1b
3:	ldrb	r1, [r6], #1		@ inside a longer character
4:	mov	r0, r7
	bl	u8x8_utf8_next
	mov	r1, r0
	movw	r2, #0xfffe
	cmp	r0, r2
	blo	2b
	beq	3b
5:	uxth	r0, r8
	pop	{r4, r5, r6, r7, r8, r9, r10, pc}

6:	ldr	r3, [r7, #4]
	ldrb	r1, [r6], #1
	mov	r0, r7
	blx	r3
	mov	r3, r0
	movw	r2, #0xfffe
	cmp	r0, r2
	beq	6b
	bhi	5b
	mov	r2, r5
	mov	r1, r4
	mov	r0, r7
	bl	u8g2_DrawGlyph
	add	r8, r8, r0
	ldrb	r3, [r7, #112]
	cmp	r3, #3
	bhi	6b
	tbb	[pc, r3]
7:	.byte	(10f-7b)/2, (11f-7b)/2, (12f-7b)/2, (13f-7b)/2
10:	add	r4, r4, r0
	uxth	r4, r4
	b	6b
11:	add	r5, r5, r0
	uxth	r5, r5
	b	6b
12:	subs	r4, r4, r0
	uxth	r4, r4
	b	6b
13:	subs	r5, r5, r0
	uxth	r5, r5
	b	6b
	.size	u8g2_draw_string, .-u8g2_draw_string
