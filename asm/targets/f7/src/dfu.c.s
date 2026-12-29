@ Main firmware build of targets/f7/src/dfu.c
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
	.file	"dfu.c"
	.text
	.section	.rodata.flipper_boot_dfu_show_splash.str1.1,"aMS",%progbits,1
.LC0:
	.ascii	"Update & Recovery Mode\000"
.LC1:
	.ascii	"DFU Started\000"
	.section	.text.flipper_boot_dfu_show_splash,"ax",%progbits
	.align	1
	.global	flipper_boot_dfu_show_splash
	.syntax unified
	.thumb
	.thumb_func
	.type	flipper_boot_dfu_show_splash, %function
flipper_boot_dfu_show_splash:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	bl	canvas_init
	movs	r1, #1
	mov	r4, r0
	bl	canvas_set_color
	mov	r0, r4
	movs	r1, #0
	bl	canvas_set_font
	mov	r0, r4
	ldr	r3, .L2
	movs	r2, #14
	movs	r1, #0
	bl	canvas_draw_icon
	mov	r0, r4
	ldr	r3, .L2+4
	movs	r2, #8
	movs	r1, #2
	bl	canvas_draw_str
	mov	r0, r4
	ldr	r3, .L2+8
	movs	r2, #21
	movs	r1, #2
	bl	canvas_draw_str
	mov	r0, r4
	bl	canvas_commit
	mov	r0, r4
	pop	{r4, lr}
	b	canvas_free
.L3:
	.align	2
.L2:
	.word	I_DFU_128x50
	.word	.LC0
	.word	.LC1
	.size	flipper_boot_dfu_show_splash, .-flipper_boot_dfu_show_splash
	.section	.text.flipper_boot_dfu_exec,"ax",%progbits
	.align	1
	.global	flipper_boot_dfu_exec
	.syntax unified
	.thumb
	.thumb_func
	.type	flipper_boot_dfu_exec, %function
flipper_boot_dfu_exec:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, lr}
	bl	flipper_boot_dfu_show_splash
	ldr	r3, .L5
	mov	r2, #32768
	str	r2, [r3, #16]
	bl	furi_hal_deinit_early
	ldr	r2, .L5+4
	ldr	r3, [r2]
	bic	r3, r3, #7
	orr	r3, r3, #1
	str	r3, [r2]
	movs	r0, #0
	pop	{r3, lr}
	b	furi_hal_switch
.L6:
	.align	2
.L5:
	.word	1476411392
	.word	1073807360
	.size	flipper_boot_dfu_exec, .-flipper_boot_dfu_exec
