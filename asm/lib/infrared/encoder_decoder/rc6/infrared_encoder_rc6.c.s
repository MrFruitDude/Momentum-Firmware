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
	.section	.text.reverse,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	reverse, %function
reverse:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	movs	r2, #0
	push	{r4, lr}
	mov	r1, r0
	movs	r4, #1
	mov	r0, r2
.L3:
	asr	r3, r1, r2
	ands	r3, r3, #1
	ittt	ne
	rsbne	r3, r2, #7
	lslne	r3, r4, r3
	sxtbne	r3, r3
	adds	r2, r2, #1
	orrs	r3, r3, r0
	cmp	r2, #8
	uxtb	r0, r3
	bne	.L3
	pop	{r4, pc}
	.size	reverse, .-reverse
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
	push	{r4, r5, r6, r7, r8, lr}
	ldr	r5, [r0]
	mov	r6, r0
	mov	r0, r5
	mov	r8, r1
	bl	infrared_common_encoder_reset
	ldrb	r7, [r6, #4]	@ zero_extendqisi2
	ldr	r4, [r5, #20]
	orr	r4, r4, r7, lsl #4
	orr	r4, r4, #1
	str	r4, [r5, #20]
	ldrb	r0, [r8, #4]	@ zero_extendqisi2
	bl	reverse
	orr	r4, r4, r0, lsl #5
	str	r4, [r5, #20]
	ldrb	r0, [r8, #8]	@ zero_extendqisi2
	bl	reverse
	ldr	r3, [r5]
	orr	r4, r4, r0, lsl #13
	str	r4, [r5, #20]
	ldrb	r3, [r3, #29]	@ zero_extendqisi2
	strb	r3, [r5, #6]
	eor	r7, r7, #1
	strb	r7, [r6, #4]
	pop	{r4, r5, r6, r7, r8, pc}
	.size	infrared_encoder_rc6_reset, .-infrared_encoder_rc6_reset
	.section	.text.infrared_encoder_rc6_encode,"ax",%progbits
	.align	1
	.global	infrared_encoder_rc6_encode
	.syntax unified
	.thumb
	.thumb_func
	.type	infrared_encoder_rc6_encode, %function
infrared_encoder_rc6_encode:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	ldr	r0, [r0]
	b	infrared_common_encode
	.size	infrared_encoder_rc6_encode, .-infrared_encoder_rc6_encode
	.section	.text.infrared_encoder_rc6_alloc,"ax",%progbits
	.align	1
	.global	infrared_encoder_rc6_alloc
	.syntax unified
	.thumb
	.thumb_func
	.type	infrared_encoder_rc6_alloc, %function
infrared_encoder_rc6_alloc:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	movs	r0, #8
	bl	malloc
	mov	r4, r0
	ldr	r0, .L9
	bl	infrared_common_encoder_alloc
	movs	r3, #0
	str	r0, [r4]
	strb	r3, [r4, #4]
	mov	r0, r4
	pop	{r4, pc}
.L10:
	.align	2
.L9:
	.word	infrared_protocol_rc6
	.size	infrared_encoder_rc6_alloc, .-infrared_encoder_rc6_alloc
	.section	.text.infrared_encoder_rc6_free,"ax",%progbits
	.align	1
	.global	infrared_encoder_rc6_free
	.syntax unified
	.thumb
	.thumb_func
	.type	infrared_encoder_rc6_free, %function
infrared_encoder_rc6_free:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	mov	r4, r0
	ldr	r0, [r0]
	bl	free
	mov	r0, r4
	pop	{r4, lr}
	b	free
	.size	infrared_encoder_rc6_free, .-infrared_encoder_rc6_free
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
