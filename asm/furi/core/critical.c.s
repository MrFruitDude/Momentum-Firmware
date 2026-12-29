@ Main firmware build of furi/core/critical.c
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
	.file	"critical.c"
	.text
	.section	.text.__furi_critical_enter,"ax",%progbits
	.align	1
	.global	__furi_critical_enter
	.syntax unified
	.thumb
	.thumb_func
	.type	__furi_critical_enter, %function
__furi_critical_enter:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, lr}
	mov	r5, r0
	.syntax unified
	MRS r3, ipsr
	.thumb
	.syntax unified
	cbnz	r3, .L2
	.syntax unified
	MRS r4, primask
	.thumb
	.syntax unified
	cbz	r4, .L3
.L2:
	bl	xTaskGetSchedulerState
	subs	r3, r0, #2
	rsbs	r0, r3, #0
	adcs	r0, r0, r3
	.syntax unified
		mrs r4, basepri											
	mov r3, #80												
	msr basepri, r3											
	isb														
	dsb														

	.thumb
	.syntax unified
	movs	r3, #1
.L4:
	strb	r0, [r5, #5]
	str	r4, [r5]
	strb	r3, [r5, #4]
	mov	r0, r5
	pop	{r3, r4, r5, pc}
.L3:
	bl	xTaskGetSchedulerState
	cmp	r0, #2
	bne	.L5
	bl	vPortEnterCritical
	mov	r3, r4
	movs	r0, #1
	b	.L4
.L5:
	.syntax unified
	cpsid i
	.thumb
	.syntax unified
	mov	r3, r4
	mov	r0, r4
	b	.L4
	.size	__furi_critical_enter, .-__furi_critical_enter
	.section	.text.__furi_critical_exit,"ax",%progbits
	.align	1
	.global	__furi_critical_exit
	.syntax unified
	.thumb
	.thumb_func
	.type	__furi_critical_exit, %function
__furi_critical_exit:
	@ args = 0, pretend = 0, frame = 8
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	sub	sp, sp, #8
	add	r3, sp, #8
	stmdb	r3, {r0, r1}
	ldrb	r3, [sp, #4]	@ zero_extendqisi2
	cbz	r3, .L7
	.syntax unified
		msr basepri, r0	
	.thumb
	.syntax unified
.L6:
	add	sp, sp, #8
	@ sp needed
	bx	lr
.L7:
	ldrb	r3, [sp, #5]	@ zero_extendqisi2
	cbz	r3, .L9
	add	sp, sp, #8
	@ sp needed
	b	vPortExitCritical
.L9:
	.syntax unified
	cpsie i
	.thumb
	.syntax unified
	b	.L6
	.size	__furi_critical_exit, .-__furi_critical_exit
