@ Main firmware build of lib/infrared/encoder_decoder/pioneer/infrared_protocol_pioneer.c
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
	.file	"infrared_protocol_pioneer.c"
	.text
	.section	.text.infrared_protocol_pioneer_get_variant,"ax",%progbits
	.align	1
	.global	infrared_protocol_pioneer_get_variant
	.syntax unified
	.thumb
	.thumb_func
	.type	infrared_protocol_pioneer_get_variant, %function
infrared_protocol_pioneer_get_variant:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	cmp	r0, #13
	ldr	r0, .L4
	it	ne
	movne	r0, #0
	bx	lr
.L5:
	.align	2
.L4:
	.word	infrared_protocol_variant_pioneer
	.size	infrared_protocol_pioneer_get_variant, .-infrared_protocol_pioneer_get_variant
	.section	.rodata.str1.1,"aMS",%progbits,1
.LC0:
	.ascii	"Pioneer\000"
	.section	.rodata.infrared_protocol_variant_pioneer,"a"
	.align	2
	.type	infrared_protocol_variant_pioneer, %object
	.size	infrared_protocol_variant_pioneer, 20
infrared_protocol_variant_pioneer:
	.word	.LC0
	.byte	8
	.byte	8
	.space	2
	.word	40000
	.word	1051260355
	.word	2
	.global	infrared_protocol_pioneer
	.section	.rodata.infrared_protocol_pioneer,"a"
	.align	2
	.type	infrared_protocol_pioneer, %object
	.size	infrared_protocol_pioneer, 56
infrared_protocol_pioneer:
	.word	26000
	.word	26000
	.short	8500
	.short	4225
	.short	500
	.short	1500
	.short	500
	.short	500
	.word	200
	.word	120
	.space	1
	.ascii	"! \000"
	.space	1
	.space	3
	.word	infrared_common_decode_pdwm
	.word	0
	.word	infrared_decoder_pioneer_interpret
	.word	infrared_common_encode_pdwm
	.word	infrared_encoder_pioneer_encode_repeat
