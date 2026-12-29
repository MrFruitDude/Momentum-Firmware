@ Main firmware build of applications/services/gui/modules/submenu.c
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
	.file	"submenu.c"
	.text
	.section	.text.submenu_timer_callback,"ax",%progbits
	.align	1
	.global	submenu_timer_callback
	.syntax unified
	.thumb
	.thumb_func
	.type	submenu_timer_callback, %function
submenu_timer_callback:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	mov	r4, r0
	ldr	r0, [r0]
	bl	view_get_model
	movs	r3, #0
	strb	r3, [r0, #24]
	movs	r1, #1
	ldr	r0, [r4]
	pop	{r4, lr}
	b	view_commit_model
	.size	submenu_timer_callback, .-submenu_timer_callback
	.section	.text.submenu_items_on_screen,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	submenu_items_on_screen, %function
submenu_items_on_screen:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	ldrb	r3, [r0, #25]	@ zero_extendqisi2
	ldr	r0, [r0, #12]
	push	{r4, lr}
	cmp	r3, #0
	ite	eq
	moveq	r4, #4
	movne	r4, #8
	bl	furi_string_empty
	cbnz	r0, .L2
	subs	r4, r4, #1
.L2:
	mov	r0, r4
	pop	{r4, pc}
	.size	submenu_items_on_screen, .-submenu_items_on_screen
	.section	.text.submenu_process_up,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	submenu_process_up, %function
submenu_process_up:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, lr}
	mov	r5, r0
	ldr	r0, [r0]
	bl	view_get_model
	mov	r4, r0
	bl	submenu_items_on_screen
	ldr	r3, [r4, #16]
	ldr	r2, [r4]
	cbz	r3, .L7
	ldr	r2, [r4, #20]
	subs	r3, r3, #1
	cmp	r3, r2
	str	r3, [r4, #16]
	bne	.L9
	cbz	r3, .L9
	subs	r3, r3, #1
.L14:
	str	r3, [r4, #20]
.L9:
	ldr	r0, [r5]
	movs	r1, #1
	pop	{r3, r4, r5, lr}
	b	view_commit_model
.L7:
	subs	r2, r2, #1
	subs	r3, r0, #1
	cmp	r2, r3
	str	r2, [r4, #16]
	bls	.L9
	rsb	r3, r0, #1
	add	r3, r3, r2
	b	.L14
	.size	submenu_process_up, .-submenu_process_up
	.section	.text.submenu_process_down,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	submenu_process_down, %function
submenu_process_down:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, lr}
	mov	r5, r0
	ldr	r0, [r0]
	bl	view_get_model
	mov	r4, r0
	bl	submenu_items_on_screen
	ldr	r1, [r4]
	ldr	r3, [r4, #16]
	subs	r2, r1, #1
	cmp	r3, r2
	bcs	.L16
	ldr	r2, [r4, #20]
	adds	r3, r3, #1
	str	r3, [r4, #16]
	subs	r6, r0, #2
	subs	r3, r3, r2
	cmp	r3, r6
	bls	.L17
	subs	r1, r1, r0
	cmp	r2, r1
	bcs	.L17
	adds	r2, r2, #1
	str	r2, [r4, #20]
.L17:
	ldr	r0, [r5]
	movs	r1, #1
	pop	{r4, r5, r6, lr}
	b	view_commit_model
.L16:
	movs	r3, #0
	strd	r3, r3, [r4, #16]
	b	.L17
	.size	submenu_process_down, .-submenu_process_down
	.section	.text.submenu_view_input_callback,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	submenu_view_input_callback, %function
submenu_view_input_callback:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, r8, lr}
	mov	r5, r0
	ldr	r0, [r1]
	mov	r4, r1
	bl	view_get_model
	ldrb	r7, [r0, #24]	@ zero_extendqisi2
	ldr	r0, [r4]
	movs	r1, #0
	bl	view_commit_model
	ldrb	r6, [r5, #5]	@ zero_extendqisi2
	cbz	r7, .L19
	subs	r3, r6, #2
	cmp	r3, #1
	bhi	.L19
	ldr	r0, [r4]
	bl	view_get_model
	movs	r3, #0
	strb	r3, [r0, #24]
.L23:
	ldr	r0, [r4]
	movs	r1, #1
	bl	view_commit_model
.L20:
	movs	r0, #1
.L28:
	pop	{r4, r5, r6, r7, r8, pc}
.L19:
	ldrb	r3, [r5, #4]	@ zero_extendqisi2
	cmp	r3, #4
	bne	.L21
	ldr	r0, [r4]
	bl	view_get_model
	ldr	r3, [r0, #16]
	ldr	r2, [r0]
	cmp	r2, r3
	bls	.L23
	ldr	r5, [r0, #8]
	movs	r2, #24
	mla	r5, r2, r3, r5
	cmp	r5, #0
	beq	.L23
	ldrb	r3, [r5, #17]	@ zero_extendqisi2
	cbz	r3, .L24
	subs	r3, r6, #2
	cmp	r3, #1
	bhi	.L24
	movs	r7, #1
	strb	r7, [r0, #24]
	ldr	r8, [r4, #4]
	bl	furi_kernel_get_tick_frequency
	add	r1, r0, r0, lsl #1
	mov	r0, r8
	bl	furi_timer_start
.L24:
	ldr	r0, [r4]
	movs	r1, #1
	bl	view_commit_model
	ldrb	r3, [r5, #17]	@ zero_extendqisi2
	cmp	r3, #0
	bne	.L20
	ldrb	r3, [r5, #16]	@ zero_extendqisi2
	cbnz	r3, .L26
	cmp	r6, #2
	bne	.L20
	ldr	r3, [r5, #8]
	cmp	r3, #0
	beq	.L20
	ldr	r1, [r5, #4]
	ldr	r0, [r5, #12]
	blx	r3
	b	.L20
.L26:
	ldr	r3, [r5, #8]
	cmp	r3, #0
	beq	.L20
	ldr	r2, [r5, #4]
	ldr	r0, [r5, #12]
	mov	r1, r6
	blx	r3
	b	.L20
.L21:
	cmp	r6, #2
	bne	.L29
.L52:
	cbnz	r3, .L32
	mov	r0, r4
	bl	submenu_process_up
	b	.L20
.L29:
	cmp	r6, #4
	beq	.L52
.L34:
	movs	r0, #0
	b	.L28
.L32:
	cmp	r3, #1
	bne	.L34
	mov	r0, r4
	bl	submenu_process_down
	b	.L20
	.size	submenu_view_input_callback, .-submenu_view_input_callback
	.section	.text.SubmenuItemArray_push_new,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	SubmenuItemArray_push_new, %function
SubmenuItemArray_push_new:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, r6, r7, lr}
	ldrd	r3, r2, [r0]
	cmp	r3, r2
	mov	r4, r0
	bcc	.L54
	cmp	r2, #8
	mov	r3, r2
	it	cc
	movcc	r3, #8
	cmp	r2, r3, lsl #1
	lsl	r5, r3, #1
	bcc	.L55
.L57:
	bl	abort
.L55:
	ldr	r2, .L62
	cmp	r5, r2
	bhi	.L57
	movs	r1, #48
	ldr	r0, [r0, #8]
	muls	r1, r3, r1
	bl	realloc
	cmp	r0, #0
	beq	.L57
	strd	r5, r0, [r4, #4]
.L54:
	ldr	r3, [r4]
	ldr	r7, [r4, #8]
	movs	r6, #24
	muls	r6, r3, r6
	adds	r3, r3, #1
	str	r3, [r4]
	bl	furi_string_alloc
	adds	r5, r7, r6
	movs	r3, #0
	str	r0, [r7, r6]
	strd	r3, r3, [r5, #4]
	str	r3, [r5, #12]
	strb	r3, [r5, #17]
	bl	furi_string_alloc
	str	r0, [r5, #20]
	mov	r0, r5
	pop	{r3, r4, r5, r6, r7, pc}
.L63:
	.align	2
.L62:
	.word	178956970
	.size	SubmenuItemArray_push_new, .-SubmenuItemArray_push_new
	.section	.text.SubmenuItemArray_reset,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	SubmenuItemArray_reset, %function
SubmenuItemArray_reset:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, r6, r7, lr}
	mov	r4, r0
	movs	r5, #0
	movs	r6, #24
.L65:
	ldr	r3, [r4]
	cmp	r3, r5
	bhi	.L66
	movs	r3, #0
	str	r3, [r4]
	pop	{r3, r4, r5, r6, r7, pc}
.L66:
	ldr	r2, [r4, #8]
	mul	r3, r6, r5
	adds	r7, r2, r3
	ldr	r0, [r2, r3]
	bl	furi_string_free
	ldr	r0, [r7, #20]
	bl	furi_string_free
	adds	r5, r5, #1
	b	.L65
	.size	SubmenuItemArray_reset, .-SubmenuItemArray_reset
	.section	.text.submenu_view_draw_callback,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	submenu_view_draw_callback, %function
submenu_view_draw_callback:
	@ args = 0, pretend = 0, frame = 8
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, r8, r9, r10, fp, lr}
	sub	sp, sp, #20
	mov	r5, r1
	mov	r4, r0
	bl	canvas_width
	sub	r8, r0, #5
	mov	r0, r4
	bl	canvas_clear
	ldr	r0, [r5, #12]
	bl	furi_string_empty
	uxtb	r8, r8
	mov	r1, r0
	cbnz	r0, .L68
	mov	r0, r4
	bl	canvas_set_font
	ldr	r0, [r5, #12]
	bl	furi_string_get_cstr
	movs	r2, #11
	mov	r3, r0
	movs	r1, #4
	mov	r0, r4
	bl	canvas_draw_str
.L68:
	movs	r1, #1
	mov	r0, r4
	bl	canvas_set_font
	mov	r9, #0
	mov	fp, #24
.L69:
	ldr	r2, [r5]
	cmp	r9, r2
	bcc	.L75
	ldr	r1, [r5, #16]
	mov	r0, r4
	bl	elements_scrollbar
	ldrb	r3, [r5, #24]	@ zero_extendqisi2
	cmp	r3, #0
	beq	.L67
	mov	r0, r4
	bl	canvas_width
	sub	r7, r0, #14
	mov	r0, r4
	bl	canvas_height
	sub	r6, r0, #14
	uxtb	r6, r6
	movs	r1, #0
	mov	r0, r4
	bl	canvas_set_color
	uxtb	r7, r7
	movs	r2, #9
	subs	r3, r6, #4
	mov	r1, r2
	str	r3, [sp]
	mov	r0, r4
	subs	r3, r7, #4
	bl	canvas_draw_box
	movs	r1, #1
	mov	r0, r4
	bl	canvas_set_color
	mov	r0, r4
	bl	canvas_height
	ldr	r3, .L82
	sub	r2, r0, #51
	movs	r1, #9
	mov	r0, r4
	bl	canvas_draw_icon
	movs	r2, #7
	movs	r3, #3
	strd	r6, r3, [sp]
	mov	r1, r2
	mov	r3, r7
	mov	r0, r4
	bl	canvas_draw_rframe
	subs	r6, r6, #2
	movs	r2, #8
	movs	r3, #2
	str	r6, [sp]
	mov	r1, r2
	str	r3, [sp, #4]
	mov	r0, r4
	subs	r3, r7, #2
	bl	canvas_draw_rframe
	ldrb	r3, [r5, #25]	@ zero_extendqisi2
	ldr	r2, [r5, #16]
	cmp	r3, #0
	ldr	r3, [r5, #8]
	mov	r1, #24
	mla	r3, r1, r2, r3
	it	ne
	movne	r6, #32
	ldr	r0, [r3, #20]
	itet	eq
	moveq	r6, #84
	movne	r7, #42
	moveq	r7, #32
	bl	furi_string_get_cstr
	movs	r3, #4
	str	r0, [sp, #4]
	str	r3, [sp]
	mov	r2, r7
	mov	r1, r6
	mov	r0, r4
	bl	elements_multiline_text_aligned
.L67:
	add	sp, sp, #20
	@ sp needed
	pop	{r4, r5, r6, r7, r8, r9, r10, fp, pc}
.L75:
	mov	r0, r5
	ldr	r7, [r5, #20]
	bl	submenu_items_on_screen
	sub	r7, r9, r7
	mov	r10, r0
	ldr	r0, [r5, #12]
	bl	furi_string_empty
	cmp	r7, r10
	bcs	.L70
	ldr	r3, [r5, #8]
	mul	r10, fp, r9
	add	r3, r3, r10
	eor	r6, r0, #1
	ldrb	r3, [r3, #17]	@ zero_extendqisi2
	str	r3, [sp, #12]
	ldr	r3, [r5, #16]
	lsls	r6, r6, #4
	cmp	r3, r9
	uxtb	r6, r6
	lsl	r7, r7, #4
	mov	r1, #1
	mov	r0, r4
	bne	.L71
	bl	canvas_set_color
	movs	r3, #14
	adds	r2, r7, #1
	str	r3, [sp]
	movs	r1, #0
	mov	r0, r4
	mov	r3, r8
	add	r2, r2, r6
	bl	elements_slightly_rounded_box
	movs	r1, #0
	mov	r0, r4
.L71:
	bl	canvas_set_color
	ldr	r3, [sp, #12]
	cbnz	r3, .L73
	ldr	r3, [r5, #8]
	ldr	r0, [r3, r10]
	bl	furi_string_alloc_set
	movs	r2, #11
	mov	r10, r0
.L74:
	sub	r2, r8, r2
	mov	r1, r10
	mov	r0, r4
	bl	elements_string_fit_width
	mov	r0, r10
	bl	furi_string_get_cstr
	add	r2, r7, #12
	mov	r3, r0
	add	r2, r2, r6
	mov	r0, r4
	movs	r1, #6
	bl	canvas_draw_str
	mov	r0, r10
	bl	furi_string_free
.L70:
	add	r9, r9, #1
	b	.L69
.L73:
	adds	r2, r7, #4
	add	r2, r2, r6
	ldr	r3, .L82+4
	sub	r1, r8, #10
	mov	r0, r4
	bl	canvas_draw_icon
	ldr	r3, [r5, #8]
	ldr	r0, [r3, r10]
	bl	furi_string_alloc_set
	movs	r2, #21
	mov	r10, r0
	b	.L74
.L83:
	.align	2
.L82:
	.word	I_WarningDolphin_45x42
	.word	I_Lock_7x8
	.size	submenu_view_draw_callback, .-submenu_view_draw_callback
	.section	.text.submenu_alloc,"ax",%progbits
	.align	1
	.global	submenu_alloc
	.syntax unified
	.thumb
	.thumb_func
	.type	submenu_alloc, %function
submenu_alloc:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, lr}
	movs	r0, #8
	bl	malloc
	mov	r4, r0
	bl	view_alloc
	mov	r1, r4
	str	r0, [r4]
	bl	view_set_context
	movs	r2, #28
	ldr	r0, [r4]
	movs	r1, #2
	bl	view_allocate_model
	ldr	r0, [r4]
	ldr	r1, .L85
	bl	view_set_draw_callback
	ldr	r0, [r4]
	ldr	r1, .L85+4
	bl	view_set_input_callback
	mov	r2, r4
	movs	r1, #0
	ldr	r0, .L85+8
	bl	furi_timer_alloc
	str	r0, [r4, #4]
	ldr	r0, [r4]
	bl	view_get_model
	movs	r3, #0
	strd	r3, r3, [r0]
	strd	r3, r3, [r0, #16]
	str	r3, [r0, #8]
	mov	r5, r0
	bl	furi_string_alloc
	movs	r1, #1
	str	r0, [r5, #12]
	ldr	r0, [r4]
	bl	view_commit_model
	mov	r0, r4
	pop	{r3, r4, r5, pc}
.L86:
	.align	2
.L85:
	.word	submenu_view_draw_callback
	.word	submenu_view_input_callback
	.word	submenu_timer_callback
	.size	submenu_alloc, .-submenu_alloc
	.section	.text.submenu_free,"ax",%progbits
	.align	1
	.global	submenu_free
	.syntax unified
	.thumb
	.thumb_func
	.type	submenu_free, %function
submenu_free:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, lr}
	mov	r4, r0
	cbnz	r0, .L88
	mov	ip, #2
	.syntax unified
	sukima682:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L88:
	ldr	r0, [r0]
	bl	view_get_model
	mov	r5, r0
	ldr	r0, [r0, #12]
	bl	furi_string_free
	mov	r0, r5
	bl	SubmenuItemArray_reset
	ldr	r0, [r5, #8]
	bl	free
	movs	r3, #0
	movs	r1, #1
	strd	r1, r3, [r5, #4]
	ldr	r0, [r4]
	bl	view_commit_model
	ldr	r0, [r4, #4]
	bl	furi_timer_stop
	ldr	r0, [r4, #4]
	bl	furi_timer_free
	ldr	r0, [r4]
	bl	view_free
	mov	r0, r4
	pop	{r3, r4, r5, lr}
	b	free
	.size	submenu_free, .-submenu_free
	.section	.text.submenu_get_view,"ax",%progbits
	.align	1
	.global	submenu_get_view
	.syntax unified
	.thumb
	.thumb_func
	.type	submenu_get_view, %function
submenu_get_view:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, lr}
	cbnz	r0, .L90
	mov	ip, #2
	.syntax unified
	sukima722:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L90:
	ldr	r0, [r0]
	pop	{r3, pc}
	.size	submenu_get_view, .-submenu_get_view
	.section	.text.submenu_add_lockable_item,"ax",%progbits
	.align	1
	.global	submenu_add_lockable_item
	.syntax unified
	.thumb
	.thumb_func
	.type	submenu_add_lockable_item, %function
submenu_add_lockable_item:
	@ args = 12, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, r6, r7, r8, r9, r10, fp, lr}
	ldr	fp, [sp, #40]
	ldrb	r7, [sp, #44]	@ zero_extendqisi2
	ldr	r10, [sp, #48]
	mov	r5, r0
	mov	r9, r2
	mov	r8, r3
	mov	r6, r1
	cbnz	r1, .L92
.L103:
	mov	ip, #2
	.syntax unified
	sukima751:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L92:
	cmp	r0, #0
	beq	.L103
	cbz	r7, .L94
	cmp	r10, #0
	beq	.L103
.L94:
	ldr	r0, [r5]
	bl	view_get_model
	bl	SubmenuItemArray_push_new
	mov	r1, r6
	mov	r4, r0
	ldr	r0, [r0]
	bl	furi_string_set_str
	movs	r3, #0
	strd	r9, r8, [r4, #4]
	str	fp, [r4, #12]
	strb	r3, [r4, #16]
	strb	r7, [r4, #17]
	cbz	r7, .L95
	ldr	r0, [r4, #20]
	mov	r1, r10
	bl	furi_string_set_str
.L95:
	ldr	r0, [r5]
	movs	r1, #1
	pop	{r3, r4, r5, r6, r7, r8, r9, r10, fp, lr}
	b	view_commit_model
	.size	submenu_add_lockable_item, .-submenu_add_lockable_item
	.section	.text.submenu_add_item,"ax",%progbits
	.align	1
	.global	submenu_add_item
	.syntax unified
	.thumb
	.thumb_func
	.type	submenu_add_item, %function
submenu_add_item:
	@ args = 4, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r2, r3, r4, lr}
	movs	r4, #0
	strd	r4, r4, [sp, #4]
	ldr	r4, [sp, #24]
	str	r4, [sp]
	bl	submenu_add_lockable_item
	add	sp, sp, #16
	@ sp needed
	pop	{r4, pc}
	.size	submenu_add_item, .-submenu_add_item
	.section	.text.submenu_add_item_ex,"ax",%progbits
	.align	1
	.global	submenu_add_item_ex
	.syntax unified
	.thumb
	.thumb_func
	.type	submenu_add_item_ex, %function
submenu_add_item_ex:
	@ args = 4, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, r6, r7, r8, r9, lr}
	ldr	r9, [sp, #32]
	mov	r5, r0
	mov	r8, r2
	mov	r7, r3
	mov	r6, r1
	cbnz	r1, .L106
.L108:
	mov	ip, #2
	.syntax unified
	sukima825:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L106:
	cmp	r0, #0
	beq	.L108
	ldr	r0, [r0]
	bl	view_get_model
	bl	SubmenuItemArray_push_new
	mov	r1, r6
	mov	r4, r0
	ldr	r0, [r0]
	bl	furi_string_set_str
	movs	r1, #1
	strd	r8, r7, [r4, #4]
	ldr	r0, [r5]
	str	r9, [r4, #12]
	strb	r1, [r4, #16]
	pop	{r3, r4, r5, r6, r7, r8, r9, lr}
	b	view_commit_model
	.size	submenu_add_item_ex, .-submenu_add_item_ex
	.section	.text.submenu_change_item_label,"ax",%progbits
	.align	1
	.global	submenu_change_item_label
	.syntax unified
	.thumb
	.thumb_func
	.type	submenu_change_item_label, %function
submenu_change_item_label:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, r6, r7, lr}
	mov	r6, r1
	mov	r5, r2
	mov	r4, r0
	cbnz	r0, .L110
.L116:
	mov	ip, #2
	.syntax unified
	sukima863:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L110:
	cmp	r2, #0
	beq	.L116
	ldr	r0, [r0]
	bl	view_get_model
	ldr	r1, [r0]
	movs	r3, #0
	mov	ip, #24
.L112:
	cmp	r1, r3
	beq	.L113
	ldr	r7, [r0, #8]
	mul	r2, ip, r3
	add	lr, r7, r2
	adds	r3, r3, #1
	ldr	lr, [lr, #4]
	cmp	lr, r6
	bne	.L112
	ldr	r0, [r7, r2]
	mov	r1, r5
	bl	furi_string_set_str
.L113:
	ldr	r0, [r4]
	movs	r1, #1
	pop	{r3, r4, r5, r6, r7, lr}
	b	view_commit_model
	.size	submenu_change_item_label, .-submenu_change_item_label
	.section	.text.submenu_remove_item,"ax",%progbits
	.align	1
	.global	submenu_remove_item
	.syntax unified
	.thumb
	.thumb_func
	.type	submenu_remove_item, %function
submenu_remove_item:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, r8, r9, r10, lr}
	mov	r8, r1
	mov	r5, r0
	cbnz	r0, .L118
	mov	ip, #2
	.syntax unified
	sukima912:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L118:
	ldr	r0, [r0]
	bl	view_get_model
	ldr	r1, [r0]
	mov	r4, r0
	movs	r6, #0
	mov	r9, #24
.L119:
	cmp	r1, r6
	beq	.L120
	ldr	r2, [r4, #8]
	mul	r7, r9, r6
	add	r10, r2, r7
	adds	r0, r6, #1
	ldr	r3, [r10, #4]
	cmp	r3, r8
	bne	.L122
	ldr	r0, [r2, r7]
	bl	furi_string_free
	ldr	r0, [r10, #20]
	bl	furi_string_free
	ldr	r2, [r4]
	ldr	r0, [r4, #8]
	subs	r2, r2, r6
	mul	r2, r9, r2
	add	r1, r7, #24
	add	r1, r1, r0
	subs	r2, r2, #24
	add	r0, r0, r7
	bl	memmove
	ldr	r3, [r4]
	subs	r3, r3, #1
	str	r3, [r4]
.L120:
	ldr	r0, [r5]
	movs	r1, #1
	pop	{r4, r5, r6, r7, r8, r9, r10, lr}
	b	view_commit_model
.L122:
	mov	r6, r0
	b	.L119
	.size	submenu_remove_item, .-submenu_remove_item
	.section	.text.submenu_reset,"ax",%progbits
	.align	1
	.global	submenu_reset
	.syntax unified
	.thumb
	.thumb_func
	.type	submenu_reset, %function
submenu_reset:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, lr}
	mov	r4, r0
	cbnz	r0, .L124
	mov	ip, #2
	.syntax unified
	sukima979:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L124:
	movs	r1, #0
	ldr	r0, [r0]
	bl	view_set_orientation
	ldr	r0, [r4]
	bl	view_get_model
	mov	r5, r0
	bl	SubmenuItemArray_reset
	movs	r3, #0
	ldr	r0, [r5, #12]
	strb	r3, [r5, #25]
	strd	r3, r3, [r5, #16]
	bl	furi_string_reset
	ldr	r0, [r4]
	movs	r1, #1
	pop	{r3, r4, r5, lr}
	b	view_commit_model
	.size	submenu_reset, .-submenu_reset
	.section	.text.submenu_get_selected_item,"ax",%progbits
	.align	1
	.global	submenu_get_selected_item
	.syntax unified
	.thumb
	.thumb_func
	.type	submenu_get_selected_item, %function
submenu_get_selected_item:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, lr}
	mov	r4, r0
	cbnz	r0, .L126
	mov	ip, #2
	.syntax unified
	sukima1013:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L126:
	ldr	r0, [r0]
	bl	view_get_model
	ldr	r3, [r0]
	ldr	r2, [r0, #16]
	cmp	r2, r3
	it	cc
	ldrcc	r3, [r0, #8]
	ldr	r0, [r4]
	ittet	cc
	movcc	r1, #24
	mlacc	r3, r1, r2, r3
	movcs	r5, #0
	ldrcc	r5, [r3, #4]
	movs	r1, #0
	bl	view_commit_model
	mov	r0, r5
	pop	{r3, r4, r5, pc}
	.size	submenu_get_selected_item, .-submenu_get_selected_item
	.section	.text.submenu_set_selected_item,"ax",%progbits
	.align	1
	.global	submenu_set_selected_item
	.syntax unified
	.thumb
	.thumb_func
	.type	submenu_set_selected_item, %function
submenu_set_selected_item:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, r6, r7, lr}
	mov	r7, r1
	mov	r6, r0
	cbnz	r0, .L130
	mov	ip, #2
	.syntax unified
	sukima1049:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L130:
	ldr	r0, [r0]
	bl	view_get_model
	ldr	r5, [r0]
	mov	r4, r0
	movs	r3, #0
	movs	r1, #24
.L131:
	cmp	r3, r5
	bne	.L133
.L137:
	movs	r3, #0
.L138:
	mov	r2, r3
	b	.L134
.L133:
	ldr	r2, [r4, #8]
	mla	r2, r1, r3, r2
	ldr	r2, [r2, #4]
	cmp	r2, r7
	beq	.L132
	adds	r3, r3, #1
	b	.L131
.L132:
	cmp	r3, r5
	bcs	.L137
	cmp	r3, #0
	beq	.L138
	subs	r2, r3, #1
.L134:
	strd	r3, r2, [r4, #16]
	mov	r0, r4
	bl	submenu_items_on_screen
	cmp	r0, r5
	bcc	.L135
	movs	r3, #0
	str	r3, [r4, #20]
.L136:
	ldr	r0, [r6]
	movs	r1, #1
	pop	{r3, r4, r5, r6, r7, lr}
	b	view_commit_model
.L135:
	ldr	r3, [r4, #20]
	subs	r5, r5, r0
	cmp	r3, r5
	it	hi
	strhi	r5, [r4, #20]
	b	.L136
	.size	submenu_set_selected_item, .-submenu_set_selected_item
	.section	.text.submenu_set_header,"ax",%progbits
	.align	1
	.global	submenu_set_header
	.syntax unified
	.thumb
	.thumb_func
	.type	submenu_set_header, %function
submenu_set_header:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, lr}
	mov	r5, r1
	mov	r4, r0
	cbnz	r0, .L140
	mov	ip, #2
	.syntax unified
	sukima1131:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L140:
	ldr	r0, [r0]
	bl	view_get_model
	cbnz	r5, .L141
	ldr	r0, [r0, #12]
	bl	furi_string_reset
.L142:
	ldr	r0, [r4]
	movs	r1, #1
	pop	{r3, r4, r5, lr}
	b	view_commit_model
.L141:
	ldr	r0, [r0, #12]
	mov	r1, r5
	bl	furi_string_set_str
	b	.L142
	.size	submenu_set_header, .-submenu_set_header
	.section	.text.submenu_set_orientation,"ax",%progbits
	.align	1
	.global	submenu_set_orientation
	.syntax unified
	.thumb
	.thumb_func
	.type	submenu_set_orientation, %function
submenu_set_orientation:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, r6, r7, lr}
	mov	r5, r1
	mov	r6, r0
	cbnz	r0, .L144
	mov	ip, #2
	.syntax unified
	sukima1170:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L144:
	ldr	r0, [r0]
	bl	view_set_orientation
	ldr	r0, [r6]
	bl	view_get_model
	subs	r5, r5, #2
	cmp	r5, #1
	ite	hi
	movhi	r5, #0
	movls	r5, #1
	ldr	r7, [r0]
	strb	r5, [r0, #25]
	ldr	r5, [r0, #16]
	mov	r4, r0
	bl	submenu_items_on_screen
	cmp	r5, r7
	bcs	.L148
	cbz	r5, .L149
	subs	r3, r5, #1
.L145:
	cmp	r7, r0
	strd	r5, r3, [r4, #16]
	bhi	.L146
	movs	r3, #0
	str	r3, [r4, #20]
.L147:
	ldr	r0, [r6]
	movs	r1, #1
	pop	{r3, r4, r5, r6, r7, lr}
	b	view_commit_model
.L148:
	movs	r5, #0
.L149:
	mov	r3, r5
	b	.L145
.L146:
	subs	r7, r7, r0
	cmp	r3, r7
	it	hi
	strhi	r7, [r4, #20]
	b	.L147
	.size	submenu_set_orientation, .-submenu_set_orientation
