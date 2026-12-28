@ Main firmware build of applications/services/rpc/rpc_gui.c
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
	.file	"rpc_gui.c"
	.text
	.section	.rodata.rpc_system_gui_stop_virtual_display_process.str1.1,"aMS",%progbits,1
.LC0:
	.ascii	"StopVirtualDisplay\000"
.LC1:
	.ascii	"RpcGui\000"
	.section	.text.rpc_system_gui_stop_virtual_display_process,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	rpc_system_gui_stop_virtual_display_process, %function
rpc_system_gui_stop_virtual_display_process:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, lr}
	mov	r4, r1
	ldr	r2, .L4
	ldr	r1, .L4+4
	mov	r5, r0
	movs	r0, #5
	bl	furi_log_print_format
	ldr	r1, [r4, #16]
	ldr	r6, [r4]
	cbnz	r1, .L2
	movs	r2, #20
.L3:
	ldr	r1, [r5]
	mov	r0, r6
	pop	{r4, r5, r6, lr}
	b	rpc_send_and_release_empty
.L2:
	ldr	r0, [r4, #4]
	bl	gui_remove_view_port
	ldr	r0, [r4, #16]
	bl	view_port_free
	ldr	r0, [r4, #20]
	bl	free
	movs	r2, #0
	str	r2, [r4, #16]
	strb	r2, [r4, #32]
	b	.L3
.L5:
	.align	2
.L4:
	.word	.LC0
	.word	.LC1
	.size	rpc_system_gui_stop_virtual_display_process, .-rpc_system_gui_stop_virtual_display_process
	.section	.rodata.rpc_system_gui_start_virtual_display_process.str1.1,"aMS",%progbits,1
.LC2:
	.ascii	"StartVirtualDisplay\000"
.LC3:
	.ascii	"VirtualDisplay: input forwarding requested\000"
	.section	.text.rpc_system_gui_start_virtual_display_process,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	rpc_system_gui_start_virtual_display_process, %function
rpc_system_gui_start_virtual_display_process:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, lr}
	mov	r4, r1
	ldr	r2, .L17
	ldr	r1, .L17+4
	mov	r5, r0
	movs	r0, #5
	bl	furi_log_print_format
	ldr	r3, [r4, #16]
	ldr	r6, [r4]
	cbz	r3, .L7
	movs	r2, #19
.L16:
	ldr	r1, [r5]
	mov	r0, r6
	pop	{r4, r5, r6, lr}
	b	rpc_send_and_release_empty
.L7:
	ldr	r3, [r4, #4]
	ldr	r0, [r3, #72]
	bl	canvas_get_buffer_size
	bl	malloc
	ldrb	r3, [r5, #24]	@ zero_extendqisi2
	str	r0, [r4, #20]
	cbz	r3, .L8
	ldr	r3, [r4, #4]
	ldr	r0, [r3, #72]
	bl	canvas_get_buffer_size
	ldr	r1, [r5, #28]
	mov	r2, r0
	adds	r1, r1, #2
	ldr	r0, [r4, #20]
	bl	memcpy
	movs	r3, #1
	strb	r3, [r4, #32]
.L8:
	bl	view_port_alloc
	ldr	r1, .L17+8
	str	r0, [r4, #16]
	mov	r2, r4
	bl	view_port_draw_callback_set
	ldrb	r3, [r5, #44]	@ zero_extendqisi2
	cbz	r3, .L9
	ldr	r2, .L17+12
	ldr	r1, .L17+4
	movs	r0, #5
	bl	furi_log_print_format
	ldr	r1, .L17+16
	ldr	r0, [r4, #16]
	mov	r2, r4
	bl	view_port_input_callback_set
.L9:
	movs	r2, #4
	ldr	r1, [r4, #16]
	ldr	r0, [r4, #4]
	bl	gui_add_view_port
	movs	r2, #0
	b	.L16
.L18:
	.align	2
.L17:
	.word	.LC2
	.word	.LC1
	.word	rpc_system_gui_virtual_display_render_callback
	.word	.LC3
	.word	rpc_system_gui_virtual_display_input_callback
	.size	rpc_system_gui_start_virtual_display_process, .-rpc_system_gui_start_virtual_display_process
	.section	.rodata.rpc_system_gui_virtual_display_input_callback.str1.1,"aMS",%progbits,1
.LC4:
	.ascii	"VirtualDisplay: SendInputEvent\000"
	.section	.text.rpc_system_gui_virtual_display_input_callback,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	rpc_system_gui_virtual_display_input_callback, %function
rpc_system_gui_virtual_display_input_callback:
	@ args = 0, pretend = 0, frame = 544
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, lr}
	ldr	r2, .L20
	ldr	r5, [r1]
	ldr	r1, .L20+4
	sub	sp, sp, #548
	mov	r4, r0
	movs	r0, #5
	bl	furi_log_print_format
	mov	r2, #544
	movs	r1, #0
	mov	r0, sp
	bl	memset
	movs	r3, #23
	strh	r3, [sp, #16]	@ movhi
	mov	r1, sp
	ldrh	r3, [r4, #4]
	strh	r3, [sp, #24]	@ movhi
	mov	r0, r5
	bl	rpc_send_and_release
	add	sp, sp, #548
	@ sp needed
	pop	{r4, r5, pc}
.L21:
	.align	2
.L20:
	.word	.LC4
	.word	.LC1
	.size	rpc_system_gui_virtual_display_input_callback, .-rpc_system_gui_virtual_display_input_callback
	.section	.rodata.rpc_system_gui_send_input_event_request_process.str1.1,"aMS",%progbits,1
.LC5:
	.ascii	"SendInputEvent\000"
.LC6:
	.ascii	"Out of sequence input event: key %d, type %d,\000"
	.section	.text.rpc_system_gui_send_input_event_request_process,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	rpc_system_gui_send_input_event_request_process, %function
rpc_system_gui_send_input_event_request_process:
	@ args = 0, pretend = 0, frame = 8
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r2, r3, r4, r5, r6, lr}
	mov	r5, r0
	mov	r4, r1
	ldr	r2, .L29
	ldr	r1, .L29+4
	movs	r0, #5
	bl	furi_log_print_format
	ldrb	r3, [r5, #24]	@ zero_extendqisi2
	ldr	r6, [r4]
	cmp	r3, #5
	bhi	.L23
	ldrb	r1, [r5, #25]	@ zero_extendqisi2
	cmp	r1, #4
	bhi	.L23
	movs	r2, #0
	strd	r2, r2, [sp, #8]
	movs	r2, #1
	strb	r2, [sp, #8]
	strb	r3, [sp, #12]
	strb	r1, [sp, #13]
	add	r2, r3, #8
	cbz	r1, .L24
	add	r2, r4, r2, lsl #2
	ldr	r2, [r2, #4]
	cbnz	r2, .L26
	str	r1, [sp]
	ldr	r2, .L29+8
	ldr	r1, .L29+4
	movs	r0, #3
	bl	furi_log_print_format
	b	.L26
.L23:
	ldr	r1, [r5]
	movs	r2, #15
	mov	r0, r6
	add	sp, sp, #16
	@ sp needed
	pop	{r4, r5, r6, lr}
	b	rpc_send_and_release_empty
.L24:
	ldr	r3, [r4, #60]
	adds	r3, r3, #1
	cmp	r3, #1
	add	r2, r4, r2, lsl #2
	it	cc
	movcc	r3, #1
	str	r3, [r4, #60]
	str	r3, [r2, #4]
.L26:
	ldrb	r3, [sp, #12]	@ zero_extendqisi2
	ldr	r2, [sp, #8]
	add	r3, r4, r3, lsl #2
	ldr	r1, [r3, #36]
	bfi	r2, r1, #2, #30
	str	r2, [sp, #8]
	ldrb	r2, [sp, #13]	@ zero_extendqisi2
	cmp	r2, #1
	itt	eq
	moveq	r2, #0
	streq	r2, [r3, #36]
	ldr	r0, [r4, #12]
	add	r1, sp, #8
	bl	furi_pubsub_publish
	ldr	r1, [r5]
	movs	r2, #0
	mov	r0, r6
	bl	rpc_send_and_release_empty
	add	sp, sp, #16
	@ sp needed
	pop	{r4, r5, r6, pc}
.L30:
	.align	2
.L29:
	.word	.LC5
	.word	.LC1
	.word	.LC6
	.size	rpc_system_gui_send_input_event_request_process, .-rpc_system_gui_send_input_event_request_process
	.section	.rodata.rpc_system_gui_send_ascii_event_request_process.str1.1,"aMS",%progbits,1
.LC7:
	.ascii	"SendAsciiEvent\000"
.LC8:
	.ascii	"ascii_events\000"
	.section	.text.rpc_system_gui_send_ascii_event_request_process,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	rpc_system_gui_send_ascii_event_request_process, %function
rpc_system_gui_send_ascii_event_request_process:
	@ args = 0, pretend = 0, frame = 8
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r2, r4, r5, lr}
	mov	r4, r0
	mov	r5, r1
	ldr	r2, .L33
	ldr	r1, .L33+4
	movs	r0, #5
	bl	furi_log_print_format
	ldr	r3, [r4, #24]
	ldr	r5, [r5]
	cmp	r3, #255
	bls	.L32
	ldr	r1, [r4]
	movs	r2, #15
	mov	r0, r5
	add	sp, sp, #12
	@ sp needed
	pop	{r4, r5, lr}
	b	rpc_send_and_release_empty
.L32:
	ldr	r0, .L33+8
	strb	r3, [sp, #4]
	bl	furi_record_open
	add	r1, sp, #4
	bl	furi_pubsub_publish
	ldr	r0, .L33+8
	bl	furi_record_close
	ldr	r1, [r4]
	movs	r2, #0
	mov	r0, r5
	bl	rpc_send_and_release_empty
	add	sp, sp, #12
	@ sp needed
	pop	{r4, r5, pc}
.L34:
	.align	2
.L33:
	.word	.LC7
	.word	.LC1
	.word	.LC8
	.size	rpc_system_gui_send_ascii_event_request_process, .-rpc_system_gui_send_ascii_event_request_process
	.section	.rodata.rpc_system_gui_stop_screen_stream_process.str1.1,"aMS",%progbits,1
.LC9:
	.ascii	"StopScreenStream\000"
	.section	.text.rpc_system_gui_stop_screen_stream_process,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	rpc_system_gui_stop_screen_stream_process, %function
rpc_system_gui_stop_screen_stream_process:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, r6, r7, lr}
	mov	r4, r1
	ldr	r2, .L40
	ldr	r1, .L40+4
	mov	r5, r0
	movs	r0, #5
	bl	furi_log_print_format
	ldrb	r3, [r4, #33]	@ zero_extendqisi2
	ldr	r7, [r4]
	cbz	r3, .L36
	movs	r6, #0
	mov	r2, r4
	ldr	r1, .L40+8
	ldr	r0, [r4, #4]
	strb	r6, [r4, #33]
	bl	gui_remove_framebuffer_callback
	ldr	r0, [r4, #28]
	bl	furi_thread_get_id
	movs	r1, #2
	bl	furi_thread_flags_set
	ldr	r0, [r4, #28]
	bl	furi_thread_join
	ldr	r0, [r4, #28]
	bl	furi_thread_free
	ldr	r1, [r4, #24]
	ldr	r0, .L40+12
	bl	pb_release
	ldr	r0, [r4, #24]
	bl	free
	str	r6, [r4, #24]
.L36:
	ldr	r1, [r5]
	mov	r0, r7
	movs	r2, #0
	pop	{r3, r4, r5, r6, r7, lr}
	b	rpc_send_and_release_empty
.L41:
	.align	2
.L40:
	.word	.LC9
	.word	.LC1
	.word	rpc_system_gui_screen_stream_frame_callback
	.word	PB_Main_msg
	.size	rpc_system_gui_stop_screen_stream_process, .-rpc_system_gui_stop_screen_stream_process
	.section	.text.rpc_system_gui_screen_stream_frame_callback,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	rpc_system_gui_screen_stream_frame_callback, %function
rpc_system_gui_screen_stream_frame_callback:
	@ args = 0, pretend = 0, frame = 8
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r2, r4, r5, lr}
	mov	r4, r3
	ldr	r3, [r3, #24]
	ldr	r3, [r3, #24]
	mov	r5, r2
	mov	r2, r1
	mov	r1, r0
	adds	r0, r3, #2
	bl	memcpy
	ldr	r2, .L53
	ldr	r3, [r4, #24]
	ldrb	r2, [r2, r5]	@ zero_extendqisi2
	ldr	r5, .L53+4
	strb	r2, [r3, #28]
	ldrb	r2, [r5, #84]	@ zero_extendqisi2
	cmp	r2, #3
	bne	.L43
	bl	rgb_backlight_get_rainbow_mode
	cbnz	r0, .L44
	movs	r3, #1
	add	r1, sp, #5
	strb	r3, [sp, #4]
	bl	rgb_backlight_get_color
.L45:
	ldr	r3, [r4, #24]
	ldr	r2, [sp, #4]
.L51:
	str	r2, [r3, #36]
	ldrb	r3, [r5, #88]	@ zero_extendqisi2
	cmp	r3, #3
	bne	.L47
	bl	rgb_backlight_get_rainbow_mode
	cbnz	r0, .L48
	movs	r3, #1
	add	r1, sp, #5
	strb	r3, [sp, #4]
	bl	rgb_backlight_get_color
.L49:
	ldr	r3, [r4, #24]
	ldr	r2, [sp, #4]
.L52:
	ldr	r0, [r4, #28]
	str	r2, [r3, #32]
	bl	furi_thread_get_id
	movs	r1, #1
	add	sp, sp, #12
	@ sp needed
	pop	{r4, r5, lr}
	b	furi_thread_flags_set
.L44:
	movs	r3, #2
	strb	r3, [sp, #4]
	b	.L45
.L43:
	ldr	r2, [r5, #84]
	b	.L51
.L48:
	movs	r3, #2
	strb	r3, [sp, #4]
	b	.L49
.L47:
	ldr	r3, [r4, #24]
	ldr	r2, [r5, #88]
	b	.L52
.L54:
	.align	2
.L53:
	.word	rpc_system_gui_screen_orientation_map
	.word	momentum_settings
	.size	rpc_system_gui_screen_stream_frame_callback, .-rpc_system_gui_screen_stream_frame_callback
	.section	.rodata.rpc_system_gui_start_screen_stream_process.str1.1,"aMS",%progbits,1
.LC10:
	.ascii	"StartScreenStream\000"
.LC11:
	.ascii	"GuiRpcWorker\000"
	.section	.text.rpc_system_gui_start_screen_stream_process,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	rpc_system_gui_start_screen_stream_process, %function
rpc_system_gui_start_screen_stream_process:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, r6, r7, lr}
	mov	r4, r1
	ldr	r2, .L57
	ldr	r1, .L57+4
	mov	r5, r0
	movs	r0, #5
	bl	furi_log_print_format
	ldrb	r7, [r4, #33]	@ zero_extendqisi2
	ldr	r0, [r4]
	cbz	r7, .L56
	ldr	r1, [r5]
	movs	r2, #19
	pop	{r3, r4, r5, r6, r7, lr}
	b	rpc_send_and_release_empty
.L56:
	ldr	r1, [r5]
	mov	r2, r7
	bl	rpc_send_and_release_empty
	movs	r3, #1
	strb	r3, [r4, #33]
	ldr	r0, [r4, #4]
	bl	gui_get_framebuffer_size
	mov	r6, r0
	mov	r0, #544
	bl	malloc
	movs	r3, #22
	mov	r5, r0
	str	r0, [r4, #24]
	strh	r3, [r0, #16]	@ movhi
	strb	r7, [r0, #4]
	adds	r0, r6, #2
	bl	malloc
	ldr	r2, .L57+8
	str	r0, [r5, #24]
	strh	r6, [r0]	@ movhi
	mov	r3, r4
	mov	r1, #1024
	ldr	r0, .L57+12
	bl	furi_thread_alloc_ex
	str	r0, [r4, #28]
	bl	furi_thread_start
	ldr	r0, [r4, #4]
	ldr	r1, .L57+16
	mov	r2, r4
	pop	{r3, r4, r5, r6, r7, lr}
	b	gui_add_framebuffer_callback
.L58:
	.align	2
.L57:
	.word	.LC10
	.word	.LC1
	.word	rpc_system_gui_screen_stream_frame_transmit_thread
	.word	.LC11
	.word	rpc_system_gui_screen_stream_frame_callback
	.size	rpc_system_gui_start_screen_stream_process, .-rpc_system_gui_start_screen_stream_process
	.section	.text.rpc_system_gui_screen_stream_frame_transmit_thread,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	rpc_system_gui_screen_stream_frame_transmit_thread, %function
rpc_system_gui_screen_stream_frame_transmit_thread:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, lr}
	mov	r5, r0
.L64:
	mov	r2, #-1
	movs	r1, #0
	movs	r0, #3
	bl	furi_thread_flags_wait
	lsls	r2, r0, #31
	mov	r4, r0
	bpl	.L61
	bl	furi_get_tick
	ldr	r1, [r5, #24]
	mov	r6, r0
	ldr	r0, [r5]
	bl	rpc_send
	bl	furi_get_tick
	movw	r2, #10019
	subs	r3, r0, r6
	cmp	r3, r2
	bhi	.L65
	cmp	r3, #19
	bls	.L61
	movs	r2, #20
	udiv	r0, r3, r2
.L62:
	bl	furi_delay_tick
.L61:
	lsls	r3, r4, #30
	bpl	.L64
	movs	r0, #0
	pop	{r4, r5, r6, pc}
.L65:
	mov	r0, #500
	b	.L62
	.size	rpc_system_gui_screen_stream_frame_transmit_thread, .-rpc_system_gui_screen_stream_frame_transmit_thread
	.section	.text.rpc_active_session_icon_draw_callback,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	rpc_active_session_icon_draw_callback, %function
rpc_active_session_icon_draw_callback:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	movs	r2, #0
	ldr	r3, [r1, #8]
	mov	r1, r2
	b	canvas_draw_icon
	.size	rpc_active_session_icon_draw_callback, .-rpc_active_session_icon_draw_callback
	.section	.rodata.rpc_system_gui_virtual_display_frame_process.str1.1,"aMS",%progbits,1
.LC12:
	.ascii	"VirtualDisplayFrame\000"
.LC13:
	.ascii	"Virtual display is not started, ignoring incoming f"
	.ascii	"rame packet\000"
	.section	.text.rpc_system_gui_virtual_display_frame_process,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	rpc_system_gui_virtual_display_frame_process, %function
rpc_system_gui_virtual_display_frame_process:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, lr}
	mov	r4, r1
	ldr	r2, .L71
	ldr	r1, .L71+4
	mov	r5, r0
	movs	r0, #5
	bl	furi_log_print_format
	ldr	r3, [r4, #16]
	cbnz	r3, .L70
	pop	{r3, r4, r5, lr}
	ldr	r2, .L71+8
	ldr	r1, .L71+4
	movs	r0, #3
	b	furi_log_print_format
.L70:
	ldr	r3, [r4, #4]
	ldr	r0, [r3, #72]
	bl	canvas_get_buffer_size
	ldr	r1, [r5, #24]
	mov	r2, r0
	adds	r1, r1, #2
	ldr	r0, [r4, #20]
	bl	memcpy
	movs	r3, #1
	ldr	r0, [r4, #16]
	strb	r3, [r4, #32]
	pop	{r3, r4, r5, lr}
	b	view_port_update
.L72:
	.align	2
.L71:
	.word	.LC12
	.word	.LC1
	.word	.LC13
	.size	rpc_system_gui_virtual_display_frame_process, .-rpc_system_gui_virtual_display_frame_process
	.section	.rodata.rpc_system_gui_virtual_display_render_callback.str1.1,"aMS",%progbits,1
.LC14:
	.ascii	"Virtual Display\000"
.LC15:
	.ascii	"Waiting for frames...\000"
	.section	.text.rpc_system_gui_virtual_display_render_callback,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	rpc_system_gui_virtual_display_render_callback, %function
rpc_system_gui_virtual_display_render_callback:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r2, r4, r5, lr}
	mov	r3, r1
	ldrb	r1, [r1, #32]	@ zero_extendqisi2
	mov	r4, r0
	cbnz	r1, .L74
	bl	canvas_set_font
	movs	r5, #4
	ldr	r3, .L76
	str	r3, [sp, #4]
	movs	r2, #20
	mov	r3, r5
	movs	r1, #64
	mov	r0, r4
	str	r5, [sp]
	bl	canvas_draw_str_aligned
	ldr	r3, .L76+4
	movs	r2, #36
	strd	r5, r3, [sp]
	movs	r1, #64
	mov	r3, r5
	mov	r0, r4
	bl	canvas_draw_str_aligned
.L73:
	add	sp, sp, #12
	@ sp needed
	pop	{r4, r5, pc}
.L74:
	ldr	r3, [r3, #20]
	str	r3, [sp, #4]
	ldr	r3, [r0, #164]
	str	r3, [sp]
	movs	r2, #0
	ldr	r3, [r0, #160]
	mov	r1, r2
	bl	canvas_draw_xbm
	b	.L73
.L77:
	.align	2
.L76:
	.word	.LC14
	.word	.LC15
	.size	rpc_system_gui_virtual_display_render_callback, .-rpc_system_gui_virtual_display_render_callback
	.section	.rodata.rpc_system_gui_alloc.str1.1,"aMS",%progbits,1
.LC16:
	.ascii	"gui\000"
.LC17:
	.ascii	"input_events\000"
	.section	.text.rpc_system_gui_alloc,"ax",%progbits
	.align	1
	.global	rpc_system_gui_alloc
	.syntax unified
	.thumb
	.thumb_func
	.type	rpc_system_gui_alloc, %function
rpc_system_gui_alloc:
	@ args = 0, pretend = 0, frame = 16
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r2, r3, r4, r5, r6, lr}
	mov	r5, r0
	movs	r0, #68
	bl	malloc
	mov	r4, r0
	ldr	r0, .L85
	bl	furi_record_open
	str	r0, [r4, #4]
	ldr	r0, .L85+4
	bl	furi_record_open
	str	r5, [r4]
	str	r0, [r4, #12]
	mov	r0, r5
	bl	rpc_session_get_owner
	cmp	r0, #1
	beq	.L79
	ldr	r2, .L85+8
	ldr	r3, .L85+12
	cmp	r0, #3
	it	eq
	moveq	r3, r2
	str	r3, [r4, #8]
	bl	view_port_alloc
	mov	r6, r0
	str	r0, [r4, #64]
	ldr	r0, [r4, #8]
	bl	icon_get_width
	uxtb	r1, r0
	mov	r0, r6
	bl	view_port_set_width
	ldr	r1, .L85+16
	ldr	r0, [r4, #64]
	mov	r2, r4
	bl	view_port_draw_callback_set
	ldr	r1, [r4, #64]
	ldr	r0, [r4, #4]
	movs	r2, #2
	bl	gui_add_view_port
.L79:
	movs	r3, #0
	str	r3, [sp, #4]
	add	r2, sp, #4
	ldr	r3, .L85+20
	str	r3, [sp, #8]
	mov	r0, r5
	movs	r1, #20
	str	r4, [sp, #12]
	bl	rpc_add_handler
	ldr	r3, .L85+24
	str	r3, [sp, #8]
	add	r2, sp, #4
	mov	r0, r5
	movs	r1, #21
	bl	rpc_add_handler
	ldr	r3, .L85+28
	str	r3, [sp, #8]
	add	r2, sp, #4
	mov	r0, r5
	movs	r1, #23
	bl	rpc_add_handler
	ldr	r3, .L85+32
	str	r3, [sp, #8]
	add	r2, sp, #4
	mov	r0, r5
	movs	r1, #100
	bl	rpc_add_handler
	ldr	r3, .L85+36
	str	r3, [sp, #8]
	add	r2, sp, #4
	mov	r0, r5
	movs	r1, #26
	bl	rpc_add_handler
	ldr	r3, .L85+40
	str	r3, [sp, #8]
	add	r2, sp, #4
	mov	r0, r5
	movs	r1, #27
	bl	rpc_add_handler
	ldr	r3, .L85+44
	str	r3, [sp, #8]
	mov	r0, r5
	add	r2, sp, #4
	movs	r1, #22
	bl	rpc_add_handler
	mov	r0, r4
	add	sp, sp, #16
	@ sp needed
	pop	{r4, r5, r6, pc}
.L86:
	.align	2
.L85:
	.word	.LC16
	.word	.LC17
	.word	I_Exp_module_connected_12x8
	.word	I_Rpc_active_7x8
	.word	rpc_active_session_icon_draw_callback
	.word	rpc_system_gui_start_screen_stream_process
	.word	rpc_system_gui_stop_screen_stream_process
	.word	rpc_system_gui_send_input_event_request_process
	.word	rpc_system_gui_send_ascii_event_request_process
	.word	rpc_system_gui_start_virtual_display_process
	.word	rpc_system_gui_stop_virtual_display_process
	.word	rpc_system_gui_virtual_display_frame_process
	.size	rpc_system_gui_alloc, .-rpc_system_gui_alloc
	.section	.text.rpc_system_gui_free,"ax",%progbits
	.align	1
	.global	rpc_system_gui_free
	.syntax unified
	.thumb
	.thumb_func
	.type	rpc_system_gui_free, %function
rpc_system_gui_free:
	@ args = 0, pretend = 0, frame = 8
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r2, r4, r5, r6, r7, lr}
	mov	r4, r0
	add	r6, r0, #32
	movs	r5, #0
	movs	r7, #1
.L89:
	ldr	r3, [r6, #4]!
	cbz	r3, .L88
	lsls	r3, r3, #2
	orr	r3, r3, #1
	ldr	r0, [r4, #12]
	str	r3, [sp]
	mov	r1, sp
	strb	r5, [sp, #4]
	strb	r7, [sp, #5]
	bl	furi_pubsub_publish
.L88:
	adds	r5, r5, #1
	uxtb	r5, r5
	cmp	r5, #6
	bne	.L89
	ldr	r1, [r4, #16]
	cbz	r1, .L90
	ldr	r0, [r4, #4]
	bl	gui_remove_view_port
	ldr	r0, [r4, #16]
	bl	view_port_free
	ldr	r0, [r4, #20]
	bl	free
	movs	r3, #0
	str	r3, [r4, #16]
	strb	r3, [r4, #32]
.L90:
	ldr	r1, [r4, #64]
	cbz	r1, .L91
	ldr	r0, [r4, #4]
	bl	gui_remove_view_port
	ldr	r0, [r4, #64]
	bl	view_port_free
.L91:
	ldrb	r3, [r4, #33]	@ zero_extendqisi2
	cbz	r3, .L92
	movs	r5, #0
	mov	r2, r4
	ldr	r1, .L106
	ldr	r0, [r4, #4]
	strb	r5, [r4, #33]
	bl	gui_remove_framebuffer_callback
	ldr	r0, [r4, #28]
	bl	furi_thread_get_id
	movs	r1, #2
	bl	furi_thread_flags_set
	ldr	r0, [r4, #28]
	bl	furi_thread_join
	ldr	r0, [r4, #28]
	bl	furi_thread_free
	ldr	r1, [r4, #24]
	ldr	r0, .L106+4
	bl	pb_release
	ldr	r0, [r4, #24]
	bl	free
	str	r5, [r4, #24]
.L92:
	ldr	r0, .L106+8
	bl	furi_record_close
	ldr	r0, .L106+12
	bl	furi_record_close
	mov	r0, r4
	add	sp, sp, #12
	@ sp needed
	pop	{r4, r5, r6, r7, lr}
	b	free
.L107:
	.align	2
.L106:
	.word	rpc_system_gui_screen_stream_frame_callback
	.word	PB_Main_msg
	.word	.LC17
	.word	.LC16
	.size	rpc_system_gui_free, .-rpc_system_gui_free
	.section	.rodata.rpc_system_gui_screen_orientation_map,"a"
	.type	rpc_system_gui_screen_orientation_map, %object
	.size	rpc_system_gui_screen_orientation_map, 4
rpc_system_gui_screen_orientation_map:
	.byte	0
	.byte	1
	.byte	2
	.byte	3
