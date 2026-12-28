@ Main firmware build of lib/infrared/encoder_decoder/rca/infrared_encoder_rca.c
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
	.file	"infrared_encoder_rca.c"
	.text
	.section	.text.infrared_encoder_rca_reset,"ax",%progbits
	.align	1
	.global	infrared_encoder_rca_reset
	.syntax unified
	.thumb
	.thumb_func
	.type	infrared_encoder_rca_reset, %function
infrared_encoder_rca_reset:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, lr}
	mov	r5, r1
	mov	r4, r0
	bl	infrared_common_encoder_reset
	ldrd	r2, r1, [r5, #4]
	lsls	r3, r1, #4
	and	r0, r2, #15
	and	r3, r3, #4080
	mvns	r1, r1
	mvns	r2, r2
	orrs	r3, r3, r0
	uxtb	r1, r1
	lsls	r2, r2, #12
	orr	r3, r3, r1, lsl #16
	and	r2, r2, #61440
	orrs	r3, r3, r2
	str	r3, [r4, #20]
	ldr	r3, [r4]
	ldrb	r3, [r3, #29]	@ zero_extendqisi2
	strb	r3, [r4, #6]
	pop	{r3, r4, r5, pc}
	.size	infrared_encoder_rca_reset, .-infrared_encoder_rca_reset
	.section	.text.infrared_encoder_rca_alloc,"ax",%progbits
	.align	1
	.global	infrared_encoder_rca_alloc
	.syntax unified
	.thumb
	.thumb_func
	.type	infrared_encoder_rca_alloc, %function
infrared_encoder_rca_alloc:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	ldr	r0, .L3
	b	infrared_common_encoder_alloc
.L4:
	.align	2
.L3:
	.word	infrared_protocol_rca
	.size	infrared_encoder_rca_alloc, .-infrared_encoder_rca_alloc
	.section	.text.infrared_encoder_rca_free,"ax",%progbits
	.align	1
	.global	infrared_encoder_rca_free
	.syntax unified
	.thumb
	.thumb_func
	.type	infrared_encoder_rca_free, %function
infrared_encoder_rca_free:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	b	infrared_common_encoder_free
	.size	infrared_encoder_rca_free, .-infrared_encoder_rca_free
	.section	.text.infrared_encoder_rca_encode,"ax",%progbits
	.align	1
	.global	infrared_encoder_rca_encode
	.syntax unified
	.thumb
	.thumb_func
	.type	infrared_encoder_rca_encode, %function
infrared_encoder_rca_encode:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	b	infrared_common_encode
	.size	infrared_encoder_rca_encode, .-infrared_encoder_rca_encode
