@ Main firmware build of applications/services/desktop/scenes/desktop_scene_pin_input.c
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
	.file	"desktop_scene_pin_input.c"
	.text
	.section	.text.desktop_scene_pin_input_timer_callback,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	desktop_scene_pin_input_timer_callback, %function
desktop_scene_pin_input_timer_callback:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	ldr	r0, [r0, #8]
	movs	r1, #17
	b	view_dispatcher_send_custom_event
	.size	desktop_scene_pin_input_timer_callback, .-desktop_scene_pin_input_timer_callback
	.section	.text.desktop_scene_pin_input_back_callback,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	desktop_scene_pin_input_back_callback, %function
desktop_scene_pin_input_back_callback:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	ldr	r0, [r0, #8]
	movs	r1, #20
	b	view_dispatcher_send_custom_event
	.size	desktop_scene_pin_input_back_callback, .-desktop_scene_pin_input_back_callback
	.section	.rodata.desktop_scene_locked_light_red.str1.1,"aMS",%progbits,1
.LC0:
	.ascii	"notification\000"
	.section	.text.desktop_scene_locked_light_red,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	desktop_scene_locked_light_red, %function
desktop_scene_locked_light_red:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	mov	r4, r0
	ldr	r0, .L7
	bl	furi_record_open
	cbz	r4, .L4
	ldr	r1, .L7+4
.L6:
	bl	notification_message
	pop	{r4, lr}
	ldr	r0, .L7
	b	furi_record_close
.L4:
	ldr	r1, .L7+8
	b	.L6
.L8:
	.align	2
.L7:
	.word	.LC0
	.word	sequence_set_only_red_255
	.word	sequence_reset_red
	.size	desktop_scene_locked_light_red, .-desktop_scene_locked_light_red
	.section	.rodata.desktop_scene_pin_input_done_callback.str1.1,"aMS",%progbits,1
.LC1:
	.ascii	"storage\000"
.LC2:
	.ascii	"power\000"
	.section	.text.desktop_scene_pin_input_done_callback,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	desktop_scene_pin_input_done_callback, %function
desktop_scene_pin_input_done_callback:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, lr}
	mov	r4, r1
	bl	desktop_pin_code_check
	mov	r6, r0
	cbz	r0, .L10
	movs	r1, #18
.L15:
	ldr	r0, [r4, #8]
	pop	{r4, r5, r6, lr}
	b	view_dispatcher_send_custom_event
.L10:
	bl	furi_hal_rtc_get_pin_fails
	adds	r5, r0, #1
	cmp	r5, #9
	bls	.L11
	ldr	r3, .L16
	ldrb	r3, [r3, #43]	@ zero_extendqisi2
	cbz	r3, .L11
	ldr	r0, .L16+4
	bl	furi_record_open
	bl	storage_sd_format
	ldr	r0, .L16+4
	bl	furi_record_close
	bl	furi_hal_rtc_reset_registers
	ldr	r0, .L16+8
	bl	furi_record_open
	mov	r1, r6
	bl	power_reboot
.L11:
	mov	r0, r5
	bl	furi_hal_rtc_set_pin_fails
	movs	r1, #19
	b	.L15
.L17:
	.align	2
.L16:
	.word	momentum_settings
	.word	.LC1
	.word	.LC2
	.size	desktop_scene_pin_input_done_callback, .-desktop_scene_pin_input_done_callback
	.section	.rodata.desktop_scene_pin_input_update_wrong_count.str1.1,"aMS",%progbits,1
.LC3:
	.ascii	"Wrong Attempts: %lu\000"
	.section	.text.desktop_scene_pin_input_update_wrong_count,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	desktop_scene_pin_input_update_wrong_count, %function
desktop_scene_pin_input_update_wrong_count:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, lr}
	mov	r5, r0
	mov	r4, r1
	bl	furi_hal_rtc_get_pin_fails
	mov	r3, r0
	cbz	r0, .L19
	mov	r2, r0
	ldr	r1, .L21
	ldr	r0, [r5, #4]
	bl	furi_string_printf
	ldr	r0, [r5, #4]
	ldr	r4, [r4, #44]
	bl	furi_string_get_cstr
	movs	r2, #60
	mov	r3, r0
	movs	r1, #64
	mov	r0, r4
.L20:
	pop	{r4, r5, r6, lr}
	b	desktop_view_pin_input_set_label_tertiary
.L19:
	ldr	r0, [r4, #44]
	movs	r2, #60
	movs	r1, #64
	b	.L20
.L22:
	.align	2
.L21:
	.word	.LC3
	.size	desktop_scene_pin_input_update_wrong_count, .-desktop_scene_pin_input_update_wrong_count
	.section	.rodata.desktop_scene_pin_input_on_enter.str1.1,"aMS",%progbits,1
.LC4:
	.ascii	"OK\000"
.LC5:
	.ascii	"Enter PIN:\000"
	.section	.text.desktop_scene_pin_input_on_enter,"ax",%progbits
	.align	1
	.global	desktop_scene_pin_input_on_enter
	.syntax unified
	.thumb
	.thumb_func
	.type	desktop_scene_pin_input_on_enter, %function
desktop_scene_pin_input_on_enter:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, lr}
	mov	r4, r0
	ldr	r5, .L24
	mov	r1, r0
	ldr	r0, [r0, #44]
	bl	desktop_view_pin_input_set_context
	ldr	r0, [r4, #44]
	mov	r1, r5
	bl	desktop_view_pin_input_set_back_callback
	ldr	r0, [r4, #44]
	mov	r1, r5
	bl	desktop_view_pin_input_set_timeout_callback
	ldr	r1, .L24+4
	ldr	r0, [r4, #44]
	bl	desktop_view_pin_input_set_done_callback
	movs	r0, #8
	bl	malloc
	mov	r5, r0
	bl	furi_string_alloc
	mov	r2, r4
	str	r0, [r5, #4]
	movs	r1, #0
	ldr	r0, .L24+8
	bl	furi_timer_alloc
	mov	r2, r5
	str	r0, [r5]
	movs	r1, #5
	ldr	r0, [r4, #12]
	bl	scene_manager_set_scene_state
	ldr	r0, [r4, #44]
	movs	r1, #1
	bl	desktop_view_pin_input_hide_pin
	ldr	r0, [r4, #44]
	ldr	r1, .L24+12
	bl	desktop_view_pin_input_set_label_button
	ldr	r3, .L24+16
	ldr	r0, [r4, #44]
	movs	r2, #25
	movs	r1, #44
	bl	desktop_view_pin_input_set_label_secondary
	mov	r1, r4
	mov	r0, r5
	bl	desktop_scene_pin_input_update_wrong_count
	ldr	r0, [r4, #44]
	movs	r1, #64
	movs	r2, #37
	bl	desktop_view_pin_input_set_pin_position
	ldr	r0, [r4, #44]
	bl	desktop_view_pin_input_reset_pin
	ldr	r0, [r4, #8]
	movs	r1, #5
	pop	{r3, r4, r5, lr}
	b	view_dispatcher_switch_to_view
.L25:
	.align	2
.L24:
	.word	desktop_scene_pin_input_back_callback
	.word	desktop_scene_pin_input_done_callback
	.word	desktop_scene_pin_input_timer_callback
	.word	.LC4
	.word	.LC5
	.size	desktop_scene_pin_input_on_enter, .-desktop_scene_pin_input_on_enter
	.section	.rodata.desktop_scene_pin_input_on_event.str1.1,"aMS",%progbits,1
.LC6:
	.ascii	"Wrong PIN try again:\000"
	.section	.text.desktop_scene_pin_input_on_event,"ax",%progbits
	.align	1
	.global	desktop_scene_pin_input_on_event
	.syntax unified
	.thumb
	.thumb_func
	.type	desktop_scene_pin_input_on_event, %function
desktop_scene_pin_input_on_event:
	@ args = 0, pretend = 0, frame = 8
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r4, r5, r6, lr}
	add	r3, sp, #8
	stmdb	r3, {r1, r2}
	mov	r4, r0
	movs	r1, #5
	ldr	r0, [r0, #12]
	bl	scene_manager_get_scene_state
	mov	r6, r0
	ldrb	r0, [sp]	@ zero_extendqisi2
	cmp	r0, #0
	bne	.L36
	ldr	r3, [sp, #4]
	cmp	r3, #20
	bhi	.L28
	cmp	r3, #16
	bls	.L27
	subs	r3, r3, #18
	cmp	r3, #2
	bhi	.L29
	tbb	[pc, r3]
.L31:
	.byte	(.L33-.L31)/2
	.byte	(.L32-.L31)/2
	.byte	(.L30-.L31)/2
	.p2align 1
.L28:
	cmp	r3, #41
	beq	.L33
.L27:
	add	sp, sp, #8
	@ sp needed
	pop	{r4, r5, r6, pc}
.L32:
	bl	desktop_pin_lock_get_fail_timeout
	mov	r5, r0
	cbz	r0, .L34
	bl	desktop_pin_lock_error_notify
	ldr	r0, [r4, #12]
	movs	r1, #6
	mov	r2, r5
	bl	scene_manager_set_scene_state
	ldr	r0, [r4, #12]
	movs	r1, #6
	bl	scene_manager_next_scene
.L35:
	movs	r0, #1
	b	.L27
.L34:
	movs	r0, #1
	bl	desktop_scene_locked_light_red
	ldr	r0, [r4, #44]
	mov	r3, r5
	mov	r2, r5
	mov	r1, r5
	bl	desktop_view_pin_input_set_label_primary
	movs	r2, #25
	mov	r1, r2
	ldr	r3, .L42
	ldr	r0, [r4, #44]
	bl	desktop_view_pin_input_set_label_secondary
	ldr	r0, [r4, #12]
	movs	r1, #5
	bl	scene_manager_get_scene_state
	movw	r1, #3000
	ldr	r0, [r0]
	bl	furi_timer_start
	mov	r0, r6
	mov	r1, r4
	bl	desktop_scene_pin_input_update_wrong_count
	ldr	r0, [r4, #44]
	bl	desktop_view_pin_input_reset_pin
	b	.L35
.L29:
	movs	r0, #0
	bl	desktop_scene_locked_light_red
	movs	r3, #0
	ldr	r0, [r4, #44]
	mov	r2, r3
	mov	r1, r3
	bl	desktop_view_pin_input_set_label_primary
	ldr	r0, [r4, #44]
	ldr	r3, .L42+4
	movs	r2, #25
	movs	r1, #44
	bl	desktop_view_pin_input_set_label_secondary
	mov	r1, r4
	mov	r0, r6
	bl	desktop_scene_pin_input_update_wrong_count
	b	.L35
.L33:
	mov	r0, r4
	bl	desktop_unlock
	b	.L35
.L30:
	ldr	r0, [r4, #12]
	movs	r1, #4
	bl	scene_manager_search_and_switch_to_previous_scene
	ldr	r1, .L42+8
	ldr	r0, [r4, #80]
	bl	notification_message
	b	.L35
.L36:
	movs	r0, #0
	b	.L27
.L43:
	.align	2
.L42:
	.word	.LC6
	.word	.LC5
	.word	sequence_display_backlight_off
	.size	desktop_scene_pin_input_on_event, .-desktop_scene_pin_input_on_event
	.section	.text.desktop_scene_pin_input_on_exit,"ax",%progbits
	.align	1
	.global	desktop_scene_pin_input_on_exit
	.syntax unified
	.thumb
	.thumb_func
	.type	desktop_scene_pin_input_on_exit, %function
desktop_scene_pin_input_on_exit:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	mov	r4, r0
	movs	r0, #0
	bl	desktop_scene_locked_light_red
	movs	r1, #5
	ldr	r0, [r4, #12]
	bl	scene_manager_get_scene_state
	mov	r4, r0
	ldr	r0, [r0]
	bl	furi_timer_free
	ldr	r0, [r4, #4]
	bl	furi_string_free
	mov	r0, r4
	pop	{r4, lr}
	b	free
	.size	desktop_scene_pin_input_on_exit, .-desktop_scene_pin_input_on_exit
