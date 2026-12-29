@ Main firmware build of applications/services/dialogs/dialogs_module_message.c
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
	.file	"dialogs_module_message.c"
	.text
	.section	.text.dialogs_app_message_callback,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	dialogs_app_message_callback, %function
dialogs_app_message_callback:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	cmp	r0, #1
	mov	r3, r1
	beq	.L2
	cmp	r0, #2
	beq	.L3
	cbnz	r0, .L4
	movs	r2, #1
.L5:
	strb	r2, [r3, #4]
.L4:
	ldr	r0, [r3]
	movs	r1, #1
	b	furi_event_flag_set
.L3:
	movs	r2, #3
	b	.L5
.L2:
	movs	r2, #2
	b	.L5
	.size	dialogs_app_message_callback, .-dialogs_app_message_callback
	.section	.text.dialogs_app_message_back_callback,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	dialogs_app_message_back_callback, %function
dialogs_app_message_back_callback:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	movs	r3, #0
	strb	r3, [r0, #4]
	movs	r1, #1
	ldr	r0, [r0]
	b	furi_event_flag_set
	.size	dialogs_app_message_back_callback, .-dialogs_app_message_back_callback
	.section	.rodata.dialogs_app_process_module_message.str1.1,"aMS",%progbits,1
.LC0:
	.ascii	"gui\000"
	.section	.text.dialogs_app_process_module_message,"ax",%progbits
	.align	1
	.global	dialogs_app_process_module_message
	.syntax unified
	.thumb
	.thumb_func
	.type	dialogs_app_process_module_message, %function
dialogs_app_process_module_message:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r4, r5, r6, r7, r8, lr}
	ldr	r8, .L8+8
	mov	r4, r0
	mov	r0, r8
	bl	furi_record_open
	mov	r5, r0
	movs	r0, #8
	ldr	r4, [r4]
	bl	malloc
	mov	r6, r0
	bl	furi_event_flag_alloc
	str	r0, [r6]
	bl	view_holder_alloc
	mov	r1, r5
	mov	r7, r0
	bl	view_holder_attach_to_gui
	mov	r2, r6
	ldr	r1, .L8
	mov	r0, r7
	bl	view_holder_set_back_callback
	bl	dialog_ex_alloc
	ldr	r1, .L8+4
	mov	r5, r0
	bl	dialog_ex_set_result_callback
	mov	r1, r6
	mov	r0, r5
	bl	dialog_ex_set_context
	ldrb	r1, [r4, #7]	@ zero_extendqisi2
	ldrb	r3, [r4, #5]	@ zero_extendqisi2
	ldrb	r2, [r4, #4]	@ zero_extendqisi2
	str	r1, [sp, #4]
	ldrb	r1, [r4, #6]	@ zero_extendqisi2
	str	r1, [sp]
	ldr	r1, [r4]
	mov	r0, r5
	bl	dialog_ex_set_header
	ldrb	r1, [r4, #15]	@ zero_extendqisi2
	ldrb	r3, [r4, #13]	@ zero_extendqisi2
	ldrb	r2, [r4, #12]	@ zero_extendqisi2
	str	r1, [sp, #4]
	ldrb	r1, [r4, #14]	@ zero_extendqisi2
	str	r1, [sp]
	ldr	r1, [r4, #8]
	mov	r0, r5
	bl	dialog_ex_set_text
	ldr	r3, [r4, #16]
	ldrb	r2, [r4, #21]	@ zero_extendqisi2
	ldrb	r1, [r4, #20]	@ zero_extendqisi2
	mov	r0, r5
	bl	dialog_ex_set_icon
	ldr	r1, [r4, #24]
	mov	r0, r5
	bl	dialog_ex_set_left_button_text
	ldr	r1, [r4, #28]
	mov	r0, r5
	bl	dialog_ex_set_center_button_text
	ldr	r1, [r4, #32]
	mov	r0, r5
	bl	dialog_ex_set_right_button_text
	mov	r0, r5
	bl	dialog_ex_get_view
	mov	r1, r0
	mov	r0, r7
	bl	view_holder_set_view
	mov	r3, #-1
	movs	r2, #0
	ldr	r0, [r6]
	movs	r1, #1
	bl	furi_event_flag_wait
	movs	r1, #0
	mov	r0, r7
	ldrb	r4, [r6, #4]	@ zero_extendqisi2
	bl	view_holder_set_view
	mov	r0, r7
	bl	view_holder_free
	mov	r0, r5
	bl	dialog_ex_free
	ldr	r0, [r6]
	bl	furi_event_flag_free
	mov	r0, r6
	bl	free
	mov	r0, r8
	bl	furi_record_close
	mov	r0, r4
	add	sp, sp, #8
	@ sp needed
	pop	{r4, r5, r6, r7, r8, pc}
.L9:
	.align	2
.L8:
	.word	dialogs_app_message_back_callback
	.word	dialogs_app_message_callback
	.word	.LC0
	.size	dialogs_app_process_module_message, .-dialogs_app_process_module_message
	.section	.text.dialog_message_alloc,"ax",%progbits
	.align	1
	.global	dialog_message_alloc
	.syntax unified
	.thumb
	.thumb_func
	.type	dialog_message_alloc, %function
dialog_message_alloc:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	movs	r0, #36
	b	malloc
	.size	dialog_message_alloc, .-dialog_message_alloc
	.section	.text.dialog_message_free,"ax",%progbits
	.align	1
	.global	dialog_message_free
	.syntax unified
	.thumb
	.thumb_func
	.type	dialog_message_free, %function
dialog_message_free:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, lr}
	cbnz	r0, .L12
	mov	ip, #2
	.syntax unified
	sukima175:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L12:
	pop	{r3, lr}
	b	free
	.size	dialog_message_free, .-dialog_message_free
	.section	.text.dialog_message_set_text,"ax",%progbits
	.align	1
	.global	dialog_message_set_text
	.syntax unified
	.thumb
	.thumb_func
	.type	dialog_message_set_text, %function
dialog_message_set_text:
	@ args = 8, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, lr}
	cbnz	r0, .L14
	mov	ip, #2
	.syntax unified
	sukima194:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L14:
	strb	r3, [r0, #13]
	ldrb	r3, [sp, #8]	@ zero_extendqisi2
	strb	r3, [r0, #14]
	ldrb	r3, [sp, #12]	@ zero_extendqisi2
	str	r1, [r0, #8]
	strb	r2, [r0, #12]
	strb	r3, [r0, #15]
	pop	{r3, pc}
	.size	dialog_message_set_text, .-dialog_message_set_text
	.section	.text.dialog_message_set_header,"ax",%progbits
	.align	1
	.global	dialog_message_set_header
	.syntax unified
	.thumb
	.thumb_func
	.type	dialog_message_set_header, %function
dialog_message_set_header:
	@ args = 8, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, lr}
	cbnz	r0, .L16
	mov	ip, #2
	.syntax unified
	sukima219:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L16:
	strb	r3, [r0, #5]
	ldrb	r3, [sp, #8]	@ zero_extendqisi2
	strb	r3, [r0, #6]
	ldrb	r3, [sp, #12]	@ zero_extendqisi2
	str	r1, [r0]
	strb	r2, [r0, #4]
	strb	r3, [r0, #7]
	pop	{r3, pc}
	.size	dialog_message_set_header, .-dialog_message_set_header
	.section	.text.dialog_message_set_icon,"ax",%progbits
	.align	1
	.global	dialog_message_set_icon
	.syntax unified
	.thumb
	.thumb_func
	.type	dialog_message_set_icon, %function
dialog_message_set_icon:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, lr}
	cbnz	r0, .L18
	mov	ip, #2
	.syntax unified
	sukima244:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L18:
	str	r1, [r0, #16]
	strb	r2, [r0, #20]
	strb	r3, [r0, #21]
	pop	{r3, pc}
	.size	dialog_message_set_icon, .-dialog_message_set_icon
	.section	.text.dialog_message_set_buttons,"ax",%progbits
	.align	1
	.global	dialog_message_set_buttons
	.syntax unified
	.thumb
	.thumb_func
	.type	dialog_message_set_buttons, %function
dialog_message_set_buttons:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, lr}
	cbnz	r0, .L20
	mov	ip, #2
	.syntax unified
	sukima265:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L20:
	strd	r1, r2, [r0, #24]
	str	r3, [r0, #32]
	pop	{r3, pc}
	.size	dialog_message_set_buttons, .-dialog_message_set_buttons
