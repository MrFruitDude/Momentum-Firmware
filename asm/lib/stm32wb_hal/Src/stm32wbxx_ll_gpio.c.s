@ Main firmware build of lib/stm32wb_hal/Src/stm32wbxx_ll_gpio.c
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
	.file	"stm32wbxx_ll_gpio.c"
	.text
	.section	.text.LL_GPIO_DeInit,"ax",%progbits
	.align	1
	.global	LL_GPIO_DeInit
	.syntax unified
	.thumb
	.thumb_func
	.type	LL_GPIO_DeInit, %function
LL_GPIO_DeInit:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	cmp	r0, #1207959552
	bne	.L2
	mov	r3, #1476395008
	ldr	r2, [r3, #44]
	orr	r2, r2, #1
	str	r2, [r3, #44]
	ldr	r2, [r3, #44]
	bic	r2, r2, #1
.L10:
	str	r2, [r3, #44]
	movs	r0, #0
	bx	lr
.L2:
	ldr	r3, .L11
	cmp	r0, r3
	bne	.L4
	mov	r3, #1476395008
	ldr	r2, [r3, #44]
	orr	r2, r2, #2
	str	r2, [r3, #44]
	ldr	r2, [r3, #44]
	bic	r2, r2, #2
	b	.L10
.L4:
	ldr	r3, .L11+4
	cmp	r0, r3
	bne	.L6
	mov	r3, #1476395008
	ldr	r2, [r3, #44]
	orr	r2, r2, #4
	str	r2, [r3, #44]
	ldr	r2, [r3, #44]
	bic	r2, r2, #4
	b	.L10
.L6:
	ldr	r3, .L11+8
	cmp	r0, r3
	bne	.L7
	mov	r3, #1476395008
	ldr	r2, [r3, #44]
	orr	r2, r2, #8
	str	r2, [r3, #44]
	ldr	r2, [r3, #44]
	bic	r2, r2, #8
	b	.L10
.L7:
	ldr	r3, .L11+12
	cmp	r0, r3
	bne	.L8
	mov	r3, #1476395008
	ldr	r2, [r3, #44]
	orr	r2, r2, #16
	str	r2, [r3, #44]
	ldr	r2, [r3, #44]
	bic	r2, r2, #16
	b	.L10
.L8:
	ldr	r3, .L11+16
	cmp	r0, r3
	bne	.L9
	mov	r3, #1476395008
	ldr	r2, [r3, #44]
	orr	r2, r2, #128
	str	r2, [r3, #44]
	ldr	r2, [r3, #44]
	bic	r2, r2, #128
	b	.L10
.L9:
	movs	r0, #1
	bx	lr
.L12:
	.align	2
.L11:
	.word	1207960576
	.word	1207961600
	.word	1207962624
	.word	1207963648
	.word	1207966720
	.size	LL_GPIO_DeInit, .-LL_GPIO_DeInit
	.section	.text.LL_GPIO_Init,"ax",%progbits
	.align	1
	.global	LL_GPIO_Init
	.syntax unified
	.thumb
	.thumb_func
	.type	LL_GPIO_Init, %function
LL_GPIO_Init:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, r8, r9, r10, fp, lr}
	mov	r2, r0
	ldr	r5, [r1]
	.syntax unified
	rbit r4, r5
	.thumb
	.syntax unified
	mov	ip, #1
	clz	r4, r4
	movs	r7, #3
	mov	lr, #15
.L15:
	lsrs	r0, r5, r4
	bne	.L30
	pop	{r4, r5, r6, r7, r8, r9, r10, fp, pc}
.L30:
	lsl	r3, ip, r4
	ands	r3, r3, r5
	beq	.L16
	ldr	r0, [r1, #4]
	subs	r6, r0, #1
	cmp	r6, #1
	bhi	.L17
	.syntax unified
	rbit r8, r3
	rbit r9, r3
	.thumb
	.syntax unified
	clz	r8, r8
	ldr	r6, [r2, #8]
	lsl	r8, r8, #1
	lsl	r8, r7, r8
	bic	r8, r6, r8
	clz	r9, r9
	ldr	r6, [r1, #8]
	lsl	r9, r9, #1
	lsl	r6, r6, r9
	orr	r6, r6, r8
	str	r6, [r2, #8]
	ldr	r6, [r2, #4]
	bic	r8, r6, r3
	ldr	r6, [r1, #12]
	muls	r6, r3, r6
	orr	r6, r8, r6
	str	r6, [r2, #4]
.L17:
	.syntax unified
	rbit r8, r3
	.thumb
	.syntax unified
	clz	r8, r8
	ldr	r6, [r2, #12]
	.syntax unified
	rbit r9, r3
	.thumb
	.syntax unified
	lsl	r8, r8, #1
	lsl	r8, r7, r8
	bic	r8, r6, r8
	clz	r9, r9
	ldr	r6, [r1, #16]
	lsl	r9, r9, #1
	lsl	r6, r6, r9
	orr	r6, r6, r8
	cmp	r0, #2
	str	r6, [r2, #12]
	bne	.L22
	.syntax unified
	rbit r6, r3
	.thumb
	.syntax unified
	ldr	r9, [r1, #20]
	cbz	r6, .L23
	clz	r10, r6
	cmp	r10, #7
	bgt	.L23
	ldr	r8, [r2, #32]
	lsl	r10, r10, #2
	mov	fp, #15
	clz	r6, r6
	lsl	r10, fp, r10
	lsls	r6, r6, #2
	bic	r8, r8, r10
	lsl	r6, r9, r6
	orr	r6, r6, r8
	str	r6, [r2, #32]
.L22:
	.syntax unified
	rbit r6, r3
	.thumb
	.syntax unified
	clz	r6, r6
	ldr	r8, [r2]
	.syntax unified
	rbit r3, r3
	.thumb
	.syntax unified
	lsls	r6, r6, #1
	clz	r3, r3
	lsl	r6, r7, r6
	lsls	r3, r3, #1
	bic	r6, r8, r6
	lsls	r0, r0, r3
	orrs	r0, r0, r6
	str	r0, [r2]
.L16:
	adds	r4, r4, #1
	b	.L15
.L23:
	lsrs	r6, r3, #8
	.syntax unified
	rbit r10, r6
	.thumb
	.syntax unified
	clz	r10, r10
	ldr	r8, [r2, #36]
	.syntax unified
	rbit r6, r6
	.thumb
	.syntax unified
	lsl	r10, r10, #2
	clz	r6, r6
	lsls	r6, r6, #2
	lsl	r10, lr, r10
	bic	r8, r8, r10
	lsl	r9, r9, r6
	orr	r6, r9, r8
	str	r6, [r2, #36]
	b	.L22
	.size	LL_GPIO_Init, .-LL_GPIO_Init
	.section	.text.LL_GPIO_StructInit,"ax",%progbits
	.align	1
	.global	LL_GPIO_StructInit
	.syntax unified
	.thumb
	.thumb_func
	.type	LL_GPIO_StructInit, %function
LL_GPIO_StructInit:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	movs	r3, #3
	movw	r2, #65535
	strd	r2, r3, [r0]
	movs	r3, #0
	strd	r3, r3, [r0, #8]
	strd	r3, r3, [r0, #16]
	bx	lr
	.size	LL_GPIO_StructInit, .-LL_GPIO_StructInit
