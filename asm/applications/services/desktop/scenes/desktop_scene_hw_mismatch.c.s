@ Main firmware build of applications/services/desktop/scenes/desktop_scene_hw_mismatch.c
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
	.file	"desktop_scene_hw_mismatch.c"
	.text
	.section	.text.desktop_scene_hw_mismatch_callback,"ax",%progbits
	.align	1
	.global	desktop_scene_hw_mismatch_callback
	.syntax unified
	.thumb
	.thumb_func
	.type	desktop_scene_hw_mismatch_callback, %function
desktop_scene_hw_mismatch_callback:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	ldr	r0, [r0, #8]
	movs	r1, #36
	b	view_dispatcher_send_custom_event
	.size	desktop_scene_hw_mismatch_callback, .-desktop_scene_hw_mismatch_callback
	.section	.rodata.desktop_scene_hw_mismatch_on_enter.str1.1,"aMS",%progbits,1
.LC0:
	.ascii	"HW target: %d\012FW target: %d\000"
.LC1:
	.ascii	"!!!! HW Mismatch !!!!\000"
	.section	.text.desktop_scene_hw_mismatch_on_enter,"ax",%progbits
	.align	1
	.global	desktop_scene_hw_mismatch_on_enter
	.syntax unified
	.thumb
	.thumb_func
	.type	desktop_scene_hw_mismatch_on_enter, %function
desktop_scene_hw_mismatch_on_enter:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r2, r4, r5, r6, r7, lr}
	ldr	r7, [r0, #16]
	mov	r4, r0
	mov	r0, #256
	bl	malloc
	movs	r1, #2
	mov	r2, r0
	mov	r5, r0
	ldr	r0, [r4, #12]
	bl	scene_manager_set_scene_state
	bl	furi_hal_version_get_hw_target
	mov	r6, r0
	movs	r0, #0
	bl	version_get_target
	mov	r3, r6
	ldr	r2, .L3
	str	r0, [sp]
	mov	r1, #256
	mov	r0, r5
	bl	snprintf
	mov	r1, r4
	mov	r0, r7
	bl	popup_set_context
	movs	r6, #4
	movs	r3, #3
	strd	r6, r3, [sp]
	mov	r0, r7
	ldr	r1, .L3+4
	movs	r3, #25
	movs	r2, #64
	bl	popup_set_header
	movs	r3, #46
	movs	r2, #64
	mov	r1, r5
	mov	r0, r7
	strd	r6, r6, [sp]
	bl	popup_set_text
	mov	r0, r7
	ldr	r1, .L3+8
	bl	popup_set_callback
	ldr	r0, [r4, #8]
	mov	r1, r6
	add	sp, sp, #12
	@ sp needed
	pop	{r4, r5, r6, r7, lr}
	b	view_dispatcher_switch_to_view
.L4:
	.align	2
.L3:
	.word	.LC0
	.word	.LC1
	.word	desktop_scene_hw_mismatch_callback
	.size	desktop_scene_hw_mismatch_on_enter, .-desktop_scene_hw_mismatch_on_enter
	.section	.text.desktop_scene_hw_mismatch_on_event,"ax",%progbits
	.align	1
	.global	desktop_scene_hw_mismatch_on_event
	.syntax unified
	.thumb
	.thumb_func
	.type	desktop_scene_hw_mismatch_on_event, %function
desktop_scene_hw_mismatch_on_event:
	@ args = 0, pretend = 0, frame = 8
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r2, lr}
	mov	r3, r0
	add	r0, sp, #8
	stmdb	r0, {r1, r2}
	ldrb	r0, [sp]	@ zero_extendqisi2
	cbnz	r0, .L7
	cmp	r2, #36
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
	.size	desktop_scene_hw_mismatch_on_event, .-desktop_scene_hw_mismatch_on_event
	.section	.text.desktop_scene_hw_mismatch_on_exit,"ax",%progbits
	.align	1
	.global	desktop_scene_hw_mismatch_on_exit
	.syntax unified
	.thumb
	.thumb_func
	.type	desktop_scene_hw_mismatch_on_exit, %function
desktop_scene_hw_mismatch_on_exit:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	mov	r4, r0
	ldr	r0, [r0, #16]
	bl	popup_reset
	movs	r1, #2
	ldr	r0, [r4, #12]
	bl	scene_manager_get_scene_state
	bl	free
	ldr	r0, [r4, #12]
	movs	r2, #0
	pop	{r4, lr}
	movs	r1, #2
	b	scene_manager_set_scene_state
	.size	desktop_scene_hw_mismatch_on_exit, .-desktop_scene_hw_mismatch_on_exit
