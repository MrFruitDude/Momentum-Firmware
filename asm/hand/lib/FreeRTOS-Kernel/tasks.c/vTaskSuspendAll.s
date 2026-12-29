@ void vTaskSuspendAll(void)
@
@ uxSchedulerSuspended and xSchedulerRunning are static in C. They are made visible
@ here for __furi_critical_enter, which doesn't link without this file.
	.section	.text.vTaskSuspendAll,"ax",%progbits
	.align	3
	.global	vTaskSuspendAll
	.global	uxSchedulerSuspended
	.global	xSchedulerRunning
	.syntax unified
	.thumb
	.thumb_func
	.type	vTaskSuspendAll, %function
vTaskSuspendAll:
	movw	r2, #:lower16:uxSchedulerSuspended
	movt	r2, #:upper16:uxSchedulerSuspended
	ldr	r3, [r2]
	adds	r3, r3, #1
	str	r3, [r2]
	bx	lr
	.size	vTaskSuspendAll, .-vTaskSuspendAll
