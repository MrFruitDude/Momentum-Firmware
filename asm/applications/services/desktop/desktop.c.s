@ Main firmware build of applications/services/desktop/desktop.c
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
	.file	"desktop.c"
	.text
	.section	.text.desktop_auto_lock_timer_callback,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	desktop_auto_lock_timer_callback, %function
desktop_auto_lock_timer_callback:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	ldr	r0, [r0, #8]
	movs	r1, #40
	b	view_dispatcher_send_custom_event
	.size	desktop_auto_lock_timer_callback, .-desktop_auto_lock_timer_callback
	.section	.text.desktop_clock_update,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	desktop_clock_update, %function
desktop_clock_update:
	@ args = 0, pretend = 0, frame = 16
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r2, r3, r4, lr}
	mov	r4, r0
	add	r0, sp, #4
	bl	furi_hal_rtc_get_datetime
	bl	locale_get_time_format
	subs	r3, r0, #1
	rsbs	r0, r3, #0
	adcs	r0, r0, r3
	ldrh	r2, [r4, #112]	@ unaligned
	ldrh	r3, [sp, #4]
	cmp	r2, r3
	bne	.L3
	ldrb	r3, [r4, #114]	@ zero_extendqisi2
	cmp	r3, r0
	beq	.L2
.L3:
	ldrh	r3, [sp, #4]
	strb	r0, [r4, #114]
	strh	r3, [r4, #112]	@ movhi
	ldr	r0, [r4, #64]
	bl	view_port_update
.L2:
	add	sp, sp, #16
	@ sp needed
	pop	{r4, pc}
	.size	desktop_clock_update, .-desktop_clock_update
	.section	.text.desktop_clock_timer_callback,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	desktop_clock_timer_callback, %function
desktop_clock_timer_callback:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, lr}
	movs	r1, #2
	mov	r4, r0
	ldr	r0, [r0, #4]
	bl	gui_active_view_port_count
	cmp	r0, #5
	ite	ls
	movls	r5, #1
	movhi	r5, #0
	bhi	.L6
	mov	r0, r4
	bl	desktop_clock_update
.L6:
	ldr	r0, [r4, #64]
	mov	r1, r5
	pop	{r3, r4, r5, lr}
	b	view_port_enabled_set
	.size	desktop_clock_timer_callback, .-desktop_clock_timer_callback
	.section	.text.desktop_stealth_mode_icon_draw_callback,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	desktop_stealth_mode_icon_draw_callback, %function
desktop_stealth_mode_icon_draw_callback:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	movs	r2, #0
	ldr	r3, .L8
	mov	r1, r2
	b	canvas_draw_icon
.L9:
	.align	2
.L8:
	.word	I_Muted_8x8
	.size	desktop_stealth_mode_icon_draw_callback, .-desktop_stealth_mode_icon_draw_callback
	.section	.text.desktop_lock_icon_draw_callback,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	desktop_lock_icon_draw_callback, %function
desktop_lock_icon_draw_callback:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	movs	r2, #0
	ldr	r3, .L11
	mov	r1, r2
	b	canvas_draw_icon
.L12:
	.align	2
.L11:
	.word	I_Lock_7x8
	.size	desktop_lock_icon_draw_callback, .-desktop_lock_icon_draw_callback
	.section	.rodata.desktop_clock_draw_callback.str1.1,"aMS",%progbits,1
.LC0:
	.ascii	"%02u:%02u\000"
	.section	.text.desktop_clock_draw_callback,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	desktop_clock_draw_callback, %function
desktop_clock_draw_callback:
	@ args = 0, pretend = 0, frame = 24
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, lr}
	mov	r4, r1
	sub	sp, sp, #36
	movs	r1, #0
	mov	r5, r0
	bl	canvas_set_font
	ldrb	r2, [r4, #114]	@ zero_extendqisi2
	ldrb	r3, [r4, #112]	@ zero_extendqisi2
	cbz	r2, .L14
	cmp	r3, #12
	bls	.L15
	subs	r3, r3, #12
	uxtb	r3, r3
.L14:
	ldrb	r2, [r4, #113]	@ zero_extendqisi2
	str	r2, [sp]
	add	r6, sp, #12
	ldr	r2, .L20
	movs	r1, #20
	mov	r0, r6
	bl	snprintf
	mov	r1, r6
	mov	r0, r5
	ldr	r7, [r4, #64]
	bl	canvas_string_width
	ldrb	r3, [r4, #113]	@ zero_extendqisi2
	movs	r2, #10
	udiv	r1, r3, r2
	mls	r3, r2, r1, r3
	uxtb	r3, r3
	cmp	r3, #1
	it	ne
	subne	r0, r0, #1
	uxtb	r1, r0
	mov	r0, r7
	bl	view_port_set_width
	movs	r3, #3
	str	r3, [sp]
	movs	r3, #0
	str	r6, [sp, #4]
	movs	r2, #8
	mov	r1, r3
	mov	r0, r5
	bl	canvas_draw_str_aligned
	add	sp, sp, #36
	@ sp needed
	pop	{r4, r5, r6, r7, pc}
.L15:
	cmp	r3, #0
	bne	.L14
	ldr	r2, .L20+4
	ldrb	r2, [r2, #76]	@ zero_extendqisi2
	cmp	r2, #0
	it	eq
	moveq	r3, #12
	b	.L14
.L21:
	.align	2
.L20:
	.word	.LC0
	.word	momentum_settings
	.size	desktop_clock_draw_callback, .-desktop_clock_draw_callback
	.section	.text.desktop_back_event_callback,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	desktop_back_event_callback, %function
desktop_back_event_callback:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	ldr	r0, [r0, #12]
	b	scene_manager_handle_back_event
	.size	desktop_back_event_callback, .-desktop_back_event_callback
	.section	.text.desktop_tick_event_callback,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	desktop_tick_event_callback, %function
desktop_tick_event_callback:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	ldr	r0, [r0, #12]
	b	scene_manager_handle_tick_event
	.size	desktop_tick_event_callback, .-desktop_tick_event_callback
	.section	.text.desktop_auto_lock_arm,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	desktop_auto_lock_arm, %function
desktop_auto_lock_arm:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, lr}
	ldr	r3, [r0, #116]
	mov	r4, r0
	cbz	r3, .L24
	ldr	r3, [r0, #92]
	cbnz	r3, .L26
	mov	r2, r0
	ldr	r1, .L28
	ldr	r0, [r0, #88]
	bl	furi_pubsub_subscribe
	str	r0, [r4, #92]
.L26:
	ldr	r3, [r4, #132]
	cbnz	r3, .L27
	ldr	r1, .L28
	ldr	r0, [r4, #128]
	mov	r2, r4
	bl	furi_pubsub_subscribe
	str	r0, [r4, #132]
.L27:
	ldr	r0, [r4, #116]
	ldr	r5, [r4, #96]
	bl	furi_ms_to_ticks
	mov	r1, r0
	mov	r0, r5
	pop	{r3, r4, r5, lr}
	b	furi_timer_start
.L24:
	pop	{r3, r4, r5, pc}
.L29:
	.align	2
.L28:
	.word	desktop_auto_lock_callback
	.size	desktop_auto_lock_arm, .-desktop_auto_lock_arm
	.section	.text.desktop_storage_callback,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	desktop_storage_callback, %function
desktop_storage_callback:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	ldrb	r2, [r0]	@ zero_extendqisi2
	mov	r3, r1
	cbnz	r2, .L30
	ldr	r0, [r3, #8]
	movs	r1, #43
	b	view_dispatcher_send_custom_event
.L30:
	bx	lr
	.size	desktop_storage_callback, .-desktop_storage_callback
	.section	.text.desktop_loader_callback,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	desktop_loader_callback, %function
desktop_loader_callback:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	ldrb	r3, [r0]	@ zero_extendqisi2
	mov	r4, r1
	cbnz	r3, .L33
	ldr	r0, [r4, #8]
	movs	r1, #38
	bl	view_dispatcher_send_custom_event
	ldr	r0, [r4, #108]
	movw	r1, #3000
	bl	furi_semaphore_acquire
	cbz	r0, .L32
	mov	ip, #2
	.syntax unified
	sukima311:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L33:
	cmp	r3, #3
	bne	.L32
	ldr	r0, [r4, #8]
	movs	r1, #39
	pop	{r4, lr}
	b	view_dispatcher_send_custom_event
.L32:
	pop	{r4, pc}
	.size	desktop_loader_callback, .-desktop_loader_callback
	.section	.text.desktop_apply_settings,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	desktop_apply_settings, %function
desktop_apply_settings:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, lr}
	movs	r3, #1
	mov	r4, r0
	strb	r3, [r0, #124]
	bl	desktop_clock_update
	ldrb	r3, [r4, #122]	@ zero_extendqisi2
	cbz	r3, .L38
	mov	r0, #1000
	ldr	r5, [r4, #100]
	bl	furi_ms_to_ticks
	mov	r1, r0
	mov	r0, r5
	bl	furi_timer_start
.L39:
	ldrb	r1, [r4, #122]	@ zero_extendqisi2
	ldr	r0, [r4, #64]
	subs	r1, r1, #0
	it	ne
	movne	r1, #1
	bl	view_port_enabled_set
	ldrb	r3, [r4, #125]	@ zero_extendqisi2
	cbnz	r3, .L40
	ldrb	r3, [r4, #126]	@ zero_extendqisi2
	cbnz	r3, .L40
	mov	r0, r4
	bl	desktop_auto_lock_arm
.L40:
	movs	r3, #0
	strb	r3, [r4, #124]
	pop	{r3, r4, r5, pc}
.L38:
	ldr	r0, [r4, #100]
	bl	furi_timer_stop
	b	.L39
	.size	desktop_apply_settings, .-desktop_apply_settings
	.section	.text.desktop_auto_lock_inhibit,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	desktop_auto_lock_inhibit, %function
desktop_auto_lock_inhibit:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	mov	r4, r0
	ldr	r0, [r0, #96]
	bl	furi_timer_stop
	ldr	r1, [r4, #92]
	cbz	r1, .L42
	ldr	r0, [r4, #88]
	bl	furi_pubsub_unsubscribe
	movs	r3, #0
	str	r3, [r4, #92]
.L42:
	ldr	r1, [r4, #132]
	cbz	r1, .L41
	ldr	r0, [r4, #128]
	bl	furi_pubsub_unsubscribe
	movs	r3, #0
	str	r3, [r4, #132]
.L41:
	pop	{r4, pc}
	.size	desktop_auto_lock_inhibit, .-desktop_auto_lock_inhibit
	.section	.text.desktop_auto_lock_callback,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	desktop_auto_lock_callback, %function
desktop_auto_lock_callback:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	ldr	r0, [r1, #116]
	ldr	r4, [r1, #96]
	bl	furi_ms_to_ticks
	mov	r1, r0
	mov	r0, r4
	pop	{r4, lr}
	b	furi_timer_start
	.size	desktop_auto_lock_callback, .-desktop_auto_lock_callback
	.section	.rodata.desktop_lock.str1.1,"aMS",%progbits,1
.LC1:
	.ascii	"cli_vcp\000"
.LC2:
	.ascii	"bt\000"
	.section	.text.desktop_lock,"ax",%progbits
	.align	1
	.global	desktop_lock
	.syntax unified
	.thumb
	.thumb_func
	.type	desktop_lock, %function
desktop_lock:
	@ args = 0, pretend = 0, frame = 8
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r2, r4, r5, lr}
	mov	r4, r0
	cbz	r1, .L52
	bl	desktop_pin_code_is_set
	cbz	r0, .L52
	ldr	r5, .L63
	movs	r0, #4
	bl	furi_hal_rtc_set_flag
	ldrb	r3, [r5, #44]	@ zero_extendqisi2
	cbnz	r3, .L53
	ldr	r0, .L63+4
	bl	furi_record_open
	bl	cli_vcp_disable
	ldr	r0, .L63+4
	bl	furi_record_close
.L53:
	ldrb	r3, [r5, #45]	@ zero_extendqisi2
	cbnz	r3, .L55
	ldr	r0, .L63+8
	bl	furi_record_open
	bl	bt_close_rpc_connection
	ldr	r0, .L63+8
	bl	furi_record_close
	b	.L55
.L52:
	movs	r0, #4
	bl	furi_hal_rtc_reset_flag
	movs	r0, #0
	bl	furi_hal_rtc_set_pin_fails
.L55:
	mov	r0, r4
	bl	desktop_auto_lock_inhibit
	movs	r2, #0
	ldr	r0, [r4, #12]
	movs	r1, #4
	bl	scene_manager_set_scene_state
	ldr	r0, [r4, #12]
	movs	r1, #4
	bl	scene_manager_next_scene
	movs	r5, #1
	ldr	r0, [r4, #84]
	strb	r5, [sp, #4]
	add	r1, sp, #4
	bl	furi_pubsub_publish
	strb	r5, [r4, #126]
	add	sp, sp, #12
	@ sp needed
	pop	{r4, r5, pc}
.L64:
	.align	2
.L63:
	.word	momentum_settings
	.word	.LC1
	.word	.LC2
	.size	desktop_lock, .-desktop_lock
	.section	.rodata.desktop_custom_event_callback.str1.1,"aMS",%progbits,1
.LC3:
	.ascii	"rpc\000"
	.section	.text.desktop_custom_event_callback,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	desktop_custom_event_callback, %function
desktop_custom_event_callback:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, lr}
	sub	r3, r1, #38
	mov	r4, r0
	cmp	r3, #5
	bhi	.L66
	tbb	[pc, r3]
.L68:
	.byte	(.L72-.L68)/2
	.byte	(.L71-.L68)/2
	.byte	(.L70-.L68)/2
	.byte	(.L66-.L68)/2
	.byte	(.L69-.L68)/2
	.byte	(.L67-.L68)/2
	.p2align 1
.L72:
	ldr	r0, [r0, #104]
	bl	animation_manager_is_animation_loaded
	cbz	r0, .L73
	ldr	r0, [r4, #104]
	bl	animation_manager_unload_and_stall_animation
.L73:
	mov	r0, r4
	bl	desktop_auto_lock_inhibit
	movs	r3, #1
	ldr	r0, [r4, #108]
	strb	r3, [r4, #125]
	bl	furi_semaphore_release
.L75:
	movs	r0, #1
	pop	{r3, r4, r5, pc}
.L71:
	ldr	r0, [r0, #104]
	bl	animation_manager_load_and_continue_animation
	mov	r0, r4
	bl	desktop_auto_lock_arm
	movs	r3, #0
	strb	r3, [r4, #125]
	b	.L75
.L70:
	ldrb	r3, [r0, #125]	@ zero_extendqisi2
	cmp	r3, #0
	bne	.L75
	ldrb	r3, [r0, #126]	@ zero_extendqisi2
	cmp	r3, #0
	bne	.L75
	ldrb	r3, [r0, #121]	@ zero_extendqisi2
	cbz	r3, .L76
	ldr	r0, .L86
	bl	furi_record_open
	mov	r5, r0
	bl	furi_hal_usb_is_locked
	cbz	r0, .L77
.L78:
	ldr	r0, .L86
	bl	furi_record_close
	b	.L75
.L77:
	mov	r0, r5
	bl	rpc_get_sessions_count
	cmp	r0, #0
	bne	.L78
	ldr	r0, .L86
	bl	furi_record_close
.L76:
	ldrb	r1, [r4, #120]	@ zero_extendqisi2
	subs	r1, r1, #0
	it	ne
	movne	r1, #1
	mov	r0, r4
	bl	desktop_lock
	b	.L75
.L69:
	adds	r0, r0, #116
	bl	desktop_settings_save
.L85:
	mov	r0, r4
	bl	desktop_apply_settings
	b	.L75
.L67:
	bl	desktop_keybinds_migrate
	add	r0, r4, #116
	bl	desktop_settings_load
	b	.L85
.L66:
	pop	{r3, r4, r5, lr}
	ldr	r0, [r0, #12]
	b	scene_manager_handle_custom_event
.L87:
	.align	2
.L86:
	.word	.LC3
	.size	desktop_custom_event_callback, .-desktop_custom_event_callback
	.section	.rodata.desktop_unlock.str1.1,"aMS",%progbits,1
.LC4:
	.ascii	"gui\000"
	.section	.text.desktop_unlock,"ax",%progbits
	.align	1
	.global	desktop_unlock
	.syntax unified
	.thumb
	.thumb_func
	.type	desktop_unlock, %function
desktop_unlock:
	@ args = 0, pretend = 0, frame = 8
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r2, r4, r5, lr}
	mov	r4, r0
	movs	r1, #0
	ldr	r0, [r0, #56]
	bl	view_port_enabled_set
	ldr	r0, .L93
	bl	furi_record_open
	movs	r1, #0
	bl	gui_set_lockdown
	ldr	r0, .L93
	bl	furi_record_close
	ldr	r0, [r4, #28]
	bl	desktop_view_locked_unlock
	movs	r1, #0
	ldr	r0, [r4, #12]
	bl	scene_manager_search_and_switch_to_previous_scene
	mov	r0, r4
	bl	desktop_auto_lock_arm
	movs	r0, #4
	bl	furi_hal_rtc_is_flag_set
	mov	r5, r0
	movs	r0, #4
	bl	furi_hal_rtc_reset_flag
	movs	r0, #0
	bl	furi_hal_rtc_set_pin_fails
	cbz	r5, .L90
	ldr	r5, .L93+4
	ldrb	r3, [r5, #44]	@ zero_extendqisi2
	cbnz	r3, .L91
	ldr	r0, .L93+8
	bl	furi_record_open
	bl	cli_vcp_enable
	ldr	r0, .L93+8
	bl	furi_record_close
.L91:
	ldrb	r3, [r5, #45]	@ zero_extendqisi2
	cbnz	r3, .L90
	ldr	r0, .L93+12
	bl	furi_record_open
	bl	bt_open_rpc_connection
	ldr	r0, .L93+12
	bl	furi_record_close
.L90:
	movs	r5, #0
	ldr	r0, [r4, #84]
	strb	r5, [sp, #4]
	add	r1, sp, #4
	bl	furi_pubsub_publish
	strb	r5, [r4, #126]
	add	sp, sp, #12
	@ sp needed
	pop	{r4, r5, pc}
.L94:
	.align	2
.L93:
	.word	.LC4
	.word	momentum_settings
	.word	.LC1
	.word	.LC2
	.size	desktop_unlock, .-desktop_unlock
	.section	.rodata.desktop_shutdown.str1.1,"aMS",%progbits,1
.LC5:
	.ascii	"off\000"
.LC6:
	.ascii	"Power\000"
.LC7:
	.ascii	"Turn Off Device?\000"
.LC8:
	.ascii	"   I will be\012waiting for\012 you here...\000"
.LC9:
	.ascii	"Power Off\000"
.LC10:
	.ascii	"Cancel\000"
.LC11:
	.ascii	"dialogs\000"
.LC12:
	.ascii	"power\000"
	.section	.text.desktop_shutdown,"ax",%progbits
	.align	1
	.global	desktop_shutdown
	.syntax unified
	.thumb
	.thumb_func
	.type	desktop_shutdown, %function
desktop_shutdown:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r2, r4, r5, lr}
	movs	r3, #0
	ldr	r2, .L99
	ldr	r1, .L99+4
	ldr	r0, [r0, #72]
	bl	loader_start
	cmp	r0, #0
	beq	.L97
	bl	dialog_message_alloc
	movs	r5, #2
	movs	r3, #4
	strd	r3, r5, [sp]
	ldr	r1, .L99+8
	movs	r3, #0
	movs	r2, #64
	mov	r4, r0
	bl	dialog_message_set_header
	str	r5, [sp, #4]
	movs	r5, #0
	ldr	r1, .L99+12
	str	r5, [sp]
	movs	r3, #14
	movs	r2, #78
	mov	r0, r4
	bl	dialog_message_set_text
	ldr	r1, .L99+16
	movs	r3, #10
	movs	r2, #14
	mov	r0, r4
	bl	dialog_message_set_icon
	mov	r2, r5
	ldr	r3, .L99+20
	ldr	r1, .L99+24
	mov	r0, r4
	bl	dialog_message_set_buttons
	ldr	r0, .L99+28
	bl	furi_record_open
	mov	r1, r4
	bl	dialog_message_show
	mov	r5, r0
	ldr	r0, .L99+28
	bl	furi_record_close
	mov	r0, r4
	bl	dialog_message_free
	cmp	r5, #3
	bne	.L97
	ldr	r0, .L99+32
	bl	furi_record_open
	bl	power_off
	ldr	r0, .L99+32
	bl	furi_record_close
.L97:
	movs	r0, #0
	add	sp, sp, #12
	@ sp needed
	pop	{r4, r5, pc}
.L100:
	.align	2
.L99:
	.word	.LC5
	.word	.LC6
	.word	.LC7
	.word	.LC8
	.word	I_dolph_cry_49x54
	.word	.LC9
	.word	.LC10
	.word	.LC11
	.word	.LC12
	.size	desktop_shutdown, .-desktop_shutdown
	.section	.text.desktop_set_stealth_mode_state,"ax",%progbits
	.align	1
	.global	desktop_set_stealth_mode_state
	.syntax unified
	.thumb
	.thumb_func
	.type	desktop_set_stealth_mode_state, %function
desktop_set_stealth_mode_state:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, lr}
	movs	r3, #1
	mov	r4, r0
	strb	r3, [r0, #124]
	mov	r5, r1
	movs	r0, #64
	cbz	r1, .L102
	bl	furi_hal_rtc_set_flag
.L103:
	ldr	r0, [r4, #20]
	mov	r1, r5
	bl	desktop_lock_menu_set_stealth_mode_state
	ldr	r0, [r4, #68]
	mov	r1, r5
	bl	view_port_enabled_set
	movs	r3, #0
	strb	r3, [r4, #124]
	pop	{r3, r4, r5, pc}
.L102:
	bl	furi_hal_rtc_reset_flag
	b	.L103
	.size	desktop_set_stealth_mode_state, .-desktop_set_stealth_mode_state
	.section	.text.desktop_launch_archive,"ax",%progbits
	.align	1
	.global	desktop_launch_archive
	.syntax unified
	.thumb
	.thumb_func
	.type	desktop_launch_archive, %function
desktop_launch_archive:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	mov	r4, r0
	ldr	r0, [r0, #136]
	cbz	r1, .L105
	bl	furi_string_set_str
.L106:
	ldr	r0, [r4, #8]
	movs	r1, #2
	pop	{r4, lr}
	b	view_dispatcher_send_custom_event
.L105:
	bl	furi_string_reset
	b	.L106
	.size	desktop_launch_archive, .-desktop_launch_archive
	.section	.text.desktop_api_is_locked,"ax",%progbits
	.align	1
	.global	desktop_api_is_locked
	.syntax unified
	.thumb
	.thumb_func
	.type	desktop_api_is_locked, %function
desktop_api_is_locked:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	movs	r0, #4
	b	furi_hal_rtc_is_flag_set
	.size	desktop_api_is_locked, .-desktop_api_is_locked
	.section	.text.desktop_api_unlock,"ax",%progbits
	.align	1
	.global	desktop_api_unlock
	.syntax unified
	.thumb
	.thumb_func
	.type	desktop_api_unlock, %function
desktop_api_unlock:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	ldr	r0, [r0, #8]
	movs	r1, #41
	b	view_dispatcher_send_custom_event
	.size	desktop_api_unlock, .-desktop_api_unlock
	.section	.text.desktop_api_get_status_pubsub,"ax",%progbits
	.align	1
	.global	desktop_api_get_status_pubsub
	.syntax unified
	.thumb
	.thumb_func
	.type	desktop_api_get_status_pubsub, %function
desktop_api_get_status_pubsub:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	ldr	r0, [r0, #84]
	bx	lr
	.size	desktop_api_get_status_pubsub, .-desktop_api_get_status_pubsub
	.section	.text.desktop_api_reload_settings,"ax",%progbits
	.align	1
	.global	desktop_api_reload_settings
	.syntax unified
	.thumb
	.thumb_func
	.type	desktop_api_reload_settings, %function
desktop_api_reload_settings:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	ldr	r0, [r0, #8]
	movs	r1, #43
	b	view_dispatcher_send_custom_event
	.size	desktop_api_reload_settings, .-desktop_api_reload_settings
	.section	.text.desktop_api_get_settings,"ax",%progbits
	.align	1
	.global	desktop_api_get_settings
	.syntax unified
	.thumb
	.thumb_func
	.type	desktop_api_get_settings, %function
desktop_api_get_settings:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	mov	r3, r1
	ldrd	r0, r1, [r0, #116]
	stm	r3, {r0, r1}
	bx	lr
	.size	desktop_api_get_settings, .-desktop_api_get_settings
	.section	.text.desktop_api_set_settings,"ax",%progbits
	.align	1
	.global	desktop_api_set_settings
	.syntax unified
	.thumb
	.thumb_func
	.type	desktop_api_set_settings, %function
desktop_api_set_settings:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	mov	r3, r0
	add	r2, r0, #116
	ldm	r1, {r0, r1}
	stm	r2, {r0, r1}
	ldr	r0, [r3, #8]
	movs	r1, #42
	b	view_dispatcher_send_custom_event
	.size	desktop_api_set_settings, .-desktop_api_set_settings
	.section	.rodata.desktop_srv.str1.1,"aMS",%progbits,1
@ Furi log format
.LC13:
	.ascii	"Skipping start in special boot mode\000"
.LC14:
	.ascii	"Desktop\000"
.LC15:
	.ascii	"loader\000"
.LC16:
	.ascii	"storage\000"
.LC17:
	.ascii	"notification\000"
.LC18:
	.ascii	"input_events\000"
.LC19:
	.ascii	"ascii_events\000"
.LC20:
	.ascii	"desktop\000"
@ Furi log format
.LC21:
	.ascii	"SD Card not ready, skipping settings\000"
.LC22:
	.ascii	"/int/.slideshow\000"
@ Furi log format
.LC23:
	.ascii	"Secure Enclave verification failed: tot"
	.ascii	"al %hhu, valid %hhu\000"
	.section	.text.desktop_srv,"ax",%progbits
	.align	1
	.global	desktop_srv
	.syntax unified
	.thumb
	.thumb_func
	.type	desktop_srv, %function
desktop_srv:
	@ args = 0, pretend = 0, frame = 8
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r2, r3, r4, r5, r6, lr}
	bl	furi_hal_is_normal_boot
	cbnz	r0, .L114
	ldr	r2, .L141
	ldr	r1, .L141+4
	movs	r0, #3
	bl	furi_log_print_format
	bl	furi_thread_get_current_id
	bl	furi_thread_suspend
.L115:
	movs	r0, #0
	add	sp, sp, #16
	@ sp needed
	pop	{r4, r5, r6, pc}
.L142:
	.align	2
.L141:
	.word	.LC13
	.word	.LC14
.L114:
	movs	r0, #140
	bl	malloc
	movs	r1, #0
	mov	r4, r0
	movs	r0, #1
	bl	furi_semaphore_alloc
	str	r0, [r4, #108]
	bl	animation_manager_alloc
	str	r0, [r4, #104]
	ldr	r0, .L143
	bl	furi_record_open
	str	r0, [r4, #4]
	bl	furi_thread_alloc
	str	r0, [r4]
	bl	view_dispatcher_alloc
	mov	r1, r4
	str	r0, [r4, #8]
	ldr	r0, .L143+4
	bl	scene_manager_alloc
	movs	r2, #0
	str	r0, [r4, #12]
	ldrd	r1, r0, [r4, #4]
	bl	view_dispatcher_attach_to_gui
	mov	r2, #500
	ldr	r1, .L143+8
	ldr	r0, [r4, #8]
	bl	view_dispatcher_set_tick_event_callback
	ldr	r0, [r4, #8]
	mov	r1, r4
	bl	view_dispatcher_set_event_callback_context
	ldr	r1, .L143+12
	ldr	r0, [r4, #8]
	bl	view_dispatcher_set_custom_event_callback
	ldr	r1, .L143+16
	ldr	r0, [r4, #8]
	bl	view_dispatcher_set_navigation_event_callback
	bl	desktop_lock_menu_alloc
	str	r0, [r4, #20]
	bl	popup_alloc
	str	r0, [r4, #16]
	bl	desktop_view_locked_alloc
	str	r0, [r4, #28]
	bl	desktop_view_pin_input_alloc
	str	r0, [r4, #44]
	bl	desktop_view_pin_timeout_alloc
	str	r0, [r4, #36]
	bl	desktop_view_slideshow_alloc
	str	r0, [r4, #40]
	bl	view_stack_alloc
	str	r0, [r4, #48]
	bl	desktop_main_alloc
	str	r0, [r4, #32]
	ldr	r0, [r4, #104]
	bl	animation_manager_get_animation_view
	mov	r5, r0
	ldr	r0, [r4, #32]
	ldr	r6, [r4, #48]
	bl	desktop_main_get_view
	mov	r1, r0
	mov	r0, r6
	bl	view_stack_add_view
	mov	r1, r5
	ldr	r0, [r4, #48]
	bl	view_stack_add_view
	ldr	r0, [r4, #28]
	ldr	r6, [r4, #48]
	bl	desktop_view_locked_get_view
	mov	r1, r0
	mov	r0, r6
	bl	view_stack_add_view
	bl	view_stack_alloc
	mov	r1, r5
	str	r0, [r4, #52]
	bl	view_stack_add_view
	ldr	r0, [r4, #28]
	ldr	r5, [r4, #52]
	bl	desktop_view_locked_get_view
	mov	r1, r0
	mov	r0, r5
	bl	view_stack_add_view
	ldr	r0, [r4, #48]
	ldr	r5, [r4, #8]
	bl	view_stack_get_view
	movs	r1, #0
	mov	r2, r0
	mov	r0, r5
	bl	view_dispatcher_add_view
	ldr	r0, [r4, #52]
	ldr	r5, [r4, #8]
	bl	view_stack_get_view
	movs	r1, #2
	mov	r2, r0
	mov	r0, r5
	bl	view_dispatcher_add_view
	ldr	r0, [r4, #20]
	ldr	r5, [r4, #8]
	bl	desktop_lock_menu_get_view
	movs	r1, #1
	mov	r2, r0
	mov	r0, r5
	bl	view_dispatcher_add_view
	ldr	r0, [r4, #16]
	ldr	r5, [r4, #8]
	bl	popup_get_view
	movs	r1, #4
	mov	r2, r0
	mov	r0, r5
	bl	view_dispatcher_add_view
	ldr	r0, [r4, #36]
	ldr	r5, [r4, #8]
	bl	desktop_view_pin_timeout_get_view
	movs	r1, #6
	mov	r2, r0
	mov	r0, r5
	bl	view_dispatcher_add_view
	ldr	r0, [r4, #44]
	ldr	r5, [r4, #8]
	bl	desktop_view_pin_input_get_view
	movs	r1, #5
	mov	r2, r0
	mov	r0, r5
	bl	view_dispatcher_add_view
	ldr	r0, [r4, #40]
	ldr	r5, [r4, #8]
	bl	desktop_view_slideshow_get_view
	movs	r1, #7
	mov	r2, r0
	mov	r0, r5
	bl	view_dispatcher_add_view
	bl	view_port_alloc
	mov	r5, r0
	str	r0, [r4, #56]
	ldr	r0, .L143+20
	bl	icon_get_width
	uxtb	r1, r0
	mov	r0, r5
	bl	view_port_set_width
	mov	r2, r4
	ldr	r1, .L143+24
	ldr	r0, [r4, #56]
	bl	view_port_draw_callback_set
	ldr	r0, [r4, #56]
	movs	r1, #0
	bl	view_port_enabled_set
	movs	r2, #2
	ldr	r1, [r4, #56]
	ldr	r0, [r4, #4]
	bl	gui_add_view_port
	bl	view_port_alloc
	movs	r1, #25
	str	r0, [r4, #64]
	bl	view_port_set_width
	mov	r2, r4
	ldr	r1, .L143+28
	ldr	r0, [r4, #64]
	bl	view_port_draw_callback_set
	ldr	r0, [r4, #64]
	movs	r1, #0
	bl	view_port_enabled_set
	movs	r2, #3
	ldr	r1, [r4, #64]
	ldr	r0, [r4, #4]
	bl	gui_add_view_port
	bl	view_port_alloc
	mov	r5, r0
	str	r0, [r4, #68]
	ldr	r0, .L143+32
	bl	icon_get_width
	uxtb	r1, r0
	mov	r0, r5
	bl	view_port_set_width
	ldr	r1, .L143+36
	ldr	r0, [r4, #68]
	mov	r2, r4
	bl	view_port_draw_callback_set
	movs	r0, #64
	bl	furi_hal_rtc_is_flag_set
	mov	r1, r0
	cbz	r0, .L116
	movs	r1, #1
.L116:
	ldr	r0, [r4, #68]
	bl	view_port_enabled_set
	ldr	r1, [r4, #68]
	ldr	r0, [r4, #4]
	movs	r2, #2
	bl	gui_add_view_port
	ldr	r0, .L143+40
	bl	furi_record_open
	str	r0, [r4, #72]
	bl	loader_get_pubsub
	ldr	r1, .L143+44
	mov	r2, r4
	bl	furi_pubsub_subscribe
	ldr	r0, .L143+48
	bl	furi_record_open
	str	r0, [r4, #76]
	ldr	r0, .L143+52
	bl	furi_record_open
	str	r0, [r4, #80]
	ldr	r0, .L143+56
	bl	furi_record_open
	str	r0, [r4, #88]
	ldr	r0, .L143+60
	bl	furi_record_open
	mov	r2, r4
	movs	r1, #0
	str	r0, [r4, #128]
	ldr	r0, .L143+64
	bl	furi_timer_alloc
	str	r0, [r4, #96]
	bl	furi_pubsub_alloc
	mov	r2, r4
	movs	r1, #1
	str	r0, [r4, #84]
	ldr	r0, .L143+68
	bl	furi_timer_alloc
	str	r0, [r4, #100]
	ldr	r0, [r4, #72]
	bl	loader_is_locked
	mov	r1, r4
	strb	r0, [r4, #125]
	ldr	r0, .L143+72
	bl	furi_record_create
	bl	furi_string_alloc
	str	r0, [r4, #136]
	ldr	r0, [r4, #76]
	bl	storage_get_pubsub
	ldr	r1, .L143+76
	mov	r2, r4
	bl	furi_pubsub_subscribe
	ldr	r0, [r4, #76]
	bl	storage_sd_status
	cmp	r0, #0
	beq	.L118
	ldr	r2, .L143+80
	ldr	r1, .L143+84
	movs	r0, #5
	bl	furi_log_print_format
.L119:
	ldr	r0, [r4, #12]
	movs	r1, #0
	bl	scene_manager_next_scene
	bl	desktop_pin_code_is_set
	cmp	r0, #0
	bne	.L120
.L123:
	ldr	r0, .L143+88
	bl	furi_record_open
	bl	cli_vcp_enable
	ldr	r0, .L143+88
	bl	furi_record_close
.L121:
	ldr	r1, .L143+92
	ldr	r0, [r4, #76]
	bl	storage_file_exists
	cbz	r0, .L125
	ldr	r0, [r4, #12]
	movs	r1, #7
	bl	scene_manager_next_scene
.L125:
	bl	furi_hal_version_do_i_belong_here
	cbnz	r0, .L126
	ldr	r0, [r4, #12]
	movs	r1, #2
	bl	scene_manager_next_scene
.L126:
	bl	furi_hal_rtc_get_fault_data
	cbz	r0, .L127
	ldr	r0, [r4, #12]
	movs	r1, #3
	bl	scene_manager_next_scene
.L127:
	add	r1, sp, #15
	add	r0, sp, #14
	bl	furi_hal_crypto_enclave_verify
	cbnz	r0, .L128
	ldrb	r3, [sp, #15]	@ zero_extendqisi2
	ldr	r1, .L143+84
	str	r3, [sp]
	movs	r0, #2
	ldrb	r3, [sp, #14]	@ zero_extendqisi2
	ldr	r2, .L143+96
	bl	furi_log_print_format
	ldr	r0, [r4, #12]
	movs	r1, #8
	bl	scene_manager_next_scene
.L128:
	ldrb	r3, [r4, #125]	@ zero_extendqisi2
	cbz	r3, .L130
	ldr	r0, [r4, #104]
	bl	animation_manager_is_animation_loaded
	cbz	r0, .L130
	ldr	r0, [r4, #104]
	bl	animation_manager_unload_and_stall_animation
	b	.L144
.L145:
	.align	2
.L143:
	.word	.LC4
	.word	desktop_scene_handlers
	.word	desktop_tick_event_callback
	.word	desktop_custom_event_callback
	.word	desktop_back_event_callback
	.word	I_Lock_7x8
	.word	desktop_lock_icon_draw_callback
	.word	desktop_clock_draw_callback
	.word	I_Muted_8x8
	.word	desktop_stealth_mode_icon_draw_callback
	.word	.LC15
	.word	desktop_loader_callback
	.word	.LC16
	.word	.LC17
	.word	.LC18
	.word	.LC19
	.word	desktop_auto_lock_timer_callback
	.word	desktop_clock_timer_callback
	.word	.LC20
	.word	desktop_storage_callback
	.word	.LC21
	.word	.LC14
	.word	.LC1
	.word	.LC22
	.word	.LC23
.L144:
.L130:
	ldr	r0, [r4, #8]
	bl	view_dispatcher_run
	b	.L115
.L118:
	mov	r0, r4
	bl	desktop_keybinds_migrate
	add	r0, r4, #116
	bl	desktop_settings_load
	mov	r0, r4
	bl	desktop_apply_settings
	b	.L119
.L120:
	ldr	r5, .L146
	ldrb	r3, [r5, #42]	@ zero_extendqisi2
	cbz	r3, .L122
.L124:
	ldrb	r5, [r5, #44]	@ zero_extendqisi2
	movs	r1, #1
	mov	r0, r4
	bl	desktop_lock
	cmp	r5, #0
	bne	.L123
	b	.L121
.L122:
	movs	r0, #4
	bl	furi_hal_rtc_is_flag_set
	cmp	r0, #0
	bne	.L124
	b	.L123
.L147:
	.align	2
.L146:
	.word	momentum_settings
	.size	desktop_srv, .-desktop_srv
