@ Main firmware build of lib/infrared/encoder_decoder/nec/infrared_encoder_nec.c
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
	.file	"infrared_encoder_nec.c"
	.text
	.section	.text.infrared_encoder_nec_reset,"ax",%progbits
	.align	1
	.global	infrared_encoder_nec_reset
	.syntax unified
	.thumb
	.thumb_func
	.type	infrared_encoder_nec_reset, %function
infrared_encoder_nec_reset:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, lr}
	mov	r4, r1
	mov	r5, r0
	bl	infrared_common_encoder_reset
	ldrsb	r3, [r4]
	cbnz	r3, .L2
	ldrd	r2, r1, [r4, #4]
	lsls	r3, r1, #16
	uxtb	r0, r2
	and	r3, r3, #16711680
	mvns	r2, r2
	orrs	r3, r3, r0
	uxtb	r2, r2
	orr	r3, r3, r2, lsl #8
	mvns	r1, r1
	orr	r3, r3, r1, lsl #24
.L3:
	str	r3, [r5, #20]
	movs	r3, #32
	b	.L6
.L2:
	cmp	r3, #1
	bne	.L4
	ldrh	r3, [r4, #4]
	str	r3, [r5, #20]
	ldr	r2, [r4, #8]
	orr	r3, r3, r2, lsl #16
	b	.L3
.L4:
	cmp	r3, #2
	bne	.L5
	ldr	r2, [r4, #4]
	ubfx	r2, r2, #0, #13
	str	r2, [r5, #20]
	ldr	r3, [r4, #4]
	mvns	r1, r3
	ldr	r3, .L9
	and	r3, r3, r1, lsl #13
	orrs	r3, r3, r2
	str	r3, [r5, #20]
	ldr	r2, [r4, #8]
	orr	r3, r3, r2, lsl #26
	str	r3, [r5, #20]
	ldr	r2, [r4, #8]
	ubfx	r2, r2, #6, #2
	str	r2, [r5, #24]
	ldr	r3, [r4, #8]
	mvns	r3, r3
	lsls	r3, r3, #2
	and	r3, r3, #1020
	orrs	r3, r3, r2
.L8:
	str	r3, [r5, #24]
	movs	r3, #42
.L6:
	strb	r3, [r5, #6]
	pop	{r3, r4, r5, pc}
.L5:
	cmp	r3, #3
	bne	.L7
	ldr	r3, [r4, #4]
	bic	r3, r3, #-67108864
	str	r3, [r5, #20]
	ldr	r2, [r4, #8]
	orr	r3, r3, r2, lsl #26
	str	r3, [r5, #20]
	ldr	r3, [r4, #8]
	ubfx	r3, r3, #6, #10
	b	.L8
.L7:
	mov	ip, #0
	.syntax unified
	sukima103:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L10:
	.align	2
.L9:
	.word	67100672
	.size	infrared_encoder_nec_reset, .-infrared_encoder_nec_reset
	.section	.text.infrared_encoder_nec_encode_repeat,"ax",%progbits
	.align	1
	.global	infrared_encoder_nec_encode_repeat
	.syntax unified
	.thumb
	.thumb_func
	.type	infrared_encoder_nec_encode_repeat, %function
infrared_encoder_nec_encode_repeat:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, lr}
	mov	r4, r0
	ldrb	r0, [r0, #6]	@ zero_extendqisi2
	ldr	r3, [r4, #12]
	adds	r0, r0, #2
	subs	r3, r3, r0, lsl #1
	beq	.L12
	and	r5, r3, #3
	ldr	r0, .L15
	ldr	r0, [r0, r5, lsl #2]
	str	r0, [r1]
	and	r1, r3, #1
	strb	r1, [r2]
	adds	r3, r3, #1
	ldr	r2, [r4, #12]
	tst	r3, #3
	add	r2, r2, #1
	ite	ne
	movne	r0, #1
	moveq	r0, #2
.L13:
	str	r2, [r4, #12]
	pop	{r4, r5, pc}
.L12:
	ldr	r0, [r4, #8]
	rsb	r0, r0, #109568
	add	r0, r0, #432
	str	r0, [r1]
	strb	r3, [r2]
	ldr	r2, [r4, #12]
	movs	r0, #1
	adds	r2, r2, #1
	b	.L13
.L16:
	.align	2
.L15:
	.word	repeat_timings
	.size	infrared_encoder_nec_encode_repeat, .-infrared_encoder_nec_encode_repeat
	.section	.text.infrared_encoder_nec_alloc,"ax",%progbits
	.align	1
	.global	infrared_encoder_nec_alloc
	.syntax unified
	.thumb
	.thumb_func
	.type	infrared_encoder_nec_alloc, %function
infrared_encoder_nec_alloc:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	ldr	r0, .L18
	b	infrared_common_encoder_alloc
.L19:
	.align	2
.L18:
	.word	infrared_protocol_nec
	.size	infrared_encoder_nec_alloc, .-infrared_encoder_nec_alloc
	.section	.text.infrared_encoder_nec_free,"ax",%progbits
	.align	1
	.global	infrared_encoder_nec_free
	.syntax unified
	.thumb
	.thumb_func
	.type	infrared_encoder_nec_free, %function
infrared_encoder_nec_free:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	b	infrared_common_encoder_free
	.size	infrared_encoder_nec_free, .-infrared_encoder_nec_free
	.section	.text.infrared_encoder_nec_encode,"ax",%progbits
	.align	1
	.global	infrared_encoder_nec_encode
	.syntax unified
	.thumb
	.thumb_func
	.type	infrared_encoder_nec_encode, %function
infrared_encoder_nec_encode:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	b	infrared_common_encode
	.size	infrared_encoder_nec_encode, .-infrared_encoder_nec_encode
	.section	.rodata.repeat_timings,"a"
	.align	2
	.type	repeat_timings, %object
	.size	repeat_timings, 16
repeat_timings:
	.word	98190
	.word	9000
	.word	2250
	.word	560
