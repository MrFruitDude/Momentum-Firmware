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
