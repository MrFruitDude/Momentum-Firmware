@ Main firmware build of applications/main/subghz/scenes/subghz_scene_decode_raw.c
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
	.file	"subghz_scene_decode_raw.c"
	.text
	.section	.rodata.subghz_scene_receiver_update_statusbar.str1.1,"aMS",%progbits,1
.LC0:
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
	beq	.L2
	bl	furi_hal_rtc_get_timestamp
	ldr	r3, [r4, #152]
	ands	r5, r0, #1
	ldrb	r2, [r3, #32]	@ zero_extendqisi2
	ldr	r0, [r4, #196]
	beq	.L7
	ldr	r3, [r4, #200]
	ldrb	r3, [r3, #1052]	@ zero_extendqisi2
	movs	r5, #1
.L4:
	str	r3, [sp]
	mov	r1, r6
	mov	r3, r5
	bl	subghz_history_get_text_space_left
	mov	r9, r0
	cmp	r0, #0
	bne	.L5
	bl	furi_string_alloc
	mov	r8, r0
	bl	furi_string_alloc
	mov	r3, r9
	mov	r2, r0
	mov	r1, r8
	mov	r7, r0
	ldr	r0, [r4, #8]
	bl	subghz_txrx_get_frequency_and_modulation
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
.L6:
	mov	r0, r6
	add	sp, sp, #28
	@ sp needed
	pop	{r4, r5, r6, r7, r8, r9, r10, fp, lr}
	b	furi_string_free
.L2:
	ldr	r3, [r4, #152]
	ldr	r0, [r4, #196]
	ldrb	r2, [r3, #32]	@ zero_extendqisi2
.L7:
	mov	r3, r5
	b	.L4
.L5:
	mov	r0, r6
	ldr	r8, [r4, #120]
	bl	furi_string_get_cstr
	mov	r7, r0
	ldr	r0, [r4, #8]
	bl	subghz_txrx_hopper_get_state
	ldrb	r3, [r4, #204]	@ zero_extendqisi2
	strd	r5, r3, [sp, #8]
	ldrh	r3, [r4, #156]
	ubfx	r3, r3, #10, #1
	subs	r0, r0, #0
	str	r3, [sp, #4]
	ldr	r3, .L8
	it	ne
	movne	r0, #1
	str	r0, [sp]
	mov	r2, r3
	mov	r1, r7
	mov	r0, r8
	bl	subghz_view_receiver_add_data_statusbar
	b	.L6
.L9:
	.align	2
.L8:
	.word	.LC0
	.size	subghz_scene_receiver_update_statusbar, .-subghz_scene_receiver_update_statusbar
	.section	.text.subghz_scene_add_to_history_callback,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_scene_add_to_history_callback, %function
subghz_scene_add_to_history_callback:
	@ args = 0, pretend = 0, frame = 24
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, r8, r9, lr}
	sub	sp, sp, #28
	mov	r4, r2
	mov	r8, r1
	mov	r9, r0
	bl	furi_string_alloc
	mov	r7, r0
	bl	furi_string_alloc
	mov	r6, r0
	ldr	r0, [r4, #196]
	bl	subghz_history_get_item
	mov	r1, r4
	mov	r5, r0
	mov	r0, sp
	bl	subghz_scene_receiver_get_preset
	ldr	r3, [r4, #152]
	ldrb	r3, [r3, #32]	@ zero_extendqisi2
	cbz	r3, .L13
	ldr	r0, [r4, #196]
	bl	subghz_history_full
	cbz	r0, .L13
	mov	r1, r5
	mov	r0, r4
	bl	subghz_scene_receiver_delete_old_signals
	mov	r5, r0
	mov	r0, r4
	bl	subghz_scene_receiver_update_statusbar
	ldr	r0, [r4, #120]
	bl	subghz_view_receiver_get_idx_menu
	strh	r0, [r4, #206]	@ movhi
.L13:
	ldr	r3, [r4, #180]
	ldr	r0, [r4, #196]
	mov	r2, sp
	mov	r1, r8
	bl	subghz_history_add_to_history
	cbz	r0, .L14
	movs	r3, #4
	strb	r3, [r4, #116]
	ldrb	r3, [r4, #159]	@ zero_extendqisi2
	cbz	r3, .L15
	mov	r2, r5
	mov	r1, r8
	mov	r0, r4
	bl	subghz_scene_receiver_remove_duplicates
	mov	r5, r0
.L15:
	mov	r0, r4
	mov	r3, r5
	mov	r2, r6
	mov	r1, r7
	bl	subghz_scene_receiver_add_item_to_menu
	mov	r0, r4
	bl	subghz_scene_receiver_update_statusbar
.L14:
	mov	r0, r9
	bl	subghz_receiver_reset
	mov	r0, r7
	bl	furi_string_free
	mov	r0, r6
	bl	furi_string_free
	add	sp, sp, #28
	@ sp needed
	pop	{r4, r5, r6, r7, r8, r9, pc}
	.size	subghz_scene_add_to_history_callback, .-subghz_scene_add_to_history_callback
	.section	.rodata.subghz_scene_decode_raw_start.str1.1,"aMS",%progbits,1
@ Furi log format
.LC1:
	.ascii	"Rewind error\000"
.LC2:
	.ascii	"SubGhzDecodeRaw\000"
.LC3:
	.ascii	"File_name\000"
@ Furi log format
.LC4:
	.ascii	"Missing File_name\000"
	.section	.text.subghz_scene_decode_raw_start,"ax",%progbits
	.align	1
	.global	subghz_scene_decode_raw_start
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_scene_decode_raw_start, %function
subghz_scene_decode_raw_start:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, r6, r7, lr}
	mov	r4, r0
	bl	furi_string_alloc
	mov	r6, r0
	ldr	r0, [r4, #8]
	bl	subghz_txrx_get_fff_data
	bl	flipper_format_rewind
	cbnz	r0, .L26
	ldr	r2, .L34
.L33:
	ldr	r1, .L34+4
	movs	r0, #2
	bl	furi_log_print_format
.L27:
	movs	r5, #0
.L31:
	mov	r0, r6
	bl	furi_string_free
	mov	r0, r5
	pop	{r3, r4, r5, r6, r7, pc}
.L26:
	ldr	r0, [r4, #8]
	bl	subghz_txrx_get_fff_data
	ldr	r1, .L34+8
	mov	r2, r6
	bl	flipper_format_read_string
	cbz	r0, .L28
	bl	subghz_file_encoder_worker_alloc
	mov	r5, r0
	str	r0, [r4, #172]
	mov	r0, r6
	bl	furi_string_get_cstr
	mov	r7, r0
	ldr	r0, [r4, #8]
	bl	subghz_txrx_radio_device_get_name
	mov	r1, r7
	mov	r2, r0
	mov	r0, r5
	bl	subghz_file_encoder_worker_start
	mov	r5, r0
	cbnz	r0, .L29
	ldr	r0, [r4, #172]
	bl	subghz_file_encoder_worker_free
	b	.L27
.L28:
	ldr	r2, .L34+12
	b	.L33
.L29:
	movs	r0, #100
	bl	furi_delay_ms
	b	.L31
.L35:
	.align	2
.L34:
	.word	.LC1
	.word	.LC2
	.word	.LC3
	.word	.LC4
	.size	subghz_scene_decode_raw_start, .-subghz_scene_decode_raw_start
	.section	.rodata.subghz_scene_decode_raw_next.str1.1,"aMS",%progbits,1
@ Furi log format
.LC5:
	.ascii	"LD tells wait!\000"
@ Furi log format
.LC6:
	.ascii	"LD came with overflow: %ld\000"
.LC7:
	.ascii	"Done!\000"
	.section	.text.subghz_scene_decode_raw_next,"ax",%progbits
	.align	1
	.global	subghz_scene_decode_raw_next
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_scene_decode_raw_next, %function
subghz_scene_decode_raw_next:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, r6, r7, lr}
	mov	r4, r0
	ldr	r0, [r0, #8]
	ldr	r7, .L46
	bl	subghz_txrx_get_receiver
	mov	r5, #400
	mov	r6, r0
.L42:
	ldr	r0, [r4, #172]
	bl	subghz_file_encoder_worker_get_level_duration
	cmp	r0, #1073741824
	ubfx	r3, r0, #0, #30
	bcc	.L37
	ubfx	r2, r0, #24, #8
	and	r2, r2, #192
	cmp	r2, #192
	bne	.L38
	ldr	r2, .L46+4
	ldr	r1, .L46+8
	movs	r0, #3
	bl	furi_log_print_format
.L39:
	movs	r0, #1
.L41:
	pop	{r3, r4, r5, r6, r7, pc}
.L38:
	ubfx	r1, r0, #24, #8
	and	r1, r1, #192
	sub	r2, r1, #128
	rsbs	r1, r2, #0
	adcs	r1, r1, r2
	cmp	r3, r7
	bls	.L40
	ldr	r2, .L46+12
	ldr	r1, .L46+8
	movs	r0, #2
	bl	furi_log_print_format
	b	.L39
.L40:
	mov	r2, r3
	mov	r0, r6
	bl	subghz_receiver_decode
	subs	r5, r5, #1
	bne	.L42
	bl	furi_string_alloc
	mov	r5, r0
	mov	r1, r0
	ldr	r0, [r4, #172]
	bl	subghz_file_encoder_worker_get_text_progress
	mov	r0, r5
	ldr	r4, [r4, #120]
	bl	furi_string_get_cstr
	mov	r1, r0
	mov	r0, r4
	bl	subghz_view_receiver_add_data_progress
	mov	r0, r5
	bl	furi_string_free
	b	.L39
.L37:
	ldr	r0, [r4, #12]
	movs	r2, #2
	movs	r1, #13
	bl	scene_manager_set_scene_state
	movs	r3, #1
	ldr	r0, [r4, #120]
	ldr	r1, .L46+16
	strb	r3, [r4, #116]
	bl	subghz_view_receiver_add_data_progress
	movs	r0, #0
	b	.L41
.L47:
	.align	2
.L46:
	.word	1000000
	.word	.LC5
	.word	.LC2
	.word	.LC6
	.word	.LC7
	.size	subghz_scene_decode_raw_next, .-subghz_scene_decode_raw_next
	.section	.text.subghz_scene_decode_raw_timer_callback,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_scene_decode_raw_timer_callback, %function
subghz_scene_decode_raw_timer_callback:
	@ args = 0, pretend = 0, frame = 8
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r4, r5, r6, lr}
	mov	r4, r0
	bl	furi_get_tick
	ldr	r2, [r4, #184]
	subs	r0, r2, r0
	cmp	r0, #4
	ble	.L49
	ldr	r3, .L61
	ldr	r1, .L61+4
	ldr	r5, [r3]
	movs	r3, #0
.L50:
	cmp	r3, r5
	bne	.L52
	movs	r5, #5
	mov	r6, sp
.L53:
	movs	r0, #1
	bl	furi_delay_tick
	movs	r1, #50
	mov	r0, r6
	bl	furi_hal_cortex_timer_get
	bl	furi_thread_yield
	bl	furi_thread_yield
	bl	furi_thread_yield
	bl	furi_thread_yield
	ldm	r6, {r0, r1}
	bl	furi_hal_cortex_timer_is_expired
	cmp	r0, #0
	bne	.L54
	subs	r5, r5, #1
	bne	.L53
	bl	furi_get_tick
	ldrd	r3, r2, [r4, #180]
	add	r3, r3, r2
	subs	r3, r3, r0
	strd	r3, r0, [r4, #180]
.L57:
	ldr	r3, [r4, #184]
	adds	r3, r3, #100
	str	r3, [r4, #184]
	mov	r0, r4
	bl	subghz_scene_decode_raw_next
	cbz	r0, .L48
	ldr	r5, [r4, #184]
	bl	furi_get_tick
	subs	r1, r5, r0
	cmp	r1, #1
	it	lt
	movlt	r1, #1
	cmp	r1, #15
	it	ge
	movge	r1, #15
	b	.L56
.L52:
	ldr	r0, [r1], #12
	ldr	r6, [r0]
	ldrh	r0, [r0, #4]
	ldr	r6, [r6, #16]
	tst	r0, r6
	ldrb	r6, [r1, #-7]	@ zero_extendqisi2
	ite	ne
	movne	r0, #1
	moveq	r0, #0
	cmp	r6, r0
	bne	.L51
	adds	r3, r3, #1
	b	.L50
.L49:
	cmp	r0, #0
	ble	.L57
	b	.L54
.L51:
	ldr	r3, [r4, #180]
	cmp	r3, #4
	ble	.L54
	adds	r2, r2, #5
	subs	r3, r3, #5
	str	r2, [r4, #184]
	str	r3, [r4, #180]
.L54:
	movs	r1, #5
.L56:
	ldr	r0, [r4, #176]
	add	sp, sp, #8
	@ sp needed
	pop	{r4, r5, r6, lr}
	b	furi_event_loop_timer_start
.L48:
	add	sp, sp, #8
	@ sp needed
	pop	{r4, r5, r6, pc}
.L62:
	.align	2
.L61:
	.word	input_pins_count
	.word	input_pins
	.size	subghz_scene_decode_raw_timer_callback, .-subghz_scene_decode_raw_timer_callback
	.section	.text.subghz_scene_decode_raw_on_enter,"ax",%progbits
	.align	1
	.global	subghz_scene_decode_raw_on_enter
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_scene_decode_raw_on_enter, %function
subghz_scene_decode_raw_on_enter:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, r8, lr}
	mov	r4, r0
	bl	furi_string_alloc
	mov	r6, r0
	bl	furi_string_alloc
	movs	r1, #1
	mov	r5, r0
	ldr	r0, [r4, #120]
	bl	subghz_view_receiver_set_mode
	ldr	r1, .L73
	ldr	r0, [r4, #120]
	mov	r2, r4
	bl	subghz_view_receiver_set_callback
	mov	r2, r4
	ldr	r1, .L73+4
	ldr	r0, [r4, #8]
	bl	subghz_txrx_set_rx_callback
	ldr	r0, [r4, #8]
	movs	r1, #2
	bl	subghz_txrx_receiver_set_filter
	ldr	r0, [r4, #12]
	movs	r1, #13
	bl	scene_manager_get_scene_state
	mov	r7, r0
	cbnz	r0, .L64
	ldr	r0, [r4, #196]
	bl	subghz_history_reset
	mov	r0, r4
	bl	subghz_scene_decode_raw_start
	cbz	r0, .L66
	ldr	r0, [r4, #12]
	movs	r2, #1
	movs	r1, #13
	bl	scene_manager_set_scene_state
	movs	r3, #3
	strb	r3, [r4, #116]
	bl	furi_get_tick
	adds	r0, r0, #100
	strd	r7, r0, [r4, #180]
.L66:
	mov	r0, r6
	bl	furi_string_free
	mov	r0, r5
	bl	furi_string_free
	ldr	r0, [r4, #16]
	bl	view_dispatcher_get_event_loop
	ldr	r1, .L73+8
	mov	r3, r4
	movs	r2, #0
	bl	furi_event_loop_timer_alloc
	movs	r1, #13
	str	r0, [r4, #176]
	ldr	r0, [r4, #12]
	bl	scene_manager_get_scene_state
	cmp	r0, #1
	bne	.L72
	ldr	r0, [r4, #176]
	movs	r1, #15
	bl	furi_event_loop_timer_start
.L72:
	mov	r0, r4
	bl	subghz_scene_receiver_update_statusbar
	ldr	r0, [r4, #16]
	movs	r1, #1
	pop	{r4, r5, r6, r7, r8, lr}
	b	view_dispatcher_switch_to_view
.L64:
	ldr	r0, [r4, #120]
	bl	subghz_view_receiver_exit
	movs	r7, #0
.L67:
	ldr	r0, [r4, #196]
	bl	subghz_history_get_item
	uxth	r8, r7
	cmp	r0, r8
	bhi	.L68
	ldrh	r1, [r4, #206]
	ldr	r0, [r4, #120]
	bl	subghz_view_receiver_set_idx_menu
.L69:
	ldr	r7, [r4, #184]
	bl	furi_get_tick
	subs	r7, r7, r0
	cmp	r7, #0
	bge	.L66
	ldr	r3, [r4, #184]
	adds	r3, r3, #100
	str	r3, [r4, #184]
	b	.L69
.L68:
	mov	r3, r8
	mov	r2, r5
	mov	r1, r6
	mov	r0, r4
	bl	subghz_scene_receiver_add_item_to_menu
	adds	r7, r7, #1
	b	.L67
.L74:
	.align	2
.L73:
	.word	subghz_scene_receiver_callback
	.word	subghz_scene_add_to_history_callback
	.word	subghz_scene_decode_raw_timer_callback
	.size	subghz_scene_decode_raw_on_enter, .-subghz_scene_decode_raw_on_enter
	.section	.rodata.subghz_scene_decode_raw_on_event.str1.1,"aMS",%progbits,1
@ Furi log format
.LC8:
	.ascii	"No config options\000"
	.section	.text.subghz_scene_decode_raw_on_event,"ax",%progbits
	.align	1
	.global	subghz_scene_decode_raw_on_event
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_scene_decode_raw_on_event, %function
subghz_scene_decode_raw_on_event:
	@ args = 0, pretend = 0, frame = 8
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r4, lr}
	add	r3, sp, #8
	stmdb	r3, {r1, r2}
	ldrb	r3, [sp]	@ zero_extendqisi2
	mov	r4, r0
	cmp	r3, #0
	bne	.L76
	sub	r3, r2, #129
	cmp	r3, #5
	bhi	.L77
	tbb	[pc, r3]
.L79:
	.byte	(.L82-.L79)/2
	.byte	(.L77-.L79)/2
	.byte	(.L77-.L79)/2
	.byte	(.L81-.L79)/2
	.byte	(.L80-.L79)/2
	.byte	(.L78-.L79)/2
	.p2align 1
.L80:
	ldr	r0, [r0, #12]
	movs	r2, #0
	movs	r1, #13
	bl	scene_manager_set_scene_state
	movs	r1, #0
	ldr	r0, [r4, #8]
	strh	r1, [r4, #206]	@ movhi
	mov	r2, r4
	bl	subghz_txrx_set_rx_callback
	ldr	r0, [r4, #172]
	bl	subghz_file_encoder_worker_is_running
	cbz	r0, .L83
	ldr	r0, [r4, #172]
	bl	subghz_file_encoder_worker_stop
.L83:
	ldr	r0, [r4, #172]
	bl	subghz_file_encoder_worker_free
	movs	r3, #1
	ldr	r0, [r4, #12]
	strb	r3, [r4, #116]
	movs	r1, #11
	movs	r2, #0
	bl	scene_manager_set_scene_state
	ldr	r0, [r4, #12]
	movs	r1, #12
	bl	scene_manager_search_and_switch_to_previous_scene
.L84:
	movs	r0, #1
	b	.L87
.L82:
	ldr	r0, [r0, #120]
	bl	subghz_view_receiver_get_idx_menu
	movs	r3, #1
	strh	r0, [r4, #206]	@ movhi
	strb	r3, [r4, #116]
	ldr	r0, [r4, #12]
	movs	r1, #3
	bl	scene_manager_next_scene
	b	.L84
.L81:
	ldr	r2, .L92
	ldr	r1, .L92+4
	movs	r0, #3
	bl	furi_log_print_format
	b	.L84
.L78:
	ldr	r1, .L92+8
	ldr	r0, [r0, #4]
	bl	notification_message
	b	.L84
.L76:
	cmp	r3, #2
	bne	.L77
	ldrb	r3, [r0, #116]	@ zero_extendqisi2
	cmp	r3, #3
	beq	.L85
	cmp	r3, #4
	beq	.L86
.L77:
	movs	r0, #0
.L87:
	add	sp, sp, #8
	@ sp needed
	pop	{r4, pc}
.L85:
	ldr	r1, .L92+12
	ldr	r0, [r0, #4]
	bl	notification_message
	b	.L77
.L86:
	ldr	r1, .L92+16
	ldr	r0, [r0, #4]
	bl	notification_message
	movs	r3, #3
	strb	r3, [r4, #116]
	b	.L77
.L93:
	.align	2
.L92:
	.word	.LC8
	.word	.LC2
	.word	sequence_display_backlight_off
	.word	sequence_blink_cyan_10
	.word	subghz_sequence_rx
	.size	subghz_scene_decode_raw_on_event, .-subghz_scene_decode_raw_on_event
	.section	.text.subghz_scene_decode_raw_on_exit,"ax",%progbits
	.align	1
	.global	subghz_scene_decode_raw_on_exit
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_scene_decode_raw_on_exit, %function
subghz_scene_decode_raw_on_exit:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	ldr	r0, [r0, #176]
	b	furi_event_loop_timer_free
	.size	subghz_scene_decode_raw_on_exit, .-subghz_scene_decode_raw_on_exit
