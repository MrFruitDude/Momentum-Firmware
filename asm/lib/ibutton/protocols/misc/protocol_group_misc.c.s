@ Main firmware build of lib/ibutton/protocols/misc/protocol_group_misc.c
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
	.file	"protocol_group_misc.c"
	.text
	.section	.text.ibutton_protocol_group_misc_get_features,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	ibutton_protocol_group_misc_get_features, %function
ibutton_protocol_group_misc_get_features:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	movs	r0, #0
	bx	lr
	.size	ibutton_protocol_group_misc_get_features, .-ibutton_protocol_group_misc_get_features
	.section	.text.ibutton_protocol_group_misc_render_error,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	ibutton_protocol_group_misc_render_error, %function
ibutton_protocol_group_misc_render_error:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	bx	lr
	.size	ibutton_protocol_group_misc_render_error, .-ibutton_protocol_group_misc_render_error
	.section	.text.ibutton_protocol_group_misc_is_valid,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	ibutton_protocol_group_misc_is_valid, %function
ibutton_protocol_group_misc_is_valid:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	movs	r0, #1
	bx	lr
	.size	ibutton_protocol_group_misc_is_valid, .-ibutton_protocol_group_misc_is_valid
	.section	.text.ibutton_protocol_group_misc_get_editable_data,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	ibutton_protocol_group_misc_get_editable_data, %function
ibutton_protocol_group_misc_get_editable_data:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	str	r1, [r3]
	ldr	r0, [r0]
	mov	r1, r2
	mov	r4, r3
	bl	protocol_dict_get_data_size
	str	r0, [r4, #4]
	pop	{r4, pc}
	.size	ibutton_protocol_group_misc_get_editable_data, .-ibutton_protocol_group_misc_get_editable_data
	.section	.text.ibutton_protocol_group_misc_apply_edits,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	ibutton_protocol_group_misc_apply_edits, %function
ibutton_protocol_group_misc_apply_edits:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, lr}
	mov	r4, r0
	mov	r6, r1
	ldr	r0, [r0]
	mov	r1, r2
	mov	r5, r2
	bl	protocol_dict_get_data_size
	mov	r2, r6
	mov	r3, r0
	mov	r1, r5
	ldr	r0, [r4]
	pop	{r4, r5, r6, lr}
	b	protocol_dict_set_data
	.size	ibutton_protocol_group_misc_apply_edits, .-ibutton_protocol_group_misc_apply_edits
	.section	.text.ibutton_protocol_group_misc_render_brief_data,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	ibutton_protocol_group_misc_render_brief_data, %function
ibutton_protocol_group_misc_render_brief_data:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, r6, r7, lr}
	mov	r4, r0
	mov	r7, r1
	ldr	r0, [r0]
	mov	r1, r2
	mov	r5, r2
	mov	r6, r3
	bl	protocol_dict_get_data_size
	mov	r2, r7
	mov	r3, r0
	mov	r1, r5
	ldr	r0, [r4]
	bl	protocol_dict_set_data
	ldr	r0, [r4]
	mov	r2, r5
	mov	r1, r6
	pop	{r3, r4, r5, r6, r7, lr}
	b	protocol_dict_render_brief_data
	.size	ibutton_protocol_group_misc_render_brief_data, .-ibutton_protocol_group_misc_render_brief_data
	.section	.text.ibutton_protocol_group_misc_render_data,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	ibutton_protocol_group_misc_render_data, %function
ibutton_protocol_group_misc_render_data:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, r6, r7, lr}
	mov	r4, r0
	mov	r7, r1
	ldr	r0, [r0]
	mov	r1, r2
	mov	r5, r2
	mov	r6, r3
	bl	protocol_dict_get_data_size
	mov	r2, r7
	mov	r3, r0
	mov	r1, r5
	ldr	r0, [r4]
	bl	protocol_dict_set_data
	ldr	r0, [r4]
	mov	r2, r5
	mov	r1, r6
	pop	{r3, r4, r5, r6, r7, lr}
	b	protocol_dict_render_data
	.size	ibutton_protocol_group_misc_render_data, .-ibutton_protocol_group_misc_render_data
	.section	.text.ibutton_protocol_group_misc_render_uid,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	ibutton_protocol_group_misc_render_uid, %function
ibutton_protocol_group_misc_render_uid:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, r6, r7, lr}
	mov	r4, r0
	mov	r7, r1
	ldr	r0, [r0]
	mov	r1, r2
	mov	r5, r2
	mov	r6, r3
	bl	protocol_dict_get_data_size
	mov	r2, r7
	mov	r3, r0
	mov	r1, r5
	ldr	r0, [r4]
	bl	protocol_dict_set_data
	ldr	r0, [r4]
	mov	r2, r5
	mov	r1, r6
	pop	{r3, r4, r5, r6, r7, lr}
	b	protocol_dict_render_uid
	.size	ibutton_protocol_group_misc_render_uid, .-ibutton_protocol_group_misc_render_uid
	.section	.rodata.ibutton_protocol_group_misc_load.str1.1,"aMS",%progbits,1
.LC0:
	.ascii	"Data\000"
	.section	.text.ibutton_protocol_group_misc_load,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	ibutton_protocol_group_misc_load, %function
ibutton_protocol_group_misc_load:
	@ args = 4, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, lr}
	mov	r4, r3
	ldr	r0, [r0]
	ldr	r6, [sp, #16]
	mov	r5, r1
	subs	r4, r4, #1
	mov	r1, r2
	bl	protocol_dict_get_data_size
	cmp	r4, #1
	bhi	.L10
	uxth	r3, r0
	mov	r2, r5
	mov	r0, r6
	ldr	r1, .L11
	pop	{r4, r5, r6, lr}
	b	flipper_format_read_hex
.L10:
	movs	r0, #0
	pop	{r4, r5, r6, pc}
.L12:
	.align	2
.L11:
	.word	.LC0
	.size	ibutton_protocol_group_misc_load, .-ibutton_protocol_group_misc_load
	.section	.text.ibutton_protocol_group_misc_save,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	ibutton_protocol_group_misc_save, %function
ibutton_protocol_group_misc_save:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, lr}
	ldr	r0, [r0]
	mov	r5, r1
	mov	r1, r2
	mov	r4, r3
	bl	protocol_dict_get_data_size
	mov	r2, r5
	uxth	r3, r0
	ldr	r1, .L14
	mov	r0, r4
	pop	{r4, r5, r6, lr}
	b	flipper_format_write_hex
.L15:
	.align	2
.L14:
	.word	.LC0
	.size	ibutton_protocol_group_misc_save, .-ibutton_protocol_group_misc_save
	.section	.text.ibutton_protocol_group_misc_emulate_stop,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	ibutton_protocol_group_misc_emulate_stop, %function
ibutton_protocol_group_misc_emulate_stop:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, lr}
	bl	furi_hal_ibutton_emulate_stop
	pop	{r3, lr}
	b	furi_hal_ibutton_pin_reset
	.size	ibutton_protocol_group_misc_emulate_stop, .-ibutton_protocol_group_misc_emulate_stop
	.section	.text.ibutton_protocol_group_misc_emulate_start,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	ibutton_protocol_group_misc_emulate_start, %function
ibutton_protocol_group_misc_emulate_start:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, r6, r7, lr}
	ldr	r7, [r0]
	str	r2, [r0, #4]
	mov	r4, r0
	mov	r6, r1
	mov	r0, r7
	mov	r1, r2
	mov	r5, r2
	bl	protocol_dict_get_data_size
	mov	r2, r6
	mov	r3, r0
	mov	r1, r5
	mov	r0, r7
	bl	protocol_dict_set_data
	ldrd	r0, r1, [r4]
	bl	protocol_dict_encoder_start
	bl	furi_hal_ibutton_pin_configure
	mov	r2, r4
	ldr	r1, .L18
	pop	{r3, r4, r5, r6, r7, lr}
	movs	r0, #0
	b	furi_hal_ibutton_emulate_start
.L19:
	.align	2
.L18:
	.word	ibutton_protocol_group_misc_emulate_callback
	.size	ibutton_protocol_group_misc_emulate_start, .-ibutton_protocol_group_misc_emulate_start
	.section	.text.ibutton_protocol_group_misc_emulate_callback,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	ibutton_protocol_group_misc_emulate_callback, %function
ibutton_protocol_group_misc_emulate_callback:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	ldrd	r0, r1, [r0]
	bl	protocol_dict_encoder_yield
	mov	r4, r0
	bic	r0, r0, #-1073741824
	bl	furi_hal_ibutton_emulate_set_next
	ubfx	r0, r4, #24, #8
	and	r0, r0, #192
	sub	r3, r0, #128
	rsbs	r0, r3, #0
	pop	{r4, lr}
	adcs	r0, r0, r3
	b	furi_hal_ibutton_pin_write
	.size	ibutton_protocol_group_misc_emulate_callback, .-ibutton_protocol_group_misc_emulate_callback
	.section	.text.ibutton_protocol_group_misc_read,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	ibutton_protocol_group_misc_read, %function
ibutton_protocol_group_misc_read:
	@ args = 0, pretend = 0, frame = 16
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, r8, r9, lr}
	mov	r5, r0
	sub	sp, sp, #20
	ldr	r0, [r0]
	mov	r7, r2
	mov	r6, r1
	bl	protocol_dict_decoders_start
	bl	furi_hal_rfid_pins_reset
	bl	furi_hal_rfid_pin_pull_pulldown
	ldr	r3, .L32
	movs	r1, #1
	ldr	r3, [r3, #4]
	str	r3, [sp, #8]
	mov	r0, #2048
	bl	furi_stream_buffer_alloc
	add	r1, sp, #8
	str	r0, [sp, #12]
	ldr	r0, .L32+4
	bl	furi_hal_rfid_comp_set_callback
	bl	furi_hal_rfid_comp_start
	bl	furi_get_tick
	mov	r9, #0
	mov	r8, r0
.L22:
	movs	r2, #4
	movs	r3, #100
	add	r1, sp, r2
	ldr	r0, [sp, #12]
	bl	furi_stream_buffer_receive
	mov	r4, r0
	bl	furi_get_tick
	sub	r0, r0, r8
	cmp	r0, #100
	bhi	.L23
	cmp	r4, #0
	beq	.L22
	ldr	r2, [sp, #4]
	ldr	r0, [r5]
	ubfx	r1, r2, #24, #8
	and	r1, r1, #192
	sub	r3, r1, #128
	rsbs	r1, r3, #0
	bic	r2, r2, #-1073741824
	adcs	r1, r1, r3
	bl	protocol_dict_decoders_feed
	adds	r2, r0, #1
	mov	r4, r0
	beq	.L22
	ldr	r9, [r5]
	str	r0, [r7]
	mov	r1, r0
	mov	r0, r9
	bl	protocol_dict_get_data_size
	mov	r2, r6
	mov	r3, r0
	mov	r1, r4
	mov	r0, r9
	bl	protocol_dict_get_data
	mov	r9, #1
	b	.L22
.L23:
	bl	furi_hal_rfid_comp_stop
	movs	r1, #0
	mov	r0, r1
	bl	furi_hal_rfid_comp_set_callback
	bl	furi_hal_rfid_pins_reset
	ldr	r0, [sp, #12]
	bl	furi_stream_buffer_free
	mov	r0, r9
	add	sp, sp, #20
	@ sp needed
	pop	{r4, r5, r6, r7, r8, r9, pc}
.L33:
	.align	2
.L32:
	.word	-536866816
	.word	ibutton_protocols_comparator_callback
	.size	ibutton_protocol_group_misc_read, .-ibutton_protocol_group_misc_read
	.section	.text.ibutton_protocols_comparator_callback,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	ibutton_protocols_comparator_callback, %function
ibutton_protocols_comparator_callback:
	@ args = 0, pretend = 0, frame = 8
	@ frame_needed = 0, uses_anonymous_args = 0
	ldr	r3, .L35
	push	{r0, r1, r2, r4, r5, lr}
	ldr	r5, [r3, #4]
	ldr	r3, [r1]
	subs	r3, r5, r3
	mov	r4, r1
	adds	r0, r0, #1
	bic	r3, r3, #-1073741824
	orr	r3, r3, r0, lsl #30
	movs	r2, #4
	str	r3, [sp, #4]
	ldr	r0, [r4, #4]
	movs	r3, #0
	add	r1, sp, r2
	bl	furi_stream_buffer_send
	str	r5, [r4]
	add	sp, sp, #12
	@ sp needed
	pop	{r4, r5, pc}
.L36:
	.align	2
.L35:
	.word	-536866816
	.size	ibutton_protocols_comparator_callback, .-ibutton_protocols_comparator_callback
	.section	.text.ibutton_protocol_group_misc_get_name,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	ibutton_protocol_group_misc_get_name, %function
ibutton_protocol_group_misc_get_name:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	ldr	r0, [r0]
	b	protocol_dict_get_name
	.size	ibutton_protocol_group_misc_get_name, .-ibutton_protocol_group_misc_get_name
	.section	.text.ibutton_protocol_group_misc_get_manufacturer,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	ibutton_protocol_group_misc_get_manufacturer, %function
ibutton_protocol_group_misc_get_manufacturer:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	ldr	r0, [r0]
	b	protocol_dict_get_manufacturer
	.size	ibutton_protocol_group_misc_get_manufacturer, .-ibutton_protocol_group_misc_get_manufacturer
	.section	.text.ibutton_protocol_group_misc_get_id_by_name,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	ibutton_protocol_group_misc_get_id_by_name, %function
ibutton_protocol_group_misc_get_id_by_name:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	ldr	r0, [r0]
	mov	r4, r1
	mov	r1, r2
	bl	protocol_dict_get_protocol_by_name
	adds	r3, r0, #1
	itet	ne
	strne	r0, [r4]
	moveq	r0, #0
	movne	r0, #1
	pop	{r4, pc}
	.size	ibutton_protocol_group_misc_get_id_by_name, .-ibutton_protocol_group_misc_get_id_by_name
	.section	.text.ibutton_protocol_group_misc_get_max_data_size,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	ibutton_protocol_group_misc_get_max_data_size, %function
ibutton_protocol_group_misc_get_max_data_size:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	ldr	r0, [r0]
	b	protocol_dict_get_max_data_size
	.size	ibutton_protocol_group_misc_get_max_data_size, .-ibutton_protocol_group_misc_get_max_data_size
	.section	.text.ibutton_protocol_group_misc_free,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	ibutton_protocol_group_misc_free, %function
ibutton_protocol_group_misc_free:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	mov	r4, r0
	ldr	r0, [r0]
	bl	protocol_dict_free
	mov	r0, r4
	pop	{r4, lr}
	b	free
	.size	ibutton_protocol_group_misc_free, .-ibutton_protocol_group_misc_free
	.section	.text.ibutton_protocol_group_misc_alloc,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	ibutton_protocol_group_misc_alloc, %function
ibutton_protocol_group_misc_alloc:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	movs	r0, #8
	bl	malloc
	movs	r1, #2
	mov	r4, r0
	ldr	r0, .L45
	bl	protocol_dict_alloc
	mov	r3, #-1
	str	r0, [r4]
	str	r3, [r4, #4]
	mov	r0, r4
	pop	{r4, pc}
.L46:
	.align	2
.L45:
	.word	ibutton_protocols_misc
	.size	ibutton_protocol_group_misc_alloc, .-ibutton_protocol_group_misc_alloc
	.global	ibutton_protocol_group_misc
	.section	.rodata.ibutton_protocol_group_misc,"a"
	.align	2
	.type	ibutton_protocol_group_misc, %object
	.size	ibutton_protocol_group_misc, 88
ibutton_protocol_group_misc:
	.word	2
	.word	ibutton_protocol_group_misc_alloc
	.word	ibutton_protocol_group_misc_free
	.word	ibutton_protocol_group_misc_get_max_data_size
	.word	ibutton_protocol_group_misc_get_id_by_name
	.word	ibutton_protocol_group_misc_get_features
	.word	ibutton_protocol_group_misc_get_manufacturer
	.word	ibutton_protocol_group_misc_get_name
	.word	ibutton_protocol_group_misc_read
	.word	0
	.word	0
	.word	ibutton_protocol_group_misc_emulate_start
	.word	ibutton_protocol_group_misc_emulate_stop
	.word	ibutton_protocol_group_misc_save
	.word	ibutton_protocol_group_misc_load
	.word	ibutton_protocol_group_misc_render_uid
	.word	ibutton_protocol_group_misc_render_data
	.word	ibutton_protocol_group_misc_render_brief_data
	.word	ibutton_protocol_group_misc_render_error
	.word	ibutton_protocol_group_misc_is_valid
	.word	ibutton_protocol_group_misc_get_editable_data
	.word	ibutton_protocol_group_misc_apply_edits
