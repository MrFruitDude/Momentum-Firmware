@ Main firmware build of applications/services/loader/loader_menu.c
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
	.file	"loader_menu.c"
	.text
	.section	.text.loader_menu_set_view_pending,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	loader_menu_set_view_pending, %function
loader_menu_set_view_pending:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	ldr	r3, [r0]
	ldr	r3, [r3, #12]
	ldr	r0, [r3, #96]
	b	view_holder_set_view
	.size	loader_menu_set_view_pending, .-loader_menu_set_view_pending
	.section	.text.loader_menu_switch_to_settings,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	loader_menu_switch_to_settings, %function
loader_menu_switch_to_settings:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	mov	r4, r0
	ldr	r0, [r0, #8]
	bl	submenu_get_view
	mov	r1, r4
	mov	r2, r0
	ldr	r0, .L3
	bl	furi_timer_pending_callback
	ldr	r3, [r4]
	movs	r2, #1
	strb	r2, [r3, #28]
	pop	{r4, pc}
.L4:
	.align	2
.L3:
	.word	loader_menu_set_view_pending
	.size	loader_menu_switch_to_settings, .-loader_menu_switch_to_settings
	.section	.text.loader_menu_back,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	loader_menu_back, %function
loader_menu_back:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, lr}
	ldr	r3, [r0]
	ldrb	r2, [r3, #28]	@ zero_extendqisi2
	cmp	r2, #1
	mov	r4, r0
	bne	.L6
	ldrb	r5, [r3, #29]	@ zero_extendqisi2
	cbnz	r5, .L6
	ldr	r0, [r0, #4]
	bl	menu_get_view
	mov	r1, r4
	mov	r2, r0
	ldr	r0, .L11
	bl	furi_timer_pending_callback
	ldr	r3, [r4]
	strb	r5, [r3, #28]
.L5:
	pop	{r4, r5, r6, pc}
.L6:
	ldr	r0, [r3]
	bl	furi_thread_get_id
	movs	r1, #1
	bl	furi_thread_flags_set
	ldr	r2, [r4]
	ldr	r3, [r2, #4]
	cmp	r3, #0
	beq	.L5
	pop	{r4, r5, r6, lr}
	ldr	r0, [r2, #8]
	bx	r3	@ indirect register sibling call
.L12:
	.align	2
.L11:
	.word	loader_menu_set_view_pending
	.size	loader_menu_back, .-loader_menu_back
	.section	.rodata.loader_menu_start.str1.1,"aMS",%progbits,1
.LC0:
	.ascii	"loader\000"
	.section	.text.loader_menu_start,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	loader_menu_start, %function
loader_menu_start:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, lr}
	ldr	r5, .L14
	mov	r4, r0
	mov	r0, r5
	bl	furi_record_open
	mov	r1, r4
	movs	r2, #0
	bl	loader_start_detached_with_gui_error
	mov	r0, r5
	pop	{r3, r4, r5, lr}
	b	furi_record_close
.L15:
	.align	2
.L14:
	.word	.LC0
	.size	loader_menu_start, .-loader_menu_start
	.section	.text.loader_menu_last_callback,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	loader_menu_last_callback, %function
loader_menu_last_callback:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	ldr	r3, .L17
	ldr	r3, [r3]
	movs	r2, #12
	subs	r3, r3, #1
	muls	r3, r2, r3
	ldr	r2, .L17+4
	ldr	r0, [r2, r3]
	b	loader_menu_start
.L18:
	.align	2
.L17:
	.word	FLIPPER_EXTERNAL_APPS_COUNT
	.word	FLIPPER_EXTERNAL_APPS
	.size	loader_menu_last_callback, .-loader_menu_last_callback
	.section	.rodata.loader_menu_applications_callback.str1.1,"aMS",%progbits,1
.LC1:
	.ascii	"Apps\000"
	.section	.text.loader_menu_applications_callback,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	loader_menu_applications_callback, %function
loader_menu_applications_callback:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	ldr	r0, .L20
	b	loader_menu_start
.L21:
	.align	2
.L20:
	.word	.LC1
	.size	loader_menu_applications_callback, .-loader_menu_applications_callback
	.section	.rodata.loader_menu_settings_menu_callback.str1.1,"aMS",%progbits,1
.LC2:
	.ascii	"Storage\000"
.LC3:
	.ascii	"storage\000"
	.section	.text.loader_menu_settings_menu_callback,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	loader_menu_settings_menu_callback, %function
loader_menu_settings_menu_callback:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	movs	r3, #12
	muls	r2, r3, r2
	ldr	r3, .L30
	cmp	r1, #2
	push	{r4, r5, r6, lr}
	ldr	r4, [r3, r2]
	bne	.L23
	ldr	r1, .L30+4
	mov	r0, r4
	bl	strcmp
	cbnz	r0, .L24
	ldr	r0, .L30+8
	bl	furi_record_open
	mov	r5, r0
	bl	storage_sd_status
	mov	r6, r0
	ldr	r0, .L30+8
	bl	furi_record_close
	cmp	r6, #1
	beq	.L24
	ldr	r0, .L30+12
	mov	r2, #512
	mov	r1, r5
.L29:
	pop	{r4, r5, r6, lr}
	b	run_parallel
.L24:
	mov	r0, r4
	pop	{r4, r5, r6, lr}
	b	loader_menu_start
.L23:
	cmp	r1, #3
	bne	.L22
	ldr	r0, .L30+16
	mov	r2, #512
	mov	r1, r4
	b	.L29
.L22:
	pop	{r4, r5, r6, pc}
.L31:
	.align	2
.L30:
	.word	FLIPPER_SETTINGS_APPS
	.word	.LC2
	.word	.LC3
	.word	loader_menu_storage_settings
	.word	loader_menu_setting_pin_unpin_parallel
	.size	loader_menu_settings_menu_callback, .-loader_menu_settings_menu_callback
	.section	.text.loader_menu_setting_pin_unpin_parallel,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	loader_menu_setting_pin_unpin_parallel, %function
loader_menu_setting_pin_unpin_parallel:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, lr}
	movs	r1, #0
	bl	archive_favorites_handle_setting_pin_unpin
	movs	r0, #0
	pop	{r3, pc}
	.size	loader_menu_setting_pin_unpin_parallel, .-loader_menu_setting_pin_unpin_parallel
	.section	.rodata.loader_pubsub_callback.str1.1,"aMS",%progbits,1
.LC4:
	.ascii	"LoaderMenu\000"
	.section	.text.loader_pubsub_callback,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	loader_pubsub_callback, %function
loader_pubsub_callback:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, lr}
	ldrb	r5, [r0]	@ zero_extendqisi2
	mov	r4, r1
	cbnz	r5, .L34
	ldr	r0, [r1]
	cbz	r0, .L33
	bl	furi_thread_get_id
	movs	r1, #1
	bl	furi_thread_flags_set
	ldr	r0, [r4]
	bl	furi_thread_join
	ldr	r0, [r4]
	bl	furi_thread_free
	str	r5, [r4]
.L33:
	pop	{r3, r4, r5, pc}
.L34:
	cmp	r5, #3
	bne	.L33
	ldr	r3, [r1]
	cmp	r3, #0
	bne	.L33
	mov	r3, r1
	ldr	r2, .L39
	ldr	r0, .L39+4
	mov	r1, #2048
	bl	furi_thread_alloc_ex
	str	r0, [r4]
	pop	{r3, r4, r5, lr}
	b	furi_thread_start
.L40:
	.align	2
.L39:
	.word	loader_menu_thread
	.word	.LC4
	.size	loader_pubsub_callback, .-loader_pubsub_callback
	.section	.text.loader_menu_add_app_entry,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	loader_menu_add_app_entry, %function
loader_menu_add_app_entry:
	@ args = 0, pretend = 0, frame = 16
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, r8, r9, r10, lr}
	sub	sp, sp, #24
	mov	r5, r0
	movs	r6, #0
	movs	r0, #16
	strd	r6, r3, [sp, #16]
	mov	r8, r1
	mov	r9, r2
	mov	r10, r3
	str	r1, [sp, #12]
	bl	malloc
	mov	r4, r0
	cbnz	r0, .L42
	bl	abort
.L42:
	ldr	r3, [r5, #12]
	str	r3, [r0]
	add	r3, sp, #24
	adds	r7, r0, #4
	str	r0, [r5, #12]
	ldmdb	r3, {r0, r1, r2}
	ldr	r3, .L47
	stm	r7, {r0, r1, r2}
	ldr	r7, .L47+4
	ldr	r0, [r5, #4]
	cmp	r10, #0
	it	ne
	movne	r7, r3
.L45:
	ldr	r4, [r4]
	mov	r3, r6
	adds	r6, r6, #1
	cmp	r4, #0
	bne	.L45
	ldr	r2, .L47+8
	str	r2, [sp]
	str	r5, [sp, #4]
	mov	r2, r9
	mov	r1, r8
	blx	r7
	add	sp, sp, #24
	@ sp needed
	pop	{r4, r5, r6, r7, r8, r9, r10, pc}
.L48:
	.align	2
.L47:
	.word	menu_add_placeholder
	.word	menu_add_item
	.word	loader_menu_apps_callback
	.size	loader_menu_add_app_entry, .-loader_menu_add_app_entry
	.section	.rodata.loader_menu_apps_callback.str1.1,"aMS",%progbits,1
.LC5:
	.ascii	".fap\000"
	.section	.text.loader_menu_apps_callback,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	loader_menu_apps_callback, %function
loader_menu_apps_callback:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	ldr	r2, [r0, #12]
	movs	r3, #0
	mov	r0, r2
.L50:
	cbnz	r0, .L51
.L57:
	subs	r3, r3, #1
	cmp	r1, r3
	bne	.L52
	ldr	r4, [r2, #12]
	cbz	r4, .L53
	ldr	r1, .L58
	mov	r0, r4
	bl	strstr
	cbnz	r0, .L55
	mov	r0, r4
	pop	{r4, lr}
	b	run_with_default_app
.L51:
	ldr	r0, [r0]
	adds	r3, r3, #1
	b	.L50
.L52:
	ldr	r2, [r2]
	b	.L57
.L53:
	ldr	r4, [r2, #4]
.L55:
	mov	r0, r4
	pop	{r4, lr}
	b	loader_menu_start
.L59:
	.align	2
.L58:
	.word	.LC5
	.size	loader_menu_apps_callback, .-loader_menu_apps_callback
	.section	.text.loader_menu_alloc,"ax",%progbits
	.align	1
	.global	loader_menu_alloc
	.syntax unified
	.thumb
	.thumb_func
	.type	loader_menu_alloc, %function
loader_menu_alloc:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, r6, r7, lr}
	mov	r7, r0
	movs	r0, #32
	mov	r5, r2
	mov	r6, r1
	bl	malloc
	mov	r3, #-1
	strd	r7, r6, [r0, #4]
	movs	r6, #0
	mov	r4, r0
	strd	r3, r6, [r0, #20]
	strb	r5, [r0, #29]
	strb	r5, [r0, #28]
	ldr	r0, .L61
	bl	furi_record_open
	mov	r2, r6
	mov	r1, r6
	str	r0, [r4, #12]
	ldr	r0, [r0, #96]
	bl	view_holder_set_back_callback
	ldr	r3, [r4, #12]
	ldrd	r5, r0, [r3, #96]
	bl	loading_get_view
	mov	r1, r0
	mov	r0, r5
	bl	view_holder_set_view
	ldr	r0, [r4, #12]
	bl	loader_get_pubsub
	mov	r2, r4
	ldr	r1, .L61+4
	bl	furi_pubsub_subscribe
	ldr	r2, .L61+8
	str	r0, [r4, #16]
	mov	r3, r4
	mov	r1, #2048
	ldr	r0, .L61+12
	bl	furi_thread_alloc_ex
	str	r0, [r4]
	bl	furi_thread_start
	mov	r0, r4
	pop	{r3, r4, r5, r6, r7, pc}
.L62:
	.align	2
.L61:
	.word	.LC0
	.word	loader_pubsub_callback
	.word	loader_menu_thread
	.word	.LC4
	.size	loader_menu_alloc, .-loader_menu_alloc
	.section	.text.loader_menu_free,"ax",%progbits
	.align	1
	.global	loader_menu_free
	.syntax unified
	.thumb
	.thumb_func
	.type	loader_menu_free, %function
loader_menu_free:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	mov	r4, r0
	ldr	r0, [r0, #12]
	bl	loader_get_pubsub
	ldr	r1, [r4, #16]
	bl	furi_pubsub_unsubscribe
	ldr	r0, .L68
	bl	furi_record_close
	ldr	r0, [r4]
	cbz	r0, .L64
	bl	furi_thread_join
	ldr	r0, [r4]
	bl	furi_thread_free
.L64:
	ldr	r3, [r4, #12]
	movs	r1, #0
	ldr	r0, [r3, #96]
	bl	view_holder_set_view
	mov	r0, r4
	pop	{r4, lr}
	b	free
.L69:
	.align	2
.L68:
	.word	.LC0
	.size	loader_menu_free, .-loader_menu_free
	.section	.text.loader_menu_load_fap_meta,"ax",%progbits
	.align	1
	.global	loader_menu_load_fap_meta
	.syntax unified
	.thumb
	.thumb_func
	.type	loader_menu_load_fap_meta, %function
loader_menu_load_fap_meta:
	@ args = 0, pretend = 0, frame = 8
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r2, r4, r5, r6, r7, lr}
	mov	r6, r3
	movs	r3, #0
	mov	r5, r0
	str	r3, [r6]
	movs	r0, #32
	mov	r4, r1
	mov	r7, r2
	bl	malloc
	mov	r1, r5
	str	r0, [sp, #4]
	mov	r3, r7
	add	r2, sp, #4
	mov	r0, r4
	bl	flipper_application_load_name_and_icon
	mov	r5, r0
	cbnz	r0, .L71
	ldr	r0, [sp, #4]
	bl	free
.L72:
	mov	r0, r5
	add	sp, sp, #12
	@ sp needed
	pop	{r4, r5, r6, r7, pc}
.L71:
	movs	r0, #12
	bl	malloc
	mov	r3, #655370
	str	r3, [r0]
	movw	r3, #257
	strh	r3, [r0, #4]	@ movhi
	mov	r4, r0
	str	r0, [r6]
	movs	r0, #4
	bl	malloc
	ldr	r3, [sp, #4]
	str	r0, [r4, #8]
	str	r3, [r0]
	b	.L72
	.size	loader_menu_load_fap_meta, .-loader_menu_load_fap_meta
	.section	.rodata.loader_menu_load_apps.str1.1,"aMS",%progbits,1
.LC6:
	.ascii	".js\000"
	.section	.text.loader_menu_load_apps,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	loader_menu_load_apps, %function
loader_menu_load_apps:
	@ args = 0, pretend = 0, frame = 8
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r4, r5, r6, r7, r8, r9, r10, lr}
	mov	r5, r0
	ldr	r0, .L102
	mov	r9, r1
	bl	furi_record_open
	mov	r8, r0
.L74:
	bl	furi_thread_flags_get
	ands	r6, r0, #1
	beq	.L88
.L87:
	ldr	r0, .L102
	add	sp, sp, #8
	@ sp needed
	pop	{r4, r5, r6, r7, r8, r9, r10, lr}
	b	furi_record_close
.L88:
	ldr	r0, [r5, #4]
	mov	r2, sp
	mov	r1, r9
	bl	menu_find_placeholder
	cmp	r0, #0
	beq	.L87
	cmp	r9, #0
	bne	.L76
	ldr	r3, [r5]
	ldr	r3, [r3, #12]
	ldr	r3, [r3, #12]
	cbz	r3, .L76
	movs	r2, #100
	movs	r1, #2
	movs	r0, #1
	bl	furi_thread_flags_wait
	b	.L74
.L76:
	ldr	r4, [r5, #12]
	ldr	r7, [sp]
	mov	r2, r4
.L78:
	cbnz	r2, .L79
	subs	r1, r6, #1
	mov	r2, r1
.L83:
	cmp	r7, r2
	bne	.L80
	ldr	r0, [r4, #12]
	adds	r7, r7, #1
	add	r7, r7, r1
	bl	furi_string_alloc_set_str
	subs	r7, r7, r6
	mov	r2, r0
	mov	r6, r0
	mov	r1, r0
	add	r3, sp, #4
	mov	r0, r8
	bl	loader_menu_load_fap_meta
	cbnz	r0, .L81
	ldr	r10, [r4, #12]
	mov	r0, r8
	mov	r1, r10
	bl	storage_dir_exists
	cmp	r0, #0
	bne	.L89
	movs	r1, #46
	mov	r0, r10
	bl	strrchr
	cmp	r0, #0
	beq	.L90
	ldr	r1, .L102+4
	bl	strcasecmp
	ldr	r3, .L102+8
	ldr	r2, .L102+12
	cmp	r0, #0
	it	eq
	moveq	r3, r2
.L85:
	str	r3, [sp, #4]
	b	.L84
.L79:
	ldr	r2, [r2]
	adds	r6, r6, #1
	b	.L78
.L80:
	ldr	r4, [r4]
	subs	r2, r2, #1
	b	.L83
.L81:
	ldr	r3, [sp, #4]
	str	r3, [r4, #8]
.L84:
	mov	r0, r6
	ldr	r10, [r4, #4]
	bl	furi_string_get_cstr
	bl	strdup
	str	r0, [r4, #4]
	mov	r0, r6
	bl	furi_string_free
	ldr	r3, [sp, #4]
	ldr	r2, [r4, #4]
	ldr	r0, [r5, #4]
	mov	r1, r7
	bl	menu_replace_placeholder
	cbz	r0, .L86
	ldr	r0, [r5, #4]
	bl	menu_get_view
	ldr	r3, [r5]
	ldr	r3, [r3, #12]
	ldr	r1, [r3, #96]
	bl	view_holder_update
.L86:
	mov	r0, r10
	bl	free
	b	.L74
.L89:
	ldr	r3, .L102+16
	b	.L85
.L90:
	ldr	r3, .L102+8
	b	.L85
.L103:
	.align	2
.L102:
	.word	.LC3
	.word	.LC6
	.word	I_file_10px
	.word	I_js_script_10px
	.word	I_dir_10px
	.size	loader_menu_load_apps, .-loader_menu_load_apps
	.section	.rodata.loader_menu_thread.str1.1,"aMS",%progbits,1
.LC7:
	.ascii	"/int/.mainmenu_apps.txt\000"
.LC8:
	.ascii	"MenuAppList Version %lu\000"
.LC9:
	.ascii	"  \012\015\011\000"
.LC10:
	.ascii	"RFID\000"
.LC11:
	.ascii	"125 kHz RFID\000"
.LC12:
	.ascii	"SubGHz\000"
.LC13:
	.ascii	"Sub-GHz\000"
.LC14:
	.ascii	"Xtreme\000"
.LC15:
	.ascii	"Momentum\000"
.LC16:
	.ascii	"/\000"
.LC17:
	.ascii	"Settings\000"
	.section	.text.loader_menu_thread,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	loader_menu_thread, %function
loader_menu_thread:
	@ args = 0, pretend = 0, frame = 16
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, r8, r9, r10, fp, lr}
	mov	r8, r0
	sub	sp, sp, #28
	movs	r0, #16
	bl	malloc
	ldrb	r5, [r8, #29]	@ zero_extendqisi2
	str	r8, [r0]
	mov	r4, r0
	cmp	r5, #0
	bne	.L105
	bl	menu_alloc
	ldr	r3, .L164
	ldr	r2, .L164+4
	ldr	r1, .L164+8
	str	r0, [r4, #4]
	str	r5, [sp, #4]
	str	r3, [sp]
	mov	r3, #-1
	bl	menu_add_item
	str	r5, [r4, #12]
	ldr	r0, .L164+12
	bl	furi_record_open
	bl	file_stream_alloc
	mov	r9, r0
	bl	furi_string_alloc
	movs	r3, #1
	mov	r5, r0
	ldr	r1, .L164+16
	mov	r2, r3
	mov	r0, r9
	bl	file_stream_open
	cbnz	r0, .L106
.L108:
	ldr	r3, .L164+20
	ldr	r7, .L164+24
	ldr	r6, [r3]
	mov	r10, #0
.L107:
	cmp	r10, r6
	add	r7, r7, #24
	bcc	.L130
	ldr	r3, .L164+28
	ldr	r6, .L164+32
	ldr	r7, [r3]
	mov	r10, #0
	subs	r7, r7, #1
.L131:
	cmp	r10, r7
	add	r6, r6, #12
	bcs	.L133
	ldrd	r1, r2, [r6, #-12]
	movs	r3, #0
	mov	r0, r4
	bl	loader_menu_add_app_entry
	add	r10, r10, #1
	b	.L131
.L106:
	mov	r1, r5
	mov	r0, r9
	bl	stream_read_line
	cmp	r0, #0
	beq	.L108
	mov	r0, r5
	bl	furi_string_get_cstr
	ldr	r1, .L164+36
	add	r2, sp, #20
	bl	sscanf
	cmp	r0, #1
	bne	.L108
	ldr	r3, [sp, #20]
	cmp	r3, #1
	bhi	.L108
.L109:
	mov	r1, r5
	mov	r0, r9
	bl	stream_read_line
	cmp	r0, #0
	bne	.L129
.L133:
	mov	r0, r5
	bl	furi_string_free
	mov	r0, r9
	bl	stream_free
	ldr	r0, .L164+12
	bl	furi_record_close
	ldr	r3, .L164+28
	ldr	r0, .L164+32
	ldr	r1, [r3]
	movs	r3, #12
	subs	r1, r1, #1
	muls	r1, r3, r1
	movs	r3, #0
	adds	r2, r0, r1
	str	r3, [sp, #4]
	ldr	r3, .L164+40
	str	r3, [sp]
	ldr	r1, [r0, r1]
	ldr	r2, [r2, #4]
	ldr	r0, [r4, #4]
	mvn	r3, #1
	bl	menu_add_item
	ldr	r3, .L164+44
	str	r3, [sp]
	str	r4, [sp, #4]
	ldr	r1, .L164+48
	ldr	r0, [r4, #4]
	ldr	r2, .L164+52
	mvn	r3, #2
	bl	menu_add_item
	ldr	r1, [r8, #20]
	ldr	r0, [r4, #4]
	bl	menu_set_selected_item
.L105:
	bl	submenu_alloc
	ldr	r3, .L164+56
	ldr	r7, .L164+60
	ldr	r3, [r3]
	ldr	r6, .L164+64
	str	r0, [r4, #8]
	movs	r5, #0
	str	r3, [sp, #8]
.L134:
	ldr	r3, [sp, #8]
	ldr	r0, [r4, #8]
	cmp	r5, r3
	bcc	.L135
	ldr	r1, [r8, #24]
	bl	submenu_set_selected_item
	ldr	r3, [r4]
	ldrb	r3, [r3, #28]	@ zero_extendqisi2
	cmp	r3, #1
	bne	.L136
	ldr	r0, [r4, #8]
	bl	submenu_get_view
	mov	r5, r0
.L137:
	ldr	r3, [r4]
	ldr	r3, [r3, #12]
	mov	r1, r5
	ldr	r0, [r3, #96]
	bl	view_holder_set_view
	ldr	r3, [r4]
	ldr	r1, .L164+68
	ldr	r3, [r3, #12]
	mov	r2, r4
	ldr	r0, [r3, #96]
	bl	view_holder_set_back_callback
	ldrb	r1, [r8, #29]	@ zero_extendqisi2
	cbnz	r1, .L138
	mov	r0, r4
	bl	loader_menu_load_apps
.L138:
	mov	r2, #-1
	movs	r1, #0
	movs	r0, #1
	bl	furi_thread_flags_wait
	ldr	r3, [r4]
	ldr	r3, [r3, #12]
	ldrd	r6, r0, [r3, #96]
	bl	loading_get_view
	movs	r2, #0
	mov	r1, r2
	mov	r5, r0
	mov	r0, r6
	bl	view_holder_set_back_callback
	mov	r1, r5
	mov	r0, r6
	bl	view_holder_set_view
	bl	furi_timer_flush
	mov	r1, r5
	mov	r0, r6
	bl	view_holder_set_view
	ldr	r5, [r4]
	ldrb	r3, [r5, #29]	@ zero_extendqisi2
	cmp	r3, #0
	beq	.L139
.L149:
	ldr	r3, [r4]
	ldrb	r3, [r3, #28]	@ zero_extendqisi2
	cmp	r3, #1
	beq	.L140
	movs	r0, #0
.L141:
	ldr	r3, [r4]
	str	r0, [r3, #24]
	ldr	r0, [r4, #8]
	bl	submenu_free
	mov	r0, r4
	bl	free
	movs	r0, #0
	add	sp, sp, #28
	@ sp needed
	pop	{r4, r5, r6, r7, r8, r9, r10, fp, pc}
.L129:
	ldr	r1, .L164+72
	mov	r0, r5
	bl	furi_string_trim
	ldr	r3, [sp, #20]
	cbnz	r3, .L111
	ldr	r1, .L164+76
	mov	r0, r5
	bl	furi_string_equal_str
	cbz	r0, .L112
	ldr	r1, .L164+80
.L163:
	mov	r0, r5
	bl	furi_string_set_str
.L111:
	ldr	r1, .L164+84
	mov	r0, r5
	bl	furi_string_start_with_str
	mov	r6, r0
	cmp	r0, #0
	beq	.L115
	mov	r0, r5
	bl	furi_string_get_cstr
	bl	strdup
	movs	r2, #1
	mov	r1, r5
	mov	r7, r0
	mov	r0, r5
	bl	path_extract_filename
	mov	r0, r5
	bl	furi_string_get_cstr
	bl	strdup
	mov	r10, r0
	cmp	r0, #0
	beq	.L109
	ldr	r6, .L164+88
.L116:
	mov	r3, r7
	mov	r2, r6
	mov	r1, r10
	mov	r0, r4
	bl	loader_menu_add_app_entry
	b	.L109
.L112:
	ldr	r1, .L164+92
	mov	r0, r5
	bl	furi_string_equal_str
	cbz	r0, .L113
	ldr	r1, .L164+96
	b	.L163
.L113:
	ldr	r1, .L164+100
	mov	r0, r5
	bl	furi_string_equal_str
	cmp	r0, #0
	beq	.L111
	ldr	r1, .L164+104
	b	.L163
.L123:
	ldr	r10, [r7, #4]
	mov	r0, r5
	mov	r1, r10
	bl	furi_string_equal_str
	add	fp, fp, #1
	add	r2, r7, #24
	cbnz	r0, .L118
	mov	r7, r2
.L121:
	ldr	r3, [sp, #8]
	cmp	r3, fp
	bhi	.L123
	mov	r10, #0
	b	.L120
.L118:
	ldr	r6, [r7, #16]
	mov	r7, r2
	cmp	r10, #0
	beq	.L121
.L120:
	ldr	r2, .L164+28
	ldr	r7, .L164+32
	ldr	r3, [r2]
	str	r3, [sp, #8]
	mov	fp, #0
.L122:
	cmp	r10, #0
	beq	.L125
	cmp	r6, #0
	beq	.L109
	movs	r7, #0
	b	.L116
.L115:
	ldr	r2, .L164+20
	ldr	r7, .L164+24
	ldr	r3, [r2]
	str	r3, [sp, #8]
	mov	fp, r0
	b	.L121
.L127:
	mov	r2, r7
	mov	r0, r5
	ldr	r10, [r2], #12
	str	r2, [sp, #12]
	mov	r1, r10
	bl	furi_string_equal_str
	add	fp, fp, #1
	ldr	r2, [sp, #12]
	cbnz	r0, .L124
	mov	r7, r2
.L125:
	ldr	r3, [sp, #8]
	cmp	fp, r3
	bcc	.L127
	b	.L109
.L124:
	ldr	r6, [r7, #4]
	mov	r7, r2
	b	.L122
.L130:
	ldr	r2, [r7, #-8]
	ldr	r1, [r7, #-20]
	movs	r3, #0
	mov	r0, r4
	bl	loader_menu_add_app_entry
	add	r10, r10, #1
	b	.L107
.L165:
	.align	2
.L164:
	.word	loader_menu_applications_callback
	.word	A_Plugins_14
	.word	.LC1
	.word	.LC3
	.word	.LC7
	.word	FLIPPER_APPS_COUNT
	.word	FLIPPER_APPS
	.word	FLIPPER_EXTERNAL_APPS_COUNT
	.word	FLIPPER_EXTERNAL_APPS
	.word	.LC8
	.word	loader_menu_last_callback
	.word	loader_menu_switch_to_settings
	.word	.LC17
	.word	A_Settings_14
	.word	FLIPPER_SETTINGS_APPS_COUNT
	.word	FLIPPER_SETTINGS_APPS
	.word	loader_menu_settings_menu_callback
	.word	loader_menu_back
	.word	.LC9
	.word	.LC10
	.word	.LC11
	.word	.LC16
	.word	I_file_10px
	.word	.LC12
	.word	.LC13
	.word	.LC14
	.word	.LC15
.L135:
	movs	r1, #12
	muls	r1, r5, r1
	movs	r3, #0
	str	r3, [sp]
	mov	r2, r5
	ldr	r1, [r7, r1]
	mov	r3, r6
	bl	submenu_add_item_ex
	adds	r5, r5, #1
	b	.L134
.L136:
	ldr	r0, [r4, #4]
	bl	menu_get_view
	movs	r1, #1
	mov	r5, r0
	mov	r0, r4
	bl	loader_menu_load_apps
	b	.L137
.L139:
	ldr	r0, [r4, #4]
	bl	menu_get_selected_item
	str	r0, [r5, #20]
	ldr	r0, [r4, #4]
	bl	menu_free
	ldr	r5, [r4, #12]
.L142:
	cbz	r5, .L144
	ldr	r3, [r5, #12]
	cbz	r3, .L146
	ldr	r0, [r5, #4]
	bl	free
	ldr	r0, [r5, #12]
	bl	free
.L146:
	ldr	r3, [r5, #8]
	cbz	r3, .L143
	ldr	r3, [r3, #8]
	ldr	r0, [r3]
	bl	free
	ldr	r3, [r5, #8]
	ldr	r0, [r3, #8]
	bl	free
	ldr	r0, [r5, #8]
	bl	free
.L143:
	ldr	r5, [r5]
	b	.L142
.L144:
	ldr	r0, [r4, #12]
	str	r5, [r4, #12]
.L147:
	cmp	r0, #0
	beq	.L149
	ldr	r5, [r0]
	bl	free
	mov	r0, r5
	b	.L147
.L140:
	ldr	r0, [r4, #8]
	bl	submenu_get_selected_item
	b	.L141
	.size	loader_menu_thread, .-loader_menu_thread
