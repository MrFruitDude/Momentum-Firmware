@ Main firmware build of lib/stm32wb_hal/Src/stm32wbxx_ll_usart.c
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
	.file	"stm32wbxx_ll_usart.c"
	.text
	.section	.text.LL_USART_DeInit,"ax",%progbits
	.align	1
	.global	LL_USART_DeInit
	.syntax unified
	.thumb
	.thumb_func
	.type	LL_USART_DeInit, %function
LL_USART_DeInit:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	ldr	r3, .L4
	cmp	r0, r3
	bne	.L3
	mov	r3, #1476395008
	movs	r0, #0
	ldr	r2, [r3, #64]
	orr	r2, r2, #16384
	str	r2, [r3, #64]
	ldr	r2, [r3, #64]
	bic	r2, r2, #16384
	str	r2, [r3, #64]
	bx	lr
.L3:
	movs	r0, #1
	bx	lr
.L5:
	.align	2
.L4:
	.word	1073821696
	.size	LL_USART_DeInit, .-LL_USART_DeInit
	.section	.text.LL_USART_Init,"ax",%progbits
	.align	1
	.global	LL_USART_Init
	.syntax unified
	.thumb
	.thumb_func
	.type	LL_USART_Init, %function
LL_USART_Init:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, lr}
	ldr	r3, [r0]
	lsls	r3, r3, #31
	mov	r4, r0
	mov	r5, r1
	bmi	.L13
	ldr	r2, [r5, #16]
	ldr	r3, [r5, #8]
	ldr	r1, [r0]
	orrs	r3, r3, r2
	ldr	r2, [r5, #20]
	orrs	r3, r3, r2
	ldr	r2, [r5, #28]
	orrs	r3, r3, r2
	ldr	r2, .L21
	ands	r2, r2, r1
	orrs	r3, r3, r2
	str	r3, [r0]
	ldr	r3, [r0, #4]
	ldr	r2, [r5, #12]
	bic	r3, r3, #12288
	orrs	r3, r3, r2
	str	r3, [r0, #4]
	ldr	r3, [r0, #8]
	ldr	r2, [r5, #24]
	bic	r3, r3, #768
	orrs	r3, r3, r2
	str	r3, [r0, #8]
	ldr	r3, .L21+4
	cmp	r0, r3
	beq	.L8
.L10:
	movs	r0, #1
.L9:
	ldr	r2, [r4, #44]
	ldrh	r3, [r5]
	bic	r2, r2, #15
	orrs	r3, r3, r2
	str	r3, [r4, #44]
.L7:
	pop	{r3, r4, r5, pc}
.L8:
	movs	r0, #3
	bl	LL_RCC_GetUSARTClockFreq
	cmp	r0, #0
	beq	.L10
	ldrd	r3, r2, [r5]
	cmp	r2, #0
	beq	.L10
	cmp	r3, #11
	bhi	.L11
	ldr	r1, .L21+8
	ldr	r3, [r1, r3, lsl #2]
	ldr	r1, [r5, #28]
	udiv	r0, r0, r3
	cmp	r1, #32768
	lsr	r3, r2, #1
	bne	.L12
	add	r3, r3, r0, lsl #1
	udiv	r3, r3, r2
	movw	r2, #65520
	ands	r2, r2, r3
	ubfx	r3, r3, #1, #3
	orrs	r3, r3, r2
.L20:
	str	r3, [r4, #12]
.L11:
	ldr	r3, .L21+4
	movs	r0, #0
	ldr	r3, [r3, #12]
	b	.L9
.L12:
	add	r3, r3, r0
	udiv	r3, r3, r2
	uxth	r3, r3
	b	.L20
.L13:
	movs	r0, #1
	b	.L7
.L22:
	.align	2
.L21:
	.word	-268473869
	.word	1073821696
	.word	USART_PRESCALER_TAB
	.size	LL_USART_Init, .-LL_USART_Init
	.section	.text.LL_USART_StructInit,"ax",%progbits
	.align	1
	.global	LL_USART_StructInit
	.syntax unified
	.thumb
	.thumb_func
	.type	LL_USART_StructInit, %function
LL_USART_StructInit:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	movs	r3, #0
	mov	r2, #9600
	strd	r3, r2, [r0]
	movs	r2, #12
	strd	r3, r3, [r0, #8]
	strd	r2, r3, [r0, #20]
	str	r3, [r0, #16]
	str	r3, [r0, #28]
	bx	lr
	.size	LL_USART_StructInit, .-LL_USART_StructInit
	.section	.text.LL_USART_ClockInit,"ax",%progbits
	.align	1
	.global	LL_USART_ClockInit
	.syntax unified
	.thumb
	.thumb_func
	.type	LL_USART_ClockInit, %function
LL_USART_ClockInit:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	mov	r2, r0
	ldr	r0, [r0]
	ands	r0, r0, #1
	push	{r4, r5, lr}
	bne	.L26
	ldrd	r3, r5, [r1]
	orrs	r3, r3, r5
	ldr	r5, [r1, #8]
	ldr	r4, [r2, #4]
	ldr	r1, [r1, #12]
	orrs	r3, r3, r5
	orrs	r3, r3, r1
	bic	r1, r4, #3840
	orrs	r3, r3, r1
	str	r3, [r2, #4]
.L25:
	pop	{r4, r5, pc}
.L26:
	movs	r0, #1
	b	.L25
	.size	LL_USART_ClockInit, .-LL_USART_ClockInit
	.section	.text.LL_USART_ClockStructInit,"ax",%progbits
	.align	1
	.global	LL_USART_ClockStructInit
	.syntax unified
	.thumb
	.thumb_func
	.type	LL_USART_ClockStructInit, %function
LL_USART_ClockStructInit:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	movs	r3, #0
	strd	r3, r3, [r0]
	strd	r3, r3, [r0, #8]
	bx	lr
	.size	LL_USART_ClockStructInit, .-LL_USART_ClockStructInit
	.section	.rodata.USART_PRESCALER_TAB,"a"
	.align	2
	.type	USART_PRESCALER_TAB, %object
	.size	USART_PRESCALER_TAB, 48
USART_PRESCALER_TAB:
	.word	1
	.word	2
	.word	4
	.word	6
	.word	8
	.word	10
	.word	12
	.word	16
	.word	32
	.word	64
	.word	128
	.word	256
