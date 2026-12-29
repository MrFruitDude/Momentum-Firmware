@ Main firmware build of lib/FreeRTOS-Kernel/list.c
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
	.file	"list.c"
	.text
	.section	.text.vListInitialise,"ax",%progbits
	.align	1
	.global	vListInitialise
	.syntax unified
	.thumb
	.thumb_func
	.type	vListInitialise, %function
vListInitialise:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	add	r3, r0, #8
	mov	r2, #-1
	strd	r2, r3, [r0, #8]
	str	r3, [r0, #4]
	str	r3, [r0, #16]
	movs	r3, #0
	str	r3, [r0]
	bx	lr
	.size	vListInitialise, .-vListInitialise
	.section	.text.vListInitialiseItem,"ax",%progbits
	.align	1
	.global	vListInitialiseItem
	.syntax unified
	.thumb
	.thumb_func
	.type	vListInitialiseItem, %function
vListInitialiseItem:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	movs	r3, #0
	str	r3, [r0, #16]
	bx	lr
	.size	vListInitialiseItem, .-vListInitialiseItem
	.section	.text.vListInsertEnd,"ax",%progbits
	.align	1
	.global	vListInsertEnd
	.syntax unified
	.thumb
	.thumb_func
	.type	vListInsertEnd, %function
vListInsertEnd:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	ldr	r3, [r0, #4]
	str	r3, [r1, #4]
	ldr	r2, [r3, #8]
	str	r2, [r1, #8]
	str	r1, [r2, #4]
	str	r1, [r3, #8]
	ldr	r3, [r0]
	str	r0, [r1, #16]
	adds	r3, r3, #1
	str	r3, [r0]
	bx	lr
	.size	vListInsertEnd, .-vListInsertEnd
	.section	.text.vListInsert,"ax",%progbits
	.align	1
	.global	vListInsert
	.syntax unified
	.thumb
	.thumb_func
	.type	vListInsert, %function
vListInsert:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, lr}
	ldr	r4, [r1]
	adds	r3, r4, #1
	bne	.L5
	ldr	r3, [r0, #16]
.L6:
	ldr	r2, [r3, #4]
	str	r2, [r1, #4]
	str	r1, [r2, #8]
	str	r3, [r1, #8]
	str	r1, [r3, #4]
	ldr	r3, [r0]
	str	r0, [r1, #16]
	adds	r3, r3, #1
	str	r3, [r0]
	pop	{r4, r5, pc}
.L5:
	add	r2, r0, #8
.L7:
	mov	r3, r2
	ldr	r2, [r2, #4]
	ldr	r5, [r2]
	cmp	r5, r4
	bls	.L7
	b	.L6
	.size	vListInsert, .-vListInsert
	.section	.text.uxListRemove,"ax",%progbits
	.align	1
	.global	uxListRemove
	.syntax unified
	.thumb
	.thumb_func
	.type	uxListRemove, %function
uxListRemove:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	ldrd	r1, r2, [r0, #4]
	ldr	r3, [r0, #16]
	str	r2, [r1, #8]
	str	r1, [r2, #4]
	ldr	r1, [r3, #4]
	cmp	r1, r0
	it	eq
	streq	r2, [r3, #4]
	movs	r2, #0
	str	r2, [r0, #16]
	ldr	r2, [r3]
	subs	r2, r2, #1
	str	r2, [r3]
	ldr	r0, [r3]
	bx	lr
	.size	uxListRemove, .-uxListRemove
