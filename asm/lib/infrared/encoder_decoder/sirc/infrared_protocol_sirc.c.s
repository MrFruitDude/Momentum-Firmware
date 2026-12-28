@ Main firmware build of lib/infrared/encoder_decoder/sirc/infrared_protocol_sirc.c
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
	.file	"infrared_protocol_sirc.c"
	.text
	.section	.text.infrared_protocol_sirc_get_variant,"ax",%progbits
	.align	1
	.global	infrared_protocol_sirc_get_variant
	.syntax unified
	.thumb
	.thumb_func
	.type	infrared_protocol_sirc_get_variant, %function
infrared_protocol_sirc_get_variant:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	cmp	r0, #8
	beq	.L3
	cmp	r0, #9
	beq	.L4
	cmp	r0, #10
	ldr	r0, .L6
	it	ne
	movne	r0, #0
	bx	lr
.L3:
	ldr	r0, .L6+4
	bx	lr
.L4:
	ldr	r0, .L6+8
	bx	lr
.L7:
	.align	2
.L6:
	.word	infrared_protocol_variant_sirc20
	.word	infrared_protocol_variant_sirc
	.word	infrared_protocol_variant_sirc15
	.size	infrared_protocol_sirc_get_variant, .-infrared_protocol_sirc_get_variant
	.section	.rodata.str1.1,"aMS",%progbits,1
.LC0:
	.ascii	"SIRC20\000"
	.section	.rodata.infrared_protocol_variant_sirc20,"a"
	.align	2
	.type	infrared_protocol_variant_sirc20, %object
	.size	infrared_protocol_variant_sirc20, 20
infrared_protocol_variant_sirc20:
	.word	.LC0
	.byte	13
	.byte	7
	.space	2
	.word	40000
	.word	1051260355
	.word	3
	.section	.rodata.str1.1
.LC1:
	.ascii	"SIRC15\000"
	.section	.rodata.infrared_protocol_variant_sirc15,"a"
	.align	2
	.type	infrared_protocol_variant_sirc15, %object
	.size	infrared_protocol_variant_sirc15, 20
infrared_protocol_variant_sirc15:
	.word	.LC1
	.byte	8
	.byte	7
	.space	2
	.word	40000
	.word	1051260355
	.word	3
	.section	.rodata.str1.1
.LC2:
	.ascii	"SIRC\000"
	.section	.rodata.infrared_protocol_variant_sirc,"a"
	.align	2
	.type	infrared_protocol_variant_sirc, %object
	.size	infrared_protocol_variant_sirc, 20
infrared_protocol_variant_sirc:
	.word	.LC2
	.byte	5
	.byte	7
	.space	2
	.word	40000
	.word	1051260355
	.word	3
	.global	infrared_protocol_sirc
	.section	.rodata.infrared_protocol_sirc,"a"
	.align	2
	.type	infrared_protocol_sirc, %object
	.size	infrared_protocol_sirc, 56
infrared_protocol_sirc:
	.word	9000
	.word	10000
	.short	2400
	.short	600
	.short	1200
	.short	600
	.short	600
	.short	600
	.word	200
	.word	120
	.space	1
	.ascii	"\024\017\014\000"
	.space	3
	.word	infrared_common_decode_pdwm
	.word	0
	.word	infrared_decoder_sirc_interpret
	.word	infrared_common_encode_pdwm
	.word	infrared_encoder_sirc_encode_repeat
