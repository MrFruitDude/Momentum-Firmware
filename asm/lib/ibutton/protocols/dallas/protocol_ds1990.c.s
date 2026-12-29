@ Main firmware build of lib/ibutton/protocols/dallas/protocol_ds1990.c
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
	.file	"protocol_ds1990.c"
	.text
	.set	dallas_ds1990_get_editable_data, folded_lib_ibutton_protocols_dallas_protocol_ds1420_c_dallas_ds1420_get_editable_data
	.section	.text.dallas_ds1990_apply_edits,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	dallas_ds1990_apply_edits, %function
dallas_ds1990_apply_edits:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	movs	r1, #1
	b	dallas_common_apply_edits
	.size	dallas_ds1990_apply_edits, .-dallas_ds1990_apply_edits
	.set	dallas_ds1990_is_data_valid, folded_lib_ibutton_protocols_dallas_protocol_ds1420_c_dallas_ds1420_is_data_valid
	.set	dallas_ds1990_render_error, folded_lib_ibutton_protocols_dallas_protocol_ds1420_c_dallas_ds1420_render_error
	.section	.rodata.dallas_ds1990_render_brief_data.str1.1,"aMS",%progbits,1
.LC0:
	.ascii	"ID: \000"
.LC1:
	.ascii	"%02X \000"
.LC2:
	.ascii	"\012Family Code: %02X\012\000"
	.set	dallas_ds1990_render_brief_data, folded_lib_ibutton_protocols_dallas_protocol_ds1420_c_dallas_ds1420_render_brief_data
	.set	dallas_ds1990_render_uid, folded_lib_ibutton_protocols_dallas_protocol_ds1420_c_dallas_ds1420_render_uid
	.set	dallas_ds1990_load, folded_lib_ibutton_protocols_dallas_protocol_ds1420_c_dallas_ds1420_load
	.set	dallas_ds1990_save, folded_lib_ibutton_protocols_dallas_protocol_ds1420_c_dallas_ds1420_save
	.section	.text.dallas_ds1990_emulate,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	dallas_ds1990_emulate, %function
dallas_ds1990_emulate:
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
	.word	dallas_ds1990_reset_callback
	.word	dallas_ds1990_command_callback
	.size	dallas_ds1990_emulate, .-dallas_ds1990_emulate
	.section	.text.dallas_ds1990_command_callback,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	dallas_ds1990_command_callback, %function
dallas_ds1990_command_callback:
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
	.size	dallas_ds1990_command_callback, .-dallas_ds1990_command_callback
	.section	.text.dallas_ds1990_write_id,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	dallas_ds1990_write_id, %function
dallas_ds1990_write_id:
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
	cmp	r0, #0
	bne	.L30
	movs	r2, #8
	mov	r1, r5
	mov	r0, r4
	bl	tm01x_write_dallas
	b	.L29
	.size	dallas_ds1990_write_id, .-dallas_ds1990_write_id
	.set	dallas_ds1990_read, folded_lib_ibutton_protocols_dallas_protocol_ds1420_c_dallas_ds1420_read
	.section	.text.dallas_ds1990_reset_callback,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	dallas_ds1990_reset_callback, %function
dallas_ds1990_reset_callback:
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
	.size	dallas_ds1990_reset_callback, .-dallas_ds1990_reset_callback
	.global	ibutton_protocol_ds1990
	.section	.rodata.str1.1,"aMS",%progbits,1
.LC3:
	.ascii	"Dallas\000"
.LC4:
	.ascii	"DS1990\000"
	.section	.rodata.ibutton_protocol_ds1990,"a"
	.align	2
	.type	ibutton_protocol_ds1990, %object
	.size	ibutton_protocol_ds1990, 72
ibutton_protocol_ds1990:
	.byte	1
	.space	3
	.word	2
	.word	12
	.word	.LC3
	.word	.LC4
	.word	dallas_ds1990_read
	.word	dallas_ds1990_write_id
	.word	0
	.word	dallas_ds1990_emulate
	.word	dallas_ds1990_save
	.word	dallas_ds1990_load
	.word	dallas_ds1990_render_uid
	.word	0
	.word	dallas_ds1990_render_brief_data
	.word	dallas_ds1990_render_error
	.word	dallas_ds1990_is_data_valid
	.word	dallas_ds1990_get_editable_data
	.word	dallas_ds1990_apply_edits
