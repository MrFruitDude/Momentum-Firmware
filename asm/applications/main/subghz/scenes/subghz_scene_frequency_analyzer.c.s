@ Main firmware build of applications/main/subghz/scenes/subghz_scene_frequency_analyzer.c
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
	.file	"subghz_scene_frequency_analyzer.c"
	.text
	.section	.text.subghz_scene_frequency_analyzer_callback,"ax",%progbits
	.align	1
	.global	subghz_scene_frequency_analyzer_callback
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_scene_frequency_analyzer_callback, %function
subghz_scene_frequency_analyzer_callback:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	mov	r3, r1
	mov	r1, r0
	ldr	r0, [r3, #16]
	b	view_dispatcher_send_custom_event
	.size	subghz_scene_frequency_analyzer_callback, .-subghz_scene_frequency_analyzer_callback
	.section	.text.subghz_scene_frequency_analyzer_on_enter,"ax",%progbits
	.align	1
	.global	subghz_scene_frequency_analyzer_on_enter
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_scene_frequency_analyzer_on_enter, %function
subghz_scene_frequency_analyzer_on_enter:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	mov	r4, r0
	mov	r2, r0
	ldr	r1, .L3
	ldr	r0, [r0, #132]
	bl	subghz_frequency_analyzer_set_callback
	ldr	r3, [r4, #152]
	ldr	r0, [r4, #132]
	ldrb	r1, [r3, #8]	@ zero_extendqisi2
	movs	r2, #1
	bl	subghz_frequency_analyzer_feedback_level
	ldr	r0, [r4, #16]
	movs	r1, #8
	pop	{r4, lr}
	b	view_dispatcher_switch_to_view
.L4:
	.align	2
.L3:
	.word	subghz_scene_frequency_analyzer_callback
	.size	subghz_scene_frequency_analyzer_on_enter, .-subghz_scene_frequency_analyzer_on_enter
	.section	.text.subghz_scene_frequency_analyzer_on_event,"ax",%progbits
	.align	1
	.global	subghz_scene_frequency_analyzer_on_event
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_scene_frequency_analyzer_on_event, %function
subghz_scene_frequency_analyzer_on_event:
	@ args = 0, pretend = 0, frame = 8
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r2, r4, r5, lr}
	add	r3, sp, #8
	stmdb	r3, {r1, r2}
	ldrb	r5, [sp]	@ zero_extendqisi2
	mov	r4, r0
	cmp	r5, #0
	bne	.L15
	cmp	r2, #116
	bne	.L7
	ldr	r1, .L25
	ldr	r0, [r0, #4]
	bl	notification_message
	ldr	r0, [r4, #132]
	mov	r2, r5
	mov	r1, r5
	bl	subghz_frequency_analyzer_feedback_level
	cbz	r0, .L8
	cmp	r0, #1
	beq	.L9
.L10:
	ldr	r1, .L25+4
.L24:
	ldr	r0, [r4, #4]
	bl	notification_message
.L11:
	movs	r0, #1
.L6:
	add	sp, sp, #12
	@ sp needed
	pop	{r4, r5, pc}
.L8:
	ldr	r1, .L25+8
.L23:
	ldr	r0, [r4, #4]
	bl	notification_message
	b	.L10
.L9:
	ldr	r1, .L25+12
	b	.L23
.L7:
	cmp	r2, #117
	bne	.L12
	ldr	r1, .L25+16
	b	.L24
.L12:
	cmp	r2, #151
	bne	.L13
	ldr	r1, .L25+20
	ldr	r0, [r0, #4]
	bl	notification_message
	ldr	r0, [r4, #132]
	bl	subghz_frequency_analyzer_get_frequency_to_save
	mov	r3, r0
	cmp	r0, #0
	beq	.L11
	ldr	r0, [r4, #152]
	str	r3, [r0]
	ldrb	r3, [r0, #17]	@ zero_extendqisi2
	cbz	r3, .L14
	strb	r5, [r0, #17]
.L14:
	bl	subghz_last_settings_save
	b	.L11
.L13:
	cmp	r2, #152
	bne	.L16
	mov	r1, r5
	bl	subghz_rx_key_state_set
	ldr	r0, [r4, #12]
	bl	scene_manager_previous_scene
	ldr	r0, [r4, #12]
	movs	r1, #1
	bl	scene_manager_next_scene
	b	.L11
.L15:
	movs	r0, #0
	b	.L6
.L16:
	mov	r0, r5
	b	.L6
.L26:
	.align	2
.L25:
	.word	sequence_set_green_255
	.word	sequence_display_backlight_on
	.word	sequence_success
	.word	sequence_single_vibro
	.word	sequence_reset_rgb
	.word	sequence_saved
	.size	subghz_scene_frequency_analyzer_on_event, .-subghz_scene_frequency_analyzer_on_event
	.section	.text.subghz_scene_frequency_analyzer_on_exit,"ax",%progbits
	.align	1
	.global	subghz_scene_frequency_analyzer_on_exit
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_scene_frequency_analyzer_on_exit, %function
subghz_scene_frequency_analyzer_on_exit:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, lr}
	ldr	r1, .L29
	mov	r4, r0
	ldr	r0, [r0, #4]
	bl	notification_message
	movs	r2, #0
	mov	r1, r2
	ldr	r0, [r4, #132]
	bl	subghz_frequency_analyzer_feedback_level
	ldr	r5, [r4, #152]
	str	r0, [r5, #8]
	ldr	r0, [r4, #132]
	bl	subghz_frequency_analyzer_get_trigger_level
	ldr	r0, [r4, #152]
	vstr.32	s0, [r5, #12]
	bl	subghz_last_settings_is_saved
	cbnz	r0, .L27
	ldr	r0, [r4, #152]
	pop	{r3, r4, r5, lr}
	b	subghz_last_settings_save
.L27:
	pop	{r3, r4, r5, pc}
.L30:
	.align	2
.L29:
	.word	sequence_reset_rgb
	.size	subghz_scene_frequency_analyzer_on_exit, .-subghz_scene_frequency_analyzer_on_exit
	.section	.rodata.sequence_saved,"a"
	.align	2
	.type	sequence_saved, %object
	.size	sequence_saved, 32
sequence_saved:
	.word	message_blink_stop
	.word	message_blue_0
	.word	message_green_255
	.word	message_red_0
	.word	message_vibro_on
	.word	message_delay_100
	.word	message_vibro_off
	.word	0
