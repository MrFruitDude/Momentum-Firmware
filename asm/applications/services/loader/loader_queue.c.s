@ Main firmware build of applications/services/loader/loader_queue.c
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
	.file	"loader_queue.c"
	.text
	.section	.text.loader_queue_item_clear,"ax",%progbits
	.align	1
	.global	loader_queue_item_clear
	.syntax unified
	.thumb
	.thumb_func
	.type	loader_queue_item_clear, %function
loader_queue_item_clear:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	mov	r4, r0
	ldr	r0, [r0, #4]
	bl	free
	ldr	r0, [r4]
	pop	{r4, lr}
	b	free
	.size	loader_queue_item_clear, .-loader_queue_item_clear
	.section	.text.loader_queue_pop,"ax",%progbits
	.align	1
	.global	loader_queue_pop
	.syntax unified
	.thumb
	.thumb_func
	.type	loader_queue_pop, %function
loader_queue_pop:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, lr}
	ldr	r3, [r0, #48]
	mov	r4, r0
	mov	r5, r1
	cbz	r3, .L4
	ldm	r0, {r0, r1, r2}
	subs	r3, r3, #1
	stm	r5, {r0, r1, r2}
	movs	r2, #12
	str	r3, [r4, #48]
	muls	r2, r3, r2
	add	r1, r4, #12
	mov	r0, r4
	bl	memmove
	movs	r0, #1
.L3:
	pop	{r3, r4, r5, pc}
.L4:
	mov	r0, r3
	b	.L3
	.size	loader_queue_pop, .-loader_queue_pop
	.section	.text.loader_queue_push,"ax",%progbits
	.align	1
	.global	loader_queue_push
	.syntax unified
	.thumb
	.thumb_func
	.type	loader_queue_push, %function
loader_queue_push:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, lr}
	ldr	r4, [r0, #48]
	cmp	r4, #4
	it	ne
	movne	r5, #12
	mov	r3, r0
	itttt	ne
	mlane	r5, r5, r4, r0
	ldmne	r1, {r0, r1, r2}
	addne	r4, r4, #1
	stmne	r5, {r0, r1, r2}
	itee	eq
	moveq	r0, #0
	strne	r4, [r3, #48]
	movne	r0, #1
	pop	{r4, r5, pc}
	.size	loader_queue_push, .-loader_queue_push
	.section	.text.loader_queue_clear,"ax",%progbits
	.align	1
	.global	loader_queue_clear
	.syntax unified
	.thumb
	.thumb_func
	.type	loader_queue_clear, %function
loader_queue_clear:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, lr}
	mov	r4, r0
	movs	r5, #0
	movs	r6, #12
.L9:
	ldr	r3, [r4, #48]
	cmp	r3, r5
	bhi	.L10
	movs	r3, #0
	str	r3, [r4, #48]
	pop	{r4, r5, r6, pc}
.L10:
	mla	r0, r6, r5, r4
	bl	loader_queue_item_clear
	adds	r5, r5, #1
	b	.L9
	.size	loader_queue_clear, .-loader_queue_clear
