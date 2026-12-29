@ Main firmware build of lib/FreeRTOS-Kernel/queue.c
@ hand-written: xQueueGenericSend xQueueReceive xQueueSemaphoreTake
@ Made by scripts/asm_firmware.py. Edit asm/hand/ or the C source instead.
	.cpu cortex-m4
	.arch armv7e-m
	.fpu fpv4-sp-d16
	.eabi_attribute 27, 1
	.eabi_attribute 28, 1
	.eabi_attribute 20, 1
	.eabi_attribute 21, 1
	.eabi_attribute 23, 3
	.eabi_attribute 24, 1
	.eabi_attribute 25, 1
	.eabi_attribute 26, 1
	.eabi_attribute 30, 4
	.eabi_attribute 34, 1
	.eabi_attribute 18, 4
	.file	"queue.c"
	.text
	.section	.text.prvIsQueueEmpty,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	prvIsQueueEmpty, %function
prvIsQueueEmpty:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	mov	r4, r0
	bl	vPortEnterCritical
	ldr	r4, [r4, #56]
	bl	vPortExitCritical
	clz	r0, r4
	lsrs	r0, r0, #5
	pop	{r4, pc}
	.size	prvIsQueueEmpty, .-prvIsQueueEmpty
	.section	.text.prvCopyDataToQueue,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	prvCopyDataToQueue, %function
prvCopyDataToQueue:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, lr}
	mov	r6, r2
	ldr	r2, [r0, #64]
	ldr	r5, [r0, #56]
	mov	r4, r0
	cbnz	r2, .L3
	ldr	r6, [r0]
	cbnz	r6, .L9
	ldr	r0, [r0, #8]
	bl	xTaskPriorityDisinherit
	str	r6, [r4, #8]
.L5:
	adds	r5, r5, #1
	str	r5, [r4, #56]
	pop	{r4, r5, r6, pc}
.L3:
	cbnz	r6, .L6
	ldr	r0, [r0, #4]
	bl	memcpy
	ldr	r3, [r4, #4]
	ldr	r2, [r4, #64]
	add	r3, r3, r2
	ldr	r2, [r4, #8]
	str	r3, [r4, #4]
	cmp	r3, r2
	itt	cs
	ldrcs	r3, [r4]
	strcs	r3, [r4, #4]
.L9:
	movs	r0, #0
	b	.L5
.L6:
	ldr	r0, [r0, #12]
	bl	memcpy
	ldr	r2, [r4, #64]
	ldr	r3, [r4, #12]
	rsbs	r1, r2, #0
	subs	r3, r3, r2
	ldr	r2, [r4]
	str	r3, [r4, #12]
	cmp	r3, r2
	ittt	cc
	ldrcc	r3, [r4, #8]
	addcc	r3, r3, r1
	strcc	r3, [r4, #12]
	cmp	r6, #2
	bne	.L9
	cbz	r5, .L10
	subs	r5, r5, #1
	b	.L9
.L10:
	mov	r0, r5
	b	.L5
	.size	prvCopyDataToQueue, .-prvCopyDataToQueue
	.section	.text.prvCopyDataFromQueue,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	prvCopyDataFromQueue, %function
prvCopyDataFromQueue:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	mov	r3, r0
	push	{r4}
	ldr	r2, [r3, #64]
	mov	r0, r1
	cbz	r2, .L11
	ldr	r4, [r3, #12]
	ldr	r1, [r3, #8]
	add	r4, r4, r2
	cmp	r4, r1
	it	cs
	ldrcs	r1, [r3]
	str	r4, [r3, #12]
	it	cs
	strcs	r1, [r3, #12]
	ldr	r1, [r3, #12]
	ldr	r4, [sp], #4
	b	memcpy
.L11:
	ldr	r4, [sp], #4
	bx	lr
	.size	prvCopyDataFromQueue, .-prvCopyDataFromQueue
	.section	.text.prvUnlockQueue,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	prvUnlockQueue, %function
prvUnlockQueue:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, lr}
	mov	r4, r0
	bl	vPortEnterCritical
	ldrb	r5, [r4, #69]	@ zero_extendqisi2
	add	r6, r4, #36
	sxtb	r5, r5
.L15:
	cmp	r5, #0
	bgt	.L18
.L16:
	movs	r3, #255
	strb	r3, [r4, #69]
	bl	vPortExitCritical
	bl	vPortEnterCritical
	ldrb	r5, [r4, #68]	@ zero_extendqisi2
	add	r6, r4, #16
	sxtb	r5, r5
.L19:
	cmp	r5, #0
	bgt	.L22
.L20:
	movs	r3, #255
	strb	r3, [r4, #68]
	pop	{r4, r5, r6, lr}
	b	vPortExitCritical
.L18:
	ldr	r3, [r4, #36]
	cmp	r3, #0
	beq	.L16
	mov	r0, r6
	bl	xTaskRemoveFromEventList
	cbz	r0, .L17
	bl	vTaskMissedYield
.L17:
	subs	r5, r5, #1
	sxtb	r5, r5
	b	.L15
.L22:
	ldr	r3, [r4, #16]
	cmp	r3, #0
	beq	.L20
	mov	r0, r6
	bl	xTaskRemoveFromEventList
	cbz	r0, .L21
	bl	vTaskMissedYield
.L21:
	subs	r5, r5, #1
	sxtb	r5, r5
	b	.L19
	.size	prvUnlockQueue, .-prvUnlockQueue
	.section	.text.xQueueGenericReset,"ax",%progbits
	.align	1
	.global	xQueueGenericReset
	.syntax unified
	.thumb
	.thumb_func
	.type	xQueueGenericReset, %function
xQueueGenericReset:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, lr}
	mov	r6, r1
	mov	r4, r0
	cbz	r0, .L35
	ldr	r0, [r0, #60]
	cbz	r0, .L35
	ldr	r3, [r4, #64]
	umull	r3, r5, r3, r0
	cbnz	r5, .L50
	bl	vPortEnterCritical
	ldrd	r3, r1, [r4, #60]
	ldr	r2, [r4]
	str	r2, [r4, #4]
	muls	r3, r1, r3
	adds	r0, r2, r3
	subs	r3, r3, r1
	add	r2, r2, r3
	movs	r3, #255
	str	r5, [r4, #56]
	str	r0, [r4, #8]
	strb	r3, [r4, #68]
	str	r2, [r4, #12]
	strb	r3, [r4, #69]
	cbz	r6, .L51
	add	r0, r4, #16
	bl	vListInitialise
	add	r0, r4, #36
	bl	vListInitialise
	b	.L41
.L50:
	movs	r0, #0
.L35:
	pop	{r4, r5, r6, pc}
.L51:
	ldr	r3, [r4, #16]
	cbz	r3, .L41
	add	r0, r4, #16
	bl	xTaskRemoveFromEventList
	cbz	r0, .L41
	mov	r3, #-536813568
	mov	r2, #268435456
	str	r2, [r3, #3332]
	.syntax unified
	dsb
	isb
	.thumb
	.syntax unified
.L41:
	bl	vPortExitCritical
	movs	r0, #1
	b	.L35
	.size	xQueueGenericReset, .-xQueueGenericReset
	.section	.text.xQueueGenericCreateStatic,"ax",%progbits
	.align	1
	.global	xQueueGenericCreateStatic
	.syntax unified
	.thumb
	.thumb_func
	.type	xQueueGenericCreateStatic, %function
xQueueGenericCreateStatic:
	@ args = 4, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, lr}
	mov	r5, r1
	mov	r4, r3
	cbz	r0, .L56
	cbz	r3, .L53
	cbz	r2, .L54
	cbnz	r1, .L55
	mov	r4, r1
.L53:
	mov	r0, r4
	pop	{r3, r4, r5, pc}
.L54:
	cbnz	r1, .L57
	mov	r2, r3
.L55:
	movs	r1, #1
	strd	r0, r5, [r4, #60]
	strb	r1, [r4, #70]
	str	r2, [r4]
	mov	r0, r4
	bl	xQueueGenericReset
	ldrb	r3, [sp, #16]	@ zero_extendqisi2
	strb	r3, [r4, #76]
	b	.L53
.L56:
	mov	r4, r0
	b	.L53
.L57:
	mov	r4, r2
	b	.L53
	.size	xQueueGenericCreateStatic, .-xQueueGenericCreateStatic
	.section	.text.xQueueGenericCreate,"ax",%progbits
	.align	1
	.global	xQueueGenericCreate
	.syntax unified
	.thumb
	.thumb_func
	.type	xQueueGenericCreate, %function
xQueueGenericCreate:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, r8, lr}
	mov	r5, r1
	mov	r7, r2
	mov	r6, r0
	cbnz	r0, .L62
.L66:
	movs	r4, #0
.L61:
	mov	r0, r4
	pop	{r4, r5, r6, r7, r8, pc}
.L62:
	umull	r3, r8, r1, r0
	cmp	r8, #0
	bne	.L66
	muls	r0, r1, r0
	cmn	r0, #81
	bhi	.L66
	adds	r0, r0, #80
	bl	pvPortMalloc
	mov	r4, r0
	cmp	r0, #0
	beq	.L66
	strb	r8, [r0, #70]
	cbz	r5, .L68
	add	r3, r0, #80
.L67:
	strd	r6, r5, [r4, #60]
	str	r3, [r4]
	movs	r1, #1
	mov	r0, r4
	bl	xQueueGenericReset
	strb	r7, [r4, #76]
	b	.L61
.L68:
	mov	r3, r0
	b	.L67
	.size	xQueueGenericCreate, .-xQueueGenericCreate
	.section	.text.xQueueGetMutexHolder,"ax",%progbits
	.align	1
	.global	xQueueGetMutexHolder
	.syntax unified
	.thumb
	.thumb_func
	.type	xQueueGetMutexHolder, %function
xQueueGetMutexHolder:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	mov	r4, r0
	bl	vPortEnterCritical
	ldr	r3, [r4]
	cbnz	r3, .L75
	ldr	r4, [r4, #8]
.L74:
	bl	vPortExitCritical
	mov	r0, r4
	pop	{r4, pc}
.L75:
	movs	r4, #0
	b	.L74
	.size	xQueueGetMutexHolder, .-xQueueGetMutexHolder
	.section	.text.xQueueGetMutexHolderFromISR,"ax",%progbits
	.align	1
	.global	xQueueGetMutexHolderFromISR
	.syntax unified
	.thumb
	.thumb_func
	.type	xQueueGetMutexHolderFromISR, %function
xQueueGetMutexHolderFromISR:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	ldr	r3, [r0]
	cbnz	r3, .L78
	ldr	r0, [r0, #8]
	bx	lr
.L78:
	movs	r0, #0
	bx	lr
	.size	xQueueGetMutexHolderFromISR, .-xQueueGetMutexHolderFromISR
	.section	.text.xQueueCreateCountingSemaphoreStatic,"ax",%progbits
	.align	1
	.global	xQueueCreateCountingSemaphoreStatic
	.syntax unified
	.thumb
	.thumb_func
	.type	xQueueCreateCountingSemaphoreStatic, %function
xQueueCreateCountingSemaphoreStatic:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r4, lr}
	mov	r3, r2
	mov	r4, r1
	cbz	r0, .L80
	cmp	r0, r1
	bcc	.L80
	movs	r2, #2
	str	r2, [sp]
	movs	r2, #0
	mov	r1, r2
	bl	xQueueGenericCreateStatic
	cbnz	r0, .L81
.L80:
	movs	r0, #0
.L79:
	add	sp, sp, #8
	@ sp needed
	pop	{r4, pc}
.L81:
	str	r4, [r0, #56]
	b	.L79
	.size	xQueueCreateCountingSemaphoreStatic, .-xQueueCreateCountingSemaphoreStatic
	.section	.text.xQueueCreateCountingSemaphore,"ax",%progbits
	.align	1
	.global	xQueueCreateCountingSemaphore
	.syntax unified
	.thumb
	.thumb_func
	.type	xQueueCreateCountingSemaphore, %function
xQueueCreateCountingSemaphore:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	mov	r4, r1
	cbz	r0, .L87
	cmp	r0, r1
	bcc	.L87
	movs	r2, #2
	movs	r1, #0
	bl	xQueueGenericCreate
	cbnz	r0, .L88
.L87:
	movs	r0, #0
.L86:
	pop	{r4, pc}
.L88:
	str	r4, [r0, #56]
	b	.L86
	.size	xQueueCreateCountingSemaphore, .-xQueueCreateCountingSemaphore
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
	.section	.text.xQueueCreateMutexStatic,"ax",%progbits
	.align	1
	.global	xQueueCreateMutexStatic
	.syntax unified
	.thumb
	.thumb_func
	.type	xQueueCreateMutexStatic, %function
xQueueCreateMutexStatic:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r4, lr}
	movs	r2, #0
	mov	r3, r1
	str	r0, [sp]
	mov	r1, r2
	movs	r0, #1
	bl	xQueueGenericCreateStatic
	mov	r4, r0
	cbz	r0, .L122
	movs	r3, #0
	str	r3, [r0, #8]
	str	r3, [r0]
	str	r3, [r0, #12]
	mov	r2, r3
	mov	r1, r3
	bl	xQueueGenericSend
.L122:
	mov	r0, r4
	add	sp, sp, #8
	@ sp needed
	pop	{r4, pc}
	.size	xQueueCreateMutexStatic, .-xQueueCreateMutexStatic
	.section	.text.xQueueGiveMutexRecursive,"ax",%progbits
	.align	1
	.global	xQueueGiveMutexRecursive
	.syntax unified
	.thumb
	.thumb_func
	.type	xQueueGiveMutexRecursive, %function
xQueueGiveMutexRecursive:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, lr}
	ldr	r5, [r0, #8]
	mov	r4, r0
	bl	xTaskGetCurrentTaskHandle
	cmp	r5, r0
	bne	.L131
	ldr	r3, [r4, #12]
	subs	r3, r3, #1
	str	r3, [r4, #12]
	cbz	r3, .L129
.L130:
	movs	r0, #1
.L127:
	pop	{r3, r4, r5, pc}
.L129:
	mov	r2, r3
	mov	r1, r3
	mov	r0, r4
	bl	xQueueGenericSend
	b	.L130
.L131:
	movs	r0, #0
	b	.L127
	.size	xQueueGiveMutexRecursive, .-xQueueGiveMutexRecursive
	.section	.text.xQueueCreateMutex,"ax",%progbits
	.align	1
	.global	xQueueCreateMutex
	.syntax unified
	.thumb
	.thumb_func
	.type	xQueueCreateMutex, %function
xQueueCreateMutex:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	mov	r2, r0
	movs	r1, #0
	movs	r0, #1
	bl	xQueueGenericCreate
	mov	r4, r0
	cbz	r0, .L132
	movs	r3, #0
	str	r3, [r0, #8]
	str	r3, [r0]
	str	r3, [r0, #12]
	mov	r2, r3
	mov	r1, r3
	bl	xQueueGenericSend
.L132:
	mov	r0, r4
	pop	{r4, pc}
	.size	xQueueCreateMutex, .-xQueueCreateMutex
	.section	.text.xQueueGenericSendFromISR,"ax",%progbits
	.align	1
	.global	xQueueGenericSendFromISR
	.syntax unified
	.thumb
	.thumb_func
	.type	xQueueGenericSendFromISR, %function
xQueueGenericSendFromISR:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, r6, r7, lr}
	mov	r6, r2
	mov	r4, r0
	mov	r2, r3
	.syntax unified
		mrs r7, basepri											
	mov r3, #80												
	msr basepri, r3											
	isb														
	dsb														

	.thumb
	.syntax unified
	ldr	r0, [r0, #56]
	ldr	r3, [r4, #60]
	cmp	r0, r3
	bcc	.L138
	cmp	r2, #2
	bne	.L144
.L138:
	ldrb	r5, [r4, #69]	@ zero_extendqisi2
	ldr	r3, [r4, #56]
	sxtb	r5, r5
	mov	r0, r4
	bl	prvCopyDataToQueue
	adds	r3, r5, #1
	bne	.L140
	ldr	r3, [r4, #36]
	cbz	r3, .L142
	add	r0, r4, #36
	bl	xTaskRemoveFromEventList
	cbz	r0, .L142
	cbz	r6, .L142
	movs	r3, #1
	str	r3, [r6]
.L142:
	movs	r0, #1
.L139:
	.syntax unified
		msr basepri, r7	
	.thumb
	.syntax unified
	pop	{r3, r4, r5, r6, r7, pc}
.L140:
	bl	uxTaskGetNumberOfTasks
	cmp	r5, r0
	bcs	.L142
	adds	r5, r5, #1
	sxtb	r5, r5
	strb	r5, [r4, #69]
	b	.L142
.L144:
	movs	r0, #0
	b	.L139
	.size	xQueueGenericSendFromISR, .-xQueueGenericSendFromISR
	.section	.text.xQueueGiveFromISR,"ax",%progbits
	.align	1
	.global	xQueueGiveFromISR
	.syntax unified
	.thumb
	.thumb_func
	.type	xQueueGiveFromISR, %function
xQueueGiveFromISR:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, r6, r7, lr}
	mov	r4, r0
	mov	r6, r1
	.syntax unified
		mrs r7, basepri											
	mov r3, #80												
	msr basepri, r3											
	isb														
	dsb														

	.thumb
	.syntax unified
	ldr	r3, [r0, #56]
	ldr	r2, [r0, #60]
	cmp	r2, r3
	bls	.L157
	ldrb	r2, [r0, #69]	@ zero_extendqisi2
	adds	r3, r3, #1
	cmp	r2, #255
	sxtb	r5, r2
	str	r3, [r0, #56]
	bne	.L153
	ldr	r3, [r0, #36]
	cbz	r3, .L155
	adds	r0, r0, #36
	bl	xTaskRemoveFromEventList
	cbz	r0, .L155
	cbz	r6, .L155
	movs	r3, #1
	str	r3, [r6]
.L155:
	movs	r0, #1
.L152:
	.syntax unified
		msr basepri, r7	
	.thumb
	.syntax unified
	pop	{r3, r4, r5, r6, r7, pc}
.L153:
	bl	uxTaskGetNumberOfTasks
	cmp	r5, r0
	bcs	.L155
	adds	r5, r5, #1
	sxtb	r5, r5
	strb	r5, [r4, #69]
	b	.L155
.L157:
	movs	r0, #0
	b	.L152
	.size	xQueueGiveFromISR, .-xQueueGiveFromISR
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
	.section	.text.xQueueTakeMutexRecursive,"ax",%progbits
	.align	1
	.global	xQueueTakeMutexRecursive
	.syntax unified
	.thumb
	.thumb_func
	.type	xQueueTakeMutexRecursive, %function
xQueueTakeMutexRecursive:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, lr}
	ldr	r6, [r0, #8]
	mov	r4, r0
	mov	r5, r1
	bl	xTaskGetCurrentTaskHandle
	cmp	r6, r0
	bne	.L236
	ldr	r3, [r4, #12]
	adds	r3, r3, #1
	str	r3, [r4, #12]
	movs	r0, #1
.L235:
	pop	{r4, r5, r6, pc}
.L236:
	mov	r1, r5
	mov	r0, r4
	bl	xQueueSemaphoreTake
	cmp	r0, #0
	beq	.L235
	ldr	r3, [r4, #12]
	adds	r3, r3, #1
	str	r3, [r4, #12]
	b	.L235
	.size	xQueueTakeMutexRecursive, .-xQueueTakeMutexRecursive
	.section	.text.xQueuePeek,"ax",%progbits
	.align	1
	.global	xQueuePeek
	.syntax unified
	.thumb
	.thumb_func
	.type	xQueuePeek, %function
xQueuePeek:
	@ args = 0, pretend = 0, frame = 16
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r2, r3, r4, r5, r6, lr}
	mov	r4, r0
	mov	r6, r1
	str	r2, [sp, #4]
	bl	vPortEnterCritical
	ldr	r5, [r4, #56]
	cbz	r5, .L273
.L242:
	mov	r1, r6
	mov	r0, r4
	ldr	r5, [r4, #12]
	bl	prvCopyDataFromQueue
	ldr	r3, [r4, #36]
	str	r5, [r4, #12]
	cbz	r3, .L247
	add	r0, r4, #36
	bl	xTaskRemoveFromEventList
	cbz	r0, .L247
	mov	r3, #-536813568
	mov	r2, #268435456
	str	r2, [r3, #3332]
	.syntax unified
	dsb
	isb
	.thumb
	.syntax unified
.L247:
	bl	vPortExitCritical
	movs	r0, #1
.L241:
	add	sp, sp, #16
	@ sp needed
	pop	{r4, r5, r6, pc}
.L273:
	ldr	r3, [sp, #4]
	cbnz	r3, .L250
.L244:
	bl	vPortExitCritical
.L251:
	movs	r0, #0
	b	.L241
.L250:
	add	r0, sp, #8
	bl	vTaskInternalSetTimeOutState
.L252:
	bl	vPortExitCritical
	bl	vTaskSuspendAll
	bl	vPortEnterCritical
	ldrb	r3, [r4, #68]	@ zero_extendqisi2
	cmp	r3, #255
	it	eq
	strbeq	r5, [r4, #68]
	ldrb	r3, [r4, #69]	@ zero_extendqisi2
	cmp	r3, #255
	it	eq
	strbeq	r5, [r4, #69]
	bl	vPortExitCritical
	add	r1, sp, #4
	add	r0, sp, #8
	bl	xTaskCheckForTimeOut
	cbnz	r0, .L255
	mov	r0, r4
	bl	prvIsQueueEmpty
	cbz	r0, .L256
	ldr	r1, [sp, #4]
	add	r0, r4, #36
	bl	vTaskPlaceOnEventList
	mov	r0, r4
	bl	prvUnlockQueue
	bl	xTaskResumeAll
	cbnz	r0, .L279
	mov	r3, #-536813568
	mov	r2, #268435456
	str	r2, [r3, #3332]
	.syntax unified
	dsb
	isb
	.thumb
	.syntax unified
.L279:
	bl	vPortEnterCritical
	ldr	r3, [r4, #56]
	cmp	r3, #0
	bne	.L242
	ldr	r3, [sp, #4]
	cmp	r3, #0
	bne	.L252
	b	.L244
.L256:
	mov	r0, r4
	bl	prvUnlockQueue
	bl	xTaskResumeAll
	b	.L279
.L255:
	mov	r0, r4
	bl	prvUnlockQueue
	bl	xTaskResumeAll
	mov	r0, r4
	bl	prvIsQueueEmpty
	cmp	r0, #0
	beq	.L279
	b	.L251
	.size	xQueuePeek, .-xQueuePeek
	.section	.text.xQueueReceiveFromISR,"ax",%progbits
	.align	1
	.global	xQueueReceiveFromISR
	.syntax unified
	.thumb
	.thumb_func
	.type	xQueueReceiveFromISR, %function
xQueueReceiveFromISR:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, r8, lr}
	mov	r7, r0
	mov	r8, r2
	.syntax unified
		mrs r6, basepri											
	mov r3, #80												
	msr basepri, r3											
	isb														
	dsb														

	.thumb
	.syntax unified
	ldr	r5, [r0, #56]
	cbz	r5, .L287
	ldrb	r4, [r0, #68]	@ zero_extendqisi2
	sxtb	r4, r4
	bl	prvCopyDataFromQueue
	subs	r5, r5, #1
	adds	r3, r4, #1
	str	r5, [r7, #56]
	bne	.L283
	ldr	r3, [r7, #16]
	cbz	r3, .L285
	add	r0, r7, #16
	bl	xTaskRemoveFromEventList
	cbz	r0, .L285
	cmp	r8, #0
	beq	.L285
	movs	r3, #1
	str	r3, [r8]
.L285:
	movs	r0, #1
.L282:
	.syntax unified
		msr basepri, r6	
	.thumb
	.syntax unified
	pop	{r4, r5, r6, r7, r8, pc}
.L283:
	bl	uxTaskGetNumberOfTasks
	cmp	r4, r0
	bcs	.L285
	adds	r4, r4, #1
	sxtb	r4, r4
	strb	r4, [r7, #68]
	b	.L285
.L287:
	mov	r0, r5
	b	.L282
	.size	xQueueReceiveFromISR, .-xQueueReceiveFromISR
	.section	.text.xQueuePeekFromISR,"ax",%progbits
	.align	1
	.global	xQueuePeekFromISR
	.syntax unified
	.thumb
	.thumb_func
	.type	xQueuePeekFromISR, %function
xQueuePeekFromISR:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, lr}
	mov	r4, r0
	.syntax unified
		mrs r5, basepri											
	mov r3, #80												
	msr basepri, r3											
	isb														
	dsb														

	.thumb
	.syntax unified
	ldr	r3, [r0, #56]
	cbz	r3, .L296
	ldr	r6, [r0, #12]
	bl	prvCopyDataFromQueue
	str	r6, [r4, #12]
	movs	r0, #1
.L295:
	.syntax unified
		msr basepri, r5	
	.thumb
	.syntax unified
	pop	{r4, r5, r6, pc}
.L296:
	mov	r0, r3
	b	.L295
	.size	xQueuePeekFromISR, .-xQueuePeekFromISR
	.section	.text.uxQueueMessagesWaiting,"ax",%progbits
	.align	1
	.global	uxQueueMessagesWaiting
	.syntax unified
	.thumb
	.thumb_func
	.type	uxQueueMessagesWaiting, %function
uxQueueMessagesWaiting:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	mov	r4, r0
	bl	vPortEnterCritical
	ldr	r4, [r4, #56]
	bl	vPortExitCritical
	mov	r0, r4
	pop	{r4, pc}
	.size	uxQueueMessagesWaiting, .-uxQueueMessagesWaiting
	.section	.text.uxQueueSpacesAvailable,"ax",%progbits
	.align	1
	.global	uxQueueSpacesAvailable
	.syntax unified
	.thumb
	.thumb_func
	.type	uxQueueSpacesAvailable, %function
uxQueueSpacesAvailable:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	mov	r4, r0
	bl	vPortEnterCritical
	ldr	r3, [r4, #56]
	ldr	r4, [r4, #60]
	subs	r4, r4, r3
	bl	vPortExitCritical
	mov	r0, r4
	pop	{r4, pc}
	.size	uxQueueSpacesAvailable, .-uxQueueSpacesAvailable
	.section	.text.uxQueueMessagesWaitingFromISR,"ax",%progbits
	.align	1
	.global	uxQueueMessagesWaitingFromISR
	.syntax unified
	.thumb
	.thumb_func
	.type	uxQueueMessagesWaitingFromISR, %function
uxQueueMessagesWaitingFromISR:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	ldr	r0, [r0, #56]
	bx	lr
	.size	uxQueueMessagesWaitingFromISR, .-uxQueueMessagesWaitingFromISR
	.section	.text.vQueueDelete,"ax",%progbits
	.align	1
	.global	vQueueDelete
	.syntax unified
	.thumb
	.thumb_func
	.type	vQueueDelete, %function
vQueueDelete:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	ldrb	r3, [r0, #70]	@ zero_extendqisi2
	cbnz	r3, .L300
	b	vPortFree
.L300:
	bx	lr
	.size	vQueueDelete, .-vQueueDelete
	.section	.text.uxQueueGetQueueNumber,"ax",%progbits
	.align	1
	.global	uxQueueGetQueueNumber
	.syntax unified
	.thumb
	.thumb_func
	.type	uxQueueGetQueueNumber, %function
uxQueueGetQueueNumber:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	ldr	r0, [r0, #72]
	bx	lr
	.size	uxQueueGetQueueNumber, .-uxQueueGetQueueNumber
	.section	.text.vQueueSetQueueNumber,"ax",%progbits
	.align	1
	.global	vQueueSetQueueNumber
	.syntax unified
	.thumb
	.thumb_func
	.type	vQueueSetQueueNumber, %function
vQueueSetQueueNumber:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	str	r1, [r0, #72]
	bx	lr
	.size	vQueueSetQueueNumber, .-vQueueSetQueueNumber
	.section	.text.ucQueueGetQueueType,"ax",%progbits
	.align	1
	.global	ucQueueGetQueueType
	.syntax unified
	.thumb
	.thumb_func
	.type	ucQueueGetQueueType, %function
ucQueueGetQueueType:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	ldrb	r0, [r0, #76]	@ zero_extendqisi2
	bx	lr
	.size	ucQueueGetQueueType, .-ucQueueGetQueueType
	.section	.text.xQueueIsQueueEmptyFromISR,"ax",%progbits
	.align	1
	.global	xQueueIsQueueEmptyFromISR
	.syntax unified
	.thumb
	.thumb_func
	.type	xQueueIsQueueEmptyFromISR, %function
xQueueIsQueueEmptyFromISR:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	ldr	r0, [r0, #56]
	clz	r0, r0
	lsrs	r0, r0, #5
	bx	lr
	.size	xQueueIsQueueEmptyFromISR, .-xQueueIsQueueEmptyFromISR
	.section	.text.xQueueIsQueueFullFromISR,"ax",%progbits
	.align	1
	.global	xQueueIsQueueFullFromISR
	.syntax unified
	.thumb
	.thumb_func
	.type	xQueueIsQueueFullFromISR, %function
xQueueIsQueueFullFromISR:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	ldr	r3, [r0, #56]
	ldr	r0, [r0, #60]
	subs	r3, r0, r3
	rsbs	r0, r3, #0
	adcs	r0, r0, r3
	bx	lr
	.size	xQueueIsQueueFullFromISR, .-xQueueIsQueueFullFromISR
	.section	.text.vQueueWaitForMessageRestricted,"ax",%progbits
	.align	1
	.global	vQueueWaitForMessageRestricted
	.syntax unified
	.thumb
	.thumb_func
	.type	vQueueWaitForMessageRestricted, %function
vQueueWaitForMessageRestricted:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, lr}
	mov	r4, r0
	mov	r5, r1
	mov	r6, r2
	bl	vPortEnterCritical
	ldrb	r3, [r4, #68]	@ zero_extendqisi2
	cmp	r3, #255
	itt	eq
	moveq	r3, #0
	strbeq	r3, [r4, #68]
	ldrb	r3, [r4, #69]	@ zero_extendqisi2
	cmp	r3, #255
	itt	eq
	moveq	r3, #0
	strbeq	r3, [r4, #69]
	bl	vPortExitCritical
	ldr	r3, [r4, #56]
	cbnz	r3, .L310
	mov	r2, r6
	mov	r1, r5
	add	r0, r4, #36
	bl	vTaskPlaceOnEventListRestricted
.L310:
	mov	r0, r4
	pop	{r4, r5, r6, lr}
	b	prvUnlockQueue
	.size	vQueueWaitForMessageRestricted, .-vQueueWaitForMessageRestricted
