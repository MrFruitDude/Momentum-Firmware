@ Main firmware build of applications/main/subghz/scenes/subghz_scene_transmitter.c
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
	.file	"subghz_scene_transmitter.c"
	.text
	.section	.text.subghz_scene_transmitter_callback,"ax",%progbits
	.align	1
	.global	subghz_scene_transmitter_callback
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_scene_transmitter_callback, %function
subghz_scene_transmitter_callback:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	mov	r3, r1
	mov	r1, r0
	ldr	r0, [r3, #16]
	b	view_dispatcher_send_custom_event
	.size	subghz_scene_transmitter_callback, .-subghz_scene_transmitter_callback
	.section	.text.fav_timer_callback,"ax",%progbits
	.align	1
	.global	fav_timer_callback
	.syntax unified
	.thumb
	.thumb_func
	.type	fav_timer_callback, %function
fav_timer_callback:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	ldr	r0, [r0, #12]
	movs	r1, #149
	b	scene_manager_handle_custom_event
	.size	fav_timer_callback, .-fav_timer_callback
	.section	.text.subghz_scene_transmitter_update_data_show,"ax",%progbits
	.align	1
	.global	subghz_scene_transmitter_update_data_show
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_scene_transmitter_update_data_show, %function
subghz_scene_transmitter_update_data_show:
	@ args = 0, pretend = 0, frame = 8
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, r8, r9, r10, fp, lr}
	mov	r5, r0
	sub	sp, sp, #20
	ldr	r0, [r0, #8]
	bl	subghz_txrx_get_decoder
	mov	r4, r0
	cmp	r0, #0
	beq	.L4
	bl	furi_string_alloc
	mov	r6, r0
	bl	furi_string_alloc
	mov	r8, r0
	bl	furi_string_alloc
	mov	r7, r0
	ldr	r0, [r5, #8]
	bl	subghz_txrx_get_fff_data
	mov	r1, r0
	mov	r0, r4
	bl	subghz_protocol_decoder_base_deserialize
	mov	r9, r0
	cmp	r0, #0
	bne	.L7
	mov	r1, r6
	mov	r0, r4
	bl	subghz_protocol_decoder_base_get_string
	mov	r3, r9
	mov	r2, r7
	mov	r1, r8
	ldr	r0, [r5, #8]
	bl	subghz_txrx_get_frequency_and_modulation
	mov	r0, r6
	ldr	fp, [r5, #124]
	bl	furi_string_get_cstr
	mov	r4, r0
	mov	r0, r8
	bl	furi_string_get_cstr
	mov	r10, r0
	mov	r0, r7
	bl	furi_string_get_cstr
	mov	r1, r9
	str	r0, [sp, #12]
	ldr	r0, [r5, #8]
	bl	subghz_txrx_protocol_is_transmittable
	mov	r1, r4
	str	r0, [sp]
	ldr	r3, [sp, #12]
	mov	r2, r10
	mov	r0, fp
	bl	subghz_view_transmitter_add_data_to_show
	movs	r4, #1
.L5:
	mov	r0, r8
	bl	furi_string_free
	mov	r0, r7
	bl	furi_string_free
	mov	r0, r6
	bl	furi_string_free
.L4:
	ldr	r0, [r5, #8]
	ldr	r6, [r5, #124]
	bl	subghz_txrx_radio_device_get
	mov	r1, r0
	mov	r0, r6
	bl	subghz_view_transmitter_set_radio_device_type
	mov	r0, r4
	add	sp, sp, #20
	@ sp needed
	pop	{r4, r5, r6, r7, r8, r9, r10, fp, pc}
.L7:
	movs	r4, #0
	b	.L5
	.size	subghz_scene_transmitter_update_data_show, .-subghz_scene_transmitter_update_data_show
	.section	.rodata.subghz_scene_transmitter_on_enter.str1.1,"aMS",%progbits,1
.LC0:
	.ascii	"SubGhz fav timer exists\000"
	.section	.text.subghz_scene_transmitter_on_enter,"ax",%progbits
	.align	1
	.global	subghz_scene_transmitter_on_enter
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_scene_transmitter_on_enter, %function
subghz_scene_transmitter_on_enter:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, lr}
	mov	r4, r0
	bl	subghz_custom_btns_reset
	mov	r0, r4
	bl	subghz_scene_transmitter_update_data_show
	cbnz	r0, .L9
	ldr	r0, [r4, #16]
	movs	r1, #150
	bl	view_dispatcher_send_custom_event
.L9:
	ldr	r1, .L12
	ldr	r0, [r4, #124]
	mov	r2, r4
	bl	subghz_view_transmitter_set_callback
	movs	r3, #1
	strb	r3, [r4, #116]
	ldr	r0, [r4, #16]
	movs	r1, #6
	bl	view_dispatcher_switch_to_view
	ldrb	r3, [r4, #209]	@ zero_extendqisi2
	cbz	r3, .L8
	ldr	r1, [r4, #212]
	cbz	r1, .L11
	ldr	ip, .L12+12
	.syntax unified
	sukima148:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L11:
	mov	r2, r4
	ldr	r0, .L12+4
	bl	furi_timer_alloc
	movs	r1, #148
	str	r0, [r4, #212]
	ldr	r0, [r4, #12]
	bl	scene_manager_handle_custom_event
	ldr	r3, .L12+8
	ldr	r4, [r4, #212]
	ldr	r5, [r3, #64]
	bl	furi_kernel_get_tick_frequency
	mul	r1, r0, r5
	mov	r0, r4
	pop	{r3, r4, r5, lr}
	b	furi_timer_start
.L8:
	pop	{r3, r4, r5, pc}
.L13:
	.align	2
.L12:
	.word	subghz_scene_transmitter_callback
	.word	fav_timer_callback
	.word	momentum_settings
	.word	.LC0
	.size	subghz_scene_transmitter_on_enter, .-subghz_scene_transmitter_on_enter
	.section	.rodata.subghz_scene_transmitter_on_event.str1.1,"aMS",%progbits,1
.LC1:
	.ascii	"Protocol not\012found!\000"
	.section	.text.subghz_scene_transmitter_on_event,"ax",%progbits
	.align	1
	.global	subghz_scene_transmitter_on_event
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_scene_transmitter_on_event, %function
subghz_scene_transmitter_on_event:
	@ args = 0, pretend = 0, frame = 8
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r2, r4, r5, lr}
	add	r3, sp, #8
	stmdb	r3, {r1, r2}
	ldrb	r2, [sp]	@ zero_extendqisi2
	ldr	r3, [sp, #4]
	mov	r4, r0
	cmp	r2, #0
	bne	.L15
	subs	r3, r3, #147
	cmp	r3, #3
	bhi	.L16
	tbb	[pc, r3]
.L18:
	.byte	(.L21-.L18)/2
	.byte	(.L20-.L18)/2
	.byte	(.L19-.L18)/2
	.byte	(.L17-.L18)/2
	.p2align 1
.L20:
	movs	r3, #1
	ldr	r2, .L37
	strb	r3, [r0, #116]
	ldr	r0, [r0, #8]
	strb	r3, [r2, #16]
	bl	subghz_txrx_get_fff_data
	mov	r1, r0
	mov	r0, r4
	bl	subghz_tx_start
	cbz	r0, .L23
	movs	r3, #2
	strb	r3, [r4, #116]
	mov	r0, r4
	bl	subghz_scene_transmitter_update_data_show
	movs	r0, #4
	bl	dolphin_deed
.L23:
	movs	r0, #1
.L24:
	add	sp, sp, #12
	@ sp needed
	pop	{r4, r5, pc}
.L19:
	ldr	r3, .L37
	movs	r2, #0
	strb	r2, [r3, #16]
	b	.L23
.L21:
	movs	r1, #0
	ldr	r0, [r0, #12]
	bl	scene_manager_search_and_switch_to_previous_scene
	b	.L23
.L17:
	ldr	r1, .L37+4
	ldr	r0, [r0, #160]
	bl	furi_string_set_str
	ldr	r0, [r4, #12]
	movs	r1, #22
	bl	scene_manager_next_scene
.L16:
	movs	r0, #0
	b	.L24
.L15:
	cmp	r2, #2
	bne	.L16
	ldrb	r3, [r0, #116]	@ zero_extendqisi2
	cmp	r3, #2
	bne	.L23
	ldr	r3, [r0, #8]
	ldr	r0, [r3, #40]
	bl	subghz_devices_is_async_complete_tx
	cbnz	r0, .L26
	ldr	r1, .L37+8
	ldr	r0, [r4, #4]
	bl	notification_message
	b	.L23
.L26:
	movs	r3, #1
	ldr	r0, [r4, #8]
	strb	r3, [r4, #116]
	bl	subghz_txrx_stop
	bl	subghz_custom_btn_get
	cbz	r0, .L27
	movs	r0, #0
	bl	subghz_custom_btn_set
	bl	furi_hal_subghz_get_rolling_counter_mult
	mov	r5, r0
	movs	r0, #0
	bl	furi_hal_subghz_set_rolling_counter_mult
	ldr	r0, [r4, #8]
	bl	subghz_txrx_get_fff_data
	mov	r1, r0
	mov	r0, r4
	bl	subghz_tx_start
	ldr	r0, [r4, #8]
	bl	subghz_txrx_stop
	ldr	r0, [r4, #8]
	bl	subghz_txrx_get_fff_data
	mov	r1, r0
	mov	r0, r4
	bl	subghz_tx_start
	ldr	r0, [r4, #8]
	bl	subghz_txrx_stop
	mov	r0, r5
	bl	furi_hal_subghz_set_rolling_counter_mult
.L27:
	ldrb	r3, [r4, #209]	@ zero_extendqisi2
	cmp	r3, #0
	beq	.L23
.L28:
	ldr	r0, [r4, #12]
	bl	scene_manager_handle_back_event
	cmp	r0, #0
	bne	.L28
	ldr	r0, [r4, #16]
	bl	view_dispatcher_stop
	b	.L23
.L38:
	.align	2
.L37:
	.word	subghz_block_generic_global
	.word	.LC1
	.word	sequence_blink_magenta_10
	.size	subghz_scene_transmitter_on_event, .-subghz_scene_transmitter_on_event
	.section	.text.subghz_scene_transmitter_on_exit,"ax",%progbits
	.align	1
	.global	subghz_scene_transmitter_on_exit
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_scene_transmitter_on_exit, %function
subghz_scene_transmitter_on_exit:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	movs	r3, #1
	strb	r3, [r0, #116]
	ldr	r0, [r0, #8]
	b	subghz_txrx_reset_dynamic_and_custom_btns
	.size	subghz_scene_transmitter_on_exit, .-subghz_scene_transmitter_on_exit
