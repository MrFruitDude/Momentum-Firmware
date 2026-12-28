@ Main firmware build of lib/ibutton/protocols/dallas/protocol_group_dallas.c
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
	.file	"protocol_group_dallas.c"
	.text
	.section	.text.ibutton_protocol_group_dallas_get_max_data_size,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	ibutton_protocol_group_dallas_get_max_data_size, %function
ibutton_protocol_group_dallas_get_max_data_size:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	movs	r3, #0
	ldr	r2, .L4
	mov	r0, r3
.L2:
	ldr	r1, [r2], #4
	ldr	r1, [r1, #8]
	adds	r3, r3, #1
	cmp	r0, r1
	it	cc
	movcc	r0, r1
	cmp	r3, #6
	bne	.L2
	bx	lr
.L5:
	.align	2
.L4:
	.word	ibutton_protocols_dallas
	.size	ibutton_protocol_group_dallas_get_max_data_size, .-ibutton_protocol_group_dallas_get_max_data_size
	.section	.text.ibutton_protocol_group_dallas_get_features,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	ibutton_protocol_group_dallas_get_features, %function
ibutton_protocol_group_dallas_get_features:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	ldr	r3, .L7
	ldr	r3, [r3, r1, lsl #2]
	ldr	r0, [r3, #4]
	bx	lr
.L8:
	.align	2
.L7:
	.word	ibutton_protocols_dallas
	.size	ibutton_protocol_group_dallas_get_features, .-ibutton_protocol_group_dallas_get_features
	.section	.text.ibutton_protocol_group_dallas_get_manufacturer,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	ibutton_protocol_group_dallas_get_manufacturer, %function
ibutton_protocol_group_dallas_get_manufacturer:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	ldr	r3, .L10
	ldr	r3, [r3, r1, lsl #2]
	ldr	r0, [r3, #12]
	bx	lr
.L11:
	.align	2
.L10:
	.word	ibutton_protocols_dallas
	.size	ibutton_protocol_group_dallas_get_manufacturer, .-ibutton_protocol_group_dallas_get_manufacturer
	.section	.text.ibutton_protocol_group_dallas_get_name,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	ibutton_protocol_group_dallas_get_name, %function
ibutton_protocol_group_dallas_get_name:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	ldr	r3, .L13
	ldr	r3, [r3, r1, lsl #2]
	ldr	r0, [r3, #16]
	bx	lr
.L14:
	.align	2
.L13:
	.word	ibutton_protocols_dallas
	.size	ibutton_protocol_group_dallas_get_name, .-ibutton_protocol_group_dallas_get_name
	.section	.text.ibutton_protocol_group_dallas_save,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	ibutton_protocol_group_dallas_save, %function
ibutton_protocol_group_dallas_save:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	ldr	r0, .L16
	ldr	r2, [r0, r2, lsl #2]
	mov	r0, r3
	ldr	r2, [r2, #36]
	bx	r2
.L17:
	.align	2
.L16:
	.word	ibutton_protocols_dallas
	.size	ibutton_protocol_group_dallas_save, .-ibutton_protocol_group_dallas_save
	.section	.text.ibutton_protocol_group_dallas_load,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	ibutton_protocol_group_dallas_load, %function
ibutton_protocol_group_dallas_load:
	@ args = 4, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	ldr	r0, .L19
	ldr	r2, [r0, r2, lsl #2]
	push	{r4}
	ldr	r4, [r2, #40]
	ldr	r0, [sp, #4]
	mov	r2, r1
	mov	r1, r3
	mov	r3, r4
	ldr	r4, [sp], #4
	bx	r3
.L20:
	.align	2
.L19:
	.word	ibutton_protocols_dallas
	.size	ibutton_protocol_group_dallas_load, .-ibutton_protocol_group_dallas_load
	.section	.text.ibutton_protocol_group_dallas_render_uid,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	ibutton_protocol_group_dallas_render_uid, %function
ibutton_protocol_group_dallas_render_uid:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	ldr	r0, .L22
	ldr	r2, [r0, r2, lsl #2]
	mov	r0, r3
	ldr	r2, [r2, #44]
	bx	r2	@ indirect register sibling call
.L23:
	.align	2
.L22:
	.word	ibutton_protocols_dallas
	.size	ibutton_protocol_group_dallas_render_uid, .-ibutton_protocol_group_dallas_render_uid
	.section	.text.ibutton_protocol_group_dallas_render_data,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	ibutton_protocol_group_dallas_render_data, %function
ibutton_protocol_group_dallas_render_data:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	ldr	r0, .L25
	ldr	r2, [r0, r2, lsl #2]
	mov	r0, r3
	ldr	r2, [r2, #48]
	bx	r2	@ indirect register sibling call
.L26:
	.align	2
.L25:
	.word	ibutton_protocols_dallas
	.size	ibutton_protocol_group_dallas_render_data, .-ibutton_protocol_group_dallas_render_data
	.section	.text.ibutton_protocol_group_dallas_render_brief_data,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	ibutton_protocol_group_dallas_render_brief_data, %function
ibutton_protocol_group_dallas_render_brief_data:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	ldr	r0, .L28
	ldr	r2, [r0, r2, lsl #2]
	mov	r0, r3
	ldr	r2, [r2, #52]
	bx	r2	@ indirect register sibling call
.L29:
	.align	2
.L28:
	.word	ibutton_protocols_dallas
	.size	ibutton_protocol_group_dallas_render_brief_data, .-ibutton_protocol_group_dallas_render_brief_data
	.section	.text.ibutton_protocol_group_dallas_render_error,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	ibutton_protocol_group_dallas_render_error, %function
ibutton_protocol_group_dallas_render_error:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	ldr	r0, .L31
	ldr	r2, [r0, r2, lsl #2]
	mov	r0, r3
	ldr	r2, [r2, #56]
	bx	r2	@ indirect register sibling call
.L32:
	.align	2
.L31:
	.word	ibutton_protocols_dallas
	.size	ibutton_protocol_group_dallas_render_error, .-ibutton_protocol_group_dallas_render_error
	.section	.text.ibutton_protocol_group_dallas_is_valid,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	ibutton_protocol_group_dallas_is_valid, %function
ibutton_protocol_group_dallas_is_valid:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	ldr	r3, .L34
	ldr	r3, [r3, r2, lsl #2]
	mov	r0, r1
	ldr	r3, [r3, #60]
	bx	r3
.L35:
	.align	2
.L34:
	.word	ibutton_protocols_dallas
	.size	ibutton_protocol_group_dallas_is_valid, .-ibutton_protocol_group_dallas_is_valid
	.section	.text.ibutton_protocol_group_dallas_get_editable_data,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	ibutton_protocol_group_dallas_get_editable_data, %function
ibutton_protocol_group_dallas_get_editable_data:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	ldr	r0, .L37
	ldr	r2, [r0, r2, lsl #2]
	mov	r0, r3
	ldr	r2, [r2, #64]
	bx	r2	@ indirect register sibling call
.L38:
	.align	2
.L37:
	.word	ibutton_protocols_dallas
	.size	ibutton_protocol_group_dallas_get_editable_data, .-ibutton_protocol_group_dallas_get_editable_data
	.section	.text.ibutton_protocol_group_dallas_apply_edits,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	ibutton_protocol_group_dallas_apply_edits, %function
ibutton_protocol_group_dallas_apply_edits:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	ldr	r3, .L40
	ldr	r3, [r3, r2, lsl #2]
	mov	r0, r1
	ldr	r3, [r3, #68]
	bx	r3	@ indirect register sibling call
.L41:
	.align	2
.L40:
	.word	ibutton_protocols_dallas
	.size	ibutton_protocol_group_dallas_apply_edits, .-ibutton_protocol_group_dallas_apply_edits
	.section	.text.ibutton_protocol_group_dallas_emulate_stop,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	ibutton_protocol_group_dallas_emulate_stop, %function
ibutton_protocol_group_dallas_emulate_stop:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	ldr	r0, [r0, #4]
	b	onewire_slave_stop
	.size	ibutton_protocol_group_dallas_emulate_stop, .-ibutton_protocol_group_dallas_emulate_stop
	.section	.text.ibutton_protocol_group_dallas_emulate_start,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	ibutton_protocol_group_dallas_emulate_start, %function
ibutton_protocol_group_dallas_emulate_start:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	ldr	r3, .L44
	ldr	r4, [r0, #4]
	ldr	r3, [r3, r2, lsl #2]
	mov	r0, r4
	ldr	r3, [r3, #32]
	blx	r3
	mov	r0, r4
	pop	{r4, lr}
	b	onewire_slave_start
.L45:
	.align	2
.L44:
	.word	ibutton_protocols_dallas
	.size	ibutton_protocol_group_dallas_emulate_start, .-ibutton_protocol_group_dallas_emulate_start
	.section	.text.ibutton_protocol_group_dallas_write_copy,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	ibutton_protocol_group_dallas_write_copy, %function
ibutton_protocol_group_dallas_write_copy:
	@ args = 0, pretend = 0, frame = 8
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r2, r4, r5, r6, r7, lr}
	ldr	r6, [r0]
	ldr	r3, .L47
	mov	r0, r6
	ldr	r7, [r3, r2, lsl #2]
	mov	r4, r1
	mov	r5, sp
	bl	onewire_host_start
	movs	r0, #100
	bl	furi_delay_ms
	mov	r0, r5
	bl	__furi_critical_enter
	ldr	r3, [r7, #28]
	mov	r1, r4
	mov	r0, r6
	blx	r3
	mov	r4, r0
	mov	r0, r6
	bl	onewire_host_stop
	ldm	r5, {r0, r1}
	bl	__furi_critical_exit
	mov	r0, r4
	add	sp, sp, #12
	@ sp needed
	pop	{r4, r5, r6, r7, pc}
.L48:
	.align	2
.L47:
	.word	ibutton_protocols_dallas
	.size	ibutton_protocol_group_dallas_write_copy, .-ibutton_protocol_group_dallas_write_copy
	.section	.text.ibutton_protocol_group_dallas_write_id,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	ibutton_protocol_group_dallas_write_id, %function
ibutton_protocol_group_dallas_write_id:
	@ args = 0, pretend = 0, frame = 8
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r2, r4, r5, r6, r7, lr}
	ldr	r6, [r0]
	ldr	r3, .L50
	mov	r0, r6
	ldr	r7, [r3, r2, lsl #2]
	mov	r4, r1
	mov	r5, sp
	bl	onewire_host_start
	movs	r0, #100
	bl	furi_delay_ms
	mov	r0, r5
	bl	__furi_critical_enter
	ldr	r3, [r7, #24]
	mov	r1, r4
	mov	r0, r6
	blx	r3
	mov	r4, r0
	mov	r0, r6
	bl	onewire_host_stop
	ldm	r5, {r0, r1}
	bl	__furi_critical_exit
	mov	r0, r4
	add	sp, sp, #12
	@ sp needed
	pop	{r4, r5, r6, r7, pc}
.L51:
	.align	2
.L50:
	.word	ibutton_protocols_dallas
	.size	ibutton_protocol_group_dallas_write_id, .-ibutton_protocol_group_dallas_write_id
	.section	.text.ibutton_protocol_group_dallas_read,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	ibutton_protocol_group_dallas_read, %function
ibutton_protocol_group_dallas_read:
	@ args = 0, pretend = 0, frame = 16
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r2, r3, r4, r5, r6, r7, r8, lr}
	ldr	r4, [r0]
	mov	r0, r4
	mov	r7, r1
	mov	r8, r2
	add	r6, sp, #8
	bl	onewire_host_start
	movs	r0, #100
	bl	furi_delay_ms
	mov	r0, r6
	bl	__furi_critical_enter
	movs	r2, #1
	mov	r1, sp
	mov	r0, r4
	bl	onewire_host_search
	mov	r5, r0
	cbz	r0, .L53
	ldr	r2, .L60
	ldrb	r0, [sp]	@ zero_extendqisi2
	movs	r3, #0
	mov	r1, r2
.L55:
	ldr	ip, [r2], #4
	ldrb	ip, [ip]	@ zero_extendqisi2
	cmp	ip, r0
	beq	.L54
	adds	r3, r3, #1
	cmp	r3, #5
	bne	.L55
.L54:
	str	r3, [r8]
	ldr	r3, [r1, r3, lsl #2]
	mov	r0, r4
	ldr	r3, [r3, #20]
	mov	r1, r7
	blx	r3
.L53:
	mov	r0, r4
	bl	onewire_host_reset_search
	mov	r0, r4
	bl	onewire_host_stop
	ldm	r6, {r0, r1}
	bl	__furi_critical_exit
	mov	r0, r5
	add	sp, sp, #16
	@ sp needed
	pop	{r4, r5, r6, r7, r8, pc}
.L61:
	.align	2
.L60:
	.word	ibutton_protocols_dallas
	.size	ibutton_protocol_group_dallas_read, .-ibutton_protocol_group_dallas_read
	.section	.rodata.ibutton_protocol_group_dallas_get_id_by_name.str1.1,"aMS",%progbits,1
.LC0:
	.ascii	"Dallas\000"
.LC1:
	.ascii	"DSGeneric\000"
	.section	.text.ibutton_protocol_group_dallas_get_id_by_name,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	ibutton_protocol_group_dallas_get_id_by_name, %function
ibutton_protocol_group_dallas_get_id_by_name:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, r6, r7, lr}
	mov	r0, r2
	mov	r6, r1
	ldr	r1, .L74
	mov	r5, r2
	bl	strcmp
	mov	r4, r0
	cbz	r0, .L63
	ldr	r1, .L74+4
	mov	r0, r5
	bl	strcmp
	cbnz	r0, .L64
	movs	r4, #5
.L63:
	str	r4, [r6]
	movs	r0, #1
.L65:
	pop	{r3, r4, r5, r6, r7, pc}
.L64:
	ldr	r7, .L74+8
	movs	r4, #0
.L66:
	ldr	r3, [r7], #4
	mov	r1, r5
	ldr	r0, [r3, #16]
	bl	strcmp
	cmp	r0, #0
	beq	.L63
	adds	r4, r4, #1
	cmp	r4, #6
	bne	.L66
	movs	r0, #0
	b	.L65
.L75:
	.align	2
.L74:
	.word	.LC0
	.word	.LC1
	.word	ibutton_protocols_dallas
	.size	ibutton_protocol_group_dallas_get_id_by_name, .-ibutton_protocol_group_dallas_get_id_by_name
	.section	.text.ibutton_protocol_group_dallas_free,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	ibutton_protocol_group_dallas_free, %function
ibutton_protocol_group_dallas_free:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	mov	r4, r0
	ldr	r0, [r0, #4]
	bl	onewire_slave_free
	ldr	r0, [r4]
	bl	onewire_host_free
	mov	r0, r4
	pop	{r4, lr}
	b	free
	.size	ibutton_protocol_group_dallas_free, .-ibutton_protocol_group_dallas_free
	.section	.text.ibutton_protocol_group_dallas_alloc,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	ibutton_protocol_group_dallas_alloc, %function
ibutton_protocol_group_dallas_alloc:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, lr}
	movs	r0, #8
	bl	malloc
	ldr	r5, .L78
	mov	r4, r0
	mov	r0, r5
	bl	onewire_host_alloc
	str	r0, [r4]
	mov	r0, r5
	bl	onewire_slave_alloc
	str	r0, [r4, #4]
	mov	r0, r4
	pop	{r3, r4, r5, pc}
.L79:
	.align	2
.L78:
	.word	gpio_ibutton
	.size	ibutton_protocol_group_dallas_alloc, .-ibutton_protocol_group_dallas_alloc
	.global	ibutton_protocol_group_dallas
	.section	.rodata.ibutton_protocol_group_dallas,"a"
	.align	2
	.type	ibutton_protocol_group_dallas, %object
	.size	ibutton_protocol_group_dallas, 88
ibutton_protocol_group_dallas:
	.word	6
	.word	ibutton_protocol_group_dallas_alloc
	.word	ibutton_protocol_group_dallas_free
	.word	ibutton_protocol_group_dallas_get_max_data_size
	.word	ibutton_protocol_group_dallas_get_id_by_name
	.word	ibutton_protocol_group_dallas_get_features
	.word	ibutton_protocol_group_dallas_get_manufacturer
	.word	ibutton_protocol_group_dallas_get_name
	.word	ibutton_protocol_group_dallas_read
	.word	ibutton_protocol_group_dallas_write_id
	.word	ibutton_protocol_group_dallas_write_copy
	.word	ibutton_protocol_group_dallas_emulate_start
	.word	ibutton_protocol_group_dallas_emulate_stop
	.word	ibutton_protocol_group_dallas_save
	.word	ibutton_protocol_group_dallas_load
	.word	ibutton_protocol_group_dallas_render_uid
	.word	ibutton_protocol_group_dallas_render_data
	.word	ibutton_protocol_group_dallas_render_brief_data
	.word	ibutton_protocol_group_dallas_render_error
	.word	ibutton_protocol_group_dallas_is_valid
	.word	ibutton_protocol_group_dallas_get_editable_data
	.word	ibutton_protocol_group_dallas_apply_edits
