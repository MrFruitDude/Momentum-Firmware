@ Main firmware build of applications/main/subghz/scenes/subghz_scene_receiver.c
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
	.file	"subghz_scene_receiver.c"
	.text
	.section	.text.subghz_scene_receiver_callback,"ax",%progbits
	.align	1
	.global	subghz_scene_receiver_callback
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_scene_receiver_callback, %function
subghz_scene_receiver_callback:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	mov	r3, r1
	mov	r1, r0
	ldr	r0, [r3, #16]
	b	view_dispatcher_send_custom_event
	.size	subghz_scene_receiver_callback, .-subghz_scene_receiver_callback
	.section	.text.repeater_stop_callback,"ax",%progbits
	.align	1
	.global	repeater_stop_callback
	.syntax unified
	.thumb
	.thumb_func
	.type	repeater_stop_callback, %function
repeater_stop_callback:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	ldr	r0, [r0, #12]
	movs	r1, #154
	b	scene_manager_handle_custom_event
	.size	repeater_stop_callback, .-repeater_stop_callback
	.section	.rodata.subghz_scene_receiver_update_statusbar.str1.1,"aMS",%progbits,1
.LC0:
	.ascii	"Int\000"
.LC1:
	.ascii	"Ext\000"
.LC2:
	.ascii	"%s        Mod: %s\000"
.LC3:
	.ascii	"\000"
	.section	.text.subghz_scene_receiver_update_statusbar,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_scene_receiver_update_statusbar, %function
subghz_scene_receiver_update_statusbar:
	@ args = 0, pretend = 0, frame = 8
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, r8, r9, r10, fp, lr}
	mov	r4, r0
	sub	sp, sp, #28
	bl	furi_string_alloc
	ldr	r5, [r4, #200]
	mov	r6, r0
	cmp	r5, #0
	beq	.L4
	bl	furi_hal_rtc_get_timestamp
	ldr	r3, [r4, #152]
	ands	r5, r0, #1
	ldrb	r2, [r3, #32]	@ zero_extendqisi2
	ldr	r0, [r4, #196]
	beq	.L13
	ldr	r3, [r4, #200]
	ldrb	r3, [r3, #1052]	@ zero_extendqisi2
	movs	r5, #1
.L6:
	str	r3, [sp]
	mov	r1, r6
	mov	r3, r5
	bl	subghz_history_get_text_space_left
	mov	r9, r0
	cmp	r0, #0
	bne	.L7
	bl	furi_string_alloc
	mov	r8, r0
	bl	furi_string_alloc
	mov	r7, r0
	ldr	r0, [r4, #196]
	bl	subghz_history_get_last_index
	cmp	r0, #0
	beq	.L8
	ldr	r0, [r4, #8]
	mov	r3, r9
	mov	r2, r7
	mov	r1, r8
	bl	subghz_txrx_get_frequency_and_modulation
.L9:
	mov	r0, r8
	ldr	fp, [r4, #120]
	bl	furi_string_get_cstr
	mov	r9, r0
	mov	r0, r7
	bl	furi_string_get_cstr
	mov	r10, r0
	mov	r0, r6
	bl	furi_string_get_cstr
	str	r0, [sp, #20]
	ldr	r0, [r4, #8]
	bl	subghz_txrx_hopper_get_state
	ldrb	r2, [r4, #204]	@ zero_extendqisi2
	ldr	r3, [sp, #20]
	strd	r5, r2, [sp, #8]
	ldrh	r2, [r4, #156]
	subs	r0, r0, #0
	it	ne
	movne	r0, #1
	ubfx	r2, r2, #10, #1
	str	r2, [sp, #4]
	str	r0, [sp]
	mov	r2, r10
	mov	r1, r9
	mov	r0, fp
	bl	subghz_view_receiver_add_data_statusbar
	mov	r0, r8
	bl	furi_string_free
	mov	r0, r7
	bl	furi_string_free
.L11:
	mov	r0, r6
	bl	furi_string_free
	ldr	r0, [r4, #8]
	ldr	r5, [r4, #120]
	bl	subghz_txrx_radio_device_get
	mov	r1, r0
	mov	r0, r5
	add	sp, sp, #28
	@ sp needed
	pop	{r4, r5, r6, r7, r8, r9, r10, fp, lr}
	b	subghz_view_receiver_set_radio_device_type
.L4:
	ldr	r3, [r4, #152]
	ldr	r0, [r4, #196]
	ldrb	r2, [r3, #32]	@ zero_extendqisi2
.L13:
	mov	r3, r5
	b	.L6
.L8:
	bl	furi_string_alloc
	mov	r1, r8
	mov	r9, r0
	mov	r2, r0
	movs	r3, #1
	ldr	r0, [r4, #8]
	bl	subghz_txrx_get_frequency_and_modulation
	ldr	r0, [r4, #8]
	bl	subghz_txrx_radio_device_get
	ldr	r2, .L14
	ldr	r3, .L14+4
	cmp	r0, #1
	ite	ne
	movne	r10, r2
	moveq	r10, r3
	mov	r0, r9
	bl	furi_string_get_cstr
	ldr	r1, .L14+8
	mov	r3, r0
	mov	r2, r10
	mov	r0, r7
	bl	furi_string_printf
	mov	r0, r9
	bl	furi_string_free
	b	.L9
.L7:
	mov	r0, r6
	ldr	r8, [r4, #120]
	bl	furi_string_get_cstr
	mov	r7, r0
	ldr	r0, [r4, #8]
	bl	subghz_txrx_hopper_get_state
	ldrb	r3, [r4, #204]	@ zero_extendqisi2
	ldr	r2, .L14+12
	strd	r5, r3, [sp, #8]
	ldrh	r3, [r4, #156]
	subs	r0, r0, #0
	it	ne
	movne	r0, #1
	ubfx	r3, r3, #10, #1
	str	r3, [sp, #4]
	str	r0, [sp]
	mov	r3, r7
	mov	r1, r2
	mov	r0, r8
	bl	subghz_view_receiver_add_data_statusbar
	b	.L11
.L15:
	.align	2
.L14:
	.word	.LC1
	.word	.LC0
	.word	.LC2
	.word	.LC3
	.size	subghz_scene_receiver_update_statusbar, .-subghz_scene_receiver_update_statusbar
	.section	.text.subghz_scene_receiver_add_item_to_menu,"ax",%progbits
	.align	1
	.global	subghz_scene_receiver_add_item_to_menu
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_scene_receiver_add_item_to_menu, %function
subghz_scene_receiver_add_item_to_menu:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r2, r4, r5, r6, r7, r8, r9, lr}
	mov	r4, r0
	mov	r5, r3
	mov	r6, r2
	ldr	r0, [r0, #196]
	mov	r2, r3
	mov	r7, r1
	bl	subghz_history_get_text_item_menu
	mov	r2, r5
	mov	r1, r6
	ldr	r0, [r4, #196]
	bl	subghz_history_get_time_item_menu
	mov	r0, r7
	ldr	r9, [r4, #120]
	bl	furi_string_get_cstr
	mov	r7, r0
	mov	r0, r6
	bl	furi_string_get_cstr
	mov	r1, r5
	mov	r6, r0
	ldr	r0, [r4, #196]
	bl	subghz_history_get_type_protocol
	mov	r1, r5
	mov	r8, r0
	ldr	r0, [r4, #196]
	bl	subghz_history_get_repeats
	mov	r3, r8
	str	r0, [sp]
	mov	r2, r6
	mov	r1, r7
	mov	r0, r9
	bl	subghz_view_receiver_add_item_to_menu
	add	sp, sp, #12
	@ sp needed
	pop	{r4, r5, r6, r7, r8, r9, pc}
	.size	subghz_scene_receiver_add_item_to_menu, .-subghz_scene_receiver_add_item_to_menu
	.section	.text.subghz_scene_receiver_get_preset,"ax",%progbits
	.align	1
	.global	subghz_scene_receiver_get_preset
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_scene_receiver_get_preset, %function
subghz_scene_receiver_get_preset:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, lr}
	mov	r5, r1
	ldr	r1, [r1, #8]
	mov	r4, r0
	bl	subghz_txrx_get_preset
	ldr	r3, [r5, #200]
	cbz	r3, .L19
	addw	r2, r3, #1044
	add	r3, r3, #1048
	ldr	r2, [r2]	@ float
	ldr	r3, [r3]	@ float
.L18:
	str	r2, [r4, #16]	@ float
	str	r3, [r4, #20]	@ float
	mov	r0, r4
	pop	{r3, r4, r5, pc}
.L19:
	movs	r3, #0
	mov	r2, r3	@ float
	b	.L18
	.size	subghz_scene_receiver_get_preset, .-subghz_scene_receiver_get_preset
	.section	.text.subghz_scene_receiver_delete_old_signals,"ax",%progbits
	.align	1
	.global	subghz_scene_receiver_delete_old_signals
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_scene_receiver_delete_old_signals, %function
subghz_scene_receiver_delete_old_signals:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, lr}
	mov	r5, r0
	ldr	r0, [r0, #120]
	mov	r4, r1
	bl	subghz_view_receiver_disable_draw_callback
.L21:
	cbz	r4, .L22
	ldr	r0, [r5, #196]
	bl	subghz_history_full
	cbnz	r0, .L23
.L22:
	ldr	r0, [r5, #120]
	bl	subghz_view_receiver_enable_draw_callback
	mov	r0, r4
	pop	{r3, r4, r5, pc}
.L23:
	ldr	r0, [r5, #196]
	movs	r1, #0
	bl	subghz_history_delete_item
	subs	r4, r4, #1
	ldr	r0, [r5, #120]
	movs	r1, #0
	bl	subghz_view_receiver_delete_item
	uxth	r4, r4
	b	.L21
	.size	subghz_scene_receiver_delete_old_signals, .-subghz_scene_receiver_delete_old_signals
	.section	.text.subghz_scene_receiver_remove_duplicates,"ax",%progbits
	.align	1
	.global	subghz_scene_receiver_remove_duplicates
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_scene_receiver_remove_duplicates, %function
subghz_scene_receiver_remove_duplicates:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, r8, lr}
	mov	r5, r0
	mov	r0, r1
	mov	r4, r2
	mov	r7, r1
	bl	subghz_protocol_decoder_base_get_hash_data_long
	mov	r8, r0
	ldr	r0, [r5, #120]
	bl	subghz_view_receiver_disable_draw_callback
	mov	r6, r4
.L28:
	cbnz	r4, .L32
	ldr	r0, [r5, #120]
	bl	subghz_view_receiver_get_idx_menu
	strh	r0, [r5, #206]	@ movhi
	ldr	r0, [r5, #120]
	bl	subghz_view_receiver_enable_draw_callback
	mov	r0, r6
	pop	{r4, r5, r6, r7, r8, pc}
.L32:
	subs	r4, r4, #1
	uxth	r4, r4
	ldr	r0, [r5, #196]
	mov	r1, r4
	bl	subghz_history_get_hash_data
	cmp	r0, r8
	bne	.L28
	ldr	r0, [r5, #196]
	mov	r1, r4
	bl	subghz_history_get_protocol
	ldr	r3, [r7]
	cmp	r3, r0
	bne	.L28
	ldr	r0, [r5, #196]
	mov	r1, r4
	bl	subghz_history_delete_item
	subs	r6, r6, #1
	ldr	r0, [r5, #120]
	mov	r1, r4
	bl	subghz_view_receiver_delete_item
	uxth	r6, r6
	b	.L28
	.size	subghz_scene_receiver_remove_duplicates, .-subghz_scene_receiver_remove_duplicates
	.section	.rodata.subghz_scene_add_to_history_callback.str1.1,"aMS",%progbits,1
.LC4:
	.ascii	"SubGHz\000"
.LC5:
	.ascii	"/ext/subghz/Autosave\000"
.LC6:
	.ascii	"storage\000"
.LC7:
	.ascii	".sub\000"
.LC8:
	.ascii	"%s/%s%s\000"
	.section	.text.subghz_scene_add_to_history_callback,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_scene_add_to_history_callback, %function
subghz_scene_add_to_history_callback:
	@ args = 0, pretend = 0, frame = 112
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, r8, r9, r10, fp, lr}
	sub	sp, sp, #124
	mov	r4, r2
	ldr	r10, [r2, #196]
	str	r0, [sp, #12]
	mov	r6, r1
	bl	furi_string_alloc
	mov	r9, r0
	bl	furi_string_alloc
	mov	r8, r0
	mov	r0, r10
	bl	subghz_history_get_item
	mov	r1, r4
	mov	r5, r0
	add	r0, sp, #32
	bl	subghz_scene_receiver_get_preset
	ldr	r3, [r4, #152]
	ldrb	r3, [r3, #32]	@ zero_extendqisi2
	cbz	r3, .L36
	ldr	r0, [r4, #196]
	bl	subghz_history_full
	cbz	r0, .L36
	mov	r1, r5
	mov	r0, r4
	bl	subghz_scene_receiver_delete_old_signals
	mov	r5, r0
	cbnz	r0, .L37
	movs	r1, #4
	mov	r0, r4
	bl	subghz_rx_key_state_set
.L37:
	mov	r0, r4
	bl	subghz_scene_receiver_update_statusbar
	ldr	r0, [r4, #120]
	bl	subghz_view_receiver_get_idx_menu
	strh	r0, [r4, #206]	@ movhi
.L36:
	movs	r3, #0
	add	r2, sp, #32
	mov	r1, r6
	mov	r0, r10
	bl	subghz_history_add_to_history
	cbz	r0, .L38
	ldrb	r3, [r4, #204]	@ zero_extendqisi2
	cbz	r3, .L39
	ldr	r0, [r4, #16]
	movs	r1, #153
	bl	view_dispatcher_send_custom_event
.L40:
	movs	r1, #5
	mov	r0, r4
	bl	subghz_rx_key_state_set
.L38:
	ldr	r0, [sp, #12]
	bl	subghz_receiver_reset
	mov	r0, r9
	bl	furi_string_free
	mov	r0, r8
	bl	furi_string_free
	add	sp, sp, #124
	@ sp needed
	pop	{r4, r5, r6, r7, r8, r9, r10, fp, pc}
.L39:
	ldrb	r3, [r4, #159]	@ zero_extendqisi2
	movs	r7, #4
	strb	r7, [r4, #116]
	cbz	r3, .L41
	mov	r2, r5
	mov	r1, r6
	mov	r0, r4
	bl	subghz_scene_receiver_remove_duplicates
	mov	r5, r0
	cbnz	r0, .L41
	mov	r1, r7
	mov	r0, r4
	bl	subghz_rx_key_state_set
.L41:
	mov	r3, r5
	mov	r2, r8
	mov	r1, r9
	mov	r0, r4
	bl	subghz_scene_receiver_add_item_to_menu
	ldr	r6, [r6]
	ldrh	r3, [r6, #6]
	lsls	r3, r3, #24
	bpl	.L42
	ldr	r7, [r4, #152]
	ldrb	r3, [r7, #49]	@ zero_extendqisi2
	cmp	r3, #0
	beq	.L42
	movs	r2, #60
	movs	r1, #0
	add	r0, sp, r2
	str	r1, [sp, #56]
	bl	memset
	ldrb	r3, [r7, #16]	@ zero_extendqisi2
	cmp	r3, #0
	beq	.L45
	ldr	r6, [r6]
.L43:
	mov	r2, r5
	mov	r1, r10
	add	r0, sp, #20
	bl	subghz_history_get_datetime
	movs	r3, #1
	mov	r2, r6
	movs	r1, #64
	str	r3, [sp]
	add	r0, sp, #56
	add	r3, sp, #20
	bl	name_generator_make_detailed_datetime
	ldr	r0, .L64
	bl	furi_string_alloc_set_str
	mov	r6, r0
	bl	furi_string_get_cstr
	bl	strdup
	mov	fp, #64
	mov	r7, r0
	ldr	r0, .L64+4
	bl	furi_record_open
	ldr	r3, .L64+8
	add	r2, sp, #56
	mov	r1, r7
	strd	r6, fp, [sp]
	bl	storage_get_next_filename
	mov	r0, r6
	bl	furi_string_get_cstr
	mov	r2, fp
	mov	r1, r0
	add	r0, sp, #56
	bl	strlcpy
	ldr	r3, .L64+8
	ldr	r1, .L64+12
	str	r3, [sp]
	mov	r2, r7
	add	r3, sp, #56
	mov	r0, r6
	bl	furi_string_printf
	ldr	r0, .L64+4
	bl	furi_record_close
	mov	r0, r7
	bl	free
	mov	r1, r5
	mov	r0, r10
	bl	subghz_history_get_raw_data
	mov	r5, r0
	mov	r0, r6
	bl	furi_string_get_cstr
	mov	r1, r5
	mov	r2, r0
	mov	r0, r4
	bl	subghz_save_protocol_to_file
	mov	r0, r6
	bl	furi_string_free
.L42:
	mov	r0, r4
	bl	subghz_scene_receiver_update_statusbar
	ldr	r3, [r4, #152]
	ldrb	r3, [r3, #32]	@ zero_extendqisi2
	cbnz	r3, .L44
	ldr	r0, [r4, #196]
	bl	subghz_history_full
	cbz	r0, .L44
	movs	r3, #1
	ldr	r1, .L64+16
	ldr	r0, [r4, #4]
	strb	r3, [r4, #116]
	bl	notification_message
	b	.L40
.L45:
	ldr	r6, .L64+20
	b	.L43
.L44:
	movs	r3, #4
	strb	r3, [r4, #116]
	b	.L40
.L65:
	.align	2
.L64:
	.word	.LC5
	.word	.LC6
	.word	.LC7
	.word	.LC8
	.word	sequence_error
	.word	.LC4
	.size	subghz_scene_add_to_history_callback, .-subghz_scene_add_to_history_callback
	.section	.rodata.subghz_scene_receiver_on_enter.str1.1,"aMS",%progbits,1
.LC9:
	.ascii	"BinRAW\000"
	.section	.text.subghz_scene_receiver_on_enter,"ax",%progbits
	.align	1
	.global	subghz_scene_receiver_on_enter
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_scene_receiver_on_enter, %function
subghz_scene_receiver_on_enter:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, r6, r7, r8, r9, lr}
	mov	r4, r0
	ldr	r9, [r0, #196]
	bl	furi_string_alloc
	mov	r6, r0
	bl	furi_string_alloc
	mov	r5, r0
	mov	r0, r4
	bl	subghz_rx_key_state_get
	mov	r7, r0
	cbnz	r0, .L67
	ldr	r1, [r4, #152]
	ldr	r0, [r4, #8]
	ldrb	r2, [r1, #4]	@ zero_extendqisi2
	ldrb	r3, [r1, #56]	@ zero_extendqisi2
	ldr	r1, [r1]
	bl	subghz_txrx_set_preset_internal
	ldr	r3, [r4, #152]
	ldr	r0, [r4, #8]
	ldrh	r1, [r3, #24]
	strh	r1, [r4, #156]	@ movhi
	bl	subghz_txrx_receiver_set_filter
	ldr	r3, [r4, #152]
	ldr	r0, [r4, #8]
	ldrb	r1, [r3, #20]	@ zero_extendqisi2
	strb	r1, [r4, #158]
	bl	subghz_txrx_receiver_set_ignore_filter
	ldr	r3, [r4, #152]
	ldrb	r3, [r3, #56]	@ zero_extendqisi2
	strb	r3, [r4, #216]
	mov	r0, r9
	bl	subghz_history_reset
	movs	r1, #4
	mov	r0, r4
	bl	subghz_rx_key_state_set
	strh	r7, [r4, #206]	@ movhi
.L67:
	ldr	r0, [r4, #120]
	movs	r1, #0
	bl	subghz_view_receiver_set_mode
	ldr	r0, [r4, #120]
	bl	subghz_view_receiver_exit
	movs	r7, #0
.L68:
	mov	r0, r9
	bl	subghz_history_get_item
	uxth	r8, r7
	cmp	r0, r8
	bhi	.L69
	mov	r0, r6
	bl	furi_string_free
	mov	r0, r5
	bl	furi_string_free
	ldr	r1, .L78
	ldr	r0, [r4, #120]
	mov	r2, r4
	bl	subghz_view_receiver_set_callback
	ldr	r1, .L78+4
	ldr	r0, [r4, #8]
	mov	r2, r4
	bl	subghz_txrx_set_rx_callback
	ldr	r0, [r4, #196]
	bl	subghz_history_full
	cmp	r0, #0
	ite	ne
	movne	r3, #1
	moveq	r3, #3
	strb	r3, [r4, #116]
	ldr	r3, [r4, #152]
	ldr	r0, [r4, #8]
	ldrb	r1, [r3, #17]	@ zero_extendqisi2
	cbz	r1, .L71
	movs	r1, #1
.L71:
	bl	subghz_txrx_hopper_set_state
	ldr	r3, [r4, #152]
	ldr	r0, [r4, #8]
	ldrb	r1, [r3, #48]	@ zero_extendqisi2
	adds	r1, r1, #1
	uxtb	r1, r1
	bl	subghz_txrx_speaker_set_state
	ldr	r1, [r4, #212]
	cbnz	r1, .L73
	ldr	r0, .L78+8
	mov	r2, r4
	bl	furi_timer_alloc
	str	r0, [r4, #212]
.L73:
	ldr	r2, [r4, #152]
	ldr	r0, [r4, #8]
	ldrb	r3, [r2, #44]	@ zero_extendqisi2
	strb	r3, [r4, #204]
	cbz	r3, .L74
	ldr	r3, [r2, #24]
	eor	r3, r3, #1024
	ubfx	r3, r3, #10, #1
	strb	r3, [r4, #205]
	ldrh	r3, [r4, #156]
	lsls	r3, r3, #21
	bmi	.L75
	movw	r1, #1026
	strh	r1, [r4, #156]	@ movhi
	bl	subghz_txrx_receiver_set_filter
.L75:
	ldr	r0, [r4, #8]
	bl	subghz_txrx_rx_start
	ldrh	r1, [r4, #206]
	ldr	r0, [r4, #120]
	bl	subghz_view_receiver_set_idx_menu
	ldr	r1, .L78+12
	ldr	r0, [r4, #8]
	bl	subghz_txrx_load_decoder_by_name_protocol
	cbnz	r0, .L76
	mov	ip, #2
	.syntax unified
	sukima767:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L69:
	mov	r3, r8
	mov	r2, r5
	mov	r1, r6
	mov	r0, r4
	bl	subghz_scene_receiver_add_item_to_menu
	movs	r1, #5
	mov	r0, r4
	bl	subghz_rx_key_state_set
	adds	r7, r7, #1
	b	.L68
.L74:
	strb	r3, [r4, #205]
	b	.L75
.L76:
	mov	r0, r4
	bl	subghz_scene_receiver_update_statusbar
	mov	r0, r4
	ldr	r5, [r4, #120]
	bl	subghz_is_locked
	mov	r1, r0
	mov	r0, r5
	bl	subghz_view_receiver_set_lock
	ldr	r0, [r4, #16]
	movs	r1, #1
	pop	{r3, r4, r5, r6, r7, r8, r9, lr}
	b	view_dispatcher_switch_to_view
.L79:
	.align	2
.L78:
	.word	subghz_scene_receiver_callback
	.word	subghz_scene_add_to_history_callback
	.word	repeater_stop_callback
	.word	.LC9
	.size	subghz_scene_receiver_on_enter, .-subghz_scene_receiver_on_enter
	.section	.rodata.subghz_scene_receiver_on_event.str1.1,"aMS",%progbits,1
@ Furi log format
.LC10:
	.ascii	"Rewind error\000"
.LC11:
	.ascii	"SubGhzSceneReceiver\000"
.LC12:
	.ascii	"TE\000"
@ Furi log format
.LC13:
	.ascii	"Missing TE\000"
	.section	.text.subghz_scene_receiver_on_event,"ax",%progbits
	.align	1
	.global	subghz_scene_receiver_on_event
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_scene_receiver_on_event, %function
subghz_scene_receiver_on_event:
	@ args = 0, pretend = 0, frame = 32
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, lr}
	vpush.64	{d8}
	sub	sp, sp, #32
	mov	r3, sp
	stm	r3, {r1, r2}
	ldrb	r3, [sp]	@ zero_extendqisi2
	mov	r4, r0
	cmp	r3, #0
	bne	.L81
	ldr	r0, [r0, #120]
	bl	subghz_view_receiver_get_idx_menu
	ldr	r3, [sp, #4]
	strh	r0, [r4, #206]	@ movhi
	subs	r3, r3, #129
	cmp	r3, #25
	bhi	.L106
	tbh	[pc, r3, lsl #1]
.L84:
	.2byte	(.L93-.L84)/2
	.2byte	(.L92-.L84)/2
	.2byte	(.L91-.L84)/2
	.2byte	(.L90-.L84)/2
	.2byte	(.L89-.L84)/2
	.2byte	(.L88-.L84)/2
	.2byte	(.L87-.L84)/2
	.2byte	(.L86-.L84)/2
	.2byte	(.L106-.L84)/2
	.2byte	(.L106-.L84)/2
	.2byte	(.L106-.L84)/2
	.2byte	(.L106-.L84)/2
	.2byte	(.L106-.L84)/2
	.2byte	(.L106-.L84)/2
	.2byte	(.L106-.L84)/2
	.2byte	(.L106-.L84)/2
	.2byte	(.L106-.L84)/2
	.2byte	(.L106-.L84)/2
	.2byte	(.L106-.L84)/2
	.2byte	(.L106-.L84)/2
	.2byte	(.L106-.L84)/2
	.2byte	(.L106-.L84)/2
	.2byte	(.L106-.L84)/2
	.2byte	(.L106-.L84)/2
	.2byte	(.L85-.L84)/2
	.2byte	(.L83-.L84)/2
	.p2align 1
.L89:
	movs	r3, #1
	strb	r3, [r4, #116]
	ldr	r0, [r4, #8]
	bl	subghz_txrx_stop
	ldr	r0, [r4, #8]
	movs	r1, #0
	bl	subghz_txrx_hopper_set_state
	ldr	r0, [r4, #8]
	mov	r2, r4
	movs	r1, #0
	bl	subghz_txrx_set_rx_callback
	ldr	r0, [r4, #196]
	bl	subghz_history_get_last_index
	mov	r5, r0
	cbz	r0, .L94
	movs	r1, #6
	mov	r0, r4
	bl	subghz_rx_key_state_set
	movs	r1, #15
.L132:
	ldr	r0, [r4, #12]
	bl	scene_manager_next_scene
	b	.L95
.L94:
	mov	r1, r0
	mov	r0, r4
	bl	subghz_rx_key_state_set
	ldr	r3, [r4, #152]
	ldr	r0, [r4, #8]
	ldr	r1, [r3]
	bl	subghz_txrx_set_default_preset
	ldr	r0, [r4, #12]
	mov	r1, r5
	bl	scene_manager_search_and_switch_to_previous_scene
.L95:
	movs	r0, #1
.L105:
	add	sp, sp, #32
	@ sp needed
	vldm	sp!, {d8}
	pop	{r4, r5, r6, pc}
.L93:
	ldr	r0, [r4, #12]
	movs	r1, #3
	bl	scene_manager_next_scene
	movs	r0, #0
	bl	dolphin_deed
	b	.L95
.L86:
	movs	r3, #3
	strb	r3, [r4, #116]
	ldr	r0, [r4, #120]
	bl	subghz_view_receiver_disable_draw_callback
	ldrh	r1, [r4, #206]
	ldr	r0, [r4, #196]
	bl	subghz_history_delete_item
	ldr	r5, [r4, #120]
	mov	r0, r5
	bl	subghz_view_receiver_get_idx_menu
	mov	r1, r0
	mov	r0, r5
	bl	subghz_view_receiver_delete_item
	ldr	r0, [r4, #120]
	bl	subghz_view_receiver_enable_draw_callback
	mov	r0, r4
	bl	subghz_scene_receiver_update_statusbar
	ldr	r0, [r4, #120]
	bl	subghz_view_receiver_get_idx_menu
	strh	r0, [r4, #206]	@ movhi
	ldr	r0, [r4, #196]
	bl	subghz_history_get_last_index
	cmp	r0, #0
	bne	.L95
	movs	r1, #4
	mov	r0, r4
	bl	subghz_rx_key_state_set
	b	.L95
.L90:
	movs	r2, #1
	mov	r1, r2
	ldr	r0, [r4, #12]
	bl	scene_manager_set_scene_state
	movs	r1, #2
	b	.L132
.L88:
	ldr	r1, .L136
	ldr	r0, [r4, #4]
	bl	notification_message
	b	.L95
.L87:
	mov	r0, r4
	bl	subghz_unlock
	b	.L95
.L85:
	ldr	r0, [r4, #8]
	bl	subghz_txrx_stop
	ldr	r0, [r4, #8]
	bl	subghz_txrx_hopper_pause
	ldr	r5, [r4, #196]
	mov	r0, r5
	bl	subghz_history_get_last_index
	subs	r1, r0, #1
	uxth	r1, r1
	mov	r0, r5
	bl	subghz_history_get_raw_data
	mov	r3, #300
	mov	r5, r0
	str	r3, [sp, #20]
	bl	flipper_format_rewind
	cbnz	r0, .L96
	ldr	r2, .L136+4
.L129:
	ldr	r1, .L136+8
	movs	r0, #2
	bl	furi_log_print_format
.L97:
	ldr	r0, [r4, #8]
	mov	r1, r5
	bl	subghz_txrx_tx_start
	cbz	r0, .L98
	movs	r1, #154
.L130:
	ldr	r0, [r4, #16]
	bl	view_dispatcher_send_custom_event
	b	.L99
.L96:
	ldr	r1, .L136+12
	movs	r3, #1
	add	r2, sp, #20
	mov	r0, r5
	bl	flipper_format_read_uint32
	cmp	r0, #0
	bne	.L97
	ldr	r2, .L136+16
	b	.L129
.L98:
	movs	r3, #2
	strb	r3, [r4, #116]
	ldr	r1, .L136+20
	ldr	r0, [r4, #4]
	bl	notification_message
	ldr	r1, [sp, #20]
	ldrb	r2, [r4, #204]	@ zero_extendqisi2
	cmp	r1, #1000
	ite	hi
	movhi	r3, #1
	movls	r3, #3
	lsls	r0, r2, #30
	bpl	.L101
	muls	r1, r3, r1
	lsls	r1, r1, #1
.L102:
	ldr	r0, [r4, #212]
	bl	furi_timer_start
.L99:
	movs	r1, #10
	mov	r0, r4
	bl	subghz_rx_key_state_set
.L106:
	movs	r0, #0
	b	.L105
.L101:
	lsls	r2, r2, #30
	it	eq
	muleq	r1, r3, r1
	b	.L102
.L83:
	ldr	r0, [r4, #8]
	bl	subghz_txrx_stop
	ldr	r5, [r4, #196]
	mov	r0, r5
	bl	subghz_history_get_last_index
	subs	r1, r0, #1
	uxth	r1, r1
	mov	r0, r5
	bl	subghz_history_delete_item
.L131:
	ldr	r0, [r4, #8]
	bl	subghz_txrx_rx_start
	ldr	r0, [r4, #8]
	bl	subghz_txrx_hopper_unpause
	movs	r1, #4
	mov	r0, r4
	bl	subghz_rx_key_state_set
.L135:
	movs	r3, #3
	strb	r3, [r4, #116]
	b	.L106
.L92:
	ldr	r0, [r4, #8]
	bl	subghz_txrx_stop
	ldr	r0, [r4, #8]
	bl	subghz_txrx_hopper_pause
	ldr	r0, [r4, #120]
	ldr	r5, [r4, #8]
	ldr	r6, [r4, #196]
	bl	subghz_view_receiver_get_idx_menu
	mov	r1, r0
	mov	r0, r6
	bl	subghz_history_get_raw_data
	mov	r1, r0
	mov	r0, r5
	bl	subghz_txrx_tx_start
	cbz	r0, .L104
	movs	r1, #131
	b	.L130
.L104:
	movs	r3, #2
	ldr	r1, .L136+20
	ldr	r0, [r4, #4]
	strb	r3, [r4, #116]
	bl	notification_message
	b	.L99
.L91:
	mov	r0, r4
	bl	subghz_rx_key_state_get
	cmp	r0, #10
	bne	.L106
	ldr	r0, [r4, #8]
	bl	subghz_txrx_stop
	b	.L131
.L81:
	cmp	r3, #2
	bne	.L106
	bl	subghz_rx_key_state_get
	cmp	r0, #10
	beq	.L107
	ldr	r0, [r4, #8]
	bl	subghz_txrx_hopper_get_state
	cbz	r0, .L108
	ldr	r3, [r4, #152]
	ldr	r0, [r4, #8]
	vldr.32	s0, [r3, #52]
	bl	subghz_txrx_hopper_update
	mov	r0, r4
	bl	subghz_scene_receiver_update_statusbar
.L108:
	ldr	r5, [r4, #188]
	ldr	r0, [r4, #8]
	bl	subghz_txrx_radio_device_get_rssi
	mov	r1, r5
	add	r0, sp, #12
	bl	subghz_threshold_get_rssi_data
	ldr	r3, [r4, #200]
	vldr.32	s16, [sp, #12]
	cbz	r3, .L109
	add	r0, sp, #20
	bl	furi_hal_rtc_get_datetime
	ldr	r3, [r4, #200]
	ldrb	r2, [sp, #22]	@ zero_extendqisi2
	ldrb	r1, [r3, #1056]	@ zero_extendqisi2
	subs	r2, r2, r1
	cmp	r2, #15
	ble	.L110
	addw	r1, r3, #1044
	ldr	r2, .L136+24
	str	r2, [r1]	@ float
	add	r1, r3, #1048
	str	r2, [r1]	@ float
	movs	r2, #0
	str	r2, [r3, #1052]
	strh	r2, [r3, #1056]	@ movhi
	strb	r2, [r3, #1058]
.L110:
	mov	r0, r4
	bl	subghz_scene_receiver_update_statusbar
.L109:
	vmov.f32	s0, s16
	ldr	r0, [r4, #120]
	bl	subghz_receiver_rssi
	ldr	r0, [r4, #8]
	bl	subghz_txrx_get_decoder
	vmov.f32	s0, s16
	bl	subghz_protocol_decoder_bin_raw_data_input_rssi
.L107:
	ldrb	r3, [r4, #116]	@ zero_extendqisi2
	cmp	r3, #3
	beq	.L111
	cmp	r3, #4
	beq	.L112
	cmp	r3, #2
	bne	.L106
	ldr	r1, .L136+28
	ldr	r0, [r4, #4]
	b	.L133
.L111:
	ldr	r3, [r4, #200]
	ldr	r0, [r4, #4]
	cbz	r3, .L114
	ldr	r3, [r3, #1052]
	cmp	r3, #0
	ite	gt
	ldrgt	r1, .L136+32
	ldrle	r1, .L136+36
.L133:
	bl	notification_message
	b	.L106
.L114:
	ldr	r1, .L136+40
	b	.L133
.L112:
	mov	r0, r4
	bl	subghz_is_locked
	cbnz	r0, .L116
	ldr	r1, .L136+44
.L134:
	ldr	r0, [r4, #4]
	bl	notification_message
	b	.L135
.L116:
	ldr	r1, .L136+48
	b	.L134
.L137:
	.align	2
.L136:
	.word	sequence_display_backlight_off
	.word	.LC10
	.word	.LC11
	.word	.LC12
	.word	.LC13
	.word	subghz_sequence_tx_beep
	.word	2143289344
	.word	sequence_blink_magenta_10
	.word	sequence_blink_green_10
	.word	sequence_blink_red_10
	.word	sequence_blink_cyan_10
	.word	subghz_sequence_rx
	.word	subghz_sequence_rx_locked
	.size	subghz_scene_receiver_on_event, .-subghz_scene_receiver_on_event
	.section	.text.subghz_scene_receiver_on_exit,"ax",%progbits
	.align	1
	.global	subghz_scene_receiver_on_exit
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_scene_receiver_on_exit, %function
subghz_scene_receiver_on_exit:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	bx	lr
	.size	subghz_scene_receiver_on_exit, .-subghz_scene_receiver_on_exit
	.global	subghz_sequence_tx_beep
	.section	.rodata.subghz_sequence_tx_beep,"a"
	.align	2
	.type	subghz_sequence_tx_beep, %object
	.size	subghz_sequence_tx_beep, 28
subghz_sequence_tx_beep:
	.word	message_vibro_on
	.word	message_note_c6
	.word	message_delay_50
	.word	message_sound_off
	.word	message_vibro_off
	.word	message_delay_50
	.word	0
	.global	subghz_sequence_rx_locked
	.section	.rodata.subghz_sequence_rx_locked,"a"
	.align	2
	.type	subghz_sequence_rx_locked, %object
	.size	subghz_sequence_rx_locked, 40
subghz_sequence_rx_locked:
	.word	message_green_255
	.word	message_display_backlight_on
	.word	message_vibro_on
	.word	message_note_c6
	.word	message_delay_50
	.word	message_sound_off
	.word	message_vibro_off
	.word	message_delay_500
	.word	message_display_backlight_off
	.word	0
	.global	subghz_sequence_rx
	.section	.rodata.subghz_sequence_rx,"a"
	.align	2
	.type	subghz_sequence_rx, %object
	.size	subghz_sequence_rx, 36
subghz_sequence_rx:
	.word	message_green_255
	.word	message_display_backlight_on
	.word	message_vibro_on
	.word	message_note_c6
	.word	message_delay_50
	.word	message_sound_off
	.word	message_vibro_off
	.word	message_delay_50
	.word	0
@ The same code is also used as:
	.global	desktop_scene_locked_on_exit
	.thumb_set	desktop_scene_locked_on_exit, subghz_scene_receiver_on_exit
	.global	desktop_scene_pin_timeout_on_exit
	.thumb_set	desktop_scene_pin_timeout_on_exit, subghz_scene_receiver_on_exit
	.global	view_dispatcher_enable_queue
	.thumb_set	view_dispatcher_enable_queue, subghz_scene_receiver_on_exit
	.global	view_stack_get_view
	.thumb_set	view_stack_get_view, subghz_scene_receiver_on_exit
	.global	update_task_get_state
	.thumb_set	update_task_get_state, subghz_scene_receiver_on_exit
