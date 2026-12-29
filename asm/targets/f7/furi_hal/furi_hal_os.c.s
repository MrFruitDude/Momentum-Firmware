@ Main firmware build of targets/f7/furi_hal/furi_hal_os.c
@ hand-written: furi_hal_os_tick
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
	.file	"furi_hal_os.c"
	.text
	.section	.rodata.furi_hal_os_init.str1.1,"aMS",%progbits,1
@ Furi log format
.LC0:
	.ascii	"Init OK\000"
.LC1:
	.ascii	"FuriHalOs\000"
	.section	.text.furi_hal_os_init,"ax",%progbits
	.align	1
	.global	furi_hal_os_init
	.syntax unified
	.thumb
	.thumb_func
	.type	furi_hal_os_init, %function
furi_hal_os_init:
	@ args = 0, pretend = 0, frame = 8
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r2, lr}
	movs	r0, #31
	bl	furi_hal_bus_enable
	mov	r3, #1476395008
	ldr	r2, [r3, #136]
	orr	r2, r2, #786432
	str	r2, [r3, #136]
	ldr	r2, [r3, #120]
	orr	r2, r2, #-2147483648
	str	r2, [r3, #120]
	ldr	r3, [r3, #120]
	and	r3, r3, #-2147483648
	str	r3, [sp, #4]
	ldr	r3, [sp, #4]
	ldr	r3, .L4
	ldr	r3, [r3, #12]
	ubfx	r3, r3, #8, #3
	rsb	r1, r3, #7
	adds	r2, r3, #4
	cmp	r1, #4
	it	cs
	movcs	r1, #4
	cmp	r2, #6
	it	hi
	subhi	r2, r3, #3
	mov	r3, #-1
	lsl	r3, r3, r1
	it	ls
	movls	r2, #0
	mvns	r3, r3
	lsls	r3, r3, r2
	lsls	r3, r3, #4
	ldr	r2, .L4+4
	uxtb	r3, r3
	strb	r3, [r2, #815]
	mov	r3, #32768
	str	r3, [r2, #4]
	ldr	r2, .L4+8
	ldr	r1, .L4+12
	movs	r0, #4
	add	sp, sp, #12
	@ sp needed
	ldr	lr, [sp], #4
	b	furi_log_print_format
.L5:
	.align	2
.L4:
	.word	-536810240
	.word	-536813312
	.word	.LC0
	.word	.LC1
	.size	furi_hal_os_init, .-furi_hal_os_init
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
	.section	.text.vPortSuppressTicksAndSleep,"ax",%progbits
	.align	1
	.global	vPortSuppressTicksAndSleep
	.syntax unified
	.thumb
	.thumb_func
	.type	vPortSuppressTicksAndSleep, %function
vPortSuppressTicksAndSleep:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	cmp	r0, #3
	push	{r3, r4, r5, r6, r7, lr}
	mov	r5, r0
	bhi	.L9
.L13:
	.syntax unified
	cpsid i
	.thumb
	.syntax unified
	bl	eTaskConfirmSleepModeStatus
	cmp	r0, #0
	bne	.L10
.L16:
	.syntax unified
	cpsie i
	.thumb
	.syntax unified
	pop	{r3, r4, r5, r6, r7, pc}
.L9:
	bl	furi_hal_power_sleep_available
	cmp	r0, #0
	beq	.L13
	.syntax unified
	cpsid i
	.thumb
	.syntax unified
	bl	eTaskConfirmSleepModeStatus
	cmp	r0, #0
	beq	.L16
	ldr	r3, .L34
	ldr	r2, [r3, #256]
	cmp	r2, #0
	bne	.L16
	ldr	r3, [r3, #260]
	cmp	r3, #0
	bne	.L16
	ldr	r3, .L34+4
	ldr	r2, [r3, #12]
	bics	r2, r2, #201326592
	bne	.L16
	ldr	r2, [r3, #44]
	ldr	r3, .L34+8
	tst	r2, r3
	bne	.L16
	movw	r3, #1998
	subs	r6, r5, #1
	cmp	r6, r3
	ldr	r4, .L34+12
	it	cs
	movcs	r6, r3
	bl	furi_hal_clock_suspend_tick
	mov	r2, #1000
	lsls	r3, r6, #15
	udiv	r3, r3, r2
	ldr	r2, [r4, #16]
	orr	r2, r2, #1
	subs	r1, r3, #1
	str	r2, [r4, #16]
.L18:
	ldr	r2, [r4, #16]
	lsls	r2, r2, #31
	bpl	.L18
	ldr	r2, [r4, #8]
	ldr	r0, .L34+16
	orr	r2, r2, #1
	str	r2, [r4, #8]
	ldr	r2, [r4, #20]
	subs	r3, r3, #4
	ands	r2, r2, r0
	orrs	r3, r3, r2
	str	r3, [r4, #20]
	ldr	r3, [r4, #24]
	ands	r3, r3, r0
	orrs	r3, r3, r1
	str	r3, [r4, #24]
	ldr	r3, [r4, #16]
	bic	r3, r3, #6
	orr	r3, r3, #2
	str	r3, [r4, #16]
	bl	furi_hal_power_sleep
	ldr	r2, [r4, #28]
	ldr	r3, [r4, #28]
	ldr	r1, .L34+12
	uxth	r2, r2
	uxth	r3, r3
.L19:
	cmp	r2, r3
	bne	.L20
	ldr	r1, .L34+20
	ldr	r7, .L34
	ldr	r3, [r1]
	adds	r3, r3, #3
	add	r3, r3, r2
	mov	r0, #1000
	mul	r2, r0, r3
	lsrs	r4, r2, #15
	bic	r2, r2, #32640
	bic	r2, r2, #127
	udiv	r2, r2, r0
	subs	r3, r3, r2
	str	r3, [r1]
	ldr	r3, .L34+12
	ldr	r2, [r3]
	ldr	r3, [r3]
	tst	r3, #2
	beq	.L21
	lsls	r3, r2, #31
	bpl	.L21
	movs	r0, #31
	bl	furi_hal_bus_reset
	mov	r3, #32768
	str	r3, [r7, #388]
	add	r4, r4, r6
	bl	furi_hal_clock_resume_tick
.L22:
	cmp	r4, r5
	mov	r0, r4
	it	cs
	movcs	r0, r5
	bl	vTaskStepTick
	b	.L16
.L10:
	.syntax unified
	wfi
	.thumb
	.syntax unified
	b	.L16
.L20:
	ldr	r0, [r1, #28]
	mov	r2, r3
	uxth	r3, r0
	b	.L19
.L21:
	movs	r0, #31
	bl	furi_hal_bus_reset
	mov	r3, #32768
	str	r3, [r7, #388]
	bl	furi_hal_clock_resume_tick
	cmp	r4, #0
	beq	.L16
	b	.L22
.L35:
	.align	2
.L34:
	.word	-536813312
	.word	1476397056
	.word	98290
	.word	1073773568
	.word	-65536
	.word	furi_hal_os_skew
	.size	vPortSuppressTicksAndSleep, .-vPortSuppressTicksAndSleep
	.section	.rodata.vApplicationStackOverflowHook.str1.1,"aMS",%progbits,1
.LC2:
	.ascii	"\015\012\015\012 stack overflow in \000"
.LC3:
	.ascii	"\015\012\015\012\000"
.LC4:
	.ascii	"StackOverflow\000"
	.section	.text.vApplicationStackOverflowHook,"ax",%progbits
	.align	1
	.global	vApplicationStackOverflowHook
	.syntax unified
	.thumb
	.thumb_func
	.type	vApplicationStackOverflowHook, %function
vApplicationStackOverflowHook:
	@ Volatile: function does not return.
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	mov	r4, r1
	push	{r3, lr}
	ldr	r0, .L37
	bl	furi_log_puts
	mov	r0, r4
	bl	furi_log_puts
	ldr	r0, .L37+4
	bl	furi_log_puts
	ldr	ip, .L37+8
	.syntax unified
	sukima278:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L38:
	.align	2
.L37:
	.word	.LC2
	.word	.LC3
	.word	.LC4
	.size	vApplicationStackOverflowHook, .-vApplicationStackOverflowHook
	.section	.bss.furi_hal_os_skew,"aw",%nobits
	.align	2
	.type	furi_hal_os_skew, %object
	.size	furi_hal_os_skew, 4
furi_hal_os_skew:
	.space	4
