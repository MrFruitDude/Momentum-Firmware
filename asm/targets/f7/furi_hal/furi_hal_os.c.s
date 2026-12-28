@ Main firmware build of targets/f7/furi_hal/furi_hal_os.c
@ hand-written: -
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
	.section	.text.furi_hal_os_tick,"ax",%progbits
	.align	1
	.global	furi_hal_os_tick
	.syntax unified
	.thumb
	.thumb_func
	.type	furi_hal_os_tick, %function
furi_hal_os_tick:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, lr}
	bl	xTaskGetSchedulerState
	cmp	r0, #1
	beq	.L6
	pop	{r3, lr}
	b	xPortSysTickHandler
.L6:
	pop	{r3, pc}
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
	push	{r4, r5, r6, lr}
	mov	r5, r0
	bl	furi_hal_power_sleep_available
	cbnz	r0, .L9
	.syntax unified
	wfi
	.thumb
	.syntax unified
.L8:
	pop	{r4, r5, r6, pc}
.L9:
	.syntax unified
	cpsid i
	.thumb
	.syntax unified
	bl	eTaskConfirmSleepModeStatus
	cmp	r0, #0
	beq	.L12
	ldr	r3, .L29
	ldr	r2, [r3, #256]
	cmp	r2, #0
	bne	.L12
	ldr	r3, [r3, #260]
	cmp	r3, #0
	bne	.L12
	ldr	r3, .L29+4
	ldr	r2, [r3, #12]
	bics	r2, r2, #201326592
	bne	.L12
	ldr	r2, [r3, #44]
	ldr	r3, .L29+8
	tst	r2, r3
	bne	.L12
	movw	r3, #1998
	subs	r6, r5, #1
	cmp	r6, r3
	ldr	r4, .L29+12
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
.L14:
	ldr	r2, [r4, #16]
	lsls	r0, r2, #31
	bpl	.L14
	ldr	r2, [r4, #8]
	ldr	r0, .L29+16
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
	ldr	r1, .L29+12
	uxth	r2, r2
	uxth	r3, r3
.L15:
	cmp	r2, r3
	bne	.L16
	ldr	r1, .L29+20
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
	ldr	r3, .L29+12
	ldr	r2, [r3]
	ldr	r3, [r3]
	lsls	r1, r3, #30
	bpl	.L17
	lsls	r3, r2, #31
	it	mi
	addmi	r4, r4, r6
.L17:
	movs	r0, #31
	bl	furi_hal_bus_reset
	ldr	r3, .L29
	mov	r2, #32768
	str	r2, [r3, #388]
	bl	furi_hal_clock_resume_tick
	cbz	r4, .L12
	cmp	r5, r4
	mov	r0, r5
	it	cs
	movcs	r0, r4
	bl	vTaskStepTick
.L12:
	.syntax unified
	cpsie i
	.thumb
	.syntax unified
	b	.L8
.L16:
	ldr	r0, [r1, #28]
	mov	r2, r3
	uxth	r3, r0
	b	.L15
.L30:
	.align	2
.L29:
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
	ldr	r0, .L32
	bl	furi_log_puts
	mov	r0, r4
	bl	furi_log_puts
	ldr	r0, .L32+4
	bl	furi_log_puts
	ldr	ip, .L32+8
	.syntax unified
	sukima256:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L33:
	.align	2
.L32:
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
