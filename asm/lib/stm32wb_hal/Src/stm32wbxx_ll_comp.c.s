@ Main firmware build of lib/stm32wb_hal/Src/stm32wbxx_ll_comp.c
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
	.file	"stm32wbxx_ll_comp.c"
	.text
	.section	.text.LL_COMP_DeInit,"ax",%progbits
	.align	1
	.global	LL_COMP_DeInit
	.syntax unified
	.thumb
	.thumb_func
	.type	LL_COMP_DeInit, %function
LL_COMP_DeInit:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	ldr	r2, [r0]
	mov	r3, r0
	cmp	r2, #0
	itte	ge
	movge	r0, #0
	strge	r0, [r3]
	movlt	r0, #1
	bx	lr
	.size	LL_COMP_DeInit, .-LL_COMP_DeInit
	.section	.text.LL_COMP_Init,"ax",%progbits
	.align	1
	.global	LL_COMP_Init
	.syntax unified
	.thumb
	.thumb_func
	.type	LL_COMP_Init, %function
LL_COMP_Init:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	ldr	r3, [r0]
	cmp	r3, #0
	push	{r4, lr}
	blt	.L6
	ldrd	r3, r2, [r1]
	orrs	r3, r3, r2
	ldr	r2, [r1, #8]
	ldr	r4, [r0]
	orrs	r3, r3, r2
	ldr	r2, [r1, #12]
	orrs	r3, r3, r2
	ldr	r2, [r1, #16]
	orrs	r3, r3, r2
	ldr	r2, [r1, #20]
	orrs	r3, r3, r2
	ldr	r2, .L7
	ands	r2, r2, r4
	orrs	r3, r3, r2
	str	r3, [r0]
	movs	r0, #0
.L5:
	pop	{r4, pc}
.L6:
	movs	r0, #1
	b	.L5
.L8:
	.align	2
.L7:
	.word	-115311101
	.size	LL_COMP_Init, .-LL_COMP_Init
	.section	.text.LL_COMP_StructInit,"ax",%progbits
	.align	1
	.global	LL_COMP_StructInit
	.syntax unified
	.thumb
	.thumb_func
	.type	LL_COMP_StructInit, %function
LL_COMP_StructInit:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	movs	r3, #0
	movs	r2, #12
	strd	r2, r3, [r0]
	ldr	r2, .L10
	strd	r3, r3, [r0, #16]
	strd	r2, r3, [r0, #8]
	bx	lr
.L11:
	.align	2
.L10:
	.word	8388656
	.size	LL_COMP_StructInit, .-LL_COMP_StructInit
