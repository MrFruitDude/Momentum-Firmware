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
	cmp	r1, r3
	ldrh	r4, [sp, #48]
	mov	r10, r0
	mov	r7, r1
	mov	r5, r3
	bls	.L2
	sub	r8, r1, r3
	cmp	r2, r4
	uxth	r0, r8
	bls	.L3
	subs	r6, r2, r4
	uxth	r6, r6
	cmp	r0, r6
	bcc	.L21
	movw	r3, #65534
	cmp	r1, r3
	it	cs
	movcs	r7, r3
	mov	r3, r5
	mov	r5, r4
	mov	r4, r3
	mov	r3, r6
	mov	r9, #0
	mov	r6, r0
	mov	fp, #1
	mov	r0, r3
.L5:
	uxtb	r3, r0
	sbfx	r8, r6, #1, #16
	str	r3, [sp, #4]
.L9:
	cmp	r4, r7
	bls	.L14
	add	sp, sp, #12
	@ sp needed
	pop	{r4, r5, r6, r7, r8, r9, r10, fp, pc}
.L2:
	sub	r8, r3, r1
	cmp	r2, r4
	uxth	r0, r8
	bls	.L6
	subs	r6, r2, r4
	uxth	r6, r6
	cmp	r0, r6
	bcc	.L21
.L22:
	mov	r3, r6
	mov	r6, r0
	mov	r0, r3
	mov	r3, r5
	mov	r5, r2
	mov	r2, r3
	mov	r3, r4
	mov	r9, #0
	mov	r4, r7
	mov	r7, r3
.L4:
	cmp	r5, r7
	ite	cc
	movcc	fp, #1
	movcs	fp, #-1
.L7:
	movw	r3, #65534
	cmp	r2, r3
	it	cs
	movcs	r2, r3
	uxth	r7, r2
	cmp	r0, #0
	bne	.L5
	cmp	r9, #0
	bne	.L20
	mov	r2, r5
	mov	r5, r4
.L10:
	subs	r3, r7, r4
	adds	r3, r3, #1
	uxth	r3, r3
	mov	r1, r5
	mov	r0, r10
	str	r9, [sp, #48]
	add	sp, sp, #12
	@ sp needed
	pop	{r4, r5, r6, r7, r8, r9, r10, fp, lr}
	b	u8g2_DrawHVLine
.L6:
	subs	r6, r4, r2
	uxth	r6, r6
	cmp	r0, r6
	bcs	.L22
.L17:
	mov	r3, r5
	mov	r5, r7
	mov	r7, r3
	mov	r3, r4
	mov	r4, r2
	mov	r2, r3
.L21:
	mov	r9, #1
	b	.L4
.L3:
	subs	r6, r4, r2
	uxth	r6, r6
	cmp	r0, r6
	bcc	.L17
	mov	r3, r6
	mov	r6, r0
	mov	r0, r3
	mov	r3, r4
	mov	r2, r1
	mov	r4, r5
	mov	r9, #0
	mov	r5, r3
	mov	fp, #-1
	b	.L7
.L20:
	mov	r2, r4
	b	.L10
.L14:
	cmp	r9, #0
	bne	.L11
	mov	r2, r5
	mov	r1, r4
.L23:
	mov	r0, r10
	bl	u8g2_DrawPixel
	ldr	r3, [sp, #4]
	sub	r3, r8, r3
	sxth	r8, r3
	cmp	r8, #0
	uxth	r2, r3
	itt	lt
	addlt	r5, r5, fp
	addlt	r3, r2, r6
	add	r4, r4, #1
	itt	lt
	uxthlt	r5, r5
	sxthlt	r8, r3
	uxth	r4, r4
	b	.L9
.L11:
	mov	r2, r4
	mov	r1, r5
	b	.L23
	.size	u8g2_DrawLine, .-u8g2_DrawLine
