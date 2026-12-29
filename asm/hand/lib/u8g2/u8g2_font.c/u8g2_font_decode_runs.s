@ static int8_t u8g2_font_decode_runs(u8g2_t*, const uint8_t* glyph_data)
@
@ Fonts in the usual format of u8g2: from asset packs and apps.
@ Usual case (not turned, transparent, color 0 or 1, fully visible): the pixels go straight
@ into the frame buffer, without a call for every run. Everything else takes the way of the
@ C version and calls u8g2_font_decode_len, which clips and turns.
@
@ The fast way reads the font 4 bytes at a time, so up to 3 bytes after the glyph are read
@ (and not used).
	.section	.text.u8g2_font_decode_runs,"ax",%progbits
	.align	3
	.syntax unified
	.thumb
	.thumb_func
	.type	u8g2_font_decode_runs, %function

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

	@ Draws all runs of a glyph. \op is orrs for color 1 and bics for color 0.
	@ r0 pixels, font bits		r1 pixels left in the run
	@ r2 column - glyph width, so it is negative and 0 at the end of a line
	@ r3 frame buffer behind the last column of this line
	@ r4 bit of this line, the same in all 4 bytes
	@ r5 glyph data			r6 position in it, in bits
	@ r7 mask for r8		lr mask for r9
	@ r8 length of the gap		r9 length of the line after it
	@ r10 glyph width		fp lines left
	@ ip bits_per_0, and bits_per_0 + bits_per_1 in the second byte
	.macro	glyph_runs op
	.p2align 3
1:	adds	r2, r2, r8		@ skip the gap
	bpl	5f
2:	movs	r1, r9
	beq	4f
3:	ldrb	r0, [r3, r2]
	\op	r0, r0, r4
	strb	r0, [r3, r2]
	adds	r2, r2, #1
	beq	6f
	subs	r1, r1, #1
	bne	3b
4:	lsrs	r1, r6, #3		@ next bit: 1 = the same gap and line again
	ldr	r0, [r5, r1]
	and	r1, r6, #7
	adds	r1, r1, #1
	adds	r6, r6, #1
	lsrs	r0, r0, r1
	bcs	1b
.Lglyph_pair_\op:
	and	r8, r0, r7
	lsrs	r0, r0, ip
	add	r6, r6, ip, lsr #8
	and	r9, r0, lr
	b	1b

5:	adds	r4, r4, r4		@ the gap goes on in the next line
	itt	cs
	addcs	r3, r3, #128		@ next 8 lines
	addcs	r4, r4, #1
	subs	fp, fp, #1
	beq	.Lglyph_end_gap
	subs	r2, r2, r10
	bpl	5b
	b	2b

6:	adds	r4, r4, r4		@ the line goes on in the next line of the glyph
	itt	cs
	addcs	r3, r3, #128
	addcs	r4, r4, #1
	subs	fp, fp, #1
	beq	.Lglyph_end_line
	sub	r2, r2, r10
	subs	r1, r1, #1
	bne	3b
	b	4b
	.endm

	@ Frame: 0-3 argument for u8g2_IsIntersection, 4 rest of a line, 8 u8g2, 12 result
u8g2_font_decode_runs:
	push	{r4, r5, r6, r7, r8, r9, r10, fp, lr}
	sub	sp, sp, #20
	ldr	r3, [r0, #120]		@ bits_per_char_width, _height, _x, _y
	ldrb	r7, [r0, #124]		@ bits_per_delta_x
	mov	r4, r0
	mov	r5, r1
	@ All 5 numbers at once if each has 1 to 8 bits and all of them fit in 32
	sub	r2, r3, #0x01010101
	tst	r2, #0xf8f8f8f8
	bne	.Lglyph_odd_header
	subs	r2, r7, #1
	cmp	r2, #7
	bhi	.Lglyph_odd_header
	movs	r2, #0
	usada8	r8, r3, r2, r7		@ r8 = sum of the 5
	cmp	r8, #32
	bhi	.Lglyph_odd_header
	ldr	r0, [r5]
	movs	r1, #1
	lsl	r2, r1, r3
	subs	r2, r2, #1
	and	r9, r0, r2		@ r9 = width
	lsrs	r0, r0, r3
	lsrs	r3, r3, #8
	lsl	r2, r1, r3
	subs	r2, r2, #1
	and	r6, r0, r2		@ r6 = height
	lsrs	r0, r0, r3
	lsrs	r3, r3, #8
	lsl	r2, r1, r3
	sub	ip, r2, #1
	and	fp, r0, ip
	sub	fp, fp, r2, lsr #1	@ fp = x
	lsrs	r0, r0, r3
	lsrs	r3, r3, #8
	lsl	r2, r1, r3
	sub	ip, r2, #1
	and	r10, r0, ip
	sub	r10, r10, r2, lsr #1	@ r10 = y
	lsrs	r0, r0, r3
	lsl	r2, r1, r7
	subs	r1, r2, #1
	ands	r0, r0, r1
	sub	r0, r0, r2, lsr #1
	str	r0, [sp, #12]		@ distance to the next glyph
	ldrb	r7, [r4, #146]		@ r7 = draw_color
	strb	r9, [r4, #106]
	strb	r6, [r4, #107]
	clz	r2, r7
	lsrs	r2, r2, #5
	strb	r7, [r4, #110]		@ fg_color
	strb	r2, [r4, #111]		@ bg_color, the other one
	sxtb	r9, r9
	sxtb	r6, r6
	cmp	r9, #0
	ble	.Lglyph_no_fast

	@ The place on the screen, and is all of it visible?
	ldrb	r3, [r4, #112]		@ dir
	ldrh	r0, [r4, #100]		@ target_x
	ldrh	r1, [r4, #102]		@ target_y
	cmp	r3, #0
	bne	.Lglyph_no_fast
	cmp	r6, #0
	ble	.Lglyph_no_fast
	add	r2, r10, r6
	rsbs	r2, r2, #0
	sxtab	r1, r1, r2
	add	r0, r0, fp
	uxth	r1, r1			@ r1 = top
	uxth	r0, r0			@ r0 = left
	ldrh	r2, [r4, #76]		@ user_y0
	ldrh	r3, [r4, #78]		@ user_y1
	cmp	r1, r2
	blo	.Lglyph_no_fast
	adds	r2, r1, r6
	cmp	r2, r3
	bhi	.Lglyph_no_fast
	ldrh	r2, [r4, #72]		@ user_x0
	ldrh	r3, [r4, #74]		@ user_x1
	cmp	r0, r2
	blo	.Lglyph_no_fast
	add	r2, r0, r9
	cmp	r2, r3
	bhi	.Lglyph_no_fast

	@ Usual display, buffer and mode?
	ldr	r2, [r4, #48]		@ cb
	movw	r3, #:lower16:u8g2_cb_r0
	movt	r3, #:upper16:u8g2_cb_r0
	cmp	r2, r3
	bne	.Lglyph_no_fast
	ldr	r2, [r4, #44]		@ ll_hvline
	movw	r3, #:lower16:u8g2_ll_hvline_vertical_top_lsb
	movt	r3, #:upper16:u8g2_ll_hvline_vertical_top_lsb
	cmp	r2, r3
	bne	.Lglyph_no_fast
	ldr	r2, [r4]		@ display_info
	ldrb	r3, [r4, #109]		@ is_transparent
	ldrb	r2, [r2, #16]		@ tile_width
	cmp	r3, #0
	beq	.Lglyph_no_fast
	ldrb	r3, [r4, #140]		@ is_page_clip_window_intersection
	cmp	r2, #16
	bne	.Lglyph_no_fast
	cmp	r3, #0
	beq	.Lglyph_no_fast
	cmp	r7, #1
	bhi	.Lglyph_no_fast
	ldrb	r2, [r4, #118]		@ bits_per_0
	ldrb	r3, [r4, #119]		@ bits_per_1
	cmp	r2, #8
	it	ls
	cmpls	r3, #8
	bhi	.Lglyph_no_fast

	strh	r0, [r4, #100]
	strh	r1, [r4, #102]
	str	r4, [sp, #8]
	movs	r7, #1
	lsl	lr, r7, r3
	lsls	r7, r7, r2
	sub	lr, lr, #1
	subs	r7, r7, #1
	add	r3, r3, r2
	orr	ip, r2, r3, lsl #8
	mov	fp, r6			@ lines
	mov	r6, r8			@ bits of the 5 numbers
	mov	r10, r9			@ width
	ldrh	r2, [r4, #62]		@ pixel_curr_row
	ldr	r3, [r4, #52]		@ tile_buf_ptr
	ldrb	r8, [r4, #146]		@ draw_color
	subs	r1, r1, r2
	uxth	r1, r1
	add	r0, r0, r9
	bic	r2, r1, #7
	add	r3, r3, r0
	add	r3, r3, r2, lsl #4	@ 16 bytes for each line of pixels
	and	r1, r1, #7
	mov	r4, #0x01010101
	lsls	r4, r4, r1
	rsb	r2, r10, #0
	lsrs	r1, r6, #3
	ldr	r0, [r5, r1]
	and	r1, r6, #7
	lsrs	r0, r0, r1
	cmp	r8, #0
	beq	.Lglyph_pair_bics
	b	.Lglyph_pair_orrs

	glyph_runs orrs
	glyph_runs bics

.Lglyph_no_fast:
	add	r2, r5, r8, lsr #3
	and	r3, r8, #7
	str	r2, [r4, #96]		@ decode_ptr
	strb	r3, [r4, #108]		@ decode_bit_pos
	b	.Lglyph_header

	@ Behind the last line of the glyph. Fonts end exactly here. If one does not, the rest
	@ is still drawn, below the glyph.
.Lglyph_end_gap:			@ r2 = rest of the gap
	mov	r1, r2
	mov	r2, r9
	b	1f
.Lglyph_end_line:			@ r1 = rest of the line + 1
	subs	r2, r1, #1
	movs	r1, #0
1:	ldr	r4, [sp, #8]
	orrs	r3, r1, r2
	bne	2f
	lsrs	r3, r6, #3
	ldrb	r0, [r5, r3]
	and	r3, r6, #7
	adds	r3, r3, #1
	adds	r6, r6, #1
	lsrs	r0, r0, r3
	bcs	3f
	ldrb	r2, [r4, #107]
	add	r5, r5, r6, lsr #3
	and	r6, r6, #7
	lsls	r2, r2, #8
	str	r5, [r4, #96]		@ decode_ptr
	strb	r6, [r4, #108]		@ decode_bit_pos
	strh	r2, [r4, #104]		@ x = 0, y = height
	ldr	r0, [sp, #12]
	add	sp, sp, #20
	pop	{r4, r5, r6, r7, r8, r9, r10, fp, pc}

3:	mov	r1, r8			@ the same gap and line again
	mov	r2, r9
2:	str	r2, [sp, #4]
	and	r7, r6, #7
	add	r5, r5, r6, lsr #3
	ldrsb	r6, [r4, #107]
	ldrb	r10, [r4, #118]
	ldrb	fp, [r4, #119]
	lsls	r2, r6, #8
	strh	r2, [r4, #104]
	mov	r0, r4
	movs	r2, #0
	bl	u8g2_font_decode_len
	ldr	r1, [sp, #4]
	b	.Lglyph_line

	@ From here on like the C version
.Lglyph_odd_header:
	add	r7, r4, #96
	mov	r0, r4
	mov	r1, r5
	bl	u8g2_font_setup_decode
	ldrb	r1, [r4, #122]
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
	str	r0, [sp, #12]
	ldrsb	r9, [r4, #106]
	ldrsb	r6, [r4, #107]

	@ r4 u8g2, r6 height, r9 width, r10 y, fp x
.Lglyph_header:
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
	ldrb	r10, [r4, #118]		@ r10 = bits_per_0
	ldrb	fp, [r4, #119]		@ fp = bits_per_1
	cmp	r10, #8
	it	ls
	cmpls	fp, #8
	bhi	.Lglyph_odd_pair
	ldr	r5, [r4, #96]		@ r5 = decode_ptr
	ldrb	r7, [r4, #108]		@ r7 = decode_bit_pos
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
	mov	r1, r9
.Lglyph_line:
	mov	r0, r4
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
	str	r5, [r4, #96]
	strb	r7, [r4, #108]
.Lglyph_restore:
	ldrb	r3, [r4, #110]		@ fg_color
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

	@ A broken font with more than 8 bits for a length: read them like the C version
.Lglyph_odd_pair:
	add	r7, r4, #96
1:	mov	r0, r7
	mov	r1, r10
	bl	u8g2_font_decode_get_unsigned_bits
	mov	r8, r0
	mov	r0, r7
	mov	r1, fp
	bl	u8g2_font_decode_get_unsigned_bits
	mov	r9, r0
2:	mov	r0, r4
	mov	r1, r8
	movs	r2, #0
	bl	u8g2_font_decode_len
	mov	r0, r4
	mov	r1, r9
	movs	r2, #1
	bl	u8g2_font_decode_len
	mov	r0, r7
	movs	r1, #1
	bl	u8g2_font_decode_get_unsigned_bits
	cmp	r0, #0
	bne	2b
	ldrsb	r3, [r4, #105]
	cmp	r3, r6
	blt	1b
	b	.Lglyph_restore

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
	.purgem	glyph_runs
	.size	u8g2_font_decode_runs, .-u8g2_font_decode_runs
