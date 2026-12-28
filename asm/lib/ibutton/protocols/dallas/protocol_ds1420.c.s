@ Main firmware build of lib/ibutton/protocols/dallas/protocol_ds1420.c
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
	.file	"protocol_ds1420.c"
	.text
	.section	.text.dallas_ds1420_get_editable_data,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	dallas_ds1420_get_editable_data, %function
dallas_ds1420_get_editable_data:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	movs	r3, #8
	str	r1, [r0]
	str	r3, [r0, #4]
	bx	lr
	.size	dallas_ds1420_get_editable_data, .-dallas_ds1420_get_editable_data
	.section	.text.dallas_ds1420_apply_edits,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	dallas_ds1420_apply_edits, %function
dallas_ds1420_apply_edits:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	movs	r1, #129
	b	dallas_common_apply_edits
	.size	dallas_ds1420_apply_edits, .-dallas_ds1420_apply_edits
	.section	.text.dallas_ds1420_is_data_valid,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	dallas_ds1420_is_data_valid, %function
dallas_ds1420_is_data_valid:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	b	dallas_common_is_valid_crc
	.size	dallas_ds1420_is_data_valid, .-dallas_ds1420_is_data_valid
	.section	.text.dallas_ds1420_render_error,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	dallas_ds1420_render_error, %function
dallas_ds1420_render_error:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, lr}
	mov	r5, r0
	mov	r0, r1
	mov	r4, r1
	bl	dallas_common_is_valid_crc
	cbnz	r0, .L4
	mov	r1, r4
	mov	r0, r5
	pop	{r3, r4, r5, lr}
	b	dallas_common_render_crc_error
.L4:
	pop	{r3, r4, r5, pc}
	.size	dallas_ds1420_render_error, .-dallas_ds1420_render_error
	.section	.rodata.dallas_ds1420_render_brief_data.str1.1,"aMS",%progbits,1
.LC0:
	.ascii	"ID: \000"
.LC1:
	.ascii	"%02X \000"
.LC2:
	.ascii	"\012Family Code: %02X\012\000"
	.section	.text.dallas_ds1420_render_brief_data,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	dallas_ds1420_render_brief_data, %function
dallas_ds1420_render_brief_data:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, r8, lr}
	mov	r4, r1
	ldr	r1, .L9
	ldr	r8, .L9+8
	mov	r5, r0
	bl	furi_string_cat_printf
	subs	r6, r4, #1
	adds	r7, r4, #7
.L7:
	ldrb	r2, [r6, #1]!	@ zero_extendqisi2
	mov	r1, r8
	mov	r0, r5
	bl	furi_string_cat_printf
	cmp	r6, r7
	bne	.L7
	ldrb	r2, [r4]	@ zero_extendqisi2
	ldr	r1, .L9+4
	mov	r0, r5
	pop	{r4, r5, r6, r7, r8, lr}
	b	furi_string_cat_printf
.L10:
	.align	2
.L9:
	.word	.LC0
	.word	.LC2
	.word	.LC1
	.size	dallas_ds1420_render_brief_data, .-dallas_ds1420_render_brief_data
	.section	.text.dallas_ds1420_render_uid,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	dallas_ds1420_render_uid, %function
dallas_ds1420_render_uid:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	b	dallas_common_render_uid
	.size	dallas_ds1420_render_uid, .-dallas_ds1420_render_uid
	.section	.text.dallas_ds1420_load,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	dallas_ds1420_load, %function
dallas_ds1420_load:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	b	dallas_common_load_rom_data
	.size	dallas_ds1420_load, .-dallas_ds1420_load
	.section	.text.dallas_ds1420_save,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	dallas_ds1420_save, %function
dallas_ds1420_save:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	b	dallas_common_save_rom_data
	.size	dallas_ds1420_save, .-dallas_ds1420_save
	.section	.text.dallas_ds1420_emulate,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	dallas_ds1420_emulate, %function
dallas_ds1420_emulate:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, lr}
	mov	r2, r1
	mov	r5, r0
	mov	r4, r1
	str	r0, [r1, #8]
	ldr	r1, .L15
	bl	onewire_slave_set_reset_callback
	mov	r2, r4
	mov	r0, r5
	ldr	r1, .L15+4
	pop	{r3, r4, r5, lr}
	b	onewire_slave_set_command_callback
.L16:
	.align	2
.L15:
	.word	dallas_ds1420_reset_callback
	.word	dallas_ds1420_command_callback
	.size	dallas_ds1420_emulate, .-dallas_ds1420_emulate
	.section	.text.dallas_ds1420_command_callback,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	dallas_ds1420_command_callback, %function
dallas_ds1420_command_callback:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, lr}
	mov	r3, r0
	cmp	r3, #51
	ldr	r0, [r1, #8]
	mov	r2, r1
	beq	.L18
	cmp	r3, #240
	beq	.L19
	cmp	r3, #15
	bne	.L20
.L18:
	mov	r1, r2
	bl	dallas_common_emulate_read_rom
	b	.L20
.L19:
	bl	dallas_common_emulate_search_rom
.L20:
	movs	r0, #0
	pop	{r3, pc}
	.size	dallas_ds1420_command_callback, .-dallas_ds1420_command_callback
	.section	.text.dallas_ds1420_write_id,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	dallas_ds1420_write_id, %function
dallas_ds1420_write_id:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, lr}
	movs	r2, #8
	mov	r4, r0
	mov	r5, r1
	bl	rw1990_write_v1
	cbz	r0, .L28
.L30:
	movs	r0, #1
.L29:
	and	r0, r0, #1
	pop	{r3, r4, r5, pc}
.L28:
	movs	r2, #8
	mov	r1, r5
	mov	r0, r4
	bl	rw1990_write_v2
	cmp	r0, #0
	bne	.L30
	movs	r2, #8
	mov	r1, r5
	mov	r0, r4
	bl	tm2004_write
	b	.L29
	.size	dallas_ds1420_write_id, .-dallas_ds1420_write_id
	.section	.text.dallas_ds1420_read,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	dallas_ds1420_read, %function
dallas_ds1420_read:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, lr}
	mov	r4, r0
	mov	r5, r1
	bl	onewire_host_reset
	cbz	r0, .L32
	mov	r1, r5
	mov	r0, r4
	bl	dallas_common_read_rom
.L32:
	and	r0, r0, #1
	pop	{r3, r4, r5, pc}
	.size	dallas_ds1420_read, .-dallas_ds1420_read
	.section	.text.dallas_ds1420_reset_callback,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	dallas_ds1420_reset_callback, %function
dallas_ds1420_reset_callback:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	mov	r3, r1
	eor	r4, r0, #1
	cbnz	r0, .L35
	mov	r1, r0
	ldr	r0, [r3, #8]
	bl	onewire_slave_set_overdrive
.L35:
	mov	r0, r4
	pop	{r4, pc}
	.size	dallas_ds1420_reset_callback, .-dallas_ds1420_reset_callback
	.global	ibutton_protocol_ds1420
	.section	.rodata.str1.1,"aMS",%progbits,1
.LC3:
	.ascii	"Dallas\000"
.LC4:
	.ascii	"DS1420\000"
	.section	.rodata.ibutton_protocol_ds1420,"a"
	.align	2
	.type	ibutton_protocol_ds1420, %object
	.size	ibutton_protocol_ds1420, 72
ibutton_protocol_ds1420:
	.byte	-127
	.space	3
	.word	2
	.word	12
	.word	.LC3
	.word	.LC4
	.word	dallas_ds1420_read
	.word	dallas_ds1420_write_id
	.word	0
	.word	dallas_ds1420_emulate
	.word	dallas_ds1420_save
	.word	dallas_ds1420_load
	.word	dallas_ds1420_render_uid
	.word	0
	.word	dallas_ds1420_render_brief_data
	.word	dallas_ds1420_render_error
	.word	dallas_ds1420_is_data_valid
	.word	dallas_ds1420_get_editable_data
	.word	dallas_ds1420_apply_edits
@ The same code is also used as:
	.global	folded_lib_ibutton_protocols_dallas_protocol_ds1420_c_dallas_ds1420_get_editable_data
	.thumb_set	folded_lib_ibutton_protocols_dallas_protocol_ds1420_c_dallas_ds1420_get_editable_data, dallas_ds1420_get_editable_data
	.global	folded_lib_ibutton_protocols_dallas_protocol_ds1420_c_dallas_ds1420_is_data_valid
	.thumb_set	folded_lib_ibutton_protocols_dallas_protocol_ds1420_c_dallas_ds1420_is_data_valid, dallas_ds1420_is_data_valid
	.global	folded_lib_ibutton_protocols_dallas_protocol_ds1420_c_dallas_ds1420_render_error
	.thumb_set	folded_lib_ibutton_protocols_dallas_protocol_ds1420_c_dallas_ds1420_render_error, dallas_ds1420_render_error
	.global	folded_lib_ibutton_protocols_dallas_protocol_ds1420_c_dallas_ds1420_render_brief_data
	.thumb_set	folded_lib_ibutton_protocols_dallas_protocol_ds1420_c_dallas_ds1420_render_brief_data, dallas_ds1420_render_brief_data
	.global	folded_lib_ibutton_protocols_dallas_protocol_ds1420_c_dallas_ds1420_render_uid
	.thumb_set	folded_lib_ibutton_protocols_dallas_protocol_ds1420_c_dallas_ds1420_render_uid, dallas_ds1420_render_uid
	.global	folded_lib_ibutton_protocols_dallas_protocol_ds1420_c_dallas_ds1420_load
	.thumb_set	folded_lib_ibutton_protocols_dallas_protocol_ds1420_c_dallas_ds1420_load, dallas_ds1420_load
	.global	folded_lib_ibutton_protocols_dallas_protocol_ds1420_c_dallas_ds1420_save
	.thumb_set	folded_lib_ibutton_protocols_dallas_protocol_ds1420_c_dallas_ds1420_save, dallas_ds1420_save
	.global	folded_lib_ibutton_protocols_dallas_protocol_ds1420_c_dallas_ds1420_read
	.thumb_set	folded_lib_ibutton_protocols_dallas_protocol_ds1420_c_dallas_ds1420_read, dallas_ds1420_read
