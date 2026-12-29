@ Main firmware build of lib/stm32wb_copro/wpan/utilities/stm_list.c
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
	.file	"stm_list.c"
	.text
	.section	.text.LST_init_head,"ax",%progbits
	.align	1
	.global	LST_init_head
	.syntax unified
	.thumb
	.thumb_func
	.type	LST_init_head, %function
LST_init_head:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	str	r0, [r0]	@ unaligned
	str	r0, [r0, #4]	@ unaligned
	bx	lr
	.size	LST_init_head, .-LST_init_head
	.section	.text.LST_is_empty,"ax",%progbits
	.align	1
	.global	LST_is_empty
	.syntax unified
	.thumb
	.thumb_func
	.type	LST_is_empty, %function
LST_is_empty:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	.syntax unified
	MRS r3, primask
	cpsid i
	.thumb
	.syntax unified
	ldr	r2, [r0]	@ unaligned
	subs	r2, r0, r2
	rsbs	r0, r2, #0
	adcs	r0, r0, r2
	.syntax unified
	MSR primask, r3
	.thumb
	.syntax unified
	bx	lr
	.size	LST_is_empty, .-LST_is_empty
	.section	.text.LST_insert_head,"ax",%progbits
	.align	1
	.global	LST_insert_head
	.syntax unified
	.thumb
	.thumb_func
	.type	LST_insert_head, %function
LST_insert_head:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	.syntax unified
	MRS r3, primask
	cpsid i
	.thumb
	.syntax unified
	ldr	r2, [r0]	@ unaligned
	str	r2, [r1]	@ unaligned
	str	r0, [r1, #4]	@ unaligned
	str	r1, [r0]	@ unaligned
	ldr	r2, [r1]	@ unaligned
	str	r1, [r2, #4]	@ unaligned
	.syntax unified
	MSR primask, r3
	.thumb
	.syntax unified
	bx	lr
	.size	LST_insert_head, .-LST_insert_head
	.section	.text.LST_insert_tail,"ax",%progbits
	.align	1
	.global	LST_insert_tail
	.syntax unified
	.thumb
	.thumb_func
	.type	LST_insert_tail, %function
LST_insert_tail:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	.syntax unified
	MRS r3, primask
	cpsid i
	.thumb
	.syntax unified
	str	r0, [r1]	@ unaligned
	ldr	r2, [r0, #4]	@ unaligned
	str	r2, [r1, #4]	@ unaligned
	str	r1, [r0, #4]	@ unaligned
	ldr	r2, [r1, #4]	@ unaligned
	str	r1, [r2]	@ unaligned
	.syntax unified
	MSR primask, r3
	.thumb
	.syntax unified
	bx	lr
	.size	LST_insert_tail, .-LST_insert_tail
	.section	.text.LST_remove_node,"ax",%progbits
	.align	1
	.global	LST_remove_node
	.syntax unified
	.thumb
	.thumb_func
	.type	LST_remove_node, %function
LST_remove_node:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	.syntax unified
	MRS r2, primask
	cpsid i
	.thumb
	.syntax unified
	ldr	r3, [r0, #4]	@ unaligned
	ldr	r1, [r0]	@ unaligned
	str	r1, [r3]	@ unaligned
	ldr	r1, [r0]	@ unaligned
	str	r3, [r1, #4]	@ unaligned
	.syntax unified
	MSR primask, r2
	.thumb
	.syntax unified
	bx	lr
	.size	LST_remove_node, .-LST_remove_node
	.section	.text.LST_remove_head,"ax",%progbits
	.align	1
	.global	LST_remove_head
	.syntax unified
	.thumb
	.thumb_func
	.type	LST_remove_head, %function
LST_remove_head:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	.syntax unified
	MRS r4, primask
	cpsid i
	.thumb
	.syntax unified
	ldr	r3, [r0]	@ unaligned
	str	r3, [r1]
	ldr	r0, [r0]	@ unaligned
	bl	LST_remove_node
	.syntax unified
	MSR primask, r4
	.thumb
	.syntax unified
	pop	{r4, pc}
	.size	LST_remove_head, .-LST_remove_head
	.section	.text.LST_remove_tail,"ax",%progbits
	.align	1
	.global	LST_remove_tail
	.syntax unified
	.thumb
	.thumb_func
	.type	LST_remove_tail, %function
LST_remove_tail:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	.syntax unified
	MRS r4, primask
	cpsid i
	.thumb
	.syntax unified
	ldr	r3, [r0, #4]	@ unaligned
	str	r3, [r1]
	ldr	r0, [r0, #4]	@ unaligned
	bl	LST_remove_node
	.syntax unified
	MSR primask, r4
	.thumb
	.syntax unified
	pop	{r4, pc}
	.size	LST_remove_tail, .-LST_remove_tail
	.section	.text.LST_insert_node_after,"ax",%progbits
	.align	1
	.global	LST_insert_node_after
	.syntax unified
	.thumb
	.thumb_func
	.type	LST_insert_node_after, %function
LST_insert_node_after:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	.syntax unified
	MRS r3, primask
	cpsid i
	.thumb
	.syntax unified
	ldr	r2, [r1]	@ unaligned
	str	r2, [r0]	@ unaligned
	str	r1, [r0, #4]	@ unaligned
	str	r0, [r1]	@ unaligned
	ldr	r2, [r0]	@ unaligned
	str	r0, [r2, #4]	@ unaligned
	.syntax unified
	MSR primask, r3
	.thumb
	.syntax unified
	bx	lr
	.size	LST_insert_node_after, .-LST_insert_node_after
	.section	.text.LST_insert_node_before,"ax",%progbits
	.align	1
	.global	LST_insert_node_before
	.syntax unified
	.thumb
	.thumb_func
	.type	LST_insert_node_before, %function
LST_insert_node_before:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	.syntax unified
	MRS r3, primask
	cpsid i
	.thumb
	.syntax unified
	str	r1, [r0]	@ unaligned
	ldr	r2, [r1, #4]	@ unaligned
	str	r2, [r0, #4]	@ unaligned
	str	r0, [r1, #4]	@ unaligned
	ldr	r2, [r0, #4]	@ unaligned
	str	r0, [r2]	@ unaligned
	.syntax unified
	MSR primask, r3
	.thumb
	.syntax unified
	bx	lr
	.size	LST_insert_node_before, .-LST_insert_node_before
	.section	.text.LST_get_size,"ax",%progbits
	.align	1
	.global	LST_get_size
	.syntax unified
	.thumb
	.thumb_func
	.type	LST_get_size, %function
LST_get_size:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	mov	r3, r0
	.syntax unified
	MRS r1, primask
	cpsid i
	.thumb
	.syntax unified
	ldr	r2, [r0]	@ unaligned
	movs	r0, #0
.L11:
	cmp	r2, r3
	bne	.L12
	.syntax unified
	MSR primask, r1
	.thumb
	.syntax unified
	bx	lr
.L12:
	ldr	r2, [r2]	@ unaligned
	adds	r0, r0, #1
	b	.L11
	.size	LST_get_size, .-LST_get_size
	.section	.text.LST_get_next_node,"ax",%progbits
	.align	1
	.global	LST_get_next_node
	.syntax unified
	.thumb
	.thumb_func
	.type	LST_get_next_node, %function
LST_get_next_node:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	.syntax unified
	MRS r3, primask
	cpsid i
	.thumb
	.syntax unified
	ldr	r2, [r0]	@ unaligned
	str	r2, [r1]
	.syntax unified
	MSR primask, r3
	.thumb
	.syntax unified
	bx	lr
	.size	LST_get_next_node, .-LST_get_next_node
	.section	.text.LST_get_prev_node,"ax",%progbits
	.align	1
	.global	LST_get_prev_node
	.syntax unified
	.thumb
	.thumb_func
	.type	LST_get_prev_node, %function
LST_get_prev_node:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	.syntax unified
	MRS r3, primask
	cpsid i
	.thumb
	.syntax unified
	ldr	r2, [r0, #4]	@ unaligned
	str	r2, [r1]
	.syntax unified
	MSR primask, r3
	.thumb
	.syntax unified
	bx	lr
	.size	LST_get_prev_node, .-LST_get_prev_node
