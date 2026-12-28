@ Main firmware build of lib/infrared/encoder_decoder/rc6/infrared_protocol_rc6.c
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
	.file	"infrared_protocol_rc6.c"
	.text
	.section	.text.infrared_protocol_rc6_get_variant,"ax",%progbits
	.align	1
	.global	infrared_protocol_rc6_get_variant
	.syntax unified
	.thumb
	.thumb_func
	.type	infrared_protocol_rc6_get_variant, %function
infrared_protocol_rc6_get_variant:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	cmp	r0, #5
	ldr	r0, .L4
	it	ne
	movne	r0, #0
	bx	lr
.L5:
	.align	2
.L4:
	.word	infrared_protocol_variant_rc6
	.size	infrared_protocol_rc6_get_variant, .-infrared_protocol_rc6_get_variant
	.section	.rodata.str1.1,"aMS",%progbits,1
.LC0:
	.ascii	"RC6\000"
	.section	.rodata.infrared_protocol_variant_rc6,"a"
	.align	2
	.type	infrared_protocol_variant_rc6, %object
	.size	infrared_protocol_variant_rc6, 20
infrared_protocol_variant_rc6:
	.word	.LC0
	.byte	8
	.byte	8
	.space	2
	.word	36000
	.word	1051260355
	.word	1
	.global	infrared_protocol_rc6
	.section	.rodata.infrared_protocol_rc6,"a"
	.align	2
	.type	infrared_protocol_rc6, %object
	.size	infrared_protocol_rc6, 56
infrared_protocol_rc6:
	.word	2700
	.word	27000
	.short	2666
	.short	889
	.short	444
	.space	6
	.word	200
	.word	120
	.byte	0
	.ascii	"\025\000"
	.space	2
	.space	3
	.word	infrared_decoder_rc6_decode_manchester
	.word	0
	.word	infrared_decoder_rc6_interpret
	.word	infrared_encoder_rc6_encode_manchester
	.word	0
