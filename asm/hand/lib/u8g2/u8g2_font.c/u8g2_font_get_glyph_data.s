@ const uint8_t* u8g2_font_get_glyph_data(u8g2_t*, uint16_t encoding)
@
@ The fonts of the firmware have a table with the place of each character. Other fonts are
@ searched like in the C version.
	.section	.text.u8g2_font_get_glyph_data,"ax",%progbits
	.align	2
	.global	u8g2_font_get_glyph_data
	.syntax unified
	.thumb
	.thumb_func
	.type	u8g2_font_get_glyph_data, %function
u8g2_font_get_glyph_data:
	ldrsb	r2, [r0, #117]		@ bbx_mode, bit 7: stored as columns
	ldr	r3, [r0, #88]		@ r3 = font
	cmp	r2, #0
	bge	.Lfind_search
	ldrb	r2, [r3, #2]		@ entries in the table
	subs	r1, r1, #32
	cmp	r1, r2
	bhs	.Lfind_none
	add	r2, r3, r1, lsl #1
	ldrh	r0, [r2, #23]		@ place in the font, 0 = not there
	cbz	r0, 1f
	add	r0, r0, r3
1:	bx	lr

	@ Every glyph starts with the character and the size (up to 255) or
	@ the character (2 bytes, high one first) and the size (above 255)
.Lfind_search:
	adds	r3, r3, #23		@ r3 = glyph
	cmp	r1, #255
	bhi	.Lfind_unicode
	cmp	r1, #96
	ite	hi
	ldrhhi	r2, [r0, #136]		@ start_pos_lower_a
	ldrhls	r2, [r0, #134]		@ start_pos_upper_A
	cmp	r1, #64
	it	ls
	movls	r2, #0
	lsls	r2, r2, #8
1:	add	r3, r3, r2, lsr #8	@ next glyph
	ldrh	r2, [r3]
	cmp	r2, #256
	blo	.Lfind_none		@ size 0: end of the list
	uxtb	r0, r2
	cmp	r0, r1
	bne	1b
	adds	r0, r3, #2
	bx	lr
.Lfind_none:
	movs	r0, #0
	bx	lr

.Lfind_unicode:
	ldrh	r2, [r0, #138]		@ start_pos_unicode
	add	r3, r3, r2
	mov	r2, r3			@ r2 = table: distance to the next part, last character in it
1:	ldr	ip, [r2], #4
	rev	ip, ip
	add	r3, r3, ip, lsr #16
	uxth	ip, ip
	cmp	ip, r1
	blo	1b
	b	3f
2:	ldrb	r2, [r3, #2]
	add	r3, r3, r2
3:	ldrh	r2, [r3]
	cmp	r2, #0
	beq	.Lfind_none
	rev16	r2, r2
	cmp	r2, r1
	bne	2b
	adds	r0, r3, #3
	bx	lr
	.size	u8g2_font_get_glyph_data, .-u8g2_font_get_glyph_data
