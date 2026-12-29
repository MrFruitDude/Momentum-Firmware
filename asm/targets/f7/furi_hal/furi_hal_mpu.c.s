@ Main firmware build of targets/f7/furi_hal/furi_hal_mpu.c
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
	.file	"furi_hal_mpu.c"
	.text
	.section	.text.furi_hal_mpu_enable,"ax",%progbits
	.align	1
	.global	furi_hal_mpu_enable
	.syntax unified
	.thumb
	.thumb_func
	.type	furi_hal_mpu_enable, %function
furi_hal_mpu_enable:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	ldr	r3, .L2
	movs	r2, #5
	str	r2, [r3, #148]
	.syntax unified
	dsb 0xF
	isb 0xF
	.thumb
	.syntax unified
	bx	lr
.L3:
	.align	2
.L2:
	.word	-536810240
	.size	furi_hal_mpu_enable, .-furi_hal_mpu_enable
	.section	.text.furi_hal_mpu_disable,"ax",%progbits
	.align	1
	.global	furi_hal_mpu_disable
	.syntax unified
	.thumb
	.thumb_func
	.type	furi_hal_mpu_disable, %function
furi_hal_mpu_disable:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	.syntax unified
	dmb 0xF
	.thumb
	.syntax unified
	ldr	r3, .L5
	movs	r2, #0
	str	r2, [r3, #148]
	bx	lr
.L6:
	.align	2
.L5:
	.word	-536810240
	.size	furi_hal_mpu_disable, .-furi_hal_mpu_disable
	.section	.text.furi_hal_mpu_protect_no_access,"ax",%progbits
	.align	1
	.global	furi_hal_mpu_protect_no_access
	.syntax unified
	.thumb
	.thumb_func
	.type	furi_hal_mpu_protect_no_access, %function
furi_hal_mpu_protect_no_access:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	push	{r4}
	.syntax unified
	dmb 0xF
	.thumb
	.syntax unified
	ldr	r3, .L8
	movs	r4, #0
	bic	r1, r1, #31
	str	r4, [r3, #148]
	str	r0, [r3, #152]
	str	r1, [r3, #156]
	ldr	r1, .L8+4
	ldr	r4, [sp], #4
	orr	r2, r1, r2, lsl #1
	str	r2, [r3, #160]
	b	furi_hal_mpu_enable
.L9:
	.align	2
.L8:
	.word	-536810240
	.word	983041
	.size	furi_hal_mpu_protect_no_access, .-furi_hal_mpu_protect_no_access
	.section	.text.furi_hal_mpu_init,"ax",%progbits
	.align	1
	.global	furi_hal_mpu_init
	.syntax unified
	.thumb
	.thumb_func
	.type	furi_hal_mpu_init, %function
furi_hal_mpu_init:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, lr}
	movs	r1, #0
	bl	furi_hal_mpu_enable
	mov	r0, r1
	movs	r2, #19
	bl	furi_hal_mpu_protect_no_access
	ldr	r3, .L11
	ldr	r1, .L11+4
	movs	r2, #4
	subs	r1, r1, r3
	movs	r0, #1
	pop	{r3, lr}
	b	furi_hal_mpu_protect_no_access
.L12:
	.align	2
.L11:
	.word	_stack_size
	.word	_stack_end
	.size	furi_hal_mpu_init, .-furi_hal_mpu_init
	.section	.text.furi_hal_mpu_protect_read_only,"ax",%progbits
	.align	1
	.global	furi_hal_mpu_protect_read_only
	.syntax unified
	.thumb
	.thumb_func
	.type	furi_hal_mpu_protect_read_only, %function
furi_hal_mpu_protect_read_only:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	push	{r4}
	.syntax unified
	dmb 0xF
	.thumb
	.syntax unified
	ldr	r3, .L14
	movs	r4, #0
	bic	r1, r1, #31
	str	r4, [r3, #148]
	str	r0, [r3, #152]
	str	r1, [r3, #156]
	ldr	r1, .L14+4
	ldr	r4, [sp], #4
	orr	r2, r1, r2, lsl #1
	str	r2, [r3, #160]
	b	furi_hal_mpu_enable
.L15:
	.align	2
.L14:
	.word	-536810240
	.word	101646337
	.size	furi_hal_mpu_protect_read_only, .-furi_hal_mpu_protect_read_only
	.section	.text.furi_hal_mpu_protect_disable,"ax",%progbits
	.align	1
	.global	furi_hal_mpu_protect_disable
	.syntax unified
	.thumb
	.thumb_func
	.type	furi_hal_mpu_protect_disable, %function
furi_hal_mpu_protect_disable:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	.syntax unified
	dmb 0xF
	.thumb
	.syntax unified
	ldr	r3, .L17
	movs	r2, #0
	str	r2, [r3, #148]
	str	r0, [r3, #152]
	ldr	r2, [r3, #160]
	bic	r2, r2, #1
	str	r2, [r3, #160]
	b	furi_hal_mpu_enable
.L18:
	.align	2
.L17:
	.word	-536810240
	.size	furi_hal_mpu_protect_disable, .-furi_hal_mpu_protect_disable
	.section	.text.furi_hal_mpu_set_stack_protection,"ax",%progbits
	.align	1
	.global	furi_hal_mpu_set_stack_protection
	.syntax unified
	.thumb
	.thumb_func
	.type	furi_hal_mpu_set_stack_protection, %function
furi_hal_mpu_set_stack_protection:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	bic	r1, r0, #63
	cmp	r0, r1
	it	hi
	addhi	r1, r1, #64
	movs	r2, #4
	movs	r0, #2
	b	furi_hal_mpu_protect_read_only
	.size	furi_hal_mpu_set_stack_protection, .-furi_hal_mpu_set_stack_protection
