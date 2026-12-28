@ Main firmware build of applications/services/desktop/scenes/desktop_scene_pin_timeout.c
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
	.file	"desktop_scene_pin_timeout.c"
	.text
	.section	.text.desktop_scene_pin_timeout_callback,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	desktop_scene_pin_timeout_callback, %function
desktop_scene_pin_timeout_callback:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	ldr	r0, [r0, #8]
	movs	r1, #21
	b	view_dispatcher_send_custom_event
	.size	desktop_scene_pin_timeout_callback, .-desktop_scene_pin_timeout_callback
	.section	.text.desktop_scene_pin_timeout_on_enter,"ax",%progbits
	.align	1
	.global	desktop_scene_pin_timeout_on_enter
	.syntax unified
	.thumb
	.thumb_func
	.type	desktop_scene_pin_timeout_on_enter, %function
desktop_scene_pin_timeout_on_enter:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	movs	r1, #6
	mov	r4, r0
	ldr	r0, [r0, #12]
	bl	scene_manager_get_scene_state
	mov	r1, r0
	ldr	r0, [r4, #36]
	bl	desktop_view_pin_timeout_start
	ldr	r0, [r4, #36]
	ldr	r1, .L3
	mov	r2, r4
	bl	desktop_view_pin_timeout_set_callback
	ldr	r0, [r4, #8]
	movs	r1, #6
	pop	{r4, lr}
	b	view_dispatcher_switch_to_view
.L4:
	.align	2
.L3:
	.word	desktop_scene_pin_timeout_callback
	.size	desktop_scene_pin_timeout_on_enter, .-desktop_scene_pin_timeout_on_enter
	.section	.text.desktop_scene_pin_timeout_on_event,"ax",%progbits
	.align	1
	.global	desktop_scene_pin_timeout_on_event
	.syntax unified
	.thumb
	.thumb_func
	.type	desktop_scene_pin_timeout_on_event, %function
desktop_scene_pin_timeout_on_event:
	@ args = 0, pretend = 0, frame = 8
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r2, lr}
	mov	r3, r0
	add	r0, sp, #8
	stmdb	r0, {r1, r2}
	ldrb	r0, [sp]	@ zero_extendqisi2
	cbnz	r0, .L7
	cmp	r2, #21
	bne	.L6
	ldr	r0, [r3, #12]
	bl	scene_manager_previous_scene
	movs	r0, #1
.L6:
	add	sp, sp, #12
	@ sp needed
	ldr	pc, [sp], #4
.L7:
	movs	r0, #0
	b	.L6
	.size	desktop_scene_pin_timeout_on_event, .-desktop_scene_pin_timeout_on_event
	.section	.text.desktop_scene_pin_timeout_on_exit,"ax",%progbits
	.align	1
	.global	desktop_scene_pin_timeout_on_exit
	.syntax unified
	.thumb
	.thumb_func
	.type	desktop_scene_pin_timeout_on_exit, %function
desktop_scene_pin_timeout_on_exit:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	bx	lr
	.size	desktop_scene_pin_timeout_on_exit, .-desktop_scene_pin_timeout_on_exit
