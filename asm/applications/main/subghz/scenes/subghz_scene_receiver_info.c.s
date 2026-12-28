@ Main firmware build of applications/main/subghz/scenes/subghz_scene_receiver_info.c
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
	.file	"subghz_scene_receiver_info.c"
	.text
	.section	.text.subghz_scene_receiver_info_callback,"ax",%progbits
	.align	1
	.global	subghz_scene_receiver_info_callback
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_scene_receiver_info_callback, %function
subghz_scene_receiver_info_callback:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	cmp	r0, #1
	bne	.L2
	cbz	r1, .L3
	cmp	r1, #1
	bne	.L1
	movs	r1, #106
	b	.L10
.L3:
	movs	r1, #105
.L10:
	ldr	r0, [r2, #16]
	b	view_dispatcher_send_custom_event
.L2:
	cmp	r0, #2
	bne	.L6
	cmp	r1, #2
	bne	.L1
	movs	r1, #107
	b	.L10
.L6:
	cbnz	r0, .L1
	cmp	r1, #2
	bne	.L1
	ldr	r3, [r2, #200]
	cbz	r3, .L1
	movs	r1, #108
	b	.L10
.L1:
	bx	lr
	.size	subghz_scene_receiver_info_callback, .-subghz_scene_receiver_info_callback
	.section	.text.subghz_scene_receiver_info_update_parser,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_scene_receiver_info_update_parser, %function
subghz_scene_receiver_info_update_parser:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r4, r5, r6, lr}
	ldr	r5, [r0, #8]
	ldrh	r1, [r0, #206]
	mov	r4, r0
	ldr	r0, [r0, #196]
	bl	subghz_history_get_protocol_name
	mov	r1, r0
	mov	r0, r5
	bl	subghz_txrx_load_decoder_by_name_protocol
	mov	r6, r0
	cbz	r0, .L12
	ldr	r0, [r4, #8]
	bl	subghz_txrx_get_decoder
	ldrh	r1, [r4, #206]
	mov	r5, r0
	ldr	r0, [r4, #196]
	bl	subghz_history_get_raw_data
	mov	r1, r0
	mov	r0, r5
	bl	subghz_protocol_decoder_base_deserialize
	ldrh	r1, [r4, #206]
	ldr	r0, [r4, #196]
	bl	subghz_history_get_radio_preset
	mov	r5, r0
	ldrb	r2, [r4, #216]	@ zero_extendqisi2
	ldrd	r0, r1, [r0, #8]
	bl	subghz_txrx_set_tx_power
	ldr	r0, [r5]
	ldr	r4, [r4, #8]
	bl	furi_string_get_cstr
	ldr	r3, [r5, #12]
	vldr.32	s1, .L16
	str	r3, [sp]
	mov	r1, r0
	ldr	r3, [r5, #8]
	ldr	r2, [r5, #4]
	vmov.f32	s0, s1
	mov	r0, r4
	bl	subghz_txrx_set_preset
.L12:
	mov	r0, r6
	add	sp, sp, #8
	@ sp needed
	pop	{r4, r5, r6, pc}
.L17:
	.align	2
.L16:
	.word	2143289344
	.size	subghz_scene_receiver_info_update_parser, .-subghz_scene_receiver_info_update_parser
	.section	.rodata.subghz_scene_receiver_info_draw_widget.str1.1,"aMS",%progbits,1
.LC0:
	.ascii	"Geo\000"
.LC1:
	.ascii	"Save\000"
.LC2:
	.ascii	"Send\000"
.LC3:
	.ascii	"Error history parse.\000"
	.section	.text.subghz_scene_receiver_info_draw_widget,"ax",%progbits
	.align	1
	.global	subghz_scene_receiver_info_draw_widget
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_scene_receiver_info_draw_widget, %function
subghz_scene_receiver_info_draw_widget:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, lr}
	mov	r4, r0
	bl	subghz_scene_receiver_info_update_parser
	mov	r5, r0
	cmp	r0, #0
	beq	.L19
	bl	furi_string_alloc
	mov	r7, r0
	bl	furi_string_alloc
	mov	r6, r0
	bl	furi_string_alloc
	movs	r3, #0
	mov	r5, r0
	mov	r2, r6
	mov	r1, r7
	ldr	r0, [r4, #8]
	bl	subghz_txrx_get_frequency_and_modulation
	mov	r0, r7
	ldr	r10, [r4, #36]
	bl	furi_string_get_cstr
	mov	r8, #2
	movs	r3, #0
	mov	r9, #1
	mov	r2, r3
	movs	r1, #78
	str	r0, [sp, #8]
	strd	r8, r9, [sp]
	mov	r0, r10
	bl	widget_add_string_element
	mov	r0, r6
	ldr	r10, [r4, #36]
	bl	furi_string_get_cstr
	movs	r3, #0
	mov	r2, r3
	movs	r1, #113
	strd	r9, r0, [sp, #4]
	str	r8, [sp]
	mov	r0, r10
	bl	widget_add_string_element
	ldr	r0, [r4, #8]
	bl	subghz_txrx_get_decoder
	mov	r1, r5
	bl	subghz_protocol_decoder_base_get_string
	mov	r0, r5
	ldr	r10, [r4, #36]
	bl	furi_string_get_cstr
	movs	r3, #0
	strd	r9, r0, [sp, #4]
	mov	r2, r3
	mov	r1, r3
	str	r8, [sp]
	mov	r0, r10
	bl	widget_add_string_multiline_element
	ldr	r3, [r4, #200]
	cbz	r3, .L20
	str	r4, [sp]
	ldr	r3, .L32
	ldr	r2, .L32+4
	ldr	r0, [r4, #36]
	movs	r1, #0
	bl	widget_add_button_element
.L20:
	mov	r0, r7
	bl	furi_string_free
	mov	r0, r6
	bl	furi_string_free
	mov	r0, r5
	bl	furi_string_free
	ldr	r0, [r4, #8]
	bl	subghz_txrx_protocol_is_serializable
	cbz	r0, .L21
	str	r4, [sp]
	ldr	r3, .L32
	ldr	r2, .L32+8
	ldr	r0, [r4, #36]
	movs	r1, #2
	bl	widget_add_button_element
.L21:
	ldr	r0, [r4, #8]
	movs	r1, #0
	bl	subghz_txrx_protocol_is_transmittable
	cbz	r0, .L22
	str	r4, [sp]
	ldr	r3, .L32
	ldr	r2, .L32+12
	ldr	r0, [r4, #36]
	movs	r1, #1
	bl	widget_add_button_element
.L22:
	ldr	r0, [r4, #16]
	movs	r1, #5
	add	sp, sp, #16
	@ sp needed
	pop	{r4, r5, r6, r7, r8, r9, r10, lr}
	b	view_dispatcher_switch_to_view
.L19:
	ldr	r0, [r4, #36]
	ldr	r3, .L32+16
	movs	r2, #22
	movs	r1, #83
	bl	widget_add_icon_element
	ldr	r3, .L32+20
	str	r3, [sp, #8]
	movs	r2, #1
	movs	r3, #3
	strd	r3, r2, [sp]
	movs	r1, #13
	ldr	r0, [r4, #36]
	mov	r3, r5
	movs	r2, #8
	bl	widget_add_string_element
	b	.L22
.L33:
	.align	2
.L32:
	.word	subghz_scene_receiver_info_callback
	.word	.LC0
	.word	.LC1
	.word	.LC2
	.word	I_WarningDolphinFlip_45x42
	.word	.LC3
	.size	subghz_scene_receiver_info_draw_widget, .-subghz_scene_receiver_info_draw_widget
	.section	.text.subghz_scene_receiver_info_on_enter,"ax",%progbits
	.align	1
	.global	subghz_scene_receiver_info_on_enter
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_scene_receiver_info_on_enter, %function
subghz_scene_receiver_info_on_enter:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	mov	r4, r0
	bl	subghz_custom_btns_reset
	mov	r0, r4
	bl	subghz_scene_receiver_info_draw_widget
	ldr	r0, [r4, #196]
	bl	subghz_history_full
	cbnz	r0, .L34
	ldr	r0, [r4, #12]
	movs	r1, #13
	bl	scene_manager_has_previous_scene
	cbnz	r0, .L34
	movs	r3, #3
	strb	r3, [r4, #116]
.L34:
	pop	{r4, pc}
	.size	subghz_scene_receiver_info_on_enter, .-subghz_scene_receiver_info_on_enter
	.section	.text.subghz_scene_receiver_info_on_event,"ax",%progbits
	.align	1
	.global	subghz_scene_receiver_info_on_event
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_scene_receiver_info_on_event, %function
subghz_scene_receiver_info_on_event:
	@ args = 0, pretend = 0, frame = 24
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, lr}
	sub	sp, sp, #24
	add	r3, sp, #24
	stmdb	r3, {r1, r2}
	ldrb	r2, [sp, #16]	@ zero_extendqisi2
	ldr	r3, [sp, #20]
	mov	r4, r0
	cmp	r2, #0
	bne	.L39
	subs	r3, r3, #105
	cmp	r3, #3
	bhi	.L46
	tbb	[pc, r3]
.L42:
	.byte	(.L45-.L42)/2
	.byte	(.L44-.L42)/2
	.byte	(.L43-.L42)/2
	.byte	(.L41-.L42)/2
	.p2align 1
.L45:
	bl	subghz_scene_receiver_info_update_parser
	cmp	r0, #0
	beq	.L46
	ldr	r0, [r4, #8]
	ldr	r6, .L80
	bl	subghz_txrx_hopper_pause
	movs	r3, #2
	ldrh	r1, [r4, #206]
	strb	r3, [r4, #116]
	ldr	r0, [r4, #196]
	movs	r3, #1
	strb	r3, [r6, #16]
	bl	subghz_history_get_raw_data
	mov	r1, r0
	mov	r0, r4
	bl	subghz_tx_start
	mov	r5, r0
	cbnz	r0, .L49
	ldr	r0, [r4, #8]
	bl	subghz_txrx_rx_start
	ldr	r0, [r4, #8]
	bl	subghz_txrx_hopper_unpause
	movs	r3, #3
	strb	r3, [r4, #116]
	strb	r5, [r6, #16]
.L49:
	movs	r0, #1
	b	.L61
.L44:
	movs	r3, #5
	strb	r3, [r0, #116]
	ldr	r3, .L80
	movs	r2, #0
	strb	r2, [r3, #16]
	b	.L49
.L43:
	movs	r5, #1
	strb	r5, [r0, #116]
	movs	r1, #0
	ldr	r0, [r0, #8]
	bl	subghz_txrx_hopper_set_state
	ldr	r0, [r4, #8]
	bl	subghz_txrx_stop
	mov	r0, r4
	bl	subghz_scene_receiver_info_update_parser
	cmp	r0, #0
	beq	.L46
	ldr	r0, [r4, #8]
	bl	subghz_txrx_protocol_is_serializable
	cmp	r0, #0
	beq	.L49
	mov	r0, r4
	bl	subghz_file_name_clear
	ldr	r1, [r4, #196]
	ldrh	r2, [r4, #206]
	mov	r0, sp
	bl	subghz_history_get_datetime
	ldr	r3, [sp]	@ unaligned
	str	r3, [r4, #142]	@ unaligned
	ldr	r3, [sp, #4]	@ unaligned
	str	r3, [r4, #146]	@ unaligned
	ldrh	r3, [sp, #8]	@ unaligned
	strh	r3, [r4, #150]	@ unaligned
	strb	r5, [r4, #141]
	movs	r1, #19
.L79:
	ldr	r0, [r4, #12]
	bl	scene_manager_next_scene
	b	.L49
.L41:
	ldr	r3, [r0, #200]
	cbz	r3, .L46
	movs	r1, #17
	ldr	r0, [r0, #12]
	movs	r2, #0
	bl	scene_manager_set_scene_state
	movs	r1, #17
	b	.L79
.L39:
	cmp	r2, #2
	bne	.L46
	ldr	r0, [r0, #8]
	bl	subghz_txrx_hopper_get_state
	cbz	r0, .L52
	ldr	r3, [r4, #152]
	ldr	r0, [r4, #8]
	vldr.32	s0, [r3, #52]
	bl	subghz_txrx_hopper_update
.L52:
	ldrb	r3, [r4, #116]	@ zero_extendqisi2
	subs	r3, r3, #2
	cmp	r3, #3
	bhi	.L46
	tbb	[pc, r3]
.L54:
	.byte	(.L76-.L54)/2
	.byte	(.L56-.L54)/2
	.byte	(.L55-.L54)/2
	.byte	(.L53-.L54)/2
	.p2align 1
.L56:
	ldr	r3, [r4, #200]
	ldr	r0, [r4, #4]
	cbz	r3, .L58
	ldr	r3, [r3, #1052]
	cmp	r3, #0
	ite	gt
	ldrgt	r1, .L80+4
	ldrle	r1, .L80+8
.L77:
	bl	notification_message
.L46:
	movs	r0, #0
.L61:
	add	sp, sp, #24
	@ sp needed
	pop	{r4, r5, r6, pc}
.L58:
	ldr	r1, .L80+12
	b	.L77
.L55:
	ldr	r1, .L80+16
	ldr	r0, [r4, #4]
	bl	notification_message
.L78:
	movs	r3, #3
	strb	r3, [r4, #116]
	b	.L46
.L53:
	ldr	r3, [r4, #8]
	ldr	r0, [r3, #40]
	bl	subghz_devices_is_async_complete_tx
	cbnz	r0, .L60
.L76:
	ldr	r1, .L80+20
	ldr	r0, [r4, #4]
	b	.L77
.L60:
	ldr	r0, [r4, #8]
	bl	subghz_txrx_stop
	ldr	r0, [r4, #36]
	bl	widget_reset
	mov	r0, r4
	bl	subghz_scene_receiver_info_draw_widget
	movs	r3, #1
	ldr	r0, [r4, #12]
	strb	r3, [r4, #116]
	movs	r1, #13
	bl	scene_manager_has_previous_scene
	cmp	r0, #0
	bne	.L46
	ldr	r0, [r4, #8]
	bl	subghz_txrx_rx_start
	ldr	r0, [r4, #8]
	bl	subghz_txrx_hopper_unpause
	ldr	r0, [r4, #196]
	bl	subghz_history_full
	cmp	r0, #0
	bne	.L46
	b	.L78
.L81:
	.align	2
.L80:
	.word	subghz_block_generic_global
	.word	sequence_blink_green_10
	.word	sequence_blink_red_10
	.word	sequence_blink_cyan_10
	.word	sequence_blink_green_100
	.word	sequence_blink_magenta_10
	.size	subghz_scene_receiver_info_on_event, .-subghz_scene_receiver_info_on_event
	.section	.text.subghz_scene_receiver_info_on_exit,"ax",%progbits
	.align	1
	.global	subghz_scene_receiver_info_on_exit
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_scene_receiver_info_on_exit, %function
subghz_scene_receiver_info_on_exit:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	mov	r4, r0
	ldr	r0, [r0, #36]
	bl	widget_reset
	ldr	r0, [r4, #8]
	pop	{r4, lr}
	b	subghz_txrx_reset_dynamic_and_custom_btns
	.size	subghz_scene_receiver_info_on_exit, .-subghz_scene_receiver_info_on_exit
