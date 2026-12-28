@ Main firmware build of applications/services/gui/modules/loading.c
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
	.file	"loading.c"
	.text
	.section	.text.loading_input_callback,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	loading_input_callback, %function
loading_input_callback:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	movs	r0, #1
	bx	lr
	.size	loading_input_callback, .-loading_input_callback
	.section	.text.loading_exit_callback,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	loading_exit_callback, %function
loading_exit_callback:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	mov	r4, r0
	ldr	r0, [r0]
	bl	view_get_model
	ldr	r0, [r0]
	bl	icon_animation_stop
	ldr	r0, [r4]
	movs	r1, #0
	pop	{r4, lr}
	b	view_commit_model
	.size	loading_exit_callback, .-loading_exit_callback
	.section	.text.loading_enter_callback,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	loading_enter_callback, %function
loading_enter_callback:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, lr}
	mov	r4, r0
	ldr	r0, [r0]
	bl	view_get_model
	mov	r5, r0
	ldr	r1, [r0]
	ldr	r0, [r4]
	bl	view_tie_icon_animation
	ldr	r0, [r5]
	bl	icon_animation_start
	ldr	r0, [r4]
	movs	r1, #0
	pop	{r3, r4, r5, lr}
	b	view_commit_model
	.size	loading_enter_callback, .-loading_enter_callback
	.section	.text.loading_draw_callback,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	loading_draw_callback, %function
loading_draw_callback:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r2, r4, r5, r6, r7, lr}
	mov	r4, r0
	mov	r7, r1
	movs	r1, #0
	bl	canvas_set_color
	mov	r0, r4
	bl	canvas_width
	mov	r5, r0
	mov	r0, r4
	bl	canvas_height
	movs	r2, #0
	mov	r3, r5
	mov	r1, r2
	str	r0, [sp]
	mov	r0, r4
	bl	canvas_draw_box
	movs	r1, #1
	mov	r0, r4
	bl	canvas_set_color
	mov	r0, r4
	bl	canvas_width
	mov	r5, r0
	mov	r0, r4
	bl	canvas_height
	lsrs	r5, r5, #1
	lsrs	r6, r0, #1
	subs	r5, r5, #12
	subs	r6, r6, #12
	uxtb	r5, r5
	uxtb	r6, r6
	mov	r2, r6
	mov	r1, r5
	mov	r0, r4
	ldr	r3, .L5
	bl	canvas_draw_icon
	ldr	r3, [r7]
	mov	r2, r6
	mov	r1, r5
	mov	r0, r4
	add	sp, sp, #12
	@ sp needed
	pop	{r4, r5, r6, r7, lr}
	b	canvas_draw_icon_animation
.L6:
	.align	2
.L5:
	.word	A_Loading_24
	.size	loading_draw_callback, .-loading_draw_callback
	.section	.text.loading_alloc,"ax",%progbits
	.align	1
	.global	loading_alloc
	.syntax unified
	.thumb
	.thumb_func
	.type	loading_alloc, %function
loading_alloc:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, lr}
	movs	r0, #4
	bl	malloc
	mov	r4, r0
	bl	view_alloc
	movs	r2, #4
	movs	r1, #2
	str	r0, [r4]
	bl	view_allocate_model
	ldr	r0, [r4]
	bl	view_get_model
	mov	r5, r0
	ldr	r0, .L8
	bl	icon_animation_alloc
	mov	r1, r0
	str	r0, [r5]
	ldr	r0, [r4]
	bl	view_tie_icon_animation
	ldr	r0, [r4]
	movs	r1, #0
	bl	view_commit_model
	ldr	r0, [r4]
	mov	r1, r4
	bl	view_set_context
	ldr	r0, [r4]
	ldr	r1, .L8+4
	bl	view_set_draw_callback
	ldr	r0, [r4]
	ldr	r1, .L8+8
	bl	view_set_input_callback
	ldr	r0, [r4]
	ldr	r1, .L8+12
	bl	view_set_enter_callback
	ldr	r0, [r4]
	ldr	r1, .L8+16
	bl	view_set_exit_callback
	mov	r0, r4
	pop	{r3, r4, r5, pc}
.L9:
	.align	2
.L8:
	.word	A_Loading_24
	.word	loading_draw_callback
	.word	loading_input_callback
	.word	loading_enter_callback
	.word	loading_exit_callback
	.size	loading_alloc, .-loading_alloc
	.section	.text.loading_free,"ax",%progbits
	.align	1
	.global	loading_free
	.syntax unified
	.thumb
	.thumb_func
	.type	loading_free, %function
loading_free:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	mov	r4, r0
	cbnz	r0, .L11
	mov	ip, #2
	.syntax unified
	sukima183:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L11:
	ldr	r0, [r0]
	bl	view_get_model
	ldr	r0, [r0]
	bl	icon_animation_free
	ldr	r0, [r4]
	movs	r1, #0
	bl	view_commit_model
	ldr	r0, [r4]
	bl	view_free
	mov	r0, r4
	pop	{r4, lr}
	b	free
	.size	loading_free, .-loading_free
	.section	.text.loading_get_view,"ax",%progbits
	.align	1
	.global	loading_get_view
	.syntax unified
	.thumb
	.thumb_func
	.type	loading_get_view, %function
loading_get_view:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, lr}
	cbnz	r0, .L13
	mov	ip, #2
	.syntax unified
	sukima213:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L13:
	ldr	r0, [r0]
	pop	{r3, pc}
	.size	loading_get_view, .-loading_get_view
