@ Main firmware build of applications/services/bt/bt_service/bt.c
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
	.file	"bt.c"
	.text
	.section	.text.bt_battery_level_changed_callback,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	bt_battery_level_changed_callback, %function
bt_battery_level_changed_callback:
	@ args = 0, pretend = 0, frame = 24
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, lr}
	mov	r5, r0
	sub	sp, sp, #28
	mov	r4, r1
	movs	r2, #24
	movs	r1, #0
	mov	r0, sp
	bl	memset
	ldrb	r3, [r5]	@ zero_extendqisi2
	cmp	r3, #3
	bhi	.L1
	tbb	[pc, r3]
.L4:
	.byte	(.L5-.L4)/2
	.byte	(.L9-.L4)/2
	.byte	(.L5-.L4)/2
	.byte	(.L3-.L4)/2
	.p2align 1
.L5:
	movs	r3, #0
.L6:
	movs	r5, #2
	strb	r5, [sp, #4]
	b	.L16
.L3:
	movs	r3, #1
	strb	r3, [sp, #4]
	ldrb	r3, [r5, #1]	@ zero_extendqisi2
.L16:
	strb	r3, [sp, #8]
	ldr	r0, [r4, #24]
	mov	r2, #-1
	mov	r1, sp
	bl	furi_message_queue_put
	cbz	r0, .L1
	mov	ip, #2
	.syntax unified
	sukima45:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L9:
	movs	r3, #1
	b	.L6
.L1:
	add	sp, sp, #28
	@ sp needed
	pop	{r4, r5, pc}
	.size	bt_battery_level_changed_callback, .-bt_battery_level_changed_callback
	.section	.text.bt_draw_statusbar_callback,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	bt_draw_statusbar_callback, %function
bt_draw_statusbar_callback:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, lr}
	mov	r5, r1
	ldrb	r1, [r1, #17]	@ zero_extendqisi2
	mov	r4, r0
	cbz	r1, .L18
	movs	r2, #0
	ldr	r3, .L23
	mov	r1, r2
	bl	canvas_draw_icon
	ldr	r0, .L23
	bl	icon_get_width
	adds	r3, r0, #2
	uxtb	r1, r3
.L18:
	ldrb	r3, [r5, #16]	@ zero_extendqisi2
	cmp	r3, #2
	bne	.L19
	ldr	r3, .L23+4
.L22:
	mov	r0, r4
	movs	r2, #0
	pop	{r4, r5, r6, lr}
	b	canvas_draw_icon
.L19:
	cmp	r3, #3
	bne	.L17
	ldr	r3, .L23+8
	b	.L22
.L17:
	pop	{r4, r5, r6, pc}
.L24:
	.align	2
.L23:
	.word	I_BLE_beacon_7x8
	.word	I_Bluetooth_Idle_5x8
	.word	I_Bluetooth_Connected_16x8
	.size	bt_draw_statusbar_callback, .-bt_draw_statusbar_callback
	.section	.rodata.bt_serial_event_callback.str1.1,"aMS",%progbits,1
@ Furi log format
.LC0:
	.ascii	"Only %zu of %u bytes processed by RPC\000"
.LC1:
	.ascii	"BtSrv\000"
@ Furi log format
.LC2:
	.ascii	"BLE restart request received\000"
	.section	.text.bt_serial_event_callback,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	bt_serial_event_callback, %function
bt_serial_event_callback:
	@ args = 0, pretend = 0, frame = 40
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, lr}
	sub	sp, sp, #48
	add	r4, sp, #12
	stm	r4, {r0, r1, r2}
	ldrb	r5, [sp, #12]	@ zero_extendqisi2
	ldrh	r6, [sp, #20]
	mov	r4, r3
	cbnz	r5, .L26
	mov	r3, #1000
	ldr	r0, [r4, #64]
	mov	r2, r6
	bl	rpc_session_feed
	cmp	r6, r0
	mov	r3, r0
	beq	.L27
	ldr	r2, .L36
	ldr	r1, .L36+4
	str	r6, [sp]
	movs	r0, #2
	bl	furi_log_print_format
.L27:
	ldr	r0, [r4, #64]
	bl	rpc_session_get_available_size
	uxth	r0, r0
.L28:
	add	sp, sp, #48
	@ sp needed
	pop	{r4, r5, r6, pc}
.L26:
	cmp	r5, #1
	bne	.L29
	ldr	r0, [r3, #68]
	mov	r1, r5
	bl	furi_event_flag_set
.L30:
	movs	r0, #0
	b	.L28
.L29:
	cmp	r5, #2
	bne	.L30
	ldr	r2, .L36+8
	ldr	r1, .L36+4
	movs	r0, #4
	bl	furi_log_print_format
	movs	r2, #24
	movs	r1, #0
	add	r0, sp, r2
	bl	memset
	movs	r3, #5
	strb	r3, [sp, #28]
	ldr	r3, .L36+12
	ldr	r0, [r4, #24]
	ldr	r3, [r3]
	str	r3, [sp, #32]
	mov	r2, #-1
	add	r1, sp, #24
	bl	furi_message_queue_put
	cmp	r0, #0
	beq	.L30
	mov	ip, r5
	.syntax unified
	sukima202:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L37:
	.align	2
.L36:
	.word	.LC0
	.word	.LC1
	.word	.LC2
	.word	ble_profile_serial
	.size	bt_serial_event_callback, .-bt_serial_event_callback
	.section	.rodata.bt_show_warning.str1.1,"aMS",%progbits,1
.LC3:
	.ascii	"Quit\000"
	.section	.text.bt_show_warning,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	bt_show_warning, %function
bt_show_warning:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	ldr	r3, [r0, #52]
	push	{r0, r1, r2, r4, r5, lr}
	mov	r4, r0
	mov	r5, r1
	cbnz	r3, .L39
	bl	dialog_message_alloc
	str	r0, [r4, #52]
.L39:
	movs	r3, #4
	strd	r3, r3, [sp]
	mov	r1, r5
	ldr	r0, [r4, #52]
	movs	r3, #28
	movs	r2, #64
	bl	dialog_message_set_text
	movs	r3, #0
	ldr	r0, [r4, #52]
	ldr	r1, .L40
	mov	r2, r3
	bl	dialog_message_set_buttons
	ldrd	r0, r1, [r4, #48]
	add	sp, sp, #12
	@ sp needed
	pop	{r4, r5, lr}
	b	dialog_message_show
.L41:
	.align	2
.L40:
	.word	.LC3
	.size	bt_show_warning, .-bt_show_warning
	.section	.rodata.bt_pin_code_view_port_draw_callback.str1.1,"aMS",%progbits,1
.LC4:
	.ascii	"Pairing code\012%06lu\000"
	.section	.text.bt_pin_code_view_port_draw_callback,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	bt_pin_code_view_port_draw_callback, %function
bt_pin_code_view_port_draw_callback:
	@ args = 0, pretend = 0, frame = 24
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, lr}
	movs	r2, #0
	sub	sp, sp, #32
	mov	r5, r1
	add	r6, sp, #8
	mov	r1, r2
	ldr	r3, .L43
	mov	r4, r0
	bl	canvas_draw_icon
	ldr	r3, [r5, #44]
	ldr	r2, .L43+4
	movs	r1, #24
	mov	r0, r6
	bl	snprintf
	movs	r3, #2
	str	r3, [sp]
	movs	r3, #4
	mov	r2, r3
	mov	r0, r4
	str	r6, [sp, #4]
	movs	r1, #64
	bl	elements_multiline_text_aligned
	ldr	r1, .L43+8
	mov	r0, r4
	bl	elements_button_left
	add	sp, sp, #32
	@ sp needed
	pop	{r4, r5, r6, pc}
.L44:
	.align	2
.L43:
	.word	I_BLE_Pairing_128x64
	.word	.LC4
	.word	.LC3
	.size	bt_pin_code_view_port_draw_callback, .-bt_pin_code_view_port_draw_callback
	.section	.text.bt_on_key_storage_change_callback.part.0,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	bt_on_key_storage_change_callback.part.0, %function
bt_on_key_storage_change_callback.part.0:
	@ Volatile: function does not return.
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, lr}
	mov	ip, #2
	.syntax unified
	sukima311:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
	.size	bt_on_key_storage_change_callback.part.0, .-bt_on_key_storage_change_callback.part.0
	.thumb_set bt_serial_buffer_is_empty_callback.part.0,bt_on_key_storage_change_callback.part.0
	.thumb_set bt_storage_callback.part.0,bt_on_key_storage_change_callback.part.0
	.section	.text.bt_on_key_storage_change_callback,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	bt_on_key_storage_change_callback, %function
bt_on_key_storage_change_callback:
	@ args = 0, pretend = 0, frame = 24
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, lr}
	mov	r4, r2
	sub	sp, sp, #24
	mov	r6, r0
	mov	r5, r1
	movs	r2, #24
	movs	r1, #0
	mov	r0, sp
	bl	memset
	movs	r3, #4
	ldr	r0, [r4, #24]
	strb	r3, [sp, #4]
	mov	r2, #-1
	mov	r1, sp
	str	r6, [sp, #8]
	strh	r5, [sp, #12]	@ movhi
	bl	furi_message_queue_put
	cbz	r0, .L46
	bl	bt_on_key_storage_change_callback.part.0
.L46:
	add	sp, sp, #24
	@ sp needed
	pop	{r4, r5, r6, pc}
	.size	bt_on_key_storage_change_callback, .-bt_on_key_storage_change_callback
	.section	.text.bt_storage_callback,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	bt_storage_callback, %function
bt_storage_callback:
	@ args = 0, pretend = 0, frame = 24
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	mov	r4, r1
	ldrb	r1, [r0]	@ zero_extendqisi2
	sub	sp, sp, #24
	cbnz	r1, .L48
	movs	r2, #24
	mov	r0, sp
	bl	memset
	movs	r3, #10
	ldr	r0, [r4, #24]
	strb	r3, [sp, #4]
	mov	r2, #-1
	mov	r1, sp
	bl	furi_message_queue_put
	cbz	r0, .L48
	bl	bt_storage_callback.part.0
.L48:
	add	sp, sp, #24
	@ sp needed
	pop	{r4, pc}
	.size	bt_storage_callback, .-bt_storage_callback
	.section	.text.bt_pin_code_view_port_input_callback,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	bt_pin_code_view_port_input_callback, %function
bt_pin_code_view_port_input_callback:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	ldrb	r2, [r0, #5]	@ zero_extendqisi2
	cmp	r2, #2
	mov	r3, r1
	bne	.L54
	ldrb	r2, [r0, #4]	@ zero_extendqisi2
	cmp	r2, #3
	beq	.L56
	cmp	r2, #5
	bne	.L54
.L56:
	ldr	r0, [r3, #40]
	movs	r1, #0
	b	view_port_enabled_set
.L54:
	bx	lr
	.size	bt_pin_code_view_port_input_callback, .-bt_pin_code_view_port_input_callback
	.section	.text.bt_serial_buffer_is_empty_callback,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	bt_serial_buffer_is_empty_callback, %function
bt_serial_buffer_is_empty_callback:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	ldr	r3, .L62
	push	{r4, lr}
	ldr	r1, [r3]
	mov	r4, r0
	ldr	r0, [r0, #20]
	bl	furi_hal_bt_check_profile_type
	cbnz	r0, .L61
	bl	bt_serial_buffer_is_empty_callback.part.0
.L61:
	ldr	r0, [r4, #20]
	pop	{r4, lr}
	b	ble_profile_serial_notify_buffer_is_empty
.L63:
	.align	2
.L62:
	.word	ble_profile_serial
	.size	bt_serial_buffer_is_empty_callback, .-bt_serial_buffer_is_empty_callback
	.section	.text.bt_rpc_send_bytes_callback,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	bt_rpc_send_bytes_callback, %function
bt_rpc_send_bytes_callback:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, r6, r7, lr}
	mov	r5, r0
	ldr	r0, [r0, #68]
	mov	r7, r1
	mov	r6, r2
	bl	furi_event_flag_get
	ands	r4, r0, #2
.L72:
	bne	.L64
	ldr	r0, [r5, #68]
	movs	r1, #1
	bl	furi_event_flag_clear
	cmp	r6, r4
	bhi	.L70
.L64:
	pop	{r3, r4, r5, r6, r7, pc}
.L70:
	ldrh	r2, [r5, #6]
	ldr	r0, [r5, #20]
	subs	r3, r6, r4
	cmp	r3, r2
	add	r1, r7, r4
	bls	.L67
	bl	ble_profile_serial_tx
	ldrh	r3, [r5, #6]
	add	r4, r4, r3
.L68:
	ldr	r0, [r5, #68]
	mov	r3, #-1
	movs	r2, #2
	movs	r1, #3
	bl	furi_event_flag_wait
	tst	r0, #2
	b	.L72
.L67:
	uxth	r2, r3
	bl	ble_profile_serial_tx
	mov	r4, r6
	b	.L68
	.size	bt_rpc_send_bytes_callback, .-bt_rpc_send_bytes_callback
	.section	.rodata.bt_start_application.str1.1,"aMS",%progbits,1
@ Furi log format
.LC5:
	.ascii	"BLE App start failed\000"
	.section	.text.bt_start_application,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	bt_start_application, %function
bt_start_application:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r4, r5, r6, lr}
	ldr	r5, [r0, #20]
	mov	r4, r0
	cbnz	r5, .L73
	ldr	r0, [r0, #12]
	ldr	r6, .L77
	bl	bt_keys_storage_get_root_keys
	mov	r1, r5
	mov	r2, r0
	ldr	r3, .L77+4
	ldr	r0, [r6]
	str	r4, [sp]
	bl	furi_hal_bt_change_app
	mov	r5, r0
	str	r0, [r4, #20]
	cbnz	r0, .L73
	ldr	r2, .L77+8
	ldr	r1, .L77+12
	movs	r0, #2
	bl	furi_log_print_format
	strb	r5, [r4, #16]
.L73:
	add	sp, sp, #8
	@ sp needed
	pop	{r4, r5, r6, pc}
.L78:
	.align	2
.L77:
	.word	ble_profile_serial
	.word	bt_on_gap_event_callback
	.word	.LC5
	.word	.LC1
	.size	bt_start_application, .-bt_start_application
	.section	.rodata.bt_alloc.str1.1,"aMS",%progbits,1
.LC6:
	.ascii	"/int/.bt.keys\000"
.LC7:
	.ascii	"notification\000"
.LC8:
	.ascii	"gui\000"
.LC9:
	.ascii	"dialogs\000"
.LC10:
	.ascii	"power\000"
.LC11:
	.ascii	"rpc\000"
	.section	.text.bt_alloc,"ax",%progbits
	.align	1
	.global	bt_alloc
	.syntax unified
	.thumb
	.thumb_func
	.type	bt_alloc, %function
bt_alloc:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, lr}
	movs	r0, #88
	bl	malloc
	movs	r6, #0
	mov	r3, #486
	strh	r3, [r0, #6]	@ movhi
	mov	r4, r0
	str	r6, [r0, #20]
	ldr	r0, .L80
	bl	bt_keys_storage_alloc
	movs	r1, #24
	str	r0, [r4, #12]
	movs	r0, #8
	bl	furi_message_queue_alloc
	str	r0, [r4, #24]
	bl	view_port_alloc
	movs	r1, #5
	mov	r5, r0
	bl	view_port_set_width
	mov	r2, r4
	mov	r0, r5
	ldr	r1, .L80+4
	bl	view_port_draw_callback_set
	mov	r1, r6
	mov	r0, r5
	bl	view_port_enabled_set
	str	r5, [r4, #36]
	ldr	r0, .L80+8
	bl	furi_record_open
	str	r0, [r4, #28]
	ldr	r0, .L80+12
	bl	furi_record_open
	ldr	r1, [r4, #36]
	str	r0, [r4, #32]
	movs	r2, #2
	bl	gui_add_view_port
	ldr	r0, .L80+16
	bl	furi_record_open
	str	r0, [r4, #48]
	ldr	r0, .L80+20
	bl	furi_record_open
	str	r0, [r4, #56]
	bl	power_get_pubsub
	ldr	r1, .L80+24
	mov	r2, r4
	bl	furi_pubsub_subscribe
	ldr	r0, .L80+28
	bl	furi_record_open
	str	r0, [r4, #60]
	bl	furi_event_flag_alloc
	str	r0, [r4, #68]
	bl	furi_event_flag_alloc
	str	r0, [r4, #72]
	mov	r0, r4
	pop	{r4, r5, r6, pc}
.L81:
	.align	2
.L80:
	.word	.LC6
	.word	bt_draw_statusbar_callback
	.word	.LC7
	.word	.LC8
	.word	.LC9
	.word	.LC10
	.word	bt_battery_level_changed_callback
	.word	.LC11
	.size	bt_alloc, .-bt_alloc
	.section	.rodata.bt_open_rpc_connection.str1.1,"aMS",%progbits,1
@ Furi log format
.LC12:
	.ascii	"Open RPC connection\000"
@ Furi log format
.LC13:
	.ascii	"RPC is busy, failed to open new session"
	.ascii	"\000"
	.section	.text.bt_open_rpc_connection,"ax",%progbits
	.align	1
	.global	bt_open_rpc_connection
	.syntax unified
	.thumb
	.thumb_func
	.type	bt_open_rpc_connection, %function
bt_open_rpc_connection:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, lr}
	ldr	r3, [r0, #64]
	mov	r4, r0
	cmp	r3, #0
	bne	.L82
	ldrb	r5, [r0, #16]	@ zero_extendqisi2
	cmp	r5, #3
	bne	.L82
	movs	r1, #2
	ldr	r0, [r0, #68]
	bl	furi_event_flag_clear
	ldr	r3, .L90
	ldr	r0, [r4, #20]
	ldr	r1, [r3]
	bl	furi_hal_bt_check_profile_type
	cbz	r0, .L82
	ldr	r0, [r4, #60]
	movs	r1, #1
	bl	rpc_session_open
	str	r0, [r4, #64]
	cbz	r0, .L86
	ldr	r2, .L90+4
	ldr	r1, .L90+8
	movs	r0, #4
	bl	furi_log_print_format
	ldr	r0, [r4, #64]
	ldr	r1, .L90+12
	bl	rpc_session_set_send_bytes_callback
	ldr	r0, [r4, #64]
	ldr	r1, .L90+16
	bl	rpc_session_set_buffer_is_empty_callback
	ldr	r0, [r4, #64]
	mov	r1, r4
	bl	rpc_session_set_context
	ldr	r0, [r4, #20]
	ldr	r2, .L90+20
	mov	r3, r4
	mov	r1, #1024
	bl	ble_profile_serial_set_event_callback
	ldr	r0, [r4, #20]
	movs	r1, #1
	pop	{r3, r4, r5, lr}
	b	ble_profile_serial_set_rpc_active
.L86:
	mov	r0, r5
	ldr	r2, .L90+24
	ldr	r1, .L90+8
	pop	{r3, r4, r5, lr}
	b	furi_log_print_format
.L82:
	pop	{r3, r4, r5, pc}
.L91:
	.align	2
.L90:
	.word	ble_profile_serial
	.word	.LC12
	.word	.LC1
	.word	bt_rpc_send_bytes_callback
	.word	bt_serial_buffer_is_empty_callback
	.word	bt_serial_event_callback
	.word	.LC13
	.size	bt_open_rpc_connection, .-bt_open_rpc_connection
	.section	.rodata.bt_on_gap_event_callback.str1.1,"aMS",%progbits,1
@ Furi log format
.LC14:
	.ascii	"Close RPC connection\000"
.LC15:
	.ascii	"Verify code\012%06lu\000"
.LC16:
	.ascii	"OK\000"
.LC17:
	.ascii	"Cancel\000"
	.section	.text.bt_on_gap_event_callback,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	bt_on_gap_event_callback, %function
bt_on_gap_event_callback:
	@ args = 0, pretend = 0, frame = 80
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, lr}
	sub	sp, sp, #88
	add	r3, sp, #8
	stm	r3, {r0, r1}
	ldr	r3, .L131
	ldrb	r5, [sp, #8]	@ zero_extendqisi2
	ldr	r1, [r3]
	ldr	r0, [r2, #20]
	mov	r4, r2
	bl	furi_hal_bt_check_profile_type
	cbnz	r5, .L93
	movs	r3, #3
	strb	r3, [r4, #16]
	mov	r0, r4
	bl	bt_open_rpc_connection
	ldr	r0, [r4, #56]
	add	r1, sp, #40
	bl	power_get_info
	movs	r2, #24
	mov	r1, r5
	add	r0, sp, #16
	bl	memset
	movs	r3, #1
	strb	r3, [sp, #20]
	ldr	r0, [r4, #24]
	ldrb	r3, [sp, #84]	@ zero_extendqisi2
	strb	r3, [sp, #24]
	mov	r2, #-1
	add	r1, sp, #16
	bl	furi_message_queue_put
	cbz	r0, .L95
.L128:
	mov	ip, #2
	.syntax unified
	sukima774:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L93:
	subs	r5, r5, #1
	cmp	r5, #7
	bhi	.L112
	tbb	[pc, r5]
.L98:
	.byte	(.L105-.L98)/2
	.byte	(.L104-.L98)/2
	.byte	(.L103-.L98)/2
	.byte	(.L102-.L98)/2
	.byte	(.L101-.L98)/2
	.byte	(.L100-.L98)/2
	.byte	(.L99-.L98)/2
	.byte	(.L97-.L98)/2
	.p2align 1
.L105:
	cbz	r0, .L107
	ldr	r3, [r4, #64]
	cbz	r3, .L107
	ldr	r2, .L131+4
	ldr	r1, .L131+8
	movs	r0, #4
	bl	furi_log_print_format
	ldr	r0, [r4, #20]
	movs	r1, #0
	bl	ble_profile_serial_set_rpc_active
	movs	r1, #2
	ldr	r0, [r4, #68]
	bl	furi_event_flag_set
	ldr	r0, [r4, #64]
	bl	rpc_session_close
	movs	r3, #0
	mov	r2, r3
	mov	r1, r3
	ldr	r0, [r4, #20]
	bl	ble_profile_serial_set_event_callback
	movs	r3, #0
	str	r3, [r4, #64]
.L107:
	movs	r0, #1
	b	.L96
.L104:
	movs	r3, #2
.L125:
	strb	r3, [r4, #16]
.L95:
	movs	r2, #24
	movs	r1, #0
	add	r0, sp, #40
	bl	memset
	b	.L130
.L103:
	movs	r3, #1
	b	.L125
.L102:
	movs	r2, #24
	movs	r1, #0
	add	r0, sp, #40
	bl	memset
	movs	r3, #3
	strb	r3, [sp, #44]
	ldr	r3, [sp, #12]
	str	r3, [sp, #48]
.L130:
	ldr	r0, [r4, #24]
	mov	r2, #-1
	add	r1, sp, #40
	bl	furi_message_queue_put
	cmp	r0, #0
	beq	.L107
	b	.L128
.L101:
	ldr	r5, [sp, #12]
	ldr	r1, .L131+12
	ldr	r0, [r4, #28]
	str	r5, [r4, #44]
	bl	notification_message
	ldrb	r3, [r4, #84]	@ zero_extendqisi2
	cmp	r3, #0
	bne	.L107
	ldr	r3, [r4, #52]
	cbnz	r3, .L110
	bl	dialog_message_alloc
	str	r0, [r4, #52]
.L110:
	movs	r3, #0
	mov	r2, r3
	ldr	r0, [r4, #52]
	ldr	r1, .L131+16
	bl	dialog_message_set_icon
	mov	r1, r5
	ldr	r0, .L131+20
	bl	furi_string_alloc_printf
	ldr	r6, [r4, #52]
	mov	r5, r0
	bl	furi_string_get_cstr
	movs	r3, #4
	movs	r2, #2
	strd	r3, r2, [sp]
	mov	r1, r0
	movs	r2, #64
	mov	r0, r6
	bl	dialog_message_set_text
	ldr	r2, .L131+24
	ldr	r0, [r4, #52]
	ldr	r1, .L131+28
	movs	r3, #0
	bl	dialog_message_set_buttons
	ldrd	r0, r1, [r4, #48]
	bl	dialog_message_show
	mov	r4, r0
	mov	r0, r5
	bl	furi_string_free
	subs	r1, r4, #2
	rsbs	r0, r1, #0
	adcs	r0, r0, r1
.L96:
	add	sp, sp, #88
	@ sp needed
	pop	{r4, r5, r6, pc}
.L100:
	ldrh	r3, [sp, #12]
	strh	r3, [r4, #6]	@ movhi
	b	.L107
.L99:
	movs	r3, #1
.L126:
	strb	r3, [r4, #17]
	b	.L95
.L97:
	movs	r3, #0
	b	.L126
.L112:
	movs	r0, #0
	b	.L96
.L132:
	.align	2
.L131:
	.word	ble_profile_serial
	.word	.LC14
	.word	.LC1
	.word	sequence_display_backlight_on
	.word	I_BLE_Pairing_128x64
	.word	.LC15
	.word	.LC16
	.word	.LC17
	.size	bt_on_gap_event_callback, .-bt_on_gap_event_callback
	.section	.text.bt_close_rpc_connection,"ax",%progbits
	.align	1
	.global	bt_close_rpc_connection
	.syntax unified
	.thumb
	.thumb_func
	.type	bt_close_rpc_connection, %function
bt_close_rpc_connection:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	ldr	r3, .L141
	push	{r4, lr}
	ldr	r1, [r3]
	mov	r4, r0
	ldr	r0, [r0, #20]
	bl	furi_hal_bt_check_profile_type
	cbz	r0, .L133
	ldr	r3, [r4, #64]
	cbz	r3, .L133
	ldr	r2, .L141+4
	ldr	r1, .L141+8
	movs	r0, #4
	bl	furi_log_print_format
	movs	r1, #2
	ldr	r0, [r4, #68]
	bl	furi_event_flag_set
	ldr	r0, [r4, #64]
	bl	rpc_session_close
	movs	r3, #0
	mov	r2, r3
	mov	r1, r3
	ldr	r0, [r4, #20]
	bl	ble_profile_serial_set_event_callback
	movs	r3, #0
	str	r3, [r4, #64]
.L133:
	pop	{r4, pc}
.L142:
	.align	2
.L141:
	.word	ble_profile_serial
	.word	.LC14
	.word	.LC1
	.size	bt_close_rpc_connection, .-bt_close_rpc_connection
	.section	.rodata.bt_handle_reload_keys_settings.str1.1,"aMS",%progbits,1
.LC18:
	.ascii	"Unsupported radio stack\000"
@ Furi log format
.LC19:
	.ascii	"Loading new keys\000"
@ Furi log format
.LC20:
	.ascii	"Keys unchanged\000"
	.section	.text.bt_handle_reload_keys_settings,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	bt_handle_reload_keys_settings, %function
bt_handle_reload_keys_settings:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, lr}
	mov	r4, r0
	bl	furi_hal_bt_is_gatt_gap_supported
	mov	r5, r0
	cbnz	r0, .L144
	ldr	r1, .L148
	mov	r0, r4
	bl	bt_show_warning
	strb	r5, [r4, #16]
.L145:
	mov	r0, r4
	bl	bt_start_application
	add	r0, r4, #8
	bl	bt_settings_load
	ldrb	r3, [r4, #8]	@ zero_extendqisi2
	cbz	r3, .L147
	pop	{r3, r4, r5, lr}
	b	furi_hal_bt_start_advertising
.L144:
	ldr	r0, [r4, #12]
	bl	bt_keys_storage_is_changed
	cbz	r0, .L146
	ldr	r2, .L148+4
	ldr	r1, .L148+8
	movs	r0, #4
	bl	furi_log_print_format
	mov	r0, r4
	bl	bt_close_rpc_connection
	ldr	r0, [r4, #12]
	bl	bt_keys_storage_load
	movs	r3, #0
	str	r3, [r4, #20]
	b	.L145
.L146:
	ldr	r2, .L148+12
	ldr	r1, .L148+8
	movs	r0, #4
	bl	furi_log_print_format
	b	.L145
.L147:
	pop	{r3, r4, r5, lr}
	b	furi_hal_bt_stop_advertising
.L149:
	.align	2
.L148:
	.word	.LC18
	.word	.LC19
	.word	.LC1
	.word	.LC20
	.size	bt_handle_reload_keys_settings, .-bt_handle_reload_keys_settings
	.section	.rodata.bt_srv.str1.1,"aMS",%progbits,1
@ Furi log format
.LC21:
	.ascii	"Skipping start in special boot mode\000"
.LC22:
	.ascii	"bt\000"
.LC23:
	.ascii	"storage\000"
@ Furi log format
.LC24:
	.ascii	"SD Card not ready, skipping settings\000"
@ Furi log format
.LC25:
	.ascii	"Radio stack start failed\000"
@ Furi log format
.LC26:
	.ascii	"call %d, lock 0x%p, result 0x%p\000"
@ Furi log format
.LC27:
	.ascii	"Bt App started\000"
@ Furi log format
.LC28:
	.ascii	"Failed to start Bt App\000"
.LC29:
	.ascii	"Radio stack doesn't support this app\000"
	.section	.text.bt_srv,"ax",%progbits
	.align	1
	.global	bt_srv
	.syntax unified
	.thumb
	.thumb_func
	.type	bt_srv, %function
bt_srv:
	@ args = 0, pretend = 0, frame = 24
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, r8, r9, lr}
	sub	sp, sp, #36
	bl	bt_alloc
	mov	r4, r0
	bl	furi_hal_is_normal_boot
	mov	r5, r0
	cmp	r0, #0
	beq	.L224
	bl	furi_hal_bt_start_radio_stack
	cbz	r0, .L152
	ldr	r0, .L227
	bl	furi_record_open
	mov	r5, r0
	bl	storage_get_pubsub
	ldr	r1, .L227+4
	mov	r2, r4
	bl	furi_pubsub_subscribe
	mov	r0, r5
	bl	storage_sd_status
	cbz	r0, .L153
	movs	r0, #5
	ldr	r2, .L227+8
	ldr	r1, .L227+12
	bl	furi_log_print_format
	mov	r0, r4
	bl	bt_start_application
.L154:
	ldr	r0, .L227+16
	mov	r1, r4
	bl	furi_hal_bt_set_key_storage_change_callback
.L155:
	ldr	r0, .L227+20
	ldr	r6, .L227+24
	ldr	r7, .L227+12
	ldr	r8, .L227+72
	mov	r1, r4
	bl	furi_record_create
.L191:
	ldr	r0, [r4, #24]
	mov	r2, #-1
	add	r1, sp, #8
	bl	furi_message_queue_get
	cbz	r0, .L156
	mov	ip, #2
	.syntax unified
	sukima1145:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L153:
	mov	r0, r4
	bl	bt_handle_reload_keys_settings
	b	.L154
.L152:
	ldr	r2, .L227+28
	ldr	r1, .L227+12
	movs	r0, #2
	bl	furi_log_print_format
	b	.L155
.L156:
	ldr	r3, [sp, #24]
	str	r3, [sp, #4]
	ldr	r3, [sp, #8]
	str	r3, [sp]
	mov	r2, r6
	ldrb	r3, [sp, #12]	@ zero_extendqisi2
	mov	r1, r7
	movs	r0, #5
	bl	furi_log_print_format
	ldrb	r5, [sp, #12]	@ zero_extendqisi2
	cmp	r5, #0
	bne	.L157
	ldrb	r3, [r4, #17]	@ zero_extendqisi2
	cbnz	r3, .L158
	ldrb	r3, [r4, #16]	@ zero_extendqisi2
	cmp	r3, #2
	beq	.L159
	cmp	r3, #3
	bne	.L161
.L160:
	ldr	r0, .L227+32
	b	.L225
.L158:
	ldr	r0, .L227+36
	bl	icon_get_width
	ldrb	r3, [r4, #16]	@ zero_extendqisi2
	adds	r5, r0, #2
	cmp	r3, #2
	uxtb	r5, r5
	bne	.L162
.L159:
	ldr	r0, .L227+40
.L225:
	bl	icon_get_width
	add	r5, r5, r0
	uxtb	r5, r5
	b	.L163
.L162:
	cmp	r3, #3
	beq	.L160
.L163:
	ldr	r0, [r4, #36]
	cbz	r5, .L161
	mov	r1, r5
	bl	view_port_set_width
	movs	r1, #1
.L226:
	ldr	r0, [r4, #36]
	bl	view_port_enabled_set
	ldr	r0, [r4, #40]
	movs	r5, #0
	str	r5, [r4, #44]
	cbz	r0, .L166
	bl	view_port_is_enabled
	cbz	r0, .L166
	ldr	r0, [r4, #40]
	mov	r1, r5
	bl	view_port_enabled_set
.L166:
	ldr	r3, [r4, #76]
	cbz	r3, .L169
	ldr	r1, [r4, #80]
	ldrb	r0, [r4, #16]	@ zero_extendqisi2
	blx	r3
.L169:
	ldr	r0, [sp, #8]
	cmp	r0, #0
	beq	.L191
	movs	r1, #1
	bl	furi_event_flag_set
	b	.L191
.L161:
	movs	r1, #0
	b	.L226
.L157:
	subs	r5, r5, #1
	cmp	r5, #9
	bhi	.L169
	tbb	[pc, r5]
.L171:
	.byte	(.L180-.L171)/2
	.byte	(.L179-.L171)/2
	.byte	(.L178-.L171)/2
	.byte	(.L177-.L171)/2
	.byte	(.L176-.L171)/2
	.byte	(.L175-.L171)/2
	.byte	(.L174-.L171)/2
	.byte	(.L173-.L171)/2
	.byte	(.L172-.L171)/2
	.byte	(.L170-.L171)/2
	.p2align 1
.L180:
	ldrb	r0, [sp, #16]	@ zero_extendqisi2
	bl	furi_hal_bt_update_battery_level
	b	.L169
.L179:
	ldrb	r0, [sp, #16]	@ zero_extendqisi2
	bl	furi_hal_bt_update_power_state
	b	.L169
.L178:
	ldr	r9, [r4, #40]
	ldr	r3, [sp, #16]
	str	r3, [r4, #44]
	cmp	r9, #0
	bne	.L181
	bl	view_port_alloc
	ldr	r1, .L227+44
	mov	r5, r0
	mov	r2, r4
	bl	view_port_draw_callback_set
	mov	r2, r4
	ldr	r1, .L227+48
	mov	r0, r5
	bl	view_port_input_callback_set
	mov	r1, r9
	mov	r0, r5
	bl	view_port_enabled_set
	ldr	r0, [r4, #32]
	str	r5, [r4, #40]
	movs	r2, #4
	mov	r1, r5
	bl	gui_add_view_port
.L181:
	ldr	r0, [r4, #28]
	mov	r1, r8
	bl	notification_message
	ldrb	r3, [r4, #84]	@ zero_extendqisi2
	cmp	r3, #0
	bne	.L169
	ldr	r1, [r4, #40]
	ldr	r0, [r4, #32]
	bl	gui_view_port_send_to_front
	ldr	r0, [r4, #40]
	movs	r1, #1
	bl	view_port_enabled_set
	b	.L169
.L177:
	ldrh	r2, [sp, #20]
	ldr	r1, [sp, #16]
	ldr	r0, [r4, #12]
	bl	bt_keys_storage_update
	b	.L169
.L176:
	bl	furi_hal_bt_is_gatt_gap_supported
	mov	r5, r0
	cmp	r0, #0
	beq	.L183
	add	r0, r4, #8
	bl	bt_settings_load
	mov	r0, r4
	bl	bt_close_rpc_connection
	ldr	r0, [r4, #12]
	bl	bt_keys_storage_load
	ldr	r0, [r4, #12]
	ldrd	r5, r9, [sp, #16]
	bl	bt_keys_storage_get_root_keys
	ldr	r3, .L227+52
	str	r4, [sp]
	mov	r2, r0
	mov	r1, r9
	mov	r0, r5
	bl	furi_hal_bt_change_app
	str	r0, [r4, #20]
	cbz	r0, .L184
	ldr	r2, .L227+56
	ldr	r1, .L227+12
	movs	r0, #4
	bl	furi_log_print_format
	ldrb	r3, [r4, #8]	@ zero_extendqisi2
	cbz	r3, .L185
	bl	furi_hal_bt_start_advertising
.L185:
	ldr	r0, .L227+16
	mov	r1, r4
	bl	furi_hal_bt_set_key_storage_change_callback
.L186:
	ldr	r3, [sp, #28]
	cbz	r3, .L187
	ldr	r2, [r4, #20]
	str	r2, [r3]
.L187:
	ldr	r2, [sp, #24]
	cmp	r2, #0
	beq	.L169
	ldr	r3, [r4, #20]
	subs	r3, r3, #0
	it	ne
	movne	r3, #1
	strb	r3, [r2]
	b	.L169
.L184:
	ldr	r2, .L227+60
	ldr	r1, .L227+12
	movs	r0, #2
	bl	furi_log_print_format
	b	.L186
.L183:
	ldr	r1, .L227+64
	mov	r0, r4
	bl	bt_show_warning
	ldr	r3, [sp, #24]
	cbz	r3, .L188
	strb	r5, [r3]
.L188:
	ldr	r3, [sp, #28]
	cmp	r3, #0
	beq	.L169
	movs	r2, #0
	str	r2, [r3]
	b	.L169
.L175:
	mov	r0, r4
	bl	bt_close_rpc_connection
	bl	furi_hal_bt_stop_advertising
	b	.L169
.L174:
	ldr	r0, [r4, #12]
	bl	bt_keys_storage_delete
	b	.L169
.L173:
	ldr	r3, [sp, #16]
	ldrb	r2, [r4, #8]	@ zero_extendqisi2
	strb	r2, [r3]
	b	.L169
.L172:
	ldr	r3, [sp, #16]
	ldrb	r3, [r3]	@ zero_extendqisi2
	strb	r3, [r4, #8]
	cbz	r3, .L189
	bl	furi_hal_bt_start_advertising
.L190:
	add	r0, r4, #8
	bl	bt_settings_save
	b	.L169
.L189:
	bl	furi_hal_bt_stop_advertising
	b	.L190
.L170:
	mov	r0, r4
	bl	bt_handle_reload_keys_settings
	b	.L169
.L224:
	ldr	r2, .L227+68
	ldr	r1, .L227+12
	movs	r0, #3
	bl	furi_log_print_format
	mov	r0, #1000
	bl	ble_glue_wait_for_c2_start
	mov	r1, r4
	ldr	r0, .L227+20
	bl	furi_record_create
	bl	furi_thread_get_current_id
	bl	furi_thread_suspend
	mov	r0, r5
	add	sp, sp, #36
	@ sp needed
	pop	{r4, r5, r6, r7, r8, r9, pc}
.L228:
	.align	2
.L227:
	.word	.LC23
	.word	bt_storage_callback
	.word	.LC24
	.word	.LC1
	.word	bt_on_key_storage_change_callback
	.word	.LC22
	.word	.LC26
	.word	.LC25
	.word	I_Bluetooth_Connected_16x8
	.word	I_BLE_beacon_7x8
	.word	I_Bluetooth_Idle_5x8
	.word	bt_pin_code_view_port_draw_callback
	.word	bt_pin_code_view_port_input_callback
	.word	bt_on_gap_event_callback
	.word	.LC27
	.word	.LC28
	.word	.LC29
	.word	.LC21
	.word	sequence_display_backlight_on
	.size	bt_srv, .-bt_srv
