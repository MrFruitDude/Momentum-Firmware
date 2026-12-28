@ Main firmware build of applications/services/desktop/animations/views/one_shot_animation_view.c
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
	.file	"one_shot_animation_view.c"
	.text
	.section	.text.one_shot_view_input,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	one_shot_view_input, %function
one_shot_view_input:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, lr}
	mov	r5, r0
	ldr	r0, [r1]
	mov	r4, r1
	bl	view_get_model
	ldrb	r6, [r0, #8]	@ zero_extendqisi2
	ldr	r0, [r4]
	movs	r1, #0
	bl	view_commit_model
	cbnz	r6, .L2
	ldrb	r3, [r5, #4]	@ zero_extendqisi2
	cmp	r3, #2
	bne	.L3
	ldrb	r3, [r5, #5]	@ zero_extendqisi2
	cmp	r3, #2
	bne	.L3
	ldr	r3, [r4, #8]
	cbz	r3, .L3
	ldr	r0, [r4, #12]
	blx	r3
.L2:
	movs	r6, #1
.L3:
	mov	r0, r6
	pop	{r4, r5, r6, pc}
	.size	one_shot_view_input, .-one_shot_view_input
	.section	.text.one_shot_view_update_timer_callback,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	one_shot_view_update_timer_callback, %function
one_shot_view_update_timer_callback:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	mov	r4, r0
	ldr	r0, [r0]
	bl	view_get_model
	ldr	r2, [r0]
	ldr	r3, [r0, #4]
	ldrb	r2, [r2, #4]	@ zero_extendqisi2
	adds	r3, r3, #1
	cmp	r3, r2
	ittt	cs
	movcs	r3, #0
	strbcs	r3, [r0, #8]
	subcs	r3, r2, #2
	str	r3, [r0, #4]
	movs	r1, #1
	ldr	r0, [r4]
	pop	{r4, lr}
	b	view_commit_model
	.size	one_shot_view_update_timer_callback, .-one_shot_view_update_timer_callback
	.section	.text.one_shot_view_draw,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	one_shot_view_draw, %function
one_shot_view_draw:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r4, r5, r6, lr}
	ldr	r3, [r1]
	ldr	r2, [r1, #4]
	ldrb	r3, [r3, #4]	@ zero_extendqisi2
	cmp	r2, r3
	mov	r5, r0
	mov	r4, r1
	bcc	.L10
	mov	ip, #2
	.syntax unified
	sukima81:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L10:
	bl	canvas_height
	ldr	r1, [r4]
	ldrh	r6, [r1, #2]
	ldrh	r3, [r1]
	ldr	r1, [r1, #8]
	subs	r2, r0, r6
	ldr	r0, [r4, #4]
	ldr	r1, [r1, r0, lsl #2]
	uxtb	r2, r2
	strd	r6, r1, [sp]
	mov	r0, r5
	movs	r1, #0
	bl	canvas_draw_bitmap
	add	sp, sp, #8
	@ sp needed
	pop	{r4, r5, r6, pc}
	.size	one_shot_view_draw, .-one_shot_view_draw
	.section	.text.one_shot_view_alloc,"ax",%progbits
	.align	1
	.global	one_shot_view_alloc
	.syntax unified
	.thumb
	.thumb_func
	.type	one_shot_view_alloc, %function
one_shot_view_alloc:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	movs	r0, #16
	bl	malloc
	mov	r4, r0
	bl	view_alloc
	mov	r2, r4
	str	r0, [r4]
	movs	r1, #1
	ldr	r0, .L12
	bl	furi_timer_alloc
	movs	r2, #12
	str	r0, [r4, #4]
	movs	r1, #2
	ldr	r0, [r4]
	bl	view_allocate_model
	ldr	r0, [r4]
	mov	r1, r4
	bl	view_set_context
	ldr	r0, [r4]
	ldr	r1, .L12+4
	bl	view_set_draw_callback
	ldr	r0, [r4]
	ldr	r1, .L12+8
	bl	view_set_input_callback
	mov	r0, r4
	pop	{r4, pc}
.L13:
	.align	2
.L12:
	.word	one_shot_view_update_timer_callback
	.word	one_shot_view_draw
	.word	one_shot_view_input
	.size	one_shot_view_alloc, .-one_shot_view_alloc
	.section	.text.one_shot_view_free,"ax",%progbits
	.align	1
	.global	one_shot_view_free
	.syntax unified
	.thumb
	.thumb_func
	.type	one_shot_view_free, %function
one_shot_view_free:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	mov	r4, r0
	ldr	r0, [r0, #4]
	bl	furi_timer_free
	ldr	r0, [r4]
	bl	view_free
	mov	r0, r4
	pop	{r4, lr}
	b	free
	.size	one_shot_view_free, .-one_shot_view_free
	.section	.text.one_shot_view_set_interact_callback,"ax",%progbits
	.align	1
	.global	one_shot_view_set_interact_callback
	.syntax unified
	.thumb
	.thumb_func
	.type	one_shot_view_set_interact_callback, %function
one_shot_view_set_interact_callback:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	strd	r1, r2, [r0, #8]
	bx	lr
	.size	one_shot_view_set_interact_callback, .-one_shot_view_set_interact_callback
	.section	.text.one_shot_view_start_animation,"ax",%progbits
	.align	1
	.global	one_shot_view_start_animation
	.syntax unified
	.thumb
	.thumb_func
	.type	one_shot_view_start_animation, %function
one_shot_view_start_animation:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, lr}
	ldrb	r3, [r1, #4]	@ zero_extendqisi2
	cmp	r3, #1
	mov	r5, r0
	mov	r6, r1
	bhi	.L17
	mov	ip, #2
	.syntax unified
	sukima194:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L17:
	ldr	r0, [r0]
	bl	view_get_model
	movs	r3, #0
	mov	r4, r0
	str	r3, [r0, #4]
	mov	r0, r6
	bl	asset_packs_swap_icon
	movs	r1, #1
	str	r0, [r4]
	strb	r1, [r4, #8]
	ldr	r0, [r5]
	bl	view_commit_model
	ldr	r3, [r4]
	ldr	r0, [r5, #4]
	ldrb	r3, [r3, #5]	@ zero_extendqisi2
	mov	r1, #1000
	pop	{r4, r5, r6, lr}
	udiv	r1, r1, r3
	b	furi_timer_start
	.size	one_shot_view_start_animation, .-one_shot_view_start_animation
	.section	.text.one_shot_view_get_view,"ax",%progbits
	.align	1
	.global	one_shot_view_get_view
	.syntax unified
	.thumb
	.thumb_func
	.type	one_shot_view_get_view, %function
one_shot_view_get_view:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	ldr	r0, [r0]
	bx	lr
	.size	one_shot_view_get_view, .-one_shot_view_get_view
