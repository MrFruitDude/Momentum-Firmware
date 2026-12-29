@ Main firmware build of lib/FreeRTOS-Kernel/event_groups.c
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
	.file	"event_groups.c"
	.text
	.section	.text.xEventGroupCreateStatic,"ax",%progbits
	.align	1
	.global	xEventGroupCreateStatic
	.syntax unified
	.thumb
	.thumb_func
	.type	xEventGroupCreateStatic, %function
xEventGroupCreateStatic:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	mov	r4, r0
	cbz	r0, .L2
	movs	r3, #0
	str	r3, [r0], #4
	bl	vListInitialise
	movs	r3, #1
	strb	r3, [r4, #28]
.L2:
	mov	r0, r4
	pop	{r4, pc}
	.size	xEventGroupCreateStatic, .-xEventGroupCreateStatic
	.section	.text.xEventGroupCreate,"ax",%progbits
	.align	1
	.global	xEventGroupCreate
	.syntax unified
	.thumb
	.thumb_func
	.type	xEventGroupCreate, %function
xEventGroupCreate:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, lr}
	movs	r0, #32
	bl	pvPortMalloc
	mov	r4, r0
	cbz	r0, .L6
	movs	r5, #0
	str	r5, [r0], #4
	bl	vListInitialise
	strb	r5, [r4, #28]
.L6:
	mov	r0, r4
	pop	{r3, r4, r5, pc}
	.size	xEventGroupCreate, .-xEventGroupCreate
	.section	.text.xEventGroupWaitBits,"ax",%progbits
	.align	1
	.global	xEventGroupWaitBits
	.syntax unified
	.thumb
	.thumb_func
	.type	xEventGroupWaitBits, %function
xEventGroupWaitBits:
	@ args = 4, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, r6, r7, r8, r9, lr}
	mov	r6, r0
	mov	r4, r1
	mov	r8, r3
	ldr	r9, [sp, #32]
	mov	r7, r2
	bl	vTaskSuspendAll
	ldr	r5, [r6]
	and	r3, r5, r4
	cmp	r8, #0
	bne	.L12
	cbnz	r3, .L13
	cmp	r9, #0
	beq	.L14
	subs	r1, r7, #0
	it	ne
	movne	r1, #1
	lsls	r1, r1, #24
.L15:
	mov	r2, r9
	orrs	r1, r1, r4
	adds	r0, r6, #4
	bl	vTaskPlaceOnUnorderedEventList
	bl	xTaskResumeAll
	cbz	r0, .L18
.L19:
	bl	uxTaskResetEventItemValue
	lsls	r3, r0, #6
	mov	r5, r0
	bmi	.L21
	bl	vPortEnterCritical
	ldr	r5, [r6]
	and	r3, r4, r5
	cmp	r8, #0
	bne	.L22
	cbnz	r3, .L23
.L24:
	bl	vPortExitCritical
.L21:
	bic	r5, r5, #-16777216
	b	.L11
.L12:
	cmp	r3, r4
	beq	.L13
	cmp	r9, #0
	beq	.L14
	subs	r1, r7, #0
	it	ne
	movne	r1, #1
	lsls	r1, r1, #24
	orr	r1, r1, #67108864
	b	.L15
.L13:
	cbnz	r7, .L16
.L14:
	bl	xTaskResumeAll
.L11:
	mov	r0, r5
	pop	{r3, r4, r5, r6, r7, r8, r9, pc}
.L16:
	bic	r4, r5, r4
	str	r4, [r6]
	b	.L14
.L18:
	mov	r3, #-536813568
	mov	r2, #268435456
	str	r2, [r3, #3332]
	.syntax unified
	dsb
	isb
	.thumb
	.syntax unified
	b	.L19
.L22:
	cmp	r4, r3
	bne	.L24
.L23:
	cmp	r7, #0
	beq	.L24
	bic	r4, r5, r4
	str	r4, [r6]
	b	.L24
	.size	xEventGroupWaitBits, .-xEventGroupWaitBits
	.section	.text.xEventGroupClearBits,"ax",%progbits
	.align	1
	.global	xEventGroupClearBits
	.syntax unified
	.thumb
	.thumb_func
	.type	xEventGroupClearBits, %function
xEventGroupClearBits:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, lr}
	mov	r5, r0
	mov	r4, r1
	bl	vPortEnterCritical
	ldr	r6, [r5]
	bic	r4, r6, r4
	str	r4, [r5]
	bl	vPortExitCritical
	mov	r0, r6
	pop	{r4, r5, r6, pc}
	.size	xEventGroupClearBits, .-xEventGroupClearBits
	.section	.text.vEventGroupClearBitsCallback,"ax",%progbits
	.align	1
	.global	vEventGroupClearBitsCallback
	.syntax unified
	.thumb
	.thumb_func
	.type	vEventGroupClearBitsCallback, %function
vEventGroupClearBitsCallback:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	b	xEventGroupClearBits
	.size	vEventGroupClearBitsCallback, .-vEventGroupClearBitsCallback
	.section	.text.xEventGroupClearBitsFromISR,"ax",%progbits
	.align	1
	.global	xEventGroupClearBitsFromISR
	.syntax unified
	.thumb
	.thumb_func
	.type	xEventGroupClearBitsFromISR, %function
xEventGroupClearBitsFromISR:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	mov	r2, r1
	movs	r3, #0
	mov	r1, r0
	ldr	r0, .L37
	b	xTimerPendFunctionCallFromISR
.L38:
	.align	2
.L37:
	.word	vEventGroupClearBitsCallback
	.size	xEventGroupClearBitsFromISR, .-xEventGroupClearBitsFromISR
	.section	.text.xEventGroupGetBitsFromISR,"ax",%progbits
	.align	1
	.global	xEventGroupGetBitsFromISR
	.syntax unified
	.thumb
	.thumb_func
	.type	xEventGroupGetBitsFromISR, %function
xEventGroupGetBitsFromISR:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	.syntax unified
		mrs r3, basepri											
	mov r2, #80												
	msr basepri, r2											
	isb														
	dsb														

	.thumb
	.syntax unified
	ldr	r0, [r0]
	.syntax unified
		msr basepri, r3	
	.thumb
	.syntax unified
	bx	lr
	.size	xEventGroupGetBitsFromISR, .-xEventGroupGetBitsFromISR
	.section	.text.xEventGroupSetBits,"ax",%progbits
	.align	1
	.global	xEventGroupSetBits
	.syntax unified
	.thumb
	.thumb_func
	.type	xEventGroupSetBits, %function
xEventGroupSetBits:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, r8, lr}
	mov	r4, r0
	mov	r5, r1
	add	r6, r0, #12
	bl	vTaskSuspendAll
	ldr	r3, [r4]
	ldr	r0, [r4, #16]
	orrs	r3, r3, r5
	str	r3, [r4]
	movs	r5, #0
.L41:
	cmp	r0, r6
	ldr	r1, [r4]
	bne	.L46
	bic	r1, r1, r5
	str	r1, [r4]
	bl	xTaskResumeAll
	ldr	r0, [r4]
	pop	{r4, r5, r6, r7, r8, pc}
.L46:
	ldrd	r2, r8, [r0]
	bic	r3, r2, #-16777216
	tst	r2, #67108864
	and	r7, r3, r1
	bne	.L42
	cbnz	r7, .L43
.L44:
	mov	r0, r8
	b	.L41
.L42:
	cmp	r3, r7
	bne	.L44
.L43:
	lsls	r2, r2, #7
	orr	r1, r1, #33554432
	it	mi
	orrmi	r5, r5, r3
	bl	vTaskRemoveFromUnorderedEventList
	b	.L44
	.size	xEventGroupSetBits, .-xEventGroupSetBits
	.section	.text.xEventGroupSync,"ax",%progbits
	.align	1
	.global	xEventGroupSync
	.syntax unified
	.thumb
	.thumb_func
	.type	xEventGroupSync, %function
xEventGroupSync:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, r8, lr}
	mov	r5, r0
	mov	r6, r2
	mov	r8, r1
	mov	r7, r3
	bl	vTaskSuspendAll
	ldr	r4, [r5]
	mov	r1, r8
	orr	r4, r4, r8
	mov	r0, r5
	bl	xEventGroupSetBits
	bics	r3, r6, r4
	and	r2, r4, r6
	bne	.L51
	ldr	r3, [r5]
	bic	r3, r3, r2
	str	r3, [r5]
.L58:
	bl	xTaskResumeAll
.L50:
	mov	r0, r4
	pop	{r4, r5, r6, r7, r8, pc}
.L51:
	cbz	r7, .L53
	mov	r2, r7
	orr	r1, r6, #83886080
	adds	r0, r5, #4
	bl	vTaskPlaceOnUnorderedEventList
	bl	xTaskResumeAll
	cbz	r0, .L54
.L55:
	bl	uxTaskResetEventItemValue
	lsls	r3, r0, #6
	mov	r4, r0
	bmi	.L56
	bl	vPortEnterCritical
	ldr	r4, [r5]
	bics	r3, r6, r4
	itt	eq
	biceq	r6, r4, r6
	streq	r6, [r5]
	bl	vPortExitCritical
.L56:
	bic	r4, r4, #-16777216
	b	.L50
.L53:
	ldr	r4, [r5]
	b	.L58
.L54:
	mov	r3, #-536813568
	mov	r2, #268435456
	str	r2, [r3, #3332]
	.syntax unified
	dsb
	isb
	.thumb
	.syntax unified
	b	.L55
	.size	xEventGroupSync, .-xEventGroupSync
	.section	.text.vEventGroupSetBitsCallback,"ax",%progbits
	.align	1
	.global	vEventGroupSetBitsCallback
	.syntax unified
	.thumb
	.thumb_func
	.type	vEventGroupSetBitsCallback, %function
vEventGroupSetBitsCallback:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	b	xEventGroupSetBits
	.size	vEventGroupSetBitsCallback, .-vEventGroupSetBitsCallback
	.section	.text.vEventGroupDelete,"ax",%progbits
	.align	1
	.global	vEventGroupDelete
	.syntax unified
	.thumb
	.thumb_func
	.type	vEventGroupDelete, %function
vEventGroupDelete:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	mov	r4, r0
	bl	vTaskSuspendAll
.L61:
	ldr	r3, [r4, #4]
	cbnz	r3, .L62
	bl	xTaskResumeAll
	ldrb	r3, [r4, #28]	@ zero_extendqisi2
	cbnz	r3, .L60
	mov	r0, r4
	pop	{r4, lr}
	b	vPortFree
.L62:
	ldr	r0, [r4, #16]
	mov	r1, #33554432
	bl	vTaskRemoveFromUnorderedEventList
	b	.L61
.L60:
	pop	{r4, pc}
	.size	vEventGroupDelete, .-vEventGroupDelete
	.section	.text.xEventGroupSetBitsFromISR,"ax",%progbits
	.align	1
	.global	xEventGroupSetBitsFromISR
	.syntax unified
	.thumb
	.thumb_func
	.type	xEventGroupSetBitsFromISR, %function
xEventGroupSetBitsFromISR:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	mov	r3, r2
	mov	r2, r1
	mov	r1, r0
	ldr	r0, .L65
	b	xTimerPendFunctionCallFromISR
.L66:
	.align	2
.L65:
	.word	vEventGroupSetBitsCallback
	.size	xEventGroupSetBitsFromISR, .-xEventGroupSetBitsFromISR
	.section	.text.uxEventGroupGetNumber,"ax",%progbits
	.align	1
	.global	uxEventGroupGetNumber
	.syntax unified
	.thumb
	.thumb_func
	.type	uxEventGroupGetNumber, %function
uxEventGroupGetNumber:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	cbz	r0, .L67
	ldr	r0, [r0, #24]
.L67:
	bx	lr
	.size	uxEventGroupGetNumber, .-uxEventGroupGetNumber
	.section	.text.vEventGroupSetNumber,"ax",%progbits
	.align	1
	.global	vEventGroupSetNumber
	.syntax unified
	.thumb
	.thumb_func
	.type	vEventGroupSetNumber, %function
vEventGroupSetNumber:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	str	r1, [r0, #24]
	bx	lr
	.size	vEventGroupSetNumber, .-vEventGroupSetNumber
