@ Main firmware build of applications/services/gui/gui.c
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
	.file	"gui.c"
	.text
	.section	.text.gui_input_events_callback,"ax",%progbits
	.align	1
	.global	gui_input_events_callback
	.syntax unified
	.thumb
	.thumb_func
	.type	gui_input_events_callback, %function
gui_input_events_callback:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	mov	r4, r1
	mov	r2, #-1
	mov	r1, r0
	ldr	r0, [r4, #76]
	bl	furi_message_queue_put
	ldr	r0, [r4]
	movs	r1, #2
	pop	{r4, lr}
	b	furi_thread_flags_set
	.size	gui_input_events_callback, .-gui_input_events_callback
	.section	.text.gui_ascii_events_callback,"ax",%progbits
	.align	1
	.global	gui_ascii_events_callback
	.syntax unified
	.thumb
	.thumb_func
	.type	gui_ascii_events_callback, %function
gui_ascii_events_callback:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	mov	r4, r1
	mov	r2, #-1
	mov	r1, r0
	ldr	r0, [r4, #96]
	bl	furi_message_queue_put
	ldr	r0, [r4]
	movs	r1, #4
	pop	{r4, lr}
	b	furi_thread_flags_set
	.size	gui_ascii_events_callback, .-gui_ascii_events_callback
	.section	.text.ViewPortArray_push_raw,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	ViewPortArray_push_raw, %function
ViewPortArray_push_raw:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, lr}
	ldrd	r2, r3, [r0]
	cmp	r2, r3
	mov	r4, r0
	bcc	.L4
	cmp	r3, #8
	mov	r1, r3
	it	cc
	movcc	r1, #8
	cmp	r3, r1, lsl #1
	lsl	r5, r1, #1
	bcc	.L5
.L7:
	bl	abort
.L5:
	cmp	r5, #1073741824
	bcs	.L7
	ldr	r0, [r0, #8]
	lsls	r1, r1, #3
	bl	realloc
	cmp	r0, #0
	beq	.L7
	strd	r5, r0, [r4, #4]
.L4:
	ldr	r3, [r4]
	ldr	r0, [r4, #8]
	adds	r2, r3, #1
	str	r2, [r4]
	add	r0, r0, r3, lsl #2
	pop	{r3, r4, r5, pc}
	.size	ViewPortArray_push_raw, .-ViewPortArray_push_raw
	.section	.text.gui_lock.part.0,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	gui_lock.part.0, %function
gui_lock.part.0:
	@ Volatile: function does not return.
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, lr}
	mov	ip, #2
	.syntax unified
	sukima90:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
	.size	gui_lock.part.0, .-gui_lock.part.0
	.thumb_set gui_is_lockdown.part.0,gui_lock.part.0
	.thumb_set gui_unlock.part.0,gui_lock.part.0
	.section	.text.ViewPortArray_remove.isra.0,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	ViewPortArray_remove.isra.0, %function
ViewPortArray_remove.isra.0:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	mov	r4, r0
	lsls	r3, r1, #2
	ldr	r2, [r4]
	ldr	r0, [r0, #8]
	subs	r2, r2, r1
	subs	r2, r2, #1
	adds	r1, r3, #4
	add	r1, r1, r0
	lsls	r2, r2, #2
	add	r0, r0, r3
	bl	memmove
	ldr	r3, [r4]
	subs	r3, r3, #1
	str	r3, [r4]
	pop	{r4, pc}
	.size	ViewPortArray_remove.isra.0, .-ViewPortArray_remove.isra.0
	.section	.text.gui_redraw_status_bar.part.0,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	gui_redraw_status_bar.part.0, %function
gui_redraw_status_bar.part.0:
	@ args = 0, pretend = 0, frame = 16
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, r8, r9, r10, fp, lr}
	sub	sp, sp, #28
	mov	r4, r0
	movs	r0, #16
	str	r1, [sp, #16]
	bl	furi_hal_rtc_is_flag_set
	mov	r1, r0
	cbz	r0, .L15
	movs	r1, #1
.L15:
	ldr	r0, [r4, #72]
	ldr	r7, .L65
	bl	canvas_set_orientation
	movs	r3, #13
	str	r3, [sp]
	movs	r2, #0
	movs	r3, #128
	ldr	r0, [r4, #72]
	mov	r1, r2
	bl	canvas_frame_set
	ldrb	r3, [r7, #57]	@ zero_extendqisi2
	cmp	r3, #0
	beq	.L17
	movs	r5, #7
	ldr	r0, [r4, #72]
	movs	r1, #0
	bl	canvas_set_color
	movs	r2, #1
	str	r5, [sp]
	mov	r1, r2
	ldr	r0, [r4, #72]
	movs	r3, #9
	movs	r6, #6
	bl	canvas_draw_box
	str	r6, [sp]
	ldr	r0, [r4, #72]
	movs	r3, #58
	movs	r2, #3
	mov	r1, r5
	bl	canvas_draw_box
	str	r5, [sp]
	ldr	r0, [r4, #72]
	movs	r3, #32
	movs	r2, #1
	movs	r1, #61
	bl	canvas_draw_box
	str	r6, [sp]
	movs	r3, #38
	movs	r2, #3
	ldr	r0, [r4, #72]
	movs	r1, #89
	bl	canvas_draw_box
	ldr	r0, [r4, #72]
	movs	r1, #1
	bl	canvas_set_color
	ldr	r0, [r4, #72]
	movs	r1, #1
	bl	canvas_set_bitmap_mode
	movs	r2, #0
	ldr	r3, .L65+4
	ldr	r0, [r4, #72]
	mov	r1, r2
	bl	canvas_draw_icon
.L18:
	ldr	r0, [r4, #72]
	movs	r1, #0
	bl	canvas_set_bitmap_mode
	mov	r9, #0
	mov	r8, #127
	mov	r5, r9
.L19:
	ldr	r3, [r4, #48]
	cmp	r3, r9
	bhi	.L23
	cmp	r5, #0
	beq	.L27
.L24:
	movs	r3, #13
	str	r3, [sp]
	ldr	r0, [r4, #72]
	adds	r3, r5, #4
	movs	r2, #0
	rsb	r1, r5, #124
	bl	canvas_frame_set
	ldrb	r3, [r7, #56]	@ zero_extendqisi2
	cmp	r3, #0
	beq	.L27
	movs	r1, #1
	ldr	r0, [r4, #72]
	bl	canvas_set_color
	ldr	r9, [r4, #72]
	mov	r0, r9
	bl	canvas_width
	mov	r8, r0
	ldr	r0, [r4, #72]
	bl	canvas_height
	movs	r6, #1
	movs	r2, #0
	mov	r3, r8
	mov	r1, r2
	strd	r0, r6, [sp]
	mov	r0, r9
	bl	canvas_draw_rframe
	ldr	r10, [r4, #72]
	mov	r0, r10
	bl	canvas_width
	mov	r8, r0
	ldr	r0, [r4, #72]
	bl	canvas_width
	mov	r9, r0
	ldr	r0, [r4, #72]
	bl	canvas_height
	subs	r0, r0, #2
	sub	r3, r9, #2
	sub	r1, r8, #2
	mov	r2, r6
	str	r0, [sp]
	mov	r0, r10
	bl	canvas_draw_line
	ldr	r10, [r4, #72]
	mov	r0, r10
	bl	canvas_height
	mov	r8, r0
	ldr	r0, [r4, #72]
	bl	canvas_width
	mov	r9, r0
	ldr	r0, [r4, #72]
	bl	canvas_height
	subs	r0, r0, #2
	str	r0, [sp]
	sub	r3, r9, #2
	sub	r2, r8, #2
	mov	r1, r6
	mov	r0, r10
	bl	canvas_draw_line
.L27:
	ldrb	r3, [r7, #55]	@ zero_extendqisi2
	cmp	r3, #0
	bne	.L40
.L14:
	add	sp, sp, #28
	@ sp needed
	pop	{r4, r5, r6, r7, r8, r9, r10, fp, pc}
.L17:
	ldr	r0, [r4, #72]
	movs	r1, #1
	bl	canvas_set_color
	b	.L18
.L23:
	lsls	r3, r5, #24
	bmi	.L24
	ldr	r3, [r4, #56]
	ldr	r10, [r3, r9, lsl #2]
	mov	r0, r10
	bl	view_port_is_enabled
	cmp	r0, #0
	beq	.L20
	mov	r0, r10
	bl	view_port_get_width
	subs	r6, r0, #0
	it	eq
	moveq	r6, #8
	sub	r8, r8, #2
	movs	r3, #10
	sub	r8, r8, r6
	str	r3, [sp]
	and	r8, r8, #255
	adds	r3, r6, #2
	ldr	r0, [r4, #72]
	movs	r2, #1
	add	r1, r8, #-1
	bl	canvas_frame_set
	adds	r5, r5, #2
	ldrb	r3, [r7, #56]	@ zero_extendqisi2
	uxtab	r5, r6, r5
	uxtb	r5, r5
	cbz	r3, .L22
	movs	r1, #0
	ldr	r0, [r4, #72]
	bl	canvas_set_color
	ldr	fp, [r4, #72]
	mov	r0, fp
	bl	canvas_width
	str	r0, [sp, #12]
	ldr	r0, [r4, #72]
	bl	canvas_height
	ldr	r3, [sp, #12]
	str	r0, [sp]
	adds	r3, r3, #1
	movs	r2, #0
	mov	r1, #-1
	mov	r0, fp
	bl	canvas_draw_box
.L22:
	ldr	r0, [r4, #72]
	movs	r1, #1
	bl	canvas_set_color
	ldrb	r1, [r7, #56]	@ zero_extendqisi2
	movs	r3, #8
	str	r3, [sp]
	ldr	r0, [r4, #72]
	sub	r1, r8, r1
	mov	r3, r6
	movs	r2, #2
	bl	canvas_frame_set
	ldr	r1, [r4, #72]
	mov	r0, r10
	bl	view_port_draw
.L20:
	add	r9, r9, #1
	b	.L19
.L40:
	mov	r10, #0
	mov	r8, #2
	mov	r6, r10
	b	.L28
.L66:
	.align	2
.L65:
	.word	momentum_settings
	.word	I_Background_128x11
.L33:
	adds	r3, r5, r6
	cmp	r3, #127
	bgt	.L37
	ldr	r3, [r4, #44]
	ldr	fp, [r3, r10, lsl #2]
	mov	r0, fp
	bl	view_port_is_enabled
	cmp	r0, #0
	beq	.L30
	mov	r0, fp
	bl	view_port_get_width
	movs	r3, #10
	subs	r9, r0, #0
	str	r3, [sp]
	it	eq
	moveq	r9, #8
	add	r3, r9, #2
	ldr	r0, [r4, #72]
	movs	r2, #1
	add	r1, r8, #-1
	bl	canvas_frame_set
	ldrb	r3, [r7, #56]	@ zero_extendqisi2
	cbz	r3, .L32
	movs	r1, #0
	ldr	r0, [r4, #72]
	bl	canvas_set_color
	ldr	r3, [r4, #72]
	str	r3, [sp, #12]
	mov	r0, r3
	bl	canvas_width
	str	r0, [sp, #20]
	ldr	r0, [r4, #72]
	bl	canvas_height
	movs	r2, #0
	str	r0, [sp]
	ldr	r3, [sp, #20]
	ldr	r0, [sp, #12]
	mov	r1, r2
	bl	canvas_draw_box
.L32:
	ldr	r0, [r4, #72]
	movs	r1, #1
	bl	canvas_set_color
	movs	r3, #8
	str	r3, [sp]
	mov	r1, r8
	ldr	r0, [r4, #72]
	mov	r3, r9
	movs	r2, #2
	bl	canvas_frame_set
	ldr	r1, [r4, #72]
	mov	r0, fp
	adds	r6, r6, #2
	add	r8, r8, #2
	bl	view_port_draw
	uxtab	r6, r9, r6
	uxtab	r8, r9, r8
	uxtb	r6, r6
	uxtb	r8, r8
.L30:
	add	r10, r10, #1
.L28:
	ldr	r3, [r4, #36]
	cmp	r3, r10
	bhi	.L33
.L37:
	ldr	r3, [sp, #16]
	cmp	r3, #0
	beq	.L35
	ldr	r0, .L67
	bl	icon_get_width
	movs	r3, #10
	str	r3, [sp]
	uxtb	r5, r0
	adds	r3, r5, #2
	ldr	r0, [r4, #72]
	movs	r2, #1
	add	r1, r8, #-1
	bl	canvas_frame_set
	ldrb	r3, [r7, #56]	@ zero_extendqisi2
	cbz	r3, .L38
	movs	r1, #0
	ldr	r0, [r4, #72]
	bl	canvas_set_color
	ldr	r10, [r4, #72]
	mov	r0, r10
	bl	canvas_width
	mov	r9, r0
	ldr	r0, [r4, #72]
	bl	canvas_height
	movs	r2, #0
	str	r0, [sp]
	mov	r3, r9
	mov	r1, r2
	mov	r0, r10
	bl	canvas_draw_box
.L38:
	ldr	r0, [r4, #72]
	movs	r1, #1
	bl	canvas_set_color
	movs	r3, #8
	str	r3, [sp]
	ldr	r0, [r4, #72]
	mov	r3, r5
	movs	r2, #2
	mov	r1, r8
	bl	canvas_frame_set
	movs	r2, #0
	ldr	r3, .L67
	ldr	r0, [r4, #72]
	mov	r1, r2
	adds	r6, r6, #2
	bl	canvas_draw_icon
	uxtab	r6, r5, r6
	uxtb	r6, r6
.L35:
	cmp	r6, #0
	beq	.L14
	movs	r3, #13
	str	r3, [sp]
	movs	r2, #0
	adds	r3, r6, #3
	ldr	r0, [r4, #72]
	mov	r1, r2
	bl	canvas_frame_set
	ldrb	r3, [r7, #56]	@ zero_extendqisi2
	cmp	r3, #0
	beq	.L14
	ldr	r7, [r4, #72]
	mov	r0, r7
	bl	canvas_width
	mov	r6, r0
	ldr	r0, [r4, #72]
	bl	canvas_height
	movs	r5, #1
	movs	r2, #0
	mov	r3, r6
	mov	r1, r2
	strd	r0, r5, [sp]
	mov	r0, r7
	bl	canvas_draw_rframe
	ldr	r8, [r4, #72]
	mov	r0, r8
	bl	canvas_width
	mov	r6, r0
	ldr	r0, [r4, #72]
	bl	canvas_width
	mov	r7, r0
	ldr	r0, [r4, #72]
	bl	canvas_height
	subs	r0, r0, #2
	subs	r3, r7, #2
	mov	r2, r5
	subs	r1, r6, #2
	str	r0, [sp]
	mov	r0, r8
	bl	canvas_draw_line
	ldr	r8, [r4, #72]
	mov	r0, r8
	bl	canvas_height
	mov	r6, r0
	ldr	r0, [r4, #72]
	bl	canvas_width
	mov	r7, r0
	ldr	r0, [r4, #72]
	bl	canvas_height
	subs	r0, r0, #2
	str	r0, [sp]
	subs	r3, r7, #2
	subs	r2, r6, #2
	mov	r1, r5
	mov	r0, r8
	bl	canvas_draw_line
	b	.L14
.L68:
	.align	2
.L67:
	.word	I_Hidden_window_9x8
	.size	gui_redraw_status_bar.part.0, .-gui_redraw_status_bar.part.0
	.section	.text.gui_view_port_find_enabled,"ax",%progbits
	.align	1
	.global	gui_view_port_find_enabled
	.syntax unified
	.thumb
	.thumb_func
	.type	gui_view_port_find_enabled, %function
gui_view_port_find_enabled:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, lr}
	ldr	r4, [r0]
	mov	r5, r0
	subs	r4, r4, #1
.L70:
	ldr	r3, [r5]
	cmp	r4, r3
	bcc	.L72
	movs	r6, #0
	b	.L69
.L72:
	ldr	r3, [r5, #8]
	ldr	r6, [r3, r4, lsl #2]
	mov	r0, r6
	bl	view_port_is_enabled
	subs	r4, r4, #1
	cmp	r0, #0
	beq	.L70
.L69:
	mov	r0, r6
	pop	{r4, r5, r6, pc}
	.size	gui_view_port_find_enabled, .-gui_view_port_find_enabled
	.section	.text.gui_redraw_desktop.isra.0,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	gui_redraw_desktop.isra.0, %function
gui_redraw_desktop.isra.0:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r4, lr}
	mov	r4, r0
	movs	r1, #0
	ldr	r0, [r0, #72]
	bl	canvas_set_orientation
	movs	r3, #64
	str	r3, [sp]
	movs	r2, #0
	ldr	r0, [r4, #72]
	movs	r3, #128
	mov	r1, r2
	bl	canvas_frame_set
	add	r0, r4, #12
	bl	gui_view_port_find_enabled
	cbz	r0, .L73
	ldr	r1, [r4, #72]
	add	sp, sp, #8
	@ sp needed
	pop	{r4, lr}
	b	view_port_draw
.L73:
	add	sp, sp, #8
	@ sp needed
	pop	{r4, pc}
	.size	gui_redraw_desktop.isra.0, .-gui_redraw_desktop.isra.0
	.section	.text.gui_update,"ax",%progbits
	.align	1
	.global	gui_update
	.syntax unified
	.thumb
	.thumb_func
	.type	gui_update, %function
gui_update:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	ldrb	r3, [r0, #10]	@ zero_extendqisi2
	cbnz	r3, .L75
	ldr	r0, [r0]
	movs	r1, #1
	b	furi_thread_flags_set
.L75:
	bx	lr
	.size	gui_update, .-gui_update
	.section	.text.gui_lock,"ax",%progbits
	.align	1
	.global	gui_lock
	.syntax unified
	.thumb
	.thumb_func
	.type	gui_lock, %function
gui_lock:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, lr}
	ldr	r0, [r0, #4]
	mov	r1, #-1
	bl	furi_mutex_acquire
	cbz	r0, .L77
	bl	gui_lock.part.0
.L77:
	pop	{r3, pc}
	.size	gui_lock, .-gui_lock
	.section	.text.gui_unlock,"ax",%progbits
	.align	1
	.global	gui_unlock
	.syntax unified
	.thumb
	.thumb_func
	.type	gui_unlock, %function
gui_unlock:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, lr}
	ldr	r0, [r0, #4]
	bl	furi_mutex_release
	cbz	r0, .L79
	bl	gui_unlock.part.0
.L79:
	pop	{r3, pc}
	.size	gui_unlock, .-gui_unlock
	.section	.text.gui_active_view_port_count,"ax",%progbits
	.align	1
	.global	gui_active_view_port_count
	.syntax unified
	.thumb
	.thumb_func
	.type	gui_active_view_port_count, %function
gui_active_view_port_count:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	cmp	r1, #4
	push	{r3, r4, r5, r6, r7, lr}
	mov	r5, r0
	mov	r4, r1
	bls	.L82
	mov	ip, #2
	.syntax unified
	sukima758:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L82:
	bl	gui_lock
	movs	r3, #12
	mla	r1, r4, r3, r3
	adds	r7, r5, r1
	ldr	r4, [r5, r1]
	movs	r6, #0
	subs	r4, r4, #1
.L83:
	ldr	r3, [r7]
	cmp	r3, r4
	bhi	.L85
	mov	r0, r5
	bl	gui_unlock
	mov	r0, r6
	pop	{r3, r4, r5, r6, r7, pc}
.L85:
	ldr	r3, [r7, #8]
	ldr	r0, [r3, r4, lsl #2]
	bl	view_port_is_enabled
	cbz	r0, .L84
	adds	r6, r6, #1
.L84:
	subs	r4, r4, #1
	b	.L83
	.size	gui_active_view_port_count, .-gui_active_view_port_count
	.section	.text.gui_add_view_port,"ax",%progbits
	.align	1
	.global	gui_add_view_port
	.syntax unified
	.thumb
	.thumb_func
	.type	gui_add_view_port, %function
gui_add_view_port:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, lr}
	mov	r5, r1
	mov	r6, r2
	mov	r4, r0
	cbnz	r0, .L90
.L102:
	mov	ip, #2
	.syntax unified
	sukima813:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L90:
	cmp	r1, #0
	beq	.L102
	cmp	r2, #4
	bhi	.L102
	mov	r0, r1
	bl	view_port_get_orientation
	cmp	r6, #4
	beq	.L93
	subs	r3, r0, #2
	uxtb	r3, r3
	cmp	r3, #1
	bls	.L102
.L93:
	mov	r0, r4
	bl	gui_lock
	movs	r0, #12
	mla	r0, r6, r0, r0
	add	r0, r0, r4
	bl	ViewPortArray_push_raw
	cbz	r0, .L94
	str	r5, [r0]
.L94:
	mov	r1, r4
	mov	r0, r5
	bl	view_port_gui_set
	mov	r0, r4
	bl	gui_unlock
	mov	r0, r4
	pop	{r4, r5, r6, lr}
	b	gui_update
	.size	gui_add_view_port, .-gui_add_view_port
	.section	.text.gui_remove_view_port,"ax",%progbits
	.align	1
	.global	gui_remove_view_port
	.syntax unified
	.thumb
	.thumb_func
	.type	gui_remove_view_port, %function
gui_remove_view_port:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, r8, lr}
	mov	r5, r1
	mov	r4, r0
	cbnz	r0, .L104
.L113:
	mov	ip, #2
	.syntax unified
	sukima872:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L104:
	cmp	r1, #0
	beq	.L113
	bl	gui_lock
	movs	r1, #0
	mov	r0, r5
	bl	view_port_gui_set
	add	r6, r4, #12
	add	r8, r4, #72
.L110:
	movs	r7, #0
.L106:
	ldr	r3, [r6]
	cmp	r7, r3
	bcc	.L109
	adds	r6, r6, #12
	cmp	r6, r8
	bne	.L110
	ldr	r3, [r4, #88]
	cmp	r3, r5
	it	eq
	moveq	r3, #0
	mov	r0, r4
	it	eq
	streq	r3, [r4, #88]
	bl	gui_unlock
	mov	r0, r4
	pop	{r4, r5, r6, r7, r8, lr}
	b	gui_update
.L109:
	ldr	r3, [r6, #8]
	ldr	r3, [r3, r7, lsl #2]
	cmp	r3, r5
	bne	.L107
	mov	r1, r7
	mov	r0, r6
	bl	ViewPortArray_remove.isra.0
	b	.L106
.L107:
	adds	r7, r7, #1
	b	.L106
	.size	gui_remove_view_port, .-gui_remove_view_port
	.section	.text.gui_view_port_send_to_front,"ax",%progbits
	.align	1
	.global	gui_view_port_send_to_front
	.syntax unified
	.thumb
	.thumb_func
	.type	gui_view_port_send_to_front, %function
gui_view_port_send_to_front:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, r8, r9, r10, lr}
	mov	r5, r1
	mov	r4, r0
	cbnz	r0, .L115
.L130:
	mov	ip, #2
	.syntax unified
	sukima940:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L115:
	cmp	r1, #0
	beq	.L130
	bl	gui_lock
	add	r6, r4, #12
	mov	r9, #0
	mov	r8, #5
.L122:
	movs	r7, #0
	uxtb	r10, r9
.L117:
	ldr	r3, [r6]
	cmp	r7, r3
	bcc	.L121
	add	r9, r9, #1
	cmp	r9, #5
	add	r6, r6, #12
	bne	.L122
	cmp	r8, #5
	beq	.L130
	movs	r0, #12
	mla	r0, r8, r0, r0
	add	r0, r0, r4
	bl	ViewPortArray_push_raw
	cbz	r0, .L124
	str	r5, [r0]
.L124:
	mov	r0, r4
	bl	gui_unlock
	mov	r0, r4
	pop	{r4, r5, r6, r7, r8, r9, r10, lr}
	b	gui_update
.L121:
	ldr	r3, [r6, #8]
	ldr	r3, [r3, r7, lsl #2]
	cmp	r3, r5
	bne	.L118
	mov	r1, r7
	mov	r0, r6
	bl	ViewPortArray_remove.isra.0
	cmp	r8, #5
	bne	.L130
	mov	r8, r10
	b	.L117
.L118:
	adds	r7, r7, #1
	b	.L117
	.size	gui_view_port_send_to_front, .-gui_view_port_send_to_front
	.section	.text.gui_view_port_send_to_back,"ax",%progbits
	.align	1
	.global	gui_view_port_send_to_back
	.syntax unified
	.thumb
	.thumb_func
	.type	gui_view_port_send_to_back, %function
gui_view_port_send_to_back:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, r6, r7, r8, r9, lr}
	mov	r4, r0
	mov	r7, r1
	add	r5, r4, #12
	bl	gui_lock
	mov	r8, #0
	movs	r3, #5
.L136:
	movs	r6, #0
	uxtb	r9, r8
.L132:
	ldr	r2, [r5]
	cmp	r6, r2
	bcc	.L135
	add	r8, r8, #1
	cmp	r8, #5
	add	r5, r5, #12
	bne	.L136
	movs	r5, #12
	mla	r5, r3, r5, r5
	adds	r6, r4, r5
	ldr	r2, [r4, r5]
	ldr	r3, [r6, #4]
	cmp	r2, r3
	bcc	.L137
	cmp	r3, #8
	mov	r1, r3
	it	cc
	movcc	r1, #8
	cmp	r3, r1, lsl #1
	lsl	r8, r1, #1
	bcc	.L138
.L140:
	bl	abort
.L135:
	ldr	r2, [r5, #8]
	ldr	r2, [r2, r6, lsl #2]
	cmp	r2, r7
	bne	.L133
	mov	r1, r6
	mov	r0, r5
	bl	ViewPortArray_remove.isra.0
	mov	r3, r9
	b	.L132
.L133:
	adds	r6, r6, #1
	b	.L132
.L138:
	cmp	r8, #1073741824
	bcs	.L140
	ldr	r0, [r6, #8]
	lsls	r1, r1, #3
	bl	realloc
	cmp	r0, #0
	beq	.L140
	strd	r8, r0, [r6, #4]
.L137:
	ldr	r1, [r6, #8]
	ldr	r2, [r4, r5]
	adds	r0, r1, #4
	lsls	r2, r2, #2
	bl	memmove
	ldr	r3, [r4, r5]
	adds	r3, r3, #1
	str	r3, [r4, r5]
	ldr	r3, [r6, #8]
	mov	r0, r4
	str	r7, [r3]
	bl	gui_unlock
	mov	r0, r4
	pop	{r3, r4, r5, r6, r7, r8, r9, lr}
	b	gui_update
	.size	gui_view_port_send_to_back, .-gui_view_port_send_to_back
	.section	.text.gui_add_framebuffer_callback,"ax",%progbits
	.align	1
	.global	gui_add_framebuffer_callback
	.syntax unified
	.thumb
	.thumb_func
	.type	gui_add_framebuffer_callback, %function
gui_add_framebuffer_callback:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	mov	r4, r0
	cbnz	r0, .L147
	mov	ip, #2
	.syntax unified
	sukima1120:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L147:
	ldr	r0, [r0, #72]
	bl	canvas_add_framebuffer_callback
	mov	r0, r4
	pop	{r4, lr}
	b	gui_update
	.size	gui_add_framebuffer_callback, .-gui_add_framebuffer_callback
	.section	.text.gui_remove_framebuffer_callback,"ax",%progbits
	.align	1
	.global	gui_remove_framebuffer_callback
	.syntax unified
	.thumb
	.thumb_func
	.type	gui_remove_framebuffer_callback, %function
gui_remove_framebuffer_callback:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, lr}
	cbnz	r0, .L149
	mov	ip, #2
	.syntax unified
	sukima1142:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L149:
	pop	{r3, lr}
	ldr	r0, [r0, #72]
	b	canvas_remove_framebuffer_callback
	.size	gui_remove_framebuffer_callback, .-gui_remove_framebuffer_callback
	.section	.text.gui_get_framebuffer_size,"ax",%progbits
	.align	1
	.global	gui_get_framebuffer_size
	.syntax unified
	.thumb
	.thumb_func
	.type	gui_get_framebuffer_size, %function
gui_get_framebuffer_size:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, lr}
	cbnz	r0, .L151
	mov	ip, #2
	.syntax unified
	sukima1162:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L151:
	pop	{r3, lr}
	ldr	r0, [r0, #72]
	b	canvas_get_buffer_size
	.size	gui_get_framebuffer_size, .-gui_get_framebuffer_size
	.section	.text.gui_set_hide_statusbar,"ax",%progbits
	.align	1
	.global	gui_set_hide_statusbar
	.syntax unified
	.thumb
	.thumb_func
	.type	gui_set_hide_statusbar, %function
gui_set_hide_statusbar:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, lr}
	mov	r4, r0
	mov	r5, r1
	bl	gui_lock
	ldrh	r3, [r4, #92]
	cbz	r5, .L153
	adds	r3, r3, #1
.L155:
	uxth	r3, r3
	mov	r0, r4
	strh	r3, [r4, #92]	@ movhi
	bl	gui_unlock
	mov	r0, r4
	pop	{r3, r4, r5, lr}
	b	gui_update
.L153:
	subs	r3, r3, #1
	b	.L155
	.size	gui_set_hide_statusbar, .-gui_set_hide_statusbar
	.section	.text.gui_set_lockdown,"ax",%progbits
	.align	1
	.global	gui_set_lockdown
	.syntax unified
	.thumb
	.thumb_func
	.type	gui_set_lockdown, %function
gui_set_lockdown:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, lr}
	mov	r5, r1
	mov	r4, r0
	cbnz	r0, .L157
	mov	ip, #2
	.syntax unified
	sukima1214:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L157:
	bl	gui_lock
	mov	r0, r4
	strb	r5, [r4, #8]
	bl	gui_unlock
	mov	r0, r4
	pop	{r3, r4, r5, lr}
	b	gui_update
	.size	gui_set_lockdown, .-gui_set_lockdown
	.section	.text.gui_set_lockdown_inhibit,"ax",%progbits
	.align	1
	.global	gui_set_lockdown_inhibit
	.syntax unified
	.thumb
	.thumb_func
	.type	gui_set_lockdown_inhibit, %function
gui_set_lockdown_inhibit:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, lr}
	mov	r5, r1
	mov	r4, r0
	cbnz	r0, .L159
	mov	ip, #2
	.syntax unified
	sukima1240:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L159:
	bl	gui_lock
	mov	r0, r4
	strb	r5, [r4, #9]
	bl	gui_unlock
	mov	r0, r4
	pop	{r3, r4, r5, lr}
	b	gui_update
	.size	gui_set_lockdown_inhibit, .-gui_set_lockdown_inhibit
	.section	.text.gui_is_lockdown,"ax",%progbits
	.align	1
	.global	gui_is_lockdown
	.syntax unified
	.thumb
	.thumb_func
	.type	gui_is_lockdown, %function
gui_is_lockdown:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, lr}
	mov	r3, r0
	cbnz	r0, .L161
	bl	gui_is_lockdown.part.0
.L161:
	ldrb	r0, [r0, #8]	@ zero_extendqisi2
	cbz	r0, .L162
	ldrb	r0, [r3, #9]	@ zero_extendqisi2
	eor	r0, r0, #1
.L162:
	and	r0, r0, #1
	pop	{r3, pc}
	.size	gui_is_lockdown, .-gui_is_lockdown
	.section	.text.gui_direct_draw_acquire,"ax",%progbits
	.align	1
	.global	gui_direct_draw_acquire
	.syntax unified
	.thumb
	.thumb_func
	.type	gui_direct_draw_acquire, %function
gui_direct_draw_acquire:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r4, lr}
	mov	r4, r0
	cbnz	r0, .L165
	mov	ip, #2
	.syntax unified
	sukima1295:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L165:
	bl	gui_lock
	movs	r3, #1
	strb	r3, [r4, #10]
	mov	r0, r4
	bl	gui_unlock
	ldr	r0, [r4, #72]
	movs	r1, #0
	bl	canvas_set_orientation
	movs	r3, #64
	movs	r2, #0
	str	r3, [sp]
	mov	r1, r2
	movs	r3, #128
	ldr	r0, [r4, #72]
	bl	canvas_frame_set
	ldr	r0, [r4, #72]
	bl	canvas_reset
	ldr	r0, [r4, #72]
	bl	canvas_commit
	ldr	r0, [r4, #72]
	add	sp, sp, #8
	@ sp needed
	pop	{r4, pc}
	.size	gui_direct_draw_acquire, .-gui_direct_draw_acquire
	.section	.text.gui_direct_draw_release,"ax",%progbits
	.align	1
	.global	gui_direct_draw_release
	.syntax unified
	.thumb
	.thumb_func
	.type	gui_direct_draw_release, %function
gui_direct_draw_release:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	mov	r4, r0
	cbnz	r0, .L167
	mov	ip, #2
	.syntax unified
	sukima1339:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L167:
	ldr	r0, [r0, #72]
	bl	canvas_reset
	ldr	r0, [r4, #72]
	bl	canvas_commit
	mov	r0, r4
	bl	gui_lock
	movs	r3, #0
	mov	r0, r4
	strb	r3, [r4, #10]
	bl	gui_unlock
	mov	r0, r4
	pop	{r4, lr}
	b	gui_update
	.size	gui_direct_draw_release, .-gui_direct_draw_release
	.section	.rodata.gui_alloc.str1.1,"aMS",%progbits,1
.LC0:
	.ascii	"input_events\000"
.LC1:
	.ascii	"ascii_events\000"
.LC2:
	.ascii	"storage\000"
	.section	.text.gui_alloc,"ax",%progbits
	.align	1
	.global	gui_alloc
	.syntax unified
	.thumb
	.thumb_func
	.type	gui_alloc, %function
gui_alloc:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	movs	r0, #104
	bl	malloc
	mov	r4, r0
	bl	furi_thread_get_current_id
	str	r0, [r4]
	movs	r0, #0
	bl	furi_mutex_alloc
	mov	r3, r4
	str	r0, [r4, #4]
	add	r1, r4, #60
	movs	r2, #0
.L169:
	str	r2, [r3, #20]
	strd	r2, r2, [r3, #12]
	adds	r3, r3, #12
	cmp	r3, r1
	bne	.L169
	bl	canvas_init
	movs	r1, #8
	str	r0, [r4, #72]
	mov	r0, r1
	bl	furi_message_queue_alloc
	str	r0, [r4, #76]
	ldr	r0, .L171
	bl	furi_record_open
	movs	r1, #1
	str	r0, [r4, #80]
	movs	r0, #8
	bl	furi_message_queue_alloc
	str	r0, [r4, #96]
	ldr	r0, .L171+4
	bl	furi_record_open
	mov	r2, r4
	str	r0, [r4, #100]
	ldr	r1, .L171+8
	ldr	r0, [r4, #80]
	bl	furi_pubsub_subscribe
	mov	r2, r4
	ldr	r1, .L171+12
	ldr	r0, [r4, #100]
	bl	furi_pubsub_subscribe
	ldr	r0, .L171+16
	bl	furi_record_open
	movs	r2, #2
	ldr	r1, [r0, #76]
	mov	r0, r4
	bl	gui_add_view_port
	ldr	r0, .L171+16
	bl	furi_record_close
	mov	r0, r4
	pop	{r4, pc}
.L172:
	.align	2
.L171:
	.word	.LC0
	.word	.LC1
	.word	gui_input_events_callback
	.word	gui_ascii_events_callback
	.word	.LC2
	.size	gui_alloc, .-gui_alloc
	.section	.rodata.gui_srv.str1.1,"aMS",%progbits,1
.LC3:
	.ascii	"gui\000"
@ Furi log format
.LC4:
	.ascii	"non-complementary input, discarding key"
	.ascii	": %s type: %s, sequence: %p\000"
.LC5:
	.ascii	"GuiSrv\000"
@ Furi log format
.LC6:
	.ascii	"ViewPort changed while key press %p -> "
	.ascii	"%p. Sending key: %s, type: %s, sequence: %p to prev"
	.ascii	"ious view port\000"
@ Furi log format
.LC7:
	.ascii	"ViewPort changed while key press %p -> "
	.ascii	"%p. Discarding key: %s, type: %s, sequence: %p\000"
	.section	.text.gui_srv,"ax",%progbits
	.align	1
	.global	gui_srv
	.syntax unified
	.thumb
	.thumb_func
	.type	gui_srv, %function
gui_srv:
	@ args = 0, pretend = 0, frame = 8
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, r8, r9, r10, fp, lr}
	sub	sp, sp, #28
	bl	gui_alloc
	mov	r1, r0
	mov	r4, r0
	ldr	r0, .L244
	ldr	r8, .L244+16
	ldr	r7, .L244+4
	ldr	r9, .L244+20
	bl	furi_record_create
.L207:
	movs	r1, #0
	mov	r2, #-1
	movs	r0, #7
	bl	furi_thread_flags_wait
	lsls	r1, r0, #30
	mov	r6, r0
	bpl	.L175
.L174:
	ldr	r0, [r4, #76]
	movs	r2, #0
	add	r1, sp, #16
	bl	furi_message_queue_get
	cmp	r0, #0
	beq	.L197
.L175:
	lsls	r2, r6, #29
	bpl	.L199
	add	r5, r4, #60
.L198:
	ldr	r0, [r4, #96]
	movs	r2, #0
	add	r1, sp, #16
	bl	furi_message_queue_get
	cmp	r0, #0
	beq	.L206
.L199:
	lsls	r3, r6, #31
	bpl	.L207
	movs	r0, #1
	bl	furi_thread_flags_clear
	mov	r0, r4
	bl	gui_lock
	ldrb	r3, [r4, #10]	@ zero_extendqisi2
	cmp	r3, #0
	bne	.L208
	ldr	r0, [r4, #72]
	bl	canvas_reset
	mov	r0, r4
	bl	gui_is_lockdown
	mov	r5, r0
	cmp	r0, #0
	beq	.L209
	mov	r0, r4
	bl	gui_redraw_desktop.isra.0
	add	r0, r4, #24
	bl	gui_view_port_find_enabled
	cmp	r0, #0
	bne	.L218
	add	r0, r4, #60
	bl	gui_view_port_find_enabled
	subs	r1, r0, #0
	it	ne
	movne	r1, #1
.L210:
	ldr	r3, .L244+8
	ldrb	r3, [r3, #50]	@ zero_extendqisi2
	cmp	r3, #0
	beq	.L212
	ldrh	r3, [r4, #92]
	cmp	r3, #0
	bne	.L212
.L240:
	mov	r0, r4
	bl	gui_redraw_status_bar.part.0
	b	.L212
.L197:
	ldrb	r1, [sp, #21]	@ zero_extendqisi2
	ldrb	r0, [sp, #20]	@ zero_extendqisi2
	ldrb	r3, [r4, #84]	@ zero_extendqisi2
	mov	r10, #1
	cmp	r1, #1
	lsl	r10, r10, r0
	bne	.L176
	bic	r3, r3, r10
	strb	r3, [r4, #84]
.L177:
	mov	r0, r4
	bl	gui_lock
	ldrb	r3, [r4, #10]	@ zero_extendqisi2
	cbz	r3, .L180
	ldr	r3, [r4, #88]
	cmp	r3, #0
	beq	.L181
.L180:
	mov	r0, r4
	bl	gui_is_lockdown
	uxtb	r10, r10
	mvn	r10, r10
	cmp	r0, #0
	beq	.L182
.L189:
	add	r0, r4, #12
	bl	gui_view_port_find_enabled
	ldrb	r3, [r4, #84]	@ zero_extendqisi2
	tst	r3, r10
	mov	r5, r0
	bne	.L192
	ldrb	r3, [sp, #21]	@ zero_extendqisi2
	cmp	r3, #0
	beq	.L193
.L192:
	cmp	r5, #0
	bne	.L186
.L195:
	ldr	r10, [r4, #88]
	ldrb	r0, [sp, #20]	@ zero_extendqisi2
	cmp	r10, #0
	beq	.L196
	ldrb	r3, [sp, #21]	@ zero_extendqisi2
	cmp	r3, #1
	bne	.L196
	bl	input_get_key_name
	mov	fp, r0
	ldrb	r0, [sp, #21]	@ zero_extendqisi2
	bl	input_get_type_name
	ldr	r3, [sp, #16]
	mov	r1, r7
	strd	r0, r3, [sp, #8]
	strd	r5, fp, [sp]
	movs	r0, #5
	mov	r3, r10
	mov	r2, r9
	bl	furi_log_print_format
	ldr	r0, [r4, #88]
	add	r1, sp, #16
	b	.L238
.L176:
	uxtb	r2, r10
	cbnz	r1, .L178
	orrs	r2, r2, r3
	strb	r2, [r4, #84]
	b	.L177
.L178:
	tst	r2, r3
	bne	.L177
	bl	input_get_key_name
	mov	r5, r0
	ldrb	r0, [sp, #21]	@ zero_extendqisi2
	bl	input_get_type_name
	ldr	r3, [sp, #16]
	ldr	r2, .L244+12
	strd	r0, r3, [sp]
	mov	r1, r7
	mov	r3, r5
	movs	r0, #5
	bl	furi_log_print_format
	b	.L174
.L182:
	add	r0, r4, #60
	bl	gui_view_port_find_enabled
	mov	r5, r0
	cbz	r0, .L184
.L243:
	ldrb	r3, [r4, #84]	@ zero_extendqisi2
	tst	r3, r10
	bne	.L186
	ldrb	r3, [sp, #21]	@ zero_extendqisi2
	cbz	r3, .L191
.L186:
	ldr	r3, [r4, #88]
	cmp	r3, r5
	bne	.L195
	add	r1, sp, #16
	mov	r0, r5
.L238:
	bl	view_port_input
.L181:
	mov	r0, r4
	bl	gui_unlock
	b	.L174
.L184:
	add	r0, r4, #24
	bl	gui_view_port_find_enabled
	mov	r5, r0
	cmp	r0, #0
	bne	.L243
	b	.L189
.L191:
	str	r5, [r4, #88]
	b	.L186
.L193:
	str	r0, [r4, #88]
	b	.L192
.L196:
	bl	input_get_key_name
	mov	fp, r0
	ldrb	r0, [sp, #21]	@ zero_extendqisi2
	bl	input_get_type_name
	ldr	r3, [sp, #16]
	strd	r5, fp, [sp]
	strd	r0, r3, [sp, #8]
	mov	r2, r8
	mov	r3, r10
	mov	r1, r7
	movs	r0, #5
	bl	furi_log_print_format
	b	.L181
.L206:
	mov	r0, r4
	bl	gui_lock
	ldrb	r3, [r4, #10]	@ zero_extendqisi2
	cbnz	r3, .L201
	mov	r0, r4
	bl	gui_is_lockdown
	cbz	r0, .L202
.L239:
	add	r0, r4, #12
	bl	gui_view_port_find_enabled
	cbnz	r0, .L204
.L201:
	mov	r0, r4
	bl	gui_unlock
	b	.L198
.L202:
	mov	r0, r5
	bl	gui_view_port_find_enabled
	cbnz	r0, .L204
	add	r0, r4, #24
	bl	gui_view_port_find_enabled
	cmp	r0, #0
	beq	.L239
.L204:
	add	r1, sp, #16
	bl	view_port_ascii
	b	.L201
.L218:
	movs	r1, #1
	b	.L210
.L209:
	mov	r1, r0
	ldr	r0, [r4, #72]
	bl	canvas_set_orientation
	movs	r3, #64
	str	r3, [sp]
	mov	r2, r5
	mov	r1, r5
	ldr	r0, [r4, #72]
	movs	r3, #128
	bl	canvas_frame_set
	add	r0, r4, #60
	bl	gui_view_port_find_enabled
	mov	r5, r0
	cbz	r0, .L214
	ldr	r1, [r4, #72]
	bl	view_port_draw
.L212:
	ldr	r0, [r4, #72]
	bl	canvas_commit
.L208:
	mov	r0, r4
	bl	gui_unlock
	b	.L207
.L214:
	mov	r1, r0
	ldr	r0, [r4, #72]
	bl	canvas_set_orientation
	movs	r3, #51
	str	r3, [sp]
	ldr	r0, [r4, #72]
	movs	r3, #128
	movs	r2, #13
	mov	r1, r5
	bl	canvas_frame_set
	add	r0, r4, #24
	bl	gui_view_port_find_enabled
	cbz	r0, .L215
	ldr	r1, [r4, #72]
	bl	view_port_draw
.L216:
	ldrh	r1, [r4, #92]
	cmp	r1, #0
	bne	.L212
	b	.L240
.L215:
	mov	r0, r4
	bl	gui_redraw_desktop.isra.0
	b	.L216
.L245:
	.align	2
.L244:
	.word	.LC3
	.word	.LC5
	.word	momentum_settings
	.word	.LC4
	.word	.LC7
	.word	.LC6
	.size	gui_srv, .-gui_srv
@ The same code is also used as:
	.global	folded_applications_services_gui_gui_c_ViewPortArray_push_raw
	.thumb_set	folded_applications_services_gui_gui_c_ViewPortArray_push_raw, ViewPortArray_push_raw
