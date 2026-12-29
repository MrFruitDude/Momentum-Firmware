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
