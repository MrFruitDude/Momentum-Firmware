@ void PendSV_Handler(void)
@
@ r4-r11 of the old task are saved before vTaskSwitchContext runs, and it keeps r4. So r4
@ holds the address of pxCurrentTCB and nothing goes on the interrupt stack.
	.section	.text.PendSV_Handler,"ax",%progbits
	.align	3
	.global	PendSV_Handler
	.syntax unified
	.thumb
	.thumb_func
	.type	PendSV_Handler, %function
PendSV_Handler:
	mrs	r0, psp
	isb
	movw	r3, #:lower16:pxCurrentTCB
	movt	r3, #:upper16:pxCurrentTCB
	ldr	r2, [r3]
	tst	lr, #0x10		@ the task uses the FPU
	it	eq
	vstmdbeq	r0!, {s16-s31}
	stmdb	r0!, {r4-r11, lr}
	str	r0, [r2]
	mov	r4, r3
	mov	r0, #80			@ configMAX_SYSCALL_INTERRUPT_PRIORITY
	msr	basepri, r0
	dsb
	isb
	bl	vTaskSwitchContext
	movs	r0, #0
	msr	basepri, r0
	ldr	r1, [r4]
	ldr	r0, [r1]
	ldmia	r0!, {r4-r11, lr}
	tst	lr, #0x10
	it	eq
	vldmiaeq	r0!, {s16-s31}
	msr	psp, r0
	isb
	bx	lr
	.size	PendSV_Handler, .-PendSV_Handler
