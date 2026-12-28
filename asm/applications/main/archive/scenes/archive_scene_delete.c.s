@ Main firmware build of applications/main/archive/scenes/archive_scene_delete.c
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
	.file	"archive_scene_delete.c"
	.text
	.section	.text.archive_scene_delete_widget_callback,"ax",%progbits
	.align	1
	.global	archive_scene_delete_widget_callback
	.syntax unified
	.thumb
	.thumb_func
	.type	archive_scene_delete_widget_callback, %function
archive_scene_delete_widget_callback:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	cmp	r1, #2
	bne	.L1
	mov	r1, r0
	ldr	r0, [r2, #8]
	b	view_dispatcher_send_custom_event
.L1:
	bx	lr
	.size	archive_scene_delete_widget_callback, .-archive_scene_delete_widget_callback
	.section	.rodata.archive_scene_delete_on_enter.str1.1,"aMS",%progbits,1
.LC0:
	.ascii	"Cancel\000"
.LC1:
	.ascii	"Delete\000"
.LC2:
	.ascii	"\033#Delete %s?\033#\000"
	.section	.text.archive_scene_delete_on_enter,"ax",%progbits
	.align	1
	.global	archive_scene_delete_on_enter
	.syntax unified
	.thumb
	.thumb_func
	.type	archive_scene_delete_on_enter, %function
archive_scene_delete_on_enter:
	@ args = 0, pretend = 0, frame = 64
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, lr}
	sub	sp, sp, #92
	ldr	r5, .L4
	str	r0, [sp]
	mov	r4, r0
	mov	r3, r5
	ldr	r2, .L4+4
	ldr	r0, [r0, #28]
	movs	r1, #0
	bl	widget_add_button_element
	str	r4, [sp]
	mov	r3, r5
	ldr	r2, .L4+8
	ldr	r0, [r4, #28]
	movs	r1, #2
	bl	widget_add_button_element
	bl	furi_string_alloc
	mov	r5, r0
	ldr	r0, [r4, #20]
	bl	archive_get_current_file
	mov	r7, r0
	bl	furi_string_alloc
	movs	r2, #1
	mov	r6, r0
	mov	r1, r0
	ldr	r0, [r7]
	bl	path_extract_filename
	mov	r0, r6
	bl	furi_string_get_cstr
	movs	r2, #254
	mov	r1, r0
	add	r0, r4, #48
	bl	strlcpy
	mov	r0, r6
	bl	furi_string_free
	mov	r1, r5
	ldr	r0, [r7]
	movs	r2, #0
	bl	path_extract_filename
	mov	r0, r5
	bl	furi_string_get_cstr
	add	r6, sp, #24
	mov	r3, r0
	ldr	r2, .L4+12
	movs	r1, #64
	mov	r0, r6
	bl	snprintf
	movs	r2, #0
	movs	r3, #4
	strd	r6, r2, [sp, #12]
	strd	r3, r3, [sp, #4]
	movs	r3, #23
	str	r3, [sp]
	mov	r1, r2
	movs	r3, #128
	ldr	r0, [r4, #28]
	bl	widget_add_text_box_element
	mov	r0, r5
	bl	furi_string_free
	ldr	r0, [r4, #8]
	movs	r1, #2
	bl	view_dispatcher_switch_to_view
	add	sp, sp, #92
	@ sp needed
	pop	{r4, r5, r6, r7, pc}
.L5:
	.align	2
.L4:
	.word	archive_scene_delete_widget_callback
	.word	.LC0
	.word	.LC1
	.word	.LC2
	.size	archive_scene_delete_on_enter, .-archive_scene_delete_on_enter
	.section	.rodata.archive_scene_delete_on_event.str1.1,"aMS",%progbits,1
.LC3:
	.ascii	"%s\000"
	.section	.text.archive_scene_delete_on_event,"ax",%progbits
	.align	1
	.global	archive_scene_delete_on_event
	.syntax unified
	.thumb
	.thumb_func
	.type	archive_scene_delete_on_event, %function
archive_scene_delete_on_event:
	@ args = 0, pretend = 0, frame = 8
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r4, r5, r6, r7, r8, lr}
	ldr	r5, [r0, #20]
	add	r3, sp, #8
	mov	r4, r0
	mov	r0, r5
	stmdb	r3, {r1, r2}
	mov	r8, r2
	bl	archive_get_current_file
	mov	r7, r0
	mov	r0, r5
	bl	archive_get_name
	ldrb	r3, [sp]	@ zero_extendqisi2
	mov	r6, r0
	cbnz	r3, .L7
	cmp	r8, #2
	bne	.L8
	ldr	r0, [r4, #8]
	movs	r1, #4
	bl	view_dispatcher_switch_to_view
	movs	r1, #1
	mov	r0, r4
	bl	archive_show_loading_popup
	ldrb	r3, [r7, #17]	@ zero_extendqisi2
	cbz	r3, .L9
	mov	r1, r6
	mov	r0, r5
	bl	archive_app_delete_file
.L10:
	movs	r1, #0
	mov	r0, r4
	bl	archive_show_loading_popup
.L13:
	ldr	r0, [r4, #16]
	add	sp, sp, #8
	@ sp needed
	pop	{r4, r5, r6, r7, r8, lr}
	b	scene_manager_previous_scene
.L9:
	ldr	r1, .L14
	mov	r2, r6
	mov	r0, r5
	bl	archive_delete_file
	b	.L10
.L8:
	cmp	r8, #0
	beq	.L13
.L7:
	movs	r0, #0
	add	sp, sp, #8
	@ sp needed
	pop	{r4, r5, r6, r7, r8, pc}
.L15:
	.align	2
.L14:
	.word	.LC3
	.size	archive_scene_delete_on_event, .-archive_scene_delete_on_event
	.section	.text.archive_scene_delete_on_exit,"ax",%progbits
	.align	1
	.global	archive_scene_delete_on_exit
	.syntax unified
	.thumb
	.thumb_func
	.type	archive_scene_delete_on_exit, %function
archive_scene_delete_on_exit:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	ldr	r0, [r0, #28]
	b	widget_reset
	.size	archive_scene_delete_on_exit, .-archive_scene_delete_on_exit
