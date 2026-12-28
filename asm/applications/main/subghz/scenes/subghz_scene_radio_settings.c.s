@ Main firmware build of applications/main/subghz/scenes/subghz_scene_radio_settings.c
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
	.file	"subghz_scene_radio_settings.c"
	.text
	.section	.text.subghz_scene_receiver_config_set_debug_counter,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_scene_receiver_config_set_debug_counter, %function
subghz_scene_receiver_config_set_debug_counter:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, lr}
	mov	r5, r0
	bl	variable_item_get_current_value_index
	ldr	r3, .L2
	mov	r4, r0
	ldr	r1, [r3, r0, lsl #2]
	mov	r0, r5
	bl	variable_item_set_current_value_text
	ldr	r3, .L2+4
	ldr	r0, [r3, r4, lsl #2]
	pop	{r3, r4, r5, lr}
	b	furi_hal_subghz_set_rolling_counter_mult
.L3:
	.align	2
.L2:
	.word	debug_counter_text
	.word	debug_counter_val
	.size	subghz_scene_receiver_config_set_debug_counter, .-subghz_scene_receiver_config_set_debug_counter
	.section	.text.subghz_scene_receiver_config_set_debug_pin,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_scene_receiver_config_set_debug_pin, %function
subghz_scene_receiver_config_set_debug_pin:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, lr}
	mov	r5, r0
	bl	variable_item_get_context
	mov	r6, r0
	mov	r0, r5
	bl	variable_item_get_current_value_index
	ldr	r3, .L5
	mov	r4, r0
	ldr	r1, [r3, r0, lsl #2]
	mov	r0, r5
	bl	variable_item_set_current_value_text
	subs	r3, r4, #1
	rsbs	r1, r3, #0
	ldr	r0, [r6, #8]
	adcs	r1, r1, r3
	pop	{r4, r5, r6, lr}
	b	subghz_txrx_set_debug_pin_state
.L6:
	.align	2
.L5:
	.word	debug_pin_text
	.size	subghz_scene_receiver_config_set_debug_pin, .-subghz_scene_receiver_config_set_debug_pin
	.section	.text.subghz_scene_receiver_config_set_protocol_file_names,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_scene_receiver_config_set_protocol_file_names, %function
subghz_scene_receiver_config_set_protocol_file_names:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, lr}
	mov	r5, r0
	bl	variable_item_get_context
	mov	r6, r0
	mov	r0, r5
	bl	variable_item_get_current_value_index
	ldr	r3, .L8
	mov	r4, r0
	ldr	r1, [r3, r0, lsl #2]
	mov	r0, r5
	bl	variable_item_set_current_value_text
	subs	r3, r4, #1
	ldr	r0, [r6, #152]
	rsbs	r4, r3, #0
	adcs	r4, r4, r3
	strb	r4, [r0, #16]
	pop	{r4, r5, r6, lr}
	b	subghz_last_settings_save
.L9:
	.align	2
.L8:
	.word	on_off_text
	.size	subghz_scene_receiver_config_set_protocol_file_names, .-subghz_scene_receiver_config_set_protocol_file_names
	.section	.text.subghz_scene_radio_settings_set_tx_power,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_scene_radio_settings_set_tx_power, %function
subghz_scene_radio_settings_set_tx_power:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, lr}
	mov	r6, r0
	bl	variable_item_get_context
	mov	r5, r0
	mov	r0, r6
	bl	variable_item_get_current_value_index
	ldr	r3, .L11
	mov	r4, r0
	ldr	r1, [r3, r0, lsl #2]
	mov	r0, r6
	bl	variable_item_set_current_value_text
	ldr	r0, [r5, #152]
	strb	r4, [r5, #216]
	strb	r4, [r0, #56]
	pop	{r4, r5, r6, lr}
	b	subghz_last_settings_save
.L12:
	.align	2
.L11:
	.word	tx_power_text
	.size	subghz_scene_radio_settings_set_tx_power, .-subghz_scene_radio_settings_set_tx_power
	.section	.text.subghz_scene_receiver_config_set_gps,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_scene_receiver_config_set_gps, %function
subghz_scene_receiver_config_set_gps:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, lr}
	mov	r6, r0
	bl	variable_item_get_context
	mov	r4, r0
	mov	r0, r6
	bl	variable_item_get_current_value_index
	ldr	r3, .L32
	mov	r5, r0
	ldr	r1, [r3, r0, lsl #2]
	mov	r0, r6
	bl	variable_item_set_current_value_text
	cmp	r5, #5
	bhi	.L14
	tbb	[pc, r5]
.L16:
	.byte	(.L21-.L16)/2
	.byte	(.L20-.L16)/2
	.byte	(.L19-.L16)/2
	.byte	(.L18-.L16)/2
	.byte	(.L17-.L16)/2
	.byte	(.L15-.L16)/2
	.p2align 1
.L21:
	ldr	r3, [r4, #152]
	movs	r2, #0
.L31:
	str	r2, [r3, #36]
.L14:
	ldr	r0, [r4, #152]
	bl	subghz_last_settings_save
	ldr	r0, [r4, #200]
	cbz	r0, .L22
	bl	subghz_gps_plugin_deinit
	movs	r3, #0
	str	r3, [r4, #200]
.L22:
	ldr	r3, [r4, #152]
	ldr	r0, [r3, #36]
	cbz	r0, .L13
	bl	subghz_gps_plugin_init
	str	r0, [r4, #200]
.L13:
	pop	{r4, r5, r6, pc}
.L20:
	ldr	r3, [r4, #152]
	mov	r2, #9600
	b	.L31
.L19:
	ldr	r3, [r4, #152]
	mov	r2, #19200
	b	.L31
.L18:
	ldr	r3, [r4, #152]
	mov	r2, #38400
	b	.L31
.L17:
	ldr	r3, [r4, #152]
	mov	r2, #57600
	b	.L31
.L15:
	ldr	r3, [r4, #152]
	mov	r2, #115200
	b	.L31
.L33:
	.align	2
.L32:
	.word	gps_text
	.size	subghz_scene_receiver_config_set_gps, .-subghz_scene_receiver_config_set_gps
	.section	.rodata.subghz_scene_radio_settings_set_device.str1.1,"aMS",%progbits,1
.LC1:
	.ascii	"cc1101_ext\000"
	.section	.text.subghz_scene_radio_settings_set_device,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_scene_radio_settings_set_device, %function
subghz_scene_radio_settings_set_device:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, r6, r7, lr}
	mov	r6, r0
	bl	variable_item_get_context
	mov	r5, r0
	mov	r0, r6
	bl	variable_item_get_current_value_index
	ldr	r1, .L36
	ldr	r7, .L36+4
	mov	r4, r0
	ldr	r0, [r5, #8]
	bl	subghz_txrx_radio_device_is_external_connected
	cbnz	r0, .L35
	ldr	r3, [r7, r4, lsl #2]
	cmp	r3, #2
	it	eq
	moveq	r4, #0
.L35:
	ldr	r3, .L36+8
	mov	r0, r6
	ldr	r1, [r3, r4, lsl #2]
	bl	variable_item_set_current_value_text
	ldrb	r1, [r7, r4, lsl #2]	@ zero_extendqisi2
	ldr	r0, [r5, #8]
	pop	{r3, r4, r5, r6, r7, lr}
	b	subghz_txrx_radio_device_set
.L37:
	.align	2
.L36:
	.word	.LC1
	.word	radio_device_value
	.word	radio_device_text
	.size	subghz_scene_radio_settings_set_device, .-subghz_scene_radio_settings_set_device
	.section	.rodata.subghz_scene_radio_settings_on_enter.str1.1,"aMS",%progbits,1
.LC2:
	.ascii	"Module\000"
.LC3:
	.ascii	"TX Power\000"
.LC4:
	.ascii	"GPS Baudrate\000"
.LC5:
	.ascii	"Protocol Names\000"
.LC6:
	.ascii	"Counter Incr.\000"
.LC7:
	.ascii	"Debug Pin\000"
.LC8:
	.ascii	"Enable\012Settings >\012System >\012Debug\000"
	.section	.text.subghz_scene_radio_settings_on_enter,"ax",%progbits
	.align	1
	.global	subghz_scene_radio_settings_on_enter
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_scene_radio_settings_on_enter, %function
subghz_scene_radio_settings_on_enter:
	@ args = 0, pretend = 0, frame = 24
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, r8, lr}
	ldr	r7, [r0, #128]
	sub	sp, sp, #32
	mov	r4, r0
	ldr	r0, [r0, #8]
	bl	subghz_txrx_radio_device_get
	cmp	r0, #1
	bne	.L42
	ldr	r1, .L45
	ldr	r0, [r4, #8]
	bl	subghz_txrx_radio_device_is_external_connected
	adds	r5, r0, #1
	uxtb	r5, r5
.L39:
	str	r4, [sp]
	ldr	r3, .L45+4
	ldr	r1, .L45+8
	ldr	r0, [r4, #128]
	mov	r2, r5
	bl	variable_item_list_add
	mov	r6, r0
	ldr	r0, [r4, #8]
	bl	subghz_txrx_radio_device_get
	mov	r2, r5
	ldr	r1, .L45+12
	bl	value_index_uint32
	mov	r5, r0
	uxtb	r1, r0
	mov	r0, r6
	bl	variable_item_set_current_value_index
	ldr	r3, .L45+16
	mov	r0, r6
	ldr	r1, [r3, r5, lsl #2]
	bl	variable_item_set_current_value_text
	str	r4, [sp]
	movs	r2, #9
	ldr	r3, .L45+20
	ldr	r1, .L45+24
	ldr	r0, [r4, #128]
	bl	variable_item_list_add
	ldrb	r6, [r4, #216]	@ zero_extendqisi2
	mov	r1, r6
	mov	r5, r0
	bl	variable_item_set_current_value_index
	ldr	r3, .L45+28
	mov	r0, r5
	ldr	r1, [r3, r6, lsl #2]
	ldr	r6, .L45+32
	bl	variable_item_set_current_value_text
	ldr	r3, .L45+36
	ldr	r1, .L45+40
	str	r4, [sp]
	movs	r2, #6
	mov	r0, r7
	bl	variable_item_list_add
	ldr	r3, [r4, #152]
	mov	r8, r0
	ldr	ip, [r3, #36]
	ldmia	r6!, {r0, r1, r2, r3}
	add	r5, sp, #8
	stmia	r5!, {r0, r1, r2, r3}
	ldm	r6, {r0, r1}
	movs	r2, #6
	stm	r5, {r0, r1}
	mov	r0, ip
	add	r1, sp, #8
	bl	value_index_uint32
	mov	r5, r0
	uxtb	r1, r0
	mov	r0, r8
	bl	variable_item_set_current_value_index
	ldr	r3, .L45+44
	mov	r0, r8
	ldr	r1, [r3, r5, lsl #2]
	ldr	r8, .L45+88
	bl	variable_item_set_current_value_text
	movs	r2, #2
	ldr	r3, .L45+48
	ldr	r1, .L45+52
	str	r4, [sp]
	mov	r0, r7
	bl	variable_item_list_add
	ldr	r3, [r4, #152]
	ldrb	r6, [r3, #16]	@ zero_extendqisi2
	mov	r1, r6
	mov	r5, r0
	bl	variable_item_set_current_value_index
	ldr	r3, .L45+56
	mov	r0, r5
	ldr	r1, [r3, r6, lsl #2]
	bl	variable_item_set_current_value_text
	movs	r0, #1
	bl	furi_hal_rtc_is_flag_set
	cmp	r0, #0
	ite	eq
	moveq	r2, #3
	movne	r2, #17
	ldr	r3, .L45+60
	ldr	r1, .L45+64
	str	r4, [sp]
	mov	r0, r7
	bl	variable_item_list_add
	mov	r6, r0
	bl	furi_hal_subghz_get_rolling_counter_mult
	mov	r5, r0
	movs	r0, #1
	bl	furi_hal_rtc_is_flag_set
	cmp	r0, #0
	ite	eq
	moveq	r2, #3
	movne	r2, #17
	mov	r1, r8
	mov	r0, r5
	bl	value_index_int32
	mov	r5, r0
	ldr	r0, [r8, r0, lsl #2]
	bl	furi_hal_subghz_set_rolling_counter_mult
	uxtb	r1, r5
	mov	r0, r6
	bl	variable_item_set_current_value_index
	ldr	r3, .L45+68
	mov	r0, r6
	ldr	r1, [r3, r5, lsl #2]
	bl	variable_item_set_current_value_text
	movs	r2, #2
	ldr	r3, .L45+72
	ldr	r1, .L45+76
	str	r4, [sp]
	mov	r0, r7
	bl	variable_item_list_add
	mov	r5, r0
	ldr	r0, [r4, #8]
	bl	subghz_txrx_get_debug_pin_state
	mov	r6, r0
	mov	r1, r0
	mov	r0, r5
	bl	variable_item_set_current_value_index
	ldr	r3, .L45+80
	mov	r0, r5
	ldr	r1, [r3, r6, lsl #2]
	bl	variable_item_set_current_value_text
	movs	r0, #1
	bl	furi_hal_rtc_is_flag_set
	eor	r1, r0, #1
	ldr	r2, .L45+84
	mov	r0, r5
	uxtb	r1, r1
	bl	variable_item_set_locked
	ldr	r0, [r4, #16]
	movs	r1, #7
	bl	view_dispatcher_switch_to_view
	add	sp, sp, #32
	@ sp needed
	pop	{r4, r5, r6, r7, r8, pc}
.L42:
	movs	r5, #2
	b	.L39
.L46:
	.align	2
.L45:
	.word	.LC1
	.word	subghz_scene_radio_settings_set_device
	.word	.LC2
	.word	radio_device_value
	.word	radio_device_text
	.word	subghz_scene_radio_settings_set_tx_power
	.word	.LC3
	.word	tx_power_text
	.word	.LANCHOR0
	.word	subghz_scene_receiver_config_set_gps
	.word	.LC4
	.word	gps_text
	.word	subghz_scene_receiver_config_set_protocol_file_names
	.word	.LC5
	.word	on_off_text
	.word	subghz_scene_receiver_config_set_debug_counter
	.word	.LC6
	.word	debug_counter_text
	.word	subghz_scene_receiver_config_set_debug_pin
	.word	.LC7
	.word	debug_pin_text
	.word	.LC8
	.word	debug_counter_val
	.size	subghz_scene_radio_settings_on_enter, .-subghz_scene_radio_settings_on_enter
	.section	.text.subghz_scene_radio_settings_on_event,"ax",%progbits
	.align	1
	.global	subghz_scene_radio_settings_on_event
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_scene_radio_settings_on_event, %function
subghz_scene_radio_settings_on_event:
	@ args = 0, pretend = 0, frame = 8
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	sub	sp, sp, #8
	add	r3, sp, #8
	movs	r0, #0
	stmdb	r3, {r1, r2}
	add	sp, sp, #8
	@ sp needed
	bx	lr
	.size	subghz_scene_radio_settings_on_event, .-subghz_scene_radio_settings_on_event
	.section	.text.subghz_scene_radio_settings_on_exit,"ax",%progbits
	.align	1
	.global	subghz_scene_radio_settings_on_exit
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_scene_radio_settings_on_exit, %function
subghz_scene_radio_settings_on_exit:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	mov	r4, r0
	movs	r1, #0
	ldr	r0, [r0, #128]
	bl	variable_item_list_set_selected_item
	ldr	r0, [r4, #128]
	pop	{r4, lr}
	b	variable_item_list_reset
	.size	subghz_scene_radio_settings_on_exit, .-subghz_scene_radio_settings_on_exit
	.global	tx_power_text
	.section	.rodata.str1.1,"aMS",%progbits,1
.LC9:
	.ascii	"Preset\000"
.LC10:
	.ascii	"10dBm +\000"
.LC11:
	.ascii	"7dBm\000"
.LC12:
	.ascii	"5dBm\000"
.LC13:
	.ascii	"0dBm\000"
.LC14:
	.ascii	"-10dBm\000"
.LC15:
	.ascii	"-15dBm\000"
.LC16:
	.ascii	"-20dBm\000"
.LC17:
	.ascii	"-30dBm\000"
	.section	.rodata.tx_power_text,"a"
	.align	2
	.type	tx_power_text, %object
	.size	tx_power_text, 36
tx_power_text:
	.word	.LC9
	.word	.LC10
	.word	.LC11
	.word	.LC12
	.word	.LC13
	.word	.LC14
	.word	.LC15
	.word	.LC16
	.word	.LC17
	.global	debug_counter_val
	.section	.rodata.debug_counter_val,"a"
	.align	2
	.type	debug_counter_val, %object
	.size	debug_counter_val, 68
debug_counter_val:
	.word	1
	.word	2
	.word	3
	.word	4
	.word	5
	.word	10
	.word	50
	.word	65535
	.word	-2147483647
	.word	0
	.word	-1
	.word	-2
	.word	-3
	.word	-4
	.word	-5
	.word	-10
	.word	-50
	.global	debug_counter_text
	.section	.rodata.str1.1
.LC18:
	.ascii	"+1\000"
.LC19:
	.ascii	"+2\000"
.LC20:
	.ascii	"+3\000"
.LC21:
	.ascii	"+4\000"
.LC22:
	.ascii	"+5\000"
.LC23:
	.ascii	"+10\000"
.LC24:
	.ascii	"+50\000"
.LC25:
	.ascii	"OVFL\000"
.LC26:
	.ascii	"OFEX\000"
.LC27:
	.ascii	"No\000"
.LC28:
	.ascii	"-1\000"
.LC29:
	.ascii	"-2\000"
.LC30:
	.ascii	"-3\000"
.LC31:
	.ascii	"-4\000"
.LC32:
	.ascii	"-5\000"
.LC33:
	.ascii	"-10\000"
.LC34:
	.ascii	"-50\000"
	.section	.rodata.debug_counter_text,"a"
	.align	2
	.type	debug_counter_text, %object
	.size	debug_counter_text, 68
debug_counter_text:
	.word	.LC18
	.word	.LC19
	.word	.LC20
	.word	.LC21
	.word	.LC22
	.word	.LC23
	.word	.LC24
	.word	.LC25
	.word	.LC26
	.word	.LC27
	.word	.LC28
	.word	.LC29
	.word	.LC30
	.word	.LC31
	.word	.LC32
	.word	.LC33
	.word	.LC34
	.global	gps_text
	.section	.rodata.str1.1
.LC35:
	.ascii	"OFF\000"
.LC36:
	.ascii	"9600\000"
.LC37:
	.ascii	"19200\000"
.LC38:
	.ascii	"38400\000"
.LC39:
	.ascii	"57600\000"
.LC40:
	.ascii	"115200\000"
	.section	.rodata.gps_text,"a"
	.align	2
	.type	gps_text, %object
	.size	gps_text, 24
gps_text:
	.word	.LC35
	.word	.LC36
	.word	.LC37
	.word	.LC38
	.word	.LC39
	.word	.LC40
	.global	debug_pin_text
	.section	.rodata.str1.1
.LC41:
	.ascii	"17(1W)\000"
	.section	.rodata.debug_pin_text,"a"
	.align	2
	.type	debug_pin_text, %object
	.size	debug_pin_text, 8
debug_pin_text:
	.word	.LC35
	.word	.LC41
	.global	on_off_text
	.section	.rodata.str1.1
.LC42:
	.ascii	"ON\000"
	.section	.rodata.on_off_text,"a"
	.align	2
	.type	on_off_text, %object
	.size	on_off_text, 8
on_off_text:
	.word	.LC35
	.word	.LC42
	.global	radio_device_value
	.section	.rodata.radio_device_value,"a"
	.align	2
	.type	radio_device_value, %object
	.size	radio_device_value, 8
radio_device_value:
	.word	1
	.word	2
	.global	radio_device_text
	.section	.rodata.str1.1
.LC43:
	.ascii	"Internal\000"
.LC44:
	.ascii	"External\000"
	.section	.rodata.radio_device_text,"a"
	.align	2
	.type	radio_device_text, %object
	.size	radio_device_text, 8
radio_device_text:
	.word	.LC43
	.word	.LC44
	.section	.rodata
	.align	2
	.set	.LANCHOR0,. + 0
.LC0:
	.word	0
	.word	9600
	.word	19200
	.word	38400
	.word	57600
	.word	115200
@ The same code is also used as:
	.global	subghz_scene_saved_on_event
	.thumb_set	subghz_scene_saved_on_event, subghz_scene_radio_settings_on_event
