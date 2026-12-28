@ Main firmware build of applications/services/desktop/views/desktop_view_pin_timeout.c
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
	.file	"desktop_view_pin_timeout.c"
	.text
	.section	.text.desktop_view_pin_timeout_input,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	desktop_view_pin_timeout_input, %function
desktop_view_pin_timeout_input:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	movs	r0, #1
	bx	lr
	.size	desktop_view_pin_timeout_input, .-desktop_view_pin_timeout_input
	.section	.rodata.desktop_view_pin_timeout_draw.str1.1,"aMS",%progbits,1
.LC0:
	.ascii	"Wrong PIN!\000"
.LC1:
	.ascii	"Timeout: %lus\000"
	.section	.text.desktop_view_pin_timeout_draw,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	desktop_view_pin_timeout_draw, %function
desktop_view_pin_timeout_draw:
	@ args = 0, pretend = 0, frame = 32
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, lr}
	mov	r4, r0
	sub	sp, sp, #40
	mov	r5, r1
	movs	r1, #0
	bl	canvas_set_font
	ldr	r3, .L3
	movs	r2, #31
	mov	r0, r4
	movs	r1, #36
	bl	canvas_draw_str
	mov	r0, r4
	movs	r1, #1
	bl	canvas_set_font
	add	r6, sp, #8
	movs	r1, #0
	movs	r2, #26
	add	r0, sp, #12
	str	r1, [sp, #8]
	bl	memset
	ldr	r3, [r5]
	ldr	r2, .L3+4
	movs	r1, #30
	mov	r0, r6
	bl	snprintf
	movs	r3, #4
	str	r6, [sp, #4]
	str	r3, [sp]
	movs	r2, #38
	movs	r1, #64
	mov	r0, r4
	bl	canvas_draw_str_aligned
	add	sp, sp, #40
	@ sp needed
	pop	{r4, r5, r6, pc}
.L4:
	.align	2
.L3:
	.word	.LC0
	.word	.LC1
	.size	desktop_view_pin_timeout_draw, .-desktop_view_pin_timeout_draw
	.section	.text.desktop_view_pin_timeout_timer_callback,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	desktop_view_pin_timeout_timer_callback, %function
desktop_view_pin_timeout_timer_callback:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	mov	r4, r0
	ldr	r0, [r0]
	bl	view_get_model
	ldr	r3, [r0]
	cbz	r3, .L6
	subs	r3, r3, #1
	str	r3, [r0]
	movs	r1, #1
	ldr	r0, [r4]
	pop	{r4, lr}
	b	view_commit_model
.L6:
	ldr	r0, [r4]
	movs	r1, #1
	bl	view_commit_model
	ldr	r0, [r4, #4]
	bl	furi_timer_stop
	ldrd	r3, r0, [r4, #8]
	pop	{r4, lr}
	bx	r3	@ indirect register sibling call
	.size	desktop_view_pin_timeout_timer_callback, .-desktop_view_pin_timeout_timer_callback
	.section	.text.desktop_view_pin_timeout_set_callback,"ax",%progbits
	.align	1
	.global	desktop_view_pin_timeout_set_callback
	.syntax unified
	.thumb
	.thumb_func
	.type	desktop_view_pin_timeout_set_callback, %function
desktop_view_pin_timeout_set_callback:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	strd	r1, r2, [r0, #8]
	bx	lr
	.size	desktop_view_pin_timeout_set_callback, .-desktop_view_pin_timeout_set_callback
	.section	.text.desktop_view_pin_timeout_free,"ax",%progbits
	.align	1
	.global	desktop_view_pin_timeout_free
	.syntax unified
	.thumb
	.thumb_func
	.type	desktop_view_pin_timeout_free, %function
desktop_view_pin_timeout_free:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	mov	r4, r0
	ldr	r0, [r0]
	bl	view_free
	ldr	r0, [r4, #4]
	bl	furi_timer_free
	mov	r0, r4
	pop	{r4, lr}
	b	free
	.size	desktop_view_pin_timeout_free, .-desktop_view_pin_timeout_free
	.section	.text.desktop_view_pin_timeout_alloc,"ax",%progbits
	.align	1
	.global	desktop_view_pin_timeout_alloc
	.syntax unified
	.thumb
	.thumb_func
	.type	desktop_view_pin_timeout_alloc, %function
desktop_view_pin_timeout_alloc:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	movs	r0, #16
	bl	malloc
	movs	r1, #1
	mov	r4, r0
	mov	r2, r0
	ldr	r0, .L10
	bl	furi_timer_alloc
	str	r0, [r4, #4]
	bl	view_alloc
	movs	r2, #4
	str	r0, [r4]
	movs	r1, #1
	bl	view_allocate_model
	ldr	r0, [r4]
	mov	r1, r4
	bl	view_set_context
	ldr	r0, [r4]
	ldr	r1, .L10+4
	bl	view_set_draw_callback
	ldr	r0, [r4]
	ldr	r1, .L10+8
	bl	view_set_input_callback
	mov	r0, r4
	pop	{r4, pc}
.L11:
	.align	2
.L10:
	.word	desktop_view_pin_timeout_timer_callback
	.word	desktop_view_pin_timeout_draw
	.word	desktop_view_pin_timeout_input
	.size	desktop_view_pin_timeout_alloc, .-desktop_view_pin_timeout_alloc
	.section	.text.desktop_view_pin_timeout_start,"ax",%progbits
	.align	1
	.global	desktop_view_pin_timeout_start
	.syntax unified
	.thumb
	.thumb_func
	.type	desktop_view_pin_timeout_start, %function
desktop_view_pin_timeout_start:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, lr}
	mov	r4, r0
	ldr	r0, [r0]
	mov	r5, r1
	bl	view_get_model
	movs	r1, #1
	str	r5, [r0]
	ldr	r0, [r4]
	bl	view_commit_model
	ldr	r0, [r4, #4]
	mov	r1, #1000
	pop	{r3, r4, r5, lr}
	b	furi_timer_start
	.size	desktop_view_pin_timeout_start, .-desktop_view_pin_timeout_start
	.section	.text.desktop_view_pin_timeout_get_view,"ax",%progbits
	.align	1
	.global	desktop_view_pin_timeout_get_view
	.syntax unified
	.thumb
	.thumb_func
	.type	desktop_view_pin_timeout_get_view, %function
desktop_view_pin_timeout_get_view:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	ldr	r0, [r0]
	bx	lr
	.size	desktop_view_pin_timeout_get_view, .-desktop_view_pin_timeout_get_view
