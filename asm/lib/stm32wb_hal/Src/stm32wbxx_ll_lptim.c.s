@ Main firmware build of lib/stm32wb_hal/Src/stm32wbxx_ll_lptim.c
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
	.file	"stm32wbxx_ll_lptim.c"
	.text
	.section	.text.LL_LPTIM_DeInit,"ax",%progbits
	.align	1
	.global	LL_LPTIM_DeInit
	.syntax unified
	.thumb
	.thumb_func
	.type	LL_LPTIM_DeInit, %function
LL_LPTIM_DeInit:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	ldr	r3, .L6
	cmp	r0, r3
	bne	.L2
	mov	r3, #1476395008
	ldr	r2, [r3, #56]
	orr	r2, r2, #-2147483648
	str	r2, [r3, #56]
	ldr	r2, [r3, #56]
	bic	r2, r2, #-2147483648
	str	r2, [r3, #56]
.L3:
	movs	r0, #0
	bx	lr
.L2:
	ldr	r3, .L6+4
	cmp	r0, r3
	bne	.L5
	mov	r3, #1476395008
	ldr	r2, [r3, #60]
	orr	r2, r2, #32
	str	r2, [r3, #60]
	ldr	r2, [r3, #60]
	bic	r2, r2, #32
	str	r2, [r3, #60]
	b	.L3
.L5:
	movs	r0, #1
	bx	lr
.L7:
	.align	2
.L6:
	.word	1073773568
	.word	1073779712
	.size	LL_LPTIM_DeInit, .-LL_LPTIM_DeInit
	.section	.text.LL_LPTIM_StructInit,"ax",%progbits
	.align	1
	.global	LL_LPTIM_StructInit
	.syntax unified
	.thumb
	.thumb_func
	.type	LL_LPTIM_StructInit, %function
LL_LPTIM_StructInit:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	movs	r3, #0
	strd	r3, r3, [r0]
	strd	r3, r3, [r0, #8]
	bx	lr
	.size	LL_LPTIM_StructInit, .-LL_LPTIM_StructInit
	.section	.text.LL_LPTIM_Init,"ax",%progbits
	.align	1
	.global	LL_LPTIM_Init
	.syntax unified
	.thumb
	.thumb_func
	.type	LL_LPTIM_Init, %function
LL_LPTIM_Init:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	mov	r2, r0
	ldr	r0, [r0, #16]
	ands	r0, r0, #1
	push	{r4, r5, lr}
	bne	.L11
	ldrd	r3, r5, [r1]
	orrs	r3, r3, r5
	ldr	r5, [r1, #8]
	ldr	r1, [r1, #12]
	ldr	r4, [r2, #12]
	orrs	r3, r3, r5
	orrs	r3, r3, r1
	ldr	r1, .L12
	ands	r1, r1, r4
	orrs	r3, r3, r1
	str	r3, [r2, #12]
.L10:
	pop	{r4, r5, pc}
.L11:
	movs	r0, #1
	b	.L10
.L13:
	.align	2
.L12:
	.word	-3149314
	.size	LL_LPTIM_Init, .-LL_LPTIM_Init
	.section	.text.LL_LPTIM_Disable,"ax",%progbits
	.align	1
	.global	LL_LPTIM_Disable
	.syntax unified
	.thumb
	.thumb_func
	.type	LL_LPTIM_Disable, %function
LL_LPTIM_Disable:
	@ args = 0, pretend = 0, frame = 32
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, r8, r9, r10, fp, lr}
	mov	r4, r0
	sub	sp, sp, #36
	.syntax unified
	MRS r9, primask
	.thumb
	.syntax unified
	movs	r3, #1
	.syntax unified
	MSR primask, r3
	.thumb
	.syntax unified
	ldr	r3, .L39
	cmp	r0, r3
	beq	.L15
	add	r3, r3, #6144
	cmp	r0, r3
	beq	.L16
	movs	r5, #0
.L17:
	ldr	r6, [r4, #8]
	ldr	r7, [r4, #12]
	ldr	fp, [r4, #20]
	ldr	r10, [r4, #24]
	ldr	r8, [r4, #32]
	mov	r0, r4
	bl	LL_LPTIM_DeInit
	add	r0, sp, #4
	bl	LL_RCC_GetSystemClocksFreq
	cmp	fp, #0
	bne	.L18
	cmp	r10, #0
	bne	.L19
.L20:
	ldr	r3, [r4, #16]
	bic	r3, r3, #1
	str	r3, [r4, #16]
	str	r6, [r4, #8]
	str	r7, [r4, #12]
	str	r8, [r4, #32]
	.syntax unified
	MSR primask, r9
	.thumb
	.syntax unified
	add	sp, sp, #36
	@ sp needed
	pop	{r4, r5, r6, r7, r8, r9, r10, fp, pc}
.L15:
	mov	r3, #1476395008
	ldr	r5, [r3, #136]
	lsrs	r5, r5, #16
	and	r5, r5, #12
	orr	r5, r5, #786432
	b	.L17
.L16:
	mov	r3, #1476395008
	ldr	r5, [r3, #136]
	lsrs	r5, r5, #16
	and	r5, r5, #48
	orr	r5, r5, #3145728
	b	.L17
.L27:
	mov	r2, #1476395008
	ldr	r3, [r2, #136]
	bic	r3, r3, #786432
.L38:
	str	r3, [r2, #136]
.L21:
	ldr	r3, [r4, #16]
	orr	r3, r3, #1
	str	r3, [r4, #16]
	add	r0, sp, #4
	str	r10, [r4, #24]
	bl	LL_RCC_GetSystemClocksFreq
	ldr	r3, [sp, #4]
.L26:
	ldr	r2, [r4]
	lsls	r2, r2, #27
	add	r3, r3, #-1
	bmi	.L25
	cmp	r3, #0
	bne	.L26
.L25:
	str	r3, [sp, #4]
	ldr	r3, [r4, #4]
	orr	r3, r3, #16
	str	r3, [r4, #4]
	b	.L24
.L19:
	ldr	r3, .L39
	cmp	r4, r3
	beq	.L27
	add	r3, r3, #6144
	cmp	r4, r3
	bne	.L21
	mov	r2, #1476395008
	ldr	r3, [r2, #136]
	bic	r3, r3, #3145728
	b	.L38
.L18:
	ldr	r3, .L39
	cmp	r4, r3
	beq	.L29
	add	r3, r3, #6144
	cmp	r4, r3
	bne	.L30
	mov	r2, #1476395008
	ldr	r3, [r2, #136]
	bic	r3, r3, #3145728
.L37:
	str	r3, [r2, #136]
.L30:
	ldr	r3, [r4, #16]
	orr	r3, r3, #1
	str	r3, [r4, #16]
	ldr	r3, [sp, #4]
	str	fp, [r4, #20]
.L23:
	ldr	r2, [r4]
	lsls	r1, r2, #28
	add	r3, r3, #-1
	bmi	.L22
	cmp	r3, #0
	bne	.L23
.L22:
	str	r3, [sp, #4]
	ldr	r3, [r4, #4]
	orr	r3, r3, #8
	str	r3, [r4, #4]
	cmp	r10, #0
	bne	.L21
.L24:
	mov	r2, #1476395008
	and	r1, r5, #3932160
	ldr	r3, [r2, #136]
	bic	r3, r3, r1
	orr	r3, r3, r5, lsl #16
	str	r3, [r2, #136]
	b	.L20
.L29:
	mov	r2, #1476395008
	ldr	r3, [r2, #136]
	bic	r3, r3, #786432
	b	.L37
.L40:
	.align	2
.L39:
	.word	1073773568
	.size	LL_LPTIM_Disable, .-LL_LPTIM_Disable
