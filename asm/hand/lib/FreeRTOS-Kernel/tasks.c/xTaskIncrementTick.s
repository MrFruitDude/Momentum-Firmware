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
