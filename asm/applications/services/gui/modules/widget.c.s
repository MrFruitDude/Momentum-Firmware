@ Main firmware build of applications/services/gui/modules/widget.c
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
	.file	"widget.c"
	.text
	.section	.text.gui_widget_view_input_callback,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	gui_widget_view_input_callback, %function
gui_widget_view_input_callback:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, r8, lr}
	mov	r8, r0
	ldr	r0, [r1]
	mov	r5, r1
	bl	view_get_model
	movs	r4, #0
	mov	r6, r0
	mov	r7, r4
.L2:
	ldr	r3, [r6]
	cmp	r3, r4
	bhi	.L4
	ldr	r0, [r5]
	movs	r1, #1
	bl	view_commit_model
	mov	r0, r7
	pop	{r4, r5, r6, r7, r8, pc}
.L4:
	ldr	r3, [r6, #8]
	ldr	r1, [r3, r4, lsl #2]
	ldr	r3, [r1, #4]
	cbz	r3, .L3
	mov	r0, r8
	blx	r3
	orrs	r0, r0, r7
	uxtb	r7, r0
.L3:
	adds	r4, r4, #1
	b	.L2
	.size	gui_widget_view_input_callback, .-gui_widget_view_input_callback
	.section	.text.widget_add_element,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	widget_add_element, %function
widget_add_element:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, r6, r7, lr}
	mov	r5, r0
	ldr	r0, [r0]
	mov	r6, r1
	bl	view_get_model
	ldrd	r2, r3, [r0]
	cmp	r2, r3
	mov	r4, r0
	str	r5, [r6, #20]
	bcc	.L9
	cmp	r3, #8
	mov	r1, r3
	it	cc
	movcc	r1, #8
	cmp	r3, r1, lsl #1
	lsl	r7, r1, #1
	bcc	.L10
.L12:
	bl	abort
.L10:
	cmp	r7, #1073741824
	bcs	.L12
	ldr	r0, [r0, #8]
	lsls	r1, r1, #3
	bl	realloc
	cmp	r0, #0
	beq	.L12
	strd	r7, r0, [r4, #4]
.L9:
	ldr	r3, [r4]
	ldr	r2, [r4, #8]
	ldr	r0, [r5]
	adds	r1, r3, #1
	str	r1, [r4]
	str	r6, [r2, r3, lsl #2]
	movs	r1, #1
	pop	{r3, r4, r5, r6, r7, lr}
	b	view_commit_model
	.size	widget_add_element, .-widget_add_element
	.section	.text.gui_widget_view_draw_callback,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	gui_widget_view_draw_callback, %function
gui_widget_view_draw_callback:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, lr}
	mov	r6, r0
	mov	r5, r1
	bl	canvas_clear
	movs	r4, #0
.L18:
	ldr	r3, [r5]
	cmp	r4, r3
	bcc	.L20
	pop	{r4, r5, r6, pc}
.L20:
	ldr	r3, [r5, #8]
	ldr	r1, [r3, r4, lsl #2]
	ldr	r3, [r1]
	cbz	r3, .L19
	mov	r0, r6
	blx	r3
.L19:
	adds	r4, r4, #1
	b	.L18
	.size	gui_widget_view_draw_callback, .-gui_widget_view_draw_callback
	.section	.text.widget_alloc,"ax",%progbits
	.align	1
	.global	widget_alloc
	.syntax unified
	.thumb
	.thumb_func
	.type	widget_alloc, %function
widget_alloc:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	movs	r0, #8
	bl	malloc
	mov	r4, r0
	bl	view_alloc
	mov	r1, r4
	str	r0, [r4]
	bl	view_set_context
	movs	r2, #12
	ldr	r0, [r4]
	movs	r1, #2
	bl	view_allocate_model
	ldr	r0, [r4]
	ldr	r1, .L25
	bl	view_set_draw_callback
	ldr	r1, .L25+4
	ldr	r0, [r4]
	bl	view_set_input_callback
	ldr	r0, [r4]
	bl	view_get_model
	movs	r3, #0
	strd	r3, r3, [r0]
	str	r3, [r0, #8]
	movs	r1, #1
	ldr	r0, [r4]
	bl	view_commit_model
	mov	r0, r4
	pop	{r4, pc}
.L26:
	.align	2
.L25:
	.word	gui_widget_view_draw_callback
	.word	gui_widget_view_input_callback
	.size	widget_alloc, .-widget_alloc
	.section	.text.widget_reset,"ax",%progbits
	.align	1
	.global	widget_reset
	.syntax unified
	.thumb
	.thumb_func
	.type	widget_reset, %function
widget_reset:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, lr}
	mov	r4, r0
	cbnz	r0, .L28
	mov	ip, #2
	.syntax unified
	sukima188:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L28:
	ldr	r0, [r0]
	bl	view_get_model
	movs	r6, #0
	mov	r5, r0
.L29:
	ldr	r3, [r5]
	cmp	r6, r3
	bcc	.L30
	movs	r3, #0
	ldr	r0, [r4]
	str	r3, [r5]
	movs	r1, #1
	pop	{r4, r5, r6, lr}
	b	view_commit_model
.L30:
	ldr	r3, [r5, #8]
	ldr	r0, [r3, r6, lsl #2]
	ldr	r3, [r0, #8]
	blx	r3
	adds	r6, r6, #1
	b	.L29
	.size	widget_reset, .-widget_reset
	.section	.text.widget_free,"ax",%progbits
	.align	1
	.global	widget_free
	.syntax unified
	.thumb
	.thumb_func
	.type	widget_free, %function
widget_free:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, lr}
	mov	r4, r0
	cbnz	r0, .L32
	mov	ip, #2
	.syntax unified
	sukima231:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L32:
	bl	widget_reset
	ldr	r0, [r4]
	bl	view_get_model
	movs	r6, #0
	mov	r5, r0
	str	r6, [r0]
	ldr	r0, [r0, #8]
	bl	free
	movs	r1, #1
	strd	r1, r6, [r5, #4]
	ldr	r0, [r4]
	bl	view_commit_model
	ldr	r0, [r4]
	bl	view_free
	mov	r0, r4
	pop	{r4, r5, r6, lr}
	b	free
	.size	widget_free, .-widget_free
	.section	.text.widget_get_view,"ax",%progbits
	.align	1
	.global	widget_get_view
	.syntax unified
	.thumb
	.thumb_func
	.type	widget_get_view, %function
widget_get_view:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, lr}
	cbnz	r0, .L34
	mov	ip, #2
	.syntax unified
	sukima265:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L34:
	ldr	r0, [r0]
	pop	{r3, pc}
	.size	widget_get_view, .-widget_get_view
	.section	.text.widget_add_string_multiline_element,"ax",%progbits
	.align	1
	.global	widget_add_string_multiline_element
	.syntax unified
	.thumb
	.thumb_func
	.type	widget_add_string_multiline_element, %function
widget_add_string_multiline_element:
	@ args = 12, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r4, r5, r6, lr}
	mov	r4, r0
	ldrb	r5, [sp, #28]	@ zero_extendqisi2
	ldr	r6, [sp, #32]
	mov	r0, r1
	mov	r1, r2
	mov	r2, r3
	ldrb	r3, [sp, #24]	@ zero_extendqisi2
	cbnz	r4, .L36
	mov	ip, #2
	.syntax unified
	sukima293:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L36:
	strd	r5, r6, [sp]
	bl	widget_element_string_multiline_create
	mov	r1, r0
	mov	r0, r4
	add	sp, sp, #8
	@ sp needed
	pop	{r4, r5, r6, lr}
	b	widget_add_element
	.size	widget_add_string_multiline_element, .-widget_add_string_multiline_element
	.section	.text.widget_add_string_element,"ax",%progbits
	.align	1
	.global	widget_add_string_element
	.syntax unified
	.thumb
	.thumb_func
	.type	widget_add_string_element, %function
widget_add_string_element:
	@ args = 12, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r4, r5, r6, lr}
	mov	r4, r0
	ldrb	r5, [sp, #28]	@ zero_extendqisi2
	ldr	r6, [sp, #32]
	mov	r0, r1
	mov	r1, r2
	mov	r2, r3
	ldrb	r3, [sp, #24]	@ zero_extendqisi2
	cbnz	r4, .L38
	mov	ip, #2
	.syntax unified
	sukima327:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L38:
	strd	r5, r6, [sp]
	bl	widget_element_string_create
	mov	r1, r0
	mov	r0, r4
	add	sp, sp, #8
	@ sp needed
	pop	{r4, r5, r6, lr}
	b	widget_add_element
	.size	widget_add_string_element, .-widget_add_string_element
	.section	.text.widget_add_text_box_element,"ax",%progbits
	.align	1
	.global	widget_add_text_box_element
	.syntax unified
	.thumb
	.thumb_func
	.type	widget_add_text_box_element, %function
widget_add_text_box_element:
	@ args = 20, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, lr}
	mov	r5, r0
	sub	sp, sp, #20
	mov	r0, r1
	mov	r1, r2
	mov	r2, r3
	cbnz	r5, .L40
	mov	ip, #2
	.syntax unified
	sukima359:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L40:
	ldrb	r3, [sp, #48]	@ zero_extendqisi2
	str	r3, [sp, #12]
	ldr	r3, [sp, #44]
	str	r3, [sp, #8]
	ldrb	r3, [sp, #40]	@ zero_extendqisi2
	str	r3, [sp, #4]
	ldrb	r3, [sp, #36]	@ zero_extendqisi2
	str	r3, [sp]
	ldrb	r3, [sp, #32]	@ zero_extendqisi2
	bl	widget_element_text_box_create
	mov	r4, r0
	mov	r1, r0
	mov	r0, r5
	bl	widget_add_element
	mov	r0, r4
	add	sp, sp, #20
	@ sp needed
	pop	{r4, r5, pc}
	.size	widget_add_text_box_element, .-widget_add_text_box_element
	.section	.text.widget_add_text_scroll_element,"ax",%progbits
	.align	1
	.global	widget_add_text_scroll_element
	.syntax unified
	.thumb
	.thumb_func
	.type	widget_add_text_scroll_element, %function
widget_add_text_scroll_element:
	@ args = 8, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r2, r4, r5, lr}
	mov	r4, r0
	ldr	r5, [sp, #28]
	mov	r0, r1
	mov	r1, r2
	mov	r2, r3
	ldrb	r3, [sp, #24]	@ zero_extendqisi2
	cbnz	r4, .L42
	mov	ip, #2
	.syntax unified
	sukima402:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L42:
	str	r5, [sp]
	bl	widget_element_text_scroll_create
	mov	r1, r0
	mov	r0, r4
	add	sp, sp, #12
	@ sp needed
	pop	{r4, r5, lr}
	b	widget_add_element
	.size	widget_add_text_scroll_element, .-widget_add_text_scroll_element
	.section	.text.widget_add_button_element,"ax",%progbits
	.align	1
	.global	widget_add_button_element
	.syntax unified
	.thumb
	.thumb_func
	.type	widget_add_button_element, %function
widget_add_button_element:
	@ args = 4, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	mov	r4, r0
	mov	r0, r1
	mov	r1, r2
	mov	r2, r3
	ldr	r3, [sp, #8]
	cbnz	r4, .L44
	mov	ip, #2
	.syntax unified
	sukima434:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L44:
	bl	widget_element_button_create
	mov	r1, r0
	mov	r0, r4
	pop	{r4, lr}
	b	widget_add_element
	.size	widget_add_button_element, .-widget_add_button_element
	.section	.text.widget_add_icon_element,"ax",%progbits
	.align	1
	.global	widget_add_icon_element
	.syntax unified
	.thumb
	.thumb_func
	.type	widget_add_icon_element, %function
widget_add_icon_element:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	mov	r4, r0
	mov	r0, r1
	mov	r1, r2
	mov	r2, r3
	cbnz	r4, .L46
.L48:
	mov	ip, #2
	.syntax unified
	sukima462:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L46:
	cmp	r3, #0
	beq	.L48
	bl	widget_element_icon_create
	mov	r1, r0
	mov	r0, r4
	pop	{r4, lr}
	b	widget_add_element
	.size	widget_add_icon_element, .-widget_add_icon_element
	.section	.text.widget_add_rect_element,"ax",%progbits
	.align	1
	.global	widget_add_rect_element
	.syntax unified
	.thumb
	.thumb_func
	.type	widget_add_rect_element, %function
widget_add_rect_element:
	@ args = 12, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r4, r5, r6, lr}
	mov	r4, r0
	ldrb	r5, [sp, #28]	@ zero_extendqisi2
	ldrb	r6, [sp, #32]	@ zero_extendqisi2
	mov	r0, r1
	mov	r1, r2
	mov	r2, r3
	ldrb	r3, [sp, #24]	@ zero_extendqisi2
	cbnz	r4, .L50
	mov	ip, #2
	.syntax unified
	sukima495:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L50:
	strd	r5, r6, [sp]
	bl	widget_element_rect_create
	mov	r1, r0
	mov	r0, r4
	add	sp, sp, #8
	@ sp needed
	pop	{r4, r5, r6, lr}
	b	widget_add_element
	.size	widget_add_rect_element, .-widget_add_rect_element
	.section	.text.widget_add_circle_element,"ax",%progbits
	.align	1
	.global	widget_add_circle_element
	.syntax unified
	.thumb
	.thumb_func
	.type	widget_add_circle_element, %function
widget_add_circle_element:
	@ args = 4, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	mov	r4, r0
	mov	r0, r1
	mov	r1, r2
	mov	r2, r3
	ldrb	r3, [sp, #8]	@ zero_extendqisi2
	cbnz	r4, .L52
	mov	ip, #2
	.syntax unified
	sukima527:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L52:
	bl	widget_element_circle_create
	mov	r1, r0
	mov	r0, r4
	pop	{r4, lr}
	b	widget_add_element
	.size	widget_add_circle_element, .-widget_add_circle_element
	.section	.text.widget_add_line_element,"ax",%progbits
	.align	1
	.global	widget_add_line_element
	.syntax unified
	.thumb
	.thumb_func
	.type	widget_add_line_element, %function
widget_add_line_element:
	@ args = 4, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	mov	r4, r0
	mov	r0, r1
	mov	r1, r2
	mov	r2, r3
	ldrb	r3, [sp, #8]	@ zero_extendqisi2
	cbnz	r4, .L54
	mov	ip, #2
	.syntax unified
	sukima555:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L54:
	bl	widget_element_line_create
	mov	r1, r0
	mov	r0, r4
	pop	{r4, lr}
	b	widget_add_element
	.size	widget_add_line_element, .-widget_add_line_element
