@ Main firmware build of applications/main/archive/scenes/archive_scene_search.c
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
	.file	"archive_scene_search.c"
	.text
	.section	.text.archive_scene_search_text_input_callback,"ax",%progbits
	.align	1
	.global	archive_scene_search_text_input_callback
	.syntax unified
	.thumb
	.thumb_func
	.type	archive_scene_search_text_input_callback, %function
archive_scene_search_text_input_callback:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	ldr	r0, [r0, #8]
	movs	r1, #0
	b	view_dispatcher_send_custom_event
	.size	archive_scene_search_text_input_callback, .-archive_scene_search_text_input_callback
	.section	.rodata.archive_scene_search_dirwalk.str1.1,"aMS",%progbits,1
.LC3:
	.ascii	"storage\000"
.LC5:
	.ascii	"/ext\000"
.LC6:
	.ascii	"/app:search/Error while searching!\000"
.LC7:
	.ascii	"/app:search/No results found!\000"
.LC8:
	.ascii	"/app:search/Search for files\000"
	.section	.text.archive_scene_search_dirwalk,"ax",%progbits
	.align	1
	.global	archive_scene_search_dirwalk
	.syntax unified
	.thumb
	.thumb_func
	.type	archive_scene_search_dirwalk, %function
archive_scene_search_dirwalk:
	@ args = 0, pretend = 0, frame = 24
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, r8, r9, r10, lr}
	mov	r4, r0
	sub	sp, sp, #24
	ldr	r0, .L20
	bl	furi_record_open
	bl	dir_walk_alloc
	ldr	r2, .L20+4
	mov	r6, r0
	ldm	r2, {r0, r1}
	mov	r3, sp
	stm	r3, {r0, r1}
	movs	r2, #2
	mov	r1, r3
	mov	r0, r6
	bl	dir_walk_set_recurse_filter
	bl	furi_string_alloc
	mov	r5, r0
	bl	furi_string_alloc
	ldr	r1, .L20+8
	mov	r7, r0
	mov	r0, r6
	bl	dir_walk_open
	cmp	r0, #0
	bne	.L13
	ldr	r1, .L20+12
	ldr	r0, [r4, #20]
	b	.L19
.L11:
	add	r2, sp, #8
	mov	r1, r5
	mov	r0, r6
	bl	dir_walk_read
	cmp	r0, #1
	bne	.L5
	ldr	r1, .L20+12
	ldr	r0, [r4, #20]
	bl	archive_add_app_item
	add	r1, r8, #1
.L18:
	ldr	r0, [r4, #20]
	bl	archive_set_item_count
	b	.L6
.L5:
	cmp	r0, #2
	bne	.L7
	cmp	r8, #1
	ldr	r0, [r4, #20]
	bne	.L6
	ldr	r1, .L20+16
.L19:
	bl	archive_add_app_item
	movs	r1, #2
	b	.L18
.L7:
	add	r0, sp, #8
	bl	file_info_is_dir
	mov	r9, r0
	cbnz	r0, .L9
	mov	r0, r5
	bl	furi_string_get_cstr
	mov	r2, r9
	mov	r10, r0
	movs	r1, #47
	mov	r0, r5
	bl	furi_string_search_rchar
	adds	r1, r0, #1
	add	r1, r1, r10
	mov	r0, r7
	bl	furi_string_set_str
	mov	r0, r7
	bl	furi_string_get_cstr
	add	r1, r4, #48
	bl	strcasestr
	cbz	r0, .L9
	mov	r0, r5
	ldr	r10, [r4, #20]
	bl	furi_string_get_cstr
	add	r8, r8, #1
	mov	r2, r0
	mov	r1, r9
	mov	r0, r10
	bl	archive_add_file_item
	ldr	r0, [r4, #20]
	mov	r1, r8
	bl	archive_set_item_count
.L9:
	ldr	r0, [r4, #16]
	movs	r1, #4
	bl	scene_manager_get_scene_state
	cmp	r0, #0
	bne	.L11
.L6:
	ldr	r0, [r4, #20]
	movs	r1, #0
	bl	archive_get_file_at
	ldr	r1, .L20+20
	ldr	r0, [r0]
	bl	furi_string_set_str
	movs	r2, #0
	movs	r1, #4
	ldr	r0, [r4, #16]
	bl	scene_manager_set_scene_state
	mov	r0, r7
	bl	furi_string_free
	mov	r0, r5
	bl	furi_string_free
	mov	r0, r6
	bl	dir_walk_free
	ldr	r0, .L20
	bl	furi_record_close
	movs	r0, #0
	add	sp, sp, #24
	@ sp needed
	pop	{r4, r5, r6, r7, r8, r9, r10, pc}
.L13:
	mov	r8, #1
	b	.L9
.L21:
	.align	2
.L20:
	.word	.LC3
	.word	.LANCHOR0
	.word	.LC5
	.word	.LC6
	.word	.LC7
	.word	.LC8
	.size	archive_scene_search_dirwalk, .-archive_scene_search_dirwalk
	.section	.rodata.archive_scene_search_on_enter.str1.1,"aMS",%progbits,1
.LC9:
	.ascii	"\000"
.LC10:
	.ascii	"Search for files:\000"
	.section	.text.archive_scene_search_on_enter,"ax",%progbits
	.align	1
	.global	archive_scene_search_on_enter
	.syntax unified
	.thumb
	.thumb_func
	.type	archive_scene_search_on_enter, %function
archive_scene_search_on_enter:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r4, r5, r6, lr}
	ldr	r5, [r0, #24]
	ldr	r1, .L23
	add	r6, r0, #48
	mov	r4, r0
	movs	r2, #254
	mov	r0, r6
	bl	strlcpy
	mov	r0, r5
	ldr	r1, .L23+4
	bl	text_input_set_header_text
	movs	r3, #254
	movs	r2, #0
	strd	r3, r2, [sp]
	mov	r0, r5
	ldr	r1, .L23+8
	mov	r3, r6
	mov	r2, r4
	bl	text_input_set_result_callback
	ldr	r0, [r4, #8]
	movs	r1, #1
	add	sp, sp, #8
	@ sp needed
	pop	{r4, r5, r6, lr}
	b	view_dispatcher_switch_to_view
.L24:
	.align	2
.L23:
	.word	.LC9
	.word	.LC10
	.word	archive_scene_search_text_input_callback
	.size	archive_scene_search_on_enter, .-archive_scene_search_on_enter
	.section	.rodata.archive_scene_search_on_event.str1.1,"aMS",%progbits,1
.LC11:
	.ascii	"/app:search/Cancel search\000"
.LC12:
	.ascii	"ArchiveSearchWorker\000"
	.section	.text.archive_scene_search_on_event,"ax",%progbits
	.align	1
	.global	archive_scene_search_on_event
	.syntax unified
	.thumb
	.thumb_func
	.type	archive_scene_search_on_event, %function
archive_scene_search_on_event:
	@ args = 0, pretend = 0, frame = 8
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r4, lr}
	add	r3, sp, #8
	stmdb	r3, {r1, r2}
	mov	r4, r0
	ldrb	r0, [sp]	@ zero_extendqisi2
	cbnz	r0, .L27
	cbnz	r2, .L26
	ldr	r0, [r4, #20]
	bl	archive_file_array_rm_all
	ldr	r1, .L29
	ldr	r0, [r4, #20]
	bl	archive_add_app_item
	ldr	r0, [r4, #20]
	movs	r1, #1
	bl	archive_set_item_count
	ldr	r0, [r4, #16]
	movs	r2, #1
	movs	r1, #4
	bl	scene_manager_set_scene_state
	ldr	r2, .L29+4
	ldr	r0, .L29+8
	mov	r3, r4
	mov	r1, #1024
	bl	furi_thread_alloc_ex
	str	r0, [r4, #320]
	bl	furi_thread_start
	ldr	r0, [r4, #16]
	bl	scene_manager_previous_scene
	movs	r0, #1
.L26:
	add	sp, sp, #8
	@ sp needed
	pop	{r4, pc}
.L27:
	movs	r0, #0
	b	.L26
.L30:
	.align	2
.L29:
	.word	.LC11
	.word	archive_scene_search_dirwalk
	.word	.LC12
	.size	archive_scene_search_on_event, .-archive_scene_search_on_event
	.section	.text.archive_scene_search_on_exit,"ax",%progbits
	.align	1
	.global	archive_scene_search_on_exit
	.syntax unified
	.thumb
	.thumb_func
	.type	archive_scene_search_on_exit, %function
archive_scene_search_on_exit:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	ldr	r0, [r0, #24]
	b	text_input_reset
	.size	archive_scene_search_on_exit, .-archive_scene_search_on_exit
	.section	.rodata.str1.1,"aMS",%progbits,1
.LC0:
	.ascii	"/ext/asset_packs\000"
.LC1:
	.ascii	"/ext/dolphin\000"
	.section	.rodata
	.align	2
	.set	.LANCHOR0,. + 0
.LC4:
	.word	.LC0
	.word	.LC1
