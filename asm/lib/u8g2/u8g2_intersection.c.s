@ Main firmware build of lib/u8g2/u8g2_intersection.c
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
	.file	"u8g2_intersection.c"
	.text
	.section	.text.u8g2_is_intersection_decision_tree,"ax",%progbits
	.align	1
	.global	u8g2_is_intersection_decision_tree
	.syntax unified
	.thumb
	.thumb_func
	.type	u8g2_is_intersection_decision_tree, %function
u8g2_is_intersection_decision_tree:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	cmp	r2, r1
	bcs	.L2
	cmp	r3, r0
	bhi	.L5
.L4:
	cmp	r2, r3
	ite	ls
	movls	r0, #0
	movhi	r0, #1
	bx	lr
.L2:
	cmp	r3, r0
	bhi	.L4
	movs	r0, #0
	bx	lr
.L5:
	movs	r0, #1
	bx	lr
	.size	u8g2_is_intersection_decision_tree, .-u8g2_is_intersection_decision_tree
	.section	.text.u8g2_IsIntersection,"ax",%progbits
	.align	1
	.global	u8g2_IsIntersection
	.syntax unified
	.thumb
	.thumb_func
	.type	u8g2_IsIntersection, %function
u8g2_IsIntersection:
	@ args = 4, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, lr}
	mov	r4, r0
	mov	r5, r1
	mov	r6, r3
	ldrh	r1, [r0, #78]
	ldrh	r3, [sp, #16]
	ldrh	r0, [r0, #76]
	bl	u8g2_is_intersection_decision_tree
	cbz	r0, .L7
	ldrh	r1, [r4, #74]
	ldrh	r0, [r4, #72]
	mov	r3, r6
	mov	r2, r5
	pop	{r4, r5, r6, lr}
	b	u8g2_is_intersection_decision_tree
.L7:
	pop	{r4, r5, r6, pc}
	.size	u8g2_IsIntersection, .-u8g2_IsIntersection
