@ Main firmware build of applications/services/gui/view_stack.c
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
	.file	"view_stack.c"
	.text
	.section	.text.view_stack_update_callback,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	view_stack_update_callback, %function
view_stack_update_callback:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	ldr	r3, [r1, #32]
	mov	r0, r1
	cbz	r3, .L1
	ldr	r1, [r1, #36]
	bx	r3	@ indirect register sibling call
.L1:
	bx	lr
	.size	view_stack_update_callback, .-view_stack_update_callback
	.section	.text.view_stack_exit,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	view_stack_exit, %function
view_stack_exit:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, lr}
	mov	r5, r0
	bl	view_get_model
	subs	r6, r0, #4
	add	r4, r0, #8
.L5:
	ldr	r3, [r6, #4]!
	cbz	r3, .L4
	ldr	r2, [r3, #24]
	cbz	r2, .L4
	ldr	r0, [r3, #44]
	blx	r2
.L4:
	cmp	r6, r4
	bne	.L5
	mov	r0, r5
	movs	r1, #0
	pop	{r4, r5, r6, lr}
	b	view_commit_model
	.size	view_stack_exit, .-view_stack_exit
	.section	.text.view_stack_enter,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	view_stack_enter, %function
view_stack_enter:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, lr}
	mov	r5, r0
	bl	view_get_model
	subs	r6, r0, #4
	add	r4, r0, #8
.L17:
	ldr	r0, [r6, #4]!
	cbz	r0, .L15
	mov	r1, r5
	bl	view_set_update_callback_context
	ldr	r2, [r6]
	ldr	r3, [r2, #20]
	cbz	r3, .L15
	ldr	r0, [r2, #44]
	blx	r3
.L15:
	cmp	r6, r4
	bne	.L17
	mov	r0, r5
	movs	r1, #0
	pop	{r4, r5, r6, lr}
	b	view_commit_model
	.size	view_stack_enter, .-view_stack_enter
	.section	.text.view_stack_ascii,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	view_stack_ascii, %function
view_stack_ascii:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, r8, lr}
	mov	r7, r0
	mov	r0, r1
	mov	r5, r1
	bl	view_get_model
	mov	r6, r0
	add	r8, r0, #12
.L24:
	ldr	r0, [r8, #-4]!
	cbnz	r0, .L23
.L26:
	cmp	r8, r6
	bne	.L24
	movs	r4, #0
.L25:
	mov	r0, r5
	movs	r1, #0
	bl	view_commit_model
	mov	r0, r4
	pop	{r4, r5, r6, r7, r8, pc}
.L23:
	mov	r1, r7
	bl	view_ascii
	mov	r4, r0
	cmp	r0, #0
	beq	.L26
	b	.L25
	.size	view_stack_ascii, .-view_stack_ascii
	.section	.text.view_stack_input,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	view_stack_input, %function
view_stack_input:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, r8, lr}
	mov	r7, r0
	mov	r0, r1
	mov	r5, r1
	bl	view_get_model
	mov	r6, r0
	add	r8, r0, #12
.L33:
	ldr	r0, [r8, #-4]!
	cbnz	r0, .L32
.L35:
	cmp	r8, r6
	bne	.L33
	movs	r4, #0
.L34:
	mov	r0, r5
	movs	r1, #0
	bl	view_commit_model
	mov	r0, r4
	pop	{r4, r5, r6, r7, r8, pc}
.L32:
	mov	r1, r7
	bl	view_input
	mov	r4, r0
	cmp	r0, #0
	beq	.L35
	b	.L34
	.size	view_stack_input, .-view_stack_input
	.section	.text.view_stack_draw,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	view_stack_draw, %function
view_stack_draw:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, lr}
	mov	r6, r0
	subs	r5, r1, #4
	add	r4, r1, #8
.L42:
	ldr	r0, [r5, #4]!
	cbz	r0, .L41
	mov	r1, r6
	bl	view_draw
.L41:
	cmp	r5, r4
	bne	.L42
	pop	{r4, r5, r6, pc}
	.size	view_stack_draw, .-view_stack_draw
	.section	.text.view_stack_alloc,"ax",%progbits
	.align	1
	.global	view_stack_alloc
	.syntax unified
	.thumb
	.thumb_func
	.type	view_stack_alloc, %function
view_stack_alloc:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	movs	r0, #52
	bl	malloc
	mov	r4, r0
	bl	view_init
	movs	r2, #12
	mov	r0, r4
	movs	r1, #2
	bl	view_allocate_model
	mov	r0, r4
	ldr	r1, .L48
	bl	view_set_draw_callback
	mov	r0, r4
	ldr	r1, .L48+4
	bl	view_set_input_callback
	mov	r0, r4
	ldr	r1, .L48+8
	bl	view_set_ascii_callback
	mov	r1, r4
	mov	r0, r4
	bl	view_set_context
	mov	r0, r4
	ldr	r1, .L48+12
	bl	view_set_enter_callback
	mov	r0, r4
	ldr	r1, .L48+16
	bl	view_set_exit_callback
	mov	r0, r4
	pop	{r4, pc}
.L49:
	.align	2
.L48:
	.word	view_stack_draw
	.word	view_stack_input
	.word	view_stack_ascii
	.word	view_stack_enter
	.word	view_stack_exit
	.size	view_stack_alloc, .-view_stack_alloc
	.section	.text.view_stack_free,"ax",%progbits
	.align	1
	.global	view_stack_free
	.syntax unified
	.thumb
	.thumb_func
	.type	view_stack_free, %function
view_stack_free:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, lr}
	mov	r5, r0
	bl	view_get_model
	subs	r6, r0, #4
	add	r4, r0, #8
.L52:
	ldr	r0, [r6, #4]!
	cbz	r0, .L51
	movs	r1, #0
	bl	view_set_update_callback
	ldr	r0, [r6]
	movs	r1, #0
	bl	view_set_update_callback_context
.L51:
	cmp	r6, r4
	bne	.L52
	mov	r0, r5
	movs	r1, #0
	bl	view_commit_model
	mov	r0, r5
	bl	view_free_model
	mov	r0, r5
	pop	{r4, r5, r6, lr}
	b	free
	.size	view_stack_free, .-view_stack_free
	.section	.text.view_stack_add_view,"ax",%progbits
	.align	1
	.global	view_stack_add_view
	.syntax unified
	.thumb
	.thumb_func
	.type	view_stack_add_view, %function
view_stack_add_view:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, r6, r7, lr}
	mov	r7, r0
	mov	r6, r1
	bl	view_get_model
	ldr	r5, [r0]
	mov	r4, r0
	cbz	r5, .L58
	ldr	r3, [r0, #4]
	cbz	r3, .L63
	ldr	r3, [r0, #8]
	cbnz	r3, .L64
	movs	r5, #2
.L58:
	ldr	r1, .L65
	str	r6, [r4, r5, lsl #2]
	mov	r0, r6
	bl	view_set_update_callback
	ldr	r0, [r4, r5, lsl #2]
	mov	r1, r7
	bl	view_set_update_callback_context
	ldr	r3, [r6, #20]
	cbnz	r3, .L60
.L61:
	movs	r1, #1
.L59:
	mov	r0, r7
	pop	{r3, r4, r5, r6, r7, lr}
	b	view_commit_model
.L63:
	movs	r5, #1
	b	.L58
.L60:
	ldr	r0, [r6, #44]
	blx	r3
	b	.L61
.L64:
	movs	r1, #0
	b	.L59
.L66:
	.align	2
.L65:
	.word	view_stack_update_callback
	.size	view_stack_add_view, .-view_stack_add_view
	.section	.text.view_stack_remove_view,"ax",%progbits
	.align	1
	.global	view_stack_remove_view
	.syntax unified
	.thumb
	.thumb_func
	.type	view_stack_remove_view, %function
view_stack_remove_view:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, r6, r7, lr}
	mov	r5, r1
	mov	r7, r0
	bl	view_get_model
	ldr	r3, [r0]
	cmp	r5, r3
	mov	r4, r0
	beq	.L71
	ldr	r3, [r0, #4]
	cmp	r5, r3
	beq	.L72
	ldr	r3, [r0, #8]
	cmp	r5, r3
	bne	.L73
	movs	r6, #2
.L68:
	ldr	r3, [r5, #24]
	cbz	r3, .L70
	ldr	r0, [r5, #44]
	blx	r3
.L70:
	ldr	r0, [r4, r6, lsl #2]
	movs	r1, #0
	bl	view_set_update_callback
	movs	r1, #0
	ldr	r0, [r4, r6, lsl #2]
	bl	view_set_update_callback_context
	movs	r3, #0
	str	r3, [r4, r6, lsl #2]
	movs	r1, #1
.L69:
	mov	r0, r7
	pop	{r3, r4, r5, r6, r7, lr}
	b	view_commit_model
.L71:
	movs	r6, #0
	b	.L68
.L72:
	movs	r6, #1
	b	.L68
.L73:
	movs	r1, #0
	b	.L69
	.size	view_stack_remove_view, .-view_stack_remove_view
	.section	.text.view_stack_get_view,"ax",%progbits
	.align	1
	.global	view_stack_get_view
	.syntax unified
	.thumb
	.thumb_func
	.type	view_stack_get_view, %function
view_stack_get_view:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	bx	lr
	.size	view_stack_get_view, .-view_stack_get_view
