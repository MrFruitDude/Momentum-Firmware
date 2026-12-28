@ Main firmware build of lib/infrared/encoder_decoder/nec/infrared_protocol_nec.c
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
	.file	"infrared_protocol_nec.c"
	.text
	.section	.text.infrared_protocol_nec_get_variant,"ax",%progbits
	.align	1
	.global	infrared_protocol_nec_get_variant
	.syntax unified
	.thumb
	.thumb_func
	.type	infrared_protocol_nec_get_variant, %function
infrared_protocol_nec_get_variant:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	uxtb	r0, r0
	cmp	r0, #3
	itte	ls
	ldrls	r3, .L4
	ldrls	r0, [r3, r0, lsl #2]
	movhi	r0, #0
	bx	lr
.L5:
	.align	2
.L4:
	.word	CSWTCH.1
	.size	infrared_protocol_nec_get_variant, .-infrared_protocol_nec_get_variant
	.section	.rodata.CSWTCH.1,"a"
	.align	2
	.type	CSWTCH.1, %object
	.size	CSWTCH.1, 16
CSWTCH.1:
	.word	infrared_protocol_variant_nec
	.word	infrared_protocol_variant_necext
	.word	infrared_protocol_variant_nec42
	.word	infrared_protocol_variant_nec42ext
	.section	.rodata.str1.1,"aMS",%progbits,1
.LC0:
	.ascii	"NEC42ext\000"
	.section	.rodata.infrared_protocol_variant_nec42ext,"a"
	.align	2
	.type	infrared_protocol_variant_nec42ext, %object
	.size	infrared_protocol_variant_nec42ext, 20
infrared_protocol_variant_nec42ext:
	.word	.LC0
	.byte	26
	.byte	16
	.space	2
	.word	38000
	.word	1051260355
	.word	1
	.section	.rodata.str1.1
.LC1:
	.ascii	"NEC42\000"
	.section	.rodata.infrared_protocol_variant_nec42,"a"
	.align	2
	.type	infrared_protocol_variant_nec42, %object
	.size	infrared_protocol_variant_nec42, 20
infrared_protocol_variant_nec42:
	.word	.LC1
	.byte	13
	.byte	8
	.space	2
	.word	38000
	.word	1051260355
	.word	1
	.section	.rodata.str1.1
.LC2:
	.ascii	"NECext\000"
	.section	.rodata.infrared_protocol_variant_necext,"a"
	.align	2
	.type	infrared_protocol_variant_necext, %object
	.size	infrared_protocol_variant_necext, 20
infrared_protocol_variant_necext:
	.word	.LC2
	.byte	16
	.byte	16
	.space	2
	.word	38000
	.word	1051260355
	.word	1
	.section	.rodata.str1.1
.LC3:
	.ascii	"NEC\000"
	.section	.rodata.infrared_protocol_variant_nec,"a"
	.align	2
	.type	infrared_protocol_variant_nec, %object
	.size	infrared_protocol_variant_nec, 20
infrared_protocol_variant_nec:
	.word	.LC3
	.byte	8
	.byte	8
	.space	2
	.word	38000
	.word	1051260355
	.word	1
	.global	infrared_protocol_nec
	.section	.rodata.infrared_protocol_nec,"a"
	.align	2
	.type	infrared_protocol_nec, %object
	.size	infrared_protocol_nec, 56
infrared_protocol_nec:
	.word	4000
	.word	110000
	.short	9000
	.short	4500
	.short	560
	.short	1690
	.short	560
	.short	560
	.word	200
	.word	120
	.space	1
	.ascii	"* \000"
	.space	1
	.space	3
	.word	infrared_common_decode_pdwm
	.word	infrared_decoder_nec_decode_repeat
	.word	infrared_decoder_nec_interpret
	.word	infrared_common_encode_pdwm
	.word	infrared_encoder_nec_encode_repeat
