@ Main firmware build of applications/services/desktop/scenes/desktop_scene_locked.c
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
	.file	"desktop_scene_locked.c"
	.text
	.section	.text.desktop_scene_locked_callback,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	desktop_scene_locked_callback, %function
desktop_scene_locked_callback:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	mov	r3, r1
	mov	r1, r0
	ldr	r0, [r3, #8]
	b	view_dispatcher_send_custom_event
	.size	desktop_scene_locked_callback, .-desktop_scene_locked_callback
	.section	.text.desktop_scene_locked_new_idle_animation_callback,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	desktop_scene_locked_new_idle_animation_callback, %function
desktop_scene_locked_new_idle_animation_callback:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	ldr	r0, [r0, #8]
	movs	r1, #32
	b	view_dispatcher_send_custom_event
	.size	desktop_scene_locked_new_idle_animation_callback, .-desktop_scene_locked_new_idle_animation_callback
	.section	.rodata.desktop_scene_locked_on_enter.str1.1,"aMS",%progbits,1
.LC0:
	.ascii	"gui\000"
	.section	.text.desktop_scene_locked_on_enter,"ax",%progbits
	.align	1
	.global	desktop_scene_locked_on_enter
	.syntax unified
	.thumb
	.thumb_func
	.type	desktop_scene_locked_on_enter, %function
desktop_scene_locked_on_enter:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	mov	r4, r0
	ldr	r1, .L8
	ldr	r0, [r0, #104]
	bl	animation_manager_set_new_idle_callback
	ldr	r0, [r4, #104]
	movs	r1, #0
	bl	animation_manager_set_check_callback
	ldr	r0, [r4, #104]
	movs	r1, #0
	bl	animation_manager_set_interact_callback
	ldr	r1, .L8+4
	ldr	r0, [r4, #28]
	mov	r2, r4
	bl	desktop_view_locked_set_callback
	ldr	r0, [r4, #12]
	movs	r1, #4
	bl	scene_manager_get_scene_state
	cbnz	r0, .L4
	movs	r1, #1
	ldr	r0, [r4, #56]
	bl	view_port_enabled_set
	ldr	r0, .L8+8
	bl	furi_record_open
	movs	r1, #1
	bl	gui_set_lockdown
	ldr	r0, .L8+8
	bl	furi_record_close
	movs	r0, #4
	bl	furi_hal_rtc_is_flag_set
	mov	r1, r0
	cbz	r0, .L5
	ldr	r0, [r4, #28]
	movs	r1, #1
	bl	desktop_view_locked_lock
	bl	desktop_pin_lock_get_fail_timeout
	mov	r2, r0
	cbz	r0, .L7
	ldr	r0, [r4, #12]
	movs	r1, #6
	bl	scene_manager_set_scene_state
	ldr	r0, [r4, #12]
	movs	r1, #4
	movs	r2, #1
	bl	scene_manager_set_scene_state
	ldr	r0, [r4, #12]
	movs	r1, #6
	pop	{r4, lr}
	b	scene_manager_next_scene
.L5:
	ldr	r0, [r4, #28]
	bl	desktop_view_locked_lock
.L7:
	ldr	r0, [r4, #28]
	bl	desktop_view_locked_close_cover
	ldr	r0, [r4, #12]
	movs	r2, #1
	movs	r1, #4
	bl	scene_manager_set_scene_state
.L4:
	ldr	r0, [r4, #8]
	movs	r1, #2
	pop	{r4, lr}
	b	view_dispatcher_switch_to_view
.L9:
	.align	2
.L8:
	.word	desktop_scene_locked_new_idle_animation_callback
	.word	desktop_scene_locked_callback
	.word	.LC0
	.size	desktop_scene_locked_on_enter, .-desktop_scene_locked_on_enter
	.section	.text.desktop_scene_locked_on_event,"ax",%progbits
	.align	1
	.global	desktop_scene_locked_on_event
	.syntax unified
	.thumb
	.thumb_func
	.type	desktop_scene_locked_on_event, %function
desktop_scene_locked_on_event:
	@ args = 0, pretend = 0, frame = 8
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r4, lr}
	add	r3, sp, #8
	stmdb	r3, {r1, r2}
	mov	r4, r0
	ldrb	r0, [sp]	@ zero_extendqisi2
	cmp	r0, #0
	bne	.L22
	cmp	r2, #16
	bhi	.L12
	cmp	r2, #12
	bls	.L11
	sub	r3, r2, #14
	cmp	r3, #2
	bhi	.L13
	tbb	[pc, r3]
.L15:
	.byte	(.L17-.L15)/2
	.byte	(.L16-.L15)/2
	.byte	(.L14-.L15)/2
	.p2align 1
.L12:
	cmp	r2, #41
	beq	.L13
	cmp	r2, #45
	beq	.L18
	cmp	r2, #32
	beq	.L19
.L11:
	add	sp, sp, #8
	@ sp needed
	pop	{r4, pc}
.L18:
	ldr	r3, .L34
	ldrb	r3, [r3, #46]	@ zero_extendqisi2
	cbz	r3, .L20
	ldr	r0, .L34+4
	mov	r2, #512
	mov	r1, r4
	bl	run_parallel
.L20:
	movs	r0, #1
	b	.L11
.L13:
	mov	r0, r4
	bl	desktop_unlock
	b	.L20
.L14:
	ldr	r1, .L34+8
	ldr	r0, [r4, #80]
	bl	notification_message
	b	.L20
.L17:
	ldr	r0, [r4, #28]
	bl	desktop_view_locked_is_locked_hint_visible
	cbz	r0, .L21
	ldr	r1, .L34+8
	ldr	r0, [r4, #80]
	bl	notification_message
.L21:
	ldr	r0, [r4, #28]
	bl	desktop_view_locked_update
	b	.L20
.L16:
	ldr	r0, [r4, #12]
	movs	r1, #5
	bl	scene_manager_next_scene
	b	.L20
.L19:
	ldr	r0, [r4, #104]
	bl	animation_manager_new_idle_process
	b	.L20
.L22:
	movs	r0, #0
	b	.L11
.L35:
	.align	2
.L34:
	.word	momentum_settings
	.word	desktop_shutdown
	.word	sequence_display_backlight_off
	.size	desktop_scene_locked_on_event, .-desktop_scene_locked_on_event
	.section	.text.desktop_scene_locked_on_exit,"ax",%progbits
	.align	1
	.global	desktop_scene_locked_on_exit
	.syntax unified
	.thumb
	.thumb_func
	.type	desktop_scene_locked_on_exit, %function
desktop_scene_locked_on_exit:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	bx	lr
	.size	desktop_scene_locked_on_exit, .-desktop_scene_locked_on_exit
