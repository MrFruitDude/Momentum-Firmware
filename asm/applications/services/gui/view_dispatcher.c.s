@ Main firmware build of applications/services/gui/view_dispatcher.c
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
	.file	"view_dispatcher.c"
	.text
	.section	.text.ViewDict_get,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	ViewDict_get, %function
ViewDict_get:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	ldr	r3, [r0, #12]
	eor	r2, r1, r1, lsl #11
	subs	r3, r3, #1
	ands	r3, r3, r2
	ldr	r2, [r0, #20]
	ldr	r0, [r2, r3, lsl #2]
.L2:
	cbnz	r0, .L5
	bx	lr
.L5:
	ldr	r3, [r0, #4]
	cmp	r3, r1
	bne	.L3
	adds	r0, r0, #8
	bx	lr
.L3:
	ldr	r0, [r0]
	b	.L2
	.size	ViewDict_get, .-ViewDict_get
	.section	.text.view_dispatcher_handle_tick_event,"ax",%progbits
	.align	1
	.global	view_dispatcher_handle_tick_event
	.syntax unified
	.thumb
	.thumb_func
	.type	view_dispatcher_handle_tick_event, %function
view_dispatcher_handle_tick_event:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	ldr	r3, [r0, #68]
	cbz	r3, .L6
	ldr	r0, [r0, #76]
	bx	r3	@ indirect register sibling call
.L6:
	bx	lr
	.size	view_dispatcher_handle_tick_event, .-view_dispatcher_handle_tick_event
	.section	.text.view_dispatcher_draw_callback,"ax",%progbits
	.align	1
	.global	view_dispatcher_draw_callback
	.syntax unified
	.thumb
	.thumb_func
	.type	view_dispatcher_draw_callback, %function
view_dispatcher_draw_callback:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	mov	r3, r0
	ldr	r0, [r1, #48]
	cbz	r0, .L8
	mov	r1, r3
	b	view_draw
.L8:
	bx	lr
	.size	view_dispatcher_draw_callback, .-view_dispatcher_draw_callback
	.section	.text.ViewDict_array_list_pair_resize,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	ViewDict_array_list_pair_resize, %function
ViewDict_array_list_pair_resize:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	ldr	r3, [r0]
	cmp	r3, r1
	push	{r4, r5, r6, r7, r8, lr}
	mov	r4, r0
	mov	r5, r1
	bhi	.L23
	bcs	.L10
	ldr	r3, [r0, #4]
	cmp	r1, r3
	bls	.L17
	cmp	r1, #1073741824
	bcc	.L18
.L19:
	bl	abort
.L15:
	ldr	r3, [r4, #8]
	ldr	r0, [r3, r6, lsl #2]
	str	r7, [r3, r6, lsl #2]
.L13:
	cbnz	r0, .L14
	adds	r6, r6, #1
.L11:
	ldr	r3, [r4]
	cmp	r3, r6
	bhi	.L15
.L22:
	str	r5, [r4]
.L10:
	pop	{r4, r5, r6, r7, r8, pc}
.L14:
	ldr	r8, [r0]
	bl	free
	mov	r0, r8
	b	.L13
.L23:
	mov	r6, r1
	movs	r7, #0
	b	.L11
.L18:
	ldr	r0, [r0, #8]
	lsls	r1, r1, #2
	bl	realloc
	cmp	r0, #0
	beq	.L19
	strd	r5, r0, [r4, #4]
.L17:
	ldr	r3, [r4]
	movs	r2, #0
.L20:
	cmp	r5, r3
	bls	.L22
	ldr	r1, [r4, #8]
	str	r2, [r1, r3, lsl #2]
	adds	r3, r3, #1
	b	.L20
	.size	ViewDict_array_list_pair_resize, .-ViewDict_array_list_pair_resize
	.section	.text.view_dispatcher_input_callback.part.0,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	view_dispatcher_input_callback.part.0, %function
view_dispatcher_input_callback.part.0:
	@ Volatile: function does not return.
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, lr}
	mov	ip, #2
	.syntax unified
	sukima165:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
	.size	view_dispatcher_input_callback.part.0, .-view_dispatcher_input_callback.part.0
	.thumb_set view_dispatcher_run_input_callback.part.0,view_dispatcher_input_callback.part.0
	.thumb_set view_dispatcher_run_ascii_callback.part.0,view_dispatcher_input_callback.part.0
	.thumb_set view_dispatcher_switch_to_view.part.0,view_dispatcher_input_callback.part.0
	.thumb_set view_dispatcher_run_event_callback.part.0,view_dispatcher_input_callback.part.0
	.thumb_set view_dispatcher_stop.part.0,view_dispatcher_input_callback.part.0
	.thumb_set view_dispatcher_update.part.0,view_dispatcher_input_callback.part.0
	.thumb_set view_dispatcher_ascii_callback.part.0,view_dispatcher_input_callback.part.0
	.section	.text.view_dispatcher_input_callback,"ax",%progbits
	.align	1
	.global	view_dispatcher_input_callback
	.syntax unified
	.thumb
	.thumb_func
	.type	view_dispatcher_input_callback, %function
view_dispatcher_input_callback:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, lr}
	mov	r3, r1
	mov	r2, #-1
	mov	r1, r0
	ldr	r0, [r3, #8]
	bl	furi_message_queue_put
	cbz	r0, .L29
	bl	view_dispatcher_input_callback.part.0
.L29:
	pop	{r3, pc}
	.size	view_dispatcher_input_callback, .-view_dispatcher_input_callback
	.section	.text.view_dispatcher_ascii_callback,"ax",%progbits
	.align	1
	.global	view_dispatcher_ascii_callback
	.syntax unified
	.thumb
	.thumb_func
	.type	view_dispatcher_ascii_callback, %function
view_dispatcher_ascii_callback:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, lr}
	mov	r3, r1
	mov	r2, #-1
	mov	r1, r0
	ldr	r0, [r3, #80]
	bl	furi_message_queue_put
	cbz	r0, .L32
	bl	view_dispatcher_ascii_callback.part.0
.L32:
	movs	r0, #1
	pop	{r3, pc}
	.size	view_dispatcher_ascii_callback, .-view_dispatcher_ascii_callback
	.section	.text.view_dispatcher_update,"ax",%progbits
	.align	1
	.global	view_dispatcher_update
	.syntax unified
	.thumb
	.thumb_func
	.type	view_dispatcher_update, %function
view_dispatcher_update:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, lr}
	cbnz	r0, .L34
	mov	ip, #2
	.syntax unified
	sukima228:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L34:
	cbnz	r1, .L35
	bl	view_dispatcher_update.part.0
.L35:
	ldr	r3, [r1, #48]
	cmp	r3, r0
	bne	.L33
	pop	{r3, lr}
	ldr	r0, [r1, #20]
	b	view_port_update
.L33:
	pop	{r3, pc}
	.size	view_dispatcher_update, .-view_dispatcher_update
	.section	.text.view_dispatcher_alloc_ex,"ax",%progbits
	.align	1
	.global	view_dispatcher_alloc_ex
	.syntax unified
	.thumb
	.thumb_func
	.type	view_dispatcher_alloc_ex, %function
view_dispatcher_alloc_ex:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r4, r5, r6, lr}
	mov	r6, r0
	movs	r0, #84
	bl	malloc
	mov	r4, r0
	bl	view_port_alloc
	mov	r2, r4
	str	r0, [r4, #20]
	ldr	r1, .L38
	bl	view_port_draw_callback_set
	ldr	r0, [r4, #20]
	ldr	r1, .L38+4
	mov	r2, r4
	bl	view_port_input_callback_set
	mov	r2, r4
	ldr	r0, [r4, #20]
	ldr	r1, .L38+8
	bl	view_port_ascii_callback_set
	movs	r5, #0
	ldr	r0, [r4, #20]
	movs	r1, #0
	bl	view_port_enabled_set
	add	r0, r4, #36
	strd	r5, r5, [r4, #36]
	str	r5, [r4, #24]
	str	r5, [r4, #44]
	movs	r1, #16
	bl	ViewDict_array_list_pair_resize
	movs	r3, #10
	str	r3, [r4, #32]
	str	r5, [r4, #28]
	str	r6, [r4, #4]
	movs	r1, #8
	movs	r0, #16
	bl	furi_message_queue_alloc
	str	r0, [r4, #8]
	str	r4, [sp]
	ldr	r3, .L38+12
	mov	r1, r0
	movs	r2, #1
	ldr	r0, [r4, #4]
	bl	furi_event_loop_subscribe_message_queue
	movs	r1, #1
	movs	r0, #16
	bl	furi_message_queue_alloc
	str	r0, [r4, #80]
	str	r4, [sp]
	ldr	r3, .L38+16
	mov	r1, r0
	movs	r2, #1
	ldr	r0, [r4, #4]
	bl	furi_event_loop_subscribe_message_queue
	movs	r1, #4
	movs	r0, #16
	bl	furi_message_queue_alloc
	str	r0, [r4, #12]
	str	r4, [sp]
	mov	r1, r0
	ldr	r3, .L38+20
	ldr	r0, [r4, #4]
	movs	r2, #1
	bl	furi_event_loop_subscribe_message_queue
	mov	r0, r4
	add	sp, sp, #8
	@ sp needed
	pop	{r4, r5, r6, pc}
.L39:
	.align	2
.L38:
	.word	view_dispatcher_draw_callback
	.word	view_dispatcher_input_callback
	.word	view_dispatcher_ascii_callback
	.word	view_dispatcher_run_input_callback
	.word	view_dispatcher_run_ascii_callback
	.word	view_dispatcher_run_event_callback
	.size	view_dispatcher_alloc_ex, .-view_dispatcher_alloc_ex
	.section	.text.view_dispatcher_alloc,"ax",%progbits
	.align	1
	.global	view_dispatcher_alloc
	.syntax unified
	.thumb
	.thumb_func
	.type	view_dispatcher_alloc, %function
view_dispatcher_alloc:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, lr}
	bl	furi_event_loop_alloc
	bl	view_dispatcher_alloc_ex
	movs	r3, #1
	strb	r3, [r0]
	pop	{r3, pc}
	.size	view_dispatcher_alloc, .-view_dispatcher_alloc
	.section	.text.view_dispatcher_free,"ax",%progbits
	.align	1
	.global	view_dispatcher_free
	.syntax unified
	.thumb
	.thumb_func
	.type	view_dispatcher_free, %function
view_dispatcher_free:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, r6, r7, lr}
	mov	r4, r0
	ldr	r0, [r0, #16]
	cbz	r0, .L42
	ldr	r1, [r4, #20]
	bl	gui_remove_view_port
.L42:
	ldr	r5, [r4, #24]
	cbnz	r5, .L55
	mov	r6, r5
.L43:
	ldr	r3, [r4, #36]
	ldr	r0, [r4, #44]
	cmp	r5, r3
	bcc	.L46
	str	r6, [r4, #36]
	bl	free
	movs	r3, #1
	strd	r3, r6, [r4, #40]
	ldr	r0, [r4, #20]
	bl	view_port_free
	ldrd	r0, r1, [r4, #4]
	bl	furi_event_loop_unsubscribe
	ldr	r1, [r4, #80]
	ldr	r0, [r4, #4]
	bl	furi_event_loop_unsubscribe
	ldr	r1, [r4, #12]
	ldr	r0, [r4, #4]
	bl	furi_event_loop_unsubscribe
	ldr	r0, [r4, #8]
	bl	furi_message_queue_free
	ldr	r0, [r4, #80]
	bl	furi_message_queue_free
	ldr	r0, [r4, #12]
	bl	furi_message_queue_free
	ldrb	r3, [r4]	@ zero_extendqisi2
	cbz	r3, .L47
	ldr	r0, [r4, #4]
	bl	furi_event_loop_free
.L47:
	mov	r0, r4
	pop	{r3, r4, r5, r6, r7, lr}
	b	free
.L55:
	mov	ip, #2
	.syntax unified
	sukima426:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L46:
	ldr	r3, [r0, r5, lsl #2]
	str	r6, [r0, r5, lsl #2]
.L44:
	cbnz	r3, .L45
	adds	r5, r5, #1
	b	.L43
.L45:
	ldr	r7, [r3]
	mov	r0, r3
	bl	free
	mov	r3, r7
	b	.L44
	.size	view_dispatcher_free, .-view_dispatcher_free
	.section	.text.view_dispatcher_enable_queue,"ax",%progbits
	.align	1
	.global	view_dispatcher_enable_queue
	.syntax unified
	.thumb
	.thumb_func
	.type	view_dispatcher_enable_queue, %function
view_dispatcher_enable_queue:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	bx	lr
	.size	view_dispatcher_enable_queue, .-view_dispatcher_enable_queue
	.section	.text.view_dispatcher_set_navigation_event_callback,"ax",%progbits
	.align	1
	.global	view_dispatcher_set_navigation_event_callback
	.syntax unified
	.thumb
	.thumb_func
	.type	view_dispatcher_set_navigation_event_callback, %function
view_dispatcher_set_navigation_event_callback:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, lr}
	cbnz	r0, .L58
	mov	ip, #2
	.syntax unified
	sukima467:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L58:
	str	r1, [r0, #64]
	pop	{r3, pc}
	.size	view_dispatcher_set_navigation_event_callback, .-view_dispatcher_set_navigation_event_callback
	.section	.text.view_dispatcher_set_custom_event_callback,"ax",%progbits
	.align	1
	.global	view_dispatcher_set_custom_event_callback
	.syntax unified
	.thumb
	.thumb_func
	.type	view_dispatcher_set_custom_event_callback, %function
view_dispatcher_set_custom_event_callback:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, lr}
	cbnz	r0, .L60
	mov	ip, #2
	.syntax unified
	sukima486:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L60:
	str	r1, [r0, #60]
	pop	{r3, pc}
	.size	view_dispatcher_set_custom_event_callback, .-view_dispatcher_set_custom_event_callback
	.section	.text.view_dispatcher_set_tick_event_callback,"ax",%progbits
	.align	1
	.global	view_dispatcher_set_tick_event_callback
	.syntax unified
	.thumb
	.thumb_func
	.type	view_dispatcher_set_tick_event_callback, %function
view_dispatcher_set_tick_event_callback:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, lr}
	cbnz	r0, .L62
.L64:
	mov	ip, #2
	.syntax unified
	sukima506:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L62:
	ldrb	r3, [r0]	@ zero_extendqisi2
	cmp	r3, #0
	beq	.L64
	strd	r1, r2, [r0, #68]
	pop	{r3, pc}
	.size	view_dispatcher_set_tick_event_callback, .-view_dispatcher_set_tick_event_callback
	.section	.text.view_dispatcher_set_event_callback_context,"ax",%progbits
	.align	1
	.global	view_dispatcher_set_event_callback_context
	.syntax unified
	.thumb
	.thumb_func
	.type	view_dispatcher_set_event_callback_context, %function
view_dispatcher_set_event_callback_context:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, lr}
	cbnz	r0, .L66
	mov	ip, #2
	.syntax unified
	sukima529:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L66:
	str	r1, [r0, #76]
	pop	{r3, pc}
	.size	view_dispatcher_set_event_callback_context, .-view_dispatcher_set_event_callback_context
	.section	.text.view_dispatcher_get_event_loop,"ax",%progbits
	.align	1
	.global	view_dispatcher_get_event_loop
	.syntax unified
	.thumb
	.thumb_func
	.type	view_dispatcher_get_event_loop, %function
view_dispatcher_get_event_loop:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, lr}
	cbnz	r0, .L68
	mov	ip, #2
	.syntax unified
	sukima548:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L68:
	ldr	r0, [r0, #4]
	pop	{r3, pc}
	.size	view_dispatcher_get_event_loop, .-view_dispatcher_get_event_loop
	.section	.text.view_dispatcher_run,"ax",%progbits
	.align	1
	.global	view_dispatcher_run
	.syntax unified
	.thumb
	.thumb_func
	.type	view_dispatcher_run, %function
view_dispatcher_run:
	@ args = 0, pretend = 0, frame = 8
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r2, r4, r5, lr}
	mov	r4, r0
	cbnz	r0, .L70
	mov	ip, #2
	.syntax unified
	sukima570:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L70:
	ldr	r1, [r0, #72]
	ldrb	r3, [r0]	@ zero_extendqisi2
	cmp	r1, #0
	it	eq
	moveq	r1, #-1
	cbz	r3, .L72
	mov	r3, r0
	ldr	r2, .L82
	ldr	r0, [r0, #4]
	bl	furi_event_loop_tick_set
.L72:
	ldr	r0, [r4, #4]
	bl	furi_event_loop_run
	movs	r5, #1
.L73:
	ldrb	r3, [r4, #56]	@ zero_extendqisi2
	cbnz	r3, .L76
	add	sp, sp, #12
	@ sp needed
	pop	{r4, r5, pc}
.L76:
	mov	r2, #-1
	mov	r1, sp
	ldr	r0, [r4, #8]
	bl	furi_message_queue_get
	ldrb	r2, [sp, #4]	@ zero_extendqisi2
	ldrb	r1, [sp, #5]	@ zero_extendqisi2
	ldrb	r3, [r4, #56]	@ zero_extendqisi2
	lsl	r2, r5, r2
	cbnz	r1, .L74
	orrs	r3, r3, r2
.L81:
	strb	r3, [r4, #56]
	b	.L73
.L74:
	cmp	r1, #1
	bne	.L73
	bic	r3, r3, r2
	b	.L81
.L83:
	.align	2
.L82:
	.word	view_dispatcher_handle_tick_event
	.size	view_dispatcher_run, .-view_dispatcher_run
	.section	.text.view_dispatcher_stop,"ax",%progbits
	.align	1
	.global	view_dispatcher_stop
	.syntax unified
	.thumb
	.thumb_func
	.type	view_dispatcher_stop, %function
view_dispatcher_stop:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, lr}
	cbnz	r0, .L85
	bl	view_dispatcher_stop.part.0
.L85:
	pop	{r3, lr}
	ldr	r0, [r0, #4]
	b	furi_event_loop_stop
	.size	view_dispatcher_stop, .-view_dispatcher_stop
	.section	.text.view_dispatcher_add_view,"ax",%progbits
	.align	1
	.global	view_dispatcher_add_view
	.syntax unified
	.thumb
	.thumb_func
	.type	view_dispatcher_add_view, %function
view_dispatcher_add_view:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, r6, r7, r8, r9, r10, fp, lr}
	mov	r7, r1
	mov	r6, r2
	mov	r4, r0
	cbnz	r0, .L87
.L115:
	mov	ip, #2
	.syntax unified
	sukima670:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L87:
	cmp	r2, #0
	beq	.L115
	adds	r0, r0, #24
	bl	ViewDict_get
	cmp	r0, #0
	bne	.L115
	ldr	r0, [r4, #16]
	cbz	r0, .L90
	bl	gui_lock
.L90:
	ldr	r8, [r4, #36]
	ldr	r10, [r4, #44]
	eor	r9, r7, r7, lsl #11
	add	r3, r8, #-1
	and	r9, r9, r3
	ldr	fp, [r10, r9, lsl #2]
	mov	r5, fp
.L91:
	cbnz	r5, .L94
	movs	r0, #12
	bl	malloc
	cbnz	r0, .L95
.L97:
	bl	abort
.L94:
	ldr	r3, [r5, #4]
	cmp	r7, r3
	bne	.L92
	str	r6, [r5, #8]
.L93:
	ldr	r1, .L116
	mov	r0, r6
	bl	view_set_update_callback
	mov	r0, r6
	mov	r1, r4
	bl	view_set_update_callback_context
	ldr	r0, [r4, #16]
	cmp	r0, #0
	beq	.L86
	pop	{r3, r4, r5, r6, r7, r8, r9, r10, fp, lr}
	b	gui_unlock
.L92:
	ldr	r5, [r5]
	b	.L91
.L95:
	ldr	r3, [r4, #24]
	ldr	r2, [r4, #32]
	str	fp, [r0]
	adds	r3, r3, #1
	cmp	r3, r2
	str	r0, [r10, r9, lsl #2]
	strd	r7, r6, [r0, #4]
	str	r3, [r4, #24]
	bls	.L93
	cmp	r8, r8, lsl #1
	lsl	r7, r8, #1
	bcs	.L97
	add	r0, r4, #36
	mov	r1, r7
	bl	ViewDict_array_list_pair_resize
	lsl	r0, r8, #2
	mov	ip, r0
	mov	r3, r5
	add	r10, r7, #-1
.L98:
	cmp	r8, r3
	bne	.L105
	cmp	r7, #16
	ite	hi
	lsrhi	r7, r7, #2
	movls	r7, #0
	movs	r3, #3
	str	r7, [r4, #28]
	udiv	r0, r0, r3
	str	r0, [r4, #32]
	b	.L93
.L105:
	ldr	r2, [r4, #44]
	ldr	r5, [r2, r3, lsl #2]
	add	fp, r2, r3, lsl #2
	cbnz	r5, .L99
.L104:
	adds	r3, r3, #1
	add	ip, ip, #4
	b	.L98
.L99:
	add	r2, r2, ip
	mov	lr, #0
.L103:
	ldr	r1, [r5, #4]
	eor	r1, r1, r1, lsl #11
	and	r1, r1, r10
	cmp	r8, r1
	mov	r9, r5
	ldr	r5, [r5]
	bhi	.L108
	cmp	lr, #0
	bne	.L101
	str	r5, [fp]
.L102:
	ldr	r1, [r2]
	str	r1, [r9]
	str	r9, [r2]
.L100:
	cmp	r5, #0
	bne	.L103
	b	.L104
.L101:
	str	r5, [lr]
	b	.L102
.L108:
	mov	lr, r9
	b	.L100
.L86:
	pop	{r3, r4, r5, r6, r7, r8, r9, r10, fp, pc}
.L117:
	.align	2
.L116:
	.word	view_dispatcher_update
	.size	view_dispatcher_add_view, .-view_dispatcher_add_view
	.section	.text.view_dispatcher_send_to_front,"ax",%progbits
	.align	1
	.global	view_dispatcher_send_to_front
	.syntax unified
	.thumb
	.thumb_func
	.type	view_dispatcher_send_to_front, %function
view_dispatcher_send_to_front:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, lr}
	mov	r3, r0
	cbnz	r0, .L119
.L121:
	mov	ip, #2
	.syntax unified
	sukima857:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L119:
	ldr	r0, [r0, #16]
	cmp	r0, #0
	beq	.L121
	ldr	r1, [r3, #20]
	pop	{r3, lr}
	b	gui_view_port_send_to_front
	.size	view_dispatcher_send_to_front, .-view_dispatcher_send_to_front
	.section	.text.view_dispatcher_send_to_back,"ax",%progbits
	.align	1
	.global	view_dispatcher_send_to_back
	.syntax unified
	.thumb
	.thumb_func
	.type	view_dispatcher_send_to_back, %function
view_dispatcher_send_to_back:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, lr}
	mov	r3, r0
	cbnz	r0, .L123
.L125:
	mov	ip, #2
	.syntax unified
	sukima883:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L123:
	ldr	r0, [r0, #16]
	cmp	r0, #0
	beq	.L125
	ldr	r1, [r3, #20]
	pop	{r3, lr}
	b	gui_view_port_send_to_back
	.size	view_dispatcher_send_to_back, .-view_dispatcher_send_to_back
	.section	.text.view_dispatcher_attach_to_gui,"ax",%progbits
	.align	1
	.global	view_dispatcher_attach_to_gui
	.syntax unified
	.thumb
	.thumb_func
	.type	view_dispatcher_attach_to_gui, %function
view_dispatcher_attach_to_gui:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, lr}
	mov	r5, r1
	mov	r4, r0
	cbnz	r0, .L127
.L137:
	mov	ip, #2
.L136:
	.syntax unified
	sukima912:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L127:
	ldr	r1, [r0, #16]
	cmp	r1, #0
	bne	.L137
	cmp	r5, #0
	beq	.L137
	cbnz	r2, .L130
.L134:
	ldr	r1, [r4, #20]
	mov	r0, r5
	bl	gui_add_view_port
	str	r5, [r4, #16]
	pop	{r3, r4, r5, pc}
.L130:
	cmp	r2, #1
	beq	.L134
	cmp	r2, #2
	bne	.L133
	movs	r2, #4
	b	.L134
.L133:
	mov	ip, r1
	b	.L136
	.size	view_dispatcher_attach_to_gui, .-view_dispatcher_attach_to_gui
	.section	.text.view_dispatcher_handle_custom_event,"ax",%progbits
	.align	1
	.global	view_dispatcher_handle_custom_event
	.syntax unified
	.thumb
	.thumb_func
	.type	view_dispatcher_handle_custom_event, %function
view_dispatcher_handle_custom_event:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, lr}
	mov	r4, r0
	ldr	r0, [r0, #48]
	mov	r5, r1
	cbnz	r0, .L139
.L142:
	ldr	r3, [r4, #60]
	cbnz	r3, .L140
.L138:
	pop	{r4, r5, r6, pc}
.L139:
	bl	view_custom
	cmp	r0, #0
	beq	.L142
	b	.L138
.L140:
	ldr	r0, [r4, #76]
	mov	r1, r5
	pop	{r4, r5, r6, lr}
	bx	r3
	.size	view_dispatcher_handle_custom_event, .-view_dispatcher_handle_custom_event
	.section	.text.view_dispatcher_run_event_callback,"ax",%progbits
	.align	1
	.global	view_dispatcher_run_event_callback
	.syntax unified
	.thumb
	.thumb_func
	.type	view_dispatcher_run_event_callback, %function
view_dispatcher_run_event_callback:
	@ args = 0, pretend = 0, frame = 8
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r4, lr}
	mov	r4, r1
	movs	r2, #0
	ldr	r0, [r4, #12]
	add	r1, sp, #4
	bl	furi_message_queue_get
	cbz	r0, .L148
	bl	view_dispatcher_run_event_callback.part.0
.L148:
	ldr	r1, [sp, #4]
	mov	r0, r4
	bl	view_dispatcher_handle_custom_event
	add	sp, sp, #8
	@ sp needed
	pop	{r4, pc}
	.size	view_dispatcher_run_event_callback, .-view_dispatcher_run_event_callback
	.section	.text.view_dispatcher_send_custom_event,"ax",%progbits
	.align	1
	.global	view_dispatcher_send_custom_event
	.syntax unified
	.thumb
	.thumb_func
	.type	view_dispatcher_send_custom_event, %function
view_dispatcher_send_custom_event:
	@ args = 0, pretend = 0, frame = 8
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r2, lr}
	str	r1, [sp, #4]
	cbnz	r0, .L150
.L152:
	mov	ip, #2
	.syntax unified
	sukima1030:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L150:
	ldr	r0, [r0, #12]
	mov	r2, #-1
	add	r1, sp, #4
	bl	furi_message_queue_put
	cmp	r0, #0
	bne	.L152
	add	sp, sp, #12
	@ sp needed
	ldr	pc, [sp], #4
	.size	view_dispatcher_send_custom_event, .-view_dispatcher_send_custom_event
	.section	.text.view_dispatcher_set_current_view,"ax",%progbits
	.align	1
	.global	view_dispatcher_set_current_view
	.syntax unified
	.thumb
	.thumb_func
	.type	view_dispatcher_set_current_view, %function
view_dispatcher_set_current_view:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, lr}
	mov	r5, r1
	mov	r4, r0
	cbnz	r0, .L154
	mov	ip, #2
	.syntax unified
	sukima1062:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L154:
	ldr	r0, [r0, #48]
	cbz	r0, .L155
	bl	view_exit
.L155:
	ldr	r0, [r4, #20]
	str	r5, [r4, #48]
	cbz	r5, .L156
	ldrb	r3, [r5, #28]	@ zero_extendqisi2
	ldr	r2, .L161
	ldrb	r5, [r2, r3]	@ zero_extendqisi2
	bl	view_port_get_orientation
	cmp	r5, r0
	beq	.L157
	ldr	r0, [r4, #20]
	mov	r1, r5
	bl	view_port_set_orientation
	movs	r3, #0
	strb	r3, [r4, #56]
.L157:
	ldr	r0, [r4, #48]
	bl	view_enter
	ldr	r0, [r4, #20]
	movs	r1, #1
	bl	view_port_enabled_set
	ldr	r0, [r4, #20]
	pop	{r3, r4, r5, lr}
	b	view_port_update
.L156:
	mov	r1, r5
	bl	view_port_enabled_set
	mov	r0, r4
	pop	{r3, r4, r5, lr}
	b	view_dispatcher_stop
.L162:
	.align	2
.L161:
	.word	view_dispatcher_view_port_orientation_table
	.size	view_dispatcher_set_current_view, .-view_dispatcher_set_current_view
	.section	.text.view_dispatcher_remove_view,"ax",%progbits
	.align	1
	.global	view_dispatcher_remove_view
	.syntax unified
	.thumb
	.thumb_func
	.type	view_dispatcher_remove_view, %function
view_dispatcher_remove_view:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, r6, r7, r8, r9, lr}
	mov	r5, r1
	mov	r4, r0
	cbnz	r0, .L164
.L174:
	mov	ip, #2
	.syntax unified
	sukima1132:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L164:
	ldr	r0, [r0, #16]
	cbz	r0, .L165
	bl	gui_lock
.L165:
	mov	r1, r5
	add	r0, r4, #24
	bl	ViewDict_get
	ldr	r3, [r4, #48]
	ldr	r7, [r0]
	cmp	r3, r7
	bne	.L166
	movs	r1, #0
	mov	r0, r4
	bl	view_dispatcher_set_current_view
.L166:
	ldr	r3, [r4, #52]
	ldr	r2, [r4, #36]
	ldr	r6, [r4, #44]
	cmp	r3, r7
	it	eq
	moveq	r3, #0
	add	r2, r2, #-1
	it	eq
	streq	r3, [r4, #52]
	eor	r3, r5, r5, lsl #11
	and	ip, r3, r2
	movs	r2, #0
	ldr	r0, [r6, ip, lsl #2]
.L168:
	cbnz	r0, .L173
	ldrd	r2, r3, [r4, #24]
	cmp	r2, r3
	bcs	.L174
	mov	r6, r0
	b	.L171
.L173:
	ldrd	r1, r3, [r0]
	cmp	r5, r3
	bne	.L182
	cbnz	r2, .L169
	str	r1, [r6, ip, lsl #2]
.L170:
	bl	free
	ldr	r3, [r4, #24]
	ldr	r2, [r4, #28]
	subs	r3, r3, #1
	cmp	r3, r2
	str	r3, [r4, #24]
	bcs	.L172
	movs	r6, #1
.L171:
	ldr	r5, [r4, #36]
	lsrs	r1, r5, #1
	mov	r3, r1
	movs	r0, #0
.L175:
	cmp	r5, r3
	bhi	.L179
	add	r0, r4, #36
	bl	ViewDict_array_list_pair_resize
	movs	r2, #3
	cmp	r5, #33
	bic	r3, r5, #1
	ite	hi
	lsrhi	r5, r5, r2
	movls	r5, #0
	udiv	r3, r3, r2
	str	r5, [r4, #28]
	str	r3, [r4, #32]
	cmp	r6, #0
	beq	.L174
.L172:
	movs	r1, #0
	mov	r0, r7
	bl	view_set_update_callback
	mov	r0, r7
	movs	r1, #0
	bl	view_set_update_callback_context
	ldr	r0, [r4, #16]
	cbz	r0, .L163
	pop	{r3, r4, r5, r6, r7, r8, r9, lr}
	b	gui_unlock
.L169:
	str	r1, [r2]
	b	.L170
.L182:
	mov	r2, r0
	mov	r0, r1
	b	.L168
.L179:
	ldr	ip, [r4, #44]
	ldr	r8, [ip, r3, lsl #2]
	lsl	r9, r3, #2
	cmp	r8, #0
	beq	.L176
	ldr	r2, [ip, r0]
	add	lr, ip, r0
.L177:
	cbnz	r2, .L178
	str	r8, [lr]
	str	r2, [ip, r9]
.L176:
	adds	r3, r3, #1
	adds	r0, r0, #4
	b	.L175
.L178:
	mov	lr, r2
	ldr	r2, [r2]
	b	.L177
.L163:
	pop	{r3, r4, r5, r6, r7, r8, r9, pc}
	.size	view_dispatcher_remove_view, .-view_dispatcher_remove_view
	.section	.text.view_dispatcher_switch_to_view,"ax",%progbits
	.align	1
	.global	view_dispatcher_switch_to_view
	.syntax unified
	.thumb
	.thumb_func
	.type	view_dispatcher_switch_to_view, %function
view_dispatcher_switch_to_view:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	mov	r3, r1
	mov	r4, r0
	cbnz	r0, .L193
	mov	ip, #2
	.syntax unified
	sukima1302:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L193:
	adds	r2, r1, #1
	bne	.L194
	movs	r1, #0
.L197:
	pop	{r4, lr}
	b	view_dispatcher_set_current_view
.L194:
	adds	r3, r3, #2
	beq	.L192
	adds	r0, r0, #24
	bl	ViewDict_get
	cbnz	r0, .L196
	bl	view_dispatcher_switch_to_view.part.0
.L196:
	ldr	r1, [r0]
	mov	r0, r4
	b	.L197
.L192:
	pop	{r4, pc}
	.size	view_dispatcher_switch_to_view, .-view_dispatcher_switch_to_view
	.section	.rodata.view_dispatcher_handle_input.str1.1,"aMS",%progbits,1
.LC0:
	.ascii	"non-complementary input, discarding key: %s, type: "
	.ascii	"%s, sequence: %p\000"
.LC1:
	.ascii	"ViewDispatcher\000"
.LC2:
	.ascii	"View changed while key press %p -> %p. Sending key:"
	.ascii	" %s, type: %s, sequence: %p to previous view\000"
	.section	.text.view_dispatcher_handle_input,"ax",%progbits
	.align	1
	.global	view_dispatcher_handle_input
	.syntax unified
	.thumb
	.thumb_func
	.type	view_dispatcher_handle_input, %function
view_dispatcher_handle_input:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r2, r3, r4, r5, r6, r7, r8, lr}
	mov	r4, r0
	ldrb	r0, [r1, #4]	@ zero_extendqisi2
	ldrb	r3, [r4, #56]	@ zero_extendqisi2
	mov	r5, r1
	movs	r2, #1
	ldrb	r1, [r1, #5]	@ zero_extendqisi2
	lsls	r2, r2, r0
	uxtb	r7, r2
	cbnz	r1, .L199
	orrs	r3, r3, r7
	strb	r3, [r4, #56]
	bics	r3, r3, r7
	ldr	r6, [r4, #48]
	beq	.L200
.L201:
	ldrd	r7, r6, [r4, #48]
	cmp	r7, #0
	beq	.L198
.L203:
	cmp	r6, r7
	beq	.L206
	cmp	r6, #0
	beq	.L198
	cmp	r1, #1
	bne	.L198
	b	.L208
.L199:
	cmp	r1, #1
	bne	.L202
	ldrd	r7, r6, [r4, #48]
	bic	r3, r3, r2
	strb	r3, [r4, #56]
	cmp	r7, #0
	bne	.L203
	cbz	r6, .L198
.L208:
	bl	input_get_key_name
	mov	r8, r0
	ldrb	r0, [r5, #5]	@ zero_extendqisi2
	bl	input_get_type_name
	ldr	r3, [r5]
	ldr	r2, .L218
	ldr	r1, .L218+4
	strd	r0, r3, [sp, #8]
	strd	r7, r8, [sp]
	mov	r3, r6
	movs	r0, #5
	bl	furi_log_print_format
	ldr	r0, [r4, #52]
	mov	r1, r5
	add	sp, sp, #16
	@ sp needed
	pop	{r4, r5, r6, r7, r8, lr}
	b	view_input
.L202:
	tst	r7, r3
	bne	.L201
	bl	input_get_key_name
	mov	r4, r0
	ldrb	r0, [r5, #5]	@ zero_extendqisi2
	bl	input_get_type_name
	ldr	r3, [r5]
	ldr	r2, .L218+8
	ldr	r1, .L218+4
	strd	r0, r3, [sp]
	mov	r3, r4
	movs	r0, #5
	bl	furi_log_print_format
.L198:
	add	sp, sp, #16
	@ sp needed
	pop	{r4, r5, r6, r7, r8, pc}
.L200:
	str	r6, [r4, #52]
	cmp	r6, #0
	beq	.L198
.L206:
	mov	r1, r5
	mov	r0, r6
	bl	view_input
	cmp	r0, #0
	bne	.L198
	ldrb	r3, [r5, #4]	@ zero_extendqisi2
	cmp	r3, #5
	bne	.L198
	ldrb	r3, [r5, #5]	@ zero_extendqisi2
	subs	r3, r3, #2
	cmp	r3, #1
	bhi	.L198
	ldr	r0, [r4, #48]
	bl	view_previous
	adds	r3, r0, #2
	mov	r1, r0
	beq	.L210
	mov	r0, r4
	add	sp, sp, #16
	@ sp needed
	pop	{r4, r5, r6, r7, r8, lr}
	b	view_dispatcher_switch_to_view
.L210:
	ldr	r3, [r4, #64]
	cmp	r3, #0
	beq	.L198
	ldr	r0, [r4, #76]
	blx	r3
	cmp	r0, #0
	bne	.L198
	mov	r0, r4
	add	sp, sp, #16
	@ sp needed
	pop	{r4, r5, r6, r7, r8, lr}
	b	view_dispatcher_stop
.L219:
	.align	2
.L218:
	.word	.LC2
	.word	.LC1
	.word	.LC0
	.size	view_dispatcher_handle_input, .-view_dispatcher_handle_input
	.section	.text.view_dispatcher_run_input_callback,"ax",%progbits
	.align	1
	.global	view_dispatcher_run_input_callback
	.syntax unified
	.thumb
	.thumb_func
	.type	view_dispatcher_run_input_callback, %function
view_dispatcher_run_input_callback:
	@ args = 0, pretend = 0, frame = 8
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r4, lr}
	mov	r4, r1
	movs	r2, #0
	ldr	r0, [r4, #8]
	mov	r1, sp
	bl	furi_message_queue_get
	cbz	r0, .L221
	bl	view_dispatcher_run_input_callback.part.0
.L221:
	mov	r1, sp
	mov	r0, r4
	bl	view_dispatcher_handle_input
	add	sp, sp, #8
	@ sp needed
	pop	{r4, pc}
	.size	view_dispatcher_run_input_callback, .-view_dispatcher_run_input_callback
	.section	.text.view_dispatcher_handle_ascii,"ax",%progbits
	.align	1
	.global	view_dispatcher_handle_ascii
	.syntax unified
	.thumb
	.thumb_func
	.type	view_dispatcher_handle_ascii, %function
view_dispatcher_handle_ascii:
	@ args = 0, pretend = 0, frame = 8
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r2, r4, r5, lr}
	mov	r4, r0
	ldr	r0, [r0, #48]
	mov	r5, r1
	cbz	r0, .L222
	bl	view_ascii
	cbnz	r0, .L222
	ldrb	r3, [r5]	@ zero_extendqisi2
	cmp	r3, #20
	bhi	.L226
	cmp	r3, #16
	bhi	.L227
	cmp	r3, #8
	beq	.L231
	cmp	r3, #13
	beq	.L230
.L222:
	add	sp, sp, #12
	@ sp needed
	pop	{r4, r5, pc}
.L226:
	cmp	r3, #27
	bne	.L222
.L231:
	movs	r3, #5
	b	.L228
.L227:
	subs	r3, r3, #17
	uxtb	r3, r3
.L228:
	movs	r2, #0
	mov	r1, sp
	mov	r0, r4
	strd	r2, r2, [sp]
	strb	r3, [sp, #4]
	bl	view_dispatcher_handle_input
	movs	r3, #2
	mov	r1, sp
	mov	r0, r4
	strb	r3, [sp, #5]
	bl	view_dispatcher_handle_input
	movs	r3, #1
	mov	r1, sp
	mov	r0, r4
	strb	r3, [sp, #5]
	bl	view_dispatcher_handle_input
	b	.L222
.L230:
	movs	r3, #4
	b	.L228
	.size	view_dispatcher_handle_ascii, .-view_dispatcher_handle_ascii
	.section	.text.view_dispatcher_run_ascii_callback,"ax",%progbits
	.align	1
	.global	view_dispatcher_run_ascii_callback
	.syntax unified
	.thumb
	.thumb_func
	.type	view_dispatcher_run_ascii_callback, %function
view_dispatcher_run_ascii_callback:
	@ args = 0, pretend = 0, frame = 8
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r4, lr}
	mov	r4, r1
	movs	r2, #0
	ldr	r0, [r4, #80]
	add	r1, sp, #4
	bl	furi_message_queue_get
	cbz	r0, .L233
	bl	view_dispatcher_run_ascii_callback.part.0
.L233:
	add	r1, sp, #4
	mov	r0, r4
	bl	view_dispatcher_handle_ascii
	add	sp, sp, #8
	@ sp needed
	pop	{r4, pc}
	.size	view_dispatcher_run_ascii_callback, .-view_dispatcher_run_ascii_callback
	.section	.rodata.view_dispatcher_view_port_orientation_table,"a"
	.type	view_dispatcher_view_port_orientation_table, %object
	.size	view_dispatcher_view_port_orientation_table, 4
view_dispatcher_view_port_orientation_table:
	.byte	0
	.byte	1
	.byte	2
	.byte	3
