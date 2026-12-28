@ Main firmware build of lib/stm32wb_hal/Src/stm32wbxx_ll_spi.c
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
	.file	"stm32wbxx_ll_spi.c"
	.text
	.section	.text.LL_SPI_DeInit,"ax",%progbits
	.align	1
	.global	LL_SPI_DeInit
	.syntax unified
	.thumb
	.thumb_func
	.type	LL_SPI_DeInit, %function
LL_SPI_DeInit:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	ldr	r3, .L6
	cmp	r0, r3
	bne	.L2
	mov	r3, #1476395008
	ldr	r2, [r3, #64]
	orr	r2, r2, #4096
	str	r2, [r3, #64]
	ldr	r2, [r3, #64]
	bic	r2, r2, #4096
	str	r2, [r3, #64]
.L3:
	movs	r0, #0
	bx	lr
.L2:
	ldr	r3, .L6+4
	cmp	r0, r3
	bne	.L5
	mov	r3, #1476395008
	ldr	r2, [r3, #56]
	orr	r2, r2, #16384
	str	r2, [r3, #56]
	ldr	r2, [r3, #56]
	bic	r2, r2, #16384
	str	r2, [r3, #56]
	b	.L3
.L5:
	movs	r0, #1
	bx	lr
.L7:
	.align	2
.L6:
	.word	1073819648
	.word	1073756160
	.size	LL_SPI_DeInit, .-LL_SPI_DeInit
	.section	.text.LL_SPI_Init,"ax",%progbits
	.align	1
	.global	LL_SPI_Init
	.syntax unified
	.thumb
	.thumb_func
	.type	LL_SPI_Init, %function
LL_SPI_Init:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	ldr	r3, [r0]
	lsls	r3, r3, #25
	push	{r4, r5, r6, lr}
	bmi	.L13
	ldrd	r3, r6, [r1]
	orrs	r3, r3, r6
	ldr	r6, [r1, #12]
	ldr	r2, [r1, #20]
	ldr	r5, [r0]
	ldr	r4, [r1, #32]
	orrs	r3, r3, r6
	ldr	r6, [r1, #16]
	orrs	r3, r3, r6
	ldr	r6, [r1, #24]
	orrs	r3, r3, r2
	orrs	r3, r3, r6
	ldr	r6, [r1, #28]
	bic	r5, r5, #65280
	orrs	r3, r3, r6
	bic	r5, r5, #191
	orrs	r3, r3, r4
	orrs	r3, r3, r5
	str	r3, [r0]
	ldr	r3, [r0, #4]
	ldr	r5, [r1, #8]
	bic	r3, r3, #3840
	bic	r3, r3, #4
	orr	r2, r5, r2, lsr #16
	orrs	r2, r2, r3
	cmp	r5, #2048
	str	r2, [r0, #4]
	ittt	cc
	ldrcc	r3, [r0, #4]
	orrcc	r3, r3, #4096
	strcc	r3, [r0, #4]
	cmp	r4, #8192
	beq	.L11
.L12:
	movs	r0, #0
.L9:
	pop	{r4, r5, r6, pc}
.L11:
	ldrh	r3, [r1, #36]
	str	r3, [r0, #16]
	b	.L12
.L13:
	movs	r0, #1
	b	.L9
	.size	LL_SPI_Init, .-LL_SPI_Init
	.section	.text.LL_SPI_StructInit,"ax",%progbits
	.align	1
	.global	LL_SPI_StructInit
	.syntax unified
	.thumb
	.thumb_func
	.type	LL_SPI_StructInit, %function
LL_SPI_StructInit:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	movs	r3, #0
	mov	r2, #1792
	strd	r3, r3, [r0]
	strd	r2, r3, [r0, #8]
	strd	r3, r3, [r0, #16]
	strd	r3, r3, [r0, #24]
	str	r3, [r0, #32]
	movs	r3, #7
	str	r3, [r0, #36]
	bx	lr
	.size	LL_SPI_StructInit, .-LL_SPI_StructInit
