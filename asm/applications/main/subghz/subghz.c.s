@ Main firmware build of applications/main/subghz/subghz.c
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
	.file	"subghz.c"
	.text
	.section	.text.subghz_custom_event_callback,"ax",%progbits
	.align	1
	.global	subghz_custom_event_callback
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_custom_event_callback, %function
subghz_custom_event_callback:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	ldr	r0, [r0, #12]
	b	scene_manager_handle_custom_event
	.size	subghz_custom_event_callback, .-subghz_custom_event_callback
	.section	.text.subghz_back_event_callback,"ax",%progbits
	.align	1
	.global	subghz_back_event_callback
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_back_event_callback, %function
subghz_back_event_callback:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	ldr	r0, [r0, #12]
	b	scene_manager_handle_back_event
	.size	subghz_back_event_callback, .-subghz_back_event_callback
	.section	.text.subghz_tick_event_callback,"ax",%progbits
	.align	1
	.global	subghz_tick_event_callback
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_tick_event_callback, %function
subghz_tick_event_callback:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	ldr	r0, [r0, #12]
	b	scene_manager_handle_tick_event
	.size	subghz_tick_event_callback, .-subghz_tick_event_callback
	.section	.text.subghz_rpc_command_callback,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_rpc_command_callback, %function
subghz_rpc_command_callback:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	ldrb	r3, [r0]	@ zero_extendqisi2
	cmp	r3, #1
	mov	r4, r1
	bne	.L5
	ldr	r0, [r4, #16]
	movs	r1, #128
	bl	view_dispatcher_send_custom_event
	movs	r2, #0
	ldr	r0, [r4, #220]
	mov	r1, r2
	bl	rpc_system_app_set_callback
	movs	r3, #0
	str	r3, [r4, #220]
	pop	{r4, pc}
.L5:
	subs	r3, r3, #2
	cmp	r3, #4
	bhi	.L7
	tbb	[pc, r3]
.L9:
	.byte	(.L13-.L9)/2
	.byte	(.L12-.L9)/2
	.byte	(.L11-.L9)/2
	.byte	(.L10-.L9)/2
	.byte	(.L8-.L9)/2
	.p2align 1
.L13:
	movs	r1, #122
.L15:
	ldr	r0, [r4, #16]
	pop	{r4, lr}
	b	view_dispatcher_send_custom_event
.L12:
	ldr	r1, [r0, #8]
	ldr	r0, [r4, #44]
	bl	furi_string_set_str
	movs	r1, #124
	b	.L15
.L11:
	movs	r1, #125
	b	.L15
.L10:
	movs	r1, #126
	b	.L15
.L8:
	movs	r1, #127
	b	.L15
.L7:
	ldr	r0, [r4, #220]
	movs	r1, #0
	pop	{r4, lr}
	b	rpc_system_app_confirm
	.size	subghz_rpc_command_callback, .-subghz_rpc_command_callback
	.section	.rodata.subghz_alloc.str1.1,"aMS",%progbits,1
.LC0:
	.ascii	"gui\000"
.LC1:
	.ascii	"notification\000"
.LC2:
	.ascii	"dialogs\000"
.LC3:
	.ascii	"Custom_preset_data\000"
	.section	.text.subghz_alloc,"ax",%progbits
	.align	1
	.global	subghz_alloc
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_alloc, %function
subghz_alloc:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, r6, r7, r8, r9, r10, fp, lr}
	mov	r5, r0
	movs	r0, #224
	bl	malloc
	mov	r4, r0
	bl	furi_string_alloc
	str	r0, [r4, #44]
	bl	furi_string_alloc
	str	r0, [r4, #48]
	ldr	r0, .L44
	bl	furi_record_open
	str	r0, [r4]
	bl	view_dispatcher_alloc
	mov	r1, r4
	str	r0, [r4, #16]
	ldr	r0, .L44+4
	bl	scene_manager_alloc
	mov	r1, r4
	str	r0, [r4, #12]
	ldr	r0, [r4, #16]
	bl	view_dispatcher_set_event_callback_context
	ldr	r1, .L44+8
	ldr	r0, [r4, #16]
	bl	view_dispatcher_set_custom_event_callback
	ldr	r1, .L44+12
	ldr	r0, [r4, #16]
	bl	view_dispatcher_set_navigation_event_callback
	ldr	r1, .L44+16
	ldr	r0, [r4, #16]
	movs	r2, #100
	bl	view_dispatcher_set_tick_event_callback
	ldr	r0, .L44+20
	bl	furi_record_open
	str	r0, [r4, #4]
	bl	subghz_txrx_alloc
	str	r0, [r4, #8]
	cbnz	r5, .L17
	bl	submenu_alloc
	str	r0, [r4, #20]
	ldr	r6, [r4, #16]
	bl	submenu_get_view
	mov	r1, r5
	mov	r2, r0
	mov	r0, r6
	bl	view_dispatcher_add_view
	bl	subghz_view_receiver_alloc
	str	r0, [r4, #120]
	ldr	r6, [r4, #16]
	bl	subghz_view_receiver_get_view
	movs	r1, #1
	mov	r2, r0
	mov	r0, r6
	bl	view_dispatcher_add_view
.L17:
	bl	popup_alloc
	str	r0, [r4, #24]
	ldr	r6, [r4, #16]
	bl	popup_get_view
	movs	r1, #2
	mov	r2, r0
	mov	r0, r6
	bl	view_dispatcher_add_view
	cbnz	r5, .L18
	bl	text_input_alloc
	str	r0, [r4, #28]
	ldr	r6, [r4, #16]
	bl	text_input_get_view
	movs	r1, #3
	mov	r2, r0
	mov	r0, r6
	bl	view_dispatcher_add_view
	bl	byte_input_alloc
	str	r0, [r4, #32]
	ldr	r6, [r4, #16]
	bl	byte_input_get_view
	movs	r1, #4
	mov	r2, r0
	mov	r0, r6
	bl	view_dispatcher_add_view
	bl	widget_alloc
	str	r0, [r4, #36]
	ldr	r6, [r4, #16]
	bl	widget_get_view
	movs	r1, #5
	mov	r2, r0
	mov	r0, r6
	bl	view_dispatcher_add_view
.L18:
	ldr	r0, .L44+24
	bl	furi_record_open
	str	r0, [r4, #40]
	bl	subghz_view_transmitter_alloc
	str	r0, [r4, #124]
	ldr	r6, [r4, #16]
	bl	subghz_view_transmitter_get_view
	movs	r1, #6
	mov	r2, r0
	mov	r0, r6
	bl	view_dispatcher_add_view
	cbnz	r5, .L19
	bl	variable_item_list_alloc
	str	r0, [r4, #128]
	ldr	r6, [r4, #16]
	bl	variable_item_list_get_view
	movs	r1, #7
	mov	r2, r0
	mov	r0, r6
	bl	view_dispatcher_add_view
	ldr	r0, [r4, #8]
	bl	subghz_frequency_analyzer_alloc
	str	r0, [r4, #132]
	ldr	r6, [r4, #16]
	bl	subghz_frequency_analyzer_get_view
	movs	r1, #8
	mov	r2, r0
	mov	r0, r6
	bl	view_dispatcher_add_view
.L19:
	mov	r0, r5
	bl	subghz_read_raw_alloc
	str	r0, [r4, #136]
	ldr	r6, [r4, #16]
	ldr	r9, .L44+44
	ldr	r10, .L44+48
	bl	subghz_read_raw_get_view
	movs	r1, #9
	mov	r2, r0
	mov	r0, r6
	bl	view_dispatcher_add_view
	bl	subghz_threshold_rssi_alloc
	str	r0, [r4, #188]
	mov	r0, r4
	bl	subghz_unlock
	ldr	r0, [r4, #8]
	bl	subghz_txrx_get_setting
	mov	r6, r0
	bl	flipper_format_string_alloc
	mov	r8, #0
	mov	r7, r0
.L20:
	ldr	r2, [r9, #4]
	mov	r1, r10
	mov	r0, r7
	bl	flipper_format_insert_or_update_string_cstr
	mov	r0, r7
	bl	flipper_format_rewind
	add	r8, r8, #1
	ldr	r1, [r9], #8
	mov	r2, r7
	mov	r0, r6
	bl	subghz_setting_load_custom_preset
	cmp	r8, #3
	bne	.L20
	mov	r0, r7
	bl	flipper_format_free
	bl	subghz_last_settings_alloc
	str	r0, [r4, #152]
	mov	r0, r6
	bl	subghz_setting_get_preset_count
	mov	r1, r0
	ldr	r0, [r4, #152]
	bl	subghz_last_settings_load
	cmp	r5, #0
	beq	.L21
	movs	r1, #0
	mov	r0, r4
	bl	subghz_rx_key_state_set
	movs	r3, #2
	str	r3, [r4, #156]
	movs	r3, #0
.L22:
	ldrh	r1, [r4, #156]
	ldr	r0, [r4, #8]
	strb	r3, [r4, #216]
	bl	subghz_txrx_receiver_set_filter
	ldrb	r1, [r4, #158]	@ zero_extendqisi2
	ldr	r0, [r4, #8]
	bl	subghz_txrx_receiver_set_ignore_filter
	ldr	r1, .L44+28
	ldr	r0, [r4, #8]
	mov	r2, r4
	bl	subghz_txrx_set_need_save_callback
	cbnz	r5, .L29
	ldr	r3, [r4, #152]
	vldr.32	s1, .L44+32
	vldr.32	s0, [r3, #28]
	bl	float_is_equal
	ldr	r3, [r4, #152]
	cmp	r0, #0
	bne	.L30
	vldr.32	s0, [r3, #28]
	ldr	r0, [r4, #188]
	bl	subghz_threshold_rssi_set
.L29:
	bl	furi_string_alloc
	ldr	r3, [r4, #152]
	str	r0, [r4, #160]
	ldr	r0, [r3, #36]
	cbz	r0, .L16
	bl	subghz_gps_plugin_init
	str	r0, [r4, #200]
.L16:
	mov	r0, r4
	pop	{r3, r4, r5, r6, r7, r8, r9, r10, fp, pc}
.L21:
	ldr	r3, [r4, #152]
	ldr	fp, .L44+36
	ldr	r7, [r3]
	mov	r0, r6
	bl	subghz_setting_get_frequency_count
	mov	r9, r5
	mov	r10, r0
	mov	r8, r5
.L23:
	cmp	r8, r10
	bne	.L26
	cmp	r9, #0
	bne	.L34
	cmp	r8, #0
	beq	.L28
	mov	r1, r9
	mov	r0, r6
	bl	subghz_setting_get_frequency
	mov	r7, r0
.L28:
	ldr	r3, [r4, #152]
	str	r7, [r3]
.L24:
	ldr	r1, [r4, #152]
	ldrb	r3, [r4, #216]	@ zero_extendqisi2
	ldrb	r2, [r1, #4]	@ zero_extendqisi2
	ldr	r0, [r4, #8]
	ldr	r1, [r1]
	bl	subghz_txrx_set_preset_internal
	bl	subghz_history_alloc
	movs	r1, #0
	str	r0, [r4, #196]
	mov	r0, r4
	bl	subghz_rx_key_state_set
	ldr	r3, [r4, #152]
	ldrb	r2, [r3, #40]	@ zero_extendqisi2
	strb	r2, [r4, #159]
	ldr	r2, [r3, #20]
	strb	r2, [r4, #158]
	ldr	r2, [r3, #24]
	strh	r2, [r4, #156]	@ movhi
	ldrb	r3, [r3, #56]	@ zero_extendqisi2
	b	.L22
.L26:
	mov	r1, r8
	mov	r0, r6
	bl	subghz_setting_get_frequency
	cmp	r7, r0
	beq	.L24
	cmp	r0, fp
	it	eq
	moveq	r9, #1
	add	r8, r8, #1
	b	.L23
.L34:
	ldr	r7, .L44+36
	b	.L28
.L30:
	ldr	r2, .L44+40
	str	r2, [r3, #28]	@ float
	b	.L29
.L45:
	.align	2
.L44:
	.word	.LC0
	.word	subghz_scene_handlers
	.word	subghz_custom_event_callback
	.word	subghz_back_event_callback
	.word	subghz_tick_event_callback
	.word	.LC1
	.word	.LC2
	.word	subghz_save_to_file
	.word	0
	.word	433920000
	.word	-1027997696
	.word	presets.0
	.word	.LC3
	.size	subghz_alloc, .-subghz_alloc
	.section	.text.subghz_free,"ax",%progbits
	.align	1
	.global	subghz_free
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_free, %function
subghz_free:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, lr}
	mov	r4, r0
	ldr	r0, [r0, #220]
	mov	r5, r1
	cbz	r0, .L47
	movs	r2, #0
	mov	r1, r2
	bl	rpc_system_app_set_callback
	ldr	r0, [r4, #220]
	bl	rpc_system_app_send_exited
	mov	r0, r4
	bl	subghz_blink_stop
	movs	r3, #0
	str	r3, [r4, #220]
.L47:
	ldr	r0, [r4, #8]
	bl	subghz_txrx_speaker_off
	ldr	r0, [r4, #8]
	bl	subghz_txrx_stop
	ldr	r0, [r4, #8]
	bl	subghz_txrx_sleep
	cbnz	r5, .L48
	movs	r1, #1
	ldr	r0, [r4, #16]
	bl	view_dispatcher_remove_view
	ldr	r0, [r4, #120]
	bl	subghz_view_receiver_free
	movs	r1, #3
	ldr	r0, [r4, #16]
	bl	view_dispatcher_remove_view
	ldr	r0, [r4, #28]
	bl	text_input_free
	movs	r1, #4
	ldr	r0, [r4, #16]
	bl	view_dispatcher_remove_view
	ldr	r0, [r4, #32]
	bl	byte_input_free
	ldr	r0, [r4, #16]
	movs	r1, #5
	bl	view_dispatcher_remove_view
	ldr	r0, [r4, #36]
	bl	widget_free
.L48:
	ldr	r0, .L59
	bl	furi_record_close
	ldr	r0, [r4, #16]
	movs	r1, #6
	bl	view_dispatcher_remove_view
	ldr	r0, [r4, #124]
	bl	subghz_view_transmitter_free
	cmp	r5, #0
	beq	.L49
	ldr	r0, [r4, #16]
	movs	r1, #9
	bl	view_dispatcher_remove_view
	ldr	r0, [r4, #136]
	bl	subghz_read_raw_free
.L50:
	movs	r1, #2
	ldr	r0, [r4, #16]
	bl	view_dispatcher_remove_view
	ldr	r0, [r4, #24]
	bl	popup_free
	ldr	r0, [r4, #12]
	bl	scene_manager_free
	ldr	r0, [r4, #16]
	bl	view_dispatcher_free
	ldr	r0, .L59+4
	bl	furi_record_close
	movs	r3, #0
	ldr	r0, [r4, #188]
	str	r3, [r4]
	bl	subghz_threshold_rssi_free
	cbnz	r5, .L51
	ldr	r0, [r4, #196]
	bl	subghz_history_free
.L51:
	ldr	r0, [r4, #8]
	bl	subghz_txrx_free
	ldr	r0, [r4, #160]
	bl	furi_string_free
	ldr	r0, .L59+8
	bl	furi_record_close
	movs	r3, #0
	ldr	r0, [r4, #44]
	str	r3, [r4, #4]
	bl	furi_string_free
	ldr	r0, [r4, #48]
	bl	furi_string_free
	ldr	r0, [r4, #200]
	cbz	r0, .L52
	bl	subghz_gps_plugin_deinit
.L52:
	ldr	r0, [r4, #152]
	bl	subghz_last_settings_free
	mov	r0, r4
	pop	{r3, r4, r5, lr}
	b	free
.L49:
	ldr	r0, [r4, #16]
	movs	r1, #7
	bl	view_dispatcher_remove_view
	ldr	r0, [r4, #128]
	bl	variable_item_list_free
	ldr	r0, [r4, #16]
	movs	r1, #8
	bl	view_dispatcher_remove_view
	ldr	r0, [r4, #132]
	bl	subghz_frequency_analyzer_free
	ldr	r0, [r4, #16]
	movs	r1, #9
	bl	view_dispatcher_remove_view
	ldr	r0, [r4, #136]
	bl	subghz_read_raw_free
	ldr	r0, [r4, #16]
	mov	r1, r5
	bl	view_dispatcher_remove_view
	ldr	r0, [r4, #20]
	bl	submenu_free
	b	.L50
.L60:
	.align	2
.L59:
	.word	.LC2
	.word	.LC0
	.word	.LC1
	.size	subghz_free, .-subghz_free
	.section	.rodata.subghz_app.str1.1,"aMS",%progbits,1
.LC4:
	.ascii	"AddManually\000"
.LC5:
	.ascii	"AddManuallyAdvanced\000"
.LC6:
	.ascii	"RPC %lX\000"
.LC7:
	.ascii	"/ext/subghz\000"
.LC8:
	.ascii	"No SD card or\012database found.\012Some app functi"
	.ascii	"on\012may be reduced.\000"
	.section	.text.subghz_app,"ax",%progbits
	.align	1
	.global	subghz_app
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_app, %function
subghz_app:
	@ args = 0, pretend = 0, frame = 16
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, lr}
	sub	sp, sp, #20
	mov	r5, r0
	str	r0, [sp, #4]
	cbz	r0, .L62
	ldr	r1, .L95
	bl	strcmp
	cmp	r0, #0
	bne	.L63
	str	r0, [sp, #4]
	movs	r5, #12
.L62:
	ldr	r3, [sp, #4]
	cmp	r3, #0
	beq	.L64
	ldrb	r3, [r3]	@ zero_extendqisi2
	cmp	r3, #0
	beq	.L64
	movs	r0, #1
	bl	subghz_alloc
	movs	r7, #1
	mov	r4, r0
.L93:
	strb	r7, [r4, #140]
	add	r0, sp, #4
	bl	process_favorite_launch
	mov	r6, r0
	cbz	r0, .L66
	ldr	r3, .L95+4
	ldr	r6, [r3, #64]
	subs	r6, r6, #0
	it	ne
	movne	r6, #1
.L66:
	ldr	r0, [sp, #4]
	cmp	r0, #0
	beq	.L67
	ldrb	r3, [r0]	@ zero_extendqisi2
	cmp	r3, #0
	beq	.L67
	ldr	r1, .L95+8
	movs	r5, #0
	add	r2, sp, #12
	str	r5, [sp, #12]
	bl	sscanf
	cmp	r0, #1
	bne	.L68
	ldr	r0, [sp, #12]
	ldr	r1, .L95+12
	str	r0, [r4, #220]
	mov	r2, r4
	bl	rpc_system_app_set_callback
	ldr	r0, [r4, #220]
	bl	rpc_system_app_send_started
	ldr	r1, [r4]
	ldr	r0, [r4, #16]
	mov	r2, r5
	bl	view_dispatcher_attach_to_gui
	movs	r1, #16
.L94:
	ldr	r0, [r4, #12]
	bl	scene_manager_next_scene
	b	.L72
.L63:
	ldr	r1, .L95+16
	mov	r0, r5
	bl	strcmp
	cbnz	r0, .L76
	str	r0, [sp, #4]
	movs	r5, #13
	b	.L62
.L76:
	movs	r5, #0
	b	.L62
.L64:
	movs	r0, #0
	bl	subghz_alloc
	movs	r7, #0
	mov	r4, r0
	b	.L93
.L68:
	ldr	r1, [r4]
	ldr	r0, [r4, #16]
	movs	r2, #2
	bl	view_dispatcher_attach_to_gui
	ldr	r1, [sp, #4]
	movs	r2, #1
	mov	r0, r4
	bl	subghz_key_load
	cbz	r0, .L70
	ldr	r1, [sp, #4]
	ldr	r0, [r4, #44]
	bl	furi_string_set_str
	strb	r6, [r4, #209]
	mov	r0, r4
	bl	subghz_get_load_type_file
	cmp	r0, #2
	bne	.L71
	movs	r1, #7
	mov	r0, r4
	bl	subghz_rx_key_state_set
	movs	r1, #11
	b	.L94
.L71:
	movs	r1, #5
	b	.L94
.L70:
	ldr	r0, [r4, #12]
	bl	scene_manager_stop
	ldr	r0, [r4, #16]
	bl	view_dispatcher_stop
.L72:
	bl	furi_hal_power_suppress_charge_enter
	ldr	r0, [r4, #16]
	bl	view_dispatcher_run
	ldr	r0, [r4, #212]
	cbz	r0, .L74
	bl	furi_timer_stop
	ldr	r0, [r4, #212]
	bl	furi_timer_free
.L74:
	bl	furi_hal_power_suppress_charge_exit
	mov	r0, r4
	mov	r1, r7
	bl	subghz_free
	movs	r0, #0
	add	sp, sp, #20
	@ sp needed
	pop	{r4, r5, r6, r7, pc}
.L67:
	movs	r2, #2
	ldr	r1, [r4]
	ldr	r0, [r4, #16]
	bl	view_dispatcher_attach_to_gui
	ldr	r1, .L95+20
	ldr	r0, [r4, #44]
	bl	furi_string_set_str
	ldr	r0, [r4, #12]
	mov	r2, r5
	movs	r1, #0
	bl	scene_manager_set_scene_state
	ldr	r0, [r4, #8]
	bl	subghz_txrx_is_database_loaded
	cbz	r0, .L73
	movs	r1, #0
	b	.L94
.L73:
	ldr	r0, [r4, #12]
	movs	r2, #1
	movs	r1, #21
	bl	scene_manager_set_scene_state
	ldr	r1, .L95+24
	ldr	r0, [r4, #160]
	bl	furi_string_set_str
	movs	r1, #21
	b	.L94
.L96:
	.align	2
.L95:
	.word	.LC4
	.word	momentum_settings
	.word	.LC6
	.word	subghz_rpc_command_callback
	.word	.LC5
	.word	.LC7
	.word	.LC8
	.size	subghz_app, .-subghz_app
	.section	.rodata.str1.1,"aMS",%progbits,1
.LC9:
	.ascii	"FM95\000"
.LC10:
	.ascii	"02 0D 0B 06 08 32 07 04 14 00 13 02 12 04 11 83 10 "
	.ascii	"67 15 24 18 18 19 16 1D 91 1C 00 1B 07 20 FB 22 10 "
	.ascii	"21 56 00 00 C0 00 00 00 00 00 00 00\000"
.LC11:
	.ascii	"FM15k\000"
.LC12:
	.ascii	"02 0D 03 47 08 32 0B 06 15 32 14 00 13 00 12 00 11 "
	.ascii	"32 10 A7 18 18 19 1D 1D 92 1C 00 1B 04 20 FB 22 17 "
	.ascii	"21 B6 00 00 00 12 0E 34 60 C5 C1 C0\000"
.LC13:
	.ascii	"Pagers\000"
.LC14:
	.ascii	"02 0D 07 04 08 32 0B 06 10 64 11 93 12 0C 13 02 14 "
	.ascii	"00 15 15 18 18 19 16 1B 07 1C 00 1D 91 20 FB 21 56 "
	.ascii	"22 10 00 00 C0 00 00 00 00 00 00 00\000"
	.section	.rodata.presets.0,"a"
	.align	2
	.type	presets.0, %object
	.size	presets.0, 24
presets.0:
	.word	.LC9
	.word	.LC10
	.word	.LC11
	.word	.LC12
	.word	.LC13
	.word	.LC14
