@ Main firmware build of applications/main/subghz/scenes/subghz_scene_signal_settings.c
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
	.file	"subghz_scene_signal_settings.c"
	.text
	.section	.rodata.subghz_scene_signal_settings_counter_mode_changed.str1.1,"aMS",%progbits,1
.LC0:
	.ascii	"storage\000"
.LC1:
	.ascii	"CounterMode\000"
@ Furi log format
.LC2:
	.ascii	"Successfully updated/inserted CounterMo"
	.ascii	"de value %li\000"
.LC3:
	.ascii	"SubGhzSceneSignalSettings\000"
@ Furi log format
.LC4:
	.ascii	"Error update/insert CounterMode value\000"
@ Furi log format
.LC5:
	.ascii	"Error open file %s for writing\000"
@ Furi log format
.LC6:
	.ascii	"Subghz file was successfully reloaded\000"
@ Furi log format
.LC7:
	.ascii	"Error reloading subghz file\000"
	.section	.text.subghz_scene_signal_settings_counter_mode_changed,"ax",%progbits
	.align	1
	.global	subghz_scene_signal_settings_counter_mode_changed
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_scene_signal_settings_counter_mode_changed, %function
subghz_scene_signal_settings_counter_mode_changed:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, r6, r7, lr}
	mov	r4, r0
	bl	variable_item_get_current_value_index
	ldr	r3, .L8
	ldr	r7, .L8+4
	ldr	r1, [r3, r0, lsl #2]
	mov	r5, r0
	mov	r0, r4
	bl	variable_item_set_current_value_text
	mov	r0, r4
	str	r5, [r7]
	bl	variable_item_get_context
	mov	r6, r0
	ldr	r0, [r0, #44]
	bl	furi_string_get_cstr
	mov	r4, r0
	ldr	r0, .L8+8
	bl	furi_record_open
	bl	flipper_format_file_alloc
	mov	r1, r4
	mov	r5, r0
	bl	flipper_format_file_open_existing
	cbz	r0, .L2
	ldr	r1, .L8+12
	movs	r3, #1
	mov	r2, r7
	mov	r0, r5
	bl	flipper_format_insert_or_update_uint32
	cbz	r0, .L3
	ldr	r3, [r7]
	ldr	r2, .L8+16
	ldr	r1, .L8+20
	movs	r0, #5
.L6:
	bl	furi_log_print_format
	b	.L4
.L3:
	ldr	r2, .L8+24
	ldr	r1, .L8+20
	movs	r0, #2
	bl	furi_log_print_format
.L4:
	mov	r0, r5
	bl	flipper_format_file_close
	mov	r0, r5
	bl	flipper_format_free
	ldr	r0, .L8+8
	bl	furi_record_close
	movs	r2, #0
	mov	r1, r4
	mov	r0, r6
	bl	subghz_key_load
	cbz	r0, .L5
	ldr	r2, .L8+28
	ldr	r1, .L8+20
	movs	r0, #5
.L7:
	pop	{r3, r4, r5, r6, r7, lr}
	b	furi_log_print_format
.L2:
	ldr	r2, .L8+32
	ldr	r1, .L8+20
	mov	r3, r4
	movs	r0, #2
	b	.L6
.L5:
	ldr	r2, .L8+36
	ldr	r1, .L8+20
	movs	r0, #2
	b	.L7
.L9:
	.align	2
.L8:
	.word	counter_mode_text
	.word	counter_mode
	.word	.LC0
	.word	.LC1
	.word	.LC2
	.word	.LC3
	.word	.LC4
	.word	.LC6
	.word	.LC5
	.word	.LC7
	.size	subghz_scene_signal_settings_counter_mode_changed, .-subghz_scene_signal_settings_counter_mode_changed
	.section	.text.subghz_scene_signal_settings_byte_input_callback,"ax",%progbits
	.align	1
	.global	subghz_scene_signal_settings_byte_input_callback
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_scene_signal_settings_byte_input_callback, %function
subghz_scene_signal_settings_byte_input_callback:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	ldr	r0, [r0, #16]
	movs	r1, #155
	b	view_dispatcher_send_custom_event
	.size	subghz_scene_signal_settings_byte_input_callback, .-subghz_scene_signal_settings_byte_input_callback
	.section	.rodata.subghz_scene_signal_settings_set_item.str1.1,"aMS",%progbits,1
.LC8:
	.ascii	"Not available\012for this\012protocol !\000"
	.section	.text.subghz_scene_signal_settings_set_item,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_scene_signal_settings_set_item, %function
subghz_scene_signal_settings_set_item:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, lr}
	mov	r6, r2
	mov	r4, r0
	mov	r5, r3
	bl	variable_item_set_current_value_index
	mov	r1, r6
	mov	r0, r4
	bl	variable_item_set_current_value_text
	mov	r1, r5
	mov	r0, r4
	ldr	r2, .L12
	pop	{r4, r5, r6, lr}
	b	variable_item_set_locked
.L13:
	.align	2
.L12:
	.word	.LC8
	.size	subghz_scene_signal_settings_set_item, .-subghz_scene_signal_settings_set_item
	.section	.rodata.subghz_scene_signal_settings_variable_item_list_enter_callback.str1.1,"aMS",%progbits,1
.LC9:
	.ascii	"counter\000"
.LC10:
	.ascii	"button\000"
.LC11:
	.ascii	"%i-bits %s in HEX\000"
	.section	.text.subghz_scene_signal_settings_variable_item_list_enter_callback,"ax",%progbits
	.align	1
	.global	subghz_scene_signal_settings_variable_item_list_enter_callback
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_scene_signal_settings_variable_item_list_enter_callback, %function
subghz_scene_signal_settings_variable_item_list_enter_callback:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	subs	r3, r1, #1
	cmp	r3, #1
	push	{r0, r1, r2, r4, r5, r6, r7, lr}
	mov	r5, r0
	mov	r4, r1
	bhi	.L14
	ldr	r3, .L20
	ldr	r7, .L20+4
	strb	r1, [r3]
	ldr	r3, .L20+8
	ldr	r0, [r7]
	cmp	r1, #1
	itete	eq
	ldrbeq	r2, [r3, #9]	@ zero_extendqisi2
	ldrbne	r2, [r3, #14]	@ zero_extendqisi2
	ldreq	r3, .L20+12
	ldrne	r3, .L20+16
	ldr	r1, .L20+20
	bl	furi_string_cat_printf
	ldr	r0, [r7]
	ldr	r6, [r5, #32]
	bl	furi_string_get_cstr
	mov	r1, r0
	mov	r0, r6
	bl	byte_input_set_header_text
	cmp	r4, #1
	ittet	eq
	ldreq	r3, .L20+24
	ldreq	r2, .L20+28
	ldrne	r3, .L20+32
	ldreq	r3, [r3]
	ite	eq
	ldrbeq	r2, [r2]	@ zero_extendqisi2
	ldrne	r3, [r3]
	ldr	r1, .L20+36
	it	ne
	movne	r2, #1
	strd	r3, r2, [sp]
	mov	r0, r6
	mov	r3, r5
	movs	r2, #0
	bl	byte_input_set_result_callback
	ldr	r0, [r5, #16]
	movs	r1, #4
	add	sp, sp, #12
	@ sp needed
	pop	{r4, r5, r6, r7, lr}
	b	view_dispatcher_switch_to_view
.L14:
	add	sp, sp, #12
	@ sp needed
	pop	{r4, r5, r6, r7, pc}
.L21:
	.align	2
.L20:
	.word	submenu_called
	.word	byte_input_text
	.word	subghz_block_generic_global
	.word	.LC9
	.word	.LC10
	.word	.LC11
	.word	cnt_byte_ptr
	.word	cnt_byte_count
	.word	btn_byte_ptr
	.word	subghz_scene_signal_settings_byte_input_callback
	.size	subghz_scene_signal_settings_variable_item_list_enter_callback, .-subghz_scene_signal_settings_variable_item_list_enter_callback
	.section	.rodata.subghz_scene_signal_settings_on_enter.str1.1,"aMS",%progbits,1
.LC12:
	.ascii	"\000"
@ Furi log format
.LC13:
	.ascii	"Error open file %s\000"
.LC14:
	.ascii	"Protocol\000"
@ Furi log format
.LC15:
	.ascii	"Loaded CounterMode value %li\000"
.LC16:
	.ascii	"Enter \000"
.LC17:
	.ascii	"Counter Mode\000"
@ Furi log format
.LC18:
	.ascii	"Cant deserialize this subghz file\000"
@ Furi log format
.LC19:
	.ascii	"Counter mode and edit not available for"
	.ascii	" this protocol\000"
.LC20:
	.ascii	"%lX\000"
.LC21:
	.ascii	"%X\000"
.LC22:
	.ascii	"Edit Counter\000"
@ Furi log format
.LC23:
	.ascii	"Button edit not available for this prot"
	.ascii	"ocol\000"
.LC24:
	.ascii	"Edit Button\000"
	.section	.text.subghz_scene_signal_settings_on_enter,"ax",%progbits
	.align	1
	.global	subghz_scene_signal_settings_on_enter
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_scene_signal_settings_on_enter, %function
subghz_scene_signal_settings_on_enter:
	@ args = 0, pretend = 0, frame = 8
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, r8, r9, r10, fp, lr}
	mov	r5, r0
	sub	sp, sp, #20
	ldr	r0, [r0, #44]
	ldr	r8, .L40+104
	bl	furi_string_get_cstr
	mov	r7, r0
	ldr	r0, .L40
	bl	furi_record_open
	bl	flipper_format_file_alloc
	mov	r4, r0
	ldr	r0, .L40+4
	bl	furi_string_alloc_set_str
	movs	r3, #0
	mov	r6, r0
	str	r3, [sp, #12]
	mov	r1, r7
	movs	r3, #255
	mov	r0, r4
	str	r3, [r8]
	bl	flipper_format_file_open_existing
	cmp	r0, #0
	bne	.L23
	ldr	r2, .L40+8
	ldr	r1, .L40+12
	mov	r3, r7
	movs	r0, #2
	bl	furi_log_print_format
	mov	r9, #1
.L24:
	ldr	r3, [r8]
	ldr	r2, .L40+16
	ldr	r1, .L40+12
	movs	r0, #5
	bl	furi_log_print_format
	mov	r0, r4
	bl	flipper_format_file_close
	mov	r0, r4
	bl	flipper_format_free
	ldr	r0, .L40
	bl	furi_record_close
	ldr	r0, .L40+20
	bl	furi_string_alloc_set_str
	ldr	r3, .L40+24
	ldr	r7, [r5, #128]
	str	r0, [r3]
	ldr	r1, .L40+28
	mov	r2, r5
	mov	r0, r7
	bl	variable_item_list_set_enter_callback
	ldr	r3, .L40+32
	ldr	r1, .L40+36
	str	r5, [sp]
	mov	r2, r9
	mov	r0, r7
	bl	variable_item_list_add
	ldr	r3, [r8]
	sub	r2, r3, #255
	cmp	r9, r3
	ite	hi
	movhi	r1, r3
	movls	r1, #0
	rsbs	r3, r2, #0
	adcs	r3, r3, r2
	ldr	r2, .L40+40
	ldr	r2, [r2, r1, lsl #2]
	uxtb	r1, r1
	bl	subghz_scene_signal_settings_set_item
	ldr	r0, [r5, #8]
	bl	subghz_txrx_get_decoder
	mov	r4, r0
	ldr	r0, [r5, #8]
	bl	subghz_txrx_get_fff_data
	mov	r1, r0
	mov	r0, r4
	bl	subghz_protocol_decoder_base_deserialize
	cmp	r0, #0
	bne	.L29
	mov	r1, r6
	mov	r0, r4
	bl	subghz_protocol_decoder_base_get_string
.L30:
	ldr	r9, .L40+108
	ldrb	r3, [r9, #10]	@ zero_extendqisi2
	cmp	r3, #0
	bne	.L31
	movs	r3, #255
	ldr	r2, .L40+44
	ldr	r1, .L40+12
	str	r3, [r8]
	movs	r0, #5
	bl	furi_log_print_format
	mov	r8, #1
.L32:
	ldr	r1, .L40+48
	str	r5, [sp]
	movs	r3, #0
	movs	r2, #1
	mov	r0, r7
	bl	variable_item_list_add
	mov	r4, r0
	mov	r0, r6
	bl	furi_string_get_cstr
	mov	r3, r8
	mov	r2, r0
	movs	r1, #0
	mov	r0, r4
	bl	subghz_scene_signal_settings_set_item
	ldrb	r3, [r9, #15]	@ zero_extendqisi2
	cmp	r3, #0
	bne	.L35
	ldr	r2, .L40+52
	ldr	r1, .L40+12
	movs	r0, #5
	bl	furi_log_print_format
	mov	r8, #1
.L36:
	ldr	r1, .L40+56
	str	r5, [sp]
	movs	r3, #0
	movs	r2, #1
	mov	r0, r7
	bl	variable_item_list_add
	mov	r4, r0
	mov	r0, r6
	bl	furi_string_get_cstr
	mov	r3, r8
	mov	r2, r0
	movs	r1, #0
	mov	r0, r4
	bl	subghz_scene_signal_settings_set_item
	mov	r0, r6
	bl	furi_string_free
	ldr	r0, [r5, #16]
	movs	r1, #7
	bl	view_dispatcher_switch_to_view
	add	sp, sp, #20
	@ sp needed
	pop	{r4, r5, r6, r7, r8, r9, r10, fp, pc}
.L23:
	ldr	r1, .L40+60
	ldr	r7, .L40+64
	ldr	fp, .L40+112
	mov	r2, r6
	mov	r0, r4
	bl	flipper_format_read_string
	add	r10, r7, #40
	mov	r9, #1
.L27:
	mov	r0, r6
	bl	furi_string_get_cstr
	ldr	r1, [r7]
	bl	strcmp
	cbnz	r0, .L25
	movs	r3, #1
	add	r2, sp, #12
	mov	r1, fp
	mov	r0, r4
	ldrb	r9, [r7, #4]	@ zero_extendqisi2
	bl	flipper_format_read_uint32
	cbz	r0, .L26
	ldrb	r0, [sp, #12]	@ zero_extendqisi2
.L26:
	str	r0, [r8]
.L25:
	adds	r7, r7, #8
	cmp	r7, r10
	bne	.L27
	b	.L24
.L29:
	ldr	r2, .L40+68
	ldr	r1, .L40+12
	movs	r0, #2
	bl	furi_log_print_format
	b	.L30
.L31:
	ldrb	r3, [r9, #9]	@ zero_extendqisi2
	ldr	r2, [r9]
	cmp	r3, #16
	bls	.L33
	ldr	r4, .L40+72
	ldr	r1, .L40+76
	str	r2, [r4]
	mov	r0, r6
	bl	furi_string_printf
	ldr	r3, [r4]
	rev	r3, r3
	str	r3, [r4]
	movs	r3, #4
.L34:
	ldr	r2, .L40+80
	str	r4, [r2]
	ldr	r2, .L40+84
	mov	r8, #0
	strb	r3, [r2]
	b	.L32
.L33:
	ldr	r4, .L40+88
	ldr	r1, .L40+92
	strh	r2, [r4]	@ movhi
	mov	r0, r6
	uxth	r2, r2
	bl	furi_string_printf
	ldrh	r3, [r4]
	rev16	r3, r3
	strh	r3, [r4]	@ movhi
	movs	r3, #2
	b	.L34
.L35:
	ldr	r4, .L40+96
	ldrb	r2, [r9, #11]	@ zero_extendqisi2
	ldr	r1, .L40+92
	strb	r2, [r4]
	mov	r0, r6
	bl	furi_string_printf
	ldr	r3, .L40+100
	mov	r8, #0
	str	r4, [r3]
	b	.L36
.L41:
	.align	2
.L40:
	.word	.LC0
	.word	.LC12
	.word	.LC13
	.word	.LC3
	.word	.LC15
	.word	.LC16
	.word	byte_input_text
	.word	subghz_scene_signal_settings_variable_item_list_enter_callback
	.word	subghz_scene_signal_settings_counter_mode_changed
	.word	.LC17
	.word	counter_mode_text
	.word	.LC19
	.word	.LC22
	.word	.LC23
	.word	.LC24
	.word	.LC14
	.word	protocols
	.word	.LC18
	.word	counter32
	.word	.LC20
	.word	cnt_byte_ptr
	.word	cnt_byte_count
	.word	counter16
	.word	.LC21
	.word	button
	.word	btn_byte_ptr
	.word	counter_mode
	.word	subghz_block_generic_global
	.word	.LC1
	.size	subghz_scene_signal_settings_on_enter, .-subghz_scene_signal_settings_on_enter
	.section	.text.subghz_scene_signal_settings_on_event,"ax",%progbits
	.align	1
	.global	subghz_scene_signal_settings_on_event
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_scene_signal_settings_on_event, %function
subghz_scene_signal_settings_on_event:
	@ args = 0, pretend = 0, frame = 8
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r4, r5, r6, lr}
	add	r3, sp, #8
	stmdb	r3, {r1, r2}
	ldrb	r5, [sp]	@ zero_extendqisi2
	mov	r4, r0
	cmp	r5, #0
	bne	.L49
	cmp	r2, #155
	bne	.L50
	ldr	r3, .L52
	ldrb	r3, [r3]	@ zero_extendqisi2
	cmp	r3, #1
	beq	.L44
	cmp	r3, #2
	beq	.L45
.L46:
	ldr	r0, [r4, #12]
	bl	scene_manager_previous_scene
	movs	r0, #1
.L43:
	add	sp, sp, #8
	@ sp needed
	pop	{r4, r5, r6, pc}
.L44:
	ldr	r3, .L52+4
	ldrb	r3, [r3]	@ zero_extendqisi2
	cmp	r3, #2
	beq	.L47
	cmp	r3, #4
	bne	.L46
	ldr	r3, .L52+8
	ldr	r0, [r3]
	rev	r0, r0
	str	r0, [r3]
	b	.L51
.L47:
	ldr	r3, .L52+12
	ldrh	r0, [r3]
	rev16	r0, r0
	strh	r0, [r3]	@ movhi
	uxth	r0, r0
.L51:
	bl	subghz_block_generic_global_counter_override_set
	ldr	r0, [r4, #8]
	bl	subghz_txrx_get_fff_data
	mov	r1, r0
	mov	r0, r4
	bl	subghz_tx_start
	ldr	r0, [r4, #8]
	bl	subghz_txrx_stop
	b	.L46
.L45:
	ldr	r3, .L52+16
	ldrb	r0, [r3]	@ zero_extendqisi2
	bl	subghz_block_generic_global_button_override_set
	bl	furi_hal_subghz_get_rolling_counter_mult
	mov	r6, r0
	mov	r0, r5
	bl	furi_hal_subghz_set_rolling_counter_mult
	ldr	r0, [r4, #8]
	bl	subghz_txrx_get_fff_data
	mov	r1, r0
	mov	r0, r4
	bl	subghz_tx_start
	ldr	r0, [r4, #8]
	bl	subghz_txrx_stop
	mov	r0, r6
	bl	furi_hal_subghz_set_rolling_counter_mult
	b	.L46
.L49:
	movs	r0, #0
	b	.L43
.L50:
	mov	r0, r5
	b	.L43
.L53:
	.align	2
.L52:
	.word	submenu_called
	.word	cnt_byte_count
	.word	counter32
	.word	counter16
	.word	button
	.size	subghz_scene_signal_settings_on_event, .-subghz_scene_signal_settings_on_event
	.section	.text.subghz_scene_signal_settings_on_exit,"ax",%progbits
	.align	1
	.global	subghz_scene_signal_settings_on_exit
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_scene_signal_settings_on_exit, %function
subghz_scene_signal_settings_on_exit:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r4, lr}
	mov	r4, r0
	movs	r1, #0
	ldr	r0, [r0, #128]
	bl	variable_item_list_set_selected_item
	ldr	r0, [r4, #128]
	bl	variable_item_list_reset
	movs	r3, #0
	strd	r3, r3, [sp]
	mov	r2, r3
	mov	r1, r3
	ldr	r0, [r4, #32]
	bl	byte_input_set_result_callback
	ldr	r0, [r4, #32]
	ldr	r1, .L55
	bl	byte_input_set_header_text
	ldr	r3, .L55+4
	ldr	r0, [r3]
	add	sp, sp, #8
	@ sp needed
	pop	{r4, lr}
	b	furi_string_free
.L56:
	.align	2
.L55:
	.word	.LC12
	.word	byte_input_text
	.size	subghz_scene_signal_settings_on_exit, .-subghz_scene_signal_settings_on_exit
	.section	.rodata.str1.1,"aMS",%progbits,1
.LC25:
	.ascii	"Nice FloR-S\000"
.LC26:
	.ascii	"CAME Atomo\000"
.LC27:
	.ascii	"Alutech AT-4N\000"
.LC28:
	.ascii	"KeeLoq\000"
.LC29:
	.ascii	"Phoenix_V2\000"
	.section	.rodata.protocols,"a"
	.align	2
	.type	protocols, %object
	.size	protocols, 40
protocols:
	.word	.LC25
	.byte	3
	.space	3
	.word	.LC26
	.byte	4
	.space	3
	.word	.LC27
	.byte	3
	.space	3
	.word	.LC28
	.byte	8
	.space	3
	.word	.LC29
	.byte	3
	.space	3
	.section	.rodata.str1.1
.LC30:
	.ascii	"System\000"
.LC31:
	.ascii	"Mode 1\000"
.LC32:
	.ascii	"Mode 2\000"
.LC33:
	.ascii	"Mode 3\000"
.LC34:
	.ascii	"Mode 4\000"
.LC35:
	.ascii	"Mode 5\000"
.LC36:
	.ascii	"Mode 6\000"
.LC37:
	.ascii	"Mode 7\000"
	.section	.rodata.counter_mode_text,"a"
	.align	2
	.type	counter_mode_text, %object
	.size	counter_mode_text, 32
counter_mode_text:
	.word	.LC30
	.word	.LC31
	.word	.LC32
	.word	.LC33
	.word	.LC34
	.word	.LC35
	.word	.LC36
	.word	.LC37
	.section	.bss.submenu_called,"aw",%nobits
	.type	submenu_called, %object
	.size	submenu_called, 1
submenu_called:
	.space	1
	.section	.bss.btn_byte_ptr,"aw",%nobits
	.align	2
	.type	btn_byte_ptr, %object
	.size	btn_byte_ptr, 4
btn_byte_ptr:
	.space	4
	.section	.bss.button,"aw",%nobits
	.type	button, %object
	.size	button, 1
button:
	.space	1
	.section	.bss.byte_input_text,"aw",%nobits
	.align	2
	.type	byte_input_text, %object
	.size	byte_input_text, 4
byte_input_text:
	.space	4
	.section	.bss.cnt_byte_ptr,"aw",%nobits
	.align	2
	.type	cnt_byte_ptr, %object
	.size	cnt_byte_ptr, 4
cnt_byte_ptr:
	.space	4
	.section	.bss.cnt_byte_count,"aw",%nobits
	.type	cnt_byte_count, %object
	.size	cnt_byte_count, 1
cnt_byte_count:
	.space	1
	.section	.bss.counter16,"aw",%nobits
	.align	1
	.type	counter16, %object
	.size	counter16, 2
counter16:
	.space	2
	.section	.bss.counter32,"aw",%nobits
	.align	2
	.type	counter32, %object
	.size	counter32, 4
counter32:
	.space	4
	.section	.data.counter_mode,"aw"
	.align	2
	.type	counter_mode, %object
	.size	counter_mode, 4
counter_mode:
	.word	255
