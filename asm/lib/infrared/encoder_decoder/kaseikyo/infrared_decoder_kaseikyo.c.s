@ Main firmware build of lib/infrared/encoder_decoder/kaseikyo/infrared_decoder_kaseikyo.c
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
	.file	"infrared_decoder_kaseikyo.c"
	.text
	.section	.text.infrared_decoder_kaseikyo_interpret,"ax",%progbits
	.align	1
	.global	infrared_decoder_kaseikyo_interpret
	.syntax unified
	.thumb
	.thumb_func
	.type	infrared_decoder_kaseikyo_interpret, %function
infrared_decoder_kaseikyo_interpret:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, lr}
	ldrb	r1, [r0, #54]	@ zero_extendqisi2
	ldrb	r3, [r0, #55]	@ zero_extendqisi2
	ldrb	r2, [r0, #56]	@ zero_extendqisi2
	eors	r3, r3, r1
	and	r1, r3, #15
	and	r4, r2, #15
	eor	r3, r1, r3, lsr #4
	cmp	r4, r3
	bne	.L4
	ldrb	r3, [r0, #57]	@ zero_extendqisi2
	ldrb	r1, [r0, #58]	@ zero_extendqisi2
	ldrb	r5, [r0, #59]	@ zero_extendqisi2
	eor	r4, r2, r3
	eors	r4, r4, r1
	cmp	r5, r4
	bne	.L4
	lsls	r4, r1, #4
	ldrh	r5, [r0, #54]
	and	r4, r4, #1008
	orr	r4, r4, r3, lsr #4
	and	r3, r3, #15
	orr	r3, r3, r5, lsl #8
	lsrs	r1, r1, #6
	orr	r3, r3, r1, lsl #24
	and	r2, r2, #240
	orrs	r3, r3, r2
	str	r3, [r0, #36]
	movs	r3, #11
	strb	r3, [r0, #32]
	movs	r3, #0
	str	r4, [r0, #40]
	strb	r3, [r0, #44]
	movs	r0, #1
.L2:
	pop	{r4, r5, pc}
.L4:
	movs	r0, #0
	b	.L2
	.size	infrared_decoder_kaseikyo_interpret, .-infrared_decoder_kaseikyo_interpret
