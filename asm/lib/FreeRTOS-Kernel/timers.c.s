@ Main firmware build of lib/FreeRTOS-Kernel/timers.c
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
	.file	"timers.c"
	.text
	.section	.text.prvInsertTimerInActiveList,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	prvInsertTimerInActiveList, %function
prvInsertTimerInActiveList:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	cmp	r1, r2
	push	{r3, lr}
	str	r1, [r0, #4]
	str	r0, [r0, #16]
	bhi	.L2
	subs	r2, r2, r3
	ldr	r3, [r0, #24]
	cmp	r2, r3
	bcs	.L7
	ldr	r3, .L9
	adds	r1, r0, #4
.L8:
	ldr	r0, [r3]
	bl	vListInsert
	movs	r0, #0
.L1:
	pop	{r3, pc}
.L2:
	cmp	r2, r3
	bcs	.L5
	cmp	r1, r3
	bcs	.L7
.L5:
	ldr	r3, .L9+4
	adds	r1, r0, #4
	b	.L8
.L7:
	movs	r0, #1
	b	.L1
.L10:
	.align	2
.L9:
	.word	pxOverflowTimerList
	.word	pxCurrentTimerList
	.size	prvInsertTimerInActiveList, .-prvInsertTimerInActiveList
	.section	.text.prvReloadTimer,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	prvReloadTimer, %function
prvReloadTimer:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, lr}
	mov	r4, r0
	mov	r5, r1
	mov	r6, r2
.L12:
	ldr	r1, [r4, #24]
	mov	r3, r5
	mov	r2, r6
	add	r1, r1, r5
	mov	r0, r4
	bl	prvInsertTimerInActiveList
	cbnz	r0, .L13
	pop	{r4, r5, r6, pc}
.L13:
	ldr	r3, [r4, #24]
	mov	r0, r4
	add	r5, r5, r3
	ldr	r3, [r4, #32]
	blx	r3
	b	.L12
	.size	prvReloadTimer, .-prvReloadTimer
	.section	.text.prvProcessExpiredTimer,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	prvProcessExpiredTimer, %function
prvProcessExpiredTimer:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	ldr	r3, .L17
	ldr	r3, [r3]
	ldr	r3, [r3, #12]
	push	{r4, r5, r6, lr}
	ldr	r4, [r3, #12]
	mov	r5, r0
	adds	r0, r4, #4
	mov	r6, r1
	bl	uxListRemove
	ldrb	r3, [r4, #40]	@ zero_extendqisi2
	lsls	r2, r3, #29
	bpl	.L15
	mov	r2, r6
	mov	r1, r5
	mov	r0, r4
	bl	prvReloadTimer
.L16:
	ldr	r3, [r4, #32]
	mov	r0, r4
	pop	{r4, r5, r6, lr}
	bx	r3	@ indirect register sibling call
.L15:
	bic	r3, r3, #1
	strb	r3, [r4, #40]
	b	.L16
.L18:
	.align	2
.L17:
	.word	pxCurrentTimerList
	.size	prvProcessExpiredTimer, .-prvProcessExpiredTimer
	.section	.text.prvSampleTimeNow,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	prvSampleTimeNow, %function
prvSampleTimeNow:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, r6, r7, lr}
	ldr	r6, .L25
	mov	r5, r0
	bl	xTaskGetTickCount
	ldr	r3, [r6]
	cmp	r3, r0
	mov	r4, r0
	bls	.L24
	ldr	r7, .L25+4
.L20:
	ldr	r3, [r7]
	ldr	r2, [r3]
	cbnz	r2, .L22
	ldr	r2, .L25+8
	ldr	r1, [r2]
	str	r1, [r7]
	str	r3, [r2]
	movs	r3, #1
	b	.L21
.L24:
	movs	r3, #0
.L21:
	str	r3, [r5]
	str	r4, [r6]
	mov	r0, r4
	pop	{r3, r4, r5, r6, r7, pc}
.L22:
	ldr	r3, [r3, #12]
	mov	r1, #-1
	ldr	r0, [r3]
	bl	prvProcessExpiredTimer
	b	.L20
.L26:
	.align	2
.L25:
	.word	xLastTime.2
	.word	pxCurrentTimerList
	.word	pxOverflowTimerList
	.size	prvSampleTimeNow, .-prvSampleTimeNow
	.section	.text.prvTimerTask,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	prvTimerTask, %function
prvTimerTask:
	@ args = 0, pretend = 0, frame = 24
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, r8, lr}
	ldr	r7, .L57
	ldr	r6, .L57+4
	sub	sp, sp, #24
.L50:
	ldr	r3, [r7]
	ldr	r8, [r3]
	cmp	r8, #0
	beq	.L51
	ldr	r3, [r3, #12]
	ldr	r8, [r3]
	movs	r4, #0
.L28:
	bl	vTaskSuspendAll
	add	r0, sp, #8
	bl	prvSampleTimeNow
	ldr	r3, [sp, #8]
	mov	r5, r0
	cmp	r3, #0
	bne	.L29
	cbnz	r4, .L30
	cmp	r0, r8
	bcc	.L31
	bl	xTaskResumeAll
	mov	r1, r5
	mov	r0, r8
	bl	prvProcessExpiredTimer
.L38:
	ldr	r0, [r6]
	movs	r2, #0
	add	r1, sp, #8
	bl	xQueueReceive
	cmp	r0, #0
	beq	.L50
	ldr	r3, [sp, #8]
	ldr	r0, [sp, #16]
	cmp	r3, #0
	blt	.L34
.L37:
	ldr	r4, [sp, #16]
	ldr	r3, [r4, #20]
	cmp	r3, #0
	bne	.L35
.L36:
	add	r0, sp, #4
	bl	prvSampleTimeNow
	ldr	r3, [sp, #8]
	subs	r3, r3, #1
	mov	r5, r0
	cmp	r3, #8
	bhi	.L38
	tbb	[pc, r3]
.L41:
	.byte	(.L43-.L41)/2
	.byte	(.L43-.L41)/2
	.byte	(.L42-.L41)/2
	.byte	(.L40-.L41)/2
	.byte	(.L44-.L41)/2
	.byte	(.L43-.L41)/2
	.byte	(.L43-.L41)/2
	.byte	(.L42-.L41)/2
	.byte	(.L40-.L41)/2
	.p2align 1
.L51:
	movs	r4, #1
	b	.L28
.L30:
	ldr	r3, .L57+8
	ldr	r3, [r3]
	ldr	r4, [r3]
	clz	r4, r4
	lsrs	r4, r4, #5
.L31:
	ldr	r0, [r6]
	mov	r2, r4
	sub	r1, r8, r5
	bl	vQueueWaitForMessageRestricted
	bl	xTaskResumeAll
	cmp	r0, #0
	bne	.L38
	mov	r3, #-536813568
	mov	r2, #268435456
	str	r2, [r3, #3332]
	.syntax unified
	dsb
	isb
	.thumb
	.syntax unified
	b	.L38
.L29:
	bl	xTaskResumeAll
	b	.L38
.L34:
	ldr	r3, [sp, #12]
	ldr	r1, [sp, #20]
	blx	r3
	ldr	r3, [sp, #8]
	cmp	r3, #0
	blt	.L38
	b	.L37
.L35:
	adds	r0, r4, #4
	bl	uxListRemove
	b	.L36
.L43:
	ldrb	r3, [r4, #40]	@ zero_extendqisi2
	ldr	r1, [r4, #24]
	orr	r3, r3, #1
	strb	r3, [r4, #40]
	ldr	r3, [sp, #12]
	mov	r2, r0
	add	r1, r1, r3
	mov	r0, r4
	bl	prvInsertTimerInActiveList
	cmp	r0, #0
	beq	.L38
	ldrb	r3, [r4, #40]	@ zero_extendqisi2
	lsls	r1, r3, #29
	bpl	.L46
	ldr	r3, [r4, #24]
	ldr	r1, [sp, #12]
	mov	r2, r5
	add	r1, r1, r3
	mov	r0, r4
	bl	prvReloadTimer
.L47:
	ldr	r3, [r4, #32]
	mov	r0, r4
	blx	r3
	b	.L38
.L46:
	bic	r3, r3, #1
	strb	r3, [r4, #40]
	b	.L47
.L42:
	ldrb	r3, [r4, #40]	@ zero_extendqisi2
.L48:
	bic	r3, r3, #1
	strb	r3, [r4, #40]
	b	.L38
.L40:
	ldrb	r3, [r4, #40]	@ zero_extendqisi2
	orr	r3, r3, #1
	strb	r3, [r4, #40]
	ldr	r1, [sp, #12]
	str	r1, [r4, #24]
	mov	r3, r0
	mov	r2, r0
	add	r1, r1, r0
	mov	r0, r4
	bl	prvInsertTimerInActiveList
	b	.L38
.L44:
	ldrb	r3, [r4, #40]	@ zero_extendqisi2
	lsls	r2, r3, #30
	bmi	.L48
	mov	r0, r4
	bl	vPortFree
	b	.L38
.L58:
	.align	2
.L57:
	.word	pxCurrentTimerList
	.word	xTimerQueue
	.word	pxOverflowTimerList
	.size	prvTimerTask, .-prvTimerTask
	.section	.text.prvCheckForValidListAndQueue,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	prvCheckForValidListAndQueue, %function
prvCheckForValidListAndQueue:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r2, r4, r5, r6, r7, lr}
	ldr	r4, .L61
	bl	vPortEnterCritical
	ldr	r5, [r4]
	cbnz	r5, .L60
	ldr	r7, .L61+4
	ldr	r6, .L61+8
	mov	r0, r7
	bl	vListInitialise
	mov	r0, r6
	bl	vListInitialise
	ldr	r3, .L61+12
	ldr	r2, .L61+16
	str	r7, [r3]
	ldr	r3, .L61+20
	movs	r1, #16
	str	r6, [r3]
	movs	r0, #32
	ldr	r3, .L61+24
	str	r5, [sp]
	bl	xQueueGenericCreateStatic
	str	r0, [r4]
.L60:
	add	sp, sp, #12
	@ sp needed
	pop	{r4, r5, r6, r7, lr}
	b	vPortExitCritical
.L62:
	.align	2
.L61:
	.word	xTimerQueue
	.word	xActiveTimerList1
	.word	xActiveTimerList2
	.word	pxCurrentTimerList
	.word	ucStaticTimerQueueStorage.1
	.word	pxOverflowTimerList
	.word	xStaticTimerQueue.0
	.size	prvCheckForValidListAndQueue, .-prvCheckForValidListAndQueue
	.section	.rodata.xTimerCreateTimerTask.str1.1,"aMS",%progbits,1
.LC0:
	.ascii	"TimersSrv\000"
	.section	.text.xTimerCreateTimerTask,"ax",%progbits
	.align	1
	.global	xTimerCreateTimerTask
	.syntax unified
	.thumb
	.thumb_func
	.type	xTimerCreateTimerTask, %function
xTimerCreateTimerTask:
	@ args = 0, pretend = 0, frame = 16
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	sub	sp, sp, #32
	bl	prvCheckForValidListAndQueue
	ldr	r3, .L66
	ldr	r0, [r3]
	movs	r4, #0
	cbz	r0, .L63
	add	r2, sp, #28
	add	r1, sp, #24
	add	r0, sp, #20
	strd	r4, r4, [sp, #20]
	bl	vApplicationGetTimerTaskMemory
	ldr	r3, [sp, #20]
	str	r3, [sp, #8]
	ldr	r3, [sp, #24]
	str	r3, [sp, #4]
	movs	r3, #2
	str	r3, [sp]
	ldr	r2, [sp, #28]
	ldr	r1, .L66+4
	ldr	r0, .L66+8
	mov	r3, r4
	bl	xTaskCreateStatic
	ldr	r3, .L66+12
	str	r0, [r3]
	subs	r0, r0, r4
	it	ne
	movne	r0, #1
.L63:
	add	sp, sp, #32
	@ sp needed
	pop	{r4, pc}
.L67:
	.align	2
.L66:
	.word	xTimerQueue
	.word	.LC0
	.word	prvTimerTask
	.word	xTimerTaskHandle
	.size	xTimerCreateTimerTask, .-xTimerCreateTimerTask
	.section	.text.xTimerCreate,"ax",%progbits
	.align	1
	.global	xTimerCreate
	.syntax unified
	.thumb
	.thumb_func
	.type	xTimerCreate, %function
xTimerCreate:
	@ args = 4, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, r8, lr}
	mov	r8, r0
	movs	r0, #44
	mov	r7, r1
	mov	r5, r2
	mov	r6, r3
	bl	pvPortMalloc
	mov	r4, r0
	cbz	r0, .L68
	movs	r3, #0
	strb	r3, [r0, #40]
	bl	prvCheckForValidListAndQueue
	ldr	r3, [sp, #24]
	str	r8, [r4]
	strd	r7, r6, [r4, #24]
	str	r3, [r4, #32]
	adds	r0, r4, #4
	bl	vListInitialiseItem
	cbz	r5, .L68
	ldrb	r3, [r4, #40]	@ zero_extendqisi2
	orr	r3, r3, #4
	strb	r3, [r4, #40]
.L68:
	mov	r0, r4
	pop	{r4, r5, r6, r7, r8, pc}
	.size	xTimerCreate, .-xTimerCreate
	.section	.text.xTimerCreateStatic,"ax",%progbits
	.align	1
	.global	xTimerCreateStatic
	.syntax unified
	.thumb
	.thumb_func
	.type	xTimerCreateStatic, %function
xTimerCreateStatic:
	@ args = 8, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, r8, lr}
	ldr	r4, [sp, #28]
	mov	r8, r0
	mov	r7, r1
	mov	r5, r2
	mov	r6, r3
	cbz	r4, .L77
	movs	r3, #2
	strb	r3, [r4, #40]
	bl	prvCheckForValidListAndQueue
	ldr	r3, [sp, #24]
	str	r8, [r4]
	strd	r7, r6, [r4, #24]
	str	r3, [r4, #32]
	adds	r0, r4, #4
	bl	vListInitialiseItem
	cbz	r5, .L77
	ldrb	r3, [r4, #40]	@ zero_extendqisi2
	orr	r3, r3, #4
	strb	r3, [r4, #40]
.L77:
	mov	r0, r4
	pop	{r4, r5, r6, r7, r8, pc}
	.size	xTimerCreateStatic, .-xTimerCreateStatic
	.section	.text.xTimerGenericCommand,"ax",%progbits
	.align	1
	.global	xTimerGenericCommand
	.syntax unified
	.thumb
	.thumb_func
	.type	xTimerGenericCommand, %function
xTimerGenericCommand:
	@ args = 4, pretend = 0, frame = 16
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r2, r3, r4, r5, r6, lr}
	ldr	r4, .L88
	mov	r5, r0
	ldr	r0, [r4]
	mov	r6, r2
	mov	r2, r3
	cbz	r0, .L82
	cmp	r1, #5
	strd	r1, r6, [sp]
	str	r5, [sp, #8]
	bgt	.L84
	bl	xTaskGetSchedulerState
	movs	r3, #0
	cmp	r0, #2
	it	eq
	ldreq	r2, [sp, #32]
	ldr	r0, [r4]
	it	ne
	movne	r2, r3
	mov	r1, sp
	bl	xQueueGenericSend
.L82:
	add	sp, sp, #16
	@ sp needed
	pop	{r4, r5, r6, pc}
.L84:
	movs	r3, #0
	mov	r1, sp
	bl	xQueueGenericSendFromISR
	b	.L82
.L89:
	.align	2
.L88:
	.word	xTimerQueue
	.size	xTimerGenericCommand, .-xTimerGenericCommand
	.section	.text.xTimerGetTimerDaemonTaskHandle,"ax",%progbits
	.align	1
	.global	xTimerGetTimerDaemonTaskHandle
	.syntax unified
	.thumb
	.thumb_func
	.type	xTimerGetTimerDaemonTaskHandle, %function
xTimerGetTimerDaemonTaskHandle:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	ldr	r3, .L91
	ldr	r0, [r3]
	bx	lr
.L92:
	.align	2
.L91:
	.word	xTimerTaskHandle
	.size	xTimerGetTimerDaemonTaskHandle, .-xTimerGetTimerDaemonTaskHandle
	.section	.text.xTimerGetPeriod,"ax",%progbits
	.align	1
	.global	xTimerGetPeriod
	.syntax unified
	.thumb
	.thumb_func
	.type	xTimerGetPeriod, %function
xTimerGetPeriod:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	ldr	r0, [r0, #24]
	bx	lr
	.size	xTimerGetPeriod, .-xTimerGetPeriod
	.section	.text.vTimerSetReloadMode,"ax",%progbits
	.align	1
	.global	vTimerSetReloadMode
	.syntax unified
	.thumb
	.thumb_func
	.type	vTimerSetReloadMode, %function
vTimerSetReloadMode:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, lr}
	mov	r4, r0
	mov	r5, r1
	bl	vPortEnterCritical
	ldrb	r3, [r4, #40]	@ zero_extendqisi2
	cbz	r5, .L95
	orr	r3, r3, #4
.L96:
	strb	r3, [r4, #40]
	pop	{r3, r4, r5, lr}
	b	vPortExitCritical
.L95:
	and	r3, r3, #251
	b	.L96
	.size	vTimerSetReloadMode, .-vTimerSetReloadMode
	.section	.text.xTimerGetReloadMode,"ax",%progbits
	.align	1
	.global	xTimerGetReloadMode
	.syntax unified
	.thumb
	.thumb_func
	.type	xTimerGetReloadMode, %function
xTimerGetReloadMode:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	mov	r4, r0
	bl	vPortEnterCritical
	ldrb	r4, [r4, #40]	@ zero_extendqisi2
	ubfx	r4, r4, #2, #1
	bl	vPortExitCritical
	mov	r0, r4
	pop	{r4, pc}
	.size	xTimerGetReloadMode, .-xTimerGetReloadMode
	.section	.text.uxTimerGetReloadMode,"ax",%progbits
	.align	1
	.global	uxTimerGetReloadMode
	.syntax unified
	.thumb
	.thumb_func
	.type	uxTimerGetReloadMode, %function
uxTimerGetReloadMode:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	b	xTimerGetReloadMode
	.size	uxTimerGetReloadMode, .-uxTimerGetReloadMode
	.section	.text.xTimerGetExpiryTime,"ax",%progbits
	.align	1
	.global	xTimerGetExpiryTime
	.syntax unified
	.thumb
	.thumb_func
	.type	xTimerGetExpiryTime, %function
xTimerGetExpiryTime:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	ldr	r0, [r0, #4]
	bx	lr
	.size	xTimerGetExpiryTime, .-xTimerGetExpiryTime
	.section	.text.pcTimerGetName,"ax",%progbits
	.align	1
	.global	pcTimerGetName
	.syntax unified
	.thumb
	.thumb_func
	.type	pcTimerGetName, %function
pcTimerGetName:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	ldr	r0, [r0]
	bx	lr
	.size	pcTimerGetName, .-pcTimerGetName
	.section	.text.xTimerIsTimerActive,"ax",%progbits
	.align	1
	.global	xTimerIsTimerActive
	.syntax unified
	.thumb
	.thumb_func
	.type	xTimerIsTimerActive, %function
xTimerIsTimerActive:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	mov	r4, r0
	bl	vPortEnterCritical
	ldrb	r4, [r4, #40]	@ zero_extendqisi2
	and	r4, r4, #1
	bl	vPortExitCritical
	mov	r0, r4
	pop	{r4, pc}
	.size	xTimerIsTimerActive, .-xTimerIsTimerActive
	.section	.text.pvTimerGetTimerID,"ax",%progbits
	.align	1
	.global	pvTimerGetTimerID
	.syntax unified
	.thumb
	.thumb_func
	.type	pvTimerGetTimerID, %function
pvTimerGetTimerID:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	mov	r4, r0
	bl	vPortEnterCritical
	ldr	r4, [r4, #28]
	bl	vPortExitCritical
	mov	r0, r4
	pop	{r4, pc}
	.size	pvTimerGetTimerID, .-pvTimerGetTimerID
	.section	.text.vTimerSetTimerID,"ax",%progbits
	.align	1
	.global	vTimerSetTimerID
	.syntax unified
	.thumb
	.thumb_func
	.type	vTimerSetTimerID, %function
vTimerSetTimerID:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, lr}
	mov	r4, r0
	mov	r5, r1
	bl	vPortEnterCritical
	str	r5, [r4, #28]
	pop	{r3, r4, r5, lr}
	b	vPortExitCritical
	.size	vTimerSetTimerID, .-vTimerSetTimerID
	.section	.text.xTimerPendFunctionCallFromISR,"ax",%progbits
	.align	1
	.global	xTimerPendFunctionCallFromISR
	.syntax unified
	.thumb
	.thumb_func
	.type	xTimerPendFunctionCallFromISR, %function
xTimerPendFunctionCallFromISR:
	@ args = 0, pretend = 0, frame = 16
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r2, r3, r4, lr}
	mov	r4, r2
	mov	r2, r3
	mvn	r3, #1
	strd	r3, r0, [sp]
	ldr	r0, .L105
	strd	r1, r4, [sp, #8]
	movs	r3, #0
	mov	r1, sp
	ldr	r0, [r0]
	bl	xQueueGenericSendFromISR
	add	sp, sp, #16
	@ sp needed
	pop	{r4, pc}
.L106:
	.align	2
.L105:
	.word	xTimerQueue
	.size	xTimerPendFunctionCallFromISR, .-xTimerPendFunctionCallFromISR
	.section	.text.xTimerPendFunctionCall,"ax",%progbits
	.align	1
	.global	xTimerPendFunctionCall
	.syntax unified
	.thumb
	.thumb_func
	.type	xTimerPendFunctionCall, %function
xTimerPendFunctionCall:
	@ args = 0, pretend = 0, frame = 16
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r2, r3, r4, lr}
	mov	r4, r2
	mov	r2, r3
	mov	r3, #-1
	strd	r3, r0, [sp]
	ldr	r0, .L108
	strd	r1, r4, [sp, #8]
	movs	r3, #0
	mov	r1, sp
	ldr	r0, [r0]
	bl	xQueueGenericSend
	add	sp, sp, #16
	@ sp needed
	pop	{r4, pc}
.L109:
	.align	2
.L108:
	.word	xTimerQueue
	.size	xTimerPendFunctionCall, .-xTimerPendFunctionCall
	.section	.text.uxTimerGetTimerNumber,"ax",%progbits
	.align	1
	.global	uxTimerGetTimerNumber
	.syntax unified
	.thumb
	.thumb_func
	.type	uxTimerGetTimerNumber, %function
uxTimerGetTimerNumber:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	ldr	r0, [r0, #36]
	bx	lr
	.size	uxTimerGetTimerNumber, .-uxTimerGetTimerNumber
	.section	.text.vTimerSetTimerNumber,"ax",%progbits
	.align	1
	.global	vTimerSetTimerNumber
	.syntax unified
	.thumb
	.thumb_func
	.type	vTimerSetTimerNumber, %function
vTimerSetTimerNumber:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	str	r1, [r0, #36]
	bx	lr
	.size	vTimerSetTimerNumber, .-vTimerSetTimerNumber
	.section	.bss.xStaticTimerQueue.0,"aw",%nobits
	.align	2
	.type	xStaticTimerQueue.0, %object
	.size	xStaticTimerQueue.0, 80
xStaticTimerQueue.0:
	.space	80
	.section	.bss.ucStaticTimerQueueStorage.1,"aw",%nobits
	.type	ucStaticTimerQueueStorage.1, %object
	.size	ucStaticTimerQueueStorage.1, 512
ucStaticTimerQueueStorage.1:
	.space	512
	.section	.bss.xLastTime.2,"aw",%nobits
	.align	2
	.type	xLastTime.2, %object
	.size	xLastTime.2, 4
xLastTime.2:
	.space	4
	.section	.bss.xTimerTaskHandle,"aw",%nobits
	.align	2
	.type	xTimerTaskHandle, %object
	.size	xTimerTaskHandle, 4
xTimerTaskHandle:
	.space	4
	.section	.bss.xTimerQueue,"aw",%nobits
	.align	2
	.type	xTimerQueue, %object
	.size	xTimerQueue, 4
xTimerQueue:
	.space	4
	.section	.bss.pxOverflowTimerList,"aw",%nobits
	.align	2
	.type	pxOverflowTimerList, %object
	.size	pxOverflowTimerList, 4
pxOverflowTimerList:
	.space	4
	.section	.bss.pxCurrentTimerList,"aw",%nobits
	.align	2
	.type	pxCurrentTimerList, %object
	.size	pxCurrentTimerList, 4
pxCurrentTimerList:
	.space	4
	.section	.bss.xActiveTimerList2,"aw",%nobits
	.align	2
	.type	xActiveTimerList2, %object
	.size	xActiveTimerList2, 20
xActiveTimerList2:
	.space	20
	.section	.bss.xActiveTimerList1,"aw",%nobits
	.align	2
	.type	xActiveTimerList1, %object
	.size	xActiveTimerList1, 20
xActiveTimerList1:
	.space	20
