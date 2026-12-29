@ Main firmware build of targets/f7/furi_hal/furi_hal_bt.c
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
	.file	"furi_hal_bt.c"
	.text
	.section	.rodata.furi_hal_bt_init.str1.1,"aMS",%progbits,1
@ Furi log format
.LC0:
	.ascii	"Start BT initialization\000"
.LC1:
	.ascii	"FuriHalBt\000"
	.section	.text.furi_hal_bt_init,"ax",%progbits
	.align	1
	.global	furi_hal_bt_init
	.syntax unified
	.thumb
	.thumb_func
	.type	furi_hal_bt_init, %function
furi_hal_bt_init:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	ldr	r2, .L5
	ldr	r1, .L5+4
	ldr	r4, .L5+8
	movs	r0, #4
	bl	furi_log_print_format
	movs	r0, #20
	bl	furi_hal_bus_enable
	movs	r0, #21
	bl	furi_hal_bus_enable
	movs	r0, #18
	bl	furi_hal_bus_enable
	movs	r0, #17
	bl	furi_hal_bus_enable
	movs	r0, #4
	bl	furi_hal_bus_enable
	ldr	r0, [r4]
	cbnz	r0, .L2
	bl	furi_mutex_alloc
	str	r0, [r4]
	cbnz	r0, .L2
.L4:
	mov	ip, #2
	.syntax unified
	sukima32:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L2:
	ldr	r3, .L5+12
	ldr	r2, [r3, #148]
	ldr	r3, .L5+16
	cmp	r2, r3
	bne	.L4
	pop	{r4, lr}
	b	ble_glue_init
.L6:
	.align	2
.L5:
	.word	.LC0
	.word	.LC1
	.word	furi_hal_bt
	.word	1476400128
	.word	-2147482624
	.size	furi_hal_bt_init, .-furi_hal_bt_init
	.section	.text.furi_hal_bt_lock_core2,"ax",%progbits
	.align	1
	.global	furi_hal_bt_lock_core2
	.syntax unified
	.thumb
	.thumb_func
	.type	furi_hal_bt_lock_core2, %function
furi_hal_bt_lock_core2:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, lr}
	ldr	r3, .L11
	ldr	r0, [r3]
	cbnz	r0, .L8
.L10:
	mov	ip, #2
	.syntax unified
	sukima70:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L8:
	mov	r1, #-1
	bl	furi_mutex_acquire
	cmp	r0, #0
	bne	.L10
	pop	{r3, pc}
.L12:
	.align	2
.L11:
	.word	furi_hal_bt
	.size	furi_hal_bt_lock_core2, .-furi_hal_bt_lock_core2
	.section	.text.furi_hal_bt_unlock_core2,"ax",%progbits
	.align	1
	.global	furi_hal_bt_unlock_core2
	.syntax unified
	.thumb
	.thumb_func
	.type	furi_hal_bt_unlock_core2, %function
furi_hal_bt_unlock_core2:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, lr}
	ldr	r3, .L17
	ldr	r0, [r3]
	cbnz	r0, .L14
.L16:
	mov	ip, #2
	.syntax unified
	sukima103:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L14:
	bl	furi_mutex_release
	cmp	r0, #0
	bne	.L16
	pop	{r3, pc}
.L18:
	.align	2
.L17:
	.word	furi_hal_bt
	.size	furi_hal_bt_unlock_core2, .-furi_hal_bt_unlock_core2
	.section	.text.furi_hal_bt_get_radio_stack,"ax",%progbits
	.align	1
	.global	furi_hal_bt_get_radio_stack
	.syntax unified
	.thumb
	.thumb_func
	.type	furi_hal_bt_get_radio_stack, %function
furi_hal_bt_get_radio_stack:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	ldr	r3, .L20
	ldrb	r0, [r3, #4]	@ zero_extendqisi2
	bx	lr
.L21:
	.align	2
.L20:
	.word	furi_hal_bt
	.size	furi_hal_bt_get_radio_stack, .-furi_hal_bt_get_radio_stack
	.section	.text.furi_hal_bt_is_gatt_gap_supported,"ax",%progbits
	.align	1
	.global	furi_hal_bt_is_gatt_gap_supported
	.syntax unified
	.thumb
	.thumb_func
	.type	furi_hal_bt_is_gatt_gap_supported, %function
furi_hal_bt_is_gatt_gap_supported:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	ldr	r3, .L23
	ldrb	r0, [r3, #4]	@ zero_extendqisi2
	subs	r0, r0, #1
	cmp	r0, #1
	ite	hi
	movhi	r0, #0
	movls	r0, #1
	bx	lr
.L24:
	.align	2
.L23:
	.word	furi_hal_bt
	.size	furi_hal_bt_is_gatt_gap_supported, .-furi_hal_bt_is_gatt_gap_supported
	.section	.text.furi_hal_bt_is_testing_supported,"ax",%progbits
	.align	1
	.global	furi_hal_bt_is_testing_supported
	.syntax unified
	.thumb
	.thumb_func
	.type	furi_hal_bt_is_testing_supported, %function
furi_hal_bt_is_testing_supported:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	ldr	r3, .L26
	ldrb	r0, [r3, #4]	@ zero_extendqisi2
	subs	r3, r0, #2
	rsbs	r0, r3, #0
	adcs	r0, r0, r3
	bx	lr
.L27:
	.align	2
.L26:
	.word	furi_hal_bt
	.size	furi_hal_bt_is_testing_supported, .-furi_hal_bt_is_testing_supported
	.section	.text.furi_hal_bt_check_profile_type,"ax",%progbits
	.align	1
	.global	furi_hal_bt_check_profile_type
	.syntax unified
	.thumb
	.thumb_func
	.type	furi_hal_bt_check_profile_type, %function
furi_hal_bt_check_profile_type:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	cbz	r0, .L29
	cbz	r1, .L31
	ldr	r0, [r0]
	subs	r3, r0, r1
	rsbs	r0, r3, #0
	adcs	r0, r0, r3
	bx	lr
.L31:
	mov	r0, r1
.L29:
	bx	lr
	.size	furi_hal_bt_check_profile_type, .-furi_hal_bt_check_profile_type
	.section	.rodata.furi_hal_bt_start_app.str1.1,"aMS",%progbits,1
@ Furi log format
.LC2:
	.ascii	"Can't start BLE App - radio stack did n"
	.ascii	"ot start\000"
@ Furi log format
.LC3:
	.ascii	"Can't start Ble App - unsupported radio"
	.ascii	" stack\000"
@ Furi log format
.LC4:
	.ascii	"Failed to init GAP\000"
	.section	.text.furi_hal_bt_start_app,"ax",%progbits
	.align	1
	.global	furi_hal_bt_start_app
	.syntax unified
	.thumb
	.thumb_func
	.type	furi_hal_bt_start_app, %function
furi_hal_bt_start_app:
	@ args = 4, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, r8, lr}
	mov	r4, r0
	mov	r5, r1
	mov	r6, r2
	mov	r7, r3
	cbnz	r3, .L33
.L46:
	mov	ip, #2
	.syntax unified
	sukima233:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L33:
	cmp	r0, #0
	beq	.L46
	cmp	r2, #0
	beq	.L46
	ldr	r8, .L47+20
	ldr	r3, [r8]
	cmp	r3, #0
	bne	.L46
	bl	ble_glue_is_radio_stack_ready
	cbnz	r0, .L37
	ldr	r2, .L47
.L44:
	ldr	r1, .L47+4
	movs	r0, #2
	bl	furi_log_print_format
.L38:
	ldr	r0, [r8]
	pop	{r4, r5, r6, r7, r8, pc}
.L37:
	bl	furi_hal_bt_is_gatt_gap_supported
	cbnz	r0, .L39
	ldr	r2, .L47+8
	b	.L44
.L39:
	ldr	r3, [r4, #8]
	ldr	r0, .L47+12
	mov	r1, r5
	blx	r3
	ldr	r3, [sp, #24]
	ldr	r0, .L47+12
	mov	r2, r7
	mov	r1, r6
	bl	gap_init
	cbnz	r0, .L40
	bl	gap_thread_stop
	ldr	r2, .L47+16
	b	.L44
.L40:
	bl	furi_hal_bt_is_gatt_gap_supported
	cmp	r0, #0
	beq	.L38
	ldr	r3, [r4]
	mov	r0, r5
	blx	r3
	str	r0, [r8]
	b	.L38
.L48:
	.align	2
.L47:
	.word	.LC2
	.word	.LC1
	.word	.LC3
	.word	current_config
	.word	.LC4
	.word	current_profile
	.size	furi_hal_bt_start_app, .-furi_hal_bt_start_app
	.section	.text.furi_hal_bt_is_active,"ax",%progbits
	.align	1
	.global	furi_hal_bt_is_active
	.syntax unified
	.thumb
	.thumb_func
	.type	furi_hal_bt_is_active, %function
furi_hal_bt_is_active:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, lr}
	bl	gap_get_state
	cmp	r0, #1
	ite	ls
	movls	r0, #0
	movhi	r0, #1
	pop	{r3, pc}
	.size	furi_hal_bt_is_active, .-furi_hal_bt_is_active
	.section	.text.furi_hal_bt_start_advertising,"ax",%progbits
	.align	1
	.global	furi_hal_bt_start_advertising
	.syntax unified
	.thumb
	.thumb_func
	.type	furi_hal_bt_start_advertising, %function
furi_hal_bt_start_advertising:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, lr}
	bl	gap_get_state
	cmp	r0, #1
	bne	.L50
	pop	{r3, lr}
	b	gap_start_advertising
.L50:
	pop	{r3, pc}
	.size	furi_hal_bt_start_advertising, .-furi_hal_bt_start_advertising
	.section	.text.furi_hal_bt_stop_advertising,"ax",%progbits
	.align	1
	.global	furi_hal_bt_stop_advertising
	.syntax unified
	.thumb
	.thumb_func
	.type	furi_hal_bt_stop_advertising, %function
furi_hal_bt_stop_advertising:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, lr}
	bl	furi_hal_bt_is_active
	cbz	r0, .L52
	bl	gap_stop_advertising
.L54:
	bl	furi_hal_bt_is_active
	cbnz	r0, .L55
.L52:
	pop	{r3, pc}
.L55:
	movs	r0, #1
	bl	furi_delay_tick
	b	.L54
	.size	furi_hal_bt_stop_advertising, .-furi_hal_bt_stop_advertising
	.section	.text.furi_hal_bt_update_battery_level,"ax",%progbits
	.align	1
	.global	furi_hal_bt_update_battery_level
	.syntax unified
	.thumb
	.thumb_func
	.type	furi_hal_bt_update_battery_level, %function
furi_hal_bt_update_battery_level:
	@ args = 0, pretend = 0, frame = 8
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r2, lr}
	movs	r1, #0
	strb	r0, [sp, #7]
	add	r0, sp, #7
	bl	ble_svc_battery_state_update
	add	sp, sp, #12
	@ sp needed
	ldr	pc, [sp], #4
	.size	furi_hal_bt_update_battery_level, .-furi_hal_bt_update_battery_level
	.section	.text.furi_hal_bt_update_power_state,"ax",%progbits
	.align	1
	.global	furi_hal_bt_update_power_state
	.syntax unified
	.thumb
	.thumb_func
	.type	furi_hal_bt_update_power_state, %function
furi_hal_bt_update_power_state:
	@ args = 0, pretend = 0, frame = 8
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r2, lr}
	strb	r0, [sp, #7]
	add	r1, sp, #7
	movs	r0, #0
	bl	ble_svc_battery_state_update
	add	sp, sp, #12
	@ sp needed
	ldr	pc, [sp], #4
	.size	furi_hal_bt_update_power_state, .-furi_hal_bt_update_power_state
	.section	.text.furi_hal_bt_get_key_storage_buff,"ax",%progbits
	.align	1
	.global	furi_hal_bt_get_key_storage_buff
	.syntax unified
	.thumb
	.thumb_func
	.type	furi_hal_bt_get_key_storage_buff, %function
furi_hal_bt_get_key_storage_buff:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	b	ble_app_get_key_storage_buff
	.size	furi_hal_bt_get_key_storage_buff, .-furi_hal_bt_get_key_storage_buff
	.section	.text.furi_hal_bt_set_key_storage_change_callback,"ax",%progbits
	.align	1
	.global	furi_hal_bt_set_key_storage_change_callback
	.syntax unified
	.thumb
	.thumb_func
	.type	furi_hal_bt_set_key_storage_change_callback, %function
furi_hal_bt_set_key_storage_change_callback:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, lr}
	cbnz	r0, .L61
	mov	ip, #2
	.syntax unified
	sukima443:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L61:
	pop	{r3, lr}
	b	ble_glue_set_key_storage_changed_callback
	.size	furi_hal_bt_set_key_storage_change_callback, .-furi_hal_bt_set_key_storage_change_callback
	.section	.text.furi_hal_bt_nvm_sram_sem_acquire,"ax",%progbits
	.align	1
	.global	furi_hal_bt_nvm_sram_sem_acquire
	.syntax unified
	.thumb
	.thumb_func
	.type	furi_hal_bt_nvm_sram_sem_acquire, %function
furi_hal_bt_nvm_sram_sem_acquire:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, lr}
	ldr	r4, .L65
	ldr	r5, .L65+4
.L64:
	ldr	r3, [r4, #160]
	cmp	r3, r5
	beq	.L62
	bl	furi_thread_yield
	b	.L64
.L62:
	pop	{r3, r4, r5, pc}
.L66:
	.align	2
.L65:
	.word	1476400128
	.word	-2147482624
	.size	furi_hal_bt_nvm_sram_sem_acquire, .-furi_hal_bt_nvm_sram_sem_acquire
	.section	.text.furi_hal_bt_nvm_sram_sem_release,"ax",%progbits
	.align	1
	.global	furi_hal_bt_nvm_sram_sem_release
	.syntax unified
	.thumb
	.thumb_func
	.type	furi_hal_bt_nvm_sram_sem_release, %function
furi_hal_bt_nvm_sram_sem_release:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	ldr	r3, .L68
	mov	r2, #1024
	str	r2, [r3, #32]
	bx	lr
.L69:
	.align	2
.L68:
	.word	1476400128
	.size	furi_hal_bt_nvm_sram_sem_release, .-furi_hal_bt_nvm_sram_sem_release
	.section	.rodata.furi_hal_bt_clear_white_list.str1.1,"aMS",%progbits,1
@ Furi log format
.LC5:
	.ascii	"Clear while list failed with status %d\000"
	.section	.text.furi_hal_bt_clear_white_list,"ax",%progbits
	.align	1
	.global	furi_hal_bt_clear_white_list
	.syntax unified
	.thumb
	.thumb_func
	.type	furi_hal_bt_clear_white_list, %function
furi_hal_bt_clear_white_list:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	bl	furi_hal_bt_nvm_sram_sem_acquire
	bl	aci_gap_clear_security_db
	mov	r4, r0
	cbz	r0, .L71
	mov	r3, r0
	ldr	r2, .L75
	ldr	r1, .L75+4
	movs	r0, #2
	bl	furi_log_print_format
.L71:
	ldr	r3, .L75+8
	mov	r2, #1024
	subs	r0, r4, #0
	str	r2, [r3, #32]
	it	ne
	movne	r0, #1
	pop	{r4, pc}
.L76:
	.align	2
.L75:
	.word	.LC5
	.word	.LC1
	.word	1476400128
	.size	furi_hal_bt_clear_white_list, .-furi_hal_bt_clear_white_list
	.section	.rodata.furi_hal_bt_dump_state.str1.1,"aMS",%progbits,1
.LC6:
	.ascii	"Ret: %d, HCI_Version: %d, HCI_Revision: %d, LMP_PAL"
	.ascii	"_Version: %d, Manufacturer_Name: %d, LMP_PAL_Subver"
	.ascii	"sion: %d\000"
.LC7:
	.ascii	"BLE not ready\000"
	.section	.text.furi_hal_bt_dump_state,"ax",%progbits
	.align	1
	.global	furi_hal_bt_dump_state
	.syntax unified
	.thumb
	.thumb_func
	.type	furi_hal_bt_dump_state, %function
furi_hal_bt_dump_state:
	@ args = 0, pretend = 0, frame = 8
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	mov	r4, r0
	sub	sp, sp, #24
	cbnz	r0, .L78
	mov	ip, #2
	.syntax unified
	sukima549:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L78:
	bl	ble_glue_is_alive
	cbz	r0, .L79
	add	r3, sp, #22
	str	r3, [sp]
	add	r2, sp, #17
	add	r3, sp, #20
	add	r1, sp, #18
	add	r0, sp, #16
	bl	hci_read_local_version_information
	ldrh	r3, [sp, #22]
	str	r3, [sp, #12]
	ldrh	r3, [sp, #20]
	str	r3, [sp, #8]
	ldrb	r3, [sp, #17]	@ zero_extendqisi2
	str	r3, [sp, #4]
	ldrh	r3, [sp, #18]
	str	r3, [sp]
	mov	r2, r0
	ldrb	r3, [sp, #16]	@ zero_extendqisi2
	ldr	r1, .L82
	mov	r0, r4
	bl	furi_string_cat_printf
	add	sp, sp, #24
	@ sp needed
	pop	{r4, pc}
.L79:
	ldr	r1, .L82+4
	mov	r0, r4
	add	sp, sp, #24
	@ sp needed
	pop	{r4, lr}
	b	furi_string_cat_printf
.L83:
	.align	2
.L82:
	.word	.LC6
	.word	.LC7
	.size	furi_hal_bt_dump_state, .-furi_hal_bt_dump_state
	.section	.text.furi_hal_bt_is_alive,"ax",%progbits
	.align	1
	.global	furi_hal_bt_is_alive
	.syntax unified
	.thumb
	.thumb_func
	.type	furi_hal_bt_is_alive, %function
furi_hal_bt_is_alive:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	b	ble_glue_is_alive
	.size	furi_hal_bt_is_alive, .-furi_hal_bt_is_alive
	.section	.text.furi_hal_bt_start_tone_tx,"ax",%progbits
	.align	1
	.global	furi_hal_bt_start_tone_tx
	.syntax unified
	.thumb
	.thumb_func
	.type	furi_hal_bt_start_tone_tx, %function
furi_hal_bt_start_tone_tx:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	mov	r4, r0
	movs	r0, #0
	bl	aci_hal_set_tx_power_level
	mov	r0, r4
	movs	r1, #0
	pop	{r4, lr}
	b	aci_hal_tone_start
	.size	furi_hal_bt_start_tone_tx, .-furi_hal_bt_start_tone_tx
	.section	.text.furi_hal_bt_stop_tone_tx,"ax",%progbits
	.align	1
	.global	furi_hal_bt_stop_tone_tx
	.syntax unified
	.thumb
	.thumb_func
	.type	furi_hal_bt_stop_tone_tx, %function
furi_hal_bt_stop_tone_tx:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	b	aci_hal_tone_stop
	.size	furi_hal_bt_stop_tone_tx, .-furi_hal_bt_stop_tone_tx
	.section	.text.furi_hal_bt_start_packet_tx,"ax",%progbits
	.align	1
	.global	furi_hal_bt_start_packet_tx
	.syntax unified
	.thumb
	.thumb_func
	.type	furi_hal_bt_start_packet_tx, %function
furi_hal_bt_start_packet_tx:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	mov	r3, r2
	mov	r2, r1
	movs	r1, #37
	b	hci_le_transmitter_test_v2
	.size	furi_hal_bt_start_packet_tx, .-furi_hal_bt_start_packet_tx
	.section	.text.furi_hal_bt_start_packet_rx,"ax",%progbits
	.align	1
	.global	furi_hal_bt_start_packet_rx
	.syntax unified
	.thumb
	.thumb_func
	.type	furi_hal_bt_start_packet_rx, %function
furi_hal_bt_start_packet_rx:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	movs	r2, #0
	b	hci_le_receiver_test_v2
	.size	furi_hal_bt_start_packet_rx, .-furi_hal_bt_start_packet_rx
	.section	.text.furi_hal_bt_stop_packet_test,"ax",%progbits
	.align	1
	.global	furi_hal_bt_stop_packet_test
	.syntax unified
	.thumb
	.thumb_func
	.type	furi_hal_bt_stop_packet_test, %function
furi_hal_bt_stop_packet_test:
	@ args = 0, pretend = 0, frame = 8
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r2, lr}
	movs	r3, #0
	add	r0, sp, #6
	strh	r3, [sp, #6]	@ movhi
	bl	hci_le_test_end
	ldrh	r0, [sp, #6]
	add	sp, sp, #12
	@ sp needed
	ldr	pc, [sp], #4
	.size	furi_hal_bt_stop_packet_test, .-furi_hal_bt_stop_packet_test
	.section	.text.furi_hal_bt_start_rx,"ax",%progbits
	.align	1
	.global	furi_hal_bt_start_rx
	.syntax unified
	.thumb
	.thumb_func
	.type	furi_hal_bt_start_rx, %function
furi_hal_bt_start_rx:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	b	aci_hal_rx_start
	.size	furi_hal_bt_start_rx, .-furi_hal_bt_start_rx
	.section	.text.furi_hal_bt_get_rssi,"ax",%progbits
	.align	1
	.global	furi_hal_bt_get_rssi
	.syntax unified
	.thumb
	.thumb_func
	.type	furi_hal_bt_get_rssi, %function
furi_hal_bt_get_rssi:
	@ args = 0, pretend = 0, frame = 8
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r2, lr}
	add	r0, sp, #4
	bl	aci_hal_read_raw_rssi
	cbnz	r0, .L95
	ldrh	r2, [sp, #4]
	vldr.32	s0, .L98
	cbz	r2, .L91
	ldrb	r3, [sp, #6]	@ zero_extendqisi2
	cmp	r3, #11
	bhi	.L91
	vmov	s15, r3	@ int
	vcvt.f32.s32	s15, s15
	vmov.f32	s14, #6.0e+0
	vfma.f32	s0, s15, s14
.L93:
	cmp	r2, #30
	bgt	.L94
	movw	r1, #417
	movw	r3, #18080
	mla	r3, r1, r2, r3
	asrs	r3, r3, #10
	vmov	s15, r3	@ int
	vcvt.f32.s32	s15, s15
	vadd.f32	s0, s15, s0
.L91:
	add	sp, sp, #12
	@ sp needed
	ldr	pc, [sp], #4
.L94:
	vadd.f32	s0, s0, s14
	asrs	r2, r2, #1
	b	.L93
.L95:
	vldr.32	s0, .L98+4
	b	.L91
.L99:
	.align	2
.L98:
	.word	-1023541248
	.word	0
	.size	furi_hal_bt_get_rssi, .-furi_hal_bt_get_rssi
	.section	.text.furi_hal_bt_get_transmitted_packets,"ax",%progbits
	.align	1
	.global	furi_hal_bt_get_transmitted_packets
	.syntax unified
	.thumb
	.thumb_func
	.type	furi_hal_bt_get_transmitted_packets, %function
furi_hal_bt_get_transmitted_packets:
	@ args = 0, pretend = 0, frame = 8
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r2, lr}
	movs	r3, #0
	add	r0, sp, #4
	str	r3, [sp, #4]
	bl	aci_hal_le_tx_test_packet_number
	ldr	r0, [sp, #4]
	add	sp, sp, #12
	@ sp needed
	ldr	pc, [sp], #4
	.size	furi_hal_bt_get_transmitted_packets, .-furi_hal_bt_get_transmitted_packets
	.section	.text.furi_hal_bt_stop_rx,"ax",%progbits
	.align	1
	.global	furi_hal_bt_stop_rx
	.syntax unified
	.thumb
	.thumb_func
	.type	furi_hal_bt_stop_rx, %function
furi_hal_bt_stop_rx:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	b	aci_hal_rx_stop
	.size	furi_hal_bt_stop_rx, .-furi_hal_bt_stop_rx
	.section	.rodata.furi_hal_bt_ensure_c2_mode.str1.1,"aMS",%progbits,1
.LC8:
	.ascii	"Waiting for FUS->radio stack transition\000"
@ Furi log format
.LC9:
	.ascii	"Failed to switch C2 mode: %d\000"
	.section	.text.furi_hal_bt_ensure_c2_mode,"ax",%progbits
	.align	1
	.global	furi_hal_bt_ensure_c2_mode
	.syntax unified
	.thumb
	.thumb_func
	.type	furi_hal_bt_ensure_c2_mode, %function
furi_hal_bt_ensure_c2_mode:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, lr}
	bl	ble_glue_force_c2_mode
	cmp	r0, #1
	mov	r3, r0
	beq	.L103
	cmp	r0, #3
	bne	.L104
	movw	r0, #10000
	bl	furi_delay_ms
	ldr	ip, .L106+8
	.syntax unified
	sukima795:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L104:
	movs	r0, #2
	ldr	r2, .L106
	ldr	r1, .L106+4
	bl	furi_log_print_format
	movs	r0, #0
.L103:
	pop	{r3, pc}
.L107:
	.align	2
.L106:
	.word	.LC9
	.word	.LC1
	.word	.LC8
	.size	furi_hal_bt_ensure_c2_mode, .-furi_hal_bt_ensure_c2_mode
	.section	.rodata.furi_hal_bt_start_radio_stack.str1.1,"aMS",%progbits,1
@ Furi log format
.LC10:
	.ascii	"Core2 start failed\000"
@ Furi log format
.LC11:
	.ascii	"Unsupported radio stack\000"
@ Furi log format
.LC12:
	.ascii	"Failed to start radio stack\000"
	.section	.text.furi_hal_bt_start_radio_stack,"ax",%progbits
	.align	1
	.global	furi_hal_bt_start_radio_stack
	.syntax unified
	.thumb
	.thumb_func
	.type	furi_hal_bt_start_radio_stack, %function
furi_hal_bt_start_radio_stack:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	bl	furi_hal_bt_lock_core2
	ldr	r3, .L127
	ldr	r2, [r3, #148]
	ldr	r3, .L127+4
	cmp	r2, r3
	beq	.L109
	mov	ip, #2
	.syntax unified
	sukima833:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L109:
	mov	r0, #1000
	bl	ble_glue_wait_for_c2_start
	cbnz	r0, .L110
	ldr	r2, .L127+8
.L126:
	ldr	r1, .L127+12
	movs	r0, #2
	bl	furi_log_print_format
	b	.L111
.L110:
	movs	r0, #2
	bl	furi_hal_bt_ensure_c2_mode
	cbnz	r0, .L112
.L111:
	movs	r4, #0
.L113:
	bl	furi_hal_bt_unlock_core2
	bl	gap_extra_beacon_init
	mov	r0, r4
	pop	{r4, pc}
.L112:
	bl	ble_glue_get_c2_info
	ldrb	r1, [r0, #10]	@ zero_extendqisi2
	ldrb	r2, [r0, #1]	@ zero_extendqisi2
	ldrb	r3, [r0, #2]	@ zero_extendqisi2
	cmp	r1, #3
	bne	.L114
	cbz	r2, .L115
	cmp	r3, #11
	bhi	.L118
.L115:
	ldr	r2, .L127+16
	b	.L126
.L114:
	cmp	r1, #1
	bne	.L117
	cmp	r2, #0
	beq	.L115
	cmp	r3, #11
	bls	.L115
	movs	r3, #2
	b	.L116
.L117:
	ldr	r3, .L127+20
	movs	r2, #0
	strb	r2, [r3, #4]
	b	.L115
.L118:
	movs	r3, #1
.L116:
	ldr	r2, .L127+20
	strb	r3, [r2, #4]
	bl	ble_glue_start
	mov	r4, r0
	cmp	r0, #0
	bne	.L113
	ldr	r2, .L127+24
	ldr	r1, .L127+12
	movs	r0, #2
	bl	furi_log_print_format
	bl	ble_app_deinit
	bl	ble_glue_stop
	b	.L111
.L128:
	.align	2
.L127:
	.word	1476400128
	.word	-2147482624
	.word	.LC10
	.word	.LC1
	.word	.LC11
	.word	furi_hal_bt
	.word	.LC12
	.size	furi_hal_bt_start_radio_stack, .-furi_hal_bt_start_radio_stack
	.section	.rodata.furi_hal_bt_reinit.str1.1,"aMS",%progbits,1
@ Furi log format
.LC13:
	.ascii	"Disconnect and stop advertising\000"
@ Furi log format
.LC14:
	.ascii	"Stop current profile services\000"
@ Furi log format
.LC15:
	.ascii	"Stop BLE related RTOS threads\000"
@ Furi log format
.LC16:
	.ascii	"Reset SHCI\000"
	.section	.text.furi_hal_bt_reinit,"ax",%progbits
	.align	1
	.global	furi_hal_bt_reinit
	.syntax unified
	.thumb
	.thumb_func
	.type	furi_hal_bt_reinit, %function
furi_hal_bt_reinit:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	ldr	r4, .L135
	bl	furi_hal_bt_lock_core2
	bl	furi_hal_power_insomnia_enter
	ldr	r2, .L135+4
	ldr	r1, .L135+8
	movs	r0, #4
	bl	furi_log_print_format
	bl	furi_hal_bt_stop_advertising
	ldr	r3, [r4]
	cbz	r3, .L130
	ldr	r2, .L135+12
	ldr	r1, .L135+8
	movs	r0, #4
	bl	furi_log_print_format
	ldr	r0, [r4]
	ldr	r3, [r0]
	ldr	r3, [r3, #4]
	blx	r3
	movs	r3, #0
	str	r3, [r4]
.L130:
	bl	hci_reset
	ldr	r2, .L135+16
	ldr	r1, .L135+8
	movs	r0, #4
	bl	furi_log_print_format
	bl	gap_thread_stop
	bl	ble_app_deinit
	ldr	r2, .L135+20
	ldr	r1, .L135+8
	movs	r0, #4
	bl	furi_log_print_format
	bl	ble_glue_reinit_c2
	cbnz	r0, .L131
	mov	ip, #2
	.syntax unified
	sukima990:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L131:
	bl	ble_glue_stop
	movs	r0, #100
	bl	furi_delay_ms
	movs	r0, #20
	bl	furi_hal_bus_disable
	movs	r0, #21
	bl	furi_hal_bus_disable
	movs	r0, #18
	bl	furi_hal_bus_disable
	movs	r0, #17
	bl	furi_hal_bus_disable
	movs	r0, #4
	bl	furi_hal_bus_disable
	bl	furi_hal_bt_init
	bl	furi_hal_bt_unlock_core2
	bl	furi_hal_bt_start_radio_stack
	pop	{r4, lr}
	b	furi_hal_power_insomnia_exit
.L136:
	.align	2
.L135:
	.word	current_profile
	.word	.LC13
	.word	.LC1
	.word	.LC14
	.word	.LC15
	.word	.LC16
	.size	furi_hal_bt_reinit, .-furi_hal_bt_reinit
	.section	.text.furi_hal_bt_change_app,"ax",%progbits
	.align	1
	.global	furi_hal_bt_change_app
	.syntax unified
	.thumb
	.thumb_func
	.type	furi_hal_bt_change_app, %function
furi_hal_bt_change_app:
	@ args = 4, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, r8, lr}
	ldr	r8, [sp, #24]
	mov	r4, r0
	mov	r5, r1
	mov	r6, r2
	mov	r7, r3
	bl	furi_hal_bt_reinit
	str	r8, [sp, #24]
	mov	r3, r7
	mov	r2, r6
	mov	r1, r5
	mov	r0, r4
	pop	{r4, r5, r6, r7, r8, lr}
	b	furi_hal_bt_start_app
	.size	furi_hal_bt_change_app, .-furi_hal_bt_change_app
	.section	.text.furi_hal_bt_extra_beacon_set_data,"ax",%progbits
	.align	1
	.global	furi_hal_bt_extra_beacon_set_data
	.syntax unified
	.thumb
	.thumb_func
	.type	furi_hal_bt_extra_beacon_set_data, %function
furi_hal_bt_extra_beacon_set_data:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	b	gap_extra_beacon_set_data
	.size	furi_hal_bt_extra_beacon_set_data, .-furi_hal_bt_extra_beacon_set_data
	.section	.text.furi_hal_bt_extra_beacon_get_data,"ax",%progbits
	.align	1
	.global	furi_hal_bt_extra_beacon_get_data
	.syntax unified
	.thumb
	.thumb_func
	.type	furi_hal_bt_extra_beacon_get_data, %function
furi_hal_bt_extra_beacon_get_data:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	b	gap_extra_beacon_get_data
	.size	furi_hal_bt_extra_beacon_get_data, .-furi_hal_bt_extra_beacon_get_data
	.section	.text.furi_hal_bt_extra_beacon_set_config,"ax",%progbits
	.align	1
	.global	furi_hal_bt_extra_beacon_set_config
	.syntax unified
	.thumb
	.thumb_func
	.type	furi_hal_bt_extra_beacon_set_config, %function
furi_hal_bt_extra_beacon_set_config:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	b	gap_extra_beacon_set_config
	.size	furi_hal_bt_extra_beacon_set_config, .-furi_hal_bt_extra_beacon_set_config
	.section	.text.furi_hal_bt_extra_beacon_get_config,"ax",%progbits
	.align	1
	.global	furi_hal_bt_extra_beacon_get_config
	.syntax unified
	.thumb
	.thumb_func
	.type	furi_hal_bt_extra_beacon_get_config, %function
furi_hal_bt_extra_beacon_get_config:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	b	gap_extra_beacon_get_config
	.size	furi_hal_bt_extra_beacon_get_config, .-furi_hal_bt_extra_beacon_get_config
	.section	.text.furi_hal_bt_extra_beacon_start,"ax",%progbits
	.align	1
	.global	furi_hal_bt_extra_beacon_start
	.syntax unified
	.thumb
	.thumb_func
	.type	furi_hal_bt_extra_beacon_start, %function
furi_hal_bt_extra_beacon_start:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	b	gap_extra_beacon_start
	.size	furi_hal_bt_extra_beacon_start, .-furi_hal_bt_extra_beacon_start
	.section	.text.furi_hal_bt_extra_beacon_stop,"ax",%progbits
	.align	1
	.global	furi_hal_bt_extra_beacon_stop
	.syntax unified
	.thumb
	.thumb_func
	.type	furi_hal_bt_extra_beacon_stop, %function
furi_hal_bt_extra_beacon_stop:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	b	gap_extra_beacon_stop
	.size	furi_hal_bt_extra_beacon_stop, .-furi_hal_bt_extra_beacon_stop
	.section	.text.furi_hal_bt_extra_beacon_is_active,"ax",%progbits
	.align	1
	.global	furi_hal_bt_extra_beacon_is_active
	.syntax unified
	.thumb
	.thumb_func
	.type	furi_hal_bt_extra_beacon_is_active, %function
furi_hal_bt_extra_beacon_is_active:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, lr}
	bl	gap_extra_beacon_get_state
	subs	r3, r0, #2
	rsbs	r0, r3, #0
	adcs	r0, r0, r3
	pop	{r3, pc}
	.size	furi_hal_bt_extra_beacon_is_active, .-furi_hal_bt_extra_beacon_is_active
	.section	.bss.current_config,"aw",%nobits
	.align	1
	.type	current_config, %object
	.size	current_config, 84
current_config:
	.space	84
	.section	.bss.current_profile,"aw",%nobits
	.align	2
	.type	current_profile, %object
	.size	current_profile, 4
current_profile:
	.space	4
	.section	.bss.furi_hal_bt,"aw",%nobits
	.align	2
	.type	furi_hal_bt, %object
	.size	furi_hal_bt, 8
furi_hal_bt:
	.space	8
