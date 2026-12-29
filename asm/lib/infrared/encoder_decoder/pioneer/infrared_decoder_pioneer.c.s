@ Main firmware build of lib/infrared/encoder_decoder/pioneer/infrared_decoder_pioneer.c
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
	.file	"infrared_decoder_pioneer.c"
	.text
	.section	.text.infrared_decoder_pioneer_interpret,"ax",%progbits
	.align	1
	.global	infrared_decoder_pioneer_interpret
	.syntax unified
	.thumb
	.thumb_func
	.type	infrared_decoder_pioneer_interpret, %function
infrared_decoder_pioneer_interpret:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	ldr	r2, [r0]
	ldrh	r3, [r0, #52]
	ldrb	r1, [r2, #29]	@ zero_extendqisi2
	cmp	r1, r3
	beq	.L2
	ldrb	r2, [r2, #30]	@ zero_extendqisi2
	cmp	r2, r3
	bne	.L6
.L2:
	ldr	r3, [r0, #54]
	mvns	r2, r3
	uxtb	r2, r2
	ubfx	r1, r3, #8, #8
	cmp	r2, r1
	bne	.L6
	mvn	r1, r3, lsr #16
	uxtb	r1, r1
	cmp	r1, r3, lsr #24
	lsr	r2, r3, #16
	bne	.L6
	uxtb	r3, r3
	str	r3, [r0, #36]
	movs	r1, #13
	uxtb	r2, r2
	movs	r3, #0
	strb	r1, [r0, #32]
	str	r2, [r0, #40]
	strb	r3, [r0, #44]
	movs	r0, #1
	bx	lr
.L6:
	movs	r0, #0
	bx	lr
	.size	infrared_decoder_pioneer_interpret, .-infrared_decoder_pioneer_interpret
