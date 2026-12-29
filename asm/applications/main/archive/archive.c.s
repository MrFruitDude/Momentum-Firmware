@ Main firmware build of applications/main/archive/archive.c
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
	.file	"archive.c"
	.text
	.section	.text.archive_tick_event_callback,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	archive_tick_event_callback, %function
archive_tick_event_callback:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	ldr	r0, [r0, #16]
	b	scene_manager_handle_tick_event
	.size	archive_tick_event_callback, .-archive_tick_event_callback
	.section	.text.archive_back_event_callback,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	archive_back_event_callback, %function
archive_back_event_callback:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	ldr	r0, [r0, #16]
	b	scene_manager_handle_back_event
	.size	archive_back_event_callback, .-archive_back_event_callback
	.section	.text.archive_custom_event_callback,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	archive_custom_event_callback, %function
archive_custom_event_callback:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	ldr	r0, [r0, #16]
	b	scene_manager_handle_custom_event
	.size	archive_custom_event_callback, .-archive_custom_event_callback
	.section	.rodata.archive_free.str1.1,"aMS",%progbits,1
.LC0:
	.ascii	"storage\000"
.LC1:
	.ascii	"dialogs\000"
.LC2:
	.ascii	"loader\000"
.LC3:
	.ascii	"gui\000"
	.section	.text.archive_free,"ax",%progbits
	.align	1
	.global	archive_free
	.syntax unified
	.thumb
	.thumb_func
	.type	archive_free, %function
archive_free:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, lr}
	mov	r4, r0
	ldr	r5, [r0, #8]
	ldr	r0, [r0, #16]
	movs	r2, #0
	movs	r1, #5
	bl	scene_manager_set_scene_state
	ldr	r0, [r4, #16]
	movs	r2, #0
	movs	r1, #4
	bl	scene_manager_set_scene_state
	ldr	r0, [r4, #316]
	cbz	r0, .L5
	bl	furi_thread_join
	ldr	r0, [r4, #316]
	bl	furi_thread_free
	movs	r3, #0
	str	r3, [r4, #316]
.L5:
	ldr	r0, [r4, #320]
	cbz	r0, .L6
	bl	furi_thread_join
	ldr	r0, [r4, #320]
	bl	furi_thread_free
	movs	r3, #0
	str	r3, [r4, #320]
.L6:
	ldr	r3, [r4, #20]
	ldr	r3, [r3, #36]
	cbz	r3, .L7
	ldr	r0, .L17
	bl	furi_record_open
	bl	storage_virtual_quit
	ldr	r0, .L17
	bl	furi_record_close
	ldr	r3, [r4, #20]
	ldr	r0, [r3, #36]
	bl	storage_file_free
	ldr	r3, [r4, #20]
	movs	r2, #0
	str	r2, [r3, #36]
.L7:
	ldr	r0, [r4, #36]
	bl	loading_free
	movs	r1, #1
	mov	r0, r5
	bl	view_dispatcher_remove_view
	ldr	r0, [r4, #24]
	bl	text_input_free
	movs	r1, #2
	mov	r0, r5
	bl	view_dispatcher_remove_view
	ldr	r0, [r4, #28]
	bl	widget_free
	movs	r1, #4
	mov	r0, r5
	bl	view_dispatcher_remove_view
	ldr	r0, [r4, #12]
	bl	view_stack_free
	movs	r1, #0
	mov	r0, r5
	bl	view_dispatcher_remove_view
	ldr	r0, [r4, #8]
	bl	view_dispatcher_free
	ldr	r0, [r4, #16]
	bl	scene_manager_free
	ldr	r0, [r4, #20]
	bl	browser_free
	ldr	r0, [r4, #44]
	bl	furi_string_free
	ldr	r0, [r4, #304]
	bl	furi_string_free
	movs	r5, #0
	ldr	r0, .L17+4
	bl	furi_record_close
	ldr	r0, .L17+8
	str	r5, [r4, #32]
	bl	furi_record_close
	ldr	r0, .L17+12
	str	r5, [r4, #4]
	bl	furi_record_close
	mov	r0, r4
	pop	{r3, r4, r5, lr}
	b	free
.L18:
	.align	2
.L17:
	.word	.LC0
	.word	.LC1
	.word	.LC2
	.word	.LC3
	.size	archive_free, .-archive_free
	.section	.text.archive_show_loading_popup,"ax",%progbits
	.align	1
	.global	archive_show_loading_popup
	.syntax unified
	.thumb
	.thumb_func
	.type	archive_show_loading_popup, %function
archive_show_loading_popup:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, lr}
	ldr	r5, [r0, #12]
	ldr	r6, [r0, #36]
	mov	r4, r1
	cbz	r1, .L20
	movs	r0, #1
	bl	furi_timer_set_thread_priority
	mov	r0, r6
	bl	loading_get_view
	mov	r1, r0
	mov	r0, r5
	pop	{r4, r5, r6, lr}
	b	view_stack_add_view
.L20:
	mov	r0, r6
	bl	loading_get_view
	mov	r1, r0
	mov	r0, r5
	bl	view_stack_remove_view
	mov	r0, r4
	pop	{r4, r5, r6, lr}
	b	furi_timer_set_thread_priority
	.size	archive_show_loading_popup, .-archive_show_loading_popup
	.section	.rodata.archive_app.str1.1,"aMS",%progbits,1
.LC4:
	.ascii	"*\000"
	.section	.text.archive_app,"ax",%progbits
	.align	1
	.global	archive_app
	.syntax unified
	.thumb
	.thumb_func
	.type	archive_app, %function
archive_app:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r2, r4, r5, r6, r7, r8, r9, lr}
	mov	r6, r0
	mov	r0, #324
	bl	malloc
	mov	r4, r0
	ldr	r0, .L25
	bl	furi_record_open
	str	r0, [r4]
	ldr	r0, .L25+4
	bl	furi_record_open
	str	r0, [r4, #4]
	bl	furi_string_alloc
	str	r0, [r4, #44]
	bl	furi_string_alloc
	mov	r1, r4
	str	r0, [r4, #304]
	ldr	r0, .L25+8
	bl	scene_manager_alloc
	str	r0, [r4, #16]
	bl	view_dispatcher_alloc
	mov	r1, r4
	mov	r5, r0
	str	r0, [r4, #8]
	bl	view_dispatcher_set_event_callback_context
	mov	r0, r5
	ldr	r1, .L25+12
	bl	view_dispatcher_set_custom_event_callback
	mov	r0, r5
	ldr	r1, .L25+16
	bl	view_dispatcher_set_navigation_event_callback
	ldr	r1, .L25+20
	movs	r2, #100
	mov	r0, r5
	bl	view_dispatcher_set_tick_event_callback
	ldr	r0, .L25+24
	bl	furi_record_open
	str	r0, [r4, #32]
	bl	text_input_alloc
	str	r0, [r4, #24]
	bl	text_input_get_view
	movs	r1, #1
	mov	r2, r0
	mov	r0, r5
	bl	view_dispatcher_add_view
	bl	widget_alloc
	str	r0, [r4, #28]
	ldr	r7, [r4, #8]
	bl	widget_get_view
	movs	r1, #2
	mov	r2, r0
	mov	r0, r7
	bl	view_dispatcher_add_view
	bl	view_stack_alloc
	str	r0, [r4, #12]
	bl	view_stack_get_view
	movs	r1, #4
	mov	r2, r0
	mov	r0, r5
	bl	view_dispatcher_add_view
	bl	browser_alloc
	str	r0, [r4, #20]
	ldr	r0, [r0]
	bl	view_get_model
	ldr	r3, [r4, #20]
	str	r4, [r0]
	movs	r1, #1
	ldr	r0, [r3]
	bl	view_commit_model
	ldr	r0, [r4, #20]
	ldr	r5, [r4, #8]
	bl	archive_browser_get_view
	movs	r1, #0
	mov	r2, r0
	mov	r0, r5
	bl	view_dispatcher_add_view
	bl	loading_alloc
	ldr	r1, [r4]
	str	r0, [r4, #36]
	movs	r2, #2
	ldr	r0, [r4, #8]
	bl	view_dispatcher_attach_to_gui
	cbz	r6, .L23
	mov	r0, r6
	bl	furi_string_empty
	mov	r5, r0
	cbnz	r0, .L23
	ldr	r0, [r4, #20]
	movs	r1, #12
	bl	archive_set_tab
	ldr	r3, [r4, #20]
	mov	r1, r6
	ldr	r0, [r3, #20]
	bl	furi_string_set
	ldr	r7, [r4, #20]
	movs	r3, #1
	strb	r3, [r7, #30]
	ldr	r3, .L25+28
	ldr	r9, [r7, #20]
	ldrb	r8, [r3, #59]	@ zero_extendqisi2
	mov	r0, r6
	bl	furi_string_get_cstr
	eor	r8, r8, #1
	strd	r8, r0, [sp]
	ldr	r2, .L25+32
	mov	r3, r5
	mov	r1, r9
	mov	r0, r7
	bl	archive_file_browser_set_path
.L23:
	movs	r1, #0
	ldr	r0, [r4, #16]
	bl	scene_manager_next_scene
	ldr	r0, [r4, #8]
	bl	view_dispatcher_run
	mov	r0, r4
	bl	archive_free
	movs	r0, #0
	add	sp, sp, #12
	@ sp needed
	pop	{r4, r5, r6, r7, r8, r9, pc}
.L26:
	.align	2
.L25:
	.word	.LC3
	.word	.LC2
	.word	archive_scene_handlers
	.word	archive_custom_event_callback
	.word	archive_back_event_callback
	.word	archive_tick_event_callback
	.word	.LC1
	.word	momentum_settings
	.word	.LC4
	.size	archive_app, .-archive_app
