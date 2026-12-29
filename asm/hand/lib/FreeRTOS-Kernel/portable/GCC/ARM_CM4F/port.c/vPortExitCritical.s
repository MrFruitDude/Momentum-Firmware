@ void vPortExitCritical(void)
@
@ prvUnmask is the end of it: it turns interrupts on again unless a critical section is
@ still open. The queue functions mask interrupts without counting that in uxCriticalNesting,
@ because nothing can look at the number while they are masked, and leave with prvUnmask.
@ Both only change r2 and r3.
	.section	.text.vPortExitCritical,"ax",%progbits
	.align	3
	.global	vPortExitCritical
	.global	prvUnmask
	.syntax unified
	.thumb
	.thumb_func
	.type	vPortExitCritical, %function
vPortExitCritical:
	movw	r2, #:lower16:uxCriticalNesting
	movt	r2, #:upper16:uxCriticalNesting
	ldr	r3, [r2]
	subs	r3, r3, #1
	str	r3, [r2]
	bne	1f
	msr	basepri, r3
1:	bx	lr

	.thumb_func
prvUnmask:
	movw	r2, #:lower16:uxCriticalNesting
	movt	r2, #:upper16:uxCriticalNesting
	ldr	r3, [r2]
	cbnz	r3, 1f
	msr	basepri, r3
1:	bx	lr
	.size	vPortExitCritical, .-vPortExitCritical
