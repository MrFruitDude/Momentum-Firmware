@ void furi_event_loop_link_notify(FuriEventLoopLink* instance, FuriEventLoopEvent event)
@
@ Nearly every call finds nobody listening, and then there is nothing to do.
@ That is checked with one read, without the critical section: a pointer is
@ read in one piece, so the answer is one the locked version could give too.
@ If somebody listens, the pointer is read again inside the critical section.
@
@ The locked version leaves the interrupt mask as it was, except when a thread
@ has raised BASEPRI on its own. That case always takes the locked way.
	.section	.text.furi_event_loop_link_notify,"ax",%progbits
	.align	3
	.global	furi_event_loop_link_notify
	.syntax unified
	.thumb
	.thumb_func
	.type	furi_event_loop_link_notify, %function
furi_event_loop_link_notify:
	lsls	r3, r1, #31		@ N = FuriEventLoopEventIn, C = FuriEventLoopEventOut
	bpl	2f
	ldr	r3, [r0]		@ item_in
	mrs	r2, basepri
	orrs	r3, r3, r2
	bne	3f
	bx	lr
2:	bcc	3f			@ neither of them: crashes below
	ldr	r3, [r0, #4]		@ item_out
	mrs	r2, basepri
	orrs	r3, r3, r2
	bne	3f
	bx	lr

3:	push	{r0, r1, r4, r5, r6, lr}	@ the first two are room for the critical info
	mov	r5, r0
	mov	r4, r1
	mov	r0, sp
	bl	__furi_critical_enter
	lsls	r3, r4, #31
	bpl	5f
	ldr	r0, [r5]		@ item_in
4:	cbz	r0, 6f
	bl	furi_event_loop_item_notify
6:	pop	{r0, r1, r4, r5, r6, lr}
	b	__furi_critical_exit
5:	ands	ip, r4, #2
	beq	7f
	ldr	r0, [r5, #4]		@ item_out
	b	4b
7:	bl	__furi_crash_implementation	@ ip = 0: no message
	.size	furi_event_loop_link_notify, .-furi_event_loop_link_notify
