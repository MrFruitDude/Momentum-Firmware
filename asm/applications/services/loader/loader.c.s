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
	.section	.text.loader_find_application_by_name,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	loader_find_application_by_name, %function
loader_find_application_by_name:
	@ args = 0, pretend = 0, frame = 24
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, r8, r9, r10, lr}
	sub	sp, sp, #24
	ldr	r3, .L16
	str	r3, [sp]
	ldr	r3, .L16+4
	ldr	r3, [r3]
	str	r3, [sp, #4]
	ldr	r3, .L16+8
	str	r3, [sp, #8]
	ldr	r3, .L16+12
	ldr	r3, [r3]
	str	r3, [sp, #12]
	ldr	r3, .L16+16
	str	r3, [sp, #16]
	ldr	r3, .L16+20
	ldr	r3, [r3]
	str	r3, [sp, #20]
	mov	r6, r0
	mov	r5, sp
	movs	r7, #0
.L8:
	ldrd	r4, r10, [r5]
	mov	r8, #0
.L5:
	cmp	r10, r8
	bne	.L7
	adds	r7, r7, #1
	cmp	r7, #3
	add	r5, r5, #8
	bne	.L8
	mov	r9, #0
.L4:
	mov	r0, r9
	add	sp, sp, #24
	@ sp needed
	pop	{r4, r5, r6, r7, r8, r9, r10, pc}
.L7:
	ldr	r1, [r4, #4]
	mov	r0, r6
	mov	r9, r4
	bl	strcmp
	cmp	r0, #0
	beq	.L4
	ldr	r1, [r4, #8]
	mov	r0, r6
	bl	strcmp
	adds	r4, r4, #24
	cmp	r0, #0
	beq	.L4
	add	r8, r8, #1
	b	.L5
.L17:
	.align	2
.L16:
	.word	FLIPPER_APPS
	.word	FLIPPER_APPS_COUNT
	.word	FLIPPER_SYSTEM_APPS
	.word	FLIPPER_SYSTEM_APPS_COUNT
	.word	FLIPPER_DEBUG_APPS
	.word	FLIPPER_DEBUG_APPS_COUNT
	.size	loader_find_application_by_name, .-loader_find_application_by_name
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
	ldr	r0, .L19
	bl	furi_string_alloc_printf
	ldrd	r1, r2, [r5, #4]
	mov	r7, r0
	ldr	r0, .L19+4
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
.L20:
	.align	2
.L19:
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
	cbz	r0, .L22
	ldr	r0, [r4, #24]
	bl	furi_thread_enable_heap_trace
.L23:
	lsls	r3, r5, #31
	bmi	.L25
	bl	furi_hal_power_insomnia_enter
	movs	r3, #1
.L24:
	ldr	r0, [r4, #24]
	strb	r3, [r4, #28]
	mov	r1, r4
	bl	furi_thread_set_state_context
	ldr	r0, [r4, #24]
	ldr	r1, .L26
	bl	furi_thread_set_state_callback
	ldr	r0, [r4, #24]
	pop	{r3, r4, r5, lr}
	b	furi_thread_start
.L22:
	ldr	r0, [r4, #24]
	bl	furi_thread_disable_heap_trace
	b	.L23
.L25:
	movs	r3, #0
	b	.L24
.L27:
	.align	2
.L26:
	.word	loader_thread_state_callback
	.size	loader_start_app_thread, .-loader_start_app_thread
	.section	.rodata.loader_start_internal_app.str1.1,"aMS",%progbits,1
@ Furi log format
.LC2:
	.ascii	"Starting %s\000"
.LC3:
	.ascii	"Loader\000"
	.section	.text.loader_start_internal_app,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	loader_start_internal_app, %function
loader_start_internal_app:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, lr}
	mov	r4, r1
	ldr	r3, [r1, #4]
	ldr	r1, .L38
	mov	r5, r0
	mov	r6, r2
	movs	r0, #4
	ldr	r2, .L38+4
	bl	furi_log_print_format
	ldrsb	r3, [r4, #20]
	cmp	r3, #0
	bge	.L29
	movs	r3, #1
	strb	r3, [r5, #36]
	bl	asset_packs_free
.L30:
	cbz	r6, .L31
	ldrb	r3, [r6]	@ zero_extendqisi2
	cbz	r3, .L31
	mov	r0, r6
	bl	strdup
	str	r0, [r5, #20]
.L31:
	ldr	r3, [r5, #20]
	ldr	r2, [r4]
	ldr	r1, [r4, #12]
	ldr	r0, [r4, #4]
	bl	furi_thread_alloc_ex
	ldr	r1, [r4, #8]
	str	r0, [r5, #24]
	bl	furi_thread_set_appid
	ldrb	r1, [r4, #20]	@ zero_extendqisi2
	mov	r0, r5
	pop	{r4, r5, r6, lr}
	b	loader_start_app_thread
.L29:
	movs	r3, #0
	strb	r3, [r5, #36]
	b	.L30
.L39:
	.align	2
.L38:
	.word	.LC3
	.word	.LC2
	.size	loader_start_internal_app, .-loader_start_internal_app
	.section	.rodata.loader_make_success_status.str1.1,"aMS",%progbits,1
.LC4:
	.ascii	"App started\000"
	.section	.text.loader_make_success_status,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	loader_make_success_status, %function
loader_make_success_status:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, lr}
	cbz	r0, .L41
	ldr	r1, .L45
	bl	furi_string_set_str
.L41:
	movs	r0, #0
	pop	{r3, pc}
.L46:
	.align	2
.L45:
	.word	.LC4
	.size	loader_make_success_status, .-loader_make_success_status
	.section	.rodata.loader_make_status_error.str1.1,"aMS",%progbits,1
@ Furi log format
.LC5:
	.ascii	"Status [%d]: %s\000"
@ Furi log format
.LC6:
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
	cbz	r5, .L48
	mov	r0, r5
	bl	furi_string_vprintf
	mov	r0, r5
	bl	furi_string_get_cstr
	ldr	r2, .L50
	str	r0, [sp]
	ldr	r1, .L50+4
	mov	r3, r4
	movs	r0, #2
	bl	furi_log_print_format
.L49:
	mov	r0, r4
	add	sp, sp, #20
	@ sp needed
	pop	{r4, r5, lr}
	add	sp, sp, #8
	bx	lr
.L48:
	mov	r3, r0
	ldr	r2, .L50+8
	ldr	r1, .L50+4
	movs	r0, #2
	bl	furi_log_print_format
	b	.L49
.L51:
	.align	2
.L50:
	.word	.LC5
	.word	.LC3
	.word	.LC6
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
	cbnz	r1, .L52
	movs	r2, #1
	strb	r2, [sp, #4]
	ldr	r0, [r3, #4]
	mov	r2, #-1
	mov	r1, sp
	bl	furi_message_queue_put
.L52:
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
	cbnz	r0, .L55
	mov	ip, #2
	.syntax unified
	sukima479:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L55:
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
	ldr	r3, .L65
	ldr	r6, .L65+4
	ldr	r7, [r3]
	mov	r5, r0
	movs	r4, #0
	mov	r8, #12
.L57:
	cmp	r7, r4
	bne	.L60
	ldr	r3, .L65+8
	ldr	r6, .L65+12
	ldr	r7, [r3]
	movs	r4, #0
	mov	r8, #12
.L61:
	cmp	r4, r7
	bne	.L63
	movs	r0, #0
	b	.L56
.L60:
	mul	r3, r8, r4
	mov	r1, r5
	ldr	r0, [r6, r3]
	add	r9, r3, r6
	bl	strcmp
	cbnz	r0, .L58
.L64:
	ldr	r0, [r9, #8]
.L56:
	pop	{r3, r4, r5, r6, r7, r8, r9, pc}
.L58:
	adds	r4, r4, #1
	b	.L57
.L63:
	mul	r3, r8, r4
	mov	r1, r5
	ldr	r0, [r6, r3]
	add	r9, r3, r6
	bl	strcmp
	cmp	r0, #0
	beq	.L64
	adds	r4, r4, #1
	b	.L61
.L66:
	.align	2
.L65:
	.word	FLIPPER_EXTERNAL_APPS_COUNT
	.word	FLIPPER_EXTERNAL_APPS
	.word	FLIPPER_SETTINGS_APPS_COUNT
	.word	FLIPPER_SETTINGS_APPS
	.size	loader_find_external_application_by_name, .-loader_find_external_application_by_name
	.section	.rodata.loader_show_gui_error.str1.1,"aMS",%progbits,1
.LC7:
	.ascii	"Reinstall firmware\012to run this app\000"
.LC8:
	.ascii	"Update needed\000"
.LC9:
	.ascii	"Install SD card\012to run this app\000"
.LC10:
	.ascii	"SD card needed\000"
.LC11:
	.ascii	"dialogs\000"
.LC12:
	.ascii	"storage\000"
.LC13:
	.ascii	"Error: Out of Memory\000"
.LC14:
	.ascii	"Not enough RAM to run the\012app. Please reboot the"
	.ascii	" device\000"
.LC15:
	.ascii	"Reboot\000"
.LC16:
	.ascii	"Error\000"
.LC17:
	.ascii	"\000"
.LC18:
	.ascii	"/ext/apps/\000"
.LC19:
	.ascii	"\012\000"
.LC20:
	.ascii	", \000"
.LC21:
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
	cbnz	r1, .L68
	mov	ip, #2
	.syntax unified
	sukima593:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L68:
	ldr	r0, .L87
	bl	furi_record_open
	mov	r5, r0
	bl	dialog_message_alloc
	cmp	r7, #2
	mov	r4, r0
	bne	.L69
	mov	r0, r8
	bl	loader_find_external_application_by_name
	cbz	r0, .L70
	ldr	r0, .L87+4
	ldr	r6, .L87+8
	bl	furi_record_open
	bl	storage_sd_status
	ldr	r3, .L87+12
	ldr	r1, .L87+16
	cmp	r0, #0
	it	eq
	moveq	r6, r3
	ldr	r3, .L87+20
	ldr	r0, .L87+4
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
	ldr	r1, .L87+24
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
.L85:
	mov	r0, r4
	bl	dialog_message_set_text
	mov	r1, r4
	mov	r0, r5
	bl	dialog_message_show
	b	.L72
.L70:
	ldr	r1, .L87+28
.L86:
	mov	r0, r5
	bl	loader_dialog_prepare_and_show
.L72:
	mov	r0, r4
	bl	dialog_message_free
	ldr	r0, .L87
	add	sp, sp, #16
	@ sp needed
	pop	{r4, r5, r6, r7, r8, lr}
	b	furi_record_close
.L69:
	cmp	r7, #3
	bne	.L72
	ldrb	r3, [sp, #13]	@ zero_extendqisi2
	subs	r3, r3, #1
	cmp	r3, #6
	bhi	.L74
	tbb	[pc, r3]
.L76:
	.byte	(.L82-.L76)/2
	.byte	(.L81-.L76)/2
	.byte	(.L80-.L76)/2
	.byte	(.L79-.L76)/2
	.byte	(.L78-.L76)/2
	.byte	(.L77-.L76)/2
	.byte	(.L75-.L76)/2
	.p2align 1
.L82:
	ldr	r1, .L87+32
	b	.L86
.L81:
	ldr	r1, .L87+36
	b	.L86
.L80:
	ldr	r1, .L87+40
	b	.L86
.L79:
	ldr	r1, .L87+44
	b	.L86
.L78:
	ldr	r1, .L87+48
	b	.L86
.L75:
	ldr	r1, .L87+52
	b	.L86
.L77:
	movs	r6, #4
	movs	r7, #2
	ldr	r1, .L87+56
	movs	r3, #0
	movs	r2, #64
	strd	r6, r7, [sp]
	bl	dialog_message_set_header
	ldr	r1, .L87+60
	movs	r3, #13
	movs	r2, #64
	mov	r0, r4
	strd	r6, r7, [sp]
	bl	dialog_message_set_text
	movs	r2, #0
	mov	r1, r2
	ldr	r3, .L87+64
	mov	r0, r4
	bl	dialog_message_set_buttons
	mov	r1, r4
	mov	r0, r5
	bl	dialog_message_show
	cmp	r0, #3
	bne	.L72
	bl	furi_hal_power_reset
.L74:
	movs	r7, #4
	movs	r3, #2
	strd	r7, r3, [sp]
	ldr	r1, .L87+68
	movs	r3, #0
	movs	r2, #64
	bl	dialog_message_set_header
	ldr	r2, .L87+72
	ldr	r1, .L87+76
	movs	r3, #0
	mov	r0, r6
	bl	furi_string_replace_str
	ldr	r2, .L87+80
	ldr	r1, .L87+84
	movs	r3, #0
	mov	r0, r6
	bl	furi_string_replace_str
	ldr	r2, .L87+80
	ldr	r1, .L87+88
	movs	r3, #0
	mov	r0, r6
	bl	furi_string_replace_str
	mov	r0, r6
	bl	furi_string_get_cstr
	strd	r7, r7, [sp]
	mov	r1, r0
	movs	r3, #35
	movs	r2, #64
	b	.L85
.L88:
	.align	2
.L87:
	.word	.LC11
	.word	.LC12
	.word	.LC9
	.word	.LC7
	.word	.LC10
	.word	.LC8
	.word	I_WarningDolphinFlip_45x42
	.word	err_app_not_found
	.word	err_invalid_flie
	.word	err_invalid_manifest
	.word	err_missing_imports
	.word	err_hw_target_mismatch
	.word	err_outdated_app
	.word	err_outdated_firmware
	.word	.LC13
	.word	.LC14
	.word	.LC15
	.word	.LC16
	.word	.LC17
	.word	.LC18
	.word	.LC19
	.word	.LC20
	.word	.LC21
	.size	loader_show_gui_error, .-loader_show_gui_error
	.section	.rodata.loader_do_emit_queue_empty_event.str1.1,"aMS",%progbits,1
@ Furi log format
.LC22:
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
	cbnz	r3, .L89
	ldr	r1, .L91
	ldr	r2, .L91+4
	movs	r0, #4
	bl	furi_log_print_format
	movs	r3, #3
	ldr	r0, [r4]
	strb	r3, [sp, #4]
	add	r1, sp, #4
	bl	furi_pubsub_publish
.L89:
	add	sp, sp, #8
	@ sp needed
	pop	{r4, pc}
.L92:
	.align	2
.L91:
	.word	.LC3
	.word	.LC22
	.size	loader_do_emit_queue_empty_event, .-loader_do_emit_queue_empty_event
	.section	.rodata.loader_do_start_by_name.str1.1,"aMS",%progbits,1
.LC23:
	.ascii	"Bad KB\000"
.LC24:
	.ascii	"App Too New\000"
.LC25:
	.ascii	"App Too Old\000"
.LC26:
	.ascii	"Loader is locked\000"
.LC27:
	.ascii	"Loader is locked, please close the \"%s\" first\000"
.LC28:
	.ascii	"Apps\000"
.LC29:
	.ascii	"Bad USB\000"
@ Furi log format
.LC30:
	.ascii	"Loading %s\000"
.LC31:
	.ascii	"Preload failed, %s: %s\000"
@ Furi log format
.LC32:
	.ascii	"Mapping\000"
@ Furi log format
.LC33:
	.ascii	"Loaded in %zums\000"
.LC34:
	.ascii	"Load failed, %s: %s\000"
.LC35:
	.ascii	"APP:%i %c FW:%i\012This app might not work\012Conti"
	.ascii	"nue anyways?\000"
.LC36:
	.ascii	"Continue\000"
.LC37:
	.ascii	"Cancel\000"
@ Furi log format
.LC38:
	.ascii	"Starting app\000"
.LC39:
	.ascii	"Plugin %s is not runnable\000"
@ Furi log format
.LC40:
	.ascii	"Triggering BP for debugger\000"
.LC41:
	.ascii	".fap\000"
.LC42:
	.ascii	"Application \"%s\" not found\000"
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
	mov	r6, r0
	mov	r0, r3
	mov	r5, r1
	str	r2, [sp, #8]
	mov	r8, r3
	bl	loader_make_success_status
	mov	r4, r0
	cmp	r5, #0
	beq	.L94
	ldr	r4, [r6, #24]
	cbz	r4, .L95
	ldr	r3, .L159
	cmp	r4, r3
	bne	.L96
	ldr	r2, .L159+4
	mov	r1, r8
	movs	r0, #1
	bl	loader_make_status_error
.L155:
	mov	r4, r0
	cmp	r0, #0
	beq	.L117
	movs	r5, #0
	b	.L94
.L96:
	mov	r0, r4
	bl	furi_thread_get_id
	bl	furi_thread_get_name
	ldr	r2, .L159+8
	mov	r3, r0
	mov	r1, r8
	movs	r0, #1
.L156:
	bl	loader_make_status_error
	b	.L155
.L95:
	ldr	r1, .L159+12
	mov	r0, r5
	bl	strcmp
	cbnz	r0, .L98
	ldr	r3, [r6, #12]
	cbnz	r3, .L158
	ldr	r0, .L159+16
	mov	r1, r6
	bl	loader_applications_alloc
	str	r0, [r6, #12]
.L158:
	mov	r0, r8
	bl	loader_make_success_status
	b	.L155
.L98:
	ldr	r0, [r6]
	strb	r4, [sp, #28]
	add	r1, sp, #28
	bl	furi_pubsub_publish
	ldr	r1, .L159+20
	movs	r2, #7
	mov	r0, r5
	bl	strncmp
	ldr	r3, .L159+24
	cmp	r0, #0
	it	eq
	moveq	r5, r3
	mov	r0, r5
	bl	loader_find_application_by_name
	mov	r4, r0
	cbz	r0, .L101
	ldr	r2, [sp, #8]
	mov	r1, r0
.L157:
	mov	r0, r6
	bl	loader_start_internal_app
	b	.L158
.L101:
	mov	r0, r5
	bl	loader_find_external_application_by_name
	cmp	r0, #0
	it	ne
	movne	r5, r0
	ldr	r0, .L159+28
	bl	furi_record_open
	mov	r1, r5
	mov	r7, r0
	bl	storage_file_exists
	mov	r9, r0
	cmp	r0, #0
	beq	.L103
	mov	r0, r8
	bl	loader_make_success_status
	ldr	r3, .L159+32
	ldr	r3, [r3]
	str	r3, [sp, #12]
	mov	r1, r3
	mov	fp, r0
	mov	r0, r7
	bl	flipper_application_alloc
	str	r0, [r6, #32]
	bl	furi_get_tick
	ldr	r2, .L159+36
	ldr	r1, .L159+40
	mov	r3, r5
	mov	r10, r0
	movs	r0, #4
	bl	furi_log_print_format
	ldr	r0, [r6, #32]
	mov	r1, r5
	bl	flipper_application_preload_manifest
	cmp	r0, #1
	mov	r7, r0
	strb	r4, [r6, #36]
	beq	.L104
	cmp	r0, #3
	beq	.L104
	ldr	r0, [r6, #32]
	bl	flipper_application_get_manifest
	ldrb	r3, [r0, #85]	@ zero_extendqisi2
	str	r3, [sp, #16]
	ldrsb	r3, [r0, #85]
	cmp	r3, #0
	bge	.L105
	movs	r3, #1
	strb	r3, [r6, #36]
	bl	asset_packs_free
.L105:
	ldr	r0, [r6, #32]
	mov	r1, r5
	bl	flipper_application_preload
	subs	r3, r0, #4
	uxtb	r3, r3
	cmp	r3, #1
	mov	r7, r0
	bls	.L106
	cbz	r0, .L126
.L104:
	mov	r0, r7
	bl	flipper_application_preload_status_to_string
	ldr	r2, .L159+44
	str	r0, [sp]
	mov	r3, r5
	mov	r1, r8
	movs	r0, #3
	bl	loader_make_status_error
	subs	r7, r7, #1
	uxtb	r7, r7
	cmp	r7, #5
	mov	fp, r0
	bhi	.L127
.L153:
	ldr	r3, .L159+48
	ldrb	r4, [r3, r7]	@ zero_extendqisi2
	b	.L107
.L126:
	mov	r9, r0
.L106:
	ldr	r2, .L159+52
	ldr	r1, .L159+40
	movs	r0, #4
	bl	furi_log_print_format
	ldr	r0, [r6, #32]
	bl	flipper_application_map_to_memory
	mov	r4, r0
	bl	furi_get_tick
	ldr	r2, .L159+56
	ldr	r1, .L159+40
	sub	r3, r0, r10
	movs	r0, #4
	bl	furi_log_print_format
	cbz	r4, .L108
	cmp	r9, #0
	bne	.L104
	mov	r0, r4
	bl	flipper_application_load_status_to_string
	ldr	r2, .L159+60
	str	r0, [sp]
	mov	r3, r5
	mov	r1, r8
	movs	r0, #3
	bl	loader_make_status_error
	cmp	r4, #2
	mov	fp, r0
	ite	ne
	movne	r4, #0
	moveq	r4, #3
.L107:
	cmp	fp, #0
	bne	.L116
	ldr	r0, .L159+28
	bl	furi_record_close
.L117:
	mov	r0, r5
	bl	furi_string_alloc_set_str
	mov	r5, r4
	str	r0, [r6, #16]
	movs	r4, #0
	b	.L94
.L108:
	cmp	r9, #0
	beq	.L109
	ldr	r0, [r6, #32]
	bl	flipper_application_get_manifest
	ldr	r1, .L159+64
	ldr	r2, .L159+68
	ldrh	r3, [r0, #10]	@ unaligned
	cmp	r7, #5
	it	eq
	moveq	r2, r1
	ldr	r1, [sp, #12]
	str	r2, [sp, #20]
	ldrh	r1, [r1]
	ite	eq
	moveq	r2, #62
	movne	r2, #60
	strd	r2, r1, [sp]
	add	r0, sp, #32
	ldr	r2, .L159+72
	movs	r1, #63
	bl	snprintf
	bl	dialog_message_alloc
	mov	r10, #4
	movs	r3, #2
	mov	r9, r0
	strd	r10, r3, [sp]
	ldr	r1, [sp, #20]
	movs	r3, #0
	movs	r2, #64
	bl	dialog_message_set_header
	ldr	r3, .L159+76
	ldr	r1, .L159+80
	movs	r2, #0
	mov	r0, r9
	bl	dialog_message_set_buttons
	movs	r3, #32
	add	r1, sp, r3
	movs	r2, #64
	mov	r0, r9
	strd	r10, r10, [sp]
	bl	dialog_message_set_text
	ldr	r0, .L159+84
	bl	furi_record_open
	mov	r1, r9
	bl	dialog_message_show
	str	r0, [sp, #12]
	mov	r0, r9
	bl	dialog_message_free
	ldr	r0, .L159+84
	bl	furi_record_close
	ldr	r3, [sp, #12]
	cmp	r3, #3
	beq	.L109
	mov	r0, r7
	bl	flipper_application_preload_status_to_string
	ldr	r2, .L159+44
	str	r0, [sp]
	mov	r3, r5
	mov	r1, r8
	mov	r0, r10
	bl	loader_make_status_error
	subs	r7, r7, #1
	uxtb	r7, r7
	cmp	r7, #5
	mov	fp, r0
	bhi	.L107
	b	.L153
.L109:
	movs	r0, #4
	ldr	r2, .L159+88
	ldr	r1, .L159+40
	bl	furi_log_print_format
	ldr	r0, [r6, #32]
	bl	flipper_application_is_plugin
	cbz	r0, .L114
	ldr	r2, .L159+92
	mov	r3, r5
	mov	r1, r8
	movs	r0, #3
	bl	loader_make_status_error
	mov	fp, r0
	b	.L107
.L114:
	ldr	r1, [sp, #8]
	ldr	r0, [r6, #32]
	bl	flipper_application_alloc_thread
	str	r0, [r6, #24]
	bl	furi_string_alloc
	mov	r1, r0
	mov	r7, r0
	mov	r0, r5
	bl	path_extract_filename_no_ext
	mov	r0, r7
	ldr	r8, [r6, #24]
	bl	furi_string_get_cstr
	mov	r1, r0
	mov	r0, r8
	bl	furi_thread_set_appid
	mov	r0, r7
	bl	furi_string_free
	bl	furi_hal_debug_is_gdb_session_active
	cbz	r0, .L115
	ldr	r2, .L159+96
	ldr	r1, .L159+40
	movs	r0, #3
	bl	furi_log_print_format
	.syntax unified
	bkpt 0
	.thumb
	.syntax unified
.L115:
	ldr	r1, [sp, #16]
	mov	r0, r6
	bl	loader_start_app_thread
	b	.L107
.L127:
	movs	r4, #0
	b	.L107
.L160:
	.align	2
.L159:
	.word	-559038737
	.word	.LC26
	.word	.LC27
	.word	.LC28
	.word	loader_applications_closed_callback
	.word	.LC29
	.word	.LC23
	.word	.LC12
	.word	firmware_api_interface
	.word	.LC30
	.word	.LC3
	.word	.LC31
	.word	CSWTCH.19
	.word	.LC32
	.word	.LC33
	.word	.LC34
	.word	.LC24
	.word	.LC25
	.word	.LC35
	.word	.LC36
	.word	.LC37
	.word	.LC11
	.word	.LC38
	.word	.LC39
	.word	.LC40
.L116:
	ldr	r0, [r6, #32]
	bl	flipper_application_free
	movs	r3, #0
	str	r3, [r6, #32]
	ldr	r0, [r6]
	movs	r3, #1
	add	r1, sp, #32
	strb	r3, [sp, #32]
	bl	furi_pubsub_publish
	ldrb	r3, [r6, #36]	@ zero_extendqisi2
	cbz	r3, .L118
	bl	asset_packs_init
.L118:
	ldr	r0, .L161
	bl	furi_record_close
	mov	r5, r4
	mov	r4, fp
.L94:
	uxtb	r0, r4
	orr	r0, r0, r5, lsl #8
	add	sp, sp, #100
	@ sp needed
	pop	{r4, r5, r6, r7, r8, r9, r10, fp, pc}
.L103:
	ldr	r0, .L161
	bl	furi_record_close
	mov	r0, r5
	bl	furi_string_alloc_set_str
	ldr	r1, .L161+4
	mov	r4, r0
	bl	furi_string_start_with_str
	cbnz	r0, .L120
.L154:
	mov	r0, r4
	bl	furi_string_free
.L121:
	ldr	r2, .L161+8
	mov	r3, r5
	mov	r1, r8
	movs	r0, #2
	b	.L156
.L120:
	ldr	r1, .L161+12
	mov	r0, r4
	bl	furi_string_end_with_str
	cmp	r0, #0
	beq	.L154
	mov	r1, r4
	mov	r0, r5
	bl	path_extract_filename_no_ext
	mov	r0, r4
	bl	furi_string_get_cstr
	bl	loader_find_application_by_name
	mov	r7, r0
	mov	r0, r4
	bl	furi_string_free
	cmp	r7, #0
	beq	.L121
	ldr	r2, [sp, #8]
	mov	r1, r7
	b	.L157
.L162:
	.align	2
.L161:
	.word	.LC12
	.word	.LC18
	.word	.LC42
	.word	.LC41
	.size	loader_do_start_by_name, .-loader_do_start_by_name
	.section	.rodata.loader_do_next_deferred_launch_if_available.str1.1,"aMS",%progbits,1
@ Furi log format
.LC43:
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
	beq	.L164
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
	ldr	r2, .L175
	ldr	r1, .L175+4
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
	cbz	r0, .L165
	ldrb	r3, [sp, #12]	@ zero_extendqisi2
	lsls	r3, r3, #30
	bpl	.L166
	ldr	r0, [sp]
	mov	r2, r5
	mov	r1, r6
	bl	loader_show_gui_error
.L166:
	mov	r0, r4
	bl	loader_do_next_deferred_launch_if_available
.L165:
	ldr	r1, [r4, #8]
	cbnz	r1, .L167
	ldr	r0, [r4, #96]
	bl	view_holder_set_view
.L167:
	mov	r0, r5
	bl	furi_string_free
	add	r0, sp, #4
	bl	loader_queue_item_clear
.L163:
	add	sp, sp, #20
	@ sp needed
	pop	{r4, r5, r6, r7, pc}
.L164:
	mov	r0, r4
	bl	loader_do_emit_queue_empty_event
	b	.L163
.L176:
	.align	2
.L175:
	.word	.LC43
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
	cbnz	r0, .L178
.L180:
	mov	ip, #2
	.syntax unified
	sukima1464:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L178:
	cmp	r1, #0
	beq	.L180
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
	cbnz	r0, .L182
.L184:
	mov	ip, #2
	.syntax unified
	sukima1498:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L182:
	cmp	r1, #0
	beq	.L184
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
	cbnz	r0, .L186
.L192:
	mov	ip, #2
	.syntax unified
	sukima1545:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L186:
	cmp	r1, #0
	beq	.L192
	movs	r2, #24
	movs	r1, #0
	mov	r0, sp
	bl	memset
	movs	r3, #8
	mov	r0, r6
	strb	r3, [sp, #4]
	bl	strdup
	str	r0, [sp, #8]
	cbz	r4, .L188
	mov	r0, r4
	bl	strdup
	mov	r4, r0
.L188:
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
	cbnz	r0, .L195
	mov	ip, #2
	.syntax unified
	sukima1623:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L195:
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
	cbnz	r0, .L198
	mov	ip, #2
	.syntax unified
	sukima1681:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L198:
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
	cbnz	r0, .L200
	mov	ip, #2
	.syntax unified
	sukima1709:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L200:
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
	cbnz	r0, .L202
	mov	ip, #2
	.syntax unified
	sukima1737:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L202:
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
	cbz	r4, .L207
	mov	r0, r4
	bl	strdup
	mov	r4, r0
.L207:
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
.LC44:
	.ascii	"gui\000"
.LC45:
	.ascii	"loader\000"
@ Furi log format
.LC46:
	.ascii	"Executing system start hooks\000"
@ Furi log format
.LC47:
	.ascii	"Starting autorun app: %s\000"
@ Furi log format
.LC48:
	.ascii	"App returned: %li\000"
@ Furi log format
.LC49:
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
	ldr	r0, .L293
	ldr	r6, .L293+4
	bl	furi_record_open
	str	r0, [r4, #92]
	bl	view_holder_alloc
	str	r0, [r4, #96]
	bl	loading_alloc
	str	r0, [r4, #100]
	ldrd	r1, r0, [r4, #92]
	bl	view_holder_attach_to_gui
	ldr	r0, .L293+8
	mov	r1, r4
	bl	furi_record_create
	ldr	r2, .L293+12
	ldr	r1, .L293+16
	movs	r0, #4
	bl	furi_log_print_format
	ldr	r3, .L293+20
	ldr	r7, [r3]
	movs	r5, #0
.L213:
	cmp	r7, r5
	bhi	.L214
	bl	furi_hal_rtc_get_boot_mode
	mov	r5, r0
	cbnz	r0, .L215
	ldr	r6, .L293+24
	ldr	r3, [r6]
	cbz	r3, .L215
	ldrb	r2, [r3]	@ zero_extendqisi2
	cbz	r2, .L215
	ldr	r2, .L293+28
	ldr	r1, .L293+16
	movs	r0, #4
	bl	furi_log_print_format
	ldr	r1, [r6]
	mov	r3, r5
	mov	r2, r5
	mov	r0, r4
	bl	loader_do_start_by_name
.L215:
	ldr	r5, .L293+32
	ldr	r7, .L293+36
	ldr	r6, .L293+16
.L216:
	ldr	r0, [r4, #4]
	mov	r2, #-1
	add	r1, sp, #8
	bl	furi_message_queue_get
	cmp	r0, #0
	bne	.L216
	ldrb	r3, [sp, #12]	@ zero_extendqisi2
	cmp	r3, #14
	bhi	.L216
	tbh	[pc, r3, lsl #1]
.L219:
	.2byte	(.L233-.L219)/2
	.2byte	(.L232-.L219)/2
	.2byte	(.L231-.L219)/2
	.2byte	(.L230-.L219)/2
	.2byte	(.L229-.L219)/2
	.2byte	(.L228-.L219)/2
	.2byte	(.L227-.L219)/2
	.2byte	(.L226-.L219)/2
	.2byte	(.L225-.L219)/2
	.2byte	(.L224-.L219)/2
	.2byte	(.L223-.L219)/2
	.2byte	(.L222-.L219)/2
	.2byte	(.L221-.L219)/2
	.2byte	(.L220-.L219)/2
	.2byte	(.L218-.L219)/2
	.p2align 1
.L214:
	ldr	r3, [r6], #4
	blx	r3
	adds	r5, r5, #1
	b	.L213
.L233:
	ldrd	r2, r3, [sp, #20]
	ldr	r1, [sp, #16]
	mov	r0, r4
	bl	loader_do_start_by_name
	ldr	r3, [sp, #28]
	strh	r0, [sp, #4]	@ movhi
	ldrh	r2, [sp, #4]	@ unaligned
	strh	r2, [r3]	@ unaligned
	ldrb	r3, [sp, #4]	@ zero_extendqisi2
	cbz	r3, .L290
	mov	r0, r4
	bl	loader_do_emit_queue_empty_event
.L290:
	ldr	r0, [sp, #8]
	movs	r1, #1
	bl	furi_event_flag_set
	b	.L216
.L225:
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
	cbz	r3, .L235
	mov	r0, r4
	bl	loader_do_emit_queue_empty_event
.L235:
	ldr	r0, [sp, #16]
	cbz	r0, .L236
	bl	free
.L236:
	ldr	r0, [sp, #20]
	cbz	r0, .L237
	bl	free
.L237:
	mov	r0, r8
	bl	furi_string_free
	b	.L216
.L231:
	ldr	r2, [r4, #8]
	cmp	r2, #0
	bne	.L216
.L291:
	ldr	r0, .L293+40
	mov	r1, r4
	bl	loader_menu_alloc
	str	r0, [r4, #8]
	b	.L216
.L218:
	ldr	r3, [r4, #8]
	cmp	r3, #0
	bne	.L216
	movs	r2, #1
	b	.L291
.L230:
	ldr	r0, [r4, #8]
	cmp	r0, #0
	beq	.L216
	bl	loader_menu_free
	movs	r3, #0
	str	r3, [r4, #8]
	b	.L216
.L226:
	ldr	r3, [r4, #24]
	ldr	r2, [sp, #28]
	subs	r3, r3, #0
	it	ne
	movne	r3, #1
.L243:
	strb	r3, [r2]
	b	.L290
.L232:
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
	cbz	r0, .L238
	bl	free
	movs	r3, #0
	str	r3, [r4, #20]
.L238:
	ldrb	r3, [r4, #28]	@ zero_extendqisi2
	cbz	r3, .L239
	bl	furi_hal_power_insomnia_exit
.L239:
	ldr	r0, [r4, #32]
	cbz	r0, .L240
	bl	flipper_application_free
	movs	r3, #0
	str	r3, [r4, #32]
.L241:
	movs	r3, #0
	ldr	r0, [r4, #16]
	str	r3, [r4, #24]
	bl	furi_string_free
	bl	memmgr_get_free_heap
	ldr	r2, .L293+44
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
	cbz	r3, .L242
	bl	asset_packs_init
.L242:
	mov	r0, r4
	bl	loader_do_next_deferred_launch_if_available
	b	.L216
.L240:
	ldr	r0, [r4, #24]
	bl	furi_thread_free
	b	.L241
.L228:
	ldr	r3, [r4, #24]
	ldr	r2, [sp, #28]
	cbnz	r3, .L249
	str	r5, [r4, #24]
	movs	r3, #1
	b	.L243
.L249:
	movs	r3, #0
	b	.L243
.L227:
	ldr	r3, [r4, #24]
	cmp	r3, r5
	beq	.L244
.L292:
	mov	ip, #2
	.syntax unified
	sukima2213:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L244:
	movs	r3, #0
	str	r3, [r4, #24]
	b	.L216
.L229:
	ldr	r0, [r4, #12]
	cmp	r0, #0
	beq	.L216
	bl	loader_applications_free
	movs	r3, #0
	str	r3, [r4, #12]
	b	.L216
.L224:
	ldr	r0, [r4, #24]
	ldr	r8, [sp, #28]
	cbz	r0, .L246
	cmp	r0, r5
	beq	.L253
	ldrd	r1, r2, [sp, #16]
	bl	furi_thread_signal
.L246:
	strb	r0, [r8]
	b	.L290
.L223:
	ldr	r0, [r4, #24]
	ldr	r8, [sp, #28]
	cmp	r0, #0
	beq	.L246
	cmp	r0, r5
	beq	.L253
	ldr	r9, [sp, #16]
	bl	furi_thread_get_id
	bl	furi_thread_get_name
	mov	r1, r0
	mov	r0, r9
	bl	furi_string_set_str
	movs	r0, #1
	b	.L246
.L253:
	movs	r0, #0
	b	.L246
.L222:
	ldr	r3, [r4, #24]
	ldr	r8, [sp, #28]
	cbz	r3, .L247
	cmp	r3, r5
	beq	.L255
	ldr	r1, [r4, #16]
	ldr	r0, [sp, #16]
	bl	furi_string_set
	movs	r3, #1
.L247:
	strb	r3, [r8]
	b	.L290
.L255:
	movs	r3, #0
	b	.L247
.L221:
	add	r1, sp, #16
	add	r0, r4, #40
	bl	loader_queue_push
	cmp	r0, #0
	bne	.L290
	b	.L292
.L220:
	add	r0, r4, #40
	bl	loader_queue_clear
	b	.L290
.L294:
	.align	2
.L293:
	.word	.LC44
	.word	FLIPPER_ON_SYSTEM_START
	.word	.LC45
	.word	.LC46
	.word	.LC3
	.word	FLIPPER_ON_SYSTEM_START_COUNT
	.word	FLIPPER_AUTORUN_APP_NAME
	.word	.LC47
	.word	-559038737
	.word	.LC48
	.word	loader_menu_closed_callback
	.word	.LC49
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
.LC50:
	.ascii	"Outdated\012Firmware\000"
.LC51:
	.ascii	"Update firmware\000"
.LC52:
	.ascii	"err_07\000"
	.section	.rodata.err_outdated_firmware,"a"
	.align	2
	.type	err_outdated_firmware, %object
	.size	err_outdated_firmware, 16
err_outdated_firmware:
	.word	.LC50
	.word	.LC51
	.word	.LC52
	.word	I_err_07
	.section	.rodata.str1.1
.LC53:
	.ascii	"Outdated App\000"
.LC54:
	.ascii	"Update the app\000"
.LC55:
	.ascii	"err_06\000"
	.section	.rodata.err_outdated_app,"a"
	.align	2
	.type	err_outdated_app, %object
	.size	err_outdated_app, 16
err_outdated_app:
	.word	.LC53
	.word	.LC54
	.word	.LC55
	.word	I_err_06
	.section	.rodata.str1.1
.LC56:
	.ascii	"HW Target\012Mismatch\000"
.LC57:
	.ascii	"App not supported\000"
.LC58:
	.ascii	"err_05\000"
	.section	.rodata.err_hw_target_mismatch,"a"
	.align	2
	.type	err_hw_target_mismatch, %object
	.size	err_hw_target_mismatch, 16
err_hw_target_mismatch:
	.word	.LC56
	.word	.LC57
	.word	.LC58
	.word	I_err_05
	.section	.rodata.str1.1
.LC59:
	.ascii	"Missing Imports\000"
.LC60:
	.ascii	"Update app or firmware\000"
.LC61:
	.ascii	"err_04\000"
	.section	.rodata.err_missing_imports,"a"
	.align	2
	.type	err_missing_imports, %object
	.size	err_missing_imports, 16
err_missing_imports:
	.word	.LC59
	.word	.LC60
	.word	.LC61
	.word	I_err_04
	.section	.rodata.str1.1
.LC62:
	.ascii	"Invalid Manifest\000"
.LC63:
	.ascii	"Update firmware or app\000"
.LC64:
	.ascii	"err_03\000"
	.section	.rodata.err_invalid_manifest,"a"
	.align	2
	.type	err_invalid_manifest, %object
	.size	err_invalid_manifest, 16
err_invalid_manifest:
	.word	.LC62
	.word	.LC63
	.word	.LC64
	.word	I_err_03
	.section	.rodata.str1.1
.LC65:
	.ascii	"Invalid File\000"
.LC66:
	.ascii	"err_02\000"
	.section	.rodata.err_invalid_flie,"a"
	.align	2
	.type	err_invalid_flie, %object
	.size	err_invalid_flie, 16
err_invalid_flie:
	.word	.LC65
	.word	.LC54
	.word	.LC66
	.word	I_err_02
	.section	.rodata.str1.1
.LC67:
	.ascii	"App Not Found\000"
.LC68:
	.ascii	"err_01\000"
	.section	.rodata.err_app_not_found,"a"
	.align	2
	.type	err_app_not_found, %object
	.size	err_app_not_found, 16
err_app_not_found:
	.word	.LC67
	.word	.LC63
	.word	.LC68
	.word	I_err_01
