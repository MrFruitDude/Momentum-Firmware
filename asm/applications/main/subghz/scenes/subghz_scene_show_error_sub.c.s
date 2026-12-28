@ Main firmware build of applications/main/subghz/scenes/subghz_scene_show_error_sub.c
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
	.file	"subghz_scene_show_error_sub.c"
	.text
	.section	.text.subghz_scene_show_error_sub_popup_callback,"ax",%progbits
	.align	1
	.global	subghz_scene_show_error_sub_popup_callback
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_scene_show_error_sub_popup_callback, %function
subghz_scene_show_error_sub_popup_callback:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	ldr	r0, [r0, #16]
	movs	r1, #114
	b	view_dispatcher_send_custom_event
	.size	subghz_scene_show_error_sub_popup_callback, .-subghz_scene_show_error_sub_popup_callback
	.section	.text.subghz_scene_show_error_sub_on_enter,"ax",%progbits
	.align	1
	.global	subghz_scene_show_error_sub_on_enter
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_scene_show_error_sub_on_enter, %function
subghz_scene_show_error_sub_on_enter:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r4, r5, r6, lr}
	ldr	r5, [r0, #24]
	ldr	r3, .L3
	mov	r4, r0
	movs	r2, #22
	movs	r1, #83
	mov	r0, r5
	bl	popup_set_icon
	ldr	r0, [r4, #160]
	bl	furi_string_get_cstr
	movs	r6, #2
	movs	r3, #0
	movs	r2, #14
	strd	r3, r6, [sp]
	mov	r1, r0
	movs	r3, #15
	mov	r0, r5
	bl	popup_set_header
	mov	r0, r5
	movw	r1, #1500
	bl	popup_set_timeout
	mov	r1, r4
	mov	r0, r5
	bl	popup_set_context
	ldr	r1, .L3+4
	mov	r0, r5
	bl	popup_set_callback
	mov	r0, r5
	bl	popup_enable_timeout
	ldr	r0, [r4, #16]
	mov	r1, r6
	bl	view_dispatcher_switch_to_view
	ldr	r1, .L3+8
	ldr	r0, [r4, #4]
	add	sp, sp, #8
	@ sp needed
	pop	{r4, r5, r6, lr}
	b	notification_message
.L4:
	.align	2
.L3:
	.word	I_WarningDolphinFlip_45x42
	.word	subghz_scene_show_error_sub_popup_callback
	.word	sequence_set_red_255
	.size	subghz_scene_show_error_sub_on_enter, .-subghz_scene_show_error_sub_on_enter
	.section	.text.subghz_scene_show_error_sub_on_event,"ax",%progbits
	.align	1
	.global	subghz_scene_show_error_sub_on_event
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_scene_show_error_sub_on_event, %function
subghz_scene_show_error_sub_on_event:
	@ args = 0, pretend = 0, frame = 8
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r2, lr}
	add	r3, sp, #8
	stmdb	r3, {r1, r2}
	ldrb	r1, [sp]	@ zero_extendqisi2
	cbnz	r1, .L7
	cmp	r2, #114
	bne	.L8
	ldr	r0, [r0, #12]
	bl	scene_manager_search_and_switch_to_previous_scene
	movs	r0, #1
.L6:
	add	sp, sp, #12
	@ sp needed
	ldr	pc, [sp], #4
.L7:
	movs	r0, #0
	b	.L6
.L8:
	mov	r0, r1
	b	.L6
	.size	subghz_scene_show_error_sub_on_event, .-subghz_scene_show_error_sub_on_event
	.section	.text.subghz_scene_show_error_sub_on_exit,"ax",%progbits
	.align	1
	.global	subghz_scene_show_error_sub_on_exit
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_scene_show_error_sub_on_exit, %function
subghz_scene_show_error_sub_on_exit:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	mov	r4, r0
	ldr	r0, [r0, #24]
	bl	popup_reset
	ldr	r0, [r4, #160]
	bl	furi_string_reset
	ldr	r0, [r4, #4]
	ldr	r1, .L10
	pop	{r4, lr}
	b	notification_message
.L11:
	.align	2
.L10:
	.word	sequence_reset_rgb
	.size	subghz_scene_show_error_sub_on_exit, .-subghz_scene_show_error_sub_on_exit
