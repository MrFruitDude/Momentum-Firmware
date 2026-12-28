@ Main firmware build of lib/ibutton/protocols/dallas/protocol_ds1971.c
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
	.file	"protocol_ds1971.c"
	.text
	.section	.text.dallas_ds1971_get_editable_data,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	dallas_ds1971_get_editable_data, %function
dallas_ds1971_get_editable_data:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	movs	r3, #8
	str	r1, [r0]
	str	r3, [r0, #4]
	bx	lr
	.size	dallas_ds1971_get_editable_data, .-dallas_ds1971_get_editable_data
	.section	.text.dallas_ds1971_apply_edits,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	dallas_ds1971_apply_edits, %function
dallas_ds1971_apply_edits:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	movs	r1, #20
	b	dallas_common_apply_edits
	.size	dallas_ds1971_apply_edits, .-dallas_ds1971_apply_edits
	.section	.text.dallas_ds1971_is_data_valid,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	dallas_ds1971_is_data_valid, %function
dallas_ds1971_is_data_valid:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	b	dallas_common_is_valid_crc
	.size	dallas_ds1971_is_data_valid, .-dallas_ds1971_is_data_valid
	.section	.text.dallas_ds1971_render_error,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	dallas_ds1971_render_error, %function
dallas_ds1971_render_error:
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
	.size	dallas_ds1971_render_error, .-dallas_ds1971_render_error
	.section	.rodata.dallas_ds1971_render_brief_data.str1.1,"aMS",%progbits,1
.LC0:
	.ascii	"EEPROM\000"
	.section	.text.dallas_ds1971_render_brief_data,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	dallas_ds1971_render_brief_data, %function
dallas_ds1971_render_brief_data:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r2, lr}
	ldr	r3, .L7
	str	r3, [sp]
	add	r2, r1, #8
	movs	r3, #32
	bl	dallas_common_render_brief_data
	add	sp, sp, #12
	@ sp needed
	ldr	pc, [sp], #4
.L8:
	.align	2
.L7:
	.word	.LC0
	.size	dallas_ds1971_render_brief_data, .-dallas_ds1971_render_brief_data
	.section	.rodata.dallas_ds1971_render_data.str1.1,"aMS",%progbits,1
.LC1:
	.ascii	"\033#Memory Data\012--------------------\012\000"
.LC2:
	.ascii	"\033*\000"
	.section	.text.dallas_ds1971_render_data,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	dallas_ds1971_render_data, %function
dallas_ds1971_render_data:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r2, r4, r5, lr}
	mov	r5, r1
	ldr	r1, .L10
	mov	r4, r0
	bl	furi_string_cat_printf
	movs	r3, #32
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
	.size	dallas_ds1971_render_data, .-dallas_ds1971_render_data
	.section	.text.dallas_ds1971_render_uid,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	dallas_ds1971_render_uid, %function
dallas_ds1971_render_uid:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	b	dallas_common_render_uid
	.size	dallas_ds1971_render_uid, .-dallas_ds1971_render_uid
	.section	.rodata.dallas_ds1971_load.str1.1,"aMS",%progbits,1
.LC3:
	.ascii	"Eeprom Data\000"
	.section	.text.dallas_ds1971_load,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	dallas_ds1971_load, %function
dallas_ds1971_load:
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
	movs	r3, #32
	b	flipper_format_read_hex
.L15:
	movs	r0, #0
	pop	{r4, r5, r6, pc}
.L21:
	.align	2
.L20:
	.word	.LC3
	.size	dallas_ds1971_load, .-dallas_ds1971_load
	.section	.text.dallas_ds1971_save,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	dallas_ds1971_save, %function
dallas_ds1971_save:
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
	movs	r3, #32
	b	flipper_format_write_hex
.L23:
	pop	{r4, r5, r6, pc}
.L25:
	.align	2
.L24:
	.word	.LC3
	.size	dallas_ds1971_save, .-dallas_ds1971_save
	.section	.text.dallas_ds1971_emulate,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	dallas_ds1971_emulate, %function
dallas_ds1971_emulate:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, lr}
	mov	r2, r1
	mov	r5, r0
	mov	r4, r1
	str	r0, [r1, #40]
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
	.word	dallas_ds1971_reset_callback
	.word	dallas_ds1971_command_callback
	.size	dallas_ds1971_emulate, .-dallas_ds1971_emulate
	.section	.text.dallas_ds1971_write_copy,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	dallas_ds1971_write_copy, %function
dallas_ds1971_write_copy:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, r6, r7, lr}
	mov	r4, r0
	mov	r5, r1
	bl	onewire_host_reset
	movs	r1, #204
	mov	r0, r4
	bl	onewire_host_write
	movs	r1, #15
	mov	r0, r4
	bl	onewire_host_write
	movs	r1, #0
	mov	r0, r4
	bl	onewire_host_write
	movs	r2, #32
	add	r1, r5, #8
	mov	r0, r4
	bl	onewire_host_write_bytes
	mov	r0, r4
	bl	onewire_host_reset
	mov	r6, r0
	cbnz	r0, .L30
.L32:
	movs	r6, #0
.L38:
	mov	r0, r6
	pop	{r3, r4, r5, r6, r7, pc}
.L30:
	movs	r1, #204
	mov	r0, r4
	bl	onewire_host_write
	movs	r1, #170
	mov	r0, r4
	bl	onewire_host_write
	movs	r1, #0
	mov	r0, r4
	bl	onewire_host_write
	adds	r7, r5, #7
	adds	r5, r5, #39
.L33:
	mov	r0, r4
	bl	onewire_host_read
	ldrb	r3, [r7, #1]!	@ zero_extendqisi2
	cmp	r3, r0
	bne	.L32
	cmp	r7, r5
	bne	.L33
	mov	r0, r4
	bl	onewire_host_reset
	cmp	r0, #0
	beq	.L38
	mov	r0, r4
	movs	r1, #204
	bl	onewire_host_write
	mov	r0, r4
	movs	r1, #85
	bl	onewire_host_write
	mov	r0, r4
	movs	r1, #165
	bl	onewire_host_write
	movs	r0, #250
	bl	furi_delay_us
	b	.L38
	.size	dallas_ds1971_write_copy, .-dallas_ds1971_write_copy
	.section	.text.dallas_ds1971_write_id,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	dallas_ds1971_write_id, %function
dallas_ds1971_write_id:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	movs	r2, #8
	b	tm2004_write
	.size	dallas_ds1971_write_id, .-dallas_ds1971_write_id
	.section	.text.dallas_ds1971_reset_callback,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	dallas_ds1971_reset_callback, %function
dallas_ds1971_reset_callback:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	mov	r3, r1
	eor	r4, r0, #1
	cbnz	r0, .L42
	strb	r0, [r1, #44]
	mov	r1, r0
	ldr	r0, [r3, #40]
	bl	onewire_slave_set_overdrive
.L42:
	mov	r0, r4
	pop	{r4, pc}
	.size	dallas_ds1971_reset_callback, .-dallas_ds1971_reset_callback
	.section	.text.dallas_ds1971_read,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	dallas_ds1971_read, %function
dallas_ds1971_read:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, lr}
	mov	r4, r0
	mov	r5, r1
	bl	onewire_host_reset
	cbnz	r0, .L44
.L46:
	movs	r0, #0
.L45:
	pop	{r3, r4, r5, pc}
.L44:
	mov	r1, r5
	mov	r0, r4
	bl	dallas_common_read_rom
	cmp	r0, #0
	beq	.L46
	movs	r1, #240
	mov	r0, r4
	bl	onewire_host_write
	movs	r1, #0
	mov	r0, r4
	bl	onewire_host_write
	mov	r0, r4
	movs	r2, #32
	add	r1, r5, #8
	bl	onewire_host_read_bytes
	movs	r0, #1
	b	.L45
	.size	dallas_ds1971_read, .-dallas_ds1971_read
	.section	.text.dallas_ds1971_command_callback,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	dallas_ds1971_command_callback, %function
dallas_ds1971_command_callback:
	@ args = 0, pretend = 0, frame = 8
	@ frame_needed = 0, uses_anonymous_args = 0
	cmp	r0, #204
	push	{r0, r1, r2, r4, r5, lr}
	ldr	r5, [r1, #40]
	mov	r4, r1
	beq	.L51
	cmp	r0, #240
	beq	.L52
	cmp	r0, #51
	bne	.L54
	ldrb	r3, [r1, #44]	@ zero_extendqisi2
	cbnz	r3, .L54
	movs	r3, #1
	mov	r0, r5
	strb	r3, [r1, #44]
	add	sp, sp, #12
	@ sp needed
	pop	{r4, r5, lr}
	b	dallas_common_emulate_read_rom
.L52:
	ldrb	r2, [r1, #44]	@ zero_extendqisi2
	cbnz	r2, .L55
	movs	r3, #1
	mov	r0, r5
	strb	r3, [r1, #44]
	add	sp, sp, #12
	@ sp needed
	pop	{r4, r5, lr}
	b	dallas_common_emulate_search_rom
.L55:
	cmp	r2, #1
	bne	.L54
	movs	r3, #2
	strb	r3, [r1, #44]
	mov	r0, r5
	add	r1, sp, #7
	bl	onewire_slave_receive
	cbz	r0, .L54
	ldrb	r3, [sp, #7]	@ zero_extendqisi2
	cmp	r3, #31
	bhi	.L54
	add	r1, r4, #8
	rsb	r2, r3, #32
	add	r1, r1, r3
	mov	r0, r5
	bl	onewire_slave_send
.L54:
	movs	r0, #0
.L58:
	add	sp, sp, #12
	@ sp needed
	pop	{r4, r5, pc}
.L51:
	ldrb	r3, [r1, #44]	@ zero_extendqisi2
	cmp	r3, #0
	bne	.L54
	movs	r0, #1
	strb	r0, [r1, #44]
	b	.L58
	.size	dallas_ds1971_command_callback, .-dallas_ds1971_command_callback
	.global	ibutton_protocol_ds1971
	.section	.rodata.str1.1,"aMS",%progbits,1
.LC4:
	.ascii	"Dallas\000"
.LC5:
	.ascii	"DS1971\000"
	.section	.rodata.ibutton_protocol_ds1971,"a"
	.align	2
	.type	ibutton_protocol_ds1971, %object
	.size	ibutton_protocol_ds1971, 72
ibutton_protocol_ds1971:
	.byte	20
	.space	3
	.word	7
	.word	48
	.word	.LC4
	.word	.LC5
	.word	dallas_ds1971_read
	.word	dallas_ds1971_write_id
	.word	dallas_ds1971_write_copy
	.word	dallas_ds1971_emulate
	.word	dallas_ds1971_save
	.word	dallas_ds1971_load
	.word	dallas_ds1971_render_uid
	.word	dallas_ds1971_render_data
	.word	dallas_ds1971_render_brief_data
	.word	dallas_ds1971_render_error
	.word	dallas_ds1971_is_data_valid
	.word	dallas_ds1971_get_editable_data
	.word	dallas_ds1971_apply_edits
