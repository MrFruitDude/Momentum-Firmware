@ Main firmware build of applications/main/archive/scenes/archive_scene_new_dir.c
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
	.file	"archive_scene_new_dir.c"
	.text
	.section	.text.archive_scene_new_dir_text_input_callback,"ax",%progbits
	.align	1
	.global	archive_scene_new_dir_text_input_callback
	.syntax unified
	.thumb
	.thumb_func
	.type	archive_scene_new_dir_text_input_callback, %function
archive_scene_new_dir_text_input_callback:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	ldr	r0, [r0, #8]
	movs	r1, #0
	b	view_dispatcher_send_custom_event
	.size	archive_scene_new_dir_text_input_callback, .-archive_scene_new_dir_text_input_callback
	.section	.rodata.archive_scene_new_dir_on_enter.str1.1,"aMS",%progbits,1
.LC0:
	.ascii	"New directory:\000"
	.section	.text.archive_scene_new_dir_on_enter,"ax",%progbits
	.align	1
	.global	archive_scene_new_dir_on_enter
	.syntax unified
	.thumb
	.thumb_func
	.type	archive_scene_new_dir_on_enter, %function
archive_scene_new_dir_on_enter:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r2, r4, r5, r6, r7, lr}
	ldr	r6, [r0, #24]
	ldr	r1, .L3
	mov	r5, r0
	movs	r7, #0
	mov	r4, r0
	strb	r7, [r5, #48]!
	mov	r0, r6
	bl	text_input_set_header_text
	movs	r3, #254
	str	r3, [sp]
	mov	r0, r6
	ldr	r1, .L3+4
	str	r7, [sp, #4]
	mov	r3, r5
	mov	r2, r4
	bl	text_input_set_result_callback
	ldr	r0, [r4, #8]
	movs	r1, #1
	add	sp, sp, #12
	@ sp needed
	pop	{r4, r5, r6, r7, lr}
	b	view_dispatcher_switch_to_view
.L4:
	.align	2
.L3:
	.word	.LC0
	.word	archive_scene_new_dir_text_input_callback
	.size	archive_scene_new_dir_on_enter, .-archive_scene_new_dir_on_enter
	.section	.rodata.archive_scene_new_dir_on_event.str1.1,"aMS",%progbits,1
.LC1:
	.ascii	"storage\000"
.LC2:
	.ascii	"Cannot mkdir:\012%s\000"
	.section	.text.archive_scene_new_dir_on_event,"ax",%progbits
	.align	1
	.global	archive_scene_new_dir_on_event
	.syntax unified
	.thumb
	.thumb_func
	.type	archive_scene_new_dir_on_event, %function
archive_scene_new_dir_on_event:
	@ args = 0, pretend = 0, frame = 8
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r2, r4, r5, r6, r7, lr}
	add	r3, sp, #8
	stmdb	r3, {r1, r2}
	mov	r4, r0
	ldrb	r0, [sp]	@ zero_extendqisi2
	cmp	r0, #0
	bne	.L11
	mov	r6, r2
	cmp	r2, #0
	bne	.L6
	bl	furi_string_alloc
	ldr	r3, [r4, #20]
	mov	r5, r0
	ldr	r0, [r3, #20]
	bl	furi_string_get_cstr
	mov	r2, r5
	add	r1, r4, #48
	bl	path_concat
	ldr	r0, [r4, #8]
	movs	r1, #4
	bl	view_dispatcher_switch_to_view
	movs	r1, #1
	mov	r0, r4
	bl	archive_show_loading_popup
	mov	r0, r5
	bl	furi_string_get_cstr
	bl	path_contains_only_ascii
	mov	r1, r0
	cbnz	r0, .L7
	mov	r0, r4
	bl	archive_show_loading_popup
	movs	r7, #6
.L8:
	bl	furi_string_alloc
	mov	r6, r0
	mov	r0, r7
	bl	storage_error_get_desc
	ldr	r1, .L16
	mov	r2, r0
	mov	r0, r6
	bl	furi_string_cat_printf
	mov	r0, r6
	ldr	r7, [r4, #32]
	bl	furi_string_get_cstr
	mov	r1, r0
	mov	r0, r7
	bl	dialog_message_show_storage_error
	mov	r0, r6
	bl	furi_string_free
.L10:
	mov	r0, r5
	bl	furi_string_free
	ldr	r0, [r4, #16]
	bl	scene_manager_previous_scene
	movs	r0, #1
.L6:
	add	sp, sp, #12
	@ sp needed
	pop	{r4, r5, r6, r7, pc}
.L7:
	ldr	r0, .L16+4
	bl	furi_record_open
	mov	r7, r0
	mov	r0, r5
	bl	furi_string_get_cstr
	mov	r1, r0
	mov	r0, r7
	bl	storage_common_mkdir
	mov	r7, r0
	ldr	r0, .L16+4
	bl	furi_record_close
	mov	r1, r6
	mov	r0, r4
	bl	archive_show_loading_popup
	cmp	r7, #0
	bne	.L8
	ldr	r0, [r4, #20]
	bl	archive_get_current_file
	cmp	r0, #0
	beq	.L10
	ldr	r0, [r0]
	mov	r1, r5
	bl	furi_string_set
	b	.L10
.L11:
	movs	r0, #0
	b	.L6
.L17:
	.align	2
.L16:
	.word	.LC2
	.word	.LC1
	.size	archive_scene_new_dir_on_event, .-archive_scene_new_dir_on_event
	.section	.text.archive_scene_new_dir_on_exit,"ax",%progbits
	.align	1
	.global	archive_scene_new_dir_on_exit
	.syntax unified
	.thumb
	.thumb_func
	.type	archive_scene_new_dir_on_exit, %function
archive_scene_new_dir_on_exit:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	ldr	r0, [r0, #24]
	b	text_input_reset
	.size	archive_scene_new_dir_on_exit, .-archive_scene_new_dir_on_exit
@ The same code is also used as:
	.global	archive_scene_rename_on_exit
	.thumb_set	archive_scene_rename_on_exit, archive_scene_new_dir_on_exit
	.global	archive_scene_search_on_exit
	.thumb_set	archive_scene_search_on_exit, archive_scene_new_dir_on_exit
