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
