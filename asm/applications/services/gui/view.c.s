@ Main firmware build of applications/services/gui/view.c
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
	.file	"view.c"
	.text
	.section	.text.view_icon_animation_callback.part.0,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	view_icon_animation_callback.part.0, %function
view_icon_animation_callback.part.0:
	@ Volatile: function does not return.
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, lr}
	mov	ip, #2
	.syntax unified
	sukima7:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
	.size	view_icon_animation_callback.part.0, .-view_icon_animation_callback.part.0
	.thumb_set view_unlock_model.part.0,view_icon_animation_callback.part.0
	.thumb_set view_get_model.part.0,view_icon_animation_callback.part.0
	.thumb_set view_free_model.part.0,view_icon_animation_callback.part.0
	.section	.text.view_icon_animation_callback,"ax",%progbits
	.align	1
	.global	view_icon_animation_callback
	.syntax unified
	.thumb
	.thumb_func
	.type	view_icon_animation_callback, %function
view_icon_animation_callback:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	mov	r0, r1
	cbnz	r1, .L3
	bl	view_icon_animation_callback.part.0
.L3:
	ldr	r3, [r1, #32]
	cbz	r3, .L2
	pop	{r4, lr}
	ldr	r1, [r1, #36]
	bx	r3	@ indirect register sibling call
.L2:
	pop	{r4, pc}
	.size	view_icon_animation_callback, .-view_icon_animation_callback
	.section	.text.view_alloc,"ax",%progbits
	.align	1
	.global	view_alloc
	.syntax unified
	.thumb
	.thumb_func
	.type	view_alloc, %function
view_alloc:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, lr}
	movs	r0, #52
	bl	malloc
	movs	r2, #0
	strb	r2, [r0, #28]
	pop	{r3, pc}
	.size	view_alloc, .-view_alloc
	.section	.text.view_init,"ax",%progbits
	.align	1
	.global	view_init
	.syntax unified
	.thumb
	.thumb_func
	.type	view_init, %function
view_init:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	movs	r3, #0
	strb	r3, [r0, #28]
	bx	lr
	.size	view_init, .-view_init
	.section	.text.view_tie_icon_animation,"ax",%progbits
	.align	1
	.global	view_tie_icon_animation
	.syntax unified
	.thumb
	.thumb_func
	.type	view_tie_icon_animation, %function
view_tie_icon_animation:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	mov	r2, r0
	push	{r3, lr}
	mov	r0, r1
	cbnz	r2, .L8
	mov	ip, #2
	.syntax unified
	sukima74:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L8:
	pop	{r3, lr}
	ldr	r1, .L9
	b	icon_animation_set_update_callback
.L10:
	.align	2
.L9:
	.word	view_icon_animation_callback
	.size	view_tie_icon_animation, .-view_tie_icon_animation
	.section	.text.view_set_draw_callback,"ax",%progbits
	.align	1
	.global	view_set_draw_callback
	.syntax unified
	.thumb
	.thumb_func
	.type	view_set_draw_callback, %function
view_set_draw_callback:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, lr}
	cbnz	r0, .L12
	mov	ip, #2
	.syntax unified
	sukima100:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L12:
	str	r1, [r0]
	pop	{r3, pc}
	.size	view_set_draw_callback, .-view_set_draw_callback
	.section	.text.view_set_input_callback,"ax",%progbits
	.align	1
	.global	view_set_input_callback
	.syntax unified
	.thumb
	.thumb_func
	.type	view_set_input_callback, %function
view_set_input_callback:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, lr}
	cbnz	r0, .L14
	mov	ip, #2
	.syntax unified
	sukima119:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L14:
	str	r1, [r0, #4]
	pop	{r3, pc}
	.size	view_set_input_callback, .-view_set_input_callback
	.section	.text.view_set_ascii_callback,"ax",%progbits
	.align	1
	.global	view_set_ascii_callback
	.syntax unified
	.thumb
	.thumb_func
	.type	view_set_ascii_callback, %function
view_set_ascii_callback:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	str	r1, [r0, #48]
	bx	lr
	.size	view_set_ascii_callback, .-view_set_ascii_callback
	.section	.text.view_set_custom_callback,"ax",%progbits
	.align	1
	.global	view_set_custom_callback
	.syntax unified
	.thumb
	.thumb_func
	.type	view_set_custom_callback, %function
view_set_custom_callback:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, lr}
	cbnz	r0, .L17
	mov	ip, #2
	.syntax unified
	sukima149:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L17:
	str	r1, [r0, #8]
	pop	{r3, pc}
	.size	view_set_custom_callback, .-view_set_custom_callback
	.section	.text.view_set_previous_callback,"ax",%progbits
	.align	1
	.global	view_set_previous_callback
	.syntax unified
	.thumb
	.thumb_func
	.type	view_set_previous_callback, %function
view_set_previous_callback:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, lr}
	cbnz	r0, .L19
	mov	ip, #2
	.syntax unified
	sukima168:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L19:
	str	r1, [r0, #16]
	pop	{r3, pc}
	.size	view_set_previous_callback, .-view_set_previous_callback
	.section	.text.view_set_enter_callback,"ax",%progbits
	.align	1
	.global	view_set_enter_callback
	.syntax unified
	.thumb
	.thumb_func
	.type	view_set_enter_callback, %function
view_set_enter_callback:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, lr}
	cbnz	r0, .L21
	mov	ip, #2
	.syntax unified
	sukima187:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L21:
	str	r1, [r0, #20]
	pop	{r3, pc}
	.size	view_set_enter_callback, .-view_set_enter_callback
	.section	.text.view_set_exit_callback,"ax",%progbits
	.align	1
	.global	view_set_exit_callback
	.syntax unified
	.thumb
	.thumb_func
	.type	view_set_exit_callback, %function
view_set_exit_callback:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, lr}
	cbnz	r0, .L23
	mov	ip, #2
	.syntax unified
	sukima206:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L23:
	str	r1, [r0, #24]
	pop	{r3, pc}
	.size	view_set_exit_callback, .-view_set_exit_callback
	.section	.text.view_set_update_callback,"ax",%progbits
	.align	1
	.global	view_set_update_callback
	.syntax unified
	.thumb
	.thumb_func
	.type	view_set_update_callback, %function
view_set_update_callback:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, lr}
	cbnz	r0, .L25
	mov	ip, #2
	.syntax unified
	sukima225:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L25:
	str	r1, [r0, #32]
	pop	{r3, pc}
	.size	view_set_update_callback, .-view_set_update_callback
	.section	.text.view_set_update_callback_context,"ax",%progbits
	.align	1
	.global	view_set_update_callback_context
	.syntax unified
	.thumb
	.thumb_func
	.type	view_set_update_callback_context, %function
view_set_update_callback_context:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, lr}
	cbnz	r0, .L27
	mov	ip, #2
	.syntax unified
	sukima244:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L27:
	str	r1, [r0, #36]
	pop	{r3, pc}
	.size	view_set_update_callback_context, .-view_set_update_callback_context
	.section	.text.view_set_context,"ax",%progbits
	.align	1
	.global	view_set_context
	.syntax unified
	.thumb
	.thumb_func
	.type	view_set_context, %function
view_set_context:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, lr}
	cbnz	r0, .L29
	mov	ip, #2
	.syntax unified
	sukima263:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L29:
	str	r1, [r0, #44]
	pop	{r3, pc}
	.size	view_set_context, .-view_set_context
	.section	.text.view_set_orientation,"ax",%progbits
	.align	1
	.global	view_set_orientation
	.syntax unified
	.thumb
	.thumb_func
	.type	view_set_orientation, %function
view_set_orientation:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, lr}
	cbnz	r0, .L31
	mov	ip, #2
	.syntax unified
	sukima282:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L31:
	strb	r1, [r0, #28]
	pop	{r3, pc}
	.size	view_set_orientation, .-view_set_orientation
	.section	.text.view_allocate_model,"ax",%progbits
	.align	1
	.global	view_allocate_model
	.syntax unified
	.thumb
	.thumb_func
	.type	view_allocate_model, %function
view_allocate_model:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, lr}
	mov	r4, r0
	mov	r0, r2
	cbnz	r4, .L33
.L42:
	mov	ip, #2
.L41:
	.syntax unified
	sukima306:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L33:
	cmp	r2, #0
	beq	.L42
	ldrb	r3, [r4, #12]	@ zero_extendqisi2
	cmp	r3, #0
	bne	.L42
	ldr	r3, [r4, #40]
	cmp	r3, #0
	bne	.L42
	cmp	r1, #1
	strb	r1, [r4, #12]
	bne	.L37
	bl	malloc
	mov	r5, r0
.L38:
	str	r5, [r4, #40]
	pop	{r3, r4, r5, pc}
.L37:
	cmp	r1, #2
	bne	.L39
	adds	r0, r0, #4
	bl	malloc
	mov	r5, r0
	movs	r0, #1
	bl	furi_mutex_alloc
	str	r0, [r5]
	b	.L38
.L39:
	mov	ip, r3
	b	.L41
	.size	view_allocate_model, .-view_allocate_model
	.section	.text.view_free_model,"ax",%progbits
	.align	1
	.global	view_free_model
	.syntax unified
	.thumb
	.thumb_func
	.type	view_free_model, %function
view_free_model:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	mov	r4, r0
	cbnz	r0, .L44
	bl	view_free_model.part.0
.L44:
	ldrb	r3, [r0, #12]	@ zero_extendqisi2
	cbz	r3, .L43
	cmp	r3, #2
	bne	.L46
	ldr	r3, [r0, #40]
	ldr	r0, [r3]
	bl	furi_mutex_free
.L46:
	ldr	r0, [r4, #40]
	bl	free
	movs	r3, #0
	str	r3, [r4, #40]
	strb	r3, [r4, #12]
.L43:
	pop	{r4, pc}
	.size	view_free_model, .-view_free_model
	.section	.text.view_free,"ax",%progbits
	.align	1
	.global	view_free
	.syntax unified
	.thumb
	.thumb_func
	.type	view_free, %function
view_free:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	mov	r4, r0
	cbnz	r0, .L51
	mov	ip, #2
	.syntax unified
	sukima401:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L51:
	bl	view_free_model
	mov	r0, r4
	pop	{r4, lr}
	b	free
	.size	view_free, .-view_free
	.section	.text.view_get_model,"ax",%progbits
	.align	1
	.global	view_get_model
	.syntax unified
	.thumb
	.thumb_func
	.type	view_get_model, %function
view_get_model:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	cbnz	r0, .L53
	mov	ip, #2
	.syntax unified
	sukima422:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L53:
	ldrb	r3, [r0, #12]	@ zero_extendqisi2
	ldr	r4, [r0, #40]
	cmp	r3, #2
	bne	.L52
	ldr	r0, [r4]
	mov	r1, #-1
	bl	furi_mutex_acquire
	cbz	r0, .L55
	bl	view_get_model.part.0
.L55:
	adds	r4, r4, #4
.L52:
	mov	r0, r4
	pop	{r4, pc}
	.size	view_get_model, .-view_get_model
	.section	.text.view_unlock_model,"ax",%progbits
	.align	1
	.global	view_unlock_model
	.syntax unified
	.thumb
	.thumb_func
	.type	view_unlock_model, %function
view_unlock_model:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, lr}
	cbnz	r0, .L57
	mov	ip, #2
	.syntax unified
	sukima461:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L57:
	ldrb	r3, [r0, #12]	@ zero_extendqisi2
	cmp	r3, #2
	bne	.L56
	ldr	r3, [r0, #40]
	ldr	r0, [r3]
	bl	furi_mutex_release
	cbz	r0, .L56
	bl	view_unlock_model.part.0
.L56:
	pop	{r3, pc}
	.size	view_unlock_model, .-view_unlock_model
	.section	.text.view_commit_model,"ax",%progbits
	.align	1
	.global	view_commit_model
	.syntax unified
	.thumb
	.thumb_func
	.type	view_commit_model, %function
view_commit_model:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, lr}
	mov	r5, r1
	mov	r4, r0
	cbnz	r0, .L63
	mov	ip, #2
	.syntax unified
	sukima496:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L63:
	bl	view_unlock_model
	cbz	r5, .L62
	ldr	r3, [r4, #32]
	cbz	r3, .L62
	ldr	r1, [r4, #36]
	mov	r0, r4
	pop	{r4, r5, r6, lr}
	bx	r3	@ indirect register sibling call
.L62:
	pop	{r4, r5, r6, pc}
	.size	view_commit_model, .-view_commit_model
	.section	.text.view_draw,"ax",%progbits
	.align	1
	.global	view_draw
	.syntax unified
	.thumb
	.thumb_func
	.type	view_draw, %function
view_draw:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, lr}
	mov	r5, r1
	mov	r4, r0
	cbnz	r0, .L72
	mov	ip, #2
	.syntax unified
	sukima532:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L72:
	ldr	r3, [r0]
	cbz	r3, .L71
	bl	view_get_model
	ldr	r3, [r4]
	mov	r1, r0
	mov	r0, r5
	blx	r3
	mov	r0, r4
	pop	{r3, r4, r5, lr}
	b	view_unlock_model
.L71:
	pop	{r3, r4, r5, pc}
	.size	view_draw, .-view_draw
	.section	.text.view_input,"ax",%progbits
	.align	1
	.global	view_input
	.syntax unified
	.thumb
	.thumb_func
	.type	view_input, %function
view_input:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	mov	r3, r0
	push	{r4, lr}
	mov	r0, r1
	cbnz	r3, .L75
	mov	ip, #2
	.syntax unified
	sukima569:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L75:
	ldr	r2, [r3, #4]
	cbz	r2, .L76
	pop	{r4, lr}
	ldr	r1, [r3, #44]
	bx	r2
.L76:
	mov	r0, r2
	pop	{r4, pc}
	.size	view_input, .-view_input
	.section	.text.view_ascii,"ax",%progbits
	.align	1
	.global	view_ascii
	.syntax unified
	.thumb
	.thumb_func
	.type	view_ascii, %function
view_ascii:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	mov	r3, r0
	mov	r0, r1
	ldr	r2, [r3, #48]
	cbz	r2, .L78
	ldr	r1, [r3, #44]
	bx	r2
.L78:
	mov	r0, r2
	bx	lr
	.size	view_ascii, .-view_ascii
	.section	.text.view_custom,"ax",%progbits
	.align	1
	.global	view_custom
	.syntax unified
	.thumb
	.thumb_func
	.type	view_custom, %function
view_custom:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	mov	r3, r0
	push	{r4, lr}
	mov	r0, r1
	cbnz	r3, .L80
	mov	ip, #2
	.syntax unified
	sukima623:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L80:
	ldr	r2, [r3, #8]
	cbz	r2, .L81
	pop	{r4, lr}
	ldr	r1, [r3, #44]
	bx	r2
.L81:
	mov	r0, r2
	pop	{r4, pc}
	.size	view_custom, .-view_custom
	.section	.text.view_previous,"ax",%progbits
	.align	1
	.global	view_previous
	.syntax unified
	.thumb
	.thumb_func
	.type	view_previous, %function
view_previous:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	cbnz	r0, .L83
	mov	ip, #2
	.syntax unified
	sukima654:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L83:
	ldr	r3, [r0, #16]
	cbz	r3, .L84
	pop	{r4, lr}
	ldr	r0, [r0, #44]
	bx	r3
.L84:
	mvn	r0, #1
	pop	{r4, pc}
	.size	view_previous, .-view_previous
	.section	.text.view_enter,"ax",%progbits
	.align	1
	.global	view_enter
	.syntax unified
	.thumb
	.thumb_func
	.type	view_enter, %function
view_enter:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	cbnz	r0, .L86
	mov	ip, #2
	.syntax unified
	sukima685:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L86:
	ldr	r3, [r0, #20]
	cbz	r3, .L85
	pop	{r4, lr}
	ldr	r0, [r0, #44]
	bx	r3	@ indirect register sibling call
.L85:
	pop	{r4, pc}
	.size	view_enter, .-view_enter
	.section	.text.view_exit,"ax",%progbits
	.align	1
	.global	view_exit
	.syntax unified
	.thumb
	.thumb_func
	.type	view_exit, %function
view_exit:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	cbnz	r0, .L89
	mov	ip, #2
	.syntax unified
	sukima714:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L89:
	ldr	r3, [r0, #24]
	cbz	r3, .L88
	pop	{r4, lr}
	ldr	r0, [r0, #44]
	bx	r3	@ indirect register sibling call
.L88:
	pop	{r4, pc}
	.size	view_exit, .-view_exit
