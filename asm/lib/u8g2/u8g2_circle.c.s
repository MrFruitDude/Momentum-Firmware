@ Main firmware build of lib/u8g2/u8g2_circle.c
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
	.file	"u8g2_circle.c"
	.text
	.section	.text.u8g2_draw_circle_section,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	u8g2_draw_circle_section, %function
u8g2_draw_circle_section:
	@ args = 8, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, r6, r7, r8, r9, lr}
	ldrb	r9, [sp, #36]	@ zero_extendqisi2
	ldrh	r8, [sp, #32]
	tst	r9, #1
	mov	r7, r0
	mov	r5, r1
	mov	r6, r2
	mov	r4, r3
	beq	.L2
	adds	r1, r3, r1
	sub	r2, r8, r2
	uxth	r2, r2
	uxth	r1, r1
	bl	u8g2_DrawPixel
	sub	r2, r8, r5
	adds	r1, r4, r6
	uxth	r2, r2
	uxth	r1, r1
	mov	r0, r7
	bl	u8g2_DrawPixel
.L2:
	tst	r9, #2
	beq	.L3
	sub	r2, r8, r6
	subs	r1, r4, r5
	uxth	r2, r2
	uxth	r1, r1
	mov	r0, r7
	bl	u8g2_DrawPixel
	sub	r2, r8, r5
	subs	r1, r4, r6
	uxth	r2, r2
	uxth	r1, r1
	mov	r0, r7
	bl	u8g2_DrawPixel
.L3:
	tst	r9, #8
	beq	.L4
	add	r2, r8, r6
	adds	r1, r4, r5
	uxth	r2, r2
	uxth	r1, r1
	mov	r0, r7
	bl	u8g2_DrawPixel
	add	r2, r5, r8
	adds	r1, r4, r6
	uxth	r2, r2
	uxth	r1, r1
	mov	r0, r7
	bl	u8g2_DrawPixel
.L4:
	tst	r9, #4
	beq	.L1
	subs	r1, r4, r5
	add	r2, r8, r6
	mov	r0, r7
	uxth	r2, r2
	uxth	r1, r1
	bl	u8g2_DrawPixel
	add	r5, r5, r8
	subs	r1, r4, r6
	uxth	r2, r5
	mov	r0, r7
	uxth	r1, r1
	pop	{r3, r4, r5, r6, r7, r8, r9, lr}
	b	u8g2_DrawPixel
.L1:
	pop	{r3, r4, r5, r6, r7, r8, r9, pc}
	.size	u8g2_draw_circle_section, .-u8g2_draw_circle_section
	.section	.text.u8g2_draw_ellipse_section,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	u8g2_draw_ellipse_section, %function
u8g2_draw_ellipse_section:
	@ args = 8, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, r6, r7, r8, r9, lr}
	ldrb	r9, [sp, #36]	@ zero_extendqisi2
	ldrh	r5, [sp, #32]
	tst	r9, #1
	mov	r8, r0
	mov	r6, r1
	mov	r7, r2
	mov	r4, r3
	beq	.L16
	subs	r2, r5, r2
	adds	r1, r3, r1
	uxth	r2, r2
	uxth	r1, r1
	bl	u8g2_DrawPixel
.L16:
	tst	r9, #2
	beq	.L17
	subs	r2, r5, r7
	subs	r1, r4, r6
	uxth	r2, r2
	uxth	r1, r1
	mov	r0, r8
	bl	u8g2_DrawPixel
.L17:
	tst	r9, #8
	beq	.L18
	adds	r2, r5, r7
	adds	r1, r4, r6
	uxth	r2, r2
	uxth	r1, r1
	mov	r0, r8
	bl	u8g2_DrawPixel
.L18:
	tst	r9, #4
	beq	.L15
	adds	r2, r5, r7
	subs	r1, r4, r6
	mov	r0, r8
	uxth	r2, r2
	pop	{r3, r4, r5, r6, r7, r8, r9, lr}
	uxth	r1, r1
	b	u8g2_DrawPixel
.L15:
	pop	{r3, r4, r5, r6, r7, r8, r9, pc}
	.size	u8g2_draw_ellipse_section, .-u8g2_draw_ellipse_section
	.section	.text.u8g2_draw_disc_section,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	u8g2_draw_disc_section, %function
u8g2_draw_disc_section:
	@ args = 8, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, r8, r9, r10, lr}
	ldrb	r9, [sp, #36]	@ zero_extendqisi2
	ldrh	r8, [sp, #32]
	tst	r9, #1
	mov	r7, r0
	mov	r4, r1
	mov	r6, r2
	mov	r5, r3
	beq	.L30
	adds	r3, r2, #1
	adds	r1, r5, r1
	sub	r2, r8, r2
	uxth	r3, r3
	uxth	r2, r2
	uxth	r1, r1
	bl	u8g2_DrawVLine
	adds	r3, r4, #1
	sub	r2, r8, r4
	adds	r1, r5, r6
	uxth	r3, r3
	uxth	r2, r2
	uxth	r1, r1
	mov	r0, r7
	bl	u8g2_DrawVLine
.L30:
	tst	r9, #2
	beq	.L31
	adds	r3, r6, #1
	sub	r2, r8, r6
	subs	r1, r5, r4
	uxth	r3, r3
	uxth	r2, r2
	uxth	r1, r1
	mov	r0, r7
	bl	u8g2_DrawVLine
	adds	r3, r4, #1
	sub	r2, r8, r4
	subs	r1, r5, r6
	uxth	r3, r3
	uxth	r2, r2
	uxth	r1, r1
	mov	r0, r7
	bl	u8g2_DrawVLine
.L31:
	tst	r9, #8
	beq	.L32
	adds	r3, r6, #1
	adds	r1, r5, r4
	uxth	r3, r3
	mov	r2, r8
	uxth	r1, r1
	mov	r0, r7
	bl	u8g2_DrawVLine
	adds	r3, r4, #1
	adds	r1, r5, r6
	uxth	r3, r3
	mov	r2, r8
	uxth	r1, r1
	mov	r0, r7
	bl	u8g2_DrawVLine
.L32:
	tst	r9, #4
	beq	.L29
	subs	r1, r5, r4
	adds	r3, r6, #1
	mov	r2, r8
	mov	r0, r7
	uxth	r3, r3
	uxth	r1, r1
	bl	u8g2_DrawVLine
	adds	r4, r4, #1
	subs	r1, r5, r6
	uxth	r3, r4
	mov	r2, r8
	mov	r0, r7
	uxth	r1, r1
	pop	{r4, r5, r6, r7, r8, r9, r10, lr}
	b	u8g2_DrawVLine
.L29:
	pop	{r4, r5, r6, r7, r8, r9, r10, pc}
	.size	u8g2_draw_disc_section, .-u8g2_draw_disc_section
	.section	.text.u8g2_draw_filled_ellipse_section,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	u8g2_draw_filled_ellipse_section, %function
u8g2_draw_filled_ellipse_section:
	@ args = 8, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, r8, r9, r10, lr}
	ldrb	r9, [sp, #36]	@ zero_extendqisi2
	ldrh	r8, [sp, #32]
	tst	r9, #1
	mov	r7, r0
	mov	r6, r1
	mov	r4, r2
	mov	r5, r3
	beq	.L44
	adds	r3, r2, #1
	adds	r1, r5, r1
	sub	r2, r8, r2
	uxth	r3, r3
	uxth	r2, r2
	uxth	r1, r1
	bl	u8g2_DrawVLine
.L44:
	tst	r9, #2
	beq	.L45
	adds	r3, r4, #1
	sub	r2, r8, r4
	subs	r1, r5, r6
	uxth	r3, r3
	uxth	r2, r2
	uxth	r1, r1
	mov	r0, r7
	bl	u8g2_DrawVLine
.L45:
	tst	r9, #8
	beq	.L46
	adds	r3, r4, #1
	adds	r1, r5, r6
	uxth	r3, r3
	mov	r2, r8
	uxth	r1, r1
	mov	r0, r7
	bl	u8g2_DrawVLine
.L46:
	tst	r9, #4
	beq	.L43
	adds	r4, r4, #1
	subs	r1, r5, r6
	uxth	r3, r4
	mov	r2, r8
	mov	r0, r7
	uxth	r1, r1
	pop	{r4, r5, r6, r7, r8, r9, r10, lr}
	b	u8g2_DrawVLine
.L43:
	pop	{r4, r5, r6, r7, r8, r9, r10, pc}
	.size	u8g2_draw_filled_ellipse_section, .-u8g2_draw_filled_ellipse_section
	.section	.text.u8g2_DrawCircle,"ax",%progbits
	.align	1
	.global	u8g2_DrawCircle
	.syntax unified
	.thumb
	.thumb_func
	.type	u8g2_DrawCircle, %function
u8g2_DrawCircle:
	@ args = 4, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r2, r4, r5, r6, r7, r8, r9, r10, fp, lr}
	mov	r9, r2
	mov	r4, r3
	add	r5, r9, #1
	adds	r3, r3, #1
	add	r5, r5, r4
	add	r3, r3, r1
	mov	r8, r1
	subs	r2, r2, r4
	subs	r1, r1, r4
	uxth	r5, r5
	str	r5, [sp]
	uxth	r3, r3
	uxth	r2, r2
	uxth	r1, r1
	ldrb	fp, [sp, #48]	@ zero_extendqisi2
	mov	r10, r0
	bl	u8g2_IsIntersection
	cbz	r0, .L57
	strd	r9, fp, [sp]
	mov	r3, r8
	mov	r2, r4
	movs	r1, #0
	mov	r0, r10
	rsb	r7, r4, r4, lsl #15
	bl	u8g2_draw_circle_section
	rsb	r5, r4, #1
	lsls	r7, r7, #1
	sxth	r5, r5
	sxth	r7, r7
	movs	r6, #0
.L59:
	cmp	r4, r6
	bhi	.L61
.L57:
	add	sp, sp, #12
	@ sp needed
	pop	{r4, r5, r6, r7, r8, r9, r10, fp, pc}
.L61:
	cmp	r5, #0
	blt	.L60
	adds	r3, r7, #2
	subs	r4, r4, #1
	sxth	r7, r3
	uxtah	r3, r5, r3
	uxth	r4, r4
	sxth	r5, r3
.L60:
	adds	r6, r6, #1
	uxth	r6, r6
	add	r5, r5, r6, lsl #1
	strd	r9, fp, [sp]
	adds	r5, r5, #1
	mov	r3, r8
	mov	r2, r4
	mov	r1, r6
	mov	r0, r10
	sxth	r5, r5
	bl	u8g2_draw_circle_section
	b	.L59
	.size	u8g2_DrawCircle, .-u8g2_DrawCircle
	.section	.text.u8g2_DrawDisc,"ax",%progbits
	.align	1
	.global	u8g2_DrawDisc
	.syntax unified
	.thumb
	.thumb_func
	.type	u8g2_DrawDisc, %function
u8g2_DrawDisc:
	@ args = 4, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r2, r4, r5, r6, r7, r8, r9, r10, fp, lr}
	mov	r9, r2
	mov	r4, r3
	add	r5, r9, #1
	adds	r3, r3, #1
	add	r5, r5, r4
	add	r3, r3, r1
	mov	r8, r1
	subs	r2, r2, r4
	subs	r1, r1, r4
	uxth	r5, r5
	str	r5, [sp]
	uxth	r3, r3
	uxth	r2, r2
	uxth	r1, r1
	ldrb	fp, [sp, #48]	@ zero_extendqisi2
	mov	r10, r0
	bl	u8g2_IsIntersection
	cbz	r0, .L63
	strd	r9, fp, [sp]
	mov	r3, r8
	mov	r2, r4
	movs	r1, #0
	mov	r0, r10
	rsb	r7, r4, r4, lsl #15
	bl	u8g2_draw_disc_section
	rsb	r5, r4, #1
	lsls	r7, r7, #1
	sxth	r5, r5
	sxth	r7, r7
	movs	r6, #0
.L65:
	cmp	r4, r6
	bhi	.L67
.L63:
	add	sp, sp, #12
	@ sp needed
	pop	{r4, r5, r6, r7, r8, r9, r10, fp, pc}
.L67:
	cmp	r5, #0
	blt	.L66
	adds	r3, r7, #2
	subs	r4, r4, #1
	sxth	r7, r3
	uxtah	r3, r5, r3
	uxth	r4, r4
	sxth	r5, r3
.L66:
	adds	r6, r6, #1
	uxth	r6, r6
	add	r5, r5, r6, lsl #1
	strd	r9, fp, [sp]
	adds	r5, r5, #1
	mov	r3, r8
	mov	r2, r4
	mov	r1, r6
	mov	r0, r10
	sxth	r5, r5
	bl	u8g2_draw_disc_section
	b	.L65
	.size	u8g2_DrawDisc, .-u8g2_DrawDisc
	.section	.text.u8g2_DrawEllipse,"ax",%progbits
	.align	1
	.global	u8g2_DrawEllipse
	.syntax unified
	.thumb
	.thumb_func
	.type	u8g2_DrawEllipse, %function
u8g2_DrawEllipse:
	@ args = 8, pretend = 0, frame = 40
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, r8, r9, r10, fp, lr}
	sub	sp, sp, #52
	mov	r5, r3
	ldrh	r4, [sp, #88]
	ldrb	r3, [sp, #92]	@ zero_extendqisi2
	str	r3, [sp, #40]
	mov	r6, r2
	adds	r7, r4, #1
	adds	r3, r5, #1
	add	r7, r7, r6
	add	r3, r3, r1
	str	r1, [sp, #20]
	subs	r2, r2, r4
	subs	r1, r1, r5
	uxth	r7, r7
	str	r7, [sp]
	uxth	r3, r3
	uxth	r2, r2
	uxth	r1, r1
	str	r0, [sp, #36]
	bl	u8g2_IsIntersection
	cmp	r0, #0
	beq	.L69
	mul	r3, r5, r5
	str	r3, [sp, #28]
	lsls	r3, r3, #1
	str	r3, [sp, #12]
	mul	r3, r4, r4
	str	r3, [sp, #32]
	lsls	r3, r3, #1
	str	r3, [sp, #16]
	rsb	r3, r5, #1
	subs	r3, r3, r5
	muls	r3, r4, r3
	mul	fp, r3, r4
	ldr	r3, [sp, #16]
	str	r5, [sp, #24]
	movs	r7, #0
	mul	r10, r3, r5
	mov	r8, r7
	mov	r9, r7
.L72:
	ldr	r3, [sp, #28]
	ldr	r0, [sp, #36]
	add	r3, r9, r3
	str	r3, [sp, #44]
	ldr	r3, [sp, #40]
	uxth	r2, r7
	strd	r6, r3, [sp]
	mov	r1, r5
	ldr	r3, [sp, #20]
	bl	u8g2_draw_ellipse_section
	ldr	r3, [sp, #12]
	add	r9, r9, r3
	ldr	r3, [sp, #44]
	add	r8, r8, r3
	add	r3, fp, r8, lsl #1
	cmp	r3, #0
	ble	.L71
	ldr	r2, [sp, #16]
	subs	r5, r5, #1
	uxth	r5, r5
	sub	r10, r10, r2
	sub	r8, r3, r8
	add	fp, fp, r2
.L71:
	cmp	r10, r9
	add	r7, r7, #1
	bge	.L72
	ldr	r3, [sp, #24]
	rsb	r5, r4, #1
	subs	r5, r5, r4
	muls	r5, r3, r5
	muls	r5, r3, r5
	ldr	r3, [sp, #12]
	movs	r7, #0
	mul	r10, r4, r3
	mov	r8, r7
	mov	r9, r7
.L74:
	ldr	r3, [sp, #32]
	ldr	r0, [sp, #36]
	add	fp, r9, r3
	ldr	r3, [sp, #40]
	mov	r2, r4
	strd	r6, r3, [sp]
	uxth	r1, r7
	ldr	r3, [sp, #20]
	bl	u8g2_draw_ellipse_section
	ldr	r3, [sp, #16]
	add	r8, r8, fp
	add	r9, r9, r3
	add	r3, r5, r8, lsl #1
	cmp	r3, #0
	ble	.L73
	ldr	r2, [sp, #12]
	subs	r4, r4, #1
	uxth	r4, r4
	sub	r10, r10, r2
	sub	r8, r3, r8
	add	r5, r5, r2
.L73:
	cmp	r9, r10
	add	r7, r7, #1
	ble	.L74
.L69:
	add	sp, sp, #52
	@ sp needed
	pop	{r4, r5, r6, r7, r8, r9, r10, fp, pc}
	.size	u8g2_DrawEllipse, .-u8g2_DrawEllipse
	.section	.text.u8g2_DrawFilledEllipse,"ax",%progbits
	.align	1
	.global	u8g2_DrawFilledEllipse
	.syntax unified
	.thumb
	.thumb_func
	.type	u8g2_DrawFilledEllipse, %function
u8g2_DrawFilledEllipse:
	@ args = 8, pretend = 0, frame = 40
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, r8, r9, r10, fp, lr}
	sub	sp, sp, #52
	mov	r5, r3
	ldrh	r4, [sp, #88]
	ldrb	r3, [sp, #92]	@ zero_extendqisi2
	str	r3, [sp, #40]
	mov	r6, r2
	adds	r7, r4, #1
	adds	r3, r5, #1
	add	r7, r7, r6
	add	r3, r3, r1
	str	r1, [sp, #20]
	subs	r2, r2, r4
	subs	r1, r1, r5
	uxth	r7, r7
	str	r7, [sp]
	uxth	r3, r3
	uxth	r2, r2
	uxth	r1, r1
	str	r0, [sp, #36]
	bl	u8g2_IsIntersection
	cmp	r0, #0
	beq	.L80
	mul	r3, r5, r5
	str	r3, [sp, #28]
	lsls	r3, r3, #1
	str	r3, [sp, #12]
	mul	r3, r4, r4
	str	r3, [sp, #32]
	lsls	r3, r3, #1
	str	r3, [sp, #16]
	rsb	r3, r5, #1
	subs	r3, r3, r5
	muls	r3, r4, r3
	mul	fp, r3, r4
	ldr	r3, [sp, #16]
	str	r5, [sp, #24]
	movs	r7, #0
	mul	r10, r3, r5
	mov	r8, r7
	mov	r9, r7
.L83:
	ldr	r3, [sp, #28]
	ldr	r0, [sp, #36]
	add	r3, r9, r3
	str	r3, [sp, #44]
	ldr	r3, [sp, #40]
	uxth	r2, r7
	strd	r6, r3, [sp]
	mov	r1, r5
	ldr	r3, [sp, #20]
	bl	u8g2_draw_filled_ellipse_section
	ldr	r3, [sp, #12]
	add	r9, r9, r3
	ldr	r3, [sp, #44]
	add	r8, r8, r3
	add	r3, fp, r8, lsl #1
	cmp	r3, #0
	ble	.L82
	ldr	r2, [sp, #16]
	subs	r5, r5, #1
	uxth	r5, r5
	sub	r10, r10, r2
	sub	r8, r3, r8
	add	fp, fp, r2
.L82:
	cmp	r10, r9
	add	r7, r7, #1
	bge	.L83
	ldr	r3, [sp, #24]
	rsb	r5, r4, #1
	subs	r5, r5, r4
	muls	r5, r3, r5
	muls	r5, r3, r5
	ldr	r3, [sp, #12]
	movs	r7, #0
	mul	r10, r4, r3
	mov	r8, r7
	mov	r9, r7
.L85:
	ldr	r3, [sp, #32]
	ldr	r0, [sp, #36]
	add	fp, r9, r3
	ldr	r3, [sp, #40]
	mov	r2, r4
	strd	r6, r3, [sp]
	uxth	r1, r7
	ldr	r3, [sp, #20]
	bl	u8g2_draw_filled_ellipse_section
	ldr	r3, [sp, #16]
	add	r8, r8, fp
	add	r9, r9, r3
	add	r3, r5, r8, lsl #1
	cmp	r3, #0
	ble	.L84
	ldr	r2, [sp, #12]
	subs	r4, r4, #1
	uxth	r4, r4
	sub	r10, r10, r2
	sub	r8, r3, r8
	add	r5, r5, r2
.L84:
	cmp	r9, r10
	add	r7, r7, #1
	ble	.L85
.L80:
	add	sp, sp, #52
	@ sp needed
	pop	{r4, r5, r6, r7, r8, r9, r10, fp, pc}
	.size	u8g2_DrawFilledEllipse, .-u8g2_DrawFilledEllipse
