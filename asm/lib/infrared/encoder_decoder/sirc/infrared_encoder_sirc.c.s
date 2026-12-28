@ Main firmware build of lib/infrared/encoder_decoder/sirc/infrared_encoder_sirc.c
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
	.file	"infrared_encoder_sirc.c"
	.text
	.section	.text.infrared_encoder_sirc_reset,"ax",%progbits
	.align	1
	.global	infrared_encoder_sirc_reset
	.syntax unified
	.thumb
	.thumb_func
	.type	infrared_encoder_sirc_reset, %function
infrared_encoder_sirc_reset:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, lr}
	mov	r5, r1
	mov	r4, r0
	bl	infrared_common_encoder_reset
	ldrsb	r3, [r5]
	cmp	r3, #8
	bne	.L2
	ldr	r2, [r5, #8]
	and	r2, r2, #127
	str	r2, [r4, #20]
	ldr	r3, [r5, #4]
	lsls	r3, r3, #7
	and	r3, r3, #3968
	orrs	r3, r3, r2
	movs	r2, #12
.L3:
	strb	r2, [r4, #6]
	str	r3, [r4, #20]
	pop	{r3, r4, r5, pc}
.L2:
	cmp	r3, #9
	bne	.L4
	ldr	r2, [r5, #8]
	and	r2, r2, #127
	str	r2, [r4, #20]
	ldr	r3, [r5, #4]
	lsls	r3, r3, #7
	and	r3, r3, #32640
	orrs	r3, r3, r2
	movs	r2, #15
	b	.L3
.L4:
	cmp	r3, #10
	bne	.L5
	ldr	r2, [r5, #8]
	ldr	r3, .L6
	and	r2, r2, #127
	str	r2, [r4, #20]
	ldr	r1, [r5, #4]
	and	r3, r3, r1, lsl #7
	orrs	r3, r3, r2
	movs	r2, #20
	b	.L3
.L5:
	mov	ip, #0
	.syntax unified
	sukima62:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L7:
	.align	2
.L6:
	.word	1048448
	.size	infrared_encoder_sirc_reset, .-infrared_encoder_sirc_reset
	.section	.text.infrared_encoder_sirc_encode_repeat,"ax",%progbits
	.align	1
	.global	infrared_encoder_sirc_encode_repeat
	.syntax unified
	.thumb
	.thumb_func
	.type	infrared_encoder_sirc_encode_repeat, %function
infrared_encoder_sirc_encode_repeat:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	mov	r3, r0
	ldr	r0, [r0, #8]
	rsb	r0, r0, #44800
	adds	r0, r0, #200
	str	r0, [r1]
	movs	r1, #0
	movs	r0, #1
	strb	r1, [r2]
	str	r1, [r3, #8]
	str	r0, [r3, #12]
	strb	r1, [r3, #7]
	strb	r0, [r3, #4]
	bx	lr
	.size	infrared_encoder_sirc_encode_repeat, .-infrared_encoder_sirc_encode_repeat
	.section	.text.infrared_encoder_sirc_alloc,"ax",%progbits
	.align	1
	.global	infrared_encoder_sirc_alloc
	.syntax unified
	.thumb
	.thumb_func
	.type	infrared_encoder_sirc_alloc, %function
infrared_encoder_sirc_alloc:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	ldr	r0, .L10
	b	infrared_common_encoder_alloc
.L11:
	.align	2
.L10:
	.word	infrared_protocol_sirc
	.size	infrared_encoder_sirc_alloc, .-infrared_encoder_sirc_alloc
	.section	.text.infrared_encoder_sirc_free,"ax",%progbits
	.align	1
	.global	infrared_encoder_sirc_free
	.syntax unified
	.thumb
	.thumb_func
	.type	infrared_encoder_sirc_free, %function
infrared_encoder_sirc_free:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	b	infrared_common_encoder_free
	.size	infrared_encoder_sirc_free, .-infrared_encoder_sirc_free
	.section	.text.infrared_encoder_sirc_encode,"ax",%progbits
	.align	1
	.global	infrared_encoder_sirc_encode
	.syntax unified
	.thumb
	.thumb_func
	.type	infrared_encoder_sirc_encode, %function
infrared_encoder_sirc_encode:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	mov	r4, r0
	bl	infrared_common_encode
	cmp	r0, #1
	bne	.L14
	ldrb	r3, [r4, #6]	@ zero_extendqisi2
	ldrb	r2, [r4, #7]	@ zero_extendqisi2
	cmp	r2, r3
	ittt	eq
	moveq	r3, #3
	strbeq	r3, [r4, #4]
	moveq	r0, #2
.L14:
	pop	{r4, pc}
	.size	infrared_encoder_sirc_encode, .-infrared_encoder_sirc_encode
