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
	bne	.L45
	mov	r0, r5
	mov	r1, r4
	bl	bit_buffer_write_bytes
	ldrb	r0, [r4, #1]	@ zero_extendqisi2
	and	r0, r0, #15
	subs	r3, r0, #1
	rsbs	r0, r3, #0
	adcs	r0, r0, r3
.L44:
	pop	{r3, r4, r5, pc}
.L45:
	movs	r0, #0
	b	.L44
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
	bne	.L47
	add	r1, sp, #4
	mov	r0, r5
	bl	bit_buffer_write_bytes
	ldr	r3, [sp, #4]
	ubfx	r3, r3, #0, #24
	str	r3, [r4]
.L47:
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
	bne	.L49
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
.L49:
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
	bne	.L52
	mov	r1, r5
	mov	r0, r4
	bl	bit_buffer_write_bytes
.L52:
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
	bcc	.L54
	movs	r3, #3
	subs	r2, r4, #3
	mov	r1, r6
	mov	r0, r5
	bl	bit_buffer_write_bytes_mid
.L54:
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
	bcc	.L56
	movs	r3, #1
	mov	r2, r5
	mov	r1, r6
	mov	r0, r4
	bl	bit_buffer_write_bytes_mid
.L56:
	mov	r0, r7
	pop	{r3, r4, r5, r6, r7, pc}
	.size	mf_desfire_file_id_parse, .-mf_desfire_file_id_parse
	.section	.rodata.mf_desfire_file_settings_parse.str1.1,"aMS",%progbits,1
.LC6:
	.ascii	"File settings size %zu less than minimum %zu\000"
.LC7:
	.ascii	"MfDesfire\000"
.LC8:
	.ascii	"Unknown file type: %02x\000"
.LC9:
	.ascii	"Has additional rights: %d\000"
.LC10:
	.ascii	"Unexpected command length: %zu\000"
.LC11:
	.ascii	"%02X \000"
.LC12:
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
	bhi	.L58
	movs	r3, #6
	str	r3, [sp]
	ldr	r2, .L76
	ldr	r1, .L76+4
	mov	r3, r9
	movs	r0, #2
	bl	furi_log_print_format
.L59:
	movs	r0, #0
	b	.L72
.L58:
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
	bhi	.L60
	ldrb	r3, [r6, #6]	@ zero_extendqisi2
	ldrh	r2, [r6, #4]	@ unaligned
	strh	r2, [sp, #16]	@ unaligned
	strb	r3, [sp, #18]
	ldr	r3, [sp, #16]
	ubfx	r3, r3, #0, #24
	str	r3, [sp, #64]
	movs	r4, #7
.L61:
	cmp	r7, #0
	bge	.L68
	mov	r1, r4
	mov	r0, r8
	bl	bit_buffer_get_byte
	ldr	r2, .L76+8
	ldr	r1, .L76+4
	mov	r3, r0
	mov	r7, r0
	movs	r0, #5
	bl	furi_log_print_format
	sxth	r1, r7
	adds	r3, r4, #1
	add	r3, r3, r1, lsl #1
	cmp	r3, r9
	lsl	r2, r1, #1
	beq	.L69
	ldr	r2, .L76+12
	ldr	r1, .L76+4
	ldr	r5, .L76+16
	mov	r3, r9
	movs	r0, #3
	bl	furi_log_print_format
	movs	r4, #0
.L70:
	mov	r0, r8
	bl	bit_buffer_get_size_bytes
	cmp	r0, r4
	bhi	.L71
	ldr	r0, .L76+20
	bl	puts
	b	.L59
.L60:
	cmp	r3, #2
	bne	.L62
	adds	r3, r6, #4
	add	r2, sp, #16
	add	ip, r6, #12
.L63:
	ldr	r0, [r3]	@ unaligned
	ldr	r1, [r3, #4]	@ unaligned
	mov	r4, r2
	stmia	r4!, {r0, r1}
	adds	r3, r3, #8
	cmp	r3, ip
	mov	r2, r4
	bne	.L63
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
	b	.L61
.L62:
	subs	r2, r3, #3
	cmp	r2, #1
	bhi	.L64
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
	b	.L61
.L64:
	cmp	r3, #5
	bne	.L65
	ldrh	r3, [r6, #4]	@ unaligned
	strh	r3, [sp, #16]	@ movhi
	uxtb	r2, r3
	ubfx	r3, r3, #8, #8
	strb	r3, [sp, #65]
	lsls	r3, r1, #26
	strb	r2, [sp, #64]
	bpl	.L73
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
.L66:
	adds	r4, r4, #2
	b	.L61
.L73:
	movs	r4, #4
	b	.L66
.L65:
	ldr	r2, .L76+24
	ldr	r1, .L76+4
	movs	r0, #3
	bl	furi_log_print_format
	b	.L59
.L71:
	mov	r1, r4
	mov	r0, r8
	bl	bit_buffer_get_byte
	mov	r1, r0
	mov	r0, r5
	bl	printf
	adds	r4, r4, #1
	b	.L70
.L69:
	cmp	r7, #13
	bhi	.L59
	adds	r1, r6, r4
	add	r0, sp, #36
	bl	memcpy
	ldrb	r3, [sp, #62]	@ zero_extendqisi2
	add	r7, r7, r3
	strb	r7, [sp, #62]
.L68:
	add	r4, sp, #32
	ldmia	r4!, {r0, r1, r2, r3}
	stmia	r5!, {r0, r1, r2, r3}
	ldmia	r4!, {r0, r1, r2, r3}
	stmia	r5!, {r0, r1, r2, r3}
	ldm	r4, {r0, r1, r2, r3}
	stm	r5, {r0, r1, r2, r3}
	movs	r0, #1
.L72:
	add	sp, sp, #84
	@ sp needed
	pop	{r4, r5, r6, r7, r8, r9, pc}
.L77:
	.align	2
.L76:
	.word	.LC6
	.word	.LC7
	.word	.LC9
	.word	.LC10
	.word	.LC11
	.word	.LC12
	.word	.LC8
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
	cbz	r0, .L79
	mov	r1, r0
	ldr	r0, [r6]
	bl	simple_array_init
	ldr	r0, [r6]
	bl	simple_array_get_data
	mov	r2, r4
	mov	r1, r0
	mov	r0, r5
	bl	bit_buffer_write_bytes
.L79:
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
	beq	.L85
	bl	memmgr_heap_get_max_free_block
	add	r3, r8, #772
	cmp	r0, r3
	bcc	.L85
	mov	r0, #772
	bl	malloc
	movs	r2, #1
	mov	r5, r0
	movs	r1, #0
	mov	r0, r6
	bl	stream_seek
	str	r0, [sp, #4]
	cmp	r0, #0
	beq	.L115
	movs	r7, #0
	mov	r4, r7
	mov	r9, r7
	b	.L87
.L101:
	adds	r3, r7, #2
	add	r7, r7, r0
	adds	r2, r7, #2
	add	fp, sp, #56
	str	r2, [sp, #12]
.L100:
	ldrb	r2, [fp], #1	@ zero_extendqisi2
	cmp	r2, #10
	beq	.L106
	cbnz	r4, .L89
	cmp	r2, #13
	beq	.L89
	cmp	r2, #58
	bne	.L90
	add	r2, r9, #120
	add	r2, sp, r2
	cmp	r8, r3
	strb	r4, [r2, #-96]
	bcc	.L92
	add	r2, sp, #20
	add	r1, sp, #16
	add	r0, sp, #24
	str	r3, [sp, #8]
	bl	mf_desfire_key_index_parse
	ldr	r3, [sp, #8]
	cbz	r0, .L92
	ldrd	r0, r2, [sp, #16]
	mov	r1, r5
	str	r2, [sp, #8]
	ldr	r2, [r1], #4
	mov	lr, #12
.L94:
	cmp	r4, r2
	beq	.L95
	mul	ip, lr, r4
	ldr	ip, [r1, ip]
	cmp	r0, ip
	bne	.L96
.L97:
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
.L92:
	ldr	r4, [sp, #4]
.L89:
	ldr	r2, [sp, #12]
	adds	r3, r3, #1
	cmp	r3, r2
	bne	.L100
.L87:
	movs	r2, #64
	add	r1, sp, #56
	mov	r0, r6
	bl	stream_read
	cmp	r0, #0
	bne	.L101
	cmp	r8, r7
	beq	.L102
.L115:
	movs	r2, #1
	mov	r1, r10
	mov	r0, r6
	bl	stream_seek
.L103:
	mov	r0, r5
	bl	free
.L85:
	movs	r5, #0
	b	.L83
.L96:
	adds	r4, r4, #1
	b	.L94
.L95:
	cmp	r4, #64
	beq	.L115
	adds	r1, r4, #1
	str	r1, [r5]
	movs	r1, #12
	mla	r1, r1, r4, r5
	str	r0, [r1, #4]
	b	.L97
.L90:
	cmp	r9, #30
	bhi	.L89
	add	r1, r9, #120
	add	r1, sp, r1
	add	r9, r9, #1
	strb	r2, [r1, #-96]
	b	.L89
.L106:
	movs	r4, #0
	mov	r9, r4
	b	.L89
.L102:
	movs	r2, #1
	mov	r1, r10
	mov	r0, r6
	bl	stream_seek
	cmp	r0, #0
	beq	.L103
.L83:
	mov	r0, r5
	add	sp, sp, #124
	@ sp needed
	pop	{r4, r5, r6, r7, r8, r9, r10, fp, pc}
	.size	mf_desfire_key_index_alloc, .-mf_desfire_key_index_alloc
	.section	.rodata.mf_desfire_version_load.str1.1,"aMS",%progbits,1
.LC13:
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
	ldr	r1, .L117
	b	flipper_format_read_hex
.L118:
	.align	2
.L117:
	.word	.LC13
	.size	mf_desfire_version_load, .-mf_desfire_version_load
	.section	.rodata.mf_desfire_free_memory_load.str1.1,"aMS",%progbits,1
.LC14:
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
	ldr	r1, .L121
	mov	r5, r2
	bl	mf_desfire_key_exist
	strb	r0, [r4, #4]
	cbz	r0, .L120
	mov	r2, r4
	mov	r0, r5
	ldr	r1, .L121
	pop	{r4, r5, r6, lr}
	movs	r3, #1
	b	flipper_format_read_uint32
.L120:
	movs	r0, #1
	pop	{r4, r5, r6, pc}
.L122:
	.align	2
.L121:
	.word	.LC14
	.size	mf_desfire_free_memory_load, .-mf_desfire_free_memory_load
	.section	.rodata.mf_desfire_key_settings_load.str1.1,"aMS",%progbits,1
.LC15:
	.ascii	"Change Key ID\000"
.LC16:
	.ascii	"%s %s\000"
.LC17:
	.ascii	"Config Changeable\000"
.LC18:
	.ascii	"Free Create Delete\000"
.LC19:
	.ascii	"Free Directory List\000"
.LC20:
	.ascii	"Key Changeable\000"
.LC21:
	.ascii	"Flags\000"
.LC22:
	.ascii	"Max Keys\000"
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
	push	{r4, r5, r6, r7, r8, lr}
	mov	r7, r1
	mov	r5, r3
	mov	r6, r0
	mov	r8, r2
	bl	furi_string_alloc
	ldr	r3, .L141
	ldr	r1, .L141+4
	mov	r2, r7
	mov	r4, r0
	bl	furi_string_printf
	mov	r0, r4
	bl	furi_string_get_cstr
	movs	r3, #1
	mov	r1, r0
	adds	r2, r6, #4
	mov	r0, r5
	bl	flipper_format_read_hex
	cbnz	r0, .L124
.L126:
	movs	r5, #0
.L125:
	mov	r0, r4
	bl	furi_string_free
	mov	r0, r5
	pop	{r4, r5, r6, r7, r8, pc}
.L124:
	ldr	r3, .L141+8
	ldr	r1, .L141+4
	mov	r2, r7
	mov	r0, r4
	bl	furi_string_printf
	mov	r0, r4
	bl	furi_string_get_cstr
	movs	r3, #1
	mov	r1, r0
	adds	r2, r6, #3
	mov	r0, r5
	bl	flipper_format_read_bool
	cmp	r0, #0
	beq	.L126
	ldr	r3, .L141+12
	ldr	r1, .L141+4
	mov	r2, r7
	mov	r0, r4
	bl	furi_string_printf
	mov	r0, r4
	bl	furi_string_get_cstr
	movs	r3, #1
	mov	r1, r0
	adds	r2, r6, #2
	mov	r0, r5
	bl	flipper_format_read_bool
	cmp	r0, #0
	beq	.L126
	ldr	r3, .L141+16
	ldr	r1, .L141+4
	mov	r2, r7
	mov	r0, r4
	bl	furi_string_printf
	mov	r0, r4
	bl	furi_string_get_cstr
	movs	r3, #1
	mov	r1, r0
	adds	r2, r6, r3
	mov	r0, r5
	bl	flipper_format_read_bool
	cmp	r0, #0
	beq	.L126
	ldr	r3, .L141+20
	ldr	r1, .L141+4
	mov	r2, r7
	mov	r0, r4
	bl	furi_string_printf
	mov	r0, r4
	bl	furi_string_get_cstr
	movs	r3, #1
	mov	r1, r0
	mov	r2, r6
	mov	r0, r5
	bl	flipper_format_read_bool
	cmp	r0, #0
	beq	.L126
	ldr	r1, .L141+4
	ldr	r3, .L141+24
	mov	r2, r7
	mov	r0, r4
	bl	furi_string_printf
	mov	r0, r4
	bl	furi_string_get_cstr
	mov	r2, r5
	mov	r1, r0
	mov	r0, r8
	bl	mf_desfire_key_exist
	cbnz	r0, .L127
.L128:
	ldr	r3, .L141+28
	ldr	r1, .L141+4
	mov	r2, r7
	mov	r0, r4
	bl	furi_string_printf
	mov	r0, r4
	bl	furi_string_get_cstr
	movs	r3, #1
	mov	r1, r0
	adds	r2, r6, #5
	mov	r0, r5
	bl	flipper_format_read_hex
	mov	r5, r0
	b	.L125
.L127:
	mov	r0, r4
	bl	furi_string_get_cstr
	movs	r3, #1
	mov	r1, r0
	adds	r2, r6, #6
	mov	r0, r5
	bl	flipper_format_read_hex
	cmp	r0, #0
	bne	.L128
	b	.L126
.L142:
	.align	2
.L141:
	.word	.LC15
	.word	.LC16
	.word	.LC17
	.word	.LC18
	.word	.LC19
	.word	.LC20
	.word	.LC21
	.word	.LC22
	.size	mf_desfire_key_settings_load, .-mf_desfire_key_settings_load
	.section	.rodata.mf_desfire_key_version_load.str1.1,"aMS",%progbits,1
.LC23:
	.ascii	"Key\000"
.LC24:
	.ascii	"%s %s %lu %s\000"
.LC25:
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
	ldr	r3, .L144
	str	r3, [sp]
	mov	r6, r0
	mov	r3, r2
	ldr	r0, .L144+4
	ldr	r2, .L144+8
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
.L145:
	.align	2
.L144:
	.word	.LC25
	.word	.LC24
	.word	.LC23
	.size	mf_desfire_key_version_load, .-mf_desfire_key_version_load
	.section	.rodata.mf_desfire_file_count_load.str1.1,"aMS",%progbits,1
.LC26:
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
	ldr	r0, .L155
	ldr	r2, .L155+4
	mov	r5, r3
	bl	furi_string_alloc_printf
	mov	r6, r0
	cbz	r4, .L150
	bl	furi_string_get_cstr
	mov	r2, r5
	mov	r1, r0
	mov	r0, r4
	bl	mf_desfire_key_exist
	mov	r4, r0
	cbnz	r0, .L150
	mov	r0, r5
	bl	flipper_format_get_raw_stream
	movs	r2, #1
	add	r1, sp, #7
	mov	r8, r0
	bl	stream_read
	cmp	r0, #1
	bne	.L150
	mov	r2, r4
	mov	r1, #-1
	mov	r0, r8
	bl	stream_seek
	cbz	r0, .L150
	ldrb	r3, [sp, #7]	@ zero_extendqisi2
	cmp	r3, #10
	beq	.L151
.L150:
	mov	r0, r6
	bl	furi_string_get_cstr
	mov	r2, r7
	mov	r1, r0
	mov	r0, r5
	bl	flipper_format_get_value_count
	mov	r4, r0
.L151:
	mov	r0, r6
	bl	furi_string_free
	and	r0, r4, #1
	add	sp, sp, #8
	@ sp needed
	pop	{r4, r5, r6, r7, r8, pc}
.L156:
	.align	2
.L155:
	.word	.LC16
	.word	.LC26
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
	ldr	r0, .L158
	mov	r1, r2
	ldr	r2, .L158+4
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
.L159:
	.align	2
.L158:
	.word	.LC16
	.word	.LC26
	.size	mf_desfire_file_ids_load, .-mf_desfire_file_ids_load
	.section	.rodata.mf_desfire_file_settings_load.str1.1,"aMS",%progbits,1
.LC27:
	.ascii	"Type\000"
.LC28:
	.ascii	"Communication Settings\000"
.LC29:
	.ascii	"Access Rights\000"
.LC30:
	.ascii	"Size\000"
.LC31:
	.ascii	"Hi Limit\000"
.LC32:
	.ascii	"Lo Limit\000"
.LC33:
	.ascii	"Limited Credit Value\000"
.LC34:
	.ascii	"Limited Credit Enabled\000"
.LC35:
	.ascii	"Max\000"
.LC36:
	.ascii	"Cur\000"
.LC37:
	.ascii	"Key Option\000"
.LC38:
	.ascii	"Key Version\000"
.LC39:
	.ascii	"Counter Limit\000"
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
	push	{r0, r1, r4, r5, r6, r7, r8, lr}
	mov	r7, r1
	mov	r6, r2
	mov	r5, r0
	bl	furi_string_alloc
	ldr	r3, .L210
	ldr	r1, .L210+4
	mov	r2, r7
	mov	r4, r0
	bl	furi_string_printf
	mov	r0, r4
	bl	furi_string_get_cstr
	movs	r3, #1
	mov	r1, r0
	mov	r2, r5
	mov	r0, r6
	bl	flipper_format_read_hex
	cmp	r0, #0
	beq	.L161
	ldr	r3, .L210+8
	ldr	r1, .L210+4
	mov	r2, r7
	mov	r0, r4
	bl	furi_string_printf
	mov	r0, r4
	bl	furi_string_get_cstr
	movs	r3, #1
	mov	r1, r0
	adds	r2, r5, r3
	mov	r0, r6
	bl	flipper_format_read_hex
	cmp	r0, #0
	beq	.L161
	ldr	r1, .L210+4
	ldr	r3, .L210+12
	mov	r2, r7
	mov	r0, r4
	bl	furi_string_printf
	movs	r3, #0
	mov	r0, r4
	str	r3, [sp, #4]
	bl	furi_string_get_cstr
	add	r2, sp, #4
	mov	r1, r0
	mov	r0, r6
	bl	flipper_format_get_value_count
	cmp	r0, #0
	beq	.L161
	ldr	r3, [sp, #4]
	cmp	r3, #0
	beq	.L161
	lsls	r3, r3, #31
	bmi	.L161
	mov	r0, r4
	bl	furi_string_get_cstr
	ldrh	r3, [sp, #4]
	mov	r1, r0
	adds	r2, r5, #2
	mov	r0, r6
	bl	flipper_format_read_hex
	mov	r8, r0
	cmp	r0, #0
	beq	.L161
	ldr	r3, [sp, #4]
	lsrs	r3, r3, #1
	strb	r3, [r5, #30]
	ldrb	r3, [r5]	@ zero_extendqisi2
	cmp	r3, #1
	bhi	.L162
	ldr	r3, .L210+16
	ldr	r1, .L210+4
	mov	r2, r7
	mov	r0, r4
	bl	furi_string_printf
	mov	r0, r4
	bl	furi_string_get_cstr
	movs	r3, #1
	mov	r1, r0
	add	r2, r5, #32
.L206:
	mov	r0, r6
	bl	flipper_format_read_uint32
	b	.L209
.L162:
	cmp	r3, #2
	bne	.L164
	ldr	r3, .L210+20
	ldr	r1, .L210+4
	mov	r2, r7
	mov	r0, r4
	bl	furi_string_printf
	mov	r0, r4
	bl	furi_string_get_cstr
	movs	r3, #1
	mov	r1, r0
	add	r2, r5, #36
	mov	r0, r6
	bl	flipper_format_read_uint32
	cbz	r0, .L161
	ldr	r3, .L210+24
	ldr	r1, .L210+4
	mov	r2, r7
	mov	r0, r4
	bl	furi_string_printf
	mov	r0, r4
	bl	furi_string_get_cstr
	movs	r3, #1
	mov	r1, r0
	add	r2, r5, #32
	mov	r0, r6
	bl	flipper_format_read_uint32
	cbz	r0, .L161
	ldr	r3, .L210+28
	ldr	r1, .L210+4
	mov	r2, r7
	mov	r0, r4
	bl	furi_string_printf
	mov	r0, r4
	bl	furi_string_get_cstr
	movs	r3, #1
	mov	r1, r0
	add	r2, r5, #40
	mov	r0, r6
	bl	flipper_format_read_uint32
	cbz	r0, .L161
	ldr	r3, .L210+32
	ldr	r1, .L210+4
	mov	r2, r7
	mov	r0, r4
	bl	furi_string_printf
	mov	r0, r4
	bl	furi_string_get_cstr
	movs	r3, #1
	mov	r1, r0
	add	r2, r5, #44
	mov	r0, r6
	bl	flipper_format_read_bool
.L209:
	cbnz	r0, .L163
.L161:
	mov	r8, #0
.L163:
	mov	r0, r4
	bl	furi_string_free
	mov	r0, r8
	add	sp, sp, #8
	@ sp needed
	pop	{r4, r5, r6, r7, r8, pc}
.L164:
	subs	r2, r3, #3
	cmp	r2, #1
	bhi	.L166
	ldr	r3, .L210+16
	ldr	r1, .L210+4
	mov	r2, r7
	mov	r0, r4
	bl	furi_string_printf
	mov	r0, r4
	bl	furi_string_get_cstr
	movs	r3, #1
	mov	r1, r0
	add	r2, r5, #32
	mov	r0, r6
	bl	flipper_format_read_uint32
	cmp	r0, #0
	beq	.L161
	ldr	r3, .L210+36
	ldr	r1, .L210+4
	mov	r2, r7
	mov	r0, r4
	bl	furi_string_printf
	mov	r0, r4
	bl	furi_string_get_cstr
	movs	r3, #1
	mov	r1, r0
	add	r2, r5, #36
	mov	r0, r6
	bl	flipper_format_read_uint32
	cmp	r0, #0
	beq	.L161
	ldr	r3, .L210+40
	ldr	r1, .L210+4
	mov	r2, r7
	mov	r0, r4
	bl	furi_string_printf
	mov	r0, r4
	bl	furi_string_get_cstr
	movs	r3, #1
	mov	r1, r0
	add	r2, r5, #40
	b	.L206
.L166:
	cmp	r3, #5
	bne	.L163
	ldr	r3, .L210+44
	ldr	r1, .L210+4
	mov	r2, r7
	mov	r0, r4
	bl	furi_string_printf
	mov	r0, r4
	bl	furi_string_get_cstr
	movs	r3, #1
	mov	r1, r0
	add	r2, r5, #32
	mov	r0, r6
	bl	flipper_format_read_hex
	cmp	r0, #0
	beq	.L161
	ldr	r3, .L210+48
	ldr	r1, .L210+4
	mov	r2, r7
	mov	r0, r4
	bl	furi_string_printf
	mov	r0, r4
	bl	furi_string_get_cstr
	movs	r3, #1
	mov	r1, r0
	add	r2, r5, #33
	mov	r0, r6
	bl	flipper_format_read_hex
	cmp	r0, #0
	beq	.L161
	ldr	r3, .L210+52
	ldr	r1, .L210+4
	mov	r2, r7
	mov	r0, r4
	bl	furi_string_printf
	mov	r0, r4
	bl	furi_string_get_cstr
	movs	r3, #1
	mov	r1, r0
	add	r2, r5, #36
	b	.L206
.L211:
	.align	2
.L210:
	.word	.LC27
	.word	.LC16
	.word	.LC28
	.word	.LC29
	.word	.LC30
	.word	.LC31
	.word	.LC32
	.word	.LC33
	.word	.LC34
	.word	.LC35
	.word	.LC36
	.word	.LC37
	.word	.LC38
	.word	.LC39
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
	cbz	r0, .L217
	add	r2, sp, #4
	mov	r1, r5
	mov	r0, r4
	bl	flipper_format_get_value_count
	cbnz	r0, .L214
.L216:
	movs	r0, #0
.L215:
	add	sp, sp, #8
	@ sp needed
	pop	{r4, r5, r6, pc}
.L214:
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
	bne	.L215
	b	.L216
.L217:
	movs	r0, #1
	b	.L215
	.size	mf_desfire_file_data_load, .-mf_desfire_file_data_load
	.section	.rodata.mf_desfire_application_count_load.str1.1,"aMS",%progbits,1
.LC40:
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
	ldr	r1, .L219
	b	flipper_format_read_uint32
.L220:
	.align	2
.L219:
	.word	.LC40
	.size	mf_desfire_application_count_load, .-mf_desfire_application_count_load
	.section	.rodata.mf_desfire_application_ids_load.str1.1,"aMS",%progbits,1
.LC41:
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
	ldr	r1, .L222
	mov	r2, r4
	ldr	r4, [sp], #4
	b	flipper_format_read_hex
.L223:
	.align	2
.L222:
	.word	.LC41
	.size	mf_desfire_application_ids_load, .-mf_desfire_application_ids_load
	.section	.rodata.mf_desfire_application_load.str1.1,"aMS",%progbits,1
.LC42:
	.ascii	"File\000"
.LC43:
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
	beq	.L225
	ldrb	fp, [r4, #5]	@ zero_extendqisi2
	cmp	fp, #0
	bne	.L226
.L231:
	mov	r3, r6
	mov	r2, r10
	mov	r1, r8
	add	r0, sp, #12
	bl	mf_desfire_file_count_load
	cmp	r0, #0
	beq	.L234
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
	beq	.L225
	ldr	r1, [sp, #12]
	ldr	r0, [r4, #16]
	bl	simple_array_init
	ldr	r1, [sp, #12]
	ldr	r0, [r4, #20]
	bl	simple_array_init
	movs	r7, #0
.L232:
	ldr	r3, [sp, #12]
	cmp	r3, r7
	bls	.L235
	mov	r1, r7
	ldr	r0, [r4, #12]
	bl	simple_array_cget
	ldrb	r3, [r0]	@ zero_extendqisi2
	ldr	r1, .L250
	str	r3, [sp]
	mov	r2, r8
	ldr	r3, .L250+4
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
	cbnz	r0, .L233
.L235:
	ldr	r3, [sp, #12]
	cmp	r3, r7
	bne	.L225
.L234:
	mov	r0, r9
	bl	furi_string_free
	mov	r0, r5
	add	sp, sp, #20
	@ sp needed
	pop	{r4, r5, r6, r7, r8, r9, r10, fp, pc}
.L226:
	ldr	r0, [r4, #8]
	mov	r1, fp
	bl	simple_array_init
	movs	r7, #0
.L230:
	mov	r1, r7
	ldr	r0, [r4, #8]
	bl	simple_array_get
	mov	r3, r6
	mov	r2, r7
	mov	r1, r8
	bl	mf_desfire_key_version_load
	cbz	r0, .L229
	adds	r7, r7, #1
	cmp	fp, r7
	bhi	.L230
.L229:
	cmp	fp, r7
	beq	.L231
.L225:
	movs	r5, #0
	b	.L234
.L233:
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
	beq	.L235
	adds	r7, r7, #1
	b	.L232
.L251:
	.align	2
.L250:
	.word	.LC43
	.word	.LC42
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
	ldr	r1, .L253
	b	flipper_format_write_hex
.L254:
	.align	2
.L253:
	.word	.LC13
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
	cbz	r3, .L256
	ldr	r1, .L257
	movs	r3, #1
	b	flipper_format_write_uint32
.L256:
	movs	r0, #1
	bx	lr
.L258:
	.align	2
.L257:
	.word	.LC14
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
	push	{r3, r4, r5, r6, r7, lr}
	mov	r7, r1
	mov	r5, r2
	mov	r6, r0
	bl	furi_string_alloc
	ldr	r3, .L278
	ldr	r1, .L278+4
	mov	r2, r7
	mov	r4, r0
	bl	furi_string_printf
	mov	r0, r4
	bl	furi_string_get_cstr
	movs	r3, #1
	mov	r1, r0
	adds	r2, r6, #4
	mov	r0, r5
	bl	flipper_format_write_hex
	cbnz	r0, .L260
.L262:
	movs	r5, #0
.L261:
	mov	r0, r4
	bl	furi_string_free
	mov	r0, r5
	pop	{r3, r4, r5, r6, r7, pc}
.L260:
	ldr	r3, .L278+8
	ldr	r1, .L278+4
	mov	r2, r7
	mov	r0, r4
	bl	furi_string_printf
	mov	r0, r4
	bl	furi_string_get_cstr
	movs	r3, #1
	mov	r1, r0
	adds	r2, r6, #3
	mov	r0, r5
	bl	flipper_format_write_bool
	cmp	r0, #0
	beq	.L262
	ldr	r3, .L278+12
	ldr	r1, .L278+4
	mov	r2, r7
	mov	r0, r4
	bl	furi_string_printf
	mov	r0, r4
	bl	furi_string_get_cstr
	movs	r3, #1
	mov	r1, r0
	adds	r2, r6, #2
	mov	r0, r5
	bl	flipper_format_write_bool
	cmp	r0, #0
	beq	.L262
	ldr	r3, .L278+16
	ldr	r1, .L278+4
	mov	r2, r7
	mov	r0, r4
	bl	furi_string_printf
	mov	r0, r4
	bl	furi_string_get_cstr
	movs	r3, #1
	mov	r1, r0
	adds	r2, r6, r3
	mov	r0, r5
	bl	flipper_format_write_bool
	cmp	r0, #0
	beq	.L262
	ldr	r3, .L278+20
	ldr	r1, .L278+4
	mov	r2, r7
	mov	r0, r4
	bl	furi_string_printf
	mov	r0, r4
	bl	furi_string_get_cstr
	movs	r3, #1
	mov	r1, r0
	mov	r2, r6
	mov	r0, r5
	bl	flipper_format_write_bool
	cmp	r0, #0
	beq	.L262
	ldr	r3, .L278+24
	ldr	r1, .L278+4
	mov	r2, r7
	mov	r0, r4
	bl	furi_string_printf
	mov	r0, r4
	bl	furi_string_get_cstr
	movs	r3, #1
	mov	r1, r0
	adds	r2, r6, #6
	mov	r0, r5
	bl	flipper_format_write_hex
	cmp	r0, #0
	beq	.L262
	ldr	r3, .L278+28
	ldr	r1, .L278+4
	mov	r2, r7
	mov	r0, r4
	bl	furi_string_printf
	mov	r0, r4
	bl	furi_string_get_cstr
	movs	r3, #1
	mov	r1, r0
	adds	r2, r6, #5
	mov	r0, r5
	bl	flipper_format_write_hex
	mov	r5, r0
	b	.L261
.L279:
	.align	2
.L278:
	.word	.LC15
	.word	.LC16
	.word	.LC17
	.word	.LC18
	.word	.LC19
	.word	.LC20
	.word	.LC21
	.word	.LC22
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
	ldr	r3, .L281
	str	r3, [sp]
	mov	r6, r0
	mov	r3, r2
	ldr	r0, .L281+4
	ldr	r2, .L281+8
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
.L282:
	.align	2
.L281:
	.word	.LC25
	.word	.LC24
	.word	.LC23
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
	ldr	r0, .L284
	mov	r1, r2
	ldr	r2, .L284+4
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
.L285:
	.align	2
.L284:
	.word	.LC16
	.word	.LC26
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
	push	{r4, r5, r6, r7, r8, lr}
	mov	r8, r1
	mov	r7, r2
	mov	r5, r0
	bl	furi_string_alloc
	ldr	r3, .L322
	ldr	r1, .L322+4
	mov	r2, r8
	mov	r4, r0
	bl	furi_string_printf
	mov	r0, r4
	bl	furi_string_get_cstr
	movs	r3, #1
	mov	r1, r0
	mov	r2, r5
	mov	r0, r7
	bl	flipper_format_write_hex
	cbnz	r0, .L287
.L289:
	movs	r6, #0
.L288:
	mov	r0, r4
	bl	furi_string_free
	mov	r0, r6
	pop	{r4, r5, r6, r7, r8, pc}
.L287:
	ldr	r3, .L322+8
	ldr	r1, .L322+4
	mov	r2, r8
	mov	r0, r4
	bl	furi_string_printf
	mov	r0, r4
	bl	furi_string_get_cstr
	movs	r3, #1
	mov	r1, r0
	adds	r2, r5, r3
	mov	r0, r7
	bl	flipper_format_write_hex
	cmp	r0, #0
	beq	.L289
	ldr	r3, .L322+12
	ldr	r1, .L322+4
	mov	r2, r8
	mov	r0, r4
	bl	furi_string_printf
	mov	r0, r4
	bl	furi_string_get_cstr
	ldrb	r3, [r5, #30]	@ zero_extendqisi2
	mov	r1, r0
	lsls	r3, r3, #1
	adds	r2, r5, #2
	mov	r0, r7
	bl	flipper_format_write_hex
	mov	r6, r0
	cmp	r0, #0
	beq	.L289
	ldrb	r3, [r5]	@ zero_extendqisi2
	cmp	r3, #1
	bhi	.L290
	ldr	r3, .L322+16
	ldr	r1, .L322+4
	mov	r2, r8
	mov	r0, r4
	bl	furi_string_printf
	mov	r0, r4
	bl	furi_string_get_cstr
	movs	r3, #1
	mov	r1, r0
	add	r2, r5, #32
.L320:
	mov	r0, r7
	bl	flipper_format_write_uint32
	b	.L321
.L290:
	cmp	r3, #2
	bne	.L291
	ldr	r3, .L322+20
	ldr	r1, .L322+4
	mov	r2, r8
	mov	r0, r4
	bl	furi_string_printf
	mov	r0, r4
	bl	furi_string_get_cstr
	movs	r3, #1
	mov	r1, r0
	add	r2, r5, #36
	mov	r0, r7
	bl	flipper_format_write_uint32
	cmp	r0, #0
	beq	.L289
	ldr	r3, .L322+24
	ldr	r1, .L322+4
	mov	r2, r8
	mov	r0, r4
	bl	furi_string_printf
	mov	r0, r4
	bl	furi_string_get_cstr
	movs	r3, #1
	mov	r1, r0
	add	r2, r5, #32
	mov	r0, r7
	bl	flipper_format_write_uint32
	cmp	r0, #0
	beq	.L289
	ldr	r3, .L322+28
	ldr	r1, .L322+4
	mov	r2, r8
	mov	r0, r4
	bl	furi_string_printf
	mov	r0, r4
	bl	furi_string_get_cstr
	movs	r3, #1
	mov	r1, r0
	add	r2, r5, #40
	mov	r0, r7
	bl	flipper_format_write_uint32
	cmp	r0, #0
	beq	.L289
	ldr	r3, .L322+32
	ldr	r1, .L322+4
	mov	r2, r8
	mov	r0, r4
	bl	furi_string_printf
	mov	r0, r4
	bl	furi_string_get_cstr
	movs	r3, #1
	mov	r1, r0
	add	r2, r5, #44
	mov	r0, r7
	bl	flipper_format_write_bool
.L321:
	mov	r6, r0
	b	.L288
.L291:
	subs	r2, r3, #3
	cmp	r2, #1
	bhi	.L292
	ldr	r3, .L322+16
	ldr	r1, .L322+4
	mov	r2, r8
	mov	r0, r4
	bl	furi_string_printf
	mov	r0, r4
	bl	furi_string_get_cstr
	movs	r3, #1
	mov	r1, r0
	add	r2, r5, #32
	mov	r0, r7
	bl	flipper_format_write_uint32
	cmp	r0, #0
	beq	.L289
	ldr	r3, .L322+36
	ldr	r1, .L322+4
	mov	r2, r8
	mov	r0, r4
	bl	furi_string_printf
	mov	r0, r4
	bl	furi_string_get_cstr
	movs	r3, #1
	mov	r1, r0
	add	r2, r5, #36
	mov	r0, r7
	bl	flipper_format_write_uint32
	cmp	r0, #0
	beq	.L289
	ldr	r3, .L322+40
	ldr	r1, .L322+4
	mov	r2, r8
	mov	r0, r4
	bl	furi_string_printf
	mov	r0, r4
	bl	furi_string_get_cstr
	movs	r3, #1
	mov	r1, r0
	add	r2, r5, #40
	b	.L320
.L292:
	cmp	r3, #5
	bne	.L288
	ldr	r3, .L322+44
	ldr	r1, .L322+4
	mov	r2, r8
	mov	r0, r4
	bl	furi_string_printf
	mov	r0, r4
	bl	furi_string_get_cstr
	movs	r3, #1
	mov	r1, r0
	add	r2, r5, #32
	mov	r0, r7
	bl	flipper_format_write_hex
	cmp	r0, #0
	beq	.L289
	ldr	r3, .L322+48
	ldr	r1, .L322+4
	mov	r2, r8
	mov	r0, r4
	bl	furi_string_printf
	mov	r0, r4
	bl	furi_string_get_cstr
	movs	r3, #1
	mov	r1, r0
	add	r2, r5, #33
	mov	r0, r7
	bl	flipper_format_write_hex
	cmp	r0, #0
	beq	.L289
	ldr	r3, .L322+52
	ldr	r1, .L322+4
	mov	r2, r8
	mov	r0, r4
	bl	furi_string_printf
	mov	r0, r4
	bl	furi_string_get_cstr
	movs	r3, #1
	mov	r1, r0
	add	r2, r5, #36
	b	.L320
.L323:
	.align	2
.L322:
	.word	.LC27
	.word	.LC16
	.word	.LC28
	.word	.LC29
	.word	.LC30
	.word	.LC31
	.word	.LC32
	.word	.LC33
	.word	.LC34
	.word	.LC35
	.word	.LC36
	.word	.LC37
	.word	.LC38
	.word	.LC39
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
	cbz	r0, .L325
	ldr	r0, [r5]
	bl	simple_array_cget_data
	uxth	r3, r4
	mov	r2, r0
	mov	r1, r7
	mov	r0, r6
	pop	{r4, r5, r6, r7, r8, lr}
	b	flipper_format_write_hex
.L325:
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
	ldr	r1, .L327
	b	flipper_format_write_uint32
.L328:
	.align	2
.L327:
	.word	.LC40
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
	ldr	r1, .L330
	mov	r2, r4
	ldr	r4, [sp], #4
	b	flipper_format_write_hex
.L331:
	.align	2
.L330:
	.word	.LC41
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
	cbnz	r0, .L333
.L337:
	movs	r4, #0
.L334:
	mov	r0, r8
	bl	furi_string_free
	mov	r0, r4
	add	sp, sp, #12
	@ sp needed
	pop	{r4, r5, r6, r7, r8, r9, r10, fp, pc}
.L333:
	ldrb	r6, [r5, #5]	@ zero_extendqisi2
	movs	r4, #0
.L335:
	cmp	r4, r6
	bcc	.L339
	bne	.L337
	ldr	r0, [r5, #12]
	bl	simple_array_get_count
	mov	r4, r0
	cbz	r0, .L346
	ldr	r0, [r5, #12]
	bl	simple_array_get_data
	mov	r3, r7
	mov	r2, r9
	mov	r1, r4
	bl	mf_desfire_file_ids_save
	cmp	r0, #0
	beq	.L337
	ldr	fp, .L353+4
	movs	r6, #0
	b	.L342
.L339:
	mov	r1, r4
	ldr	r0, [r5, #8]
	bl	simple_array_cget
	mov	r3, r7
	mov	r2, r4
	mov	r1, r9
	bl	mf_desfire_key_version_save
	cmp	r0, #0
	beq	.L337
	adds	r4, r4, #1
	b	.L335
.L346:
	mov	r6, r0
	b	.L341
.L343:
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
	cbz	r0, .L341
	adds	r6, r6, #1
.L342:
	cmp	r6, r4
	beq	.L341
	mov	r1, r6
	ldr	r0, [r5, #12]
	bl	simple_array_cget
	ldrb	r3, [r0]	@ zero_extendqisi2
	str	r3, [sp]
	mov	r2, r9
	ldr	r3, .L353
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
	bne	.L343
.L341:
	subs	r3, r4, r6
	rsbs	r4, r3, #0
	adcs	r4, r4, r3
	b	.L334
.L354:
	.align	2
.L353:
	.word	.LC42
	.word	.LC43
	.size	mf_desfire_application_save, .-mf_desfire_application_save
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
@ The same code is also used as:
	.global	mf_plus_version_load
	.thumb_set	mf_plus_version_load, mf_desfire_version_load
	.global	mf_plus_version_save
	.thumb_set	mf_plus_version_save, mf_desfire_version_save
