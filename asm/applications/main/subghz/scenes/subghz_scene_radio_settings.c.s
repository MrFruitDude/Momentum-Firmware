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
	push	{r3, lr}
	ldr	r1, .L2
	bl	subghz_setting_item_changed
	ldr	r3, .L2+4
	ldr	r0, [r3, r0, lsl #2]
	pop	{r3, lr}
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
	push	{r3, r4, r5, lr}
	mov	r5, r0
	bl	variable_item_get_context
	ldr	r1, .L5
	mov	r4, r0
	mov	r0, r5
	bl	subghz_setting_item_changed
	subs	r3, r0, #1
	rsbs	r1, r3, #0
	ldr	r0, [r4, #8]
	adcs	r1, r1, r3
	pop	{r3, r4, r5, lr}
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
	push	{r3, r4, r5, lr}
	mov	r5, r0
	bl	variable_item_get_context
	ldr	r1, .L8
	mov	r4, r0
	mov	r0, r5
	bl	subghz_setting_item_changed
	mov	r3, r0
	subs	r2, r3, #1
	ldr	r0, [r4, #152]
	rsbs	r3, r2, #0
	adcs	r3, r3, r2
	strb	r3, [r0, #16]
	pop	{r3, r4, r5, lr}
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
	push	{r3, r4, r5, lr}
	mov	r5, r0
	bl	variable_item_get_context
	ldr	r1, .L11
	mov	r4, r0
	mov	r0, r5
	bl	subghz_setting_item_changed
	mov	r3, r0
	strb	r0, [r4, #216]
	ldr	r0, [r4, #152]
	strb	r3, [r0, #56]
	pop	{r3, r4, r5, lr}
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
	push	{r3, r4, r5, lr}
	mov	r5, r0
	bl	variable_item_get_context
	ldr	r1, .L22
	mov	r4, r0
	mov	r0, r5
	bl	subghz_setting_item_changed
	ldr	r2, .L22+4
	ldr	r3, [r4, #152]
	ldr	r2, [r2, r0, lsl #2]
	str	r2, [r3, #36]
	mov	r0, r3
	bl	subghz_last_settings_save
	ldr	r0, [r4, #200]
	cbz	r0, .L14
	bl	subghz_gps_plugin_deinit
	movs	r3, #0
	str	r3, [r4, #200]
.L14:
	ldr	r3, [r4, #152]
	ldr	r0, [r3, #36]
	cbz	r0, .L13
	bl	subghz_gps_plugin_init
	str	r0, [r4, #200]
.L13:
	pop	{r3, r4, r5, pc}
.L23:
	.align	2
.L22:
	.word	gps_text
	.word	gps_baudrate
	.size	subghz_scene_receiver_config_set_gps, .-subghz_scene_receiver_config_set_gps
	.section	.rodata.subghz_scene_radio_settings_set_device.str1.1,"aMS",%progbits,1
.LC0:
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
	ldr	r1, .L26
	ldr	r7, .L26+4
	mov	r4, r0
	ldr	r0, [r5, #8]
	bl	subghz_txrx_radio_device_is_external_connected
	cbnz	r0, .L25
	ldr	r3, [r7, r4, lsl #2]
	cmp	r3, #2
	it	eq
	moveq	r4, #0
.L25:
	ldr	r3, .L26+8
	mov	r0, r6
	ldr	r1, [r3, r4, lsl #2]
	bl	variable_item_set_current_value_text
	ldrb	r1, [r7, r4, lsl #2]	@ zero_extendqisi2
	ldr	r0, [r5, #8]
	pop	{r3, r4, r5, r6, r7, lr}
	b	subghz_txrx_radio_device_set
.L27:
	.align	2
.L26:
	.word	.LC0
	.word	radio_device_value
	.word	radio_device_text
	.size	subghz_scene_radio_settings_set_device, .-subghz_scene_radio_settings_set_device
	.section	.rodata.subghz_scene_radio_settings_on_enter.str1.1,"aMS",%progbits,1
.LC1:
	.ascii	"Module\000"
.LC2:
	.ascii	"TX Power\000"
.LC3:
	.ascii	"GPS Baudrate\000"
.LC4:
	.ascii	"Protocol Names\000"
.LC5:
	.ascii	"Counter Incr.\000"
.LC6:
	.ascii	"Debug Pin\000"
.LC7:
	.ascii	"Enable\012Settings >\012System >\012Debug\000"
	.section	.text.subghz_scene_radio_settings_on_enter,"ax",%progbits
	.align	1
	.global	subghz_scene_radio_settings_on_enter
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_scene_radio_settings_on_enter, %function
subghz_scene_radio_settings_on_enter:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r2, r4, r5, r6, r7, lr}
	mov	r4, r0
	movs	r0, #1
	bl	furi_hal_rtc_is_flag_set
	cmp	r0, #0
	ldr	r0, [r4, #8]
	ite	eq
	moveq	r6, #3
	movne	r6, #17
	bl	subghz_txrx_radio_device_get
	cmp	r0, #1
	bne	.L32
	ldr	r1, .L33
	ldr	r0, [r4, #8]
	bl	subghz_txrx_radio_device_is_external_connected
	adds	r5, r0, #1
	uxtb	r5, r5
.L30:
	ldr	r0, [r4, #8]
	ldr	r7, .L33+4
	bl	subghz_txrx_radio_device_get
	mov	r2, r5
	ldr	r1, .L33+8
	bl	value_index_uint32
	ldr	r3, .L33+12
	str	r3, [sp, #4]
	uxtb	r0, r0
	str	r0, [sp]
	mov	r2, r5
	ldr	r3, .L33+16
	ldr	r1, .L33+20
	mov	r0, r4
	bl	subghz_setting_item_add
	ldr	r3, .L33+24
	str	r3, [sp, #4]
	ldrb	r3, [r4, #216]	@ zero_extendqisi2
	str	r3, [sp]
	ldr	r1, .L33+28
	ldr	r3, .L33+32
	movs	r2, #9
	mov	r0, r4
	bl	subghz_setting_item_add
	ldr	r3, [r4, #152]
	ldr	r1, .L33+36
	ldr	r0, [r3, #36]
	movs	r2, #6
	bl	value_index_uint32
	ldr	r3, .L33+40
	str	r3, [sp, #4]
	uxtb	r0, r0
	str	r0, [sp]
	ldr	r3, .L33+44
	ldr	r1, .L33+48
	movs	r2, #6
	mov	r0, r4
	bl	subghz_setting_item_add
	ldr	r3, .L33+52
	str	r3, [sp, #4]
	ldr	r3, [r4, #152]
	ldr	r1, .L33+56
	ldrb	r3, [r3, #16]	@ zero_extendqisi2
	str	r3, [sp]
	movs	r2, #2
	ldr	r3, .L33+60
	mov	r0, r4
	bl	subghz_setting_item_add
	bl	furi_hal_subghz_get_rolling_counter_mult
	mov	r2, r6
	mov	r1, r7
	bl	value_index_int32
	mov	r5, r0
	ldr	r0, [r7, r0, lsl #2]
	bl	furi_hal_subghz_set_rolling_counter_mult
	uxtb	r5, r5
	ldr	r3, .L33+64
	ldr	r1, .L33+68
	str	r3, [sp, #4]
	mov	r2, r6
	ldr	r3, .L33+72
	str	r5, [sp]
	mov	r0, r4
	bl	subghz_setting_item_add
	ldr	r0, [r4, #8]
	bl	subghz_txrx_get_debug_pin_state
	ldr	r3, .L33+76
	ldr	r1, .L33+80
	strd	r0, r3, [sp]
	movs	r2, #2
	ldr	r3, .L33+84
	mov	r0, r4
	bl	subghz_setting_item_add
	mov	r5, r0
	movs	r0, #1
	bl	furi_hal_rtc_is_flag_set
	eor	r1, r0, #1
	ldr	r2, .L33+88
	mov	r0, r5
	uxtb	r1, r1
	bl	variable_item_set_locked
	ldr	r0, [r4, #16]
	movs	r1, #7
	add	sp, sp, #12
	@ sp needed
	pop	{r4, r5, r6, r7, lr}
	b	view_dispatcher_switch_to_view
.L32:
	movs	r5, #2
	b	.L30
.L34:
	.align	2
.L33:
	.word	.LC0
	.word	debug_counter_val
	.word	radio_device_value
	.word	radio_device_text
	.word	subghz_scene_radio_settings_set_device
	.word	.LC1
	.word	tx_power_text
	.word	.LC2
	.word	subghz_scene_radio_settings_set_tx_power
	.word	gps_baudrate
	.word	gps_text
	.word	subghz_scene_receiver_config_set_gps
	.word	.LC3
	.word	on_off_text
	.word	.LC4
	.word	subghz_scene_receiver_config_set_protocol_file_names
	.word	debug_counter_text
	.word	.LC5
	.word	subghz_scene_receiver_config_set_debug_counter
	.word	debug_pin_text
	.word	.LC6
	.word	subghz_scene_receiver_config_set_debug_pin
	.word	.LC7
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
	.section	.rodata.gps_baudrate,"a"
	.align	2
	.type	gps_baudrate, %object
	.size	gps_baudrate, 24
gps_baudrate:
	.word	0
	.word	9600
	.word	19200
	.word	38400
	.word	57600
	.word	115200
	.global	tx_power_text
	.section	.rodata.str1.1,"aMS",%progbits,1
.LC8:
	.ascii	"Preset\000"
.LC9:
	.ascii	"10dBm +\000"
.LC10:
	.ascii	"7dBm\000"
.LC11:
	.ascii	"5dBm\000"
.LC12:
	.ascii	"0dBm\000"
.LC13:
	.ascii	"-10dBm\000"
.LC14:
	.ascii	"-15dBm\000"
.LC15:
	.ascii	"-20dBm\000"
.LC16:
	.ascii	"-30dBm\000"
	.section	.rodata.tx_power_text,"a"
	.align	2
	.type	tx_power_text, %object
	.size	tx_power_text, 36
tx_power_text:
	.word	.LC8
	.word	.LC9
	.word	.LC10
	.word	.LC11
	.word	.LC12
	.word	.LC13
	.word	.LC14
	.word	.LC15
	.word	.LC16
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
.LC17:
	.ascii	"+1\000"
.LC18:
	.ascii	"+2\000"
.LC19:
	.ascii	"+3\000"
.LC20:
	.ascii	"+4\000"
.LC21:
	.ascii	"+5\000"
.LC22:
	.ascii	"+10\000"
.LC23:
	.ascii	"+50\000"
.LC24:
	.ascii	"OVFL\000"
.LC25:
	.ascii	"OFEX\000"
.LC26:
	.ascii	"No\000"
.LC27:
	.ascii	"-1\000"
.LC28:
	.ascii	"-2\000"
.LC29:
	.ascii	"-3\000"
.LC30:
	.ascii	"-4\000"
.LC31:
	.ascii	"-5\000"
.LC32:
	.ascii	"-10\000"
.LC33:
	.ascii	"-50\000"
	.section	.rodata.debug_counter_text,"a"
	.align	2
	.type	debug_counter_text, %object
	.size	debug_counter_text, 68
debug_counter_text:
	.word	.LC17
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
	.global	gps_text
	.section	.rodata.str1.1
.LC34:
	.ascii	"OFF\000"
.LC35:
	.ascii	"9600\000"
.LC36:
	.ascii	"19200\000"
.LC37:
	.ascii	"38400\000"
.LC38:
	.ascii	"57600\000"
.LC39:
	.ascii	"115200\000"
	.section	.rodata.gps_text,"a"
	.align	2
	.type	gps_text, %object
	.size	gps_text, 24
gps_text:
	.word	.LC34
	.word	.LC35
	.word	.LC36
	.word	.LC37
	.word	.LC38
	.word	.LC39
	.global	debug_pin_text
	.section	.rodata.str1.1
.LC40:
	.ascii	"17(1W)\000"
	.section	.rodata.debug_pin_text,"a"
	.align	2
	.type	debug_pin_text, %object
	.size	debug_pin_text, 8
debug_pin_text:
	.word	.LC34
	.word	.LC40
	.global	on_off_text
	.section	.rodata.str1.1
.LC41:
	.ascii	"ON\000"
	.section	.rodata.on_off_text,"a"
	.align	2
	.type	on_off_text, %object
	.size	on_off_text, 8
on_off_text:
	.word	.LC34
	.word	.LC41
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
.LC42:
	.ascii	"Internal\000"
.LC43:
	.ascii	"External\000"
	.section	.rodata.radio_device_text,"a"
	.align	2
	.type	radio_device_text, %object
	.size	radio_device_text, 8
radio_device_text:
	.word	.LC42
	.word	.LC43
@ The same code is also used as:
	.global	subghz_scene_saved_on_event
	.thumb_set	subghz_scene_saved_on_event, subghz_scene_radio_settings_on_event
