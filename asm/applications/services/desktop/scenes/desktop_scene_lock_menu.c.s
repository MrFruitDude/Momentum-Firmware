@ Main firmware build of applications/services/desktop/scenes/desktop_scene_lock_menu.c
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
	.file	"desktop_scene_lock_menu.c"
	.text
	.section	.text.desktop_scene_lock_menu_callback,"ax",%progbits
	.align	1
	.global	desktop_scene_lock_menu_callback
	.syntax unified
	.thumb
	.thumb_func
	.type	desktop_scene_lock_menu_callback, %function
desktop_scene_lock_menu_callback:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	mov	r3, r1
	mov	r1, r0
	ldr	r0, [r3, #8]
	b	view_dispatcher_send_custom_event
	.size	desktop_scene_lock_menu_callback, .-desktop_scene_lock_menu_callback
	.section	.text.desktop_scene_lock_menu_on_enter,"ax",%progbits
	.align	1
	.global	desktop_scene_lock_menu_on_enter
	.syntax unified
	.thumb
	.thumb_func
	.type	desktop_scene_lock_menu_on_enter, %function
desktop_scene_lock_menu_on_enter:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, lr}
	mov	r4, r0
	movs	r2, #0
	ldr	r0, [r0, #12]
	movs	r1, #1
	bl	scene_manager_set_scene_state
	mov	r2, r4
	ldr	r1, .L3
	ldr	r0, [r4, #20]
	bl	desktop_lock_menu_set_callback
	ldr	r5, [r4, #20]
	bl	desktop_pin_code_is_set
	mov	r1, r0
	mov	r0, r5
	bl	desktop_lock_menu_set_pin_state
	movs	r0, #64
	ldr	r5, [r4, #20]
	bl	furi_hal_rtc_is_flag_set
	mov	r1, r0
	mov	r0, r5
	bl	desktop_lock_menu_set_stealth_mode_state
	ldr	r0, [r4, #20]
	movs	r1, #3
	bl	desktop_lock_menu_set_idx
	ldr	r0, [r4, #4]
	movs	r1, #1
	bl	gui_set_hide_statusbar
	ldr	r0, [r4, #8]
	movs	r1, #1
	pop	{r3, r4, r5, lr}
	b	view_dispatcher_switch_to_view
.L4:
	.align	2
.L3:
	.word	desktop_scene_lock_menu_callback
	.size	desktop_scene_lock_menu_on_enter, .-desktop_scene_lock_menu_on_enter
	.section	.text.desktop_scene_lock_menu_save_settings,"ax",%progbits
	.align	1
	.global	desktop_scene_lock_menu_save_settings
	.syntax unified
	.thumb
	.thumb_func
	.type	desktop_scene_lock_menu_save_settings, %function
desktop_scene_lock_menu_save_settings:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	ldr	r3, [r0, #20]
	ldrb	r2, [r3, #20]	@ zero_extendqisi2
	push	{r4, lr}
	mov	r4, r0
	cbz	r2, .L6
	ldr	r0, [r3, #12]
	bl	notification_message_save_settings
	ldr	r3, [r4, #20]
	movs	r2, #0
	strb	r2, [r3, #20]
.L6:
	ldr	r3, [r4, #20]
	ldrb	r3, [r3, #21]	@ zero_extendqisi2
	cbz	r3, .L7
	bl	momentum_settings_save
	ldr	r3, [r4, #20]
	movs	r2, #0
	strb	r2, [r3, #21]
.L7:
	ldr	r3, [r4, #20]
	ldrb	r2, [r3, #22]	@ zero_extendqisi2
	cbz	r2, .L5
	ldr	r0, [r3, #16]
	adds	r0, r0, #8
	bl	bt_settings_save
	ldr	r3, [r4, #20]
	movs	r2, #0
	strb	r2, [r3, #22]
.L5:
	pop	{r4, pc}
	.size	desktop_scene_lock_menu_save_settings, .-desktop_scene_lock_menu_save_settings
	.section	.rodata.desktop_scene_lock_menu_on_event.str1.1,"aMS",%progbits,1
.LC0:
	.ascii	"power\000"
.LC1:
	.ascii	"loader\000"
.LC2:
	.ascii	"run_pin_setup\000"
.LC3:
	.ascii	"Desktop\000"
.LC4:
	.ascii	"Momentum\000"
.LC5:
	.ascii	"MiscScreen\000"
	.section	.text.desktop_scene_lock_menu_on_event,"ax",%progbits
	.align	1
	.global	desktop_scene_lock_menu_on_event
	.syntax unified
	.thumb
	.thumb_func
	.type	desktop_scene_lock_menu_on_event, %function
desktop_scene_lock_menu_on_event:
	@ args = 0, pretend = 0, frame = 8
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r2, r4, r5, lr}
	add	r3, sp, #8
	stmdb	r3, {r1, r2}
	ldrb	r1, [sp]	@ zero_extendqisi2
	cmp	r1, #2
	mov	r4, r0
	bne	.L19
	ldr	r0, [r0, #12]
	movs	r1, #1
	bl	scene_manager_get_scene_state
	ands	r5, r0, #255
	beq	.L21
	bl	desktop_pin_code_is_set
	cbz	r0, .L21
	ldr	r0, [r4, #20]
	movs	r1, #1
	bl	desktop_lock_menu_set_pin_state
	ldr	r0, [r4, #12]
	movs	r2, #0
	movs	r1, #1
	bl	scene_manager_set_scene_state
	movs	r1, #1
	mov	r0, r4
	bl	desktop_lock
	cmp	r5, #2
	bne	.L21
	ldr	r0, .L45
	bl	furi_record_open
	mov	r4, r0
	mov	r0, #500
	bl	furi_delay_ms
	mov	r0, r4
	bl	power_off
	ldr	r0, .L45
	bl	furi_record_close
.L21:
	movs	r0, #0
.L23:
	add	sp, sp, #12
	@ sp needed
	pop	{r4, r5, pc}
.L19:
	cmp	r1, #0
	bne	.L24
	ldr	r3, [sp, #4]
	cmp	r3, #50
	bhi	.L21
	cmp	r3, #45
	bhi	.L25
	cmp	r3, #29
	beq	.L26
	cmp	r3, #30
	beq	.L27
	cmp	r3, #26
	bne	.L21
	bl	desktop_scene_lock_menu_save_settings
	bl	desktop_pin_code_is_set
	cbz	r0, .L36
	movs	r1, #1
	b	.L43
.L25:
	subs	r3, r3, #47
	cmp	r3, #3
	bhi	.L29
	tbb	[pc, r3]
.L31:
	.byte	(.L34-.L31)/2
	.byte	(.L33-.L31)/2
	.byte	(.L32-.L31)/2
	.byte	(.L30-.L31)/2
	.p2align 1
.L29:
	bl	desktop_scene_lock_menu_save_settings
	ldr	r0, .L45+4
	bl	furi_record_open
	bl	loader_show_settings
	ldr	r0, .L45+4
.L42:
	bl	furi_record_close
	b	.L35
.L34:
	bl	desktop_scene_lock_menu_save_settings
	movs	r1, #0
.L43:
	mov	r0, r4
	bl	desktop_lock
.L35:
	movs	r0, #1
	b	.L23
.L36:
	ldr	r2, .L45+8
	ldr	r1, .L45+12
	ldr	r0, [r4, #72]
	bl	loader_start_detached_with_gui_error
	movs	r2, #1
.L44:
	ldr	r0, [r4, #12]
	movs	r1, #1
	bl	scene_manager_set_scene_state
	b	.L35
.L33:
	bl	desktop_scene_lock_menu_save_settings
	bl	desktop_pin_code_is_set
	cbz	r0, .L37
	movs	r1, #1
	mov	r0, r4
	bl	desktop_lock
	ldr	r0, .L45
	bl	furi_record_open
	mov	r4, r0
	mov	r0, #500
	bl	furi_delay_ms
	mov	r0, r4
	bl	power_off
	ldr	r0, .L45
	b	.L42
.L37:
	ldr	r2, .L45+8
	ldr	r1, .L45+12
	ldr	r0, [r4, #72]
	bl	loader_start_detached_with_gui_error
	movs	r2, #2
	b	.L44
.L32:
	bl	desktop_scene_lock_menu_save_settings
	movs	r2, #0
.L41:
	ldr	r1, .L45+16
	ldr	r0, [r4, #72]
	bl	loader_start_detached_with_gui_error
	b	.L35
.L30:
	bl	desktop_scene_lock_menu_save_settings
	ldr	r2, .L45+20
	b	.L41
.L26:
	movs	r1, #1
.L27:
	bl	desktop_set_stealth_mode_state
	b	.L21
.L24:
	cmp	r1, #1
	bne	.L21
	ldr	r0, [r0, #12]
	movs	r2, #0
	bl	scene_manager_set_scene_state
	b	.L21
.L46:
	.align	2
.L45:
	.word	.LC0
	.word	.LC1
	.word	.LC2
	.word	.LC3
	.word	.LC4
	.word	.LC5
	.size	desktop_scene_lock_menu_on_event, .-desktop_scene_lock_menu_on_event
	.section	.text.desktop_scene_lock_menu_on_exit,"ax",%progbits
	.align	1
	.global	desktop_scene_lock_menu_on_exit
	.syntax unified
	.thumb
	.thumb_func
	.type	desktop_scene_lock_menu_on_exit, %function
desktop_scene_lock_menu_on_exit:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	mov	r4, r0
	bl	desktop_scene_lock_menu_save_settings
	ldr	r0, [r4, #4]
	movs	r1, #0
	pop	{r4, lr}
	b	gui_set_hide_statusbar
	.size	desktop_scene_lock_menu_on_exit, .-desktop_scene_lock_menu_on_exit
