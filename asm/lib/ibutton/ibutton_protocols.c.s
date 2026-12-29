@ Main firmware build of lib/ibutton/ibutton_protocols.c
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
	.file	"ibutton_protocols.c"
	.text
	.section	.text.ibutton_protocols_get_group_by_id,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	ibutton_protocols_get_group_by_id, %function
ibutton_protocols_get_group_by_id:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, lr}
	ldr	r4, .L5
	ldr	r3, [r4]
	ldr	r5, [r3]
	cmp	r1, r5
	blt	.L3
	ldr	r3, [r4, #4]
	ldr	r4, [r3]
	subs	r1, r1, r5
	cmp	r1, r4
	blt	.L4
	mov	ip, #0
	.syntax unified
	sukima19:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L3:
	movs	r4, #0
.L2:
	str	r3, [r2]
	ldr	r3, [r0]
	ldr	r3, [r3, r4, lsl #2]
	strd	r3, r1, [r2, #4]
	pop	{r3, r4, r5, pc}
.L4:
	movs	r4, #1
	b	.L2
.L6:
	.align	2
.L5:
	.word	ibutton_protocol_groups
	.size	ibutton_protocols_get_group_by_id, .-ibutton_protocols_get_group_by_id
	.section	.text.ibutton_protocols_alloc,"ax",%progbits
	.align	1
	.global	ibutton_protocols_alloc
	.syntax unified
	.thumb
	.thumb_func
	.type	ibutton_protocols_alloc, %function
ibutton_protocols_alloc:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, lr}
	movs	r0, #4
	bl	malloc
	ldr	r6, .L8
	mov	r4, r0
	movs	r0, #8
	bl	malloc
	ldr	r3, [r6]
	str	r0, [r4]
	ldr	r3, [r3, #4]
	mov	r5, r0
	blx	r3
	ldr	r3, [r6, #4]
	str	r0, [r5]
	ldr	r3, [r3, #4]
	ldr	r5, [r4]
	blx	r3
	str	r0, [r5, #4]
	mov	r0, r4
	pop	{r4, r5, r6, pc}
.L9:
	.align	2
.L8:
	.word	ibutton_protocol_groups
	.size	ibutton_protocols_alloc, .-ibutton_protocols_alloc
	.section	.text.ibutton_protocols_free,"ax",%progbits
	.align	1
	.global	ibutton_protocols_free
	.syntax unified
	.thumb
	.thumb_func
	.type	ibutton_protocols_free, %function
ibutton_protocols_free:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, lr}
	mov	r4, r0
	cbz	r0, .L11
	ldr	r5, .L12
	ldr	r2, [r0]
	ldr	r3, [r5]
	ldr	r0, [r2]
	ldr	r3, [r3, #8]
	blx	r3
	ldr	r2, [r4]
	ldr	r3, [r5, #4]
	ldr	r0, [r2, #4]
	ldr	r3, [r3, #8]
	blx	r3
	ldr	r0, [r4]
	bl	free
	mov	r0, r4
	pop	{r3, r4, r5, lr}
	b	free
.L11:
	mov	ip, #2
	.syntax unified
	sukima112:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L13:
	.align	2
.L12:
	.word	ibutton_protocol_groups
	.size	ibutton_protocols_free, .-ibutton_protocols_free
	.section	.text.ibutton_protocols_get_protocol_count,"ax",%progbits
	.align	1
	.global	ibutton_protocols_get_protocol_count
	.syntax unified
	.thumb
	.thumb_func
	.type	ibutton_protocols_get_protocol_count, %function
ibutton_protocols_get_protocol_count:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	ldr	r3, .L15
	ldrd	r2, r3, [r3]
	ldr	r0, [r2]
	ldr	r3, [r3]
	add	r0, r0, r3
	bx	lr
.L16:
	.align	2
.L15:
	.word	ibutton_protocol_groups
	.size	ibutton_protocols_get_protocol_count, .-ibutton_protocols_get_protocol_count
	.section	.text.ibutton_protocols_get_id_by_name,"ax",%progbits
	.align	1
	.global	ibutton_protocols_get_id_by_name
	.syntax unified
	.thumb
	.thumb_func
	.type	ibutton_protocols_get_id_by_name, %function
ibutton_protocols_get_id_by_name:
	@ args = 0, pretend = 0, frame = 8
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r2, r4, r5, r6, r7, lr}
	mov	r5, r1
	mov	r6, r0
	cbnz	r0, .L18
.L24:
	mov	ip, #2
	.syntax unified
	sukima155:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L18:
	cmp	r1, #0
	beq	.L24
	ldr	r7, .L25
	ldr	r0, [r0]
	ldr	r4, [r7]
	ldr	r0, [r0]
	ldr	r3, [r4, #16]
	mov	r2, r1
	add	r1, sp, #4
	blx	r3
	cbnz	r0, .L22
	ldr	r0, [r6]
	ldr	r3, [r7, #4]
	ldr	r0, [r0, #4]
	ldr	r3, [r3, #16]
	ldr	r4, [r4]
	mov	r2, r5
	add	r1, sp, #4
	blx	r3
	cbz	r0, .L23
	mov	r0, r4
.L20:
	ldr	r3, [sp, #4]
	add	r0, r0, r3
.L17:
	add	sp, sp, #12
	@ sp needed
	pop	{r4, r5, r6, r7, pc}
.L22:
	movs	r0, #0
	b	.L20
.L23:
	mov	r0, #-1
	b	.L17
.L26:
	.align	2
.L25:
	.word	ibutton_protocol_groups
	.size	ibutton_protocols_get_id_by_name, .-ibutton_protocols_get_id_by_name
	.section	.text.ibutton_protocols_get_features,"ax",%progbits
	.align	1
	.global	ibutton_protocols_get_features
	.syntax unified
	.thumb
	.thumb_func
	.type	ibutton_protocols_get_features, %function
ibutton_protocols_get_features:
	@ args = 0, pretend = 0, frame = 16
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r2, r3, r4, lr}
	cbnz	r0, .L28
	mov	ip, #2
	.syntax unified
	sukima229:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L28:
	add	r2, sp, #4
	bl	ibutton_protocols_get_group_by_id
	ldr	r3, [sp, #4]
	ldrd	r0, r1, [sp, #8]
	ldr	r3, [r3, #20]
	add	sp, sp, #20
	@ sp needed
	ldr	lr, [sp], #4
	bx	r3
	.size	ibutton_protocols_get_features, .-ibutton_protocols_get_features
	.section	.text.ibutton_protocols_get_max_data_size,"ax",%progbits
	.align	1
	.global	ibutton_protocols_get_max_data_size
	.syntax unified
	.thumb
	.thumb_func
	.type	ibutton_protocols_get_max_data_size, %function
ibutton_protocols_get_max_data_size:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, lr}
	mov	r5, r0
	cbnz	r0, .L32
	mov	ip, #2
	.syntax unified
	sukima258:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L32:
	ldr	r6, .L33
	ldr	r2, [r0]
	ldr	r3, [r6]
	ldr	r0, [r2]
	ldr	r3, [r3, #12]
	blx	r3
	ldr	r2, [r5]
	ldr	r3, [r6, #4]
	mov	r4, r0
	ldr	r3, [r3, #12]
	ldr	r0, [r2, #4]
	blx	r3
	cmp	r0, r4
	it	cc
	movcc	r0, r4
	pop	{r4, r5, r6, pc}
.L34:
	.align	2
.L33:
	.word	ibutton_protocol_groups
	.size	ibutton_protocols_get_max_data_size, .-ibutton_protocols_get_max_data_size
	.section	.text.ibutton_protocols_get_manufacturer,"ax",%progbits
	.align	1
	.global	ibutton_protocols_get_manufacturer
	.syntax unified
	.thumb
	.thumb_func
	.type	ibutton_protocols_get_manufacturer, %function
ibutton_protocols_get_manufacturer:
	@ args = 0, pretend = 0, frame = 16
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r2, r3, r4, lr}
	cbnz	r0, .L36
	mov	ip, #2
	.syntax unified
	sukima299:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L36:
	add	r2, sp, #4
	bl	ibutton_protocols_get_group_by_id
	ldr	r3, [sp, #4]
	ldrd	r0, r1, [sp, #8]
	ldr	r3, [r3, #24]
	add	sp, sp, #20
	@ sp needed
	ldr	lr, [sp], #4
	bx	r3
	.size	ibutton_protocols_get_manufacturer, .-ibutton_protocols_get_manufacturer
	.section	.text.ibutton_protocols_get_name,"ax",%progbits
	.align	1
	.global	ibutton_protocols_get_name
	.syntax unified
	.thumb
	.thumb_func
	.type	ibutton_protocols_get_name, %function
ibutton_protocols_get_name:
	@ args = 0, pretend = 0, frame = 16
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r2, r3, r4, lr}
	cbnz	r0, .L38
	mov	ip, #2
	.syntax unified
	sukima328:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L38:
	add	r2, sp, #4
	bl	ibutton_protocols_get_group_by_id
	ldr	r3, [sp, #4]
	ldrd	r0, r1, [sp, #8]
	ldr	r3, [r3, #28]
	add	sp, sp, #20
	@ sp needed
	ldr	lr, [sp], #4
	bx	r3
	.size	ibutton_protocols_get_name, .-ibutton_protocols_get_name
	.section	.text.ibutton_protocols_read,"ax",%progbits
	.align	1
	.global	ibutton_protocols_read
	.syntax unified
	.thumb
	.thumb_func
	.type	ibutton_protocols_read, %function
ibutton_protocols_read:
	@ args = 0, pretend = 0, frame = 8
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r4, r5, r6, r7, r8, lr}
	mov	r4, r1
	mov	r5, r0
	cbnz	r0, .L40
.L48:
	mov	ip, #2
	.syntax unified
	sukima359:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L40:
	cmp	r1, #0
	beq	.L48
	mov	r3, #-1
	mov	r0, r1
	str	r3, [sp, #4]
	bl	ibutton_key_get_protocol_data
	ldr	r8, .L49
	mov	r7, r0
	ldr	r6, [r8]
	ldr	r0, [r5]
	ldr	r3, [r6, #32]
	ldr	r0, [r0]
	add	r2, sp, #4
	mov	r1, r7
	blx	r3
	cbnz	r0, .L44
	ldr	r0, [r5]
	ldr	r3, [r8, #4]
	ldr	r0, [r0, #4]
	ldr	r3, [r3, #32]
	ldr	r6, [r6]
	add	r2, sp, #4
	mov	r1, r7
	blx	r3
	cbz	r0, .L43
	mov	r3, r6
.L42:
	ldr	r2, [sp, #4]
	add	r2, r2, r3
	str	r2, [sp, #4]
.L43:
	mov	r0, r4
	ldr	r1, [sp, #4]
	bl	ibutton_key_set_protocol_id
	ldr	r0, [sp, #4]
	adds	r0, r0, #1
	it	ne
	movne	r0, #1
	add	sp, sp, #8
	@ sp needed
	pop	{r4, r5, r6, r7, r8, pc}
.L44:
	movs	r3, #0
	b	.L42
.L50:
	.align	2
.L49:
	.word	ibutton_protocol_groups
	.size	ibutton_protocols_read, .-ibutton_protocols_read
	.section	.text.ibutton_protocols_write_id,"ax",%progbits
	.align	1
	.global	ibutton_protocols_write_id
	.syntax unified
	.thumb
	.thumb_func
	.type	ibutton_protocols_write_id, %function
ibutton_protocols_write_id:
	@ args = 0, pretend = 0, frame = 16
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r2, r3, r4, r5, r6, lr}
	mov	r4, r1
	mov	r5, r0
	cbnz	r0, .L52
.L54:
	mov	ip, #2
	.syntax unified
	sukima445:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L52:
	cmp	r1, #0
	beq	.L54
	mov	r0, r1
	bl	ibutton_key_get_protocol_id
	mov	r6, r0
	mov	r0, r4
	bl	ibutton_key_get_protocol_data
	add	r2, sp, #4
	mov	r4, r0
	mov	r1, r6
	mov	r0, r5
	bl	ibutton_protocols_get_group_by_id
	ldr	r3, [sp, #4]
	ldr	r2, [sp, #12]
	ldr	r3, [r3, #36]
	ldr	r0, [sp, #8]
	mov	r1, r4
	add	sp, sp, #16
	@ sp needed
	pop	{r4, r5, r6, lr}
	bx	r3
	.size	ibutton_protocols_write_id, .-ibutton_protocols_write_id
	.section	.text.ibutton_protocols_write_copy,"ax",%progbits
	.align	1
	.global	ibutton_protocols_write_copy
	.syntax unified
	.thumb
	.thumb_func
	.type	ibutton_protocols_write_copy, %function
ibutton_protocols_write_copy:
	@ args = 0, pretend = 0, frame = 16
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r2, r3, r4, r5, r6, lr}
	mov	r4, r1
	mov	r5, r0
	cbnz	r0, .L56
.L58:
	mov	ip, #2
	.syntax unified
	sukima489:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L56:
	cmp	r1, #0
	beq	.L58
	mov	r0, r1
	bl	ibutton_key_get_protocol_id
	mov	r6, r0
	mov	r0, r4
	bl	ibutton_key_get_protocol_data
	add	r2, sp, #4
	mov	r4, r0
	mov	r1, r6
	mov	r0, r5
	bl	ibutton_protocols_get_group_by_id
	ldr	r3, [sp, #4]
	ldr	r2, [sp, #12]
	ldr	r3, [r3, #40]
	ldr	r0, [sp, #8]
	mov	r1, r4
	add	sp, sp, #16
	@ sp needed
	pop	{r4, r5, r6, lr}
	bx	r3
	.size	ibutton_protocols_write_copy, .-ibutton_protocols_write_copy
	.section	.text.ibutton_protocols_emulate_start,"ax",%progbits
	.align	1
	.global	ibutton_protocols_emulate_start
	.syntax unified
	.thumb
	.thumb_func
	.type	ibutton_protocols_emulate_start, %function
ibutton_protocols_emulate_start:
	@ args = 0, pretend = 0, frame = 16
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r2, r3, r4, r5, r6, lr}
	mov	r4, r1
	mov	r5, r0
	cbnz	r0, .L60
.L62:
	mov	ip, #2
	.syntax unified
	sukima533:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L60:
	cmp	r1, #0
	beq	.L62
	mov	r0, r1
	bl	ibutton_key_get_protocol_id
	mov	r6, r0
	mov	r0, r4
	bl	ibutton_key_get_protocol_data
	add	r2, sp, #4
	mov	r4, r0
	mov	r1, r6
	mov	r0, r5
	bl	ibutton_protocols_get_group_by_id
	ldr	r3, [sp, #4]
	ldr	r2, [sp, #12]
	ldr	r3, [r3, #44]
	ldr	r0, [sp, #8]
	mov	r1, r4
	add	sp, sp, #16
	@ sp needed
	pop	{r4, r5, r6, lr}
	bx	r3	@ indirect register sibling call
	.size	ibutton_protocols_emulate_start, .-ibutton_protocols_emulate_start
	.section	.text.ibutton_protocols_emulate_stop,"ax",%progbits
	.align	1
	.global	ibutton_protocols_emulate_stop
	.syntax unified
	.thumb
	.thumb_func
	.type	ibutton_protocols_emulate_stop, %function
ibutton_protocols_emulate_stop:
	@ args = 0, pretend = 0, frame = 16
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r2, r3, r4, r5, r6, lr}
	mov	r4, r1
	mov	r5, r0
	cbnz	r0, .L64
.L66:
	mov	ip, #2
	.syntax unified
	sukima577:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L64:
	cmp	r1, #0
	beq	.L66
	mov	r0, r1
	bl	ibutton_key_get_protocol_id
	mov	r6, r0
	mov	r0, r4
	bl	ibutton_key_get_protocol_data
	add	r2, sp, #4
	mov	r4, r0
	mov	r1, r6
	mov	r0, r5
	bl	ibutton_protocols_get_group_by_id
	ldr	r3, [sp, #4]
	ldr	r2, [sp, #12]
	ldr	r3, [r3, #48]
	ldr	r0, [sp, #8]
	mov	r1, r4
	add	sp, sp, #16
	@ sp needed
	pop	{r4, r5, r6, lr}
	bx	r3	@ indirect register sibling call
	.size	ibutton_protocols_emulate_stop, .-ibutton_protocols_emulate_stop
	.section	.rodata.ibutton_protocols_save.str1.1,"aMS",%progbits,1
.LC0:
	.ascii	"storage\000"
.LC1:
	.ascii	"Flipper iButton key\000"
.LC2:
	.ascii	"Protocol\000"
	.section	.text.ibutton_protocols_save,"ax",%progbits
	.align	1
	.global	ibutton_protocols_save
	.syntax unified
	.thumb
	.thumb_func
	.type	ibutton_protocols_save, %function
ibutton_protocols_save:
	@ args = 0, pretend = 0, frame = 16
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, r8, r9, lr}
	mov	r4, r1
	sub	sp, sp, #20
	mov	r7, r2
	mov	r5, r0
	cbnz	r0, .L68
.L83:
	mov	ip, #2
	.syntax unified
	sukima623:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L68:
	cmp	r1, #0
	beq	.L83
	cmp	r2, #0
	beq	.L83
	mov	r0, r1
	bl	ibutton_key_get_protocol_id
	mov	r6, r0
	mov	r0, r4
	bl	ibutton_key_get_protocol_data
	mov	r8, r0
	ldr	r0, .L84
	bl	furi_record_open
	bl	flipper_format_buffered_file_alloc
	mov	r1, r6
	mov	r4, r0
	mov	r0, r5
	bl	ibutton_protocols_get_name
	mov	r1, r7
	mov	r9, r0
	mov	r0, r4
	bl	flipper_format_buffered_file_open_always
	cbz	r0, .L71
	ldr	r1, .L84+4
	movs	r2, #2
	mov	r0, r4
	bl	flipper_format_write_header_cstr
	cbz	r0, .L71
	ldr	r1, .L84+8
	mov	r2, r9
	mov	r0, r4
	bl	flipper_format_write_string_cstr
	cbz	r0, .L71
	mov	r0, r5
	add	r2, sp, #4
	mov	r1, r6
	bl	ibutton_protocols_get_group_by_id
	ldr	r3, [sp, #4]
	ldr	r2, [sp, #12]
	ldr	r5, [r3, #52]
	ldr	r0, [sp, #8]
	mov	r3, r4
	mov	r1, r8
	blx	r5
	mov	r5, r0
	cbnz	r0, .L72
.L71:
	movs	r5, #0
.L72:
	mov	r0, r4
	bl	flipper_format_free
	ldr	r0, .L84
	bl	furi_record_close
	mov	r0, r5
	add	sp, sp, #20
	@ sp needed
	pop	{r4, r5, r6, r7, r8, r9, pc}
.L85:
	.align	2
.L84:
	.word	.LC0
	.word	.LC1
	.word	.LC2
	.size	ibutton_protocols_save, .-ibutton_protocols_save
	.section	.rodata.ibutton_protocols_load.str1.1,"aMS",%progbits,1
.LC3:
	.ascii	"Key type\000"
	.section	.text.ibutton_protocols_load,"ax",%progbits
	.align	1
	.global	ibutton_protocols_load
	.syntax unified
	.thumb
	.thumb_func
	.type	ibutton_protocols_load, %function
ibutton_protocols_load:
	@ args = 0, pretend = 0, frame = 16
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, r8, r9, lr}
	mov	r7, r1
	sub	sp, sp, #28
	mov	r8, r2
	mov	r6, r0
	cbnz	r0, .L87
.L108:
	mov	ip, #2
	.syntax unified
	sukima726:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L87:
	cmp	r1, #0
	beq	.L108
	cmp	r2, #0
	beq	.L108
	mov	r0, r1
	bl	ibutton_key_get_protocol_data
	mov	r9, r0
	ldr	r0, .L109
	bl	furi_record_open
	bl	flipper_format_buffered_file_alloc
	mov	r5, r0
	bl	furi_string_alloc
	mov	r1, r8
	mov	r4, r0
	mov	r0, r5
	bl	flipper_format_buffered_file_open_existing
	cbz	r0, .L90
	add	r2, sp, #8
	mov	r1, r4
	mov	r0, r5
	bl	flipper_format_read_header
	cbz	r0, .L90
	ldr	r1, .L109+4
	mov	r0, r4
	bl	furi_string_equal_str
	cbz	r0, .L90
	ldr	r3, [sp, #8]
	cmp	r3, #1
	bne	.L91
	ldr	r1, .L109+8
	mov	r2, r4
.L106:
	mov	r0, r5
	bl	flipper_format_read_string
	cbz	r0, .L90
	mov	r0, r4
	bl	furi_string_get_cstr
	mov	r1, r0
	mov	r0, r6
	bl	ibutton_protocols_get_id_by_name
	mov	r1, r0
	mov	r8, r0
	mov	r0, r7
	bl	ibutton_key_set_protocol_id
	mov	r0, r6
	add	r2, sp, #12
	mov	r1, r8
	bl	ibutton_protocols_get_group_by_id
	ldr	r3, [sp, #12]
	str	r5, [sp]
	ldr	r6, [r3, #56]
	ldr	r2, [sp, #20]
	ldr	r3, [sp, #8]
	ldr	r0, [sp, #16]
	mov	r1, r9
	blx	r6
	mov	r6, r0
	cbnz	r0, .L92
.L90:
	movs	r6, #0
.L92:
	mov	r0, r5
	bl	flipper_format_free
	mov	r0, r4
	bl	furi_string_free
	ldr	r0, .L109
	bl	furi_record_close
	mov	r0, r6
	add	sp, sp, #28
	@ sp needed
	pop	{r4, r5, r6, r7, r8, r9, pc}
.L91:
	cmp	r3, #2
	bne	.L90
	ldr	r1, .L109+12
	mov	r2, r4
	b	.L106
.L110:
	.align	2
.L109:
	.word	.LC0
	.word	.LC1
	.word	.LC3
	.word	.LC2
	.size	ibutton_protocols_load, .-ibutton_protocols_load
	.section	.text.ibutton_protocols_render_uid,"ax",%progbits
	.align	1
	.global	ibutton_protocols_render_uid
	.syntax unified
	.thumb
	.thumb_func
	.type	ibutton_protocols_render_uid, %function
ibutton_protocols_render_uid:
	@ args = 0, pretend = 0, frame = 16
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, lr}
	mov	r6, r0
	sub	sp, sp, #20
	mov	r0, r1
	mov	r4, r1
	mov	r5, r2
	bl	ibutton_key_get_protocol_id
	mov	r7, r0
	mov	r0, r4
	bl	ibutton_key_get_protocol_data
	add	r2, sp, #4
	mov	r4, r0
	mov	r1, r7
	mov	r0, r6
	bl	ibutton_protocols_get_group_by_id
	ldr	r3, [sp, #4]
	ldr	r2, [sp, #12]
	ldr	r6, [r3, #60]
	ldr	r0, [sp, #8]
	mov	r3, r5
	mov	r1, r4
	mov	ip, r6
	add	sp, sp, #20
	@ sp needed
	pop	{r4, r5, r6, r7, lr}
	bx	ip	@ indirect register sibling call
	.size	ibutton_protocols_render_uid, .-ibutton_protocols_render_uid
	.section	.text.ibutton_protocols_render_data,"ax",%progbits
	.align	1
	.global	ibutton_protocols_render_data
	.syntax unified
	.thumb
	.thumb_func
	.type	ibutton_protocols_render_data, %function
ibutton_protocols_render_data:
	@ args = 0, pretend = 0, frame = 16
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, lr}
	mov	r4, r1
	sub	sp, sp, #20
	mov	r5, r2
	mov	r6, r0
	cbnz	r0, .L113
.L117:
	mov	ip, #2
	.syntax unified
	sukima896:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L113:
	cmp	r1, #0
	beq	.L117
	cmp	r2, #0
	beq	.L117
	mov	r0, r1
	bl	ibutton_key_get_protocol_id
	mov	r7, r0
	mov	r0, r4
	bl	ibutton_key_get_protocol_data
	add	r2, sp, #4
	mov	r4, r0
	mov	r1, r7
	mov	r0, r6
	bl	ibutton_protocols_get_group_by_id
	ldr	r3, [sp, #4]
	ldr	r2, [sp, #12]
	ldr	r6, [r3, #64]
	ldr	r0, [sp, #8]
	mov	r3, r5
	mov	r1, r4
	mov	ip, r6
	add	sp, sp, #20
	@ sp needed
	pop	{r4, r5, r6, r7, lr}
	bx	ip	@ indirect register sibling call
	.size	ibutton_protocols_render_data, .-ibutton_protocols_render_data
	.section	.text.ibutton_protocols_render_brief_data,"ax",%progbits
	.align	1
	.global	ibutton_protocols_render_brief_data
	.syntax unified
	.thumb
	.thumb_func
	.type	ibutton_protocols_render_brief_data, %function
ibutton_protocols_render_brief_data:
	@ args = 0, pretend = 0, frame = 16
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, lr}
	mov	r4, r1
	sub	sp, sp, #20
	mov	r5, r2
	mov	r6, r0
	cbnz	r0, .L119
.L123:
	mov	ip, #2
	.syntax unified
	sukima947:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L119:
	cmp	r1, #0
	beq	.L123
	cmp	r2, #0
	beq	.L123
	mov	r0, r1
	bl	ibutton_key_get_protocol_id
	mov	r7, r0
	mov	r0, r4
	bl	ibutton_key_get_protocol_data
	add	r2, sp, #4
	mov	r4, r0
	mov	r1, r7
	mov	r0, r6
	bl	ibutton_protocols_get_group_by_id
	ldr	r3, [sp, #4]
	ldr	r2, [sp, #12]
	ldr	r6, [r3, #68]
	ldr	r0, [sp, #8]
	mov	r3, r5
	mov	r1, r4
	mov	ip, r6
	add	sp, sp, #20
	@ sp needed
	pop	{r4, r5, r6, r7, lr}
	bx	ip	@ indirect register sibling call
	.size	ibutton_protocols_render_brief_data, .-ibutton_protocols_render_brief_data
	.section	.text.ibutton_protocols_render_error,"ax",%progbits
	.align	1
	.global	ibutton_protocols_render_error
	.syntax unified
	.thumb
	.thumb_func
	.type	ibutton_protocols_render_error, %function
ibutton_protocols_render_error:
	@ args = 0, pretend = 0, frame = 16
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, lr}
	mov	r4, r1
	sub	sp, sp, #20
	mov	r5, r2
	mov	r6, r0
	cbnz	r0, .L125
.L129:
	mov	ip, #2
	.syntax unified
	sukima998:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L125:
	cmp	r1, #0
	beq	.L129
	cmp	r2, #0
	beq	.L129
	mov	r0, r1
	bl	ibutton_key_get_protocol_id
	mov	r7, r0
	mov	r0, r4
	bl	ibutton_key_get_protocol_data
	add	r2, sp, #4
	mov	r4, r0
	mov	r1, r7
	mov	r0, r6
	bl	ibutton_protocols_get_group_by_id
	ldr	r3, [sp, #4]
	ldr	r2, [sp, #12]
	ldr	r6, [r3, #72]
	ldr	r0, [sp, #8]
	mov	r3, r5
	mov	r1, r4
	mov	ip, r6
	add	sp, sp, #20
	@ sp needed
	pop	{r4, r5, r6, r7, lr}
	bx	ip	@ indirect register sibling call
	.size	ibutton_protocols_render_error, .-ibutton_protocols_render_error
	.section	.text.ibutton_protocols_is_valid,"ax",%progbits
	.align	1
	.global	ibutton_protocols_is_valid
	.syntax unified
	.thumb
	.thumb_func
	.type	ibutton_protocols_is_valid, %function
ibutton_protocols_is_valid:
	@ args = 0, pretend = 0, frame = 16
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r2, r3, r4, r5, r6, lr}
	mov	r4, r1
	mov	r5, r0
	cbnz	r0, .L131
.L133:
	mov	ip, #2
	.syntax unified
	sukima1047:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L131:
	cmp	r1, #0
	beq	.L133
	mov	r0, r1
	bl	ibutton_key_get_protocol_id
	mov	r6, r0
	mov	r0, r4
	bl	ibutton_key_get_protocol_data
	add	r2, sp, #4
	mov	r4, r0
	mov	r1, r6
	mov	r0, r5
	bl	ibutton_protocols_get_group_by_id
	ldr	r3, [sp, #4]
	ldr	r2, [sp, #12]
	ldr	r3, [r3, #76]
	ldr	r0, [sp, #8]
	mov	r1, r4
	add	sp, sp, #16
	@ sp needed
	pop	{r4, r5, r6, lr}
	bx	r3
	.size	ibutton_protocols_is_valid, .-ibutton_protocols_is_valid
	.section	.text.ibutton_protocols_get_editable_data,"ax",%progbits
	.align	1
	.global	ibutton_protocols_get_editable_data
	.syntax unified
	.thumb
	.thumb_func
	.type	ibutton_protocols_get_editable_data, %function
ibutton_protocols_get_editable_data:
	@ args = 0, pretend = 0, frame = 16
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, lr}
	mov	r4, r1
	sub	sp, sp, #20
	mov	r5, r2
	mov	r6, r0
	cbnz	r0, .L135
.L139:
	mov	ip, #2
	.syntax unified
	sukima1093:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L135:
	cmp	r1, #0
	beq	.L139
	cmp	r2, #0
	beq	.L139
	mov	r0, r1
	bl	ibutton_key_get_protocol_id
	mov	r7, r0
	mov	r0, r4
	bl	ibutton_key_get_protocol_data
	add	r2, sp, #4
	mov	r4, r0
	mov	r1, r7
	mov	r0, r6
	bl	ibutton_protocols_get_group_by_id
	ldr	r3, [sp, #4]
	ldr	r2, [sp, #12]
	ldr	r6, [r3, #80]
	ldr	r0, [sp, #8]
	mov	r3, r5
	mov	r1, r4
	mov	ip, r6
	add	sp, sp, #20
	@ sp needed
	pop	{r4, r5, r6, r7, lr}
	bx	ip	@ indirect register sibling call
	.size	ibutton_protocols_get_editable_data, .-ibutton_protocols_get_editable_data
	.section	.text.ibutton_protocols_apply_edits,"ax",%progbits
	.align	1
	.global	ibutton_protocols_apply_edits
	.syntax unified
	.thumb
	.thumb_func
	.type	ibutton_protocols_apply_edits, %function
ibutton_protocols_apply_edits:
	@ args = 0, pretend = 0, frame = 16
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r2, r3, r4, r5, r6, lr}
	mov	r4, r1
	mov	r5, r0
	cbnz	r0, .L141
.L143:
	mov	ip, #2
	.syntax unified
	sukima1142:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L141:
	cmp	r1, #0
	beq	.L143
	mov	r0, r1
	bl	ibutton_key_get_protocol_id
	mov	r6, r0
	mov	r0, r4
	bl	ibutton_key_get_protocol_data
	add	r2, sp, #4
	mov	r4, r0
	mov	r1, r6
	mov	r0, r5
	bl	ibutton_protocols_get_group_by_id
	ldr	r3, [sp, #4]
	ldr	r2, [sp, #12]
	ldr	r3, [r3, #84]
	ldr	r0, [sp, #8]
	mov	r1, r4
	add	sp, sp, #16
	@ sp needed
	pop	{r4, r5, r6, lr}
	bx	r3	@ indirect register sibling call
	.size	ibutton_protocols_apply_edits, .-ibutton_protocols_apply_edits
