@ Main firmware build of lib/stm32wb_hal/Src/stm32wbxx_ll_adc.c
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
	.file	"stm32wbxx_ll_adc.c"
	.text
	.section	.text.LL_ADC_CommonDeInit,"ax",%progbits
	.align	1
	.global	LL_ADC_CommonDeInit
	.syntax unified
	.thumb
	.thumb_func
	.type	LL_ADC_CommonDeInit, %function
LL_ADC_CommonDeInit:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	mov	r3, #1476395008
	movs	r0, #0
	ldr	r2, [r3, #44]
	orr	r2, r2, #8192
	str	r2, [r3, #44]
	ldr	r2, [r3, #44]
	bic	r2, r2, #8192
	str	r2, [r3, #44]
	bx	lr
	.size	LL_ADC_CommonDeInit, .-LL_ADC_CommonDeInit
	.section	.text.LL_ADC_CommonInit,"ax",%progbits
	.align	1
	.global	LL_ADC_CommonInit
	.syntax unified
	.thumb
	.thumb_func
	.type	LL_ADC_CommonInit, %function
LL_ADC_CommonInit:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	ldr	r3, .L5
	mov	r2, r0
	ldr	r0, [r3, #8]
	ands	r0, r0, #1
	itttt	eq
	ldreq	r3, [r2, #8]
	ldreq	r1, [r1]
	biceq	r3, r3, #4128768
	orreq	r3, r3, r1
	ite	eq
	streq	r3, [r2, #8]
	movne	r0, #1
	bx	lr
.L6:
	.align	2
.L5:
	.word	1342439424
	.size	LL_ADC_CommonInit, .-LL_ADC_CommonInit
	.section	.text.LL_ADC_CommonStructInit,"ax",%progbits
	.align	1
	.global	LL_ADC_CommonStructInit
	.syntax unified
	.thumb
	.thumb_func
	.type	LL_ADC_CommonStructInit, %function
LL_ADC_CommonStructInit:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	mov	r3, #131072
	str	r3, [r0]
	bx	lr
	.size	LL_ADC_CommonStructInit, .-LL_ADC_CommonStructInit
	.section	.text.LL_ADC_DeInit,"ax",%progbits
	.align	1
	.global	LL_ADC_DeInit
	.syntax unified
	.thumb
	.thumb_func
	.type	LL_ADC_DeInit, %function
LL_ADC_DeInit:
	@ args = 0, pretend = 0, frame = 8
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	sub	sp, sp, #8
	movs	r2, #0
	str	r2, [sp, #4]
	mov	r3, r0
	ldr	r0, [r0, #8]
	ands	r0, r0, #1
	beq	.L9
	ldr	r2, [r3, #12]
	bic	r2, r2, #4032
	str	r2, [r3, #12]
	ldr	r2, [r3, #8]
	lsls	r2, r2, #29
	bpl	.L10
	ldr	r2, [r3, #8]
	lsls	r0, r2, #27
	bmi	.L10
	ldr	r2, [r3, #8]
	bic	r2, r2, #-2147483648
	bic	r2, r2, #63
	orr	r2, r2, #16
	str	r2, [r3, #8]
.L10:
	ldr	r2, [r3, #76]
	bic	r2, r2, #252
	str	r2, [r3, #76]
	ldr	r2, [r3, #8]
	lsls	r1, r2, #28
	bpl	.L11
	ldr	r2, [r3, #8]
	lsls	r2, r2, #26
	bmi	.L11
	ldr	r2, [r3, #8]
	bic	r2, r2, #-2147483648
	bic	r2, r2, #63
	orr	r2, r2, #32
	str	r2, [r3, #8]
.L11:
	mov	r2, #32768
	str	r2, [sp, #4]
.L12:
	ldr	r2, [r3, #8]
	lsls	r0, r2, #27
	bmi	.L14
	ldr	r0, [r3, #8]
	ands	r0, r0, #32
	bne	.L15
.L13:
	ldr	r2, [r3, #12]
	bic	r2, r2, #-2147483648
	bic	r2, r2, #2097152
	orr	r2, r2, #2097152
	str	r2, [r3, #12]
	ldr	r2, [r3, #8]
	bic	r2, r2, #-2147483648
	bic	r2, r2, #63
	orr	r2, r2, #2
	str	r2, [r3, #8]
	mov	r2, #32768
	str	r2, [sp, #4]
.L16:
	ldr	r2, [r3, #8]
	lsls	r1, r2, #30
	bpl	.L9
	ldr	r2, [sp, #4]
	subs	r2, r2, #1
	str	r2, [sp, #4]
	ldr	r2, [sp, #4]
	cmp	r2, #0
	bne	.L16
	movs	r0, #1
.L9:
	ldr	r2, [r3, #8]
	lsls	r2, r2, #26
	bne	.L20
	ldr	r2, [r3, #4]
	ldr	r1, .L31
	ands	r2, r2, r1
	str	r2, [r3, #4]
	ldr	r2, [r3]
	mvn	r2, r2, lsr #11
	mvn	r2, r2, lsl #11
	str	r2, [r3]
	ldr	r2, [r3, #8]
	bic	r2, r2, #1342177280
	str	r2, [r3, #8]
	ldr	r2, [r3, #8]
	orr	r2, r2, #536870912
	str	r2, [r3, #8]
	ldr	r2, [r3, #12]
	bic	r2, r2, #32640
	bic	r2, r2, #123
	lsls	r2, r2, #16
	lsrs	r2, r2, #16
	orr	r2, r2, #-2147483648
	str	r2, [r3, #12]
	ldr	r2, [r3, #16]
	ands	r2, r2, r1
	str	r2, [r3, #16]
	ldr	r2, [r3, #20]
	bic	r2, r2, #1069547520
	bic	r2, r2, #4177920
	bic	r2, r2, #16320
	bic	r2, r2, #56
	str	r2, [r3, #20]
	ldr	r2, [r3, #24]
	and	r2, r2, #-134217728
	str	r2, [r3, #24]
	ldr	r2, [r3, #32]
	and	r2, r2, #-268374016
	orr	r2, r2, #267386880
	orr	r2, r2, #983040
	str	r2, [r3, #32]
	ldr	r2, [r3, #36]
	and	r2, r2, #-16711936
	orr	r2, r2, #16711680
	str	r2, [r3, #36]
	ldr	r2, [r3, #40]
	and	r2, r2, #-16711936
	orr	r2, r2, #16711680
	str	r2, [r3, #40]
	ldr	r1, [r3, #48]
	ldr	r2, .L31+4
	ands	r2, r2, r1
	str	r2, [r3, #48]
	ldr	r2, [r3, #52]
	ldr	r1, .L31+8
	ands	r2, r2, r1
	str	r2, [r3, #52]
	ldr	r2, [r3, #56]
	ands	r2, r2, r1
	str	r2, [r3, #56]
	ldr	r2, [r3, #60]
	bic	r2, r2, #2008
	bic	r2, r2, #7
	str	r2, [r3, #60]
	ldr	r2, [r3, #76]
	bic	r2, r2, #2105540608
	bic	r2, r2, #7831552
	bic	r2, r2, #24448
	bic	r2, r2, #127
	str	r2, [r3, #76]
	ldr	r1, [r3, #96]
	ldr	r2, .L31+12
	ands	r1, r1, r2
	str	r1, [r3, #96]
	ldr	r1, [r3, #100]
	ands	r1, r1, r2
	str	r1, [r3, #100]
	ldr	r1, [r3, #104]
	ands	r1, r1, r2
	str	r1, [r3, #104]
	ldr	r1, [r3, #108]
	ands	r2, r2, r1
	str	r2, [r3, #108]
	ldr	r2, [r3, #160]
	ldr	r1, .L31+16
	ands	r2, r2, r1
	str	r2, [r3, #160]
	ldr	r2, [r3, #164]
	ands	r2, r2, r1
	str	r2, [r3, #164]
	ldr	r2, [r3, #176]
	ands	r2, r2, r1
	str	r2, [r3, #176]
	ldr	r2, [r3, #180]
	bic	r2, r2, #8323199
	str	r2, [r3, #180]
.L17:
	add	sp, sp, #8
	@ sp needed
	bx	lr
.L14:
	ldr	r2, [r3, #8]
.L15:
	ldr	r2, [sp, #4]
	subs	r2, r2, #1
	str	r2, [sp, #4]
	ldr	r2, [sp, #4]
	cmp	r2, #0
	bne	.L12
	movs	r0, #1
	b	.L13
.L20:
	movs	r0, #1
	b	.L17
.L32:
	.align	2
.L31:
	.word	-2048
	.word	-528349136
	.word	-528349152
	.word	67104768
	.word	-524288
	.size	LL_ADC_DeInit, .-LL_ADC_DeInit
	.section	.text.LL_ADC_Init,"ax",%progbits
	.align	1
	.global	LL_ADC_Init
	.syntax unified
	.thumb
	.thumb_func
	.type	LL_ADC_Init, %function
LL_ADC_Init:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	mov	r2, r0
	ldr	r0, [r0, #8]
	ands	r0, r0, #1
	push	{r4, r5, lr}
	bne	.L35
	ldrd	r3, r5, [r1]
	ldr	r4, [r2, #12]
	ldr	r1, [r1, #8]
	orrs	r3, r3, r5
	orrs	r3, r3, r1
	bic	r1, r4, #16384
	bic	r1, r1, #56
	orrs	r3, r3, r1
	str	r3, [r2, #12]
.L34:
	pop	{r4, r5, pc}
.L35:
	movs	r0, #1
	b	.L34
	.size	LL_ADC_Init, .-LL_ADC_Init
	.section	.text.LL_ADC_StructInit,"ax",%progbits
	.align	1
	.global	LL_ADC_StructInit
	.syntax unified
	.thumb
	.thumb_func
	.type	LL_ADC_StructInit, %function
LL_ADC_StructInit:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	movs	r3, #0
	strd	r3, r3, [r0]
	str	r3, [r0, #8]
	bx	lr
	.size	LL_ADC_StructInit, .-LL_ADC_StructInit
	.section	.text.LL_ADC_REG_Init,"ax",%progbits
	.align	1
	.global	LL_ADC_REG_Init
	.syntax unified
	.thumb
	.thumb_func
	.type	LL_ADC_REG_Init, %function
LL_ADC_REG_Init:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	ldr	r3, [r0, #8]
	lsls	r3, r3, #31
	push	{r4, r5, r6, r7, lr}
	bmi	.L41
	ldrd	r3, r2, [r1]
	ldrd	r4, r7, [r1, #12]
	ldr	r6, [r1, #20]
	ldr	r5, .L43
	orrs	r3, r3, r4
	cbz	r2, .L39
	ldr	r4, [r0, #12]
	ldr	r1, [r1, #8]
	orrs	r3, r3, r7
	orrs	r3, r3, r6
	ands	r4, r4, r5
	orrs	r3, r3, r4
.L42:
	orrs	r3, r3, r1
	str	r3, [r0, #12]
	ldr	r3, [r0, #48]
	bic	r3, r3, #15
	orrs	r3, r3, r2
	str	r3, [r0, #48]
	movs	r0, #0
.L38:
	pop	{r4, r5, r6, r7, pc}
.L39:
	ldr	r1, [r0, #12]
	orrs	r3, r3, r7
	orrs	r3, r3, r6
	ands	r1, r1, r5
	b	.L42
.L41:
	movs	r0, #1
	b	.L38
.L44:
	.align	2
.L43:
	.word	-999364
	.size	LL_ADC_REG_Init, .-LL_ADC_REG_Init
	.section	.text.LL_ADC_REG_StructInit,"ax",%progbits
	.align	1
	.global	LL_ADC_REG_StructInit
	.syntax unified
	.thumb
	.thumb_func
	.type	LL_ADC_REG_StructInit, %function
LL_ADC_REG_StructInit:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	movs	r3, #0
	strd	r3, r3, [r0]
	strd	r3, r3, [r0, #8]
	str	r3, [r0, #16]
	mov	r3, #4096
	str	r3, [r0, #20]
	bx	lr
	.size	LL_ADC_REG_StructInit, .-LL_ADC_REG_StructInit
	.section	.text.LL_ADC_INJ_Init,"ax",%progbits
	.align	1
	.global	LL_ADC_INJ_Init
	.syntax unified
	.thumb
	.thumb_func
	.type	LL_ADC_INJ_Init, %function
LL_ADC_INJ_Init:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	ldr	r3, [r0, #8]
	lsls	r3, r3, #31
	push	{r4, lr}
	bmi	.L50
	ldr	r3, [r0, #12]
	ldr	r4, [r1, #12]
	ldr	r2, [r1, #4]
	bic	r3, r3, #34603008
	orrs	r3, r3, r4
	cbz	r2, .L48
	ldr	r4, [r1, #8]
	orrs	r3, r3, r4
.L48:
	str	r3, [r0, #12]
	ldr	r3, [r0, #76]
	bic	r3, r3, #255
	orrs	r3, r3, r2
	ldr	r2, [r1]
	orrs	r3, r3, r2
	str	r3, [r0, #76]
	movs	r0, #0
.L47:
	pop	{r4, pc}
.L50:
	movs	r0, #1
	b	.L47
	.size	LL_ADC_INJ_Init, .-LL_ADC_INJ_Init
	.section	.text.LL_ADC_INJ_StructInit,"ax",%progbits
	.align	1
	.global	LL_ADC_INJ_StructInit
	.syntax unified
	.thumb
	.thumb_func
	.type	LL_ADC_INJ_StructInit, %function
LL_ADC_INJ_StructInit:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	movs	r3, #0
	strd	r3, r3, [r0]
	strd	r3, r3, [r0, #8]
	bx	lr
	.size	LL_ADC_INJ_StructInit, .-LL_ADC_INJ_StructInit
@ The same code is also used as:
	.global	LL_LPTIM_StructInit
	.thumb_set	LL_LPTIM_StructInit, LL_ADC_INJ_StructInit
	.global	LL_TIM_HALLSENSOR_StructInit
	.thumb_set	LL_TIM_HALLSENSOR_StructInit, LL_ADC_INJ_StructInit
	.global	LL_USART_ClockStructInit
	.thumb_set	LL_USART_ClockStructInit, LL_ADC_INJ_StructInit
