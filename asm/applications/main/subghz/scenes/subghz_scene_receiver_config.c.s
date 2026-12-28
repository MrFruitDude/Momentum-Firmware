@ Main firmware build of applications/main/subghz/scenes/subghz_scene_receiver_config.c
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
	.file	"subghz_scene_receiver_config.c"
	.text
	.section	.text.subghz_scene_receiver_config_set_autosave,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_scene_receiver_config_set_autosave, %function
subghz_scene_receiver_config_set_autosave:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, lr}
	mov	r5, r0
	bl	variable_item_get_context
	mov	r6, r0
	mov	r0, r5
	bl	variable_item_get_current_value_index
	ldr	r3, .L2
	mov	r4, r0
	ldr	r1, [r3, r0, lsl #2]
	mov	r0, r5
	bl	variable_item_set_current_value_text
	subs	r2, r4, #1
	ldr	r3, [r6, #152]
	rsbs	r4, r2, #0
	adcs	r4, r4, r2
	strb	r4, [r3, #49]
	pop	{r4, r5, r6, pc}
.L3:
	.align	2
.L2:
	.word	combobox_text
	.size	subghz_scene_receiver_config_set_autosave, .-subghz_scene_receiver_config_set_autosave
	.section	.text.subghz_scene_receiver_config_set_delete_old_signals,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_scene_receiver_config_set_delete_old_signals, %function
subghz_scene_receiver_config_set_delete_old_signals:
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
	subs	r2, r4, #1
	ldr	r3, [r6, #152]
	rsbs	r4, r2, #0
	adcs	r4, r4, r2
	strb	r4, [r3, #32]
	pop	{r4, r5, r6, pc}
.L6:
	.align	2
.L5:
	.word	combobox_text
	.size	subghz_scene_receiver_config_set_delete_old_signals, .-subghz_scene_receiver_config_set_delete_old_signals
	.section	.text.subghz_scene_receiver_config_set_raw_threshold_rssi,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_scene_receiver_config_set_raw_threshold_rssi, %function
subghz_scene_receiver_config_set_raw_threshold_rssi:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, lr}
	vpush.64	{d8}
	mov	r6, r0
	bl	variable_item_get_context
	mov	r4, r0
	mov	r0, r6
	bl	variable_item_get_current_value_index
	ldr	r3, .L8
	mov	r5, r0
	ldr	r1, [r3, r0, lsl #2]
	mov	r0, r6
	bl	variable_item_set_current_value_text
	ldr	r3, .L8+4
	ldr	r0, [r4, #188]
	add	r3, r3, r5, lsl #2
	vldr.32	s16, [r3]
	vmov.f32	s0, s16
	bl	subghz_threshold_rssi_set
	ldr	r3, [r4, #152]
	vstr.32	s16, [r3, #28]
	vldm	sp!, {d8}
	pop	{r4, r5, r6, pc}
.L9:
	.align	2
.L8:
	.word	raw_threshold_rssi_text
	.word	raw_threshold_rssi_value
	.size	subghz_scene_receiver_config_set_raw_threshold_rssi, .-subghz_scene_receiver_config_set_raw_threshold_rssi
	.section	.text.subghz_scene_receiver_config_set_bin_raw,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_scene_receiver_config_set_bin_raw, %function
subghz_scene_receiver_config_set_bin_raw:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, lr}
	mov	r6, r0
	bl	variable_item_get_context
	mov	r4, r0
	mov	r0, r6
	bl	variable_item_get_current_value_index
	ldr	r3, .L11
	mov	r5, r0
	ldr	r1, [r3, r0, lsl #2]
	mov	r0, r6
	bl	variable_item_set_current_value_text
	ldr	r3, .L11+4
	ldr	r0, [r4, #8]
	ldrh	r1, [r3, r5, lsl #2]
	strh	r1, [r4, #156]	@ movhi
	bl	subghz_txrx_receiver_set_filter
	ldr	r3, [r4, #152]
	ldrh	r2, [r4, #156]
	str	r2, [r3, #24]
	movs	r3, #0
	strb	r3, [r4, #205]
	pop	{r4, r5, r6, pc}
.L12:
	.align	2
.L11:
	.word	combobox_text
	.word	bin_raw_value
	.size	subghz_scene_receiver_config_set_bin_raw, .-subghz_scene_receiver_config_set_bin_raw
	.section	.text.subghz_scene_receiver_config_set_ignore_filter,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_scene_receiver_config_set_ignore_filter, %function
subghz_scene_receiver_config_set_ignore_filter:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, r6, r7, lr}
	mov	r7, r0
	mov	r4, r1
	bl	variable_item_get_context
	mov	r5, r0
	mov	r0, r7
	bl	variable_item_get_current_value_index
	ldr	r3, .L16
	mov	r6, r0
	ldr	r1, [r3, r0, lsl #2]
	mov	r0, r7
	bl	variable_item_set_current_value_text
	ldrb	r3, [r5, #158]	@ zero_extendqisi2
	cbnz	r6, .L14
	bic	r1, r3, r4
.L15:
	ldr	r3, [r5, #152]
	strb	r1, [r5, #158]
	ldr	r0, [r5, #8]
	str	r1, [r3, #20]
	pop	{r3, r4, r5, r6, r7, lr}
	b	subghz_txrx_receiver_set_ignore_filter
.L14:
	orr	r1, r4, r3
	b	.L15
.L17:
	.align	2
.L16:
	.word	combobox_text
	.size	subghz_scene_receiver_config_set_ignore_filter, .-subghz_scene_receiver_config_set_ignore_filter
	.section	.text.subghz_scene_receiver_config_set_niceflors,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_scene_receiver_config_set_niceflors, %function
subghz_scene_receiver_config_set_niceflors:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	movs	r1, #16
	b	subghz_scene_receiver_config_set_ignore_filter
	.size	subghz_scene_receiver_config_set_niceflors, .-subghz_scene_receiver_config_set_niceflors
	.section	.text.subghz_scene_receiver_config_set_princeton,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_scene_receiver_config_set_princeton, %function
subghz_scene_receiver_config_set_princeton:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	movs	r1, #8
	b	subghz_scene_receiver_config_set_ignore_filter
	.size	subghz_scene_receiver_config_set_princeton, .-subghz_scene_receiver_config_set_princeton
	.section	.text.subghz_scene_receiver_config_set_sensors,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_scene_receiver_config_set_sensors, %function
subghz_scene_receiver_config_set_sensors:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	movs	r1, #4
	b	subghz_scene_receiver_config_set_ignore_filter
	.size	subghz_scene_receiver_config_set_sensors, .-subghz_scene_receiver_config_set_sensors
	.section	.text.subghz_scene_receiver_config_set_alarms,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_scene_receiver_config_set_alarms, %function
subghz_scene_receiver_config_set_alarms:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	movs	r1, #2
	b	subghz_scene_receiver_config_set_ignore_filter
	.size	subghz_scene_receiver_config_set_alarms, .-subghz_scene_receiver_config_set_alarms
	.section	.text.subghz_scene_receiver_config_set_reversrb2,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_scene_receiver_config_set_reversrb2, %function
subghz_scene_receiver_config_set_reversrb2:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	movs	r1, #1
	b	subghz_scene_receiver_config_set_ignore_filter
	.size	subghz_scene_receiver_config_set_reversrb2, .-subghz_scene_receiver_config_set_reversrb2
	.section	.text.subghz_scene_receiver_config_set_speaker,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_scene_receiver_config_set_speaker, %function
subghz_scene_receiver_config_set_speaker:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, lr}
	mov	r6, r0
	bl	variable_item_get_context
	mov	r5, r0
	mov	r0, r6
	bl	variable_item_get_current_value_index
	ldr	r3, .L24
	mov	r4, r0
	ldr	r1, [r3, r0, lsl #2]
	mov	r0, r6
	bl	variable_item_set_current_value_text
	ldr	r3, .L24+4
	ldr	r0, [r5, #8]
	ldr	r4, [r3, r4, lsl #2]
	uxtb	r1, r4
	bl	subghz_txrx_speaker_set_state
	subs	r2, r4, #2
	ldr	r3, [r5, #152]
	rsbs	r4, r2, #0
	adcs	r4, r4, r2
	strb	r4, [r3, #48]
	pop	{r4, r5, r6, pc}
.L25:
	.align	2
.L24:
	.word	combobox_text
	.word	speaker_value
	.size	subghz_scene_receiver_config_set_speaker, .-subghz_scene_receiver_config_set_speaker
	.section	.text.subghz_scene_receiver_config_set_duplicates,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_scene_receiver_config_set_duplicates, %function
subghz_scene_receiver_config_set_duplicates:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, lr}
	mov	r6, r0
	bl	variable_item_get_context
	mov	r4, r0
	mov	r0, r6
	bl	variable_item_get_current_value_index
	ldr	r3, .L28
	mov	r5, r0
	ldr	r1, [r3, r0, lsl #2]
	mov	r0, r6
	bl	variable_item_set_current_value_text
	cmp	r5, #0
	ldr	r2, [r4, #152]
	ite	ne
	movne	r3, #1
	moveq	r3, #0
	strb	r3, [r4, #159]
	strb	r3, [r2, #40]
	beq	.L26
	ldr	r0, [r4, #196]
	pop	{r4, r5, r6, lr}
	b	subghz_history_remove_duplicates
.L26:
	pop	{r4, r5, r6, pc}
.L29:
	.align	2
.L28:
	.word	combobox_text
	.size	subghz_scene_receiver_config_set_duplicates, .-subghz_scene_receiver_config_set_duplicates
	.section	.text.subghz_scene_receiver_config_set_repeater,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_scene_receiver_config_set_repeater, %function
subghz_scene_receiver_config_set_repeater:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, lr}
	mov	r6, r0
	bl	variable_item_get_context
	mov	r4, r0
	mov	r0, r6
	bl	variable_item_get_current_value_index
	ldrb	r3, [r4, #204]	@ zero_extendqisi2
	mov	r5, r0
	cbnz	r3, .L31
	ldr	r0, [r4, #196]
	bl	subghz_history_get_last_index
	cbz	r0, .L31
	ldr	r0, [r4, #12]
	movs	r1, #2
	movs	r2, #4
	bl	scene_manager_set_scene_state
	ldr	r0, [r4, #16]
	movs	r1, #118
	pop	{r4, r5, r6, lr}
	b	view_dispatcher_send_custom_event
.L31:
	ldr	r3, .L42
	mov	r0, r6
	ldr	r1, [r3, r5, lsl #2]
	bl	variable_item_set_current_value_text
	ldr	r3, .L42+4
	ldr	r0, [r4, #128]
	ldr	r6, [r3, r5, lsl #2]
	ldr	r3, [r4, #152]
	strb	r6, [r4, #204]
	movs	r1, #3
	str	r6, [r3, #44]
	bl	variable_item_list_get
	mov	r5, r0
	cbz	r6, .L32
	ldrh	r3, [r4, #156]
	lsls	r3, r3, #21
	bmi	.L33
	movs	r1, #1
	bl	variable_item_set_current_value_index
	mov	r0, r5
	bl	subghz_scene_receiver_config_set_bin_raw
	movs	r3, #1
	strb	r3, [r4, #205]
.L33:
	movs	r2, #0
	movs	r1, #1
.L41:
	mov	r0, r5
	pop	{r4, r5, r6, lr}
	b	variable_item_set_locked
.L32:
	ldrb	r3, [r4, #205]	@ zero_extendqisi2
	cbz	r3, .L34
	mov	r1, r6
	bl	variable_item_set_current_value_index
	mov	r0, r5
	bl	subghz_scene_receiver_config_set_bin_raw
.L34:
	movs	r2, #0
	mov	r1, r2
	b	.L41
.L43:
	.align	2
.L42:
	.word	repeater_text
	.word	repeater_value
	.size	subghz_scene_receiver_config_set_repeater, .-subghz_scene_receiver_config_set_repeater
	.section	.rodata.subghz_scene_receiver_config_set_hopping.str1.1,"aMS",%progbits,1
.LC0:
	.ascii	"%lu.%02lu\000"
.LC1:
	.ascii	"Hopping\000"
.LC2:
	.ascii	" -----\000"
.LC3:
	.ascii	"Hopping RSSI\000"
	.section	.text.subghz_scene_receiver_config_set_hopping,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_scene_receiver_config_set_hopping, %function
subghz_scene_receiver_config_set_hopping:
	@ args = 0, pretend = 0, frame = 48
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, r8, r9, r10, fp, lr}
	sub	sp, sp, #60
	mov	r6, r0
	bl	variable_item_get_context
	mov	r4, r0
	mov	r0, r6
	bl	variable_item_get_current_value_index
	mov	r5, r0
	ldr	r0, [r4, #8]
	bl	subghz_txrx_get_setting
	movs	r1, #0
	mov	r8, r0
	ldr	r0, [r4, #128]
	bl	variable_item_list_get
	ldr	r3, .L48
	mov	r7, r0
	ldr	r1, [r3, r5, lsl #2]
	mov	r0, r6
	bl	variable_item_set_current_value_text
	cmp	r5, #0
	bne	.L45
	mov	r0, r8
	strd	r5, r5, [sp, #20]
	strh	r5, [sp, #28]	@ movhi
	bl	subghz_setting_get_default_frequency
	ldr	r1, [r4, #8]
	mov	r9, r0
	add	r0, sp, #32
	bl	subghz_txrx_get_preset
	ldr	r2, .L48+4
	udiv	r3, r9, r2
	ldrd	r10, fp, [sp, #40]
	mls	r2, r2, r3, r9
	movw	r1, #10000
	add	r0, sp, #20
	udiv	r2, r2, r1
	movs	r1, #10
	str	r2, [sp]
	ldr	r2, .L48+8
	bl	snprintf
	add	r1, sp, #20
	mov	r0, r7
	bl	variable_item_set_current_value_text
	ldrb	r2, [r4, #216]	@ zero_extendqisi2
	mov	r1, fp
	mov	r0, r10
	bl	subghz_txrx_set_tx_power
	ldr	r3, [r4, #8]
	ldr	r0, [sp, #32]
	str	r3, [sp, #12]
	bl	furi_string_get_cstr
	vldr.32	s1, .L48+12
	str	fp, [sp]
	mov	r1, r0
	mov	r3, r10
	vmov.f32	s0, s1
	mov	r2, r9
	ldr	r0, [sp, #12]
	bl	subghz_txrx_set_preset
	mov	r0, r8
	bl	subghz_setting_get_frequency_default_index
	uxtb	r1, r0
	mov	r0, r7
	bl	variable_item_set_current_value_index
	ldr	r1, .L48+16
.L47:
	mov	r0, r6
	bl	variable_item_set_item_label
	ldr	r3, .L48+20
	ldr	r2, [r4, #152]
	ldr	r0, [r4, #8]
	add	r3, r3, r5, lsl #2
	subs	r1, r5, #0
	ldr	r3, [r3]	@ float
	str	r3, [r2, #52]	@ float
	it	ne
	movne	r1, #1
	strb	r1, [r2, #17]
	add	sp, sp, #60
	@ sp needed
	pop	{r4, r5, r6, r7, r8, r9, r10, fp, lr}
	b	subghz_txrx_hopper_set_state
.L45:
	ldr	r1, .L48+24
	mov	r0, r7
	bl	variable_item_set_current_value_text
	mov	r0, r8
	bl	subghz_setting_get_frequency_default_index
	uxtb	r1, r0
	mov	r0, r7
	bl	variable_item_set_current_value_index
	ldr	r1, .L48+28
	b	.L47
.L49:
	.align	2
.L48:
	.word	hopping_mode_text
	.word	1000000
	.word	.LC0
	.word	2143289344
	.word	.LC1
	.word	hopping_mode_value
	.word	.LC2
	.word	.LC3
	.size	subghz_scene_receiver_config_set_hopping, .-subghz_scene_receiver_config_set_hopping
	.section	.text.subghz_scene_receiver_config_set_preset,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_scene_receiver_config_set_preset, %function
subghz_scene_receiver_config_set_preset:
	@ args = 0, pretend = 0, frame = 24
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, r8, lr}
	sub	sp, sp, #32
	mov	r7, r0
	bl	variable_item_get_context
	mov	r4, r0
	mov	r0, r7
	bl	variable_item_get_current_value_index
	mov	r5, r0
	ldr	r0, [r4, #8]
	bl	subghz_txrx_get_setting
	mov	r1, r5
	mov	r8, r0
	bl	subghz_setting_get_preset_name
	mov	r6, r0
	mov	r1, r0
	mov	r0, r7
	bl	variable_item_set_current_value_text
	ldr	r1, [r4, #8]
	add	r0, sp, #8
	bl	subghz_txrx_get_preset
	mov	r1, r5
	mov	r0, r8
	bl	subghz_setting_get_preset_data
	mov	r1, r5
	mov	r7, r0
	mov	r0, r8
	bl	subghz_setting_get_preset_data_size
	ldrb	r2, [r4, #216]	@ zero_extendqisi2
	mov	r8, r0
	mov	r1, r0
	mov	r0, r7
	bl	subghz_txrx_set_tx_power
	vldr.32	s1, .L51
	str	r8, [sp]
	mov	r3, r7
	ldr	r2, [sp, #12]
	ldr	r0, [r4, #8]
	vmov.f32	s0, s1
	mov	r1, r6
	bl	subghz_txrx_set_preset
	ldr	r3, [r4, #152]
	str	r5, [r3, #4]
	add	sp, sp, #32
	@ sp needed
	pop	{r4, r5, r6, r7, r8, pc}
.L52:
	.align	2
.L51:
	.word	2143289344
	.size	subghz_scene_receiver_config_set_preset, .-subghz_scene_receiver_config_set_preset
	.section	.text.subghz_scene_receiver_config_set_frequency,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_scene_receiver_config_set_frequency, %function
subghz_scene_receiver_config_set_frequency:
	@ args = 0, pretend = 0, frame = 40
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, r8, r9, lr}
	sub	sp, sp, #52
	mov	r5, r0
	bl	variable_item_get_context
	mov	r4, r0
	mov	r0, r5
	bl	variable_item_get_current_value_index
	mov	r7, r0
	ldr	r0, [r4, #8]
	bl	subghz_txrx_get_setting
	mov	r6, r0
	ldr	r0, [r4, #8]
	bl	subghz_txrx_hopper_get_state
	cmp	r0, #0
	bne	.L54
	strd	r0, r0, [sp, #12]
	strh	r0, [sp, #20]	@ movhi
	mov	r1, r7
	mov	r0, r6
	bl	subghz_setting_get_frequency
	ldr	r1, [r4, #8]
	mov	r7, r0
	add	r0, sp, #24
	bl	subghz_txrx_get_preset
	ldr	r1, .L57
	udiv	r3, r7, r1
	ldrd	r8, r9, [sp, #32]
	mls	r1, r1, r3, r7
	movw	r2, #10000
	add	r0, sp, #12
	udiv	r1, r1, r2
	ldr	r2, .L57+4
	str	r1, [sp]
	movs	r1, #10
	bl	snprintf
	add	r1, sp, #12
	mov	r0, r5
	bl	variable_item_set_current_value_text
	ldrb	r2, [r4, #216]	@ zero_extendqisi2
	mov	r1, r9
	mov	r0, r8
	bl	subghz_txrx_set_tx_power
	ldr	r0, [sp, #24]
	ldr	r5, [r4, #8]
	bl	furi_string_get_cstr
	vldr.32	s1, .L57+8
	str	r9, [sp]
	mov	r3, r8
	vmov.f32	s0, s1
	mov	r2, r7
	mov	r1, r0
	mov	r0, r5
	bl	subghz_txrx_set_preset
	ldr	r1, [r4, #8]
	add	r0, sp, #24
	bl	subghz_txrx_get_preset
	ldr	r3, [r4, #152]
	ldr	r1, [sp, #28]
	str	r1, [r3]
	mov	r0, r6
	bl	subghz_setting_set_default_frequency
	add	sp, sp, #52
	@ sp needed
	pop	{r4, r5, r6, r7, r8, r9, pc}
.L54:
	mov	r0, r6
	bl	subghz_setting_get_frequency_default_index
	uxtb	r1, r0
	mov	r0, r5
	add	sp, sp, #52
	@ sp needed
	pop	{r4, r5, r6, r7, r8, r9, lr}
	b	variable_item_set_current_value_index
.L58:
	.align	2
.L57:
	.word	1000000
	.word	.LC0
	.word	2143289344
	.size	subghz_scene_receiver_config_set_frequency, .-subghz_scene_receiver_config_set_frequency
	.section	.text.subghz_scene_receiver_config_var_list_enter_callback,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_scene_receiver_config_var_list_enter_callback, %function
subghz_scene_receiver_config_var_list_enter_callback:
	@ args = 0, pretend = 0, frame = 24
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, lr}
	cmp	r1, #5
	sub	sp, sp, #28
	mov	r4, r0
	bne	.L60
	movs	r1, #119
.L63:
	ldr	r0, [r4, #16]
	add	sp, sp, #28
	@ sp needed
	pop	{r4, r5, lr}
	b	view_dispatcher_send_custom_event
.L60:
	cmp	r1, #15
	bne	.L61
	movs	r1, #120
	b	.L63
.L61:
	cmp	r1, #14
	bne	.L59
	ldrb	r3, [r0, #216]	@ zero_extendqisi2
	ldr	r1, .L64
	ldr	r0, [r0, #8]
	movs	r2, #1
	bl	subghz_txrx_set_preset_internal
	ldr	r0, [r4, #8]
	bl	subghz_txrx_get_setting
	ldr	r1, [r4, #8]
	mov	r5, r0
	mov	r0, sp
	bl	subghz_txrx_get_preset
	ldr	r0, [sp]
	bl	furi_string_get_cstr
	mov	r1, r0
	mov	r0, r5
	bl	subghz_setting_get_inx_preset_by_name
	ldr	r3, [r4, #152]
	ldr	r2, [sp, #4]
	vldr.32	s0, .L64+4
	strd	r2, r0, [r3]
	ldr	r0, [r4, #188]
	bl	subghz_threshold_rssi_set
	movs	r1, #2
	ldr	r0, [r4, #8]
	str	r1, [r4, #156]
	bl	subghz_txrx_receiver_set_filter
	ldrb	r1, [r4, #158]	@ zero_extendqisi2
	ldr	r0, [r4, #8]
	bl	subghz_txrx_receiver_set_ignore_filter
	ldr	r3, [r4, #152]
	ldrb	r2, [r4, #159]	@ zero_extendqisi2
	strb	r2, [r3, #40]
	ldrb	r2, [r4, #158]	@ zero_extendqisi2
	str	r2, [r3, #20]
	movs	r5, #0
	ldrh	r2, [r4, #156]
	str	r2, [r3, #24]
	str	r5, [r3, #44]
	strb	r5, [r4, #204]
	strb	r5, [r3, #32]
	strb	r5, [r3, #49]
	strb	r5, [r4, #216]
	strb	r5, [r3, #56]
	ldr	r0, [r4, #8]
	movs	r1, #1
	bl	subghz_txrx_speaker_set_state
	ldr	r3, [r4, #152]
	ldr	r0, [r4, #8]
	strb	r5, [r3, #48]
	mov	r1, r5
	bl	subghz_txrx_hopper_set_state
	ldr	r3, [r4, #152]
	ldr	r0, [r4, #128]
	strb	r5, [r3, #17]
	mov	r1, r5
	bl	variable_item_list_set_selected_item
	ldr	r0, [r4, #128]
	bl	variable_item_list_reset
	ldr	r0, [r4, #152]
	bl	subghz_last_settings_save
	movs	r1, #121
	b	.L63
.L59:
	add	sp, sp, #28
	@ sp needed
	pop	{r4, r5, pc}
.L65:
	.align	2
.L64:
	.word	433920000
	.word	-1028390912
	.size	subghz_scene_receiver_config_var_list_enter_callback, .-subghz_scene_receiver_config_var_list_enter_callback
	.section	.text.subghz_scene_receiver_config_next_frequency,"ax",%progbits
	.align	1
	.global	subghz_scene_receiver_config_next_frequency
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_scene_receiver_config_next_frequency, %function
subghz_scene_receiver_config_next_frequency:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, r6, r7, lr}
	mov	r7, r0
	ldr	r0, [r1, #8]
	bl	subghz_txrx_get_setting
	movs	r4, #0
	mov	r6, r0
	mov	r5, r4
.L67:
	mov	r0, r6
	bl	subghz_setting_get_frequency_count
	cmp	r0, r4
	bls	.L69
	mov	r1, r4
	mov	r0, r6
	bl	subghz_setting_get_frequency
	cmp	r0, r7
	bne	.L68
	uxtb	r5, r4
.L69:
	mov	r0, r5
	pop	{r3, r4, r5, r6, r7, pc}
.L68:
	mov	r0, r6
	bl	subghz_setting_get_frequency_default_index
	adds	r4, r4, #1
	uxtb	r5, r0
	b	.L67
	.size	subghz_scene_receiver_config_next_frequency, .-subghz_scene_receiver_config_next_frequency
	.section	.text.subghz_scene_receiver_config_next_preset,"ax",%progbits
	.align	1
	.global	subghz_scene_receiver_config_next_preset
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_scene_receiver_config_next_preset, %function
subghz_scene_receiver_config_next_preset:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, lr}
	mov	r6, r0
	ldr	r0, [r1, #8]
	bl	subghz_txrx_get_setting
	movs	r4, #0
	mov	r5, r0
.L72:
	mov	r0, r5
	bl	subghz_setting_get_preset_count
	cmp	r0, r4
	bhi	.L75
	movs	r0, #0
	b	.L74
.L75:
	mov	r1, r4
	mov	r0, r5
	bl	subghz_setting_get_preset_name
	mov	r1, r6
	bl	strcmp
	cbnz	r0, .L73
	uxtb	r0, r4
.L74:
	pop	{r4, r5, r6, pc}
.L73:
	adds	r4, r4, #1
	b	.L72
	.size	subghz_scene_receiver_config_next_preset, .-subghz_scene_receiver_config_next_preset
	.section	.text.subghz_scene_receiver_config_hopper_value_index,"ax",%progbits
	.align	1
	.global	subghz_scene_receiver_config_hopper_value_index
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_scene_receiver_config_hopper_value_index, %function
subghz_scene_receiver_config_hopper_value_index:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	mov	r4, r0
	ldr	r0, [r0, #8]
	bl	subghz_txrx_hopper_get_state
	cbz	r0, .L77
	movs	r1, #0
	ldr	r0, [r4, #128]
	bl	variable_item_list_get
	ldr	r1, .L81
	bl	variable_item_set_current_value_text
	ldr	r3, [r4, #152]
	ldr	r0, .L81+4
	vldr.32	s0, [r3, #52]
	movs	r1, #12
	bl	value_index_float
	uxtb	r0, r0
.L77:
	pop	{r4, pc}
.L82:
	.align	2
.L81:
	.word	.LC2
	.word	hopping_mode_value
	.size	subghz_scene_receiver_config_hopper_value_index, .-subghz_scene_receiver_config_hopper_value_index
	.section	.rodata.subghz_scene_receiver_config_on_enter.str1.1,"aMS",%progbits,1
.LC4:
	.ascii	"Frequency\000"
.LC5:
	.ascii	"Modulation\000"
.LC6:
	.ascii	"Bin RAW\000"
.LC7:
	.ascii	"Turn off\012Repeater\012to do that!\000"
.LC8:
	.ascii	"Repeater\000"
.LC9:
	.ascii	"Remove Duplicates\000"
.LC10:
	.ascii	"Delete Old Signals on Full Memory\000"
.LC11:
	.ascii	"Autosave\000"
.LC12:
	.ascii	"Ignore ReversRB2\000"
.LC13:
	.ascii	"Ignore Alarms\000"
.LC14:
	.ascii	"Ignore Sensors\000"
.LC15:
	.ascii	"Ignore Princeton\000"
.LC16:
	.ascii	"Ignore Nice Flor-S / Nice One\000"
.LC17:
	.ascii	"Sound\000"
.LC18:
	.ascii	"Reset to Default\000"
.LC19:
	.ascii	"Lock Keyboard\000"
.LC20:
	.ascii	"RSSI Threshold:\000"
	.section	.text.subghz_scene_receiver_config_on_enter,"ax",%progbits
	.align	1
	.global	subghz_scene_receiver_config_on_enter
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_scene_receiver_config_on_enter, %function
subghz_scene_receiver_config_on_enter:
	@ args = 0, pretend = 0, frame = 40
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, lr}
	mov	r4, r0
	sub	sp, sp, #52
	ldr	r0, [r0, #8]
	bl	subghz_txrx_get_setting
	ldr	r1, [r4, #8]
	mov	r5, r0
	add	r0, sp, #24
	bl	subghz_txrx_get_preset
	mov	r0, r5
	ldr	r6, [r4, #128]
	bl	subghz_setting_get_frequency_count
	ldr	r3, .L103
	ldr	r1, .L103+4
	str	r4, [sp]
	uxtb	r2, r0
	mov	r0, r6
	bl	variable_item_list_add
	mov	r1, r4
	mov	r6, r0
	ldr	r0, [sp, #28]
	bl	subghz_scene_receiver_config_next_frequency
	mov	r7, r0
	mov	r1, r0
	mov	r0, r6
	bl	variable_item_set_current_value_index
	movs	r3, #0
	mov	r1, r7
	mov	r0, r5
	strd	r3, r3, [sp, #12]
	strh	r3, [sp, #20]	@ movhi
	bl	subghz_setting_get_frequency
	ldr	r1, .L103+8
	udiv	r3, r0, r1
	mls	r2, r1, r3, r0
	movw	r1, #10000
	add	r0, sp, #12
	udiv	r2, r2, r1
	movs	r1, #10
	str	r2, [sp]
	ldr	r2, .L103+12
	bl	snprintf
	add	r1, sp, #12
	mov	r0, r6
	bl	variable_item_set_current_value_text
	mov	r0, r5
	ldr	r6, [r4, #128]
	bl	subghz_setting_get_preset_count
	ldr	r3, .L103+16
	ldr	r1, .L103+20
	str	r4, [sp]
	uxtb	r2, r0
	mov	r0, r6
	bl	variable_item_list_add
	mov	r6, r0
	ldr	r0, [sp, #24]
	bl	furi_string_get_cstr
	mov	r1, r4
	bl	subghz_scene_receiver_config_next_preset
	mov	r1, r0
	mov	r7, r0
	mov	r0, r6
	bl	variable_item_set_current_value_index
	mov	r1, r7
	mov	r0, r5
	bl	subghz_setting_get_preset_name
	mov	r1, r0
	mov	r0, r6
	bl	variable_item_set_current_value_text
	ldr	r0, [r4, #12]
	movs	r1, #11
	bl	scene_manager_get_scene_state
	cmp	r0, #1
	beq	.L84
	mov	r0, r4
	bl	subghz_scene_receiver_config_hopper_value_index
	subs	r5, r0, #0
	ldr	r0, .L103+24
	str	r4, [sp]
	ldr	r3, .L103+28
	ldr	r1, .L103+32
	mov	r2, #12
	it	ne
	movne	r1, r0
	ldr	r0, [r4, #128]
	bl	variable_item_list_add
	mov	r1, r5
	mov	r6, r0
	bl	variable_item_set_current_value_index
	ldr	r3, .L103+36
	mov	r0, r6
	ldr	r1, [r3, r5, lsl #2]
	bl	variable_item_set_current_value_text
.L84:
	ldr	r0, [r4, #12]
	ldr	r5, .L103+40
	movs	r1, #11
	bl	scene_manager_get_scene_state
	cmp	r0, #1
	beq	.L86
	str	r4, [sp]
	ldr	r3, .L103+44
	ldr	r1, .L103+48
	ldr	r0, [r4, #128]
	movs	r2, #2
	bl	variable_item_list_add
	movs	r2, #2
	mov	r6, r0
	ldr	r1, .L103+52
	ldrh	r0, [r4, #156]
	bl	value_index_uint32
	uxtb	r7, r0
	mov	r1, r7
	mov	r0, r6
	bl	variable_item_set_current_value_index
	ldr	r1, [r5, r7, lsl #2]
	mov	r0, r6
	bl	variable_item_set_current_value_text
	ldrb	r1, [r4, #204]	@ zero_extendqisi2
	ldr	r2, .L103+56
	subs	r1, r1, #0
	it	ne
	movne	r1, #1
	mov	r0, r6
	bl	variable_item_set_locked
	str	r4, [sp]
	ldr	r3, .L103+60
	ldr	r1, .L103+64
	ldr	r0, [r4, #128]
	movs	r2, #4
	bl	variable_item_list_add
	movs	r2, #4
	mov	r6, r0
	ldr	r1, .L103+68
	ldrb	r0, [r4, #204]	@ zero_extendqisi2
	bl	value_index_uint32
	uxtb	r7, r0
	mov	r1, r7
	mov	r0, r6
	bl	variable_item_set_current_value_index
	ldr	r3, .L103+72
	mov	r0, r6
	ldr	r1, [r3, r7, lsl #2]
	bl	variable_item_set_current_value_text
	str	r4, [sp]
	ldr	r3, .L103+76
	ldr	r1, .L103+80
	ldr	r0, [r4, #128]
	movs	r2, #2
	bl	variable_item_list_add
	ldrb	r7, [r4, #159]	@ zero_extendqisi2
	mov	r6, r0
	mov	r1, r7
	bl	variable_item_set_current_value_index
	ldr	r1, [r5, r7, lsl #2]
	mov	r0, r6
	bl	variable_item_set_current_value_text
	str	r4, [sp]
	movs	r2, #2
	ldr	r3, .L103+84
	ldr	r1, .L103+88
	ldr	r0, [r4, #128]
	bl	variable_item_list_add
	ldr	r3, [r4, #152]
	ldrb	r7, [r3, #32]	@ zero_extendqisi2
	mov	r6, r0
	mov	r1, r7
	bl	variable_item_set_current_value_index
	ldr	r1, [r5, r7, lsl #2]
	mov	r0, r6
	bl	variable_item_set_current_value_text
	str	r4, [sp]
	movs	r2, #2
	ldr	r3, .L103+92
	ldr	r1, .L103+96
	ldr	r0, [r4, #128]
	bl	variable_item_list_add
	ldr	r3, [r4, #152]
	ldrb	r7, [r3, #49]	@ zero_extendqisi2
	mov	r6, r0
	mov	r1, r7
	bl	variable_item_set_current_value_index
	ldr	r1, [r5, r7, lsl #2]
	mov	r0, r6
	bl	variable_item_set_current_value_text
	str	r4, [sp]
	ldr	r3, .L103+100
	ldr	r1, .L103+104
	ldr	r0, [r4, #128]
	movs	r2, #2
	bl	variable_item_list_add
	ldrb	r6, [r4, #158]	@ zero_extendqisi2
	and	r6, r6, #1
	mov	r7, r0
	mov	r1, r6
	bl	variable_item_set_current_value_index
	ldr	r1, [r5, r6, lsl #2]
	mov	r0, r7
	bl	variable_item_set_current_value_text
	str	r4, [sp]
	ldr	r3, .L103+108
	ldr	r1, .L103+112
	ldr	r0, [r4, #128]
	movs	r2, #2
	bl	variable_item_list_add
	ldrb	r6, [r4, #158]	@ zero_extendqisi2
	ubfx	r6, r6, #1, #1
	mov	r7, r0
	mov	r1, r6
	bl	variable_item_set_current_value_index
	ldr	r1, [r5, r6, lsl #2]
	mov	r0, r7
	bl	variable_item_set_current_value_text
	str	r4, [sp]
	ldr	r3, .L103+116
	ldr	r1, .L103+120
	ldr	r0, [r4, #128]
	movs	r2, #2
	bl	variable_item_list_add
	ldrb	r6, [r4, #158]	@ zero_extendqisi2
	ubfx	r6, r6, #2, #1
	mov	r7, r0
	mov	r1, r6
	bl	variable_item_set_current_value_index
	ldr	r1, [r5, r6, lsl #2]
	mov	r0, r7
	bl	variable_item_set_current_value_text
	str	r4, [sp]
	ldr	r3, .L103+124
	ldr	r1, .L103+128
	ldr	r0, [r4, #128]
	movs	r2, #2
	bl	variable_item_list_add
	ldrb	r6, [r4, #158]	@ zero_extendqisi2
	ubfx	r6, r6, #3, #1
	mov	r7, r0
	mov	r1, r6
	bl	variable_item_set_current_value_index
	ldr	r1, [r5, r6, lsl #2]
	mov	r0, r7
	bl	variable_item_set_current_value_text
	str	r4, [sp]
	ldr	r3, .L103+132
	ldr	r1, .L103+136
	ldr	r0, [r4, #128]
	movs	r2, #2
	bl	variable_item_list_add
	ldrb	r6, [r4, #158]	@ zero_extendqisi2
	ubfx	r6, r6, #4, #1
	mov	r7, r0
	mov	r1, r6
	bl	variable_item_set_current_value_index
	ldr	r1, [r5, r6, lsl #2]
	mov	r0, r7
	bl	variable_item_set_current_value_text
.L86:
	str	r4, [sp]
	ldr	r3, .L103+140
	ldr	r1, .L103+144
	ldr	r0, [r4, #128]
	movs	r2, #2
	bl	variable_item_list_add
	mov	r6, r0
	ldr	r0, [r4, #8]
	bl	subghz_txrx_speaker_get_state
	movs	r2, #2
	ldr	r1, .L103+148
	bl	value_index_uint32
	uxtb	r7, r0
	mov	r1, r7
	mov	r0, r6
	bl	variable_item_set_current_value_index
	ldr	r1, [r5, r7, lsl #2]
	mov	r0, r6
	bl	variable_item_set_current_value_text
	ldr	r0, [r4, #12]
	movs	r1, #11
	bl	scene_manager_get_scene_state
	cmp	r0, #1
	beq	.L87
	movs	r3, #0
	str	r3, [sp]
	ldr	r1, .L103+152
	ldr	r0, [r4, #128]
	movs	r2, #1
	bl	variable_item_list_add
	ldr	r1, .L103+156
	ldr	r0, [r4, #128]
	mov	r2, r4
	bl	variable_item_list_set_enter_callback
.L87:
	ldr	r0, [r4, #12]
	movs	r1, #11
	bl	scene_manager_get_scene_state
	cmp	r0, #1
	beq	.L88
	movs	r3, #0
	str	r3, [sp]
	ldr	r1, .L103+160
	ldr	r0, [r4, #128]
	movs	r2, #1
	bl	variable_item_list_add
	ldr	r1, .L103+156
	ldr	r0, [r4, #128]
	mov	r2, r4
	bl	variable_item_list_set_enter_callback
.L88:
	ldr	r0, [r4, #12]
	movs	r1, #11
	bl	scene_manager_get_scene_state
	cmp	r0, #1
	bne	.L89
	str	r4, [sp]
	ldr	r3, .L103+164
	ldr	r1, .L103+168
	ldr	r0, [r4, #128]
	b	.L104
.L105:
	.align	2
.L103:
	.word	subghz_scene_receiver_config_set_frequency
	.word	.LC4
	.word	1000000
	.word	.LC0
	.word	subghz_scene_receiver_config_set_preset
	.word	.LC5
	.word	.LC3
	.word	subghz_scene_receiver_config_set_hopping
	.word	.LC1
	.word	hopping_mode_text
	.word	combobox_text
	.word	subghz_scene_receiver_config_set_bin_raw
	.word	.LC6
	.word	bin_raw_value
	.word	.LC7
	.word	subghz_scene_receiver_config_set_repeater
	.word	.LC8
	.word	repeater_value
	.word	repeater_text
	.word	subghz_scene_receiver_config_set_duplicates
	.word	.LC9
	.word	subghz_scene_receiver_config_set_delete_old_signals
	.word	.LC10
	.word	subghz_scene_receiver_config_set_autosave
	.word	.LC11
	.word	subghz_scene_receiver_config_set_reversrb2
	.word	.LC12
	.word	subghz_scene_receiver_config_set_alarms
	.word	.LC13
	.word	subghz_scene_receiver_config_set_sensors
	.word	.LC14
	.word	subghz_scene_receiver_config_set_princeton
	.word	.LC15
	.word	subghz_scene_receiver_config_set_niceflors
	.word	.LC16
	.word	subghz_scene_receiver_config_set_speaker
	.word	.LC17
	.word	speaker_value
	.word	.LC18
	.word	subghz_scene_receiver_config_var_list_enter_callback
	.word	.LC19
	.word	subghz_scene_receiver_config_set_raw_threshold_rssi
	.word	.LC20
.L104:
	movs	r2, #11
	bl	variable_item_list_add
	mov	r5, r0
	ldr	r0, [r4, #188]
	bl	subghz_threshold_rssi_get
	movs	r1, #11
	ldr	r0, .L106
	bl	value_index_float
	uxtb	r6, r0
	mov	r1, r6
	mov	r0, r5
	bl	variable_item_set_current_value_index
	ldr	r3, .L106+4
	mov	r0, r5
	ldr	r1, [r3, r6, lsl #2]
	bl	variable_item_set_current_value_text
.L89:
	ldr	r0, [r4, #12]
	ldr	r5, [r4, #128]
	movs	r1, #2
	bl	scene_manager_get_scene_state
	uxtb	r1, r0
	mov	r0, r5
	bl	variable_item_list_set_selected_item
	ldr	r0, [r4, #12]
	movs	r2, #0
	movs	r1, #2
	bl	scene_manager_set_scene_state
	ldr	r0, [r4, #16]
	movs	r1, #7
	bl	view_dispatcher_switch_to_view
	add	sp, sp, #52
	@ sp needed
	pop	{r4, r5, r6, r7, pc}
.L107:
	.align	2
.L106:
	.word	raw_threshold_rssi_value
	.word	raw_threshold_rssi_text
	.size	subghz_scene_receiver_config_on_enter, .-subghz_scene_receiver_config_on_enter
	.section	.text.subghz_scene_receiver_config_on_event,"ax",%progbits
	.align	1
	.global	subghz_scene_receiver_config_on_event
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_scene_receiver_config_on_event, %function
subghz_scene_receiver_config_on_event:
	@ args = 0, pretend = 0, frame = 8
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r4, lr}
	add	r3, sp, #8
	stmdb	r3, {r1, r2}
	ldrb	r3, [sp]	@ zero_extendqisi2
	mov	r4, r0
	cbnz	r3, .L117
	sub	r3, r2, #118
	cmp	r3, #3
	bhi	.L117
	tbb	[pc, r3]
.L111:
	.byte	(.L114-.L111)/2
	.byte	(.L113-.L111)/2
	.byte	(.L112-.L111)/2
	.byte	(.L118-.L111)/2
	.p2align 1
.L114:
	movs	r1, #10
	bl	subghz_rx_key_state_set
	ldr	r0, [r4, #12]
	movs	r1, #15
	bl	scene_manager_next_scene
.L115:
	movs	r0, #1
.L109:
	add	sp, sp, #8
	@ sp needed
	pop	{r4, pc}
.L113:
	ldr	r0, [r0, #196]
	bl	subghz_history_remove_duplicates
.L118:
	ldr	r0, [r4, #12]
	bl	scene_manager_previous_scene
	b	.L115
.L112:
	bl	subghz_lock
	b	.L118
.L117:
	movs	r0, #0
	b	.L109
	.size	subghz_scene_receiver_config_on_event, .-subghz_scene_receiver_config_on_event
	.section	.text.subghz_scene_receiver_config_on_exit,"ax",%progbits
	.align	1
	.global	subghz_scene_receiver_config_on_exit
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_scene_receiver_config_on_exit, %function
subghz_scene_receiver_config_on_exit:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	ldrb	r3, [r0, #205]	@ zero_extendqisi2
	push	{r4, lr}
	mov	r4, r0
	cbz	r3, .L120
	ldr	r3, [r0, #152]
	movs	r2, #2
	str	r2, [r3, #24]
.L120:
	movs	r1, #0
	ldr	r0, [r4, #128]
	bl	variable_item_list_set_selected_item
	ldr	r0, [r4, #128]
	bl	variable_item_list_reset
	ldr	r0, [r4, #152]
	bl	subghz_last_settings_save
	ldr	r0, [r4, #12]
	movs	r2, #0
	pop	{r4, lr}
	movs	r1, #11
	b	scene_manager_set_scene_state
	.size	subghz_scene_receiver_config_on_exit, .-subghz_scene_receiver_config_on_exit
	.global	repeater_value
	.section	.rodata.repeater_value,"a"
	.align	2
	.type	repeater_value, %object
	.size	repeater_value, 16
repeater_value:
	.word	0
	.word	1
	.word	2
	.word	3
	.global	repeater_text
	.section	.rodata.str1.1,"aMS",%progbits,1
.LC21:
	.ascii	"OFF\000"
.LC22:
	.ascii	"Normal\000"
.LC23:
	.ascii	"Long\000"
.LC24:
	.ascii	"Short\000"
	.section	.rodata.repeater_text,"a"
	.align	2
	.type	repeater_text, %object
	.size	repeater_text, 16
repeater_text:
	.word	.LC21
	.word	.LC22
	.word	.LC23
	.word	.LC24
	.global	hopping_mode_value
	.section	.rodata.hopping_mode_value,"a"
	.align	2
	.type	hopping_mode_value, %object
	.size	hopping_mode_value, 48
hopping_mode_value:
	.word	2143289344
	.word	-1028390912
	.word	-1029046272
	.word	-1029701632
	.word	-1030356992
	.word	-1031012352
	.word	-1031667712
	.word	-1032847360
	.word	-1034158080
	.word	-1035468800
	.word	-1036779520
	.word	-1038090240
	.global	hopping_mode_text
	.section	.rodata.str1.1
.LC25:
	.ascii	"-90dBm\000"
.LC26:
	.ascii	"-85dBm\000"
.LC27:
	.ascii	"-80dBm\000"
.LC28:
	.ascii	"-75dBm\000"
.LC29:
	.ascii	"-70dBm\000"
.LC30:
	.ascii	"-65dBm\000"
.LC31:
	.ascii	"-60dBm\000"
.LC32:
	.ascii	"-55dBm\000"
.LC33:
	.ascii	"-50dBm\000"
.LC34:
	.ascii	"-45dBm\000"
.LC35:
	.ascii	"-40dBm\000"
	.section	.rodata.hopping_mode_text,"a"
	.align	2
	.type	hopping_mode_text, %object
	.size	hopping_mode_text, 48
hopping_mode_text:
	.word	.LC21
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
	.word	.LC35
	.global	combobox_text
	.section	.rodata.str1.1
.LC36:
	.ascii	"ON\000"
	.section	.rodata.combobox_text,"a"
	.align	2
	.type	combobox_text, %object
	.size	combobox_text, 8
combobox_text:
	.word	.LC21
	.word	.LC36
	.global	bin_raw_value
	.section	.rodata.bin_raw_value,"a"
	.align	2
	.type	bin_raw_value, %object
	.size	bin_raw_value, 8
bin_raw_value:
	.word	2
	.word	1026
	.global	speaker_value
	.section	.rodata.speaker_value,"a"
	.align	2
	.type	speaker_value, %object
	.size	speaker_value, 8
speaker_value:
	.word	1
	.word	2
	.global	hopping_value
	.section	.rodata.hopping_value,"a"
	.align	2
	.type	hopping_value, %object
	.size	hopping_value, 8
hopping_value:
	.word	0
	.word	1
	.global	raw_threshold_rssi_value
	.section	.rodata.raw_threshold_rssi_value,"a"
	.align	2
	.type	raw_threshold_rssi_value, %object
	.size	raw_threshold_rssi_value, 44
raw_threshold_rssi_value:
	.word	-1028390912
	.word	-1029046272
	.word	-1029701632
	.word	-1030356992
	.word	-1031012352
	.word	-1031667712
	.word	-1032847360
	.word	-1034158080
	.word	-1035468800
	.word	-1036779520
	.word	-1038090240
	.global	raw_threshold_rssi_text
	.section	.rodata.str1.1
.LC37:
	.ascii	"-----\000"
.LC38:
	.ascii	"-85.0\000"
.LC39:
	.ascii	"-80.0\000"
.LC40:
	.ascii	"-75.0\000"
.LC41:
	.ascii	"-70.0\000"
.LC42:
	.ascii	"-65.0\000"
.LC43:
	.ascii	"-60.0\000"
.LC44:
	.ascii	"-55.0\000"
.LC45:
	.ascii	"-50.0\000"
.LC46:
	.ascii	"-45.0\000"
.LC47:
	.ascii	"-40.0\000"
	.section	.rodata.raw_threshold_rssi_text,"a"
	.align	2
	.type	raw_threshold_rssi_text, %object
	.size	raw_threshold_rssi_text, 44
raw_threshold_rssi_text:
	.word	.LC37
	.word	.LC38
	.word	.LC39
	.word	.LC40
	.word	.LC41
	.word	.LC42
	.word	.LC43
	.word	.LC44
	.word	.LC45
	.word	.LC46
	.word	.LC47
