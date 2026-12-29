@ Main firmware build of targets/f7/src/main.c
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
	.file	"main.c"
	.text
	.section	.text.init_task,"ax",%progbits
	.align	1
	.global	init_task
	.syntax unified
	.thumb
	.thumb_func
	.type	init_task, %function
init_task:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, lr}
	bl	furi_hal_init
	bl	flipper_init
	bl	furi_background
	movs	r0, #0
	pop	{r3, pc}
	.size	init_task, .-init_task
	.section	.rodata.main.str1.1,"aMS",%progbits,1
.LC0:
	.ascii	"InitSrv\000"
.LC1:
	.ascii	"RGB\000"
.LC2:
	.ascii	"rgb WB\000"
.LC3:
	.ascii	"rgb BR\000"
.LC4:
	.ascii	"rgb WR\000"
.LC5:
	.ascii	"rgb G\000"
.LC6:
	.ascii	"Kernel is Dead\000"
	.section	.text.startup.main,"ax",%progbits
	.align	1
	.global	main
	.syntax unified
	.thumb
	.thumb_func
	.type	main, %function
main:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, lr}
	bl	furi_init
	bl	furi_hal_init_early
	movs	r0, #0
	bl	furi_hal_set_is_normal_boot
	ldr	r2, .L22
	ldr	r0, .L22+4
	movs	r3, #0
	mov	r1, #1024
	bl	furi_thread_alloc_ex
	movs	r1, #4
	mov	r5, r0
	bl	furi_thread_set_priority
	ldr	r0, .L22+8
	bl	furi_hal_light_sequence
	movs	r0, #100
	bl	furi_delay_ms
	bl	furi_hal_rtc_get_boot_mode
	cmp	r0, #1
	mov	r4, r0
	beq	.L3
	ldr	r3, .L22+12
	ldr	r2, [r3]
	ldrh	r3, [r3, #4]
	ldr	r2, [r2, #16]
	tst	r3, r2
	beq	.L3
	cmp	r0, #3
	bne	.L20
	ldr	r0, .L22+16
	bl	furi_hal_light_sequence
	bl	flipper_boot_update_exec
	movs	r0, #0
	bl	furi_hal_rtc_set_boot_mode
	b	.L21
.L3:
	ldr	r0, .L22+20
	bl	furi_hal_light_sequence
	movs	r0, #0
	bl	furi_hal_rtc_set_boot_mode
	bl	flipper_boot_dfu_exec
.L21:
	bl	furi_hal_power_reset
.L20:
	ldr	r3, .L22+24
	ldr	r2, [r3]
	ldrh	r3, [r3, #4]
	ldr	r2, [r2, #16]
	tst	r3, r2
	bne	.L6
	ldr	r0, .L22+28
	bl	furi_hal_light_sequence
	bl	flipper_boot_recovery_exec
	b	.L21
.L6:
	ldr	r0, .L22+32
	bl	furi_hal_light_sequence
	cmp	r4, #4
	beq	.L7
	cmp	r4, #2
	beq	.L7
	movs	r0, #1
	bl	furi_hal_set_is_normal_boot
.L7:
	mov	r0, r5
	bl	furi_thread_start
	bl	furi_run
	ldr	ip, .L22+36
	.syntax unified
	sukima104:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L23:
	.align	2
.L22:
	.word	init_task
	.word	.LC0
	.word	.LC1
	.word	gpio_button_left
	.word	.LC3
	.word	.LC2
	.word	gpio_button_up
	.word	.LC4
	.word	.LC5
	.word	.LC6
	.size	main, .-main
	.section	.rodata.Error_Handler.str1.1,"aMS",%progbits,1
.LC7:
	.ascii	"ErrorHandler\000"
	.section	.text.Error_Handler,"ax",%progbits
	.align	1
	.global	Error_Handler
	.syntax unified
	.thumb
	.thumb_func
	.type	Error_Handler, %function
Error_Handler:
	@ Volatile: function does not return.
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, lr}
	ldr	ip, .L25
	.syntax unified
	sukima129:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L26:
	.align	2
.L25:
	.word	.LC7
	.size	Error_Handler, .-Error_Handler
	.section	.rodata.abort.str1.1,"aMS",%progbits,1
.LC8:
	.ascii	"AbortHandler\000"
	.section	.text.unlikely.abort,"ax",%progbits
	.align	1
	.global	abort
	.syntax unified
	.thumb
	.thumb_func
	.type	abort, %function
abort:
	@ Volatile: function does not return.
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, lr}
	ldr	ip, .L28
	.syntax unified
	sukima145:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L29:
	.align	2
.L28:
	.word	.LC8
	.size	abort, .-abort
