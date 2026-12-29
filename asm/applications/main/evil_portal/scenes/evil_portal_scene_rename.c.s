@ Main firmware build of applications/main/evil_portal/scenes/evil_portal_scene_rename.c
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
	.file	"evil_portal_scene_rename.c"
	.text
	.section	.text.evil_portal_text_input_callback,"ax",%progbits
	.align	1
	.global	evil_portal_text_input_callback
	.syntax unified
	.thumb
	.thumb_func
	.type	evil_portal_text_input_callback, %function
evil_portal_text_input_callback:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	ldr	r0, [r0, #4]
	movs	r1, #4
	b	view_dispatcher_send_custom_event
	.size	evil_portal_text_input_callback, .-evil_portal_text_input_callback
	.section	.rodata.evil_portal_scene_rename_on_enter.str1.1,"aMS",%progbits,1
.LC0:
	.ascii	"AP Name/SSID\000"
	.section	.text.evil_portal_scene_rename_on_enter,"ax",%progbits
	.align	1
	.global	evil_portal_scene_rename_on_enter
	.syntax unified
	.thumb
	.thumb_func
	.type	evil_portal_scene_rename_on_enter, %function
evil_portal_scene_rename_on_enter:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r2, r4, r5, lr}
	ldr	r5, [r0, #40]
	mov	r4, r0
	bl	evil_portal_read_ap_name
	mov	r0, r5
	ldr	r1, .L3
	bl	text_input_set_header_text
	add	r3, r4, #96
	ldr	r1, [r4, #364]
	movs	r2, #25
	mov	r0, r3
	bl	strncpy
	movs	r2, #25
	movs	r1, #0
	strd	r2, r1, [sp]
	mov	r3, r0
	ldr	r1, .L3+4
	mov	r0, r5
	mov	r2, r4
	bl	text_input_set_result_callback
	ldr	r0, [r4, #4]
	movs	r1, #3
	add	sp, sp, #12
	@ sp needed
	pop	{r4, r5, lr}
	b	view_dispatcher_switch_to_view
.L4:
	.align	2
.L3:
	.word	.LC0
	.word	evil_portal_text_input_callback
	.size	evil_portal_scene_rename_on_enter, .-evil_portal_scene_rename_on_enter
	.section	.text.evil_portal_scene_rename_on_event,"ax",%progbits
	.align	1
	.global	evil_portal_scene_rename_on_event
	.syntax unified
	.thumb
	.thumb_func
	.type	evil_portal_scene_rename_on_event, %function
evil_portal_scene_rename_on_event:
	@ args = 0, pretend = 0, frame = 8
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r2, r4, r5, lr}
	add	r4, sp, #8
	stmdb	r4, {r1, r2}
	ldrb	r4, [sp]	@ zero_extendqisi2
	cbnz	r4, .L7
	ldr	r5, [r0, #8]
	bl	evil_portal_write_ap_name
	mov	r1, r4
	mov	r0, r5
	bl	scene_manager_search_and_switch_to_previous_scene
	movs	r0, #1
.L6:
	add	sp, sp, #12
	@ sp needed
	pop	{r4, r5, pc}
.L7:
	movs	r0, #0
	b	.L6
	.size	evil_portal_scene_rename_on_event, .-evil_portal_scene_rename_on_event
	.section	.text.evil_portal_scene_rename_on_exit,"ax",%progbits
	.align	1
	.global	evil_portal_scene_rename_on_exit
	.syntax unified
	.thumb
	.thumb_func
	.type	evil_portal_scene_rename_on_exit, %function
evil_portal_scene_rename_on_exit:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	ldr	r0, [r0, #32]
	b	variable_item_list_reset
	.size	evil_portal_scene_rename_on_exit, .-evil_portal_scene_rename_on_exit
@ The same code is also used as:
	.global	evil_portal_scene_select_network_on_exit
	.thumb_set	evil_portal_scene_select_network_on_exit, evil_portal_scene_rename_on_exit
	.global	evil_portal_scene_start_on_exit
	.thumb_set	evil_portal_scene_start_on_exit, evil_portal_scene_rename_on_exit
