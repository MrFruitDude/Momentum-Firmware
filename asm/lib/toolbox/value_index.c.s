@ Main firmware build of lib/toolbox/value_index.c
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
	.file	"value_index.c"
	.text
	.section	.text.value_index_int32,"ax",%progbits
	.align	1
	.global	value_index_int32
	.syntax unified
	.thumb
	.thumb_func
	.type	value_index_int32, %function
value_index_int32:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	mov	r3, r0
	movs	r0, #0
.L2:
	cmp	r0, r2
	bne	.L4
	movs	r0, #0
.L1:
	pop	{r4, pc}
.L4:
	ldr	r4, [r1, r0, lsl #2]
	cmp	r4, r3
	beq	.L1
	adds	r0, r0, #1
	b	.L2
	.size	value_index_int32, .-value_index_int32
	.section	.text.value_index_uint32,"ax",%progbits
	.align	1
	.global	value_index_uint32
	.syntax unified
	.thumb
	.thumb_func
	.type	value_index_uint32, %function
value_index_uint32:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	mov	r3, r0
	movs	r0, #0
.L6:
	cmp	r0, r2
	bne	.L8
	movs	r0, #0
.L5:
	pop	{r4, pc}
.L8:
	ldr	r4, [r1, r0, lsl #2]
	cmp	r4, r3
	beq	.L5
	adds	r0, r0, #1
	b	.L6
	.size	value_index_uint32, .-value_index_uint32
	.section	.text.value_index_float,"ax",%progbits
	.align	1
	.global	value_index_float
	.syntax unified
	.thumb
	.thumb_func
	.type	value_index_float, %function
value_index_float:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	vldr.32	s13, .L13
	mov	r3, r0
	movs	r0, #0
.L10:
	cmp	r0, r1
	bne	.L12
	movs	r0, #0
.L9:
	bx	lr
.L12:
	vldmia.32	r3!, {s15}
	vsub.f32	s14, s15, s0
	vmul.f32	s15, s15, s13
	vabs.f32	s14, s14
	vabs.f32	s15, s15
	vcmpe.f32	s14, s15
	vmrs	APSR_nzcv, FPSCR
	bls	.L9
	adds	r0, r0, #1
	b	.L10
.L14:
	.align	2
.L13:
	.word	1008981770
	.size	value_index_float, .-value_index_float
	.section	.text.value_index_bool,"ax",%progbits
	.align	1
	.global	value_index_bool
	.syntax unified
	.thumb
	.thumb_func
	.type	value_index_bool, %function
value_index_bool:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	mov	r3, r0
	movs	r0, #0
.L16:
	cmp	r0, r2
	bne	.L18
	movs	r0, #0
.L15:
	pop	{r4, pc}
.L18:
	ldrb	r4, [r1, r0]	@ zero_extendqisi2
	cmp	r4, r3
	beq	.L15
	adds	r0, r0, #1
	b	.L16
	.size	value_index_bool, .-value_index_bool
