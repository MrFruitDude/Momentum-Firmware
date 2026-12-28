@ Main firmware build of lib/stm32wb_hal/Src/stm32wbxx_ll_lpuart.c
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
	.file	"stm32wbxx_ll_lpuart.c"
	.text
	.section	.text.LL_LPUART_DeInit,"ax",%progbits
	.align	1
	.global	LL_LPUART_DeInit
	.syntax unified
	.thumb
	.thumb_func
	.type	LL_LPUART_DeInit, %function
LL_LPUART_DeInit:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	ldr	r3, .L4
	cmp	r0, r3
	bne	.L3
	mov	r3, #1476395008
	movs	r0, #0
	ldr	r2, [r3, #60]
	orr	r2, r2, #1
	str	r2, [r3, #60]
	ldr	r2, [r3, #60]
	bic	r2, r2, #1
	str	r2, [r3, #60]
	bx	lr
.L3:
	movs	r0, #1
	bx	lr
.L5:
	.align	2
.L4:
	.word	1073774592
	.size	LL_LPUART_DeInit, .-LL_LPUART_DeInit
	.global	__aeabi_uldivmod
	.global	__aeabi_ldivmod
	.section	.text.LL_LPUART_Init,"ax",%progbits
	.align	1
	.global	LL_LPUART_Init
	.syntax unified
	.thumb
	.thumb_func
	.type	LL_LPUART_Init, %function
LL_LPUART_Init:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, r6, r7, lr}
	ldr	r5, [r0]
	ands	r5, r5, #1
	mov	r4, r0
	mov	r7, r1
	bne	.L9
	ldr	r2, [r7, #16]
	ldr	r3, [r7, #8]
	ldr	r1, [r0]
	orrs	r3, r3, r2
	ldr	r2, [r7, #20]
	orrs	r3, r3, r2
	ldr	r2, .L12
	ands	r2, r2, r1
	orrs	r3, r3, r2
	str	r3, [r0]
	ldr	r3, [r0, #4]
	ldr	r2, [r7, #12]
	bic	r3, r3, #12288
	orrs	r3, r3, r2
	str	r3, [r0, #4]
	ldr	r3, [r0, #8]
	ldr	r2, [r7, #24]
	bic	r3, r3, #768
	orrs	r3, r3, r2
	str	r3, [r0, #8]
	mov	r0, #3072
	bl	LL_RCC_GetLPUARTClockFreq
	ldr	r6, [r7]
	cbz	r0, .L11
	ldr	r7, [r7, #4]
	cbz	r7, .L11
	uxth	r3, r6
	ldr	r2, .L12+4
	mov	r1, r5
	ldrh	r2, [r2, r3, lsl #1]
	mov	r3, r5
	bl	__aeabi_uldivmod
	lsls	r1, r1, #8
	orr	r1, r1, r0, lsr #24
	lsrs	r3, r7, #1
	lsls	r0, r0, #8
	adds	r0, r0, r3
	mov	r2, r7
	mov	r3, r5
	adc	r1, r1, #0
	bl	__aeabi_uldivmod
	ubfx	r0, r0, #0, #20
	str	r0, [r4, #12]
	ldr	r3, [r4, #12]
	ldr	r3, [r4, #12]
	mov	r0, r5
.L8:
	ldr	r3, [r4, #44]
	uxth	r6, r6
	bic	r3, r3, #15
	orrs	r6, r6, r3
	str	r6, [r4, #44]
.L7:
	pop	{r3, r4, r5, r6, r7, pc}
.L11:
	movs	r0, #1
	b	.L8
.L9:
	movs	r0, #1
	b	.L7
.L13:
	.align	2
.L12:
	.word	-268441101
	.word	LPUART_PRESCALER_TAB
	.size	LL_LPUART_Init, .-LL_LPUART_Init
	.section	.text.LL_LPUART_StructInit,"ax",%progbits
	.align	1
	.global	LL_LPUART_StructInit
	.syntax unified
	.thumb
	.thumb_func
	.type	LL_LPUART_StructInit, %function
LL_LPUART_StructInit:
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
	bx	lr
	.size	LL_LPUART_StructInit, .-LL_LPUART_StructInit
	.section	.rodata.LPUART_PRESCALER_TAB,"a"
	.align	1
	.type	LPUART_PRESCALER_TAB, %object
	.size	LPUART_PRESCALER_TAB, 24
LPUART_PRESCALER_TAB:
	.short	1
	.short	2
	.short	4
	.short	6
	.short	8
	.short	10
	.short	12
	.short	16
	.short	32
	.short	64
	.short	128
	.short	256
