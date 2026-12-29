@ void furi_hal_os_tick(void)
@
@ xPortSysTickHandler is part of this function. xSchedulerRunning belongs to tasks.c,
@ vTaskSuspendAll.s makes it visible. It is set once, before the first task starts.
	.section	.text.furi_hal_os_tick,"ax",%progbits
	.align	3
	.global	furi_hal_os_tick
	.syntax unified
	.thumb
	.thumb_func
	.type	furi_hal_os_tick, %function
furi_hal_os_tick:
	movw	r3, #:lower16:xSchedulerRunning
	movt	r3, #:upper16:xSchedulerRunning
	ldr	r3, [r3]
	cbz	r3, 2f
	push	{r3, lr}
	mov	r3, #80			@ configMAX_SYSCALL_INTERRUPT_PRIORITY
	msr	basepri, r3
	isb
	dsb
	bl	xTaskIncrementTick
	cbz	r0, 1f
	mov	r3, #0xe000e000
	mov	r2, #0x10000000		@ PENDSVSET
	str	r2, [r3, #0xd04]	@ ICSR
1:	movs	r3, #0
	msr	basepri, r3
	pop	{r3, pc}
2:	bx	lr
	.size	furi_hal_os_tick, .-furi_hal_os_tick
