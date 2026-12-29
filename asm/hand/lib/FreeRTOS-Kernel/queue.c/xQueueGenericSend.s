@ BaseType_t xQueueGenericSend(QueueHandle_t xQueue, const void* pvItemToQueue,
@                              TickType_t xTicksToWait, const BaseType_t xCopyPosition)
@
@ Nine of ten calls give back a semaphore or a mutex. They have no data, so that
@ part of prvCopyDataToQueue is done right here. The usual way of
@ xTaskPriorityDisinherit is built in: nobody has raised the priority of the holder.
@ Waiting for space is at the end and only then takes the stack for it.
@
@ Interrupts are masked without counting it in uxCriticalNesting, see vPortExitCritical.s.
@ The parts of the wait that all three functions share are in xQueueReceive.s. They use r6.
@
@ r4 = queue, r5 = item, r6 = ticks to wait, r7 = position
	.section	.text.xQueueGenericSend,"ax",%progbits
	.align	3
	.global	xQueueGenericSend
	.syntax unified
	.thumb
	.thumb_func
	.type	xQueueGenericSend, %function
xQueueGenericSend:
	push	{r3, r4, r5, r6, r7, lr}
	mov	r4, r0
	mov	r5, r1
	mov	r6, r2
	mov	r7, r3
	mov	r3, #80			@ configMAX_SYSCALL_INTERRUPT_PRIORITY
	msr	basepri, r3
	isb
	dsb
	ldr	r2, [r4, #56]		@ uxMessagesWaiting
	ldr	r3, [r4, #60]		@ uxLength
	cmp	r2, r3
	bhs	10f
1:	ldr	r3, [r4, #64]		@ uxItemSize
	cbnz	r3, 6f
	ldr	r3, [r4]		@ uxQueueType, 0 for a mutex
	movs	r0, #0
	cbnz	r3, 2f
	ldr	r1, [r4, #8]		@ xMutexHolder
	str	r3, [r4, #8]
	cbz	r1, 2f
	ldr	r3, [r1, #44]		@ priority
	ldr	r5, [r1, #96]		@ own priority. There is no item, r5 is free
	cmp	r3, r5
	bne	9f
	ldr	r3, [r1, #100]		@ uxMutexesHeld
	subs	r3, r3, #1
	str	r3, [r1, #100]
2:	adds	r2, r2, #1
	str	r2, [r4, #56]
3:	ldr	r3, [r4, #36]		@ xTasksWaitingToReceive
	cbnz	r3, 7f
4:	cbnz	r0, 8f
5:	movs	r0, #1
	pop	{r3, r4, r5, r6, r7, lr}
	b	prvUnmask

6:	mov	r0, r4
	mov	r1, r5
	mov	r2, r7
	bl	prvCopyDataToQueue
	b	3b
7:	add	r0, r4, #36		@ only the woken task decides about the switch
	bl	xTaskRemoveFromEventList
	b	4b
8:	mov	r3, #0xe000e000
	mov	r2, #0x10000000
	str	r2, [r3, #0xd04]
	dsb
	isb
	b	5b
9:	mov	r5, r2
	mov	r0, r1
	bl	xTaskPriorityDisinherit
	mov	r2, r5
	b	2b

	@ The queue is full. sp + 0 = ticks left, sp + 8 = start of the wait
10:	cmp	r7, #2			@ queueOVERWRITE
	beq	1b
	cmp	r6, #0
	beq	18f
	sub	sp, sp, #16
	str	r6, [sp]
	add	r0, sp, #8
	bl	vTaskInternalSetTimeOutState
11:	bl	prvWaitBegin
	cbnz	r0, 16f
	bl	vPortEnterCritical
	ldr	r2, [r4, #56]
	ldr	r3, [r4, #60]
	subs	r6, r2, r3
	bl	vPortExitCritical
	cbnz	r6, 14f
	add	r0, r4, #16		@ xTasksWaitingToSend
	bl	prvWaitBlock
	b	15f
14:	bl	prvWaitEnd		@ there is space again
15:	bl	prvMask
	ldr	r2, [r4, #56]
	ldr	r3, [r4, #60]
	cmp	r2, r3
	itt	lo
	addlo	sp, sp, #16
	blo	1b
	ldr	r3, [sp]
	cmp	r3, #0
	bne	11b
	add	sp, sp, #16
18:	movs	r0, #0
	pop	{r3, r4, r5, r6, r7, lr}
	b	prvUnmask
16:	bl	prvWaitEnd		@ time is up
	add	sp, sp, #16
	movs	r0, #0
	pop	{r3, r4, r5, r6, r7, pc}
	.size	xQueueGenericSend, .-xQueueGenericSend
