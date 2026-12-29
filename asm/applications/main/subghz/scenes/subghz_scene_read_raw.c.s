@ Main firmware build of applications/main/subghz/scenes/subghz_scene_read_raw.c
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
	.file	"subghz_scene_read_raw.c"
	.text
	.section	.text.subghz_scene_read_raw_callback,"ax",%progbits
	.align	1
	.global	subghz_scene_read_raw_callback
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_scene_read_raw_callback, %function
subghz_scene_read_raw_callback:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	mov	r3, r1
	mov	r1, r0
	ldr	r0, [r3, #16]
	b	view_dispatcher_send_custom_event
	.size	subghz_scene_read_raw_callback, .-subghz_scene_read_raw_callback
	.section	.text.subghz_scene_read_raw_callback_end_tx,"ax",%progbits
	.align	1
	.global	subghz_scene_read_raw_callback_end_tx
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_scene_read_raw_callback_end_tx, %function
subghz_scene_read_raw_callback_end_tx:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	ldr	r0, [r0, #16]
	movs	r1, #143
	b	view_dispatcher_send_custom_event
	.size	subghz_scene_read_raw_callback_end_tx, .-subghz_scene_read_raw_callback_end_tx
	.section	.rodata.subghz_scene_read_raw_update_filename.str1.1,"aMS",%progbits,1
@ Furi log format
.LC0:
	.ascii	"Rewind error\000"
.LC1:
	.ascii	"SubGhzSceneReadRAW\000"
.LC2:
	.ascii	"File_name\000"
@ Furi log format
.LC3:
	.ascii	"Missing File_name\000"
	.section	.text.subghz_scene_read_raw_update_filename,"ax",%progbits
	.align	1
	.global	subghz_scene_read_raw_update_filename
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_scene_read_raw_update_filename, %function
subghz_scene_read_raw_update_filename:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, lr}
	mov	r6, r0
	bl	furi_string_alloc
	mov	r5, r0
	ldr	r0, [r6, #8]
	bl	subghz_txrx_get_fff_data
	mov	r4, r0
	bl	flipper_format_rewind
	cbnz	r0, .L4
	ldr	r2, .L9
.L8:
	ldr	r1, .L9+4
	movs	r0, #2
	bl	furi_log_print_format
	movs	r4, #0
.L7:
	mov	r0, r5
	bl	furi_string_free
	mov	r0, r4
	pop	{r4, r5, r6, pc}
.L4:
	mov	r0, r4
	ldr	r1, .L9+8
	mov	r2, r5
	bl	flipper_format_read_string
	mov	r4, r0
	cbnz	r0, .L6
	ldr	r2, .L9+12
	b	.L8
.L6:
	ldr	r0, [r6, #44]
	mov	r1, r5
	bl	furi_string_set
	b	.L7
.L10:
	.align	2
.L9:
	.word	.LC0
	.word	.LC1
	.word	.LC2
	.word	.LC3
	.size	subghz_scene_read_raw_update_filename, .-subghz_scene_read_raw_update_filename
	.section	.rodata.subghz_scene_read_raw_on_enter.str1.1,"aMS",%progbits,1
.LC4:
	.ascii	"\000"
.LC5:
	.ascii	"RAW\000"
	.section	.text.subghz_scene_read_raw_on_enter,"ax",%progbits
	.align	1
	.global	subghz_scene_read_raw_on_enter
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_scene_read_raw_on_enter, %function
subghz_scene_read_raw_on_enter:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, r6, r7, r8, r9, lr}
	vpush.64	{d8}
	mov	r4, r0
	bl	furi_string_alloc
	mov	r5, r0
	ldr	r0, [r4, #188]
	bl	subghz_threshold_rssi_get
	mov	r0, r4
	vmov.f32	s16, s0
	bl	subghz_rx_key_state_get
	cmp	r0, #8
	bhi	.L12
	cmp	r0, #6
	bhi	.L13
	cmp	r0, #3
	beq	.L14
.L15:
	ldr	r2, .L32
	vmov.f32	s0, s16
	movs	r1, #0
	b	.L29
.L12:
	cmp	r0, #9
	bne	.L15
	movs	r2, #1
	mov	r1, r5
	ldr	r0, [r4, #44]
	bl	path_extract_filename
	mov	r0, r5
	ldr	r6, [r4, #136]
	bl	furi_string_get_cstr
	vmov.f32	s0, s16
	mov	r2, r0
	movs	r1, #8
	b	.L31
.L14:
	ldr	r2, .L32
	vmov.f32	s0, s16
	movs	r1, #1
.L29:
	ldr	r0, [r4, #136]
	b	.L30
.L13:
	movs	r2, #1
	mov	r1, r5
	ldr	r0, [r4, #44]
	bl	path_extract_filename
	mov	r0, r5
	ldr	r6, [r4, #136]
	bl	furi_string_get_cstr
	vmov.f32	s0, s16
	mov	r2, r0
	movs	r1, #6
.L31:
	mov	r0, r6
.L30:
	bl	subghz_read_raw_set_status
	mov	r0, r4
	bl	subghz_rx_key_state_get
	cmp	r0, #3
	beq	.L19
	mov	r0, r4
	bl	subghz_rx_key_state_get
	cmp	r0, #7
	beq	.L19
	mov	r0, r4
	movs	r1, #0
	bl	subghz_rx_key_state_set
	mov	r0, r5
	bl	furi_string_empty
	cbz	r0, .L19
	ldr	r1, [r4, #152]
	ldr	r0, [r4, #8]
	ldrb	r3, [r1, #56]	@ zero_extendqisi2
	ldrb	r2, [r1, #4]	@ zero_extendqisi2
	ldr	r1, [r1]
	bl	subghz_txrx_set_preset_internal
.L19:
	bl	furi_string_alloc
	mov	r7, r0
	bl	furi_string_alloc
	movs	r3, #1
	mov	r2, r0
	mov	r6, r0
	mov	r1, r7
	ldr	r0, [r4, #8]
	bl	subghz_txrx_get_frequency_and_modulation
	mov	r0, r7
	ldr	r9, [r4, #136]
	bl	furi_string_get_cstr
	mov	r8, r0
	mov	r0, r6
	bl	furi_string_get_cstr
	mov	r1, r8
	mov	r2, r0
	mov	r0, r9
	bl	subghz_read_raw_add_data_statusbar
	mov	r0, r7
	bl	furi_string_free
	mov	r0, r6
	bl	furi_string_free
	ldr	r0, [r4, #8]
	ldr	r6, [r4, #136]
	bl	subghz_txrx_radio_device_get
	mov	r1, r0
	mov	r0, r6
	bl	subghz_read_raw_set_radio_device_type
	ldr	r1, .L32+4
	ldr	r0, [r4, #136]
	mov	r2, r4
	bl	subghz_read_raw_set_callback
	ldr	r1, .L32+8
	ldr	r0, [r4, #8]
	bl	subghz_txrx_load_decoder_by_name_protocol
	cbnz	r0, .L21
	mov	ip, #2
	.syntax unified
	sukima235:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L21:
	movs	r1, #1
	ldr	r0, [r4, #8]
	bl	subghz_txrx_receiver_set_filter
	mov	r0, r5
	bl	furi_string_free
	ldr	r0, [r4, #16]
	movs	r1, #9
	bl	view_dispatcher_switch_to_view
	ldrb	r3, [r4, #209]	@ zero_extendqisi2
	cbz	r3, .L11
	vldm	sp!, {d8}
	ldr	r0, [r4, #12]
	movs	r1, #142
	pop	{r3, r4, r5, r6, r7, r8, r9, lr}
	b	scene_manager_handle_custom_event
.L11:
	vldm	sp!, {d8}
	pop	{r3, r4, r5, r6, r7, r8, r9, pc}
.L33:
	.align	2
.L32:
	.word	.LC4
	.word	subghz_scene_read_raw_callback
	.word	.LC5
	.size	subghz_scene_read_raw_on_enter, .-subghz_scene_read_raw_on_enter
	.section	.rodata.subghz_scene_read_raw_on_event.str1.1,"aMS",%progbits,1
.LC6:
	.ascii	"SubGhz: RAW file name update error.\000"
.LC7:
	.ascii	"RAW_\000"
.LC8:
	.ascii	"/ext/subghz\000"
.LC9:
	.ascii	"%s/%s%s\000"
.LC10:
	.ascii	".sub\000"
.LC11:
	.ascii	"Function requires\012an SD card.\000"
	.section	.text.subghz_scene_read_raw_on_event,"ax",%progbits
	.align	1
	.global	subghz_scene_read_raw_on_event
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_scene_read_raw_on_event, %function
subghz_scene_read_raw_on_event:
	@ args = 0, pretend = 0, frame = 32
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, r8, lr}
	sub	sp, sp, #40
	add	r3, sp, #8
	stm	r3, {r1, r2}
	mov	r4, r0
	ldr	r0, [r0, #8]
	ldrb	r6, [sp, #8]	@ zero_extendqisi2
	bl	subghz_txrx_get_decoder
	mov	r5, r0
	cmp	r6, #0
	bne	.L35
	ldr	r3, [sp, #12]
	subs	r3, r3, #137
	cmp	r3, #9
	bhi	.L36
	tbh	[pc, r3, lsl #1]
.L38:
	.2byte	(.L47-.L38)/2
	.2byte	(.L46-.L38)/2
	.2byte	(.L45-.L38)/2
	.2byte	(.L44-.L38)/2
	.2byte	(.L43-.L38)/2
	.2byte	(.L42-.L38)/2
	.2byte	(.L41-.L38)/2
	.2byte	(.L40-.L38)/2
	.2byte	(.L39-.L38)/2
	.2byte	(.L37-.L38)/2
	.p2align 1
.L47:
	ldr	r0, [r4, #8]
	bl	subghz_txrx_stop
	mov	r0, r5
	bl	subghz_protocol_raw_save_to_file_stop
	movs	r3, #1
	strb	r3, [r4, #116]
	mov	r0, r4
	bl	subghz_rx_key_state_get
	cmp	r0, #5
	bne	.L48
.L51:
	mov	r0, r4
	movs	r1, #6
	bl	subghz_rx_key_state_set
	mov	r0, r4
	bl	subghz_scene_read_raw_update_filename
	cbnz	r0, .L49
	ldr	r0, [r4, #48]
	bl	furi_string_reset
	b	.L122
.L48:
	mov	r0, r4
	bl	subghz_rx_key_state_get
	cmp	r0, #3
	beq	.L51
	ldrb	r3, [r4, #140]	@ zero_extendqisi2
	ldr	r0, [r4, #8]
	cbz	r3, .L55
	movs	r1, #0
.L115:
	bl	subghz_txrx_set_default_preset
	movs	r1, #4
	ldr	r0, [r4, #12]
	bl	scene_manager_search_and_switch_to_previous_scene
	mov	r1, r0
	cmp	r0, #0
	beq	.L126
.L54:
	movs	r0, #1
.L58:
	add	sp, sp, #40
	@ sp needed
	pop	{r4, r5, r6, r7, r8, pc}
.L49:
	ldrd	r1, r0, [r4, #44]
	bl	furi_string_set
.L122:
	movs	r1, #15
	b	.L117
.L55:
	ldr	r3, [r4, #152]
	ldr	r1, [r3]
	b	.L115
.L39:
	ldr	r0, [r4, #8]
	bl	subghz_txrx_stop
	movs	r3, #1
.L119:
	strb	r3, [r4, #116]
	b	.L54
.L44:
	movs	r1, #11
	ldr	r0, [r4, #12]
	movs	r2, #1
	bl	scene_manager_set_scene_state
	movs	r1, #2
.L117:
	ldr	r0, [r4, #12]
	bl	scene_manager_next_scene
	b	.L54
.L43:
	mov	r0, r4
	bl	subghz_rx_key_state_get
	cmp	r0, #5
	bne	.L60
.L63:
	mov	r0, r4
	bl	subghz_scene_read_raw_update_filename
	cbz	r0, .L64
	ldrd	r1, r0, [r4, #44]
	bl	furi_string_set
	mov	r0, r4
	bl	subghz_delete_file
	b	.L64
.L60:
	mov	r0, r4
	bl	subghz_rx_key_state_get
	cmp	r0, #3
	beq	.L63
.L64:
	mov	r0, r4
	movs	r1, #0
	bl	subghz_rx_key_state_set
	ldr	r1, .L127
	ldr	r0, [r4, #4]
	bl	notification_message
	b	.L54
.L37:
	mov	r0, r4
	bl	subghz_file_available
	mov	r1, r0
	cbz	r0, .L65
	mov	r0, r4
	bl	subghz_scene_read_raw_update_filename
	cbz	r0, .L66
	ldr	r0, [r4, #12]
	movs	r2, #1
	movs	r1, #11
	bl	scene_manager_set_scene_state
	mov	r0, r4
	bl	subghz_rx_key_state_get
	cmp	r0, #7
	beq	.L67
	movs	r1, #8
	mov	r0, r4
	bl	subghz_rx_key_state_set
.L67:
	movs	r1, #12
	b	.L117
.L66:
	ldr	ip, .L127+44
	.syntax unified
	sukima470:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L65:
	ldr	r0, [r4, #12]
	bl	scene_manager_search_and_switch_to_previous_scene
	cbnz	r0, .L36
	ldr	r0, [r4, #12]
	bl	scene_manager_stop
	ldr	r0, [r4, #16]
	bl	view_dispatcher_stop
.L36:
	movs	r0, #0
	b	.L58
.L42:
	mov	r0, r4
	bl	subghz_file_available
	cmp	r0, #0
	beq	.L80
	mov	r0, r4
	bl	subghz_scene_read_raw_update_filename
	cmp	r0, #0
	beq	.L80
	movs	r5, #1
	ldr	r0, [r4, #8]
	strb	r5, [r4, #116]
	bl	subghz_txrx_get_fff_data
	mov	r1, r0
	mov	r0, r4
	bl	subghz_tx_start
	cbnz	r0, .L70
	movs	r1, #3
	mov	r0, r4
	bl	subghz_rx_key_state_set
	ldr	r6, [r4, #136]
	ldr	r0, [r4, #188]
	bl	subghz_threshold_rssi_get
	ldr	r2, .L127+4
	mov	r1, r5
	mov	r0, r6
	bl	subghz_read_raw_set_status
	b	.L54
.L70:
	movs	r1, #4
	ldr	r0, [r4, #12]
	bl	scene_manager_has_previous_scene
	mov	r1, r0
	cbz	r0, .L71
.L73:
	movs	r0, #4
	bl	dolphin_deed
.L72:
	ldr	r1, .L127+8
	ldr	r0, [r4, #8]
	mov	r2, r4
	bl	subghz_txrx_set_raw_file_encoder_worker_callback_end
	movs	r3, #2
	b	.L119
.L71:
	ldr	r0, [r4, #12]
	bl	scene_manager_has_previous_scene
	cmp	r0, #0
	beq	.L73
	b	.L72
.L41:
	movs	r3, #1
	strb	r3, [r4, #116]
	ldr	r0, [r4, #8]
	bl	subghz_txrx_stop
	ldr	r0, [r4, #136]
	bl	subghz_read_raw_stop_send
	ldrb	r3, [r4, #209]	@ zero_extendqisi2
	cmp	r3, #0
	beq	.L54
.L74:
	ldr	r0, [r4, #12]
	bl	scene_manager_handle_back_event
	cmp	r0, #0
	bne	.L74
.L120:
	ldr	r0, [r4, #16]
	bl	view_dispatcher_stop
	b	.L54
.L46:
	ldr	r0, [r4, #8]
	bl	subghz_txrx_stop
	mov	r0, r5
	bl	subghz_protocol_raw_get_sample_write
	mov	r6, r0
	mov	r0, r5
	bl	subghz_protocol_raw_save_to_file_stop
	bl	furi_string_alloc
	ldr	r3, .L127+12
	ldr	r2, .L127+16
	ldr	r1, .L127+20
	str	r3, [sp]
	ldr	r3, .L127+24
	mov	r5, r0
	bl	furi_string_printf
	ldr	r0, [r4, #8]
	bl	subghz_txrx_get_fff_data
	mov	r7, r0
	mov	r0, r5
	bl	furi_string_get_cstr
	mov	r8, r0
	ldr	r0, [r4, #8]
	bl	subghz_txrx_radio_device_get_name
	mov	r1, r8
	mov	r2, r0
	mov	r0, r7
	bl	subghz_protocol_raw_gen_fff_data
	mov	r0, r5
	bl	furi_string_free
	cbz	r6, .L75
	ldr	r1, .L127+28
.L123:
	ldr	r0, [r4, #4]
	bl	notification_message
	movs	r3, #1
.L118:
	strb	r3, [r4, #116]
	movs	r1, #5
	mov	r0, r4
	bl	subghz_rx_key_state_set
	b	.L54
.L75:
	ldr	r1, .L127
	b	.L123
.L45:
	mov	r0, r4
	bl	subghz_rx_key_state_get
	cmp	r0, #0
	bne	.L122
	ldr	r1, [r4, #8]
	add	r0, sp, #16
	bl	subghz_txrx_get_preset
	ldr	r1, .L127+24
	add	r2, sp, #16
	mov	r0, r5
	bl	subghz_protocol_raw_save_to_file_init
	cbz	r0, .L78
	movs	r0, #2
	bl	dolphin_deed
	ldr	r0, [r4, #8]
	bl	subghz_txrx_rx_start
	movs	r3, #3
	b	.L118
.L78:
	ldr	r1, .L127+32
	ldr	r0, [r4, #160]
	bl	furi_string_set_str
	movs	r1, #21
	b	.L117
.L40:
	mov	r0, r4
	bl	subghz_file_available
	cbz	r0, .L80
	mov	r0, r4
	bl	subghz_scene_read_raw_update_filename
	cbz	r0, .L80
	ldr	r0, [r4, #12]
	movs	r2, #2
	movs	r1, #11
	bl	scene_manager_set_scene_state
	movs	r1, #3
	mov	r0, r4
	bl	subghz_rx_key_state_set
	movs	r1, #19
	b	.L117
.L80:
	movs	r1, #0
.L126:
	ldr	r0, [r4, #12]
	bl	scene_manager_search_and_switch_to_previous_scene
	cmp	r0, #0
	bne	.L54
	ldr	r0, [r4, #12]
	bl	scene_manager_stop
	b	.L120
.L35:
	cmp	r6, #2
	bne	.L36
	ldrb	r3, [r4, #116]	@ zero_extendqisi2
	cmp	r3, #2
	beq	.L82
	cmp	r3, #3
	bne	.L36
	ldr	r1, .L127+36
	ldr	r0, [r4, #4]
	bl	notification_message
	mov	r0, r5
	ldr	r6, [r4, #136]
	bl	subghz_protocol_raw_get_sample_write
	mov	r1, r0
	mov	r0, r6
	bl	subghz_read_raw_update_sample_write
	ldr	r6, [r4, #188]
	ldr	r0, [r4, #8]
	bl	subghz_txrx_radio_device_get_rssi
	mov	r1, r6
	add	r0, sp, #16
	bl	subghz_threshold_get_rssi_data
	ldrb	r6, [sp, #20]	@ zero_extendqisi2
	ldr	r0, [r4, #136]
	vldr.32	s0, [sp, #16]
	mov	r1, r6
	bl	subghz_read_raw_add_data_rssi
	eor	r1, r6, #1
	mov	r0, r5
	bl	subghz_protocol_raw_save_to_file_pause
	b	.L36
.L82:
	ldr	r0, [r4, #4]
	ldr	r1, .L127+40
	bl	notification_message
	ldr	r0, [r4, #136]
	bl	subghz_read_raw_update_sin
	b	.L36
.L128:
	.align	2
.L127:
	.word	sequence_reset_rgb
	.word	.LC4
	.word	subghz_scene_read_raw_callback_end_tx
	.word	.LC10
	.word	.LC8
	.word	.LC9
	.word	.LC7
	.word	sequence_set_green_255
	.word	.LC11
	.word	sequence_blink_cyan_10
	.word	sequence_blink_magenta_10
	.word	.LC6
	.size	subghz_scene_read_raw_on_event, .-subghz_scene_read_raw_on_event
	.section	.text.subghz_scene_read_raw_on_exit,"ax",%progbits
	.align	1
	.global	subghz_scene_read_raw_on_exit
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_scene_read_raw_on_exit, %function
subghz_scene_read_raw_on_exit:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	mov	r4, r0
	ldr	r0, [r0, #8]
	bl	subghz_txrx_stop
	movs	r3, #1
	ldr	r0, [r4, #4]
	ldr	r1, .L130
	strb	r3, [r4, #116]
	bl	notification_message
	ldrh	r1, [r4, #156]
	ldr	r0, [r4, #8]
	pop	{r4, lr}
	b	subghz_txrx_receiver_set_filter
.L131:
	.align	2
.L130:
	.word	sequence_reset_rgb
	.size	subghz_scene_read_raw_on_exit, .-subghz_scene_read_raw_on_exit
