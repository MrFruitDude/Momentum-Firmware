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
	.section	.text.ds_generic_render_error,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	ds_generic_render_error, %function
ds_generic_render_error:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	bx	lr
	.size	ds_generic_render_error, .-ds_generic_render_error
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
	.section	.text.ds_generic_get_editable_data,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	ds_generic_get_editable_data, %function
ds_generic_get_editable_data:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	movs	r3, #8
	str	r1, [r0]
	str	r3, [r0, #4]
	bx	lr
	.size	ds_generic_get_editable_data, .-ds_generic_get_editable_data
	.section	.text.ds_generic_apply_edits,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	ds_generic_apply_edits, %function
ds_generic_apply_edits:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	bx	lr
	.size	ds_generic_apply_edits, .-ds_generic_apply_edits
	.section	.rodata.ds_generic_render_brief_data.str1.1,"aMS",%progbits,1
.LC0:
	.ascii	"ID: \000"
.LC1:
	.ascii	"%02X \000"
	.section	.text.ds_generic_render_brief_data,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	ds_generic_render_brief_data, %function
ds_generic_render_brief_data:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, r6, r7, lr}
	mov	r4, r1
	ldr	r1, .L8
	ldr	r7, .L8+4
	mov	r6, r0
	bl	furi_string_cat_printf
	subs	r5, r4, #1
	adds	r4, r4, #7
.L6:
	ldrb	r2, [r5, #1]!	@ zero_extendqisi2
	mov	r1, r7
	mov	r0, r6
	bl	furi_string_cat_printf
	cmp	r5, r4
	bne	.L6
	pop	{r3, r4, r5, r6, r7, pc}
.L9:
	.align	2
.L8:
	.word	.LC0
	.word	.LC1
	.size	ds_generic_render_brief_data, .-ds_generic_render_brief_data
	.section	.text.ds_generic_render_uid,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	ds_generic_render_uid, %function
ds_generic_render_uid:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	b	dallas_common_render_uid
	.size	ds_generic_render_uid, .-ds_generic_render_uid
	.section	.text.ds_generic_load,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	ds_generic_load, %function
ds_generic_load:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	b	dallas_common_load_rom_data
	.size	ds_generic_load, .-ds_generic_load
	.section	.text.ds_generic_save,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	ds_generic_save, %function
ds_generic_save:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	b	dallas_common_save_rom_data
	.size	ds_generic_save, .-ds_generic_save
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
	.section	.text.ds_generic_write_id,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	ds_generic_write_id, %function
ds_generic_write_id:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	movs	r2, #8
	b	tm2004_write
	.size	ds_generic_write_id, .-ds_generic_write_id
	.section	.text.ds_generic_read,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	ds_generic_read, %function
ds_generic_read:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, lr}
	mov	r4, r0
	mov	r5, r1
	bl	onewire_host_reset
	cbz	r0, .L21
	mov	r1, r5
	mov	r0, r4
	bl	dallas_common_read_rom
.L21:
	and	r0, r0, #1
	pop	{r3, r4, r5, pc}
	.size	ds_generic_read, .-ds_generic_read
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
