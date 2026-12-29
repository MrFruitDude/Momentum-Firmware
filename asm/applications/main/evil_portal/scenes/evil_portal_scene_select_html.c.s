@ Main firmware build of applications/main/evil_portal/scenes/evil_portal_scene_select_html.c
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
	.file	"evil_portal_scene_select_html.c"
	.text
	.section	.rodata.evil_portal_scene_select_html_on_enter.str1.1,"aMS",%progbits,1
.LC0:
	.ascii	".html\000"
.LC1:
	.ascii	"/ext/apps_data/evil_portal/html\000"
	.section	.text.evil_portal_scene_select_html_on_enter,"ax",%progbits
	.align	1
	.global	evil_portal_scene_select_html_on_enter
	.syntax unified
	.thumb
	.thumb_func
	.type	evil_portal_scene_select_html_on_enter, %function
evil_portal_scene_select_html_on_enter:
	@ args = 0, pretend = 0, frame = 32
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, lr}
	sub	sp, sp, #32
	ldr	r6, .L6
	mov	r4, r0
	bl	evil_portal_create_html_folder_if_not_exists
	ldr	r2, .L6+4
	ldr	r1, .L6+8
	mov	r0, sp
	bl	dialog_file_browser_set_basic_options
	str	r6, [sp, #4]
	bl	furi_string_alloc
	mov	r1, r6
	mov	r5, r0
	bl	furi_string_set_str
	ldrd	r0, r1, [r4, #44]
	mov	r3, sp
	mov	r2, r5
	bl	dialog_file_browser_show
	mov	r6, r0
	mov	r0, r5
	bl	furi_string_free
	cbz	r6, .L2
	ldr	r0, [r4, #48]
	bl	evil_portal_replace_index_html
.L2:
	ldr	r0, [r4, #8]
	movs	r1, #0
	bl	scene_manager_search_and_switch_to_previous_scene
	add	sp, sp, #32
	@ sp needed
	pop	{r4, r5, r6, pc}
.L7:
	.align	2
.L6:
	.word	.LC1
	.word	I_search_10px
	.word	.LC0
	.size	evil_portal_scene_select_html_on_enter, .-evil_portal_scene_select_html_on_enter
	.section	.text.evil_portal_scene_select_html_on_event,"ax",%progbits
	.align	1
	.global	evil_portal_scene_select_html_on_event
	.syntax unified
	.thumb
	.thumb_func
	.type	evil_portal_scene_select_html_on_event, %function
evil_portal_scene_select_html_on_event:
	@ args = 0, pretend = 0, frame = 8
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	sub	sp, sp, #8
	add	r3, sp, #8
	movs	r0, #1
	stmdb	r3, {r1, r2}
	add	sp, sp, #8
	@ sp needed
	bx	lr
	.size	evil_portal_scene_select_html_on_event, .-evil_portal_scene_select_html_on_event
	.section	.text.evil_portal_scene_select_html_on_exit,"ax",%progbits
	.align	1
	.global	evil_portal_scene_select_html_on_exit
	.syntax unified
	.thumb
	.thumb_func
	.type	evil_portal_scene_select_html_on_exit, %function
evil_portal_scene_select_html_on_exit:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	bx	lr
	.size	evil_portal_scene_select_html_on_exit, .-evil_portal_scene_select_html_on_exit
@ The same code is also used as:
	.global	subghz_scene_receiver_on_exit
	.thumb_set	subghz_scene_receiver_on_exit, evil_portal_scene_select_html_on_exit
	.global	desktop_scene_locked_on_exit
	.thumb_set	desktop_scene_locked_on_exit, evil_portal_scene_select_html_on_exit
	.global	desktop_scene_pin_timeout_on_exit
	.thumb_set	desktop_scene_pin_timeout_on_exit, evil_portal_scene_select_html_on_exit
	.global	view_dispatcher_enable_queue
	.thumb_set	view_dispatcher_enable_queue, evil_portal_scene_select_html_on_exit
	.global	view_stack_get_view
	.thumb_set	view_stack_get_view, evil_portal_scene_select_html_on_exit
	.global	update_task_get_state
	.thumb_set	update_task_get_state, evil_portal_scene_select_html_on_exit
