@ Main firmware build of lib/toolbox/manchester_encoder.c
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
	.file	"manchester_encoder.c"
	.text
	.section	.text.manchester_encoder_reset,"ax",%progbits
	.align	1
	.global	manchester_encoder_reset
	.syntax unified
	.thumb
	.thumb_func
	.type	manchester_encoder_reset, %function
manchester_encoder_reset:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, lr}
	cbnz	r0, .L2
	mov	ip, #2
	.syntax unified
	sukima10:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L2:
	movs	r3, #0
	strb	r3, [r0, #1]
	pop	{r3, pc}
	.size	manchester_encoder_reset, .-manchester_encoder_reset
	.section	.text.manchester_encoder_advance,"ax",%progbits
	.align	1
	.global	manchester_encoder_advance
	.syntax unified
	.thumb
	.thumb_func
	.type	manchester_encoder_advance, %function
manchester_encoder_advance:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, lr}
	cbnz	r0, .L4
.L17:
	mov	ip, #2
.L18:
	.syntax unified
	sukima33:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L4:
	cmp	r2, #0
	beq	.L17
	ldrb	r3, [r0, #1]	@ zero_extendqisi2
	cmp	r3, #1
	beq	.L6
	cmp	r3, #2
	beq	.L7
	cbnz	r3, .L8
	cmp	r1, #0
	it	eq
	moveq	r3, #3
	strb	r1, [r0]
	strb	r3, [r2]
.L16:
	movs	r3, #1
	strb	r3, [r0, #1]
	b	.L10
.L6:
	ldrb	r3, [r0]	@ zero_extendqisi2
	add	r3, r1, r3, lsl #1
	strb	r3, [r2]
	ldrb	r3, [r0]	@ zero_extendqisi2
	cmp	r3, r1
	bne	.L11
	movs	r3, #2
	strb	r3, [r0, #1]
	movs	r0, #0
.L12:
	pop	{r3, pc}
.L11:
	strb	r1, [r0]
.L10:
	movs	r0, #1
	b	.L12
.L7:
	cmp	r1, #0
	ite	eq
	moveq	r3, #3
	movne	r3, #0
	strb	r3, [r2]
	strb	r1, [r0]
	b	.L16
.L8:
	mov	ip, #0
	b	.L18
	.size	manchester_encoder_advance, .-manchester_encoder_advance
	.section	.text.manchester_encoder_finish,"ax",%progbits
	.align	1
	.global	manchester_encoder_finish
	.syntax unified
	.thumb
	.thumb_func
	.type	manchester_encoder_finish, %function
manchester_encoder_finish:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, lr}
	cbnz	r0, .L20
	mov	ip, #2
	.syntax unified
	sukima112:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L20:
	movs	r3, #0
	strb	r3, [r0, #1]
	ldrb	r0, [r0]	@ zero_extendqisi2
	add	r0, r0, r0, lsl #1
	uxtb	r0, r0
	pop	{r3, pc}
	.size	manchester_encoder_finish, .-manchester_encoder_finish
