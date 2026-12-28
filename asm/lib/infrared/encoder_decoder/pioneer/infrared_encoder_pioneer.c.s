@ Main firmware build of lib/infrared/encoder_decoder/pioneer/infrared_encoder_pioneer.c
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
	.file	"infrared_encoder_pioneer.c"
	.text
	.section	.text.infrared_encoder_pioneer_reset,"ax",%progbits
	.align	1
	.global	infrared_encoder_pioneer_reset
	.syntax unified
	.thumb
	.thumb_func
	.type	infrared_encoder_pioneer_reset, %function
infrared_encoder_pioneer_reset:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, lr}
	mov	r5, r1
	mov	r4, r0
	bl	infrared_common_encoder_reset
	ldrsb	r3, [r5]
	cmp	r3, #13
	bne	.L2
	ldr	r3, [r5, #4]
	strb	r3, [r4, #20]
	ldr	r3, [r5, #4]
	mvns	r3, r3
	strb	r3, [r4, #21]
	ldr	r3, [r5, #8]
	strb	r3, [r4, #22]
	ldr	r3, [r5, #8]
	mvns	r3, r3
	strb	r3, [r4, #23]
	movs	r3, #0
	strb	r3, [r4, #24]
	ldr	r3, [r4]
	ldrb	r3, [r3, #29]	@ zero_extendqisi2
	strb	r3, [r4, #6]
	pop	{r3, r4, r5, pc}
.L2:
	mov	ip, #0
	.syntax unified
	sukima34:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
	.size	infrared_encoder_pioneer_reset, .-infrared_encoder_pioneer_reset
	.section	.text.infrared_encoder_pioneer_alloc,"ax",%progbits
	.align	1
	.global	infrared_encoder_pioneer_alloc
	.syntax unified
	.thumb
	.thumb_func
	.type	infrared_encoder_pioneer_alloc, %function
infrared_encoder_pioneer_alloc:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	ldr	r0, .L5
	b	infrared_common_encoder_alloc
.L6:
	.align	2
.L5:
	.word	infrared_protocol_pioneer
	.size	infrared_encoder_pioneer_alloc, .-infrared_encoder_pioneer_alloc
	.section	.text.infrared_encoder_pioneer_free,"ax",%progbits
	.align	1
	.global	infrared_encoder_pioneer_free
	.syntax unified
	.thumb
	.thumb_func
	.type	infrared_encoder_pioneer_free, %function
infrared_encoder_pioneer_free:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	b	infrared_common_encoder_free
	.size	infrared_encoder_pioneer_free, .-infrared_encoder_pioneer_free
	.section	.text.infrared_encoder_pioneer_encode_repeat,"ax",%progbits
	.align	1
	.global	infrared_encoder_pioneer_encode_repeat
	.syntax unified
	.thumb
	.thumb_func
	.type	infrared_encoder_pioneer_encode_repeat, %function
infrared_encoder_pioneer_encode_repeat:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	mov	r3, r0
	movw	r0, #26000
	str	r0, [r1]
	movs	r1, #0
	movs	r0, #1
	strb	r1, [r2]
	str	r1, [r3, #8]
	str	r0, [r3, #12]
	strb	r1, [r3, #7]
	strb	r0, [r3, #4]
	bx	lr
	.size	infrared_encoder_pioneer_encode_repeat, .-infrared_encoder_pioneer_encode_repeat
	.section	.text.infrared_encoder_pioneer_encode,"ax",%progbits
	.align	1
	.global	infrared_encoder_pioneer_encode
	.syntax unified
	.thumb
	.thumb_func
	.type	infrared_encoder_pioneer_encode, %function
infrared_encoder_pioneer_encode:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	mov	r4, r0
	bl	infrared_common_encode
	cmp	r0, #1
	bne	.L10
	ldrb	r3, [r4, #6]	@ zero_extendqisi2
	ldrb	r2, [r4, #7]	@ zero_extendqisi2
	cmp	r2, r3
	ittt	eq
	moveq	r3, #3
	strbeq	r3, [r4, #4]
	moveq	r0, #2
.L10:
	pop	{r4, pc}
	.size	infrared_encoder_pioneer_encode, .-infrared_encoder_pioneer_encode
