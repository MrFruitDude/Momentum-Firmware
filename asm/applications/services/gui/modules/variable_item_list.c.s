@ Main firmware build of applications/services/gui/modules/variable_item_list.c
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
	.file	"variable_item_list.c"
	.text
	.section	.text.variable_item_list_locked_timer_callback,"ax",%progbits
	.align	1
	.global	variable_item_list_locked_timer_callback
	.syntax unified
	.thumb
	.thumb_func
	.type	variable_item_list_locked_timer_callback, %function
variable_item_list_locked_timer_callback:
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
	.size	variable_item_list_locked_timer_callback, .-variable_item_list_locked_timer_callback
	.section	.text.variable_item_list_scroll_timer_callback,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	variable_item_list_scroll_timer_callback, %function
variable_item_list_scroll_timer_callback:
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
	.size	variable_item_list_scroll_timer_callback, .-variable_item_list_scroll_timer_callback
	.section	.text.variable_item_list_items_on_screen.isra.0,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	variable_item_list_items_on_screen.isra.0, %function
variable_item_list_items_on_screen.isra.0:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, lr}
	bl	furi_string_empty
	adds	r0, r0, #3
	pop	{r3, pc}
	.size	variable_item_list_items_on_screen.isra.0, .-variable_item_list_items_on_screen.isra.0
	.section	.rodata.variable_item_list_draw_callback.str1.1,"aMS",%progbits,1
.LC0:
	.ascii	"<\000"
.LC1:
	.ascii	">\000"
	.section	.text.variable_item_list_draw_callback,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	variable_item_list_draw_callback, %function
variable_item_list_draw_callback:
	@ args = 0, pretend = 0, frame = 16
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, r8, r9, r10, fp, lr}
	sub	sp, sp, #36
	mov	r5, r1
	mov	r4, r0
	bl	canvas_width
	subs	r0, r0, #5
	uxtb	r3, r0
	mov	r0, r4
	str	r3, [sp, #24]
	bl	canvas_clear
	ldr	r0, [r5, #16]
	bl	furi_string_empty
	mov	r1, r0
	cbnz	r0, .L5
	mov	r0, r4
	bl	canvas_set_font
	ldr	r0, [r5, #16]
	bl	furi_string_get_cstr
	movs	r2, #11
	mov	r3, r0
	movs	r1, #4
	mov	r0, r4
	bl	canvas_draw_str
.L5:
	movs	r1, #1
	mov	r0, r4
	bl	canvas_set_font
	mov	r9, #0
.L6:
	ldr	r2, [r5]
	cmp	r2, r9
	uxtb	r10, r9
	bhi	.L19
	ldrb	r1, [r5, #12]	@ zero_extendqisi2
	mov	r0, r4
	bl	elements_scrollbar
	ldrb	r3, [r5, #24]	@ zero_extendqisi2
	cmp	r3, #0
	beq	.L4
	ldr	r3, .L37
	ldrb	r3, [r3, #77]	@ zero_extendqisi2
	cbz	r3, .L21
	mov	r0, r4
	bl	canvas_draw_overlay
.L21:
	movs	r1, #0
	mov	r0, r4
	movs	r6, #48
	bl	canvas_set_color
	movs	r3, #110
	movs	r2, #10
	movs	r1, #8
	mov	r0, r4
	str	r6, [sp]
	bl	canvas_draw_box
	movs	r1, #1
	mov	r0, r4
	bl	canvas_set_color
	ldr	r3, .L37+4
	movs	r2, #14
	movs	r1, #10
	mov	r0, r4
	bl	canvas_draw_icon
	movs	r3, #50
	movs	r2, #3
	strd	r3, r2, [sp]
	movs	r2, #8
	mov	r1, r2
	movs	r3, #112
	mov	r0, r4
	bl	canvas_draw_rframe
	movs	r2, #9
	movs	r3, #2
	mov	r1, r2
	strd	r6, r3, [sp]
	mov	r0, r4
	movs	r3, #110
	bl	canvas_draw_rframe
	ldrb	r2, [r5, #12]	@ zero_extendqisi2
	ldr	r3, [r5, #8]
	add	r3, r3, r2, lsl #5
	ldr	r0, [r3, #28]
	bl	furi_string_get_cstr
	movs	r3, #4
	str	r0, [sp, #4]
	str	r3, [sp]
	movs	r2, #32
	movs	r1, #84
	mov	r0, r4
	bl	elements_multiline_text_aligned
.L4:
	add	sp, sp, #36
	@ sp needed
	pop	{r4, r5, r6, r7, r8, r9, r10, fp, pc}
.L19:
	ldr	r0, [r5, #16]
	ldrb	r7, [r5, #13]	@ zero_extendqisi2
	bl	variable_item_list_items_on_screen.isra.0
	sub	r7, r10, r7
	mov	r6, r0
	uxtb	r7, r7
	ldr	r0, [r5, #16]
	uxtb	r6, r6
	bl	furi_string_empty
	cmp	r7, r6
	bcs	.L8
	lsl	r3, r9, #5
	eor	r0, r0, #1
	lsls	r7, r7, #4
	add	r7, r7, r0, lsl #4
	str	r3, [sp, #28]
	ldrb	r3, [r5, #12]	@ zero_extendqisi2
	ldr	fp, [r5, #8]
	uxtb	r7, r7
	add	r8, r7, #12
	cmp	r3, r10
	add	r6, fp, r9, lsl #5
	uxtb	r8, r8
	mov	r1, #1
	mov	r0, r4
	bne	.L9
	bl	canvas_set_color
	movs	r3, #14
	str	r3, [sp]
	adds	r2, r7, #1
	ldr	r3, [sp, #24]
	movs	r1, #0
	mov	r0, r4
	bl	elements_slightly_rounded_box
	movs	r1, #0
	mov	r0, r4
	bl	canvas_set_color
	ldr	r3, [r5, #20]
	cmp	r3, #0
	bne	.L10
.L12:
	movs	r3, #0
.L36:
	str	r3, [sp, #20]
	ldrb	r3, [r6, #24]	@ zero_extendqisi2
	cmp	r3, #0
	bne	.L22
	ldrb	r3, [r6, #4]	@ zero_extendqisi2
	ldr	r0, [r6, #8]
	cbz	r3, .L14
.L15:
	ldr	r0, [r6, #8]
	bl	furi_string_size
	cmp	r0, #4
	itete	cc
	movcc	r3, #71
	movcs	r3, #66
	movcc	r7, #80
	movcs	r7, #73
.L13:
	ldrb	r2, [r5, #12]	@ zero_extendqisi2
	subs	r2, r2, r10
	it	ne
	movne	r2, #1
	str	r2, [sp, #8]
	ldr	r2, [sp, #20]
	str	r2, [sp, #4]
	ldr	r2, [sp, #28]
	ldr	r2, [fp, r2]
	str	r2, [sp]
	movs	r1, #6
	mov	r2, r8
	mov	r0, r4
	bl	elements_scrollable_text_line
	ldrb	r3, [r6, #24]	@ zero_extendqisi2
	cbz	r3, .L16
	ldr	r3, .L37+8
	sub	r2, r8, #8
	mov	r1, r7
	mov	r0, r4
	bl	canvas_draw_icon
.L8:
	add	r9, r9, #1
	b	.L6
.L10:
	subs	r3, r3, #1
	b	.L36
.L9:
	bl	canvas_set_color
	b	.L12
.L14:
	bl	furi_string_empty
	cmp	r0, #0
	beq	.L15
	movs	r3, #109
	movs	r7, #73
	b	.L13
.L22:
	movs	r3, #100
	movs	r7, #110
	b	.L13
.L16:
	ldrb	r3, [r6, #4]	@ zero_extendqisi2
	cbz	r3, .L17
	ldr	r3, .L37+12
	mov	r2, r8
	mov	r1, r7
	mov	r0, r4
	bl	canvas_draw_str
.L17:
	movs	r3, #0
	movs	r0, #1
	strd	r3, r0, [sp, #8]
	ldr	r3, [sp, #20]
	str	r3, [sp, #4]
	add	r1, r7, #115
	ldr	r3, [r6, #8]
	str	r3, [sp]
	asrs	r1, r1, #1
	movs	r3, #37
	mov	r2, r8
	adds	r1, r1, #1
	mov	r0, r4
	bl	elements_scrollable_text_line_centered
	ldrb	r3, [r6, #12]	@ zero_extendqisi2
	ldrb	r2, [r6, #4]	@ zero_extendqisi2
	subs	r3, r3, #1
	cmp	r2, r3
	bge	.L8
	ldr	r3, .L37+16
	mov	r2, r8
	movs	r1, #115
	mov	r0, r4
	bl	canvas_draw_str
	b	.L8
.L38:
	.align	2
.L37:
	.word	momentum_settings
	.word	I_WarningDolphin_45x42
	.word	I_Lock_7x8
	.word	.LC0
	.word	.LC1
	.size	variable_item_list_draw_callback, .-variable_item_list_draw_callback
	.section	.text.variable_item_list_process_down,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	variable_item_list_process_down, %function
variable_item_list_process_down:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, lr}
	mov	r5, r0
	ldr	r0, [r0]
	bl	view_get_model
	mov	r4, r0
	ldr	r0, [r0, #16]
	bl	variable_item_list_items_on_screen.isra.0
	ldr	r6, [r4]
	ldrb	r3, [r4, #12]	@ zero_extendqisi2
	subs	r2, r6, #1
	cmp	r3, r2
	bcs	.L40
	ldrb	r1, [r4, #13]	@ zero_extendqisi2
	adds	r3, r3, #1
	uxtb	r3, r3
	uxtb	r2, r0
	strb	r3, [r4, #12]
	subs	r0, r2, #1
	subs	r3, r3, r1
	cmp	r0, r3
	bgt	.L41
	subs	r6, r6, r2
	cmp	r1, r6
	bcs	.L41
	adds	r1, r1, #1
	strb	r1, [r4, #13]
.L41:
	movs	r3, #0
	ldr	r0, [r5]
	str	r3, [r4, #20]
	movs	r1, #1
	pop	{r4, r5, r6, lr}
	b	view_commit_model
.L40:
	movs	r3, #0
	strh	r3, [r4, #12]	@ movhi
	b	.L41
	.size	variable_item_list_process_down, .-variable_item_list_process_down
	.section	.text.variable_item_list_process_up,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	variable_item_list_process_up, %function
variable_item_list_process_up:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, lr}
	mov	r5, r0
	ldr	r0, [r0]
	bl	view_get_model
	mov	r4, r0
	ldr	r0, [r0, #16]
	bl	variable_item_list_items_on_screen.isra.0
	ldrb	r3, [r4, #12]	@ zero_extendqisi2
	cbz	r3, .L43
	ldrb	r2, [r4, #13]	@ zero_extendqisi2
	subs	r3, r3, #1
	uxtb	r3, r3
	cmp	r3, r2
	strb	r3, [r4, #12]
	bne	.L45
	cbz	r3, .L45
	subs	r3, r3, #1
.L50:
	strb	r3, [r4, #13]
.L45:
	movs	r3, #0
	ldr	r0, [r5]
	str	r3, [r4, #20]
	movs	r1, #1
	pop	{r3, r4, r5, lr}
	b	view_commit_model
.L43:
	ldr	r3, [r4]
	subs	r3, r3, #1
	uxtb	r3, r3
	uxtb	r0, r0
	cmp	r3, r0
	strb	r3, [r4, #12]
	bcc	.L45
	rsb	r0, r0, #1
	add	r3, r3, r0
	b	.L50
	.size	variable_item_list_process_up, .-variable_item_list_process_up
	.section	.text.variable_item_list_set_selected_item,"ax",%progbits
	.align	1
	.global	variable_item_list_set_selected_item
	.syntax unified
	.thumb
	.thumb_func
	.type	variable_item_list_set_selected_item, %function
variable_item_list_set_selected_item:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, r6, r7, lr}
	mov	r5, r1
	mov	r7, r0
	cbnz	r0, .L52
	mov	ip, #2
	.syntax unified
	sukima466:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L52:
	ldr	r0, [r0]
	bl	view_get_model
	ldr	r6, [r0]
	mov	r4, r0
	ldr	r0, [r0, #16]
	bl	variable_item_list_items_on_screen.isra.0
	cmp	r5, r6
	bcs	.L56
	cbz	r5, .L57
	subs	r3, r5, #1
	uxtb	r3, r3
.L53:
	strb	r3, [r4, #13]
	uxtb	r3, r0
	cmp	r3, r6
	strb	r5, [r4, #12]
	bcc	.L54
	movs	r3, #0
	strb	r3, [r4, #13]
.L55:
	ldr	r0, [r7]
	movs	r1, #1
	pop	{r3, r4, r5, r6, r7, lr}
	b	view_commit_model
.L56:
	movs	r5, #0
.L57:
	mov	r3, r5
	b	.L53
.L54:
	subs	r6, r6, r3
	ldrb	r3, [r4, #13]	@ zero_extendqisi2
	cmp	r3, r6
	it	hi
	strbhi	r6, [r4, #13]
	b	.L55
	.size	variable_item_list_set_selected_item, .-variable_item_list_set_selected_item
	.section	.text.variable_item_list_get_selected_item_index,"ax",%progbits
	.align	1
	.global	variable_item_list_get_selected_item_index
	.syntax unified
	.thumb
	.thumb_func
	.type	variable_item_list_get_selected_item_index, %function
variable_item_list_get_selected_item_index:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, lr}
	mov	r4, r0
	cbnz	r0, .L59
	mov	ip, #2
	.syntax unified
	sukima530:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L59:
	ldr	r0, [r0]
	bl	view_get_model
	ldrb	r5, [r0, #12]	@ zero_extendqisi2
	ldr	r0, [r4]
	movs	r1, #0
	bl	view_commit_model
	mov	r0, r5
	pop	{r3, r4, r5, pc}
	.size	variable_item_list_get_selected_item_index, .-variable_item_list_get_selected_item_index
	.section	.text.variable_item_list_set_header,"ax",%progbits
	.align	1
	.global	variable_item_list_set_header
	.syntax unified
	.thumb
	.thumb_func
	.type	variable_item_list_set_header, %function
variable_item_list_set_header:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, lr}
	mov	r5, r1
	mov	r4, r0
	cbnz	r0, .L61
	mov	ip, #2
	.syntax unified
	sukima559:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L61:
	ldr	r0, [r0]
	bl	view_get_model
	cbnz	r5, .L62
	ldr	r0, [r0, #16]
	bl	furi_string_reset
.L63:
	ldr	r0, [r4]
	movs	r1, #1
	pop	{r3, r4, r5, lr}
	b	view_commit_model
.L62:
	ldr	r0, [r0, #16]
	mov	r1, r5
	bl	furi_string_set_str
	b	.L63
	.size	variable_item_list_set_header, .-variable_item_list_set_header
	.section	.text.variable_item_list_get_selected_item,"ax",%progbits
	.align	1
	.global	variable_item_list_get_selected_item
	.syntax unified
	.thumb
	.thumb_func
	.type	variable_item_list_get_selected_item, %function
variable_item_list_get_selected_item:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	ldr	r2, [r0]
	movs	r3, #0
.L65:
	cmp	r2, r3
	bne	.L67
.L68:
	ldr	r0, [r0, #8]
	add	r0, r0, r3, lsl #5
	pop	{r4, pc}
.L67:
	ldrb	r4, [r0, #12]	@ zero_extendqisi2
	uxtb	r1, r3
	cmp	r4, r1
	beq	.L68
	adds	r3, r3, #1
	b	.L65
	.size	variable_item_list_get_selected_item, .-variable_item_list_get_selected_item
	.section	.text.variable_item_list_process_left,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	variable_item_list_process_left, %function
variable_item_list_process_left:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, lr}
	mov	r4, r0
	ldr	r0, [r0]
	bl	view_get_model
	mov	r5, r0
	bl	variable_item_list_get_selected_item
	ldrb	r1, [r0, #24]	@ zero_extendqisi2
	cbz	r1, .L71
	movs	r3, #1
	strb	r3, [r5, #24]
	ldr	r5, [r4, #16]
	bl	furi_kernel_get_tick_frequency
	add	r1, r0, r0, lsl #1
	mov	r0, r5
	bl	furi_timer_start
.L72:
	ldr	r0, [r4]
	movs	r1, #1
	pop	{r3, r4, r5, lr}
	b	view_commit_model
.L71:
	ldrb	r2, [r0, #4]	@ zero_extendqisi2
	cmp	r2, #0
	beq	.L72
	ldr	r3, [r0, #16]
	subs	r2, r2, #1
	strb	r2, [r0, #4]
	str	r1, [r5, #20]
	cmp	r3, #0
	beq	.L72
	blx	r3
	b	.L72
	.size	variable_item_list_process_left, .-variable_item_list_process_left
	.section	.text.variable_item_list_process_right,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	variable_item_list_process_right, %function
variable_item_list_process_right:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, lr}
	mov	r4, r0
	ldr	r0, [r0]
	bl	view_get_model
	mov	r5, r0
	bl	variable_item_list_get_selected_item
	ldrb	r6, [r0, #24]	@ zero_extendqisi2
	cbz	r6, .L79
	movs	r3, #1
	strb	r3, [r5, #24]
	ldr	r5, [r4, #16]
	bl	furi_kernel_get_tick_frequency
	add	r1, r0, r0, lsl #1
	mov	r0, r5
	bl	furi_timer_start
.L80:
	ldr	r0, [r4]
	movs	r1, #1
	pop	{r4, r5, r6, lr}
	b	view_commit_model
.L79:
	ldrb	r1, [r0, #12]	@ zero_extendqisi2
	ldrb	r2, [r0, #4]	@ zero_extendqisi2
	subs	r1, r1, #1
	cmp	r2, r1
	bge	.L80
	ldr	r3, [r0, #16]
	adds	r2, r2, #1
	strb	r2, [r0, #4]
	str	r6, [r5, #20]
	cmp	r3, #0
	beq	.L80
	blx	r3
	b	.L80
	.size	variable_item_list_process_right, .-variable_item_list_process_right
	.section	.text.variable_item_list_input_callback,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	variable_item_list_input_callback, %function
variable_item_list_input_callback:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, lr}
	mov	r5, r0
	ldr	r0, [r1]
	mov	r4, r1
	bl	view_get_model
	movs	r1, #0
	ldrb	r6, [r0, #24]	@ zero_extendqisi2
	ldr	r0, [r4]
	bl	view_commit_model
	ldrb	r3, [r5, #5]	@ zero_extendqisi2
	cmp	r3, #1
	bls	.L87
	cbz	r6, .L88
	ldr	r0, [r4]
	bl	view_get_model
	movs	r3, #0
	strb	r3, [r0, #24]
	movs	r1, #1
	ldr	r0, [r4]
	bl	view_commit_model
.L89:
	movs	r0, #1
	b	.L100
.L88:
	cmp	r3, #2
	bne	.L90
	ldrb	r3, [r5, #4]	@ zero_extendqisi2
	cmp	r3, #4
	bhi	.L87
	tbb	[pc, r3]
.L92:
	.byte	(.L96-.L92)/2
	.byte	(.L95-.L92)/2
	.byte	(.L94-.L92)/2
	.byte	(.L93-.L92)/2
	.byte	(.L91-.L92)/2
	.p2align 1
.L96:
	mov	r0, r4
	bl	variable_item_list_process_up
	b	.L89
.L95:
	mov	r0, r4
	bl	variable_item_list_process_down
	b	.L89
.L93:
	mov	r0, r4
	bl	variable_item_list_process_left
	b	.L89
.L94:
	mov	r0, r4
	bl	variable_item_list_process_right
	b	.L89
.L91:
	ldr	r0, [r4]
	bl	view_get_model
	mov	r5, r0
	bl	variable_item_list_get_selected_item
	ldrb	r3, [r0, #24]	@ zero_extendqisi2
	cbz	r3, .L97
	movs	r3, #1
	strb	r3, [r5, #24]
	ldr	r5, [r4, #16]
	bl	furi_kernel_get_tick_frequency
	add	r1, r0, r0, lsl #1
	mov	r0, r5
	bl	furi_timer_start
.L98:
	ldr	r0, [r4]
	movs	r1, #1
	bl	view_commit_model
.L87:
	movs	r0, #0
.L100:
	pop	{r4, r5, r6, pc}
.L97:
	ldr	r3, [r4, #4]
	cmp	r3, #0
	beq	.L98
	ldrb	r1, [r5, #12]	@ zero_extendqisi2
	ldr	r0, [r4, #8]
	blx	r3
	b	.L98
.L90:
	cmp	r3, #4
	bne	.L87
	ldrb	r3, [r5, #4]	@ zero_extendqisi2
	cmp	r3, #3
	bhi	.L87
	adr	r2, .L101
	ldr	pc, [r2, r3, lsl #2]
	.p2align 2
.L101:
	.word	.L96+1
	.word	.L95+1
	.word	.L94+1
	.word	.L93+1
	.size	variable_item_list_input_callback, .-variable_item_list_input_callback
	.section	.text.variable_item_list_alloc,"ax",%progbits
	.align	1
	.global	variable_item_list_alloc
	.syntax unified
	.thumb
	.thumb_func
	.type	variable_item_list_alloc, %function
variable_item_list_alloc:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, lr}
	movs	r0, #20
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
	ldr	r1, .L116
	bl	view_set_draw_callback
	ldr	r0, [r4]
	ldr	r1, .L116+4
	bl	view_set_input_callback
	mov	r2, r4
	movs	r1, #0
	ldr	r0, .L116+8
	bl	furi_timer_alloc
	str	r0, [r4, #16]
	ldr	r0, [r4]
	bl	view_get_model
	movs	r6, #0
	strd	r6, r6, [r0]
	str	r6, [r0, #8]
	strh	r6, [r0, #12]	@ movhi
	mov	r5, r0
	bl	furi_string_alloc
	movs	r1, #1
	strd	r0, r6, [r5, #16]
	ldr	r0, [r4]
	bl	view_commit_model
	mov	r2, r4
	movs	r1, #1
	ldr	r0, .L116+12
	bl	furi_timer_alloc
	movw	r1, #333
	str	r0, [r4, #12]
	bl	furi_timer_start
	mov	r0, r4
	pop	{r4, r5, r6, pc}
.L117:
	.align	2
.L116:
	.word	variable_item_list_draw_callback
	.word	variable_item_list_input_callback
	.word	variable_item_list_locked_timer_callback
	.word	variable_item_list_scroll_timer_callback
	.size	variable_item_list_alloc, .-variable_item_list_alloc
	.section	.text.variable_item_list_free,"ax",%progbits
	.align	1
	.global	variable_item_list_free
	.syntax unified
	.thumb
	.thumb_func
	.type	variable_item_list_free, %function
variable_item_list_free:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, r6, r7, lr}
	mov	r4, r0
	cbnz	r0, .L119
	mov	ip, #2
	.syntax unified
	sukima923:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L119:
	ldr	r0, [r0]
	bl	view_get_model
	mov	r5, r0
	ldr	r0, [r0, #16]
	bl	furi_string_free
	movs	r6, #0
.L120:
	ldr	r3, [r5]
	ldr	r0, [r5, #8]
	cmp	r3, r6
	bhi	.L121
	movs	r6, #0
	str	r6, [r5]
	bl	free
	movs	r3, #1
	strd	r3, r6, [r5, #4]
	mov	r1, r6
	ldr	r0, [r4]
	bl	view_commit_model
	ldr	r0, [r4, #12]
	bl	furi_timer_stop
	ldr	r0, [r4, #12]
	bl	furi_timer_free
	ldr	r0, [r4, #16]
	bl	furi_timer_stop
	ldr	r0, [r4, #16]
	bl	furi_timer_free
	ldr	r0, [r4]
	bl	view_free
	mov	r0, r4
	pop	{r3, r4, r5, r6, r7, lr}
	b	free
.L121:
	lsls	r7, r6, #5
	adds	r6, r6, #1
	ldr	r0, [r0, r7]
	bl	furi_string_free
	ldr	r3, [r5, #8]
	add	r3, r3, r7
	ldr	r0, [r3, #8]
	bl	furi_string_free
	ldr	r3, [r5, #8]
	add	r3, r3, r7
	ldr	r0, [r3, #28]
	bl	furi_string_free
	b	.L120
	.size	variable_item_list_free, .-variable_item_list_free
	.section	.text.variable_item_list_reset,"ax",%progbits
	.align	1
	.global	variable_item_list_reset
	.syntax unified
	.thumb
	.thumb_func
	.type	variable_item_list_reset, %function
variable_item_list_reset:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, r6, r7, lr}
	mov	r5, r0
	cbnz	r0, .L123
	mov	ip, #2
	.syntax unified
	sukima991:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L123:
	ldr	r0, [r0]
	bl	view_get_model
	movs	r6, #0
	mov	r4, r0
.L124:
	ldr	r3, [r4]
	cmp	r6, r3
	bcc	.L125
	movs	r6, #0
	ldr	r0, [r4, #16]
	str	r6, [r4]
	bl	furi_string_reset
	ldr	r0, [r5]
	mov	r1, r6
	pop	{r3, r4, r5, r6, r7, lr}
	b	view_commit_model
.L125:
	lsls	r7, r6, #5
	ldr	r3, [r4, #8]
	ldr	r0, [r3, r7]
	bl	furi_string_free
	ldr	r3, [r4, #8]
	add	r3, r3, r7
	adds	r6, r6, #1
	ldr	r0, [r3, #8]
	bl	furi_string_free
	ldr	r3, [r4, #8]
	add	r3, r3, r7
	ldr	r0, [r3, #28]
	bl	furi_string_free
	b	.L124
	.size	variable_item_list_reset, .-variable_item_list_reset
	.section	.text.variable_item_list_get_view,"ax",%progbits
	.align	1
	.global	variable_item_list_get_view
	.syntax unified
	.thumb
	.thumb_func
	.type	variable_item_list_get_view, %function
variable_item_list_get_view:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, lr}
	cbnz	r0, .L127
	mov	ip, #2
	.syntax unified
	sukima1043:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L127:
	ldr	r0, [r0]
	pop	{r3, pc}
	.size	variable_item_list_get_view, .-variable_item_list_get_view
	.section	.text.variable_item_list_add,"ax",%progbits
	.align	1
	.global	variable_item_list_add
	.syntax unified
	.thumb
	.thumb_func
	.type	variable_item_list_add, %function
variable_item_list_add:
	@ args = 4, pretend = 0, frame = 8
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r2, r4, r5, r6, r7, r8, r9, r10, fp, lr}
	mov	r6, r0
	mov	r10, r2
	str	r3, [sp, #4]
	mov	r8, r1
	cbnz	r1, .L129
.L139:
	mov	ip, #2
	.syntax unified
	sukima1069:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L129:
	cmp	r0, #0
	beq	.L139
	ldr	r0, [r0]
	bl	view_get_model
	ldrd	r2, r3, [r0]
	cmp	r2, r3
	mov	r4, r0
	bcc	.L131
	cmp	r3, #8
	mov	r1, r3
	it	cc
	movcc	r1, #8
	cmp	r3, r1, lsl #1
	lsl	r5, r1, #1
	bcc	.L132
.L134:
	bl	abort
.L132:
	cmp	r5, #134217728
	bcs	.L134
	ldr	r0, [r0, #8]
	lsls	r1, r1, #6
	bl	realloc
	cmp	r0, #0
	beq	.L134
	strd	r5, r0, [r4, #4]
.L131:
	ldr	r7, [r4]
	ldr	fp, [r4, #8]
	lsl	r9, r7, #5
	add	r5, fp, r7, lsl #5
	adds	r7, r7, #1
	movs	r2, #32
	movs	r1, #0
	str	r7, [r4]
	mov	r0, r5
	bl	memset
	mov	r0, r8
	bl	furi_string_alloc_set_str
	ldr	r3, [sp, #4]
	str	r0, [fp, r9]
	movs	r4, #0
	str	r3, [r5, #16]
	ldr	r3, [sp, #48]
	str	r3, [r5, #20]
	strb	r10, [r5, #12]
	strb	r4, [r5, #4]
	bl	furi_string_alloc
	strb	r4, [r5, #24]
	str	r0, [r5, #8]
	bl	furi_string_alloc
	movs	r1, #1
	str	r0, [r5, #28]
	ldr	r0, [r6]
	bl	view_commit_model
	mov	r0, r5
	add	sp, sp, #12
	@ sp needed
	pop	{r4, r5, r6, r7, r8, r9, r10, fp, pc}
	.size	variable_item_list_add, .-variable_item_list_add
	.section	.text.variable_item_list_get,"ax",%progbits
	.align	1
	.global	variable_item_list_get
	.syntax unified
	.thumb
	.thumb_func
	.type	variable_item_list_get, %function
variable_item_list_get:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, lr}
	mov	r6, r1
	mov	r4, r0
	cbnz	r0, .L141
	mov	ip, #2
	.syntax unified
	sukima1160:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L141:
	ldr	r0, [r0]
	bl	view_get_model
	ldr	r3, [r0]
	cmp	r6, r3
	it	cc
	ldrcc	r5, [r0, #8]
	ldr	r0, [r4]
	ite	cc
	addcc	r5, r5, r6, lsl #5
	movcs	r5, #0
	movs	r1, #1
	bl	view_commit_model
	mov	r0, r5
	pop	{r4, r5, r6, pc}
	.size	variable_item_list_get, .-variable_item_list_get
	.section	.text.variable_item_list_set_enter_callback,"ax",%progbits
	.align	1
	.global	variable_item_list_set_enter_callback
	.syntax unified
	.thumb
	.thumb_func
	.type	variable_item_list_set_enter_callback, %function
variable_item_list_set_enter_callback:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, lr}
	mov	r4, r0
	mov	r6, r2
	mov	r5, r1
	cbnz	r1, .L145
	mov	ip, #2
	.syntax unified
	sukima1195:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L145:
	ldr	r0, [r0]
	bl	view_get_model
	strd	r5, r6, [r4, #4]
	ldr	r0, [r4]
	movs	r1, #0
	pop	{r4, r5, r6, lr}
	b	view_commit_model
	.size	variable_item_list_set_enter_callback, .-variable_item_list_set_enter_callback
	.section	.text.variable_item_set_current_value_index,"ax",%progbits
	.align	1
	.global	variable_item_set_current_value_index
	.syntax unified
	.thumb
	.thumb_func
	.type	variable_item_set_current_value_index, %function
variable_item_set_current_value_index:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, lr}
	cbnz	r0, .L147
	mov	ip, #2
	.syntax unified
	sukima1219:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L147:
	strb	r1, [r0, #4]
	pop	{r3, pc}
	.size	variable_item_set_current_value_index, .-variable_item_set_current_value_index
	.section	.text.variable_item_set_values_count,"ax",%progbits
	.align	1
	.global	variable_item_set_values_count
	.syntax unified
	.thumb
	.thumb_func
	.type	variable_item_set_values_count, %function
variable_item_set_values_count:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, lr}
	cbnz	r0, .L149
	mov	ip, #2
	.syntax unified
	sukima1238:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L149:
	strb	r1, [r0, #12]
	pop	{r3, pc}
	.size	variable_item_set_values_count, .-variable_item_set_values_count
	.section	.text.variable_item_set_item_label,"ax",%progbits
	.align	1
	.global	variable_item_set_item_label
	.syntax unified
	.thumb
	.thumb_func
	.type	variable_item_set_item_label, %function
variable_item_set_item_label:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, lr}
	cbnz	r0, .L151
.L153:
	mov	ip, #2
	.syntax unified
	sukima1258:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L151:
	cmp	r1, #0
	beq	.L153
	pop	{r3, lr}
	ldr	r0, [r0]
	b	furi_string_set_str
	.size	variable_item_set_item_label, .-variable_item_set_item_label
	.section	.text.variable_item_set_current_value_text,"ax",%progbits
	.align	1
	.global	variable_item_set_current_value_text
	.syntax unified
	.thumb
	.thumb_func
	.type	variable_item_set_current_value_text, %function
variable_item_set_current_value_text:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, lr}
	cbnz	r0, .L155
	mov	ip, #2
	.syntax unified
	sukima1281:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L155:
	pop	{r3, lr}
	ldr	r0, [r0, #8]
	b	furi_string_set_str
	.size	variable_item_set_current_value_text, .-variable_item_set_current_value_text
	.section	.rodata.variable_item_set_locked.str1.1,"aMS",%progbits,1
.LC2:
	.ascii	"Locked!\000"
	.section	.text.variable_item_set_locked,"ax",%progbits
	.align	1
	.global	variable_item_set_locked
	.syntax unified
	.thumb
	.thumb_func
	.type	variable_item_set_locked, %function
variable_item_set_locked:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	mov	r3, r1
	mov	r4, r0
	mov	r1, r2
	cbnz	r0, .L157
	mov	ip, #2
	.syntax unified
	sukima1304:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L157:
	strb	r3, [r0, #24]
	cbz	r2, .L158
.L165:
	ldr	r0, [r4, #28]
	pop	{r4, lr}
	b	furi_string_set_str
.L158:
	cbz	r3, .L156
	ldr	r0, [r0, #28]
	bl	furi_string_empty
	cbz	r0, .L156
	ldr	r1, .L166
	b	.L165
.L156:
	pop	{r4, pc}
.L167:
	.align	2
.L166:
	.word	.LC2
	.size	variable_item_set_locked, .-variable_item_set_locked
	.section	.text.variable_item_get_current_value_index,"ax",%progbits
	.align	1
	.global	variable_item_get_current_value_index
	.syntax unified
	.thumb
	.thumb_func
	.type	variable_item_get_current_value_index, %function
variable_item_get_current_value_index:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, lr}
	cbnz	r0, .L169
	mov	ip, #2
	.syntax unified
	sukima1354:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L169:
	ldrb	r0, [r0, #4]	@ zero_extendqisi2
	pop	{r3, pc}
	.size	variable_item_get_current_value_index, .-variable_item_get_current_value_index
	.section	.text.variable_item_get_context,"ax",%progbits
	.align	1
	.global	variable_item_get_context
	.syntax unified
	.thumb
	.thumb_func
	.type	variable_item_get_context, %function
variable_item_get_context:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, lr}
	cbnz	r0, .L171
	mov	ip, #2
	.syntax unified
	sukima1376:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L171:
	ldr	r0, [r0, #20]
	pop	{r3, pc}
	.size	variable_item_get_context, .-variable_item_get_context
