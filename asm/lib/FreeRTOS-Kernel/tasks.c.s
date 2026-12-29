@ Main firmware build of lib/FreeRTOS-Kernel/tasks.c
@ hand-written: prvAddCurrentTaskToDelayedList prvIdleTask prvResetNextTaskUnblockTime vTaskSuspendAll vTaskSwitchContext xTaskGetSchedulerState xTaskIncrementTick xTaskRemoveFromEventList xTaskResumeAll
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
@ static void prvAddCurrentTaskToDelayedList(TickType_t xTicksToWait, const BaseType_t xCanBlockIndefinitely)
@
@ Runs with interrupts masked or the scheduler suspended. In the second case an interrupt
@ can come at any point, but then it leaves the state lists and the tick count alone.
@
@ Offsets. List: 0 number of items, 4 index. Item: 0 value, 4 next, 8 previous, 16 list.
@ Task: 4 state item, 44 priority.
@
@ r4 address of uxSchedulerSuspended, r5 task, r6 its state item
	.section	.text.prvAddCurrentTaskToDelayedList,"ax",%progbits
	.align	3
	.syntax unified
	.thumb
	.thumb_func
	.type	prvAddCurrentTaskToDelayedList, %function
prvAddCurrentTaskToDelayedList:
	push	{r4, r5, r6}
	movw	r4, #:lower16:uxSchedulerSuspended
	movt	r4, #:upper16:uxSchedulerSuspended
	ldr	r5, [r4, #pxCurrentTCB-uxSchedulerSuspended]
	ldrd	r2, r3, [r5, #8]	@ next, previous
	adds	r6, r5, #4
	str	r3, [r2, #8]
	str	r2, [r3, #4]
	ldr	r2, [r5, #20]		@ list
	ldr	ip, [r2, #4]
	cmp	ip, r6
	it	eq
	streq	r3, [r2, #4]		@ the index was on this item
	ldr	r3, [r2]
	subs	r3, r3, #1
	str	r3, [r2]
	bne	1f
	ldr	r2, [r5, #44]		@ no other ready task with this priority
	movs	r3, #1
	lsls	r3, r3, r2
	ldr.n	r2, [r4, #uxTopReadyPriority-uxSchedulerSuspended]
	bics	r2, r2, r3
	str.n	r2, [r4, #uxTopReadyPriority-uxSchedulerSuspended]
1:	adds	r3, r0, #1
	bne	2f
	cbnz	r1, .Lad_forever
2:	ldr.n	r3, [r4, #xTickCount-uxSchedulerSuspended]
	mov	r1, r6
	adds	r3, r3, r0		@ wake time
	str	r3, [r6]
	bcs	3f
	ldr.n	r2, [r4, #xNextTaskUnblockTime-uxSchedulerSuspended]
	ldr.n	r0, [r4, #pxDelayedTaskList-uxSchedulerSuspended]
	cmp	r3, r2
	it	lo
	strlo.n	r3, [r4, #xNextTaskUnblockTime-uxSchedulerSuspended]
	pop	{r4, r5, r6}
	b	vListInsert
3:	ldr.n	r0, [r4, #pxOverflowDelayedTaskList-uxSchedulerSuspended]
	pop	{r4, r5, r6}
	b	vListInsert

.Lad_forever:
	add	r3, r4, #xSuspendedTaskList-uxSchedulerSuspended
	ldr	r2, [r3, #4]		@ goes in front of the index
	ldr	r0, [r2, #8]
	str	r2, [r5, #8]
	str	r0, [r5, #12]
	str	r3, [r5, #20]
	str	r6, [r0, #4]
	str	r6, [r2, #8]
	ldr	r2, [r3]
	adds	r2, r2, #1
	str	r2, [r3]
	pop	{r4, r5, r6}
	bx	lr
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
@ static void prvResetNextTaskUnblockTime(void)
@
@ The end marker of a list has the value 0xffffffff and is its own neighbour in an empty
@ list, so an empty list needs no check. Runs with interrupts masked.
	.section	.text.prvResetNextTaskUnblockTime,"ax",%progbits
	.align	3
	.syntax unified
	.thumb
	.thumb_func
	.type	prvResetNextTaskUnblockTime, %function
prvResetNextTaskUnblockTime:
	movw	r2, #:lower16:uxSchedulerSuspended
	movt	r2, #:upper16:uxSchedulerSuspended
	ldr.n	r3, [r2, #pxDelayedTaskList-uxSchedulerSuspended]
	ldr	r3, [r3, #12]
	ldr	r3, [r3]
	str.n	r3, [r2, #xNextTaskUnblockTime-uxSchedulerSuspended]
	bx	lr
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
@ void vTaskSuspendAll(void)
@
@ uxSchedulerSuspended and xSchedulerRunning are static in C. They are made visible
@ here for __furi_critical_enter, which doesn't link without this file.
	.section	.text.vTaskSuspendAll,"ax",%progbits
	.align	3
	.global	vTaskSuspendAll
	.global	uxSchedulerSuspended
	.global	xSchedulerRunning
	.syntax unified
	.thumb
	.thumb_func
	.type	vTaskSuspendAll, %function
vTaskSuspendAll:
	movw	r2, #:lower16:uxSchedulerSuspended
	movt	r2, #:upper16:uxSchedulerSuspended
	ldr	r3, [r2]
	adds	r3, r3, #1
	str	r3, [r2]
	bx	lr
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
@ BaseType_t xTaskIncrementTick(void)
@
@ Always runs with interrupts masked. Most ticks don't wake a task and need no stack.
@
@ Offsets. List: 0 number of items, 4 index, 8 end marker (12 first item, 16 last item).
@ Item: 0 value, 4 next, 8 previous, 12 owner, 16 list. Task: 4 state item, 24 event item, 44 priority.
@ The value of the end marker is 0xffffffff and it is its own neighbour in an empty list, so
@ the value of the "first item" is the next wake time in any case.
	.section	.text.xTaskIncrementTick,"ax",%progbits
	.align	3
	.global	xTaskIncrementTick
	.global	prvAddTaskToReadyList
	.syntax unified
	.thumb
	.thumb_func
	.type	xTaskIncrementTick, %function
xTaskIncrementTick:
	movw	r2, #:lower16:uxSchedulerSuspended
	movt	r2, #:upper16:uxSchedulerSuspended
	ldr	r3, [r2]
	cbnz	r3, .Lit_pended
	ldr.n	r1, [r2, #xTickCount-uxSchedulerSuspended]
	adds	r1, r1, #1		@ r1 = new tick count
	str.n	r1, [r2, #xTickCount-uxSchedulerSuspended]
	beq	.Lit_wrap
.Lit_compare:
	ldr.n	r3, [r2, #xNextTaskUnblockTime-uxSchedulerSuspended]
	movs	r0, #0			@ r0 = switch to another task
	cmp	r1, r3
	bhs	.Lit_expired
.Lit_slice:
	ldr	r3, [r2, #pxCurrentTCB-uxSchedulerSuspended]
	ldr.n	r1, [r2, #xYieldPending-uxSchedulerSuspended]
	ldr	r3, [r3, #44]
	add	r3, r3, r3, lsl #2
	add	r3, r2, r3, lsl #2
	ldr	r3, [r3, #pxReadyTasksLists-uxSchedulerSuspended]
	cmp	r3, #1			@ ready tasks with the priority of the current one
	it	hi
	movhi	r0, #1
	cmp	r1, #0
	it	ne
	movne	r0, #1
	bx	lr

.Lit_pended:				@ xTaskResumeAll does it later
	ldr.n	r3, [r2, #xPendedTicks-uxSchedulerSuspended]
	adds	r3, r3, #1
	str.n	r3, [r2, #xPendedTicks-uxSchedulerSuspended]
	movs	r0, #0
	bx	lr

.Lit_wrap:				@ the tick count is 0 again: swap the delayed lists
	ldr.n	r0, [r2, #pxOverflowDelayedTaskList-uxSchedulerSuspended]
	ldr.n	r3, [r2, #pxDelayedTaskList-uxSchedulerSuspended]
	str.n	r0, [r2, #pxDelayedTaskList-uxSchedulerSuspended]
	str.n	r3, [r2, #pxOverflowDelayedTaskList-uxSchedulerSuspended]
	ldr.n	r3, [r2, #xNumOfOverflows-uxSchedulerSuspended]
	adds	r3, r3, #1
	str.n	r3, [r2, #xNumOfOverflows-uxSchedulerSuspended]
	ldr	r3, [r0, #12]
	ldr	r3, [r3]
	str.n	r3, [r2, #xNextTaskUnblockTime-uxSchedulerSuspended]
	b	.Lit_compare

	@ r4 address of uxSchedulerSuspended, r5 task, r6 switch to another task
.Lit_expired:
	push	{r4, r5, r6, lr}
	mov	r4, r2
	movs	r6, #0
1:	ldr.n	r3, [r4, #pxDelayedTaskList-uxSchedulerSuspended]
	ldr	r0, [r3]
	ldr	r3, [r3, #12]
	ldr.n	r1, [r4, #xTickCount-uxSchedulerSuspended]
	ldr	r2, [r3]		@ wake time
	cbz	r0, 3f
	cmp	r1, r2
	blo	3f
	ldr	r5, [r3, #12]
	adds	r0, r5, #4
	bl	uxListRemove
	ldr	r3, [r5, #40]
	cbz	r3, 2f			@ doesn't wait for an event
	add	r0, r5, #24
	bl	uxListRemove
2:	bl	prvAddTaskToReadyList
	it	hi
	movhi	r6, #1
	b	1b
3:	str.n	r2, [r4, #xNextTaskUnblockTime-uxSchedulerSuspended]
	mov	r0, r6
	mov	r2, r4
	pop	{r4, r5, r6, lr}
	b	.Lit_slice

	@ Also for xTaskResumeAll. r4 address of uxSchedulerSuspended, r5 task that is in no list.
	@ Flags: priority of the task compared with the current one. Changes r0-r3 and ip.
	.thumb_func
prvAddTaskToReadyList:
	ldr	r3, [r5, #44]
	ldr.n	r1, [r4, #uxTopReadyPriority-uxSchedulerSuspended]
	movs	r2, #1
	lsls	r2, r2, r3
	orrs	r1, r1, r2
	str.n	r1, [r4, #uxTopReadyPriority-uxSchedulerSuspended]
	add	r2, r3, r3, lsl #2
	add	r2, r4, r2, lsl #2
	adds.n	r2, #pxReadyTasksLists-uxSchedulerSuspended
	ldr	r1, [r2, #4]		@ goes in front of the index
	ldr	r0, [r1, #8]
	str	r1, [r5, #8]
	str	r0, [r5, #12]
	str	r2, [r5, #20]
	add	ip, r5, #4
	str	ip, [r0, #4]
	str	ip, [r1, #8]
	ldr	r1, [r2]
	adds	r1, r1, #1
	str	r1, [r2]
	ldr	r1, [r4, #pxCurrentTCB-uxSchedulerSuspended]
	ldr	r1, [r1, #44]
	cmp	r3, r1
	bx	lr
	.size	xTaskIncrementTick, .-xTaskIncrementTick
@ BaseType_t xTaskResumeAll(void)
@
@ Nearly always nothing happened while the scheduler was suspended. Then this only counts
@ uxSchedulerSuspended down, without masking interrupts: every interrupt clears the
@ exclusive mark, so when one came after ldrex, strex fails and everything is read again.
@ After strex the scheduler runs and interrupts do their work themselves.
@
@ Offsets. List: 0 number of items, 12 first item. Item: 12 owner.
@ Task: 4 state item, 24 event item, 44 priority.
	.section	.text.xTaskResumeAll,"ax",%progbits
	.align	3
	.global	xTaskResumeAll
	.syntax unified
	.thumb
	.thumb_func
	.type	xTaskResumeAll, %function
xTaskResumeAll:
	movw	r2, #:lower16:uxSchedulerSuspended
	movt	r2, #:upper16:uxSchedulerSuspended
1:	ldrex	r3, [r2]
	ldr.n	r0, [r2, #xPendingReadyList-uxSchedulerSuspended]
	ldr.n	r1, [r2, #xPendedTicks-uxSchedulerSuspended]
	orrs	r0, r0, r1
	ldr.n	r1, [r2, #xYieldPending-uxSchedulerSuspended]
	orrs	r0, r0, r1
	bne	.Lra_work
	ldr.n	r1, [r2, #xSchedulerRunning-uxSchedulerSuspended]
	cbz	r1, .Lra_work		@ before the start a critical section leaves the mask on
	subs	r3, r3, #1
	strex	r0, r3, [r2]
	cmp	r0, #0
	bne	1b
	bx	lr			@ 0: no switch

	@ r4 address of uxSchedulerSuspended, r5 task or number of ticks
.Lra_work:
	push	{r4, r5, lr}
	mov	r4, r2
	bl	vPortEnterCritical
	ldr	r3, [r4]
	subs	r3, r3, #1
	str	r3, [r4]
	bne	.Lra_no			@ still suspended
	ldr.n	r3, [r4, #uxCurrentNumberOfTasks-uxSchedulerSuspended]
	cbz	r3, .Lra_no
	ldr.n	r3, [r4, #xPendingReadyList-uxSchedulerSuspended]
	cbz	r3, .Lra_ticks
1:	ldr.n	r3, [r4, #xPendingReadyList+12-uxSchedulerSuspended]
	ldr	r5, [r3, #12]
	add	r0, r5, #24
	bl	uxListRemove
	adds	r0, r5, #4
	bl	uxListRemove
	bl	prvAddTaskToReadyList
	blo	2f
	movs	r3, #1
	str.n	r3, [r4, #xYieldPending-uxSchedulerSuspended]
2:	ldr.n	r3, [r4, #xPendingReadyList-uxSchedulerSuspended]
	cmp	r3, #0
	bne	1b
	bl	prvResetNextTaskUnblockTime
.Lra_ticks:
	ldr.n	r5, [r4, #xPendedTicks-uxSchedulerSuspended]
	cbz	r5, .Lra_yield
1:	bl	xTaskIncrementTick
	cbz	r0, 2f
	movs	r3, #1
	str.n	r3, [r4, #xYieldPending-uxSchedulerSuspended]
2:	subs	r5, r5, #1
	bne	1b
	str.n	r5, [r4, #xPendedTicks-uxSchedulerSuspended]
.Lra_yield:
	ldr.n	r3, [r4, #xYieldPending-uxSchedulerSuspended]
	cbz	r3, .Lra_no
	mov	r3, #0xe000e000
	mov	r2, #0x10000000		@ PENDSVSET
	str	r2, [r3, #0xd04]	@ ICSR
	dsb
	isb
	bl	vPortExitCritical
	movs	r0, #1
	pop	{r4, r5, pc}
.Lra_no:
	bl	vPortExitCritical
	movs	r0, #0
	pop	{r4, r5, pc}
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
	push	{r3, r4, r5, lr}
	mov	r5, r0
	mov	r4, r1
	bl	vTaskSuspendAll
	ldr	r3, .L259
	ldr	r2, [r5]
	ldr	r0, [r3]
	adds	r4, r2, r4
	ite	cs
	movcs	r1, #1
	movcc	r1, #0
	cmp	r2, r0
	bls	.L250
	cbz	r1, .L251
.L258:
	cmp	r0, r4
	bcc	.L252
.L251:
	str	r4, [r5]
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
	pop	{r3, r4, r5, pc}
.L250:
	cmp	r1, #0
	beq	.L258
.L252:
	str	r4, [r5]
	subs	r0, r4, r0
	movs	r1, #0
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
	push	{r4, lr}
	mov	r4, r0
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
	pop	{r4, pc}
.L262:
	bl	vTaskSuspendAll
	movs	r1, #0
	mov	r0, r4
	bl	prvAddCurrentTaskToDelayedList
	bl	xTaskResumeAll
	cmp	r0, #0
	beq	.L264
	b	.L261
	.size	vTaskDelay, .-vTaskDelay
@ static void prvIdleTask(void* pvParameters)
@
@ Short waits don't suspend the scheduler: interrupts are off from the check up to wfi, and
@ an interrupt that comes in between ends wfi at once. It then runs at cpsie, so a tick is
@ counted and a task is woken right there instead of being replayed by xTaskResumeAll.
@ Only a real sleep, where the tick stops, suspends the scheduler as before.
@
@ Never returns, so nothing is saved. r4 = address of uxSchedulerSuspended.
	.section	.text.prvIdleTask,"ax",%progbits
	.align	3
	.syntax unified
	.thumb
	.thumb_func
	.type	prvIdleTask, %function
prvIdleTask:
	movw	r4, #:lower16:uxSchedulerSuspended
	movt	r4, #:upper16:uxSchedulerSuspended
.Lid_loop:
	cpsid	i
	ldr.n	r3, [r4, #uxDeletedTasksWaitingCleanUp-uxSchedulerSuspended]
	cbnz	r3, .Lid_clean
	ldr.n	r2, [r4, #xYieldPending-uxSchedulerSuspended]
	ldr	r3, [r4, #pxReadyTasksLists-uxSchedulerSuspended]
	cbnz	r2, .Lid_switch
	cmp	r3, #1			@ another task with priority 0 is ready
	bhi	.Lid_switch
	ldr.n	r3, [r4, #uxTopReadyPriority-uxSchedulerSuspended]
	cmp	r3, #1			@ a task with a higher priority is ready
	bhi	.Lid_go
	ldr.n	r0, [r4, #xNextTaskUnblockTime-uxSchedulerSuspended]
	ldr.n	r3, [r4, #xTickCount-uxSchedulerSuspended]
	subs	r0, r0, r3		@ ticks until the next task wakes up
	beq	.Lid_go
	cmp	r0, #4			@ FURI_HAL_OS_MIN_SLEEP
	blo	.Lid_wait
	bl	furi_hal_power_sleep_available
	cbnz	r0, .Lid_sleep
.Lid_wait:
	wfi
.Lid_go:
	cpsie	i
	isb				@ waiting interrupts run here
	b	.Lid_loop

.Lid_switch:
	mov	r3, #0xe000e000
	mov	r2, #0x10000000		@ PENDSVSET
	str	r2, [r3, #0xd04]	@ ICSR
	dsb
	b	.Lid_go

.Lid_sleep:
	cpsie	i
	bl	vTaskSuspendAll
	bl	prvGetExpectedIdleTime
	cbz	r0, 1f
	bl	vPortSuppressTicksAndSleep
1:	bl	xTaskResumeAll
	b	.Lid_loop

.Lid_clean:				@ prvCheckTasksWaitingTermination
	cpsie	i
	bl	vPortEnterCritical
	ldr.n	r3, [r4, #xTasksWaitingTermination+12-uxSchedulerSuspended]
	ldr	r5, [r3, #12]
	adds	r0, r5, #4
	bl	uxListRemove
	ldr.n	r3, [r4, #uxCurrentNumberOfTasks-uxSchedulerSuspended]
	subs	r3, r3, #1
	str.n	r3, [r4, #uxCurrentNumberOfTasks-uxSchedulerSuspended]
	ldr.n	r3, [r4, #uxDeletedTasksWaitingCleanUp-uxSchedulerSuspended]
	subs	r3, r3, #1
	str.n	r3, [r4, #uxDeletedTasksWaitingCleanUp-uxSchedulerSuspended]
	bl	vPortExitCritical
	mov	r0, r5
	bl	prvDeleteTCB
	b	.Lid_loop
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
	mov	r5, r0
	bl	vTaskSuspendAll
	ldr	r8, .L290+16
	movs	r6, #32
	movs	r7, #20
.L284:
	subs	r6, r6, #1
	mov	r1, r5
	mla	r0, r7, r6, r8
	bl	prvSearchForNameWithinSingleList
	mov	r4, r0
	cbnz	r0, .L283
	cmp	r6, #0
	bne	.L284
	ldr	r3, .L290
	mov	r1, r5
	ldr	r0, [r3]
	bl	prvSearchForNameWithinSingleList
	mov	r4, r0
	cbnz	r0, .L283
	ldr	r3, .L290+4
	mov	r1, r5
	ldr	r0, [r3]
	bl	prvSearchForNameWithinSingleList
	mov	r4, r0
	cbnz	r0, .L283
	ldr	r0, .L290+8
	mov	r1, r5
	bl	prvSearchForNameWithinSingleList
	mov	r4, r0
	cbnz	r0, .L283
	ldr	r0, .L290+12
	mov	r1, r5
	bl	prvSearchForNameWithinSingleList
	mov	r4, r0
.L283:
	bl	xTaskResumeAll
	mov	r0, r4
	pop	{r4, r5, r6, r7, r8, pc}
.L291:
	.align	2
.L290:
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
	mov	r4, r0
	bl	vTaskSuspendAll
	bl	vPortEnterCritical
	ldr	r2, .L293
	ldr	r3, [r2]
	add	r3, r3, r4
	str	r3, [r2]
	bl	vPortExitCritical
	pop	{r4, lr}
	b	xTaskResumeAll
.L294:
	.align	2
.L293:
	.word	xPendedTicks
	.size	xTaskCatchUpTicks, .-xTaskCatchUpTicks
@ void vTaskSwitchContext(void)
@
@ Called by PendSV_Handler with interrupts masked. Variables that only change here are read once.
@ __errno always gives the same address, because tasks don't have their own C library state.
@ Offsets in the task: 44 priority, 48 stack, 108 run time, 128 errno.
@
@ r4 address of uxSchedulerSuspended, r5 address of errno, r6 task
	.section	.text.vTaskSwitchContext,"ax",%progbits
	.align	3
	.global	vTaskSwitchContext
	.syntax unified
	.thumb
	.thumb_func
	.type	vTaskSwitchContext, %function
vTaskSwitchContext:
	push	{r4, r5, r6, lr}
	movw	r4, #:lower16:uxSchedulerSuspended
	movt	r4, #:upper16:uxSchedulerSuspended
	ldr	r2, [r4]
	cbnz	r2, .Lsc_suspended
	str.n	r2, [r4, #xYieldPending-uxSchedulerSuspended]
	bl	__errno
	mov	r5, r0
	ldr	r1, [r0]		@ r1 = errno
	movw	r3, #0x1000		@ DWT
	movt	r3, #0xe000
	ldr	r2, [r3, #4]		@ r2 = CYCCNT
	ldr	r6, [r4, #pxCurrentTCB-uxSchedulerSuspended]
	ldr	r0, [r4, #ulTaskSwitchedInTime-uxSchedulerSuspended]
	str	r2, [r4, #ulTotalRunTime-uxSchedulerSuspended]
	str	r2, [r4, #ulTaskSwitchedInTime-uxSchedulerSuspended]
	str	r1, [r6, #128]
	cmp	r2, r0
	bls	1f
	ldr	r3, [r6, #108]
	subs	r0, r2, r0
	add	r3, r3, r0
	str	r3, [r6, #108]
1:	ldr.n	r3, [r4, #uxTopReadyPriority-uxSchedulerSuspended]
	clz	r3, r3
	rsb	r3, r3, #31
	add	r3, r3, r3, lsl #2
	add	r2, r4, r3, lsl #2
	adds.n	r2, #pxReadyTasksLists-uxSchedulerSuspended	@ ready list with the highest priority
	ldr	r3, [r2, #4]
	add	r1, r2, #8		@ end marker
	ldr	r3, [r3, #4]		@ next item
	cmp	r3, r1
	it	eq
	ldreq	r3, [r3, #4]
	str	r3, [r2, #4]
	ldr	r6, [r3, #12]
	str	r6, [r4, #pxCurrentTCB-uxSchedulerSuspended]
	ldr	r0, [r6, #48]
	bl	furi_hal_mpu_set_stack_protection
	ldr	r3, [r6, #128]
	movw	r2, #:lower16:FreeRTOS_errno
	movt	r2, #:upper16:FreeRTOS_errno
	str	r3, [r5]
	str	r3, [r2]
	pop	{r4, r5, r6, pc}

.Lsc_suspended:
	movs	r2, #1
	str.n	r2, [r4, #xYieldPending-uxSchedulerSuspended]
	pop	{r4, r5, r6, pc}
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
	ldr	r5, .L319
	bl	vPortEnterCritical
	cbnz	r4, .L303
	ldr	r4, [r5]
.L303:
	adds	r6, r4, #4
	mov	r0, r6
	bl	uxListRemove
	cbnz	r0, .L304
	ldr	r0, [r4, #44]
	ldr	r2, .L319+4
	movs	r3, #20
	muls	r3, r0, r3
	ldr	r3, [r2, r3]
	cbnz	r3, .L304
	ldr	r1, .L319+8
	movs	r2, #1
	ldr	r3, [r1]
	lsls	r2, r2, r0
	bic	r3, r3, r2
	str	r3, [r1]
.L304:
	ldr	r3, [r4, #40]
	cbz	r3, .L305
	add	r0, r4, #24
	bl	uxListRemove
.L305:
	mov	r1, r6
	ldr	r0, .L319+12
	ldr	r6, .L319+16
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
	cbz	r3, .L309
	bl	vPortEnterCritical
	bl	prvResetNextTaskUnblockTime
	bl	vPortExitCritical
.L309:
	ldr	r3, [r5]
	cmp	r3, r4
	bne	.L302
	ldr	r3, [r6]
	cbz	r3, .L311
	mov	r3, #-536813568
	mov	r2, #268435456
	str	r2, [r3, #3332]
	.syntax unified
	dsb
	isb
	.thumb
	.syntax unified
.L302:
	pop	{r4, r5, r6, pc}
.L311:
	ldr	r2, .L319+12
	ldr	r1, [r2]
	ldr	r2, .L319+20
	ldr	r2, [r2]
	cmp	r1, r2
	bne	.L312
	str	r3, [r5]
	b	.L302
.L312:
	pop	{r4, r5, r6, lr}
	b	vTaskSwitchContext
.L320:
	.align	2
.L319:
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
	ldr	r3, .L322
	mov	r4, r1
	ldr	r1, [r3]
	adds	r1, r1, #24
	bl	vListInsert
	mov	r0, r4
	movs	r1, #1
	pop	{r4, lr}
	b	prvAddCurrentTaskToDelayedList
.L323:
	.align	2
.L322:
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
	ldr	r4, .L325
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
.L326:
	.align	2
.L325:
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
	ldr	r3, .L331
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
.L332:
	.align	2
.L331:
	.word	pxCurrentTCB
	.size	vTaskPlaceOnEventListRestricted, .-vTaskPlaceOnEventListRestricted
@ BaseType_t xTaskRemoveFromEventList(const List_t* pxEventList)
@
@ uxListRemove and prvResetNextTaskUnblockTime are part of this function. Runs with
@ interrupts masked.
@
@ Offsets. List: 0 number of items, 4 index, 12 first item. Item: 0 value, 4 next, 8 previous,
@ 12 owner, 16 list. Task: 4 state item, 24 event item, 44 priority.
@
@ r3 task, r4 its priority, r5 its item, r6 address of uxSchedulerSuspended
	.section	.text.xTaskRemoveFromEventList,"ax",%progbits
	.align	3
	.global	xTaskRemoveFromEventList
	.syntax unified
	.thumb
	.thumb_func
	.type	xTaskRemoveFromEventList, %function
xTaskRemoveFromEventList:
	ldr	r3, [r0, #12]
	push	{r4, r5, r6, lr}
	ldr	r3, [r3, #12]
	ldrd	r1, r2, [r3, #28]	@ next, previous
	add	r5, r3, #24
	str	r2, [r1, #8]
	str	r1, [r2, #4]
	ldr	r4, [r0, #4]
	cmp	r4, r5
	it	eq
	streq	r2, [r0, #4]		@ the index was on this item
	ldr	r4, [r0]
	subs	r4, r4, #1
	str	r4, [r0]
	movw	r6, #:lower16:uxSchedulerSuspended
	movt	r6, #:upper16:uxSchedulerSuspended
	ldr	r1, [r6]
	ldr	r4, [r3, #44]
	cbnz	r1, .Lre_later
	str	r1, [r3, #40]		@ in no event list any more

	ldrd	r1, r2, [r3, #8]	@ next, previous
	ldr	r0, [r3, #20]		@ list
	adds	r5, r3, #4
	str	r2, [r1, #8]
	str	r1, [r2, #4]
	ldr	r1, [r0, #4]
	cmp	r1, r5
	it	eq
	streq	r2, [r0, #4]		@ the index was on this item
	ldr	r1, [r0]
	subs	r1, r1, #1
	str	r1, [r0]
	ldr.n	r1, [r6, #uxTopReadyPriority-uxSchedulerSuspended]
	movs	r2, #1
	lsls	r2, r2, r4
	orrs	r1, r1, r2
	str.n	r1, [r6, #uxTopReadyPriority-uxSchedulerSuspended]
	add	r2, r4, r4, lsl #2
	add	r2, r6, r2, lsl #2
	adds.n	r2, #pxReadyTasksLists-uxSchedulerSuspended
	ldr	r1, [r2, #4]		@ goes in front of the index
	ldr	r0, [r1, #8]
	str	r1, [r3, #8]
	str	r0, [r3, #12]
	str	r2, [r3, #20]
	str	r5, [r0, #4]
	str	r5, [r1, #8]
	ldr	r1, [r2]
	adds	r1, r1, #1
	str	r1, [r2]
	ldr.n	r1, [r6, #pxDelayedTaskList-uxSchedulerSuspended]
	ldr	r1, [r1, #12]
	ldr	r1, [r1]		@ next wake time, see prvResetNextTaskUnblockTime
	str.n	r1, [r6, #xNextTaskUnblockTime-uxSchedulerSuspended]
.Lre_compare:
	ldr	r1, [r6, #pxCurrentTCB-uxSchedulerSuspended]
	movs	r0, #0
	ldr	r1, [r1, #44]
	cmp	r4, r1
	bls	1f
	movs	r0, #1
	str.n	r0, [r6, #xYieldPending-uxSchedulerSuspended]
1:	pop	{r4, r5, r6, pc}

.Lre_later:				@ xTaskResumeAll makes it ready
	add	r2, r6, #xPendingReadyList-uxSchedulerSuspended
	ldr	r1, [r2, #4]		@ goes in front of the index
	ldr	r0, [r1, #8]
	str	r1, [r3, #28]
	str	r0, [r3, #32]
	str	r2, [r3, #40]
	str	r5, [r0, #4]
	str	r5, [r1, #8]
	ldr	r1, [r2]
	adds	r1, r1, #1
	str	r1, [r2]
	b	.Lre_compare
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
	ldr	r1, .L346
	subs	r2, r2, #1
	str	r2, [r3]
	ldr	r2, [r4, #44]
	ldr	r0, [r1]
	movs	r6, #1
	lsl	r3, r6, r2
	orrs	r3, r3, r0
	str	r3, [r1]
	ldr	r1, .L346+4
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
	ldr	r3, .L346+8
	ldr	r3, [r3]
	ldr	r3, [r3, #44]
	cmp	r2, r3
	itt	hi
	ldrhi	r3, .L346+12
	strhi	r6, [r3]
	pop	{r3, r4, r5, r6, r7, pc}
.L347:
	.align	2
.L346:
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
	ldr	r3, .L349
	ldr	r3, [r3]
	str	r3, [r4]
	ldr	r3, .L349+4
	ldr	r3, [r3]
	str	r3, [r4, #4]
	pop	{r4, lr}
	b	vPortExitCritical
.L350:
	.align	2
.L349:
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
	ldr	r3, .L352
	ldr	r3, [r3]
	str	r3, [r0]
	ldr	r3, .L352+4
	ldr	r3, [r3]
	str	r3, [r0, #4]
	bx	lr
.L353:
	.align	2
.L352:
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
	ldr	r3, .L362
	ldr	r1, [r3]
	ldr	r3, [r5]
	adds	r2, r3, #1
	beq	.L355
	ldr	r0, .L362+4
	ldr	r6, [r4]
	ldr	r0, [r0]
	ldr	r2, [r4, #4]
	cmp	r6, r0
	beq	.L356
	cmp	r2, r1
	bhi	.L356
.L358:
	movs	r3, #0
	str	r3, [r5]
	movs	r4, #1
.L357:
	bl	vPortExitCritical
	mov	r0, r4
	pop	{r4, r5, r6, pc}
.L356:
	subs	r0, r1, r2
	cmp	r3, r0
	bls	.L358
	subs	r3, r3, r1
	add	r3, r3, r2
	str	r3, [r5]
	mov	r0, r4
	bl	vTaskInternalSetTimeOutState
.L355:
	movs	r4, #0
	b	.L357
.L363:
	.align	2
.L362:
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
	ldr	r3, .L365
	movs	r2, #1
	str	r2, [r3]
	bx	lr
.L366:
	.align	2
.L365:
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
	cbz	r0, .L367
	ldr	r0, [r0, #92]
.L367:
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
	cbz	r0, .L370
	str	r1, [r0, #92]
.L370:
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
	ldr	r3, .L381
	ldr	r3, [r3]
	cbnz	r3, .L377
	ldr	r2, .L381+4
	ldr	r0, [r2]
	cbnz	r0, .L378
	ldr	r3, .L381+8
	ldr	r3, [r3]
	cbnz	r3, .L376
	ldr	r3, .L381+12
	ldr	r0, [r3]
	ldr	r3, .L381+16
	ldr	r3, [r3]
	subs	r3, r3, #1
	cmp	r0, r3
	ite	eq
	moveq	r0, #2
	movne	r0, #1
	bx	lr
.L377:
	movs	r0, #0
	bx	lr
.L378:
	mov	r0, r3
.L376:
	bx	lr
.L382:
	.align	2
.L381:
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
	cbnz	r1, .L383
	cbnz	r0, .L385
	ldr	r3, .L386
	ldr	r0, [r3]
.L385:
	str	r2, [r0, #104]
.L383:
	bx	lr
.L387:
	.align	2
.L386:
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
	cbnz	r1, .L391
	cbnz	r0, .L390
	ldr	r3, .L392
	ldr	r0, [r3]
.L390:
	ldr	r0, [r0, #104]
	bx	lr
.L391:
	movs	r0, #0
	bx	lr
.L393:
	.align	2
.L392:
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
	cbnz	r0, .L395
	ldr	r2, .L407
	ldr	r4, [r2]
.L395:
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
	beq	.L396
	ldr	r2, .L407
	ldr	r2, [r2]
	cmp	r2, r4
	bne	.L397
	movs	r3, #0
	strb	r3, [r5, #12]
.L398:
	cbz	r6, .L400
	ldr	r1, [r4, #48]
	movs	r2, #0
.L401:
	ldrb	r3, [r1, r2]	@ zero_extendqisi2
	cmp	r3, #165
	beq	.L402
	ubfx	r6, r2, #2, #16
.L400:
	strh	r6, [r5, #32]	@ movhi
	pop	{r4, r5, r6, pc}
.L397:
	cmp	r3, #3
	strb	r3, [r5, #12]
	bne	.L398
	bl	vTaskSuspendAll
	ldr	r3, [r4, #40]
	cbz	r3, .L399
	movs	r3, #2
	strb	r3, [r5, #12]
.L399:
	bl	xTaskResumeAll
	b	.L398
.L396:
	mov	r0, r4
	bl	eTaskGetState
	strb	r0, [r5, #12]
	b	.L398
.L402:
	adds	r2, r2, #1
	b	.L401
.L408:
	.align	2
.L407:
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
	cbz	r5, .L409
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
.L413:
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
	bne	.L413
.L409:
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
	mov	r4, r1
	mov	r5, r0
	mov	r7, r2
	bl	vTaskSuspendAll
	ldr	r3, .L425
	ldr	r3, [r3]
	cmp	r3, r4
	bhi	.L423
	ldr	r9, .L425+24
	mov	r8, #32
	movs	r4, #0
	mov	r10, #20
	movs	r6, #36
.L420:
	add	r8, r8, #-1
	mla	r0, r6, r4, r5
	movs	r2, #1
	mla	r1, r10, r8, r9
	bl	prvListTasksWithinSingleList
	add	r4, r4, r0
	cmp	r8, #0
	bne	.L420
	ldr	r3, .L425+4
	movs	r2, #2
	ldr	r1, [r3]
	mla	r0, r6, r4, r5
	bl	prvListTasksWithinSingleList
	ldr	r3, .L425+8
	add	r4, r4, r0
	ldr	r1, [r3]
	movs	r2, #2
	mla	r0, r6, r4, r5
	bl	prvListTasksWithinSingleList
	add	r4, r4, r0
	ldr	r1, .L425+12
	movs	r2, #4
	mla	r0, r6, r4, r5
	bl	prvListTasksWithinSingleList
	add	r4, r4, r0
	ldr	r1, .L425+16
	movs	r2, #3
	mla	r0, r6, r4, r5
	bl	prvListTasksWithinSingleList
	cbnz	r7, .L421
.L422:
	add	r4, r4, r0
.L419:
	bl	xTaskResumeAll
	mov	r0, r4
	pop	{r4, r5, r6, r7, r8, r9, r10, pc}
.L421:
	ldr	r3, .L425+20
	ldr	r3, [r3, #4]
	str	r3, [r7]
	b	.L422
.L423:
	movs	r4, #0
	b	.L419
.L426:
	.align	2
.L425:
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
	cbnz	r0, .L428
	ldr	r3, .L431
	ldr	r0, [r3]
.L428:
	ldr	r2, [r0, #48]
	movs	r0, #0
.L429:
	ldrb	r3, [r2, r0]	@ zero_extendqisi2
	cmp	r3, #165
	beq	.L430
	ubfx	r0, r0, #2, #16
	bx	lr
.L430:
	adds	r0, r0, #1
	b	.L429
.L432:
	.align	2
.L431:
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
	ldr	r3, .L434
	ldr	r0, [r3]
	bx	lr
.L435:
	.align	2
.L434:
	.word	pxCurrentTCB
	.size	xTaskGetCurrentTaskHandle, .-xTaskGetCurrentTaskHandle
@ BaseType_t xTaskGetSchedulerState(void)
	.section	.text.xTaskGetSchedulerState,"ax",%progbits
	.align	3
	.global	xTaskGetSchedulerState
	.syntax unified
	.thumb
	.thumb_func
	.type	xTaskGetSchedulerState, %function
xTaskGetSchedulerState:
	movw	r3, #:lower16:uxSchedulerSuspended
	movt	r3, #:upper16:uxSchedulerSuspended
	ldr.n	r2, [r3, #xSchedulerRunning-uxSchedulerSuspended]
	movs	r0, #1			@ taskSCHEDULER_NOT_STARTED
	cbz	r2, 1f
	ldr	r3, [r3]
	cmp	r3, #0
	ite	eq
	moveq	r0, #2			@ taskSCHEDULER_RUNNING
	movne	r0, #0			@ taskSCHEDULER_SUSPENDED
1:	bx	lr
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
	beq	.L441
	ldr	r5, .L449
	ldr	r3, [r0, #44]
	ldr	r2, [r5]
	ldr	r2, [r2, #44]
	cmp	r3, r2
	bcs	.L443
	ldr	r2, [r0, #24]
	ldr	r6, .L449+4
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
	bne	.L445
	adds	r7, r0, #4
	mov	r0, r7
	bl	uxListRemove
	ldr	r1, .L449+8
	cbnz	r0, .L446
	ldr	r0, [r4, #44]
	ldr	r3, [r1]
	movs	r2, #1
	lsls	r2, r2, r0
	bic	r3, r3, r2
	str	r3, [r1]
.L446:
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
.L447:
	movs	r0, #1
.L441:
	pop	{r3, r4, r5, r6, r7, pc}
.L445:
	ldr	r3, [r5]
	ldr	r3, [r3, #44]
	str	r3, [r0, #44]
	b	.L447
.L443:
	ldr	r3, [r5]
	ldr	r0, [r0, #96]
	ldr	r3, [r3, #44]
	cmp	r0, r3
	ite	cs
	movcs	r0, #0
	movcc	r0, #1
	b	.L441
.L450:
	.align	2
.L449:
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
	cbnz	r0, .L452
.L454:
	movs	r0, #0
.L451:
	pop	{r3, r4, r5, r6, r7, pc}
.L452:
	ldr	r3, [r0, #100]
	ldr	r1, [r0, #44]
	ldr	r2, [r0, #96]
	subs	r3, r3, #1
	cmp	r1, r2
	str	r3, [r0, #100]
	beq	.L454
	cmp	r3, #0
	bne	.L454
	adds	r5, r0, #4
	mov	r0, r5
	bl	uxListRemove
	ldr	r2, .L456
	cbnz	r0, .L455
	ldr	r0, [r4, #44]
	ldr	r3, [r2]
	movs	r1, #1
	lsls	r1, r1, r0
	bic	r3, r3, r1
	str	r3, [r2]
.L455:
	ldr	r3, [r4, #96]
	ldr	r6, [r2]
	str	r3, [r4, #44]
	rsb	r1, r3, #32
	movs	r0, #1
	str	r1, [r4, #24]
	lsl	r1, r0, r3
	orrs	r1, r1, r6
	str	r1, [r2]
	ldr	r2, .L456+4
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
	b	.L451
.L457:
	.align	2
.L456:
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
	beq	.L458
	ldr	r3, [r0, #96]
	cmp	r1, r3
	it	cc
	movcc	r1, r3
	ldr	r3, [r0, #44]
	cmp	r3, r1
	beq	.L458
	ldr	r2, [r0, #100]
	cmp	r2, #1
	bne	.L458
	ldr	r2, [r0, #24]
	ldr	r5, .L464
	str	r1, [r0, #44]
	cmp	r2, #0
	mov	r2, #20
	mla	r3, r2, r3, r5
	ldr	r2, [r0, #20]
	itt	ge
	rsbge	r1, r1, #32
	strge	r1, [r0, #24]
	cmp	r2, r3
	bne	.L458
	adds	r6, r0, #4
	mov	r0, r6
	bl	uxListRemove
	ldr	r3, [r4, #44]
	ldr	r1, .L464+4
	cbnz	r0, .L463
	ldr	r2, [r1]
	movs	r0, #1
	lsls	r0, r0, r3
	bic	r2, r2, r0
	str	r2, [r1]
.L463:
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
.L458:
	pop	{r4, r5, r6, pc}
.L465:
	.align	2
.L464:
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
	ldr	r3, .L467
	ldr	r2, [r3]
	ldr	r1, [r3]
	ldr	r0, [r2, #24]
	ldr	r2, [r3]
	ldr	r3, [r1, #44]
	rsb	r3, r3, #32
	str	r3, [r2, #24]
	bx	lr
.L468:
	.align	2
.L467:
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
	ldr	r3, .L474
	ldr	r2, [r3]
	cbz	r2, .L470
	ldr	r1, [r3]
	ldr	r2, [r1, #100]
	adds	r2, r2, #1
	str	r2, [r1, #100]
.L470:
	ldr	r0, [r3]
	bx	lr
.L475:
	.align	2
.L474:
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
	ldr	r4, .L489
	mov	r5, r0
	mov	r8, r1
	mov	r7, r2
	add	r6, r5, #28
	bl	vPortEnterCritical
	ldr	r3, [r4]
	ldr	r3, [r3, r6, lsl #2]
	cbnz	r3, .L478
	ldr	r3, [r4]
	add	r3, r3, r5
	movs	r1, #1
	strb	r1, [r3, #124]
	cbz	r7, .L478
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
.L478:
	bl	vPortExitCritical
	bl	vPortEnterCritical
	ldr	r3, [r4]
	ldr	r7, [r3, r6, lsl #2]
	cbz	r7, .L480
	ldr	r3, [r4]
	cmp	r8, #0
	beq	.L481
	movs	r2, #0
.L488:
	str	r2, [r3, r6, lsl #2]
.L480:
	ldr	r3, [r4]
	add	r3, r3, r5
	movs	r2, #0
	strb	r2, [r3, #124]
	bl	vPortExitCritical
	mov	r0, r7
	pop	{r4, r5, r6, r7, r8, pc}
.L481:
	subs	r2, r7, #1
	b	.L488
.L490:
	.align	2
.L489:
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
	ldr	r5, .L504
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
	beq	.L493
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
	beq	.L493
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
.L493:
	bl	vPortExitCritical
	bl	vPortEnterCritical
	cbz	r6, .L495
	ldr	r3, [r5]
	add	r2, r4, #28
	ldr	r3, [r3, r2, lsl #2]
	str	r3, [r6]
.L495:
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
.L505:
	.align	2
.L504:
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
	beq	.L507
	add	r3, r4, #28
	ldr	r3, [r5, r3, lsl #2]
	str	r3, [r8]
.L507:
	adds	r3, r5, r4
	movs	r2, #2
	ldrb	r1, [r3, #124]	@ zero_extendqisi2
	strb	r2, [r3, #124]
	subs	r3, r6, #1
	uxtb	r1, r1
	cmp	r3, #3
	bhi	.L508
	tbb	[pc, r3]
.L510:
	.byte	(.L513-.L510)/2
	.byte	(.L512-.L510)/2
	.byte	(.L525-.L510)/2
	.byte	(.L509-.L510)/2
	.p2align 1
.L513:
	add	r4, r5, r4, lsl #2
	ldr	r3, [r4, #112]
	orrs	r3, r3, r7
.L524:
	str	r3, [r4, #112]
.L508:
	cmp	r1, #1
	bne	.L516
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
	ldr	r1, .L526
	subs	r2, r2, #1
	str	r2, [r3]
	ldr	r3, [r5, #44]
	ldr	r4, [r1]
	movs	r2, #1
	lsls	r2, r2, r3
	orrs	r2, r2, r4
	str	r2, [r1]
	ldr	r2, .L526+4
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
	ldr	r3, .L526+8
	ldr	r2, [r5, #44]
	ldr	r3, [r3]
	ldr	r3, [r3, #44]
	cmp	r2, r3
	bls	.L516
	mov	r3, #-536813568
	mov	r2, #268435456
	str	r2, [r3, #3332]
	.syntax unified
	dsb
	isb
	.thumb
	.syntax unified
.L516:
	movs	r4, #1
.L514:
	bl	vPortExitCritical
	mov	r0, r4
	pop	{r4, r5, r6, r7, r8, pc}
.L512:
	add	r4, r5, r4, lsl #2
	ldr	r3, [r4, #112]
	adds	r3, r3, #1
	b	.L524
.L509:
	cmp	r1, #2
	beq	.L519
.L525:
	adds	r4, r4, #28
	str	r7, [r5, r4, lsl #2]
	b	.L508
.L519:
	movs	r4, #0
	b	.L514
.L527:
	.align	2
.L526:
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
	cbz	r6, .L529
	add	r7, r1, #28
	ldr	r7, [r0, r7, lsl #2]
	str	r7, [r6]
.L529:
	adds	r7, r0, r1
	mov	ip, #2
	ldrb	r6, [r7, #124]	@ zero_extendqisi2
	strb	ip, [r7, #124]
	subs	r3, r3, #1
	uxtb	r6, r6
	cmp	r3, #3
	bhi	.L530
	tbb	[pc, r3]
.L532:
	.byte	(.L535-.L532)/2
	.byte	(.L534-.L532)/2
	.byte	(.L552-.L532)/2
	.byte	(.L531-.L532)/2
	.p2align 1
.L535:
	add	r1, r0, r1, lsl #2
	ldr	r3, [r1, #112]
	orrs	r2, r2, r3
	str	r2, [r1, #112]
.L530:
	cmp	r6, #1
	bne	.L538
	ldr	r3, .L553
	ldr	r2, [r0, #44]
	ldr	r3, [r3]
	cmp	r3, #0
	bne	.L539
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
	ldr	r1, .L553+4
	movs	r3, #1
	ldr	r6, [r1]
	lsls	r3, r3, r2
	orrs	r3, r3, r6
	str	r3, [r1]
	ldr	r1, .L553+8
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
.L541:
	ldr	r3, .L553+12
	ldr	r3, [r3]
	ldr	r3, [r3, #44]
	cmp	r2, r3
	bls	.L538
	movs	r3, #1
	cbz	r4, .L543
	str	r3, [r4]
.L543:
	ldr	r2, .L553+16
	str	r3, [r2]
.L538:
	movs	r0, #1
.L536:
	.syntax unified
		msr basepri, r5	
	.thumb
	.syntax unified
	pop	{r4, r5, r6, r7, pc}
.L534:
	add	r1, r0, r1, lsl #2
	ldr	r3, [r1, #112]
	adds	r3, r3, #1
	str	r3, [r1, #112]
	b	.L530
.L531:
	cmp	r6, #2
	beq	.L544
.L552:
	adds	r1, r1, #28
	str	r2, [r0, r1, lsl #2]
	b	.L530
.L539:
	ldr	r3, .L553+20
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
	b	.L541
.L544:
	movs	r0, #0
	b	.L536
.L554:
	.align	2
.L553:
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
	bne	.L557
	ldr	r3, .L566
	ldr	r1, [r0, #44]
	ldr	r3, [r3]
	cmp	r3, #0
	bne	.L558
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
	ldr	r5, .L566+4
	movs	r3, #1
	ldr	r6, [r5]
	lsls	r3, r3, r1
	orrs	r3, r3, r6
	str	r3, [r5]
	ldr	r5, .L566+8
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
.L560:
	ldr	r3, .L566+12
	ldr	r3, [r3]
	ldr	r3, [r3, #44]
	cmp	r1, r3
	bls	.L557
	movs	r3, #1
	cbz	r2, .L562
	str	r3, [r2]
.L562:
	ldr	r2, .L566+16
	str	r3, [r2]
.L557:
	.syntax unified
		msr basepri, r4	
	.thumb
	.syntax unified
	pop	{r4, r5, r6, r7, pc}
.L558:
	ldr	r3, .L566+20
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
	b	.L560
.L567:
	.align	2
.L566:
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
	cbnz	r0, .L569
	ldr	r3, .L572
	ldr	r4, [r3]
.L569:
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
.L573:
	.align	2
.L572:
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
	cbnz	r0, .L575
	ldr	r3, .L576
	ldr	r4, [r3]
.L575:
	add	r4, r4, r6, lsl #2
	bl	vPortEnterCritical
	ldr	r6, [r4, #112]
	ldr	r3, [r4, #112]
	bic	r3, r3, r5
	str	r3, [r4, #112]
	bl	vPortExitCritical
	mov	r0, r6
	pop	{r4, r5, r6, pc}
.L577:
	.align	2
.L576:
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
	ldr	r3, .L579
	ldr	r3, [r3]
	ldr	r0, [r3, #108]
	bx	lr
.L580:
	.align	2
.L579:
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
	ldr	r3, .L584
	ldr	r3, [r3, #4]
	cmp	r3, #99
	itttt	hi
	ldrhi	r2, .L584+4
	ldrhi	r2, [r2]
	movhi	r1, #100
	ldrhi	r0, [r2, #108]
	itte	hi
	udivhi	r3, r3, r1
	udivhi	r0, r0, r3
	movls	r0, #0
	bx	lr
.L585:
	.align	2
.L584:
	.word	-536866816
	.word	xIdleTaskHandle
	.size	ulTaskGetIdleRunTimePercent, .-ulTaskGetIdleRunTimePercent
	.section	.bss.kernel,"aw",%nobits
	.align	2
	.type	ulTotalRunTime, %object
	.size	ulTotalRunTime, 4
ulTotalRunTime:
	.space	4
	.align	2
	.type	ulTaskSwitchedInTime, %object
	.size	ulTaskSwitchedInTime, 4
ulTaskSwitchedInTime:
	.space	4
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
	.section	.bss.kernel
	.align	2
	.type	xIdleTaskHandle, %object
	.size	xIdleTaskHandle, 4
xIdleTaskHandle:
	.space	4
	.align	2
	.type	xNextTaskUnblockTime, %object
	.size	xNextTaskUnblockTime, 4
xNextTaskUnblockTime:
	.space	4
	.align	2
	.type	uxTaskNumber, %object
	.size	uxTaskNumber, 4
uxTaskNumber:
	.space	4
	.align	2
	.type	xNumOfOverflows, %object
	.size	xNumOfOverflows, 4
xNumOfOverflows:
	.space	4
	.align	2
	.type	xYieldPending, %object
	.size	xYieldPending, 4
xYieldPending:
	.space	4
	.align	2
	.type	xPendedTicks, %object
	.size	xPendedTicks, 4
xPendedTicks:
	.space	4
	.align	2
	.type	xSchedulerRunning, %object
	.size	xSchedulerRunning, 4
xSchedulerRunning:
	.space	4
	.align	2
	.type	uxTopReadyPriority, %object
	.size	uxTopReadyPriority, 4
uxTopReadyPriority:
	.space	4
	.align	2
	.type	xTickCount, %object
	.size	xTickCount, 4
xTickCount:
	.space	4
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
	.section	.bss.kernel
	.align	2
	.type	xSuspendedTaskList, %object
	.size	xSuspendedTaskList, 20
xSuspendedTaskList:
	.space	20
	.align	2
	.type	uxDeletedTasksWaitingCleanUp, %object
	.size	uxDeletedTasksWaitingCleanUp, 4
uxDeletedTasksWaitingCleanUp:
	.space	4
	.align	2
	.type	xTasksWaitingTermination, %object
	.size	xTasksWaitingTermination, 20
xTasksWaitingTermination:
	.space	20
	.align	2
	.type	xPendingReadyList, %object
	.size	xPendingReadyList, 20
xPendingReadyList:
	.space	20
	.align	2
	.type	pxOverflowDelayedTaskList, %object
	.size	pxOverflowDelayedTaskList, 4
pxOverflowDelayedTaskList:
	.space	4
	.align	2
	.type	pxDelayedTaskList, %object
	.size	pxDelayedTaskList, 4
pxDelayedTaskList:
	.space	4
	.align	2
	.type	xDelayedTaskList2, %object
	.size	xDelayedTaskList2, 20
xDelayedTaskList2:
	.space	20
	.align	2
	.type	xDelayedTaskList1, %object
	.size	xDelayedTaskList1, 20
xDelayedTaskList1:
	.space	20
	.align	2
	.type	pxReadyTasksLists, %object
	.size	pxReadyTasksLists, 640
pxReadyTasksLists:
	.space	640
	.global	pxCurrentTCB
	.align	2
	.type	pxCurrentTCB, %object
	.size	pxCurrentTCB, 4
pxCurrentTCB:
	.space	4
@ The same code is also used as:
	.global	xTaskGetTickCountFromISR
	.thumb_set	xTaskGetTickCountFromISR, xTaskGetTickCount
