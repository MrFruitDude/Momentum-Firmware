@ Main firmware build of lib/infrared/encoder_decoder/kaseikyo/infrared_protocol_kaseikyo.c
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
	.file	"infrared_protocol_kaseikyo.c"
	.text
	.section	.text.infrared_protocol_kaseikyo_get_variant,"ax",%progbits
	.align	1
	.global	infrared_protocol_kaseikyo_get_variant
	.syntax unified
	.thumb
	.thumb_func
	.type	infrared_protocol_kaseikyo_get_variant, %function
infrared_protocol_kaseikyo_get_variant:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	cmp	r0, #11
	ldr	r0, .L4
	it	ne
	movne	r0, #0
	bx	lr
.L5:
	.align	2
.L4:
	.word	infrared_protocol_variant_kaseikyo
	.size	infrared_protocol_kaseikyo_get_variant, .-infrared_protocol_kaseikyo_get_variant
	.section	.rodata.str1.1,"aMS",%progbits,1
.LC0:
	.ascii	"Kaseikyo\000"
	.section	.rodata.infrared_protocol_variant_kaseikyo,"a"
	.align	2
	.type	infrared_protocol_variant_kaseikyo, %object
	.size	infrared_protocol_variant_kaseikyo, 20
infrared_protocol_variant_kaseikyo:
	.word	.LC0
	.byte	26
	.byte	10
	.space	2
	.word	38000
	.word	1051260355
	.word	1
	.global	infrared_protocol_kaseikyo
	.section	.rodata.infrared_protocol_kaseikyo,"a"
	.align	2
	.type	infrared_protocol_kaseikyo, %object
	.size	infrared_protocol_kaseikyo, 56
infrared_protocol_kaseikyo:
	.word	4000
	.word	130000
	.short	3456
	.short	1728
	.short	432
	.short	1296
	.short	432
	.short	432
	.word	200
	.word	120
	.space	1
	.ascii	"0\000"
	.space	2
	.space	3
	.word	infrared_common_decode_pdwm
	.word	0
	.word	infrared_decoder_kaseikyo_interpret
	.word	infrared_common_encode_pdwm
	.word	0
