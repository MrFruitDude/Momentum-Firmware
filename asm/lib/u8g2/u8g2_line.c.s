@ Main firmware build of lib/u8g2/u8g2_line.c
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
	.file	"u8g2_line.c"
	.text
	.section	.text.u8g2_DrawLine,"ax",%progbits
	.align	1
	.global	u8g2_DrawLine
	.syntax unified
	.thumb
	.thumb_func
	.type	u8g2_DrawLine, %function
u8g2_DrawLine:
	@ args = 4, pretend = 0, frame = 8
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r2, r4, r5, r6, r7, r8, r9, r10, fp, lr}
	ldrh	r9, [sp, #48]
	cmp	r1, r3
	ite	hi
	subhi	r8, r1, r3
	subls	r8, r3, r1
	cmp	r2, r9
	mov	r4, r1
	mov	r6, r2
	mov	r5, r3
	uxth	r8, r8
	bls	.L4
	sub	r7, r2, r9
	uxth	r7, r7
	cmp	r8, r7
	mov	r10, r7
	bcc	.L14
.L6:
	cmp	r4, r5
	mov	r3, r8
	bls	.L5
	mov	r2, r6
	mov	r6, r9
	mov	r9, r2
	mov	r2, r4
	mov	r4, r5
	mov	r5, r2
.L5:
	movw	r2, #65534
	cmp	r5, r2
	it	cs
	movcs	r5, r2
	uxth	r5, r5
	cbnz	r7, .L7
	cmp	r8, r10
	itet	cc
	movcc	r1, r6
	movcs	r1, r4
	movcc	r6, r4
	subs	r3, r5, r4
	cmp	r8, r10
	ite	cs
	movcs	r2, #0
	movcc	r2, #1
	adds	r3, r3, #1
	str	r2, [sp, #48]
	uxth	r3, r3
	mov	r2, r6
	add	sp, sp, #12
	@ sp needed
	pop	{r4, r5, r6, r7, r8, r9, r10, fp, lr}
	b	u8g2_DrawHVLine
.L4:
	sub	r7, r9, r2
	uxth	r7, r7
	cmp	r8, r7
	mov	r10, r7
	bcs	.L6
	mov	r2, r5
	mov	r3, r7
	mov	r5, r9
	mov	r4, r6
	mov	r7, r8
	mov	r9, r2
	mov	r6, r1
	b	.L5
.L14:
	mov	r3, r7
	mov	r6, r5
	mov	r4, r9
	mov	r7, r8
	mov	r5, r2
	mov	r9, r1
	b	.L5
.L7:
	cmp	r6, r9
	ite	cc
	movcc	r9, #1
	movcs	r9, #-1
	sbfx	fp, r3, #1, #16
	uxtb	r7, r7
.L10:
	cmp	r5, r4
	bcs	.L13
	add	sp, sp, #12
	@ sp needed
	pop	{r4, r5, r6, r7, r8, r9, r10, fp, pc}
.L13:
	cmp	r8, r10
	iteet	cs
	movcs	r2, r6
	movcc	r1, r6
	movcc	r2, r4
	movcs	r1, r4
	strd	r0, r3, [sp]
	sub	fp, fp, r7
	bl	u8g2_DrawPixel
	ldrd	r0, r3, [sp]
	uxth	r2, fp
	sxth	fp, fp
	cmp	fp, #0
	itt	lt
	addlt	r6, r6, r9
	addlt	r2, r2, r3
	add	r4, r4, #1
	itt	lt
	uxthlt	r6, r6
	sxthlt	fp, r2
	uxth	r4, r4
	b	.L10
	.size	u8g2_DrawLine, .-u8g2_DrawLine
