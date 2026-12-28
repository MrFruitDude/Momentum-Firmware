@ Main firmware build of applications/services/power/power_service/views/power_unplug_usb.c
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
	.file	"power_unplug_usb.c"
	.text
	.section	.rodata.power_unplug_usb_draw_callback.str1.1,"aMS",%progbits,1
.LC0:
	.ascii	"It's now safe to unplug\012the USB cable\000"
	.section	.text.power_unplug_usb_draw_callback,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	power_unplug_usb_draw_callback, %function
power_unplug_usb_draw_callback:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r4, lr}
	movs	r1, #1
	mov	r4, r0
	bl	canvas_set_color
	movs	r2, #0
	mov	r1, r2
	mov	r0, r4
	ldr	r3, .L2
	bl	canvas_draw_icon
	movs	r3, #40
	str	r3, [sp]
	mov	r0, r4
	movs	r3, #128
	movs	r2, #14
	movs	r1, #0
	bl	canvas_draw_box
	ldr	r3, .L2+4
	movs	r2, #54
	mov	r0, r4
	movs	r1, #0
	bl	canvas_draw_icon
	mov	r0, r4
	movs	r1, #0
	bl	canvas_set_color
	mov	r0, r4
	movs	r1, #0
	bl	canvas_set_font
	ldr	r3, .L2+8
	str	r3, [sp, #4]
	movs	r3, #4
	str	r3, [sp]
	movs	r2, #32
	movs	r1, #64
	mov	r0, r4
	bl	elements_multiline_text_aligned
	add	sp, sp, #8
	@ sp needed
	pop	{r4, pc}
.L3:
	.align	2
.L2:
	.word	I_Unplug_bg_top_128x14
	.word	I_Unplug_bg_bottom_128x10
	.word	.LC0
	.size	power_unplug_usb_draw_callback, .-power_unplug_usb_draw_callback
	.section	.text.power_unplug_usb_alloc,"ax",%progbits
	.align	1
	.global	power_unplug_usb_alloc
	.syntax unified
	.thumb
	.thumb_func
	.type	power_unplug_usb_alloc, %function
power_unplug_usb_alloc:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	movs	r0, #4
	bl	malloc
	mov	r4, r0
	bl	view_alloc
	mov	r1, r4
	str	r0, [r4]
	bl	view_set_context
	ldr	r0, [r4]
	ldr	r1, .L5
	bl	view_set_draw_callback
	ldr	r0, [r4]
	movs	r1, #0
	bl	view_set_input_callback
	mov	r0, r4
	pop	{r4, pc}
.L6:
	.align	2
.L5:
	.word	power_unplug_usb_draw_callback
	.size	power_unplug_usb_alloc, .-power_unplug_usb_alloc
	.section	.text.power_unplug_usb_free,"ax",%progbits
	.align	1
	.global	power_unplug_usb_free
	.syntax unified
	.thumb
	.thumb_func
	.type	power_unplug_usb_free, %function
power_unplug_usb_free:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	mov	r4, r0
	ldr	r0, [r0]
	bl	view_free
	mov	r0, r4
	pop	{r4, lr}
	b	free
	.size	power_unplug_usb_free, .-power_unplug_usb_free
	.section	.text.power_unplug_usb_get_view,"ax",%progbits
	.align	1
	.global	power_unplug_usb_get_view
	.syntax unified
	.thumb
	.thumb_func
	.type	power_unplug_usb_get_view, %function
power_unplug_usb_get_view:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	ldr	r0, [r0]
	bx	lr
	.size	power_unplug_usb_get_view, .-power_unplug_usb_get_view
