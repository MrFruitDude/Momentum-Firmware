@ Main firmware build of lib/lfrfid/tools/fsk_demod.c
@ hand-written: fsk_demod_feed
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
@ void fsk_demod_feed(FSKDemod* demod, bool polarity, uint32_t time, bool* value, uint32_t* count)
@
@ Same as in C, without saved registers. 8 decoders call it for every pulse.
@ FSKDemod: 0 low_time, 4 low_pulses, 8 hi_time, 12 hi_pulses, 16 invert, 20 mid_time,
@ 24 time, 28 count, 32 last_pulse
@
@ r0 demod     r2 time, then pulse     r3 value     r12 count
	.section	.text.fsk_demod_feed,"ax",%progbits
	.align	3
	.global	fsk_demod_feed
	.syntax unified
	.thumb
	.thumb_func
	.type	fsk_demod_feed, %function
fsk_demod_feed:
	ldr	r12, [sp]
	cbz	r1, 1f
	movs	r1, #0
	str	r1, [r12]
	str	r2, [r0, #24]
	bx	lr

1:	str	r1, [r12]
	ldr	r1, [r0, #24]
	add	r2, r2, r1
	str	r2, [r0, #24]
	ldr	r1, [r0]
	cmp	r2, r1
	blo	4f
	ldr	r1, [r0, #8]
	cmp	r2, r1
	bhs	4f
	ldr	r1, [r0, #20]
	cmp	r2, r1
	ite	lo
	movlo	r2, #0
	movhs	r2, #1
	ldrb	r1, [r0, #32]
	cmp	r1, r2
	ldr	r1, [r0, #28]
	add	r1, r1, #1
	bne	2f
	str	r1, [r0, #28]
	bx	lr

2:	adds	r1, r1, #1		@ data_count
	strb	r2, [r0, #32]
	cbz	r2, 3f			@ the last pulse was the other one
	ldr	r2, [r0, #4]
	udiv	r1, r1, r2
	ldrb	r2, [r0, #16]
	str	r1, [r12]
	movs	r1, #0
	strb	r2, [r3]
	str	r1, [r0, #28]
	bx	lr
3:	ldr	r2, [r0, #12]
	udiv	r1, r1, r2
	ldrb	r2, [r0, #16]
	str	r1, [r12]
	eor	r2, r2, #1
	movs	r1, #0
	strb	r2, [r3]
4:	movs	r1, #0
	str	r1, [r0, #28]
	bx	lr
	.size	fsk_demod_feed, .-fsk_demod_feed
