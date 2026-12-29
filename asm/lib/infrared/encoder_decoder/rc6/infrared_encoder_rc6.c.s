@ Main firmware build of lib/infrared/encoder_decoder/rc6/infrared_encoder_rc6.c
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
	.file	"infrared_encoder_rc6.c"
	.text
	.set	reverse, folded_lib_infrared_encoder_decoder_rc5_infrared_decoder_rc5_c_reverse
	.section	.text.infrared_encoder_rc6_reset,"ax",%progbits
	.align	1
	.global	infrared_encoder_rc6_reset
	.syntax unified
	.thumb
	.thumb_func
	.type	infrared_encoder_rc6_reset, %function
infrared_encoder_rc6_reset:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, r6, r7, lr}
	mov	r5, r0
	mov	r7, r1
	bl	infrared_common_encoder_reset
	ldr	r6, [r5, #16]
	ldr	r4, [r5, #20]
	subs	r3, r6, #0
	it	ne
	movne	r3, #1
	orr	r4, r4, r3, lsl #4
	orr	r4, r4, #1
	str	r4, [r5, #20]
	ldrb	r0, [r7, #4]	@ zero_extendqisi2
	bl	reverse
	orr	r4, r4, r0, lsl #5
	str	r4, [r5, #20]
	ldrb	r0, [r7, #8]	@ zero_extendqisi2
	bl	reverse
	ldr	r3, [r5]
	orr	r4, r4, r0, lsl #13
	str	r4, [r5, #20]
	ldrb	r3, [r3, #29]	@ zero_extendqisi2
	strb	r3, [r5, #6]
	clz	r6, r6
	lsrs	r6, r6, #5
	str	r6, [r5, #16]
	pop	{r3, r4, r5, r6, r7, pc}
	.size	infrared_encoder_rc6_reset, .-infrared_encoder_rc6_reset
	.section	.text.infrared_encoder_rc6_encode_manchester,"ax",%progbits
	.align	1
	.global	infrared_encoder_rc6_encode_manchester
	.syntax unified
	.thumb
	.thumb_func
	.type	infrared_encoder_rc6_encode_manchester, %function
infrared_encoder_rc6_encode_manchester:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, lr}
	ldrb	r5, [r0, #7]	@ zero_extendqisi2
	mov	r4, r1
	bl	infrared_common_encode_manchester
	cmp	r5, #4
	ittt	eq
	ldreq	r3, [r4]
	lsleq	r3, r3, #1
	streq	r3, [r4]
	pop	{r3, r4, r5, pc}
	.size	infrared_encoder_rc6_encode_manchester, .-infrared_encoder_rc6_encode_manchester
