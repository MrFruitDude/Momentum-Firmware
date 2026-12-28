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
	str	r0, [sp, #4]
	cmp	r1, r3
	ite	hi
	subhi	r7, r1, r3
	subls	r7, r3, r1
	cmp	r2, r9
	mov	r4, r1
	mov	r5, r2
	mov	r6, r3
	uxth	r7, r7
	bls	.L4
	sub	r8, r2, r9
	uxth	r8, r8
	cmp	r7, r8
	bcc	.L13
.L6:
	mov	r3, r8
	cmp	r4, r6
	mov	r8, r7
	mov	r7, r3
	bls	.L15
	mov	r3, r5
	mov	r5, r9
	mov	r9, r3
	mov	r3, r4
	mov	r4, r6
	mov	r6, r3
.L15:
	mov	fp, #0
	b	.L5
.L4:
	sub	r8, r9, r2
	uxth	r8, r8
	cmp	r7, r8
	bcs	.L6
	mov	r6, r9
	mov	r4, r2
	mov	r9, r3
	mov	r5, r1
	b	.L18
.L13:
	mov	r4, r9
	mov	r5, r3
	mov	r6, r2
	mov	r9, r1
.L18:
	mov	fp, #1
.L5:
	movw	r2, #65534
	cmp	r5, r9
	ite	cc
	movcc	r9, #1
	movcs	r9, #-1
	cmp	r6, r2
	it	cs
	movcs	r6, r2
	sbfx	r10, r8, #1, #16
	uxth	r6, r6
	uxtb	r7, r7
.L8:
	cmp	r6, r4
	bcs	.L12
	add	sp, sp, #12
	@ sp needed
	pop	{r4, r5, r6, r7, r8, r9, r10, fp, pc}
.L12:
	cmp	fp, #0
	bne	.L9
	mov	r2, r5
	mov	r1, r4
.L19:
	sub	r10, r10, r7
	ldr	r0, [sp, #4]
	bl	u8g2_DrawPixel
	uxth	r2, r10
	sxth	r10, r10
	cmp	r10, #0
	itt	lt
	addlt	r5, r5, r9
	addlt	r2, r2, r8
	add	r4, r4, #1
	itt	lt
	uxthlt	r5, r5
	sxthlt	r10, r2
	uxth	r4, r4
	b	.L8
.L9:
	mov	r2, r4
	mov	r1, r5
	b	.L19
	.size	u8g2_DrawLine, .-u8g2_DrawLine
