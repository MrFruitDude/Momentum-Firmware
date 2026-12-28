@ Main firmware build of applications/services/gui/modules/popup.c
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
	.file	"popup.c"
	.text
	.section	.text.popup_timer_callback,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	popup_timer_callback, %function
popup_timer_callback:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	ldr	r3, [r0, #8]
	cbz	r3, .L1
	ldr	r0, [r0, #4]
	bx	r3	@ indirect register sibling call
.L1:
	bx	lr
	.size	popup_timer_callback, .-popup_timer_callback
	.section	.text.popup_stop_timer,"ax",%progbits
	.align	1
	.global	popup_stop_timer
	.syntax unified
	.thumb
	.thumb_func
	.type	popup_stop_timer, %function
popup_stop_timer:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	ldr	r0, [r0, #12]
	b	furi_timer_stop
	.size	popup_stop_timer, .-popup_stop_timer
	.section	.text.popup_view_draw_callback,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	popup_view_draw_callback, %function
popup_view_draw_callback:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r2, r4, r5, lr}
	mov	r4, r1
	mov	r5, r0
	bl	canvas_clear
	movs	r1, #1
	mov	r0, r5
	bl	canvas_set_color
	ldr	r3, [r4, #20]
	cbz	r3, .L5
	ldrb	r2, [r4, #17]	@ zero_extendqisi2
	ldrb	r1, [r4, #16]	@ zero_extendqisi2
	mov	r0, r5
	bl	canvas_draw_icon
.L5:
	ldr	r3, [r4]
	cbz	r3, .L6
	movs	r1, #0
	mov	r0, r5
	bl	canvas_set_font
	ldr	r3, [r4]
	str	r3, [sp, #4]
	ldrb	r3, [r4, #7]	@ zero_extendqisi2
	str	r3, [sp]
	ldrb	r3, [r4, #6]	@ zero_extendqisi2
	ldrb	r2, [r4, #5]	@ zero_extendqisi2
	ldrb	r1, [r4, #4]	@ zero_extendqisi2
	mov	r0, r5
	bl	elements_multiline_text_aligned
.L6:
	ldr	r3, [r4, #8]
	cbz	r3, .L4
	movs	r1, #1
	mov	r0, r5
	bl	canvas_set_font
	ldr	r3, [r4, #8]
	str	r3, [sp, #4]
	ldrb	r3, [r4, #15]	@ zero_extendqisi2
	str	r3, [sp]
	ldrb	r3, [r4, #14]	@ zero_extendqisi2
	ldrb	r2, [r4, #13]	@ zero_extendqisi2
	ldrb	r1, [r4, #12]	@ zero_extendqisi2
	mov	r0, r5
	bl	elements_multiline_text_aligned
.L4:
	add	sp, sp, #12
	@ sp needed
	pop	{r4, r5, pc}
	.size	popup_view_draw_callback, .-popup_view_draw_callback
	.section	.text.popup_view_input_callback,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	popup_view_input_callback, %function
popup_view_input_callback:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, lr}
	ldrb	r3, [r0, #5]	@ zero_extendqisi2
	cmp	r3, #2
	bne	.L19
	ldr	r3, [r1, #8]
	cbz	r3, .L20
	ldr	r0, [r1, #4]
	blx	r3
	movs	r0, #1
.L18:
	pop	{r3, pc}
.L19:
	movs	r0, #0
	b	.L18
.L20:
	mov	r0, r3
	b	.L18
	.size	popup_view_input_callback, .-popup_view_input_callback
	.section	.text.popup_start_timer,"ax",%progbits
	.align	1
	.global	popup_start_timer
	.syntax unified
	.thumb
	.thumb_func
	.type	popup_start_timer, %function
popup_start_timer:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	ldrb	r3, [r0, #20]	@ zero_extendqisi2
	push	{r4, lr}
	mov	r4, r0
	cbz	r3, .L21
	ldr	r0, [r0, #16]
	bl	furi_ms_to_ticks
	cmp	r0, #1
	mov	r1, r0
	it	cc
	movcc	r1, #1
	ldr	r0, [r4, #12]
	bl	furi_timer_start
	cbz	r0, .L21
	mov	ip, #0
	.syntax unified
	sukima157:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L21:
	pop	{r4, pc}
	.size	popup_start_timer, .-popup_start_timer
	.section	.text.popup_alloc,"ax",%progbits
	.align	1
	.global	popup_alloc
	.syntax unified
	.thumb
	.thumb_func
	.type	popup_alloc, %function
popup_alloc:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, lr}
	movs	r0, #24
	bl	malloc
	mov	r4, r0
	bl	view_alloc
	mov	r2, r4
	str	r0, [r4]
	movs	r1, #0
	ldr	r0, .L30
	bl	furi_timer_alloc
	movs	r5, #0
	mov	r3, #1000
	str	r3, [r4, #16]
	str	r0, [r4, #12]
	mov	r1, r4
	ldr	r0, [r4]
	strb	r5, [r4, #20]
	bl	view_set_context
	movs	r2, #24
	ldr	r0, [r4]
	movs	r1, #2
	bl	view_allocate_model
	ldr	r0, [r4]
	ldr	r1, .L30+4
	bl	view_set_draw_callback
	ldr	r0, [r4]
	ldr	r1, .L30+8
	bl	view_set_input_callback
	ldr	r0, [r4]
	ldr	r1, .L30+12
	bl	view_set_enter_callback
	ldr	r1, .L30+16
	ldr	r0, [r4]
	bl	view_set_exit_callback
	ldr	r0, [r4]
	bl	view_get_model
	mov	r3, #50331648
	strd	r3, r5, [r0, #4]
	str	r3, [r0, #12]
	strh	r5, [r0, #16]	@ movhi
	str	r5, [r0]
	str	r5, [r0, #20]
	movs	r1, #1
	ldr	r0, [r4]
	bl	view_commit_model
	mov	r0, r4
	pop	{r3, r4, r5, pc}
.L31:
	.align	2
.L30:
	.word	popup_timer_callback
	.word	popup_view_draw_callback
	.word	popup_view_input_callback
	.word	popup_start_timer
	.word	popup_stop_timer
	.size	popup_alloc, .-popup_alloc
	.section	.text.popup_free,"ax",%progbits
	.align	1
	.global	popup_free
	.syntax unified
	.thumb
	.thumb_func
	.type	popup_free, %function
popup_free:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	mov	r4, r0
	cbnz	r0, .L33
	mov	ip, #2
	.syntax unified
	sukima248:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L33:
	ldr	r0, [r0, #12]
	bl	furi_timer_free
	ldr	r0, [r4]
	bl	view_free
	mov	r0, r4
	pop	{r4, lr}
	b	free
	.size	popup_free, .-popup_free
	.section	.text.popup_get_view,"ax",%progbits
	.align	1
	.global	popup_get_view
	.syntax unified
	.thumb
	.thumb_func
	.type	popup_get_view, %function
popup_get_view:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, lr}
	cbnz	r0, .L35
	mov	ip, #2
	.syntax unified
	sukima272:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L35:
	ldr	r0, [r0]
	pop	{r3, pc}
	.size	popup_get_view, .-popup_get_view
	.section	.text.popup_set_callback,"ax",%progbits
	.align	1
	.global	popup_set_callback
	.syntax unified
	.thumb
	.thumb_func
	.type	popup_set_callback, %function
popup_set_callback:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, lr}
	cbnz	r0, .L37
	mov	ip, #2
	.syntax unified
	sukima293:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L37:
	str	r1, [r0, #8]
	pop	{r3, pc}
	.size	popup_set_callback, .-popup_set_callback
	.section	.text.popup_set_context,"ax",%progbits
	.align	1
	.global	popup_set_context
	.syntax unified
	.thumb
	.thumb_func
	.type	popup_set_context, %function
popup_set_context:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, lr}
	cbnz	r0, .L39
	mov	ip, #2
	.syntax unified
	sukima312:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L39:
	str	r1, [r0, #4]
	pop	{r3, pc}
	.size	popup_set_context, .-popup_set_context
	.section	.text.popup_set_header,"ax",%progbits
	.align	1
	.global	popup_set_header
	.syntax unified
	.thumb
	.thumb_func
	.type	popup_set_header, %function
popup_set_header:
	@ args = 8, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, r6, r7, r8, r9, lr}
	mov	r7, r1
	ldrb	r9, [sp, #32]	@ zero_extendqisi2
	ldrb	r8, [sp, #36]	@ zero_extendqisi2
	mov	r6, r2
	mov	r5, r3
	mov	r4, r0
	cbnz	r0, .L41
	mov	ip, #2
	.syntax unified
	sukima337:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L41:
	ldr	r0, [r0]
	bl	view_get_model
	strb	r6, [r0, #4]
	strb	r5, [r0, #5]
	strb	r9, [r0, #6]
	strb	r8, [r0, #7]
	str	r7, [r0]
	movs	r1, #1
	ldr	r0, [r4]
	pop	{r3, r4, r5, r6, r7, r8, r9, lr}
	b	view_commit_model
	.size	popup_set_header, .-popup_set_header
	.section	.text.popup_set_text,"ax",%progbits
	.align	1
	.global	popup_set_text
	.syntax unified
	.thumb
	.thumb_func
	.type	popup_set_text, %function
popup_set_text:
	@ args = 8, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, r6, r7, r8, r9, lr}
	mov	r7, r1
	ldrb	r9, [sp, #32]	@ zero_extendqisi2
	ldrb	r8, [sp, #36]	@ zero_extendqisi2
	mov	r6, r2
	mov	r5, r3
	mov	r4, r0
	cbnz	r0, .L43
	mov	ip, #2
	.syntax unified
	sukima371:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L43:
	ldr	r0, [r0]
	bl	view_get_model
	strb	r6, [r0, #12]
	strb	r5, [r0, #13]
	strb	r9, [r0, #14]
	strb	r8, [r0, #15]
	str	r7, [r0, #8]
	movs	r1, #1
	ldr	r0, [r4]
	pop	{r3, r4, r5, r6, r7, r8, r9, lr}
	b	view_commit_model
	.size	popup_set_text, .-popup_set_text
	.section	.text.popup_set_icon,"ax",%progbits
	.align	1
	.global	popup_set_icon
	.syntax unified
	.thumb
	.thumb_func
	.type	popup_set_icon, %function
popup_set_icon:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, r6, r7, lr}
	mov	r7, r1
	mov	r6, r2
	mov	r5, r3
	mov	r4, r0
	cbnz	r0, .L45
	mov	ip, #2
	.syntax unified
	sukima403:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L45:
	ldr	r0, [r0]
	bl	view_get_model
	strb	r7, [r0, #16]
	strb	r6, [r0, #17]
	str	r5, [r0, #20]
	movs	r1, #1
	ldr	r0, [r4]
	pop	{r3, r4, r5, r6, r7, lr}
	b	view_commit_model
	.size	popup_set_icon, .-popup_set_icon
	.section	.text.popup_set_timeout,"ax",%progbits
	.align	1
	.global	popup_set_timeout
	.syntax unified
	.thumb
	.thumb_func
	.type	popup_set_timeout, %function
popup_set_timeout:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, lr}
	cbnz	r0, .L47
	mov	ip, #2
	.syntax unified
	sukima429:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L47:
	str	r1, [r0, #16]
	pop	{r3, pc}
	.size	popup_set_timeout, .-popup_set_timeout
	.section	.text.popup_enable_timeout,"ax",%progbits
	.align	1
	.global	popup_enable_timeout
	.syntax unified
	.thumb
	.thumb_func
	.type	popup_enable_timeout, %function
popup_enable_timeout:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, lr}
	cbnz	r0, .L49
	mov	ip, #2
	.syntax unified
	sukima448:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L49:
	movs	r3, #1
	strb	r3, [r0, #20]
	pop	{r3, pc}
	.size	popup_enable_timeout, .-popup_enable_timeout
	.section	.text.popup_disable_timeout,"ax",%progbits
	.align	1
	.global	popup_disable_timeout
	.syntax unified
	.thumb
	.thumb_func
	.type	popup_disable_timeout, %function
popup_disable_timeout:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, lr}
	cbnz	r0, .L51
	mov	ip, #2
	.syntax unified
	sukima468:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L51:
	movs	r3, #0
	strb	r3, [r0, #20]
	pop	{r3, pc}
	.size	popup_disable_timeout, .-popup_disable_timeout
	.section	.text.popup_reset,"ax",%progbits
	.align	1
	.global	popup_reset
	.syntax unified
	.thumb
	.thumb_func
	.type	popup_reset, %function
popup_reset:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, lr}
	mov	r5, r0
	cbnz	r0, .L53
	mov	ip, #2
	.syntax unified
	sukima489:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L53:
	ldr	r0, [r0]
	bl	view_get_model
	movs	r4, #0
	str	r4, [r0]	@ unaligned
	str	r4, [r0, #4]	@ unaligned
	str	r4, [r0, #8]	@ unaligned
	str	r4, [r0, #12]	@ unaligned
	str	r4, [r0, #16]	@ unaligned
	str	r4, [r0, #20]	@ unaligned
	ldr	r0, [r5]
	mov	r1, r4
	bl	view_commit_model
	strd	r4, r4, [r5, #4]
	strb	r4, [r5, #20]
	str	r4, [r5, #16]
	pop	{r3, r4, r5, pc}
	.size	popup_reset, .-popup_reset
