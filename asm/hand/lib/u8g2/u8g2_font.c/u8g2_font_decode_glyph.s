@ int8_t u8g2_font_decode_glyph(u8g2_t*, const uint8_t* glyph_data)
@
@ The start is what the compiler makes. The loop reads its bits here instead of with
@ calls, and skips transparent background without a call.
	.section	.text.u8g2_font_decode_glyph,"ax",%progbits
	.align	2
	.global	u8g2_font_decode_glyph
	.syntax unified
	.thumb
	.thumb_func
	.type	u8g2_font_decode_glyph, %function

	@ \d = next \cnt bits (up to 8)
	.macro	glyph_bits d, cnt
	ldrh	r0, [r5]
	mov	r1, #-1
	lsrs	r0, r0, r7
	add	r7, r7, \cnt
	lsl	r1, r1, \cnt
	add	r5, r5, r7, lsr #3
	bic	\d, r0, r1
	and	r7, r7, #7
	.endm

u8g2_font_decode_glyph:
	push	{r4, r5, r6, r7, r8, r9, r10, fp, lr}
	mov	r4, r0
	sub	sp, sp, #20
	add	r7, r0, #96
	bl	u8g2_font_setup_decode
	ldrb	r1, [r4, #122]
	ldrsb	r6, [r4, #107]
	mov	r0, r7
	bl	u8g2_font_decode_get_signed_bits
	ldrb	r1, [r4, #123]
	mov	fp, r0
	mov	r0, r7
	bl	u8g2_font_decode_get_signed_bits
	ldrb	r1, [r4, #124]
	mov	r10, r0
	mov	r0, r7
	bl	u8g2_font_decode_get_signed_bits
	ldrsb	r9, [r4, #106]
	str	r0, [sp, #12]
	cmp	r9, #0
	ble	.Lglyph_0
	add	r10, r10, r6
	ldrb	r8, [r4, #112]
	ldrh	r0, [r4, #100]
	rsb	r10, r10, #0
	sxtb	r10, r10
	mov	r3, r8
	mov	r2, r10
	mov	r1, fp
	bl	u8g2_add_vector_x
	mov	r2, r10
	strh	r0, [r4, #100]
	mov	r5, r0
	mov	r3, r8
	ldrh	r0, [r4, #102]
	mov	r1, fp
	bl	u8g2_add_vector_y
	mov	r2, r0
	strh	r0, [r4, #102]
	cmp	r8, #3
	bhi	.Lglyph_7
	tbb	[pc, r8]
.Lglyph_3:
	.byte	(.Lglyph_6-.Lglyph_3)/2
	.byte	(.Lglyph_5-.Lglyph_3)/2
	.byte	(.Lglyph_4-.Lglyph_3)/2
	.byte	(.Lglyph_2-.Lglyph_3)/2
	.p2align 1
.Lglyph_6:
	add	r3, r5, r9
	adds	r1, r0, r6
	uxth	r3, r3
	uxth	r1, r1
.Lglyph_1:
	str	r1, [sp]
	mov	r0, r4
	mov	r1, r5
	bl	u8g2_IsIntersection
	cmp	r0, #0
	beq	.Lglyph_0
	movs	r3, #0
	strh	r3, [r4, #104]		@ x and y inside the glyph = 0
	ldr	r5, [r4, #96]		@ r5 = decode_ptr
	ldrb	r7, [r4, #108]		@ r7 = decode_bit_pos
	ldrb	r10, [r4, #118]		@ r10 = bits_per_0
	ldrb	fp, [r4, #119]		@ fp = bits_per_1
.Lglyph_pair:
	glyph_bits r8, r10
	glyph_bits r9, fp
.Lglyph_repeat:
	ldrb	r0, [r4, #109]		@ is_transparent
	cbz	r0, .Lglyph_background
	mov	r1, r8			@ skip r8 pixels
	ldrb	r2, [r4, #104]
	ldrb	r3, [r4, #106]		@ glyph_width
	subs	r0, r3, r2
	cmp	r1, r0
	blo	2f
	ldrb	r2, [r4, #105]
1:	subs	r1, r1, r0
	adds	r2, r2, #1
	mov	r0, r3
	cmp	r1, r0
	bhs	1b
	strb	r2, [r4, #105]
	movs	r2, #0
2:	add	r2, r2, r1
	strb	r2, [r4, #104]
.Lglyph_foreground:
	mov	r0, r4
	mov	r1, r9
	movs	r2, #1
	bl	u8g2_font_decode_len
	ldrb	r0, [r5]
	lsrs	r0, r0, r7
	adds	r7, r7, #1
	add	r5, r5, r7, lsr #3
	and	r7, r7, #7
	lsls	r0, r0, #31
	bne	.Lglyph_repeat
	ldrsb	r3, [r4, #105]
	cmp	r3, r6
	blt	.Lglyph_pair
	ldrb	r3, [r4, #110]		@ fg_color
	str	r5, [r4, #96]
	strb	r7, [r4, #108]
	strb	r3, [r4, #146]		@ draw_color
.Lglyph_0:
	ldr	r0, [sp, #12]
	add	sp, sp, #20
	pop	{r4, r5, r6, r7, r8, r9, r10, fp, pc}
.Lglyph_background:
	mov	r0, r4
	mov	r1, r8
	movs	r2, #0
	bl	u8g2_font_decode_len
	b	.Lglyph_foreground
.Lglyph_5:
	rsb	r0, r6, #1
	adds	r3, r5, #1
	add	r0, r0, r5
	add	r1, r2, r9
	uxth	r3, r3
	uxth	r1, r1
	uxth	r5, r0
	b	.Lglyph_1
.Lglyph_4:
	rsb	r9, r9, #1
	rsb	r0, r6, #1
	adds	r3, r5, #1
	adds	r1, r2, #1
	add	r9, r9, r5
	add	r0, r0, r2
	uxth	r3, r3
	uxth	r1, r1
	uxth	r2, r0
	uxth	r5, r9
	b	.Lglyph_1
.Lglyph_2:
	rsb	r9, r9, #1
	adds	r3, r5, r6
	add	r9, r9, r0
	adds	r1, r0, #1
	uxth	r3, r3
	uxth	r1, r1
	uxth	r2, r9
	b	.Lglyph_1
.Lglyph_7:
	mov	r1, r0
	mov	r3, r5
	b	.Lglyph_1
	.purgem	glyph_bits
	.size	u8g2_font_decode_glyph, .-u8g2_font_decode_glyph
