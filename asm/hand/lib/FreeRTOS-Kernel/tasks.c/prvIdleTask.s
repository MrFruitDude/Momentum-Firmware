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
