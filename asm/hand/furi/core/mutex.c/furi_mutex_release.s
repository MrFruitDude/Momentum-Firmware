@ FuriStatus furi_mutex_release(FuriMutex* instance)
@
@ The usual way (from a thread, and it works) has no taken branch for a normal
@ mutex and one for a recursive mutex.
	.section	.text.furi_mutex_release,"ax",%progbits
	.align	3
	.global	furi_mutex_release
	.syntax unified
	.thumb
	.thumb_func
	.type	furi_mutex_release, %function
furi_mutex_release:
	cbz	r0, 6f
	push	{r4, lr}
	ldrb	r2, [r0, #76]		@ ucQueueType
	mrs	r3, ipsr
	mov	r4, r0
	cbnz	r3, 4f
	cmp	r2, #1			@ queueQUEUE_TYPE_MUTEX
	bne	3f
	movs	r1, #0
	movs	r2, #0
	bl	xQueueGenericSend	@ r3 = 0: queueSEND_TO_BACK
	cmp	r0, #1
	bne	2f
1:	ldr	r3, [r4, #80]		@ does somebody listen? See furi_event_loop_link_notify.s
	mrs	r2, basepri
	orrs	r3, r3, r2
	bne	8f
	movs	r0, #0
	pop	{r4, pc}
8:	add	r0, r4, #80		@ event_loop_link
	movs	r1, #1			@ FuriEventLoopEventIn
	bl	furi_event_loop_link_notify
	movs	r0, #0
	pop	{r4, pc}
2:	mvn	r0, #2			@ FuriStatusErrorResource
	pop	{r4, pc}
3:	cmp	r2, #4			@ queueQUEUE_TYPE_RECURSIVE_MUTEX
	bne	5f
	bl	xQueueGiveMutexRecursive
	cmp	r0, #1
	beq	1b
	b	2b
4:	mvn	r0, #5			@ FuriStatusErrorISR
	pop	{r4, pc}
5:	mov	ip, #0			@ not a mutex: no message
	b	7f
6:	mov	ip, #2			@ furi_check failed
7:	bl	__furi_crash_implementation
	.size	furi_mutex_release, .-furi_mutex_release
