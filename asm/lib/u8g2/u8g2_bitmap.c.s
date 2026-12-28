@ Main firmware build of lib/u8g2/u8g2_bitmap.c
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
	.file	"u8g2_bitmap.c"
	.text
	.section	.text.u8g2_SetBitmapMode,"ax",%progbits
	.align	1
	.global	u8g2_SetBitmapMode
	.syntax unified
	.thumb
	.thumb_func
	.type	u8g2_SetBitmapMode, %function
u8g2_SetBitmapMode:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	strb	r1, [r0, #145]
	bx	lr
	.size	u8g2_SetBitmapMode, .-u8g2_SetBitmapMode
	.section	.text.u8g2_DrawHorizontalBitmap,"ax",%progbits
	.align	1
	.global	u8g2_DrawHorizontalBitmap
	.syntax unified
	.thumb
	.thumb_func
	.type	u8g2_DrawHorizontalBitmap, %function
u8g2_DrawHorizontalBitmap:
	@ args = 4, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r2, r4, r5, r6, r7, r8, r9, r10, fp, lr}
	adds	r6, r1, r3
	adds	r3, r2, #1
	uxth	r3, r3
	uxth	r6, r6
	ldrb	r9, [r0, #146]	@ zero_extendqisi2
	str	r3, [sp]
	mov	r3, r6
	mov	r5, r0
	mov	r4, r1
	mov	r8, r2
	bl	u8g2_IsIntersection
	cbz	r0, .L2
	clz	r10, r9
	lsr	r10, r10, #5
	movs	r7, #128
	mov	fp, #0
.L4:
	cmp	r6, r4
	bne	.L8
	strb	r9, [r5, #146]
.L2:
	add	sp, sp, #12
	@ sp needed
	pop	{r4, r5, r6, r7, r8, r9, r10, fp, pc}
.L8:
	ldr	r3, [sp, #48]
	ldrb	r3, [r3]	@ zero_extendqisi2
	tst	r7, r3
	beq	.L5
	strb	r9, [r5, #146]
	str	fp, [sp]
.L12:
	movs	r3, #1
	mov	r2, r8
	mov	r1, r4
	mov	r0, r5
	bl	u8g2_DrawHVLine
.L6:
	lsrs	r7, r7, #1
	it	eq
	ldreq	r3, [sp, #48]
	add	r4, r4, #1
	it	eq
	addeq	r3, r3, #1
	uxth	r4, r4
	itt	eq
	streq	r3, [sp, #48]
	moveq	r7, #128
	b	.L4
.L5:
	ldrb	r3, [r5, #145]	@ zero_extendqisi2
	cmp	r3, #0
	bne	.L6
	strb	r10, [r5, #146]
	str	r3, [sp]
	b	.L12
	.size	u8g2_DrawHorizontalBitmap, .-u8g2_DrawHorizontalBitmap
	.section	.text.u8g2_DrawBitmap,"ax",%progbits
	.align	1
	.global	u8g2_DrawBitmap
	.syntax unified
	.thumb
	.thumb_func
	.type	u8g2_DrawBitmap, %function
u8g2_DrawBitmap:
	@ args = 8, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r4, r5, r6, r7, r8, r9, r10, lr}
	ldrh	r5, [sp, #40]
	ldr	r10, [sp, #44]
	lsls	r6, r3, #3
	uxth	r6, r6
	add	r5, r5, r2
	mov	r8, r3
	uxth	r5, r5
	adds	r3, r6, r1
	str	r5, [sp]
	uxth	r3, r3
	mov	r9, r0
	mov	r7, r1
	mov	r4, r2
	bl	u8g2_IsIntersection
	cbnz	r0, .L14
.L13:
	add	sp, sp, #8
	@ sp needed
	pop	{r4, r5, r6, r7, r8, r9, r10, pc}
.L15:
	str	r10, [sp]
	mov	r2, r4
	mov	r3, r6
	mov	r1, r7
	mov	r0, r9
	bl	u8g2_DrawHorizontalBitmap
	adds	r4, r4, #1
	add	r10, r10, r8
	uxth	r4, r4
.L14:
	cmp	r5, r4
	bne	.L15
	b	.L13
	.size	u8g2_DrawBitmap, .-u8g2_DrawBitmap
	.section	.text.u8g2_DrawHXBM,"ax",%progbits
	.align	1
	.global	u8g2_DrawHXBM
	.syntax unified
	.thumb
	.thumb_func
	.type	u8g2_DrawHXBM, %function
u8g2_DrawHXBM:
	@ args = 4, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r2, r4, r5, r6, r7, r8, r9, r10, fp, lr}
	adds	r7, r1, r3
	adds	r3, r2, #1
	uxth	r3, r3
	uxth	r7, r7
	ldrb	r9, [r0, #146]	@ zero_extendqisi2
	str	r3, [sp]
	mov	r3, r7
	mov	r5, r0
	mov	r4, r1
	mov	r8, r2
	bl	u8g2_IsIntersection
	cbz	r0, .L18
	clz	r10, r9
	lsr	r10, r10, #5
	movs	r6, #1
	mov	fp, #0
.L20:
	cmp	r7, r4
	bne	.L24
	strb	r9, [r5, #146]
.L18:
	add	sp, sp, #12
	@ sp needed
	pop	{r4, r5, r6, r7, r8, r9, r10, fp, pc}
.L24:
	ldr	r3, [sp, #48]
	ldrb	r3, [r3]	@ zero_extendqisi2
	tst	r6, r3
	beq	.L21
	strb	r9, [r5, #146]
	str	fp, [sp]
.L28:
	movs	r3, #1
	mov	r2, r8
	mov	r1, r4
	mov	r0, r5
	bl	u8g2_DrawHVLine
.L22:
	lsls	r6, r6, #1
	ands	r6, r6, #255
	it	eq
	ldreq	r3, [sp, #48]
	add	r4, r4, #1
	it	eq
	addeq	r3, r3, #1
	uxth	r4, r4
	itt	eq
	streq	r3, [sp, #48]
	moveq	r6, #1
	b	.L20
.L21:
	ldrb	r3, [r5, #145]	@ zero_extendqisi2
	cmp	r3, #0
	bne	.L22
	strb	r10, [r5, #146]
	str	r3, [sp]
	b	.L28
	.size	u8g2_DrawHXBM, .-u8g2_DrawHXBM
	.section	.text.u8g2_DrawXBM,"ax",%progbits
	.align	1
	.global	u8g2_DrawXBM
	.syntax unified
	.thumb
	.thumb_func
	.type	u8g2_DrawXBM, %function
u8g2_DrawXBM:
	@ args = 8, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r4, r5, r6, r7, r8, r9, r10, lr}
	ldrh	r5, [sp, #40]
	ldr	r10, [sp, #44]
	add	r5, r5, r2
	mov	r6, r3
	uxth	r5, r5
	add	r3, r3, r1
	str	r5, [sp]
	uxth	r3, r3
	mov	r9, r0
	mov	r7, r1
	mov	r4, r2
	bl	u8g2_IsIntersection
	cbz	r0, .L29
	add	r8, r6, #7
	ubfx	r8, r8, #3, #13
.L31:
	cmp	r5, r4
	bne	.L32
.L29:
	add	sp, sp, #8
	@ sp needed
	pop	{r4, r5, r6, r7, r8, r9, r10, pc}
.L32:
	str	r10, [sp]
	mov	r2, r4
	mov	r3, r6
	mov	r1, r7
	mov	r0, r9
	adds	r4, r4, #1
	bl	u8g2_DrawHXBM
	add	r10, r10, r8
	uxth	r4, r4
	b	.L31
	.size	u8g2_DrawXBM, .-u8g2_DrawXBM
	.section	.text.u8g2_DrawHXBMP,"ax",%progbits
	.align	1
	.global	u8g2_DrawHXBMP
	.syntax unified
	.thumb
	.thumb_func
	.type	u8g2_DrawHXBMP, %function
u8g2_DrawHXBMP:
	@ args = 4, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	b	u8g2_DrawHXBM
	.size	u8g2_DrawHXBMP, .-u8g2_DrawHXBMP
	.section	.text.u8g2_DrawXBMP,"ax",%progbits
	.align	1
	.global	u8g2_DrawXBMP
	.syntax unified
	.thumb
	.thumb_func
	.type	u8g2_DrawXBMP, %function
u8g2_DrawXBMP:
	@ args = 8, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	push	{r4}
	ldrh	r4, [sp, #4]
	str	r4, [sp, #4]
	ldr	r4, [sp], #4
	b	u8g2_DrawXBM
	.size	u8g2_DrawXBMP, .-u8g2_DrawXBMP
