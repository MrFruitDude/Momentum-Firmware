@ Main firmware build of lib/nfc/protocols/type_4_tag/type_4_tag_i.c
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
	.file	"type_4_tag_i.c"
	.text
	.section	.text.type_4_tag_process_error,"ax",%progbits
	.align	1
	.global	type_4_tag_process_error
	.syntax unified
	.thumb
	.thumb_func
	.type	type_4_tag_process_error, %function
type_4_tag_process_error:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	cmp	r0, #4
	it	cs
	movcs	r0, #2
	bx	lr
	.size	type_4_tag_process_error, .-type_4_tag_process_error
	.section	.text.type_4_tag_cc_dump,"ax",%progbits
	.align	1
	.global	type_4_tag_cc_dump
	.syntax unified
	.thumb
	.thumb_func
	.type	type_4_tag_cc_dump, %function
type_4_tag_cc_dump:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	cmp	r2, #14
	push	{r3, r4, r5, lr}
	mov	r5, r0
	mov	r4, r1
	bhi	.L5
	mov	ip, #2
	.syntax unified
	sukima25:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L5:
	mov	r3, r1
	movs	r2, #2
	movs	r0, #15
	movs	r1, #0
	bl	bit_lib_num_to_bytes_be
	movs	r3, #32
	strb	r3, [r4, #2]
	ldrb	r3, [r5, #8]	@ zero_extendqisi2
	cbz	r3, .L12
	ldrh	r0, [r5, #18]
	cmp	r0, #246
	it	cs
	movcs	r0, #246
.L6:
	adds	r3, r4, #3
	movs	r2, #2
	movs	r1, #0
	bl	bit_lib_num_to_bytes_be
	ldrb	r3, [r5, #8]	@ zero_extendqisi2
	cbz	r3, .L13
	ldrh	r0, [r5, #20]
	cmp	r0, #246
	it	cs
	movcs	r0, #246
.L7:
	adds	r3, r4, #5
	movs	r2, #2
	movs	r1, #0
	bl	bit_lib_num_to_bytes_be
	movs	r3, #4
	strb	r3, [r4, #7]
	movs	r3, #6
	strb	r3, [r4, #8]
	ldrb	r3, [r5, #8]	@ zero_extendqisi2
	cbz	r3, .L14
	ldrh	r0, [r5, #22]
.L8:
	add	r3, r4, #9
	movs	r2, #2
	movs	r1, #0
	bl	bit_lib_num_to_bytes_be
	ldrb	r3, [r5, #8]	@ zero_extendqisi2
	cbz	r3, .L15
	ldrh	r0, [r5, #24]
	adds	r0, r0, #2
.L9:
	add	r3, r4, #11
	movs	r2, #2
	movs	r1, #0
	bl	bit_lib_num_to_bytes_be
	ldrb	r3, [r5, #8]	@ zero_extendqisi2
	cbz	r3, .L10
	ldrb	r3, [r5, #26]	@ zero_extendqisi2
	strb	r3, [r4, #13]
	ldrb	r3, [r5, #27]	@ zero_extendqisi2
.L11:
	strb	r3, [r4, #14]
	pop	{r3, r4, r5, pc}
.L12:
	movs	r0, #246
	b	.L6
.L13:
	movs	r0, #246
	b	.L7
.L14:
	movw	r0, #57604
	b	.L8
.L15:
	mov	r0, #2048
	b	.L9
.L10:
	strb	r3, [r4, #13]
	b	.L11
	.size	type_4_tag_cc_dump, .-type_4_tag_cc_dump
	.section	.rodata.type_4_tag_cc_parse.str1.1,"aMS",%progbits,1
.LC0:
	.ascii	"Unsupported T4T version\000"
.LC1:
	.ascii	"Type4Tag\000"
.LC2:
	.ascii	"No NDEF file ctrl TLV\000"
	.section	.text.type_4_tag_cc_parse,"ax",%progbits
	.align	1
	.global	type_4_tag_cc_parse
	.syntax unified
	.thumb
	.thumb_func
	.type	type_4_tag_cc_parse, %function
type_4_tag_cc_parse:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	cmp	r2, #14
	push	{r4, r5, r6, r7, r8, lr}
	mov	r5, r0
	mov	r6, r1
	bhi	.L17
	ldr	r2, .L28
.L27:
	ldr	r1, .L28+4
	movs	r0, #2
	bl	furi_log_print_format
	movs	r0, #4
	b	.L20
.L17:
	ldrb	r3, [r1, #2]	@ zero_extendqisi2
	cmp	r3, #32
	beq	.L19
	movs	r0, #2
	ldr	r2, .L28
	ldr	r1, .L28+4
	bl	furi_log_print_format
	movs	r0, #5
.L20:
	pop	{r4, r5, r6, r7, r8, pc}
.L19:
	mov	r4, r1
	add	r2, r2, r1
	ldrh	r8, [r4], #7	@ unaligned
	add	r8, r8, r1
	cmp	r8, r2
	it	cs
	movcs	r8, r2
.L21:
	cmp	r4, r8
	bcc	.L25
	ldr	r2, .L28+8
	b	.L27
.L25:
	mov	r7, r4
	ldrb	r3, [r7], #2	@ zero_extendqisi2
	cmp	r3, #4
	bne	.L22
	ldrb	r3, [r6, #2]	@ zero_extendqisi2
	strb	r3, [r5, #16]
	movs	r1, #2
	adds	r0, r6, #3
	bl	bit_lib_bytes_to_num_be
	movs	r1, #2
	strh	r0, [r5, #18]	@ movhi
	adds	r0, r6, #5
	bl	bit_lib_bytes_to_num_be
	movs	r1, #2
	strh	r0, [r5, #20]	@ movhi
	mov	r0, r7
	bl	bit_lib_bytes_to_num_be
	movs	r1, #2
	strh	r0, [r5, #22]	@ movhi
	adds	r0, r7, r1
	bl	bit_lib_bytes_to_num_be
	subs	r0, r0, #2
	strh	r0, [r5, #24]	@ movhi
	ldrb	r3, [r4, #6]	@ zero_extendqisi2
	strb	r3, [r5, #26]
	ldrb	r3, [r4, #7]	@ zero_extendqisi2
	strb	r3, [r5, #27]
	movs	r0, #0
	b	.L20
.L22:
	ldrb	r4, [r4, #1]	@ zero_extendqisi2
	cmp	r4, #255
	beq	.L23
.L26:
	add	r4, r4, r7
	b	.L21
.L23:
	movs	r1, #2
	mov	r0, r7
	bl	bit_lib_bytes_to_num_be
	uxth	r4, r0
	adds	r4, r4, #2
	b	.L26
.L29:
	.align	2
.L28:
	.word	.LC0
	.word	.LC1
	.word	.LC2
	.size	type_4_tag_cc_parse, .-type_4_tag_cc_parse
	.section	.rodata.type_4_tag_ndef_data_load.str1.1,"aMS",%progbits,1
.LC3:
	.ascii	"NDEF Data Size\000"
.LC4:
	.ascii	"NDEF Data\000"
	.section	.text.type_4_tag_ndef_data_load,"ax",%progbits
	.align	1
	.global	type_4_tag_ndef_data_load
	.syntax unified
	.thumb
	.thumb_func
	.type	type_4_tag_ndef_data_load, %function
type_4_tag_ndef_data_load:
	@ args = 0, pretend = 0, frame = 8
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r4, r5, r6, r7, r8, r9, r10, lr}
	mov	r7, r1
	mov	r6, r0
	ldr	r1, .L41
	movs	r3, #1
	add	r2, sp, #4
	mov	r0, r7
	bl	flipper_format_read_uint32
	mov	r5, r0
	cbz	r0, .L31
	ldr	r1, [sp, #4]
	cbz	r1, .L33
	ldr	r0, [r6, #28]
	ldr	r10, .L41+4
	bl	simple_array_init
	ldr	r0, [r6, #28]
	bl	simple_array_get_data
	mov	r8, #0
	mov	r9, r0
.L34:
	ldr	r4, [sp, #4]
	cbnz	r4, .L36
.L33:
	mov	r0, r5
	add	sp, sp, #8
	@ sp needed
	pop	{r4, r5, r6, r7, r8, r9, r10, pc}
.L36:
	cmp	r4, #16
	it	cs
	movcs	r4, #16
	uxth	r3, r4
	add	r2, r9, r8
	mov	r1, r10
	mov	r0, r7
	bl	flipper_format_read_hex
	cbnz	r0, .L35
	ldr	r0, [r6, #28]
	bl	simple_array_reset
.L31:
	movs	r5, #0
	b	.L33
.L35:
	ldr	r3, [sp, #4]
	subs	r3, r3, r4
	add	r8, r8, r4
	str	r3, [sp, #4]
	b	.L34
.L42:
	.align	2
.L41:
	.word	.LC3
	.word	.LC4
	.size	type_4_tag_ndef_data_load, .-type_4_tag_ndef_data_load
	.section	.text.type_4_tag_ndef_data_save,"ax",%progbits
	.align	1
	.global	type_4_tag_ndef_data_save
	.syntax unified
	.thumb
	.thumb_func
	.type	type_4_tag_ndef_data_save, %function
type_4_tag_ndef_data_save:
	@ args = 0, pretend = 0, frame = 8
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r2, r4, r5, r6, r7, r8, r9, lr}
	mov	r4, r0
	ldr	r0, [r0, #28]
	mov	r6, r1
	bl	simple_array_get_count
	ldr	r1, .L54
	str	r0, [sp, #4]
	movs	r3, #1
	add	r2, sp, #4
	mov	r0, r6
	bl	flipper_format_write_uint32
	mov	r5, r0
	cbnz	r0, .L44
.L48:
	movs	r5, #0
.L45:
	mov	r0, r5
	add	sp, sp, #12
	@ sp needed
	pop	{r4, r5, r6, r7, r8, r9, pc}
.L44:
	ldr	r3, [sp, #4]
	cmp	r3, #0
	beq	.L45
	ldr	r0, [r4, #28]
	ldr	r9, .L54+4
	bl	simple_array_get_data
	movs	r7, #0
	mov	r8, r0
.L47:
	ldr	r4, [sp, #4]
	cmp	r4, #0
	beq	.L45
	cmp	r4, #16
	it	cs
	movcs	r4, #16
	uxth	r3, r4
	add	r2, r8, r7
	mov	r1, r9
	mov	r0, r6
	bl	flipper_format_write_hex
	cmp	r0, #0
	beq	.L48
	ldr	r3, [sp, #4]
	subs	r3, r3, r4
	add	r7, r7, r4
	str	r3, [sp, #4]
	b	.L47
.L55:
	.align	2
.L54:
	.word	.LC3
	.word	.LC4
	.size	type_4_tag_ndef_data_save, .-type_4_tag_ndef_data_save
	.global	type_4_tag_iso_df_name
	.section	.rodata.type_4_tag_iso_df_name,"a"
	.type	type_4_tag_iso_df_name, %object
	.size	type_4_tag_iso_df_name, 7
type_4_tag_iso_df_name:
	.ascii	"\322v\000\000\205\001\001"
	.global	type_4_tag_iso_mf_name
	.section	.rodata.type_4_tag_iso_mf_name,"a"
	.type	type_4_tag_iso_mf_name, %object
	.size	type_4_tag_iso_mf_name, 7
type_4_tag_iso_mf_name:
	.ascii	"\322v\000\000\205\001\000"
