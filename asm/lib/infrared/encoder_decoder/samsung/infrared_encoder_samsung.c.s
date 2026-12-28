@ Main firmware build of lib/infrared/encoder_decoder/samsung/infrared_encoder_samsung.c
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
	.file	"infrared_encoder_samsung.c"
	.text
	.section	.text.infrared_encoder_samsung32_reset,"ax",%progbits
	.align	1
	.global	infrared_encoder_samsung32_reset
	.syntax unified
	.thumb
	.thumb_func
	.type	infrared_encoder_samsung32_reset, %function
infrared_encoder_samsung32_reset:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, lr}
	mov	r4, r0
	mov	r5, r1
	bl	infrared_common_encoder_reset
	ldrb	r1, [r5, #4]	@ zero_extendqisi2
	ldr	r3, [r4, #20]
	ldr	r2, [r5, #8]
	orr	r3, r3, r1, lsl #8
	orrs	r3, r3, r1
	lsls	r1, r2, #16
	and	r1, r1, #16711680
	orrs	r3, r3, r1
	mvns	r2, r2
	orr	r3, r3, r2, lsl #24
	str	r3, [r4, #20]
	ldr	r3, [r4]
	ldrb	r3, [r3, #29]	@ zero_extendqisi2
	strb	r3, [r4, #6]
	pop	{r3, r4, r5, pc}
	.size	infrared_encoder_samsung32_reset, .-infrared_encoder_samsung32_reset
	.section	.text.infrared_encoder_samsung32_encode_repeat,"ax",%progbits
	.align	1
	.global	infrared_encoder_samsung32_encode_repeat
	.syntax unified
	.thumb
	.thumb_func
	.type	infrared_encoder_samsung32_encode_repeat, %function
infrared_encoder_samsung32_encode_repeat:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, lr}
	mov	r4, r0
	ldrb	r0, [r0, #7]	@ zero_extendqisi2
	ldr	r3, [r4, #12]
	adds	r0, r0, #2
	subs	r3, r3, r0, lsl #1
	beq	.L3
	movs	r0, #6
	ldr	r6, .L6
	udiv	r5, r3, r0
	mls	r5, r0, r5, r3
	ldr	r5, [r6, r5, lsl #2]
	str	r5, [r1]
	and	r1, r3, #1
	adds	r3, r3, #1
	strb	r1, [r2]
	udiv	r1, r3, r0
	ldr	r2, [r4, #12]
	mls	r3, r0, r1, r3
	cmp	r3, #0
	add	r2, r2, #1
	ite	ne
	movne	r0, #1
	moveq	r0, #2
.L4:
	str	r2, [r4, #12]
	pop	{r4, r5, r6, pc}
.L3:
	movw	r0, #46000
	str	r0, [r1]
	strb	r3, [r2]
	ldr	r2, [r4, #12]
	movs	r0, #1
	adds	r2, r2, #1
	b	.L4
.L7:
	.align	2
.L6:
	.word	repeat_timings
	.size	infrared_encoder_samsung32_encode_repeat, .-infrared_encoder_samsung32_encode_repeat
	.section	.text.infrared_encoder_samsung32_alloc,"ax",%progbits
	.align	1
	.global	infrared_encoder_samsung32_alloc
	.syntax unified
	.thumb
	.thumb_func
	.type	infrared_encoder_samsung32_alloc, %function
infrared_encoder_samsung32_alloc:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	ldr	r0, .L9
	b	infrared_common_encoder_alloc
.L10:
	.align	2
.L9:
	.word	infrared_protocol_samsung32
	.size	infrared_encoder_samsung32_alloc, .-infrared_encoder_samsung32_alloc
	.section	.text.infrared_encoder_samsung32_free,"ax",%progbits
	.align	1
	.global	infrared_encoder_samsung32_free
	.syntax unified
	.thumb
	.thumb_func
	.type	infrared_encoder_samsung32_free, %function
infrared_encoder_samsung32_free:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	b	infrared_common_encoder_free
	.size	infrared_encoder_samsung32_free, .-infrared_encoder_samsung32_free
	.section	.text.infrared_encoder_samsung32_encode,"ax",%progbits
	.align	1
	.global	infrared_encoder_samsung32_encode
	.syntax unified
	.thumb
	.thumb_func
	.type	infrared_encoder_samsung32_encode, %function
infrared_encoder_samsung32_encode:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	b	infrared_common_encode
	.size	infrared_encoder_samsung32_encode, .-infrared_encoder_samsung32_encode
	.section	.rodata.repeat_timings,"a"
	.align	2
	.type	repeat_timings, %object
	.size	repeat_timings, 24
repeat_timings:
	.word	97000
	.word	4500
	.word	4500
	.word	550
	.word	1650
	.word	550
