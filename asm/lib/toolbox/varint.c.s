@ Main firmware build of lib/toolbox/varint.c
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
	.file	"varint.c"
	.text
	.section	.text.varint_uint32_pack,"ax",%progbits
	.align	1
	.global	varint_uint32_pack
	.syntax unified
	.thumb
	.thumb_func
	.type	varint_uint32_pack, %function
varint_uint32_pack:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	mov	r3, r0
	mov	r4, r1
.L2:
	cmp	r3, #127
	uxtb	r2, r3
	add	r0, r4, #1
	bhi	.L3
	strb	r2, [r4]
	subs	r0, r0, r1
	pop	{r4, pc}
.L3:
	orn	r2, r2, #127
	strb	r2, [r0, #-1]
	lsrs	r3, r3, #7
	mov	r4, r0
	b	.L2
	.size	varint_uint32_pack, .-varint_uint32_pack
	.section	.text.varint_uint32_unpack,"ax",%progbits
	.align	1
	.global	varint_uint32_unpack
	.syntax unified
	.thumb
	.thumb_func
	.type	varint_uint32_unpack, %function
varint_uint32_unpack:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, lr}
	mov	r4, r0
	movs	r0, #0
	mov	r5, r0
.L5:
	mov	r3, r0
	cmp	r2, r3
	add	r0, r0, #1
	beq	.L6
	ldrb	r7, [r1, r3]	@ zero_extendqisi2
	rsb	r3, r3, r3, lsl #3
	and	r6, r7, #127
	lsl	r3, r6, r3
	orrs	r5, r5, r3
	lsls	r3, r7, #24
	bmi	.L5
.L6:
	str	r5, [r4]
	pop	{r4, r5, r6, r7, pc}
	.size	varint_uint32_unpack, .-varint_uint32_unpack
	.section	.text.varint_uint32_length,"ax",%progbits
	.align	1
	.global	varint_uint32_length
	.syntax unified
	.thumb
	.thumb_func
	.type	varint_uint32_length, %function
varint_uint32_length:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	mov	r3, r0
	movs	r0, #0
.L9:
	cmp	r3, #127
	add	r0, r0, #1
	bhi	.L10
	bx	lr
.L10:
	lsrs	r3, r3, #7
	b	.L9
	.size	varint_uint32_length, .-varint_uint32_length
	.section	.text.varint_int32_pack,"ax",%progbits
	.align	1
	.global	varint_int32_pack
	.syntax unified
	.thumb
	.thumb_func
	.type	varint_int32_pack, %function
varint_int32_pack:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	cmp	r0, #0
	ittet	lt
	mvnlt	r3, #1
	mullt	r0, r3, r0
	lslge	r0, r0, #1
	addlt	r0, r0, #-1
	b	varint_uint32_pack
	.size	varint_int32_pack, .-varint_int32_pack
	.section	.text.varint_int32_unpack,"ax",%progbits
	.align	1
	.global	varint_int32_unpack
	.syntax unified
	.thumb
	.thumb_func
	.type	varint_int32_unpack, %function
varint_int32_unpack:
	@ args = 0, pretend = 0, frame = 8
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r4, lr}
	mov	r4, r0
	add	r0, sp, #4
	bl	varint_uint32_unpack
	ldr	r3, [sp, #4]
	lsls	r2, r3, #31
	itttt	mi
	addmi	r3, r3, #1
	addmi	r3, r3, r3, lsr #31
	asrmi	r3, r3, #1
	rsbmi	r3, r3, #0
	it	pl
	lsrpl	r3, r3, #1
	str	r3, [r4]
	add	sp, sp, #8
	@ sp needed
	pop	{r4, pc}
	.size	varint_int32_unpack, .-varint_int32_unpack
	.section	.text.varint_int32_length,"ax",%progbits
	.align	1
	.global	varint_int32_length
	.syntax unified
	.thumb
	.thumb_func
	.type	varint_int32_length, %function
varint_int32_length:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	cmp	r0, #0
	ittet	lt
	mvnlt	r3, #1
	mullt	r0, r3, r0
	lslge	r0, r0, #1
	addlt	r0, r0, #-1
	b	varint_uint32_length
	.size	varint_int32_length, .-varint_int32_length
