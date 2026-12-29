@ Main firmware build of lib/infrared/encoder_decoder/rc6/infrared_decoder_rc6.c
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
	.file	"infrared_decoder_rc6.c"
	.text
	.set	reverse, folded_lib_infrared_encoder_decoder_rc5_infrared_decoder_rc5_c_reverse
	.section	.text.infrared_decoder_rc6_interpret,"ax",%progbits
	.align	1
	.global	infrared_decoder_rc6_interpret
	.syntax unified
	.thumb
	.thumb_func
	.type	infrared_decoder_rc6_interpret, %function
infrared_decoder_rc6_interpret:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, r8, r9, r10, lr}
	ldr	r6, [r0, #54]
	mov	r4, r0
	ands	r0, r6, #1
	beq	.L8
	tst	r6, #14
	ubfx	r5, r6, #1, #3
	bne	.L11
	ubfx	r0, r6, #5, #8
	bl	reverse
	ldr	r10, [r4, #36]
	ldr	r8, [r4, #4]
	mov	r7, r0
	ubfx	r0, r6, #13, #8
	bl	reverse
	cmp	r10, r7
	ubfx	r9, r6, #4, #1
	bne	.L14
	ldr	r3, [r4, #40]
	cmp	r3, r0
	bne	.L14
	ldrsb	r3, [r4, #32]
	cmp	r3, #5
	bne	.L14
	ldrb	r3, [r8, #4]	@ zero_extendqisi2
	sub	r2, r3, r9
	rsbs	r3, r2, #0
	adcs	r3, r3, r2
.L9:
	strb	r3, [r4, #44]
	movs	r3, #5
	strb	r9, [r8, #4]
	strd	r7, r0, [r4, #36]
	strb	r3, [r4, #32]
	movs	r0, #1
.L8:
	pop	{r4, r5, r6, r7, r8, r9, r10, pc}
.L14:
	mov	r3, r5
	b	.L9
.L11:
	movs	r0, #0
	b	.L8
	.size	infrared_decoder_rc6_interpret, .-infrared_decoder_rc6_interpret
	.section	.text.infrared_decoder_rc6_decode_manchester,"ax",%progbits
	.align	1
	.global	infrared_decoder_rc6_decode_manchester
	.syntax unified
	.thumb
	.thumb_func
	.type	infrared_decoder_rc6_decode_manchester, %function
infrared_decoder_rc6_decode_manchester:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	ldr	r3, [r0]
	push	{r4, r5, r6, r7}
	ldr	ip, [r3, #24]
	ldrh	r4, [r3, #12]
	add	r5, r4, ip
	cmp	r5, r2
	bls	.L26
	sub	r3, r4, ip
	cmp	r3, r2
	ite	cs
	movcs	r3, #0
	movcc	r3, #1
.L16:
	add	r5, r5, r4
	cmp	r5, r2
	bls	.L27
	rsb	r6, ip, r4, lsl #1
	cmp	r6, r2
	ite	cs
	movcs	r6, #0
	movcc	r6, #1
.L17:
	add	r5, r5, r4
	cmp	r5, r2
	ldrh	r7, [r0, #52]
	bls	.L18
	add	r5, r4, r4, lsl #1
	sub	r5, r5, ip
	cmp	r5, r2
	bcs	.L18
	cmp	r7, #4
	beq	.L19
	cmp	r7, #5
	beq	.L28
.L21:
	pop	{r4, r5, r6, r7}
	b	infrared_common_decode_manchester
.L26:
	movs	r3, #0
	b	.L16
.L27:
	movs	r6, #0
	b	.L17
.L18:
	cmp	r7, #4
	beq	.L22
	cmp	r7, #5
	bne	.L21
	cbnz	r3, .L20
	uxtb	r0, r6
	b	.L24
.L22:
	cbz	r3, .L30
	movs	r3, #5
	strh	r3, [r0, #52]	@ movhi
	ldrb	r3, [r0, #54]	@ zero_extendqisi2
	eor	r1, r1, #1
.L32:
	lsls	r1, r1, #4
	sxtb	r1, r1
	orrs	r3, r3, r1
	strb	r3, [r0, #54]
	movs	r0, #1
.L24:
	pop	{r4, r5, r6, r7}
	bx	lr
.L19:
	cbnz	r3, .L30
	movs	r3, #5
	strh	r3, [r0, #52]	@ movhi
	ldrb	r3, [r0, #54]	@ zero_extendqisi2
	b	.L32
.L28:
	mov	r2, r4
.L20:
	movs	r3, #0
	strb	r3, [r0, #50]
	b	.L21
.L30:
	movs	r0, #0
	b	.L24
	.size	infrared_decoder_rc6_decode_manchester, .-infrared_decoder_rc6_decode_manchester
	.section	.text.infrared_decoder_rc6_alloc,"ax",%progbits
	.align	1
	.global	infrared_decoder_rc6_alloc
	.syntax unified
	.thumb
	.thumb_func
	.type	infrared_decoder_rc6_alloc, %function
infrared_decoder_rc6_alloc:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	movs	r0, #8
	bl	malloc
	movs	r3, #0
	mov	r4, r0
	strb	r3, [r0, #4]
	ldr	r0, .L34
	bl	infrared_common_decoder_alloc
	str	r0, [r4]
	str	r4, [r0, #4]
	mov	r0, r4
	pop	{r4, pc}
.L35:
	.align	2
.L34:
	.word	infrared_protocol_rc6
	.size	infrared_decoder_rc6_alloc, .-infrared_decoder_rc6_alloc
