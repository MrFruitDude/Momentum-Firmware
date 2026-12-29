@ Main firmware build of applications/main/evil_portal/evil_portal_app.c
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
	.file	"evil_portal_app.c"
	.text
	.section	.text.evil_portal_app_tick_event_callback,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	evil_portal_app_tick_event_callback, %function
evil_portal_app_tick_event_callback:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	ldr	r0, [r0, #8]
	b	scene_manager_handle_tick_event
	.size	evil_portal_app_tick_event_callback, .-evil_portal_app_tick_event_callback
	.section	.text.evil_portal_app_back_event_callback,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	evil_portal_app_back_event_callback, %function
evil_portal_app_back_event_callback:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	ldr	r0, [r0, #8]
	b	scene_manager_handle_back_event
	.size	evil_portal_app_back_event_callback, .-evil_portal_app_back_event_callback
	.section	.text.evil_portal_app_custom_event_callback,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	evil_portal_app_custom_event_callback, %function
evil_portal_app_custom_event_callback:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	ldr	r0, [r0, #8]
	b	scene_manager_handle_custom_event
	.size	evil_portal_app_custom_event_callback, .-evil_portal_app_custom_event_callback
	.section	.rodata.evil_portal_app_alloc.str1.1,"aMS",%progbits,1
.LC0:
	.ascii	"dialogs\000"
.LC1:
	.ascii	"gui\000"
	.section	.text.evil_portal_app_alloc,"ax",%progbits
	.align	1
	.global	evil_portal_app_alloc
	.syntax unified
	.thumb
	.thumb_func
	.type	evil_portal_app_alloc, %function
evil_portal_app_alloc:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, lr}
	movw	r0, #1428
	bl	malloc
	movs	r5, #0
	strb	r5, [r0, #88]
	mov	r4, r0
	bl	furi_string_alloc
	str	r0, [r4, #12]
	movs	r0, #1
	bl	furi_mutex_alloc
	strh	r5, [r4, #354]	@ movhi
	str	r0, [r4, #16]
	bl	furi_string_alloc
	str	r0, [r4, #356]
	ldr	r0, .L5
	bl	furi_record_open
	str	r0, [r4, #44]
	bl	furi_string_alloc
	str	r0, [r4, #48]
	ldr	r0, .L5+4
	bl	furi_record_open
	str	r0, [r4]
	bl	view_dispatcher_alloc
	mov	r1, r4
	str	r0, [r4, #4]
	ldr	r0, .L5+8
	bl	scene_manager_alloc
	mov	r1, r4
	str	r0, [r4, #8]
	ldr	r0, [r4, #4]
	bl	view_dispatcher_set_event_callback_context
	ldr	r0, [r4, #4]
	ldr	r1, .L5+12
	bl	view_dispatcher_set_custom_event_callback
	ldr	r0, [r4, #4]
	ldr	r1, .L5+16
	bl	view_dispatcher_set_navigation_event_callback
	ldr	r0, [r4, #4]
	ldr	r1, .L5+20
	movs	r2, #100
	bl	view_dispatcher_set_tick_event_callback
	ldrd	r1, r0, [r4]
	movs	r2, #2
	bl	view_dispatcher_attach_to_gui
	bl	variable_item_list_alloc
	str	r0, [r4, #32]
	ldr	r6, [r4, #4]
	bl	variable_item_list_get_view
	mov	r1, r5
	mov	r2, r0
	mov	r0, r6
	bl	view_dispatcher_add_view
	bl	text_input_alloc
	str	r0, [r4, #40]
	ldr	r6, [r4, #4]
	bl	text_input_get_view
	movs	r1, #3
	mov	r2, r0
	mov	r0, r6
	bl	view_dispatcher_add_view
	strd	r5, r5, [r4, #56]
	strd	r5, r5, [r4, #64]
	strd	r5, r5, [r4, #72]
	bl	text_box_alloc
	str	r0, [r4, #28]
	ldr	r6, [r4, #4]
	bl	text_box_get_view
	movs	r1, #1
	mov	r2, r0
	mov	r0, r6
	bl	view_dispatcher_add_view
	bl	furi_string_alloc
	mov	r1, #4096
	str	r0, [r4, #20]
	bl	furi_string_reserve
	ldr	r0, [r4, #8]
	mov	r1, r5
	bl	scene_manager_next_scene
	mov	r0, r4
	pop	{r4, r5, r6, pc}
.L6:
	.align	2
.L5:
	.word	.LC0
	.word	.LC1
	.word	evil_portal_scene_handlers
	.word	evil_portal_app_custom_event_callback
	.word	evil_portal_app_back_event_callback
	.word	evil_portal_app_tick_event_callback
	.size	evil_portal_app_alloc, .-evil_portal_app_alloc
	.section	.rodata.evil_portal_app_free.str1.1,"aMS",%progbits,1
.LC2:
	.ascii	"reset\012stopscan\012\000"
	.section	.text.evil_portal_app_free,"ax",%progbits
	.align	1
	.global	evil_portal_app_free
	.syntax unified
	.thumb
	.thumb_func
	.type	evil_portal_app_free, %function
evil_portal_app_free:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	mov	r4, r0
	movs	r2, #15
	ldr	r1, .L12
	ldr	r0, [r0, #36]
	bl	evil_portal_uart_tx
	movs	r1, #0
	ldr	r0, [r4, #4]
	bl	view_dispatcher_remove_view
	ldr	r0, [r4, #32]
	bl	variable_item_list_free
	movs	r1, #3
	ldr	r0, [r4, #4]
	bl	view_dispatcher_remove_view
	ldr	r0, [r4, #40]
	bl	text_input_free
	movs	r1, #1
	ldr	r0, [r4, #4]
	bl	view_dispatcher_remove_view
	ldr	r0, [r4, #28]
	bl	text_box_free
	ldr	r0, [r4, #20]
	bl	furi_string_free
	ldr	r0, [r4, #4]
	bl	view_dispatcher_free
	ldr	r0, [r4, #8]
	bl	scene_manager_free
	ldr	r0, [r4, #36]
	bl	evil_portal_uart_free
	ldr	r0, [r4, #16]
	mov	r1, #-1
	bl	furi_mutex_acquire
	ldr	r0, [r4, #12]
	bl	furi_string_size
	cbz	r0, .L8
	ldr	r0, [r4, #12]
	bl	write_logs
	ldr	r0, [r4, #12]
	bl	furi_string_free
.L8:
	ldr	r0, [r4, #16]
	bl	furi_mutex_release
	ldr	r0, [r4, #16]
	bl	furi_mutex_free
	ldr	r0, [r4, #356]
	bl	furi_string_free
	ldr	r0, .L12+4
	bl	furi_record_close
	ldr	r0, .L12+8
	bl	furi_record_close
	ldr	r0, [r4, #48]
	bl	furi_string_free
	mov	r0, r4
	pop	{r4, lr}
	b	free
.L13:
	.align	2
.L12:
	.word	.LC2
	.word	.LC1
	.word	.LC0
	.size	evil_portal_app_free, .-evil_portal_app_free
	.section	.rodata.evil_portal_app.str1.1,"aMS",%progbits,1
.LC3:
	.ascii	"expansion\000"
	.section	.text.evil_portal_app,"ax",%progbits
	.align	1
	.global	evil_portal_app
	.syntax unified
	.thumb
	.thumb_func
	.type	evil_portal_app, %function
evil_portal_app:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, r6, r7, lr}
	ldr	r0, .L26
	bl	furi_record_open
	mov	r7, r0
	bl	expansion_disable
	bl	evil_portal_app_alloc
	mov	r4, r0
	bl	furi_hal_power_is_otg_enabled
	mov	r6, r0
	cbz	r0, .L15
	bl	furi_hal_power_disable_otg
.L15:
	movs	r5, #6
.L16:
	bl	furi_hal_power_is_otg_enabled
	cbnz	r0, .L17
	subs	r5, r5, #1
	ands	r5, r5, #255
	bne	.L18
.L17:
	movs	r0, #200
	bl	furi_delay_ms
	mov	r0, r4
	bl	evil_portal_uart_init
	str	r0, [r4, #36]
	ldr	r0, [r4, #4]
	bl	view_dispatcher_run
	mov	r0, r4
	bl	evil_portal_app_free
	bl	furi_hal_power_is_otg_enabled
	cbz	r0, .L19
	cbnz	r6, .L19
	bl	furi_hal_power_disable_otg
.L19:
	mov	r0, r7
	bl	expansion_enable
	ldr	r0, .L26
	bl	furi_record_close
	movs	r0, #0
	pop	{r3, r4, r5, r6, r7, pc}
.L18:
	bl	furi_hal_power_enable_otg
	movs	r0, #10
	bl	furi_delay_ms
	b	.L16
.L27:
	.align	2
.L26:
	.word	.LC3
	.size	evil_portal_app, .-evil_portal_app
