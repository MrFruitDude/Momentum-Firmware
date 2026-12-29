@ Main firmware build of lib/stm32wb_hal/Src/stm32wbxx_ll_rcc.c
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
	.file	"stm32wbxx_ll_rcc.c"
	.text
	.section	.text.LL_RCC_HSE_IsEnabledDiv2,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	LL_RCC_HSE_IsEnabledDiv2, %function
LL_RCC_HSE_IsEnabledDiv2:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	mov	r3, #1476395008
	ldr	r0, [r3]
	ubfx	r0, r0, #20, #1
	bx	lr
	.size	LL_RCC_HSE_IsEnabledDiv2, .-LL_RCC_HSE_IsEnabledDiv2
	.section	.text.LL_RCC_HSI_IsReady,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	LL_RCC_HSI_IsReady, %function
LL_RCC_HSI_IsReady:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	mov	r3, #1476395008
	ldr	r0, [r3]
	ubfx	r0, r0, #10, #1
	bx	lr
	.size	LL_RCC_HSI_IsReady, .-LL_RCC_HSI_IsReady
	.section	.text.LL_RCC_LSE_IsReady,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	LL_RCC_LSE_IsReady, %function
LL_RCC_LSE_IsReady:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	mov	r3, #1476395008
	ldr	r0, [r3, #144]
	ubfx	r0, r0, #1, #1
	bx	lr
	.size	LL_RCC_LSE_IsReady, .-LL_RCC_LSE_IsReady
	.section	.text.LL_RCC_LSI1_IsReady,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	LL_RCC_LSI1_IsReady, %function
LL_RCC_LSI1_IsReady:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	mov	r3, #1476395008
	ldr	r0, [r3, #148]
	ubfx	r0, r0, #1, #1
	bx	lr
	.size	LL_RCC_LSI1_IsReady, .-LL_RCC_LSI1_IsReady
	.section	.text.LL_RCC_MSI_GetRange,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	LL_RCC_MSI_GetRange, %function
LL_RCC_MSI_GetRange:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	mov	r3, #1476395008
	ldr	r0, [r3]
	and	r0, r0, #240
	cmp	r0, #176
	it	cs
	movcs	r0, #176
	bx	lr
	.size	LL_RCC_MSI_GetRange, .-LL_RCC_MSI_GetRange
	.section	.text.LL_RCC_PLL_IsReady,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	LL_RCC_PLL_IsReady, %function
LL_RCC_PLL_IsReady:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	mov	r3, #1476395008
	ldr	r0, [r3]
	ubfx	r0, r0, #25, #1
	bx	lr
	.size	LL_RCC_PLL_IsReady, .-LL_RCC_PLL_IsReady
	.section	.text.LL_RCC_PLLSAI1_IsReady,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	LL_RCC_PLLSAI1_IsReady, %function
LL_RCC_PLLSAI1_IsReady:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	mov	r3, #1476395008
	ldr	r0, [r3]
	ubfx	r0, r0, #27, #1
	bx	lr
	.size	LL_RCC_PLLSAI1_IsReady, .-LL_RCC_PLLSAI1_IsReady
	.section	.text.RCC_GetHCLK1ClockFreq,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	RCC_GetHCLK1ClockFreq, %function
RCC_GetHCLK1ClockFreq:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	mov	r3, #1476395008
	ldr	r2, .L9
	ldr	r3, [r3, #8]
	ubfx	r3, r3, #4, #4
	ldr	r3, [r2, r3, lsl #2]
	udiv	r0, r0, r3
	bx	lr
.L10:
	.align	2
.L9:
	.word	AHBPrescTable
	.size	RCC_GetHCLK1ClockFreq, .-RCC_GetHCLK1ClockFreq
	.section	.text.RCC_GetPCLK1ClockFreq,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	RCC_GetPCLK1ClockFreq, %function
RCC_GetPCLK1ClockFreq:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	mov	r3, #1476395008
	ldr	r2, .L12
	ldr	r3, [r3, #8]
	ubfx	r3, r3, #8, #3
	ldr	r3, [r2, r3, lsl #2]
	and	r3, r3, #31
	lsrs	r0, r0, r3
	bx	lr
.L13:
	.align	2
.L12:
	.word	APBPrescTable
	.size	RCC_GetPCLK1ClockFreq, .-RCC_GetPCLK1ClockFreq
	.section	.text.RCC_GetSystemClockFreq,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	RCC_GetSystemClockFreq, %function
RCC_GetSystemClockFreq:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	mov	r2, #1476395008
	push	{r3, lr}
	ldr	r3, [r2, #8]
	and	r3, r3, #12
	cmp	r3, #8
	beq	.L15
	bhi	.L16
	cbz	r3, .L19
	cmp	r3, #4
	beq	.L18
.L19:
	bl	LL_RCC_MSI_GetRange
	ldr	r3, .L34
	ubfx	r0, r0, #4, #4
	ldr	r0, [r3, r0, lsl #2]
	b	.L14
.L16:
	cmp	r3, #12
	bne	.L19
	ldr	r3, [r2, #12]
	and	r3, r3, #3
	cmp	r3, #2
	beq	.L22
	cmp	r3, #3
	beq	.L23
	bl	LL_RCC_MSI_GetRange
	ldr	r2, .L34
	ubfx	r0, r0, #4, #4
	ldr	r1, [r2, r0, lsl #2]
.L25:
	mov	r3, #1476395008
	ldr	r0, [r3, #12]
	ldr	r2, [r3, #12]
	ldr	r3, [r3, #12]
	ubfx	r0, r0, #8, #7
	ubfx	r2, r2, #4, #3
	lsrs	r3, r3, #29
	muls	r0, r1, r0
	adds	r2, r2, #1
	adds	r3, r3, #1
	udiv	r0, r0, r2
	udiv	r0, r0, r3
	b	.L14
.L15:
	bl	LL_RCC_HSE_IsEnabledDiv2
	cmp	r0, #1
	bne	.L26
.L18:
	ldr	r0, .L34+4
.L14:
	pop	{r3, pc}
.L23:
	bl	LL_RCC_HSE_IsEnabledDiv2
	cmp	r0, #1
	bne	.L27
.L22:
	ldr	r1, .L34+4
	b	.L25
.L27:
	ldr	r1, .L34+8
	b	.L25
.L26:
	ldr	r0, .L34+8
	b	.L14
.L35:
	.align	2
.L34:
	.word	MSIRangeTable
	.word	16000000
	.word	32000000
	.size	RCC_GetSystemClockFreq, .-RCC_GetSystemClockFreq
	.section	.text.RCC_PLL_GetFreqDomain_SAI,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	RCC_PLL_GetFreqDomain_SAI, %function
RCC_PLL_GetFreqDomain_SAI:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, lr}
	mov	r3, #1476395008
	ldr	r3, [r3, #12]
	and	r3, r3, #3
	cmp	r3, #2
	beq	.L37
	cmp	r3, #3
	beq	.L38
	bl	LL_RCC_MSI_GetRange
	ldr	r2, .L45
	ubfx	r0, r0, #4, #4
	ldr	r1, [r2, r0, lsl #2]
.L40:
	mov	r0, #1476395008
	ldr	r3, [r0, #12]
	ldr	r2, [r0, #12]
	ldr	r0, [r0, #12]
	ubfx	r3, r3, #8, #7
	ubfx	r2, r2, #4, #3
	ubfx	r0, r0, #17, #5
	muls	r3, r1, r3
	adds	r2, r2, #1
	adds	r0, r0, #1
	udiv	r3, r3, r2
	udiv	r0, r3, r0
	pop	{r3, pc}
.L38:
	bl	LL_RCC_HSE_IsEnabledDiv2
	cmp	r0, #1
	bne	.L41
.L37:
	ldr	r1, .L45+4
	b	.L40
.L41:
	ldr	r1, .L45+8
	b	.L40
.L46:
	.align	2
.L45:
	.word	MSIRangeTable
	.word	16000000
	.word	32000000
	.size	RCC_PLL_GetFreqDomain_SAI, .-RCC_PLL_GetFreqDomain_SAI
	.thumb_set RCC_PLL_GetFreqDomain_ADC,RCC_PLL_GetFreqDomain_SAI
	.section	.text.LL_RCC_DeInit,"ax",%progbits
	.align	1
	.global	LL_RCC_DeInit
	.syntax unified
	.thumb
	.thumb_func
	.type	LL_RCC_DeInit, %function
LL_RCC_DeInit:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, lr}
	mov	r3, #1476395008
	ldr	r2, [r3]
	orr	r2, r2, #1
	str	r2, [r3]
.L48:
	ldr	r2, [r3]
	lsls	r2, r2, #30
	bpl	.L48
	ldr	r2, [r3]
	bic	r2, r2, #240
	orr	r2, r2, #96
	str	r2, [r3]
	ldr	r2, [r3, #4]
	bic	r2, r2, #65280
	str	r2, [r3, #4]
	ldr	r2, [r3, #4]
	bic	r2, r2, #2130706432
	orr	r2, r2, #1073741824
	str	r2, [r3, #4]
	mov	r2, #458752
	str	r2, [r3, #8]
	mov	r3, #1476395008
.L49:
	ldr	r2, [r3, #8]
	tst	r2, #12
	bne	.L49
	movs	r2, #97
	str	r2, [r3]
.L50:
	bl	LL_RCC_PLL_IsReady
	cmp	r0, #0
	bne	.L50
	mov	r3, #1476395008
	ldr	r1, .L57
	str	r1, [r3, #12]
.L51:
	bl	LL_RCC_PLLSAI1_IsReady
	cmp	r0, #0
	bne	.L51
	mov	r3, #1476395008
	movw	r2, #3967
	str	r1, [r3, #16]
	str	r0, [r3, #24]
	str	r2, [r3, #32]
	ldr	r2, [r3, #148]
	orr	r2, r2, #8388608
	str	r2, [r3, #148]
	movw	r2, #769
	str	r2, [r3, #36]
	ldr	r2, [r3, #148]
	bic	r2, r2, #49152
	str	r2, [r3, #148]
	ldr	r2, [r3, #152]
	bic	r2, r2, #1
	str	r2, [r3, #152]
	ldr	r2, .L57+4
	str	r2, [r3, #156]
	movs	r2, #48
	str	r2, [r3, #156]
	mov	r2, #196608
	str	r2, [r3, #264]
	pop	{r3, pc}
.L58:
	.align	2
.L57:
	.word	570691584
	.word	-889271554
	.size	LL_RCC_DeInit, .-LL_RCC_DeInit
	.section	.text.LL_RCC_GetSystemClocksFreq,"ax",%progbits
	.align	1
	.global	LL_RCC_GetSystemClocksFreq
	.syntax unified
	.thumb
	.thumb_func
	.type	LL_RCC_GetSystemClocksFreq, %function
LL_RCC_GetSystemClocksFreq:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, lr}
	mov	r4, r0
	bl	RCC_GetSystemClockFreq
	str	r0, [r4]
	mov	r1, r0
	bl	RCC_GetHCLK1ClockFreq
	mov	r6, #1476395008
	str	r0, [r4, #4]
	ldr	r3, [r6, #264]
	ldr	r2, .L60
	ubfx	r3, r3, #4, #4
	mov	r5, r0
	ldr	r3, [r2, r3, lsl #2]
	udiv	r3, r1, r3
	str	r3, [r4, #8]
	ldr	r3, [r6, #264]
	and	r3, r3, #15
	ldr	r3, [r2, r3, lsl #2]
	udiv	r1, r1, r3
	str	r1, [r4, #12]
	ldr	r3, [r6, #264]
	ldr	r3, .L60+4
	str	r3, [r4, #16]
	bl	RCC_GetPCLK1ClockFreq
	str	r0, [r4, #20]
	ldr	r3, [r6, #8]
	ldr	r2, .L60+8
	ubfx	r3, r3, #11, #3
	ldr	r3, [r2, r3, lsl #2]
	and	r3, r3, #31
	lsrs	r5, r5, r3
	str	r5, [r4, #24]
	pop	{r4, r5, r6, pc}
.L61:
	.align	2
.L60:
	.word	AHBPrescTable
	.word	16000000
	.word	APBPrescTable
	.size	LL_RCC_GetSystemClocksFreq, .-LL_RCC_GetSystemClocksFreq
	.section	.text.LL_RCC_GetSMPSClockFreq,"ax",%progbits
	.align	1
	.global	LL_RCC_GetSMPSClockFreq
	.syntax unified
	.thumb
	.thumb_func
	.type	LL_RCC_GetSMPSClockFreq, %function
LL_RCC_GetSMPSClockFreq:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	mov	r1, #1476395008
	push	{r3, lr}
	ldr	r2, [r1, #36]
	ldr	r3, [r1, #36]
	ands	r3, r3, #768
	ubfx	r2, r2, #4, #2
	bne	.L63
	bl	LL_RCC_HSI_IsReady
	cmp	r0, #1
	beq	.L64
.L68:
	movs	r0, #0
.L62:
	pop	{r3, pc}
.L64:
	movs	r3, #24
	muls	r3, r2, r3
	ldr	r2, .L76
	ldr	r0, .L76+4
	ldr	r3, [r2, r3]
.L75:
	udiv	r0, r0, r3
	lsrs	r0, r0, #1
	b	.L62
.L63:
	cmp	r3, #512
	bne	.L67
	ldr	r3, [r1]
	lsls	r3, r3, #14
	bpl	.L68
	ldr	r3, .L76
	ldr	r0, .L76+8
	movs	r1, #24
	mla	r3, r1, r2, r3
	ldr	r3, [r3, #20]
	b	.L75
.L67:
	cmp	r3, #256
	bne	.L68
	bl	LL_RCC_MSI_GetRange
	cmp	r0, #128
	bne	.L69
	ldr	r3, .L76
	movs	r1, #24
	mla	r3, r1, r2, r3
	ldr	r2, .L76+12
	ldr	r3, [r3, #16]
	ldr	r0, [r2, #32]
	b	.L75
.L69:
	cmp	r0, #144
	bne	.L70
	ldr	r3, .L76
	movs	r1, #24
	mla	r3, r1, r2, r3
	ldr	r2, .L76+12
	ldr	r3, [r3, #12]
	ldr	r0, [r2, #36]
	b	.L75
.L70:
	cmp	r0, #160
	bne	.L71
	ldr	r3, .L76
	movs	r1, #24
	mla	r3, r1, r2, r3
	ldr	r2, .L76+12
	ldr	r3, [r3, #8]
	ldr	r0, [r2, #40]
	b	.L75
.L71:
	cmp	r0, #176
	bne	.L68
	ldr	r3, .L76
	movs	r1, #24
	mla	r3, r1, r2, r3
	ldr	r2, .L76+12
	ldr	r3, [r3, #4]
	ldr	r0, [r2, #44]
	b	.L75
.L77:
	.align	2
.L76:
	.word	SmpsPrescalerTable
	.word	16000000
	.word	32000000
	.word	MSIRangeTable
	.size	LL_RCC_GetSMPSClockFreq, .-LL_RCC_GetSMPSClockFreq
	.section	.text.LL_RCC_GetUSARTClockFreq,"ax",%progbits
	.align	1
	.global	LL_RCC_GetUSARTClockFreq
	.syntax unified
	.thumb
	.thumb_func
	.type	LL_RCC_GetUSARTClockFreq, %function
LL_RCC_GetUSARTClockFreq:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	mov	r4, #1476395008
	ldr	r3, [r4, #136]
	ands	r0, r0, r3
	cmp	r0, #2
	beq	.L79
	cmp	r0, #3
	beq	.L80
	cmp	r0, #1
	bne	.L81
	pop	{r4, lr}
	b	RCC_GetSystemClockFreq
.L79:
	bl	LL_RCC_HSI_IsReady
	cmp	r0, #1
	ldr	r0, .L84
	it	ne
	movne	r0, #0
.L78:
	pop	{r4, pc}
.L80:
	bl	LL_RCC_LSE_IsReady
	subs	r3, r0, #1
	rsbs	r0, r3, #0
	adcs	r0, r0, r3
	lsls	r0, r0, #15
	b	.L78
.L81:
	bl	RCC_GetSystemClockFreq
	bl	RCC_GetHCLK1ClockFreq
	ldr	r3, [r4, #8]
	ldr	r2, .L84+4
	ubfx	r3, r3, #11, #3
	ldr	r3, [r2, r3, lsl #2]
	and	r3, r3, #31
	lsrs	r0, r0, r3
	b	.L78
.L85:
	.align	2
.L84:
	.word	16000000
	.word	APBPrescTable
	.size	LL_RCC_GetUSARTClockFreq, .-LL_RCC_GetUSARTClockFreq
	.section	.text.LL_RCC_GetI2CClockFreq,"ax",%progbits
	.align	1
	.global	LL_RCC_GetI2CClockFreq
	.syntax unified
	.thumb
	.thumb_func
	.type	LL_RCC_GetI2CClockFreq, %function
LL_RCC_GetI2CClockFreq:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, lr}
	mov	r3, #1476395008
	cmp	r0, #12288
	ldr	r3, [r3, #136]
	bne	.L87
	lsrs	r3, r3, #4
	ldr	r2, .L96
	and	r3, r3, #768
	orr	r3, r3, #196608
	cmp	r3, r2
	beq	.L88
	add	r2, r2, #256
	cmp	r3, r2
.L95:
	bne	.L90
	bl	LL_RCC_HSI_IsReady
	cmp	r0, #1
	ldr	r0, .L96+4
	it	ne
	movne	r0, #0
	pop	{r3, pc}
.L88:
	pop	{r3, lr}
	b	RCC_GetSystemClockFreq
.L90:
	bl	RCC_GetSystemClockFreq
	bl	RCC_GetHCLK1ClockFreq
	pop	{r3, lr}
	b	RCC_GetPCLK1ClockFreq
.L87:
	ands	r3, r3, r0
	lsls	r0, r0, #4
	orr	r0, r0, r3, lsr #4
	ldr	r3, .L96+8
	cmp	r0, r3
	beq	.L88
	add	r3, r3, #4096
	cmp	r0, r3
	b	.L95
.L97:
	.align	2
.L96:
	.word	196864
	.word	16000000
	.word	3149824
	.size	LL_RCC_GetI2CClockFreq, .-LL_RCC_GetI2CClockFreq
	.section	.text.LL_RCC_GetLPUARTClockFreq,"ax",%progbits
	.align	1
	.global	LL_RCC_GetLPUARTClockFreq
	.syntax unified
	.thumb
	.thumb_func
	.type	LL_RCC_GetLPUARTClockFreq, %function
LL_RCC_GetLPUARTClockFreq:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, lr}
	mov	r3, #1476395008
	ldr	r3, [r3, #136]
	ands	r0, r0, r3
	cmp	r0, #2048
	beq	.L99
	cmp	r0, #3072
	beq	.L100
	cmp	r0, #1024
	bne	.L101
	pop	{r3, lr}
	b	RCC_GetSystemClockFreq
.L99:
	bl	LL_RCC_HSI_IsReady
	cmp	r0, #1
	ldr	r0, .L104
	it	ne
	movne	r0, #0
.L98:
	pop	{r3, pc}
.L100:
	bl	LL_RCC_LSE_IsReady
	subs	r3, r0, #1
	rsbs	r0, r3, #0
	adcs	r0, r0, r3
	lsls	r0, r0, #15
	b	.L98
.L101:
	bl	RCC_GetSystemClockFreq
	bl	RCC_GetHCLK1ClockFreq
	pop	{r3, lr}
	b	RCC_GetPCLK1ClockFreq
.L105:
	.align	2
.L104:
	.word	16000000
	.size	LL_RCC_GetLPUARTClockFreq, .-LL_RCC_GetLPUARTClockFreq
	.section	.text.LL_RCC_GetLPTIMClockFreq,"ax",%progbits
	.align	1
	.global	LL_RCC_GetLPTIMClockFreq
	.syntax unified
	.thumb
	.thumb_func
	.type	LL_RCC_GetLPTIMClockFreq, %function
LL_RCC_GetLPTIMClockFreq:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, lr}
	mov	r3, #1476395008
	cmp	r0, #786432
	ldr	r2, [r3, #148]
	ldr	r3, [r3, #136]
	and	r2, r2, #8
	bne	.L107
	lsrs	r3, r3, #16
	ldr	r1, .L130
	and	r3, r3, #12
	orr	r3, r3, #786432
	cmp	r3, r1
	beq	.L108
	cmp	r3, #786444
	beq	.L109
	subs	r1, r1, #4
	cmp	r3, r1
.L129:
	bne	.L110
	bl	LL_RCC_LSI1_IsReady
	cmp	r0, #1
	bne	.L126
.L113:
	mov	r0, #32000
.L106:
	pop	{r3, pc}
.L108:
	bl	LL_RCC_HSI_IsReady
	cmp	r0, #1
	bne	.L114
	ldr	r0, .L130+4
	b	.L106
.L109:
	bl	LL_RCC_LSE_IsReady
	subs	r3, r0, #1
	rsbs	r0, r3, #0
	adcs	r0, r0, r3
	lsls	r0, r0, #15
	b	.L106
.L110:
	bl	RCC_GetSystemClockFreq
	bl	RCC_GetHCLK1ClockFreq
	pop	{r3, lr}
	b	RCC_GetPCLK1ClockFreq
.L107:
	ands	r3, r3, r0
	orr	r0, r0, r3, lsr #16
	ldr	r3, .L130+8
	cmp	r0, r3
	beq	.L108
	cmp	r0, #3145776
	beq	.L109
	subs	r3, r3, #16
	cmp	r0, r3
	b	.L129
.L126:
	cmp	r2, #0
	bne	.L113
.L114:
	movs	r0, #0
	b	.L106
.L131:
	.align	2
.L130:
	.word	786440
	.word	16000000
	.word	3145760
	.size	LL_RCC_GetLPTIMClockFreq, .-LL_RCC_GetLPTIMClockFreq
	.section	.text.LL_RCC_GetSAIClockFreq,"ax",%progbits
	.align	1
	.global	LL_RCC_GetSAIClockFreq
	.syntax unified
	.thumb
	.thumb_func
	.type	LL_RCC_GetSAIClockFreq, %function
LL_RCC_GetSAIClockFreq:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	mov	r2, #1476395008
	push	{r3, lr}
	ldr	r3, [r2, #136]
	ands	r0, r0, r3
	cmp	r0, #4194304
	beq	.L133
	cmp	r0, #8388608
	beq	.L134
	cbz	r0, .L135
	mov	r0, #-1
.L132:
	pop	{r3, pc}
.L134:
	bl	LL_RCC_HSI_IsReady
	cmp	r0, #1
	bne	.L137
	ldr	r0, .L155
	b	.L132
.L135:
	bl	LL_RCC_PLLSAI1_IsReady
	cmp	r0, #1
	bne	.L137
	ldr	r3, [r2, #16]
	lsls	r1, r3, #15
	bpl	.L137
	ldr	r3, [r2, #12]
	and	r3, r3, #3
	cmp	r3, #2
	beq	.L138
	cmp	r3, #3
	beq	.L139
	bl	LL_RCC_MSI_GetRange
	ldr	r2, .L155+4
	ubfx	r0, r0, #4, #4
	ldr	r1, [r2, r0, lsl #2]
.L142:
	mov	r3, #1476395008
	ldr	r0, [r3, #16]
	ldr	r2, [r3, #12]
	ldr	r3, [r3, #16]
	ubfx	r0, r0, #8, #7
	ubfx	r2, r2, #4, #3
	ubfx	r3, r3, #17, #5
	muls	r0, r1, r0
	adds	r2, r2, #1
	adds	r3, r3, #1
	udiv	r0, r0, r2
	udiv	r0, r0, r3
	b	.L132
.L137:
	movs	r0, #0
	b	.L132
.L139:
	bl	LL_RCC_HSE_IsEnabledDiv2
	cmp	r0, #1
	bne	.L144
.L138:
	ldr	r1, .L155
	b	.L142
.L144:
	ldr	r1, .L155+8
	b	.L142
.L133:
	bl	LL_RCC_PLL_IsReady
	cmp	r0, #1
	bne	.L137
	ldr	r3, [r2, #12]
	lsls	r3, r3, #15
	bpl	.L137
	pop	{r3, lr}
	b	RCC_PLL_GetFreqDomain_SAI
.L156:
	.align	2
.L155:
	.word	16000000
	.word	MSIRangeTable
	.word	32000000
	.size	LL_RCC_GetSAIClockFreq, .-LL_RCC_GetSAIClockFreq
	.section	.text.LL_RCC_GetCLK48ClockFreq,"ax",%progbits
	.align	1
	.global	LL_RCC_GetCLK48ClockFreq
	.syntax unified
	.thumb
	.thumb_func
	.type	LL_RCC_GetCLK48ClockFreq, %function
LL_RCC_GetCLK48ClockFreq:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	mov	r2, #1476395008
	push	{r3, lr}
	ldr	r3, [r2, #136]
	ands	r0, r0, r3
	cmp	r0, #134217728
	beq	.L158
	cmp	r0, #201326592
	beq	.L159
	cmp	r0, #67108864
	bne	.L160
	bl	LL_RCC_PLLSAI1_IsReady
	cmp	r0, #1
	beq	.L161
.L163:
	movs	r0, #0
.L157:
	pop	{r3, pc}
.L161:
	ldr	r3, [r2, #16]
	lsls	r0, r3, #7
	bpl	.L163
	ldr	r3, [r2, #12]
	and	r3, r3, #3
	cmp	r3, #2
	beq	.L164
	cmp	r3, #3
	beq	.L165
	bl	LL_RCC_MSI_GetRange
	ldr	r2, .L193
	ubfx	r0, r0, #4, #4
	ldr	r1, [r2, r0, lsl #2]
.L167:
	mov	r3, #1476395008
	ldr	r0, [r3, #16]
	ldr	r2, [r3, #12]
	ldr	r3, [r3, #16]
.L192:
	ubfx	r0, r0, #8, #7
	ubfx	r2, r2, #4, #3
	ubfx	r3, r3, #25, #3
	muls	r0, r1, r0
	adds	r2, r2, #1
	adds	r3, r3, #1
	udiv	r0, r0, r2
	udiv	r0, r0, r3
	b	.L157
.L165:
	bl	LL_RCC_HSE_IsEnabledDiv2
	cmp	r0, #1
	bne	.L172
.L164:
	ldr	r1, .L193+4
	b	.L167
.L172:
	ldr	r1, .L193+8
	b	.L167
.L158:
	bl	LL_RCC_PLL_IsReady
	cmp	r0, #1
	bne	.L163
	ldr	r3, [r2, #12]
	lsls	r1, r3, #7
	bpl	.L163
	ldr	r3, [r2, #12]
	and	r3, r3, #3
	cmp	r3, #2
	beq	.L168
	cmp	r3, #3
	beq	.L169
	bl	LL_RCC_MSI_GetRange
	ldr	r2, .L193
	ubfx	r0, r0, #4, #4
	ldr	r1, [r2, r0, lsl #2]
.L171:
	mov	r3, #1476395008
	ldr	r0, [r3, #12]
	ldr	r2, [r3, #12]
	ldr	r3, [r3, #12]
	b	.L192
.L169:
	bl	LL_RCC_HSE_IsEnabledDiv2
	cmp	r0, #1
	bne	.L173
.L168:
	ldr	r1, .L193+4
	b	.L171
.L173:
	ldr	r1, .L193+8
	b	.L171
.L159:
	ldr	r3, [r2]
	lsls	r2, r3, #30
	bpl	.L163
	bl	LL_RCC_MSI_GetRange
	ldr	r3, .L193
	ubfx	r0, r0, #4, #4
	ldr	r0, [r3, r0, lsl #2]
	b	.L157
.L160:
	ldr	r3, [r2, #152]
	lsls	r3, r3, #30
	bpl	.L163
	ldr	r0, .L193+12
	b	.L157
.L194:
	.align	2
.L193:
	.word	MSIRangeTable
	.word	16000000
	.word	32000000
	.word	48000000
	.size	LL_RCC_GetCLK48ClockFreq, .-LL_RCC_GetCLK48ClockFreq
	.section	.text.LL_RCC_GetUSBClockFreq,"ax",%progbits
	.align	1
	.global	LL_RCC_GetUSBClockFreq
	.syntax unified
	.thumb
	.thumb_func
	.type	LL_RCC_GetUSBClockFreq, %function
LL_RCC_GetUSBClockFreq:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	b	LL_RCC_GetCLK48ClockFreq
	.size	LL_RCC_GetUSBClockFreq, .-LL_RCC_GetUSBClockFreq
	.section	.text.LL_RCC_GetRNGClockFreq,"ax",%progbits
	.align	1
	.global	LL_RCC_GetRNGClockFreq
	.syntax unified
	.thumb
	.thumb_func
	.type	LL_RCC_GetRNGClockFreq, %function
LL_RCC_GetRNGClockFreq:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	mov	r1, #1476395008
	push	{r3, lr}
	ldr	r3, [r1, #136]
	ands	r0, r0, r3
	cmp	r0, #1073741824
	bne	.L197
	bl	LL_RCC_LSI1_IsReady
	mov	r2, r0
	ldr	r0, [r1, #148]
	ands	r0, r0, #8
	bne	.L200
	cmp	r2, #1
	it	eq
	moveq	r0, #32000
.L196:
	pop	{r3, pc}
.L197:
	cmp	r0, #-2147483648
	bne	.L199
	bl	LL_RCC_LSE_IsReady
	subs	r3, r0, #1
	rsbs	r0, r3, #0
	adcs	r0, r0, r3
	lsls	r0, r0, #15
	b	.L196
.L199:
	mov	r0, #201326592
	bl	LL_RCC_GetCLK48ClockFreq
	movs	r3, #3
	udiv	r0, r0, r3
	b	.L196
.L200:
	mov	r0, #32000
	b	.L196
	.size	LL_RCC_GetRNGClockFreq, .-LL_RCC_GetRNGClockFreq
	.section	.text.LL_RCC_GetADCClockFreq,"ax",%progbits
	.align	1
	.global	LL_RCC_GetADCClockFreq
	.syntax unified
	.thumb
	.thumb_func
	.type	LL_RCC_GetADCClockFreq, %function
LL_RCC_GetADCClockFreq:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	mov	r2, #1476395008
	push	{r3, lr}
	ldr	r3, [r2, #136]
	ands	r0, r0, r3
	cmp	r0, #536870912
	beq	.L202
	cmp	r0, #805306368
	beq	.L203
	cmp	r0, #268435456
	bne	.L211
	bl	LL_RCC_PLLSAI1_IsReady
	cmp	r0, #1
	beq	.L205
.L206:
	movs	r0, #0
.L201:
	pop	{r3, pc}
.L205:
	ldr	r3, [r2, #16]
	lsls	r1, r3, #3
	bpl	.L206
	ldr	r3, [r2, #12]
	and	r3, r3, #3
	cmp	r3, #2
	beq	.L207
	cmp	r3, #3
	beq	.L208
	bl	LL_RCC_MSI_GetRange
	ldr	r2, .L222
	ubfx	r0, r0, #4, #4
	ldr	r1, [r2, r0, lsl #2]
.L210:
	mov	r3, #1476395008
	ldr	r0, [r3, #16]
	ldr	r2, [r3, #12]
	ldr	r3, [r3, #16]
	ubfx	r0, r0, #8, #7
	ubfx	r2, r2, #4, #3
	lsrs	r3, r3, #29
	muls	r0, r1, r0
	adds	r2, r2, #1
	adds	r3, r3, #1
	udiv	r0, r0, r2
	udiv	r0, r0, r3
	b	.L201
.L208:
	bl	LL_RCC_HSE_IsEnabledDiv2
	cmp	r0, #1
	bne	.L212
.L207:
	ldr	r1, .L222+4
	b	.L210
.L212:
	ldr	r1, .L222+8
	b	.L210
.L203:
	pop	{r3, lr}
	b	RCC_GetSystemClockFreq
.L202:
	bl	LL_RCC_PLL_IsReady
	cmp	r0, #1
	bne	.L206
	ldr	r3, [r2, #12]
	lsls	r3, r3, #15
	bpl	.L206
	pop	{r3, lr}
	b	RCC_PLL_GetFreqDomain_ADC
.L211:
	mov	r0, #-1
	b	.L201
.L223:
	.align	2
.L222:
	.word	MSIRangeTable
	.word	16000000
	.word	32000000
	.size	LL_RCC_GetADCClockFreq, .-LL_RCC_GetADCClockFreq
	.section	.text.LL_RCC_GetRTCClockFreq,"ax",%progbits
	.align	1
	.global	LL_RCC_GetRTCClockFreq
	.syntax unified
	.thumb
	.thumb_func
	.type	LL_RCC_GetRTCClockFreq, %function
LL_RCC_GetRTCClockFreq:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, lr}
	mov	r3, #1476395008
	ldr	r2, [r3, #148]
	ldr	r3, [r3, #144]
	and	r3, r3, #768
	cmp	r3, #512
	beq	.L225
	cmp	r3, #768
	beq	.L227
	cmp	r3, #256
	bne	.L228
	bl	LL_RCC_LSE_IsReady
	subs	r3, r0, #1
	rsbs	r0, r3, #0
	adcs	r0, r0, r3
	lsls	r0, r0, #15
.L224:
	pop	{r3, pc}
.L225:
	bl	LL_RCC_LSI1_IsReady
	cmp	r0, #1
	beq	.L229
	ands	r0, r2, #8
	it	ne
	movne	r0, #32000
	b	.L224
.L227:
	ldr	r0, .L232
	b	.L224
.L228:
	mov	r0, #-1
	b	.L224
.L229:
	mov	r0, #32000
	b	.L224
.L233:
	.align	2
.L232:
	.word	1000000
	.size	LL_RCC_GetRTCClockFreq, .-LL_RCC_GetRTCClockFreq
	.section	.text.LL_RCC_GetRFWKPClockFreq,"ax",%progbits
	.align	1
	.global	LL_RCC_GetRFWKPClockFreq
	.syntax unified
	.thumb
	.thumb_func
	.type	LL_RCC_GetRFWKPClockFreq, %function
LL_RCC_GetRFWKPClockFreq:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, lr}
	mov	r3, #1476395008
	ldr	r3, [r3, #148]
	and	r3, r3, #49152
	cmp	r3, #16384
	beq	.L235
	cmp	r3, #49152
	movw	r0, #31250
	it	ne
	movne	r0, #-1
.L234:
	pop	{r3, pc}
.L235:
	bl	LL_RCC_LSE_IsReady
	subs	r3, r0, #1
	rsbs	r0, r3, #0
	adcs	r0, r0, r3
	lsls	r0, r0, #15
	b	.L234
	.size	LL_RCC_GetRFWKPClockFreq, .-LL_RCC_GetRFWKPClockFreq
