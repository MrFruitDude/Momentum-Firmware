@ Main firmware build of applications/main/archive/scenes/archive_scene_browser.c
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
	.file	"archive_scene_browser.c"
	.text
	.section	.rodata.archive_show_file.str1.1,"aMS",%progbits,1
.LC0:
	.ascii	"storage\000"
.LC1:
	.ascii	"/ext/apps/Tools/text_viewer.fap\000"
.LC2:
	.ascii	"/ext/apps/Tools/hex_viewer.fap\000"
	.section	.text.archive_show_file,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	archive_show_file, %function
archive_show_file:
	@ args = 0, pretend = 0, frame = 1000
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, lr}
	mov	r7, r0
	sub	sp, sp, #1004
	ldr	r0, .L14
	mov	r4, r1
	bl	furi_record_open
	bl	storage_file_alloc
	movs	r3, #1
	mov	r2, r3
	mov	r1, r4
	mov	r6, r0
	bl	storage_file_open
	mov	r5, r0
	cbnz	r0, .L2
	mov	r0, r6
	bl	storage_file_free
	ldr	r0, .L14
	bl	furi_record_close
.L3:
	ldr	r1, .L14+4
	mov	r2, r4
.L13:
	mov	r0, r7
	add	sp, sp, #1004
	@ sp needed
	pop	{r4, r5, r6, r7, lr}
	b	loader_start_detached_with_gui_error
.L2:
	mov	r2, #1000
	mov	r1, sp
	mov	r0, r6
	bl	storage_file_read
	mov	r3, sp
	movs	r2, #0
.L4:
	cmp	r2, r0
	bne	.L7
.L6:
	mov	r0, r6
	bl	storage_file_free
	ldr	r0, .L14
	bl	furi_record_close
	cmp	r5, #0
	bne	.L3
	ldr	r1, .L14+8
	mov	r2, r4
	b	.L13
.L7:
	ldrb	r1, [r3], #1	@ zero_extendqisi2
	sub	ip, r1, #32
	cmp	ip, #94
	bls	.L5
	cmp	r1, #13
	beq	.L5
	cmp	r1, #10
	bne	.L9
.L5:
	adds	r2, r2, #1
	b	.L4
.L9:
	movs	r5, #0
	b	.L6
.L15:
	.align	2
.L14:
	.word	.LC0
	.word	.LC1
	.word	.LC2
	.size	archive_show_file, .-archive_show_file
	.section	.text.archive_scene_browser_callback,"ax",%progbits
	.align	1
	.global	archive_scene_browser_callback
	.syntax unified
	.thumb
	.thumb_func
	.type	archive_scene_browser_callback, %function
archive_scene_browser_callback:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	mov	r3, r1
	mov	r1, r0
	ldr	r0, [r3, #8]
	b	view_dispatcher_send_custom_event
	.size	archive_scene_browser_callback, .-archive_scene_browser_callback
	.section	.text.archive_loader_callback,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	archive_loader_callback, %function
archive_loader_callback:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	ldrb	r2, [r0]	@ zero_extendqisi2
	cmp	r2, #3
	mov	r3, r1
	bne	.L17
	ldr	r0, [r3, #8]
	movs	r1, #23
	b	view_dispatcher_send_custom_event
.L17:
	bx	lr
	.size	archive_loader_callback, .-archive_loader_callback
	.section	.text.archive_get_flipper_app_name,"ax",%progbits
	.align	1
	.global	archive_get_flipper_app_name
	.syntax unified
	.thumb
	.thumb_func
	.type	archive_get_flipper_app_name, %function
archive_get_flipper_app_name:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	cmp	r0, #21
	itte	ls
	ldrls	r3, .L22
	ldrls	r0, [r3, r0, lsl #2]
	movhi	r0, #0
	bx	lr
.L23:
	.align	2
.L22:
	.word	CSWTCH.12
	.size	archive_get_flipper_app_name, .-archive_get_flipper_app_name
	.section	.rodata.archive_run_in_app.str1.1,"aMS",%progbits,1
.LC3:
	.ascii	"loader\000"
.LC4:
	.ascii	"fav%s\000"
.LC5:
	.ascii	"What you doin?\000"
.LC6:
	.ascii	"desktop\000"
	.section	.text.archive_run_in_app,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	archive_run_in_app, %function
archive_run_in_app:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 1, uses_anonymous_args = 0
	push	{r3, r4, r5, r6, r7, r8, r9, lr}
	mov	r4, r1
	add	r7, sp, #0
	mov	r6, r0
	ldr	r0, .L48
	mov	r9, r2
	bl	furi_record_open
	ldrb	r1, [r4, #4]	@ zero_extendqisi2
	cmp	r1, #20
	mov	r5, r0
	bne	.L25
	ldr	r0, [r4]
	bl	furi_string_alloc_set
	movs	r2, #1
	movs	r1, #47
	mov	r4, r0
	bl	furi_string_search_char
	adds	r1, r0, #1
	mov	r0, r4
	bl	furi_string_right
	movs	r2, #1
	movs	r1, #47
	mov	r0, r4
	bl	furi_string_search_char
	adds	r3, r0, #1
	mov	r6, r0
	beq	.L26
	mov	r1, r0
	mov	r0, r4
	bl	furi_string_left
	mov	r0, r4
	bl	furi_string_get_cstr
	adds	r6, r6, #1
	add	r0, r0, r6
	bl	furi_string_alloc_set_str
	mov	r6, r0
	mov	r0, r4
	bl	furi_string_get_cstr
	mov	r8, r0
	mov	r0, r6
	bl	furi_string_get_cstr
	mov	r1, r8
	mov	r2, r0
	mov	r0, r5
	bl	loader_start_with_gui_error
	mov	r0, r6
	bl	furi_string_free
.L27:
	mov	r0, r4
	bl	furi_string_free
.L28:
	ldr	r0, .L48
	bl	furi_record_close
	mov	sp, r7
	@ sp needed
	pop	{r3, r4, r5, r6, r7, r8, r9, pc}
.L26:
	mov	r0, r4
	bl	furi_string_get_cstr
	movs	r2, #0
	mov	r1, r0
	mov	r0, r5
	bl	loader_start_with_gui_error
	b	.L27
.L25:
	cmp	r1, #17
	bne	.L46
.L29:
	mov	r0, r6
	bl	archive_get_tab
	cmp	r0, #9
	bne	.L31
	ldrd	r3, r1, [r6, #12]
	movs	r0, #15
	blx	r3
	b	.L28
.L31:
	movs	r1, #3
	mov	r0, r6
	bl	archive_switch_tab
	b	.L29
.L46:
	mov	r0, r1
	bl	archive_get_flipper_app_name
	mov	r8, r0
	cbz	r0, .L32
	ldrb	r3, [r4, #17]	@ zero_extendqisi2
	ldr	r0, [r4]
	cbz	r3, .L33
	bl	furi_string_get_cstr
	movs	r1, #47
	bl	strrchr
	mov	r2, r0
	cbz	r0, .L34
	adds	r2, r2, #1
.L34:
	mov	r1, r8
	mov	r0, r5
	bl	loader_start_with_gui_error
	b	.L28
.L33:
	bl	furi_string_get_cstr
	mov	r6, r0
	cmp	r9, #0
	beq	.L35
	ldrb	r3, [r4, #4]	@ zero_extendqisi2
	cmp	r3, #3
	bhi	.L35
	bl	strlen
	add	r3, r0, #11
	bic	r3, r3, #7
	mov	r4, sp
	sub	sp, sp, r3
	adds	r1, r0, #4
	ldr	r2, .L48+4
	mov	r3, r6
	mov	r0, sp
	bl	snprintf
	mov	r2, sp
	mov	r1, r8
	mov	r0, r5
	bl	loader_start_with_gui_error
	mov	sp, r4
	b	.L28
.L35:
	mov	r2, r6
	mov	r1, r8
.L47:
	mov	r0, r5
	bl	loader_start_detached_with_gui_error
	b	.L28
.L32:
	cmp	r1, #15
	bne	.L36
	ldr	r0, [r4]
	bl	furi_string_get_cstr
	mov	r2, r8
	mov	r1, r0
	b	.L47
.L36:
	cmp	r1, #19
	bne	.L37
	cbz	r6, .L38
	ldr	ip, .L48+12
	.syntax unified
	sukima347:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L38:
	ldr	r0, .L48+8
	bl	furi_record_open
	mov	r5, r0
	ldr	r0, [r4]
	bl	furi_string_get_cstr
	mov	r1, r0
	mov	r0, r5
	bl	desktop_launch_archive
	ldr	r0, .L48+8
	bl	furi_record_close
	b	.L28
.L37:
	ldr	r0, [r4]
	bl	furi_string_get_cstr
	mov	r1, r0
	mov	r0, r5
	bl	archive_show_file
	b	.L28
.L49:
	.align	2
.L48:
	.word	.LC3
	.word	.LC4
	.word	.LC6
	.word	.LC5
	.size	archive_run_in_app, .-archive_run_in_app
	.section	.text.run_with_default_app,"ax",%progbits
	.align	1
	.global	run_with_default_app
	.syntax unified
	.thumb
	.thumb_func
	.type	run_with_default_app, %function
run_with_default_app:
	@ args = 0, pretend = 0, frame = 40
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, lr}
	mov	r5, r0
	sub	sp, sp, #40
	ldr	r0, .L57
	bl	furi_record_open
	mov	r2, sp
	mov	r1, r5
	bl	storage_common_stat
	cbnz	r0, .L53
	ldrb	r6, [sp]	@ zero_extendqisi2
	and	r6, r6, #1
.L51:
	ldr	r0, .L57
	bl	furi_record_close
	bl	furi_string_alloc
	movs	r4, #0
	movs	r3, #22
	strb	r3, [sp, #24]
	str	r0, [sp, #20]
	str	r4, [sp, #28]
	bl	furi_string_alloc
	mov	r1, r5
	str	r0, [sp, #32]
	ldr	r0, [sp, #20]
	strh	r4, [sp, #36]	@ movhi
	bl	furi_string_set_str
	mov	r3, r4
	mov	r2, r6
	mov	r1, r5
	add	r0, sp, #20
	bl	archive_set_file_type
	mov	r2, r4
	add	r1, sp, #20
	mov	r0, r4
	bl	archive_run_in_app
	ldr	r0, [sp, #20]
	bl	furi_string_free
	ldr	r0, [sp, #28]
	cbz	r0, .L52
	bl	free
	str	r4, [sp, #28]
.L52:
	ldr	r0, [sp, #32]
	bl	furi_string_free
	add	sp, sp, #40
	@ sp needed
	pop	{r4, r5, r6, pc}
.L53:
	movs	r6, #0
	b	.L51
.L58:
	.align	2
.L57:
	.word	.LC0
	.size	run_with_default_app, .-run_with_default_app
	.section	.text.archive_scene_browser_on_enter,"ax",%progbits
	.align	1
	.global	archive_scene_browser_on_enter
	.syntax unified
	.thumb
	.thumb_func
	.type	archive_scene_browser_on_enter, %function
archive_scene_browser_on_enter:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, lr}
	ldr	r5, [r0, #20]
	ldr	r1, .L64
	movs	r3, #1
	mov	r2, r0
	mov	r4, r0
	strb	r3, [r5, #30]
	mov	r0, r5
	bl	archive_browser_set_callback
	mov	r0, r5
	bl	archive_get_tab
	cbnz	r0, .L61
	mov	r0, r5
	bl	archive_favorites_count
	cbnz	r0, .L61
	movs	r1, #3
	mov	r0, r5
	bl	archive_switch_tab
.L61:
	add	r1, r4, #48
	mov	r0, r5
	bl	archive_update_focus
	movs	r1, #0
	ldr	r0, [r4, #8]
	bl	view_dispatcher_switch_to_view
	ldr	r0, [r4, #4]
	bl	loader_get_pubsub
	ldr	r1, .L64+4
	mov	r2, r4
	bl	furi_pubsub_subscribe
	movs	r1, #0
	str	r0, [r4, #40]
	ldr	r0, [r4, #16]
	bl	scene_manager_get_scene_state
	cmp	r0, #1
	bne	.L63
	ldr	r0, [r4, #8]
	movs	r1, #23
	bl	view_dispatcher_send_custom_event
.L63:
	movs	r2, #0
	ldr	r0, [r4, #16]
	mov	r1, r2
	pop	{r3, r4, r5, lr}
	b	scene_manager_set_scene_state
.L65:
	.align	2
.L64:
	.word	archive_scene_browser_callback
	.word	archive_loader_callback
	.size	archive_scene_browser_on_enter, .-archive_scene_browser_on_enter
	.section	.rodata.archive_scene_browser_on_event.str1.1,"aMS",%progbits,1
.LC7:
	.ascii	"copy\000"
.LC8:
	.ascii	"move\000"
.LC9:
	.ascii	"%s\000"
.LC10:
	.ascii	"%s\012\000"
.LC11:
	.ascii	"/ext/favorites.txt\000"
.LC12:
	.ascii	"Cannot %s:\012%s\000"
	.section	.text.archive_scene_browser_on_event,"ax",%progbits
	.align	1
	.global	archive_scene_browser_on_event
	.syntax unified
	.thumb
	.thumb_func
	.type	archive_scene_browser_on_event, %function
archive_scene_browser_on_event:
	@ args = 0, pretend = 0, frame = 8
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, lr}
	ldr	r4, [r0, #20]
	add	r3, sp, #16
	mov	r5, r0
	mov	r0, r4
	stmdb	r3, {r1, r2}
	bl	archive_get_current_file
	mov	r6, r0
	mov	r0, r4
	bl	archive_get_tab
	ldrb	r3, [sp, #8]	@ zero_extendqisi2
	mov	r7, r0
	cmp	r3, #0
	bne	.L127
	ldr	r3, [sp, #12]
	subs	r3, r3, #1
	cmp	r3, #23
	bhi	.L127
	tbh	[pc, r3, lsl #1]
.L69:
	.2byte	(.L92-.L69)/2
	.2byte	(.L91-.L69)/2
	.2byte	(.L90-.L69)/2
	.2byte	(.L89-.L69)/2
	.2byte	(.L88-.L69)/2
	.2byte	(.L87-.L69)/2
	.2byte	(.L86-.L69)/2
	.2byte	(.L85-.L69)/2
	.2byte	(.L84-.L69)/2
	.2byte	(.L83-.L69)/2
	.2byte	(.L82-.L69)/2
	.2byte	(.L81-.L69)/2
	.2byte	(.L167-.L69)/2
	.2byte	(.L79-.L69)/2
	.2byte	(.L78-.L69)/2
	.2byte	(.L77-.L69)/2
	.2byte	(.L76-.L69)/2
	.2byte	(.L75-.L69)/2
	.2byte	(.L74-.L69)/2
	.2byte	(.L73-.L69)/2
	.2byte	(.L72-.L69)/2
	.2byte	(.L71-.L69)/2
	.2byte	(.L70-.L69)/2
	.2byte	(.L68-.L69)/2
	.p2align 1
.L92:
	movs	r2, #0
	movs	r1, #1
.L159:
	mov	r0, r4
	bl	archive_show_file_menu
.L93:
	movs	r0, #1
.L67:
	add	sp, sp, #16
	@ sp needed
	pop	{r4, r5, r6, r7, r8, r9, r10, pc}
.L91:
	movs	r2, #1
.L161:
	mov	r1, r2
	b	.L159
.L90:
	ldrb	r3, [r6, #4]	@ zero_extendqisi2
	cmp	r3, #21
	bhi	.L167
	clz	r2, r0
	lsrs	r2, r2, #5
	mov	r1, r6
	mov	r0, r4
	bl	archive_run_in_app
.L167:
	movs	r2, #0
	b	.L161
.L89:
	mov	r0, r4
	bl	archive_get_name
	mov	r5, r0
	cbnz	r7, .L95
	mov	r1, r0
	ldr	r0, .L168
	bl	archive_favorites_delete
	mov	r0, r4
	bl	archive_file_array_rm_selected
	b	.L167
.L95:
	ldrb	r3, [r6, #4]	@ zero_extendqisi2
	cmp	r3, #21
	bhi	.L167
	mov	r1, r0
	ldr	r0, .L168
	bl	archive_is_favorite
	cbz	r0, .L97
	mov	r1, r5
	ldr	r0, .L168
	bl	archive_favorites_delete
	b	.L167
.L97:
	ldr	r1, .L168+4
	ldr	r0, .L168+8
	mov	r2, r5
	bl	archive_file_append
	b	.L167
.L88:
	movs	r2, #0
	mov	r1, r2
	mov	r0, r4
	bl	archive_show_file_menu
	movs	r1, #0
	ldr	r0, [r5, #16]
	movs	r2, #1
	bl	scene_manager_set_scene_state
	movs	r1, #5
.L162:
	ldr	r0, [r5, #16]
	bl	scene_manager_next_scene
	b	.L93
.L87:
	ldrb	r3, [r6, #4]	@ zero_extendqisi2
	cmp	r3, #18
	bne	.L98
	mov	r0, r4
	bl	archive_get_tab
	cmp	r0, #10
	beq	.L98
	ldr	r0, .L168+12
	bl	furi_record_open
	ldr	r3, [r4, #36]
	mov	r7, r0
	cbz	r3, .L99
	bl	storage_virtual_quit
	mov	r8, r0
	cbnz	r0, .L101
	ldr	r0, [r4, #36]
	bl	storage_file_close
	ldr	r5, [r4, #36]
	str	r8, [r4, #36]
.L102:
	ldr	r0, [r6]
	bl	furi_string_get_cstr
	movs	r3, #1
	mov	r1, r0
	movs	r2, #3
	mov	r0, r5
	bl	storage_file_open
	cbz	r0, .L104
	mov	r1, r5
	mov	r0, r7
	bl	storage_virtual_init
	cmp	r0, #9
	bne	.L105
	mov	r0, r7
	bl	storage_virtual_quit
	cbnz	r0, .L104
	mov	r1, r5
	mov	r0, r7
	bl	storage_virtual_init
.L105:
	cbnz	r0, .L104
	mov	r0, r7
	bl	storage_virtual_mount
	cbz	r0, .L107
	mov	r0, r7
	bl	storage_virtual_quit
.L104:
	cbz	r5, .L101
	ldr	r3, [r4, #36]
	cbnz	r3, .L101
	mov	r0, r5
	bl	storage_file_free
.L101:
	ldr	r0, .L168+12
.L166:
	bl	furi_record_close
	b	.L167
.L99:
	bl	storage_file_alloc
	mov	r5, r0
	b	.L102
.L107:
	str	r5, [r4, #36]
.L108:
	mov	r0, r4
	bl	archive_get_tab
	cmp	r0, #10
	beq	.L104
	movs	r1, #3
	mov	r0, r4
	bl	archive_switch_tab
	b	.L108
.L98:
	ldr	r0, .L168+16
	bl	furi_record_open
	mov	r5, r0
	ldr	r0, [r6]
	bl	furi_string_get_cstr
	mov	r1, r0
	mov	r0, r5
	bl	archive_show_file
	ldr	r0, .L168+16
	b	.L166
.L86:
	movs	r2, #0
	mov	r1, r2
	mov	r0, r4
	bl	archive_show_file_menu
	cmp	r7, #0
	beq	.L93
	ldr	r0, [r4]
	bl	view_get_model
	ldr	r1, [r0, #24]
	mov	r7, r0
	cbnz	r1, .L113
.L160:
	ldr	r0, [r4]
	bl	view_commit_model
	b	.L93
.L113:
	mov	r0, r1
	bl	furi_string_alloc_set_str
	mov	r8, r0
	bl	furi_string_alloc
	mov	r6, r0
	bl	furi_string_alloc
	mov	r1, r0
	mov	r9, r0
	ldr	r0, [r7, #24]
	bl	path_extract_basename
	ldr	r0, [r4, #20]
	bl	furi_string_get_cstr
	mov	r10, r0
	mov	r0, r9
	bl	furi_string_get_cstr
	mov	r2, r6
	mov	r1, r0
	mov	r0, r10
	bl	path_concat
	mov	r0, r9
	bl	furi_string_free
	mov	r10, #0
	ldr	r0, [r7, #24]
	ldrb	r9, [r7, #28]	@ zero_extendqisi2
	bl	free
	ldr	r0, [r4]
	str	r10, [r7, #24]
	mov	r1, r10
	bl	view_commit_model
	cmp	r8, #0
	beq	.L93
	cmp	r6, #0
	beq	.L93
	ldr	r0, [r5, #8]
	movs	r1, #4
	bl	view_dispatcher_switch_to_view
	movs	r1, #1
	mov	r0, r5
	bl	archive_show_loading_popup
	mov	r0, r8
	ldr	r4, [r5, #20]
	bl	furi_string_get_cstr
	movs	r3, #1
	mov	r1, r0
	str	r3, [sp]
	mov	r2, r6
	mov	r3, r9
	mov	r0, r4
	bl	archive_copy_rename_file_or_dir
	mov	r1, r10
	mov	r7, r0
	mov	r0, r5
	bl	archive_show_loading_popup
	cbz	r7, .L115
	bl	furi_string_alloc
	ldr	r2, .L168+20
	ldr	r3, .L168+24
	mov	r4, r0
	mov	r0, r7
	cmp	r9, r10
	ite	eq
	moveq	r10, r2
	movne	r10, r3
	bl	storage_error_get_desc
	ldr	r1, .L168+28
	mov	r3, r0
	mov	r2, r10
	mov	r0, r4
	bl	furi_string_cat_printf
	mov	r0, r4
	ldr	r7, [r5, #32]
	bl	furi_string_get_cstr
	mov	r1, r0
	mov	r0, r7
	bl	dialog_message_show_storage_error
	mov	r0, r4
	bl	furi_string_free
.L117:
	mov	r0, r8
	bl	furi_string_free
	mov	r0, r6
	bl	furi_string_free
	ldr	r0, [r5, #8]
	movs	r1, #0
	bl	view_dispatcher_switch_to_view
	b	.L93
.L115:
	ldr	r0, [r5, #20]
	bl	archive_get_current_file
	cbz	r0, .L118
	ldr	r0, [r0]
	mov	r1, r6
	bl	furi_string_set
.L118:
	ldr	r0, [r5, #8]
	movs	r1, #23
	bl	view_dispatcher_send_custom_event
	b	.L117
.L85:
	movs	r2, #0
	mov	r1, r2
	mov	r0, r4
	bl	archive_show_file_menu
	cmp	r7, #0
	beq	.L93
	ldr	r0, [r4]
	bl	view_get_model
	ldr	r7, [r0, #24]
	mov	r5, r0
	cbnz	r7, .L120
	ldr	r0, [r6]
	bl	furi_string_get_cstr
	bl	strdup
	strb	r7, [r5, #28]
	str	r0, [r5, #24]
.L120:
	movs	r1, #0
	b	.L160
.L84:
	movs	r2, #0
	mov	r1, r2
	mov	r0, r4
	bl	archive_show_file_menu
	cmp	r7, #0
	beq	.L93
	ldr	r0, [r4]
	bl	view_get_model
	ldr	r3, [r0, #24]
	mov	r5, r0
	cmp	r3, #0
	bne	.L120
	ldr	r0, [r6]
	bl	furi_string_get_cstr
	bl	strdup
	movs	r3, #1
	str	r0, [r5, #24]
	strb	r3, [r5, #28]
	b	.L120
.L83:
	movs	r2, #0
	mov	r1, r2
	mov	r0, r4
	bl	archive_show_file_menu
	cmp	r7, #0
	beq	.L93
	movs	r1, #0
	ldr	r0, [r5, #16]
	movs	r2, #1
	bl	scene_manager_set_scene_state
	movs	r1, #1
	b	.L162
.L82:
	movs	r2, #0
	mov	r1, r2
	mov	r0, r4
	bl	archive_show_file_menu
	movs	r1, #0
	ldr	r0, [r5, #16]
	movs	r2, #1
	bl	scene_manager_set_scene_state
	movs	r1, #2
	b	.L162
.L81:
	movs	r2, #0
	mov	r1, r2
	mov	r0, r4
	bl	archive_show_file_menu
	movs	r1, #0
	ldr	r0, [r5, #16]
	movs	r2, #1
	bl	scene_manager_set_scene_state
	movs	r1, #3
	b	.L162
.L79:
	cbnz	r0, .L121
	movs	r1, #3
	mov	r0, r4
	bl	archive_switch_tab
.L121:
	ldr	r1, [r6]
	mov	r0, r4
	bl	archive_enter_dir
	b	.L93
.L169:
	.align	2
.L168:
	.word	.LC9
	.word	.LC10
	.word	.LC11
	.word	.LC0
	.word	.LC3
	.word	.LC8
	.word	.LC7
	.word	.LC12
.L78:
	movs	r1, #4
	ldr	r0, [r5, #16]
	bl	scene_manager_get_scene_state
	movs	r2, #0
	mov	r4, r0
	movs	r1, #4
	ldr	r0, [r5, #16]
	bl	scene_manager_set_scene_state
	ldr	r0, [r5, #320]
	cbz	r0, .L122
	bl	furi_thread_join
	ldr	r0, [r5, #320]
	bl	furi_thread_free
	movs	r3, #0
	str	r3, [r5, #320]
.L122:
	cmp	r4, #0
	bne	.L93
	movs	r1, #4
	b	.L162
.L77:
	movs	r1, #1
.L165:
	mov	r0, r4
	bl	archive_file_array_swap
	b	.L93
.L76:
	mov	r1, #-1
	b	.L165
.L75:
	movs	r2, #0
	mov	r1, r2
	mov	r0, r4
	bl	archive_show_file_menu
	ldr	r1, [r6]
	ldr	r0, [r5, #44]
	bl	furi_string_set
	movs	r1, #1
.L164:
	ldr	r0, [r5, #20]
	bl	archive_favorites_move_mode
	b	.L93
.L74:
	ldr	r0, [r5, #44]
	bl	furi_string_get_cstr
	mov	r1, r0
	mov	r0, r4
	bl	archive_update_focus
	movs	r1, #0
	b	.L164
.L73:
	ldr	r0, [r5, #20]
	movs	r1, #0
	bl	archive_favorites_move_mode
	ldr	r0, [r5, #20]
	bl	archive_favorites_save
	b	.L93
.L72:
	mov	r1, #-1
.L163:
	ldr	r0, [r5, #20]
	bl	archive_file_array_load
	b	.L93
.L71:
	movs	r1, #1
	b	.L163
.L70:
	mov	r0, r4
	cbz	r7, .L123
	bl	archive_refresh_dir
	b	.L93
.L123:
	bl	archive_favorites_read
	b	.L93
.L68:
	mov	r0, r4
	bl	archive_is_home
	cbnz	r0, .L124
	mov	r0, r4
	bl	archive_leave_dir
	b	.L93
.L124:
	ldr	r3, [r5, #40]
	cbz	r3, .L125
	ldr	r0, [r5, #4]
	bl	loader_get_pubsub
	ldr	r1, [r5, #40]
	bl	furi_pubsub_unsubscribe
	movs	r3, #0
	str	r3, [r5, #40]
.L125:
	ldr	r0, [r5, #8]
	bl	view_dispatcher_stop
	b	.L93
.L127:
	movs	r0, #0
	b	.L67
	.size	archive_scene_browser_on_event, .-archive_scene_browser_on_event
	.section	.text.archive_scene_browser_on_exit,"ax",%progbits
	.align	1
	.global	archive_scene_browser_on_exit
	.syntax unified
	.thumb
	.thumb_func
	.type	archive_scene_browser_on_exit, %function
archive_scene_browser_on_exit:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	ldr	r3, [r0, #40]
	push	{r4, lr}
	mov	r4, r0
	cbz	r3, .L170
	ldr	r0, [r0, #4]
	bl	loader_get_pubsub
	ldr	r1, [r4, #40]
	bl	furi_pubsub_unsubscribe
	movs	r3, #0
	str	r3, [r4, #40]
.L170:
	pop	{r4, pc}
	.size	archive_scene_browser_on_exit, .-archive_scene_browser_on_exit
	.section	.rodata.str1.1,"aMS",%progbits,1
.LC13:
	.ascii	"iButton\000"
.LC14:
	.ascii	"NFC\000"
.LC15:
	.ascii	"Sub-GHz\000"
.LC16:
	.ascii	"125 kHz RFID\000"
.LC17:
	.ascii	"Infrared\000"
.LC18:
	.ascii	"/ext/apps/Sub-Ghz/subghz_playlist.fap\000"
.LC19:
	.ascii	"/ext/apps/Sub-Ghz/subghz_remote.fap\000"
.LC20:
	.ascii	"/ext/apps/Infrared/ir_remote.fap\000"
.LC21:
	.ascii	"Bad KB\000"
.LC22:
	.ascii	"/ext/apps/Media/wav_player.fap\000"
.LC23:
	.ascii	"/ext/apps/GPIO/magspoof.fap\000"
.LC24:
	.ascii	"/ext/apps/Infrared/xremote.fap\000"
.LC25:
	.ascii	"/ext/apps/NFC/picopass.fap\000"
.LC26:
	.ascii	"U2F\000"
.LC27:
	.ascii	"UpdaterApp\000"
.LC28:
	.ascii	"/ext/apps/assets/js_app.fap\000"
.LC29:
	.ascii	"/ext/apps/USB/mass_storage.fap\000"
.LC30:
	.ascii	"/ext/apps/Sub-Ghz/proto_pirate.fap\000"
	.section	.rodata.CSWTCH.12,"a"
	.align	2
	.type	CSWTCH.12, %object
	.size	CSWTCH.12, 88
CSWTCH.12:
	.word	.LC13
	.word	.LC14
	.word	.LC15
	.word	.LC16
	.word	.LC17
	.word	.LC18
	.word	.LC19
	.word	.LC20
	.word	.LC21
	.word	.LC22
	.word	.LC23
	.word	.LC24
	.word	.LC25
	.word	.LC26
	.word	.LC27
	.word	0
	.word	.LC28
	.word	0
	.word	.LC29
	.word	0
	.word	0
	.word	.LC30
