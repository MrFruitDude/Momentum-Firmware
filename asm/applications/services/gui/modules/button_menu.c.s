@ Main firmware build of applications/services/gui/modules/button_menu.c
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
	.file	"button_menu.c"
	.text
	.section	.text.button_menu_process_timer_callback,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	button_menu_process_timer_callback, %function
button_menu_process_timer_callback:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	mov	r4, r0
	ldr	r0, [r0]
	bl	view_get_model
	ldr	r3, [r0, #20]
	adds	r3, r3, #1
	str	r3, [r0, #20]
	movs	r1, #1
	ldr	r0, [r4]
	pop	{r4, lr}
	b	view_commit_model
	.size	button_menu_process_timer_callback, .-button_menu_process_timer_callback
	.section	.text.button_menu_process_ok,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	button_menu_process_ok, %function
button_menu_process_ok:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, lr}
	mov	r6, r0
	ldr	r0, [r0]
	mov	r5, r1
	bl	view_get_model
	ldr	r3, [r0, #12]
	ldr	r2, [r0]
	cmp	r3, r2
	bcc	.L3
	ldr	r0, [r6]
	movs	r1, #0
	pop	{r4, r5, r6, lr}
	b	view_commit_model
.L3:
	ldr	r4, [r0, #8]
	ldr	r0, [r6]
	movs	r2, #20
	mla	r4, r2, r3, r4
	movs	r1, #0
	bl	view_commit_model
	cbz	r4, .L2
	ldrb	r3, [r4, #12]	@ zero_extendqisi2
	cmp	r3, #1
	bne	.L5
	cmp	r5, #2
	bne	.L2
.L17:
	ldr	r3, [r4, #8]
	cbz	r3, .L2
	ldr	r1, [r4, #4]
	ldr	r0, [r4, #16]
	mov	r2, r5
	pop	{r4, r5, r6, lr}
	bx	r3	@ indirect register sibling call
.L5:
	cbnz	r3, .L2
	cmp	r5, #1
	bls	.L17
.L2:
	pop	{r4, r5, r6, pc}
	.size	button_menu_process_ok, .-button_menu_process_ok
	.section	.text.button_menu_view_input_callback,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	button_menu_view_input_callback, %function
button_menu_view_input_callback:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, lr}
	ldrb	r3, [r0, #4]	@ zero_extendqisi2
	cmp	r3, #4
	mov	r5, r0
	mov	r4, r1
	bne	.L39
	ldrb	r1, [r0, #5]	@ zero_extendqisi2
	cmp	r1, #1
	bhi	.L20
	eor	r3, r1, #1
	and	r3, r3, #1
	strb	r3, [r4, #4]
.L45:
	mov	r0, r4
	bl	button_menu_process_ok
	movs	r0, #1
.L19:
	ldrb	r3, [r4, #4]	@ zero_extendqisi2
	cbnz	r3, .L22
	ldrb	r3, [r5, #5]	@ zero_extendqisi2
	cmp	r3, #4
	beq	.L23
	cmp	r3, #2
	bne	.L22
.L23:
	ldrb	r3, [r5, #4]	@ zero_extendqisi2
	cmp	r3, #3
	bhi	.L22
	tbb	[pc, r3]
.L25:
	.byte	(.L28-.L25)/2
	.byte	(.L27-.L25)/2
	.byte	(.L26-.L25)/2
	.byte	(.L24-.L25)/2
	.p2align 1
.L20:
	cmp	r1, #2
	beq	.L45
.L39:
	movs	r0, #0
	b	.L19
.L28:
	ldr	r0, [r4]
	bl	view_get_model
	ldr	r3, [r0, #12]
	cbz	r3, .L29
.L46:
	subs	r3, r3, #1
.L48:
	str	r3, [r0, #12]
	movs	r3, #0
	str	r3, [r0, #20]
.L47:
	ldr	r0, [r4]
	movs	r1, #1
	bl	view_commit_model
	movs	r0, #1
.L22:
	pop	{r3, r4, r5, pc}
.L29:
	ldr	r3, [r0]
	b	.L46
.L27:
	ldr	r0, [r4]
	bl	view_get_model
	ldr	r2, [r0]
	ldr	r3, [r0, #12]
	subs	r2, r2, #1
	cmp	r3, r2
	mov	r2, #0
	ite	cc
	addcc	r3, r3, #1
	movcs	r3, r2
.L32:
	str	r3, [r0, #12]
.L49:
	str	r2, [r0, #20]
	b	.L47
.L26:
	ldr	r0, [r4]
	bl	view_get_model
	ldr	r1, [r0]
	cmp	r1, #6
	bls	.L47
	ldr	r3, [r0, #12]
	movs	r5, #6
	adds	r3, r3, #6
	udiv	r2, r3, r5
	mls	r2, r5, r2, r3
	subs	r3, r3, r2
	cmp	r1, r3
	mov	r2, #0
	bhi	.L32
	str	r2, [r0, #12]
	b	.L49
.L24:
	ldr	r0, [r4]
	bl	view_get_model
	ldr	r2, [r0]
	cmp	r2, #6
	bls	.L47
	ldr	r3, [r0, #12]
	cmp	r3, #5
	ite	ls
	addls	r3, r2, #-1
	subhi	r3, r3, #6
	movs	r1, #6
	udiv	r2, r3, r1
	mls	r2, r1, r2, r3
	subs	r3, r3, r2
	b	.L48
	.size	button_menu_view_input_callback, .-button_menu_view_input_callback
	.section	.text.button_menu_draw_text.constprop.0,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	button_menu_draw_text.constprop.0, %function
button_menu_draw_text.constprop.0:
	@ args = 4, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r2, r3, r4, r5, r6, r7, r8, lr}
	mov	r5, r0
	mov	r0, r2
	ldr	r8, [sp, #40]
	mov	r6, r1
	mov	r7, r3
	bl	furi_string_alloc_set_str
	mov	r4, r0
	cbz	r7, .L51
	bl	furi_string_get_cstr
	mov	r1, r0
	mov	r0, r5
	bl	canvas_string_width
	cmp	r0, #55
	bls	.L51
	movs	r3, #0
	str	r3, [sp, #8]
	ldr	r3, [r8, #20]
	add	r2, r6, #10
	strd	r4, r3, [sp]
	movs	r1, #4
	movs	r3, #56
	mov	r0, r5
	bl	elements_scrollable_text_line
.L52:
	mov	r0, r4
	add	sp, sp, #16
	@ sp needed
	pop	{r4, r5, r6, r7, r8, lr}
	b	furi_string_free
.L51:
	mov	r1, r4
	movs	r2, #58
	mov	r0, r5
	bl	elements_string_fit_width
	mov	r0, r4
	bl	furi_string_get_cstr
	movs	r3, #4
	str	r0, [sp, #4]
	str	r3, [sp]
	adds	r2, r6, #7
	movs	r1, #32
	mov	r0, r5
	bl	canvas_draw_str_aligned
	b	.L52
	.size	button_menu_draw_text.constprop.0, .-button_menu_draw_text.constprop.0
	.section	.text.button_menu_view_draw_callback,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	button_menu_view_draw_callback, %function
button_menu_view_draw_callback:
	@ args = 0, pretend = 0, frame = 8
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, r8, r9, r10, fp, lr}
	mov	r5, r1
	sub	sp, sp, #28
	movs	r1, #1
	mov	r4, r0
	bl	canvas_set_font
	ldr	r3, [r5]
	ldr	r2, [r5, #12]
	movs	r1, #6
	udiv	r9, r2, r1
	cbnz	r3, .L57
	cmp	r2, #5
	bls	.L59
	ldr	r3, .L77
	movs	r2, #1
.L75:
	movs	r1, #28
	mov	r0, r4
	bl	canvas_draw_icon
.L59:
	ldr	r0, [r5, #16]
	cbz	r0, .L62
	bl	furi_string_alloc_set_str
	mov	r6, r0
	bl	furi_string_get_cstr
	mov	r1, r0
	mov	r0, r4
	bl	canvas_string_width
	cmp	r0, #55
	bls	.L63
	movs	r3, #0
	str	r3, [sp, #8]
	ldr	r3, [r5, #20]
	movs	r2, #13
	strd	r6, r3, [sp]
	movs	r1, #3
	movs	r3, #56
	mov	r0, r4
	bl	elements_scrollable_text_line
.L64:
	mov	r0, r6
	bl	furi_string_free
.L62:
	movs	r6, #0
	mov	r10, #6
.L65:
	ldr	r3, [r5]
	cmp	r6, r3
	bcc	.L71
	add	sp, sp, #28
	@ sp needed
	pop	{r4, r5, r6, r7, r8, r9, r10, fp, pc}
.L57:
	cmp	r2, #5
	add	r3, r3, #-1
	udiv	r6, r3, r1
	bls	.L60
	ldr	r3, .L77
	movs	r2, #1
	movs	r1, #28
	mov	r0, r4
	bl	canvas_draw_icon
.L60:
	cmp	r9, r6
	bcs	.L59
	ldr	r3, .L77+4
	movs	r2, #123
	b	.L75
.L63:
	mov	r1, r6
	movs	r2, #56
	mov	r0, r4
	bl	elements_string_fit_width
	mov	r0, r6
	bl	furi_string_get_cstr
	movs	r3, #4
	str	r0, [sp, #4]
	str	r3, [sp]
	movs	r2, #10
	movs	r1, #32
	mov	r0, r4
	bl	canvas_draw_str_aligned
	b	.L64
.L71:
	udiv	r3, r6, r10
	cmp	r3, r9
	bne	.L66
	ldr	r2, [r5, #8]
	movs	r3, #20
	muls	r3, r6, r3
	adds	r1, r2, r3
	ldrb	r8, [r1, #12]	@ zero_extendqisi2
	cmp	r8, #1
	bne	.L67
	ldr	r3, [r2, r3]
	str	r3, [sp, #16]
	ldr	r3, [r5, #12]
	str	r3, [sp, #20]
	subs	r1, r3, r6
	rsbs	fp, r1, #0
	adc	fp, fp, r1
	mls	r7, r10, r9, r6
	mov	r1, r8
	mov	r0, r4
	bl	canvas_set_color
	add	r7, r7, r7, lsl #3
	ldr	r3, [sp, #20]
	lsls	r7, r7, #1
	adds	r7, r7, #17
	cmp	r3, r6
	uxtb	r7, r7
	bne	.L70
	movs	r3, #14
	str	r3, [sp]
	mov	r2, r7
	movs	r3, #64
	movs	r1, #0
	mov	r0, r4
	bl	elements_slightly_rounded_box
.L76:
	movs	r1, #0
	mov	r0, r4
	bl	canvas_set_color
.L70:
	ldr	r2, [sp, #16]
	str	r5, [sp]
	mov	r3, fp
	mov	r1, r7
	mov	r0, r4
	bl	button_menu_draw_text.constprop.0
.L66:
	adds	r6, r6, #1
	b	.L65
.L67:
	cmp	r8, #0
	bne	.L66
	ldr	r3, [r2, r3]
	str	r3, [sp, #16]
	ldr	r3, [r5, #12]
	str	r3, [sp, #20]
	subs	r2, r3, r6
	mls	r7, r10, r9, r6
	rsbs	fp, r2, #0
	mov	r1, #1
	mov	r0, r4
	add	r7, r7, r7, lsl #3
	adc	fp, fp, r2
	lsls	r7, r7, #1
	bl	canvas_set_color
	ldr	r3, [sp, #20]
	adds	r7, r7, #17
	movs	r2, #5
	uxtb	r7, r7
	cmp	r3, r6
	mov	r3, #14
	strd	r3, r2, [sp]
	mov	r1, r8
	mov	r3, #64
	mov	r2, r7
	mov	r0, r4
	bne	.L69
	bl	canvas_draw_rbox
	b	.L76
.L69:
	bl	canvas_draw_rframe
	b	.L70
.L78:
	.align	2
.L77:
	.word	I_InfraredArrowUp_4x8
	.word	I_InfraredArrowDown_4x8
	.size	button_menu_view_draw_callback, .-button_menu_view_draw_callback
	.section	.text.button_menu_get_view,"ax",%progbits
	.align	1
	.global	button_menu_get_view
	.syntax unified
	.thumb
	.thumb_func
	.type	button_menu_get_view, %function
button_menu_get_view:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, lr}
	cbnz	r0, .L80
	mov	ip, #2
	.syntax unified
	sukima527:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L80:
	ldr	r0, [r0]
	pop	{r3, pc}
	.size	button_menu_get_view, .-button_menu_get_view
	.section	.text.button_menu_reset,"ax",%progbits
	.align	1
	.global	button_menu_reset
	.syntax unified
	.thumb
	.thumb_func
	.type	button_menu_reset, %function
button_menu_reset:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	mov	r4, r0
	cbnz	r0, .L82
	mov	ip, #2
	.syntax unified
	sukima549:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L82:
	ldr	r0, [r0]
	bl	view_get_model
	movs	r3, #0
	strd	r3, r3, [r0, #12]
	str	r3, [r0]
	str	r3, [r0, #20]
	movs	r1, #1
	ldr	r0, [r4]
	pop	{r4, lr}
	b	view_commit_model
	.size	button_menu_reset, .-button_menu_reset
	.section	.text.button_menu_set_header,"ax",%progbits
	.align	1
	.global	button_menu_set_header
	.syntax unified
	.thumb
	.thumb_func
	.type	button_menu_set_header, %function
button_menu_set_header:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, lr}
	mov	r5, r1
	mov	r4, r0
	cbnz	r0, .L84
	mov	ip, #2
	.syntax unified
	sukima578:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L84:
	ldr	r0, [r0]
	bl	view_get_model
	movs	r1, #1
	str	r5, [r0, #16]
	ldr	r0, [r4]
	pop	{r3, r4, r5, lr}
	b	view_commit_model
	.size	button_menu_set_header, .-button_menu_set_header
	.section	.text.button_menu_add_item,"ax",%progbits
	.align	1
	.global	button_menu_add_item
	.syntax unified
	.thumb
	.thumb_func
	.type	button_menu_add_item, %function
button_menu_add_item:
	@ args = 8, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, r6, r7, r8, r9, lr}
	mov	r6, r0
	mov	r9, r2
	mov	r8, r3
	mov	r7, r1
	cbnz	r1, .L86
.L96:
	mov	ip, #2
	.syntax unified
	sukima608:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L86:
	cmp	r0, #0
	beq	.L96
	ldr	r0, [r0]
	bl	view_get_model
	ldrd	r3, r2, [r0]
	cmp	r3, r2
	mov	r4, r0
	bcc	.L88
	cmp	r2, #8
	mov	r3, r2
	it	cc
	movcc	r3, #8
	cmp	r2, r3, lsl #1
	lsl	r5, r3, #1
	bcc	.L89
.L91:
	bl	abort
.L89:
	ldr	r2, .L97
	cmp	r5, r2
	bhi	.L91
	movs	r1, #40
	ldr	r0, [r0, #8]
	muls	r1, r3, r1
	bl	realloc
	cmp	r0, #0
	beq	.L91
	strd	r5, r0, [r4, #4]
.L88:
	ldr	r3, [r4]
	ldr	r2, [r4, #8]
	movs	r0, #20
	muls	r0, r3, r0
	adds	r5, r2, r0
	adds	r3, r3, #1
	str	r3, [r4]
	movs	r3, #0
	str	r3, [r5, #13]	@ unaligned
	ldrb	r3, [sp, #32]	@ zero_extendqisi2
	str	r7, [r2, r0]
	strb	r3, [r5, #12]
	ldr	r3, [sp, #36]
	ldr	r0, [r6]
	str	r9, [r5, #4]
	str	r8, [r5, #8]
	str	r3, [r5, #16]
	movs	r1, #1
	bl	view_commit_model
	mov	r0, r5
	pop	{r3, r4, r5, r6, r7, r8, r9, pc}
.L98:
	.align	2
.L97:
	.word	214748364
	.size	button_menu_add_item, .-button_menu_add_item
	.section	.text.button_menu_alloc,"ax",%progbits
	.align	1
	.global	button_menu_alloc
	.syntax unified
	.thumb
	.thumb_func
	.type	button_menu_alloc, %function
button_menu_alloc:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, lr}
	movs	r0, #8
	bl	malloc
	mov	r4, r0
	bl	view_alloc
	movs	r1, #2
	str	r0, [r4]
	bl	view_set_orientation
	ldr	r0, [r4]
	mov	r1, r4
	bl	view_set_context
	movs	r2, #28
	ldr	r0, [r4]
	movs	r1, #2
	bl	view_allocate_model
	ldr	r0, [r4]
	ldr	r1, .L100
	bl	view_set_draw_callback
	ldr	r1, .L100+4
	ldr	r0, [r4]
	bl	view_set_input_callback
	ldr	r0, [r4]
	bl	view_get_model
	movs	r6, #0
	mov	r2, r4
	strd	r6, r6, [r0]
	strd	r6, r6, [r0, #8]
	strd	r6, r6, [r0, #16]
	mov	r5, r0
	movs	r1, #1
	ldr	r0, .L100+8
	bl	furi_timer_alloc
	movw	r1, #333
	str	r0, [r5, #24]
	bl	furi_timer_start
	ldr	r0, [r4]
	movs	r1, #1
	bl	view_commit_model
	strb	r6, [r4, #4]
	mov	r0, r4
	pop	{r4, r5, r6, pc}
.L101:
	.align	2
.L100:
	.word	button_menu_view_draw_callback
	.word	button_menu_view_input_callback
	.word	button_menu_process_timer_callback
	.size	button_menu_alloc, .-button_menu_alloc
	.section	.text.button_menu_free,"ax",%progbits
	.align	1
	.global	button_menu_free
	.syntax unified
	.thumb
	.thumb_func
	.type	button_menu_free, %function
button_menu_free:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, r6, r7, lr}
	mov	r5, r0
	cbnz	r0, .L103
	mov	ip, #2
	.syntax unified
	sukima753:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L103:
	ldr	r0, [r0]
	bl	view_get_model
	movs	r7, #0
	mov	r4, r0
	str	r7, [r0]
	movs	r6, #1
	ldr	r0, [r0, #8]
	bl	free
	strd	r6, r7, [r4, #4]
	ldr	r0, [r4, #24]
	bl	furi_timer_stop
	ldr	r0, [r4, #24]
	bl	furi_timer_free
	ldr	r0, [r5]
	mov	r1, r6
	bl	view_commit_model
	ldr	r0, [r5]
	bl	view_free
	mov	r0, r5
	pop	{r3, r4, r5, r6, r7, lr}
	b	free
	.size	button_menu_free, .-button_menu_free
	.section	.text.button_menu_set_selected_item,"ax",%progbits
	.align	1
	.global	button_menu_set_selected_item
	.syntax unified
	.thumb
	.thumb_func
	.type	button_menu_set_selected_item, %function
button_menu_set_selected_item:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, lr}
	mov	r5, r1
	mov	r4, r0
	cbnz	r0, .L105
	mov	ip, #2
	.syntax unified
	sukima793:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L105:
	ldr	r0, [r0]
	bl	view_get_model
	ldr	r1, [r0]
	movs	r3, #0
	movs	r6, #20
.L106:
	cmp	r3, r1
	beq	.L108
	ldr	r2, [r0, #8]
	mla	r2, r6, r3, r2
	ldr	r2, [r2, #4]
	cmp	r2, r5
	bne	.L107
	str	r3, [r0, #12]
.L108:
	ldr	r0, [r4]
	movs	r1, #1
	pop	{r4, r5, r6, lr}
	b	view_commit_model
.L107:
	adds	r3, r3, #1
	b	.L106
	.size	button_menu_set_selected_item, .-button_menu_set_selected_item
