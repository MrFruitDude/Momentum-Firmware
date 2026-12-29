@ void vPortEnterCritical(void)
@
@ uxCriticalNesting is static in C. It is made visible for the functions that have
@ this code built in: xTaskResumeAll, __furi_critical_enter and __furi_critical_exit.
@ They don't link without this file.
	.section	.text.vPortEnterCritical,"ax",%progbits
	.align	3
	.global	vPortEnterCritical
	.global	uxCriticalNesting
	.syntax unified
	.thumb
	.thumb_func
	.type	vPortEnterCritical, %function
vPortEnterCritical:
	mov	r3, #80			@ configMAX_SYSCALL_INTERRUPT_PRIORITY
	msr	basepri, r3
	isb
	dsb
	movw	r2, #:lower16:uxCriticalNesting
	movt	r2, #:upper16:uxCriticalNesting
	ldr	r3, [r2]
	adds	r3, r3, #1
	str	r3, [r2]
	bx	lr
	.size	vPortEnterCritical, .-vPortEnterCritical
