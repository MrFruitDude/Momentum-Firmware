@ Main firmware build of applications/services/dialogs/dialogs_module_file_browser.c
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
	.file	"dialogs_module_file_browser.c"
	.text
	.section	.text.dialogs_app_file_browser_callback,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	dialogs_app_file_browser_callback, %function
dialogs_app_file_browser_callback:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	movs	r1, #1
	strb	r1, [r0, #4]
	ldr	r0, [r0]
	b	furi_event_flag_set
	.size	dialogs_app_file_browser_callback, .-dialogs_app_file_browser_callback
	.section	.text.dialogs_app_file_browser_back_callback,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	dialogs_app_file_browser_back_callback, %function
dialogs_app_file_browser_back_callback:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	movs	r3, #0
	strb	r3, [r0, #4]
	movs	r1, #1
	ldr	r0, [r0]
	b	furi_event_flag_set
	.size	dialogs_app_file_browser_back_callback, .-dialogs_app_file_browser_back_callback
	.section	.rodata.dialogs_app_process_module_file_browser.str1.1,"aMS",%progbits,1
.LC0:
	.ascii	"gui\000"
	.section	.text.dialogs_app_process_module_file_browser,"ax",%progbits
	.align	1
	.global	dialogs_app_process_module_file_browser
	.syntax unified
	.thumb
	.thumb_func
	.type	dialogs_app_process_module_file_browser, %function
dialogs_app_process_module_file_browser:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r2, r3, r4, r5, r6, r7, r8, lr}
	ldr	r8, .L4+8
	mov	r4, r0
	mov	r0, r8
	bl	furi_record_open
	mov	r6, r0
	movs	r0, #8
	bl	malloc
	mov	r5, r0
	bl	furi_event_flag_alloc
	str	r0, [r5]
	bl	view_holder_alloc
	mov	r1, r6
	mov	r7, r0
	bl	view_holder_attach_to_gui
	mov	r2, r5
	ldr	r1, .L4
	mov	r0, r7
	bl	view_holder_set_back_callback
	ldr	r0, [r4, #12]
	bl	file_browser_alloc
	mov	r2, r5
	ldr	r1, .L4+4
	mov	r6, r0
	bl	file_browser_set_callback
	ldrb	r3, [r4, #5]	@ zero_extendqisi2
	str	r3, [sp, #8]
	ldr	r3, [r4, #8]
	str	r3, [sp, #4]
	ldrb	r3, [r4, #6]	@ zero_extendqisi2
	str	r3, [sp]
	ldrb	r3, [r4, #4]	@ zero_extendqisi2
	ldr	r2, [r4, #28]
	ldr	r1, [r4]
	mov	r0, r6
	bl	file_browser_configure
	ldrd	r1, r2, [r4, #20]
	mov	r0, r6
	bl	file_browser_set_item_callback
	ldrb	r1, [r4, #32]	@ zero_extendqisi2
	mov	r0, r6
	bl	file_browser_set_select_right
	ldr	r1, [r4, #16]
	mov	r0, r6
	bl	file_browser_start
	mov	r0, r6
	bl	file_browser_get_view
	mov	r1, r0
	mov	r0, r7
	bl	view_holder_set_view
	mov	r3, #-1
	movs	r2, #0
	ldr	r0, [r5]
	movs	r1, #1
	bl	furi_event_flag_wait
	movs	r1, #0
	mov	r0, r7
	ldrb	r4, [r5, #4]	@ zero_extendqisi2
	bl	view_holder_set_view
	mov	r0, r6
	bl	file_browser_stop
	mov	r0, r6
	bl	file_browser_free
	mov	r0, r7
	bl	view_holder_free
	ldr	r0, [r5]
	bl	furi_event_flag_free
	mov	r0, r5
	bl	free
	mov	r0, r8
	bl	furi_record_close
	mov	r0, r4
	add	sp, sp, #16
	@ sp needed
	pop	{r4, r5, r6, r7, r8, pc}
.L5:
	.align	2
.L4:
	.word	dialogs_app_file_browser_back_callback
	.word	dialogs_app_file_browser_callback
	.word	.LC0
	.size	dialogs_app_process_module_file_browser, .-dialogs_app_process_module_file_browser
