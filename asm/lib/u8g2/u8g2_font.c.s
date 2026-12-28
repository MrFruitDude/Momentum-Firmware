@ Main firmware build of lib/u8g2/u8g2_font.c
@ hand-written: u8g2_font_decode_get_unsigned_bits u8g2_font_decode_glyph u8g2_font_decode_len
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
	adds	r4, r4, r1		@ r4 = bit position after this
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
	.section	.text.u8g2_font_get_glyph_data,"ax",%progbits
	.align	1
	.global	u8g2_font_get_glyph_data
	.syntax unified
	.thumb
	.thumb_func
	.type	u8g2_font_get_glyph_data, %function
u8g2_font_get_glyph_data:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	ldr	r3, [r0, #88]
	cmp	r1, #255
	push	{r4, r5, r6, lr}
	add	r3, r3, #23
	mov	r5, r1
	bhi	.L59
	cmp	r1, #96
	bls	.L60
	ldrh	r2, [r0, #136]
.L71:
	add	r3, r3, r2
.L64:
	ldrb	r0, [r3, #1]	@ zero_extendqisi2
	cbz	r0, .L58
	ldrb	r2, [r3]	@ zero_extendqisi2
	cmp	r2, r5
	bne	.L63
	adds	r0, r3, #2
.L58:
	pop	{r4, r5, r6, pc}
.L60:
	cmp	r1, #64
	bls	.L64
	ldrh	r2, [r0, #134]
	b	.L71
.L63:
	add	r3, r3, r0
	b	.L64
.L59:
	ldrh	r2, [r0, #138]
	adds	r4, r3, r2
	mov	r6, r4
.L65:
	movs	r1, #0
	mov	r0, r6
	bl	u8g2_font_get_word
	movs	r1, #2
	add	r4, r4, r0
	mov	r0, r6
	bl	u8g2_font_get_word
	cmp	r5, r0
	add	r6, r6, #4
	bhi	.L65
.L67:
	ldrh	r0, [r4]	@ unaligned
	rev16	r3, r0
	uxth	r3, r3
	cmp	r0, #0
	beq	.L58
	cmp	r5, r3
	bne	.L66
	adds	r0, r4, #3
	b	.L58
.L66:
	ldrb	r3, [r4, #2]	@ zero_extendqisi2
	add	r4, r4, r3
	b	.L67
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
	cbz	r0, .L72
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
.L72:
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
.L81:
	ldrb	r1, [r4, #1]!	@ zero_extendqisi2
	ldr	r3, [r5, #4]
	mov	r0, r5
	blx	r3
	cmp	r0, r6
	mov	r1, r0
	beq	.L80
	cmp	r0, r7
	beq	.L81
	mov	r0, r5
	bl	u8g2_font_get_glyph_data
	cmp	r0, #0
	bne	.L81
.L78:
	pop	{r3, r4, r5, r6, r7, pc}
.L80:
	movs	r0, #1
	b	.L78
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
	.section	.text.u8g2_GetGlyphWidth,"ax",%progbits
	.align	1
	.global	u8g2_GetGlyphWidth
	.syntax unified
	.thumb
	.thumb_func
	.type	u8g2_GetGlyphWidth, %function
u8g2_GetGlyphWidth:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, lr}
	mov	r4, r0
	bl	u8g2_font_get_glyph_data
	mov	r1, r0
	cbz	r0, .L84
	add	r5, r4, #96
	mov	r0, r4
	bl	u8g2_font_setup_decode
	ldrb	r1, [r4, #122]	@ zero_extendqisi2
	mov	r0, r5
	bl	u8g2_font_decode_get_signed_bits
	ldrb	r1, [r4, #123]	@ zero_extendqisi2
	strb	r0, [r4, #144]
	mov	r0, r5
	bl	u8g2_font_decode_get_signed_bits
	ldrb	r1, [r4, #124]	@ zero_extendqisi2
	mov	r0, r5
	pop	{r3, r4, r5, lr}
	b	u8g2_font_decode_get_signed_bits
.L84:
	pop	{r3, r4, r5, pc}
	.size	u8g2_GetGlyphWidth, .-u8g2_GetGlyphWidth
	.section	.text.u8g2_string_width,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	u8g2_string_width, %function
u8g2_string_width:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, r6, r7, r8, r9, lr}
	movs	r4, #0
	strb	r4, [r0, #106]
	mov	r6, r1
	mov	r5, r0
	bl	u8x8_utf8_init
	subs	r6, r6, #1
	mov	r9, r4
	movw	r7, #65535
	movw	r8, #65534
.L86:
	ldrb	r1, [r6, #1]!	@ zero_extendqisi2
	ldr	r3, [r5, #4]
	mov	r0, r5
	blx	r3
	cmp	r0, r7
	mov	r1, r0
	beq	.L87
	cmp	r0, r8
	beq	.L86
	mov	r0, r5
	bl	u8g2_GetGlyphWidth
	uxth	r9, r0
	uxtah	r4, r4, r0
	b	.L86
.L87:
	ldrsb	r3, [r5, #106]
	cbz	r3, .L85
	sub	r9, r4, r9
	ldrsb	r4, [r5, #144]
	add	r3, r3, r9
	add	r4, r4, r3
.L85:
	mov	r0, r4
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
	bhi	.L95
	tbb	[pc, r3]
.L97:
	.byte	(.L100-.L97)/2
	.byte	(.L99-.L97)/2
	.byte	(.L98-.L97)/2
	.byte	(.L96-.L97)/2
	.p2align 1
.L100:
	ldr	r3, [r0, #92]
	blx	r3
	add	r0, r0, r5
.L104:
	uxth	r5, r0
.L95:
	mov	r1, r7
	strh	r6, [r4, #100]	@ movhi
	strh	r5, [r4, #102]	@ movhi
	mov	r0, r4
	bl	u8g2_font_get_glyph_data
	mov	r1, r0
	cbz	r0, .L101
	mov	r0, r4
	bl	u8g2_font_decode_glyph
	uxth	r0, r0
.L101:
	pop	{r3, r4, r5, r6, r7, pc}
.L99:
	ldr	r3, [r0, #92]
	blx	r3
	subs	r0, r6, r0
.L105:
	uxth	r6, r0
	b	.L95
.L98:
	ldr	r3, [r0, #92]
	blx	r3
	subs	r0, r5, r0
	b	.L104
.L96:
	ldr	r3, [r0, #92]
	blx	r3
	add	r0, r0, r6
	b	.L105
	.size	u8g2_DrawGlyph, .-u8g2_DrawGlyph
	.section	.text.u8g2_draw_string,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	u8g2_draw_string, %function
u8g2_draw_string:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, r8, r9, r10, lr}
	mov	r6, r3
	mov	r7, r0
	mov	r4, r1
	mov	r5, r2
	bl	u8x8_utf8_init
	subs	r6, r6, #1
	mov	r10, #0
	movw	r8, #65535
	movw	r9, #65534
.L107:
	ldr	r3, [r7, #4]
	ldrb	r1, [r6, #1]!	@ zero_extendqisi2
	mov	r0, r7
	blx	r3
	cmp	r0, r8
	mov	r3, r0
	beq	.L108
	cmp	r0, r9
	beq	.L107
	mov	r2, r5
	mov	r1, r4
	mov	r0, r7
	bl	u8g2_DrawGlyph
	ldrb	r3, [r7, #112]	@ zero_extendqisi2
	cmp	r3, #3
	bhi	.L110
	tbb	[pc, r3]
.L112:
	.byte	(.L115-.L112)/2
	.byte	(.L114-.L112)/2
	.byte	(.L113-.L112)/2
	.byte	(.L111-.L112)/2
	.p2align 1
.L115:
	add	r4, r4, r0
.L117:
	uxth	r4, r4
.L110:
	add	r0, r0, r10
	uxth	r10, r0
	b	.L107
.L114:
	add	r5, r5, r0
.L118:
	uxth	r5, r5
	b	.L110
.L113:
	subs	r4, r4, r0
	b	.L117
.L111:
	subs	r5, r5, r0
	b	.L118
.L108:
	mov	r0, r10
	pop	{r4, r5, r6, r7, r8, r9, r10, pc}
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
	ldr	r4, .L120
	str	r4, [r0, #4]
	ldr	r4, [sp], #4
	b	u8g2_draw_string
.L121:
	.align	2
.L120:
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
	ldr	r4, .L123
	str	r4, [r0, #4]
	ldr	r4, [sp], #4
	b	u8g2_draw_string
.L124:
	.align	2
.L123:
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
	ldr	r3, .L132
	str	r3, [r0, #4]
	mov	r6, r0
	mov	r4, r1
	bl	u8x8_utf8_init
	ldr	r3, [sp, #52]
	mov	fp, #0
	add	r10, r3, #-1
	movw	r7, #65535
.L126:
	ldr	r3, [r6, #4]
	ldrb	r1, [r10, #1]!	@ zero_extendqisi2
	mov	r0, r6
	blx	r3
	movw	r3, #65535
	cmp	r0, r3
	mov	r5, r0
	beq	.L127
	movw	r3, #65534
	cmp	r0, r3
	beq	.L126
	mov	r1, r0
	mov	r0, r6
	bl	u8g2_GetGlyphWidth
	ldr	r3, [sp]
	uxth	r9, r0
	cbz	r3, .L129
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
.L130:
	mov	r3, r5
	ldr	r2, [sp, #4]
	mov	r1, r4
	mov	r0, r6
	bl	u8g2_DrawGlyph
	ldr	r3, [sp]
	cbnz	r3, .L131
	add	r4, r4, r8
	subs	r4, r4, r7
	uxth	r4, r4
.L131:
	add	r8, r8, fp
	uxth	fp, r8
	mov	r7, r5
	b	.L126
.L129:
	mov	r2, r7
	ldr	r1, [sp, #48]
	mov	r3, r5
	mov	r0, r6
	bl	u8g2_GetKerning
	sub	r9, r9, r0
	mov	r7, r0
	uxth	r8, r9
	b	.L130
.L127:
	mov	r0, fp
	add	sp, sp, #12
	@ sp needed
	pop	{r4, r5, r6, r7, r8, r9, r10, fp, pc}
.L133:
	.align	2
.L132:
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
	ldr	r3, .L140
	str	r3, [r0, #4]
	mov	r7, r0
	mov	r4, r1
	bl	u8x8_utf8_init
	ldr	r3, [sp, #52]
	mov	r10, #0
	add	r9, r3, #-1
	movw	r8, #65535
	movw	fp, #65534
.L135:
	ldr	r3, [r7, #4]
	ldrb	r1, [r9, #1]!	@ zero_extendqisi2
	mov	r0, r7
	blx	r3
	movw	r3, #65535
	cmp	r0, r3
	mov	r6, r0
	beq	.L136
	cmp	r0, fp
	beq	.L135
	mov	r1, r0
	mov	r0, r7
	bl	u8g2_GetGlyphWidth
	ldr	r3, [sp, #4]
	uxth	r5, r0
	cbz	r3, .L138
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
.L139:
	add	r8, r8, r10
	ldr	r2, [sp]
	mov	r3, r6
	mov	r1, r4
	mov	r0, r7
	uxth	r10, r8
	bl	u8g2_DrawGlyph
	mov	r8, r6
	b	.L135
.L138:
	mov	r2, r8
	ldr	r1, [sp, #48]
	mov	r3, r6
	mov	r0, r7
	bl	u8g2_GetKerningByTable
	subs	r5, r5, r0
	uxth	r8, r5
	uxtah	r5, r4, r5
	uxth	r4, r5
	b	.L139
.L136:
	mov	r0, r10
	add	sp, sp, #12
	@ sp needed
	pop	{r4, r5, r6, r7, r8, r9, r10, fp, pc}
.L141:
	.align	2
.L140:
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
	cbz	r3, .L142
	ldrb	r3, [r0, #141]	@ zero_extendqisi2
	ldrsb	r4, [r0, #129]
	ldrsb	r1, [r0, #130]
	strb	r4, [r0, #142]
	strb	r1, [r0, #143]
	cbz	r3, .L142
	cmp	r3, #1
	bne	.L146
	ldrsb	r3, [r0, #131]
	cmp	r3, r4
	it	lt
	movlt	r3, r4
	strb	r3, [r0, #142]
	ldrsb	r3, [r0, #132]
	cmp	r1, r3
	ble	.L142
	strb	r3, [r0, #143]
.L142:
	pop	{r4, pc}
.L146:
	ldrsb	r2, [r0, #128]
	ldrsb	r3, [r0, #126]
	add	r3, r3, r2
	cmp	r4, r3
	it	lt
	strblt	r3, [r0, #142]
	cmp	r1, r2
	it	gt
	strbgt	r2, [r0, #143]
	b	.L142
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
	ldr	r3, .L155
	str	r3, [r0, #92]
	bx	lr
.L156:
	.align	2
.L155:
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
	ldr	r3, .L158
	str	r3, [r0, #92]
	bx	lr
.L159:
	.align	2
.L158:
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
	ldr	r3, .L161
	str	r3, [r0, #92]
	bx	lr
.L162:
	.align	2
.L161:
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
	ldr	r3, .L164
	str	r3, [r0, #92]
	bx	lr
.L165:
	.align	2
.L164:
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
	beq	.L166
	str	r1, [r0, #88]
	adds	r0, r0, #116
	bl	u8g2_read_font_info
	mov	r0, r4
	pop	{r4, lr}
	b	u8g2_UpdateRefHeight
.L166:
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
	ldr	r3, .L169
	str	r3, [r0, #4]
	b	u8g2_is_all_valid.constprop.0
.L170:
	.align	2
.L169:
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
	ldr	r3, .L173
	str	r3, [r0, #4]
	b	u8g2_string_width
.L174:
	.align	2
.L173:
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
	ldr	r3, .L183
	str	r3, [r0, #4]
	sub	sp, sp, #20
	mov	r5, r0
	mov	r6, r1
	movw	r4, #65534
.L176:
	ldrb	r1, [r6], #1	@ zero_extendqisi2
	ldr	r3, [r5, #4]
	mov	r0, r5
	blx	r3
	cmp	r0, r4
	mov	r1, r0
	beq	.L176
	movw	r8, #65535
	cmp	r0, r8
	beq	.L181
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
.L178:
	ldrb	r1, [r6], #1	@ zero_extendqisi2
	ldr	r3, [r5, #4]
	mov	r0, r5
	blx	r3
	cmp	r0, r9
	mov	r1, r0
	beq	.L178
	cmp	r0, r8
	beq	.L180
	add	r3, sp, #14
	str	r7, [sp]
	add	r2, sp, #13
	mov	r0, r5
	bl	u8g2_GetGlyphHorizontalProperties
	ldrsb	r3, [sp, #15]
	add	r3, r3, r4
	uxth	r4, r3
	b	.L178
.L180:
	ldrb	r3, [sp, #13]	@ zero_extendqisi2
	ldrsb	r2, [sp, #14]
	add	r3, r3, r2
	adds	r0, r4, r3
	uxth	r0, r0
.L177:
	add	sp, sp, #20
	@ sp needed
	pop	{r4, r5, r6, r7, r8, r9, pc}
.L181:
	movs	r0, #0
	b	.L177
.L184:
	.align	2
.L183:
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
	ldr	r3, .L186
	str	r3, [r0, #4]
	bl	u8g2_string_width
	uxth	r0, r0
	pop	{r3, pc}
.L187:
	.align	2
.L186:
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
