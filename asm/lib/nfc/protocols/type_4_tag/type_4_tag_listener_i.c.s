@ Main firmware build of lib/nfc/protocols/type_4_tag/type_4_tag_listener_i.c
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
	.file	"type_4_tag_listener_i.c"
	.text
	.section	.text.type_4_tag_listener_iso_select,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	type_4_tag_listener_iso_select, %function
type_4_tag_listener_iso_select:
	@ args = 8, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, r6, r7, lr}
	cmp	r1, #4
	ldr	r6, [sp, #24]
	mov	r4, r0
	mov	r5, r3
	bne	.L2
	cmp	r3, #7
	ldr	r7, [r0, #12]
	bne	.L3
	ldr	r0, .L16
	mov	r2, r3
	mov	r1, r6
	bl	memcmp
	cbnz	r0, .L4
	movs	r3, #1
	strb	r3, [r4, #8]
	movs	r2, #2
.L12:
	ldr	r1, .L16+4
	mov	r0, r7
.L13:
	bl	bit_buffer_append_bytes
	movs	r0, #0
.L6:
	pop	{r3, r4, r5, r6, r7, pc}
.L4:
	ldr	r0, .L16+8
	mov	r2, r5
	mov	r1, r6
	bl	memcmp
	cbnz	r0, .L3
	movs	r2, #2
	strb	r2, [r4, #8]
	b	.L12
.L2:
	cbnz	r1, .L3
	cmp	r3, #2
	bne	.L3
	mov	r1, r3
	mov	r0, r6
	bl	bit_lib_bytes_to_num_be
	uxth	r3, r0
	cmp	r3, #16128
	bne	.L7
	movs	r3, #1
	ldr	r1, .L16+4
	ldr	r0, [r4, #12]
	strb	r3, [r4, #8]
	mov	r2, r5
	b	.L13
.L7:
	movw	r2, #57616
	cmp	r3, r2
	ldr	r0, [r4, #12]
	bne	.L8
	strb	r5, [r4, #8]
.L14:
	ldr	r1, .L16+4
	movs	r2, #2
	b	.L13
.L8:
	ldrb	r2, [r4, #8]	@ zero_extendqisi2
	cmp	r2, #1
	bls	.L3
	movw	r2, #57603
	cmp	r3, r2
	bne	.L9
	movs	r3, #3
.L15:
	strb	r3, [r4, #8]
	b	.L14
.L9:
	ldr	r2, [r4, #4]
	ldrb	r1, [r2, #8]	@ zero_extendqisi2
	cbz	r1, .L11
	ldrh	r2, [r2, #22]
.L10:
	cmp	r3, r2
	bne	.L3
	movs	r3, #4
	b	.L15
.L11:
	movw	r2, #57604
	b	.L10
.L3:
	ldr	r0, [r4, #12]
	ldr	r1, .L16+12
	movs	r2, #2
	bl	bit_buffer_append_bytes
	movs	r0, #9
	b	.L6
.L17:
	.align	2
.L16:
	.word	type_4_tag_iso_mf_name
	.word	type_4_tag_success_apdu
	.word	type_4_tag_iso_df_name
	.word	type_4_tag_not_found_apdu
	.size	type_4_tag_listener_iso_select, .-type_4_tag_listener_iso_select
	.section	.text.type_4_tag_listener_iso_write,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	type_4_tag_listener_iso_write, %function
type_4_tag_listener_iso_write:
	@ args = 8, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, r6, r7, r8, r9, r10, fp, lr}
	mov	r6, r3
	lsls	r3, r1, #24
	ldr	r8, [sp, #40]
	mov	r4, r0
	bpl	.L19
	ldr	r1, .L39
	movs	r2, #2
.L38:
	ldr	r0, [r4, #12]
	bl	bit_buffer_append_bytes
	movs	r7, #9
	b	.L22
.L19:
	ldrb	r7, [r0, #8]	@ zero_extendqisi2
	cmp	r7, #3
	bne	.L21
	ldr	r1, .L39
	ldr	r0, [r0, #12]
	movs	r2, #2
	bl	bit_buffer_append_bytes
	movs	r7, #5
.L22:
	mov	r0, r7
	pop	{r3, r4, r5, r6, r7, r8, r9, r10, fp, pc}
.L21:
	cmp	r7, #4
	bne	.L23
	add	r5, r2, r1, lsl #8
	ldr	r2, [r0, #4]
	ldrb	r3, [r2, #8]	@ zero_extendqisi2
	mov	r10, r5
	adds	r1, r5, r6
	cbz	r3, .L33
	ldrh	r3, [r2, #24]
	adds	r3, r3, #2
.L24:
	cmp	r1, r3
	bls	.L25
	ldr	r1, .L39+4
	ldr	r0, [r4, #12]
	movs	r2, #2
	bl	bit_buffer_append_bytes
	b	.L22
.L33:
	mov	r3, #2048
	b	.L24
.L25:
	ldr	r0, [r2, #28]
	bl	simple_array_get_count
	cmp	r5, #1
	mov	r7, r0
	bgt	.L26
	rsb	r5, r5, #2
	uxtb	r5, r5
	mov	r0, r8
	mov	r1, r5
	bl	bit_lib_bytes_to_num_be
	add	r8, r8, #2
	subs	r6, r6, r5
	mov	r10, #2
.L26:
	sub	r10, r10, #2
	add	r9, r6, r10
	cmp	r9, r0
	it	cc
	movcc	r9, r0
	cmp	r7, r9
	beq	.L27
	ldr	r0, .L39+8
	bl	simple_array_alloc
	mov	r5, r0
	cmp	r9, #0
	bne	.L28
	ldr	r3, [r4, #4]
	mov	r1, r0
	ldr	r0, [r3, #28]
	bl	simple_array_copy
	mov	r0, r5
	bl	simple_array_free
.L29:
	ldr	r1, .L39+12
	ldr	r0, [r4, #12]
	movs	r2, #2
	bl	bit_buffer_append_bytes
	movs	r7, #0
	b	.L22
.L28:
	mov	r1, r9
	bl	simple_array_init
	cbz	r7, .L30
	mov	r0, r5
	bl	simple_array_get_data
	ldr	r3, [r4, #4]
	mov	fp, r0
	ldr	r0, [r3, #28]
	bl	simple_array_get_data
	cmp	r7, r9
	mov	r1, r0
	mov	r2, r7
	mov	r0, fp
	it	cs
	movcs	r2, r9
	bl	memcpy
.L30:
	ldr	r3, [r4, #4]
	mov	r1, r5
	ldr	r0, [r3, #28]
	bl	simple_array_copy
	mov	r0, r5
	bl	simple_array_free
.L31:
	cmp	r6, #0
	beq	.L29
	ldr	r3, [r4, #4]
	ldr	r0, [r3, #28]
	bl	simple_array_get_data
	mov	r2, r6
	mov	r1, r8
	add	r0, r0, r10
	bl	memcpy
	b	.L29
.L27:
	cmp	r7, #0
	bne	.L31
	b	.L29
.L23:
	ldr	r1, .L39+16
	movs	r2, #2
	b	.L38
.L40:
	.align	2
.L39:
	.word	type_4_tag_no_support_apdu
	.word	type_4_tag_offset_error_apdu
	.word	simple_array_config_uint8_t
	.word	type_4_tag_success_apdu
	.word	type_4_tag_not_found_apdu
	.size	type_4_tag_listener_iso_write, .-type_4_tag_listener_iso_write
	.section	.text.type_4_tag_listener_iso_read,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	type_4_tag_listener_iso_read, %function
type_4_tag_listener_iso_read:
	@ args = 8, pretend = 0, frame = 16
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r2, r3, r4, r5, r6, r7, r8, lr}
	lsls	r3, r1, #24
	ldr	r7, [sp, #44]
	mov	r4, r0
	bpl	.L42
	ldr	r1, .L57
	movs	r2, #2
.L55:
	ldr	r0, [r4, #12]
	bl	bit_buffer_append_bytes
	movs	r6, #9
	b	.L47
.L42:
	ldrb	r6, [r0, #8]	@ zero_extendqisi2
	cmp	r6, #3
	add	r5, r2, r1, lsl #8
	bne	.L44
	cmp	r5, #14
	ble	.L45
	ldr	r1, .L57+4
	ldr	r0, [r0, #12]
	movs	r2, #2
	bl	bit_buffer_append_bytes
	movs	r6, #4
.L47:
	mov	r0, r6
	add	sp, sp, #16
	@ sp needed
	pop	{r4, r5, r6, r7, r8, pc}
.L45:
	movs	r2, #15
	mov	r1, sp
	ldr	r0, [r0, #4]
	bl	type_4_tag_cc_dump
	rsb	r2, r5, #15
	cmp	r2, r7
	it	cs
	movcs	r2, r7
	add	r1, sp, r5
.L56:
	ldr	r0, [r4, #12]
	bl	bit_buffer_append_bytes
.L54:
	ldr	r1, .L57+8
	ldr	r0, [r4, #12]
	movs	r2, #2
	bl	bit_buffer_append_bytes
	movs	r6, #0
	b	.L47
.L44:
	cmp	r6, #4
	bne	.L48
	ldr	r3, [r0, #4]
	ldr	r0, [r3, #28]
	bl	simple_array_get_count
	cmp	r5, #1
	mov	r8, r0
	ble	.L49
	subs	r5, r5, #2
	cmp	r0, r5
	bls	.L50
.L51:
	ldr	r3, [r4, #4]
	ldr	r0, [r3, #28]
	bl	simple_array_cget_data
	sub	r2, r8, r5
	cmp	r2, r7
	it	cs
	movcs	r2, r7
	adds	r1, r0, r5
	b	.L56
.L49:
	rsb	r6, r5, #2
	movs	r2, #2
	movs	r1, #0
	mov	r3, sp
	bl	bit_lib_num_to_bytes_be
	cmp	r6, r7
	it	cs
	movcs	r6, r7
	ldr	r0, [r4, #12]
	mov	r2, r6
	add	r1, sp, r5
	bl	bit_buffer_append_bytes
	cmp	r8, #0
	beq	.L54
	subs	r7, r7, r6
	movs	r5, #0
	b	.L51
.L50:
	ldr	r1, .L57+4
	ldr	r0, [r4, #12]
	movs	r2, #2
	bl	bit_buffer_append_bytes
	b	.L47
.L48:
	ldr	r1, .L57+12
	movs	r2, #2
	b	.L55
.L58:
	.align	2
.L57:
	.word	type_4_tag_no_support_apdu
	.word	type_4_tag_offset_error_apdu
	.word	type_4_tag_success_apdu
	.word	type_4_tag_not_found_apdu
	.size	type_4_tag_listener_iso_read, .-type_4_tag_listener_iso_read
	.section	.text.type_4_tag_listener_handle_apdu,"ax",%progbits
	.align	1
	.global	type_4_tag_listener_handle_apdu
	.syntax unified
	.thumb
	.thumb_func
	.type	type_4_tag_listener_handle_apdu, %function
type_4_tag_listener_handle_apdu:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r4, r5, r6, r7, r8, r9, r10, lr}
	mov	r5, r1
	mov	r6, r0
	ldr	r0, [r0, #12]
	bl	bit_buffer_reset
	mov	r0, r5
	bl	bit_buffer_get_size_bytes
	cmp	r0, #3
	mov	r4, r0
	bls	.L60
	mov	r0, r5
	bl	bit_buffer_get_data
	ldr	r7, .L102
	mov	r8, r0
	movs	r5, #0
	mov	r9, r7
.L64:
	movs	r2, #2
	mov	r1, r7
	mov	r0, r8
	bl	memcmp
	cbnz	r0, .L61
	add	r9, r9, r5, lsl #3
	ldr	r7, [r9, #4]
	cbnz	r7, .L97
.L62:
	ldr	r1, .L102+4
	ldr	r0, [r6, #12]
	movs	r2, #2
	bl	bit_buffer_append_bytes
	movs	r4, #9
.L65:
	ldr	r0, [r6, #12]
	bl	bit_buffer_get_size_bytes
	cmp	r0, #0
	beq	.L77
	ldr	r1, [r6, #12]
	ldr	r0, [r6]
	bl	iso14443_4a_listener_send_block
	cmp	r4, #9
	beq	.L77
	add	sp, sp, #8
	@ sp needed
	pop	{r4, r5, r6, r7, r8, r9, r10, lr}
	b	type_4_tag_process_error
.L61:
	adds	r5, r5, #1
	cmp	r5, #3
	add	r7, r7, #8
	bne	.L64
	b	.L62
.L97:
	subs	r5, r4, #4
	beq	.L78
	cmp	r5, #1
	ldrb	r10, [r8, #4]	@ zero_extendqisi2
	bne	.L67
	mov	r4, r10
	cmp	r10, #0
	bne	.L79
	mov	r5, r10
	mov	r4, #256
	mov	r9, r10
.L66:
	ldrb	r2, [r8, #3]	@ zero_extendqisi2
	ldrb	r1, [r8, #2]	@ zero_extendqisi2
	mov	r3, r5
	strd	r9, r4, [sp]
	mov	r0, r6
	blx	r7
	mov	r4, r0
	b	.L65
.L67:
	cmp	r5, #3
	bne	.L68
	cmp	r10, #0
	bne	.L69
	movs	r1, #2
	add	r0, r8, #5
	bl	bit_lib_bytes_to_num_be
	mov	r4, r0
	mov	r9, r0
	cmp	r0, #0
	bne	.L80
	mov	r5, r0
	mov	r4, #65536
	b	.L66
.L69:
	mov	r5, r10
	cmp	r5, #2
	bhi	.L70
	add	r9, r8, #5
	beq	.L83
	movs	r5, #1
.L74:
	add	r3, r8, r5
	ldrb	r4, [r3, #5]	@ zero_extendqisi2
	cmp	r4, #0
	it	eq
	moveq	r4, #256
	b	.L66
.L68:
	add	r9, r8, #5
	cmp	r10, #0
	bne	.L72
	movs	r1, #2
	mov	r0, r9
	bl	bit_lib_bytes_to_num_be
	mov	r5, r0
	cbz	r0, .L70
	subs	r4, r4, #7
	cmp	r0, r4
	bhi	.L70
	add	r9, r8, #7
	bne	.L99
	mov	r4, r10
	b	.L66
.L72:
	subs	r4, r4, #5
	cmp	r10, r4
	mov	r5, r10
	bhi	.L70
	bne	.L100
.L83:
	mov	r4, r0
	b	.L66
.L100:
	subs	r4, r4, r5
	cmp	r4, #1
	beq	.L74
.L70:
	ldr	r1, .L102+8
	ldr	r0, [r6, #12]
	movs	r2, #2
	bl	bit_buffer_append_bytes
.L60:
	movs	r4, #4
	b	.L65
.L99:
	subs	r4, r4, r0
	cmp	r4, #2
	bne	.L70
	movs	r1, #2
	add	r0, r9, r5
	bl	bit_lib_bytes_to_num_be
	subs	r4, r0, #0
	it	eq
	moveq	r4, #65536
	b	.L66
.L78:
	mov	r4, r5
	mov	r9, r5
	b	.L66
.L79:
	mov	r9, r0
.L101:
	mov	r5, r9
	b	.L66
.L80:
	mov	r9, r10
	b	.L101
.L77:
	mov	r0, r4
	add	sp, sp, #8
	@ sp needed
	pop	{r4, r5, r6, r7, r8, r9, r10, pc}
.L103:
	.align	2
.L102:
	.word	type_4_tag_listener_commands
	.word	type_4_tag_no_cmd_apdu
	.word	type_4_tag_bad_params_apdu
	.size	type_4_tag_listener_handle_apdu, .-type_4_tag_listener_handle_apdu
	.section	.rodata.type_4_tag_listener_commands,"a"
	.align	2
	.type	type_4_tag_listener_commands, %object
	.size	type_4_tag_listener_commands, 24
type_4_tag_listener_commands:
	.ascii	"\000\244"
	.space	2
	.word	type_4_tag_listener_iso_select
	.ascii	"\000\260"
	.space	2
	.word	type_4_tag_listener_iso_read
	.ascii	"\000\326"
	.space	2
	.word	type_4_tag_listener_iso_write
	.section	.rodata.type_4_tag_no_cmd_apdu,"a"
	.type	type_4_tag_no_cmd_apdu, %object
	.size	type_4_tag_no_cmd_apdu, 2
type_4_tag_no_cmd_apdu:
	.ascii	"h\000"
	.section	.rodata.type_4_tag_bad_params_apdu,"a"
	.type	type_4_tag_bad_params_apdu, %object
	.size	type_4_tag_bad_params_apdu, 2
type_4_tag_bad_params_apdu:
	.ascii	"j\206"
	.section	.rodata.type_4_tag_no_support_apdu,"a"
	.type	type_4_tag_no_support_apdu, %object
	.size	type_4_tag_no_support_apdu, 2
type_4_tag_no_support_apdu:
	.ascii	"j\201"
	.section	.rodata.type_4_tag_not_found_apdu,"a"
	.type	type_4_tag_not_found_apdu, %object
	.size	type_4_tag_not_found_apdu, 2
type_4_tag_not_found_apdu:
	.ascii	"j\202"
	.section	.rodata.type_4_tag_offset_error_apdu,"a"
	.type	type_4_tag_offset_error_apdu, %object
	.size	type_4_tag_offset_error_apdu, 2
type_4_tag_offset_error_apdu:
	.ascii	"k\000"
	.section	.rodata.type_4_tag_success_apdu,"a"
	.type	type_4_tag_success_apdu, %object
	.size	type_4_tag_success_apdu, 2
type_4_tag_success_apdu:
	.ascii	"\220\000"
