@ FuriStatus furi_mutex_acquire(FuriMutex* instance, uint32_t timeout)
@
@ The usual way (from a thread, and it works) has no taken branch for a normal
@ mutex and one for a recursive mutex.
	.section	.text.furi_mutex_acquire,"ax",%progbits
	.align	3
	.global	furi_mutex_acquire
	.syntax unified
	.thumb
	.thumb_func
	.type	furi_mutex_acquire, %function
furi_mutex_acquire:
	cbz	r0, 6f
	push	{r3, r4, r5, lr}
	ldrb	r3, [r0, #76]		@ ucQueueType
	mrs	ip, ipsr
	mov	r4, r0
	mov	r5, r1
	cmp	ip, #0
	bne	4f
	cmp	r3, #1			@ queueQUEUE_TYPE_MUTEX
	bne	3f
	bl	xQueueSemaphoreTake
	cmp	r0, #1
	bne	2f
1:	ldr	r3, [r4, #84]		@ does somebody listen? See furi_event_loop_link_notify.s
	mrs	r2, basepri
	orrs	r3, r3, r2
	bne	8f
	movs	r0, #0
	pop	{r3, r4, r5, pc}
8:	add	r0, r4, #80		@ event_loop_link
	movs	r1, #2			@ FuriEventLoopEventOut
	bl	furi_event_loop_link_notify
	movs	r0, #0
	pop	{r3, r4, r5, pc}
2:	cmp	r5, #0
	ite	ne
	mvnne	r0, #1			@ FuriStatusErrorTimeout
	mvneq	r0, #2			@ FuriStatusErrorResource
	pop	{r3, r4, r5, pc}
3:	cmp	r3, #4			@ queueQUEUE_TYPE_RECURSIVE_MUTEX
	bne	5f
	bl	xQueueTakeMutexRecursive
	cmp	r0, #1
	beq	1b
	b	2b
4:	mvn	r0, #5			@ FuriStatusErrorISR
	pop	{r3, r4, r5, pc}
6:	mov	ip, #2			@ furi_check failed
5:	bl	__furi_crash_implementation	@ not a mutex: ip = 0, no message
	.size	furi_mutex_acquire, .-furi_mutex_acquire
