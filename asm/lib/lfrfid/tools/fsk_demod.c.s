@ Main firmware build of lib/lfrfid/tools/fsk_demod.c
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
	.file	"fsk_demod.c"
	.text
	.section	.text.fsk_demod_alloc,"ax",%progbits
	.align	1
	.global	fsk_demod_alloc
	.syntax unified
	.thumb
	.thumb_func
	.type	fsk_demod_alloc, %function
fsk_demod_alloc:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, r6, r7, lr}
	mov	r4, r0
	movs	r0, #36
	mov	r6, r3
	mov	r5, r2
	mov	r7, r1
	bl	malloc
	cmp	r4, r5
	itttt	hi
	movhi	r3, r7
	movhi	r7, r6
	movhi	r6, r3
	movhi	r3, r4
	ittet	hi
	movhi	r4, r5
	movhi	r5, r3
	movls	r3, #0
	movhi	r3, #1
	strd	r5, r6, [r0, #8]
	subs	r5, r5, r4
	strd	r4, r7, [r0]
	strb	r3, [r0, #16]
	add	r4, r4, r5, lsr #1
	movs	r3, #0
	strd	r3, r3, [r0, #24]
	str	r4, [r0, #20]
	strb	r3, [r0, #32]
	pop	{r3, r4, r5, r6, r7, pc}
	.size	fsk_demod_alloc, .-fsk_demod_alloc
	.section	.text.fsk_demod_free,"ax",%progbits
	.align	1
	.global	fsk_demod_free
	.syntax unified
	.thumb
	.thumb_func
	.type	fsk_demod_free, %function
fsk_demod_free:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	b	free
	.size	fsk_demod_free, .-fsk_demod_free
	.section	.text.fsk_demod_feed,"ax",%progbits
	.align	1
	.global	fsk_demod_feed
	.syntax unified
	.thumb
	.thumb_func
	.type	fsk_demod_feed, %function
fsk_demod_feed:
	@ args = 4, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, lr}
	ldr	r5, [sp, #16]
	movs	r4, #0
	str	r4, [r5]
	cbz	r1, .L6
	str	r2, [r0, #24]
.L5:
	pop	{r4, r5, r6, pc}
.L6:
	ldr	r1, [r0, #24]
	add	r2, r2, r1
	ldr	r1, [r0]
	str	r2, [r0, #24]
	cmp	r2, r1
	bcc	.L8
	ldr	r1, [r0, #8]
	cmp	r2, r1
	bcs	.L8
	ldr	r1, [r0, #20]
	ldrb	r6, [r0, #32]	@ zero_extendqisi2
	cmp	r2, r1
	ldr	r1, [r0, #28]
	ite	cc
	movcc	r2, #0
	movcs	r2, #1
	adds	r4, r1, #1
	cmp	r6, r2
	str	r4, [r0, #28]
	beq	.L5
	ldrb	r4, [r0, #16]	@ zero_extendqisi2
	adds	r1, r1, #2
	cbz	r6, .L9
	eor	r4, r4, #1
	ldr	r6, [r0, #12]
	udiv	r1, r1, r6
.L10:
	strb	r4, [r3]
	movs	r3, #0
	str	r1, [r5]
	str	r3, [r0, #28]
	strb	r2, [r0, #32]
	b	.L5
.L9:
	ldr	r6, [r0, #4]
	udiv	r1, r1, r6
	b	.L10
.L8:
	movs	r3, #0
	str	r3, [r0, #28]
	b	.L5
	.size	fsk_demod_feed, .-fsk_demod_feed
