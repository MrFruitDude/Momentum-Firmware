@ Main firmware build of lib/u8g2/u8g2_box.c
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
	.file	"u8g2_box.c"
	.text
	.section	.text.u8g2_DrawBox,"ax",%progbits
	.align	1
	.global	u8g2_DrawBox
	.syntax unified
	.thumb
	.thumb_func
	.type	u8g2_DrawBox, %function
u8g2_DrawBox:
	@ args = 4, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r2, r4, r5, r6, r7, r8, r9, lr}
	ldrh	r5, [sp, #40]
	add	r5, r5, r2
	mov	r7, r3
	uxth	r5, r5
	adds	r3, r1, r3
	str	r5, [sp]
	uxth	r3, r3
	mov	r8, r0
	mov	r6, r1
	mov	r4, r2
	bl	u8g2_IsIntersection
	cbz	r0, .L1
	mov	r9, #0
.L2:
	cmp	r5, r4
	bne	.L3
.L1:
	add	sp, sp, #12
	@ sp needed
	pop	{r4, r5, r6, r7, r8, r9, pc}
.L3:
	mov	r2, r4
	str	r9, [sp]
	mov	r3, r7
	mov	r1, r6
	mov	r0, r8
	adds	r4, r4, #1
	bl	u8g2_DrawHVLine
	uxth	r4, r4
	b	.L2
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
	cbz	r0, .L6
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
.L6:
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
	mov	r10, r3
	ldrh	r3, [sp, #64]
	str	r3, [sp, #16]
	adds	r5, r2, r3
	add	r6, r1, r10
	uxth	r6, r6
	uxth	r5, r5
	str	r5, [sp]
	mov	r3, r6
	ldrh	r4, [sp, #68]
	mov	r8, r0
	mov	r9, r1
	mov	fp, r2
	bl	u8g2_IsIntersection
	cmp	r0, #0
	beq	.L8
	add	r3, fp, r4
	uxth	r3, r3
	add	r7, r9, r4
	str	r3, [sp, #12]
	uxth	r7, r7
	movs	r3, #2
	subs	r6, r6, r4
	ldr	r2, [sp, #12]
	str	r3, [sp]
	mov	r1, r7
	mov	r3, r4
	mov	r0, r8
	subs	r6, r6, #1
	bl	u8g2_DrawDisc
	uxth	r6, r6
	movs	r3, #1
	subs	r5, r5, r4
	mov	r1, r6
	ldr	r2, [sp, #12]
	str	r3, [sp]
	mov	r0, r8
	mov	r3, r4
	subs	r5, r5, #1
	bl	u8g2_DrawDisc
	uxth	r5, r5
	movs	r3, #4
	str	r3, [sp]
	mov	r2, r5
	mov	r3, r4
	mov	r1, r7
	mov	r0, r8
	bl	u8g2_DrawDisc
	movs	r3, #8
	mov	r1, r6
	lsls	r6, r4, #1
	str	r3, [sp]
	mov	r2, r5
	mov	r3, r4
	mov	r0, r8
	uxth	r6, r6
	bl	u8g2_DrawDisc
	sub	r3, r10, r6
	uxth	r3, r3
	cmp	r3, #2
	bls	.L11
	adds	r7, r7, #1
	uxth	r1, r7
	adds	r4, r4, #1
	subs	r7, r3, #2
	uxth	r7, r7
	uxth	r4, r4
	mov	r3, r7
	mov	r2, fp
	mov	r0, r8
	str	r4, [sp]
	str	r1, [sp, #20]
	bl	u8g2_DrawBox
	ldr	r1, [sp, #20]
	str	r4, [sp]
	mov	r3, r7
	mov	r2, r5
	mov	r0, r8
	bl	u8g2_DrawBox
.L11:
	ldr	r3, [sp, #16]
	subs	r3, r3, r6
	uxth	r3, r3
	cmp	r3, #2
	bls	.L8
	ldr	r2, [sp, #12]
	subs	r3, r3, #2
	uxth	r3, r3
	adds	r2, r2, #1
	str	r3, [sp, #64]
	uxth	r2, r2
	mov	r3, r10
	mov	r1, r9
	mov	r0, r8
	add	sp, sp, #28
	@ sp needed
	pop	{r4, r5, r6, r7, r8, r9, r10, fp, lr}
	b	u8g2_DrawBox
.L8:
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
	@ args = 8, pretend = 0, frame = 8
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, r8, r9, r10, fp, lr}
	sub	sp, sp, #20
	mov	r10, r3
	ldrh	fp, [sp, #56]
	ldrh	r4, [sp, #60]
	add	r5, r2, fp
	adds	r3, r1, r3
	uxth	r5, r5
	uxth	r3, r3
	str	r5, [sp]
	mov	r6, r0
	mov	r8, r1
	mov	r9, r2
	str	r3, [sp, #12]
	bl	u8g2_IsIntersection
	cmp	r0, #0
	beq	.L13
	add	r2, r9, r4
	uxth	r3, r2
	str	r3, [sp, #8]
	ldr	r3, [sp, #12]
	ldr	r2, [sp, #8]
	subs	r3, r3, r4
	subs	r3, r3, #1
	add	r7, r8, r4
	uxth	r3, r3
	uxth	r7, r7
	str	r3, [sp, #12]
	movs	r3, #2
	str	r3, [sp]
	mov	r1, r7
	mov	r3, r4
	mov	r0, r6
	bl	u8g2_DrawCircle
	subs	r5, r5, r4
	movs	r3, #1
	ldrd	r2, r1, [sp, #8]
	str	r3, [sp]
	mov	r0, r6
	mov	r3, r4
	subs	r5, r5, #1
	bl	u8g2_DrawCircle
	uxth	r5, r5
	movs	r3, #4
	mov	r2, r5
	str	r3, [sp]
	mov	r1, r7
	mov	r3, r4
	mov	r0, r6
	bl	u8g2_DrawCircle
	movs	r3, #8
	str	r3, [sp]
	mov	r3, r4
	lsls	r4, r4, #1
	uxth	r4, r4
	mov	r2, r5
	sub	r5, r10, r4
	ldr	r1, [sp, #12]
	mov	r0, r6
	uxth	r5, r5
	bl	u8g2_DrawCircle
	sub	r4, fp, r4
	cmp	r5, #2
	uxth	r4, r4
	bls	.L16
	adds	r7, r7, #1
	subs	r5, r5, #2
	uxth	r7, r7
	uxth	r5, r5
	mov	r3, r5
	mov	r2, r9
	mov	r1, r7
	mov	r0, r6
	add	fp, fp, #-1
	bl	u8g2_DrawHLine
	add	r2, r9, fp
	mov	r3, r5
	uxth	r2, r2
	mov	r1, r7
	mov	r0, r6
	bl	u8g2_DrawHLine
.L16:
	cmp	r4, #2
	bls	.L13
	ldr	r5, [sp, #8]
	subs	r4, r4, #2
	adds	r5, r5, #1
	uxth	r5, r5
	uxth	r4, r4
	mov	r3, r4
	mov	r2, r5
	mov	r1, r8
	mov	r0, r6
	bl	u8g2_DrawVLine
	add	r10, r10, #-1
	add	r1, r8, r10
	mov	r3, r4
	mov	r2, r5
	uxth	r1, r1
	mov	r0, r6
	add	sp, sp, #20
	@ sp needed
	pop	{r4, r5, r6, r7, r8, r9, r10, fp, lr}
	b	u8g2_DrawVLine
.L13:
	add	sp, sp, #20
	@ sp needed
	pop	{r4, r5, r6, r7, r8, r9, r10, fp, pc}
	.size	u8g2_DrawRFrame, .-u8g2_DrawRFrame
