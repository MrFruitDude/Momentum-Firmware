@ Main firmware build of lib/infrared/encoder_decoder/rc5/infrared_protocol_rc5.c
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
	.file	"infrared_protocol_rc5.c"
	.text
	.section	.text.infrared_protocol_rc5_get_variant,"ax",%progbits
	.align	1
	.global	infrared_protocol_rc5_get_variant
	.syntax unified
	.thumb
	.thumb_func
	.type	infrared_protocol_rc5_get_variant, %function
infrared_protocol_rc5_get_variant:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	cmp	r0, #6
	beq	.L3
	cmp	r0, #7
	ldr	r0, .L5
	it	ne
	movne	r0, #0
	bx	lr
.L3:
	ldr	r0, .L5+4
	bx	lr
.L6:
	.align	2
.L5:
	.word	infrared_protocol_variant_rc5x
	.word	infrared_protocol_variant_rc5
	.size	infrared_protocol_rc5_get_variant, .-infrared_protocol_rc5_get_variant
	.section	.rodata.str1.1,"aMS",%progbits,1
.LC0:
	.ascii	"RC5X\000"
	.section	.rodata.infrared_protocol_variant_rc5x,"a"
	.align	2
	.type	infrared_protocol_variant_rc5x, %object
	.size	infrared_protocol_variant_rc5x, 20
infrared_protocol_variant_rc5x:
	.word	.LC0
	.byte	5
	.byte	7
	.space	2
	.word	36000
	.word	1051260355
	.word	1
	.section	.rodata.str1.1
.LC1:
	.ascii	"RC5\000"
	.section	.rodata.infrared_protocol_variant_rc5,"a"
	.align	2
	.type	infrared_protocol_variant_rc5, %object
	.size	infrared_protocol_variant_rc5, 20
infrared_protocol_variant_rc5:
	.word	.LC1
	.byte	5
	.byte	6
	.space	2
	.word	36000
	.word	1051260355
	.word	1
	.global	infrared_protocol_rc5
	.section	.rodata.infrared_protocol_rc5,"a"
	.align	2
	.type	infrared_protocol_rc5, %object
	.size	infrared_protocol_rc5, 56
infrared_protocol_rc5:
	.word	2700
	.word	27000
	.short	0
	.short	0
	.short	888
	.space	6
	.word	0
	.word	120
	.byte	1
	.ascii	"\016\000"
	.space	2
	.space	3
	.word	infrared_common_decode_manchester
	.word	0
	.word	infrared_decoder_rc5_interpret
	.word	infrared_common_encode_manchester
	.word	0
