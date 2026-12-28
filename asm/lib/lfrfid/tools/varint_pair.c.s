@ Main firmware build of lib/lfrfid/tools/varint_pair.c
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
	.file	"varint_pair.c"
	.text
	.section	.text.varint_pair_alloc,"ax",%progbits
	.align	1
	.global	varint_pair_alloc
	.syntax unified
	.thumb
	.thumb_func
	.type	varint_pair_alloc, %function
varint_pair_alloc:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, lr}
	movs	r0, #16
	bl	malloc
	movs	r2, #0
	str	r2, [r0]
	pop	{r3, pc}
	.size	varint_pair_alloc, .-varint_pair_alloc
	.section	.text.varint_pair_free,"ax",%progbits
	.align	1
	.global	varint_pair_free
	.syntax unified
	.thumb
	.thumb_func
	.type	varint_pair_free, %function
varint_pair_free:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	b	free
	.size	varint_pair_free, .-varint_pair_free
	.section	.text.varint_pair_pack,"ax",%progbits
	.align	1
	.global	varint_pair_pack
	.syntax unified
	.thumb
	.thumb_func
	.type	varint_pair_pack, %function
varint_pair_pack:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	mov	r4, r0
	mov	r0, r2
	ldr	r3, [r4]
	cbz	r1, .L4
	cbnz	r3, .L5
	adds	r1, r4, #4
	bl	varint_uint32_pack
	str	r0, [r4]
.L6:
	movs	r0, #0
.L8:
	pop	{r4, pc}
.L5:
	movs	r3, #0
	str	r3, [r4]
	b	.L6
.L4:
	cmp	r3, #0
	beq	.L6
	adds	r1, r4, #4
	add	r1, r1, r3
	bl	varint_uint32_pack
	ldr	r3, [r4]
	add	r3, r3, r0
	str	r3, [r4]
	movs	r0, #1
	b	.L8
	.size	varint_pair_pack, .-varint_pair_pack
	.section	.text.varint_pair_unpack,"ax",%progbits
	.align	1
	.global	varint_pair_unpack
	.syntax unified
	.thumb
	.thumb_func
	.type	varint_pair_unpack, %function
varint_pair_unpack:
	@ args = 4, pretend = 0, frame = 8
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r4, r5, r6, r7, r8, lr}
	mov	r5, r1
	mov	r6, r0
	mov	r8, r2
	mov	r2, r1
	mov	r1, r0
	mov	r0, sp
	mov	r7, r3
	bl	varint_uint32_unpack
	cmp	r5, r0
	mov	r4, r0
	bls	.L11
	subs	r2, r5, r0
	adds	r1, r6, r0
	add	r0, sp, #4
	bl	varint_uint32_unpack
	ldr	r3, [sp]
	str	r3, [r8]
	ldr	r3, [sp, #4]
	str	r3, [r7]
	ldr	r3, [sp, #32]
	add	r4, r4, r0
	str	r4, [r3]
	movs	r0, #1
.L10:
	add	sp, sp, #8
	@ sp needed
	pop	{r4, r5, r6, r7, r8, pc}
.L11:
	movs	r0, #0
	b	.L10
	.size	varint_pair_unpack, .-varint_pair_unpack
	.section	.text.varint_pair_get_data,"ax",%progbits
	.align	1
	.global	varint_pair_get_data
	.syntax unified
	.thumb
	.thumb_func
	.type	varint_pair_get_data, %function
varint_pair_get_data:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	adds	r0, r0, #4
	bx	lr
	.size	varint_pair_get_data, .-varint_pair_get_data
	.section	.text.varint_pair_get_size,"ax",%progbits
	.align	1
	.global	varint_pair_get_size
	.syntax unified
	.thumb
	.thumb_func
	.type	varint_pair_get_size, %function
varint_pair_get_size:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	ldr	r0, [r0]
	bx	lr
	.size	varint_pair_get_size, .-varint_pair_get_size
	.section	.text.varint_pair_reset,"ax",%progbits
	.align	1
	.global	varint_pair_reset
	.syntax unified
	.thumb
	.thumb_func
	.type	varint_pair_reset, %function
varint_pair_reset:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	movs	r3, #0
	str	r3, [r0]
	bx	lr
	.size	varint_pair_reset, .-varint_pair_reset
