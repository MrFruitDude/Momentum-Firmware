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
