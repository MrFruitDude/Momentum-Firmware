@ FuriStatus furi_semaphore_release(FuriSemaphore* instance)
@
@ The usual way (from a thread, and it works) runs straight through.
	.section	.text.furi_semaphore_release,"ax",%progbits
	.align	3
	.global	furi_semaphore_release
	.syntax unified
	.thumb
	.thumb_func
	.type	furi_semaphore_release, %function
furi_semaphore_release:
	cbz	r0, 4f
	push	{r2, r3, r4, lr}
	mrs	r3, ipsr
	mov	r4, r0
	cbnz	r3, 3f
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
	pop	{r2, r3, r4, pc}
8:	add	r0, r4, #80		@ event_loop_link
	movs	r1, #1			@ FuriEventLoopEventIn
	bl	furi_event_loop_link_notify
	movs	r0, #0
	pop	{r2, r3, r4, pc}
2:	mvn	r0, #2			@ FuriStatusErrorResource
	pop	{r2, r3, r4, pc}

3:	movs	r3, #0			@ in an interrupt
	str	r3, [sp]		@ yield = false
	mov	r1, sp
	bl	xQueueGiveFromISR
	cmp	r0, #1
	bne	2b
	ldr	r3, [sp]
	cmp	r3, #0
	beq	1b
	mov	r3, #0xe000e000
	mov	r2, #0x10000000		@ switch threads after the interrupt
	str	r2, [r3, #0xd04]
	dsb
	isb
	b	1b
4:	mov	ip, #2			@ furi_check failed
	bl	__furi_crash_implementation
	.size	furi_semaphore_release, .-furi_semaphore_release
