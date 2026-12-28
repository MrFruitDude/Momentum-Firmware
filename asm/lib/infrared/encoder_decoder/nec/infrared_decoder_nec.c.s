@ Main firmware build of lib/infrared/encoder_decoder/nec/infrared_decoder_nec.c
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
	.file	"infrared_decoder_nec.c"
	.text
	.section	.text.infrared_decoder_nec_check_ready,"ax",%progbits
	.align	1
	.global	infrared_decoder_nec_check_ready
	.syntax unified
	.thumb
	.thumb_func
	.type	infrared_decoder_nec_check_ready, %function
infrared_decoder_nec_check_ready:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	b	infrared_common_decoder_check_ready
	.size	infrared_decoder_nec_check_ready, .-infrared_decoder_nec_check_ready
	.section	.text.infrared_decoder_nec_interpret,"ax",%progbits
	.align	1
	.global	infrared_decoder_nec_interpret
	.syntax unified
	.thumb
	.thumb_func
	.type	infrared_decoder_nec_interpret, %function
infrared_decoder_nec_interpret:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	ldrh	r3, [r0, #52]
	cmp	r3, #32
	push	{r4, r5, r6, lr}
	bne	.L3
	ldrb	r1, [r0, #57]	@ zero_extendqisi2
	ldrb	r4, [r0, #56]	@ zero_extendqisi2
	ldrh	r2, [r0, #54]
	ldrh	r3, [r0, #56]
	mvns	r1, r1
	uxtb	r1, r1
	cmp	r4, r1
	bne	.L4
	ldrb	r1, [r0, #55]	@ zero_extendqisi2
	ldrb	r5, [r0, #54]	@ zero_extendqisi2
	mvns	r1, r1
	uxtb	r1, r1
	cmp	r5, r1
	bne	.L4
	mov	r2, r5
	mov	r3, r4
	movs	r1, #0
.L5:
	strd	r2, r3, [r0, #36]
	movs	r3, #0
	strb	r1, [r0, #32]
	strb	r3, [r0, #44]
	movs	r0, #1
.L6:
	pop	{r4, r5, r6, pc}
.L4:
	movs	r1, #1
	b	.L5
.L3:
	cmp	r3, #42
	bne	.L8
	ldrh	r1, [r0, #58]
	ldr	r2, [r0, #54]
	lsls	r3, r1, #6
	ubfx	r5, r2, #13, #13
	uxtb	r3, r3
	ubfx	r4, r2, #0, #13
	orr	r3, r3, r2, lsr #26
	eor	r2, r5, #8160
	eor	r2, r2, #31
	cmp	r2, r4
	ubfx	r1, r1, #2, #8
	bne	.L7
	eor	r6, r1, #255
	cmp	r3, r6
	bne	.L7
	movs	r1, #2
	b	.L5
.L7:
	orr	r3, r3, r1, lsl #8
	orr	r2, r4, r5, lsl #13
	movs	r1, #3
	b	.L5
.L8:
	movs	r0, #0
	b	.L6
	.size	infrared_decoder_nec_interpret, .-infrared_decoder_nec_interpret
	.section	.text.infrared_decoder_nec_decode_repeat,"ax",%progbits
	.align	1
	.global	infrared_decoder_nec_decode_repeat
	.syntax unified
	.thumb
	.thumb_func
	.type	infrared_decoder_nec_decode_repeat, %function
infrared_decoder_nec_decode_repeat:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	ldrb	r2, [r0, #49]	@ zero_extendqisi2
	cmp	r2, #3
	mov	r3, r0
	bls	.L15
	ldr	r2, [r0, #8]
	mvn	r1, #4000
	add	r2, r2, r1
	ldr	r1, .L31
	cmp	r2, r1
	bhi	.L30
	ldr	r2, [r0]
	vldr.32	s14, [r0, #12]	@ int
	vldr.32	s15, [r2, #20]	@ int
	vcvt.f32.u32	s13, s14
	vcvt.f32.u32	s15, s15
	vldr.32	s14, .L31+4
	vadd.f32	s12, s15, s14
	vcmpe.f32	s13, s12
	vmrs	APSR_nzcv, FPSCR
	bpl	.L30
	vsub.f32	s14, s14, s15
	vcmpe.f32	s13, s14
	vmrs	APSR_nzcv, FPSCR
	ble	.L30
	vldr.32	s14, [r0, #16]	@ int
	vcvt.f32.u32	s13, s14
	vldr.32	s14, .L31+8
	vadd.f32	s12, s15, s14
	vcmpe.f32	s13, s12
	vmrs	APSR_nzcv, FPSCR
	bpl	.L30
	vsub.f32	s14, s14, s15
	vcmpe.f32	s13, s14
	vmrs	APSR_nzcv, FPSCR
	ble	.L30
	ldr	r4, [r2, #24]
	ldrh	r2, [r2, #12]
	ldr	r1, [r0, #20]
	adds	r0, r2, r4
	cmp	r1, r0
	mov	r0, #0
	bcs	.L10
	subs	r2, r2, r4
	cmp	r1, r2
	bls	.L10
	strb	r0, [r3, #49]
	movs	r0, #3
.L10:
	pop	{r4, pc}
.L15:
	movs	r0, #1
	b	.L10
.L30:
	movs	r0, #0
	b	.L10
.L32:
	.align	2
.L31:
	.word	145998
	.word	1175232512
	.word	1158455296
	.size	infrared_decoder_nec_decode_repeat, .-infrared_decoder_nec_decode_repeat
	.section	.text.infrared_decoder_nec_alloc,"ax",%progbits
	.align	1
	.global	infrared_decoder_nec_alloc
	.syntax unified
	.thumb
	.thumb_func
	.type	infrared_decoder_nec_alloc, %function
infrared_decoder_nec_alloc:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	ldr	r0, .L34
	b	infrared_common_decoder_alloc
.L35:
	.align	2
.L34:
	.word	infrared_protocol_nec
	.size	infrared_decoder_nec_alloc, .-infrared_decoder_nec_alloc
	.section	.text.infrared_decoder_nec_decode,"ax",%progbits
	.align	1
	.global	infrared_decoder_nec_decode
	.syntax unified
	.thumb
	.thumb_func
	.type	infrared_decoder_nec_decode, %function
infrared_decoder_nec_decode:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	b	infrared_common_decode
	.size	infrared_decoder_nec_decode, .-infrared_decoder_nec_decode
	.section	.text.infrared_decoder_nec_free,"ax",%progbits
	.align	1
	.global	infrared_decoder_nec_free
	.syntax unified
	.thumb
	.thumb_func
	.type	infrared_decoder_nec_free, %function
infrared_decoder_nec_free:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	b	infrared_common_decoder_free
	.size	infrared_decoder_nec_free, .-infrared_decoder_nec_free
	.section	.text.infrared_decoder_nec_reset,"ax",%progbits
	.align	1
	.global	infrared_decoder_nec_reset
	.syntax unified
	.thumb
	.thumb_func
	.type	infrared_decoder_nec_reset, %function
infrared_decoder_nec_reset:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	b	infrared_common_decoder_reset
	.size	infrared_decoder_nec_reset, .-infrared_decoder_nec_reset
