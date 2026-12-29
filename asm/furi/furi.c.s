@ Main firmware build of furi/furi.c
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
	.file	"furi.c"
	.text
	.section	.text.furi_init,"ax",%progbits
	.align	1
	.global	furi_init
	.syntax unified
	.thumb
	.thumb_func
	.type	furi_init, %function
furi_init:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, lr}
	bl	furi_kernel_is_irq_or_masked
	cbz	r0, .L2
.L4:
	mov	ip, #2
	.syntax unified
	sukima13:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L2:
	bl	xTaskGetSchedulerState
	cmp	r0, #1
	bne	.L4
	bl	furi_thread_init
	bl	furi_log_init
	pop	{r3, lr}
	b	furi_record_init
	.size	furi_init, .-furi_init
	.section	.text.furi_run,"ax",%progbits
	.align	1
	.global	furi_run
	.syntax unified
	.thumb
	.thumb_func
	.type	furi_run, %function
furi_run:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, lr}
	bl	furi_kernel_is_irq_or_masked
	cbz	r0, .L6
.L8:
	mov	ip, #2
	.syntax unified
	sukima42:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L6:
	bl	xTaskGetSchedulerState
	cmp	r0, #1
	bne	.L8
	pop	{r3, lr}
	b	vTaskStartScheduler
	.size	furi_run, .-furi_run
	.section	.text.furi_background,"ax",%progbits
	.align	1
	.global	furi_background
	.syntax unified
	.thumb
	.thumb_func
	.type	furi_background, %function
furi_background:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	b	furi_thread_scrub
	.size	furi_background, .-furi_background
