@ Main firmware build of lib/stm32wb_hal/Src/stm32wbxx_ll_rtc.c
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
	.file	"stm32wbxx_ll_rtc.c"
	.text
	.section	.text.LL_RTC_StructInit,"ax",%progbits
	.align	1
	.global	LL_RTC_StructInit
	.syntax unified
	.thumb
	.thumb_func
	.type	LL_RTC_StructInit, %function
LL_RTC_StructInit:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	movs	r3, #127
	movs	r2, #0
	strd	r2, r3, [r0]
	movs	r3, #255
	str	r3, [r0, #8]
	bx	lr
	.size	LL_RTC_StructInit, .-LL_RTC_StructInit
	.section	.text.LL_RTC_TIME_StructInit,"ax",%progbits
	.align	1
	.global	LL_RTC_TIME_StructInit
	.syntax unified
	.thumb
	.thumb_func
	.type	LL_RTC_TIME_StructInit, %function
LL_RTC_TIME_StructInit:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	movs	r3, #0
	str	r3, [r0]
	strh	r3, [r0, #4]	@ movhi
	strb	r3, [r0, #6]
	bx	lr
	.size	LL_RTC_TIME_StructInit, .-LL_RTC_TIME_StructInit
	.section	.text.LL_RTC_DATE_StructInit,"ax",%progbits
	.align	1
	.global	LL_RTC_DATE_StructInit
	.syntax unified
	.thumb
	.thumb_func
	.type	LL_RTC_DATE_StructInit, %function
LL_RTC_DATE_StructInit:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	movs	r3, #1
	strb	r3, [r0]
	strb	r3, [r0, #2]
	strb	r3, [r0, #1]
	movs	r3, #0
	strb	r3, [r0, #3]
	bx	lr
	.size	LL_RTC_DATE_StructInit, .-LL_RTC_DATE_StructInit
	.section	.text.LL_RTC_ALMA_Init,"ax",%progbits
	.align	1
	.global	LL_RTC_ALMA_Init
	.syntax unified
	.thumb
	.thumb_func
	.type	LL_RTC_ALMA_Init, %function
LL_RTC_ALMA_Init:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	ldr	r3, [r0, #8]
	lsls	r3, r3, #25
	push	{r4, r5, r6, r7, lr}
	itt	pl
	movpl	r3, #0
	strpl	r3, [r2]
	movs	r3, #202
	str	r3, [r0, #36]
	movs	r3, #83
	str	r3, [r0, #36]
	ldr	r3, [r2, #12]
	ldrb	r4, [r2, #16]	@ zero_extendqisi2
	ldr	r7, [r2]
	cmp	r3, #0
	bne	.L8
	ldr	r3, [r0, #28]
	bic	r3, r3, #1073741824
	str	r3, [r0, #28]
	cbz	r1, .L9
	ldr	r3, [r0, #28]
	bic	r3, r3, #1056964608
	orr	r3, r3, r4, lsl #24
	str	r3, [r0, #28]
.L10:
	ldrb	r3, [r2, #6]	@ zero_extendqisi2
	ldrb	r4, [r2, #4]	@ zero_extendqisi2
	ldr	r1, [r0, #28]
	orrs	r3, r3, r7
	orr	r3, r3, r4, lsl #16
	ldrb	r4, [r2, #5]	@ zero_extendqisi2
	bic	r1, r1, #8323199
	orr	r3, r3, r4, lsl #8
	bic	r1, r1, #32512
	orrs	r3, r3, r1
.L20:
	str	r3, [r0, #28]
	ldr	r3, [r0, #28]
	ldr	r2, [r2, #8]
	and	r3, r3, #2139062143
	orrs	r3, r3, r2
	str	r3, [r0, #28]
	movs	r3, #255
	str	r3, [r0, #36]
	movs	r0, #0
	pop	{r4, r5, r6, r7, pc}
.L9:
	ldr	r1, [r0, #28]
	movs	r3, #10
	udiv	r5, r4, r3
	mls	r3, r3, r5, r4
	orr	r3, r3, r5, lsl #4
	bic	r1, r1, #1056964608
	orr	r3, r1, r3, lsl #24
	str	r3, [r0, #28]
.L11:
	ldrb	r3, [r2, #6]	@ zero_extendqisi2
	ldr	r6, [r0, #28]
	ldrb	r4, [r2, #4]	@ zero_extendqisi2
	ldrb	r1, [r2, #5]	@ zero_extendqisi2
	movs	r5, #10
	bic	r6, r6, #8323199
	udiv	ip, r3, r5
	mls	r3, r5, ip, r3
	orr	r3, r3, ip, lsl #4
	bic	r6, r6, #32512
	orrs	r6, r6, r7
	uxtb	r3, r3
	orrs	r3, r3, r6
	udiv	r6, r4, r5
	mls	r4, r5, r6, r4
	orr	r4, r4, r6, lsl #4
	uxtb	r4, r4
	orr	r3, r3, r4, lsl #16
	udiv	r4, r1, r5
	mls	r1, r5, r4, r1
	orr	r1, r1, r4, lsl #4
	uxtb	r1, r1
	orr	r3, r3, r1, lsl #8
	b	.L20
.L8:
	ldr	r3, [r0, #28]
	orr	r3, r3, #1073741824
	str	r3, [r0, #28]
	ldr	r3, [r0, #28]
	bic	r3, r3, #251658240
	orr	r3, r3, r4, lsl #24
	str	r3, [r0, #28]
	cmp	r1, #0
	beq	.L11
	b	.L10
	.size	LL_RTC_ALMA_Init, .-LL_RTC_ALMA_Init
	.section	.text.LL_RTC_ALMB_Init,"ax",%progbits
	.align	1
	.global	LL_RTC_ALMB_Init
	.syntax unified
	.thumb
	.thumb_func
	.type	LL_RTC_ALMB_Init, %function
LL_RTC_ALMB_Init:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	ldr	r3, [r0, #8]
	lsls	r3, r3, #25
	push	{r4, r5, r6, r7, lr}
	itt	pl
	movpl	r3, #0
	strpl	r3, [r2]
	movs	r3, #202
	str	r3, [r0, #36]
	movs	r3, #83
	str	r3, [r0, #36]
	ldr	r3, [r2, #12]
	ldrb	r4, [r2, #16]	@ zero_extendqisi2
	ldr	r7, [r2]
	cmp	r3, #0
	bne	.L25
	ldr	r3, [r0, #32]
	bic	r3, r3, #1073741824
	str	r3, [r0, #32]
	cbz	r1, .L26
	ldr	r3, [r0, #32]
	bic	r3, r3, #1056964608
	orr	r3, r3, r4, lsl #24
	str	r3, [r0, #32]
.L27:
	ldrb	r3, [r2, #6]	@ zero_extendqisi2
	ldrb	r4, [r2, #4]	@ zero_extendqisi2
	ldr	r1, [r0, #32]
	orrs	r3, r3, r7
	orr	r3, r3, r4, lsl #16
	ldrb	r4, [r2, #5]	@ zero_extendqisi2
	bic	r1, r1, #8323199
	orr	r3, r3, r4, lsl #8
	bic	r1, r1, #32512
	orrs	r3, r3, r1
.L37:
	str	r3, [r0, #32]
	ldr	r3, [r0, #32]
	ldr	r2, [r2, #8]
	and	r3, r3, #2139062143
	orrs	r3, r3, r2
	str	r3, [r0, #32]
	movs	r3, #255
	str	r3, [r0, #36]
	movs	r0, #0
	pop	{r4, r5, r6, r7, pc}
.L26:
	ldr	r1, [r0, #32]
	movs	r3, #10
	udiv	r5, r4, r3
	mls	r3, r3, r5, r4
	orr	r3, r3, r5, lsl #4
	bic	r1, r1, #1056964608
	orr	r3, r1, r3, lsl #24
	str	r3, [r0, #32]
.L28:
	ldrb	r3, [r2, #6]	@ zero_extendqisi2
	ldr	r6, [r0, #32]
	ldrb	r4, [r2, #4]	@ zero_extendqisi2
	ldrb	r1, [r2, #5]	@ zero_extendqisi2
	movs	r5, #10
	bic	r6, r6, #8323199
	udiv	ip, r3, r5
	mls	r3, r5, ip, r3
	orr	r3, r3, ip, lsl #4
	bic	r6, r6, #32512
	orrs	r6, r6, r7
	uxtb	r3, r3
	orrs	r3, r3, r6
	udiv	r6, r4, r5
	mls	r4, r5, r6, r4
	orr	r4, r4, r6, lsl #4
	uxtb	r4, r4
	orr	r3, r3, r4, lsl #16
	udiv	r4, r1, r5
	mls	r1, r5, r4, r1
	orr	r1, r1, r4, lsl #4
	uxtb	r1, r1
	orr	r3, r3, r1, lsl #8
	b	.L37
.L25:
	ldr	r3, [r0, #32]
	orr	r3, r3, #1073741824
	str	r3, [r0, #32]
	ldr	r3, [r0, #32]
	bic	r3, r3, #251658240
	orr	r3, r3, r4, lsl #24
	str	r3, [r0, #32]
	cmp	r1, #0
	beq	.L28
	b	.L27
	.size	LL_RTC_ALMB_Init, .-LL_RTC_ALMB_Init
	.section	.text.LL_RTC_ALMA_StructInit,"ax",%progbits
	.align	1
	.global	LL_RTC_ALMA_StructInit
	.syntax unified
	.thumb
	.thumb_func
	.type	LL_RTC_ALMA_StructInit, %function
LL_RTC_ALMA_StructInit:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	movs	r3, #0
	movs	r2, #1
	str	r3, [r0]
	strh	r3, [r0, #4]	@ movhi
	strb	r3, [r0, #6]
	str	r3, [r0, #12]
	strb	r2, [r0, #16]
	str	r3, [r0, #8]
	bx	lr
	.size	LL_RTC_ALMA_StructInit, .-LL_RTC_ALMA_StructInit
	.section	.text.LL_RTC_ALMB_StructInit,"ax",%progbits
	.align	1
	.global	LL_RTC_ALMB_StructInit
	.syntax unified
	.thumb
	.thumb_func
	.type	LL_RTC_ALMB_StructInit, %function
LL_RTC_ALMB_StructInit:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	b	LL_RTC_ALMA_StructInit
	.size	LL_RTC_ALMB_StructInit, .-LL_RTC_ALMB_StructInit
	.section	.text.LL_RTC_EnterInitMode,"ax",%progbits
	.align	1
	.global	LL_RTC_EnterInitMode
	.syntax unified
	.thumb
	.thumb_func
	.type	LL_RTC_EnterInitMode, %function
LL_RTC_EnterInitMode:
	@ args = 0, pretend = 0, frame = 8
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r4, lr}
	mov	r3, #1000
	str	r3, [sp, #4]
	mov	r2, r0
	ldr	r0, [r0, #12]
	ands	r0, r0, #64
	bne	.L46
	mov	r3, #-1
	str	r3, [r2, #12]
	ldr	r3, [r2, #12]
	mov	r1, #-536813568
	ubfx	r3, r3, #6, #1
.L42:
	ldr	r4, [sp, #4]
	cbz	r4, .L41
	cbz	r3, .L45
.L41:
	add	sp, sp, #8
	@ sp needed
	pop	{r4, pc}
.L45:
	ldr	r3, [r1, #16]
	lsls	r3, r3, #15
	ittt	mi
	ldrmi	r3, [sp, #4]
	addmi	r3, r3, #-1
	strmi	r3, [sp, #4]
	ldr	r3, [r2, #12]
	ldr	r4, [sp, #4]
	cmp	r4, #0
	ubfx	r3, r3, #6, #1
	it	eq
	moveq	r0, #1
	b	.L42
.L46:
	movs	r0, #0
	b	.L41
	.size	LL_RTC_EnterInitMode, .-LL_RTC_EnterInitMode
	.section	.text.LL_RTC_Init,"ax",%progbits
	.align	1
	.global	LL_RTC_Init
	.syntax unified
	.thumb
	.thumb_func
	.type	LL_RTC_Init, %function
LL_RTC_Init:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, lr}
	movs	r3, #202
	str	r3, [r0, #36]
	movs	r3, #83
	str	r3, [r0, #36]
	mov	r4, r0
	mov	r5, r1
	bl	LL_RTC_EnterInitMode
	cmp	r0, #1
	beq	.L55
	ldr	r3, [r4, #8]
	ldr	r2, [r5]
	bic	r3, r3, #64
	orrs	r3, r3, r2
	str	r3, [r4, #8]
	ldr	r3, [r4, #16]
	ldr	r2, [r5, #8]
	bic	r3, r3, #32640
	bic	r3, r3, #127
	orrs	r3, r3, r2
	str	r3, [r4, #16]
	ldr	r3, [r4, #16]
	ldr	r2, [r5, #4]
	bic	r3, r3, #8323072
	orr	r3, r3, r2, lsl #16
	str	r3, [r4, #16]
	mvn	r3, #128
	str	r3, [r4, #12]
	movs	r0, #0
.L55:
	movs	r3, #255
	str	r3, [r4, #36]
	pop	{r3, r4, r5, pc}
	.size	LL_RTC_Init, .-LL_RTC_Init
	.section	.text.LL_RTC_ExitInitMode,"ax",%progbits
	.align	1
	.global	LL_RTC_ExitInitMode
	.syntax unified
	.thumb
	.thumb_func
	.type	LL_RTC_ExitInitMode, %function
LL_RTC_ExitInitMode:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	mvn	r3, #128
	str	r3, [r0, #12]
	movs	r0, #0
	bx	lr
	.size	LL_RTC_ExitInitMode, .-LL_RTC_ExitInitMode
	.section	.text.LL_RTC_WaitForSynchro,"ax",%progbits
	.align	1
	.global	LL_RTC_WaitForSynchro
	.syntax unified
	.thumb
	.thumb_func
	.type	LL_RTC_WaitForSynchro, %function
LL_RTC_WaitForSynchro:
	@ args = 0, pretend = 0, frame = 8
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r4, lr}
	mov	r1, #1000
	str	r1, [sp, #4]
	ldr	r3, [r0, #12]
	and	r3, r3, #128
	orn	r3, r3, #160
	str	r3, [r0, #12]
	str	r1, [sp, #4]
	ldr	r3, [r0, #12]
	mov	r2, r0
	ubfx	r3, r3, #5, #1
	movs	r0, #0
	mov	r1, #-536813568
.L61:
	ldr	r4, [sp, #4]
	cbz	r4, .L71
	cbz	r3, .L65
.L71:
	add	sp, sp, #8
	@ sp needed
	pop	{r4, pc}
.L65:
	ldr	r3, [r1, #16]
	lsls	r3, r3, #15
	ittt	mi
	ldrmi	r3, [sp, #4]
	addmi	r3, r3, #-1
	strmi	r3, [sp, #4]
	ldr	r3, [r2, #12]
	ldr	r4, [sp, #4]
	cmp	r4, #0
	ubfx	r3, r3, #5, #1
	it	eq
	moveq	r0, #1
	b	.L61
	.size	LL_RTC_WaitForSynchro, .-LL_RTC_WaitForSynchro
	.section	.text.LL_RTC_DeInit,"ax",%progbits
	.align	1
	.global	LL_RTC_DeInit
	.syntax unified
	.thumb
	.thumb_func
	.type	LL_RTC_DeInit, %function
LL_RTC_DeInit:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	movs	r3, #202
	push	{r4, lr}
	str	r3, [r0, #36]
	movs	r3, #83
	str	r3, [r0, #36]
	mov	r4, r0
	bl	LL_RTC_EnterInitMode
	cmp	r0, #1
	beq	.L73
	movs	r3, #0
	movw	r2, #65535
	str	r3, [r4]
	str	r2, [r4, #20]
	movw	r2, #8449
	str	r2, [r4, #4]
	ldr	r2, [r4, #8]
	and	r2, r2, #7
	str	r2, [r4, #8]
	ldr	r2, .L77
	str	r2, [r4, #16]
	mov	r0, r4
	str	r3, [r4, #28]
	str	r3, [r4, #32]
	str	r3, [r4, #44]
	str	r3, [r4, #60]
	str	r3, [r4, #68]
	str	r3, [r4, #72]
	str	r3, [r4, #12]
	str	r3, [r4, #64]
	str	r3, [r4, #76]
	bl	LL_RTC_WaitForSynchro
.L73:
	movs	r3, #255
	str	r3, [r4, #36]
	pop	{r4, pc}
.L78:
	.align	2
.L77:
	.word	8323327
	.size	LL_RTC_DeInit, .-LL_RTC_DeInit
	.section	.text.LL_RTC_TIME_Init,"ax",%progbits
	.align	1
	.global	LL_RTC_TIME_Init
	.syntax unified
	.thumb
	.thumb_func
	.type	LL_RTC_TIME_Init, %function
LL_RTC_TIME_Init:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, r6, r7, lr}
	ldr	r3, [r0, #8]
	mov	r4, r0
	mov	r5, r2
	cbnz	r1, .L80
	ands	r3, r3, #64
	mov	r1, #202
	mov	r2, #83
	beq	.L81
.L93:
	str	r1, [r4, #36]
	str	r2, [r4, #36]
	bl	LL_RTC_EnterInitMode
	cmp	r0, #1
	bne	.L82
.L84:
	movs	r0, #1
.L83:
	movs	r3, #255
	str	r3, [r4, #36]
	pop	{r3, r4, r5, r6, r7, pc}
.L81:
	str	r3, [r5]
	b	.L93
.L80:
	ands	r3, r3, #64
	mov	r1, #202
	mov	r2, #83
	it	eq
	streq	r3, [r5]
	str	r1, [r0, #36]
	str	r2, [r0, #36]
	bl	LL_RTC_EnterInitMode
	cmp	r0, #1
	beq	.L84
	ldr	r1, [r5]
	ldrb	r3, [r5, #6]	@ zero_extendqisi2
	ldr	r2, [r4]
	orrs	r3, r3, r1
	ldrb	r1, [r5, #4]	@ zero_extendqisi2
	orr	r3, r3, r1, lsl #16
	ldrb	r1, [r5, #5]	@ zero_extendqisi2
	bic	r2, r2, #8323199
	orr	r3, r3, r1, lsl #8
	bic	r2, r2, #32512
	orrs	r3, r3, r2
.L95:
	str	r3, [r4]
	mvn	r3, #128
	str	r3, [r4, #12]
	ldr	r3, [r4, #8]
	lsls	r3, r3, #26
	bmi	.L88
	mov	r0, r4
	bl	LL_RTC_WaitForSynchro
	b	.L83
.L82:
	ldr	r6, [r4]
	ldrb	r3, [r5, #6]	@ zero_extendqisi2
	ldrb	r1, [r5, #4]	@ zero_extendqisi2
	ldrb	r2, [r5, #5]	@ zero_extendqisi2
	ldr	r5, [r5]
	movs	r0, #10
	bic	r6, r6, #8323199
	udiv	r7, r3, r0
	bic	r6, r6, #32512
	mls	r3, r0, r7, r3
	orrs	r6, r6, r5
	orr	r3, r3, r7, lsl #4
	udiv	r5, r1, r0
	mls	r1, r0, r5, r1
	uxtb	r3, r3
	orr	r1, r1, r5, lsl #4
	uxtb	r1, r1
	orrs	r3, r3, r6
	orr	r3, r3, r1, lsl #16
	udiv	r1, r2, r0
	mls	r2, r0, r1, r2
	orr	r2, r2, r1, lsl #4
	uxtb	r2, r2
	orr	r3, r3, r2, lsl #8
	b	.L95
.L88:
	movs	r0, #0
	b	.L83
	.size	LL_RTC_TIME_Init, .-LL_RTC_TIME_Init
	.section	.text.LL_RTC_DATE_Init,"ax",%progbits
	.align	1
	.global	LL_RTC_DATE_Init
	.syntax unified
	.thumb
	.thumb_func
	.type	LL_RTC_DATE_Init, %function
LL_RTC_DATE_Init:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, r6, r7, lr}
	mov	r4, r0
	mov	r5, r2
	cbnz	r1, .L97
	ldrb	r3, [r2, #1]	@ zero_extendqisi2
	tst	r3, #16
	mov	r2, #202
	bne	.L98
.L108:
	movs	r3, #83
	str	r2, [r4, #36]
	str	r3, [r4, #36]
	bl	LL_RTC_EnterInitMode
	cmp	r0, #1
	bne	.L99
.L101:
	movs	r0, #1
.L100:
	movs	r3, #255
	str	r3, [r4, #36]
	pop	{r3, r4, r5, r6, r7, pc}
.L98:
	bic	r3, r3, #16
	adds	r3, r3, #10
	strb	r3, [r5, #1]
	b	.L108
.L97:
	movs	r3, #202
	str	r3, [r0, #36]
	movs	r3, #83
	str	r3, [r0, #36]
	bl	LL_RTC_EnterInitMode
	cmp	r0, #1
	beq	.L101
	ldr	r1, [r4, #4]
	ldr	r2, .L110
	ldrb	r3, [r5, #2]	@ zero_extendqisi2
	ands	r2, r2, r1
	orrs	r3, r3, r2
	ldrb	r2, [r5]	@ zero_extendqisi2
	orr	r3, r3, r2, lsl #13
	ldrb	r2, [r5, #3]	@ zero_extendqisi2
	orr	r3, r3, r2, lsl #16
	ldrb	r2, [r5, #1]	@ zero_extendqisi2
.L109:
	orr	r3, r3, r2, lsl #8
	str	r3, [r4, #4]
	mvn	r3, #128
	str	r3, [r4, #12]
	ldr	r3, [r4, #8]
	lsls	r3, r3, #26
	bmi	.L103
	mov	r0, r4
	bl	LL_RTC_WaitForSynchro
	b	.L100
.L99:
	ldrb	r3, [r5, #2]	@ zero_extendqisi2
	ldrb	r2, [r5, #1]	@ zero_extendqisi2
	ldrb	r1, [r5, #3]	@ zero_extendqisi2
	ldr	r7, [r4, #4]
	movs	r0, #10
	udiv	r6, r3, r0
	mls	r3, r0, r6, r3
	orr	r3, r3, r6, lsl #4
	ldrb	r6, [r5]	@ zero_extendqisi2
	ldr	r5, .L110
	ands	r5, r5, r7
	orr	r5, r5, r6, lsl #13
	uxtb	r3, r3
	orrs	r3, r3, r5
	udiv	r5, r1, r0
	mls	r1, r0, r5, r1
	orr	r1, r1, r5, lsl #4
	uxtb	r1, r1
	orr	r3, r3, r1, lsl #16
	udiv	r1, r2, r0
	mls	r2, r0, r1, r2
	orr	r2, r2, r1, lsl #4
	uxtb	r2, r2
	b	.L109
.L103:
	movs	r0, #0
	b	.L100
.L111:
	.align	2
.L110:
	.word	-16777024
	.size	LL_RTC_DATE_Init, .-LL_RTC_DATE_Init
