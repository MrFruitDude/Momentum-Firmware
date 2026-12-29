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
