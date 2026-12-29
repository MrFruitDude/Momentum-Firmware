@ FuriStatus furi_semaphore_acquire(FuriSemaphore* instance, uint32_t timeout)
@
@ The usual way (from a thread, and it works) runs straight through.
	.section	.text.furi_semaphore_acquire,"ax",%progbits
	.align	3
	.global	furi_semaphore_acquire
	.syntax unified
	.thumb
	.thumb_func
	.type	furi_semaphore_acquire, %function
furi_semaphore_acquire:
	cbz	r0, 5f
	push	{r3, r4, r5, lr}
	mrs	r3, ipsr
	mov	r4, r0
	mov	r5, r1
	cbnz	r3, 3f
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

3:	cbnz	r1, 4f			@ in an interrupt
	str	r1, [sp]		@ yield = false
	mov	r2, sp
	bl	xQueueReceiveFromISR
	cmp	r0, #1
	bne	2b			@ timeout is 0 here
	ldr	r3, [sp]
	cmp	r3, #0
	beq	1b
	mov	r3, #0xe000e000
	mov	r2, #0x10000000		@ switch threads after the interrupt
	str	r2, [r3, #0xd04]
	dsb
	isb
	b	1b
4:	mvn	r0, #3			@ FuriStatusErrorParameter
	pop	{r3, r4, r5, pc}
5:	mov	ip, #2			@ furi_check failed
	bl	__furi_crash_implementation
	.size	furi_semaphore_acquire, .-furi_semaphore_acquire
