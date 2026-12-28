@ Main firmware build of applications/services/loader/loader.c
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
	.file	"loader.c"
	.text
	.section	.text.loader_applications_closed_callback,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	loader_applications_closed_callback, %function
loader_applications_closed_callback:
	@ args = 0, pretend = 0, frame = 24
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r2, r3, r4, r5, r6, lr}
	movs	r3, #4
	mov	r2, #-1
	mov	r1, sp
	ldr	r0, [r0, #4]
	strb	r3, [sp, #4]
	bl	furi_message_queue_put
	add	sp, sp, #28
	@ sp needed
	ldr	pc, [sp], #4
	.size	loader_applications_closed_callback, .-loader_applications_closed_callback
	.section	.text.loader_menu_closed_callback,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	loader_menu_closed_callback, %function
loader_menu_closed_callback:
	@ args = 0, pretend = 0, frame = 24
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r2, r3, r4, r5, r6, lr}
	movs	r3, #3
	mov	r2, #-1
	mov	r1, sp
	ldr	r0, [r0, #4]
	strb	r3, [sp, #4]
	bl	furi_message_queue_put
	add	sp, sp, #28
	@ sp needed
	ldr	pc, [sp], #4
	.size	loader_menu_closed_callback, .-loader_menu_closed_callback
	.section	.text.loader_start_internal,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	loader_start_internal, %function
loader_start_internal:
	@ args = 0, pretend = 0, frame = 32
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, lr}
	sub	sp, sp, #36
	movs	r4, #0
	strd	r1, r2, [sp, #16]
	str	r3, [sp, #24]
	mov	r5, r0
	strb	r4, [sp, #12]
	bl	furi_event_flag_alloc
	add	r1, sp, #8
	str	r0, [sp, #8]
	mov	r2, #-1
	ldr	r0, [r5, #4]
	str	sp, [sp, #28]
	bl	furi_message_queue_put
	mov	r2, r4
	mov	r3, #-1
	movs	r1, #1
	ldr	r0, [sp, #8]
	bl	furi_event_flag_wait
	ldr	r0, [sp, #8]
	bl	furi_event_flag_free
	ldrh	r3, [sp]
	mov	r0, r4
	uxtb	r2, r3
	bfi	r0, r2, #0, #8
	ubfx	r3, r3, #8, #8
	bfi	r0, r3, #8, #8
	add	sp, sp, #36
	@ sp needed
	pop	{r4, r5, pc}
	.size	loader_start_internal, .-loader_start_internal
	.section	.rodata.loader_dialog_prepare_and_show.str1.1,"aMS",%progbits,1
.LC0:
	.ascii	"Error: %s\000"
.LC1:
	.ascii	"%s\012Learn more:\012r.flipper.net/%s\000"
	.section	.text.loader_dialog_prepare_and_show,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	loader_dialog_prepare_and_show, %function
loader_dialog_prepare_and_show:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r4, r5, r6, r7, r8, lr}
	mov	r5, r1
	mov	r8, r0
	ldr	r1, [r1]
	ldr	r0, .L5
	bl	furi_string_alloc_printf
	ldrd	r1, r2, [r5, #4]
	mov	r7, r0
	ldr	r0, .L5+4
	bl	furi_string_alloc_printf
	mov	r6, r0
	bl	dialog_message_alloc
	mov	r4, r0
	mov	r0, r7
	bl	furi_string_get_cstr
	movs	r3, #4
	movs	r2, #2
	strd	r3, r2, [sp]
	mov	r1, r0
	movs	r3, #0
	movs	r2, #64
	mov	r0, r4
	bl	dialog_message_set_header
	mov	r0, r6
	bl	furi_string_get_cstr
	movs	r2, #0
	movs	r3, #3
	strd	r2, r3, [sp]
	mov	r1, r0
	movs	r3, #63
	mov	r0, r4
	bl	dialog_message_set_text
	movs	r3, #39
	movs	r2, #103
	ldr	r1, [r5, #12]
	mov	r0, r4
	bl	dialog_message_set_icon
	mov	r1, r4
	mov	r0, r8
	bl	dialog_message_show
	mov	r0, r4
	bl	dialog_message_free
	mov	r0, r7
	bl	furi_string_free
	mov	r0, r6
	add	sp, sp, #8
	@ sp needed
	pop	{r4, r5, r6, r7, r8, lr}
	b	furi_string_free
.L6:
	.align	2
.L5:
	.word	.LC0
	.word	.LC1
	.size	loader_dialog_prepare_and_show, .-loader_dialog_prepare_and_show
	.section	.text.loader_start_app_thread,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	loader_start_app_thread, %function
loader_start_app_thread:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, lr}
	mov	r4, r0
	mov	r5, r1
	bl	furi_hal_rtc_get_heap_track_mode
	cbz	r0, .L8
	ldr	r0, [r4, #24]
	bl	furi_thread_enable_heap_trace
.L9:
	lsls	r3, r5, #31
	bmi	.L11
	bl	furi_hal_power_insomnia_enter
	movs	r3, #1
.L10:
	ldr	r0, [r4, #24]
	strb	r3, [r4, #28]
	mov	r1, r4
	bl	furi_thread_set_state_context
	ldr	r0, [r4, #24]
	ldr	r1, .L12
	bl	furi_thread_set_state_callback
	ldr	r0, [r4, #24]
	pop	{r3, r4, r5, lr}
	b	furi_thread_start
.L8:
	ldr	r0, [r4, #24]
	bl	furi_thread_disable_heap_trace
	b	.L9
.L11:
	movs	r3, #0
	b	.L10
.L13:
	.align	2
.L12:
	.word	loader_thread_state_callback
	.size	loader_start_app_thread, .-loader_start_app_thread
	.section	.rodata.loader_make_status_error.str1.1,"aMS",%progbits,1
.LC2:
	.ascii	"Status [%d]: %s\000"
.LC3:
	.ascii	"Loader\000"
.LC4:
	.ascii	"Status [%d]\000"
	.section	.text.loader_make_status_error,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	loader_make_status_error, %function
loader_make_status_error:
	@ args = 4, pretend = 8, frame = 8
	@ frame_needed = 0, uses_anonymous_args = 1
	push	{r2, r3}
	push	{r4, r5, lr}
	sub	sp, sp, #20
	add	r2, sp, #32
	mov	r5, r1
	ldr	r1, [r2], #4
	str	r2, [sp, #12]
	mov	r4, r0
	cbz	r5, .L15
	mov	r0, r5
	bl	furi_string_vprintf
	mov	r0, r5
	bl	furi_string_get_cstr
	ldr	r2, .L17
	str	r0, [sp]
	ldr	r1, .L17+4
	mov	r3, r4
	movs	r0, #2
	bl	furi_log_print_format
.L16:
	mov	r0, r4
	add	sp, sp, #20
	@ sp needed
	pop	{r4, r5, lr}
	add	sp, sp, #8
	bx	lr
.L15:
	mov	r3, r0
	ldr	r2, .L17+8
	ldr	r1, .L17+4
	movs	r0, #2
	bl	furi_log_print_format
	b	.L16
.L18:
	.align	2
.L17:
	.word	.LC2
	.word	.LC3
	.word	.LC4
	.size	loader_make_status_error, .-loader_make_status_error
	.section	.text.loader_thread_state_callback,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	loader_thread_state_callback, %function
loader_thread_state_callback:
	@ args = 0, pretend = 0, frame = 24
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r2, r3, r4, r5, r6, lr}
	mov	r3, r2
	cbnz	r1, .L19
	movs	r2, #1
	strb	r2, [sp, #4]
	ldr	r0, [r3, #4]
	mov	r2, #-1
	mov	r1, sp
	bl	furi_message_queue_put
.L19:
	add	sp, sp, #28
	@ sp needed
	ldr	pc, [sp], #4
	.size	loader_thread_state_callback, .-loader_thread_state_callback
	.section	.text.loader_generic_synchronous_request,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	loader_generic_synchronous_request, %function
loader_generic_synchronous_request:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, lr}
	mov	r4, r1
	mov	r5, r0
	cbnz	r0, .L22
	mov	ip, #2
	.syntax unified
	sukima307:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L22:
	bl	furi_event_flag_alloc
	mov	r1, r4
	str	r0, [r4]
	mov	r2, #-1
	ldr	r0, [r5, #4]
	bl	furi_message_queue_put
	ldr	r0, [r4]
	mov	r3, #-1
	movs	r2, #0
	movs	r1, #1
	bl	furi_event_flag_wait
	ldr	r0, [r4]
	pop	{r3, r4, r5, lr}
	b	furi_event_flag_free
	.size	loader_generic_synchronous_request, .-loader_generic_synchronous_request
	.section	.text.loader_find_external_application_by_name,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	loader_find_external_application_by_name, %function
loader_find_external_application_by_name:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, r6, r7, r8, r9, lr}
	ldr	r3, .L32
	ldr	r6, .L32+4
	ldr	r7, [r3]
	mov	r5, r0
	movs	r4, #0
	mov	r8, #12
.L24:
	cmp	r7, r4
	bne	.L27
	ldr	r3, .L32+8
	ldr	r6, .L32+12
	ldr	r7, [r3]
	movs	r4, #0
	mov	r8, #12
.L28:
	cmp	r4, r7
	bne	.L30
	movs	r0, #0
	b	.L23
.L27:
	mul	r3, r8, r4
	mov	r1, r5
	ldr	r0, [r6, r3]
	add	r9, r3, r6
	bl	strcmp
	cbnz	r0, .L25
.L31:
	ldr	r0, [r9, #8]
.L23:
	pop	{r3, r4, r5, r6, r7, r8, r9, pc}
.L25:
	adds	r4, r4, #1
	b	.L24
.L30:
	mul	r3, r8, r4
	mov	r1, r5
	ldr	r0, [r6, r3]
	add	r9, r3, r6
	bl	strcmp
	cmp	r0, #0
	beq	.L31
	adds	r4, r4, #1
	b	.L28
.L33:
	.align	2
.L32:
	.word	FLIPPER_EXTERNAL_APPS_COUNT
	.word	FLIPPER_EXTERNAL_APPS
	.word	FLIPPER_SETTINGS_APPS_COUNT
	.word	FLIPPER_SETTINGS_APPS
	.size	loader_find_external_application_by_name, .-loader_find_external_application_by_name
	.section	.rodata.loader_show_gui_error.str1.1,"aMS",%progbits,1
.LC5:
	.ascii	"Reinstall firmware\012to run this app\000"
.LC6:
	.ascii	"Update needed\000"
.LC7:
	.ascii	"Install SD card\012to run this app\000"
.LC8:
	.ascii	"SD card needed\000"
.LC9:
	.ascii	"dialogs\000"
.LC10:
	.ascii	"storage\000"
.LC11:
	.ascii	"Error: Out of Memory\000"
.LC12:
	.ascii	"Not enough RAM to run the\012app. Please reboot the"
	.ascii	" device\000"
.LC13:
	.ascii	"Reboot\000"
.LC14:
	.ascii	"Error\000"
.LC15:
	.ascii	"\000"
.LC16:
	.ascii	"/ext/apps/\000"
.LC17:
	.ascii	"\012\000"
.LC18:
	.ascii	", \000"
.LC19:
	.ascii	": \000"
	.section	.text.loader_show_gui_error,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	loader_show_gui_error, %function
loader_show_gui_error:
	@ args = 0, pretend = 0, frame = 8
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r2, r3, r4, r5, r6, r7, r8, lr}
	mov	r6, r2
	strh	r0, [sp, #12]	@ movhi
	uxtb	r7, r0
	mov	r8, r1
	cbnz	r1, .L35
	mov	ip, #2
	.syntax unified
	sukima421:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L35:
	ldr	r0, .L54
	bl	furi_record_open
	mov	r5, r0
	bl	dialog_message_alloc
	cmp	r7, #2
	mov	r4, r0
	bne	.L36
	mov	r0, r8
	bl	loader_find_external_application_by_name
	cbz	r0, .L37
	ldr	r0, .L54+4
	ldr	r6, .L54+8
	bl	furi_record_open
	bl	storage_sd_status
	ldr	r3, .L54+12
	ldr	r1, .L54+16
	cmp	r0, #0
	it	eq
	moveq	r6, r3
	ldr	r3, .L54+20
	ldr	r0, .L54+4
	ite	eq
	moveq	r8, r3
	movne	r8, r1
	bl	furi_record_close
	movs	r3, #4
	str	r3, [sp]
	movs	r2, #64
	movs	r3, #3
	mov	r1, r8
	mov	r0, r4
	str	r7, [sp, #4]
	bl	dialog_message_set_header
	ldr	r1, .L54+24
	movs	r3, #22
	movs	r2, #83
	mov	r0, r4
	bl	dialog_message_set_icon
	movs	r3, #0
	str	r3, [sp]
	str	r7, [sp, #4]
	movs	r3, #26
	movs	r2, #3
	mov	r1, r6
.L52:
	mov	r0, r4
	bl	dialog_message_set_text
	mov	r1, r4
	mov	r0, r5
	bl	dialog_message_show
	b	.L39
.L37:
	ldr	r1, .L54+28
.L53:
	mov	r0, r5
	bl	loader_dialog_prepare_and_show
.L39:
	mov	r0, r4
	bl	dialog_message_free
	ldr	r0, .L54
	add	sp, sp, #16
	@ sp needed
	pop	{r4, r5, r6, r7, r8, lr}
	b	furi_record_close
.L36:
	cmp	r7, #3
	bne	.L39
	ldrb	r3, [sp, #13]	@ zero_extendqisi2
	subs	r3, r3, #1
	cmp	r3, #6
	bhi	.L41
	tbb	[pc, r3]
.L43:
	.byte	(.L49-.L43)/2
	.byte	(.L48-.L43)/2
	.byte	(.L47-.L43)/2
	.byte	(.L46-.L43)/2
	.byte	(.L45-.L43)/2
	.byte	(.L44-.L43)/2
	.byte	(.L42-.L43)/2
	.p2align 1
.L49:
	ldr	r1, .L54+32
	b	.L53
.L48:
	ldr	r1, .L54+36
	b	.L53
.L47:
	ldr	r1, .L54+40
	b	.L53
.L46:
	ldr	r1, .L54+44
	b	.L53
.L45:
	ldr	r1, .L54+48
	b	.L53
.L42:
	ldr	r1, .L54+52
	b	.L53
.L44:
	movs	r6, #4
	movs	r7, #2
	ldr	r1, .L54+56
	movs	r3, #0
	movs	r2, #64
	strd	r6, r7, [sp]
	bl	dialog_message_set_header
	ldr	r1, .L54+60
	movs	r3, #13
	movs	r2, #64
	mov	r0, r4
	strd	r6, r7, [sp]
	bl	dialog_message_set_text
	movs	r2, #0
	mov	r1, r2
	ldr	r3, .L54+64
	mov	r0, r4
	bl	dialog_message_set_buttons
	mov	r1, r4
	mov	r0, r5
	bl	dialog_message_show
	cmp	r0, #3
	bne	.L39
	bl	furi_hal_power_reset
.L41:
	movs	r7, #4
	movs	r3, #2
	strd	r7, r3, [sp]
	ldr	r1, .L54+68
	movs	r3, #0
	movs	r2, #64
	bl	dialog_message_set_header
	ldr	r2, .L54+72
	ldr	r1, .L54+76
	movs	r3, #0
	mov	r0, r6
	bl	furi_string_replace_str
	ldr	r2, .L54+80
	ldr	r1, .L54+84
	movs	r3, #0
	mov	r0, r6
	bl	furi_string_replace_str
	ldr	r2, .L54+80
	ldr	r1, .L54+88
	movs	r3, #0
	mov	r0, r6
	bl	furi_string_replace_str
	mov	r0, r6
	bl	furi_string_get_cstr
	strd	r7, r7, [sp]
	mov	r1, r0
	movs	r3, #35
	movs	r2, #64
	b	.L52
.L55:
	.align	2
.L54:
	.word	.LC9
	.word	.LC10
	.word	.LC7
	.word	.LC5
	.word	.LC8
	.word	.LC6
	.word	I_WarningDolphinFlip_45x42
	.word	err_app_not_found
	.word	err_invalid_flie
	.word	err_invalid_manifest
	.word	err_missing_imports
	.word	err_hw_target_mismatch
	.word	err_outdated_app
	.word	err_outdated_firmware
	.word	.LC11
	.word	.LC12
	.word	.LC13
	.word	.LC14
	.word	.LC15
	.word	.LC16
	.word	.LC17
	.word	.LC18
	.word	.LC19
	.size	loader_show_gui_error, .-loader_show_gui_error
	.section	.rodata.loader_do_emit_queue_empty_event.str1.1,"aMS",%progbits,1
.LC20:
	.ascii	"Launch queue empty\000"
	.section	.text.loader_do_emit_queue_empty_event,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	loader_do_emit_queue_empty_event, %function
loader_do_emit_queue_empty_event:
	@ args = 0, pretend = 0, frame = 8
	@ frame_needed = 0, uses_anonymous_args = 0
	ldr	r3, [r0, #24]
	push	{r0, r1, r4, lr}
	mov	r4, r0
	cbnz	r3, .L56
	ldr	r1, .L58
	ldr	r2, .L58+4
	movs	r0, #4
	bl	furi_log_print_format
	movs	r3, #3
	ldr	r0, [r4]
	strb	r3, [sp, #4]
	add	r1, sp, #4
	bl	furi_pubsub_publish
.L56:
	add	sp, sp, #8
	@ sp needed
	pop	{r4, pc}
.L59:
	.align	2
.L58:
	.word	.LC3
	.word	.LC20
	.size	loader_do_emit_queue_empty_event, .-loader_do_emit_queue_empty_event
	.section	.rodata.loader_do_start_by_name.str1.1,"aMS",%progbits,1
.LC21:
	.ascii	"Bad KB\000"
.LC22:
	.ascii	"App Too New\000"
.LC23:
	.ascii	"App Too Old\000"
.LC24:
	.ascii	"App started\000"
.LC25:
	.ascii	"Loader is locked\000"
.LC26:
	.ascii	"Loader is locked, please close the \"%s\" first\000"
.LC27:
	.ascii	"Apps\000"
.LC28:
	.ascii	"Bad USB\000"
.LC29:
	.ascii	"Loading %s\000"
.LC30:
	.ascii	"Preload failed, %s: %s\000"
.LC31:
	.ascii	"Mapping\000"
.LC32:
	.ascii	"Loaded in %zums\000"
.LC33:
	.ascii	"Load failed, %s: %s\000"
.LC34:
	.ascii	"APP:%i %c FW:%i\012This app might not work\012Conti"
	.ascii	"nue anyways?\000"
.LC35:
	.ascii	"Continue\000"
.LC36:
	.ascii	"Cancel\000"
.LC37:
	.ascii	"Starting app\000"
.LC38:
	.ascii	"Plugin %s is not runnable\000"
.LC39:
	.ascii	"Triggering BP for debugger\000"
.LC40:
	.ascii	"Application \"%s\" not found\000"
.LC41:
	.ascii	"Starting %s\000"
	.section	.text.loader_do_start_by_name,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	loader_do_start_by_name, %function
loader_do_start_by_name:
	@ args = 0, pretend = 0, frame = 88
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, r8, r9, r10, fp, lr}
	sub	sp, sp, #100
	mov	r4, r0
	mov	r6, r1
	str	r2, [sp, #12]
	mov	r8, r3
	cbz	r3, .L61
	ldr	r1, .L161
	mov	r0, r3
	bl	furi_string_set_str
.L61:
	cmp	r6, #0
	beq	.L101
	ldr	r5, [r4, #24]
	cbz	r5, .L63
	ldr	r3, .L161+4
	cmp	r5, r3
	bne	.L64
	ldr	r2, .L161+8
	mov	r1, r8
	movs	r0, #1
	bl	loader_make_status_error
.L156:
	mov	r5, r0
	cmp	r0, #0
	beq	.L69
.L106:
	movs	r3, #0
	b	.L62
.L64:
	mov	r0, r5
	bl	furi_thread_get_id
	bl	furi_thread_get_name
	ldr	r2, .L161+12
	mov	r3, r0
	mov	r1, r8
	movs	r0, #1
.L155:
	bl	loader_make_status_error
	b	.L156
.L63:
	ldr	r1, .L161+16
	mov	r0, r6
	bl	strcmp
	cbnz	r0, .L66
	ldr	r3, [r4, #12]
	cbnz	r3, .L160
	ldr	r0, .L161+20
	mov	r1, r4
	bl	loader_applications_alloc
	str	r0, [r4, #12]
.L160:
	cmp	r8, #0
	beq	.L78
	ldr	r1, .L161
	mov	r0, r8
	bl	furi_string_set_str
.L78:
	movs	r5, #0
	b	.L69
.L66:
	ldr	r0, [r4]
	strb	r5, [sp, #28]
	add	r1, sp, #28
	bl	furi_pubsub_publish
	mov	r0, r6
	ldr	r1, .L161+24
	movs	r2, #7
	bl	strncmp
	ldr	r3, .L161+28
	cmp	r0, #0
	it	eq
	moveq	r6, r3
	ldr	r3, .L161+32
	str	r3, [sp, #32]
	ldr	r3, .L161+36
	ldr	r3, [r3]
	str	r3, [sp, #36]
	ldr	r3, .L161+40
	str	r3, [sp, #40]
	ldr	r3, .L161+44
	ldr	r3, [r3]
	str	r3, [sp, #44]
	ldr	r3, .L161+48
	str	r3, [sp, #48]
	ldr	r3, .L161+52
	ldr	r3, [r3]
	str	r3, [sp, #52]
	add	r9, sp, #32
.L74:
	ldr	r3, [r9, #4]
	ldr	fp, [r9]
	str	r3, [sp, #16]
	mov	r10, #0
.L71:
	ldr	r3, [sp, #16]
	cmp	r3, r10
	bne	.L73
	adds	r5, r5, #1
	cmp	r5, #3
	add	r9, r9, #8
	bne	.L74
	mov	r0, r6
	bl	loader_find_external_application_by_name
	cmp	r0, #0
	it	ne
	movne	r6, r0
	ldr	r0, .L161+56
	bl	furi_record_open
	mov	r1, r6
	mov	r5, r0
	bl	storage_file_exists
	mov	r9, r0
	cmp	r0, #0
	beq	.L79
	cmp	r8, #0
	beq	.L80
	ldr	r1, .L161
	mov	r0, r8
	bl	furi_string_set_str
.L80:
	ldr	r3, .L161+60
	ldr	r3, [r3]
	str	r3, [sp, #16]
	mov	r1, r3
	mov	r0, r5
	bl	flipper_application_alloc
	str	r0, [r4, #32]
	bl	furi_get_tick
	mov	r3, r6
	ldr	r2, .L161+64
	ldr	r1, .L161+68
	mov	r10, r0
	movs	r0, #4
	bl	furi_log_print_format
	ldr	r0, [r4, #32]
	mov	r1, r6
	bl	flipper_application_preload_manifest
	movs	r3, #0
	cmp	r0, #1
	mov	r7, r0
	strb	r3, [r4, #36]
	beq	.L81
	cmp	r0, #3
	beq	.L81
	ldr	r0, [r4, #32]
	bl	flipper_application_get_manifest
	ldrb	r3, [r0, #85]	@ zero_extendqisi2
	str	r3, [sp, #20]
	ldrsb	r3, [r0, #85]
	cmp	r3, #0
	bge	.L82
	movs	r3, #1
	strb	r3, [r4, #36]
	bl	asset_packs_free
.L82:
	ldr	r0, [r4, #32]
	mov	r1, r6
	bl	flipper_application_preload
	subs	r3, r0, #4
	uxtb	r3, r3
	cmp	r3, #1
	mov	r7, r0
	bls	.L83
	cbz	r0, .L103
.L81:
	mov	r0, r7
	bl	flipper_application_preload_status_to_string
	mov	r1, r8
	str	r0, [sp]
	ldr	r2, .L161+72
	mov	r3, r6
	movs	r0, #3
	bl	loader_make_status_error
	subs	r7, r7, #1
	uxtb	r7, r7
	cmp	r7, #5
	mov	r8, r0
	bhi	.L104
.L154:
	ldr	r3, .L161+76
	ldrb	r5, [r3, r7]	@ zero_extendqisi2
	b	.L84
.L73:
	ldr	r1, [fp, #4]
	mov	r0, r6
	mov	r7, fp
	bl	strcmp
	cmp	r0, #0
	beq	.L72
	ldr	r1, [fp, #8]
	mov	r0, r6
	bl	strcmp
	add	fp, fp, #24
	cmp	r0, #0
	beq	.L72
	add	r10, r10, #1
	b	.L71
.L152:
	movs	r3, #0
	strb	r3, [r4, #36]
	b	.L76
.L103:
	mov	r9, r0
.L83:
	ldr	r2, .L161+80
	ldr	r1, .L161+68
	movs	r0, #4
	bl	furi_log_print_format
	ldr	r0, [r4, #32]
	bl	flipper_application_map_to_memory
	mov	r5, r0
	bl	furi_get_tick
	ldr	r2, .L161+84
	ldr	r1, .L161+68
	sub	r3, r0, r10
	movs	r0, #4
	bl	furi_log_print_format
	cmp	r5, #0
	beq	.L85
	cmp	r9, #0
	bne	.L81
	mov	r0, r5
	bl	flipper_application_load_status_to_string
	mov	r1, r8
	str	r0, [sp]
	ldr	r2, .L161+88
	mov	r3, r6
	movs	r0, #3
	bl	loader_make_status_error
	cmp	r5, #2
	mov	r8, r0
	ite	ne
	movne	r5, #0
	moveq	r5, #3
.L84:
	cmp	r8, #0
	beq	.L157
	ldr	r0, [r4, #32]
	bl	flipper_application_free
	movs	r3, #0
	str	r3, [r4, #32]
	ldr	r0, [r4]
	movs	r3, #1
	add	r1, sp, #32
	strb	r3, [sp, #32]
	bl	furi_pubsub_publish
	ldrb	r3, [r4, #36]	@ zero_extendqisi2
	cbz	r3, .L94
	bl	asset_packs_init
.L94:
	ldr	r0, .L161+56
	bl	furi_record_close
	mov	r3, r5
	mov	r5, r8
.L62:
	movs	r0, #0
	bfi	r0, r5, #0, #8
	bfi	r0, r3, #8, #8
	add	sp, sp, #100
	@ sp needed
	pop	{r4, r5, r6, r7, r8, r9, r10, fp, pc}
.L162:
	.align	2
.L161:
	.word	.LC24
	.word	-559038737
	.word	.LC25
	.word	.LC26
	.word	.LC27
	.word	loader_applications_closed_callback
	.word	.LC28
	.word	.LC21
	.word	FLIPPER_APPS
	.word	FLIPPER_APPS_COUNT
	.word	FLIPPER_SYSTEM_APPS
	.word	FLIPPER_SYSTEM_APPS_COUNT
	.word	FLIPPER_DEBUG_APPS
	.word	FLIPPER_DEBUG_APPS_COUNT
	.word	.LC10
	.word	firmware_api_interface
	.word	.LC29
	.word	.LC3
	.word	.LC30
	.word	CSWTCH.19
	.word	.LC31
	.word	.LC32
	.word	.LC33
.L85:
	cmp	r9, #0
	beq	.L86
	ldr	r0, [r4, #32]
	bl	flipper_application_get_manifest
	ldr	r1, .L163
	ldr	r2, .L163+4
	ldrh	r3, [r0, #10]	@ unaligned
	cmp	r7, #5
	it	eq
	moveq	fp, r1
	ldr	r1, [sp, #16]
	ldrh	r1, [r1]
	itet	ne
	movne	fp, r2
	moveq	r2, #62
	movne	r2, #60
	strd	r2, r1, [sp]
	add	r0, sp, #32
	ldr	r2, .L163+8
	movs	r1, #63
	bl	snprintf
	bl	dialog_message_alloc
	mov	r10, #4
	movs	r3, #2
	mov	r9, r0
	mov	r1, fp
	strd	r10, r3, [sp]
	movs	r2, #64
	movs	r3, #0
	bl	dialog_message_set_header
	ldr	r3, .L163+12
	ldr	r1, .L163+16
	movs	r2, #0
	mov	r0, r9
	bl	dialog_message_set_buttons
	movs	r3, #32
	add	r1, sp, r3
	movs	r2, #64
	mov	r0, r9
	strd	r10, r10, [sp]
	bl	dialog_message_set_text
	ldr	r0, .L163+20
	bl	furi_record_open
	mov	r1, r9
	bl	dialog_message_show
	mov	fp, r0
	mov	r0, r9
	bl	dialog_message_free
	ldr	r0, .L163+20
	bl	furi_record_close
	cmp	fp, #3
	beq	.L86
	mov	r0, r7
	bl	flipper_application_preload_status_to_string
	mov	r1, r8
	str	r0, [sp]
	ldr	r2, .L163+24
	mov	r3, r6
	mov	r0, r10
	bl	loader_make_status_error
	subs	r7, r7, #1
	uxtb	r7, r7
	cmp	r7, #5
	mov	r8, r0
	bhi	.L84
	b	.L154
.L86:
	movs	r0, #4
	ldr	r2, .L163+28
	ldr	r1, .L163+32
	bl	furi_log_print_format
	ldr	r0, [r4, #32]
	bl	flipper_application_is_plugin
	cbz	r0, .L91
	mov	r1, r8
	ldr	r2, .L163+36
	mov	r3, r6
	movs	r0, #3
	bl	loader_make_status_error
	mov	r8, r0
	b	.L84
.L91:
	ldr	r1, [sp, #12]
	ldr	r0, [r4, #32]
	bl	flipper_application_alloc_thread
	str	r0, [r4, #24]
	bl	furi_string_alloc
	mov	r1, r0
	mov	r7, r0
	mov	r0, r6
	bl	path_extract_filename_no_ext
	mov	r0, r7
	ldr	r8, [r4, #24]
	bl	furi_string_get_cstr
	mov	r1, r0
	mov	r0, r8
	bl	furi_thread_set_appid
	mov	r0, r7
	bl	furi_string_free
	bl	furi_hal_debug_is_gdb_session_active
	cbz	r0, .L92
	ldr	r2, .L163+40
	ldr	r1, .L163+32
	movs	r0, #3
	bl	furi_log_print_format
	.syntax unified
	bkpt 0
	.thumb
	.syntax unified
.L92:
	ldr	r1, [sp, #20]
	mov	r0, r4
	bl	loader_start_app_thread
.L157:
	ldr	r0, .L163+44
	bl	furi_record_close
.L69:
	mov	r0, r6
	bl	furi_string_alloc_set_str
	mov	r3, r5
	str	r0, [r4, #16]
	movs	r5, #0
	b	.L62
.L104:
	movs	r5, #0
	b	.L84
.L79:
	ldr	r0, .L163+44
	bl	furi_record_close
	ldr	r2, .L163+48
	mov	r3, r6
	mov	r1, r8
	movs	r0, #2
	b	.L155
.L101:
	mov	r5, r6
	b	.L106
.L72:
	ldr	r3, [r7, #4]
	ldr	r2, .L163+52
	ldr	r1, .L163+32
	movs	r0, #4
	bl	furi_log_print_format
	ldrsb	r3, [r7, #20]
	cmp	r3, #0
	bge	.L152
	movs	r3, #1
	strb	r3, [r4, #36]
	bl	asset_packs_free
.L76:
	ldr	r3, [sp, #12]
	cbz	r3, .L77
	ldrb	r3, [r3]	@ zero_extendqisi2
	cbz	r3, .L77
	ldr	r0, [sp, #12]
	bl	strdup
	str	r0, [r4, #20]
.L77:
	ldr	r3, [r4, #20]
	ldr	r2, [r7]
	ldr	r1, [r7, #12]
	ldr	r0, [r7, #4]
	bl	furi_thread_alloc_ex
	ldr	r1, [r7, #8]
	str	r0, [r4, #24]
	bl	furi_thread_set_appid
	ldrb	r1, [r7, #20]	@ zero_extendqisi2
	mov	r0, r4
	bl	loader_start_app_thread
	b	.L160
.L164:
	.align	2
.L163:
	.word	.LC22
	.word	.LC23
	.word	.LC34
	.word	.LC35
	.word	.LC36
	.word	.LC9
	.word	.LC30
	.word	.LC37
	.word	.LC3
	.word	.LC38
	.word	.LC39
	.word	.LC10
	.word	.LC40
	.word	.LC41
	.size	loader_do_start_by_name, .-loader_do_start_by_name
	.section	.rodata.loader_do_next_deferred_launch_if_available.str1.1,"aMS",%progbits,1
.LC42:
	.ascii	"Deferred launch: %s\000"
	.section	.text.loader_do_next_deferred_launch_if_available,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	loader_do_next_deferred_launch_if_available, %function
loader_do_next_deferred_launch_if_available:
	@ args = 0, pretend = 0, frame = 16
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, lr}
	sub	sp, sp, #20
	mov	r4, r0
	add	r1, sp, #4
	adds	r0, r0, #40
	bl	loader_queue_pop
	cmp	r0, #0
	beq	.L166
	bl	furi_string_alloc
	mov	r5, r0
	ldrd	r6, r0, [r4, #96]
	bl	loading_get_view
	mov	r1, r0
	mov	r0, r6
	bl	view_holder_set_view
	ldr	r0, [r4, #96]
	bl	view_holder_send_to_front
	ldrd	r6, r7, [sp, #4]
	ldr	r2, .L177
	ldr	r1, .L177+4
	mov	r3, r6
	movs	r0, #4
	bl	furi_log_print_format
	mov	r3, r5
	mov	r2, r7
	mov	r1, r6
	mov	r0, r4
	bl	loader_do_start_by_name
	strh	r0, [sp]	@ movhi
	uxtb	r0, r0
	cbz	r0, .L167
	ldrb	r3, [sp, #12]	@ zero_extendqisi2
	lsls	r3, r3, #30
	bpl	.L168
	ldr	r0, [sp]
	mov	r2, r5
	mov	r1, r6
	bl	loader_show_gui_error
.L168:
	mov	r0, r4
	bl	loader_do_next_deferred_launch_if_available
.L167:
	ldr	r1, [r4, #8]
	cbnz	r1, .L169
	ldr	r0, [r4, #96]
	bl	view_holder_set_view
.L169:
	mov	r0, r5
	bl	furi_string_free
	add	r0, sp, #4
	bl	loader_queue_item_clear
.L165:
	add	sp, sp, #20
	@ sp needed
	pop	{r4, r5, r6, r7, pc}
.L166:
	mov	r0, r4
	bl	loader_do_emit_queue_empty_event
	b	.L165
.L178:
	.align	2
.L177:
	.word	.LC42
	.word	.LC3
	.size	loader_do_next_deferred_launch_if_available, .-loader_do_next_deferred_launch_if_available
	.section	.text.loader_start,"ax",%progbits
	.align	1
	.global	loader_start
	.syntax unified
	.thumb
	.thumb_func
	.type	loader_start, %function
loader_start:
	@ args = 0, pretend = 0, frame = 8
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r4, lr}
	cbnz	r0, .L180
.L182:
	mov	ip, #2
	.syntax unified
	sukima1370:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L180:
	cmp	r1, #0
	beq	.L182
	bl	loader_start_internal
	uxtb	r0, r0
	add	sp, sp, #8
	@ sp needed
	pop	{r4, pc}
	.size	loader_start, .-loader_start
	.section	.text.loader_start_with_gui_error,"ax",%progbits
	.align	1
	.global	loader_start_with_gui_error
	.syntax unified
	.thumb
	.thumb_func
	.type	loader_start_with_gui_error, %function
loader_start_with_gui_error:
	@ args = 0, pretend = 0, frame = 8
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r2, r4, r5, r6, r7, lr}
	mov	r5, r1
	mov	r7, r2
	mov	r6, r0
	cbnz	r0, .L184
.L186:
	mov	ip, #2
	.syntax unified
	sukima1404:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L184:
	cmp	r1, #0
	beq	.L186
	bl	furi_string_alloc
	mov	r2, r7
	mov	r3, r0
	mov	r4, r0
	mov	r1, r5
	mov	r0, r6
	bl	loader_start_internal
	strh	r0, [sp, #4]	@ movhi
	ldr	r0, [sp, #4]
	mov	r2, r4
	mov	r1, r5
	bl	loader_show_gui_error
	mov	r0, r4
	bl	furi_string_free
	ldrb	r0, [sp, #4]	@ zero_extendqisi2
	add	sp, sp, #12
	@ sp needed
	pop	{r4, r5, r6, r7, pc}
	.size	loader_start_with_gui_error, .-loader_start_with_gui_error
	.section	.text.loader_start_detached_with_gui_error,"ax",%progbits
	.align	1
	.global	loader_start_detached_with_gui_error
	.syntax unified
	.thumb
	.thumb_func
	.type	loader_start_detached_with_gui_error, %function
loader_start_detached_with_gui_error:
	@ args = 0, pretend = 0, frame = 24
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, lr}
	mov	r6, r1
	sub	sp, sp, #24
	mov	r4, r2
	mov	r5, r0
	cbnz	r0, .L188
.L194:
	mov	ip, #2
	.syntax unified
	sukima1451:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L188:
	cmp	r1, #0
	beq	.L194
	movs	r2, #24
	movs	r1, #0
	mov	r0, sp
	bl	memset
	movs	r3, #8
	mov	r0, r6
	strb	r3, [sp, #4]
	bl	strdup
	str	r0, [sp, #8]
	cbz	r4, .L190
	mov	r0, r4
	bl	strdup
	mov	r4, r0
.L190:
	ldr	r0, [r5, #4]
	str	r4, [sp, #12]
	mov	r2, #-1
	mov	r1, sp
	bl	furi_message_queue_put
	add	sp, sp, #24
	@ sp needed
	pop	{r4, r5, r6, pc}
	.size	loader_start_detached_with_gui_error, .-loader_start_detached_with_gui_error
	.section	.text.loader_lock,"ax",%progbits
	.align	1
	.global	loader_lock
	.syntax unified
	.thumb
	.thumb_func
	.type	loader_lock, %function
loader_lock:
	@ args = 0, pretend = 0, frame = 32
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	sub	sp, sp, #32
	mov	r4, r0
	movs	r2, #20
	movs	r1, #0
	add	r0, sp, #8
	bl	memset
	movs	r3, #5
	strb	r3, [sp, #12]
	mov	r0, r4
	add	r3, sp, #4
	add	r1, sp, #8
	str	r3, [sp, #28]
	bl	loader_generic_synchronous_request
	ldrb	r0, [sp, #4]	@ zero_extendqisi2
	add	sp, sp, #32
	@ sp needed
	pop	{r4, pc}
	.size	loader_lock, .-loader_lock
	.section	.text.loader_unlock,"ax",%progbits
	.align	1
	.global	loader_unlock
	.syntax unified
	.thumb
	.thumb_func
	.type	loader_unlock, %function
loader_unlock:
	@ args = 0, pretend = 0, frame = 24
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r2, r3, r4, r5, r6, lr}
	cbnz	r0, .L197
	mov	ip, #2
	.syntax unified
	sukima1529:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L197:
	movs	r3, #6
	mov	r2, #-1
	mov	r1, sp
	ldr	r0, [r0, #4]
	strb	r3, [sp, #4]
	bl	furi_message_queue_put
	add	sp, sp, #28
	@ sp needed
	ldr	pc, [sp], #4
	.size	loader_unlock, .-loader_unlock
	.section	.text.loader_is_locked,"ax",%progbits
	.align	1
	.global	loader_is_locked
	.syntax unified
	.thumb
	.thumb_func
	.type	loader_is_locked, %function
loader_is_locked:
	@ args = 0, pretend = 0, frame = 32
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	sub	sp, sp, #32
	mov	r4, r0
	movs	r2, #20
	movs	r1, #0
	add	r0, sp, #8
	bl	memset
	movs	r3, #7
	strb	r3, [sp, #12]
	mov	r0, r4
	add	r3, sp, #4
	add	r1, sp, #8
	str	r3, [sp, #28]
	bl	loader_generic_synchronous_request
	ldrb	r0, [sp, #4]	@ zero_extendqisi2
	add	sp, sp, #32
	@ sp needed
	pop	{r4, pc}
	.size	loader_is_locked, .-loader_is_locked
	.section	.text.loader_show_menu,"ax",%progbits
	.align	1
	.global	loader_show_menu
	.syntax unified
	.thumb
	.thumb_func
	.type	loader_show_menu, %function
loader_show_menu:
	@ args = 0, pretend = 0, frame = 24
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r2, r3, r4, r5, r6, lr}
	cbnz	r0, .L200
	mov	ip, #2
	.syntax unified
	sukima1587:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L200:
	movs	r3, #2
	mov	r2, #-1
	mov	r1, sp
	ldr	r0, [r0, #4]
	strb	r3, [sp, #4]
	bl	furi_message_queue_put
	add	sp, sp, #28
	@ sp needed
	ldr	pc, [sp], #4
	.size	loader_show_menu, .-loader_show_menu
	.section	.text.loader_show_settings,"ax",%progbits
	.align	1
	.global	loader_show_settings
	.syntax unified
	.thumb
	.thumb_func
	.type	loader_show_settings, %function
loader_show_settings:
	@ args = 0, pretend = 0, frame = 24
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r2, r3, r4, r5, r6, lr}
	cbnz	r0, .L202
	mov	ip, #2
	.syntax unified
	sukima1615:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L202:
	movs	r3, #14
	mov	r2, #-1
	mov	r1, sp
	ldr	r0, [r0, #4]
	strb	r3, [sp, #4]
	bl	furi_message_queue_put
	add	sp, sp, #28
	@ sp needed
	ldr	pc, [sp], #4
	.size	loader_show_settings, .-loader_show_settings
	.section	.text.loader_get_pubsub,"ax",%progbits
	.align	1
	.global	loader_get_pubsub
	.syntax unified
	.thumb
	.thumb_func
	.type	loader_get_pubsub, %function
loader_get_pubsub:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, lr}
	cbnz	r0, .L204
	mov	ip, #2
	.syntax unified
	sukima1643:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L204:
	ldr	r0, [r0]
	pop	{r3, pc}
	.size	loader_get_pubsub, .-loader_get_pubsub
	.section	.text.loader_signal,"ax",%progbits
	.align	1
	.global	loader_signal
	.syntax unified
	.thumb
	.thumb_func
	.type	loader_signal, %function
loader_signal:
	@ args = 0, pretend = 0, frame = 32
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, lr}
	sub	sp, sp, #32
	mov	r4, r0
	mov	r6, r1
	mov	r5, r2
	movs	r1, #0
	movs	r2, #20
	add	r0, sp, #8
	bl	memset
	movs	r3, #9
	strb	r3, [sp, #12]
	mov	r0, r4
	add	r3, sp, #4
	add	r1, sp, #8
	strd	r6, r5, [sp, #16]
	str	r3, [sp, #28]
	bl	loader_generic_synchronous_request
	ldrb	r0, [sp, #4]	@ zero_extendqisi2
	add	sp, sp, #32
	@ sp needed
	pop	{r4, r5, r6, pc}
	.size	loader_signal, .-loader_signal
	.section	.text.loader_get_application_name,"ax",%progbits
	.align	1
	.global	loader_get_application_name
	.syntax unified
	.thumb
	.thumb_func
	.type	loader_get_application_name, %function
loader_get_application_name:
	@ args = 0, pretend = 0, frame = 32
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, lr}
	sub	sp, sp, #36
	mov	r4, r0
	mov	r5, r1
	movs	r2, #20
	movs	r1, #0
	add	r0, sp, #8
	bl	memset
	movs	r3, #10
	strb	r3, [sp, #12]
	mov	r0, r4
	add	r3, sp, #4
	add	r1, sp, #8
	str	r5, [sp, #16]
	str	r3, [sp, #28]
	bl	loader_generic_synchronous_request
	ldrb	r0, [sp, #4]	@ zero_extendqisi2
	add	sp, sp, #36
	@ sp needed
	pop	{r4, r5, pc}
	.size	loader_get_application_name, .-loader_get_application_name
	.section	.text.loader_get_application_launch_path,"ax",%progbits
	.align	1
	.global	loader_get_application_launch_path
	.syntax unified
	.thumb
	.thumb_func
	.type	loader_get_application_launch_path, %function
loader_get_application_launch_path:
	@ args = 0, pretend = 0, frame = 32
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, lr}
	sub	sp, sp, #36
	mov	r4, r0
	mov	r5, r1
	movs	r2, #20
	movs	r1, #0
	add	r0, sp, #8
	bl	memset
	movs	r3, #11
	strb	r3, [sp, #12]
	mov	r0, r4
	add	r3, sp, #4
	add	r1, sp, #8
	str	r5, [sp, #16]
	str	r3, [sp, #28]
	bl	loader_generic_synchronous_request
	ldrb	r0, [sp, #4]	@ zero_extendqisi2
	add	sp, sp, #36
	@ sp needed
	pop	{r4, r5, pc}
	.size	loader_get_application_launch_path, .-loader_get_application_launch_path
	.section	.text.loader_enqueue_launch,"ax",%progbits
	.align	1
	.global	loader_enqueue_launch
	.syntax unified
	.thumb
	.thumb_func
	.type	loader_enqueue_launch, %function
loader_enqueue_launch:
	@ args = 0, pretend = 0, frame = 24
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, lr}
	sub	sp, sp, #28
	mov	r7, r1
	mov	r5, r0
	movs	r1, #0
	mov	r4, r2
	mov	r0, sp
	movs	r2, #24
	mov	r6, r3
	bl	memset
	movs	r3, #12
	mov	r0, r7
	strb	r3, [sp, #4]
	bl	strdup
	str	r0, [sp, #8]
	cbz	r4, .L209
	mov	r0, r4
	bl	strdup
	mov	r4, r0
.L209:
	mov	r1, sp
	mov	r0, r5
	str	r4, [sp, #12]
	strb	r6, [sp, #16]
	bl	loader_generic_synchronous_request
	add	sp, sp, #28
	@ sp needed
	pop	{r4, r5, r6, r7, pc}
	.size	loader_enqueue_launch, .-loader_enqueue_launch
	.section	.text.loader_clear_launch_queue,"ax",%progbits
	.align	1
	.global	loader_clear_launch_queue
	.syntax unified
	.thumb
	.thumb_func
	.type	loader_clear_launch_queue, %function
loader_clear_launch_queue:
	@ args = 0, pretend = 0, frame = 24
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	sub	sp, sp, #24
	mov	r4, r0
	movs	r2, #24
	movs	r1, #0
	mov	r0, sp
	bl	memset
	movs	r3, #13
	mov	r1, sp
	mov	r0, r4
	strb	r3, [sp, #4]
	bl	loader_generic_synchronous_request
	add	sp, sp, #24
	@ sp needed
	pop	{r4, pc}
	.size	loader_clear_launch_queue, .-loader_clear_launch_queue
	.section	.rodata.loader_srv.str1.1,"aMS",%progbits,1
.LC43:
	.ascii	"gui\000"
.LC44:
	.ascii	"loader\000"
.LC45:
	.ascii	"Executing system start hooks\000"
.LC46:
	.ascii	"Starting autorun app: %s\000"
.LC47:
	.ascii	"App returned: %li\000"
.LC48:
	.ascii	"Application stopped. Free heap: %zu\000"
	.section	.text.loader_srv,"ax",%progbits
	.align	1
	.global	loader_srv
	.syntax unified
	.thumb
	.thumb_func
	.type	loader_srv, %function
loader_srv:
	@ args = 0, pretend = 0, frame = 32
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, r8, r9, lr}
	movs	r0, #104
	sub	sp, sp, #36
	bl	malloc
	mov	r4, r0
	bl	furi_pubsub_alloc
	movs	r1, #24
	str	r0, [r4]
	movs	r0, #1
	bl	furi_message_queue_alloc
	str	r0, [r4, #4]
	ldr	r0, .L295
	ldr	r6, .L295+4
	bl	furi_record_open
	str	r0, [r4, #92]
	bl	view_holder_alloc
	str	r0, [r4, #96]
	bl	loading_alloc
	str	r0, [r4, #100]
	ldrd	r1, r0, [r4, #92]
	bl	view_holder_attach_to_gui
	ldr	r0, .L295+8
	mov	r1, r4
	bl	furi_record_create
	ldr	r2, .L295+12
	ldr	r1, .L295+16
	movs	r0, #4
	bl	furi_log_print_format
	ldr	r3, .L295+20
	ldr	r7, [r3]
	movs	r5, #0
.L215:
	cmp	r7, r5
	bhi	.L216
	bl	furi_hal_rtc_get_boot_mode
	mov	r5, r0
	cbnz	r0, .L217
	ldr	r6, .L295+24
	ldr	r3, [r6]
	cbz	r3, .L217
	ldrb	r2, [r3]	@ zero_extendqisi2
	cbz	r2, .L217
	ldr	r2, .L295+28
	ldr	r1, .L295+16
	movs	r0, #4
	bl	furi_log_print_format
	ldr	r1, [r6]
	mov	r3, r5
	mov	r2, r5
	mov	r0, r4
	bl	loader_do_start_by_name
.L217:
	ldr	r5, .L295+32
	ldr	r7, .L295+36
	ldr	r6, .L295+16
.L218:
	ldr	r0, [r4, #4]
	mov	r2, #-1
	add	r1, sp, #8
	bl	furi_message_queue_get
	cmp	r0, #0
	bne	.L218
	ldrb	r3, [sp, #12]	@ zero_extendqisi2
	cmp	r3, #14
	bhi	.L218
	tbh	[pc, r3, lsl #1]
.L221:
	.2byte	(.L235-.L221)/2
	.2byte	(.L234-.L221)/2
	.2byte	(.L233-.L221)/2
	.2byte	(.L232-.L221)/2
	.2byte	(.L231-.L221)/2
	.2byte	(.L230-.L221)/2
	.2byte	(.L229-.L221)/2
	.2byte	(.L228-.L221)/2
	.2byte	(.L227-.L221)/2
	.2byte	(.L226-.L221)/2
	.2byte	(.L225-.L221)/2
	.2byte	(.L224-.L221)/2
	.2byte	(.L223-.L221)/2
	.2byte	(.L222-.L221)/2
	.2byte	(.L220-.L221)/2
	.p2align 1
.L216:
	ldr	r3, [r6], #4
	blx	r3
	adds	r5, r5, #1
	b	.L215
.L235:
	ldrd	r2, r3, [sp, #20]
	ldr	r1, [sp, #16]
	mov	r0, r4
	bl	loader_do_start_by_name
	ldr	r3, [sp, #28]
	strh	r0, [sp, #4]	@ movhi
	ldrh	r2, [sp, #4]	@ unaligned
	strh	r2, [r3]	@ unaligned
	ldrb	r3, [sp, #4]	@ zero_extendqisi2
	cbz	r3, .L292
	mov	r0, r4
	bl	loader_do_emit_queue_empty_event
.L292:
	ldr	r0, [sp, #8]
	movs	r1, #1
	bl	furi_event_flag_set
	b	.L218
.L227:
	bl	furi_string_alloc
	ldrd	r1, r2, [sp, #16]
	mov	r3, r0
	mov	r8, r0
	mov	r0, r4
	bl	loader_do_start_by_name
	strh	r0, [sp, #4]	@ movhi
	ldr	r1, [sp, #16]
	ldr	r0, [sp, #4]
	mov	r2, r8
	bl	loader_show_gui_error
	ldrb	r3, [sp, #4]	@ zero_extendqisi2
	cbz	r3, .L237
	mov	r0, r4
	bl	loader_do_emit_queue_empty_event
.L237:
	ldr	r0, [sp, #16]
	cbz	r0, .L238
	bl	free
.L238:
	ldr	r0, [sp, #20]
	cbz	r0, .L239
	bl	free
.L239:
	mov	r0, r8
	bl	furi_string_free
	b	.L218
.L233:
	ldr	r2, [r4, #8]
	cmp	r2, #0
	bne	.L218
.L293:
	ldr	r0, .L295+40
	mov	r1, r4
	bl	loader_menu_alloc
	str	r0, [r4, #8]
	b	.L218
.L220:
	ldr	r3, [r4, #8]
	cmp	r3, #0
	bne	.L218
	movs	r2, #1
	b	.L293
.L232:
	ldr	r0, [r4, #8]
	cmp	r0, #0
	beq	.L218
	bl	loader_menu_free
	movs	r3, #0
	str	r3, [r4, #8]
	b	.L218
.L228:
	ldr	r3, [r4, #24]
	ldr	r2, [sp, #28]
	subs	r3, r3, #0
	it	ne
	movne	r3, #1
.L245:
	strb	r3, [r2]
	b	.L292
.L234:
	ldr	r0, [r4, #24]
	bl	furi_thread_join
	ldr	r0, [r4, #24]
	bl	furi_thread_get_return_code
	mov	r2, r7
	mov	r3, r0
	mov	r1, r6
	movs	r0, #4
	bl	furi_log_print_format
	ldr	r0, [r4, #20]
	cbz	r0, .L240
	bl	free
	movs	r3, #0
	str	r3, [r4, #20]
.L240:
	ldrb	r3, [r4, #28]	@ zero_extendqisi2
	cbz	r3, .L241
	bl	furi_hal_power_insomnia_exit
.L241:
	ldr	r0, [r4, #32]
	cbz	r0, .L242
	bl	flipper_application_free
	movs	r3, #0
	str	r3, [r4, #32]
.L243:
	movs	r3, #0
	ldr	r0, [r4, #16]
	str	r3, [r4, #24]
	bl	furi_string_free
	bl	memmgr_get_free_heap
	ldr	r2, .L295+44
	mov	r3, r0
	mov	r1, r6
	movs	r0, #4
	bl	furi_log_print_format
	movs	r3, #2
	ldr	r0, [r4]
	strb	r3, [sp, #4]
	add	r1, sp, #4
	bl	furi_pubsub_publish
	ldrb	r3, [r4, #36]	@ zero_extendqisi2
	cbz	r3, .L244
	bl	asset_packs_init
.L244:
	mov	r0, r4
	bl	loader_do_next_deferred_launch_if_available
	b	.L218
.L242:
	ldr	r0, [r4, #24]
	bl	furi_thread_free
	b	.L243
.L230:
	ldr	r3, [r4, #24]
	ldr	r2, [sp, #28]
	cbnz	r3, .L251
	str	r5, [r4, #24]
	movs	r3, #1
	b	.L245
.L251:
	movs	r3, #0
	b	.L245
.L229:
	ldr	r3, [r4, #24]
	cmp	r3, r5
	beq	.L246
.L294:
	mov	ip, #2
	.syntax unified
	sukima2119:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L246:
	movs	r3, #0
	str	r3, [r4, #24]
	b	.L218
.L231:
	ldr	r0, [r4, #12]
	cmp	r0, #0
	beq	.L218
	bl	loader_applications_free
	movs	r3, #0
	str	r3, [r4, #12]
	b	.L218
.L226:
	ldr	r0, [r4, #24]
	ldr	r8, [sp, #28]
	cbz	r0, .L248
	cmp	r0, r5
	beq	.L255
	ldrd	r1, r2, [sp, #16]
	bl	furi_thread_signal
.L248:
	strb	r0, [r8]
	b	.L292
.L225:
	ldr	r0, [r4, #24]
	ldr	r8, [sp, #28]
	cmp	r0, #0
	beq	.L248
	cmp	r0, r5
	beq	.L255
	ldr	r9, [sp, #16]
	bl	furi_thread_get_id
	bl	furi_thread_get_name
	mov	r1, r0
	mov	r0, r9
	bl	furi_string_set_str
	movs	r0, #1
	b	.L248
.L255:
	movs	r0, #0
	b	.L248
.L224:
	ldr	r3, [r4, #24]
	ldr	r8, [sp, #28]
	cbz	r3, .L249
	cmp	r3, r5
	beq	.L257
	ldr	r1, [r4, #16]
	ldr	r0, [sp, #16]
	bl	furi_string_set
	movs	r3, #1
.L249:
	strb	r3, [r8]
	b	.L292
.L257:
	movs	r3, #0
	b	.L249
.L223:
	add	r1, sp, #16
	add	r0, r4, #40
	bl	loader_queue_push
	cmp	r0, #0
	bne	.L292
	b	.L294
.L222:
	add	r0, r4, #40
	bl	loader_queue_clear
	b	.L292
.L296:
	.align	2
.L295:
	.word	.LC43
	.word	FLIPPER_ON_SYSTEM_START
	.word	.LC44
	.word	.LC45
	.word	.LC3
	.word	FLIPPER_ON_SYSTEM_START_COUNT
	.word	FLIPPER_AUTORUN_APP_NAME
	.word	.LC46
	.word	-559038737
	.word	.LC47
	.word	loader_menu_closed_callback
	.word	.LC48
	.size	loader_srv, .-loader_srv
	.section	.rodata.CSWTCH.19,"a"
	.type	CSWTCH.19, %object
	.size	CSWTCH.19, 6
CSWTCH.19:
	.byte	1
	.byte	6
	.byte	2
	.byte	5
	.byte	7
	.byte	4
	.section	.rodata.str1.1,"aMS",%progbits,1
.LC49:
	.ascii	"Outdated\012Firmware\000"
.LC50:
	.ascii	"Update firmware\000"
.LC51:
	.ascii	"err_07\000"
	.section	.rodata.err_outdated_firmware,"a"
	.align	2
	.type	err_outdated_firmware, %object
	.size	err_outdated_firmware, 16
err_outdated_firmware:
	.word	.LC49
	.word	.LC50
	.word	.LC51
	.word	I_err_07
	.section	.rodata.str1.1
.LC52:
	.ascii	"Outdated App\000"
.LC53:
	.ascii	"Update the app\000"
.LC54:
	.ascii	"err_06\000"
	.section	.rodata.err_outdated_app,"a"
	.align	2
	.type	err_outdated_app, %object
	.size	err_outdated_app, 16
err_outdated_app:
	.word	.LC52
	.word	.LC53
	.word	.LC54
	.word	I_err_06
	.section	.rodata.str1.1
.LC55:
	.ascii	"HW Target\012Mismatch\000"
.LC56:
	.ascii	"App not supported\000"
.LC57:
	.ascii	"err_05\000"
	.section	.rodata.err_hw_target_mismatch,"a"
	.align	2
	.type	err_hw_target_mismatch, %object
	.size	err_hw_target_mismatch, 16
err_hw_target_mismatch:
	.word	.LC55
	.word	.LC56
	.word	.LC57
	.word	I_err_05
	.section	.rodata.str1.1
.LC58:
	.ascii	"Missing Imports\000"
.LC59:
	.ascii	"Update app or firmware\000"
.LC60:
	.ascii	"err_04\000"
	.section	.rodata.err_missing_imports,"a"
	.align	2
	.type	err_missing_imports, %object
	.size	err_missing_imports, 16
err_missing_imports:
	.word	.LC58
	.word	.LC59
	.word	.LC60
	.word	I_err_04
	.section	.rodata.str1.1
.LC61:
	.ascii	"Invalid Manifest\000"
.LC62:
	.ascii	"Update firmware or app\000"
.LC63:
	.ascii	"err_03\000"
	.section	.rodata.err_invalid_manifest,"a"
	.align	2
	.type	err_invalid_manifest, %object
	.size	err_invalid_manifest, 16
err_invalid_manifest:
	.word	.LC61
	.word	.LC62
	.word	.LC63
	.word	I_err_03
	.section	.rodata.str1.1
.LC64:
	.ascii	"Invalid File\000"
.LC65:
	.ascii	"err_02\000"
	.section	.rodata.err_invalid_flie,"a"
	.align	2
	.type	err_invalid_flie, %object
	.size	err_invalid_flie, 16
err_invalid_flie:
	.word	.LC64
	.word	.LC53
	.word	.LC65
	.word	I_err_02
	.section	.rodata.str1.1
.LC66:
	.ascii	"App Not Found\000"
.LC67:
	.ascii	"err_01\000"
	.section	.rodata.err_app_not_found,"a"
	.align	2
	.type	err_app_not_found, %object
	.size	err_app_not_found, 16
err_app_not_found:
	.word	.LC66
	.word	.LC62
	.word	.LC67
	.word	I_err_01
