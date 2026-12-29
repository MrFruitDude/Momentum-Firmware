@ Main firmware build of lib/u8g2/u8x8_8x8.c
@ hand-written: -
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
	.file	"u8x8_8x8.c"
	.text
	.section	.text.u8x8_get_glyph_data,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	u8x8_get_glyph_data, %function
u8x8_get_glyph_data:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, lr}
	ldr	r4, [r0, #28]
	ldrb	r5, [r4]	@ zero_extendqisi2
	ldrb	r7, [r4, #1]	@ zero_extendqisi2
	ldrb	r6, [r4, #2]	@ zero_extendqisi2
	ldrb	r4, [r4, #3]	@ zero_extendqisi2
	cmp	r5, r1
	bhi	.L2
	cmp	r7, r1
	bcc	.L2
	smulbb	r4, r4, r6
	uxtb	r4, r4
	subs	r1, r1, r5
	muls	r1, r4, r1
	uxtah	r3, r3, r1
	uxth	r3, r3
	lsls	r3, r3, #3
	adds	r3, r3, #4
	uxth	r3, r3
	subs	r1, r2, #1
	adds	r4, r2, #7
.L3:
	ldr	r5, [r0, #28]
	ldrb	r5, [r5, r3]	@ zero_extendqisi2
	strb	r5, [r1, #1]!
	adds	r3, r3, #1
	cmp	r4, r1
	uxth	r3, r3
	bne	.L3
.L6:
	ldrb	r3, [r0, #35]	@ zero_extendqisi2
	cbnz	r3, .L4
.L1:
	pop	{r4, r5, r6, r7, pc}
.L2:
	movs	r3, #0
	str	r3, [r2]	@ unaligned
	str	r3, [r2, #4]	@ unaligned
	b	.L6
.L4:
	subs	r3, r2, #1
	adds	r2, r2, #7
.L7:
	ldrb	r1, [r3, #1]!	@ zero_extendqisi2
	mvns	r1, r1
	cmp	r2, r3
	strb	r1, [r3]
	bne	.L7
	b	.L1
	.size	u8x8_get_glyph_data, .-u8x8_get_glyph_data
	.section	.text.u8x8_upscale_buf,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	u8x8_upscale_buf, %function
u8x8_upscale_buf:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	adds	r3, r1, #2
	subs	r0, r0, #1
	adds	r1, r1, #10
.L11:
	ldrb	r2, [r0, #1]!	@ zero_extendqisi2
	strb	r2, [r3, #-2]
	strb	r2, [r3, #-1]
	adds	r3, r3, #2
	cmp	r3, r1
	bne	.L11
	bx	lr
	.size	u8x8_upscale_buf, .-u8x8_upscale_buf
	.section	.text.u8x8_ascii_next,"ax",%progbits
	.align	1
	.global	u8x8_ascii_next
	.syntax unified
	.thumb
	.thumb_func
	.type	u8x8_ascii_next, %function
u8x8_ascii_next:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	movw	r0, #65535
	cbz	r1, .L15
	cmp	r1, #10
	it	ne
	movne	r0, r1
	bx	lr
.L15:
	bx	lr
	.size	u8x8_ascii_next, .-u8x8_ascii_next
	.section	.text.u8x8_utf8_next,"ax",%progbits
	.align	1
	.global	u8x8_utf8_next
	.syntax unified
	.thumb
	.thumb_func
	.type	u8x8_utf8_next, %function
u8x8_utf8_next:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	mov	r3, r0
	cmp	r1, #0
	beq	.L28
	cmp	r1, #10
	beq	.L28
	ldrb	r2, [r0, #38]	@ zero_extendqisi2
	cbnz	r2, .L19
	cmp	r1, #251
	bls	.L20
	and	r1, r1, #1
	movs	r2, #5
.L21:
	strb	r2, [r3, #38]
	strh	r1, [r3, #32]	@ movhi
.L26:
	movw	r0, #65534
	bx	lr
.L20:
	cmp	r1, #247
	bls	.L22
	and	r1, r1, #3
	movs	r2, #4
	b	.L21
.L22:
	cmp	r1, #239
	bls	.L23
	and	r1, r1, #7
	movs	r2, #3
	b	.L21
.L23:
	cmp	r1, #223
	bls	.L24
	and	r1, r1, #15
	movs	r2, #2
	b	.L21
.L24:
	cmp	r1, #191
	bls	.L25
	and	r1, r1, #31
	movs	r2, #1
	b	.L21
.L25:
	mov	r0, r1
	bx	lr
.L19:
	subs	r2, r2, #1
	uxtb	r2, r2
	strb	r2, [r0, #38]
	ldrh	r0, [r0, #32]
	and	r1, r1, #63
	orr	r1, r1, r0, lsl #6
	uxth	r0, r1
	strh	r0, [r3, #32]	@ movhi
	cmp	r2, #0
	bne	.L26
.L18:
	bx	lr
.L28:
	movw	r0, #65535
	b	.L18
	.size	u8x8_utf8_next, .-u8x8_utf8_next
	.section	.text.u8x8_SetFont,"ax",%progbits
	.align	1
	.global	u8x8_SetFont
	.syntax unified
	.thumb
	.thumb_func
	.type	u8x8_SetFont, %function
u8x8_SetFont:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	str	r1, [r0, #28]
	bx	lr
	.size	u8x8_SetFont, .-u8x8_SetFont
	.section	.text.u8x8_DrawGlyph,"ax",%progbits
	.align	1
	.global	u8x8_DrawGlyph
	.syntax unified
	.thumb
	.thumb_func
	.type	u8x8_DrawGlyph, %function
u8x8_DrawGlyph:
	@ args = 0, pretend = 0, frame = 24
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, r8, r9, r10, fp, lr}
	sub	sp, sp, #36
	mov	r8, r0
	str	r3, [sp, #16]
	ldr	r3, [r0, #28]
	ldrb	r10, [r3, #2]	@ zero_extendqisi2
	ldrb	r3, [r3, #3]	@ zero_extendqisi2
	add	r3, r3, r2
	uxtb	r3, r3
	str	r3, [sp, #8]
	adds	r3, r1, #1
	add	r7, r10, r1
	uxtb	r3, r3
	mov	r6, r1
	mov	r4, r2
	uxtb	r7, r7
	mov	r9, #0
	add	fp, sp, #24
	str	r3, [sp, #20]
.L32:
	sub	r3, r9, r6
	uxtb	r3, r3
	mov	r5, r6
	str	r3, [sp, #12]
.L31:
	ldr	r3, [sp, #12]
	ldr	r1, [sp, #16]
	adds	r3, r5, r3
	uxtb	r3, r3
	mov	r2, fp
	mov	r0, r8
	bl	u8x8_get_glyph_data
	mov	r1, r5
	adds	r5, r5, #1
	str	fp, [sp]
	movs	r3, #1
	mov	r2, r4
	uxtb	r5, r5
	bl	u8x8_DrawTile
	cmp	r7, r5
	bhi	.L31
	ldr	r2, [sp, #20]
	add	r3, r10, #-1
	cmp	r7, r2
	it	cc
	movcc	r3, #0
	adds	r3, r3, #1
	add	r3, r3, r9
	uxtb	r9, r3
	adds	r4, r4, #1
	ldr	r3, [sp, #8]
	uxtb	r4, r4
	cmp	r3, r4
	bhi	.L32
	add	sp, sp, #36
	@ sp needed
	pop	{r4, r5, r6, r7, r8, r9, r10, fp, pc}
	.size	u8x8_DrawGlyph, .-u8x8_DrawGlyph
	.section	.text.u8x8_draw_string,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	u8x8_draw_string, %function
u8x8_draw_string:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, r6, r7, r8, r9, r10, fp, lr}
	mov	r8, r2
	ldr	r2, [r0, #28]
	movs	r4, #0
	ldrb	r9, [r2, #2]	@ zero_extendqisi2
	strb	r4, [r0, #38]
	mov	r6, r0
	mov	r5, r1
	subs	r7, r3, #1
	movw	r10, #65535
	movw	fp, #65534
.L36:
	ldr	r3, [r6, #4]
	ldrb	r1, [r7, #1]!	@ zero_extendqisi2
	mov	r0, r6
	blx	r3
	cmp	r0, r10
	beq	.L37
	cmp	r0, fp
	beq	.L36
	uxtb	r3, r0
	mov	r1, r5
	mov	r2, r8
	mov	r0, r6
	add	r5, r5, r9
	adds	r4, r4, #1
	bl	u8x8_DrawGlyph
	uxtb	r5, r5
	uxtb	r4, r4
	b	.L36
.L37:
	mov	r0, r4
	pop	{r3, r4, r5, r6, r7, r8, r9, r10, fp, pc}
	.size	u8x8_draw_string, .-u8x8_draw_string
	.section	.text.u8x8_upscale_byte,"ax",%progbits
	.align	1
	.global	u8x8_upscale_byte
	.syntax unified
	.thumb
	.thumb_func
	.type	u8x8_upscale_byte, %function
u8x8_upscale_byte:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	orr	r0, r0, r0, lsl #4
	bic	r0, r0, #240
	lsls	r0, r0, #20
	lsrs	r0, r0, #20
	orr	r0, r0, r0, lsl #2
	bic	r0, r0, #3264
	bic	r0, r0, #12
	lsls	r0, r0, #18
	lsrs	r0, r0, #18
	orr	r0, r0, r0, lsl #1
	bic	r0, r0, #10880
	bic	r0, r0, #42
	lsls	r0, r0, #17
	lsrs	r0, r0, #17
	orr	r0, r0, r0, lsl #1
	bx	lr
	.size	u8x8_upscale_byte, .-u8x8_upscale_byte
	.section	.text.u8x8_Draw2x2Glyph,"ax",%progbits
	.align	1
	.global	u8x8_Draw2x2Glyph
	.syntax unified
	.thumb
	.thumb_func
	.type	u8x8_Draw2x2Glyph, %function
u8x8_Draw2x2Glyph:
	@ args = 0, pretend = 0, frame = 40
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, r8, r9, r10, fp, lr}
	sub	sp, sp, #52
	mov	r4, r2
	str	r3, [sp, #20]
	ldr	r3, [r0, #28]
	ldrb	r2, [r3, #2]	@ zero_extendqisi2
	ldrb	r3, [r3, #3]	@ zero_extendqisi2
	add	r2, r1, r2, lsl #1
	add	r3, r4, r3, lsl #1
	and	r2, r2, #255
	and	r3, r3, #255
	mov	r6, r0
	mov	r9, r1
	str	r2, [sp, #12]
	str	r3, [sp, #16]
	mov	r8, #0
	add	r5, sp, #24
.L43:
	add	r10, r4, #1
	mov	r7, r9
	uxtb	r10, r10
.L42:
	ldr	r1, [sp, #20]
	mov	r3, r8
	mov	r2, r5
	mov	r0, r6
	bl	u8x8_get_glyph_data
	mov	fp, r5
	add	r1, sp, #32
	add	r2, sp, #40
	movs	r3, #0
.L41:
	ldrb	r0, [fp], #1	@ zero_extendqisi2
	bl	u8x8_upscale_byte
	adds	r3, r3, #1
	uxtb	r3, r3
	lsr	ip, r0, #8
	cmp	r3, #8
	strb	ip, [r1], #1
	strb	r0, [r2], #1
	bne	.L41
	mov	r1, r5
	add	r0, sp, #40
	bl	u8x8_upscale_buf
	add	fp, r7, #1
	movs	r3, #1
	mov	r2, r4
	mov	r1, r7
	str	r5, [sp]
	mov	r0, r6
	bl	u8x8_DrawTile
	uxtb	fp, fp
	mov	r1, r5
	add	r0, sp, #44
	bl	u8x8_upscale_buf
	movs	r3, #1
	mov	r2, r4
	mov	r1, fp
	str	r5, [sp]
	mov	r0, r6
	bl	u8x8_DrawTile
	mov	r1, r5
	add	r0, sp, #32
	bl	u8x8_upscale_buf
	movs	r3, #1
	mov	r2, r10
	mov	r1, r7
	str	r5, [sp]
	mov	r0, r6
	bl	u8x8_DrawTile
	mov	r1, r5
	add	r0, sp, #36
	bl	u8x8_upscale_buf
	movs	r3, #1
	str	r5, [sp]
	mov	r2, r10
	mov	r1, fp
	mov	r0, r6
	bl	u8x8_DrawTile
	adds	r7, r7, #2
	ldr	r3, [sp, #12]
	uxtb	r7, r7
	add	r8, r8, #1
	cmp	r3, r7
	uxtb	r8, r8
	bhi	.L42
	ldr	r3, [sp, #16]
	adds	r4, r4, #2
	uxtb	r4, r4
	cmp	r3, r4
	bhi	.L43
	add	sp, sp, #52
	@ sp needed
	pop	{r4, r5, r6, r7, r8, r9, r10, fp, pc}
	.size	u8x8_Draw2x2Glyph, .-u8x8_Draw2x2Glyph
	.section	.text.u8x8_draw_2x2_string,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	u8x8_draw_2x2_string, %function
u8x8_draw_2x2_string:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, r6, r7, r8, r9, r10, fp, lr}
	mov	r9, r2
	ldr	r2, [r0, #28]
	ldrb	r7, [r2, #2]	@ zero_extendqisi2
	movs	r4, #0
	lsls	r7, r7, #1
	mov	r6, r0
	mov	r5, r1
	uxtb	r7, r7
	strb	r4, [r0, #38]
	add	r8, r3, #-1
	movw	r10, #65535
	movw	fp, #65534
.L48:
	ldr	r3, [r6, #4]
	ldrb	r1, [r8, #1]!	@ zero_extendqisi2
	mov	r0, r6
	blx	r3
	cmp	r0, r10
	beq	.L49
	cmp	r0, fp
	beq	.L48
	uxtb	r3, r0
	mov	r1, r5
	mov	r2, r9
	mov	r0, r6
	add	r5, r5, r7
	adds	r4, r4, #1
	bl	u8x8_Draw2x2Glyph
	uxtb	r5, r5
	uxtb	r4, r4
	b	.L48
.L49:
	mov	r0, r4
	pop	{r3, r4, r5, r6, r7, r8, r9, r10, fp, pc}
	.size	u8x8_draw_2x2_string, .-u8x8_draw_2x2_string
	.section	.text.u8x8_Draw1x2Glyph,"ax",%progbits
	.align	1
	.global	u8x8_Draw1x2Glyph
	.syntax unified
	.thumb
	.thumb_func
	.type	u8x8_Draw1x2Glyph, %function
u8x8_Draw1x2Glyph:
	@ args = 0, pretend = 0, frame = 48
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, r8, r9, r10, fp, lr}
	sub	sp, sp, #60
	mov	r6, r0
	str	r3, [sp, #20]
	ldr	r3, [r0, #28]
	ldrb	r10, [r3, #2]	@ zero_extendqisi2
	ldrb	r3, [r3, #3]	@ zero_extendqisi2
	add	r3, r2, r3, lsl #1
	and	r3, r3, #255
	str	r3, [sp, #12]
	adds	r3, r1, #1
	add	r8, r10, r1
	uxtb	r3, r3
	mov	r7, r1
	mov	r4, r2
	uxtb	r8, r8
	mov	r9, #0
	str	r3, [sp, #28]
.L54:
	sub	r3, r9, r7
	uxtb	r3, r3
	str	r3, [sp, #16]
	adds	r3, r4, #1
	uxtb	r3, r3
	mov	r5, r7
	str	r3, [sp, #24]
.L53:
	ldr	r3, [sp, #16]
	ldr	r1, [sp, #20]
	adds	r3, r5, r3
	uxtb	r3, r3
	add	r2, sp, #32
	mov	r0, r6
	bl	u8x8_get_glyph_data
	add	fp, sp, #32
	add	r2, sp, #40
	add	r1, sp, #48
	movs	r3, #8
.L52:
	ldrb	r0, [fp], #1	@ zero_extendqisi2
	bl	u8x8_upscale_byte
	subs	r3, r3, #1
	lsr	ip, r0, #8
	ands	r3, r3, #255
	strb	ip, [r2], #1
	strb	r0, [r1], #1
	bne	.L52
	add	r3, sp, #48
	mov	r1, r5
	str	r3, [sp]
	mov	r2, r4
	movs	r3, #1
	mov	r0, r6
	bl	u8x8_DrawTile
	add	r3, sp, #40
	mov	r1, r5
	adds	r5, r5, #1
	str	r3, [sp]
	ldr	r2, [sp, #24]
	movs	r3, #1
	mov	r0, r6
	uxtb	r5, r5
	bl	u8x8_DrawTile
	cmp	r8, r5
	bhi	.L53
	ldr	r2, [sp, #28]
	add	r3, r10, #-1
	cmp	r8, r2
	it	cc
	movcc	r3, #0
	adds	r3, r3, #1
	add	r3, r3, r9
	uxtb	r9, r3
	adds	r4, r4, #2
	ldr	r3, [sp, #12]
	uxtb	r4, r4
	cmp	r3, r4
	bhi	.L54
	add	sp, sp, #60
	@ sp needed
	pop	{r4, r5, r6, r7, r8, r9, r10, fp, pc}
	.size	u8x8_Draw1x2Glyph, .-u8x8_Draw1x2Glyph
	.section	.text.u8x8_draw_1x2_string,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	u8x8_draw_1x2_string, %function
u8x8_draw_1x2_string:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, r6, r7, r8, r9, r10, fp, lr}
	mov	r8, r2
	ldr	r2, [r0, #28]
	movs	r4, #0
	ldrb	r9, [r2, #2]	@ zero_extendqisi2
	strb	r4, [r0, #38]
	mov	r6, r0
	mov	r5, r1
	subs	r7, r3, #1
	movw	r10, #65535
	movw	fp, #65534
.L59:
	ldr	r3, [r6, #4]
	ldrb	r1, [r7, #1]!	@ zero_extendqisi2
	mov	r0, r6
	blx	r3
	cmp	r0, r10
	beq	.L60
	cmp	r0, fp
	beq	.L59
	uxtb	r3, r0
	mov	r1, r5
	mov	r2, r8
	mov	r0, r6
	add	r5, r5, r9
	adds	r4, r4, #1
	bl	u8x8_Draw1x2Glyph
	uxtb	r5, r5
	uxtb	r4, r4
	b	.L59
.L60:
	mov	r0, r4
	pop	{r3, r4, r5, r6, r7, r8, r9, r10, fp, pc}
	.size	u8x8_draw_1x2_string, .-u8x8_draw_1x2_string
	.section	.text.u8x8_utf8_init,"ax",%progbits
	.align	1
	.global	u8x8_utf8_init
	.syntax unified
	.thumb
	.thumb_func
	.type	u8x8_utf8_init, %function
u8x8_utf8_init:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	movs	r3, #0
	strb	r3, [r0, #38]
	bx	lr
	.size	u8x8_utf8_init, .-u8x8_utf8_init
	.section	.text.u8x8_DrawString,"ax",%progbits
	.align	1
	.global	u8x8_DrawString
	.syntax unified
	.thumb
	.thumb_func
	.type	u8x8_DrawString, %function
u8x8_DrawString:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	push	{r4}
	ldr	r4, .L64
	str	r4, [r0, #4]
	ldr	r4, [sp], #4
	b	u8x8_draw_string
.L65:
	.align	2
.L64:
	.word	u8x8_ascii_next
	.size	u8x8_DrawString, .-u8x8_DrawString
	.section	.text.u8x8_DrawUTF8,"ax",%progbits
	.align	1
	.global	u8x8_DrawUTF8
	.syntax unified
	.thumb
	.thumb_func
	.type	u8x8_DrawUTF8, %function
u8x8_DrawUTF8:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	push	{r4}
	ldr	r4, .L67
	str	r4, [r0, #4]
	ldr	r4, [sp], #4
	b	u8x8_draw_string
.L68:
	.align	2
.L67:
	.word	u8x8_utf8_next
	.size	u8x8_DrawUTF8, .-u8x8_DrawUTF8
	.section	.text.u8x8_Draw2x2String,"ax",%progbits
	.align	1
	.global	u8x8_Draw2x2String
	.syntax unified
	.thumb
	.thumb_func
	.type	u8x8_Draw2x2String, %function
u8x8_Draw2x2String:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	push	{r4}
	ldr	r4, .L70
	str	r4, [r0, #4]
	ldr	r4, [sp], #4
	b	u8x8_draw_2x2_string
.L71:
	.align	2
.L70:
	.word	u8x8_ascii_next
	.size	u8x8_Draw2x2String, .-u8x8_Draw2x2String
	.section	.text.u8x8_Draw2x2UTF8,"ax",%progbits
	.align	1
	.global	u8x8_Draw2x2UTF8
	.syntax unified
	.thumb
	.thumb_func
	.type	u8x8_Draw2x2UTF8, %function
u8x8_Draw2x2UTF8:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	push	{r4}
	ldr	r4, .L73
	str	r4, [r0, #4]
	ldr	r4, [sp], #4
	b	u8x8_draw_2x2_string
.L74:
	.align	2
.L73:
	.word	u8x8_utf8_next
	.size	u8x8_Draw2x2UTF8, .-u8x8_Draw2x2UTF8
	.section	.text.u8x8_Draw1x2String,"ax",%progbits
	.align	1
	.global	u8x8_Draw1x2String
	.syntax unified
	.thumb
	.thumb_func
	.type	u8x8_Draw1x2String, %function
u8x8_Draw1x2String:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	push	{r4}
	ldr	r4, .L76
	str	r4, [r0, #4]
	ldr	r4, [sp], #4
	b	u8x8_draw_1x2_string
.L77:
	.align	2
.L76:
	.word	u8x8_ascii_next
	.size	u8x8_Draw1x2String, .-u8x8_Draw1x2String
	.section	.text.u8x8_Draw1x2UTF8,"ax",%progbits
	.align	1
	.global	u8x8_Draw1x2UTF8
	.syntax unified
	.thumb
	.thumb_func
	.type	u8x8_Draw1x2UTF8, %function
u8x8_Draw1x2UTF8:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	push	{r4}
	ldr	r4, .L79
	str	r4, [r0, #4]
	ldr	r4, [sp], #4
	b	u8x8_draw_1x2_string
.L80:
	.align	2
.L79:
	.word	u8x8_utf8_next
	.size	u8x8_Draw1x2UTF8, .-u8x8_Draw1x2UTF8
	.section	.text.u8x8_GetUTF8Len,"ax",%progbits
	.align	1
	.global	u8x8_GetUTF8Len
	.syntax unified
	.thumb
	.thumb_func
	.type	u8x8_GetUTF8Len, %function
u8x8_GetUTF8Len:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, r8, lr}
	movs	r4, #0
	mov	r6, r0
	strb	r4, [r0, #38]
	subs	r5, r1, #1
	movw	r7, #65535
	movw	r8, #65534
.L82:
	ldrb	r1, [r5, #1]!	@ zero_extendqisi2
	mov	r0, r6
	bl	u8x8_utf8_next
	cmp	r0, r7
	beq	.L83
	cmp	r0, r8
	beq	.L82
	adds	r4, r4, #1
	uxtb	r4, r4
	b	.L82
.L83:
	mov	r0, r4
	pop	{r4, r5, r6, r7, r8, pc}
	.size	u8x8_GetUTF8Len, .-u8x8_GetUTF8Len
