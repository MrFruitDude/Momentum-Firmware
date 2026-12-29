@ Main firmware build of lib/stm32wb_hal/Src/stm32wbxx_ll_i2c.c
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
	.file	"stm32wbxx_ll_i2c.c"
	.text
	.section	.text.LL_I2C_DeInit,"ax",%progbits
	.align	1
	.global	LL_I2C_DeInit
	.syntax unified
	.thumb
	.thumb_func
	.type	LL_I2C_DeInit, %function
LL_I2C_DeInit:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	ldr	r3, .L7
	cmp	r0, r3
	bne	.L2
	mov	r3, #1476395008
	ldr	r2, [r3, #56]
	orr	r2, r2, #2097152
	str	r2, [r3, #56]
	ldr	r2, [r3, #56]
	bic	r2, r2, #2097152
.L6:
	str	r2, [r3, #56]
	movs	r0, #0
	bx	lr
.L2:
	ldr	r3, .L7+4
	cmp	r0, r3
	bne	.L5
	mov	r3, #1476395008
	ldr	r2, [r3, #56]
	orr	r2, r2, #8388608
	str	r2, [r3, #56]
	ldr	r2, [r3, #56]
	bic	r2, r2, #8388608
	b	.L6
.L5:
	movs	r0, #1
	bx	lr
.L8:
	.align	2
.L7:
	.word	1073763328
	.word	1073765376
	.size	LL_I2C_DeInit, .-LL_I2C_DeInit
	.section	.text.LL_I2C_Init,"ax",%progbits
	.align	1
	.global	LL_I2C_Init
	.syntax unified
	.thumb
	.thumb_func
	.type	LL_I2C_Init, %function
LL_I2C_Init:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	ldr	r3, [r0]
	bic	r3, r3, #1
	push	{r4, lr}
	str	r3, [r0]
	ldrd	r3, r4, [r1, #8]
	ldr	r2, [r0]
	orr	r3, r3, r4, lsl #8
	bic	r2, r2, #7936
	orrs	r3, r3, r2
	str	r3, [r0]
	ldr	r3, [r1, #4]
	str	r3, [r0, #16]
	ldr	r3, [r0]
	ldr	r4, [r1, #16]
	orr	r3, r3, #1
	str	r3, [r0]
	ldr	r3, [r0, #8]
	bic	r3, r3, #32768
	str	r3, [r0, #8]
	ldr	r2, [r0, #8]
	ldr	r3, [r1, #24]
	bic	r2, r2, #2040
	orrs	r3, r3, r4
	bic	r2, r2, #7
	orrs	r3, r3, r2
	str	r3, [r0, #8]
	cbz	r4, .L10
	ldr	r3, [r0, #8]
	orr	r3, r3, #32768
	str	r3, [r0, #8]
.L10:
	ldr	r3, [r0]
	ldr	r2, [r1]
	bic	r3, r3, #3145728
	orrs	r3, r3, r2
	str	r3, [r0]
	ldr	r3, [r0, #4]
	ldr	r2, [r1, #20]
	bic	r3, r3, #32768
	orrs	r3, r3, r2
	str	r3, [r0, #4]
	movs	r0, #0
	pop	{r4, pc}
	.size	LL_I2C_Init, .-LL_I2C_Init
	.section	.text.LL_I2C_StructInit,"ax",%progbits
	.align	1
	.global	LL_I2C_StructInit
	.syntax unified
	.thumb
	.thumb_func
	.type	LL_I2C_StructInit, %function
LL_I2C_StructInit:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	movs	r3, #0
	mov	r2, #32768
	strd	r3, r3, [r0]
	strd	r3, r3, [r0, #8]
	strd	r2, r3, [r0, #20]
	str	r3, [r0, #16]
	bx	lr
	.size	LL_I2C_StructInit, .-LL_I2C_StructInit
