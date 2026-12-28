@ Main firmware build of lib/infrared/encoder_decoder/sirc/infrared_decoder_sirc.c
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
	.file	"infrared_decoder_sirc.c"
	.text
	.section	.text.infrared_decoder_sirc_check_ready,"ax",%progbits
	.align	1
	.global	infrared_decoder_sirc_check_ready
	.syntax unified
	.thumb
	.thumb_func
	.type	infrared_decoder_sirc_check_ready, %function
infrared_decoder_sirc_check_ready:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	b	infrared_common_decoder_check_ready
	.size	infrared_decoder_sirc_check_ready, .-infrared_decoder_sirc_check_ready
	.section	.text.infrared_decoder_sirc_interpret,"ax",%progbits
	.align	1
	.global	infrared_decoder_sirc_interpret
	.syntax unified
	.thumb
	.thumb_func
	.type	infrared_decoder_sirc_interpret, %function
infrared_decoder_sirc_interpret:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	ldrh	r3, [r0, #52]
	cmp	r3, #12
	bne	.L3
	ldr	r3, [r0, #54]
	movs	r1, #8
	ubfx	r2, r3, #7, #5
	and	r3, r3, #127
.L4:
	strd	r2, r3, [r0, #36]
	movs	r3, #0
	strb	r1, [r0, #32]
	strb	r3, [r0, #44]
	movs	r0, #1
	bx	lr
.L3:
	cmp	r3, #15
	bne	.L5
	ldr	r3, [r0, #54]
	movs	r1, #9
	ubfx	r2, r3, #7, #8
	and	r3, r3, #127
	b	.L4
.L5:
	cmp	r3, #20
	bne	.L7
	ldr	r3, [r0, #54]
	movs	r1, #10
	ubfx	r2, r3, #7, #13
	and	r3, r3, #127
	b	.L4
.L7:
	movs	r0, #0
	bx	lr
	.size	infrared_decoder_sirc_interpret, .-infrared_decoder_sirc_interpret
	.section	.text.infrared_decoder_sirc_alloc,"ax",%progbits
	.align	1
	.global	infrared_decoder_sirc_alloc
	.syntax unified
	.thumb
	.thumb_func
	.type	infrared_decoder_sirc_alloc, %function
infrared_decoder_sirc_alloc:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	ldr	r0, .L9
	b	infrared_common_decoder_alloc
.L10:
	.align	2
.L9:
	.word	infrared_protocol_sirc
	.size	infrared_decoder_sirc_alloc, .-infrared_decoder_sirc_alloc
	.section	.text.infrared_decoder_sirc_decode,"ax",%progbits
	.align	1
	.global	infrared_decoder_sirc_decode
	.syntax unified
	.thumb
	.thumb_func
	.type	infrared_decoder_sirc_decode, %function
infrared_decoder_sirc_decode:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	b	infrared_common_decode
	.size	infrared_decoder_sirc_decode, .-infrared_decoder_sirc_decode
	.section	.text.infrared_decoder_sirc_free,"ax",%progbits
	.align	1
	.global	infrared_decoder_sirc_free
	.syntax unified
	.thumb
	.thumb_func
	.type	infrared_decoder_sirc_free, %function
infrared_decoder_sirc_free:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	b	infrared_common_decoder_free
	.size	infrared_decoder_sirc_free, .-infrared_decoder_sirc_free
	.section	.text.infrared_decoder_sirc_reset,"ax",%progbits
	.align	1
	.global	infrared_decoder_sirc_reset
	.syntax unified
	.thumb
	.thumb_func
	.type	infrared_decoder_sirc_reset, %function
infrared_decoder_sirc_reset:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	b	infrared_common_decoder_reset
	.size	infrared_decoder_sirc_reset, .-infrared_decoder_sirc_reset
