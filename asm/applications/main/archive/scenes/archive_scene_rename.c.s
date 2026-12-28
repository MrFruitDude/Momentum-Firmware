@ Main firmware build of applications/main/archive/scenes/archive_scene_rename.c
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
	.file	"archive_scene_rename.c"
	.text
	.section	.text.archive_scene_rename_text_input_callback,"ax",%progbits
	.align	1
	.global	archive_scene_rename_text_input_callback
	.syntax unified
	.thumb
	.thumb_func
	.type	archive_scene_rename_text_input_callback, %function
archive_scene_rename_text_input_callback:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	ldr	r0, [r0, #8]
	movs	r1, #0
	b	view_dispatcher_send_custom_event
	.size	archive_scene_rename_text_input_callback, .-archive_scene_rename_text_input_callback
	.section	.rodata.archive_scene_rename_on_enter.str1.1,"aMS",%progbits,1
.LC0:
	.ascii	"Rename file:\000"
.LC1:
	.ascii	"Rename directory:\000"
	.section	.text.archive_scene_rename_on_enter,"ax",%progbits
	.align	1
	.global	archive_scene_rename_on_enter
	.syntax unified
	.thumb
	.thumb_func
	.type	archive_scene_rename_on_enter, %function
archive_scene_rename_on_enter:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r4, r5, r6, r7, r8, r9, r10, lr}
	mov	r4, r0
	ldrd	r0, r8, [r0, #20]
	bl	archive_get_current_file
	ldrb	r9, [r0, #4]	@ zero_extendqisi2
	mov	r6, r0
	bl	furi_string_alloc
	mov	r5, r0
	bl	furi_string_alloc
	mov	r7, r0
	ldr	r0, [r4, #20]
	bl	archive_get_tab
	cmp	r9, #19
	sub	r0, r0, #11
	uxtb	r0, r0
	add	r10, r4, #48
	beq	.L3
	cmp	r0, #1
	bls	.L3
	ldr	r1, [r4, #304]
	ldr	r0, [r6]
	bl	path_extract_ext_str
	movs	r2, #1
	mov	r1, r5
	ldr	r0, [r6]
	bl	path_extract_filename
	mov	r0, r5
	bl	furi_string_get_cstr
	movs	r2, #254
	mov	r1, r0
	mov	r0, r10
	bl	strlcpy
.L4:
	ldr	r1, .L10
.L5:
	mov	r0, r8
	bl	text_input_set_header_text
	ldr	r0, [r6]
	bl	furi_string_get_cstr
	mov	r1, r7
	bl	path_extract_dirname
	movs	r3, #254
	movs	r2, #0
	strd	r3, r2, [sp]
	ldr	r1, .L10+4
	mov	r3, r10
	mov	r2, r4
	mov	r0, r8
	bl	text_input_set_result_callback
	mov	r0, r7
	bl	furi_string_get_cstr
	mov	r6, r0
	ldr	r0, [r4, #304]
	bl	furi_string_get_cstr
	mov	r2, r10
	mov	r1, r0
	mov	r0, r6
	bl	validator_is_file_alloc_init
	ldr	r1, .L10+8
	mov	r2, r0
	mov	r0, r8
	bl	text_input_set_validator
	mov	r0, r5
	bl	furi_string_free
	mov	r0, r7
	bl	furi_string_free
	ldr	r0, [r4, #8]
	movs	r1, #1
	add	sp, sp, #8
	@ sp needed
	pop	{r4, r5, r6, r7, r8, r9, r10, lr}
	b	view_dispatcher_switch_to_view
.L3:
	ldr	r0, [r4, #304]
	bl	furi_string_reset
	ldr	r0, [r6]
	bl	furi_string_get_cstr
	mov	r1, r5
	bl	path_extract_basename
	mov	r0, r5
	bl	furi_string_get_cstr
	movs	r2, #254
	mov	r1, r0
	mov	r0, r10
	bl	strlcpy
	cmp	r9, #19
	bne	.L4
	ldr	r1, .L10+12
	b	.L5
.L11:
	.align	2
.L10:
	.word	.LC0
	.word	archive_scene_rename_text_input_callback
	.word	validator_is_file_callback
	.word	.LC1
	.size	archive_scene_rename_on_enter, .-archive_scene_rename_on_enter
	.section	.rodata.archive_scene_rename_on_event.str1.1,"aMS",%progbits,1
.LC2:
	.ascii	"/%s%s\000"
.LC3:
	.ascii	"Cannot rename:\012%s\000"
	.section	.text.archive_scene_rename_on_event,"ax",%progbits
	.align	1
	.global	archive_scene_rename_on_event
	.syntax unified
	.thumb
	.thumb_func
	.type	archive_scene_rename_on_event, %function
archive_scene_rename_on_event:
	@ args = 0, pretend = 0, frame = 8
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, lr}
	sub	sp, sp, #20
	add	r3, sp, #16
	stmdb	r3, {r1, r2}
	mov	r4, r0
	ldrb	r0, [sp, #8]	@ zero_extendqisi2
	cmp	r0, #0
	bne	.L16
	mov	r6, r2
	cmp	r2, #0
	bne	.L13
	ldr	r0, [r4, #20]
	bl	archive_get_name
	mov	r7, r0
	bl	furi_string_alloc
	mov	r1, r0
	mov	r5, r0
	mov	r0, r7
	bl	path_extract_dirname
	ldr	r0, [r4, #304]
	bl	furi_string_get_cstr
	add	r2, r4, #48
	mov	r3, r0
	ldr	r1, .L21
	mov	r0, r5
	bl	furi_string_cat_printf
	ldr	r0, [r4, #8]
	movs	r1, #4
	bl	view_dispatcher_switch_to_view
	movs	r1, #1
	mov	r0, r4
	bl	archive_show_loading_popup
	str	r6, [sp]
	mov	r1, r7
	ldr	r0, [r4, #20]
	mov	r3, r6
	mov	r2, r5
	bl	archive_copy_rename_file_or_dir
	mov	r1, r6
	mov	r7, r0
	mov	r0, r4
	bl	archive_show_loading_popup
	cbz	r7, .L14
	bl	furi_string_alloc
	mov	r6, r0
	mov	r0, r7
	bl	storage_error_get_desc
	ldr	r1, .L21+4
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
.L15:
	mov	r0, r5
	bl	furi_string_free
	ldr	r0, [r4, #16]
	bl	scene_manager_previous_scene
	movs	r0, #1
.L13:
	add	sp, sp, #20
	@ sp needed
	pop	{r4, r5, r6, r7, pc}
.L14:
	ldr	r0, [r4, #20]
	bl	archive_get_current_file
	cmp	r0, #0
	beq	.L15
	ldr	r0, [r0]
	mov	r1, r5
	bl	furi_string_set
	b	.L15
.L16:
	movs	r0, #0
	b	.L13
.L22:
	.align	2
.L21:
	.word	.LC2
	.word	.LC3
	.size	archive_scene_rename_on_event, .-archive_scene_rename_on_event
	.section	.text.archive_scene_rename_on_exit,"ax",%progbits
	.align	1
	.global	archive_scene_rename_on_exit
	.syntax unified
	.thumb
	.thumb_func
	.type	archive_scene_rename_on_exit, %function
archive_scene_rename_on_exit:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	ldr	r0, [r0, #24]
	b	text_input_reset
	.size	archive_scene_rename_on_exit, .-archive_scene_rename_on_exit
