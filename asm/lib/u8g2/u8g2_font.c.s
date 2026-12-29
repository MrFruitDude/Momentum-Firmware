@ Main firmware build of lib/u8g2/u8g2_font.c
@ hand-written: u8g2_GetGlyphWidth u8g2_draw_string u8g2_font_decode_get_unsigned_bits u8g2_font_decode_glyph u8g2_font_decode_len u8g2_font_decode_runs u8g2_font_get_glyph_data u8g2_string_width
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
	.file	"u8g2_font.c"
	.text
	.section	.text.u8g2_font_get_word,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	u8g2_font_get_word, %function
u8g2_font_get_word:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	ldrh	r0, [r0, r1]	@ unaligned
	rev16	r0, r0
	uxth	r0, r0
	bx	lr
	.size	u8g2_font_get_word, .-u8g2_font_get_word
	.section	.text.u8g2_font_calc_vref_font,"ax",%progbits
	.align	1
	.global	u8g2_font_calc_vref_font
	.syntax unified
	.thumb
	.thumb_func
	.type	u8g2_font_calc_vref_font, %function
u8g2_font_calc_vref_font:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	movs	r0, #0
	bx	lr
	.size	u8g2_font_calc_vref_font, .-u8g2_font_calc_vref_font
	.section	.text.u8g2_font_calc_vref_bottom,"ax",%progbits
	.align	1
	.global	u8g2_font_calc_vref_bottom
	.syntax unified
	.thumb
	.thumb_func
	.type	u8g2_font_calc_vref_bottom, %function
u8g2_font_calc_vref_bottom:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	ldrsb	r0, [r0, #143]
	uxth	r0, r0
	bx	lr
	.size	u8g2_font_calc_vref_bottom, .-u8g2_font_calc_vref_bottom
	.section	.text.u8g2_font_calc_vref_top,"ax",%progbits
	.align	1
	.global	u8g2_font_calc_vref_top
	.syntax unified
	.thumb
	.thumb_func
	.type	u8g2_font_calc_vref_top, %function
u8g2_font_calc_vref_top:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	ldrsb	r0, [r0, #142]
	adds	r0, r0, #1
	uxth	r0, r0
	bx	lr
	.size	u8g2_font_calc_vref_top, .-u8g2_font_calc_vref_top
	.section	.text.u8g2_font_calc_vref_center,"ax",%progbits
	.align	1
	.global	u8g2_font_calc_vref_center
	.syntax unified
	.thumb
	.thumb_func
	.type	u8g2_font_calc_vref_center, %function
u8g2_font_calc_vref_center:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	ldrb	r3, [r0, #143]	@ zero_extendqisi2
	ldrb	r2, [r0, #142]	@ zero_extendqisi2
	subs	r2, r2, r3
	ubfx	r1, r2, #7, #1
	sxtab	r2, r1, r2
	add	r0, r3, r2, asr #1
	sxtb	r0, r0
	uxth	r0, r0
	bx	lr
	.size	u8g2_font_calc_vref_center, .-u8g2_font_calc_vref_center
	.section	.text.u8g2_read_font_info,"ax",%progbits
	.align	1
	.global	u8g2_read_font_info
	.syntax unified
	.thumb
	.thumb_func
	.type	u8g2_read_font_info, %function
u8g2_read_font_info:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, lr}
	ldrb	r3, [r1]	@ zero_extendqisi2
	strb	r3, [r0]
	ldrb	r3, [r1, #1]	@ zero_extendqisi2
	strb	r3, [r0, #1]
	ldrb	r3, [r1, #2]	@ zero_extendqisi2
	strb	r3, [r0, #2]
	ldrb	r3, [r1, #3]	@ zero_extendqisi2
	strb	r3, [r0, #3]
	ldrb	r3, [r1, #4]	@ zero_extendqisi2
	strb	r3, [r0, #4]
	ldrb	r3, [r1, #5]	@ zero_extendqisi2
	strb	r3, [r0, #5]
	ldrb	r3, [r1, #6]	@ zero_extendqisi2
	strb	r3, [r0, #6]
	ldrb	r3, [r1, #7]	@ zero_extendqisi2
	strb	r3, [r0, #7]
	ldrb	r3, [r1, #8]	@ zero_extendqisi2
	strb	r3, [r0, #8]
	ldrb	r3, [r1, #9]	@ zero_extendqisi2
	strb	r3, [r0, #9]
	ldrb	r3, [r1, #10]	@ zero_extendqisi2
	strb	r3, [r0, #10]
	ldrb	r3, [r1, #11]	@ zero_extendqisi2
	strb	r3, [r0, #11]
	ldrb	r3, [r1, #12]	@ zero_extendqisi2
	strb	r3, [r0, #12]
	ldrb	r3, [r1, #13]	@ zero_extendqisi2
	strb	r3, [r0, #13]
	ldrb	r3, [r1, #14]	@ zero_extendqisi2
	strb	r3, [r0, #14]
	ldrb	r3, [r1, #15]	@ zero_extendqisi2
	strb	r3, [r0, #15]
	mov	r5, r1
	ldrb	r3, [r1, #16]	@ zero_extendqisi2
	strb	r3, [r0, #16]
	mov	r4, r0
	movs	r1, #17
	mov	r0, r5
	bl	u8g2_font_get_word
	movs	r1, #19
	strh	r0, [r4, #18]	@ movhi
	mov	r0, r5
	bl	u8g2_font_get_word
	movs	r1, #21
	strh	r0, [r4, #20]	@ movhi
	mov	r0, r5
	bl	u8g2_font_get_word
	strh	r0, [r4, #22]	@ movhi
	pop	{r3, r4, r5, pc}
	.size	u8g2_read_font_info, .-u8g2_read_font_info
	.section	.text.u8g2_GetFontSize,"ax",%progbits
	.align	1
	.global	u8g2_GetFontSize
	.syntax unified
	.thumb
	.thumb_func
	.type	u8g2_GetFontSize, %function
u8g2_GetFontSize:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, lr}
	mov	r5, r0
	add	r3, r0, #23
.L9:
	ldrb	r1, [r3, #1]	@ zero_extendqisi2
	cbz	r1, .L8
	add	r3, r3, r1
	b	.L9
.L8:
	adds	r4, r3, #2
	mov	r0, r4
	bl	u8g2_font_get_word
	adds	r3, r4, r0
.L11:
	ldrh	r2, [r3]	@ unaligned
	cbz	r2, .L10
	ldrb	r2, [r3, #2]	@ zero_extendqisi2
	add	r3, r3, r2
	b	.L11
.L10:
	subs	r0, r3, r5
	adds	r0, r0, #2
	pop	{r3, r4, r5, pc}
	.size	u8g2_GetFontSize, .-u8g2_GetFontSize
	.section	.text.u8g2_GetFontBBXWidth,"ax",%progbits
	.align	1
	.global	u8g2_GetFontBBXWidth
	.syntax unified
	.thumb
	.thumb_func
	.type	u8g2_GetFontBBXWidth, %function
u8g2_GetFontBBXWidth:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	ldrb	r0, [r0, #125]	@ zero_extendqisi2
	bx	lr
	.size	u8g2_GetFontBBXWidth, .-u8g2_GetFontBBXWidth
	.section	.text.u8g2_GetFontBBXHeight,"ax",%progbits
	.align	1
	.global	u8g2_GetFontBBXHeight
	.syntax unified
	.thumb
	.thumb_func
	.type	u8g2_GetFontBBXHeight, %function
u8g2_GetFontBBXHeight:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	ldrb	r0, [r0, #126]	@ zero_extendqisi2
	bx	lr
	.size	u8g2_GetFontBBXHeight, .-u8g2_GetFontBBXHeight
	.section	.text.u8g2_GetFontBBXOffX,"ax",%progbits
	.align	1
	.global	u8g2_GetFontBBXOffX
	.syntax unified
	.thumb
	.thumb_func
	.type	u8g2_GetFontBBXOffX, %function
u8g2_GetFontBBXOffX:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	ldrsb	r0, [r0, #127]
	bx	lr
	.size	u8g2_GetFontBBXOffX, .-u8g2_GetFontBBXOffX
	.section	.text.u8g2_GetFontBBXOffY,"ax",%progbits
	.align	1
	.global	u8g2_GetFontBBXOffY
	.syntax unified
	.thumb
	.thumb_func
	.type	u8g2_GetFontBBXOffY, %function
u8g2_GetFontBBXOffY:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	ldrsb	r0, [r0, #128]
	bx	lr
	.size	u8g2_GetFontBBXOffY, .-u8g2_GetFontBBXOffY
	.section	.text.u8g2_GetFontCapitalAHeight,"ax",%progbits
	.align	1
	.global	u8g2_GetFontCapitalAHeight
	.syntax unified
	.thumb
	.thumb_func
	.type	u8g2_GetFontCapitalAHeight, %function
u8g2_GetFontCapitalAHeight:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	ldrb	r0, [r0, #129]	@ zero_extendqisi2
	bx	lr
	.size	u8g2_GetFontCapitalAHeight, .-u8g2_GetFontCapitalAHeight
@ uint8_t u8g2_font_decode_get_unsigned_bits(u8g2_font_decode_t*, uint8_t cnt)
	.section	.text.u8g2_font_decode_get_unsigned_bits,"ax",%progbits
	.align	2
	.global	u8g2_font_decode_get_unsigned_bits
	.syntax unified
	.thumb
	.thumb_func
	.type	u8g2_font_decode_get_unsigned_bits, %function
u8g2_font_decode_get_unsigned_bits:
	push	{r4, lr}
	ldr	r2, [r0]		@ decode_ptr
	ldrb	r4, [r0, #12]		@ decode_bit_pos
	ldrb	r3, [r2]
	lsrs	r3, r3, r4
	add	r4, r4, r1
	uxtb	r4, r4			@ r4 = bit position after this
	cmp	r4, #8
	bhs	2f
1:	strb	r4, [r0, #12]
	mov	r0, #-1
	lsls	r0, r0, r1
	bic	r0, r3, r0
	uxtb	r0, r0
	pop	{r4, pc}
2:	ldrb	ip, [r2, #1]!
	str	r2, [r0]
	subs	r4, r4, #8		@ cnt - r4 = bits that came from the first byte
	subs	r2, r1, r4
	lsl	ip, ip, r2
	orr	r3, r3, ip
	b	1b
	.size	u8g2_font_decode_get_unsigned_bits, .-u8g2_font_decode_get_unsigned_bits
	.section	.text.u8g2_font_setup_decode,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	u8g2_font_setup_decode, %function
u8g2_font_setup_decode:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, lr}
	movs	r3, #0
	add	r5, r0, #96
	mov	r4, r0
	strb	r3, [r0, #108]
	str	r1, [r0, #96]
	ldrb	r1, [r0, #120]	@ zero_extendqisi2
	mov	r0, r5
	bl	u8g2_font_decode_get_unsigned_bits
	ldrb	r1, [r4, #121]	@ zero_extendqisi2
	strb	r0, [r4, #106]
	mov	r0, r5
	bl	u8g2_font_decode_get_unsigned_bits
	ldrb	r3, [r4, #146]	@ zero_extendqisi2
	strb	r3, [r4, #110]
	clz	r3, r3
	lsrs	r3, r3, #5
	strb	r0, [r4, #107]
	strb	r3, [r4, #111]
	pop	{r3, r4, r5, pc}
	.size	u8g2_font_setup_decode, .-u8g2_font_setup_decode
	.section	.text.u8g2_font_decode_get_signed_bits,"ax",%progbits
	.align	1
	.global	u8g2_font_decode_get_signed_bits
	.syntax unified
	.thumb
	.thumb_func
	.type	u8g2_font_decode_get_signed_bits, %function
u8g2_font_decode_get_signed_bits:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	mov	r4, r1
	subs	r4, r4, #1
	bl	u8g2_font_decode_get_unsigned_bits
	uxtb	r4, r4
	movs	r3, #1
	lsls	r3, r3, r4
	subs	r0, r0, r3
	sxtb	r0, r0
	pop	{r4, pc}
	.size	u8g2_font_decode_get_signed_bits, .-u8g2_font_decode_get_signed_bits
	.section	.text.u8g2_add_vector_y,"ax",%progbits
	.align	1
	.global	u8g2_add_vector_y
	.syntax unified
	.thumb
	.thumb_func
	.type	u8g2_add_vector_y, %function
u8g2_add_vector_y:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	cmp	r3, #1
	beq	.L23
	cmp	r3, #2
	beq	.L24
	cbnz	r3, .L25
	add	r0, r0, r2
.L27:
	uxth	r0, r0
	bx	lr
.L23:
	add	r0, r0, r1
	b	.L27
.L24:
	subs	r0, r0, r2
	b	.L27
.L25:
	subs	r0, r0, r1
	b	.L27
	.size	u8g2_add_vector_y, .-u8g2_add_vector_y
	.section	.text.u8g2_add_vector_x,"ax",%progbits
	.align	1
	.global	u8g2_add_vector_x
	.syntax unified
	.thumb
	.thumb_func
	.type	u8g2_add_vector_x, %function
u8g2_add_vector_x:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	cmp	r3, #1
	beq	.L29
	cmp	r3, #2
	beq	.L30
	cbnz	r3, .L31
	add	r0, r0, r1
.L33:
	uxth	r0, r0
	bx	lr
.L29:
	subs	r0, r0, r2
	b	.L33
.L30:
	subs	r0, r0, r1
	b	.L33
.L31:
	add	r0, r0, r2
	b	.L33
	.size	u8g2_add_vector_x, .-u8g2_add_vector_x
	.section	.text.u8g2_font_draw_columns,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	u8g2_font_draw_columns, %function
u8g2_font_draw_columns:
	@ args = 0, pretend = 0, frame = 40
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, r8, r9, r10, fp, lr}
	mov	r5, r1
	ldrb	r9, [r1, #2]	@ zero_extendqisi2
	ldrb	r3, [r1, #1]	@ zero_extendqisi2
	ldrb	r6, [r5], #3	@ zero_extendqisi2
	lsl	r9, r9, #16
	orr	r9, r9, r3, lsl #8
	sub	sp, sp, #52
	orr	r3, r9, r6
	str	r3, [sp, #32]
	lsrs	r3, r6, #4
	ubfx	r8, r9, #18, #3
	str	r3, [sp, #24]
	ldrb	r3, [r0, #112]	@ zero_extendqisi2
	add	r6, r8, r6, lsr #4
	ubfx	r10, r9, #8, #5
	mov	r7, r0
	subs	r6, r6, #1
	ubfx	r9, r9, #13, #5
	cbz	r3, .L35
.L38:
	mov	r0, r10
.L37:
	sub	r3, r0, r9
	str	r3, [sp, #40]
	add	r3, r8, #-1
	mov	r4, r0
	str	r3, [sp, #20]
.L36:
	ldr	r3, [sp, #40]
	cmp	r4, #0
	sub	r3, r3, r4
	str	r3, [sp, #28]
	bgt	.L43
	ldr	r3, [sp, #32]
	and	r0, r3, #15
	add	sp, sp, #52
	@ sp needed
	pop	{r4, r5, r6, r7, r8, r9, r10, fp, pc}
.L35:
	ldrh	r2, [r0, #102]
	ldrh	r1, [r0, #100]
	sub	r2, r2, r9
	adds	r3, r1, r6
	uxtah	r4, r10, r2
	subs	r1, r1, #1
	add	r1, r1, r8
	uxth	r4, r4
	str	r4, [sp]
	uxth	r3, r3
	uxth	r2, r2
	uxth	r1, r1
	bl	u8g2_IsIntersection
	cmp	r0, #0
	beq	.L37
	b	.L38
.L43:
	ldr	r10, [sp, #20]
	str	r5, [sp, #12]
.L39:
	cmp	r10, r6
	blt	.L42
	ldrd	r2, r3, [sp, #20]
	cmp	r6, r2
	it	lt
	movlt	r3, #0
	add	r5, r5, r3
	subs	r4, r4, #8
	b	.L36
.L42:
	ldr	r3, [sp, #12]
	ldrb	r8, [r3], #1	@ zero_extendqisi2
	str	r3, [sp, #12]
	sxtb	r2, r10
	ldr	r3, [sp, #28]
	str	r2, [sp, #16]
.L40:
	cmp	r8, #0
	bne	.L41
	add	r10, r10, #1
	b	.L39
.L41:
	rbit	r2, r8
	clz	r2, r2
	ldrb	fp, [r7, #112]	@ zero_extendqisi2
	ldr	r1, [sp, #16]
	ldrh	r0, [r7, #100]
	add	r3, r3, r2
	str	r3, [sp, #8]
	lsr	r8, r8, r2
	mov	r3, fp
	ldrsb	r2, [sp, #8]
	str	r2, [sp, #44]
	bl	u8g2_add_vector_x
	ldr	r2, [sp, #44]
	ldr	r1, [sp, #16]
	str	r0, [sp, #36]
	mov	r3, fp
	ldrh	r0, [r7, #102]
	bl	u8g2_add_vector_y
	mvn	r9, r8
	rbit	r9, r9
	add	r3, fp, #1
	clz	r9, r9
	and	r3, r3, #3
	mov	r2, r0
	str	r3, [sp]
	ldr	r1, [sp, #36]
	mov	r3, r9
	mov	r0, r7
	bl	u8g2_DrawHVLine
	ldr	r3, [sp, #8]
	lsr	r8, r8, r9
	add	r3, r3, r9
	b	.L40
	.size	u8g2_font_draw_columns, .-u8g2_font_draw_columns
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
@ int8_t u8g2_font_decode_glyph(u8g2_t*, const uint8_t* glyph_data)
@
@ The fonts of the firmware are stored as columns (scripts/u8g2_column_fonts.py describes the
@ format). If all of the glyph is visible on a display that is not turned, this draws 4 columns
@ at a time. The rest goes to the C functions.
@
@ The last 4 columns can reach up to 3 columns over the glyph. These are written back unchanged,
@ and only if they are inside of the window too, so never outside of the frame buffer.
@ Up to 4 bytes after the glyph are read and not used.
	.section	.text.u8g2_font_decode_glyph,"ax",%progbits
	.align	3
	.global	u8g2_font_decode_glyph
	.syntax unified
	.thumb
	.thumb_func
	.type	u8g2_font_decode_glyph, %function
u8g2_font_decode_glyph:
	ldrsb	r2, [r0, #117]		@ bbx_mode, bit 7: stored as columns
	cmp	r2, #0
	bge	7f
	ldr	r2, [r1]
	ands	ip, r2, #0xf0
	beq	6f			@ a space
	push	{r2, r4, r5, r6, r7, r8, r9, lr}
	lsr	ip, ip, #4		@ ip = columns
	ubfx	lr, r2, #8, #5		@ lr = lines
	ldrh	r3, [r0, #102]		@ target_y
	ldrh	r4, [r0, #100]		@ target_x
	ubfx	r5, r2, #13, #5
	ubfx	r6, r2, #18, #3
	subs	r3, r3, r5
	subs	r4, r4, #1
	add	r4, r4, r6
	uxth	r3, r3			@ r3 = first line
	uxth	r4, r4			@ r4 = first column

	ldrh	r5, [r0, #76]		@ user_y0
	ldrh	r6, [r0, #78]		@ user_y1
	add	r7, r3, lr
	cmp	r3, r5
	blo	8f
	cmp	r7, r6
	bhi	8f
	ldrh	r5, [r0, #72]		@ user_x0
	ldrh	r6, [r0, #74]		@ user_x1
	add	r7, ip, #3
	bic	r7, r7, #3
	add	r7, r7, r4
	cmp	r4, r5
	blo	8f
	cmp	r7, r6
	bhi	8f
	ldr	r5, [r0, #48]		@ cb
	movw	r6, #:lower16:u8g2_cb_r0
	movt	r6, #:upper16:u8g2_cb_r0
	ldrb	r7, [r0, #112]		@ dir
	ldrb	r8, [r0, #146]		@ draw_color
	cmp	r5, r6
	it	eq
	cmpeq	r7, #0
	bne	8f
	subs	r8, r8, #1		@ r8 = 0 for color 1, all ones for color 0
	bgt	8f

	ldr	r0, [r0, #52]		@ tile_buf_ptr
	bic	r5, r3, #7
	add	r0, r0, r4
	add	r0, r0, r5, lsl #4	@ r0 = frame buffer, 16 bytes for each line of pixels
	and	r3, r3, #7		@ r3 = lines to move down
	add	lr, lr, r3		@ lr = lines from the top of this page to the last one
	mov	r6, #0x01010101
	lsl	r7, r6, r3
	subs	r6, r7, r6		@ r6 = the lowest r3 bits of every byte
	rsb	r9, r3, #8
	adds	r1, r1, #3		@ r1 = pixels
1:	mov	r5, ip			@ r5 = columns left
	.p2align 3
2:	ldr	r2, [r1], #4
	subs	r5, r5, #4
	bhs	3f
	rsbs	r4, r5, #0		@ the last ones: remove what is behind the glyph
	lsls	r4, r4, #3
	lsls	r2, r2, r4
	lsrs	r2, r2, r4
3:	lsl	r4, r2, r3
	bics	r4, r4, r6
	ldr	r7, [r0]
	orrs	r7, r7, r4
	and	r4, r4, r8
	eors	r7, r7, r4
	str	r7, [r0], #4
	cmp	lr, #8
	bls	4f
	lsr	r4, r2, r9		@ the part in the next page
	ands	r4, r4, r6
	ldr	r7, [r0, #124]
	orrs	r7, r7, r4
	and	r4, r4, r8
	eors	r7, r7, r4
	str	r7, [r0, #124]
4:	cmp	r5, #0
	bgt	2b
	sub	lr, lr, #8		@ the next 8 lines of the glyph
	cmp	lr, r3
	ble	5f
	add	r1, r1, r5		@ r5 = -(columns that were too many)
	add	r0, r0, r5
	sub	r0, r0, ip
	adds	r0, r0, #128
	b	1b
5:	ldr	r0, [sp], #4
	and	r0, r0, #15		@ distance to the next glyph
	pop	{r4, r5, r6, r7, r8, r9, pc}

6:	and	r0, r2, #15
	bx	lr
7:	b	u8g2_font_decode_runs
8:	pop	{r2, r4, r5, r6, r7, r8, r9, lr}
	b	u8g2_font_draw_columns
	.size	u8g2_font_decode_glyph, .-u8g2_font_decode_glyph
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
	.section	.text.u8g2_GetGlyphHorizontalProperties,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	u8g2_GetGlyphHorizontalProperties, %function
u8g2_GetGlyphHorizontalProperties:
	@ args = 4, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, lr}
	mov	r4, r0
	mov	r5, r2
	mov	r6, r3
	bl	u8g2_font_get_glyph_data
	mov	r1, r0
	cbz	r0, .L88
	mov	r0, r4
	bl	u8g2_font_setup_decode
	ldrb	r3, [r4, #106]	@ zero_extendqisi2
	strb	r3, [r5]
	add	r5, r4, #96
	ldrb	r1, [r4, #122]	@ zero_extendqisi2
	mov	r0, r5
	bl	u8g2_font_decode_get_signed_bits
	strb	r0, [r6]
	ldrb	r1, [r4, #123]	@ zero_extendqisi2
	mov	r0, r5
	bl	u8g2_font_decode_get_signed_bits
	ldrb	r1, [r4, #124]	@ zero_extendqisi2
	mov	r0, r5
	bl	u8g2_font_decode_get_signed_bits
	ldr	r3, [sp, #16]
	strb	r0, [r3]
.L88:
	pop	{r4, r5, r6, pc}
	.size	u8g2_GetGlyphHorizontalProperties, .-u8g2_GetGlyphHorizontalProperties
	.section	.text.u8g2_is_all_valid.constprop.0,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	u8g2_is_all_valid.constprop.0, %function
u8g2_is_all_valid.constprop.0:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, r6, r7, lr}
	mov	r4, r1
	mov	r5, r0
	bl	u8x8_utf8_init
	subs	r4, r4, #1
	movw	r6, #65535
	movw	r7, #65534
.L97:
	ldrb	r1, [r4, #1]!	@ zero_extendqisi2
	ldr	r3, [r5, #4]
	mov	r0, r5
	blx	r3
	cmp	r0, r6
	mov	r1, r0
	beq	.L96
	cmp	r0, r7
	beq	.L97
	mov	r0, r5
	bl	u8g2_font_get_glyph_data
	cmp	r0, #0
	bne	.L97
.L94:
	pop	{r3, r4, r5, r6, r7, pc}
.L96:
	movs	r0, #1
	b	.L94
	.size	u8g2_is_all_valid.constprop.0, .-u8g2_is_all_valid.constprop.0
	.section	.text.u8g2_IsGlyph,"ax",%progbits
	.align	1
	.global	u8g2_IsGlyph
	.syntax unified
	.thumb
	.thumb_func
	.type	u8g2_IsGlyph, %function
u8g2_IsGlyph:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, lr}
	bl	u8g2_font_get_glyph_data
	subs	r0, r0, #0
	it	ne
	movne	r0, #1
	pop	{r3, pc}
	.size	u8g2_IsGlyph, .-u8g2_IsGlyph
@ int8_t u8g2_GetGlyphWidth(u8g2_t*, uint16_t encoding)
@
@ Leaves the values in glyph_width and glyph_x_offset that the width of a string is made from.
	.section	.text.u8g2_GetGlyphWidth,"ax",%progbits
	.align	2
	.global	u8g2_GetGlyphWidth
	.syntax unified
	.thumb
	.thumb_func
	.type	u8g2_GetGlyphWidth, %function
u8g2_GetGlyphWidth:
	push	{r3, r4, r5, lr}
	mov	r4, r0
	bl	u8g2_font_get_glyph_data
	cbz	r0, 9f
	ldrsb	r3, [r4, #117]		@ bbx_mode, bit 7: stored as columns
	cmp	r3, #0
	bge	8f
	ldr	r0, [r0]
	ubfx	r1, r0, #4, #4
	ubfx	r2, r0, #21, #3
	ubfx	r3, r0, #18, #3
	add	r1, r1, r2
	subs	r3, r3, #1
	strb	r1, [r4, #106]		@ glyph_width
	strb	r3, [r4, #144]		@ glyph_x_offset
	and	r0, r0, #15
9:	pop	{r3, r4, r5, pc}

	@ Other fonts: width, height, x, y and distance, each with its own number of bits
8:	mov	r5, r0			@ r5 = glyph
	ldrb	r0, [r4, #120]		@ bits of the width
	ldr	r3, [r5]
	movs	r2, #1
	lsls	r2, r2, r0
	subs	r2, r2, #1
	ands	r3, r3, r2
	strb	r3, [r4, #106]
	ldrb	r2, [r4, #121]		@ bits of the height
	ldrb	r1, [r4, #122]		@ bits of x
	add	r0, r0, r2
	bl	1f
	strb	r3, [r4, #144]
	ldrb	r2, [r4, #123]		@ bits of y
	ldrb	r1, [r4, #124]		@ bits of the distance
	add	r0, r0, r2
	bl	1f
	mov	r0, r3
	pop	{r3, r4, r5, pc}

	@ r3 = the r1 bits from bit r0 on, less half of their range. r0 moves behind them
1:	lsrs	r2, r0, #3
	ldr	r3, [r5, r2]
	and	r2, r0, #7
	lsrs	r3, r3, r2
	add	r0, r0, r1
	movs	r2, #1
	lsls	r2, r2, r1
	subs	r1, r2, #1
	ands	r3, r3, r1
	sub	r3, r3, r2, lsr #1
	sxtb	r3, r3
	bx	lr
	.size	u8g2_GetGlyphWidth, .-u8g2_GetGlyphWidth
@ static u8g2_long_t u8g2_string_width(u8g2_t*, const char*)
@
@ Plain characters go through without a call to next_cb.
	.section	.text.u8g2_string_width,"ax",%progbits
	.align	2
	.syntax unified
	.thumb
	.thumb_func
	.type	u8g2_string_width, %function
	@ r4 sum, r5 u8g2, r6 string, r7 width of the last character, r8 11 if next_cb is
	@ u8x8_utf8_next (its characters 11 to 127 stay as they are), otherwise above 255
u8g2_string_width:
	push	{r3, r4, r5, r6, r7, r8, r9, lr}
	movs	r4, #0
	strb	r4, [r0, #106]		@ glyph_width
	strb	r4, [r0, #38]		@ utf8_state
	mov	r5, r0
	mov	r6, r1
	mov	r7, r4
	ldr	r3, [r0, #4]		@ next_cb
	movw	r2, #:lower16:u8x8_utf8_next
	movt	r2, #:upper16:u8x8_utf8_next
	cmp	r3, r2
	ite	eq
	moveq	r8, #11
	movne	r8, #1024
1:	ldrb	r1, [r6], #1
	cmp	r1, r8
	blo	4f
	cmp	r1, #127
	bhi	4f
2:	mov	r0, r5
	bl	u8g2_GetGlyphWidth
	uxth	r7, r0
	add	r4, r4, r7
	b	1b

3:	ldrb	r1, [r6], #1		@ inside a longer character
4:	ldr	r3, [r5, #4]
	mov	r0, r5
	blx	r3
	mov	r1, r0
	movw	r2, #0xfffe
	cmp	r0, r2
	blo	2b
	beq	3b

	@ The last character counts with its real width
	ldrsb	r3, [r5, #106]
	cbz	r3, 5f
	subs	r4, r4, r7
	ldrsb	r2, [r5, #144]		@ glyph_x_offset
	add	r4, r4, r3
	add	r4, r4, r2
5:	mov	r0, r4
	pop	{r3, r4, r5, r6, r7, r8, r9, pc}
	.size	u8g2_string_width, .-u8g2_string_width
	.section	.text.u8g2_SetFontMode,"ax",%progbits
	.align	1
	.global	u8g2_SetFontMode
	.syntax unified
	.thumb
	.thumb_func
	.type	u8g2_SetFontMode, %function
u8g2_SetFontMode:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	strb	r1, [r0, #109]
	bx	lr
	.size	u8g2_SetFontMode, .-u8g2_SetFontMode
	.section	.text.u8g2_DrawGlyph,"ax",%progbits
	.align	1
	.global	u8g2_DrawGlyph
	.syntax unified
	.thumb
	.thumb_func
	.type	u8g2_DrawGlyph, %function
u8g2_DrawGlyph:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, r6, r7, lr}
	mov	r7, r3
	ldrb	r3, [r0, #112]	@ zero_extendqisi2
	mov	r4, r0
	mov	r6, r1
	mov	r5, r2
	cmp	r3, #3
	bhi	.L113
	tbb	[pc, r3]
.L115:
	.byte	(.L118-.L115)/2
	.byte	(.L117-.L115)/2
	.byte	(.L116-.L115)/2
	.byte	(.L114-.L115)/2
	.p2align 1
.L118:
	ldr	r3, [r0, #92]
	blx	r3
	add	r0, r0, r5
.L122:
	uxth	r5, r0
.L113:
	mov	r1, r7
	strh	r6, [r4, #100]	@ movhi
	strh	r5, [r4, #102]	@ movhi
	mov	r0, r4
	bl	u8g2_font_get_glyph_data
	mov	r1, r0
	cbz	r0, .L119
	mov	r0, r4
	bl	u8g2_font_decode_glyph
	uxth	r0, r0
.L119:
	pop	{r3, r4, r5, r6, r7, pc}
.L117:
	ldr	r3, [r0, #92]
	blx	r3
	subs	r0, r6, r0
.L123:
	uxth	r6, r0
	b	.L113
.L116:
	ldr	r3, [r0, #92]
	blx	r3
	subs	r0, r5, r0
	b	.L122
.L114:
	ldr	r3, [r0, #92]
	blx	r3
	add	r0, r0, r6
	b	.L123
	.size	u8g2_DrawGlyph, .-u8g2_DrawGlyph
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
	.section	.text.u8g2_DrawStr,"ax",%progbits
	.align	1
	.global	u8g2_DrawStr
	.syntax unified
	.thumb
	.thumb_func
	.type	u8g2_DrawStr, %function
u8g2_DrawStr:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	push	{r4}
	ldr	r4, .L138
	str	r4, [r0, #4]
	ldr	r4, [sp], #4
	b	u8g2_draw_string
.L139:
	.align	2
.L138:
	.word	u8x8_ascii_next
	.size	u8g2_DrawStr, .-u8g2_DrawStr
	.section	.text.u8g2_DrawUTF8,"ax",%progbits
	.align	1
	.global	u8g2_DrawUTF8
	.syntax unified
	.thumb
	.thumb_func
	.type	u8g2_DrawUTF8, %function
u8g2_DrawUTF8:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	push	{r4}
	ldr	r4, .L141
	str	r4, [r0, #4]
	ldr	r4, [sp], #4
	b	u8g2_draw_string
.L142:
	.align	2
.L141:
	.word	u8x8_utf8_next
	.size	u8g2_DrawUTF8, .-u8g2_DrawUTF8
	.section	.text.u8g2_DrawExtendedUTF8,"ax",%progbits
	.align	1
	.global	u8g2_DrawExtendedUTF8
	.syntax unified
	.thumb
	.thumb_func
	.type	u8g2_DrawExtendedUTF8, %function
u8g2_DrawExtendedUTF8:
	@ args = 8, pretend = 0, frame = 8
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r2, r4, r5, r6, r7, r8, r9, r10, fp, lr}
	strd	r3, r2, [sp]
	ldr	r3, .L150
	str	r3, [r0, #4]
	mov	r6, r0
	mov	r4, r1
	bl	u8x8_utf8_init
	ldr	r3, [sp, #52]
	mov	fp, #0
	add	r10, r3, #-1
	movw	r7, #65535
.L144:
	ldr	r3, [r6, #4]
	ldrb	r1, [r10, #1]!	@ zero_extendqisi2
	mov	r0, r6
	blx	r3
	movw	r3, #65535
	cmp	r0, r3
	mov	r5, r0
	beq	.L145
	movw	r3, #65534
	cmp	r0, r3
	beq	.L144
	mov	r1, r0
	mov	r0, r6
	bl	u8g2_GetGlyphWidth
	ldr	r3, [sp]
	uxth	r9, r0
	cbz	r3, .L147
	mov	r3, r7
	ldr	r1, [sp, #48]
	mov	r2, r5
	mov	r0, r6
	bl	u8g2_GetKerning
	sub	r4, r4, r9
	sub	r8, r9, r0
	uxtah	r4, r0, r4
	mov	r7, r0
	uxth	r8, r8
	uxth	r4, r4
.L148:
	mov	r3, r5
	ldr	r2, [sp, #4]
	mov	r1, r4
	mov	r0, r6
	bl	u8g2_DrawGlyph
	ldr	r3, [sp]
	cbnz	r3, .L149
	add	r4, r4, r8
	subs	r4, r4, r7
	uxth	r4, r4
.L149:
	add	r8, r8, fp
	uxth	fp, r8
	mov	r7, r5
	b	.L144
.L147:
	mov	r2, r7
	ldr	r1, [sp, #48]
	mov	r3, r5
	mov	r0, r6
	bl	u8g2_GetKerning
	sub	r9, r9, r0
	mov	r7, r0
	uxth	r8, r9
	b	.L148
.L145:
	mov	r0, fp
	add	sp, sp, #12
	@ sp needed
	pop	{r4, r5, r6, r7, r8, r9, r10, fp, pc}
.L151:
	.align	2
.L150:
	.word	u8x8_utf8_next
	.size	u8g2_DrawExtendedUTF8, .-u8g2_DrawExtendedUTF8
	.section	.text.u8g2_DrawExtUTF8,"ax",%progbits
	.align	1
	.global	u8g2_DrawExtUTF8
	.syntax unified
	.thumb
	.thumb_func
	.type	u8g2_DrawExtUTF8, %function
u8g2_DrawExtUTF8:
	@ args = 8, pretend = 0, frame = 8
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r2, r4, r5, r6, r7, r8, r9, r10, fp, lr}
	strd	r2, r3, [sp]
	ldr	r3, .L158
	str	r3, [r0, #4]
	mov	r7, r0
	mov	r4, r1
	bl	u8x8_utf8_init
	ldr	r3, [sp, #52]
	mov	r10, #0
	add	r9, r3, #-1
	movw	r8, #65535
	movw	fp, #65534
.L153:
	ldr	r3, [r7, #4]
	ldrb	r1, [r9, #1]!	@ zero_extendqisi2
	mov	r0, r7
	blx	r3
	movw	r3, #65535
	cmp	r0, r3
	mov	r6, r0
	beq	.L154
	cmp	r0, fp
	beq	.L153
	mov	r1, r0
	mov	r0, r7
	bl	u8g2_GetGlyphWidth
	ldr	r3, [sp, #4]
	uxth	r5, r0
	cbz	r3, .L156
	mov	r3, r8
	ldr	r1, [sp, #48]
	mov	r2, r6
	mov	r0, r7
	bl	u8g2_GetKerningByTable
	subs	r4, r4, r5
	sub	r8, r5, r0
	uxtah	r4, r0, r4
	uxth	r8, r8
	uxth	r4, r4
.L157:
	add	r8, r8, r10
	ldr	r2, [sp]
	mov	r3, r6
	mov	r1, r4
	mov	r0, r7
	uxth	r10, r8
	bl	u8g2_DrawGlyph
	mov	r8, r6
	b	.L153
.L156:
	mov	r2, r8
	ldr	r1, [sp, #48]
	mov	r3, r6
	mov	r0, r7
	bl	u8g2_GetKerningByTable
	subs	r5, r5, r0
	uxth	r8, r5
	uxtah	r5, r4, r5
	uxth	r4, r5
	b	.L157
.L154:
	mov	r0, r10
	add	sp, sp, #12
	@ sp needed
	pop	{r4, r5, r6, r7, r8, r9, r10, fp, pc}
.L159:
	.align	2
.L158:
	.word	u8x8_utf8_next
	.size	u8g2_DrawExtUTF8, .-u8g2_DrawExtUTF8
	.section	.text.u8g2_UpdateRefHeight,"ax",%progbits
	.align	1
	.global	u8g2_UpdateRefHeight
	.syntax unified
	.thumb
	.thumb_func
	.type	u8g2_UpdateRefHeight, %function
u8g2_UpdateRefHeight:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	ldr	r3, [r0, #88]
	push	{r4, lr}
	cbz	r3, .L160
	ldrb	r3, [r0, #141]	@ zero_extendqisi2
	ldrsb	r4, [r0, #129]
	ldrsb	r1, [r0, #130]
	strb	r4, [r0, #142]
	strb	r1, [r0, #143]
	cbz	r3, .L160
	cmp	r3, #1
	bne	.L164
	ldrsb	r3, [r0, #131]
	cmp	r3, r4
	it	lt
	movlt	r3, r4
	strb	r3, [r0, #142]
	ldrsb	r3, [r0, #132]
	cmp	r1, r3
	ble	.L160
	strb	r3, [r0, #143]
.L160:
	pop	{r4, pc}
.L164:
	ldrsb	r2, [r0, #128]
	ldrsb	r3, [r0, #126]
	add	r3, r3, r2
	cmp	r4, r3
	it	lt
	strblt	r3, [r0, #142]
	cmp	r1, r2
	it	gt
	strbgt	r2, [r0, #143]
	b	.L160
	.size	u8g2_UpdateRefHeight, .-u8g2_UpdateRefHeight
	.section	.text.u8g2_SetFontRefHeightText,"ax",%progbits
	.align	1
	.global	u8g2_SetFontRefHeightText
	.syntax unified
	.thumb
	.thumb_func
	.type	u8g2_SetFontRefHeightText, %function
u8g2_SetFontRefHeightText:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	movs	r2, #0
	strb	r2, [r0, #141]
	b	u8g2_UpdateRefHeight
	.size	u8g2_SetFontRefHeightText, .-u8g2_SetFontRefHeightText
	.section	.text.u8g2_SetFontRefHeightExtendedText,"ax",%progbits
	.align	1
	.global	u8g2_SetFontRefHeightExtendedText
	.syntax unified
	.thumb
	.thumb_func
	.type	u8g2_SetFontRefHeightExtendedText, %function
u8g2_SetFontRefHeightExtendedText:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	movs	r3, #1
	strb	r3, [r0, #141]
	b	u8g2_UpdateRefHeight
	.size	u8g2_SetFontRefHeightExtendedText, .-u8g2_SetFontRefHeightExtendedText
	.section	.text.u8g2_SetFontRefHeightAll,"ax",%progbits
	.align	1
	.global	u8g2_SetFontRefHeightAll
	.syntax unified
	.thumb
	.thumb_func
	.type	u8g2_SetFontRefHeightAll, %function
u8g2_SetFontRefHeightAll:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	movs	r3, #2
	strb	r3, [r0, #141]
	b	u8g2_UpdateRefHeight
	.size	u8g2_SetFontRefHeightAll, .-u8g2_SetFontRefHeightAll
	.section	.text.u8g2_SetFontPosBaseline,"ax",%progbits
	.align	1
	.global	u8g2_SetFontPosBaseline
	.syntax unified
	.thumb
	.thumb_func
	.type	u8g2_SetFontPosBaseline, %function
u8g2_SetFontPosBaseline:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	ldr	r3, .L173
	str	r3, [r0, #92]
	bx	lr
.L174:
	.align	2
.L173:
	.word	u8g2_font_calc_vref_font
	.size	u8g2_SetFontPosBaseline, .-u8g2_SetFontPosBaseline
	.section	.text.u8g2_SetFontPosBottom,"ax",%progbits
	.align	1
	.global	u8g2_SetFontPosBottom
	.syntax unified
	.thumb
	.thumb_func
	.type	u8g2_SetFontPosBottom, %function
u8g2_SetFontPosBottom:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	ldr	r3, .L176
	str	r3, [r0, #92]
	bx	lr
.L177:
	.align	2
.L176:
	.word	u8g2_font_calc_vref_bottom
	.size	u8g2_SetFontPosBottom, .-u8g2_SetFontPosBottom
	.section	.text.u8g2_SetFontPosTop,"ax",%progbits
	.align	1
	.global	u8g2_SetFontPosTop
	.syntax unified
	.thumb
	.thumb_func
	.type	u8g2_SetFontPosTop, %function
u8g2_SetFontPosTop:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	ldr	r3, .L179
	str	r3, [r0, #92]
	bx	lr
.L180:
	.align	2
.L179:
	.word	u8g2_font_calc_vref_top
	.size	u8g2_SetFontPosTop, .-u8g2_SetFontPosTop
	.section	.text.u8g2_SetFontPosCenter,"ax",%progbits
	.align	1
	.global	u8g2_SetFontPosCenter
	.syntax unified
	.thumb
	.thumb_func
	.type	u8g2_SetFontPosCenter, %function
u8g2_SetFontPosCenter:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	ldr	r3, .L182
	str	r3, [r0, #92]
	bx	lr
.L183:
	.align	2
.L182:
	.word	u8g2_font_calc_vref_center
	.size	u8g2_SetFontPosCenter, .-u8g2_SetFontPosCenter
	.section	.text.u8g2_SetFont,"ax",%progbits
	.align	1
	.global	u8g2_SetFont
	.syntax unified
	.thumb
	.thumb_func
	.type	u8g2_SetFont, %function
u8g2_SetFont:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	ldr	r2, [r0, #88]
	cmp	r2, r1
	push	{r4, lr}
	mov	r4, r0
	beq	.L184
	str	r1, [r0, #88]
	adds	r0, r0, #116
	bl	u8g2_read_font_info
	mov	r0, r4
	pop	{r4, lr}
	b	u8g2_UpdateRefHeight
.L184:
	pop	{r4, pc}
	.size	u8g2_SetFont, .-u8g2_SetFont
	.section	.text.u8g2_IsAllValidUTF8,"ax",%progbits
	.align	1
	.global	u8g2_IsAllValidUTF8
	.syntax unified
	.thumb
	.thumb_func
	.type	u8g2_IsAllValidUTF8, %function
u8g2_IsAllValidUTF8:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	ldr	r3, .L187
	str	r3, [r0, #4]
	b	u8g2_is_all_valid.constprop.0
.L188:
	.align	2
.L187:
	.word	u8x8_utf8_next
	.size	u8g2_IsAllValidUTF8, .-u8g2_IsAllValidUTF8
	.section	.text.u8g2_GetStrX,"ax",%progbits
	.align	1
	.global	u8g2_GetStrX
	.syntax unified
	.thumb
	.thumb_func
	.type	u8g2_GetStrX, %function
u8g2_GetStrX:
	@ args = 0, pretend = 0, frame = 8
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r2, r3, r4, lr}
	add	r3, sp, #15
	ldrb	r1, [r1]	@ zero_extendqisi2
	str	r3, [sp]
	add	r2, sp, #13
	add	r3, sp, #14
	bl	u8g2_GetGlyphHorizontalProperties
	ldrsb	r0, [sp, #14]
	add	sp, sp, #20
	@ sp needed
	ldr	pc, [sp], #4
	.size	u8g2_GetStrX, .-u8g2_GetStrX
	.section	.text.u8g2_GetStrWidth,"ax",%progbits
	.align	1
	.global	u8g2_GetStrWidth
	.syntax unified
	.thumb
	.thumb_func
	.type	u8g2_GetStrWidth, %function
u8g2_GetStrWidth:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	ldr	r3, .L191
	str	r3, [r0, #4]
	b	u8g2_string_width
.L192:
	.align	2
.L191:
	.word	u8x8_ascii_next
	.size	u8g2_GetStrWidth, .-u8g2_GetStrWidth
	.section	.text.u8g2_GetExactStrWidth,"ax",%progbits
	.align	1
	.global	u8g2_GetExactStrWidth
	.syntax unified
	.thumb
	.thumb_func
	.type	u8g2_GetExactStrWidth, %function
u8g2_GetExactStrWidth:
	@ args = 0, pretend = 0, frame = 8
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, r8, r9, lr}
	ldr	r3, .L201
	str	r3, [r0, #4]
	sub	sp, sp, #20
	mov	r5, r0
	mov	r6, r1
	movw	r4, #65534
.L194:
	ldrb	r1, [r6], #1	@ zero_extendqisi2
	ldr	r3, [r5, #4]
	mov	r0, r5
	blx	r3
	cmp	r0, r4
	mov	r1, r0
	beq	.L194
	movw	r8, #65535
	cmp	r0, r8
	beq	.L199
	add	r7, sp, #15
	str	r7, [sp]
	add	r3, sp, #14
	add	r2, sp, #13
	mov	r0, r5
	bl	u8g2_GetGlyphHorizontalProperties
	ldrsb	r4, [sp, #14]
	rsbs	r4, r4, #0
	uxth	r4, r4
	movw	r9, #65534
.L196:
	ldrb	r1, [r6], #1	@ zero_extendqisi2
	ldr	r3, [r5, #4]
	mov	r0, r5
	blx	r3
	cmp	r0, r9
	mov	r1, r0
	beq	.L196
	cmp	r0, r8
	beq	.L198
	add	r3, sp, #14
	str	r7, [sp]
	add	r2, sp, #13
	mov	r0, r5
	bl	u8g2_GetGlyphHorizontalProperties
	ldrsb	r3, [sp, #15]
	add	r3, r3, r4
	uxth	r4, r3
	b	.L196
.L198:
	ldrb	r3, [sp, #13]	@ zero_extendqisi2
	ldrsb	r2, [sp, #14]
	add	r3, r3, r2
	adds	r0, r4, r3
	uxth	r0, r0
.L195:
	add	sp, sp, #20
	@ sp needed
	pop	{r4, r5, r6, r7, r8, r9, pc}
.L199:
	movs	r0, #0
	b	.L195
.L202:
	.align	2
.L201:
	.word	u8x8_ascii_next
	.size	u8g2_GetExactStrWidth, .-u8g2_GetExactStrWidth
	.section	.text.u8g2_GetUTF8Width,"ax",%progbits
	.align	1
	.global	u8g2_GetUTF8Width
	.syntax unified
	.thumb
	.thumb_func
	.type	u8g2_GetUTF8Width, %function
u8g2_GetUTF8Width:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, lr}
	ldr	r3, .L204
	str	r3, [r0, #4]
	bl	u8g2_string_width
	uxth	r0, r0
	pop	{r3, pc}
.L205:
	.align	2
.L204:
	.word	u8x8_utf8_next
	.size	u8g2_GetUTF8Width, .-u8g2_GetUTF8Width
	.section	.text.u8g2_SetFontDirection,"ax",%progbits
	.align	1
	.global	u8g2_SetFontDirection
	.syntax unified
	.thumb
	.thumb_func
	.type	u8g2_SetFontDirection, %function
u8g2_SetFontDirection:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	strb	r1, [r0, #112]
	bx	lr
	.size	u8g2_SetFontDirection, .-u8g2_SetFontDirection
	.global	u8g2_font_5x7_tr_columns
	.section	.rodata.u8g2_font_5x7_tr_columns,"a"
	.type	u8g2_font_5x7_tr_columns, %object
	.size	u8g2_font_5x7_tr_columns, 836
u8g2_font_5x7_tr_columns:
	.ascii	"_\200_\002\003\003\003\004\004\005\007\000\377\006\377"
	.ascii	"\006\000\000\000\000\000\000\000\325\000\330\000\334"
	.ascii	"\000\342\000\352\000\362\000\371\000\000\001\004\001"
	.ascii	"\011\001\016\001\024\001\034\001\"\001)\001.\0015\001"
	.ascii	";\001A\001H\001O\001V\001]\001d\001k\001r\001y\001~"
	.ascii	"\001\204\001\212\001\221\001\227\001\235\001\244\001"
	.ascii	"\253\001\262\001\271\001\300\001\307\001\316\001\325"
	.ascii	"\001\334\001\342\001\351\001\360\001\367\001\376\001"
	.ascii	"\005\002\014\002\023\002\032\002!\002(\002.\0025\002"
	.ascii	"<\002C\002J\002P\002W\002]\002d\002j\002p\002w\002|"
	.ascii	"\002\203\002\212\002\220\002\227\002\236\002\245\002"
	.ascii	"\254\002\263\002\271\002\277\002\306\002\314\002\323"
	.ascii	"\002\332\002\341\002\350\002\357\002\366\002\375\002"
	.ascii	"\004\003\013\003\021\003\030\003\037\003&\003-\0033"
	.ascii	"\0037\003=\003\005\000\004\025\306\014/5\303\010\007"
	.ascii	"\000\007U\245\004\012\037\012\037\012U\245\004\002\025"
	.ascii	"\037\025\010E\306\004\023\010\0042E\245\004\012\025"
	.ascii	"\012\020\025\303\014\007%\306\010\036!%\306\010!\036"
	.ascii	"5\245\010\025\016\025U\245\004\004\004\037\004\0045"
	.ascii	"C\010\004\003\001Ea\004\001\001\001\001%B\010\003\003"
	.ascii	"E\244\004\010\004\002\0015\306\010\036!\0365\306\010"
	.ascii	"\"? E\306\004\"1)&E\306\004\021%%\033E\306\004\014\012"
	.ascii	"?\010E\306\004\027%%\031E\306\004\036%%\030E\306\004"
	.ascii	"\0011\015\003E\306\004\032%%\032E\306\004\006))\036"
	.ascii	"%\245\010\033\0335\246\004 \033\0135\245\010\004\012"
	.ascii	"\021E\203\004\005\005\005\0055\245\010\021\012\0045"
	.ascii	"\306\010\002)\006E\306\004\036!-\016E\306\004>\011\011"
	.ascii	">E\306\004?%%\032E\306\004\036!!\022E\306\004?!!\036"
	.ascii	"E\306\004?%%!E\306\004?\005\005\001E\306\004\036!):"
	.ascii	"E\306\004?\004\004?5\306\010!?!E\306\004\020  \037E"
	.ascii	"\306\004?\014\022!E\306\004?   E\306\004?\006\006?E"
	.ascii	"\306\004?\006\030?E\306\004\036!!\036E\306\004?\011"
	.ascii	"\011\006E\307\004\0361!^E\306\004?\011\031&E\306\004"
	.ascii	"\022%)\0225\306\010\001?\001E\306\004\037  \037E\306"
	.ascii	"\004\01700\017E\306\004?\030\030?E\306\0043\014\014"
	.ascii	"35\306\010\0078\007E\306\0041)%#5\306\010?!!E\244\004"
	.ascii	"\001\002\004\0105\306\010!!?5\302\010\002\001\002E!"
	.ascii	"\004\001\001\001\001%\302\010\001\002E\204\004\006\011"
	.ascii	"\005\017E\306\004?$$\0305\204\004\006\011\011E\306\004"
	.ascii	"\030$$?E\204\004\006\015\013\002E\306\004\010>\011\002"
	.ascii	"E\205\004\012\025\025\023E\306\004?\004\00485\306\010"
	.ascii	"$= 5\307\010 @=E\306\004?\010\024 5\306\010!? E\204"
	.ascii	"\004\017\002\003\016E\204\004\017\001\001\016E\204\004"
	.ascii	"\006\011\011\006E\205\004\037\011\011\006E\205\004\006"
	.ascii	"\011\011\037E\204\004\017\001\001\002E\204\004\012\013"
	.ascii	"\015\005E\306\004\004\037$ E\204\004\007\010\010\017"
	.ascii	"5\204\010\007\010\007E\204\004\017\014\014\017E\204"
	.ascii	"\004\011\006\006\011E\205\004\003\024\010\007E\204\004"
	.ascii	"\011\015\013\0115\306\010\004\036!\025\306\014?5\306"
	.ascii	"\010!\036\004E\302\004\002\001\002\001"
	.global	u8g2_font_profont22_tn_columns
	.section	.rodata.u8g2_font_profont22_tn_columns,"a"
	.type	u8g2_font_profont22_tn_columns, %object
	.size	u8g2_font_profont22_tn_columns, 432
u8g2_font_profont22_tn_columns:
	.ascii	"\022\200\033\004\004\005\003\004\005\013\024\000\374"
	.ascii	"\016\374\020\376\000\000\000\000\000\000M\000\000\000"
	.ascii	"\000\000\000\000\000\000\000\000\000\000\000\000\000"
	.ascii	"\000\000\000P\000g\000~\000\213\000\224\000\233\000"
	.ascii	"\277\000\326\000\355\000\004\001\033\0012\001I\001`"
	.ascii	"\001w\001\216\001\245\001\014\000\004\254\312\005\314"
	.ascii	"\314xx\377\377xx\314\314\000\000\000\000\003\003\000"
	.ascii	"\000\000\000\254\212\0050000\377\3770000\000\000\000"
	.ascii	"\000\003\003\000\000\000\000\\\251\014\200\306\357\177"
	.ascii	">\000\001\000\000\000l\002\015\003\003\003\003\003\003"
	.ascii	"L\244\020\006\017\017\006\274\024\006\000\000\000\000"
	.ascii	"\000\000\300\360<\017\003\000\000\300\360<\017\003\000"
	.ascii	"\000\000\000\014\017\003\000\000\000\000\000\000\000"
	.ascii	"\000\254\316\005\374\376\007\203\303\343s?\376\374\017"
	.ascii	"\037?31008\037\017\254\316\005\000\014\014\014\377\377"
	.ascii	"\000\000\000\0000000??0000\254\316\005\014\016\007\003"
	.ascii	"\003\203\303\347~<08<>731000\254\316\005\014\016\007"
	.ascii	"\003\303\303\303\347\276\034\014\034800009\037\017\254"
	.ascii	"\316\005\300\340p8\034\016\377\377\000\000\003\003\003"
	.ascii	"\00333??33\254\316\005??33333s\343\303\014\03480000"
	.ascii	"8\037\017\254\316\005\374\37673333s\340\300\017\037"
	.ascii	"800008\037\017\254\316\005\003\003\003\003\003\203\303"
	.ascii	"\343\177?\000\000\000\000??\001\000\000\000\254\316"
	.ascii	"\005\034\276\347\303\303\303\303\347\276\034\017\037"
	.ascii	"900009\037\017\254\316\005\374\376\207\003\003\003\003"
	.ascii	"\007\376\374\000\00133333;\037\017Lj\021\206\317\317"
	.ascii	"\206\001\003\003\001"
	.global	u8g2_font_profont11_mr_columns
	.section	.rodata.u8g2_font_profont11_mr_columns,"a"
	.type	u8g2_font_profont11_mr_columns, %object
	.size	u8g2_font_profont11_mr_columns, 954
u8g2_font_profont11_mr_columns:
	.ascii	"`\202`\002\003\004\001\002\004\006\013\000\376\007\376"
	.ascii	"\010\377\000\000\000\000\000\000\327\000\332\000\336"
	.ascii	"\000\344\000\354\000\371\000\001\001\011\001\015\001"
	.ascii	"\026\001\037\001'\001/\0014\001:\001?\001L\001T\001"
	.ascii	"\\\001d\001l\001t\001|\001\204\001\214\001\224\001\234"
	.ascii	"\001\241\001\246\001\255\001\265\001\274\001\304\001"
	.ascii	"\314\001\324\001\334\001\344\001\354\001\364\001\374"
	.ascii	"\001\004\002\014\002\024\002\034\002$\002,\0024\002"
	.ascii	"<\002D\002L\002T\002\\\002d\002l\002t\002|\002\204\002"
	.ascii	"\214\002\224\002\234\002\243\002\260\002\267\002\277"
	.ascii	"\002\310\002\315\002\325\002\335\002\345\002\355\002"
	.ascii	"\365\002\374\002\004\003\014\003\022\003\033\003#\003"
	.ascii	")\0031\0039\003A\003I\003Q\003Y\003a\003h\003p\003x"
	.ascii	"\003\200\003\210\003\220\003\230\003\241\003\246\003"
	.ascii	"\257\003\267\003\006\000\304\026\347l_6\003I\007\000"
	.ascii	"\007V\345$\012\037\012\037\012V\011%L\222\377\222d\000"
	.ascii	"\000\001\000\000V\347$f\0317M3V\347$6IU\"P\026\003m"
	.ascii	"\0076\011I|\202\001\000\000\0016\011I\001\202|\001\000"
	.ascii	"\000V\345$\012\004\037\004\012V\305$\004\004\037\004"
	.ascii	"\004&Dh\013\0076\201H\001\001\001&BL\003\003V\012%\000"
	.ascii	"\3000\014\003\003\000\000\000\000V\347$>QIE>V\347$B"
	.ascii	"B\177@@V\347$BaQIFV\347$\"AII6V\347$\030\024R\177PV"
	.ascii	"\347$'EEE9V\347$>EEE8V\347$\001\001q\011\007V\347$6"
	.ascii	"III6V\347$\016QQQ>&\245L\033\033&\247h[;F\347(\010\024"
	.ascii	"\"AV\243$\005\005\005\005\005F\347(A\"\024\010V\347"
	.ascii	"$\002\001Q\011\006V\347$>A]U^V\347$x\026\021\026xV\347"
	.ascii	"$\177III6V\347$>AAA\"V\347$\177AAA>V\347$\177IIIAV\347"
	.ascii	"$\177\011\011\011\001V\347$>AAI:V\347$\177\010\010\010"
	.ascii	"\177V\347$AA\177AAV\347$0@@@?V\347$\177\010\024\"AV"
	.ascii	"\347$\177@@@@V\347$\177\002\014\002\177V\347$\177\002"
	.ascii	"\004\010\177V\347$>AAA>V\347$\177\011\011\011\006V\350"
	.ascii	"$>AaA\276V\347$\177\011\011\011vV\347$&III2V\347$\001"
	.ascii	"\001\177\001\001V\347$?@@@?V\347$\007\030`\030\007V"
	.ascii	"\347$\177 \030 \177V\347$c\024\010\024cV\347$\007\010"
	.ascii	"p\010\007V\347$aQIEC&\011M\377\001\001\001V\012\011"
	.ascii	"\003\0140\300\000\000\000\000\000\003&\011i\001\377"
	.ascii	"\001\001V\343$\004\002\001\002\004f\002\004\002\002"
	.ascii	"\002\002\002\002&\002i\001\002V\245$\016\021\021\011"
	.ascii	"\037V\347$\177DDD8V\245$\016\021\021\021\022V\347$8"
	.ascii	"DDD\177V\245$\016\025\025\025\026F\347(\004~\005\001"
	.ascii	"V\247$\016QQQ?V\347$\177\004\004\004x6\347HD}@6\351"
	.ascii	"d\000\004\375\001\001\000V\347$\177\020\030$@6\347H"
	.ascii	"A\177@V\245$\037\001\037\001\036V\245$\037\002\001\001"
	.ascii	"\036V\245$\016\021\021\021\016V\247$\177\021\021\021"
	.ascii	"\016V\247$\016\021\021\021\177V\245$\037\002\001\001"
	.ascii	"\002V\245$\022\025\025\025\011F\347(\004?D@V\245$\017"
	.ascii	"\020\020\010\037V\245$\003\014\020\014\003V\245$\017"
	.ascii	"\020\017\020\017V\245$\021\012\004\012\021V\247$\017"
	.ascii	"PPP?V\245$\021\031\025\023\0216+I \336\001\000\003\004"
	.ascii	"\026\011m\377\0016+I\001\336 \004\003\000V\242$\002"
	.ascii	"\001\003\002\001\006\000\304"
	.global	u8g2_font_helvB08_tr_columns
	.section	.rodata.u8g2_font_helvB08_tr_columns,"a"
	.type	u8g2_font_helvB08_tr_columns, %object
	.size	u8g2_font_helvB08_tr_columns, 1013
u8g2_font_helvB08_tr_columns:
	.ascii	"_\200_\003\004\004\002\004\005\013\013\377\376\010\376"
	.ascii	"\010\376\000\000\000\000\000\000\325\000\330\000\335"
	.ascii	"\000\343\000\355\000\372\000\004\001\016\001\022\001"
	.ascii	"\033\001$\001*\0013\0018\001?\001D\001K\001S\001Y\001"
	.ascii	"a\001i\001r\001z\001\202\001\212\001\222\001\232\001"
	.ascii	"\237\001\244\001\253\001\263\001\272\001\302\001\331"
	.ascii	"\001\343\001\354\001\366\001\377\001\007\002\017\002"
	.ascii	"\031\002\"\002'\002/\0029\002A\002M\002W\002a\002j\002"
	.ascii	"{\002\204\002\215\002\226\002\237\002\251\002\266\002"
	.ascii	"\300\002\313\002\324\002\335\002\344\002\355\002\364"
	.ascii	"\002\375\002\002\003\013\003\023\003\032\003\"\003*"
	.ascii	"\0032\003:\003B\003G\003P\003Y\003^\003i\003q\003y\003"
	.ascii	"\201\003\211\003\220\003\230\003\237\003\247\003\257"
	.ascii	"\003\271\003\302\003\312\003\322\003\335\003\342\003"
	.ascii	"\355\003\003\000\004$\010\011\277\2175\003\011\007\000"
	.ascii	"\007v\347\000\020t\037t\037\024\004V*\005\214\032\377"
	.ascii	"2\344\000\001\003\001\000x\010\005\202E'Z\244\342Ax"
	.ascii	"\010\005v\377\211\337v\360\220\023\003\011\0074\012"
	.ascii	"\005x\376\003\000\001\0034\012\005\003\376x\003\001"
	.ascii	"\0004\003\005\005\002\005f\305\004\004\004\037\037\004"
	.ascii	"\004#D\004\013\007E\201\004\001\001\001\001#B\004\003"
	.ascii	"\003D\010\005\3000\014\003V\010\005~\377\201\377~6\010"
	.ascii	"\011\002\377\377V\010\005\302\343\261\237\216V\010\005"
	.ascii	"B\303\211\377vf\010\0050($\376\377 V\010\005o\317\211"
	.ascii	"\371qV\010\005~\377\211\373rV\010\005\001\341\371\037"
	.ascii	"\007V\010\005v\377\211\377vV\010\005N\337\221\377~#"
	.ascii	"\306\00433#\310\004\263sE\305\004\004\016\033\021V\243"
	.ascii	"\004\005\005\005\005\005E\305\004\021\033\016\004V\010"
	.ascii	"\005\002\263\271\017\006\253\011\005x\2062IE%YE\"\034"
	.ascii	"\000\000\001\001\001\001\001\000\000\000x\010\005\340"
	.ascii	"\374?#?\374\340g\010\005\377\377\211\211\377vx\010\005"
	.ascii	"<~\303\201\201\303fg\010\005\377\377\201\303~<V\010"
	.ascii	"\005\377\377\211\211\211V\010\005\377\377\011\011\001"
	.ascii	"x\010\005<~\303\201\221s\366g\010\005\377\377\010\010"
	.ascii	"\377\377#\010\005\377\377V\010\005@\300\200\377\177"
	.ascii	"w\010\005\377\377\0346c\301\200V\010\005\377\377\200"
	.ascii	"\200\200\232\010\005\377\377\0168\3408\016\377\377x"
	.ascii	"\010\005\377\377\006\030`\377\377x\010\005<~\303\201"
	.ascii	"\303~<g\010\005\377\377\021\021\037\016x\011\005<~\303"
	.ascii	"\241\303\376<\000\000\000\000\000\000\001g\010\005\377"
	.ascii	"\377\021\021\377\356g\010\005f\317\215\231\373rg\010"
	.ascii	"\005\001\001\377\377\001\001g\010\005\177\377\200\200"
	.ascii	"\377\177x\010\005\003\037|\340|\037\003\253\010\005"
	.ascii	"\007?\370\340??\340\370?\007x\010\005\303\347<\030<"
	.ascii	"\347\303\211\010\005\003\017\034\360\360\034\017\003"
	.ascii	"g\010\005\301\361\271\235\207\2034\012\005\377\377\001"
	.ascii	"\003\003\002D\010\005\003\0140\3004\012\005\001\377"
	.ascii	"\377\002\003\003E\004\005\016\003\003\016f\002\004\002"
	.ascii	"\002\002\002\002\002#\"\005\001\002f\306\004\032=%\037"
	.ascii	"> V\010\005\377\377\204\374xE\306\004\036?!3V\010\005"
	.ascii	"x\374\204\377\377V\306\004\036?%7\026T\010\001\004\376"
	.ascii	"\377\005\001V\310\004\036\277\241\376\177V\010\005\377"
	.ascii	"\377\004\374\370#\010\005\375\3753\012\001\000\375\375"
	.ascii	"\002\003\001f\010\005\377\3778l\304\200#\010\005\377"
	.ascii	"\377\211\306\004?>\001?>\001?>V\306\004?>\001?>V\306"
	.ascii	"\004\036?!?\036V\310\004\377\376!?\036V\310\004\036"
	.ascii	"?!\376\377D\306\004?>\003\001V\306\004\0227%?\032D\010"
	.ascii	"\001\004\177\377\204V\306\004\037? \037?V\306\004\007"
	.ascii	"\0370\037\007x\306\004\007?8\0078?\007g\306\0041;\016"
	.ascii	"\016;1V\310\004\017\237\360\177\037V\306\00419-'#E\012"
	.ascii	"\005\020\376\357\001\000\001\003\002\023\012\011\377"
	.ascii	"\003E\012\005\001\357\376\020\002\003\001\000V\242\004"
	.ascii	"\002\001\003\002\001"
	.global	u8g2_font_haxrcorp4089_tr_columns
	.section	.rodata.u8g2_font_haxrcorp4089_tr_columns,"a"
	.type	u8g2_font_haxrcorp4089_tr_columns, %object
	.size	u8g2_font_haxrcorp4089_tr_columns, 923
u8g2_font_haxrcorp4089_tr_columns:
	.ascii	"_\200_\002\004\004\001\004\005\010\012\000\376\007\376"
	.ascii	"\010\377\000\000\000\000\000\000\325\000\330\000\334"
	.ascii	"\000\342\000\352\000\367\000\001\001\012\001\016\001"
	.ascii	"\027\001 \001(\0010\0015\001=\001A\001K\001S\001X\001"
	.ascii	"`\001h\001p\001x\001\200\001\210\001\220\001\230\001"
	.ascii	"\234\001\241\001\247\001\257\001\265\001\275\001\310"
	.ascii	"\001\320\001\330\001\340\001\350\001\360\001\370\001"
	.ascii	"\000\002\010\002\014\002\024\002\034\002$\002.\0026"
	.ascii	"\002>\002F\002N\002V\002^\002f\002n\002v\002\200\002"
	.ascii	"\210\002\220\002\230\002\241\002\253\002\264\002\274"
	.ascii	"\002\304\002\312\002\321\002\330\002\337\002\346\002"
	.ascii	"\355\002\362\002\371\002\000\003\004\003\013\003\022"
	.ascii	"\003\026\003 \003'\003.\0035\003<\003B\003H\003N\003"
	.ascii	"U\003\\\003f\003m\003t\003{\003\204\003\211\003\222"
	.ascii	"\003\002\000\004\022\347\004_4\343\004\007\000\007V"
	.ascii	"\305\004\012\037\012\037\012V\011\005L\222\377\222d"
	.ascii	"\000\000\001\000\000x\347\004B%\022\010$R!g\347\004"
	.ascii	"6IIV X\022\343\004\0074\011\005|\202\001\000\000\001"
	.ascii	"4\011\005\001\202|\001\000\000V\345\004\012\004\037"
	.ascii	"\004\012V\305\004\004\004\037\004\004#C\004\004\003"
	.ascii	"V\201\004\001\001\001\001\001\022!\004\001x\347\004"
	.ascii	"@ \020\010\004\002\001V\347\004>QIE>#\347\004\002\177"
	.ascii	"V\347\004BaQIFV\347\004\"AII6V\347\004\030\024\022\177"
	.ascii	"\020V\347\004'EEE9V\347\004>III2V\347\004\001\001a\031"
	.ascii	"\007V\347\0046III6V\347\004&III>\022\244\004\011#\246"
	.ascii	"\004 \0314\305\004\004\012\021V\243\004\005\005\005"
	.ascii	"\005\0054\305\004\021\012\004V\347\004\002\001Q\011"
	.ascii	"\006\211\010\005~\201\231\245\245\275\241\036V\347\004"
	.ascii	"~\011\011\011~V\347\004\177III6V\347\004>AAA\"V\347"
	.ascii	"\004\177AAA>V\347\004\177IIIAV\347\004\177\011\011\011"
	.ascii	"\001V\347\004>AAI:V\347\004\177\010\010\010\177\022"
	.ascii	"\347\004\177V\347\004 @@@?V\347\004\177\010\024\"AV"
	.ascii	"\347\004\177@@@@x\347\004\177\002\004\010\004\002\177"
	.ascii	"V\347\004\177\004\010\020\177V\347\004>AAA>V\347\004"
	.ascii	"\177\011\011\011\006V\350\004>AAA\276V\347\004\177\011"
	.ascii	"\031)FV\347\004&III2V\347\004\001\001\177\001\001V\347"
	.ascii	"\004?@@@?V\347\004\007\030`\030\007x\347\004?@@?@@?"
	.ascii	"V\347\004c\024\010\024cV\347\004\003\004x\004\003V\347"
	.ascii	"\004aQIEC4\011\005\377\001\001\001\001\001x\347\004"
	.ascii	"\001\002\004\010\020 @4\011\005\001\001\377\001\001"
	.ascii	"\001V\343\004\004\002\001\002\004V!\004\001\001\001"
	.ascii	"\001\0014\343\004\001\002\004E\245\004\016\021\021\037"
	.ascii	"E\347\004\177DD8E\245\004\016\021\021\012E\347\0048"
	.ascii	"DD\177E\245\004\016\025\025\006#\347\004~\011E\247\004"
	.ascii	"\016QQ?E\347\004\177\004\004x\022\347\004}#\351\004"
	.ascii	"\000\375\001\000E\347\004\177\020(D\022\347\004\177"
	.ascii	"x\245\004\037\001\001\036\001\001\036E\245\004\037\001"
	.ascii	"\001\036E\245\004\016\021\021\016E\247\004\177\021\021"
	.ascii	"\016E\247\004\016\021\021\1774\245\004\037\001\0014"
	.ascii	"\245\004\022\025\0114\347\004\004\177\004E\245\004\017"
	.ascii	"\020\020\037E\245\004\017\020\020\017x\245\004\017\020"
	.ascii	"\020\017\020\020\017E\245\004\033\004\004\033E\247\004"
	.ascii	"\017PP?E\245\004\031\025\025\0234\011\005\020\356\001"
	.ascii	"\000\000\001\022\011\005\377\0014\011\005\001\356\020"
	.ascii	"\001\000\000g\242\004\002\001\001\002\002\001"
