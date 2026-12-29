@ BaseType_t xQueueReceive(QueueHandle_t xQueue, void* const pvBuffer, TickType_t xTicksToWait)
@
@ Includes prvCopyDataFromQueue. Waiting is at the end and only then takes the
@ stack for it.
@
@ Interrupts are masked without counting it in uxCriticalNesting, see vPortExitCritical.s.
@ The parts of the wait that all three functions share are in xQueueReceive.s. They use r6.
@
@ r4 = queue, r5 = buffer, r6 = ticks to wait, r7 = number of items
	.section	.text.xQueueReceive,"ax",%progbits
	.align	3
	.global	xQueueReceive
	.global	prvWaitBegin
	.global	prvWaitBlock
	.global	prvWaitEnd
	.global	prvMask
	.syntax unified
	.thumb
	.thumb_func
	.type	xQueueReceive, %function
xQueueReceive:
	push	{r3, r4, r5, r6, r7, lr}
	mov	r4, r0
	mov	r5, r1
	mov	r6, r2
	mov	r3, #80			@ configMAX_SYSCALL_INTERRUPT_PRIORITY
	msr	basepri, r3
	isb
	dsb
	ldr	r7, [r4, #56]		@ uxMessagesWaiting
	cbz	r7, 10f
1:	ldr	r2, [r4, #64]		@ uxItemSize
	cbz	r2, 2f
	ldr	r1, [r4, #12]		@ pcReadFrom
	ldr	r3, [r4, #8]		@ pcTail
	add	r1, r1, r2
	cmp	r1, r3
	it	hs
	ldrhs	r1, [r4]		@ pcHead
	str	r1, [r4, #12]
	mov	r0, r5
	bl	memcpy
2:	subs	r7, r7, #1
	str	r7, [r4, #56]
	ldr	r3, [r4, #16]		@ xTasksWaitingToSend
	cbnz	r3, 4f
3:	movs	r0, #1
	pop	{r3, r4, r5, r6, r7, lr}
	b	prvUnmask

4:	add	r0, r4, #16
	bl	xTaskRemoveFromEventList
	cmp	r0, #0
	beq	3b
	mov	r3, #0xe000e000
	mov	r2, #0x10000000
	str	r2, [r3, #0xd04]
	dsb
	isb
	b	3b

	@ The queue is empty. sp + 0 = ticks left, sp + 8 = start of the wait
10:	cmp	r6, #0
	beq	18f
	sub	sp, sp, #16
	str	r6, [sp]
	add	r0, sp, #8
	bl	vTaskInternalSetTimeOutState
11:	bl	prvWaitBegin
	cbnz	r0, 16f
	mov	r0, r4
	bl	prvIsQueueEmpty
	cbz	r0, 14f
	add	r0, r4, #36		@ xTasksWaitingToReceive
	bl	prvWaitBlock
	b	15f
14:	bl	prvWaitEnd		@ something is there again
15:	bl	prvMask
	ldr	r7, [r4, #56]
	cmp	r7, #0
	itt	ne
	addne	sp, sp, #16
	bne	1b
	ldr	r3, [sp]
	cmp	r3, #0
	bne	11b
	add	sp, sp, #16
18:	movs	r0, #0
	pop	{r3, r4, r5, r6, r7, lr}
	b	prvUnmask

16:	bl	prvWaitEnd		@ time is up
	mov	r0, r4
	bl	prvIsQueueEmpty
	cmp	r0, #0
	beq	15b
	add	sp, sp, #16
	movs	r0, #0
	pop	{r3, r4, r5, r6, r7, pc}

	@ Shared parts of the wait: r4 = queue, sp + 0 = ticks left, sp + 8 = start of the wait.
	@ The return address stays in r6, so they need no stack.

	@ Interrupts on, scheduler off, queue locked. Result: time is up
	.thumb_func
prvWaitBegin:
	mov	r6, lr
	bl	prvUnmask
	bl	vTaskSuspendAll
	bl	vPortEnterCritical
	movs	r2, #0
	ldrb	r3, [r4, #68]		@ cRxLock
	cmp	r3, #255
	it	eq
	strbeq	r2, [r4, #68]
	ldrb	r3, [r4, #69]		@ cTxLock
	cmp	r3, #255
	it	eq
	strbeq	r2, [r4, #69]
	bl	vPortExitCritical
	mov	r1, sp
	add	r0, sp, #8
	mov	lr, r6
	b	xTaskCheckForTimeOut

	@ Waits in the list r0, then unlocks the queue and lets the scheduler run
	.thumb_func
prvWaitBlock:
	mov	r6, lr
	ldr	r1, [sp]
	bl	vTaskPlaceOnEventList
	mov	r0, r4
	bl	prvUnlockQueue
	bl	xTaskResumeAll
	cbnz	r0, 1f
	mov	r3, #0xe000e000
	mov	r2, #0x10000000
	str	r2, [r3, #0xd04]
	dsb
	isb
1:	bx	r6

	@ Doesn't wait: unlocks the queue and lets the scheduler run
	.thumb_func
prvWaitEnd:
	mov	r6, lr
	mov	r0, r4
	bl	prvUnlockQueue
	mov	lr, r6
	b	xTaskResumeAll

	@ Interrupts off as in vPortEnterCritical, but not counted. Ends with prvUnmask
	.thumb_func
prvMask:
	mov	r3, #80			@ configMAX_SYSCALL_INTERRUPT_PRIORITY
	msr	basepri, r3
	isb
	dsb
	bx	lr
	.size	xQueueReceive, .-xQueueReceive
