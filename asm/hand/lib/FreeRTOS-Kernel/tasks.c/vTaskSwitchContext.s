@ void vTaskSwitchContext(void)
@
@ Called by PendSV_Handler with interrupts masked. Variables that only change here are read once.
@ __errno always gives the same address, because tasks don't have their own C library state.
@ Offsets in the task: 44 priority, 48 stack, 108 run time, 128 errno.
@
@ r4 address of uxSchedulerSuspended, r5 address of errno, r6 task
	.section	.text.vTaskSwitchContext,"ax",%progbits
	.align	3
	.global	vTaskSwitchContext
	.syntax unified
	.thumb
	.thumb_func
	.type	vTaskSwitchContext, %function
vTaskSwitchContext:
	push	{r4, r5, r6, lr}
	movw	r4, #:lower16:uxSchedulerSuspended
	movt	r4, #:upper16:uxSchedulerSuspended
	ldr	r2, [r4]
	cbnz	r2, .Lsc_suspended
	str.n	r2, [r4, #xYieldPending-uxSchedulerSuspended]
	bl	__errno
	mov	r5, r0
	ldr	r1, [r0]		@ r1 = errno
	movw	r3, #0x1000		@ DWT
	movt	r3, #0xe000
	ldr	r2, [r3, #4]		@ r2 = CYCCNT
	ldr	r6, [r4, #pxCurrentTCB-uxSchedulerSuspended]
	ldr	r0, [r4, #ulTaskSwitchedInTime-uxSchedulerSuspended]
	str	r2, [r4, #ulTotalRunTime-uxSchedulerSuspended]
	str	r2, [r4, #ulTaskSwitchedInTime-uxSchedulerSuspended]
	str	r1, [r6, #128]
	cmp	r2, r0
	bls	1f
	ldr	r3, [r6, #108]
	subs	r0, r2, r0
	add	r3, r3, r0
	str	r3, [r6, #108]
1:	ldr.n	r3, [r4, #uxTopReadyPriority-uxSchedulerSuspended]
	clz	r3, r3
	rsb	r3, r3, #31
	add	r3, r3, r3, lsl #2
	add	r2, r4, r3, lsl #2
	adds.n	r2, #pxReadyTasksLists-uxSchedulerSuspended	@ ready list with the highest priority
	ldr	r3, [r2, #4]
	add	r1, r2, #8		@ end marker
	ldr	r3, [r3, #4]		@ next item
	cmp	r3, r1
	it	eq
	ldreq	r3, [r3, #4]
	str	r3, [r2, #4]
	ldr	r6, [r3, #12]
	str	r6, [r4, #pxCurrentTCB-uxSchedulerSuspended]
	ldr	r0, [r6, #48]
	bl	furi_hal_mpu_set_stack_protection
	ldr	r3, [r6, #128]
	movw	r2, #:lower16:FreeRTOS_errno
	movt	r2, #:upper16:FreeRTOS_errno
	str	r3, [r5]
	str	r3, [r2]
	pop	{r4, r5, r6, pc}

.Lsc_suspended:
	movs	r2, #1
	str.n	r2, [r4, #xYieldPending-uxSchedulerSuspended]
	pop	{r4, r5, r6, pc}
	.size	vTaskSwitchContext, .-vTaskSwitchContext
