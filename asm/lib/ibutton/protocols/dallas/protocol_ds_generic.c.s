@ Main firmware build of lib/ibutton/protocols/dallas/protocol_ds_generic.c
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
	.file	"protocol_ds_generic.c"
	.text
	.set	ds_generic_render_error, folded_lib_ibutton_ibutton_worker_modes_c_ibutton_worker_mode_emulate_tick
	.section	.text.ds_generic_is_data_valid,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	ds_generic_is_data_valid, %function
ds_generic_is_data_valid:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	movs	r0, #1
	bx	lr
	.size	ds_generic_is_data_valid, .-ds_generic_is_data_valid
	.set	ds_generic_get_editable_data, folded_lib_ibutton_protocols_dallas_protocol_ds1420_c_dallas_ds1420_get_editable_data
	.set	ds_generic_apply_edits, folded_lib_ibutton_ibutton_worker_modes_c_ibutton_worker_mode_emulate_tick
	.section	.rodata.ds_generic_render_brief_data.str1.1,"aMS",%progbits,1
.LC0:
	.ascii	"ID: \000"
.LC1:
	.ascii	"%02X \000"
	.set	ds_generic_render_brief_data, dallas_common_render_uid
	.set	ds_generic_render_uid, folded_lib_ibutton_protocols_dallas_protocol_ds1420_c_dallas_ds1420_render_uid
	.set	ds_generic_load, folded_lib_ibutton_protocols_dallas_protocol_ds1420_c_dallas_ds1420_load
	.set	ds_generic_save, folded_lib_ibutton_protocols_dallas_protocol_ds1420_c_dallas_ds1420_save
	.section	.text.ds_generic_emulate,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	ds_generic_emulate, %function
ds_generic_emulate:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, lr}
	mov	r2, r1
	mov	r5, r0
	mov	r4, r1
	str	r0, [r1, #8]
	ldr	r1, .L14
	bl	onewire_slave_set_reset_callback
	mov	r2, r4
	mov	r0, r5
	ldr	r1, .L14+4
	pop	{r3, r4, r5, lr}
	b	onewire_slave_set_command_callback
.L15:
	.align	2
.L14:
	.word	ds_generic_reset_callback
	.word	ds_generic_command_callback
	.size	ds_generic_emulate, .-ds_generic_emulate
	.section	.text.ds_generic_command_callback,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	ds_generic_command_callback, %function
ds_generic_command_callback:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, lr}
	mov	r3, r0
	cmp	r3, #51
	ldr	r0, [r1, #8]
	beq	.L17
	cmp	r3, #240
	bne	.L18
	bl	dallas_common_emulate_search_rom
.L18:
	movs	r0, #0
	pop	{r3, pc}
.L17:
	bl	dallas_common_emulate_read_rom
	b	.L18
	.size	ds_generic_command_callback, .-ds_generic_command_callback
	.set	ds_generic_write_id, folded_lib_ibutton_protocols_dallas_protocol_ds1971_c_dallas_ds1971_write_id
	.set	ds_generic_read, folded_lib_ibutton_protocols_dallas_protocol_ds1420_c_dallas_ds1420_read
	.section	.text.ds_generic_reset_callback,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	ds_generic_reset_callback, %function
ds_generic_reset_callback:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	mov	r3, r1
	eor	r4, r0, #1
	cbnz	r0, .L24
	mov	r1, r0
	ldr	r0, [r3, #8]
	bl	onewire_slave_set_overdrive
.L24:
	mov	r0, r4
	pop	{r4, pc}
	.size	ds_generic_reset_callback, .-ds_generic_reset_callback
	.global	ibutton_protocol_ds_generic
	.section	.rodata.str1.1,"aMS",%progbits,1
.LC2:
	.ascii	"Dallas\000"
.LC3:
	.ascii	"(non-specific)\000"
	.section	.rodata.ibutton_protocol_ds_generic,"a"
	.align	2
	.type	ibutton_protocol_ds_generic, %object
	.size	ibutton_protocol_ds_generic, 72
ibutton_protocol_ds_generic:
	.byte	0
	.space	3
	.word	2
	.word	12
	.word	.LC2
	.word	.LC3
	.word	ds_generic_read
	.word	ds_generic_write_id
	.word	0
	.word	ds_generic_emulate
	.word	ds_generic_save
	.word	ds_generic_load
	.word	ds_generic_render_uid
	.word	0
	.word	ds_generic_render_brief_data
	.word	ds_generic_render_error
	.word	ds_generic_is_data_valid
	.word	ds_generic_get_editable_data
	.word	ds_generic_apply_edits
@ The same code is also used as:
	.global	folded_lib_ibutton_protocols_dallas_protocol_ds_generic_c_ds_generic_is_data_valid
	.thumb_set	folded_lib_ibutton_protocols_dallas_protocol_ds_generic_c_ds_generic_is_data_valid, ds_generic_is_data_valid
