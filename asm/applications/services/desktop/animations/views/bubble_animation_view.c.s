@ Main firmware build of applications/services/desktop/animations/views/bubble_animation_view.c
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
	.file	"bubble_animation_view.c"
	.text
	.section	.text.bubble_animation_exit,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	bubble_animation_exit, %function
bubble_animation_exit:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	ldr	r0, [r0, #4]
	b	furi_timer_stop
	.size	bubble_animation_exit, .-bubble_animation_exit
	.section	.text.bubble_animation_draw_callback,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	bubble_animation_draw_callback, %function
bubble_animation_draw_callback:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	ldr	r3, [r1, #20]
	push	{r0, r1, r2, r4, r5, r6, r7, r8, r9, lr}
	ldr	r6, [r1]
	mov	r5, r0
	mov	r4, r1
	cbz	r3, .L3
	bl	canvas_height
	mov	r6, r0
	ldr	r0, [r4, #20]
	bl	icon_get_height
	ldr	r3, [r4, #20]
	subs	r2, r6, r0
	uxtb	r2, r2
	movs	r1, #0
	mov	r0, r5
	add	sp, sp, #12
	@ sp needed
	pop	{r4, r5, r6, r7, r8, r9, lr}
	b	canvas_draw_icon
.L3:
	cmp	r6, #0
	beq	.L2
	ldrb	r3, [r1, #8]	@ zero_extendqisi2
	ldrb	r2, [r6, #24]	@ zero_extendqisi2
	cmp	r3, r2
	bcc	.L6
	ldrb	r1, [r6, #25]	@ zero_extendqisi2
	subs	r3, r3, r2
	sdiv	r0, r3, r1
	mls	r3, r1, r0, r3
	add	r2, r2, r3
	uxtb	r3, r2
.L6:
	ldr	r2, [r6, #20]
	add	r7, r6, #8
	mov	r0, r7
	ldrb	r9, [r2, r3]	@ zero_extendqisi2
	bl	icon_get_width
	mov	r8, r0
	mov	r0, r7
	bl	icon_get_height
	uxtb	r7, r0
	mov	r0, r5
	bl	canvas_height
	ldr	r3, [r6, #16]
	ldr	r3, [r3, r9, lsl #2]
	subs	r2, r0, r7
	strd	r7, r3, [sp]
	uxtb	r2, r2
	uxtb	r3, r8
	movs	r1, #0
	mov	r0, r5
	bl	canvas_draw_bitmap
	ldr	r3, [r4, #4]
	cbz	r3, .L2
	ldrb	r2, [r4, #8]	@ zero_extendqisi2
	ldrb	r1, [r3, #12]	@ zero_extendqisi2
	cmp	r1, r2
	bhi	.L2
	ldrb	r1, [r3, #13]	@ zero_extendqisi2
	cmp	r1, r2
	bcc	.L2
	ldrb	r0, [r3, #9]	@ zero_extendqisi2
	ldrb	r2, [r3, #1]	@ zero_extendqisi2
	ldrb	r1, [r3]	@ zero_extendqisi2
	str	r0, [sp, #4]
	ldrb	r0, [r3, #8]	@ zero_extendqisi2
	str	r0, [sp]
	ldr	r3, [r3, #4]
	mov	r0, r5
	bl	elements_bubble_str
.L2:
	add	sp, sp, #12
	@ sp needed
	pop	{r4, r5, r6, r7, r8, r9, pc}
	.size	bubble_animation_draw_callback, .-bubble_animation_draw_callback
	.section	.text.bubble_animation_pick_bubble,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	bubble_animation_pick_bubble, %function
bubble_animation_pick_bubble:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, r6, r7, lr}
	mov	r5, r0
	mov	r4, r1
	cbnz	r1, .L12
	ldrb	r0, [r0, #11]	@ zero_extendqisi2
	cbnz	r0, .L26
.L11:
	pop	{r3, r4, r5, r6, r7, pc}
.L12:
	ldrb	r0, [r0, #10]	@ zero_extendqisi2
	cmp	r0, #0
	beq	.L11
	bl	furi_hal_random_get
	ldrb	r2, [r5, #10]	@ zero_extendqisi2
	ands	r3, r0, #255
	it	eq
	moveq	r3, #3
.L19:
	udiv	r1, r3, r2
	mls	r3, r2, r1, r3
	ldr	r1, [r5]
	movs	r2, #0
	ldrb	r7, [r1, #4]	@ zero_extendqisi2
	uxtb	r3, r3
	mov	r0, r2
.L20:
	cmp	r7, r2
	ble	.L11
	ldr	r5, [r1]
	ldrb	ip, [r1, #24]	@ zero_extendqisi2
	ldr	r6, [r5, r2, lsl #2]
	ldrb	r5, [r6, #12]	@ zero_extendqisi2
	cmp	r5, ip
	ite	cs
	movcs	r5, #0
	movcc	r5, #1
	cmp	r5, r4
	beq	.L21
	cmp	r3, #0
	it	eq
	moveq	r0, r6
	subs	r3, r3, #1
	uxtb	r3, r3
.L21:
	adds	r2, r2, #1
	b	.L20
.L26:
	bl	furi_hal_random_get
	ands	r3, r0, #255
	ldrb	r2, [r5, #11]	@ zero_extendqisi2
	it	eq
	moveq	r3, #3
	b	.L19
	.size	bubble_animation_pick_bubble, .-bubble_animation_pick_bubble
	.section	.text.bubble_animation_timer_callback,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	bubble_animation_timer_callback, %function
bubble_animation_timer_callback:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, lr}
	mov	r5, r0
	ldr	r0, [r0]
	bl	view_get_model
	ldrb	r6, [r0, #12]	@ zero_extendqisi2
	ldr	r3, [r0, #20]
	mov	r4, r0
	cbnz	r6, .L28
	cbnz	r3, .L42
.L34:
	ldr	r1, [r4]
	cmp	r1, #0
	bne	.L53
.L42:
	ldr	r0, [r5]
	movs	r1, #1
	b	.L54
.L28:
	subs	r6, r6, #1
	uxtb	r6, r6
	strb	r6, [r0, #12]
	cmp	r3, #0
	bne	.L32
	cmp	r6, #0
	bne	.L34
	ldr	r0, [r5]
	mov	r1, r6
	bl	view_commit_model
.L39:
	ldr	r0, [r5]
	bl	view_get_model
	ldr	r3, [r0]
	mov	r4, r0
	cmp	r3, #0
	beq	.L42
	ldrb	r2, [r3, #25]	@ zero_extendqisi2
	cmp	r2, #0
	beq	.L42
	ldr	r2, [r0, #20]
	cmp	r2, #0
	bne	.L42
	ldrb	r3, [r3, #24]	@ zero_extendqisi2
	strb	r3, [r0, #8]
	movs	r1, #1
	bl	bubble_animation_pick_bubble
	ldr	r3, [r4]
	str	r0, [r4, #4]
	ldrb	r4, [r3, #13]	@ zero_extendqisi2
	ldr	r0, [r5]
	movs	r1, #1
	bl	view_commit_model
	cmp	r4, #0
	beq	.L27
	ldr	r0, [r5, #4]
	mov	r1, #1000
	udiv	r1, r1, r4
	pop	{r4, r5, r6, lr}
	b	furi_timer_start
.L53:
	ldrb	r3, [r4, #8]	@ zero_extendqisi2
	ldrb	r2, [r1, #24]	@ zero_extendqisi2
	cmp	r3, r2
	add	r3, r3, #1
	bcs	.L35
	udiv	r1, r3, r2
	mls	r3, r2, r1, r3
	strb	r3, [r4, #8]
	b	.L42
.L35:
	uxtb	r3, r3
	strb	r3, [r4, #8]
	subs	r3, r3, r2
	ldrb	r2, [r1, #25]	@ zero_extendqisi2
	sdiv	r0, r3, r2
	mls	r3, r2, r0, r3
	ldrb	r2, [r4, #9]	@ zero_extendqisi2
	cmp	r3, #0
	it	eq
	addeq	r2, r2, #1
	uxtb	r3, r2
	strb	r3, [r4, #9]
	ldrb	r2, [r1, #26]	@ zero_extendqisi2
	cmp	r2, r3
	bhi	.L36
	movs	r1, #0
	strh	r1, [r4, #8]	@ movhi
	mov	r0, r4
	bl	bubble_animation_pick_bubble
	str	r0, [r4, #4]
	bl	furi_get_tick
	str	r0, [r4, #16]
.L36:
	ldr	r3, [r4, #4]
	ldr	r0, [r5]
	cbnz	r3, .L37
.L55:
	movs	r1, #1
.L54:
	pop	{r4, r5, r6, lr}
	b	view_commit_model
.L37:
	ldrb	r2, [r3, #13]	@ zero_extendqisi2
	ldrb	r1, [r4, #8]	@ zero_extendqisi2
	cmp	r1, r2
	itt	hi
	ldrhi	r3, [r3, #16]
	strhi	r3, [r4, #4]
	b	.L55
.L32:
	subs	r1, r6, #0
	it	ne
	movne	r1, #1
	ldr	r0, [r5]
	bl	view_commit_model
	cmp	r6, #0
	beq	.L39
.L27:
	pop	{r4, r5, r6, pc}
	.size	bubble_animation_timer_callback, .-bubble_animation_timer_callback
	.section	.text.bubble_animation_activate.constprop.0,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	bubble_animation_activate.constprop.0, %function
bubble_animation_activate.constprop.0:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, r6, r7, lr}
	mov	r4, r0
	ldr	r0, [r0]
	bl	view_get_model
	ldr	r1, [r0]
	mov	r5, r0
	cbz	r1, .L57
	ldr	r3, [r0, #20]
	cbnz	r3, .L63
	ldrb	r7, [r1, #25]	@ zero_extendqisi2
	subs	r7, r7, #0
	it	ne
	movne	r7, #1
.L58:
	ldrh	r2, [r1, #30]
	ldr	r3, [r5, #16]
	mov	r1, #1000
	mla	r6, r1, r2, r3
	bl	furi_get_tick
	cmp	r6, r0
	bls	.L59
.L64:
	movs	r1, #0
.L57:
	ldr	r0, [r4]
	b	.L65
.L63:
	movs	r7, #0
	b	.L58
.L59:
	ldrb	r6, [r5, #12]	@ zero_extendqisi2
	ldr	r0, [r4]
	cbz	r6, .L60
	movs	r1, #0
.L65:
	pop	{r3, r4, r5, r6, r7, lr}
	b	view_commit_model
.L60:
	ldr	r3, [r5]
	ldrb	r2, [r5, #8]	@ zero_extendqisi2
	ldrb	r3, [r3, #24]	@ zero_extendqisi2
	cmp	r2, r3
	mov	r1, r6
	bcs	.L65
	bl	view_commit_model
	cbz	r7, .L56
	ldr	r0, [r4]
	bl	view_get_model
	movs	r3, #2
	strb	r3, [r0, #12]
	b	.L64
.L56:
	pop	{r3, r4, r5, r6, r7, pc}
	.size	bubble_animation_activate.constprop.0, .-bubble_animation_activate.constprop.0
	.section	.text.bubble_animation_input_callback,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	bubble_animation_input_callback, %function
bubble_animation_input_callback:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, lr}
	ldrb	r3, [r0, #5]	@ zero_extendqisi2
	mov	r5, r0
	mov	r4, r1
	cbnz	r3, .L67
	mov	r0, r1
	bl	bubble_animation_activate.constprop.0
.L67:
	ldrb	r3, [r5, #4]	@ zero_extendqisi2
	cmp	r3, #2
	bne	.L70
	ldrb	r3, [r5, #5]	@ zero_extendqisi2
	cmp	r3, #2
	bne	.L70
	ldr	r3, [r4, #8]
	cbz	r3, .L71
	ldr	r0, [r4, #12]
	blx	r3
	movs	r0, #1
.L68:
	pop	{r3, r4, r5, pc}
.L70:
	movs	r0, #0
	b	.L68
.L71:
	mov	r0, r3
	b	.L68
	.size	bubble_animation_input_callback, .-bubble_animation_input_callback
	.section	.text.bubble_animation_enter,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	bubble_animation_enter, %function
bubble_animation_enter:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, lr}
	mov	r4, r0
	bl	bubble_animation_activate.constprop.0
	ldr	r0, [r4]
	bl	view_get_model
	ldr	r1, [r0]
	cbnz	r1, .L73
	ldr	r0, [r4]
	pop	{r3, r4, r5, lr}
	b	view_commit_model
.L73:
	ldrb	r5, [r1, #13]	@ zero_extendqisi2
	ldr	r0, [r4]
	movs	r1, #0
	bl	view_commit_model
	cbz	r5, .L72
	ldr	r0, [r4, #4]
	mov	r1, #1000
	udiv	r1, r1, r5
	pop	{r3, r4, r5, lr}
	b	furi_timer_start
.L72:
	pop	{r3, r4, r5, pc}
	.size	bubble_animation_enter, .-bubble_animation_enter
	.section	.text.bubble_animation_view_alloc,"ax",%progbits
	.align	1
	.global	bubble_animation_view_alloc
	.syntax unified
	.thumb
	.thumb_func
	.type	bubble_animation_view_alloc, %function
bubble_animation_view_alloc:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	movs	r0, #16
	bl	malloc
	mov	r4, r0
	bl	view_alloc
	movs	r3, #0
	str	r3, [r4, #8]
	str	r0, [r4]
	mov	r2, r4
	movs	r1, #1
	ldr	r0, .L76
	bl	furi_timer_alloc
	movs	r2, #24
	str	r0, [r4, #4]
	movs	r1, #2
	ldr	r0, [r4]
	bl	view_allocate_model
	ldr	r0, [r4]
	mov	r1, r4
	bl	view_set_context
	ldr	r0, [r4]
	ldr	r1, .L76+4
	bl	view_set_draw_callback
	ldr	r0, [r4]
	ldr	r1, .L76+8
	bl	view_set_input_callback
	ldr	r0, [r4]
	ldr	r1, .L76+12
	bl	view_set_enter_callback
	ldr	r0, [r4]
	ldr	r1, .L76+16
	bl	view_set_exit_callback
	mov	r0, r4
	pop	{r4, pc}
.L77:
	.align	2
.L76:
	.word	bubble_animation_timer_callback
	.word	bubble_animation_draw_callback
	.word	bubble_animation_input_callback
	.word	bubble_animation_enter
	.word	bubble_animation_exit
	.size	bubble_animation_view_alloc, .-bubble_animation_view_alloc
	.section	.text.bubble_animation_view_free,"ax",%progbits
	.align	1
	.global	bubble_animation_view_free
	.syntax unified
	.thumb
	.thumb_func
	.type	bubble_animation_view_free, %function
bubble_animation_view_free:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	mov	r4, r0
	movs	r1, #0
	ldr	r0, [r0]
	bl	view_set_draw_callback
	ldr	r0, [r4]
	movs	r1, #0
	bl	view_set_input_callback
	ldr	r0, [r4]
	movs	r1, #0
	bl	view_set_context
	ldr	r0, [r4]
	bl	view_free
	mov	r0, r4
	pop	{r4, lr}
	b	free
	.size	bubble_animation_view_free, .-bubble_animation_view_free
	.section	.text.bubble_animation_view_set_interact_callback,"ax",%progbits
	.align	1
	.global	bubble_animation_view_set_interact_callback
	.syntax unified
	.thumb
	.thumb_func
	.type	bubble_animation_view_set_interact_callback, %function
bubble_animation_view_set_interact_callback:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	strd	r1, r2, [r0, #8]
	bx	lr
	.size	bubble_animation_view_set_interact_callback, .-bubble_animation_view_set_interact_callback
	.section	.text.bubble_animation_view_set_animation,"ax",%progbits
	.align	1
	.global	bubble_animation_view_set_animation
	.syntax unified
	.thumb
	.thumb_func
	.type	bubble_animation_view_set_animation, %function
bubble_animation_view_set_animation:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, lr}
	mov	r6, r0
	ldr	r0, [r0]
	mov	r5, r1
	bl	view_get_model
	mov	r4, r0
	str	r5, [r0]
	bl	furi_get_tick
	ldr	r3, [r4]
	ldrh	r3, [r3, #30]
	mov	r2, #1000
	mls	r0, r2, r3, r0
	movs	r3, #0
	str	r0, [r4, #16]
	strh	r3, [r4, #10]	@ movhi
	ldrb	r1, [r5, #4]	@ zero_extendqisi2
.L81:
	cmp	r1, r3
	bgt	.L84
	movs	r1, #0
	mov	r0, r4
	bl	bubble_animation_pick_bubble
	movs	r3, #0
	strh	r3, [r4, #8]	@ movhi
	str	r0, [r4, #4]
	movs	r1, #1
	ldr	r0, [r6]
	bl	view_commit_model
	ldrb	r3, [r5, #13]	@ zero_extendqisi2
	ldr	r0, [r6, #4]
	mov	r1, #1000
	pop	{r4, r5, r6, lr}
	udiv	r1, r1, r3
	b	furi_timer_start
.L84:
	ldr	r2, [r5]
	ldr	r2, [r2, r3, lsl #2]
	ldrb	r0, [r2, #12]	@ zero_extendqisi2
	ldrb	r2, [r5, #24]	@ zero_extendqisi2
	cmp	r0, r2
	itete	cc
	ldrbcc	r2, [r4, #11]	@ zero_extendqisi2
	ldrbcs	r2, [r4, #10]	@ zero_extendqisi2
	addcc	r2, r2, #1
	addcs	r2, r2, #1
	ite	cc
	strbcc	r2, [r4, #11]
	strbcs	r2, [r4, #10]
	adds	r3, r3, #1
	b	.L81
	.size	bubble_animation_view_set_animation, .-bubble_animation_view_set_animation
	.section	.text.bubble_animation_freeze,"ax",%progbits
	.align	1
	.global	bubble_animation_freeze
	.syntax unified
	.thumb
	.thumb_func
	.type	bubble_animation_freeze, %function
bubble_animation_freeze:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, r8, r9, r10, lr}
	mov	r7, r0
	ldr	r0, [r0]
	bl	view_get_model
	ldr	r6, [r0]
	mov	r8, r0
	movs	r0, #12
	ldr	r9, [r6, #16]
	bl	malloc
	ldr	r1, [r6, #12]	@ unaligned
	mov	r5, r0
	mov	r3, r0
	ldr	r0, [r6, #8]	@ unaligned
	stmia	r3!, {r0, r1}
	ldr	r0, [r6, #16]	@ unaligned
	str	r0, [r3]
	movs	r0, #4
	bl	malloc
	ldrh	r3, [r6, #8]
	str	r0, [r5, #8]
	ands	r2, r3, #7
	it	ne
	movne	r2, #1
	add	r4, r2, r3, lsr #3
	ldrh	r3, [r6, #10]
	muls	r4, r3, r4
	adds	r4, r4, #1
	mov	r10, r0
	mov	r0, r4
	bl	malloc
	str	r0, [r10]
	ldr	r1, [r9]
	mov	r2, r4
	bl	memcpy
	movs	r3, #1
	movs	r1, #0
	strb	r3, [r5, #4]
	ldr	r0, [r7]
	str	r5, [r8, #20]
	str	r1, [r8]
	bl	view_commit_model
	ldr	r0, [r7, #4]
	pop	{r4, r5, r6, r7, r8, r9, r10, lr}
	b	furi_timer_stop
	.size	bubble_animation_freeze, .-bubble_animation_freeze
	.section	.text.bubble_animation_unfreeze,"ax",%progbits
	.align	1
	.global	bubble_animation_unfreeze
	.syntax unified
	.thumb
	.thumb_func
	.type	bubble_animation_unfreeze, %function
bubble_animation_unfreeze:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, lr}
	mov	r5, r0
	ldr	r0, [r0]
	bl	view_get_model
	ldr	r3, [r0, #20]
	ldr	r3, [r3, #8]
	mov	r4, r0
	ldr	r0, [r3]
	bl	free
	ldr	r3, [r4, #20]
	ldr	r0, [r3, #8]
	bl	free
	ldr	r0, [r4, #20]
	bl	free
	movs	r3, #0
	str	r3, [r4, #20]
	ldr	r3, [r4]
	ldr	r0, [r5]
	ldrb	r4, [r3, #13]	@ zero_extendqisi2
	movs	r1, #1
	bl	view_commit_model
	ldr	r0, [r5, #4]
	mov	r1, #1000
	udiv	r1, r1, r4
	bl	furi_timer_start
	mov	r0, r5
	pop	{r3, r4, r5, lr}
	b	bubble_animation_activate.constprop.0
	.size	bubble_animation_unfreeze, .-bubble_animation_unfreeze
	.section	.text.bubble_animation_get_view,"ax",%progbits
	.align	1
	.global	bubble_animation_get_view
	.syntax unified
	.thumb
	.thumb_func
	.type	bubble_animation_get_view, %function
bubble_animation_get_view:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	ldr	r0, [r0]
	bx	lr
	.size	bubble_animation_get_view, .-bubble_animation_get_view
