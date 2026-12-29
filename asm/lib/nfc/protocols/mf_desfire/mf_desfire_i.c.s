@ Main firmware build of lib/nfc/protocols/mf_desfire/mf_desfire_i.c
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
	.file	"mf_desfire_i.c"
	.text
	.section	.text.mf_desfire_file_data_init,"ax",%progbits
	.align	1
	.global	mf_desfire_file_data_init
	.syntax unified
	.thumb
	.thumb_func
	.type	mf_desfire_file_data_init, %function
mf_desfire_file_data_init:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	mov	r4, r0
	ldr	r0, .L2
	bl	simple_array_alloc
	str	r0, [r4]
	pop	{r4, pc}
.L3:
	.align	2
.L2:
	.word	simple_array_config_uint8_t
	.size	mf_desfire_file_data_init, .-mf_desfire_file_data_init
	.section	.text.mf_desfire_application_init,"ax",%progbits
	.align	1
	.global	mf_desfire_application_init
	.syntax unified
	.thumb
	.thumb_func
	.type	mf_desfire_application_init, %function
mf_desfire_application_init:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	mov	r4, r0
	ldr	r0, .L5
	bl	simple_array_alloc
	str	r0, [r4, #8]
	ldr	r0, .L5+4
	bl	simple_array_alloc
	str	r0, [r4, #12]
	ldr	r0, .L5+8
	bl	simple_array_alloc
	str	r0, [r4, #16]
	ldr	r0, .L5+12
	bl	simple_array_alloc
	str	r0, [r4, #20]
	pop	{r4, pc}
.L6:
	.align	2
.L5:
	.word	mf_desfire_key_version_array_config
	.word	mf_desfire_file_id_array_config
	.word	mf_desfire_file_settings_array_config
	.word	mf_desfire_file_data_array_config
	.size	mf_desfire_application_init, .-mf_desfire_application_init
	.section	.text.mf_desfire_file_data_reset,"ax",%progbits
	.align	1
	.global	mf_desfire_file_data_reset
	.syntax unified
	.thumb
	.thumb_func
	.type	mf_desfire_file_data_reset, %function
mf_desfire_file_data_reset:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	mov	r4, r0
	ldr	r0, [r0]
	bl	simple_array_free
	movs	r3, #0
	str	r3, [r4]	@ unaligned
	pop	{r4, pc}
	.size	mf_desfire_file_data_reset, .-mf_desfire_file_data_reset
	.section	.text.mf_desfire_application_reset,"ax",%progbits
	.align	1
	.global	mf_desfire_application_reset
	.syntax unified
	.thumb
	.thumb_func
	.type	mf_desfire_application_reset, %function
mf_desfire_application_reset:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	mov	r4, r0
	ldr	r0, [r0, #8]
	bl	simple_array_free
	ldr	r0, [r4, #12]
	bl	simple_array_free
	ldr	r0, [r4, #16]
	bl	simple_array_free
	ldr	r0, [r4, #20]
	bl	simple_array_free
	mov	r0, r4
	movs	r2, #24
	pop	{r4, lr}
	movs	r1, #0
	b	memset
	.size	mf_desfire_application_reset, .-mf_desfire_application_reset
	.section	.text.mf_desfire_file_data_copy,"ax",%progbits
	.align	1
	.global	mf_desfire_file_data_copy
	.syntax unified
	.thumb
	.thumb_func
	.type	mf_desfire_file_data_copy, %function
mf_desfire_file_data_copy:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	ldr	r1, [r1]
	ldr	r0, [r0]
	b	simple_array_copy
	.size	mf_desfire_file_data_copy, .-mf_desfire_file_data_copy
	.section	.text.mf_desfire_application_copy,"ax",%progbits
	.align	1
	.global	mf_desfire_application_copy
	.syntax unified
	.thumb
	.thumb_func
	.type	mf_desfire_application_copy, %function
mf_desfire_application_copy:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, lr}
	mov	r4, r0
	mov	r5, r1
	ldrd	r0, r1, [r1]
	strh	r1, [r4, #4]	@ movhi
	lsrs	r1, r1, #16
	str	r0, [r4]
	strb	r1, [r4, #6]
	ldr	r0, [r4, #8]
	ldr	r1, [r5, #8]
	bl	simple_array_copy
	ldr	r1, [r5, #12]
	ldr	r0, [r4, #12]
	bl	simple_array_copy
	ldr	r1, [r5, #16]
	ldr	r0, [r4, #16]
	bl	simple_array_copy
	ldr	r1, [r5, #20]
	ldr	r0, [r4, #20]
	pop	{r3, r4, r5, lr}
	b	simple_array_copy
	.size	mf_desfire_application_copy, .-mf_desfire_application_copy
	.section	.rodata.mf_desfire_key_index_parse.str1.1,"aMS",%progbits,1
.LC0:
	.ascii	"PICC\000"
.LC1:
	.ascii	"Application \000"
.LC2:
	.ascii	" Flags\000"
.LC3:
	.ascii	" File IDs\000"
.LC4:
	.ascii	" Free Memory\000"
.LC5:
	.ascii	" File \000"
	.section	.text.mf_desfire_key_index_parse,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	mf_desfire_key_index_parse, %function
mf_desfire_key_index_parse:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, r6, r7, lr}
	mov	r7, r1
	mov	r6, r2
	ldr	r1, .L29
	movs	r2, #4
	mov	r5, r0
	bl	strncmp
	cbnz	r0, .L12
	mov	r3, #-1
	adds	r4, r5, #4
	str	r3, [r7]
.L13:
	ldr	r1, .L29+4
	mov	r0, r4
	bl	strcmp
	cbnz	r0, .L20
	movs	r3, #32
.L21:
	str	r3, [r6]
	movs	r0, #1
	b	.L15
.L12:
	ldr	r1, .L29+8
	movs	r2, #12
	mov	r0, r5
	bl	strncmp
	cbz	r0, .L14
.L18:
	movs	r0, #0
.L15:
	pop	{r3, r4, r5, r6, r7, pc}
.L14:
	add	r4, r5, #12
	str	r0, [r7]
	adds	r5, r5, #18
.L19:
	ldrb	r3, [r4], #1	@ zero_extendqisi2
	sub	r2, r3, #48
	uxtb	r1, r2
	cmp	r1, #9
	bhi	.L16
	ldr	r3, [r7]
	orr	r3, r2, r3, lsl #4
.L17:
	cmp	r4, r5
	str	r3, [r7]
	bne	.L19
	b	.L13
.L16:
	sub	r2, r3, #97
	cmp	r2, #5
	bhi	.L18
	ldr	r2, [r7]
	subs	r3, r3, #87
	orr	r3, r3, r2, lsl #4
	b	.L17
.L23:
	movs	r3, #33
	b	.L21
.L24:
	movs	r3, #34
	b	.L21
.L20:
	ldr	r1, .L29+12
	mov	r0, r4
	bl	strcmp
	cmp	r0, #0
	beq	.L23
	ldr	r1, .L29+16
	mov	r0, r4
	bl	strcmp
	cmp	r0, #0
	beq	.L24
	ldr	r1, .L29+20
	movs	r2, #6
	mov	r0, r4
	bl	strncmp
	cmp	r0, #0
	bne	.L18
	ldrb	r2, [r4, #6]	@ zero_extendqisi2
	subs	r2, r2, #48
	uxtb	r3, r2
	cmp	r3, #9
	bhi	.L18
	adds	r1, r4, #7
	str	r2, [r6]
	cbz	r2, .L22
	ldrb	r3, [r4, #7]	@ zero_extendqisi2
	subs	r3, r3, #48
	uxtb	r0, r3
	cmp	r0, #9
	itttt	ls
	movls	r0, #10
	mlals	r3, r0, r2, r3
	addls	r1, r4, #8
	strls	r3, [r6]
.L22:
	ldrb	r3, [r1]	@ zero_extendqisi2
	cmp	r3, #0
	bne	.L18
	ldr	r0, [r6]
	cmp	r0, #31
	ite	hi
	movhi	r0, #0
	movls	r0, #1
	b	.L15
.L30:
	.align	2
.L29:
	.word	.LC0
	.word	.LC2
	.word	.LC1
	.word	.LC3
	.word	.LC4
	.word	.LC5
	.size	mf_desfire_key_index_parse, .-mf_desfire_key_index_parse
	.section	.text.mf_desfire_key_exist,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	mf_desfire_key_exist, %function
mf_desfire_key_exist:
	@ args = 0, pretend = 0, frame = 8
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r4, r5, r6, lr}
	mov	r5, r1
	mov	r6, r2
	mov	r4, r0
	cbz	r0, .L32
	add	r2, sp, #4
	mov	r1, sp
	mov	r0, r5
	bl	mf_desfire_key_index_parse
	cbz	r0, .L32
	mov	r2, r4
	ldr	r0, [sp]
	ldr	r1, [r2], #4
	movs	r3, #0
	movs	r5, #12
.L33:
	cmp	r1, r3
	bne	.L36
	movs	r0, #0
	b	.L35
.L32:
	mov	r1, r5
	mov	r0, r6
	add	sp, sp, #8
	@ sp needed
	pop	{r4, r5, r6, lr}
	b	flipper_format_key_exist
.L36:
	mul	r6, r5, r3
	ldr	r6, [r2, r6]
	cmp	r6, r0
	bne	.L34
	ldr	r2, [sp, #4]
	add	r3, r3, r3, lsl #1
	add	r3, r3, r2, lsr #5
	add	r0, r4, r3, lsl #2
	and	r2, r2, #31
	movs	r3, #1
	lsls	r3, r3, r2
	ldr	r2, [r0, #8]
	tst	r3, r2
	ite	ne
	movne	r0, #1
	moveq	r0, #0
.L35:
	add	sp, sp, #8
	@ sp needed
	pop	{r4, r5, r6, pc}
.L34:
	adds	r3, r3, #1
	b	.L33
	.size	mf_desfire_key_exist, .-mf_desfire_key_exist
	.section	.rodata.mf_desfire_fields.str1.1,"aMS",%progbits,1
.LC6:
	.ascii	"%s %s\000"
	.section	.text.mf_desfire_fields,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	mf_desfire_fields, %function
mf_desfire_fields:
	@ args = 8, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, r6, r7, r8, r9, r10, fp, lr}
	mov	r4, r3
	ldrb	r10, [sp, #44]	@ zero_extendqisi2
	mov	r6, r0
	mov	r9, r1
	mov	r7, r2
	bl	furi_string_alloc
	ldr	r3, [sp, #40]
	sub	r8, r4, #8
	mov	r5, r0
	add	r8, r8, r3, lsl #3
.L47:
	ldr	r3, [r4]
	ldr	r1, .L50
	mov	r2, r9
	mov	r0, r5
	bl	furi_string_printf
	mov	r0, r5
	bl	furi_string_get_cstr
	mov	r3, r6
	mov	r1, r0
	mov	r2, r4
	mov	r0, r7
	cmp	r10, #0
	beq	.L44
	bl	flipper_format_write_field
.L49:
	cmp	r4, r8
	mov	fp, r0
	beq	.L46
	adds	r4, r4, #8
	cmp	r0, #0
	bne	.L47
.L46:
	mov	r0, r5
	bl	furi_string_free
	mov	r0, fp
	pop	{r3, r4, r5, r6, r7, r8, r9, r10, fp, pc}
.L44:
	bl	flipper_format_read_field
	b	.L49
.L51:
	.align	2
.L50:
	.word	.LC6
	.size	mf_desfire_fields, .-mf_desfire_fields
	.section	.text.mf_desfire_file_type_fields,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	mf_desfire_file_type_fields, %function
mf_desfire_file_type_fields:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r4, r5, r6, lr}
	ldrb	r4, [r0]	@ zero_extendqisi2
	cmp	r4, #1
	mov	r5, r3
	bls	.L55
	subs	r4, r4, #2
	uxtb	r4, r4
	cmp	r4, #3
	bhi	.L56
	ldr	r3, .L57
	ldr	r6, .L57+4
	ldr	r3, [r3, r4, lsl #2]
	ldrb	r4, [r6, r4]	@ zero_extendqisi2
.L53:
	strd	r4, r5, [sp]
	bl	mf_desfire_fields
.L54:
	add	sp, sp, #8
	@ sp needed
	pop	{r4, r5, r6, pc}
.L55:
	ldr	r3, .L57+8
	movs	r4, #1
	b	.L53
.L56:
	movs	r0, #1
	b	.L54
.L58:
	.align	2
.L57:
	.word	CSWTCH.48
	.word	CSWTCH.49
	.word	mf_desfire_file_data_fields
	.size	mf_desfire_file_type_fields, .-mf_desfire_file_type_fields
	.section	.text.mf_desfire_version_parse,"ax",%progbits
	.align	1
	.global	mf_desfire_version_parse
	.syntax unified
	.thumb
	.thumb_func
	.type	mf_desfire_version_parse, %function
mf_desfire_version_parse:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, lr}
	mov	r4, r0
	mov	r0, r1
	mov	r5, r1
	bl	bit_buffer_get_size_bytes
	cmp	r0, #28
	mov	r2, r0
	bne	.L61
	mov	r0, r5
	mov	r1, r4
	bl	bit_buffer_write_bytes
	ldrb	r0, [r4, #1]	@ zero_extendqisi2
	and	r0, r0, #15
	subs	r3, r0, #1
	rsbs	r0, r3, #0
	adcs	r0, r0, r3
.L60:
	pop	{r3, r4, r5, pc}
.L61:
	movs	r0, #0
	b	.L60
	.size	mf_desfire_version_parse, .-mf_desfire_version_parse
	.section	.text.mf_desfire_free_memory_parse,"ax",%progbits
	.align	1
	.global	mf_desfire_free_memory_parse
	.syntax unified
	.thumb
	.thumb_func
	.type	mf_desfire_free_memory_parse, %function
mf_desfire_free_memory_parse:
	@ args = 0, pretend = 0, frame = 8
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r4, r5, r6, lr}
	mov	r4, r0
	mov	r0, r1
	mov	r5, r1
	bl	bit_buffer_get_size_bytes
	cmp	r0, #3
	mov	r2, r0
	ite	eq
	moveq	r6, #1
	movne	r6, #0
	bne	.L63
	add	r1, sp, #4
	mov	r0, r5
	bl	bit_buffer_write_bytes
	ldr	r3, [sp, #4]
	ubfx	r3, r3, #0, #24
	str	r3, [r4]
.L63:
	mov	r0, r6
	strb	r6, [r4, #4]
	add	sp, sp, #8
	@ sp needed
	pop	{r4, r5, r6, pc}
	.size	mf_desfire_free_memory_parse, .-mf_desfire_free_memory_parse
	.section	.text.mf_desfire_key_settings_parse,"ax",%progbits
	.align	1
	.global	mf_desfire_key_settings_parse
	.syntax unified
	.thumb
	.thumb_func
	.type	mf_desfire_key_settings_parse, %function
mf_desfire_key_settings_parse:
	@ args = 0, pretend = 0, frame = 8
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r4, r5, r6, lr}
	mov	r4, r0
	mov	r0, r1
	mov	r5, r1
	bl	bit_buffer_get_size_bytes
	cmp	r0, #2
	mov	r2, r0
	ite	eq
	moveq	r6, #1
	movne	r6, #0
	bne	.L65
	add	r1, sp, #4
	mov	r0, r5
	bl	bit_buffer_write_bytes
	ldrb	r3, [sp, #4]	@ zero_extendqisi2
	ubfx	r2, r3, #0, #1
	strb	r2, [r4]
	ubfx	r2, r3, #1, #1
	strb	r2, [r4, #1]
	ubfx	r2, r3, #2, #1
	strb	r2, [r4, #2]
	ubfx	r2, r3, #3, #1
	ubfx	r3, r3, #4, #4
	strb	r3, [r4, #4]
	ldrb	r3, [sp, #5]	@ zero_extendqisi2
	strb	r2, [r4, #3]
	ubfx	r2, r3, #0, #4
	ubfx	r3, r3, #4, #4
	strb	r2, [r4, #5]
	strb	r3, [r4, #6]
.L65:
	mov	r0, r6
	add	sp, sp, #8
	@ sp needed
	pop	{r4, r5, r6, pc}
	.size	mf_desfire_key_settings_parse, .-mf_desfire_key_settings_parse
	.section	.text.mf_desfire_key_settings_dump,"ax",%progbits
	.align	1
	.global	mf_desfire_key_settings_dump
	.syntax unified
	.thumb
	.thumb_func
	.type	mf_desfire_key_settings_dump, %function
mf_desfire_key_settings_dump:
	@ args = 0, pretend = 0, frame = 8
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r2, lr}
	mov	r2, r0
	mov	r0, r1
	ldrb	r3, [r2]	@ zero_extendqisi2
	ldrb	r1, [r2, #1]	@ zero_extendqisi2
	orr	r3, r3, r1, lsl #1
	ldrb	r1, [r2, #2]	@ zero_extendqisi2
	orr	r3, r3, r1, lsl #2
	ldrb	r1, [r2, #3]	@ zero_extendqisi2
	orr	r3, r3, r1, lsl #3
	ldrb	r1, [r2, #4]	@ zero_extendqisi2
	and	r1, r1, #15
	orr	r3, r3, r1, lsl #4
	ldrb	r1, [r2, #5]	@ zero_extendqisi2
	ldrb	r2, [r2, #6]	@ zero_extendqisi2
	and	r1, r1, #15
	orr	r3, r3, r1, lsl #8
	orr	r3, r3, r2, lsl #12
	add	r1, sp, #4
	movs	r2, #2
	strh	r3, [sp, #4]	@ movhi
	bl	bit_buffer_append_bytes
	add	sp, sp, #12
	@ sp needed
	ldr	pc, [sp], #4
	.size	mf_desfire_key_settings_dump, .-mf_desfire_key_settings_dump
	.section	.text.mf_desfire_key_version_parse,"ax",%progbits
	.align	1
	.global	mf_desfire_key_version_parse
	.syntax unified
	.thumb
	.thumb_func
	.type	mf_desfire_key_version_parse, %function
mf_desfire_key_version_parse:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, lr}
	mov	r5, r0
	mov	r0, r1
	mov	r4, r1
	bl	bit_buffer_get_size_bytes
	cmp	r0, #1
	mov	r2, r0
	ite	eq
	moveq	r6, #1
	movne	r6, #0
	bne	.L68
	mov	r1, r5
	mov	r0, r4
	bl	bit_buffer_write_bytes
.L68:
	mov	r0, r6
	pop	{r4, r5, r6, pc}
	.size	mf_desfire_key_version_parse, .-mf_desfire_key_version_parse
	.section	.text.mf_desfire_application_id_parse,"ax",%progbits
	.align	1
	.global	mf_desfire_application_id_parse
	.syntax unified
	.thumb
	.thumb_func
	.type	mf_desfire_application_id_parse, %function
mf_desfire_application_id_parse:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, r6, r7, lr}
	mov	r6, r0
	mov	r0, r2
	mov	r4, r1
	mov	r5, r2
	bl	bit_buffer_get_size_bytes
	adds	r4, r4, #1
	add	r4, r4, r4, lsl #1
	cmp	r0, r4
	ite	cs
	movcs	r7, #1
	movcc	r7, #0
	bcc	.L70
	movs	r3, #3
	subs	r2, r4, #3
	mov	r1, r6
	mov	r0, r5
	bl	bit_buffer_write_bytes_mid
.L70:
	mov	r0, r7
	pop	{r3, r4, r5, r6, r7, pc}
	.size	mf_desfire_application_id_parse, .-mf_desfire_application_id_parse
	.section	.text.mf_desfire_file_id_parse,"ax",%progbits
	.align	1
	.global	mf_desfire_file_id_parse
	.syntax unified
	.thumb
	.thumb_func
	.type	mf_desfire_file_id_parse, %function
mf_desfire_file_id_parse:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, r6, r7, lr}
	mov	r6, r0
	mov	r0, r2
	mov	r5, r1
	mov	r4, r2
	bl	bit_buffer_get_size_bytes
	adds	r3, r5, #1
	cmp	r0, r3
	ite	cs
	movcs	r7, #1
	movcc	r7, #0
	bcc	.L72
	movs	r3, #1
	mov	r2, r5
	mov	r1, r6
	mov	r0, r4
	bl	bit_buffer_write_bytes_mid
.L72:
	mov	r0, r7
	pop	{r3, r4, r5, r6, r7, pc}
	.size	mf_desfire_file_id_parse, .-mf_desfire_file_id_parse
	.section	.rodata.mf_desfire_file_settings_parse.str1.1,"aMS",%progbits,1
@ Furi log format
.LC7:
	.ascii	"File settings size %zu less than minimu"
	.ascii	"m %zu\000"
.LC8:
	.ascii	"MfDesfire\000"
@ Furi log format
.LC9:
	.ascii	"Unknown file type: %02x\000"
@ Furi log format
.LC10:
	.ascii	"Has additional rights: %d\000"
@ Furi log format
.LC11:
	.ascii	"Unexpected command length: %zu\000"
.LC12:
	.ascii	"%02X \000"
.LC13:
	.ascii	"\015\000"
	.section	.text.mf_desfire_file_settings_parse,"ax",%progbits
	.align	1
	.global	mf_desfire_file_settings_parse
	.syntax unified
	.thumb
	.thumb_func
	.type	mf_desfire_file_settings_parse, %function
mf_desfire_file_settings_parse:
	@ args = 0, pretend = 0, frame = 72
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, r8, r9, lr}
	sub	sp, sp, #84
	mov	r8, r1
	movs	r2, #48
	movs	r1, #0
	mov	r5, r0
	add	r0, sp, #32
	bl	memset
	mov	r0, r8
	bl	bit_buffer_get_size_bytes
	mov	r9, r0
	mov	r0, r8
	bl	bit_buffer_get_data
	cmp	r9, #5
	mov	r6, r0
	bhi	.L74
	movs	r3, #6
	str	r3, [sp]
	ldr	r2, .L92
	ldr	r1, .L92+4
	mov	r3, r9
	movs	r0, #2
	bl	furi_log_print_format
.L75:
	movs	r0, #0
	b	.L88
.L74:
	movs	r2, #17
	movs	r1, #0
	add	r0, sp, #12
	bl	memset
	ldr	r2, [r6]	@ unaligned
	str	r2, [sp, #12]
	ubfx	r0, r2, #8, #2
	uxtb	r3, r2
	strb	r0, [sp, #33]
	movs	r0, #1
	ubfx	r1, r2, #8, #8
	sbfx	r7, r2, #8, #8
	cmp	r3, r0
	ubfx	r2, r2, #16, #16
	strb	r3, [sp, #32]
	strb	r0, [sp, #62]
	strh	r2, [sp, #34]	@ movhi
	bhi	.L76
	ldrb	r3, [r6, #6]	@ zero_extendqisi2
	ldrh	r2, [r6, #4]	@ unaligned
	strh	r2, [sp, #16]	@ unaligned
	strb	r3, [sp, #18]
	ldr	r3, [sp, #16]
	ubfx	r3, r3, #0, #24
	str	r3, [sp, #64]
	movs	r4, #7
.L77:
	cmp	r7, #0
	bge	.L84
	mov	r1, r4
	mov	r0, r8
	bl	bit_buffer_get_byte
	ldr	r2, .L92+8
	ldr	r1, .L92+4
	mov	r3, r0
	mov	r7, r0
	movs	r0, #5
	bl	furi_log_print_format
	sxth	r1, r7
	adds	r3, r4, #1
	add	r3, r3, r1, lsl #1
	cmp	r3, r9
	lsl	r2, r1, #1
	beq	.L85
	ldr	r2, .L92+12
	ldr	r1, .L92+4
	ldr	r5, .L92+16
	mov	r3, r9
	movs	r0, #3
	bl	furi_log_print_format
	movs	r4, #0
.L86:
	mov	r0, r8
	bl	bit_buffer_get_size_bytes
	cmp	r0, r4
	bhi	.L87
	ldr	r0, .L92+20
	bl	puts
	b	.L75
.L76:
	cmp	r3, #2
	bne	.L78
	adds	r3, r6, #4
	add	r2, sp, #16
	add	ip, r6, #12
.L79:
	ldr	r0, [r3]	@ unaligned
	ldr	r1, [r3, #4]	@ unaligned
	mov	r4, r2
	stmia	r4!, {r0, r1}
	adds	r3, r3, #8
	cmp	r3, ip
	mov	r2, r4
	bne	.L79
	ldr	r0, [r3]	@ unaligned
	str	r0, [r4]
	ldrb	r3, [r3, #4]	@ zero_extendqisi2
	strb	r3, [r4, #4]
	ldr	r3, [sp, #16]
	str	r3, [sp, #64]
	ldr	r3, [sp, #20]
	str	r3, [sp, #68]
	ldr	r3, [sp, #24]
	str	r3, [sp, #72]
	ldrb	r3, [sp, #28]	@ zero_extendqisi2
	subs	r3, r3, #0
	it	ne
	movne	r3, #1
	strb	r3, [sp, #76]
	movs	r4, #17
	b	.L77
.L78:
	subs	r2, r3, #3
	cmp	r2, #1
	bhi	.L80
	ldr	r1, [r6, #8]	@ unaligned
	ldr	r0, [r6, #4]	@ unaligned
	add	r3, sp, #16
	stmia	r3!, {r0, r1}
	ldrb	r2, [r6, #12]	@ zero_extendqisi2
	strb	r2, [r3]
	ldr	r3, [sp, #16]
	ldrh	r1, [sp, #20]
	ubfx	r3, r3, #0, #24
	str	r3, [sp, #64]
	ldrb	r3, [sp, #19]	@ zero_extendqisi2
	orr	r3, r3, r1, lsl #8
	str	r3, [sp, #68]
	ldrh	r3, [sp, #22]
	orr	r3, r3, r2, lsl #16
	str	r3, [sp, #72]
	movs	r4, #13
	b	.L77
.L80:
	cmp	r3, #5
	bne	.L81
	ldrh	r3, [r6, #4]	@ unaligned
	strh	r3, [sp, #16]	@ movhi
	uxtb	r2, r3
	ubfx	r3, r3, #8, #8
	strb	r3, [sp, #65]
	lsls	r3, r1, #26
	strb	r2, [sp, #64]
	bpl	.L89
	tst	r2, #2
	ite	eq
	moveq	r4, #2
	movne	r4, #4
	adds	r2, r4, #2
	adds	r1, r6, #4
	add	r0, sp, #16
	bl	memcpy
	mov	r1, r4
	add	r0, sp, #18
	bl	bit_lib_bytes_to_num_be
	adds	r4, r4, #4
	str	r0, [sp, #68]
.L82:
	adds	r4, r4, #2
	b	.L77
.L89:
	movs	r4, #4
	b	.L82
.L81:
	ldr	r2, .L92+24
	ldr	r1, .L92+4
	movs	r0, #3
	bl	furi_log_print_format
	b	.L75
.L87:
	mov	r1, r4
	mov	r0, r8
	bl	bit_buffer_get_byte
	mov	r1, r0
	mov	r0, r5
	bl	printf
	adds	r4, r4, #1
	b	.L86
.L85:
	cmp	r7, #13
	bhi	.L75
	adds	r1, r6, r4
	add	r0, sp, #36
	bl	memcpy
	ldrb	r3, [sp, #62]	@ zero_extendqisi2
	add	r7, r7, r3
	strb	r7, [sp, #62]
.L84:
	add	r4, sp, #32
	ldmia	r4!, {r0, r1, r2, r3}
	stmia	r5!, {r0, r1, r2, r3}
	ldmia	r4!, {r0, r1, r2, r3}
	stmia	r5!, {r0, r1, r2, r3}
	ldm	r4, {r0, r1, r2, r3}
	stm	r5, {r0, r1, r2, r3}
	movs	r0, #1
.L88:
	add	sp, sp, #84
	@ sp needed
	pop	{r4, r5, r6, r7, r8, r9, pc}
.L93:
	.align	2
.L92:
	.word	.LC7
	.word	.LC8
	.word	.LC10
	.word	.LC11
	.word	.LC12
	.word	.LC13
	.word	.LC9
	.size	mf_desfire_file_settings_parse, .-mf_desfire_file_settings_parse
	.section	.text.mf_desfire_file_data_parse,"ax",%progbits
	.align	1
	.global	mf_desfire_file_data_parse
	.syntax unified
	.thumb
	.thumb_func
	.type	mf_desfire_file_data_parse, %function
mf_desfire_file_data_parse:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, lr}
	mov	r6, r0
	mov	r0, r1
	mov	r5, r1
	bl	bit_buffer_get_size_bytes
	mov	r4, r0
	cbz	r0, .L95
	mov	r1, r0
	ldr	r0, [r6]
	bl	simple_array_init
	ldr	r0, [r6]
	bl	simple_array_get_data
	mov	r2, r4
	mov	r1, r0
	mov	r0, r5
	bl	bit_buffer_write_bytes
.L95:
	movs	r0, #1
	pop	{r4, r5, r6, pc}
	.size	mf_desfire_file_data_parse, .-mf_desfire_file_data_parse
	.section	.text.mf_desfire_key_index_alloc,"ax",%progbits
	.align	1
	.global	mf_desfire_key_index_alloc
	.syntax unified
	.thumb
	.thumb_func
	.type	mf_desfire_key_index_alloc, %function
mf_desfire_key_index_alloc:
	@ args = 0, pretend = 0, frame = 120
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, r8, r9, r10, fp, lr}
	sub	sp, sp, #124
	bl	flipper_format_get_raw_stream
	mov	r6, r0
	bl	stream_tell
	mov	r10, r0
	mov	r0, r6
	bl	stream_size
	mov	r8, r0
	cmp	r0, #0
	beq	.L101
	bl	memmgr_heap_get_max_free_block
	add	r3, r8, #772
	cmp	r0, r3
	bcc	.L101
	mov	r0, #772
	bl	malloc
	movs	r2, #1
	mov	r5, r0
	movs	r1, #0
	mov	r0, r6
	bl	stream_seek
	str	r0, [sp, #4]
	cmp	r0, #0
	beq	.L131
	movs	r7, #0
	mov	r4, r7
	mov	r9, r7
	b	.L103
.L117:
	adds	r3, r7, #2
	add	r7, r7, r0
	adds	r2, r7, #2
	add	fp, sp, #56
	str	r2, [sp, #12]
.L116:
	ldrb	r2, [fp], #1	@ zero_extendqisi2
	cmp	r2, #10
	beq	.L122
	cbnz	r4, .L105
	cmp	r2, #13
	beq	.L105
	cmp	r2, #58
	bne	.L106
	add	r2, r9, #120
	add	r2, sp, r2
	cmp	r8, r3
	strb	r4, [r2, #-96]
	bcc	.L108
	add	r2, sp, #20
	add	r1, sp, #16
	add	r0, sp, #24
	str	r3, [sp, #8]
	bl	mf_desfire_key_index_parse
	ldr	r3, [sp, #8]
	cbz	r0, .L108
	ldrd	r0, r2, [sp, #16]
	mov	r1, r5
	str	r2, [sp, #8]
	ldr	r2, [r1], #4
	mov	lr, #12
.L110:
	cmp	r4, r2
	beq	.L111
	mul	ip, lr, r4
	ldr	ip, [r1, ip]
	cmp	r0, ip
	bne	.L112
.L113:
	ldr	r2, [sp, #8]
	add	r4, r4, r4, lsl #1
	add	r4, r4, r2, lsr #5
	add	r4, r5, r4, lsl #2
	and	r1, r2, #31
	movs	r2, #1
	lsls	r2, r2, r1
	ldr	r1, [r4, #8]
	orrs	r2, r2, r1
	str	r2, [r4, #8]
.L108:
	ldr	r4, [sp, #4]
.L105:
	ldr	r2, [sp, #12]
	adds	r3, r3, #1
	cmp	r3, r2
	bne	.L116
.L103:
	movs	r2, #64
	add	r1, sp, #56
	mov	r0, r6
	bl	stream_read
	cmp	r0, #0
	bne	.L117
	cmp	r8, r7
	beq	.L118
.L131:
	movs	r2, #1
	mov	r1, r10
	mov	r0, r6
	bl	stream_seek
.L119:
	mov	r0, r5
	bl	free
.L101:
	movs	r5, #0
	b	.L99
.L112:
	adds	r4, r4, #1
	b	.L110
.L111:
	cmp	r4, #64
	beq	.L131
	adds	r1, r4, #1
	str	r1, [r5]
	movs	r1, #12
	mla	r1, r1, r4, r5
	str	r0, [r1, #4]
	b	.L113
.L106:
	cmp	r9, #30
	bhi	.L105
	add	r1, r9, #120
	add	r1, sp, r1
	add	r9, r9, #1
	strb	r2, [r1, #-96]
	b	.L105
.L122:
	movs	r4, #0
	mov	r9, r4
	b	.L105
.L118:
	movs	r2, #1
	mov	r1, r10
	mov	r0, r6
	bl	stream_seek
	cmp	r0, #0
	beq	.L119
.L99:
	mov	r0, r5
	add	sp, sp, #124
	@ sp needed
	pop	{r4, r5, r6, r7, r8, r9, r10, fp, pc}
	.size	mf_desfire_key_index_alloc, .-mf_desfire_key_index_alloc
	.section	.rodata.mf_desfire_version_load.str1.1,"aMS",%progbits,1
.LC14:
	.ascii	"PICC Version\000"
	.section	.text.mf_desfire_version_load,"ax",%progbits
	.align	1
	.global	mf_desfire_version_load
	.syntax unified
	.thumb
	.thumb_func
	.type	mf_desfire_version_load, %function
mf_desfire_version_load:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	mov	r2, r0
	movs	r3, #28
	mov	r0, r1
	ldr	r1, .L133
	b	flipper_format_read_hex
.L134:
	.align	2
.L133:
	.word	.LC14
	.size	mf_desfire_version_load, .-mf_desfire_version_load
	.section	.rodata.mf_desfire_free_memory_load.str1.1,"aMS",%progbits,1
.LC15:
	.ascii	"PICC Free Memory\000"
	.section	.text.mf_desfire_free_memory_load,"ax",%progbits
	.align	1
	.global	mf_desfire_free_memory_load
	.syntax unified
	.thumb
	.thumb_func
	.type	mf_desfire_free_memory_load, %function
mf_desfire_free_memory_load:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, lr}
	mov	r4, r0
	mov	r0, r1
	ldr	r1, .L137
	mov	r5, r2
	bl	mf_desfire_key_exist
	strb	r0, [r4, #4]
	cbz	r0, .L136
	mov	r2, r4
	mov	r0, r5
	ldr	r1, .L137
	pop	{r4, r5, r6, lr}
	movs	r3, #1
	b	flipper_format_read_uint32
.L136:
	movs	r0, #1
	pop	{r4, r5, r6, pc}
.L138:
	.align	2
.L137:
	.word	.LC15
	.size	mf_desfire_free_memory_load, .-mf_desfire_free_memory_load
	.section	.rodata.mf_desfire_key_settings_load.str1.1,"aMS",%progbits,1
.LC16:
	.ascii	"Flags\000"
	.section	.text.mf_desfire_key_settings_load,"ax",%progbits
	.align	1
	.global	mf_desfire_key_settings_load
	.syntax unified
	.thumb
	.thumb_func
	.type	mf_desfire_key_settings_load, %function
mf_desfire_key_settings_load:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r4, r5, r6, r7, r8, r9, r10, lr}
	ldr	r8, .L144+8
	mov	r5, r3
	mov	r9, #0
	movs	r3, #5
	strd	r3, r9, [sp]
	mov	r4, r2
	mov	r3, r8
	mov	r2, r5
	mov	r7, r0
	mov	r6, r1
	bl	mf_desfire_fields
	cbz	r0, .L140
	ldr	r2, .L144
	ldr	r0, .L144+4
	mov	r1, r6
	bl	furi_string_alloc_printf
	mov	r10, r0
	bl	furi_string_get_cstr
	mov	r2, r5
	mov	r1, r0
	mov	r0, r4
	bl	mf_desfire_key_exist
	mov	r4, r0
	mov	r0, r10
	bl	furi_string_free
	rsb	r3, r4, #6
	adds	r4, r4, #1
	str	r9, [sp, #4]
	str	r4, [sp]
	add	r3, r8, r3, lsl #3
	mov	r2, r5
	mov	r1, r6
	mov	r0, r7
	bl	mf_desfire_fields
.L140:
	add	sp, sp, #8
	@ sp needed
	pop	{r4, r5, r6, r7, r8, r9, r10, pc}
.L145:
	.align	2
.L144:
	.word	.LC16
	.word	.LC6
	.word	mf_desfire_key_fields
	.size	mf_desfire_key_settings_load, .-mf_desfire_key_settings_load
	.section	.rodata.mf_desfire_key_version_load.str1.1,"aMS",%progbits,1
.LC17:
	.ascii	"Key\000"
.LC18:
	.ascii	"%s %s %lu %s\000"
.LC19:
	.ascii	"Version\000"
	.section	.text.mf_desfire_key_version_load,"ax",%progbits
	.align	1
	.global	mf_desfire_key_version_load
	.syntax unified
	.thumb
	.thumb_func
	.type	mf_desfire_key_version_load, %function
mf_desfire_key_version_load:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r4, r5, r6, lr}
	mov	r4, r3
	ldr	r3, .L147
	str	r3, [sp]
	mov	r6, r0
	mov	r3, r2
	ldr	r0, .L147+4
	ldr	r2, .L147+8
	bl	furi_string_alloc_printf
	mov	r5, r0
	bl	furi_string_get_cstr
	movs	r3, #1
	mov	r1, r0
	mov	r2, r6
	mov	r0, r4
	bl	flipper_format_read_hex
	mov	r4, r0
	mov	r0, r5
	bl	furi_string_free
	mov	r0, r4
	add	sp, sp, #8
	@ sp needed
	pop	{r4, r5, r6, pc}
.L148:
	.align	2
.L147:
	.word	.LC19
	.word	.LC18
	.word	.LC17
	.size	mf_desfire_key_version_load, .-mf_desfire_key_version_load
	.section	.rodata.mf_desfire_file_count_load.str1.1,"aMS",%progbits,1
.LC20:
	.ascii	"File IDs\000"
	.section	.text.mf_desfire_file_count_load,"ax",%progbits
	.align	1
	.global	mf_desfire_file_count_load
	.syntax unified
	.thumb
	.thumb_func
	.type	mf_desfire_file_count_load, %function
mf_desfire_file_count_load:
	@ args = 0, pretend = 0, frame = 8
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r4, r5, r6, r7, r8, lr}
	mov	r7, r0
	mov	r4, r2
	ldr	r0, .L158
	ldr	r2, .L158+4
	mov	r5, r3
	bl	furi_string_alloc_printf
	mov	r6, r0
	cbz	r4, .L153
	bl	furi_string_get_cstr
	mov	r2, r5
	mov	r1, r0
	mov	r0, r4
	bl	mf_desfire_key_exist
	mov	r4, r0
	cbnz	r0, .L153
	mov	r0, r5
	bl	flipper_format_get_raw_stream
	movs	r2, #1
	add	r1, sp, #7
	mov	r8, r0
	bl	stream_read
	cmp	r0, #1
	bne	.L153
	mov	r2, r4
	mov	r1, #-1
	mov	r0, r8
	bl	stream_seek
	cbz	r0, .L153
	ldrb	r3, [sp, #7]	@ zero_extendqisi2
	cmp	r3, #10
	beq	.L154
.L153:
	mov	r0, r6
	bl	furi_string_get_cstr
	mov	r2, r7
	mov	r1, r0
	mov	r0, r5
	bl	flipper_format_get_value_count
	mov	r4, r0
.L154:
	mov	r0, r6
	bl	furi_string_free
	and	r0, r4, #1
	add	sp, sp, #8
	@ sp needed
	pop	{r4, r5, r6, r7, r8, pc}
.L159:
	.align	2
.L158:
	.word	.LC6
	.word	.LC20
	.size	mf_desfire_file_count_load, .-mf_desfire_file_count_load
	.section	.text.mf_desfire_file_ids_load,"ax",%progbits
	.align	1
	.global	mf_desfire_file_ids_load
	.syntax unified
	.thumb
	.thumb_func
	.type	mf_desfire_file_ids_load, %function
mf_desfire_file_ids_load:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, r6, r7, lr}
	mov	r6, r0
	mov	r7, r1
	ldr	r0, .L161
	mov	r1, r2
	ldr	r2, .L161+4
	mov	r4, r3
	bl	furi_string_alloc_printf
	mov	r5, r0
	bl	furi_string_get_cstr
	uxth	r3, r7
	mov	r1, r0
	mov	r2, r6
	mov	r0, r4
	bl	flipper_format_read_hex
	mov	r4, r0
	mov	r0, r5
	bl	furi_string_free
	mov	r0, r4
	pop	{r3, r4, r5, r6, r7, pc}
.L162:
	.align	2
.L161:
	.word	.LC6
	.word	.LC20
	.size	mf_desfire_file_ids_load, .-mf_desfire_file_ids_load
	.section	.rodata.mf_desfire_file_settings_load.str1.1,"aMS",%progbits,1
.LC21:
	.ascii	"Access Rights\000"
	.section	.text.mf_desfire_file_settings_load,"ax",%progbits
	.align	1
	.global	mf_desfire_file_settings_load
	.syntax unified
	.thumb
	.thumb_func
	.type	mf_desfire_file_settings_load, %function
mf_desfire_file_settings_load:
	@ args = 0, pretend = 0, frame = 8
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r2, r3, r4, r5, r6, r7, r8, lr}
	movs	r3, #2
	mov	r8, #0
	strd	r3, r8, [sp]
	ldr	r3, .L179
	mov	r5, r0
	mov	r7, r1
	mov	r6, r2
	bl	mf_desfire_fields
	cbz	r0, .L164
	ldr	r2, .L179+4
	ldr	r0, .L179+8
	mov	r1, r7
	bl	furi_string_alloc_printf
	str	r8, [sp, #12]
	mov	r4, r0
	bl	furi_string_get_cstr
	add	r2, sp, #12
	mov	r1, r0
	mov	r0, r6
	bl	flipper_format_get_value_count
	cbz	r0, .L165
	ldr	r3, [sp, #12]
	cbz	r3, .L165
	ands	r8, r3, #1
	bne	.L165
	mov	r0, r4
	bl	furi_string_get_cstr
	ldrh	r3, [sp, #12]
	mov	r1, r0
	adds	r2, r5, #2
	mov	r0, r6
	bl	flipper_format_read_hex
	cbz	r0, .L165
	ldr	r2, [sp, #12]
	lsrs	r2, r2, #1
	strb	r2, [r5, #30]
	mov	r0, r4
	bl	furi_string_free
	mov	r3, r8
	mov	r2, r6
	mov	r1, r7
	mov	r0, r5
	bl	mf_desfire_file_type_fields
.L166:
	and	r0, r0, #1
.L164:
	add	sp, sp, #16
	@ sp needed
	pop	{r4, r5, r6, r7, r8, pc}
.L165:
	mov	r0, r4
	bl	furi_string_free
	movs	r0, #0
	b	.L166
.L180:
	.align	2
.L179:
	.word	mf_desfire_file_fields
	.word	.LC21
	.word	.LC6
	.size	mf_desfire_file_settings_load, .-mf_desfire_file_settings_load
	.section	.text.mf_desfire_file_data_load,"ax",%progbits
	.align	1
	.global	mf_desfire_file_data_load
	.syntax unified
	.thumb
	.thumb_func
	.type	mf_desfire_file_data_load, %function
mf_desfire_file_data_load:
	@ args = 0, pretend = 0, frame = 8
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r4, r5, r6, lr}
	mov	r6, r0
	mov	r0, r2
	mov	r2, r3
	mov	r5, r1
	mov	r4, r3
	bl	mf_desfire_key_exist
	cbz	r0, .L186
	add	r2, sp, #4
	mov	r1, r5
	mov	r0, r4
	bl	flipper_format_get_value_count
	cbnz	r0, .L183
.L185:
	movs	r0, #0
.L184:
	add	sp, sp, #8
	@ sp needed
	pop	{r4, r5, r6, pc}
.L183:
	ldr	r1, [sp, #4]
	ldr	r0, [r6]
	bl	simple_array_init
	ldr	r0, [r6]
	bl	simple_array_get_data
	ldrh	r3, [sp, #4]
	mov	r2, r0
	mov	r1, r5
	mov	r0, r4
	bl	flipper_format_read_hex
	cmp	r0, #0
	bne	.L184
	b	.L185
.L186:
	movs	r0, #1
	b	.L184
	.size	mf_desfire_file_data_load, .-mf_desfire_file_data_load
	.section	.rodata.mf_desfire_application_count_load.str1.1,"aMS",%progbits,1
.LC22:
	.ascii	"Application Count\000"
	.section	.text.mf_desfire_application_count_load,"ax",%progbits
	.align	1
	.global	mf_desfire_application_count_load
	.syntax unified
	.thumb
	.thumb_func
	.type	mf_desfire_application_count_load, %function
mf_desfire_application_count_load:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	mov	r2, r0
	movs	r3, #1
	mov	r0, r1
	ldr	r1, .L188
	b	flipper_format_read_uint32
.L189:
	.align	2
.L188:
	.word	.LC22
	.size	mf_desfire_application_count_load, .-mf_desfire_application_count_load
	.section	.rodata.mf_desfire_application_ids_load.str1.1,"aMS",%progbits,1
.LC23:
	.ascii	"Application IDs\000"
	.section	.text.mf_desfire_application_ids_load,"ax",%progbits
	.align	1
	.global	mf_desfire_application_ids_load
	.syntax unified
	.thumb
	.thumb_func
	.type	mf_desfire_application_ids_load, %function
mf_desfire_application_ids_load:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	push	{r4}
	add	r1, r1, r1, lsl #1
	mov	r4, r0
	uxth	r3, r1
	mov	r0, r2
	ldr	r1, .L191
	mov	r2, r4
	ldr	r4, [sp], #4
	b	flipper_format_read_hex
.L192:
	.align	2
.L191:
	.word	.LC23
	.size	mf_desfire_application_ids_load, .-mf_desfire_application_ids_load
	.section	.rodata.mf_desfire_application_load.str1.1,"aMS",%progbits,1
.LC24:
	.ascii	"File\000"
.LC25:
	.ascii	"%s %s %u\000"
	.section	.text.mf_desfire_application_load,"ax",%progbits
	.align	1
	.global	mf_desfire_application_load
	.syntax unified
	.thumb
	.thumb_func
	.type	mf_desfire_application_load, %function
mf_desfire_application_load:
	@ args = 0, pretend = 0, frame = 8
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, r8, r9, r10, fp, lr}
	sub	sp, sp, #20
	mov	r4, r0
	mov	r8, r1
	mov	r10, r2
	mov	r6, r3
	bl	furi_string_alloc
	mov	r3, r6
	mov	r9, r0
	mov	r2, r10
	mov	r1, r8
	mov	r0, r4
	bl	mf_desfire_key_settings_load
	mov	r5, r0
	cmp	r0, #0
	beq	.L194
	ldrb	fp, [r4, #5]	@ zero_extendqisi2
	cmp	fp, #0
	bne	.L195
.L200:
	mov	r3, r6
	mov	r2, r10
	mov	r1, r8
	add	r0, sp, #12
	bl	mf_desfire_file_count_load
	cmp	r0, #0
	beq	.L203
	ldr	r1, [sp, #12]
	ldr	r0, [r4, #12]
	bl	simple_array_init
	ldr	r0, [r4, #12]
	bl	simple_array_get_data
	ldr	r1, [sp, #12]
	mov	r3, r6
	mov	r2, r8
	bl	mf_desfire_file_ids_load
	mov	r5, r0
	cmp	r0, #0
	beq	.L194
	ldr	r1, [sp, #12]
	ldr	r0, [r4, #16]
	bl	simple_array_init
	ldr	r1, [sp, #12]
	ldr	r0, [r4, #20]
	bl	simple_array_init
	movs	r7, #0
.L201:
	ldr	r3, [sp, #12]
	cmp	r3, r7
	bls	.L204
	mov	r1, r7
	ldr	r0, [r4, #12]
	bl	simple_array_cget
	ldrb	r3, [r0]	@ zero_extendqisi2
	ldr	r1, .L219
	str	r3, [sp]
	mov	r2, r8
	ldr	r3, .L219+4
	mov	r0, r9
	bl	furi_string_printf
	mov	r1, r7
	ldr	r0, [r4, #16]
	bl	simple_array_get
	mov	fp, r0
	mov	r0, r9
	bl	furi_string_get_cstr
	mov	r2, r6
	mov	r1, r0
	mov	r0, fp
	bl	mf_desfire_file_settings_load
	cbnz	r0, .L202
.L204:
	ldr	r3, [sp, #12]
	cmp	r3, r7
	bne	.L194
.L203:
	mov	r0, r9
	bl	furi_string_free
	mov	r0, r5
	add	sp, sp, #20
	@ sp needed
	pop	{r4, r5, r6, r7, r8, r9, r10, fp, pc}
.L195:
	ldr	r0, [r4, #8]
	mov	r1, fp
	bl	simple_array_init
	movs	r7, #0
.L199:
	mov	r1, r7
	ldr	r0, [r4, #8]
	bl	simple_array_get
	mov	r3, r6
	mov	r2, r7
	mov	r1, r8
	bl	mf_desfire_key_version_load
	cbz	r0, .L198
	adds	r7, r7, #1
	cmp	fp, r7
	bhi	.L199
.L198:
	cmp	fp, r7
	beq	.L200
.L194:
	movs	r5, #0
	b	.L203
.L202:
	mov	r1, r7
	ldr	r0, [r4, #20]
	bl	simple_array_get
	mov	fp, r0
	mov	r0, r9
	bl	furi_string_get_cstr
	mov	r3, r6
	mov	r1, r0
	mov	r2, r10
	mov	r0, fp
	bl	mf_desfire_file_data_load
	cmp	r0, #0
	beq	.L204
	adds	r7, r7, #1
	b	.L201
.L220:
	.align	2
.L219:
	.word	.LC25
	.word	.LC24
	.size	mf_desfire_application_load, .-mf_desfire_application_load
	.section	.text.mf_desfire_version_save,"ax",%progbits
	.align	1
	.global	mf_desfire_version_save
	.syntax unified
	.thumb
	.thumb_func
	.type	mf_desfire_version_save, %function
mf_desfire_version_save:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	mov	r2, r0
	movs	r3, #28
	mov	r0, r1
	ldr	r1, .L222
	b	flipper_format_write_hex
.L223:
	.align	2
.L222:
	.word	.LC14
	.size	mf_desfire_version_save, .-mf_desfire_version_save
	.section	.text.mf_desfire_free_memory_save,"ax",%progbits
	.align	1
	.global	mf_desfire_free_memory_save
	.syntax unified
	.thumb
	.thumb_func
	.type	mf_desfire_free_memory_save, %function
mf_desfire_free_memory_save:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	mov	r2, r0
	mov	r0, r1
	ldrb	r3, [r2, #4]	@ zero_extendqisi2
	cbz	r3, .L225
	ldr	r1, .L226
	movs	r3, #1
	b	flipper_format_write_uint32
.L225:
	movs	r0, #1
	bx	lr
.L227:
	.align	2
.L226:
	.word	.LC15
	.size	mf_desfire_free_memory_save, .-mf_desfire_free_memory_save
	.section	.text.mf_desfire_key_settings_save,"ax",%progbits
	.align	1
	.global	mf_desfire_key_settings_save
	.syntax unified
	.thumb
	.thumb_func
	.type	mf_desfire_key_settings_save, %function
mf_desfire_key_settings_save:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r2, lr}
	mov	ip, #1
	movs	r3, #7
	strd	r3, ip, [sp]
	ldr	r3, .L229
	bl	mf_desfire_fields
	add	sp, sp, #12
	@ sp needed
	ldr	pc, [sp], #4
.L230:
	.align	2
.L229:
	.word	mf_desfire_key_fields
	.size	mf_desfire_key_settings_save, .-mf_desfire_key_settings_save
	.section	.text.mf_desfire_key_version_save,"ax",%progbits
	.align	1
	.global	mf_desfire_key_version_save
	.syntax unified
	.thumb
	.thumb_func
	.type	mf_desfire_key_version_save, %function
mf_desfire_key_version_save:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r4, r5, r6, lr}
	mov	r4, r3
	ldr	r3, .L232
	str	r3, [sp]
	mov	r6, r0
	mov	r3, r2
	ldr	r0, .L232+4
	ldr	r2, .L232+8
	bl	furi_string_alloc_printf
	mov	r5, r0
	bl	furi_string_get_cstr
	movs	r3, #1
	mov	r1, r0
	mov	r2, r6
	mov	r0, r4
	bl	flipper_format_write_hex
	mov	r4, r0
	mov	r0, r5
	bl	furi_string_free
	mov	r0, r4
	add	sp, sp, #8
	@ sp needed
	pop	{r4, r5, r6, pc}
.L233:
	.align	2
.L232:
	.word	.LC19
	.word	.LC18
	.word	.LC17
	.size	mf_desfire_key_version_save, .-mf_desfire_key_version_save
	.section	.text.mf_desfire_file_ids_save,"ax",%progbits
	.align	1
	.global	mf_desfire_file_ids_save
	.syntax unified
	.thumb
	.thumb_func
	.type	mf_desfire_file_ids_save, %function
mf_desfire_file_ids_save:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, r6, r7, lr}
	mov	r6, r0
	mov	r7, r1
	ldr	r0, .L235
	mov	r1, r2
	ldr	r2, .L235+4
	mov	r4, r3
	bl	furi_string_alloc_printf
	mov	r5, r0
	bl	furi_string_get_cstr
	uxth	r3, r7
	mov	r1, r0
	mov	r2, r6
	mov	r0, r4
	bl	flipper_format_write_hex
	mov	r4, r0
	mov	r0, r5
	bl	furi_string_free
	mov	r0, r4
	pop	{r3, r4, r5, r6, r7, pc}
.L236:
	.align	2
.L235:
	.word	.LC6
	.word	.LC20
	.size	mf_desfire_file_ids_save, .-mf_desfire_file_ids_save
	.section	.text.mf_desfire_file_settings_save,"ax",%progbits
	.align	1
	.global	mf_desfire_file_settings_save
	.syntax unified
	.thumb
	.thumb_func
	.type	mf_desfire_file_settings_save, %function
mf_desfire_file_settings_save:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r2, r4, r5, r6, r7, r8, r9, lr}
	movs	r3, #2
	mov	r8, #1
	strd	r3, r8, [sp]
	ldr	r3, .L244
	mov	r5, r0
	mov	r6, r1
	mov	r7, r2
	bl	mf_desfire_fields
	cbz	r0, .L238
	ldr	r2, .L244+4
	ldr	r0, .L244+8
	mov	r1, r6
	bl	furi_string_alloc_printf
	mov	r9, r0
	bl	furi_string_get_cstr
	ldrb	r3, [r5, #30]	@ zero_extendqisi2
	mov	r1, r0
	lsl	r3, r3, r8
	adds	r2, r5, #2
	mov	r0, r7
	bl	flipper_format_write_hex
	mov	r4, r0
	mov	r0, r9
	bl	furi_string_free
	cbz	r4, .L240
	mov	r3, r8
	mov	r2, r7
	mov	r1, r6
	mov	r0, r5
	bl	mf_desfire_file_type_fields
.L239:
	and	r0, r0, #1
.L238:
	add	sp, sp, #12
	@ sp needed
	pop	{r4, r5, r6, r7, r8, r9, pc}
.L240:
	mov	r0, r4
	b	.L239
.L245:
	.align	2
.L244:
	.word	mf_desfire_file_fields
	.word	.LC21
	.word	.LC6
	.size	mf_desfire_file_settings_save, .-mf_desfire_file_settings_save
	.section	.text.mf_desfire_file_data_save,"ax",%progbits
	.align	1
	.global	mf_desfire_file_data_save
	.syntax unified
	.thumb
	.thumb_func
	.type	mf_desfire_file_data_save, %function
mf_desfire_file_data_save:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, r8, lr}
	mov	r5, r0
	ldr	r0, [r0]
	mov	r7, r1
	mov	r6, r2
	bl	simple_array_get_count
	mov	r4, r0
	cbz	r0, .L247
	ldr	r0, [r5]
	bl	simple_array_cget_data
	uxth	r3, r4
	mov	r2, r0
	mov	r1, r7
	mov	r0, r6
	pop	{r4, r5, r6, r7, r8, lr}
	b	flipper_format_write_hex
.L247:
	movs	r0, #1
	pop	{r4, r5, r6, r7, r8, pc}
	.size	mf_desfire_file_data_save, .-mf_desfire_file_data_save
	.section	.text.mf_desfire_application_count_save,"ax",%progbits
	.align	1
	.global	mf_desfire_application_count_save
	.syntax unified
	.thumb
	.thumb_func
	.type	mf_desfire_application_count_save, %function
mf_desfire_application_count_save:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	mov	r2, r0
	movs	r3, #1
	mov	r0, r1
	ldr	r1, .L249
	b	flipper_format_write_uint32
.L250:
	.align	2
.L249:
	.word	.LC22
	.size	mf_desfire_application_count_save, .-mf_desfire_application_count_save
	.section	.text.mf_desfire_application_ids_save,"ax",%progbits
	.align	1
	.global	mf_desfire_application_ids_save
	.syntax unified
	.thumb
	.thumb_func
	.type	mf_desfire_application_ids_save, %function
mf_desfire_application_ids_save:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	push	{r4}
	add	r1, r1, r1, lsl #1
	mov	r4, r0
	uxth	r3, r1
	mov	r0, r2
	ldr	r1, .L252
	mov	r2, r4
	ldr	r4, [sp], #4
	b	flipper_format_write_hex
.L253:
	.align	2
.L252:
	.word	.LC23
	.size	mf_desfire_application_ids_save, .-mf_desfire_application_ids_save
	.section	.text.mf_desfire_application_save,"ax",%progbits
	.align	1
	.global	mf_desfire_application_save
	.syntax unified
	.thumb
	.thumb_func
	.type	mf_desfire_application_save, %function
mf_desfire_application_save:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r2, r4, r5, r6, r7, r8, r9, r10, fp, lr}
	mov	r5, r0
	mov	r9, r1
	mov	r7, r2
	bl	furi_string_alloc
	mov	r2, r7
	mov	r8, r0
	mov	r1, r9
	mov	r0, r5
	bl	mf_desfire_key_settings_save
	cbnz	r0, .L255
.L259:
	movs	r4, #0
.L256:
	mov	r0, r8
	bl	furi_string_free
	mov	r0, r4
	add	sp, sp, #12
	@ sp needed
	pop	{r4, r5, r6, r7, r8, r9, r10, fp, pc}
.L255:
	ldrb	r6, [r5, #5]	@ zero_extendqisi2
	movs	r4, #0
.L257:
	cmp	r4, r6
	bcc	.L261
	bne	.L259
	ldr	r0, [r5, #12]
	bl	simple_array_get_count
	mov	r4, r0
	cbz	r0, .L268
	ldr	r0, [r5, #12]
	bl	simple_array_get_data
	mov	r3, r7
	mov	r2, r9
	mov	r1, r4
	bl	mf_desfire_file_ids_save
	cmp	r0, #0
	beq	.L259
	ldr	fp, .L275+4
	movs	r6, #0
	b	.L264
.L261:
	mov	r1, r4
	ldr	r0, [r5, #8]
	bl	simple_array_cget
	mov	r3, r7
	mov	r2, r4
	mov	r1, r9
	bl	mf_desfire_key_version_save
	cmp	r0, #0
	beq	.L259
	adds	r4, r4, #1
	b	.L257
.L268:
	mov	r6, r0
	b	.L263
.L265:
	mov	r1, r6
	ldr	r0, [r5, #20]
	bl	simple_array_cget
	mov	r10, r0
	mov	r0, r8
	bl	furi_string_get_cstr
	mov	r2, r7
	mov	r1, r0
	mov	r0, r10
	bl	mf_desfire_file_data_save
	cbz	r0, .L263
	adds	r6, r6, #1
.L264:
	cmp	r6, r4
	beq	.L263
	mov	r1, r6
	ldr	r0, [r5, #12]
	bl	simple_array_cget
	ldrb	r3, [r0]	@ zero_extendqisi2
	str	r3, [sp]
	mov	r2, r9
	ldr	r3, .L275
	mov	r1, fp
	mov	r0, r8
	bl	furi_string_printf
	mov	r1, r6
	ldr	r0, [r5, #16]
	bl	simple_array_cget
	mov	r10, r0
	mov	r0, r8
	bl	furi_string_get_cstr
	mov	r2, r7
	mov	r1, r0
	mov	r0, r10
	bl	mf_desfire_file_settings_save
	cmp	r0, #0
	bne	.L265
.L263:
	subs	r3, r4, r6
	rsbs	r4, r3, #0
	adcs	r4, r4, r3
	b	.L256
.L276:
	.align	2
.L275:
	.word	.LC24
	.word	.LC25
	.size	mf_desfire_application_save, .-mf_desfire_application_save
	.section	.rodata.CSWTCH.49,"a"
	.type	CSWTCH.49, %object
	.size	CSWTCH.49, 4
CSWTCH.49:
	.byte	4
	.byte	3
	.byte	3
	.byte	3
	.section	.rodata.CSWTCH.48,"a"
	.align	2
	.type	CSWTCH.48, %object
	.size	CSWTCH.48, 16
CSWTCH.48:
	.word	mf_desfire_file_value_fields
	.word	mf_desfire_file_record_fields
	.word	mf_desfire_file_record_fields
	.word	mf_desfire_file_mac_fields
	.global	mf_desfire_application_array_config
	.section	.rodata.mf_desfire_application_array_config,"a"
	.align	2
	.type	mf_desfire_application_array_config, %object
	.size	mf_desfire_application_array_config, 16
mf_desfire_application_array_config:
	.word	mf_desfire_application_init
	.word	mf_desfire_application_reset
	.word	mf_desfire_application_copy
	.word	24
	.global	mf_desfire_file_data_array_config
	.section	.rodata.mf_desfire_file_data_array_config,"a"
	.align	2
	.type	mf_desfire_file_data_array_config, %object
	.size	mf_desfire_file_data_array_config, 16
mf_desfire_file_data_array_config:
	.word	mf_desfire_file_data_init
	.word	mf_desfire_file_data_reset
	.word	mf_desfire_file_data_copy
	.word	64
	.global	mf_desfire_file_settings_array_config
	.section	.rodata.mf_desfire_file_settings_array_config,"a"
	.align	2
	.type	mf_desfire_file_settings_array_config, %object
	.size	mf_desfire_file_settings_array_config, 16
mf_desfire_file_settings_array_config:
	.word	0
	.word	0
	.word	0
	.word	48
	.global	mf_desfire_file_id_array_config
	.section	.rodata.mf_desfire_file_id_array_config,"a"
	.align	2
	.type	mf_desfire_file_id_array_config, %object
	.size	mf_desfire_file_id_array_config, 16
mf_desfire_file_id_array_config:
	.word	0
	.word	0
	.word	0
	.word	1
	.global	mf_desfire_app_id_array_config
	.section	.rodata.mf_desfire_app_id_array_config,"a"
	.align	2
	.type	mf_desfire_app_id_array_config, %object
	.size	mf_desfire_app_id_array_config, 16
mf_desfire_app_id_array_config:
	.word	0
	.word	0
	.word	0
	.word	3
	.global	mf_desfire_key_version_array_config
	.section	.rodata.mf_desfire_key_version_array_config,"a"
	.align	2
	.type	mf_desfire_key_version_array_config, %object
	.size	mf_desfire_key_version_array_config, 16
mf_desfire_key_version_array_config:
	.word	0
	.word	0
	.word	0
	.word	1
	.section	.rodata.str1.1,"aMS",%progbits,1
.LC26:
	.ascii	"Key Option\000"
.LC27:
	.ascii	"Key Version\000"
.LC28:
	.ascii	"Counter Limit\000"
	.section	.rodata.mf_desfire_file_mac_fields,"a"
	.align	2
	.type	mf_desfire_file_mac_fields, %object
	.size	mf_desfire_file_mac_fields, 24
mf_desfire_file_mac_fields:
	.word	.LC26
	.byte	2
	.byte	1
	.short	32
	.word	.LC27
	.byte	2
	.byte	1
	.short	33
	.word	.LC28
	.byte	5
	.byte	1
	.short	36
	.section	.rodata.str1.1
.LC29:
	.ascii	"Size\000"
.LC30:
	.ascii	"Max\000"
.LC31:
	.ascii	"Cur\000"
	.section	.rodata.mf_desfire_file_record_fields,"a"
	.align	2
	.type	mf_desfire_file_record_fields, %object
	.size	mf_desfire_file_record_fields, 24
mf_desfire_file_record_fields:
	.word	.LC29
	.byte	5
	.byte	1
	.short	32
	.word	.LC30
	.byte	5
	.byte	1
	.short	36
	.word	.LC31
	.byte	5
	.byte	1
	.short	40
	.section	.rodata.str1.1
.LC32:
	.ascii	"Hi Limit\000"
.LC33:
	.ascii	"Lo Limit\000"
.LC34:
	.ascii	"Limited Credit Value\000"
.LC35:
	.ascii	"Limited Credit Enabled\000"
	.section	.rodata.mf_desfire_file_value_fields,"a"
	.align	2
	.type	mf_desfire_file_value_fields, %object
	.size	mf_desfire_file_value_fields, 32
mf_desfire_file_value_fields:
	.word	.LC32
	.byte	5
	.byte	1
	.short	36
	.word	.LC33
	.byte	5
	.byte	1
	.short	32
	.word	.LC34
	.byte	5
	.byte	1
	.short	40
	.word	.LC35
	.byte	7
	.byte	1
	.short	44
	.section	.rodata.mf_desfire_file_data_fields,"a"
	.align	2
	.type	mf_desfire_file_data_fields, %object
	.size	mf_desfire_file_data_fields, 8
mf_desfire_file_data_fields:
	.word	.LC29
	.byte	5
	.byte	1
	.short	32
	.section	.rodata.str1.1
.LC36:
	.ascii	"Type\000"
.LC37:
	.ascii	"Communication Settings\000"
	.section	.rodata.mf_desfire_file_fields,"a"
	.align	2
	.type	mf_desfire_file_fields, %object
	.size	mf_desfire_file_fields, 16
mf_desfire_file_fields:
	.word	.LC36
	.byte	2
	.byte	1
	.short	0
	.word	.LC37
	.byte	2
	.byte	1
	.short	1
	.section	.rodata.str1.1
.LC38:
	.ascii	"Change Key ID\000"
.LC39:
	.ascii	"Config Changeable\000"
.LC40:
	.ascii	"Free Create Delete\000"
.LC41:
	.ascii	"Free Directory List\000"
.LC42:
	.ascii	"Key Changeable\000"
.LC43:
	.ascii	"Max Keys\000"
	.section	.rodata.mf_desfire_key_fields,"a"
	.align	2
	.type	mf_desfire_key_fields, %object
	.size	mf_desfire_key_fields, 56
mf_desfire_key_fields:
	.word	.LC38
	.byte	2
	.byte	1
	.short	4
	.word	.LC39
	.byte	7
	.byte	1
	.short	3
	.word	.LC40
	.byte	7
	.byte	1
	.short	2
	.word	.LC41
	.byte	7
	.byte	1
	.short	1
	.word	.LC42
	.byte	7
	.byte	1
	.short	0
	.word	.LC16
	.byte	2
	.byte	1
	.short	6
	.word	.LC43
	.byte	2
	.byte	1
	.short	5
@ The same code is also used as:
	.global	mf_plus_version_load
	.thumb_set	mf_plus_version_load, mf_desfire_version_load
	.global	mf_plus_version_save
	.thumb_set	mf_plus_version_save, mf_desfire_version_save
