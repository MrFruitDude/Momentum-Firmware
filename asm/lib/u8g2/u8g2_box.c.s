@ Main firmware build of lib/u8g2/u8g2_box.c
@ hand-written: u8g2_DrawBox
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
	.file	"u8g2_box.c"
	.text
	.section	.text.u8g2_has_round_parts,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	u8g2_has_round_parts, %function
u8g2_has_round_parts:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	cmp	r3, #1
	push	{r4, lr}
	mov	r4, r0
	mov	r0, r3
	bne	.L3
	ldrb	r3, [r4, #146]	@ zero_extendqisi2
	cmp	r3, #1
	bhi	.L2
	cmp	r1, #2
	bls	.L2
	cmp	r2, #2
	bls	.L2
	orrs	r1, r1, r2
	lsrs	r0, r1, #15
.L2:
	pop	{r4, pc}
.L3:
	movs	r0, #1
	b	.L2
	.size	u8g2_has_round_parts, .-u8g2_has_round_parts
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
	.section	.text.u8g2_DrawFrame,"ax",%progbits
	.align	1
	.global	u8g2_DrawFrame
	.syntax unified
	.thumb
	.thumb_func
	.type	u8g2_DrawFrame, %function
u8g2_DrawFrame:
	@ args = 4, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r2, r4, r5, r6, r7, r8, r9, r10, fp, lr}
	ldrh	r9, [sp, #48]
	mov	r8, r3
	add	r6, r2, r9
	adds	r3, r1, r3
	uxth	r10, r3
	uxth	r6, r6
	str	r6, [sp]
	mov	r3, r10
	mov	r4, r0
	mov	r5, r1
	mov	r7, r2
	bl	u8g2_IsIntersection
	cbz	r0, .L12
	movs	r3, #0
	str	r3, [sp]
	mov	r2, r7
	mov	r3, r8
	mov	r1, r5
	mov	r0, r4
	mov	fp, #1
	bl	u8g2_DrawHVLine
	mov	r3, r9
	mov	r2, r7
	mov	r1, r5
	mov	r0, r4
	str	fp, [sp]
	bl	u8g2_DrawHVLine
	add	r1, r10, #-1
	mov	r3, r9
	mov	r2, r7
	mov	r0, r4
	str	fp, [sp]
	uxth	r1, r1
	bl	u8g2_DrawHVLine
	subs	r2, r6, #1
	movs	r3, #0
	str	r3, [sp, #48]
	uxth	r2, r2
	mov	r3, r8
	mov	r1, r5
	mov	r0, r4
	add	sp, sp, #12
	@ sp needed
	pop	{r4, r5, r6, r7, r8, r9, r10, fp, lr}
	b	u8g2_DrawHVLine
.L12:
	add	sp, sp, #12
	@ sp needed
	pop	{r4, r5, r6, r7, r8, r9, r10, fp, pc}
	.size	u8g2_DrawFrame, .-u8g2_DrawFrame
	.section	.text.u8g2_DrawRBox,"ax",%progbits
	.align	1
	.global	u8g2_DrawRBox
	.syntax unified
	.thumb
	.thumb_func
	.type	u8g2_DrawRBox, %function
u8g2_DrawRBox:
	@ args = 8, pretend = 0, frame = 16
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, r8, r9, r10, fp, lr}
	sub	sp, sp, #28
	mov	r8, r3
	ldrh	r3, [sp, #64]
	str	r3, [sp, #12]
	adds	r6, r2, r3
	add	r10, r1, r8
	uxth	r10, r10
	uxth	r6, r6
	str	r6, [sp]
	mov	r3, r10
	ldrh	r4, [sp, #68]
	mov	r5, r0
	mov	r7, r1
	mov	r9, r2
	bl	u8g2_IsIntersection
	cmp	r0, #0
	beq	.L14
	ldr	r2, [sp, #12]
	mov	r3, r4
	mov	r1, r8
	mov	r0, r5
	bl	u8g2_has_round_parts
	cbz	r0, .L17
	sub	r10, r10, r4
	add	r10, r10, #-1
	uxth	r3, r10
	add	fp, r7, r4
	uxth	fp, fp
	add	r2, r9, r4
	str	r3, [sp, #16]
	movs	r3, #2
	uxth	r2, r2
	str	r3, [sp]
	mov	r1, fp
	mov	r3, r4
	mov	r0, r5
	sub	r10, r6, r4
	str	r2, [sp, #20]
	bl	u8g2_DrawDisc
	movs	r3, #1
	ldrd	r1, r2, [sp, #16]
	str	r3, [sp]
	mov	r0, r5
	mov	r3, r4
	add	r10, r10, #-1
	bl	u8g2_DrawDisc
	uxth	r10, r10
	movs	r3, #4
	str	r3, [sp]
	mov	r2, r10
	mov	r3, r4
	mov	r1, fp
	mov	r0, r5
	bl	u8g2_DrawDisc
	movs	r3, #8
	str	r3, [sp]
	ldr	r1, [sp, #16]
	mov	r3, r4
	mov	r2, r10
	mov	r0, r5
	bl	u8g2_DrawDisc
	adds	r4, r4, #1
	uxth	r4, r4
.L17:
	lsl	r10, r4, #1
	uxth	r10, r10
	sub	fp, r8, r10
	uxth	fp, fp
	add	r3, fp, #-1
	uxth	r3, r3
	movw	r2, #65532
	cmp	r3, r2
	bhi	.L18
	adds	r1, r4, r7
	uxth	r1, r1
	mov	r3, fp
	mov	r2, r9
	mov	r0, r5
	str	r4, [sp]
	str	r1, [sp, #16]
	bl	u8g2_DrawBox
	subs	r2, r6, r4
	ldr	r1, [sp, #16]
	str	r4, [sp]
	mov	r3, fp
	uxth	r2, r2
	mov	r0, r5
	bl	u8g2_DrawBox
.L18:
	ldr	r3, [sp, #12]
	sub	r3, r3, r10
	uxth	r3, r3
	subs	r2, r3, #1
	uxth	r2, r2
	movw	r1, #65532
	cmp	r2, r1
	bhi	.L14
	add	r2, r4, r9
	str	r3, [sp, #64]
	uxth	r2, r2
	mov	r3, r8
	mov	r1, r7
	mov	r0, r5
	add	sp, sp, #28
	@ sp needed
	pop	{r4, r5, r6, r7, r8, r9, r10, fp, lr}
	b	u8g2_DrawBox
.L14:
	add	sp, sp, #28
	@ sp needed
	pop	{r4, r5, r6, r7, r8, r9, r10, fp, pc}
	.size	u8g2_DrawRBox, .-u8g2_DrawRBox
	.section	.text.u8g2_DrawRFrame,"ax",%progbits
	.align	1
	.global	u8g2_DrawRFrame
	.syntax unified
	.thumb
	.thumb_func
	.type	u8g2_DrawRFrame, %function
u8g2_DrawRFrame:
	@ args = 8, pretend = 0, frame = 16
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, r8, r9, r10, fp, lr}
	sub	sp, sp, #28
	mov	r6, r3
	ldrh	r7, [sp, #64]
	ldrh	r4, [sp, #68]
	add	r8, r2, r7
	adds	r3, r1, r3
	uxth	r8, r8
	uxth	r3, r3
	str	r8, [sp]
	mov	r5, r0
	mov	r9, r1
	mov	r10, r2
	str	r3, [sp, #8]
	bl	u8g2_IsIntersection
	cmp	r0, #0
	beq	.L23
	mov	r3, r4
	mov	r2, r7
	mov	r1, r6
	mov	r0, r5
	bl	u8g2_has_round_parts
	cmp	r0, #0
	beq	.L26
	ldr	r3, [sp, #8]
	subs	r3, r3, r4
	subs	r3, r3, #1
	uxth	r3, r3
	str	r3, [sp, #12]
	sub	r3, r8, r4
	subs	r3, r3, #1
	add	fp, r9, r4
	uxth	r3, r3
	uxth	fp, fp
	add	r2, r10, r4
	str	r3, [sp, #16]
	movs	r3, #2
	uxth	r2, r2
	str	r3, [sp]
	mov	r1, fp
	mov	r3, r4
	mov	r0, r5
	str	r2, [sp, #20]
	bl	u8g2_DrawCircle
	movs	r3, #1
	ldr	r2, [sp, #20]
	ldr	r1, [sp, #12]
	str	r3, [sp]
	mov	r0, r5
	mov	r3, r4
	bl	u8g2_DrawCircle
	movs	r3, #4
	ldr	r2, [sp, #16]
	str	r3, [sp]
	mov	r1, fp
	mov	r3, r4
	mov	r0, r5
	bl	u8g2_DrawCircle
	movs	r3, #8
	str	r3, [sp]
	ldrd	r1, r2, [sp, #12]
	mov	r3, r4
	mov	r0, r5
	bl	u8g2_DrawCircle
	adds	r4, r4, #1
	uxth	r4, r4
.L26:
	lsl	fp, r4, #1
	uxth	fp, fp
	sub	r6, r6, fp
	uxth	r6, r6
	subs	r3, r6, #1
	uxth	r3, r3
	movw	r2, #65532
	cmp	r3, r2
	bhi	.L27
	add	r1, r4, r9
	uxth	r1, r1
	mov	r3, r6
	mov	r2, r10
	mov	r0, r5
	str	r1, [sp, #12]
	bl	u8g2_DrawHLine
	add	r2, r8, #-1
	ldr	r1, [sp, #12]
	mov	r3, r6
	uxth	r2, r2
	mov	r0, r5
	bl	u8g2_DrawHLine
.L27:
	sub	r7, r7, fp
	uxth	r7, r7
	subs	r3, r7, #1
	uxth	r3, r3
	movw	r2, #65532
	cmp	r3, r2
	bhi	.L23
	add	r4, r4, r10
	uxth	r4, r4
	mov	r3, r7
	mov	r2, r4
	mov	r1, r9
	mov	r0, r5
	bl	u8g2_DrawVLine
	ldr	r3, [sp, #8]
	subs	r1, r3, #1
	mov	r2, r4
	mov	r3, r7
	uxth	r1, r1
	mov	r0, r5
	add	sp, sp, #28
	@ sp needed
	pop	{r4, r5, r6, r7, r8, r9, r10, fp, lr}
	b	u8g2_DrawVLine
.L23:
	add	sp, sp, #28
	@ sp needed
	pop	{r4, r5, r6, r7, r8, r9, r10, fp, pc}
	.size	u8g2_DrawRFrame, .-u8g2_DrawRFrame
