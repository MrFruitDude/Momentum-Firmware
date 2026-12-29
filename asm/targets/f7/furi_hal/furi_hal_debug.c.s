@ Main firmware build of targets/f7/furi_hal/furi_hal_debug.c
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
	.file	"furi_hal_debug.c"
	.text
	.section	.text.furi_hal_debug_enable,"ax",%progbits
	.align	1
	.global	furi_hal_debug_enable
	.syntax unified
	.thumb
	.thumb_func
	.type	furi_hal_debug_enable, %function
furi_hal_debug_enable:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	ldr	r3, .L2
	ldr	r2, [r3, #4]
	orr	r2, r2, #1
	push	{r0, r1, r4, lr}
	str	r2, [r3, #4]
	ldr	r2, [r3, #4]
	ldr	r0, .L2+4
	orr	r2, r2, #2
	str	r2, [r3, #4]
	ldr	r2, [r3, #4]
	orr	r2, r2, #4
	str	r2, [r3, #4]
	ldr	r2, .L2+8
	ldr	r3, [r2, #144]
	orr	r3, r3, #65536
	str	r3, [r2, #144]
	movs	r4, #0
	movs	r3, #3
	mov	r1, r3
	str	r4, [sp]
	movs	r2, #1
	bl	furi_hal_gpio_init_ex
	ldr	r0, .L2+12
	str	r4, [sp]
	mov	r3, r4
	movs	r2, #2
	movs	r1, #3
	bl	furi_hal_gpio_init_ex
	add	sp, sp, #8
	@ sp needed
	pop	{r4, pc}
.L3:
	.align	2
.L2:
	.word	-536600576
	.word	gpio_swdio
	.word	1476397056
	.word	gpio_swclk
	.size	furi_hal_debug_enable, .-furi_hal_debug_enable
	.section	.text.furi_hal_debug_disable,"ax",%progbits
	.align	1
	.global	furi_hal_debug_disable
	.syntax unified
	.thumb
	.thumb_func
	.type	furi_hal_debug_disable, %function
furi_hal_debug_disable:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, lr}
	ldr	r3, .L5
	ldr	r0, .L5+4
	ldr	r2, [r3, #4]
	bic	r2, r2, #1
	str	r2, [r3, #4]
	ldr	r2, [r3, #4]
	bic	r2, r2, #2
	str	r2, [r3, #4]
	ldr	r2, [r3, #4]
	bic	r2, r2, #4
	str	r2, [r3, #4]
	ldr	r2, .L5+8
	ldr	r3, [r2, #144]
	bic	r3, r3, #65536
	str	r3, [r2, #144]
	movs	r1, #5
	bl	furi_hal_gpio_init_simple
	pop	{r3, lr}
	ldr	r0, .L5+12
	movs	r1, #5
	b	furi_hal_gpio_init_simple
.L6:
	.align	2
.L5:
	.word	-536600576
	.word	gpio_swdio
	.word	1476397056
	.word	gpio_swclk
	.size	furi_hal_debug_disable, .-furi_hal_debug_disable
	.section	.text.furi_hal_debug_is_gdb_session_active,"ax",%progbits
	.align	1
	.global	furi_hal_debug_is_gdb_session_active
	.syntax unified
	.thumb
	.thumb_func
	.type	furi_hal_debug_is_gdb_session_active, %function
furi_hal_debug_is_gdb_session_active:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	ldr	r3, .L8
	ldrb	r0, [r3]	@ zero_extendqisi2
	bx	lr
.L9:
	.align	2
.L8:
	.word	furi_hal_debug_gdb_session_active
	.size	furi_hal_debug_is_gdb_session_active, .-furi_hal_debug_is_gdb_session_active
	.global	furi_hal_debug_gdb_session_active
	.section	.bss.furi_hal_debug_gdb_session_active,"aw",%nobits
	.type	furi_hal_debug_gdb_session_active, %object
	.size	furi_hal_debug_gdb_session_active, 1
furi_hal_debug_gdb_session_active:
	.space	1
