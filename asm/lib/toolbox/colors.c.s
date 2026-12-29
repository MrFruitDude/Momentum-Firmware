@ Main firmware build of lib/toolbox/colors.c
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
	.file	"colors.c"
	.text
	.section	.text.rgbcmp,"ax",%progbits
	.align	1
	.global	rgbcmp
	.syntax unified
	.thumb
	.thumb_func
	.type	rgbcmp, %function
rgbcmp:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	movs	r2, #3
	b	memcmp
	.size	rgbcmp, .-rgbcmp
	.section	.text.hsvcmp,"ax",%progbits
	.align	1
	.global	hsvcmp
	.syntax unified
	.thumb
	.thumb_func
	.type	hsvcmp, %function
hsvcmp:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	b	rgbcmp
	.size	hsvcmp, .-hsvcmp
	.section	.text.hsv2rgb,"ax",%progbits
	.align	1
	.global	hsv2rgb
	.syntax unified
	.thumb
	.thumb_func
	.type	hsv2rgb, %function
hsv2rgb:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, lr}
	ldrb	r6, [r0, #1]	@ zero_extendqisi2
	ldrb	r2, [r0, #2]	@ zero_extendqisi2
	cmp	r6, #0
	beq	.L11
	ldrb	r3, [r0]	@ zero_extendqisi2
	mvn	r4, #42
	movs	r0, #43
	udiv	r0, r3, r0
	mla	r3, r4, r0, r3
	add	r3, r3, r3, lsl #1
	lsls	r3, r3, #1
	uxtb	r3, r3
	smulbb	r5, r6, r3
	rsb	r3, r3, #255
	muls	r3, r6, r3
	asrs	r5, r5, #8
	asrs	r3, r3, #8
	rsb	r4, r6, #255
	rsb	r5, r5, #255
	rsb	r3, r3, #255
	muls	r4, r2, r4
	muls	r5, r2, r5
	muls	r3, r2, r3
	ubfx	r4, r4, #8, #8
	ubfx	r5, r5, #8, #8
	ubfx	r3, r3, #8, #8
	cmp	r0, #4
	bhi	.L5
	tbb	[pc, r0]
.L7:
	.byte	(.L4-.L7)/2
	.byte	(.L10-.L7)/2
	.byte	(.L9-.L7)/2
	.byte	(.L8-.L7)/2
	.byte	(.L6-.L7)/2
	.p2align 1
.L10:
	mov	r3, r2
	mov	r2, r5
.L4:
	strb	r2, [r1]
	strb	r3, [r1, #1]
	strb	r4, [r1, #2]
	pop	{r4, r5, r6, pc}
.L9:
	mov	r0, r4
	mov	r4, r3
	mov	r3, r2
.L13:
	mov	r2, r0
	b	.L4
.L8:
	mov	r0, r4
	mov	r3, r5
	mov	r4, r2
	b	.L13
.L6:
	mov	r0, r4
	mov	r4, r2
	mov	r2, r3
	mov	r3, r0
	b	.L4
.L5:
	mov	r3, r4
	mov	r4, r5
	b	.L4
.L11:
	mov	r3, r2
	mov	r4, r2
	b	.L4
	.size	hsv2rgb, .-hsv2rgb
	.section	.text.rgb2hsv,"ax",%progbits
	.align	1
	.global	rgb2hsv
	.syntax unified
	.thumb
	.thumb_func
	.type	rgb2hsv, %function
rgb2hsv:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, lr}
	ldrb	r3, [r0]	@ zero_extendqisi2
	ldrb	r4, [r0, #1]	@ zero_extendqisi2
	ldrb	r2, [r0, #2]	@ zero_extendqisi2
	cmp	r3, r4
	bcs	.L15
	cmp	r3, r2
	mov	r5, r3
	mov	r0, r4
	it	cs
	movcs	r5, r2
.L22:
	cmp	r0, r2
	it	cc
	movcc	r0, r2
	strb	r0, [r1, #2]
.L16:
	subs	r5, r0, r5
	rsb	r6, r5, r5, lsl #8
	sdiv	r6, r6, r0
	uxtb	r6, r6
	strb	r6, [r1, #1]
	cbnz	r6, .L19
	strb	r6, [r1]
	b	.L14
.L15:
	cmp	r4, r2
	mov	r5, r4
	it	cs
	movcs	r5, r2
	cmp	r3, r4
	bls	.L17
	mov	r0, r3
	b	.L22
.L17:
	cmp	r4, r2
	mov	r0, r4
	it	cc
	movcc	r0, r2
	strb	r0, [r1, #2]
	cmp	r0, #0
	bne	.L16
	strb	r0, [r1]
	strb	r0, [r1, #1]
.L14:
	pop	{r4, r5, r6, pc}
.L19:
	cmp	r3, r0
	mov	r6, #43
	bne	.L20
	subs	r4, r4, r2
	muls	r4, r6, r4
	sdiv	r4, r4, r5
	strb	r4, [r1]
	b	.L14
.L20:
	cmp	r4, r0
	bne	.L21
	subs	r2, r2, r3
	muls	r2, r6, r2
	sdiv	r2, r2, r5
	adds	r2, r2, #85
	strb	r2, [r1]
	b	.L14
.L21:
	subs	r3, r3, r4
	muls	r3, r6, r3
	sdiv	r3, r3, r5
	subs	r3, r3, #85
	strb	r3, [r1]
	b	.L14
	.size	rgb2hsv, .-rgb2hsv
