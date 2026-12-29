@ Main firmware build of lib/FreeRTOS-Kernel/portable/GCC/ARM_CM4F/port.c
@ hand-written: PendSV_Handler vPortEnterCritical vPortExitCritical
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
	.file	"port.c"
	.text
	.section	.text.prvPortStartFirstTask,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	prvPortStartFirstTask, %function
prvPortStartFirstTask:
	@ Naked Function: prologue and epilogue provided by programmer.
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	.syntax unified
	 ldr r0, =0xE000ED08 	
 ldr r0, [r0] 			
 ldr r0, [r0] 			
 msr msp, r0			
 mov r0, #0			
 msr control, r0		
 cpsie i				
 cpsie f				
 dsb					
 isb					
 svc 0					
 nop					
 .ltorg				

	.thumb
	.syntax unified
	.size	prvPortStartFirstTask, .-prvPortStartFirstTask
	.section	.text.vPortEnableVFP,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	vPortEnableVFP, %function
vPortEnableVFP:
	@ Naked Function: prologue and epilogue provided by programmer.
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	.syntax unified
		ldr.w r0, =0xE000ED88		
	ldr r1, [r0]				
								
	orr r1, r1, #( 0xf << 20 )	
	str r1, [r0]				
	bx r14						
	.ltorg						

	.thumb
	.syntax unified
	.size	vPortEnableVFP, .-vPortEnableVFP
	.section	.text.pxPortInitialiseStack,"ax",%progbits
	.align	1
	.global	pxPortInitialiseStack
	.syntax unified
	.thumb
	.thumb_func
	.type	pxPortInitialiseStack, %function
pxPortInitialiseStack:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	mov	r3, #16777216
	str	r3, [r0, #-4]
	ldr	r3, .L4
	str	r2, [r0, #-32]
	adds	r3, r3, #2
	str	r3, [r0, #-12]
	bic	r1, r1, #1
	mvn	r3, #2
	str	r1, [r0, #-8]
	str	r3, [r0, #-36]
	subs	r0, r0, #68
	bx	lr
.L5:
	.align	2
.L4:
	.word	furi_thread_catch
	.size	pxPortInitialiseStack, .-pxPortInitialiseStack
	.section	.text.SVC_Handler,"ax",%progbits
	.align	1
	.global	SVC_Handler
	.syntax unified
	.thumb
	.thumb_func
	.type	SVC_Handler, %function
SVC_Handler:
	@ Naked Function: prologue and epilogue provided by programmer.
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	.syntax unified
		ldr	r3, pxCurrentTCBConst2		
	ldr r1, [r3]					
	ldr r0, [r1]					
	ldmia r0!, {r4-r11, r14}		
	msr psp, r0						
	isb								
	mov r0, #0 						
	msr	basepri, r0					
	bx r14							
									
	.align 4						
pxCurrentTCBConst2: .word pxCurrentTCB				

	.thumb
	.syntax unified
	.size	SVC_Handler, .-SVC_Handler
	.section	.text.vPortEndScheduler,"ax",%progbits
	.align	1
	.global	vPortEndScheduler
	.syntax unified
	.thumb
	.thumb_func
	.type	vPortEndScheduler, %function
vPortEndScheduler:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	bx	lr
	.size	vPortEndScheduler, .-vPortEndScheduler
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
	.section	.text.xPortSysTickHandler,"ax",%progbits
	.align	1
	.global	xPortSysTickHandler
	.syntax unified
	.thumb
	.thumb_func
	.type	xPortSysTickHandler, %function
xPortSysTickHandler:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, lr}
	.syntax unified
		mov r3, #80												
	msr basepri, r3											
	isb														
	dsb														

	.thumb
	.syntax unified
	bl	xTaskIncrementTick
	cbz	r0, .L17
	mov	r3, #-536813568
	mov	r2, #268435456
	str	r2, [r3, #3332]
.L17:
	movs	r3, #0
	.syntax unified
		msr basepri, r3	
	.thumb
	.syntax unified
	pop	{r3, pc}
	.size	xPortSysTickHandler, .-xPortSysTickHandler
	.section	.text.vPortSetupTimerInterrupt,"ax",%progbits
	.align	1
	.weak	vPortSetupTimerInterrupt
	.syntax unified
	.thumb
	.thumb_func
	.type	vPortSetupTimerInterrupt, %function
vPortSetupTimerInterrupt:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	mov	r2, #-536813568
	movs	r3, #0
	str	r3, [r2, #16]
	str	r3, [r2, #24]
	ldr	r3, .L22
	mov	r1, #1000
	ldr	r3, [r3]
	udiv	r3, r3, r1
	subs	r3, r3, #1
	str	r3, [r2, #20]
	movs	r3, #7
	str	r3, [r2, #16]
	bx	lr
.L23:
	.align	2
.L22:
	.word	SystemCoreClock
	.size	vPortSetupTimerInterrupt, .-vPortSetupTimerInterrupt
	.section	.text.xPortStartScheduler,"ax",%progbits
	.align	1
	.global	xPortStartScheduler
	.syntax unified
	.thumb
	.thumb_func
	.type	xPortStartScheduler, %function
xPortStartScheduler:
	@ args = 0, pretend = 0, frame = 8
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r2, r4, r5, lr}
	mov	r4, #-536813568
	movs	r5, #0
	ldr	r3, [r4, #3360]
	orr	r3, r3, #15728640
	str	r3, [r4, #3360]
	ldr	r3, [r4, #3360]
	orr	r3, r3, #-268435456
	str	r3, [r4, #3360]
	bl	vPortSetupTimerInterrupt
	ldr	r3, .L28
	str	r5, [r3]
	bl	vPortEnableVFP
	ldr	r3, [r4, #3892]
	orr	r3, r3, #-1073741824
	str	r3, [r4, #3892]
	bl	prvPortStartFirstTask
	bl	vTaskSwitchContext
	str	r5, [sp, #4]
	.syntax unified
		mov r3, #80												
	msr basepri, r3											
	isb														
	dsb														

	.thumb
	.syntax unified
.L25:
	ldr	r3, [sp, #4]
	cmp	r3, #0
	beq	.L25
	movs	r0, #0
	add	sp, sp, #12
	@ sp needed
	pop	{r4, r5, pc}
.L29:
	.align	2
.L28:
	.word	uxCriticalNesting
	.size	xPortStartScheduler, .-xPortStartScheduler
	.section	.data.uxCriticalNesting,"aw"
	.align	2
	.type	uxCriticalNesting, %object
	.size	uxCriticalNesting, 4
uxCriticalNesting:
	.word	-1431655766
