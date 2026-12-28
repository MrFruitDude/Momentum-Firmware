@ Main firmware build of applications/services/gui/modules/empty_screen.c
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
	.file	"empty_screen.c"
	.text
	.section	.text.empty_screen_view_input_callback,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	empty_screen_view_input_callback, %function
empty_screen_view_input_callback:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	movs	r0, #0
	bx	lr
	.size	empty_screen_view_input_callback, .-empty_screen_view_input_callback
	.section	.text.empty_screen_view_draw_callback,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	empty_screen_view_draw_callback, %function
empty_screen_view_draw_callback:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	b	canvas_clear
	.size	empty_screen_view_draw_callback, .-empty_screen_view_draw_callback
	.section	.text.empty_screen_alloc,"ax",%progbits
	.align	1
	.global	empty_screen_alloc
	.syntax unified
	.thumb
	.thumb_func
	.type	empty_screen_alloc, %function
empty_screen_alloc:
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
	ldr	r1, .L4
	bl	view_set_draw_callback
	ldr	r0, [r4]
	ldr	r1, .L4+4
	bl	view_set_input_callback
	mov	r0, r4
	pop	{r4, pc}
.L5:
	.align	2
.L4:
	.word	empty_screen_view_draw_callback
	.word	empty_screen_view_input_callback
	.size	empty_screen_alloc, .-empty_screen_alloc
	.section	.text.empty_screen_free,"ax",%progbits
	.align	1
	.global	empty_screen_free
	.syntax unified
	.thumb
	.thumb_func
	.type	empty_screen_free, %function
empty_screen_free:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	mov	r4, r0
	cbnz	r0, .L7
	mov	ip, #2
	.syntax unified
	sukima63:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L7:
	ldr	r0, [r0]
	bl	view_free
	mov	r0, r4
	pop	{r4, lr}
	b	free
	.size	empty_screen_free, .-empty_screen_free
	.section	.text.empty_screen_get_view,"ax",%progbits
	.align	1
	.global	empty_screen_get_view
	.syntax unified
	.thumb
	.thumb_func
	.type	empty_screen_get_view, %function
empty_screen_get_view:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, lr}
	cbnz	r0, .L9
	mov	ip, #2
	.syntax unified
	sukima85:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L9:
	ldr	r0, [r0]
	pop	{r3, pc}
	.size	empty_screen_get_view, .-empty_screen_get_view
