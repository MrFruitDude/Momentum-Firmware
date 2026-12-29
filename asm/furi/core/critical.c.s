@ Main firmware build of furi/core/critical.c
@ hand-written: __furi_critical_enter __furi_critical_exit
@ Made by scripts/asm_firmware.py. Edit asm/hand/ or the C source instead.
	.cpu cortex-m4
	.arch armv7e-m
	.fpu fpv4-sp-d16
	.eabi_attribute 27, 1
	.eabi_attribute 28, 1
	.eabi_attribute 20, 1
	.eabi_attribute 21, 1
	.eabi_attribute 23, 3
	.eabi_attribute 24, 1
	.eabi_attribute 25, 1
	.eabi_attribute 26, 1
	.eabi_attribute 30, 4
	.eabi_attribute 34, 1
	.eabi_attribute 18, 4
	.file	"critical.c"
	.text
@ __FuriCriticalInfo __furi_critical_enter(void)
@
@ xTaskGetSchedulerState and vPortEnterCritical are part of this function.
@ The state is read before interrupts are masked, as in the C version: a task that is
@ switched out in between comes back with the same state.
@ The variables belong to tasks.c and port.c. vTaskSuspendAll.s and vPortEnterCritical.s
@ make them visible here.
@
@ r0 result: 0 isrm, 4 from_isr, 5 kernel_running
	.section	.text.__furi_critical_enter,"ax",%progbits
	.align	3
	.global	__furi_critical_enter
	.syntax unified
	.thumb
	.thumb_func
	.type	__furi_critical_enter, %function
__furi_critical_enter:
	mrs	r1, ipsr
	mrs	r2, primask
	orrs	r1, r1, r2
	bne	.Lce_isr
	movw	r3, #:lower16:xSchedulerRunning
	movt	r3, #:upper16:xSchedulerRunning
	ldr	r3, [r3]
	cbz	r3, .Lce_no_kernel
	movw	r3, #:lower16:uxSchedulerSuspended
	movt	r3, #:upper16:uxSchedulerSuspended
	ldr	r3, [r3]
	cbnz	r3, .Lce_no_kernel

	mov	r3, #80			@ configMAX_SYSCALL_INTERRUPT_PRIORITY
	msr	basepri, r3
	isb
	dsb
	movw	r2, #:lower16:uxCriticalNesting
	movt	r2, #:upper16:uxCriticalNesting
	ldr	r3, [r2]
	adds	r3, r3, #1
	str	r3, [r2]
	mov	r3, #0x100		@ from_isr = false, kernel_running = true
	str	r1, [r0]		@ isrm = 0
	strh	r3, [r0, #4]
	bx	lr

.Lce_no_kernel:				@ not started or suspended, r1 = 0
	cpsid	i
	str	r1, [r0]
	strh	r1, [r0, #4]
	bx	lr

.Lce_isr:				@ in an interrupt or interrupts are off
	movs	r2, #1			@ from_isr = true, kernel_running = false
	movw	r3, #:lower16:xSchedulerRunning
	movt	r3, #:upper16:xSchedulerRunning
	ldr	r3, [r3]
	cbz	r3, 1f
	movw	r3, #:lower16:uxSchedulerSuspended
	movt	r3, #:upper16:uxSchedulerSuspended
	ldr	r3, [r3]
	cbnz	r3, 1f
	movw	r2, #0x101		@ both true
1:	mrs	r1, basepri
	mov	r3, #80
	msr	basepri, r3
	isb
	dsb
	str	r1, [r0]
	strh	r2, [r0, #4]
	bx	lr
	.size	__furi_critical_enter, .-__furi_critical_enter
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
