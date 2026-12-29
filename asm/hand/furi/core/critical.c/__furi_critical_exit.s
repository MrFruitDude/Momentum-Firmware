@ void __furi_critical_exit(__FuriCriticalInfo info)
@
@ vPortExitCritical is part of this function. See __furi_critical_enter.s for its variable.
@
@ r0 isrm, r1 bits 0-7 from_isr, bits 8-15 kernel_running
	.section	.text.__furi_critical_exit,"ax",%progbits
	.align	3
	.global	__furi_critical_exit
	.syntax unified
	.thumb
	.thumb_func
	.type	__furi_critical_exit, %function
__furi_critical_exit:
	tst	r1, #0xff
	bne	2f
	tst	r1, #0xff00
	beq	3f
	movw	r2, #:lower16:uxCriticalNesting
	movt	r2, #:upper16:uxCriticalNesting
	ldr	r3, [r2]
	subs	r3, r3, #1
	str	r3, [r2]
	bne	1f
	msr	basepri, r3		@ 0: nothing masked
1:	bx	lr
2:	msr	basepri, r0
	bx	lr
3:	cpsie	i
	bx	lr
	.size	__furi_critical_exit, .-__furi_critical_exit
