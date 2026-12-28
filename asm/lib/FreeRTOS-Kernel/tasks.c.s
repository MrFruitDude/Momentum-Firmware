@ Main firmware build of lib/FreeRTOS-Kernel/tasks.c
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
	.file	"tasks.c"
	.text
	.section	.text.prvSearchForNameWithinSingleList,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	prvSearchForNameWithinSingleList, %function
prvSearchForNameWithinSingleList:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	ldr	r2, [r0]
	push	{r4, r5, r6, r7, lr}
	mov	r3, r0
	cbz	r2, .L2
	ldr	r2, [r0, #4]
	ldr	r0, [r2, #4]
	str	r0, [r3, #4]
	add	r2, r3, #8
	cmp	r0, r2
	itt	eq
	ldreq	r0, [r3, #12]
	streq	r0, [r3, #4]
	ldr	r0, [r3, #4]
	ldr	r7, [r0, #12]
.L8:
	ldr	r0, [r3, #4]
	ldr	r0, [r0, #4]
	str	r0, [r3, #4]
	cmp	r2, r0
	itt	eq
	ldreq	r0, [r2, #4]
	streq	r0, [r3, #4]
	ldr	r0, [r3, #4]
	ldr	r0, [r0, #12]
	subs	r5, r1, #1
	add	r4, r0, #51
	add	ip, r0, #83
.L7:
	ldrb	lr, [r4, #1]!	@ zero_extendqisi2
	ldrb	r6, [r5, #1]!	@ zero_extendqisi2
	cmp	r6, lr
	bne	.L5
	cbz	r6, .L1
	cmp	r4, ip
	bne	.L7
.L5:
	cmp	r7, r0
	bne	.L8
.L2:
	movs	r0, #0
.L1:
	pop	{r4, r5, r6, r7, pc}
	.size	prvSearchForNameWithinSingleList, .-prvSearchForNameWithinSingleList
	.section	.text.prvAddNewTaskToReadyList,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	prvAddNewTaskToReadyList, %function
prvAddNewTaskToReadyList:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, r8, lr}
	mov	r4, r0
	bl	vPortEnterCritical
	ldr	r3, .L28
	ldr	r6, .L28+4
	ldr	r2, [r3]
	ldr	r7, .L28+8
	adds	r2, r2, #1
	str	r2, [r3]
	ldr	r5, [r6]
	cmp	r5, #0
	bne	.L18
	str	r4, [r6]
	ldr	r3, [r3]
	cmp	r3, #1
	bne	.L20
	mov	r8, r7
.L21:
	mov	r0, r8
	adds	r5, r5, #1
	bl	vListInitialise
	cmp	r5, #32
	add	r8, r8, #20
	bne	.L21
	ldr	r8, .L28+48
	ldr	r5, .L28+12
	mov	r0, r8
	bl	vListInitialise
	mov	r0, r5
	bl	vListInitialise
	ldr	r0, .L28+16
	bl	vListInitialise
	ldr	r0, .L28+20
	bl	vListInitialise
	ldr	r0, .L28+24
	bl	vListInitialise
	ldr	r3, .L28+28
	str	r8, [r3]
	ldr	r3, .L28+32
	str	r5, [r3]
.L20:
	ldr	r2, .L28+36
	ldr	r1, .L28+40
	ldr	r3, [r2]
	ldr	r0, [r1]
	adds	r3, r3, #1
	str	r3, [r4, #88]
	str	r3, [r2]
	ldr	r3, [r4, #44]
	movs	r2, #1
	lsls	r2, r2, r3
	orrs	r2, r2, r0
	str	r2, [r1]
	movs	r2, #20
	muls	r3, r2, r3
	adds	r1, r7, r3
	adds	r0, r4, #4
	ldr	r2, [r1, #4]
	str	r2, [r4, #8]
	ldr	r5, [r2, #8]
	str	r5, [r4, #12]
	str	r0, [r5, #4]
	str	r0, [r2, #8]
	ldr	r2, [r7, r3]
	str	r1, [r4, #20]
	adds	r2, r2, #1
	str	r2, [r7, r3]
	bl	vPortExitCritical
	ldr	r3, .L28+44
	ldr	r3, [r3]
	cbz	r3, .L17
	ldr	r3, [r6]
	ldr	r2, [r3, #44]
	ldr	r3, [r4, #44]
	cmp	r2, r3
	bcs	.L17
	mov	r3, #-536813568
	mov	r2, #268435456
	str	r2, [r3, #3332]
	.syntax unified
	dsb
	isb
	.thumb
	.syntax unified
.L17:
	pop	{r4, r5, r6, r7, r8, pc}
.L18:
	ldr	r3, .L28+44
	ldr	r2, [r3]
	ldr	r3, [r4, #44]
	cmp	r2, #0
	bne	.L20
	ldr	r2, [r6]
	ldr	r2, [r2, #44]
	cmp	r2, r3
	it	ls
	strls	r4, [r6]
	b	.L20
.L29:
	.align	2
.L28:
	.word	uxCurrentNumberOfTasks
	.word	pxCurrentTCB
	.word	pxReadyTasksLists
	.word	xDelayedTaskList2
	.word	xPendingReadyList
	.word	xTasksWaitingTermination
	.word	xSuspendedTaskList
	.word	pxDelayedTaskList
	.word	pxOverflowDelayedTaskList
	.word	uxTaskNumber
	.word	uxTopReadyPriority
	.word	xSchedulerRunning
	.word	xDelayedTaskList1
	.size	prvAddNewTaskToReadyList, .-prvAddNewTaskToReadyList
	.section	.text.prvAddCurrentTaskToDelayedList,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	prvAddCurrentTaskToDelayedList, %function
prvAddCurrentTaskToDelayedList:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, r6, r7, lr}
	ldr	r3, .L40
	ldr	r4, .L40+4
	ldr	r5, [r3]
	mov	r6, r0
	ldr	r0, [r4]
	adds	r0, r0, #4
	mov	r7, r1
	bl	uxListRemove
	cbnz	r0, .L31
	ldr	r2, [r4]
	ldr	r1, .L40+8
	ldr	r0, [r2, #44]
	ldr	r3, [r1]
	movs	r2, #1
	lsls	r2, r2, r0
	bic	r3, r3, r2
	str	r3, [r1]
.L31:
	adds	r3, r6, #1
	bne	.L32
	cbz	r7, .L32
	ldr	r3, .L40+12
	ldr	r1, [r4]
	ldr	r2, [r3, #4]
	str	r2, [r1, #8]
	ldr	r1, [r4]
	ldr	r0, [r2, #8]
	str	r0, [r1, #12]
	ldr	r1, [r4]
	adds	r1, r1, #4
	str	r1, [r0, #4]
	ldr	r1, [r4]
	adds	r1, r1, #4
	str	r1, [r2, #8]
	ldr	r2, [r4]
	str	r3, [r2, #20]
	ldr	r2, [r3]
	adds	r2, r2, #1
	str	r2, [r3]
.L30:
	pop	{r3, r4, r5, r6, r7, pc}
.L32:
	ldr	r3, [r4]
	adds	r5, r5, r6
	str	r5, [r3, #4]
	bcc	.L36
	ldr	r3, .L40+16
	ldr	r0, [r3]
	ldr	r1, [r4]
	pop	{r3, r4, r5, r6, r7, lr}
	adds	r1, r1, #4
	b	vListInsert
.L36:
	ldr	r3, .L40+20
	ldr	r0, [r3]
	ldr	r1, [r4]
	adds	r1, r1, #4
	bl	vListInsert
	ldr	r3, .L40+24
	ldr	r2, [r3]
	cmp	r2, r5
	it	hi
	strhi	r5, [r3]
	b	.L30
.L41:
	.align	2
.L40:
	.word	xTickCount
	.word	pxCurrentTCB
	.word	uxTopReadyPriority
	.word	xSuspendedTaskList
	.word	pxOverflowDelayedTaskList
	.word	pxDelayedTaskList
	.word	xNextTaskUnblockTime
	.size	prvAddCurrentTaskToDelayedList, .-prvAddCurrentTaskToDelayedList
	.section	.text.prvGetExpectedIdleTime,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	prvGetExpectedIdleTime, %function
prvGetExpectedIdleTime:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	ldr	r3, .L49
	ldr	r3, [r3]
	cmp	r3, #1
	ldr	r3, .L49+4
	ldr	r3, [r3]
	ldr	r0, [r3, #44]
	bhi	.L43
	cbnz	r0, .L47
	ldr	r3, .L49+8
	ldr	r3, [r3]
	cmp	r3, #1
	bhi	.L42
	ldr	r3, .L49+12
	ldr	r0, [r3]
	ldr	r3, .L49+16
	ldr	r3, [r3]
	subs	r0, r0, r3
	bx	lr
.L43:
	cbnz	r0, .L47
	ldr	r3, .L49+8
	ldr	r3, [r3]
	bx	lr
.L47:
	movs	r0, #0
.L42:
	bx	lr
.L50:
	.align	2
.L49:
	.word	uxTopReadyPriority
	.word	pxCurrentTCB
	.word	pxReadyTasksLists
	.word	xNextTaskUnblockTime
	.word	xTickCount
	.size	prvGetExpectedIdleTime, .-prvGetExpectedIdleTime
	.section	.text.prvResetNextTaskUnblockTime,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	prvResetNextTaskUnblockTime, %function
prvResetNextTaskUnblockTime:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	ldr	r2, .L55
	ldr	r3, [r2]
	ldr	r1, [r3]
	ldr	r3, .L55+4
	cbnz	r1, .L52
	mov	r2, #-1
.L54:
	str	r2, [r3]
	bx	lr
.L52:
	ldr	r2, [r2]
	ldr	r2, [r2, #12]
	ldr	r2, [r2]
	b	.L54
.L56:
	.align	2
.L55:
	.word	pxDelayedTaskList
	.word	xNextTaskUnblockTime
	.size	prvResetNextTaskUnblockTime, .-prvResetNextTaskUnblockTime
	.section	.text.prvDeleteTCB,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	prvDeleteTCB, %function
prvDeleteTCB:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	ldrb	r3, [r0, #127]	@ zero_extendqisi2
	mov	r4, r0
	cbnz	r3, .L58
	ldr	r0, [r0, #48]
	bl	vPortFree
	mov	r0, r4
.L60:
	pop	{r4, lr}
	b	vPortFree
.L58:
	cmp	r3, #1
	beq	.L60
	pop	{r4, pc}
	.size	prvDeleteTCB, .-prvDeleteTCB
	.section	.text.prvInitialiseNewTask.constprop.0,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	prvInitialiseNewTask.constprop.0, %function
prvInitialiseNewTask.constprop.0:
	@ args = 12, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, r6, r7, r8, r9, lr}
	ldrd	r8, r4, [sp, #36]
	lsl	r9, r2, #2
	mov	r2, r9
	mov	r6, r0
	mov	r5, r1
	ldr	r0, [r4, #48]
	movs	r1, #165
	mov	r7, r3
	bl	memset
	ldr	r3, [r4, #48]
	sub	r9, r9, #4
	add	r3, r3, r9
	bic	r9, r3, #7
	str	r9, [r4, #84]
	cbz	r5, .L62
	subs	r3, r5, #1
	add	r2, r4, #51
	adds	r5, r5, #31
.L64:
	ldrb	r1, [r3, #1]!	@ zero_extendqisi2
	strb	r1, [r2, #1]!
	cbz	r1, .L63
	cmp	r3, r5
	bne	.L64
.L63:
	movs	r3, #0
	strb	r3, [r4, #83]
.L62:
	ldr	r5, [sp, #32]
	cmp	r5, #31
	it	cs
	movcs	r5, #31
	str	r5, [r4, #44]
	str	r5, [r4, #96]
	adds	r0, r4, #4
	bl	vListInitialiseItem
	rsb	r5, r5, #32
	add	r0, r4, #24
	bl	vListInitialiseItem
	str	r4, [r4, #16]
	str	r5, [r4, #24]
	str	r4, [r4, #36]
	mov	r2, r7
	mov	r1, r6
	mov	r0, r9
	bl	pxPortInitialiseStack
	str	r0, [r4]
	cmp	r8, #0
	beq	.L61
	str	r4, [r8]
.L61:
	pop	{r3, r4, r5, r6, r7, r8, r9, pc}
	.size	prvInitialiseNewTask.constprop.0, .-prvInitialiseNewTask.constprop.0
	.section	.text.xTaskCreateStatic,"ax",%progbits
	.align	1
	.global	xTaskCreateStatic
	.syntax unified
	.thumb
	.thumb_func
	.type	xTaskCreateStatic, %function
xTaskCreateStatic:
	@ args = 12, pretend = 0, frame = 8
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, r8, r9, lr}
	sub	sp, sp, #28
	ldrd	r5, r4, [sp, #60]
	mov	r6, r0
	mov	r7, r1
	mov	r8, r2
	mov	r9, r3
	cbz	r4, .L77
	cbz	r5, .L78
	movs	r2, #132
	movs	r1, #0
	mov	r0, r4
	bl	memset
	movs	r3, #2
	strb	r3, [r4, #127]
	add	r3, sp, #20
	str	r5, [r4, #48]
	str	r3, [sp, #4]
	ldr	r3, [sp, #56]
	str	r4, [sp, #8]
	str	r3, [sp]
	mov	r2, r8
	mov	r3, r9
	mov	r1, r7
	mov	r0, r6
	bl	prvInitialiseNewTask.constprop.0
	mov	r0, r4
	bl	prvAddNewTaskToReadyList
	ldr	r4, [sp, #20]
.L77:
	mov	r0, r4
	add	sp, sp, #28
	@ sp needed
	pop	{r4, r5, r6, r7, r8, r9, pc}
.L78:
	mov	r4, r5
	b	.L77
	.size	xTaskCreateStatic, .-xTaskCreateStatic
	.section	.text.xTaskCreate,"ax",%progbits
	.align	1
	.global	xTaskCreate
	.syntax unified
	.thumb
	.thumb_func
	.type	xTaskCreate, %function
xTaskCreate:
	@ args = 8, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, r8, r9, lr}
	mov	r7, r0
	sub	sp, sp, #20
	lsls	r0, r2, #2
	mov	r8, r1
	mov	r6, r2
	mov	r9, r3
	bl	pvPortMalloc
	mov	r5, r0
	cbnz	r0, .L83
.L86:
	mov	r0, #-1
.L82:
	add	sp, sp, #20
	@ sp needed
	pop	{r4, r5, r6, r7, r8, r9, pc}
.L83:
	movs	r0, #132
	bl	pvPortMalloc
	mov	r4, r0
	cbz	r0, .L85
	movs	r2, #132
	movs	r1, #0
	bl	memset
	ldr	r3, [sp, #52]
	str	r5, [r4, #48]
	str	r3, [sp, #4]
	ldr	r3, [sp, #48]
	str	r3, [sp]
	mov	r2, r6
	mov	r3, r9
	mov	r1, r8
	mov	r0, r7
	str	r4, [sp, #8]
	bl	prvInitialiseNewTask.constprop.0
	mov	r0, r4
	bl	prvAddNewTaskToReadyList
	movs	r0, #1
	b	.L82
.L85:
	mov	r0, r5
	bl	vPortFree
	b	.L86
	.size	xTaskCreate, .-xTaskCreate
	.section	.text.vTaskDelete,"ax",%progbits
	.align	1
	.global	vTaskDelete
	.syntax unified
	.thumb
	.thumb_func
	.type	vTaskDelete, %function
vTaskDelete:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, lr}
	mov	r4, r0
	ldr	r5, .L101
	bl	vPortEnterCritical
	cbnz	r4, .L88
	ldr	r4, [r5]
.L88:
	adds	r6, r4, #4
	mov	r0, r6
	bl	uxListRemove
	cbnz	r0, .L89
	ldr	r0, [r4, #44]
	ldr	r2, .L101+4
	movs	r3, #20
	muls	r3, r0, r3
	ldr	r3, [r2, r3]
	cbnz	r3, .L89
	ldr	r1, .L101+8
	movs	r2, #1
	ldr	r3, [r1]
	lsls	r2, r2, r0
	bic	r3, r3, r2
	str	r3, [r1]
.L89:
	ldr	r3, [r4, #40]
	cbz	r3, .L90
	add	r0, r4, #24
	bl	uxListRemove
.L90:
	ldr	r2, .L101+12
	ldr	r3, [r2]
	adds	r3, r3, #1
	str	r3, [r2]
	ldr	r3, [r5]
	cmp	r3, r4
	bne	.L91
	ldr	r0, .L101+16
	mov	r1, r6
	bl	vListInsertEnd
	ldr	r2, .L101+20
	ldr	r3, [r2]
	adds	r3, r3, #1
	str	r3, [r2]
.L92:
	bl	vPortExitCritical
	ldr	r3, [r5]
	cmp	r3, r4
	beq	.L93
	mov	r0, r4
	bl	prvDeleteTCB
.L93:
	ldr	r3, .L101+24
	ldr	r3, [r3]
	cbz	r3, .L87
	ldr	r3, [r5]
	cmp	r3, r4
	bne	.L87
	mov	r3, #-536813568
	mov	r2, #268435456
	str	r2, [r3, #3332]
	.syntax unified
	dsb
	isb
	.thumb
	.syntax unified
.L87:
	pop	{r4, r5, r6, pc}
.L91:
	ldr	r2, .L101+28
	ldr	r3, [r2]
	subs	r3, r3, #1
	str	r3, [r2]
	bl	prvResetNextTaskUnblockTime
	b	.L92
.L102:
	.align	2
.L101:
	.word	pxCurrentTCB
	.word	pxReadyTasksLists
	.word	uxTopReadyPriority
	.word	uxTaskNumber
	.word	xTasksWaitingTermination
	.word	uxDeletedTasksWaitingCleanUp
	.word	xSchedulerRunning
	.word	uxCurrentNumberOfTasks
	.size	vTaskDelete, .-vTaskDelete
	.section	.text.eTaskGetState,"ax",%progbits
	.align	1
	.global	eTaskGetState
	.syntax unified
	.thumb
	.thumb_func
	.type	eTaskGetState, %function
eTaskGetState:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, r6, r7, lr}
	ldr	r3, .L115
	ldr	r3, [r3]
	cmp	r3, r0
	mov	r4, r0
	beq	.L106
	bl	vPortEnterCritical
	ldr	r3, .L115+4
	ldr	r5, [r4, #20]
	ldr	r7, [r3]
	ldr	r3, .L115+8
	ldr	r6, [r3]
	bl	vPortExitCritical
	cmp	r5, r7
	beq	.L111
	cmp	r5, r6
	beq	.L111
	ldr	r3, .L115+12
	cmp	r5, r3
	bne	.L105
	ldr	r3, [r4, #40]
	cbnz	r3, .L111
	ldrb	r3, [r4, #124]	@ zero_extendqisi2
	cmp	r3, #1
	beq	.L111
	ldrb	r3, [r4, #125]	@ zero_extendqisi2
	cmp	r3, #1
	beq	.L111
	ldrb	r3, [r4, #126]	@ zero_extendqisi2
	cmp	r3, #1
	ite	ne
	movne	r0, #3
	moveq	r0, #2
.L104:
	pop	{r3, r4, r5, r6, r7, pc}
.L105:
	ldr	r3, .L115+16
	cmp	r5, r3
	beq	.L113
	cmp	r5, #0
	ite	ne
	movne	r0, #1
	moveq	r0, #4
	b	.L104
.L106:
	movs	r0, #0
	b	.L104
.L111:
	movs	r0, #2
	b	.L104
.L113:
	movs	r0, #4
	b	.L104
.L116:
	.align	2
.L115:
	.word	pxCurrentTCB
	.word	pxDelayedTaskList
	.word	pxOverflowDelayedTaskList
	.word	xSuspendedTaskList
	.word	xTasksWaitingTermination
	.size	eTaskGetState, .-eTaskGetState
	.section	.text.uxTaskPriorityGet,"ax",%progbits
	.align	1
	.global	uxTaskPriorityGet
	.syntax unified
	.thumb
	.thumb_func
	.type	uxTaskPriorityGet, %function
uxTaskPriorityGet:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	mov	r4, r0
	bl	vPortEnterCritical
	cbnz	r4, .L118
	ldr	r3, .L119
	ldr	r4, [r3]
.L118:
	ldr	r4, [r4, #44]
	bl	vPortExitCritical
	mov	r0, r4
	pop	{r4, pc}
.L120:
	.align	2
.L119:
	.word	pxCurrentTCB
	.size	uxTaskPriorityGet, .-uxTaskPriorityGet
	.section	.text.uxTaskPriorityGetFromISR,"ax",%progbits
	.align	1
	.global	uxTaskPriorityGetFromISR
	.syntax unified
	.thumb
	.thumb_func
	.type	uxTaskPriorityGetFromISR, %function
uxTaskPriorityGetFromISR:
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
	cbnz	r0, .L122
	ldr	r2, .L123
	ldr	r0, [r2]
.L122:
	ldr	r0, [r0, #44]
	.syntax unified
		msr basepri, r3	
	.thumb
	.syntax unified
	bx	lr
.L124:
	.align	2
.L123:
	.word	pxCurrentTCB
	.size	uxTaskPriorityGetFromISR, .-uxTaskPriorityGetFromISR
	.section	.text.vTaskPrioritySet,"ax",%progbits
	.align	1
	.global	vTaskPrioritySet
	.syntax unified
	.thumb
	.thumb_func
	.type	vTaskPrioritySet, %function
vTaskPrioritySet:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	cmp	r1, #31
	push	{r4, r5, r6, r7, r8, lr}
	it	cs
	movcs	r1, #31
	mov	r4, r0
	mov	r5, r1
	bl	vPortEnterCritical
	cbnz	r4, .L126
	ldr	r3, .L140
	ldr	r4, [r3]
.L126:
	ldr	r2, [r4, #96]
	cmp	r5, r2
	beq	.L128
	ldr	r3, .L140
	bls	.L129
	ldr	r1, [r3]
	cmp	r1, r4
	beq	.L136
	ldr	r3, [r3]
	ldr	r6, [r3, #44]
	cmp	r6, r5
	ite	hi
	movhi	r6, #0
	movls	r6, #1
.L130:
	ldr	r8, [r4, #44]
	ldr	r3, [r4, #24]
	str	r5, [r4, #96]
	cmp	r2, r8
	it	eq
	streq	r5, [r4, #44]
	cmp	r3, #0
	itt	ge
	rsbge	r5, r5, #32
	strge	r5, [r4, #24]
	ldr	r5, .L140+4
	ldr	r2, [r4, #20]
	movs	r3, #20
	mla	r3, r3, r8, r5
	cmp	r2, r3
	bne	.L133
	adds	r7, r4, #4
	mov	r0, r7
	bl	uxListRemove
	ldr	r1, .L140+8
	cbnz	r0, .L134
	ldr	r3, [r1]
	movs	r2, #1
	lsl	r2, r2, r8
	bic	r3, r3, r2
	str	r3, [r1]
.L134:
	ldr	r3, [r4, #44]
	ldr	r0, [r1]
	movs	r2, #1
	lsls	r2, r2, r3
	orrs	r2, r2, r0
	str	r2, [r1]
	movs	r2, #20
	muls	r3, r2, r3
	adds	r1, r5, r3
	ldr	r2, [r1, #4]
	str	r2, [r4, #8]
	ldr	r0, [r2, #8]
	str	r0, [r4, #12]
	str	r7, [r0, #4]
	str	r7, [r2, #8]
	ldr	r2, [r5, r3]
	str	r1, [r4, #20]
	adds	r2, r2, #1
	str	r2, [r5, r3]
.L133:
	cbz	r6, .L128
	mov	r3, #-536813568
	mov	r2, #268435456
	str	r2, [r3, #3332]
	.syntax unified
	dsb
	isb
	.thumb
	.syntax unified
.L128:
	pop	{r4, r5, r6, r7, r8, lr}
	b	vPortExitCritical
.L129:
	ldr	r6, [r3]
	subs	r3, r6, r4
	rsbs	r6, r3, #0
	adcs	r6, r6, r3
	b	.L130
.L136:
	movs	r6, #0
	b	.L130
.L141:
	.align	2
.L140:
	.word	pxCurrentTCB
	.word	pxReadyTasksLists
	.word	uxTopReadyPriority
	.size	vTaskPrioritySet, .-vTaskPrioritySet
	.section	.text.vTaskResume,"ax",%progbits
	.align	1
	.global	vTaskResume
	.syntax unified
	.thumb
	.thumb_func
	.type	vTaskResume, %function
vTaskResume:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, r6, r7, lr}
	ldr	r5, .L150
	ldr	r3, [r5]
	cmp	r3, r0
	mov	r4, r0
	beq	.L142
	cmp	r0, #0
	beq	.L142
	bl	vPortEnterCritical
	ldr	r2, [r4, #20]
	ldr	r3, .L150+4
	cmp	r2, r3
	bne	.L145
	ldr	r3, [r4, #40]
	ldr	r2, .L150+8
	cmp	r3, r2
	beq	.L145
	cbnz	r3, .L145
	adds	r6, r4, #4
	mov	r0, r6
	bl	uxListRemove
	ldr	r1, .L150+12
	ldr	r2, [r4, #44]
	ldr	r0, [r1]
	movs	r3, #1
	lsls	r3, r3, r2
	orrs	r3, r3, r0
	str	r3, [r1]
	ldr	r1, .L150+16
	movs	r3, #20
	muls	r3, r2, r3
	adds	r7, r1, r3
	ldr	r0, [r7, #4]
	str	r0, [r4, #8]
	ldr	ip, [r0, #8]
	str	ip, [r4, #12]
	str	r6, [ip, #4]
	str	r6, [r0, #8]
	ldr	r0, [r1, r3]
	str	r7, [r4, #20]
	adds	r0, r0, #1
	str	r0, [r1, r3]
	ldr	r3, [r5]
	ldr	r3, [r3, #44]
	cmp	r2, r3
	bcc	.L145
	mov	r3, #-536813568
	mov	r2, #268435456
	str	r2, [r3, #3332]
	.syntax unified
	dsb
	isb
	.thumb
	.syntax unified
.L145:
	pop	{r3, r4, r5, r6, r7, lr}
	b	vPortExitCritical
.L142:
	pop	{r3, r4, r5, r6, r7, pc}
.L151:
	.align	2
.L150:
	.word	pxCurrentTCB
	.word	xSuspendedTaskList
	.word	xPendingReadyList
	.word	uxTopReadyPriority
	.word	pxReadyTasksLists
	.size	vTaskResume, .-vTaskResume
	.section	.text.xTaskResumeFromISR,"ax",%progbits
	.align	1
	.global	xTaskResumeFromISR
	.syntax unified
	.thumb
	.thumb_func
	.type	xTaskResumeFromISR, %function
xTaskResumeFromISR:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, r6, r7, lr}
	mov	r4, r0
	.syntax unified
		mrs r6, basepri											
	mov r3, #80												
	msr basepri, r3											
	isb														
	dsb														

	.thumb
	.syntax unified
	ldr	r3, .L158
	ldr	r2, [r0, #20]
	cmp	r2, r3
	bne	.L153
	ldr	r3, [r0, #40]
	ldr	r0, .L158+4
	cmp	r3, r0
	beq	.L153
	cmp	r3, #0
	bne	.L153
	ldr	r3, .L158+8
	ldr	r5, [r3]
	cbnz	r5, .L154
	ldr	r3, .L158+12
	ldr	r2, [r4, #44]
	ldr	r3, [r3]
	ldr	r3, [r3, #44]
	cmp	r2, r3
	it	cs
	ldrcs	r3, .L158+16
	add	r7, r4, #4
	it	cs
	movcs	r5, #1
	mov	r0, r7
	it	cs
	strcs	r5, [r3]
	bl	uxListRemove
	ldr	r1, .L158+20
	ldr	r3, [r4, #44]
	ldr	r0, [r1]
	movs	r2, #1
	lsls	r2, r2, r3
	orrs	r2, r2, r0
	str	r2, [r1]
	ldr	r2, .L158+24
	movs	r1, #20
	muls	r3, r1, r3
	adds	r0, r2, r3
	ldr	r1, [r0, #4]
	str	r1, [r4, #8]
	ldr	ip, [r1, #8]
	str	ip, [r4, #12]
	str	r7, [ip, #4]
	str	r7, [r1, #8]
	ldr	r1, [r2, r3]
	str	r0, [r4, #20]
	adds	r1, r1, #1
	str	r1, [r2, r3]
.L156:
	.syntax unified
		msr basepri, r6	
	.thumb
	.syntax unified
	mov	r0, r5
	pop	{r3, r4, r5, r6, r7, pc}
.L154:
	add	r1, r4, #24
	bl	vListInsertEnd
.L153:
	movs	r5, #0
	b	.L156
.L159:
	.align	2
.L158:
	.word	xSuspendedTaskList
	.word	xPendingReadyList
	.word	uxSchedulerSuspended
	.word	pxCurrentTCB
	.word	xYieldPending
	.word	uxTopReadyPriority
	.word	pxReadyTasksLists
	.size	xTaskResumeFromISR, .-xTaskResumeFromISR
	.section	.rodata.vTaskStartScheduler.str1.1,"aMS",%progbits,1
.LC0:
	.ascii	"(-_-)\000"
	.section	.text.vTaskStartScheduler,"ax",%progbits
	.align	1
	.global	vTaskStartScheduler
	.syntax unified
	.thumb
	.thumb_func
	.type	vTaskStartScheduler, %function
vTaskStartScheduler:
	@ args = 0, pretend = 0, frame = 16
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	sub	sp, sp, #32
	movs	r4, #0
	add	r2, sp, #28
	add	r1, sp, #24
	add	r0, sp, #20
	strd	r4, r4, [sp, #20]
	bl	vApplicationGetIdleTaskMemory
	ldr	r3, [sp, #20]
	str	r3, [sp, #8]
	ldr	r3, [sp, #24]
	ldr	r2, [sp, #28]
	ldr	r1, .L167
	ldr	r0, .L167+4
	strd	r4, r3, [sp]
	mov	r3, r4
	bl	xTaskCreateStatic
	ldr	r3, .L167+8
	str	r0, [r3]
	cbz	r0, .L163
	bl	xTimerCreateTimerTask
	cmp	r0, #1
	bne	.L163
	.syntax unified
		mov r3, #80												
	msr basepri, r3											
	isb														
	dsb														

	.thumb
	.syntax unified
	ldr	r3, .L167+12
	mov	r2, #-1
	str	r2, [r3]
	ldr	r3, .L167+16
	str	r0, [r3]
	ldr	r3, .L167+20
	str	r4, [r3]
	ldr	r4, .L167+24
	ldr	r3, [r4]
	ldr	r0, [r3, #48]
	bl	furi_hal_mpu_set_stack_protection
	ldr	r4, [r4]
	bl	__errno
	ldr	r3, [r4, #128]
	str	r3, [r0]
	bl	xPortStartScheduler
.L163:
	ldr	r3, .L167+28
	ldr	r3, [r3]
	add	sp, sp, #32
	@ sp needed
	pop	{r4, pc}
.L168:
	.align	2
.L167:
	.word	.LC0
	.word	prvIdleTask
	.word	xIdleTaskHandle
	.word	xNextTaskUnblockTime
	.word	xSchedulerRunning
	.word	xTickCount
	.word	pxCurrentTCB
	.word	uxTopUsedPriority
	.size	vTaskStartScheduler, .-vTaskStartScheduler
	.section	.text.vTaskEndScheduler,"ax",%progbits
	.align	1
	.global	vTaskEndScheduler
	.syntax unified
	.thumb
	.thumb_func
	.type	vTaskEndScheduler, %function
vTaskEndScheduler:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	.syntax unified
		mov r3, #80												
	msr basepri, r3											
	isb														
	dsb														

	.thumb
	.syntax unified
	ldr	r3, .L170
	movs	r2, #0
	str	r2, [r3]
	b	vPortEndScheduler
.L171:
	.align	2
.L170:
	.word	xSchedulerRunning
	.size	vTaskEndScheduler, .-vTaskEndScheduler
	.section	.text.vTaskSuspendAll,"ax",%progbits
	.align	1
	.global	vTaskSuspendAll
	.syntax unified
	.thumb
	.thumb_func
	.type	vTaskSuspendAll, %function
vTaskSuspendAll:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	ldr	r2, .L173
	ldr	r3, [r2]
	adds	r3, r3, #1
	str	r3, [r2]
	bx	lr
.L174:
	.align	2
.L173:
	.word	uxSchedulerSuspended
	.size	vTaskSuspendAll, .-vTaskSuspendAll
	.section	.text.xTaskGetTickCount,"ax",%progbits
	.align	1
	.global	xTaskGetTickCount
	.syntax unified
	.thumb
	.thumb_func
	.type	xTaskGetTickCount, %function
xTaskGetTickCount:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	ldr	r3, .L176
	ldr	r0, [r3]
	bx	lr
.L177:
	.align	2
.L176:
	.word	xTickCount
	.size	xTaskGetTickCount, .-xTaskGetTickCount
	.section	.text.xTaskGetTickCountFromISR,"ax",%progbits
	.align	1
	.global	xTaskGetTickCountFromISR
	.syntax unified
	.thumb
	.thumb_func
	.type	xTaskGetTickCountFromISR, %function
xTaskGetTickCountFromISR:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	ldr	r3, .L179
	ldr	r0, [r3]
	bx	lr
.L180:
	.align	2
.L179:
	.word	xTickCount
	.size	xTaskGetTickCountFromISR, .-xTaskGetTickCountFromISR
	.section	.text.uxTaskGetNumberOfTasks,"ax",%progbits
	.align	1
	.global	uxTaskGetNumberOfTasks
	.syntax unified
	.thumb
	.thumb_func
	.type	uxTaskGetNumberOfTasks, %function
uxTaskGetNumberOfTasks:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	ldr	r3, .L182
	ldr	r0, [r3]
	bx	lr
.L183:
	.align	2
.L182:
	.word	uxCurrentNumberOfTasks
	.size	uxTaskGetNumberOfTasks, .-uxTaskGetNumberOfTasks
	.section	.text.pcTaskGetName,"ax",%progbits
	.align	1
	.global	pcTaskGetName
	.syntax unified
	.thumb
	.thumb_func
	.type	pcTaskGetName, %function
pcTaskGetName:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	cbnz	r0, .L185
	ldr	r3, .L186
	ldr	r0, [r3]
.L185:
	adds	r0, r0, #52
	bx	lr
.L187:
	.align	2
.L186:
	.word	pxCurrentTCB
	.size	pcTaskGetName, .-pcTaskGetName
	.section	.text.xTaskGetIdleTaskHandle,"ax",%progbits
	.align	1
	.global	xTaskGetIdleTaskHandle
	.syntax unified
	.thumb
	.thumb_func
	.type	xTaskGetIdleTaskHandle, %function
xTaskGetIdleTaskHandle:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	ldr	r3, .L189
	ldr	r0, [r3]
	bx	lr
.L190:
	.align	2
.L189:
	.word	xIdleTaskHandle
	.size	xTaskGetIdleTaskHandle, .-xTaskGetIdleTaskHandle
	.section	.text.vTaskStepTick,"ax",%progbits
	.align	1
	.global	vTaskStepTick
	.syntax unified
	.thumb
	.thumb_func
	.type	vTaskStepTick, %function
vTaskStepTick:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, lr}
	ldr	r5, .L193
	ldr	r2, .L193+4
	ldr	r3, [r5]
	ldr	r2, [r2]
	add	r3, r3, r0
	cmp	r3, r2
	mov	r4, r0
	bne	.L192
	bl	vPortEnterCritical
	ldr	r2, .L193+8
	ldr	r3, [r2]
	adds	r3, r3, #1
	str	r3, [r2]
	bl	vPortExitCritical
	subs	r4, r4, #1
.L192:
	ldr	r3, [r5]
	add	r3, r3, r4
	str	r3, [r5]
	pop	{r3, r4, r5, pc}
.L194:
	.align	2
.L193:
	.word	xTickCount
	.word	xNextTaskUnblockTime
	.word	xPendedTicks
	.size	vTaskStepTick, .-vTaskStepTick
	.section	.text.xTaskIncrementTick,"ax",%progbits
	.align	1
	.global	xTaskIncrementTick
	.syntax unified
	.thumb
	.thumb_func
	.type	xTaskIncrementTick, %function
xTaskIncrementTick:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, r6, r7, r8, r9, r10, fp, lr}
	ldr	r3, .L216
	ldr	r3, [r3]
	cmp	r3, #0
	bne	.L196
	ldr	r3, .L216+4
	ldr	r4, [r3]
	adds	r4, r4, #1
	str	r4, [r3]
	cbnz	r4, .L197
	ldr	r2, .L216+8
	ldr	r3, .L216+12
	ldr	r1, [r2]
	ldr	r0, [r3]
	str	r0, [r2]
	ldr	r2, .L216+16
	str	r1, [r3]
	ldr	r3, [r2]
	adds	r3, r3, #1
	str	r3, [r2]
	bl	prvResetNextTaskUnblockTime
.L197:
	ldr	ip, .L216+32
	ldr	r2, .L216+20
	ldr	r3, [ip]
	ldr	r9, .L216+36
	cmp	r4, r3
	mov	r0, #0
	bcs	.L209
.L199:
	ldr	r3, [r9]
	ldr	r3, [r3, #44]
	movs	r1, #20
	muls	r3, r1, r3
	ldr	r3, [r2, r3]
	cmp	r3, #2
	ldr	r3, .L216+24
	ldr	r3, [r3]
	it	cs
	movcs	r0, #1
	cmp	r3, #0
	it	ne
	movne	r0, #1
.L195:
	pop	{r3, r4, r5, r6, r7, r8, r9, r10, fp, pc}
.L209:
	ldr	r8, .L216+8
	ldr	lr, .L216+40
.L198:
	ldr	r3, [r8]
	ldr	r3, [r3]
	cbnz	r3, .L200
	mov	r3, #-1
	str	r3, [ip]
	b	.L199
.L200:
	ldr	r3, [r8]
	ldr	r3, [r3, #12]
	ldr	r3, [r3, #12]
	ldr	r1, [r3, #4]
	cmp	r4, r1
	bcs	.L201
	str	r1, [ip]
	b	.L199
.L201:
	ldrd	r1, r6, [r3, #8]
	ldr	r5, [r3, #20]
	str	r6, [r1, #8]
	str	r1, [r6, #4]
	ldr	r1, [r5, #4]
	adds	r7, r3, #4
	cmp	r1, r7
	mov	r1, #0
	it	eq
	streq	r6, [r5, #4]
	str	r1, [r3, #20]
	ldr	r1, [r5]
	subs	r1, r1, #1
	str	r1, [r5]
	ldr	r5, [r3, #40]
	cbz	r5, .L203
	ldrd	r1, r6, [r3, #28]
	str	r6, [r1, #8]
	str	r1, [r6, #4]
	ldr	r1, [r5, #4]
	add	r10, r3, #24
	cmp	r1, r10
	mov	r1, #0
	it	eq
	streq	r6, [r5, #4]
	str	r1, [r3, #40]
	ldr	r1, [r5]
	subs	r1, r1, #1
	str	r1, [r5]
.L203:
	ldr	r1, [r3, #44]
	ldr	r6, [lr]
	movs	r5, #1
	lsls	r5, r5, r1
	orrs	r5, r5, r6
	str	r5, [lr]
	movs	r5, #20
	muls	r5, r1, r5
	add	r10, r2, r5
	ldr	r6, [r10, #4]
	str	r6, [r3, #8]
	ldr	fp, [r6, #8]
	str	fp, [r3, #12]
	str	r7, [fp, #4]
	str	r7, [r6, #8]
	str	r10, [r3, #20]
	ldr	r3, [r2, r5]
	adds	r3, r3, #1
	str	r3, [r2, r5]
	ldr	r3, [r9]
	ldr	r3, [r3, #44]
	cmp	r1, r3
	it	hi
	movhi	r0, #1
	b	.L198
.L196:
	ldr	r2, .L216+28
	ldr	r3, [r2]
	adds	r3, r3, #1
	str	r3, [r2]
	movs	r0, #0
	b	.L195
.L217:
	.align	2
.L216:
	.word	uxSchedulerSuspended
	.word	xTickCount
	.word	pxDelayedTaskList
	.word	pxOverflowDelayedTaskList
	.word	xNumOfOverflows
	.word	pxReadyTasksLists
	.word	xYieldPending
	.word	xPendedTicks
	.word	xNextTaskUnblockTime
	.word	pxCurrentTCB
	.word	uxTopReadyPriority
	.size	xTaskIncrementTick, .-xTaskIncrementTick
	.section	.text.xTaskResumeAll,"ax",%progbits
	.align	1
	.global	xTaskResumeAll
	.syntax unified
	.thumb
	.thumb_func
	.type	xTaskResumeAll, %function
xTaskResumeAll:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, r6, r7, r8, r9, r10, fp, lr}
	bl	vPortEnterCritical
	ldr	r3, .L245
	ldr	r2, [r3]
	subs	r2, r2, #1
	str	r2, [r3]
	ldr	r3, [r3]
	cbz	r3, .L219
.L222:
	movs	r4, #0
.L220:
	bl	vPortExitCritical
	mov	r0, r4
	pop	{r3, r4, r5, r6, r7, r8, r9, r10, fp, pc}
.L219:
	ldr	r2, .L245+4
	ldr	r2, [r2]
	cmp	r2, #0
	beq	.L222
	ldr	r6, .L245+8
	ldr	r7, .L245+12
	ldr	r2, .L245+16
	ldr	r8, .L245+28
	ldr	r9, .L245+24
	mov	ip, #1
	mov	lr, #20
	b	.L221
.L226:
	ldr	r3, [r6, #12]
	ldr	r3, [r3, #12]
	ldrd	r1, r4, [r3, #28]
	ldr	r0, [r3, #40]
	str	r4, [r1, #8]
	str	r1, [r4, #4]
	ldr	r1, [r0, #4]
	add	r5, r3, #24
	cmp	r1, r5
	mov	r1, #0
	it	eq
	streq	r4, [r0, #4]
	str	r1, [r3, #40]
	ldr	r1, [r0]
	subs	r1, r1, #1
	str	r1, [r0]
	ldrd	r1, r4, [r3, #8]
	ldr	r0, [r3, #20]
	str	r4, [r1, #8]
	str	r1, [r4, #4]
	ldr	r1, [r0, #4]
	adds	r5, r3, #4
	cmp	r1, r5
	ldr	r1, [r0]
	it	eq
	streq	r4, [r0, #4]
	subs	r1, r1, #1
	str	r1, [r0]
	ldr	r1, [r3, #44]
	ldr	r4, [r7]
	lsl	r0, ip, r1
	orrs	r0, r0, r4
	str	r0, [r7]
	mul	r0, lr, r1
	add	r10, r2, r0
	ldr	r4, [r10, #4]
	str	r4, [r3, #8]
	ldr	fp, [r4, #8]
	str	fp, [r3, #12]
	str	r5, [fp, #4]
	str	r5, [r4, #8]
	ldr	r4, [r2, r0]
	str	r10, [r3, #20]
	adds	r4, r4, #1
	str	r4, [r2, r0]
	ldr	r0, [r8]
	ldr	r0, [r0, #44]
	cmp	r1, r0
	bcc	.L221
	str	ip, [r9]
.L221:
	ldr	r1, [r6]
	cmp	r1, #0
	bne	.L226
	cbz	r3, .L227
	bl	prvResetNextTaskUnblockTime
.L227:
	ldr	r5, .L245+20
	ldr	r4, [r5]
	cbz	r4, .L228
	ldr	r6, .L245+24
	movs	r7, #1
.L230:
	bl	xTaskIncrementTick
	cbz	r0, .L229
	str	r7, [r6]
.L229:
	subs	r4, r4, #1
	bne	.L230
	str	r4, [r5]
.L228:
	ldr	r3, .L245+24
	ldr	r3, [r3]
	cmp	r3, #0
	beq	.L222
	mov	r3, #-536813568
	mov	r2, #268435456
	str	r2, [r3, #3332]
	.syntax unified
	dsb
	isb
	.thumb
	.syntax unified
	movs	r4, #1
	b	.L220
.L246:
	.align	2
.L245:
	.word	uxSchedulerSuspended
	.word	uxCurrentNumberOfTasks
	.word	xPendingReadyList
	.word	uxTopReadyPriority
	.word	pxReadyTasksLists
	.word	xPendedTicks
	.word	xYieldPending
	.word	pxCurrentTCB
	.size	xTaskResumeAll, .-xTaskResumeAll
	.section	.text.xTaskDelayUntil,"ax",%progbits
	.align	1
	.global	xTaskDelayUntil
	.syntax unified
	.thumb
	.thumb_func
	.type	xTaskDelayUntil, %function
xTaskDelayUntil:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	bl	vTaskSuspendAll
	ldr	r3, .L259
	ldr	r4, [r0]
	ldr	r2, [r3]
	adds	r3, r4, r1
	ite	cs
	movcs	r1, #1
	movcc	r1, #0
	cmp	r4, r2
	bls	.L250
	cbz	r1, .L251
.L258:
	cmp	r2, r3
	bcc	.L252
.L251:
	str	r3, [r0]
	movs	r4, #0
.L253:
	bl	xTaskResumeAll
	cbnz	r0, .L247
	mov	r3, #-536813568
	mov	r2, #268435456
	str	r2, [r3, #3332]
	.syntax unified
	dsb
	isb
	.thumb
	.syntax unified
.L247:
	mov	r0, r4
	pop	{r4, pc}
.L250:
	cmp	r1, #0
	beq	.L258
.L252:
	str	r3, [r0]
	movs	r1, #0
	subs	r0, r3, r2
	bl	prvAddCurrentTaskToDelayedList
	movs	r4, #1
	b	.L253
.L260:
	.align	2
.L259:
	.word	xTickCount
	.size	xTaskDelayUntil, .-xTaskDelayUntil
	.section	.text.vTaskDelay,"ax",%progbits
	.align	1
	.global	vTaskDelay
	.syntax unified
	.thumb
	.thumb_func
	.type	vTaskDelay, %function
vTaskDelay:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, lr}
	cbnz	r0, .L262
.L264:
	mov	r3, #-536813568
	mov	r2, #268435456
	str	r2, [r3, #3332]
	.syntax unified
	dsb
	isb
	.thumb
	.syntax unified
.L261:
	pop	{r3, pc}
.L262:
	movs	r1, #0
	bl	vTaskSuspendAll
	bl	prvAddCurrentTaskToDelayedList
	bl	xTaskResumeAll
	cmp	r0, #0
	beq	.L264
	b	.L261
	.size	vTaskDelay, .-vTaskDelay
	.section	.text.prvIdleTask,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	prvIdleTask, %function
prvIdleTask:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, r6, r7, lr}
	ldr	r4, .L276
	ldr	r7, .L276+4
.L272:
	ldr	r5, .L276+8
.L269:
	ldr	r3, [r4]
	cbnz	r3, .L270
	ldr	r3, .L276+12
	ldr	r3, [r3]
	cmp	r3, #1
	bls	.L271
	mov	r3, #-536813568
	mov	r2, #268435456
	str	r2, [r3, #3332]
	.syntax unified
	dsb
	isb
	.thumb
	.syntax unified
.L271:
	bl	prvGetExpectedIdleTime
	cmp	r0, #3
	bls	.L272
	bl	vTaskSuspendAll
	bl	prvGetExpectedIdleTime
	cmp	r0, #3
	bls	.L273
	bl	vPortSuppressTicksAndSleep
.L273:
	bl	xTaskResumeAll
	b	.L272
.L270:
	bl	vPortEnterCritical
	ldr	r3, [r7, #12]
	ldr	r6, [r3, #12]
	adds	r0, r6, #4
	bl	uxListRemove
	ldr	r3, [r5]
	subs	r3, r3, #1
	str	r3, [r5]
	ldr	r3, [r4]
	subs	r3, r3, #1
	str	r3, [r4]
	bl	vPortExitCritical
	mov	r0, r6
	bl	prvDeleteTCB
	b	.L269
.L277:
	.align	2
.L276:
	.word	uxDeletedTasksWaitingCleanUp
	.word	xTasksWaitingTermination
	.word	uxCurrentNumberOfTasks
	.word	pxReadyTasksLists
	.size	prvIdleTask, .-prvIdleTask
	.section	.text.xTaskGetHandle,"ax",%progbits
	.align	1
	.global	xTaskGetHandle
	.syntax unified
	.thumb
	.thumb_func
	.type	xTaskGetHandle, %function
xTaskGetHandle:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, r8, lr}
	bl	vTaskSuspendAll
	ldr	r8, .L286+16
	mov	r6, r0
	movs	r5, #32
	movs	r7, #20
.L280:
	subs	r5, r5, #1
	mov	r1, r6
	mla	r0, r7, r5, r8
	bl	prvSearchForNameWithinSingleList
	mov	r4, r0
	cbnz	r0, .L279
	cmp	r5, #0
	bne	.L280
	ldr	r3, .L286
	ldr	r0, [r3]
	bl	prvSearchForNameWithinSingleList
	mov	r4, r0
	cbnz	r0, .L279
	ldr	r3, .L286+4
	ldr	r0, [r3]
	bl	prvSearchForNameWithinSingleList
	mov	r4, r0
	cbnz	r0, .L279
	ldr	r0, .L286+8
	bl	prvSearchForNameWithinSingleList
	mov	r4, r0
	cbnz	r0, .L279
	ldr	r0, .L286+12
	bl	prvSearchForNameWithinSingleList
	mov	r4, r0
.L279:
	bl	xTaskResumeAll
	mov	r0, r4
	pop	{r4, r5, r6, r7, r8, pc}
.L287:
	.align	2
.L286:
	.word	pxDelayedTaskList
	.word	pxOverflowDelayedTaskList
	.word	xSuspendedTaskList
	.word	xTasksWaitingTermination
	.word	pxReadyTasksLists
	.size	xTaskGetHandle, .-xTaskGetHandle
	.section	.text.xTaskCatchUpTicks,"ax",%progbits
	.align	1
	.global	xTaskCatchUpTicks
	.syntax unified
	.thumb
	.thumb_func
	.type	xTaskCatchUpTicks, %function
xTaskCatchUpTicks:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	bl	vTaskSuspendAll
	mov	r4, r0
	bl	vPortEnterCritical
	ldr	r2, .L289
	ldr	r3, [r2]
	add	r3, r3, r4
	str	r3, [r2]
	bl	vPortExitCritical
	pop	{r4, lr}
	b	xTaskResumeAll
.L290:
	.align	2
.L289:
	.word	xPendedTicks
	.size	xTaskCatchUpTicks, .-xTaskCatchUpTicks
	.section	.text.vTaskSwitchContext,"ax",%progbits
	.align	1
	.global	vTaskSwitchContext
	.syntax unified
	.thumb
	.thumb_func
	.type	vTaskSwitchContext, %function
vTaskSwitchContext:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, r6, r7, lr}
	ldr	r3, .L296
	ldr	r2, [r3]
	ldr	r3, .L296+4
	cbz	r2, .L292
	movs	r2, #1
	str	r2, [r3]
.L291:
	pop	{r3, r4, r5, r6, r7, pc}
.L292:
	str	r2, [r3]
	bl	__errno
	ldr	r3, .L296+8
	ldr	r2, .L296+12
	ldr	r1, [r0]
	ldr	r3, [r3, #4]
	ldr	r0, .L296+16
	str	r3, [r2]
	ldr	r3, [r2]
	ldr	r7, [r0]
	ldr	r5, .L296+20
	ldr	r4, .L296+24
	str	r1, [r5]
	cmp	r3, r7
	bls	.L294
	ldr	ip, [r2]
	ldr	r6, [r4]
	ldr	r3, [r6, #108]
	subs	r3, r3, r7
	add	r3, r3, ip
	str	r3, [r6, #108]
.L294:
	ldr	r3, [r2]
	str	r3, [r0]
	ldr	r3, [r4]
	str	r1, [r3, #128]
	ldr	r3, .L296+28
	ldr	r3, [r3]
	.syntax unified
	clz r3, r3
	.thumb
	.syntax unified
	uxtb	r3, r3
	ldr	r1, .L296+32
	rsb	r3, r3, #31
	movs	r7, #20
	mul	r2, r7, r3
	adds	r0, r1, r2
	adds	r2, r2, #8
	ldr	r6, [r0, #4]
	ldr	r6, [r6, #4]
	str	r6, [r0, #4]
	add	r2, r2, r1
	cmp	r6, r2
	itt	eq
	ldreq	r2, [r6, #4]
	streq	r2, [r0, #4]
	mla	r1, r7, r3, r1
	ldr	r3, [r1, #4]
	ldr	r3, [r3, #12]
	str	r3, [r4]
	ldr	r3, [r4]
	ldr	r0, [r3, #48]
	bl	furi_hal_mpu_set_stack_protection
	ldr	r6, [r4]
	bl	__errno
	ldr	r3, [r6, #128]
	str	r3, [r0]
	ldr	r3, [r4]
	ldr	r3, [r3, #128]
	str	r3, [r5]
	b	.L291
.L297:
	.align	2
.L296:
	.word	uxSchedulerSuspended
	.word	xYieldPending
	.word	-536866816
	.word	ulTotalRunTime
	.word	ulTaskSwitchedInTime
	.word	FreeRTOS_errno
	.word	pxCurrentTCB
	.word	uxTopReadyPriority
	.word	pxReadyTasksLists
	.size	vTaskSwitchContext, .-vTaskSwitchContext
	.section	.text.vTaskSuspend,"ax",%progbits
	.align	1
	.global	vTaskSuspend
	.syntax unified
	.thumb
	.thumb_func
	.type	vTaskSuspend, %function
vTaskSuspend:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, lr}
	mov	r4, r0
	ldr	r5, .L315
	bl	vPortEnterCritical
	cbnz	r4, .L299
	ldr	r4, [r5]
.L299:
	adds	r6, r4, #4
	mov	r0, r6
	bl	uxListRemove
	cbnz	r0, .L300
	ldr	r0, [r4, #44]
	ldr	r2, .L315+4
	movs	r3, #20
	muls	r3, r0, r3
	ldr	r3, [r2, r3]
	cbnz	r3, .L300
	ldr	r1, .L315+8
	movs	r2, #1
	ldr	r3, [r1]
	lsls	r2, r2, r0
	bic	r3, r3, r2
	str	r3, [r1]
.L300:
	ldr	r3, [r4, #40]
	cbz	r3, .L301
	add	r0, r4, #24
	bl	uxListRemove
.L301:
	mov	r1, r6
	ldr	r0, .L315+12
	ldr	r6, .L315+16
	bl	vListInsertEnd
	ldrb	r3, [r4, #124]	@ zero_extendqisi2
	cmp	r3, #1
	itt	eq
	moveq	r3, #0
	strbeq	r3, [r4, #124]
	ldrb	r3, [r4, #125]	@ zero_extendqisi2
	cmp	r3, #1
	itt	eq
	moveq	r3, #0
	strbeq	r3, [r4, #125]
	ldrb	r3, [r4, #126]	@ zero_extendqisi2
	cmp	r3, #1
	itt	eq
	moveq	r3, #0
	strbeq	r3, [r4, #126]
	bl	vPortExitCritical
	ldr	r3, [r6]
	cbz	r3, .L305
	bl	vPortEnterCritical
	bl	prvResetNextTaskUnblockTime
	bl	vPortExitCritical
.L305:
	ldr	r3, [r5]
	cmp	r3, r4
	bne	.L298
	ldr	r3, [r6]
	cbz	r3, .L307
	mov	r3, #-536813568
	mov	r2, #268435456
	str	r2, [r3, #3332]
	.syntax unified
	dsb
	isb
	.thumb
	.syntax unified
.L298:
	pop	{r4, r5, r6, pc}
.L307:
	ldr	r2, .L315+12
	ldr	r1, [r2]
	ldr	r2, .L315+20
	ldr	r2, [r2]
	cmp	r1, r2
	bne	.L308
	str	r3, [r5]
	b	.L298
.L308:
	pop	{r4, r5, r6, lr}
	b	vTaskSwitchContext
.L316:
	.align	2
.L315:
	.word	pxCurrentTCB
	.word	pxReadyTasksLists
	.word	uxTopReadyPriority
	.word	xSuspendedTaskList
	.word	xSchedulerRunning
	.word	uxCurrentNumberOfTasks
	.size	vTaskSuspend, .-vTaskSuspend
	.section	.text.vTaskPlaceOnEventList,"ax",%progbits
	.align	1
	.global	vTaskPlaceOnEventList
	.syntax unified
	.thumb
	.thumb_func
	.type	vTaskPlaceOnEventList, %function
vTaskPlaceOnEventList:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	ldr	r3, .L318
	mov	r4, r1
	ldr	r1, [r3]
	adds	r1, r1, #24
	bl	vListInsert
	mov	r0, r4
	movs	r1, #1
	pop	{r4, lr}
	b	prvAddCurrentTaskToDelayedList
.L319:
	.align	2
.L318:
	.word	pxCurrentTCB
	.size	vTaskPlaceOnEventList, .-vTaskPlaceOnEventList
	.section	.text.vTaskPlaceOnUnorderedEventList,"ax",%progbits
	.align	1
	.global	vTaskPlaceOnUnorderedEventList
	.syntax unified
	.thumb
	.thumb_func
	.type	vTaskPlaceOnUnorderedEventList, %function
vTaskPlaceOnUnorderedEventList:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	push	{r4, r5, r6}
	ldr	r4, .L321
	mov	r3, r0
	ldr	r0, [r4]
	orr	r1, r1, #-2147483648
	str	r1, [r0, #24]
	ldr	r0, [r4]
	ldr	r1, [r3, #4]
	str	r1, [r0, #28]
	ldr	r0, [r4]
	ldr	r5, [r4]
	ldr	r6, [r1, #8]
	str	r6, [r0, #32]
	adds	r5, r5, #24
	str	r5, [r6, #4]
	ldr	r5, [r4]
	adds	r5, r5, #24
	str	r5, [r1, #8]
	ldr	r1, [r4]
	str	r3, [r1, #40]
	ldr	r1, [r3]
	adds	r1, r1, #1
	str	r1, [r3]
	pop	{r4, r5, r6}
	movs	r1, #1
	mov	r0, r2
	b	prvAddCurrentTaskToDelayedList
.L322:
	.align	2
.L321:
	.word	pxCurrentTCB
	.size	vTaskPlaceOnUnorderedEventList, .-vTaskPlaceOnUnorderedEventList
	.section	.text.vTaskPlaceOnEventListRestricted,"ax",%progbits
	.align	1
	.global	vTaskPlaceOnEventListRestricted
	.syntax unified
	.thumb
	.thumb_func
	.type	vTaskPlaceOnEventListRestricted, %function
vTaskPlaceOnEventListRestricted:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	ldr	r3, .L327
	push	{r4, r5, r6}
	ldr	r5, [r3]
	ldr	r4, [r0, #4]
	str	r4, [r5, #28]
	ldr	r5, [r3]
	ldr	r6, [r4, #8]
	str	r6, [r5, #32]
	ldr	r5, [r3]
	adds	r5, r5, #24
	str	r5, [r6, #4]
	ldr	r5, [r3]
	ldr	r3, [r3]
	adds	r5, r5, #24
	str	r5, [r4, #8]
	str	r0, [r3, #40]
	ldr	r3, [r0]
	cmp	r2, #0
	add	r3, r3, #1
	str	r3, [r0]
	pop	{r4, r5, r6}
	ite	eq
	moveq	r0, r1
	movne	r0, #-1
	mov	r1, r2
	b	prvAddCurrentTaskToDelayedList
.L328:
	.align	2
.L327:
	.word	pxCurrentTCB
	.size	vTaskPlaceOnEventListRestricted, .-vTaskPlaceOnEventListRestricted
	.section	.text.xTaskRemoveFromEventList,"ax",%progbits
	.align	1
	.global	xTaskRemoveFromEventList
	.syntax unified
	.thumb
	.thumb_func
	.type	xTaskRemoveFromEventList, %function
xTaskRemoveFromEventList:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	ldr	r3, [r0, #12]
	ldr	r0, [r3, #12]
	ldr	r3, [r0, #40]
	ldrd	r1, r2, [r0, #28]
	push	{r4, r5, r6, lr}
	ldr	r4, [r3, #4]
	str	r2, [r1, #8]
	str	r1, [r2, #4]
	add	r1, r0, #24
	cmp	r4, r1
	it	eq
	streq	r2, [r3, #4]
	movs	r2, #0
	str	r2, [r0, #40]
	ldr	r2, [r3]
	subs	r2, r2, #1
	str	r2, [r3]
	ldr	r3, .L336
	ldr	r3, [r3]
	cmp	r3, #0
	bne	.L331
	ldrd	r1, r2, [r0, #8]
	ldr	r3, [r0, #20]
	str	r2, [r1, #8]
	str	r1, [r2, #4]
	ldr	r1, [r3, #4]
	adds	r4, r0, #4
	cmp	r1, r4
	it	eq
	streq	r2, [r3, #4]
	ldr	r2, [r3]
	ldr	r1, .L336+4
	subs	r2, r2, #1
	str	r2, [r3]
	ldr	r3, [r0, #44]
	ldr	r5, [r1]
	movs	r2, #1
	lsls	r2, r2, r3
	orrs	r2, r2, r5
	str	r2, [r1]
	ldr	r2, .L336+8
	movs	r1, #20
	muls	r3, r1, r3
	adds	r5, r2, r3
	ldr	r1, [r5, #4]
	str	r1, [r0, #8]
	ldr	r6, [r1, #8]
	str	r6, [r0, #12]
	str	r4, [r6, #4]
	str	r4, [r1, #8]
	ldr	r1, [r2, r3]
	str	r5, [r0, #20]
	adds	r1, r1, #1
	str	r1, [r2, r3]
	bl	prvResetNextTaskUnblockTime
.L333:
	ldr	r3, .L336+12
	ldr	r2, [r0, #44]
	ldr	r3, [r3]
	ldr	r3, [r3, #44]
	cmp	r2, r3
	ittte	hi
	ldrhi	r3, .L336+16
	movhi	r0, #1
	strhi	r0, [r3]
	movls	r0, #0
	pop	{r4, r5, r6, pc}
.L331:
	ldr	r3, .L336+20
	ldr	r2, [r3, #4]
	str	r2, [r0, #28]
	ldr	r4, [r2, #8]
	str	r4, [r0, #32]
	str	r1, [r4, #4]
	str	r1, [r2, #8]
	ldr	r2, [r3]
	str	r3, [r0, #40]
	adds	r2, r2, #1
	str	r2, [r3]
	b	.L333
.L337:
	.align	2
.L336:
	.word	uxSchedulerSuspended
	.word	uxTopReadyPriority
	.word	pxReadyTasksLists
	.word	pxCurrentTCB
	.word	xYieldPending
	.word	xPendingReadyList
	.size	xTaskRemoveFromEventList, .-xTaskRemoveFromEventList
	.section	.text.vTaskRemoveFromUnorderedEventList,"ax",%progbits
	.align	1
	.global	vTaskRemoveFromUnorderedEventList
	.syntax unified
	.thumb
	.thumb_func
	.type	vTaskRemoveFromUnorderedEventList, %function
vTaskRemoveFromUnorderedEventList:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	orr	r1, r1, #-2147483648
	push	{r3, r4, r5, r6, r7, lr}
	ldrd	r4, r3, [r0, #12]
	str	r1, [r0]
	ldrd	r1, r2, [r0, #4]
	str	r2, [r1, #8]
	str	r1, [r2, #4]
	ldr	r1, [r3, #4]
	cmp	r1, r0
	it	eq
	streq	r2, [r3, #4]
	movs	r2, #0
	str	r2, [r0, #16]
	ldr	r2, [r3]
	subs	r2, r2, #1
	str	r2, [r3]
	bl	prvResetNextTaskUnblockTime
	ldrd	r1, r2, [r4, #8]
	ldr	r3, [r4, #20]
	str	r2, [r1, #8]
	str	r1, [r2, #4]
	ldr	r1, [r3, #4]
	adds	r5, r4, #4
	cmp	r1, r5
	it	eq
	streq	r2, [r3, #4]
	ldr	r2, [r3]
	ldr	r1, .L342
	subs	r2, r2, #1
	str	r2, [r3]
	ldr	r2, [r4, #44]
	ldr	r0, [r1]
	movs	r6, #1
	lsl	r3, r6, r2
	orrs	r3, r3, r0
	str	r3, [r1]
	ldr	r1, .L342+4
	movs	r3, #20
	muls	r3, r2, r3
	adds	r7, r1, r3
	ldr	r0, [r7, #4]
	str	r0, [r4, #8]
	ldr	ip, [r0, #8]
	str	ip, [r4, #12]
	str	r5, [ip, #4]
	str	r5, [r0, #8]
	ldr	r0, [r1, r3]
	str	r7, [r4, #20]
	add	r0, r0, r6
	str	r0, [r1, r3]
	ldr	r3, .L342+8
	ldr	r3, [r3]
	ldr	r3, [r3, #44]
	cmp	r2, r3
	itt	hi
	ldrhi	r3, .L342+12
	strhi	r6, [r3]
	pop	{r3, r4, r5, r6, r7, pc}
.L343:
	.align	2
.L342:
	.word	uxTopReadyPriority
	.word	pxReadyTasksLists
	.word	pxCurrentTCB
	.word	xYieldPending
	.size	vTaskRemoveFromUnorderedEventList, .-vTaskRemoveFromUnorderedEventList
	.section	.text.vTaskSetTimeOutState,"ax",%progbits
	.align	1
	.global	vTaskSetTimeOutState
	.syntax unified
	.thumb
	.thumb_func
	.type	vTaskSetTimeOutState, %function
vTaskSetTimeOutState:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	mov	r4, r0
	bl	vPortEnterCritical
	ldr	r3, .L345
	ldr	r3, [r3]
	str	r3, [r4]
	ldr	r3, .L345+4
	ldr	r3, [r3]
	str	r3, [r4, #4]
	pop	{r4, lr}
	b	vPortExitCritical
.L346:
	.align	2
.L345:
	.word	xNumOfOverflows
	.word	xTickCount
	.size	vTaskSetTimeOutState, .-vTaskSetTimeOutState
	.section	.text.vTaskInternalSetTimeOutState,"ax",%progbits
	.align	1
	.global	vTaskInternalSetTimeOutState
	.syntax unified
	.thumb
	.thumb_func
	.type	vTaskInternalSetTimeOutState, %function
vTaskInternalSetTimeOutState:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	ldr	r3, .L348
	ldr	r3, [r3]
	str	r3, [r0]
	ldr	r3, .L348+4
	ldr	r3, [r3]
	str	r3, [r0, #4]
	bx	lr
.L349:
	.align	2
.L348:
	.word	xNumOfOverflows
	.word	xTickCount
	.size	vTaskInternalSetTimeOutState, .-vTaskInternalSetTimeOutState
	.section	.text.xTaskCheckForTimeOut,"ax",%progbits
	.align	1
	.global	xTaskCheckForTimeOut
	.syntax unified
	.thumb
	.thumb_func
	.type	xTaskCheckForTimeOut, %function
xTaskCheckForTimeOut:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, lr}
	mov	r5, r1
	mov	r4, r0
	bl	vPortEnterCritical
	ldr	r3, .L358
	ldr	r1, [r3]
	ldr	r3, [r5]
	adds	r2, r3, #1
	beq	.L351
	ldr	r0, .L358+4
	ldr	r6, [r4]
	ldr	r0, [r0]
	ldr	r2, [r4, #4]
	cmp	r6, r0
	beq	.L352
	cmp	r2, r1
	bhi	.L352
.L354:
	movs	r3, #0
	str	r3, [r5]
	movs	r4, #1
.L353:
	bl	vPortExitCritical
	mov	r0, r4
	pop	{r4, r5, r6, pc}
.L352:
	subs	r0, r1, r2
	cmp	r3, r0
	bls	.L354
	subs	r3, r3, r1
	add	r3, r3, r2
	str	r3, [r5]
	mov	r0, r4
	bl	vTaskInternalSetTimeOutState
.L351:
	movs	r4, #0
	b	.L353
.L359:
	.align	2
.L358:
	.word	xTickCount
	.word	xNumOfOverflows
	.size	xTaskCheckForTimeOut, .-xTaskCheckForTimeOut
	.section	.text.vTaskMissedYield,"ax",%progbits
	.align	1
	.global	vTaskMissedYield
	.syntax unified
	.thumb
	.thumb_func
	.type	vTaskMissedYield, %function
vTaskMissedYield:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	ldr	r3, .L361
	movs	r2, #1
	str	r2, [r3]
	bx	lr
.L362:
	.align	2
.L361:
	.word	xYieldPending
	.size	vTaskMissedYield, .-vTaskMissedYield
	.section	.text.uxTaskGetTaskNumber,"ax",%progbits
	.align	1
	.global	uxTaskGetTaskNumber
	.syntax unified
	.thumb
	.thumb_func
	.type	uxTaskGetTaskNumber, %function
uxTaskGetTaskNumber:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	cbz	r0, .L363
	ldr	r0, [r0, #92]
.L363:
	bx	lr
	.size	uxTaskGetTaskNumber, .-uxTaskGetTaskNumber
	.section	.text.vTaskSetTaskNumber,"ax",%progbits
	.align	1
	.global	vTaskSetTaskNumber
	.syntax unified
	.thumb
	.thumb_func
	.type	vTaskSetTaskNumber, %function
vTaskSetTaskNumber:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	cbz	r0, .L366
	str	r1, [r0, #92]
.L366:
	bx	lr
	.size	vTaskSetTaskNumber, .-vTaskSetTaskNumber
	.section	.text.eTaskConfirmSleepModeStatus,"ax",%progbits
	.align	1
	.global	eTaskConfirmSleepModeStatus
	.syntax unified
	.thumb
	.thumb_func
	.type	eTaskConfirmSleepModeStatus, %function
eTaskConfirmSleepModeStatus:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	ldr	r3, .L377
	ldr	r3, [r3]
	cbnz	r3, .L373
	ldr	r2, .L377+4
	ldr	r0, [r2]
	cbnz	r0, .L374
	ldr	r3, .L377+8
	ldr	r3, [r3]
	cbnz	r3, .L372
	ldr	r3, .L377+12
	ldr	r0, [r3]
	ldr	r3, .L377+16
	ldr	r3, [r3]
	subs	r3, r3, #1
	cmp	r0, r3
	ite	eq
	moveq	r0, #2
	movne	r0, #1
	bx	lr
.L373:
	movs	r0, #0
	bx	lr
.L374:
	mov	r0, r3
.L372:
	bx	lr
.L378:
	.align	2
.L377:
	.word	xPendingReadyList
	.word	xYieldPending
	.word	xPendedTicks
	.word	xSuspendedTaskList
	.word	uxCurrentNumberOfTasks
	.size	eTaskConfirmSleepModeStatus, .-eTaskConfirmSleepModeStatus
	.section	.text.vTaskSetThreadLocalStoragePointer,"ax",%progbits
	.align	1
	.global	vTaskSetThreadLocalStoragePointer
	.syntax unified
	.thumb
	.thumb_func
	.type	vTaskSetThreadLocalStoragePointer, %function
vTaskSetThreadLocalStoragePointer:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	cbnz	r1, .L379
	cbnz	r0, .L381
	ldr	r3, .L382
	ldr	r0, [r3]
.L381:
	str	r2, [r0, #104]
.L379:
	bx	lr
.L383:
	.align	2
.L382:
	.word	pxCurrentTCB
	.size	vTaskSetThreadLocalStoragePointer, .-vTaskSetThreadLocalStoragePointer
	.section	.text.pvTaskGetThreadLocalStoragePointer,"ax",%progbits
	.align	1
	.global	pvTaskGetThreadLocalStoragePointer
	.syntax unified
	.thumb
	.thumb_func
	.type	pvTaskGetThreadLocalStoragePointer, %function
pvTaskGetThreadLocalStoragePointer:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	cbnz	r1, .L387
	cbnz	r0, .L386
	ldr	r3, .L388
	ldr	r0, [r3]
.L386:
	ldr	r0, [r0, #104]
	bx	lr
.L387:
	movs	r0, #0
	bx	lr
.L389:
	.align	2
.L388:
	.word	pxCurrentTCB
	.size	pvTaskGetThreadLocalStoragePointer, .-pvTaskGetThreadLocalStoragePointer
	.section	.text.vTaskGetInfo,"ax",%progbits
	.align	1
	.global	vTaskGetInfo
	.syntax unified
	.thumb
	.thumb_func
	.type	vTaskGetInfo, %function
vTaskGetInfo:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, lr}
	mov	r5, r1
	mov	r6, r2
	mov	r4, r0
	cbnz	r0, .L391
	ldr	r2, .L403
	ldr	r4, [r2]
.L391:
	str	r4, [r5]
	add	r2, r4, #52
	str	r2, [r5, #4]
	ldr	r2, [r4, #44]
	str	r2, [r5, #16]
	ldr	r2, [r4, #48]
	str	r2, [r5, #28]
	ldr	r2, [r4, #88]
	str	r2, [r5, #8]
	ldr	r2, [r4, #96]
	str	r2, [r5, #20]
	cmp	r3, #5
	ldr	r2, [r4, #108]
	str	r2, [r5, #24]
	beq	.L392
	ldr	r2, .L403
	ldr	r2, [r2]
	cmp	r2, r4
	bne	.L393
	movs	r3, #0
	strb	r3, [r5, #12]
.L394:
	cbz	r6, .L396
	ldr	r1, [r4, #48]
	movs	r2, #0
.L397:
	ldrb	r3, [r1, r2]	@ zero_extendqisi2
	cmp	r3, #165
	beq	.L398
	ubfx	r6, r2, #2, #16
.L396:
	strh	r6, [r5, #32]	@ movhi
	pop	{r4, r5, r6, pc}
.L393:
	cmp	r3, #3
	strb	r3, [r5, #12]
	bne	.L394
	bl	vTaskSuspendAll
	ldr	r3, [r4, #40]
	cbz	r3, .L395
	movs	r3, #2
	strb	r3, [r5, #12]
.L395:
	bl	xTaskResumeAll
	b	.L394
.L392:
	mov	r0, r4
	bl	eTaskGetState
	strb	r0, [r5, #12]
	b	.L394
.L398:
	adds	r2, r2, #1
	b	.L397
.L404:
	.align	2
.L403:
	.word	pxCurrentTCB
	.size	vTaskGetInfo, .-vTaskGetInfo
	.section	.text.prvListTasksWithinSingleList,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	prvListTasksWithinSingleList, %function
prvListTasksWithinSingleList:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, r6, r7, r8, r9, r10, fp, lr}
	ldr	r5, [r1]
	mov	r6, r0
	mov	r4, r1
	mov	r7, r2
	cbz	r5, .L405
	ldr	r3, [r1, #4]
	ldr	r3, [r3, #4]
	str	r3, [r1, #4]
	add	r8, r1, #8
	cmp	r3, r8
	itt	eq
	ldreq	r3, [r1, #12]
	streq	r3, [r1, #4]
	ldr	r3, [r1, #4]
	ldr	r10, [r3, #12]
	movs	r5, #0
	mov	fp, #36
.L409:
	ldr	r3, [r4, #4]
	ldr	r3, [r3, #4]
	str	r3, [r4, #4]
	cmp	r8, r3
	itt	eq
	ldreq	r3, [r8, #4]
	streq	r3, [r4, #4]
	ldr	r3, [r4, #4]
	ldr	r9, [r3, #12]
	mla	r1, fp, r5, r6
	mov	r3, r7
	movs	r2, #1
	mov	r0, r9
	bl	vTaskGetInfo
	cmp	r10, r9
	add	r5, r5, #1
	bne	.L409
.L405:
	mov	r0, r5
	pop	{r3, r4, r5, r6, r7, r8, r9, r10, fp, pc}
	.size	prvListTasksWithinSingleList, .-prvListTasksWithinSingleList
	.section	.text.uxTaskGetSystemState,"ax",%progbits
	.align	1
	.global	uxTaskGetSystemState
	.syntax unified
	.thumb
	.thumb_func
	.type	uxTaskGetSystemState, %function
uxTaskGetSystemState:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, r8, r9, r10, lr}
	mov	r7, r2
	bl	vTaskSuspendAll
	ldr	r3, .L421
	ldr	r3, [r3]
	cmp	r3, r1
	mov	r5, r0
	bhi	.L419
	ldr	r9, .L421+24
	mov	r8, #32
	movs	r4, #0
	mov	r10, #20
	movs	r6, #36
.L416:
	add	r8, r8, #-1
	mla	r0, r6, r4, r5
	movs	r2, #1
	mla	r1, r10, r8, r9
	bl	prvListTasksWithinSingleList
	add	r4, r4, r0
	cmp	r8, #0
	bne	.L416
	ldr	r3, .L421+4
	movs	r2, #2
	ldr	r1, [r3]
	mla	r0, r6, r4, r5
	bl	prvListTasksWithinSingleList
	ldr	r3, .L421+8
	add	r4, r4, r0
	ldr	r1, [r3]
	movs	r2, #2
	mla	r0, r6, r4, r5
	bl	prvListTasksWithinSingleList
	add	r4, r4, r0
	ldr	r1, .L421+12
	movs	r2, #4
	mla	r0, r6, r4, r5
	bl	prvListTasksWithinSingleList
	add	r4, r4, r0
	ldr	r1, .L421+16
	movs	r2, #3
	mla	r0, r6, r4, r5
	bl	prvListTasksWithinSingleList
	cbnz	r7, .L417
.L418:
	add	r4, r4, r0
.L415:
	bl	xTaskResumeAll
	mov	r0, r4
	pop	{r4, r5, r6, r7, r8, r9, r10, pc}
.L417:
	ldr	r3, .L421+20
	ldr	r3, [r3, #4]
	str	r3, [r7]
	b	.L418
.L419:
	movs	r4, #0
	b	.L415
.L422:
	.align	2
.L421:
	.word	uxCurrentNumberOfTasks
	.word	pxDelayedTaskList
	.word	pxOverflowDelayedTaskList
	.word	xTasksWaitingTermination
	.word	xSuspendedTaskList
	.word	-536866816
	.word	pxReadyTasksLists
	.size	uxTaskGetSystemState, .-uxTaskGetSystemState
	.section	.text.uxTaskGetStackHighWaterMark,"ax",%progbits
	.align	1
	.global	uxTaskGetStackHighWaterMark
	.syntax unified
	.thumb
	.thumb_func
	.type	uxTaskGetStackHighWaterMark, %function
uxTaskGetStackHighWaterMark:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	cbnz	r0, .L424
	ldr	r3, .L427
	ldr	r0, [r3]
.L424:
	ldr	r2, [r0, #48]
	movs	r0, #0
.L425:
	ldrb	r3, [r2, r0]	@ zero_extendqisi2
	cmp	r3, #165
	beq	.L426
	ubfx	r0, r0, #2, #16
	bx	lr
.L426:
	adds	r0, r0, #1
	b	.L425
.L428:
	.align	2
.L427:
	.word	pxCurrentTCB
	.size	uxTaskGetStackHighWaterMark, .-uxTaskGetStackHighWaterMark
	.section	.text.xTaskGetCurrentTaskHandle,"ax",%progbits
	.align	1
	.global	xTaskGetCurrentTaskHandle
	.syntax unified
	.thumb
	.thumb_func
	.type	xTaskGetCurrentTaskHandle, %function
xTaskGetCurrentTaskHandle:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	ldr	r3, .L430
	ldr	r0, [r3]
	bx	lr
.L431:
	.align	2
.L430:
	.word	pxCurrentTCB
	.size	xTaskGetCurrentTaskHandle, .-xTaskGetCurrentTaskHandle
	.section	.text.xTaskGetSchedulerState,"ax",%progbits
	.align	1
	.global	xTaskGetSchedulerState
	.syntax unified
	.thumb
	.thumb_func
	.type	xTaskGetSchedulerState, %function
xTaskGetSchedulerState:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	ldr	r3, .L435
	ldr	r3, [r3]
	cbz	r3, .L434
	ldr	r3, .L435+4
	ldr	r0, [r3]
	clz	r0, r0
	lsrs	r0, r0, #5
	lsls	r0, r0, #1
	bx	lr
.L434:
	movs	r0, #1
	bx	lr
.L436:
	.align	2
.L435:
	.word	xSchedulerRunning
	.word	uxSchedulerSuspended
	.size	xTaskGetSchedulerState, .-xTaskGetSchedulerState
	.section	.text.xTaskPriorityInherit,"ax",%progbits
	.align	1
	.global	xTaskPriorityInherit
	.syntax unified
	.thumb
	.thumb_func
	.type	xTaskPriorityInherit, %function
xTaskPriorityInherit:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, r6, r7, lr}
	mov	r4, r0
	cmp	r0, #0
	beq	.L437
	ldr	r5, .L445
	ldr	r3, [r0, #44]
	ldr	r2, [r5]
	ldr	r2, [r2, #44]
	cmp	r3, r2
	bcs	.L439
	ldr	r2, [r0, #24]
	ldr	r6, .L445+4
	cmp	r2, #0
	itttt	ge
	ldrge	r2, [r5]
	ldrge	r2, [r2, #44]
	rsbge	r2, r2, #32
	strge	r2, [r0, #24]
	movs	r2, #20
	mla	r3, r2, r3, r6
	ldr	r2, [r0, #20]
	cmp	r2, r3
	bne	.L441
	adds	r7, r0, #4
	mov	r0, r7
	bl	uxListRemove
	ldr	r1, .L445+8
	cbnz	r0, .L442
	ldr	r0, [r4, #44]
	ldr	r3, [r1]
	movs	r2, #1
	lsls	r2, r2, r0
	bic	r3, r3, r2
	str	r3, [r1]
.L442:
	ldr	r3, [r5]
	ldr	r0, [r1]
	ldr	r3, [r3, #44]
	str	r3, [r4, #44]
	movs	r2, #1
	lsls	r2, r2, r3
	orrs	r2, r2, r0
	str	r2, [r1]
	movs	r2, #20
	muls	r3, r2, r3
	adds	r1, r6, r3
	ldr	r2, [r1, #4]
	str	r2, [r4, #8]
	ldr	r0, [r2, #8]
	str	r0, [r4, #12]
	str	r7, [r0, #4]
	str	r7, [r2, #8]
	ldr	r2, [r6, r3]
	str	r1, [r4, #20]
	adds	r2, r2, #1
	str	r2, [r6, r3]
.L443:
	movs	r0, #1
.L437:
	pop	{r3, r4, r5, r6, r7, pc}
.L441:
	ldr	r3, [r5]
	ldr	r3, [r3, #44]
	str	r3, [r0, #44]
	b	.L443
.L439:
	ldr	r3, [r5]
	ldr	r0, [r0, #96]
	ldr	r3, [r3, #44]
	cmp	r0, r3
	ite	cs
	movcs	r0, #0
	movcc	r0, #1
	b	.L437
.L446:
	.align	2
.L445:
	.word	pxCurrentTCB
	.word	pxReadyTasksLists
	.word	uxTopReadyPriority
	.size	xTaskPriorityInherit, .-xTaskPriorityInherit
	.section	.text.xTaskPriorityDisinherit,"ax",%progbits
	.align	1
	.global	xTaskPriorityDisinherit
	.syntax unified
	.thumb
	.thumb_func
	.type	xTaskPriorityDisinherit, %function
xTaskPriorityDisinherit:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, r6, r7, lr}
	mov	r4, r0
	cbnz	r0, .L448
.L450:
	movs	r0, #0
.L447:
	pop	{r3, r4, r5, r6, r7, pc}
.L448:
	ldr	r3, [r0, #100]
	ldr	r1, [r0, #44]
	ldr	r2, [r0, #96]
	subs	r3, r3, #1
	cmp	r1, r2
	str	r3, [r0, #100]
	beq	.L450
	cmp	r3, #0
	bne	.L450
	adds	r5, r0, #4
	mov	r0, r5
	bl	uxListRemove
	ldr	r2, .L452
	cbnz	r0, .L451
	ldr	r0, [r4, #44]
	ldr	r3, [r2]
	movs	r1, #1
	lsls	r1, r1, r0
	bic	r3, r3, r1
	str	r3, [r2]
.L451:
	ldr	r3, [r4, #96]
	ldr	r6, [r2]
	str	r3, [r4, #44]
	rsb	r1, r3, #32
	movs	r0, #1
	str	r1, [r4, #24]
	lsl	r1, r0, r3
	orrs	r1, r1, r6
	str	r1, [r2]
	ldr	r2, .L452+4
	movs	r1, #20
	muls	r3, r1, r3
	adds	r6, r2, r3
	ldr	r1, [r6, #4]
	str	r1, [r4, #8]
	ldr	r7, [r1, #8]
	str	r7, [r4, #12]
	str	r5, [r7, #4]
	str	r5, [r1, #8]
	ldr	r1, [r2, r3]
	str	r6, [r4, #20]
	add	r1, r1, r0
	str	r1, [r2, r3]
	b	.L447
.L453:
	.align	2
.L452:
	.word	uxTopReadyPriority
	.word	pxReadyTasksLists
	.size	xTaskPriorityDisinherit, .-xTaskPriorityDisinherit
	.section	.text.vTaskPriorityDisinheritAfterTimeout,"ax",%progbits
	.align	1
	.global	vTaskPriorityDisinheritAfterTimeout
	.syntax unified
	.thumb
	.thumb_func
	.type	vTaskPriorityDisinheritAfterTimeout, %function
vTaskPriorityDisinheritAfterTimeout:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, lr}
	mov	r4, r0
	cmp	r0, #0
	beq	.L454
	ldr	r3, [r0, #96]
	cmp	r1, r3
	it	cc
	movcc	r1, r3
	ldr	r3, [r0, #44]
	cmp	r3, r1
	beq	.L454
	ldr	r2, [r0, #100]
	cmp	r2, #1
	bne	.L454
	ldr	r2, [r0, #24]
	ldr	r5, .L460
	str	r1, [r0, #44]
	cmp	r2, #0
	mov	r2, #20
	mla	r3, r2, r3, r5
	ldr	r2, [r0, #20]
	itt	ge
	rsbge	r1, r1, #32
	strge	r1, [r0, #24]
	cmp	r2, r3
	bne	.L454
	adds	r6, r0, #4
	mov	r0, r6
	bl	uxListRemove
	ldr	r3, [r4, #44]
	ldr	r1, .L460+4
	cbnz	r0, .L459
	ldr	r2, [r1]
	movs	r0, #1
	lsls	r0, r0, r3
	bic	r2, r2, r0
	str	r2, [r1]
.L459:
	ldr	r0, [r1]
	movs	r2, #1
	lsls	r2, r2, r3
	orrs	r2, r2, r0
	str	r2, [r1]
	movs	r2, #20
	muls	r3, r2, r3
	adds	r1, r5, r3
	ldr	r2, [r1, #4]
	str	r2, [r4, #8]
	ldr	r0, [r2, #8]
	str	r0, [r4, #12]
	str	r6, [r0, #4]
	str	r6, [r2, #8]
	ldr	r2, [r5, r3]
	str	r1, [r4, #20]
	adds	r2, r2, #1
	str	r2, [r5, r3]
.L454:
	pop	{r4, r5, r6, pc}
.L461:
	.align	2
.L460:
	.word	pxReadyTasksLists
	.word	uxTopReadyPriority
	.size	vTaskPriorityDisinheritAfterTimeout, .-vTaskPriorityDisinheritAfterTimeout
	.section	.text.uxTaskResetEventItemValue,"ax",%progbits
	.align	1
	.global	uxTaskResetEventItemValue
	.syntax unified
	.thumb
	.thumb_func
	.type	uxTaskResetEventItemValue, %function
uxTaskResetEventItemValue:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	ldr	r3, .L463
	ldr	r2, [r3]
	ldr	r1, [r3]
	ldr	r0, [r2, #24]
	ldr	r2, [r3]
	ldr	r3, [r1, #44]
	rsb	r3, r3, #32
	str	r3, [r2, #24]
	bx	lr
.L464:
	.align	2
.L463:
	.word	pxCurrentTCB
	.size	uxTaskResetEventItemValue, .-uxTaskResetEventItemValue
	.section	.text.pvTaskIncrementMutexHeldCount,"ax",%progbits
	.align	1
	.global	pvTaskIncrementMutexHeldCount
	.syntax unified
	.thumb
	.thumb_func
	.type	pvTaskIncrementMutexHeldCount, %function
pvTaskIncrementMutexHeldCount:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	ldr	r3, .L470
	ldr	r2, [r3]
	cbz	r2, .L466
	ldr	r1, [r3]
	ldr	r2, [r1, #100]
	adds	r2, r2, #1
	str	r2, [r1, #100]
.L466:
	ldr	r0, [r3]
	bx	lr
.L471:
	.align	2
.L470:
	.word	pxCurrentTCB
	.size	pvTaskIncrementMutexHeldCount, .-pvTaskIncrementMutexHeldCount
	.section	.text.ulTaskGenericNotifyTake,"ax",%progbits
	.align	1
	.global	ulTaskGenericNotifyTake
	.syntax unified
	.thumb
	.thumb_func
	.type	ulTaskGenericNotifyTake, %function
ulTaskGenericNotifyTake:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, r8, lr}
	ldr	r4, .L485
	mov	r5, r0
	mov	r8, r1
	mov	r7, r2
	add	r6, r5, #28
	bl	vPortEnterCritical
	ldr	r3, [r4]
	ldr	r3, [r3, r6, lsl #2]
	cbnz	r3, .L474
	ldr	r3, [r4]
	add	r3, r3, r5
	movs	r1, #1
	strb	r1, [r3, #124]
	cbz	r7, .L474
	mov	r0, r7
	bl	prvAddCurrentTaskToDelayedList
	mov	r3, #-536813568
	mov	r2, #268435456
	str	r2, [r3, #3332]
	.syntax unified
	dsb
	isb
	.thumb
	.syntax unified
.L474:
	bl	vPortExitCritical
	bl	vPortEnterCritical
	ldr	r3, [r4]
	ldr	r7, [r3, r6, lsl #2]
	cbz	r7, .L476
	ldr	r3, [r4]
	cmp	r8, #0
	beq	.L477
	movs	r2, #0
.L484:
	str	r2, [r3, r6, lsl #2]
.L476:
	ldr	r3, [r4]
	add	r3, r3, r5
	movs	r2, #0
	strb	r2, [r3, #124]
	bl	vPortExitCritical
	mov	r0, r7
	pop	{r4, r5, r6, r7, r8, pc}
.L477:
	subs	r2, r7, #1
	b	.L484
.L486:
	.align	2
.L485:
	.word	pxCurrentTCB
	.size	ulTaskGenericNotifyTake, .-ulTaskGenericNotifyTake
	.section	.text.xTaskGenericNotifyWait,"ax",%progbits
	.align	1
	.global	xTaskGenericNotifyWait
	.syntax unified
	.thumb
	.thumb_func
	.type	xTaskGenericNotifyWait, %function
xTaskGenericNotifyWait:
	@ args = 4, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, r6, r7, r8, r9, lr}
	ldr	r5, .L500
	ldr	r8, [sp, #32]
	mov	r4, r0
	mov	r6, r3
	mov	r9, r1
	mov	r7, r2
	bl	vPortEnterCritical
	ldr	r3, [r5]
	add	r3, r3, r4
	ldrb	r3, [r3, #124]	@ zero_extendqisi2
	cmp	r3, #2
	beq	.L489
	ldr	r3, [r5]
	add	r3, r3, r4, lsl #2
	movs	r1, #1
	ldr	r2, [r3, #112]
	bic	r2, r2, r9
	str	r2, [r3, #112]
	ldr	r3, [r5]
	add	r3, r3, r4
	strb	r1, [r3, #124]
	cmp	r8, #0
	beq	.L489
	mov	r0, r8
	bl	prvAddCurrentTaskToDelayedList
	mov	r3, #-536813568
	mov	r2, #268435456
	str	r2, [r3, #3332]
	.syntax unified
	dsb
	isb
	.thumb
	.syntax unified
.L489:
	bl	vPortExitCritical
	bl	vPortEnterCritical
	cbz	r6, .L491
	ldr	r3, [r5]
	add	r2, r4, #28
	ldr	r3, [r3, r2, lsl #2]
	str	r3, [r6]
.L491:
	ldr	r3, [r5]
	add	r3, r3, r4
	ldrb	r3, [r3, #124]	@ zero_extendqisi2
	cmp	r3, #2
	itttt	eq
	ldreq	r3, [r5]
	addeq	r3, r3, r4, lsl #2
	moveq	r6, #1
	ldreq	r2, [r3, #112]
	itt	eq
	biceq	r2, r2, r7
	streq	r2, [r3, #112]
	ldr	r3, [r5]
	add	r3, r3, r4
	mov	r2, #0
	it	ne
	movne	r6, #0
	strb	r2, [r3, #124]
	bl	vPortExitCritical
	mov	r0, r6
	pop	{r3, r4, r5, r6, r7, r8, r9, pc}
.L501:
	.align	2
.L500:
	.word	pxCurrentTCB
	.size	xTaskGenericNotifyWait, .-xTaskGenericNotifyWait
	.section	.text.xTaskGenericNotify,"ax",%progbits
	.align	1
	.global	xTaskGenericNotify
	.syntax unified
	.thumb
	.thumb_func
	.type	xTaskGenericNotify, %function
xTaskGenericNotify:
	@ args = 4, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, r8, lr}
	ldr	r8, [sp, #24]
	mov	r5, r0
	mov	r4, r1
	mov	r7, r2
	mov	r6, r3
	bl	vPortEnterCritical
	cmp	r8, #0
	beq	.L503
	add	r3, r4, #28
	ldr	r3, [r5, r3, lsl #2]
	str	r3, [r8]
.L503:
	adds	r3, r5, r4
	movs	r2, #2
	ldrb	r1, [r3, #124]	@ zero_extendqisi2
	strb	r2, [r3, #124]
	subs	r3, r6, #1
	uxtb	r1, r1
	cmp	r3, #3
	bhi	.L504
	tbb	[pc, r3]
.L506:
	.byte	(.L509-.L506)/2
	.byte	(.L508-.L506)/2
	.byte	(.L521-.L506)/2
	.byte	(.L505-.L506)/2
	.p2align 1
.L509:
	add	r4, r5, r4, lsl #2
	ldr	r3, [r4, #112]
	orrs	r3, r3, r7
.L520:
	str	r3, [r4, #112]
.L504:
	cmp	r1, #1
	bne	.L512
	ldrd	r1, r2, [r5, #8]
	ldr	r3, [r5, #20]
	str	r2, [r1, #8]
	str	r1, [r2, #4]
	ldr	r1, [r3, #4]
	adds	r0, r5, #4
	cmp	r1, r0
	it	eq
	streq	r2, [r3, #4]
	ldr	r2, [r3]
	ldr	r1, .L522
	subs	r2, r2, #1
	str	r2, [r3]
	ldr	r3, [r5, #44]
	ldr	r4, [r1]
	movs	r2, #1
	lsls	r2, r2, r3
	orrs	r2, r2, r4
	str	r2, [r1]
	ldr	r2, .L522+4
	movs	r1, #20
	muls	r3, r1, r3
	adds	r4, r2, r3
	ldr	r1, [r4, #4]
	str	r1, [r5, #8]
	ldr	r6, [r1, #8]
	str	r6, [r5, #12]
	str	r0, [r6, #4]
	str	r0, [r1, #8]
	ldr	r1, [r2, r3]
	str	r4, [r5, #20]
	adds	r1, r1, #1
	str	r1, [r2, r3]
	bl	prvResetNextTaskUnblockTime
	ldr	r3, .L522+8
	ldr	r2, [r5, #44]
	ldr	r3, [r3]
	ldr	r3, [r3, #44]
	cmp	r2, r3
	bls	.L512
	mov	r3, #-536813568
	mov	r2, #268435456
	str	r2, [r3, #3332]
	.syntax unified
	dsb
	isb
	.thumb
	.syntax unified
.L512:
	movs	r4, #1
.L510:
	bl	vPortExitCritical
	mov	r0, r4
	pop	{r4, r5, r6, r7, r8, pc}
.L508:
	add	r4, r5, r4, lsl #2
	ldr	r3, [r4, #112]
	adds	r3, r3, #1
	b	.L520
.L505:
	cmp	r1, #2
	beq	.L515
.L521:
	adds	r4, r4, #28
	str	r7, [r5, r4, lsl #2]
	b	.L504
.L515:
	movs	r4, #0
	b	.L510
.L523:
	.align	2
.L522:
	.word	uxTopReadyPriority
	.word	pxReadyTasksLists
	.word	pxCurrentTCB
	.size	xTaskGenericNotify, .-xTaskGenericNotify
	.section	.text.xTaskGenericNotifyFromISR,"ax",%progbits
	.align	1
	.global	xTaskGenericNotifyFromISR
	.syntax unified
	.thumb
	.thumb_func
	.type	xTaskGenericNotifyFromISR, %function
xTaskGenericNotifyFromISR:
	@ args = 8, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, lr}
	ldrd	r6, r4, [sp, #20]
	.syntax unified
		mrs r5, basepri											
	mov r7, #80												
	msr basepri, r7											
	isb														
	dsb														

	.thumb
	.syntax unified
	cbz	r6, .L525
	add	r7, r1, #28
	ldr	r7, [r0, r7, lsl #2]
	str	r7, [r6]
.L525:
	adds	r7, r0, r1
	mov	ip, #2
	ldrb	r6, [r7, #124]	@ zero_extendqisi2
	strb	ip, [r7, #124]
	subs	r3, r3, #1
	uxtb	r6, r6
	cmp	r3, #3
	bhi	.L526
	tbb	[pc, r3]
.L528:
	.byte	(.L531-.L528)/2
	.byte	(.L530-.L528)/2
	.byte	(.L548-.L528)/2
	.byte	(.L527-.L528)/2
	.p2align 1
.L531:
	add	r1, r0, r1, lsl #2
	ldr	r3, [r1, #112]
	orrs	r2, r2, r3
	str	r2, [r1, #112]
.L526:
	cmp	r6, #1
	bne	.L534
	ldr	r3, .L549
	ldr	r2, [r0, #44]
	ldr	r3, [r3]
	cmp	r3, #0
	bne	.L535
	ldrd	r6, r1, [r0, #8]
	ldr	r3, [r0, #20]
	str	r1, [r6, #8]
	str	r6, [r1, #4]
	ldr	r6, [r3, #4]
	adds	r7, r0, #4
	cmp	r6, r7
	it	eq
	streq	r1, [r3, #4]
	ldr	r1, [r3]
	subs	r1, r1, #1
	str	r1, [r3]
	ldr	r1, .L549+4
	movs	r3, #1
	ldr	r6, [r1]
	lsls	r3, r3, r2
	orrs	r3, r3, r6
	str	r3, [r1]
	ldr	r1, .L549+8
	movs	r3, #20
	muls	r3, r2, r3
	add	ip, r1, r3
	ldr	r6, [ip, #4]
	str	r6, [r0, #8]
	ldr	lr, [r6, #8]
	str	lr, [r0, #12]
	str	r7, [lr, #4]
	str	r7, [r6, #8]
	str	ip, [r0, #20]
	ldr	r0, [r1, r3]
	adds	r0, r0, #1
	str	r0, [r1, r3]
.L537:
	ldr	r3, .L549+12
	ldr	r3, [r3]
	ldr	r3, [r3, #44]
	cmp	r2, r3
	bls	.L534
	movs	r3, #1
	cbz	r4, .L539
	str	r3, [r4]
.L539:
	ldr	r2, .L549+16
	str	r3, [r2]
.L534:
	movs	r0, #1
.L532:
	.syntax unified
		msr basepri, r5	
	.thumb
	.syntax unified
	pop	{r4, r5, r6, r7, pc}
.L530:
	add	r1, r0, r1, lsl #2
	ldr	r3, [r1, #112]
	adds	r3, r3, #1
	str	r3, [r1, #112]
	b	.L526
.L527:
	cmp	r6, #2
	beq	.L540
.L548:
	adds	r1, r1, #28
	str	r2, [r0, r1, lsl #2]
	b	.L526
.L535:
	ldr	r3, .L549+20
	ldr	r1, [r3, #4]
	str	r1, [r0, #28]
	ldr	r7, [r1, #8]
	str	r7, [r0, #32]
	add	r6, r0, #24
	str	r6, [r7, #4]
	str	r6, [r1, #8]
	ldr	r1, [r3]
	str	r3, [r0, #40]
	adds	r1, r1, #1
	str	r1, [r3]
	b	.L537
.L540:
	movs	r0, #0
	b	.L532
.L550:
	.align	2
.L549:
	.word	uxSchedulerSuspended
	.word	uxTopReadyPriority
	.word	pxReadyTasksLists
	.word	pxCurrentTCB
	.word	xYieldPending
	.word	xPendingReadyList
	.size	xTaskGenericNotifyFromISR, .-xTaskGenericNotifyFromISR
	.section	.text.vTaskGenericNotifyGiveFromISR,"ax",%progbits
	.align	1
	.global	vTaskGenericNotifyGiveFromISR
	.syntax unified
	.thumb
	.thumb_func
	.type	vTaskGenericNotifyGiveFromISR, %function
vTaskGenericNotifyGiveFromISR:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, lr}
	.syntax unified
		mrs r4, basepri											
	mov r3, #80												
	msr basepri, r3											
	isb														
	dsb														

	.thumb
	.syntax unified
	adds	r3, r0, r1
	movs	r6, #2
	add	r1, r0, r1, lsl #2
	ldrb	r5, [r3, #124]	@ zero_extendqisi2
	strb	r6, [r3, #124]
	ldr	r3, [r1, #112]
	cmp	r5, #1
	add	r3, r3, #1
	str	r3, [r1, #112]
	bne	.L553
	ldr	r3, .L562
	ldr	r1, [r0, #44]
	ldr	r3, [r3]
	cmp	r3, #0
	bne	.L554
	ldrd	r6, r5, [r0, #8]
	ldr	r3, [r0, #20]
	str	r5, [r6, #8]
	str	r6, [r5, #4]
	ldr	r6, [r3, #4]
	adds	r7, r0, #4
	cmp	r6, r7
	it	eq
	streq	r5, [r3, #4]
	ldr	r5, [r3]
	subs	r5, r5, #1
	str	r5, [r3]
	ldr	r5, .L562+4
	movs	r3, #1
	ldr	r6, [r5]
	lsls	r3, r3, r1
	orrs	r3, r3, r6
	str	r3, [r5]
	ldr	r5, .L562+8
	movs	r3, #20
	muls	r3, r1, r3
	add	ip, r5, r3
	ldr	r6, [ip, #4]
	str	r6, [r0, #8]
	ldr	lr, [r6, #8]
	str	lr, [r0, #12]
	str	r7, [lr, #4]
	str	r7, [r6, #8]
	str	ip, [r0, #20]
	ldr	r0, [r5, r3]
	adds	r0, r0, #1
	str	r0, [r5, r3]
.L556:
	ldr	r3, .L562+12
	ldr	r3, [r3]
	ldr	r3, [r3, #44]
	cmp	r1, r3
	bls	.L553
	movs	r3, #1
	cbz	r2, .L558
	str	r3, [r2]
.L558:
	ldr	r2, .L562+16
	str	r3, [r2]
.L553:
	.syntax unified
		msr basepri, r4	
	.thumb
	.syntax unified
	pop	{r4, r5, r6, r7, pc}
.L554:
	ldr	r3, .L562+20
	ldr	r5, [r3, #4]
	str	r5, [r0, #28]
	ldr	r7, [r5, #8]
	str	r7, [r0, #32]
	add	r6, r0, #24
	str	r6, [r7, #4]
	str	r6, [r5, #8]
	str	r3, [r0, #40]
	ldr	r0, [r3]
	adds	r0, r0, #1
	str	r0, [r3]
	b	.L556
.L563:
	.align	2
.L562:
	.word	uxSchedulerSuspended
	.word	uxTopReadyPriority
	.word	pxReadyTasksLists
	.word	pxCurrentTCB
	.word	xYieldPending
	.word	xPendingReadyList
	.size	vTaskGenericNotifyGiveFromISR, .-vTaskGenericNotifyGiveFromISR
	.section	.text.xTaskGenericNotifyStateClear,"ax",%progbits
	.align	1
	.global	xTaskGenericNotifyStateClear
	.syntax unified
	.thumb
	.thumb_func
	.type	xTaskGenericNotifyStateClear, %function
xTaskGenericNotifyStateClear:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, lr}
	mov	r5, r1
	mov	r4, r0
	cbnz	r0, .L565
	ldr	r3, .L568
	ldr	r4, [r3]
.L565:
	add	r4, r4, r5
	bl	vPortEnterCritical
	ldrb	r3, [r4, #124]	@ zero_extendqisi2
	movs	r0, #0
	cmp	r3, #2
	itet	eq
	strbeq	r0, [r4, #124]
	movne	r4, r0
	moveq	r4, #1
	bl	vPortExitCritical
	mov	r0, r4
	pop	{r3, r4, r5, pc}
.L569:
	.align	2
.L568:
	.word	pxCurrentTCB
	.size	xTaskGenericNotifyStateClear, .-xTaskGenericNotifyStateClear
	.section	.text.ulTaskGenericNotifyValueClear,"ax",%progbits
	.align	1
	.global	ulTaskGenericNotifyValueClear
	.syntax unified
	.thumb
	.thumb_func
	.type	ulTaskGenericNotifyValueClear, %function
ulTaskGenericNotifyValueClear:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, lr}
	mov	r6, r1
	mov	r5, r2
	mov	r4, r0
	cbnz	r0, .L571
	ldr	r3, .L572
	ldr	r4, [r3]
.L571:
	add	r4, r4, r6, lsl #2
	bl	vPortEnterCritical
	ldr	r6, [r4, #112]
	ldr	r3, [r4, #112]
	bic	r3, r3, r5
	str	r3, [r4, #112]
	bl	vPortExitCritical
	mov	r0, r6
	pop	{r4, r5, r6, pc}
.L573:
	.align	2
.L572:
	.word	pxCurrentTCB
	.size	ulTaskGenericNotifyValueClear, .-ulTaskGenericNotifyValueClear
	.section	.text.ulTaskGetIdleRunTimeCounter,"ax",%progbits
	.align	1
	.global	ulTaskGetIdleRunTimeCounter
	.syntax unified
	.thumb
	.thumb_func
	.type	ulTaskGetIdleRunTimeCounter, %function
ulTaskGetIdleRunTimeCounter:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	ldr	r3, .L575
	ldr	r3, [r3]
	ldr	r0, [r3, #108]
	bx	lr
.L576:
	.align	2
.L575:
	.word	xIdleTaskHandle
	.size	ulTaskGetIdleRunTimeCounter, .-ulTaskGetIdleRunTimeCounter
	.section	.text.ulTaskGetIdleRunTimePercent,"ax",%progbits
	.align	1
	.global	ulTaskGetIdleRunTimePercent
	.syntax unified
	.thumb
	.thumb_func
	.type	ulTaskGetIdleRunTimePercent, %function
ulTaskGetIdleRunTimePercent:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	ldr	r3, .L580
	ldr	r3, [r3, #4]
	cmp	r3, #99
	itttt	hi
	ldrhi	r2, .L580+4
	ldrhi	r2, [r2]
	movhi	r1, #100
	ldrhi	r0, [r2, #108]
	itte	hi
	udivhi	r3, r3, r1
	udivhi	r0, r0, r3
	movls	r0, #0
	bx	lr
.L581:
	.align	2
.L580:
	.word	-536866816
	.word	xIdleTaskHandle
	.size	ulTaskGetIdleRunTimePercent, .-ulTaskGetIdleRunTimePercent
	.section	.bss.ulTotalRunTime,"aw",%nobits
	.align	2
	.type	ulTotalRunTime, %object
	.size	ulTotalRunTime, 4
ulTotalRunTime:
	.space	4
	.section	.bss.ulTaskSwitchedInTime,"aw",%nobits
	.align	2
	.type	ulTaskSwitchedInTime, %object
	.size	ulTaskSwitchedInTime, 4
ulTaskSwitchedInTime:
	.space	4
	.section	.bss.uxSchedulerSuspended,"aw",%nobits
	.align	2
	.type	uxSchedulerSuspended, %object
	.size	uxSchedulerSuspended, 4
uxSchedulerSuspended:
	.space	4
	.global	uxTopUsedPriority
	.section	.data.uxTopUsedPriority,"aw"
	.align	2
	.type	uxTopUsedPriority, %object
	.size	uxTopUsedPriority, 4
uxTopUsedPriority:
	.word	31
	.section	.bss.xIdleTaskHandle,"aw",%nobits
	.align	2
	.type	xIdleTaskHandle, %object
	.size	xIdleTaskHandle, 4
xIdleTaskHandle:
	.space	4
	.section	.bss.xNextTaskUnblockTime,"aw",%nobits
	.align	2
	.type	xNextTaskUnblockTime, %object
	.size	xNextTaskUnblockTime, 4
xNextTaskUnblockTime:
	.space	4
	.section	.bss.uxTaskNumber,"aw",%nobits
	.align	2
	.type	uxTaskNumber, %object
	.size	uxTaskNumber, 4
uxTaskNumber:
	.space	4
	.section	.bss.xNumOfOverflows,"aw",%nobits
	.align	2
	.type	xNumOfOverflows, %object
	.size	xNumOfOverflows, 4
xNumOfOverflows:
	.space	4
	.section	.bss.xYieldPending,"aw",%nobits
	.align	2
	.type	xYieldPending, %object
	.size	xYieldPending, 4
xYieldPending:
	.space	4
	.section	.bss.xPendedTicks,"aw",%nobits
	.align	2
	.type	xPendedTicks, %object
	.size	xPendedTicks, 4
xPendedTicks:
	.space	4
	.section	.bss.xSchedulerRunning,"aw",%nobits
	.align	2
	.type	xSchedulerRunning, %object
	.size	xSchedulerRunning, 4
xSchedulerRunning:
	.space	4
	.section	.bss.uxTopReadyPriority,"aw",%nobits
	.align	2
	.type	uxTopReadyPriority, %object
	.size	uxTopReadyPriority, 4
uxTopReadyPriority:
	.space	4
	.section	.bss.xTickCount,"aw",%nobits
	.align	2
	.type	xTickCount, %object
	.size	xTickCount, 4
xTickCount:
	.space	4
	.section	.bss.uxCurrentNumberOfTasks,"aw",%nobits
	.align	2
	.type	uxCurrentNumberOfTasks, %object
	.size	uxCurrentNumberOfTasks, 4
uxCurrentNumberOfTasks:
	.space	4
	.global	FreeRTOS_errno
	.section	.bss.FreeRTOS_errno,"aw",%nobits
	.align	2
	.type	FreeRTOS_errno, %object
	.size	FreeRTOS_errno, 4
FreeRTOS_errno:
	.space	4
	.section	.bss.xSuspendedTaskList,"aw",%nobits
	.align	2
	.type	xSuspendedTaskList, %object
	.size	xSuspendedTaskList, 20
xSuspendedTaskList:
	.space	20
	.section	.bss.uxDeletedTasksWaitingCleanUp,"aw",%nobits
	.align	2
	.type	uxDeletedTasksWaitingCleanUp, %object
	.size	uxDeletedTasksWaitingCleanUp, 4
uxDeletedTasksWaitingCleanUp:
	.space	4
	.section	.bss.xTasksWaitingTermination,"aw",%nobits
	.align	2
	.type	xTasksWaitingTermination, %object
	.size	xTasksWaitingTermination, 20
xTasksWaitingTermination:
	.space	20
	.section	.bss.xPendingReadyList,"aw",%nobits
	.align	2
	.type	xPendingReadyList, %object
	.size	xPendingReadyList, 20
xPendingReadyList:
	.space	20
	.section	.bss.pxOverflowDelayedTaskList,"aw",%nobits
	.align	2
	.type	pxOverflowDelayedTaskList, %object
	.size	pxOverflowDelayedTaskList, 4
pxOverflowDelayedTaskList:
	.space	4
	.section	.bss.pxDelayedTaskList,"aw",%nobits
	.align	2
	.type	pxDelayedTaskList, %object
	.size	pxDelayedTaskList, 4
pxDelayedTaskList:
	.space	4
	.section	.bss.xDelayedTaskList2,"aw",%nobits
	.align	2
	.type	xDelayedTaskList2, %object
	.size	xDelayedTaskList2, 20
xDelayedTaskList2:
	.space	20
	.section	.bss.xDelayedTaskList1,"aw",%nobits
	.align	2
	.type	xDelayedTaskList1, %object
	.size	xDelayedTaskList1, 20
xDelayedTaskList1:
	.space	20
	.section	.bss.pxReadyTasksLists,"aw",%nobits
	.align	2
	.type	pxReadyTasksLists, %object
	.size	pxReadyTasksLists, 640
pxReadyTasksLists:
	.space	640
	.global	pxCurrentTCB
	.section	.bss.pxCurrentTCB,"aw",%nobits
	.align	2
	.type	pxCurrentTCB, %object
	.size	pxCurrentTCB, 4
pxCurrentTCB:
	.space	4
