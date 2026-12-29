@ Main firmware build of applications/services/desktop/scenes/desktop_scene_fault.c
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
	.file	"desktop_scene_fault.c"
	.text
	.section	.text.desktop_scene_fault_callback,"ax",%progbits
	.align	1
	.global	desktop_scene_fault_callback
	.syntax unified
	.thumb
	.thumb_func
	.type	desktop_scene_fault_callback, %function
desktop_scene_fault_callback:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	ldr	r0, [r0, #8]
	mov	r1, #16711935
	b	view_dispatcher_send_custom_event
	.size	desktop_scene_fault_callback, .-desktop_scene_fault_callback
	.section	.rodata.desktop_scene_fault_on_enter.str1.1,"aMS",%progbits,1
.LC0:
	.ascii	"Flipper crashed\012 and was rebooted\000"
	.section	.text.desktop_scene_fault_on_enter,"ax",%progbits
	.align	1
	.global	desktop_scene_fault_on_enter
	.syntax unified
	.thumb
	.thumb_func
	.type	desktop_scene_fault_on_enter, %function
desktop_scene_fault_on_enter:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r4, r5, r6, lr}
	ldr	r6, [r0, #16]
	movs	r5, #4
	mov	r4, r0
	mov	r1, r0
	mov	r0, r6
	bl	popup_set_context
	ldr	r1, .L3
	movs	r3, #27
	movs	r2, #64
	mov	r0, r6
	strd	r5, r5, [sp]
	bl	popup_set_header
	bl	furi_hal_rtc_get_fault_data
	movs	r3, #50
	mov	r1, r0
	movs	r2, #64
	mov	r0, r6
	strd	r5, r5, [sp]
	bl	popup_set_text
	mov	r0, r6
	ldr	r1, .L3+4
	bl	popup_set_callback
	ldr	r0, [r4, #8]
	mov	r1, r5
	add	sp, sp, #8
	@ sp needed
	pop	{r4, r5, r6, lr}
	b	view_dispatcher_switch_to_view
.L4:
	.align	2
.L3:
	.word	.LC0
	.word	desktop_scene_fault_callback
	.size	desktop_scene_fault_on_enter, .-desktop_scene_fault_on_enter
	.section	.text.desktop_scene_fault_on_event,"ax",%progbits
	.align	1
	.global	desktop_scene_fault_on_event
	.syntax unified
	.thumb
	.thumb_func
	.type	desktop_scene_fault_on_event, %function
desktop_scene_fault_on_event:
	@ args = 0, pretend = 0, frame = 8
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r2, lr}
	mov	r3, r0
	add	r0, sp, #8
	stmdb	r0, {r1, r2}
	ldrb	r0, [sp]	@ zero_extendqisi2
	cbnz	r0, .L7
	cmp	r2, #16711935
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
	.size	desktop_scene_fault_on_event, .-desktop_scene_fault_on_event
	.section	.text.desktop_scene_fault_on_exit,"ax",%progbits
	.align	1
	.global	desktop_scene_fault_on_exit
	.syntax unified
	.thumb
	.thumb_func
	.type	desktop_scene_fault_on_exit, %function
desktop_scene_fault_on_exit:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, lr}
	ldr	r0, [r0, #16]
	bl	popup_reset
	pop	{r3, lr}
	movs	r0, #0
	b	furi_hal_rtc_set_fault_data
	.size	desktop_scene_fault_on_exit, .-desktop_scene_fault_on_exit
