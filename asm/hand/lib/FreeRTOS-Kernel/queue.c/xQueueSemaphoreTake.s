@ BaseType_t xQueueSemaphoreTake(QueueHandle_t xQueue, TickType_t xTicksToWait)
@
@ Taking a free semaphore or mutex runs straight through. Waiting is at the end
@ and only then takes the stack for it. pvTaskIncrementMutexHeldCount is built in.
@
@ Interrupts are masked without counting it in uxCriticalNesting, see vPortExitCritical.s.
@ The parts of the wait that all three functions share are in xQueueReceive.s. They use r6.
@
@ r4 = queue, r5 = ticks to wait, while waiting: the holder got our priority
	.section	.text.xQueueSemaphoreTake,"ax",%progbits
	.align	3
	.global	xQueueSemaphoreTake
	.syntax unified
	.thumb
	.thumb_func
	.type	xQueueSemaphoreTake, %function
xQueueSemaphoreTake:
	push	{r4, r5, r6, lr}
	mov	r4, r0
	mov	r5, r1
	mov	r3, #80			@ configMAX_SYSCALL_INTERRUPT_PRIORITY
	msr	basepri, r3
	isb
	dsb
	ldr	r3, [r4, #56]		@ uxMessagesWaiting
	cbz	r3, 10f
1:	subs	r3, r3, #1
	str	r3, [r4, #56]
	ldr	r3, [r4]		@ uxQueueType, 0 for a mutex
	cbnz	r3, 2f
	movw	r3, #:lower16:pxCurrentTCB
	movt	r3, #:upper16:pxCurrentTCB
	ldr	r3, [r3]
	str	r3, [r4, #8]		@ xMutexHolder
	cbz	r3, 2f			@ no task runs yet
	ldr	r2, [r3, #100]		@ uxMutexesHeld
	adds	r2, r2, #1
	str	r2, [r3, #100]
2:	ldr	r3, [r4, #16]		@ xTasksWaitingToSend
	cbnz	r3, 4f
3:	movs	r0, #1
	pop	{r4, r5, r6, lr}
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

	@ Nothing to take. sp + 0 = ticks left, sp + 8 = start of the wait
10:	cmp	r5, #0
	beq	19f
	sub	sp, sp, #16
	str	r5, [sp]
	movs	r5, #0
	add	r0, sp, #8
	bl	vTaskInternalSetTimeOutState
11:	bl	prvWaitBegin
	cbnz	r0, 16f
	mov	r0, r4
	bl	prvIsQueueEmpty
	cbz	r0, 14f
	ldr	r3, [r4]
	cbnz	r3, 12f
	bl	vPortEnterCritical
	ldr	r0, [r4, #8]
	bl	xTaskPriorityInherit
	mov	r5, r0
	bl	vPortExitCritical
12:	add	r0, r4, #36		@ xTasksWaitingToReceive
	bl	prvWaitBlock
	b	15f
14:	bl	prvWaitEnd		@ something is there again
15:	bl	prvMask
	ldr	r3, [r4, #56]
	cmp	r3, #0
	itt	ne
	addne	sp, sp, #16
	bne	1b
	ldr	r3, [sp]
	cmp	r3, #0
	bne	11b
18:	add	sp, sp, #16
19:	movs	r0, #0
	pop	{r4, r5, r6, lr}
	b	prvUnmask

16:	bl	prvWaitEnd		@ time is up
	mov	r0, r4
	bl	prvIsQueueEmpty
	cmp	r0, #0
	beq	15b
	cbz	r5, 17f
	bl	prvMask			@ the holder goes back to the priority it needs
	ldr	r1, [r4, #36]
	cbz	r1, 20f
	ldr	r3, [r4, #48]		@ first waiting task
	ldr	r1, [r3]
	rsb	r1, r1, #32
20:	ldr	r0, [r4, #8]
	bl	vTaskPriorityDisinheritAfterTimeout
	b	18b
17:	add	sp, sp, #16
	movs	r0, #0
	pop	{r4, r5, r6, pc}
	.size	xQueueSemaphoreTake, .-xQueueSemaphoreTake
