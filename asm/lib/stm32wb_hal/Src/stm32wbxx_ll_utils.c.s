@ Main firmware build of lib/stm32wb_hal/Src/stm32wbxx_ll_utils.c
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
	.file	"stm32wbxx_ll_utils.c"
	.text
	.section	.text.UTILS_GetPLLOutputFrequency,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	UTILS_GetPLLOutputFrequency, %function
UTILS_GetPLLOutputFrequency:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	ldr	r3, [r1]
	lsrs	r3, r3, #4
	adds	r3, r3, #1
	udiv	r0, r0, r3
	ldr	r3, [r1, #4]
	and	r3, r3, #127
	muls	r0, r3, r0
	ldr	r3, .L2
	ldr	r3, [r3]
	ldr	r3, [r1, #8]
	lsrs	r3, r3, #29
	adds	r3, r3, #1
	udiv	r0, r0, r3
	bx	lr
.L3:
	.align	2
.L2:
	.word	1476396032
	.size	UTILS_GetPLLOutputFrequency, .-UTILS_GetPLLOutputFrequency
	.section	.text.UTILS_PLL_IsBusy,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	UTILS_PLL_IsBusy, %function
UTILS_PLL_IsBusy:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	mov	r2, #1476395008
	ldr	r3, [r2]
	ldr	r2, [r2]
	and	r3, r3, #33554432
	and	r2, r2, #134217728
	orrs	r3, r3, r2
	ite	ne
	movne	r0, #1
	moveq	r0, #0
	bx	lr
	.size	UTILS_PLL_IsBusy, .-UTILS_PLL_IsBusy
	.section	.text.LL_Init1msTick,"ax",%progbits
	.align	1
	.global	LL_Init1msTick
	.syntax unified
	.thumb
	.thumb_func
	.type	LL_Init1msTick, %function
LL_Init1msTick:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	mov	r3, #1000
	udiv	r0, r0, r3
	mov	r3, #-536813568
	movs	r2, #0
	subs	r0, r0, #1
	str	r0, [r3, #20]
	str	r2, [r3, #24]
	movs	r2, #5
	str	r2, [r3, #16]
	bx	lr
	.size	LL_Init1msTick, .-LL_Init1msTick
	.section	.text.LL_mDelay,"ax",%progbits
	.align	1
	.global	LL_mDelay
	.syntax unified
	.thumb
	.thumb_func
	.type	LL_mDelay, %function
LL_mDelay:
	@ args = 0, pretend = 0, frame = 8
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	mov	r3, #-536813568
	sub	sp, sp, #8
	ldr	r3, [r3, #16]
	str	r3, [sp, #4]
	adds	r1, r0, #1
	ldr	r3, [sp, #4]
	it	ne
	addne	r0, r0, #1
	mov	r3, #-536813568
.L8:
	cbnz	r0, .L9
	add	sp, sp, #8
	@ sp needed
	bx	lr
.L9:
	ldr	r2, [r3, #16]
	lsls	r2, r2, #15
	bpl	.L9
	subs	r0, r0, #1
	b	.L8
	.size	LL_mDelay, .-LL_mDelay
	.section	.text.LL_SetSystemCoreClock,"ax",%progbits
	.align	1
	.global	LL_SetSystemCoreClock
	.syntax unified
	.thumb
	.thumb_func
	.type	LL_SetSystemCoreClock, %function
LL_SetSystemCoreClock:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	ldr	r3, .L17
	str	r0, [r3]
	bx	lr
.L18:
	.align	2
.L17:
	.word	SystemCoreClock
	.size	LL_SetSystemCoreClock, .-LL_SetSystemCoreClock
	.section	.text.LL_SetFlashLatency,"ax",%progbits
	.align	1
	.global	LL_SetFlashLatency
	.syntax unified
	.thumb
	.thumb_func
	.type	LL_SetFlashLatency, %function
LL_SetFlashLatency:
	@ args = 0, pretend = 0, frame = 32
	@ frame_needed = 0, uses_anonymous_args = 0
	ldr	r3, .L36
	push	{r4, r5, r6, r7, lr}
	ldr	r7, [r3]
	ldr	r4, .L36+4
	ldr	r3, .L36+8
	ldr	lr, .L36+24
	and	r7, r7, #1536
	mov	r6, r0
	cmp	r7, #512
	ite	eq
	moveq	ip, r3
	movne	ip, lr
	ldm	r4, {r0, r1, r2, r3}
	sub	sp, sp, #36
	adds	r4, r4, #16
	mov	r5, sp
	stm	r5, {r0, r1, r2, r3}
	ldm	r4, {r0, r1, r2, r3}
	add	r4, sp, #32
	stmdb	r4, {r0, r1, r2, r3}
	cbz	r6, .L31
	cmp	ip, r6
	bcc	.L31
	cmp	r7, #512
	beq	.L22
	ldr	r3, .L36+12
	cmp	r6, r3
	bls	.L32
	ldr	r3, .L36+16
	cmp	r6, r3
	bls	.L33
	cmp	r6, lr
	bls	.L34
.L31:
	movs	r0, #1
	b	.L21
.L22:
	movs	r3, #0
.L26:
	ldr	r2, [r5], #4
	cmp	r2, r6
	bcc	.L24
.L23:
	add	r2, sp, #32
	add	r3, r2, r3, lsl #2
	ldr	r2, .L36+20
	ldr	r0, [r3, #-16]
	ldr	r3, [r2]
	bic	r3, r3, #7
	orrs	r3, r3, r0
	str	r3, [r2]
	ldr	r3, [r2]
	and	r3, r3, #7
	cmp	r0, r3
	itt	ne
	ldrne	r3, [r2]
	andne	r3, r3, #7
	subs	r0, r0, r3
	it	ne
	movne	r0, #1
.L21:
	add	sp, sp, #36
	@ sp needed
	pop	{r4, r5, r6, r7, pc}
.L24:
	adds	r3, r3, #1
	cmp	r3, #4
	bne	.L26
	b	.L31
.L32:
	movs	r3, #0
	b	.L23
.L33:
	movs	r3, #1
	b	.L23
.L34:
	movs	r3, #2
	b	.L23
.L37:
	.align	2
.L36:
	.word	1476396032
	.word	.LANCHOR0
	.word	64000000
	.word	6000000
	.word	12000000
	.word	1476411392
	.word	16000000
	.size	LL_SetFlashLatency, .-LL_SetFlashLatency
	.section	.text.UTILS_EnablePLLAndSwitchSystem,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	UTILS_EnablePLLAndSwitchSystem, %function
UTILS_EnablePLLAndSwitchSystem:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, r6, r7, r8, r9, r10, fp, lr}
	ldr	r3, [r1, #8]
	ldr	r9, .L55
	ldr	r10, .L55+4
	lsr	fp, r3, #4
	ubfx	r3, r3, #4, #4
	mov	r8, r0
	ldr	r5, [r9, r3, lsl #2]
	udiv	r5, r0, r5
	mov	r3, #1476395008
	mov	r4, r1
	ldr	r2, [r3, #8]
	ldr	r3, [r3, #264]
	ubfx	r2, r2, #4, #4
	and	r3, r3, #15
	ldr	r6, [r9, r2, lsl #2]
	ldr	r2, [r10]
	ldr	r3, [r9, r3, lsl #2]
	muls	r6, r2, r6
	udiv	r6, r6, r3
	cmp	r5, r6
	bhi	.L39
.L41:
	mov	r3, #1476395008
	ldr	r2, [r3]
	orr	r2, r2, #16777216
	str	r2, [r3]
	ldr	r2, [r3, #12]
	orr	r2, r2, #268435456
	str	r2, [r3, #12]
.L40:
	ldr	r2, [r3]
	lsls	r2, r2, #6
	bpl	.L40
	ldr	r2, [r3, #8]
	ldr	r7, [r4]
	bic	r2, r2, #240
	orrs	r2, r2, r7
	str	r2, [r3, #8]
	ldr	r1, [r3, #264]
	ldr	r2, [r4, #4]
	bic	r1, r1, #240
	orrs	r2, r2, r1
	str	r2, [r3, #264]
	ldr	r2, [r3, #264]
	bic	r2, r2, #15
	orr	r2, r2, fp
	str	r2, [r3, #264]
	ldr	r2, [r3, #8]
	orr	r2, r2, #3
	str	r2, [r3, #8]
	mov	r2, #1476395008
.L43:
	ldr	r3, [r2, #8]
	and	r3, r3, #12
	cmp	r3, #12
	bne	.L43
	ldr	r1, [r2, #8]
	ldr	r3, [r4, #12]
	bic	r1, r1, #1792
	orrs	r3, r3, r1
	str	r3, [r2, #8]
	ldr	r3, [r2, #8]
	ldr	r1, [r4, #16]
	bic	r3, r3, #14336
	orrs	r3, r3, r1
	cmp	r5, r6
	str	r3, [r2, #8]
	bcc	.L44
.L45:
	ubfx	r7, r7, #4, #4
	movs	r0, #0
	ldr	r3, [r9, r7, lsl #2]
	udiv	r3, r8, r3
	str	r3, [r10]
	b	.L42
.L39:
	mov	r0, r5
	bl	LL_SetFlashLatency
	cmp	r0, #0
	beq	.L41
.L42:
	pop	{r3, r4, r5, r6, r7, r8, r9, r10, fp, pc}
.L44:
	mov	r0, r5
	bl	LL_SetFlashLatency
	cmp	r0, #0
	bne	.L42
	b	.L45
.L56:
	.align	2
.L55:
	.word	AHBPrescTable
	.word	SystemCoreClock
	.size	UTILS_EnablePLLAndSwitchSystem, .-UTILS_EnablePLLAndSwitchSystem
	.section	.text.LL_PLL_ConfigSystemClock_MSI,"ax",%progbits
	.align	1
	.global	LL_PLL_ConfigSystemClock_MSI
	.syntax unified
	.thumb
	.thumb_func
	.type	LL_PLL_ConfigSystemClock_MSI, %function
LL_PLL_ConfigSystemClock_MSI:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, lr}
	mov	r4, r0
	mov	r5, r1
	bl	UTILS_PLL_IsBusy
	cmp	r0, #0
	bne	.L59
	mov	r3, #1476395008
	ldr	r3, [r3]
	and	r3, r3, #240
	cmp	r3, #176
	mov	r2, r3
	it	cs
	movcs	r2, #176
	cmp	r3, #48
	beq	.L59
	bic	r1, r2, #16
	bhi	.L61
	cmp	r1, #0
	beq	.L59
	cmp	r3, #32
.L80:
	beq	.L59
	ldr	r3, .L81
	lsrs	r2, r2, #4
	mov	r1, r4
	ldr	r0, [r3, r2, lsl #2]
	ldr	r2, .L81+4
	bl	UTILS_GetPLLOutputFrequency
	ldr	r3, [r5, #4]
	ubfx	r3, r3, #4, #4
	ldr	r3, [r2, r3, lsl #2]
	ldr	r2, .L81+8
	udiv	r3, r0, r3
	cmp	r3, r2
	bhi	.L59
	mov	r3, #1476395008
	ldr	r2, [r3]
	lsls	r1, r2, #30
	bmi	.L64
	ldr	r2, [r3]
	orr	r2, r2, #1
	str	r2, [r3]
.L65:
	ldr	r2, [r3]
	lsls	r2, r2, #30
	bpl	.L65
.L64:
	mov	r2, #1476395008
	ldr	r3, .L81+12
	ldr	r6, [r2, #12]
	ldr	r1, [r4, #4]
	ands	r3, r3, r6
	orr	r3, r3, r1, lsl #8
	ldr	r1, [r4]
	orrs	r3, r3, r1
	ldr	r1, [r4, #8]
	orrs	r3, r3, r1
	orr	r3, r3, #1
	mov	r1, r5
	str	r3, [r2, #12]
	pop	{r4, r5, r6, lr}
	b	UTILS_EnablePLLAndSwitchSystem
.L61:
	cmp	r1, #64
	b	.L80
.L59:
	movs	r0, #1
	pop	{r4, r5, r6, pc}
.L82:
	.align	2
.L81:
	.word	MSIRangeTable
	.word	AHBPrescTable
	.word	32000000
	.word	536838284
	.size	LL_PLL_ConfigSystemClock_MSI, .-LL_PLL_ConfigSystemClock_MSI
	.section	.text.LL_PLL_ConfigSystemClock_HSI,"ax",%progbits
	.align	1
	.global	LL_PLL_ConfigSystemClock_HSI
	.syntax unified
	.thumb
	.thumb_func
	.type	LL_PLL_ConfigSystemClock_HSI, %function
LL_PLL_ConfigSystemClock_HSI:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, lr}
	mov	r4, r0
	mov	r5, r1
	bl	UTILS_PLL_IsBusy
	cbnz	r0, .L85
	ldr	r0, .L91
	ldr	r2, .L91+4
	mov	r1, r4
	bl	UTILS_GetPLLOutputFrequency
	ldr	r3, [r5, #4]
	ubfx	r3, r3, #4, #4
	ldr	r3, [r2, r3, lsl #2]
	ldr	r2, .L91+8
	udiv	r3, r0, r3
	cmp	r3, r2
	bhi	.L85
	mov	r3, #1476395008
	ldr	r2, [r3]
	lsls	r1, r2, #21
	bmi	.L87
	ldr	r2, [r3]
	orr	r2, r2, #256
	str	r2, [r3]
.L88:
	ldr	r2, [r3]
	lsls	r2, r2, #21
	bpl	.L88
.L87:
	mov	r2, #1476395008
	ldr	r3, .L91+12
	ldr	r6, [r2, #12]
	ldr	r1, [r4, #4]
	ands	r3, r3, r6
	orr	r3, r3, r1, lsl #8
	ldr	r1, [r4]
	orrs	r3, r3, r1
	ldr	r1, [r4, #8]
	orrs	r3, r3, r1
	orr	r3, r3, #2
	mov	r1, r5
	str	r3, [r2, #12]
	pop	{r4, r5, r6, lr}
	b	UTILS_EnablePLLAndSwitchSystem
.L85:
	movs	r0, #1
	pop	{r4, r5, r6, pc}
.L92:
	.align	2
.L91:
	.word	16000000
	.word	AHBPrescTable
	.word	32000000
	.word	536838284
	.size	LL_PLL_ConfigSystemClock_HSI, .-LL_PLL_ConfigSystemClock_HSI
	.section	.text.LL_PLL_ConfigSystemClock_HSE,"ax",%progbits
	.align	1
	.global	LL_PLL_ConfigSystemClock_HSE
	.syntax unified
	.thumb
	.thumb_func
	.type	LL_PLL_ConfigSystemClock_HSE, %function
LL_PLL_ConfigSystemClock_HSE:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, lr}
	mov	r4, r1
	mov	r5, r2
	bl	UTILS_PLL_IsBusy
	cbnz	r0, .L95
	ldr	r2, .L101
	mov	r0, r2
	bl	UTILS_GetPLLOutputFrequency
	ldr	r3, [r5, #4]
	ldr	r1, .L101+4
	ubfx	r3, r3, #4, #4
	ldr	r3, [r1, r3, lsl #2]
	udiv	r3, r0, r3
	cmp	r3, r2
	bhi	.L95
	mov	r3, #1476395008
	ldr	r2, [r3]
	lsls	r1, r2, #14
	bmi	.L97
	ldr	r2, [r3]
	orr	r2, r2, #65536
	str	r2, [r3]
.L98:
	ldr	r2, [r3]
	lsls	r2, r2, #14
	bpl	.L98
.L97:
	mov	r2, #1476395008
	ldr	r3, .L101+8
	ldr	r6, [r2, #12]
	ldr	r1, [r4, #4]
	ands	r3, r3, r6
	orr	r3, r3, r1, lsl #8
	ldr	r1, [r4]
	orrs	r3, r3, r1
	ldr	r1, [r4, #8]
	orrs	r3, r3, r1
	orr	r3, r3, #3
	mov	r1, r5
	str	r3, [r2, #12]
	pop	{r4, r5, r6, lr}
	b	UTILS_EnablePLLAndSwitchSystem
.L95:
	movs	r0, #1
	pop	{r4, r5, r6, pc}
.L102:
	.align	2
.L101:
	.word	32000000
	.word	AHBPrescTable
	.word	536838284
	.size	LL_PLL_ConfigSystemClock_HSE, .-LL_PLL_ConfigSystemClock_HSE
	.section	.rodata
	.align	2
	.set	.LANCHOR0,. + 0
.LC0:
	.word	18000000
	.word	36000000
	.word	54000000
	.word	64000000
.LC2:
	.word	0
	.word	1
	.word	2
	.word	3
