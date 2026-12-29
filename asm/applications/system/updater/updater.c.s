@ Main firmware build of applications/system/updater/updater.c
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
	.file	"updater.c"
	.text
	.section	.text.status_update_cb,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	status_update_cb, %function
status_update_cb:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	push	{r4}
	mov	r4, r0
	mov	r0, r3
	mov	r3, r2
	mov	r2, r1
	mov	r1, r4
	ldr	r4, [sp], #4
	b	updater_main_model_set_state
	.size	status_update_cb, .-status_update_cb
	.section	.text.updater_tick_event_callback,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	updater_tick_event_callback, %function
updater_tick_event_callback:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	ldr	r0, [r0, #8]
	b	scene_manager_handle_tick_event
	.size	updater_tick_event_callback, .-updater_tick_event_callback
	.section	.text.updater_back_event_callback,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	updater_back_event_callback, %function
updater_back_event_callback:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	ldr	r0, [r0, #8]
	b	scene_manager_handle_back_event
	.size	updater_back_event_callback, .-updater_back_event_callback
	.section	.text.updater_custom_event_callback,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	updater_custom_event_callback, %function
updater_custom_event_callback:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	ldr	r0, [r0, #8]
	b	scene_manager_handle_custom_event
	.size	updater_custom_event_callback, .-updater_custom_event_callback
	.section	.rodata.updater_alloc.str1.1,"aMS",%progbits,1
.LC0:
	.ascii	"/ext/\000"
.LC1:
	.ascii	"/any/\000"
.LC2:
	.ascii	"storage\000"
.LC3:
	.ascii	"notification\000"
.LC4:
	.ascii	"gui\000"
	.section	.text.updater_alloc,"ax",%progbits
	.align	1
	.global	updater_alloc
	.syntax unified
	.thumb
	.thumb_func
	.type	updater_alloc, %function
updater_alloc:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, lr}
	mov	r5, r0
	movs	r0, #48
	bl	malloc
	mov	r4, r0
	cmp	r5, #0
	beq	.L6
	ldrb	r3, [r5]	@ zero_extendqisi2
	cmp	r3, #0
	beq	.L6
	mov	r0, r5
	bl	furi_string_alloc_set_str
	ldr	r2, .L21
	ldr	r1, .L21+4
	str	r0, [r4, #40]
	movs	r3, #0
	bl	furi_string_replace_str
.L7:
	ldr	r0, .L21+8
	bl	furi_record_open
	str	r0, [r4, #16]
	ldr	r0, .L21+12
	bl	furi_record_open
	str	r0, [r4, #4]
	ldr	r0, .L21+16
	bl	furi_record_open
	str	r0, [r4]
	bl	view_dispatcher_alloc
	mov	r1, r4
	str	r0, [r4, #12]
	ldr	r0, .L21+20
	bl	scene_manager_alloc
	mov	r1, r4
	str	r0, [r4, #8]
	ldr	r0, [r4, #12]
	bl	view_dispatcher_set_event_callback_context
	ldr	r1, .L21+24
	ldr	r0, [r4, #12]
	bl	view_dispatcher_set_custom_event_callback
	ldr	r1, .L21+28
	ldr	r0, [r4, #12]
	bl	view_dispatcher_set_navigation_event_callback
	ldr	r1, .L21+32
	ldr	r0, [r4, #12]
	mov	r2, #500
	bl	view_dispatcher_set_tick_event_callback
	ldr	r1, [r4]
	ldr	r0, [r4, #12]
	movs	r2, #2
	bl	view_dispatcher_attach_to_gui
	bl	updater_main_alloc
	str	r0, [r4, #20]
	ldr	r6, [r4, #12]
	bl	updater_main_get_view
	movs	r1, #0
	mov	r2, r0
	mov	r0, r6
	bl	view_dispatcher_add_view
	bl	widget_alloc
	str	r0, [r4, #36]
	ldr	r6, [r4, #12]
	bl	widget_get_view
	movs	r1, #1
	mov	r2, r0
	mov	r0, r6
	bl	view_dispatcher_add_view
	bl	furi_hal_rtc_get_boot_mode
	cbnz	r5, .L8
	cmp	r0, #2
	beq	.L9
	cmp	r0, #4
	bne	.L8
.L9:
	bl	update_task_alloc
	ldr	r1, .L21+36
	ldr	r2, [r4, #20]
	str	r0, [r4, #32]
	bl	update_task_set_progress_cb
	movs	r1, #0
.L20:
	ldr	r0, [r4, #8]
	bl	scene_manager_next_scene
	mov	r0, r4
	pop	{r4, r5, r6, pc}
.L6:
	bl	furi_string_alloc
	str	r0, [r4, #40]
	b	.L7
.L8:
	movs	r1, #1
	b	.L20
.L22:
	.align	2
.L21:
	.word	.LC0
	.word	.LC1
	.word	.LC2
	.word	.LC3
	.word	.LC4
	.word	updater_scene_handlers
	.word	updater_custom_event_callback
	.word	updater_back_event_callback
	.word	updater_tick_event_callback
	.word	status_update_cb
	.size	updater_alloc, .-updater_alloc
	.section	.text.updater_free,"ax",%progbits
	.align	1
	.global	updater_free
	.syntax unified
	.thumb
	.thumb_func
	.type	updater_free, %function
updater_free:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	mov	r4, r0
	ldr	r0, [r0, #40]
	bl	furi_string_free
	ldr	r0, [r4, #32]
	cbz	r0, .L24
	movs	r2, #0
	mov	r1, r2
	bl	update_task_set_progress_cb
	ldr	r0, [r4, #32]
	bl	update_task_free
.L24:
	ldr	r0, [r4, #12]
	movs	r1, #0
	bl	view_dispatcher_remove_view
	ldr	r0, [r4, #20]
	bl	updater_main_free
	movs	r1, #1
	ldr	r0, [r4, #12]
	bl	view_dispatcher_remove_view
	ldr	r0, [r4, #36]
	bl	widget_free
	ldr	r0, [r4, #12]
	bl	view_dispatcher_free
	ldr	r0, [r4, #8]
	bl	scene_manager_free
	ldr	r0, .L28
	bl	furi_record_close
	ldr	r0, .L28+4
	bl	furi_record_close
	ldr	r0, .L28+8
	bl	furi_record_close
	mov	r0, r4
	pop	{r4, lr}
	b	free
.L29:
	.align	2
.L28:
	.word	.LC4
	.word	.LC2
	.word	.LC3
	.size	updater_free, .-updater_free
	.section	.text.updater_srv,"ax",%progbits
	.align	1
	.global	updater_srv
	.syntax unified
	.thumb
	.thumb_func
	.type	updater_srv, %function
updater_srv:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	bl	updater_alloc
	mov	r4, r0
	ldr	r0, [r0, #12]
	bl	view_dispatcher_run
	mov	r0, r4
	bl	updater_free
	movs	r0, #0
	pop	{r4, pc}
	.size	updater_srv, .-updater_srv
