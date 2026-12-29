@ Main firmware build of applications/settings/clock_settings/clock_settings_alarm.c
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
	.file	"clock_settings_alarm.c"
	.text
	.section	.text.clock_settings_alarm_animation_callback,"ax",%progbits
	.align	1
	.global	clock_settings_alarm_animation_callback
	.syntax unified
	.thumb
	.thumb_func
	.type	clock_settings_alarm_animation_callback, %function
clock_settings_alarm_animation_callback:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	mov	r0, r1
	b	view_port_update
	.size	clock_settings_alarm_animation_callback, .-clock_settings_alarm_animation_callback
	.section	.rodata.clock_settings_alarm.str1.1,"aMS",%progbits,1
.LC0:
	.ascii	"gui\000"
.LC1:
	.ascii	"notification\000"
	.section	.text.clock_settings_alarm,"ax",%progbits
	.align	1
	.global	clock_settings_alarm
	.syntax unified
	.thumb
	.thumb_func
	.type	clock_settings_alarm, %function
clock_settings_alarm:
	@ args = 0, pretend = 0, frame = 48
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, r8, r9, lr}
	sub	sp, sp, #52
	movs	r3, #0
	add	r0, sp, #8
	strb	r3, [sp, #44]
	bl	furi_hal_rtc_get_datetime
	add	r0, sp, #28
	bl	furi_hal_rtc_get_alarm
	ldr	r0, .L13
	ldr	r9, .L13+20
	bl	icon_animation_alloc
	movs	r1, #8
	str	r0, [sp, #40]
	mov	r0, r1
	bl	furi_message_queue_alloc
	mov	r6, r0
	bl	view_port_alloc
	ldr	r1, .L13+4
	mov	r4, r0
	add	r2, sp, #8
	bl	view_port_draw_callback_set
	mov	r2, r6
	ldr	r1, .L13+8
	mov	r0, r4
	bl	view_port_input_callback_set
	ldr	r0, .L13+12
	bl	furi_record_open
	movs	r1, #1
	mov	r5, r0
	bl	gui_set_lockdown_inhibit
	movs	r2, #4
	mov	r1, r4
	mov	r0, r5
	bl	gui_add_view_port
	ldr	r0, .L13+16
	bl	furi_record_open
	ldr	r1, .L13+20
	mov	r7, r0
	bl	notification_message
	ldr	r1, .L13+24
	ldr	r0, [sp, #40]
	mov	r2, r4
	bl	icon_animation_set_update_callback
	ldr	r0, [sp, #40]
	bl	icon_animation_start
.L3:
	mov	r2, #2000
	mov	r1, sp
	mov	r0, r6
	bl	furi_message_queue_get
	cbz	r0, .L10
	ldrb	r3, [sp, #44]	@ zero_extendqisi2
	cmp	r3, #0
	beq	.L7
	add	r0, sp, #8
	bl	furi_hal_rtc_get_datetime
	add	r0, sp, #8
	bl	datetime_datetime_to_timestamp
	mov	r8, r0
	add	r0, sp, #18
	bl	datetime_datetime_to_timestamp
	cmp	r8, r0
	bcc	.L3
	movs	r1, #1
	mov	r0, r4
	bl	view_port_enabled_set
	movs	r1, #1
	mov	r0, r5
	bl	gui_set_lockdown_inhibit
	movs	r3, #0
	strb	r3, [sp, #44]
	b	.L3
.L10:
	ldrb	r8, [sp, #5]	@ zero_extendqisi2
	cmp	r8, #0
	bne	.L3
	ldrb	r3, [sp, #4]	@ zero_extendqisi2
	cmp	r3, #5
	bne	.L6
	add	r0, sp, #18
	bl	furi_hal_rtc_get_datetime
	ldrb	r2, [sp, #19]	@ zero_extendqisi2
	ldrb	r3, [sp, #18]	@ zero_extendqisi2
	adds	r2, r2, #9
	movs	r0, #60
	uxtb	r2, r2
	udiv	r1, r2, r0
	mls	r2, r0, r1, r2
	add	r3, r3, r1
	strb	r2, [sp, #19]
	uxtb	r3, r3
	movs	r2, #24
	udiv	r1, r3, r2
	mls	r3, r2, r1, r3
	strb	r3, [sp, #18]
	ldr	r0, [sp, #18]	@ unaligned
	ldr	r1, [sp, #22]	@ unaligned
	ldrh	r2, [sp, #26]	@ unaligned
	movs	r3, #1
	strb	r3, [sp, #44]
	add	r3, sp, #28
	stmia	r3!, {r0, r1}
	mov	r1, r8
	mov	r0, r4
	strh	r2, [r3]	@ unaligned
	bl	view_port_enabled_set
	mov	r1, r8
	mov	r0, r5
	bl	gui_set_lockdown_inhibit
	b	.L3
.L7:
	mov	r1, r9
	mov	r0, r7
	bl	notification_message
	add	r0, sp, #8
	bl	furi_hal_rtc_get_datetime
	mov	r0, r4
	bl	view_port_update
	ldrb	r1, [sp, #8]	@ zero_extendqisi2
	ldrb	r3, [sp, #28]	@ zero_extendqisi2
	cmp	r1, r3
	bne	.L9
	ldrb	r2, [sp, #29]	@ zero_extendqisi2
	ldrb	r0, [sp, #9]	@ zero_extendqisi2
	adds	r2, r2, #9
	cmp	r2, r0
	blt	.L6
.L9:
	adds	r3, r3, #1
	movs	r2, #24
	udiv	r0, r3, r2
	mls	r3, r2, r0, r3
	cmp	r1, r3
	bne	.L3
	ldrb	r3, [sp, #29]	@ zero_extendqisi2
	ldrb	r1, [sp, #9]	@ zero_extendqisi2
	adds	r3, r3, #10
	movs	r2, #60
	udiv	r0, r3, r2
	mls	r3, r2, r0, r3
	cmp	r1, r3
	bge	.L3
.L6:
	ldr	r0, [sp, #40]
	bl	icon_animation_stop
	ldr	r1, .L13+28
	mov	r0, r7
	bl	notification_message_block
	ldr	r0, .L13+16
	bl	furi_record_close
	mov	r0, r4
	movs	r1, #0
	bl	view_port_enabled_set
	mov	r0, r5
	movs	r1, #0
	bl	gui_set_lockdown_inhibit
	mov	r1, r4
	mov	r0, r5
	bl	gui_remove_view_port
	mov	r0, r4
	bl	view_port_free
	mov	r0, r6
	bl	furi_message_queue_free
	ldr	r0, .L13+12
	bl	furi_record_close
	ldr	r0, [sp, #40]
	bl	icon_animation_free
	movs	r0, #0
	add	sp, sp, #52
	@ sp needed
	pop	{r4, r5, r6, r7, r8, r9, pc}
.L14:
	.align	2
.L13:
	.word	A_Alarm_47x39
	.word	clock_settings_alarm_draw_callback
	.word	clock_settings_alarm_input_callback
	.word	.LC0
	.word	.LC1
	.word	sequence_alarm
	.word	clock_settings_alarm_animation_callback
	.word	sequence_empty
	.size	clock_settings_alarm, .-clock_settings_alarm
	.section	.text.clock_settings_alarm_input_callback,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	clock_settings_alarm_input_callback, %function
clock_settings_alarm_input_callback:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	mov	r3, r1
	mov	r2, #-1
	mov	r1, r0
	mov	r0, r3
	b	furi_message_queue_put
	.size	clock_settings_alarm_input_callback, .-clock_settings_alarm_input_callback
	.section	.rodata.clock_settings_alarm_draw_callback.str1.1,"aMS",%progbits,1
.LC2:
	.ascii	"%02u:%02u\000"
.LC3:
	.ascii	"%02u.%02u.%04u\000"
.LC4:
	.ascii	"Snooze\000"
	.section	.text.clock_settings_alarm_draw_callback,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	clock_settings_alarm_draw_callback, %function
clock_settings_alarm_draw_callback:
	@ args = 0, pretend = 0, frame = 64
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, lr}
	mov	r5, r1
	sub	sp, sp, #76
	movs	r6, #0
	movs	r7, #60
	mov	r4, r0
	mov	r2, r7
	mov	r1, r6
	add	r0, sp, #12
	str	r6, [sp, #8]
	bl	memset
	ldr	r3, [r5, #32]
	movs	r2, #6
	mov	r0, r4
	movs	r1, #5
	bl	canvas_draw_icon_animation
	mov	r0, r4
	movs	r1, #3
	bl	canvas_set_font
	ldrb	r3, [r5, #1]	@ zero_extendqisi2
	str	r3, [sp]
	ldrb	r3, [r5]	@ zero_extendqisi2
	ldr	r2, .L17
	movs	r1, #64
	add	r0, sp, #8
	bl	snprintf
	add	r3, sp, #8
	movs	r2, #32
	mov	r0, r4
	movs	r1, #58
	bl	canvas_draw_str
	mov	r1, r6
	mov	r0, r4
	bl	canvas_set_font
	ldrh	r3, [r5, #6]
	str	r3, [sp, #4]
	ldrb	r3, [r5, #4]	@ zero_extendqisi2
	str	r3, [sp]
	ldrb	r3, [r5, #3]	@ zero_extendqisi2
	ldr	r2, .L17+4
	movs	r1, #64
	add	r0, sp, #8
	bl	snprintf
	add	r3, sp, #8
	movs	r2, #44
	mov	r1, r7
	mov	r0, r4
	bl	canvas_draw_str
	mov	r1, r6
	mov	r0, r4
	bl	canvas_set_font
	mov	r0, r4
	ldr	r3, .L17+8
	str	r6, [sp]
	movs	r2, #50
	movs	r1, #5
	bl	canvas_draw_icon_ex
	ldr	r3, .L17+12
	str	r3, [sp, #4]
	movs	r3, #2
	str	r3, [sp]
	movs	r2, #50
	mov	r3, r6
	movs	r1, #20
	mov	r0, r4
	bl	canvas_draw_str_aligned
	add	sp, sp, #76
	@ sp needed
	pop	{r4, r5, r6, r7, pc}
.L18:
	.align	2
.L17:
	.word	.LC2
	.word	.LC3
	.word	I_Pin_back_arrow_10x8
	.word	.LC4
	.size	clock_settings_alarm_draw_callback, .-clock_settings_alarm_draw_callback
	.section	.text.clock_settings_alarm_isr,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	clock_settings_alarm_isr, %function
clock_settings_alarm_isr:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	movs	r2, #0
	ldr	r0, .L20
	mov	r1, r2
	b	furi_timer_pending_callback
.L21:
	.align	2
.L20:
	.word	clock_settings_alarm_start
	.size	clock_settings_alarm_isr, .-clock_settings_alarm_isr
	.section	.rodata.clock_settings_alarm_start.str1.1,"aMS",%progbits,1
@ Furi log format
.LC5:
	.ascii	"spawning alarm thread\000"
.LC6:
	.ascii	"ClockSettingsAlarm\000"
.LC7:
	.ascii	"ClockAlarm\000"
	.section	.text.clock_settings_alarm_start,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	clock_settings_alarm_start, %function
clock_settings_alarm_start:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	ldr	r4, .L24
	ldr	r2, .L24+4
	ldr	r1, .L24+8
	movs	r0, #4
	bl	furi_log_print_format
	ldr	r3, [r4]
	cbnz	r3, .L22
	ldr	r2, .L24+12
	ldr	r0, .L24+16
	mov	r1, #1024
	bl	furi_thread_alloc_ex
	ldr	r1, .L24+20
	str	r0, [r4]
	bl	furi_thread_set_state_callback
	ldr	r0, [r4]
	pop	{r4, lr}
	b	furi_thread_start
.L22:
	pop	{r4, pc}
.L25:
	.align	2
.L24:
	.word	clock_settings_alarm_thread
	.word	.LC5
	.word	.LC6
	.word	clock_settings_alarm
	.word	.LC7
	.word	clock_settings_alarm_thread_state_callback
	.size	clock_settings_alarm_start, .-clock_settings_alarm_start
	.section	.text.clock_settings_alarm_thread_state_callback,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	clock_settings_alarm_thread_state_callback, %function
clock_settings_alarm_thread_state_callback:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	mov	r4, r1
	cbnz	r1, .L26
	bl	furi_thread_free
	ldr	r3, .L28
	str	r4, [r3]
.L26:
	pop	{r4, pc}
.L29:
	.align	2
.L28:
	.word	clock_settings_alarm_thread
	.size	clock_settings_alarm_thread_state_callback, .-clock_settings_alarm_thread_state_callback
	.section	.text.clock_settings_start,"ax",%progbits
	.align	1
	.global	clock_settings_start
	.syntax unified
	.thumb
	.thumb_func
	.type	clock_settings_start, %function
clock_settings_start:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	ldr	r0, .L31
	movs	r1, #0
	b	furi_hal_rtc_set_alarm_callback
.L32:
	.align	2
.L31:
	.word	clock_settings_alarm_isr
	.size	clock_settings_start, .-clock_settings_start
	.global	clock_settings_alarm_thread
	.section	.bss.clock_settings_alarm_thread,"aw",%nobits
	.align	2
	.type	clock_settings_alarm_thread, %object
	.size	clock_settings_alarm_thread, 4
clock_settings_alarm_thread:
	.space	4
	.global	sequence_alarm
	.section	.rodata.sequence_alarm,"a"
	.align	2
	.type	sequence_alarm, %object
	.size	sequence_alarm, 76
sequence_alarm:
	.word	message_force_speaker_volume_setting_1f
	.word	message_force_vibro_setting_on
	.word	message_force_display_brightness_setting_1f
	.word	message_vibro_on
	.word	message_display_backlight_on
	.word	message_note_c7
	.word	message_delay_250
	.word	message_display_backlight_off
	.word	message_note_c4
	.word	message_delay_250
	.word	message_display_backlight_on
	.word	message_note_c7
	.word	message_delay_250
	.word	message_display_backlight_off
	.word	message_note_c4
	.word	message_delay_250
	.word	message_sound_off
	.word	message_vibro_off
	.word	0
