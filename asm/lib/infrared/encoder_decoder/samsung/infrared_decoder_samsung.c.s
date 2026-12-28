@ Main firmware build of lib/infrared/encoder_decoder/samsung/infrared_decoder_samsung.c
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
	.file	"infrared_decoder_samsung.c"
	.text
	.section	.text.infrared_decoder_samsung32_check_ready,"ax",%progbits
	.align	1
	.global	infrared_decoder_samsung32_check_ready
	.syntax unified
	.thumb
	.thumb_func
	.type	infrared_decoder_samsung32_check_ready, %function
infrared_decoder_samsung32_check_ready:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	b	infrared_common_decoder_check_ready
	.size	infrared_decoder_samsung32_check_ready, .-infrared_decoder_samsung32_check_ready
	.section	.text.infrared_decoder_samsung32_interpret,"ax",%progbits
	.align	1
	.global	infrared_decoder_samsung32_interpret
	.syntax unified
	.thumb
	.thumb_func
	.type	infrared_decoder_samsung32_interpret, %function
infrared_decoder_samsung32_interpret:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	ldrb	r3, [r0, #54]	@ zero_extendqisi2
	ldrb	r2, [r0, #55]	@ zero_extendqisi2
	cmp	r2, r3
	bne	.L5
	ldrb	r3, [r0, #57]	@ zero_extendqisi2
	ldrb	r1, [r0, #56]	@ zero_extendqisi2
	mvns	r3, r3
	uxtb	r3, r3
	cmp	r1, r3
	bne	.L5
	movs	r3, #4
	strb	r3, [r0, #32]
	movs	r3, #0
	strd	r2, r1, [r0, #36]
	strb	r3, [r0, #44]
	movs	r0, #1
	bx	lr
.L5:
	movs	r0, #0
	bx	lr
	.size	infrared_decoder_samsung32_interpret, .-infrared_decoder_samsung32_interpret
	.section	.text.infrared_decoder_samsung32_decode_repeat,"ax",%progbits
	.align	1
	.global	infrared_decoder_samsung32_decode_repeat
	.syntax unified
	.thumb
	.thumb_func
	.type	infrared_decoder_samsung32_decode_repeat, %function
infrared_decoder_samsung32_decode_repeat:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, lr}
	ldrb	r2, [r0, #49]	@ zero_extendqisi2
	cmp	r2, #5
	mov	r3, r0
	bls	.L12
	ldr	r2, [r0, #8]
	ldr	r1, .L32
	sub	r2, r2, #29952
	subs	r2, r2, #49
	cmp	r2, r1
	bhi	.L21
	ldr	r1, [r0]
	vldr.32	s15, [r1, #20]	@ int
	vcvt.f32.u32	s13, s15
	vldr.32	s15, [r0, #12]	@ int
	vcvt.f32.u32	s14, s15
	vldr.32	s15, .L32+4
	vadd.f32	s12, s13, s15
	vcmpe.f32	s14, s12
	vmrs	APSR_nzcv, FPSCR
	bpl	.L21
	vsub.f32	s15, s15, s13
	vcmpe.f32	s14, s15
	vmrs	APSR_nzcv, FPSCR
	ble	.L21
	vldr.32	s14, [r0, #16]	@ int
	vcvt.f32.u32	s14, s14
	vcmpe.f32	s12, s14
	vmrs	APSR_nzcv, FPSCR
	ble	.L21
	vcmpe.f32	s15, s14
	vmrs	APSR_nzcv, FPSCR
	bpl	.L21
	ldr	r0, [r1, #24]
	ldrh	r2, [r1, #12]
	ldr	r5, [r3, #20]
	adds	r4, r2, r0
	cmp	r5, r4
	bcs	.L21
	subs	r2, r2, r0
	cmp	r5, r2
	bls	.L21
	ldrh	r1, [r1, #14]
	ldr	r5, [r3, #24]
	adds	r6, r1, r0
	cmp	r5, r6
	bcs	.L21
	subs	r1, r1, r0
	cmp	r5, r1
	bls	.L21
	ldr	r1, [r3, #28]
	cmp	r4, r1
	mov	r0, #0
	bls	.L7
	cmp	r2, r1
	bcs	.L7
	strb	r0, [r3, #49]
	movs	r0, #3
.L7:
	pop	{r4, r5, r6, pc}
.L12:
	movs	r0, #1
	b	.L7
.L21:
	movs	r0, #0
	b	.L7
.L33:
	.align	2
.L32:
	.word	109998
	.word	1166843904
	.size	infrared_decoder_samsung32_decode_repeat, .-infrared_decoder_samsung32_decode_repeat
	.section	.text.infrared_decoder_samsung32_alloc,"ax",%progbits
	.align	1
	.global	infrared_decoder_samsung32_alloc
	.syntax unified
	.thumb
	.thumb_func
	.type	infrared_decoder_samsung32_alloc, %function
infrared_decoder_samsung32_alloc:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	ldr	r0, .L35
	b	infrared_common_decoder_alloc
.L36:
	.align	2
.L35:
	.word	infrared_protocol_samsung32
	.size	infrared_decoder_samsung32_alloc, .-infrared_decoder_samsung32_alloc
	.section	.text.infrared_decoder_samsung32_decode,"ax",%progbits
	.align	1
	.global	infrared_decoder_samsung32_decode
	.syntax unified
	.thumb
	.thumb_func
	.type	infrared_decoder_samsung32_decode, %function
infrared_decoder_samsung32_decode:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	b	infrared_common_decode
	.size	infrared_decoder_samsung32_decode, .-infrared_decoder_samsung32_decode
	.section	.text.infrared_decoder_samsung32_free,"ax",%progbits
	.align	1
	.global	infrared_decoder_samsung32_free
	.syntax unified
	.thumb
	.thumb_func
	.type	infrared_decoder_samsung32_free, %function
infrared_decoder_samsung32_free:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	b	infrared_common_decoder_free
	.size	infrared_decoder_samsung32_free, .-infrared_decoder_samsung32_free
	.section	.text.infrared_decoder_samsung32_reset,"ax",%progbits
	.align	1
	.global	infrared_decoder_samsung32_reset
	.syntax unified
	.thumb
	.thumb_func
	.type	infrared_decoder_samsung32_reset, %function
infrared_decoder_samsung32_reset:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	b	infrared_common_decoder_reset
	.size	infrared_decoder_samsung32_reset, .-infrared_decoder_samsung32_reset
