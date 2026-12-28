@ Main firmware build of lib/infrared/encoder_decoder/rca/infrared_decoder_rca.c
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
	.file	"infrared_decoder_rca.c"
	.text
	.section	.text.infrared_decoder_rca_check_ready,"ax",%progbits
	.align	1
	.global	infrared_decoder_rca_check_ready
	.syntax unified
	.thumb
	.thumb_func
	.type	infrared_decoder_rca_check_ready, %function
infrared_decoder_rca_check_ready:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	b	infrared_common_decoder_check_ready
	.size	infrared_decoder_rca_check_ready, .-infrared_decoder_rca_check_ready
	.section	.text.infrared_decoder_rca_interpret,"ax",%progbits
	.align	1
	.global	infrared_decoder_rca_interpret
	.syntax unified
	.thumb
	.thumb_func
	.type	infrared_decoder_rca_interpret, %function
infrared_decoder_rca_interpret:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	ldr	r3, [r0, #54]
	mvn	r2, r3, lsr #16
	ubfx	r1, r3, #4, #8
	uxtb	r2, r2
	cmp	r1, r2
	bne	.L5
	and	r2, r3, #15
	mvn	r3, r3, lsr #12
	and	r3, r3, #15
	cmp	r2, r3
	bne	.L5
	movs	r3, #12
	strb	r3, [r0, #32]
	movs	r3, #0
	strd	r2, r1, [r0, #36]
	strb	r3, [r0, #44]
	movs	r0, #1
	bx	lr
.L5:
	movs	r0, #0
	bx	lr
	.size	infrared_decoder_rca_interpret, .-infrared_decoder_rca_interpret
	.section	.text.infrared_decoder_rca_alloc,"ax",%progbits
	.align	1
	.global	infrared_decoder_rca_alloc
	.syntax unified
	.thumb
	.thumb_func
	.type	infrared_decoder_rca_alloc, %function
infrared_decoder_rca_alloc:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	ldr	r0, .L7
	b	infrared_common_decoder_alloc
.L8:
	.align	2
.L7:
	.word	infrared_protocol_rca
	.size	infrared_decoder_rca_alloc, .-infrared_decoder_rca_alloc
	.section	.text.infrared_decoder_rca_decode,"ax",%progbits
	.align	1
	.global	infrared_decoder_rca_decode
	.syntax unified
	.thumb
	.thumb_func
	.type	infrared_decoder_rca_decode, %function
infrared_decoder_rca_decode:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	b	infrared_common_decode
	.size	infrared_decoder_rca_decode, .-infrared_decoder_rca_decode
	.section	.text.infrared_decoder_rca_free,"ax",%progbits
	.align	1
	.global	infrared_decoder_rca_free
	.syntax unified
	.thumb
	.thumb_func
	.type	infrared_decoder_rca_free, %function
infrared_decoder_rca_free:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	b	infrared_common_decoder_free
	.size	infrared_decoder_rca_free, .-infrared_decoder_rca_free
	.section	.text.infrared_decoder_rca_reset,"ax",%progbits
	.align	1
	.global	infrared_decoder_rca_reset
	.syntax unified
	.thumb
	.thumb_func
	.type	infrared_decoder_rca_reset, %function
infrared_decoder_rca_reset:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	b	infrared_common_decoder_reset
	.size	infrared_decoder_rca_reset, .-infrared_decoder_rca_reset
