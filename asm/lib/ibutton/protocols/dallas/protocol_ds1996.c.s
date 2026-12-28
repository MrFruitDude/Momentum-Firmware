@ Main firmware build of lib/ibutton/protocols/dallas/protocol_ds1996.c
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
	.file	"protocol_ds1996.c"
	.text
	.section	.text.dallas_ds1996_get_editable_data,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	dallas_ds1996_get_editable_data, %function
dallas_ds1996_get_editable_data:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	movs	r3, #8
	str	r1, [r0]
	str	r3, [r0, #4]
	bx	lr
	.size	dallas_ds1996_get_editable_data, .-dallas_ds1996_get_editable_data
	.section	.text.dallas_ds1996_apply_edits,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	dallas_ds1996_apply_edits, %function
dallas_ds1996_apply_edits:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	movs	r1, #12
	b	dallas_common_apply_edits
	.size	dallas_ds1996_apply_edits, .-dallas_ds1996_apply_edits
	.section	.text.dallas_ds1996_is_data_valid,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	dallas_ds1996_is_data_valid, %function
dallas_ds1996_is_data_valid:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	b	dallas_common_is_valid_crc
	.size	dallas_ds1996_is_data_valid, .-dallas_ds1996_is_data_valid
	.section	.text.dallas_ds1996_render_error,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	dallas_ds1996_render_error, %function
dallas_ds1996_render_error:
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
	.size	dallas_ds1996_render_error, .-dallas_ds1996_render_error
	.section	.rodata.dallas_ds1996_render_brief_data.str1.1,"aMS",%progbits,1
.LC0:
	.ascii	"SRAM\000"
	.section	.text.dallas_ds1996_render_brief_data,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	dallas_ds1996_render_brief_data, %function
dallas_ds1996_render_brief_data:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r2, lr}
	ldr	r3, .L7
	str	r3, [sp]
	add	r2, r1, #8
	mov	r3, #8192
	bl	dallas_common_render_brief_data
	add	sp, sp, #12
	@ sp needed
	ldr	pc, [sp], #4
.L8:
	.align	2
.L7:
	.word	.LC0
	.size	dallas_ds1996_render_brief_data, .-dallas_ds1996_render_brief_data
	.section	.rodata.dallas_ds1996_render_data.str1.1,"aMS",%progbits,1
.LC1:
	.ascii	"\033#Memory Data\012--------------------\012\000"
.LC2:
	.ascii	"\033*\000"
	.section	.text.dallas_ds1996_render_data,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	dallas_ds1996_render_data, %function
dallas_ds1996_render_data:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r2, r4, r5, lr}
	mov	r5, r1
	ldr	r1, .L10
	mov	r4, r0
	bl	furi_string_cat_printf
	mov	r3, #8192
	str	r3, [sp]
	ldr	r2, .L10+4
	add	r3, r5, #8
	movs	r1, #4
	mov	r0, r4
	bl	pretty_format_bytes_hex_canonical
	add	sp, sp, #12
	@ sp needed
	pop	{r4, r5, pc}
.L11:
	.align	2
.L10:
	.word	.LC1
	.word	.LC2
	.size	dallas_ds1996_render_data, .-dallas_ds1996_render_data
	.section	.text.dallas_ds1996_render_uid,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	dallas_ds1996_render_uid, %function
dallas_ds1996_render_uid:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	b	dallas_common_render_uid
	.size	dallas_ds1996_render_uid, .-dallas_ds1996_render_uid
	.section	.rodata.dallas_ds1996_load.str1.1,"aMS",%progbits,1
.LC3:
	.ascii	"Sram Data\000"
	.section	.text.dallas_ds1996_load,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	dallas_ds1996_load, %function
dallas_ds1996_load:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	cmp	r1, #1
	push	{r4, r5, r6, lr}
	mov	r4, r0
	mov	r5, r2
	bls	.L15
	bl	dallas_common_load_rom_data
	cbz	r0, .L15
	add	r2, r5, #8
	mov	r0, r4
	ldr	r1, .L20
	pop	{r4, r5, r6, lr}
	mov	r3, #8192
	b	flipper_format_read_hex
.L15:
	movs	r0, #0
	pop	{r4, r5, r6, pc}
.L21:
	.align	2
.L20:
	.word	.LC3
	.size	dallas_ds1996_load, .-dallas_ds1996_load
	.section	.text.dallas_ds1996_save,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	dallas_ds1996_save, %function
dallas_ds1996_save:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, lr}
	mov	r4, r0
	mov	r5, r1
	bl	dallas_common_save_rom_data
	cbz	r0, .L23
	add	r2, r5, #8
	mov	r0, r4
	ldr	r1, .L24
	pop	{r4, r5, r6, lr}
	mov	r3, #8192
	b	flipper_format_write_hex
.L23:
	pop	{r4, r5, r6, pc}
.L25:
	.align	2
.L24:
	.word	.LC3
	.size	dallas_ds1996_save, .-dallas_ds1996_save
	.section	.text.dallas_ds1996_emulate,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	dallas_ds1996_emulate, %function
dallas_ds1996_emulate:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, lr}
	add	r3, r1, #8192
	mov	r5, r0
	mov	r4, r1
	str	r0, [r3, #8]
	mov	r2, r1
	ldr	r1, .L27
	bl	onewire_slave_set_reset_callback
	mov	r2, r4
	mov	r0, r5
	ldr	r1, .L27+4
	pop	{r3, r4, r5, lr}
	b	onewire_slave_set_command_callback
.L28:
	.align	2
.L27:
	.word	dallas_ds1996_reset_callback
	.word	dallas_ds1996_command_callback
	.size	dallas_ds1996_emulate, .-dallas_ds1996_emulate
	.section	.text.dallas_ds1996_command_callback,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	dallas_ds1996_command_callback, %function
dallas_ds1996_command_callback:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	mov	r2, r0
	add	r3, r1, #8192
	cmp	r2, #204
	push	{r4, lr}
	ldr	r0, [r3, #8]
	beq	.L30
	bhi	.L31
	cmp	r2, #51
	beq	.L32
	cmp	r2, #60
	beq	.L33
.L41:
	movs	r0, #0
	b	.L34
.L31:
	cmp	r2, #240
	bne	.L41
	ldrb	r2, [r3, #12]	@ zero_extendqisi2
	cbnz	r2, .L35
	movs	r2, #1
	strb	r2, [r3, #12]
	pop	{r4, lr}
	b	dallas_common_emulate_search_rom
.L35:
	cmp	r2, #1
	bne	.L41
	movs	r2, #2
	strb	r2, [r3, #12]
	pop	{r4, lr}
	mov	r2, #8192
	adds	r1, r1, #8
	b	dallas_common_emulate_read_mem
.L32:
	ldrb	r2, [r3, #12]	@ zero_extendqisi2
	cmp	r2, #0
	bne	.L41
	movs	r2, #1
	strb	r2, [r3, #12]
	pop	{r4, lr}
	b	dallas_common_emulate_read_rom
.L30:
	ldrb	r2, [r3, #12]	@ zero_extendqisi2
	cmp	r2, #0
	bne	.L41
	movs	r2, #1
	strb	r2, [r3, #12]
.L36:
	movs	r0, #1
.L34:
	pop	{r4, pc}
.L33:
	ldrb	r2, [r3, #12]	@ zero_extendqisi2
	cmp	r2, #0
	bne	.L41
	movs	r1, #1
	strb	r1, [r3, #12]
	bl	onewire_slave_set_overdrive
	b	.L36
	.size	dallas_ds1996_command_callback, .-dallas_ds1996_command_callback
	.section	.text.dallas_ds1996_reset_callback,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	dallas_ds1996_reset_callback, %function
dallas_ds1996_reset_callback:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, lr}
	add	r3, r1, #8192
	movs	r2, #0
	mov	r1, r0
	strb	r2, [r3, #12]
	ldr	r0, [r3, #8]
	bl	onewire_slave_set_overdrive
	movs	r0, #1
	pop	{r3, pc}
	.size	dallas_ds1996_reset_callback, .-dallas_ds1996_reset_callback
	.section	.text.dallas_ds1996_write_copy,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	dallas_ds1996_write_copy, %function
dallas_ds1996_write_copy:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r4, r5, r6, lr}
	mov	r5, r0
	mov	r6, r1
	bl	onewire_host_reset
	mov	r4, r0
	cbz	r0, .L44
	movs	r1, #60
	mov	r0, r5
	bl	onewire_host_write
	movs	r1, #1
	mov	r0, r5
	bl	onewire_host_set_overdrive
	mov	r3, #8192
	str	r3, [sp]
	movs	r2, #32
	add	r3, r6, #8
	movs	r1, #100
	mov	r0, r5
	bl	dallas_common_write_mem
	mov	r4, r0
.L44:
	mov	r0, r5
	movs	r1, #0
	bl	onewire_host_set_overdrive
	mov	r0, r4
	add	sp, sp, #8
	@ sp needed
	pop	{r4, r5, r6, pc}
	.size	dallas_ds1996_write_copy, .-dallas_ds1996_write_copy
	.section	.text.dallas_ds1996_write_id,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	dallas_ds1996_write_id, %function
dallas_ds1996_write_id:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	movs	r2, #8
	b	tm2004_write
	.size	dallas_ds1996_write_id, .-dallas_ds1996_write_id
	.section	.text.dallas_ds1996_read,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	dallas_ds1996_read, %function
dallas_ds1996_read:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, lr}
	mov	r4, r0
	mov	r5, r1
	bl	onewire_host_reset
	cbnz	r0, .L50
.L52:
	movs	r5, #0
.L51:
	mov	r0, r4
	movs	r1, #0
	bl	onewire_host_set_overdrive
	mov	r0, r5
	pop	{r3, r4, r5, pc}
.L50:
	mov	r1, r5
	mov	r0, r4
	bl	dallas_common_read_rom
	cmp	r0, #0
	beq	.L52
	mov	r0, r4
	bl	onewire_host_reset
	cmp	r0, #0
	beq	.L52
	movs	r1, #60
	mov	r0, r4
	bl	onewire_host_write
	movs	r1, #1
	mov	r0, r4
	bl	onewire_host_set_overdrive
	add	r2, r5, #8
	mov	r3, #8192
	movs	r1, #0
	mov	r0, r4
	bl	dallas_common_read_mem
	mov	r5, r0
	b	.L51
	.size	dallas_ds1996_read, .-dallas_ds1996_read
	.global	ibutton_protocol_ds1996
	.section	.rodata.str1.1,"aMS",%progbits,1
.LC4:
	.ascii	"Dallas\000"
.LC5:
	.ascii	"DS1996\000"
	.section	.rodata.ibutton_protocol_ds1996,"a"
	.align	2
	.type	ibutton_protocol_ds1996, %object
	.size	ibutton_protocol_ds1996, 72
ibutton_protocol_ds1996:
	.byte	12
	.space	3
	.word	7
	.word	8208
	.word	.LC4
	.word	.LC5
	.word	dallas_ds1996_read
	.word	dallas_ds1996_write_id
	.word	dallas_ds1996_write_copy
	.word	dallas_ds1996_emulate
	.word	dallas_ds1996_save
	.word	dallas_ds1996_load
	.word	dallas_ds1996_render_uid
	.word	dallas_ds1996_render_data
	.word	dallas_ds1996_render_brief_data
	.word	dallas_ds1996_render_error
	.word	dallas_ds1996_is_data_valid
	.word	dallas_ds1996_get_editable_data
	.word	dallas_ds1996_apply_edits
