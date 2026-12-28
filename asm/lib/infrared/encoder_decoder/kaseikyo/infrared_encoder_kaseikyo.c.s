@ Main firmware build of lib/infrared/encoder_decoder/kaseikyo/infrared_encoder_kaseikyo.c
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
	.file	"infrared_encoder_kaseikyo.c"
	.text
	.section	.text.infrared_encoder_kaseikyo_reset,"ax",%progbits
	.align	1
	.global	infrared_encoder_kaseikyo_reset
	.syntax unified
	.thumb
	.thumb_func
	.type	infrared_encoder_kaseikyo_reset, %function
infrared_encoder_kaseikyo_reset:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, lr}
	mov	r5, r1
	mov	r4, r0
	bl	infrared_common_encoder_reset
	ldrd	r0, r2, [r5, #4]
	ubfx	r3, r0, #16, #8
	ubfx	r1, r0, #8, #8
	strb	r1, [r4, #20]
	eors	r1, r1, r3
	strb	r3, [r4, #21]
	and	r3, r1, #15
	eor	r3, r3, r1, lsr #4
	and	r1, r0, #240
	orrs	r3, r3, r1
	and	r1, r0, #15
	orr	r1, r1, r2, lsl #4
	ubfx	r0, r0, #24, #2
	ubfx	r2, r2, #4, #12
	orr	r2, r2, r0, lsl #6
	sxtb	r1, r1
	sxtb	r2, r2
	sxtb	r3, r3
	strb	r1, [r4, #23]
	eors	r1, r1, r2
	strb	r3, [r4, #22]
	eors	r3, r3, r1
	strb	r3, [r4, #25]
	ldr	r3, [r4]
	strb	r2, [r4, #24]
	ldrb	r3, [r3, #29]	@ zero_extendqisi2
	strb	r3, [r4, #6]
	pop	{r3, r4, r5, pc}
	.size	infrared_encoder_kaseikyo_reset, .-infrared_encoder_kaseikyo_reset
	.section	.text.infrared_encoder_kaseikyo_alloc,"ax",%progbits
	.align	1
	.global	infrared_encoder_kaseikyo_alloc
	.syntax unified
	.thumb
	.thumb_func
	.type	infrared_encoder_kaseikyo_alloc, %function
infrared_encoder_kaseikyo_alloc:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	ldr	r0, .L3
	b	infrared_common_encoder_alloc
.L4:
	.align	2
.L3:
	.word	infrared_protocol_kaseikyo
	.size	infrared_encoder_kaseikyo_alloc, .-infrared_encoder_kaseikyo_alloc
	.section	.text.infrared_encoder_kaseikyo_free,"ax",%progbits
	.align	1
	.global	infrared_encoder_kaseikyo_free
	.syntax unified
	.thumb
	.thumb_func
	.type	infrared_encoder_kaseikyo_free, %function
infrared_encoder_kaseikyo_free:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	b	infrared_common_encoder_free
	.size	infrared_encoder_kaseikyo_free, .-infrared_encoder_kaseikyo_free
	.section	.text.infrared_encoder_kaseikyo_encode,"ax",%progbits
	.align	1
	.global	infrared_encoder_kaseikyo_encode
	.syntax unified
	.thumb
	.thumb_func
	.type	infrared_encoder_kaseikyo_encode, %function
infrared_encoder_kaseikyo_encode:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	b	infrared_common_encode
	.size	infrared_encoder_kaseikyo_encode, .-infrared_encoder_kaseikyo_encode
