@ Main firmware build of lib/infrared/encoder_decoder/rc5/infrared_encoder_rc5.c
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
	.file	"infrared_encoder_rc5.c"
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
	.section	.text.infrared_encoder_rc5_reset,"ax",%progbits
	.align	1
	.global	infrared_encoder_rc5_reset
	.syntax unified
	.thumb
	.thumb_func
	.type	infrared_encoder_rc5_reset, %function
infrared_encoder_rc5_reset:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, r6, r7, r8, r9, lr}
	ldr	r4, [r0]
	mov	r6, r0
	mov	r0, r4
	mov	r7, r1
	bl	infrared_common_encoder_reset
	ldr	r3, [r4, #20]
	ldrb	r8, [r6, #4]	@ zero_extendqisi2
	orr	r2, r3, #1
	str	r2, [r4, #20]
	ldrsb	r2, [r7]
	cmp	r2, #6
	itt	eq
	orreq	r3, r3, #3
	streq	r3, [r4, #20]
	ldr	r3, [r4, #20]
	orr	r9, r3, r8, lsl #2
	str	r9, [r4, #20]
	ldrb	r0, [r7, #4]	@ zero_extendqisi2
	bl	reverse
	and	r5, r0, #2040
	orr	r5, r5, r9
	str	r5, [r4, #20]
	ldrb	r0, [r7, #8]	@ zero_extendqisi2
	bl	reverse
	ubfx	r0, r0, #2, #8
	orr	r5, r5, r0, lsl #8
	str	r5, [r4, #20]
	ldr	r3, [r4]
	mvns	r5, r5
	strh	r5, [r4, #20]	@ movhi
	ldrb	r3, [r3, #29]	@ zero_extendqisi2
	strb	r3, [r4, #6]
	eor	r8, r8, #1
	strb	r8, [r6, #4]
	pop	{r3, r4, r5, r6, r7, r8, r9, pc}
	.size	infrared_encoder_rc5_reset, .-infrared_encoder_rc5_reset
	.section	.text.infrared_encoder_rc5_encode,"ax",%progbits
	.align	1
	.global	infrared_encoder_rc5_encode
	.syntax unified
	.thumb
	.thumb_func
	.type	infrared_encoder_rc5_encode, %function
infrared_encoder_rc5_encode:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	ldr	r0, [r0]
	b	infrared_common_encode
	.size	infrared_encoder_rc5_encode, .-infrared_encoder_rc5_encode
	.section	.text.infrared_encoder_rc5_alloc,"ax",%progbits
	.align	1
	.global	infrared_encoder_rc5_alloc
	.syntax unified
	.thumb
	.thumb_func
	.type	infrared_encoder_rc5_alloc, %function
infrared_encoder_rc5_alloc:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	movs	r0, #8
	bl	malloc
	mov	r4, r0
	ldr	r0, .L10
	bl	infrared_common_encoder_alloc
	movs	r3, #0
	str	r0, [r4]
	strb	r3, [r4, #4]
	mov	r0, r4
	pop	{r4, pc}
.L11:
	.align	2
.L10:
	.word	infrared_protocol_rc5
	.size	infrared_encoder_rc5_alloc, .-infrared_encoder_rc5_alloc
	.section	.text.infrared_encoder_rc5_free,"ax",%progbits
	.align	1
	.global	infrared_encoder_rc5_free
	.syntax unified
	.thumb
	.thumb_func
	.type	infrared_encoder_rc5_free, %function
infrared_encoder_rc5_free:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	mov	r4, r0
	ldr	r0, [r0]
	bl	free
	mov	r0, r4
	pop	{r4, lr}
	b	free
	.size	infrared_encoder_rc5_free, .-infrared_encoder_rc5_free
