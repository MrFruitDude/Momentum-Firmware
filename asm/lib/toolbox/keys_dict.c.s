@ Main firmware build of lib/toolbox/keys_dict.c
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
	.file	"keys_dict.c"
	.text
	.section	.rodata.keys_dict_int_to_str.str1.1,"aMS",%progbits,1
.LC0:
	.ascii	"%02X\000"
	.section	.text.keys_dict_int_to_str,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	keys_dict_int_to_str, %function
keys_dict_int_to_str:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, r8, lr}
	mov	r6, r0
	mov	r0, r2
	mov	r7, r1
	mov	r5, r2
	bl	furi_string_reset
	ldr	r8, .L4
	movs	r4, #0
.L2:
	ldr	r3, [r6, #4]
	cmp	r3, r4
	bhi	.L3
	pop	{r4, r5, r6, r7, r8, pc}
.L3:
	ldrb	r2, [r7, r4]	@ zero_extendqisi2
	mov	r1, r8
	mov	r0, r5
	bl	furi_string_cat_printf
	adds	r4, r4, #1
	b	.L2
.L5:
	.align	2
.L4:
	.word	.LC0
	.size	keys_dict_int_to_str, .-keys_dict_int_to_str
	.section	.rodata.keys_dict_read_key_line.str1.1,"aMS",%progbits,1
@ Furi log format
.LC1:
	.ascii	"Read line: %s, len: %zu\000"
.LC2:
	.ascii	"KeysDict\000"
	.section	.text.keys_dict_read_key_line,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	keys_dict_read_key_line, %function
keys_dict_read_key_line:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r4, r5, r6, lr}
	mov	r5, r0
	ldr	r0, [r0]
	mov	r4, r1
	mov	r6, r2
	bl	stream_read_line
	cbnz	r0, .L7
	movs	r3, #1
	strb	r3, [r6]
.L8:
	add	sp, sp, #8
	@ sp needed
	pop	{r4, r5, r6, pc}
.L7:
	mov	r0, r4
	bl	furi_string_get_cstr
	mov	r6, r0
	mov	r0, r4
	bl	furi_string_size
	ldr	r2, .L11
	ldr	r1, .L11+4
	str	r0, [sp]
	mov	r3, r6
	movs	r0, #6
	bl	furi_log_print_format
	movs	r1, #0
	mov	r0, r4
	bl	furi_string_get_char
	cmp	r0, #35
	bne	.L9
	mov	r0, r4
	bl	furi_string_size
	movs	r0, #0
	b	.L8
.L9:
	ldr	r1, [r5, #8]
	mov	r0, r4
	subs	r1, r1, #1
	bl	furi_string_left
	mov	r0, r4
	bl	furi_string_size
	ldr	r3, [r5, #8]
	subs	r3, r3, #1
	subs	r3, r3, r0
	rsbs	r0, r3, #0
	adcs	r0, r0, r3
	b	.L8
.L12:
	.align	2
.L11:
	.word	.LC1
	.word	.LC2
	.size	keys_dict_read_key_line, .-keys_dict_read_key_line
	.section	.rodata.keys_dict_check_presence.str1.1,"aMS",%progbits,1
.LC3:
	.ascii	"storage\000"
	.section	.text.keys_dict_check_presence,"ax",%progbits
	.align	1
	.global	keys_dict_check_presence
	.syntax unified
	.thumb
	.thumb_func
	.type	keys_dict_check_presence, %function
keys_dict_check_presence:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	mov	r4, r0
	cbnz	r0, .L14
	mov	ip, #2
	.syntax unified
	sukima126:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L14:
	ldr	r0, .L15
	bl	furi_record_open
	mov	r1, r4
	movs	r2, #0
	bl	storage_common_stat
	mov	r4, r0
	ldr	r0, .L15
	bl	furi_record_close
	clz	r0, r4
	lsrs	r0, r0, #5
	pop	{r4, pc}
.L16:
	.align	2
.L15:
	.word	.LC3
	.size	keys_dict_check_presence, .-keys_dict_check_presence
	.section	.rodata.keys_dict_alloc.str1.1,"aMS",%progbits,1
@ Furi log format
.LC4:
	.ascii	"Adding new line ending\000"
@ Furi log format
.LC5:
	.ascii	"Loaded dictionary with %zu keys\000"
	.section	.text.keys_dict_alloc,"ax",%progbits
	.align	1
	.global	keys_dict_alloc
	.syntax unified
	.thumb
	.thumb_func
	.type	keys_dict_alloc, %function
keys_dict_alloc:
	@ args = 0, pretend = 0, frame = 8
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r2, r4, r5, r6, r7, lr}
	mov	r7, r1
	mov	r5, r2
	mov	r6, r0
	cbnz	r0, .L18
.L40:
	mov	ip, #2
	.syntax unified
	sukima168:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L18:
	cmp	r2, #0
	beq	.L40
	movs	r0, #16
	bl	malloc
	mov	r4, r0
	ldr	r0, .L41
	bl	furi_record_open
	bl	buffered_file_stream_alloc
	str	r5, [r4, #4]
	lsls	r5, r5, #1
	adds	r5, r5, #1
	cmp	r7, #1
	str	r5, [r4, #8]
	mov	r5, #0
	mov	r1, r6
	str	r0, [r4]
	str	r5, [r4, #12]
	ite	ne
	movne	r3, #1
	moveq	r3, #2
	movs	r2, #3
	bl	buffered_file_stream_open
	mov	r6, r0
	cbnz	r0, .L21
	ldr	r0, [r4]
	bl	buffered_file_stream_close
.L22:
	bl	furi_string_alloc
	movs	r3, #0
	mov	r5, r0
	strb	r3, [sp, #7]
.L24:
	cbz	r6, .L26
.L25:
	ldrb	r3, [sp, #7]	@ zero_extendqisi2
	cbz	r3, .L27
.L26:
	ldr	r0, [r4]
	bl	stream_rewind
	ldr	r3, [r4, #12]
	ldr	r2, .L41+4
	ldr	r1, .L41+8
	movs	r0, #4
	bl	furi_log_print_format
	mov	r0, r5
	bl	furi_string_free
	mov	r0, r4
	add	sp, sp, #12
	@ sp needed
	pop	{r4, r5, r6, r7, pc}
.L21:
	ldr	r0, [r4]
	movs	r2, #2
	mov	r1, #-1
	bl	stream_seek
	cmp	r0, #0
	beq	.L22
	ldr	r0, [r4]
	strb	r5, [sp, #7]
	movs	r2, #1
	add	r1, sp, #7
	bl	stream_read
	cmp	r0, #1
	bne	.L23
	ldrb	r3, [sp, #7]	@ zero_extendqisi2
	cmp	r3, #10
	beq	.L23
	ldr	r1, .L41+8
	ldr	r2, .L41+12
	movs	r0, #5
	bl	furi_log_print_format
	ldr	r0, [r4]
	movs	r1, #10
	bl	stream_write_char
.L23:
	ldr	r0, [r4]
	bl	stream_rewind
	b	.L22
.L27:
	add	r2, sp, #7
	mov	r1, r5
	mov	r0, r4
	bl	keys_dict_read_key_line
	cmp	r0, #0
	beq	.L25
	ldr	r3, [r4, #12]
	adds	r3, r3, #1
	str	r3, [r4, #12]
	b	.L24
.L42:
	.align	2
.L41:
	.word	.LC3
	.word	.LC5
	.word	.LC2
	.word	.LC4
	.size	keys_dict_alloc, .-keys_dict_alloc
	.section	.text.keys_dict_free,"ax",%progbits
	.align	1
	.global	keys_dict_free
	.syntax unified
	.thumb
	.thumb_func
	.type	keys_dict_free, %function
keys_dict_free:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	mov	r4, r0
	cbnz	r0, .L44
.L46:
	mov	ip, #2
	.syntax unified
	sukima311:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L44:
	ldr	r0, [r0]
	cmp	r0, #0
	beq	.L46
	bl	buffered_file_stream_close
	ldr	r0, [r4]
	bl	stream_free
	mov	r0, r4
	bl	free
	pop	{r4, lr}
	ldr	r0, .L47
	b	furi_record_close
.L48:
	.align	2
.L47:
	.word	.LC3
	.size	keys_dict_free, .-keys_dict_free
	.section	.text.keys_dict_get_total_keys,"ax",%progbits
	.align	1
	.global	keys_dict_get_total_keys
	.syntax unified
	.thumb
	.thumb_func
	.type	keys_dict_get_total_keys, %function
keys_dict_get_total_keys:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, lr}
	cbnz	r0, .L50
	mov	ip, #2
	.syntax unified
	sukima346:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L50:
	ldr	r0, [r0, #12]
	pop	{r3, pc}
	.size	keys_dict_get_total_keys, .-keys_dict_get_total_keys
	.section	.text.keys_dict_rewind,"ax",%progbits
	.align	1
	.global	keys_dict_rewind
	.syntax unified
	.thumb
	.thumb_func
	.type	keys_dict_rewind, %function
keys_dict_rewind:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, lr}
	cbnz	r0, .L52
.L54:
	mov	ip, #2
	.syntax unified
	sukima368:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L52:
	ldr	r0, [r0]
	cmp	r0, #0
	beq	.L54
	pop	{r3, lr}
	b	stream_rewind
	.size	keys_dict_rewind, .-keys_dict_rewind
	.section	.text.keys_dict_get_next_key,"ax",%progbits
	.align	1
	.global	keys_dict_get_next_key
	.syntax unified
	.thumb
	.thumb_func
	.type	keys_dict_get_next_key, %function
keys_dict_get_next_key:
	@ args = 0, pretend = 0, frame = 8
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r2, r4, r5, r6, r7, r8, r9, lr}
	mov	r8, r1
	mov	r5, r0
	cbnz	r0, .L56
.L70:
	mov	ip, #2
	.syntax unified
	sukima394:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L56:
	ldr	r3, [r0]
	cmp	r3, #0
	beq	.L70
	ldr	r3, [r0, #4]
	cmp	r3, r2
	bne	.L70
	cmp	r1, #0
	beq	.L70
	bl	furi_string_alloc
	movs	r3, #0
	mov	r6, r0
	strb	r3, [sp, #7]
	bl	furi_string_reset
.L60:
	ldrb	r4, [sp, #7]	@ zero_extendqisi2
	cbz	r4, .L67
	movs	r7, #0
	b	.L66
.L67:
	add	r2, sp, #7
	mov	r1, r6
	mov	r0, r5
	bl	keys_dict_read_key_line
	mov	r7, r0
	cmp	r0, #0
	beq	.L60
.L65:
	ldr	r3, [r5, #8]
	subs	r3, r3, #1
	cmp	r4, r3
	bcc	.L64
.L66:
	mov	r0, r6
	bl	furi_string_free
	mov	r0, r7
	add	sp, sp, #12
	@ sp needed
	pop	{r4, r5, r6, r7, r8, r9, pc}
.L64:
	mov	r1, r4
	mov	r0, r6
	bl	furi_string_get_char
	adds	r1, r4, #1
	mov	r9, r0
	mov	r0, r6
	bl	furi_string_get_char
	add	r2, sp, #7
	mov	r1, r0
	mov	r0, r9
	bl	args_char_to_hex
	lsrs	r3, r4, #1
	ldrb	r2, [sp, #7]	@ zero_extendqisi2
	strb	r2, [r8, r3]
	adds	r4, r4, #2
	b	.L65
	.size	keys_dict_get_next_key, .-keys_dict_get_next_key
	.section	.text.keys_dict_is_key_present,"ax",%progbits
	.align	1
	.global	keys_dict_is_key_present
	.syntax unified
	.thumb
	.thumb_func
	.type	keys_dict_is_key_present, %function
keys_dict_is_key_present:
	@ args = 0, pretend = 0, frame = 8
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r4, r5, r6, r7, r8, lr}
	mov	r5, r1
	mov	r4, r0
	cbnz	r0, .L72
.L84:
	mov	ip, #2
	.syntax unified
	sukima486:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L72:
	ldr	r3, [r0]
	cmp	r3, #0
	beq	.L84
	ldr	r3, [r0, #4]
	cmp	r3, r2
	bne	.L84
	cmp	r1, #0
	beq	.L84
	bl	furi_string_alloc
	mov	r1, r5
	mov	r2, r0
	mov	r6, r0
	mov	r0, r4
	bl	keys_dict_int_to_str
	bl	furi_string_alloc
	movs	r3, #0
	mov	r7, r0
	ldr	r0, [r4]
	strb	r3, [sp, #7]
	bl	stream_tell
	mov	r8, r0
	ldr	r0, [r4]
	bl	stream_rewind
.L76:
	ldrb	r3, [sp, #7]	@ zero_extendqisi2
	cbz	r3, .L79
	movs	r5, #0
	b	.L78
.L79:
	add	r2, sp, #7
	mov	r1, r7
	mov	r0, r4
	bl	keys_dict_read_key_line
	cmp	r0, #0
	beq	.L76
	mov	r1, r7
	mov	r0, r6
	bl	furi_string_equal
	mov	r5, r0
	cmp	r0, #0
	beq	.L76
.L78:
	mov	r0, r7
	bl	furi_string_free
	movs	r2, #1
	mov	r1, r8
	ldr	r0, [r4]
	bl	stream_seek
	mov	r0, r6
	bl	furi_string_free
	mov	r0, r5
	add	sp, sp, #8
	@ sp needed
	pop	{r4, r5, r6, r7, r8, pc}
	.size	keys_dict_is_key_present, .-keys_dict_is_key_present
	.section	.rodata.keys_dict_add_key.str1.1,"aMS",%progbits,1
.LC6:
	.ascii	"\012\000"
@ Furi log format
.LC7:
	.ascii	"Added key %s\000"
	.section	.text.keys_dict_add_key,"ax",%progbits
	.align	1
	.global	keys_dict_add_key
	.syntax unified
	.thumb
	.thumb_func
	.type	keys_dict_add_key, %function
keys_dict_add_key:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, r8, lr}
	mov	r6, r1
	mov	r4, r0
	cbnz	r0, .L86
.L102:
	mov	ip, #2
	.syntax unified
	sukima574:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L86:
	ldr	r3, [r0]
	cmp	r3, #0
	beq	.L102
	ldr	r3, [r0, #4]
	cmp	r3, r2
	bne	.L102
	cmp	r1, #0
	beq	.L102
	bl	furi_string_alloc
	mov	r1, r6
	mov	r2, r0
	mov	r5, r0
	mov	r0, r4
	bl	keys_dict_int_to_str
	ldr	r1, .L103
	mov	r0, r5
	bl	furi_string_cat_str
	ldr	r0, [r4]
	bl	stream_tell
	mov	r8, r0
	ldr	r0, [r4]
	bl	stream_size
	movs	r2, #2
	mov	r6, r0
	movs	r1, #0
	ldr	r0, [r4]
	bl	stream_seek
	cbz	r0, .L91
	mov	r1, r5
	ldr	r0, [r4]
	bl	stream_write_string
	mov	r7, r0
	mov	r0, r5
	bl	furi_string_size
	cmp	r7, r0
	bne	.L92
	ldr	r0, [r4]
	bl	buffered_file_stream_sync
	mov	r7, r0
	cbz	r0, .L92
	ldr	r3, [r4, #12]
	adds	r3, r3, #1
	str	r3, [r4, #12]
.L93:
	mov	r1, r8
	movs	r2, #1
	ldr	r0, [r4]
	bl	stream_seek
	mov	r0, r5
	bl	furi_string_get_cstr
	ldr	r2, .L103+4
	ldr	r1, .L103+8
	mov	r3, r0
	movs	r0, #4
	bl	furi_log_print_format
	mov	r0, r5
	bl	furi_string_free
	mov	r0, r7
	pop	{r4, r5, r6, r7, r8, pc}
.L92:
	ldr	r0, [r4]
	bl	stream_size
	cmp	r6, r0
	mov	r7, r0
	bcs	.L91
	ldr	r0, [r4]
	movs	r2, #1
	mov	r1, r6
	bl	stream_seek
	cbnz	r0, .L95
.L91:
	movs	r7, #0
	b	.L93
.L96:
	movs	r1, #10
	bl	stream_write_char
	adds	r6, r6, #1
.L95:
	cmp	r7, r6
	ldr	r0, [r4]
	bne	.L96
	bl	buffered_file_stream_sync
	b	.L91
.L104:
	.align	2
.L103:
	.word	.LC6
	.word	.LC7
	.word	.LC2
	.size	keys_dict_add_key, .-keys_dict_add_key
	.section	.rodata.keys_dict_delete_key.str1.1,"aMS",%progbits,1
@ Furi log format
.LC8:
	.ascii	"Removed key %s\000"
	.section	.text.keys_dict_delete_key,"ax",%progbits
	.align	1
	.global	keys_dict_delete_key
	.syntax unified
	.thumb
	.thumb_func
	.type	keys_dict_delete_key, %function
keys_dict_delete_key:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, r8, lr}
	mov	r8, r1
	mov	r5, r2
	mov	r4, r0
	cbnz	r0, .L106
.L117:
	mov	ip, #2
	.syntax unified
	sukima709:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L106:
	ldr	r7, [r0]
	cmp	r7, #0
	beq	.L117
	ldr	r3, [r0, #4]
	cmp	r3, r2
	bne	.L117
	cmp	r1, #0
	beq	.L117
	mov	r0, r2
	bl	malloc
	mov	r6, r0
	mov	r0, r7
	bl	stream_rewind
.L110:
	mov	r2, r5
	mov	r1, r6
	mov	r0, r4
	bl	keys_dict_get_next_key
	cbz	r0, .L114
	mov	r2, r5
	mov	r1, r8
	mov	r0, r6
	bl	memcmp
	mov	r2, r0
	cmp	r0, #0
	bne	.L110
	ldr	r1, [r4, #8]
	ldr	r0, [r4]
	rsbs	r1, r1, #0
	bl	stream_seek
	ldr	r1, [r4, #8]
	ldr	r0, [r4]
	bl	stream_delete
	mov	r5, r0
	cbnz	r0, .L111
.L114:
	movs	r5, #0
.L112:
	bl	furi_string_alloc
	mov	r1, r8
	mov	r7, r0
	mov	r2, r0
	mov	r0, r4
	bl	keys_dict_int_to_str
	mov	r0, r7
	bl	furi_string_get_cstr
	ldr	r2, .L118
	ldr	r1, .L118+4
	mov	r3, r0
	movs	r0, #4
	bl	furi_log_print_format
	mov	r0, r7
	bl	furi_string_free
	ldr	r0, [r4]
	bl	stream_rewind
	mov	r0, r6
	bl	free
	mov	r0, r5
	pop	{r4, r5, r6, r7, r8, pc}
.L111:
	ldr	r3, [r4, #12]
	subs	r3, r3, #1
	str	r3, [r4, #12]
	b	.L112
.L119:
	.align	2
.L118:
	.word	.LC8
	.word	.LC2
	.size	keys_dict_delete_key, .-keys_dict_delete_key
