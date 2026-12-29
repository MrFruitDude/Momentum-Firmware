@ Main firmware build of lib/toolbox/tar/tar_archive.c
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
	.file	"tar_archive.c"
	.text
	.section	.text.tar_archive_entry_counter,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	tar_archive_entry_counter, %function
tar_archive_entry_counter:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	ldr	r3, [r2]
	adds	r3, r3, #1
	str	r3, [r2]
	movs	r0, #0
	bx	lr
	.size	tar_archive_entry_counter, .-tar_archive_entry_counter
	.section	.text.mtar_storage_file_close,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	mtar_storage_file_close, %function
mtar_storage_file_close:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, lr}
	cbz	r0, .L3
	bl	storage_file_close
.L3:
	movs	r0, #0
	pop	{r3, pc}
	.size	mtar_storage_file_close, .-mtar_storage_file_close
	.section	.text.mtar_storage_file_seek,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	mtar_storage_file_seek, %function
mtar_storage_file_seek:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, lr}
	movs	r2, #1
	bl	storage_file_seek
	cmp	r0, #0
	ite	eq
	mvneq	r0, #4
	movne	r0, #0
	pop	{r3, pc}
	.size	mtar_storage_file_seek, .-mtar_storage_file_seek
	.section	.text.mtar_storage_file_write,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	mtar_storage_file_write, %function
mtar_storage_file_write:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	mov	r4, r2
	bl	storage_file_write
	uxth	r0, r0
	cmp	r4, r0
	ite	eq
	moveq	r0, r4
	mvnne	r0, #3
	pop	{r4, pc}
	.size	mtar_storage_file_write, .-mtar_storage_file_write
	.section	.text.mtar_storage_file_read,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	mtar_storage_file_read, %function
mtar_storage_file_read:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	mov	r4, r2
	bl	storage_file_read
	uxth	r0, r0
	cmp	r4, r0
	ite	eq
	moveq	r0, r4
	mvnne	r0, #2
	pop	{r4, pc}
	.size	mtar_storage_file_read, .-mtar_storage_file_read
	.section	.text.file_read_cb,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	file_read_cb, %function
file_read_cb:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	b	storage_file_read
	.size	file_read_cb, .-file_read_cb
	.section	.text.mtar_compressed_file_close,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	mtar_compressed_file_close, %function
mtar_compressed_file_close:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	mov	r4, r0
	cbz	r0, .L18
	ldr	r0, [r0, #16]
	cbz	r0, .L19
	bl	compress_stream_decoder_free
.L19:
	ldr	r0, [r4, #12]
	bl	storage_file_close
	mov	r0, r4
	bl	free
.L18:
	movs	r0, #0
	pop	{r4, pc}
	.size	mtar_compressed_file_close, .-mtar_compressed_file_close
	.section	.text.mtar_compressed_file_seek,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	mtar_compressed_file_seek, %function
mtar_compressed_file_seek:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, lr}
	mov	r4, r0
	mov	r5, r1
	ldr	r0, [r0, #16]
	cbnz	r1, .L27
	bl	compress_stream_decoder_tell
	cbz	r0, .L27
	ldrb	r3, [r4]	@ zero_extendqisi2
	ldr	r0, [r4, #12]
	cmp	r3, #0
	ite	ne
	movne	r1, r5
	moveq	r1, #7
	movs	r2, #1
	bl	storage_file_seek
	cbnz	r0, .L29
.L31:
	mvn	r0, #4
.L26:
	pop	{r3, r4, r5, pc}
.L29:
	ldr	r0, [r4, #16]
	bl	compress_stream_decoder_rewind
.L39:
	cmp	r0, #0
	beq	.L31
	movs	r0, #0
	b	.L26
.L27:
	ldr	r0, [r4, #16]
	mov	r1, r5
	bl	compress_stream_decoder_seek
	b	.L39
	.size	mtar_compressed_file_seek, .-mtar_compressed_file_seek
	.section	.text.mtar_compressed_file_read,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	mtar_compressed_file_read, %function
mtar_compressed_file_read:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	ldr	r0, [r0, #16]
	mov	r4, r2
	bl	compress_stream_decoder_read
	cmp	r0, #0
	ite	ne
	movne	r0, r4
	mvneq	r0, #2
	pop	{r4, pc}
	.size	mtar_compressed_file_read, .-mtar_compressed_file_read
	.section	.rodata.archive_extract_current_file.str1.1,"aMS",%progbits,1
@ Furi log format
.LC0:
	.ascii	"Failed to open '%s', reties: %d\000"
.LC1:
	.ascii	"TarArch\000"
	.section	.text.archive_extract_current_file,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	archive_extract_current_file, %function
archive_extract_current_file:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r4, r5, r6, r7, r8, r9, r10, lr}
	mov	r4, r0
	ldr	r0, [r0]
	ldr	r10, .L58
	ldr	r9, .L58+4
	mov	r8, r1
	bl	storage_file_alloc
	mov	r5, r0
	mov	r0, #10240
	bl	malloc
	movs	r6, #9
	mov	r7, r0
.L45:
	movs	r3, #16
	movs	r2, #2
	mov	r1, r8
	mov	r0, r5
	bl	storage_file_open
	cbnz	r0, .L44
	mov	r3, r8
	mov	r2, r10
	mov	r1, r9
	str	r6, [sp]
	movs	r0, #3
	bl	furi_log_print_format
	mov	r0, r5
	bl	storage_file_close
	movs	r0, #25
	bl	furi_delay_ms
	subs	r6, r6, #1
	bcs	.L45
.L44:
	mov	r0, r5
	bl	storage_file_is_open
	mov	r6, r0
	cbnz	r0, .L46
.L49:
	movs	r6, #0
.L47:
	mov	r0, r5
	bl	storage_file_free
	mov	r0, r7
	bl	free
	mov	r0, r6
	add	sp, sp, #8
	@ sp needed
	pop	{r4, r5, r6, r7, r8, r9, r10, pc}
.L46:
	add	r9, r4, #8
.L50:
	mov	r0, r9
	bl	mtar_eof_data
	cmp	r0, #0
	bne	.L47
	mov	r2, #10240
	mov	r1, r7
	mov	r0, r9
	bl	mtar_read_data
	subs	r2, r0, #0
	ble	.L49
	mov	r1, r7
	mov	r0, r5
	bl	storage_file_write
	cmp	r0, #0
	beq	.L49
	ldr	r10, [r4, #784]
	cmp	r10, #0
	beq	.L50
	ldr	r0, [r4, #4]
	bl	storage_file_tell
	mov	r8, r0
	ldr	r0, [r4, #4]
	bl	storage_file_size
	ldr	r2, [r4, #788]
	mov	r1, r0
	mov	r0, r8
	blx	r10
	b	.L50
.L59:
	.align	2
.L58:
	.word	.LC0
	.word	.LC1
	.size	archive_extract_current_file, .-archive_extract_current_file
	.section	.rodata.archive_extract_foreach_cb.str1.1,"aMS",%progbits,1
@ Furi log format
.LC2:
	.ascii	"filter: skipping entry \"%s\"\000"
.LC3:
	.ascii	"/\000"
@ Furi log format
.LC4:
	.ascii	"not extracting unsupported type \"%s\"\000"
@ Furi log format
.LC5:
	.ascii	"Extracting %u bytes to '%s'\000"
	.section	.text.archive_extract_foreach_cb,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	archive_extract_foreach_cb, %function
archive_extract_foreach_cb:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r4, r5, r6, r7, r8, lr}
	ldr	r8, [r2]
	ldr	r3, [r8, #776]
	mov	r6, r1
	add	r4, r1, #24
	mov	r5, r2
	ldr	r1, [r1, #20]
	cbz	r3, .L61
	sub	r0, r1, #53
	rsbs	r1, r0, #0
	adcs	r1, r1, r0
	ldr	r2, [r8, #780]
	mov	r0, r4
	blx	r3
	cbnz	r0, .L61
	ldr	r2, .L76
	mov	r3, r4
.L74:
	ldr	r1, .L76+4
	movs	r0, #3
	bl	furi_log_print_format
	b	.L62
.L61:
	ldr	r3, [r6, #20]
	cmp	r3, #53
	bne	.L63
	ldr	r1, .L76+8
	mov	r0, r4
	bl	strcmp
	cbnz	r0, .L64
.L62:
	movs	r0, #0
.L60:
	add	sp, sp, #8
	@ sp needed
	pop	{r4, r5, r6, r7, r8, pc}
.L64:
	bl	furi_string_alloc
	mov	r1, r4
	mov	r2, r0
	mov	r6, r0
	ldr	r0, [r5, #4]
	bl	path_concat
	mov	r0, r6
	ldr	r4, [r8]
	bl	furi_string_get_cstr
	mov	r1, r0
	mov	r0, r4
	bl	storage_simply_mkdir
	mov	r4, r0
.L75:
	mov	r0, r6
	bl	furi_string_free
	subs	r0, r4, #1
	b	.L60
.L63:
	cmp	r3, #48
	beq	.L66
	ldr	r2, .L76+12
	mov	r3, r4
	b	.L74
.L66:
	str	r4, [sp]
	ldr	r3, [r6, #12]
	ldr	r2, .L76+16
	ldr	r1, .L76+4
	movs	r0, #5
	bl	furi_log_print_format
	mov	r0, r4
	bl	furi_string_alloc_set_str
	ldr	r3, [r5, #8]
	mov	r7, r0
	cbz	r3, .L67
	blx	r3
.L67:
	bl	furi_string_alloc
	mov	r6, r0
	mov	r0, r7
	ldr	r4, [r5, #4]
	bl	furi_string_get_cstr
	mov	r2, r6
	mov	r1, r0
	mov	r0, r4
	bl	path_concat
	mov	r0, r6
	bl	furi_string_get_cstr
	mov	r1, r0
	mov	r0, r8
	bl	archive_extract_current_file
	mov	r4, r0
	mov	r0, r7
	bl	furi_string_free
	b	.L75
.L77:
	.align	2
.L76:
	.word	.LC2
	.word	.LC1
	.word	.LC3
	.word	.LC4
	.word	.LC5
	.size	archive_extract_foreach_cb, .-archive_extract_foreach_cb
	.section	.text.tar_archive_dir_add_element.part.0,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	tar_archive_dir_add_element.part.0, %function
tar_archive_dir_add_element.part.0:
	@ Volatile: function does not return.
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, lr}
	mov	ip, #2
	.syntax unified
	sukima458:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
	.size	tar_archive_dir_add_element.part.0, .-tar_archive_dir_add_element.part.0
	.thumb_set tar_archive_file_finalize.part.0,tar_archive_dir_add_element.part.0
	.thumb_set tar_archive_file_add_data_block.part.0,tar_archive_dir_add_element.part.0
	.thumb_set tar_archive_file_add_header.part.0,tar_archive_dir_add_element.part.0
	.section	.rodata.tar_archive_get_mode_for_path.str1.1,"aMS",%progbits,1
.LC6:
	.ascii	".ths\000"
.LC7:
	.ascii	".tgz\000"
.LC8:
	.ascii	".tar.gz\000"
	.section	.text.tar_archive_get_mode_for_path,"ax",%progbits
	.align	1
	.global	tar_archive_get_mode_for_path
	.syntax unified
	.thumb
	.thumb_func
	.type	tar_archive_get_mode_for_path, %function
tar_archive_get_mode_for_path:
	@ args = 0, pretend = 0, frame = 8
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r2, r4, r5, lr}
	bl	furi_string_alloc_set_str
	mov	r1, sp
	movs	r2, #8
	mov	r4, r0
	bl	path_extract_extension
	ldr	r1, .L87
	mov	r0, sp
	bl	strcmp
	cbz	r0, .L82
	ldr	r1, .L87+4
	mov	r0, sp
	bl	strcmp
	cbz	r0, .L81
	ldr	r1, .L87+8
	mov	r0, r4
	bl	furi_string_end_with_str
	cbz	r0, .L83
.L81:
	movs	r5, #103
.L80:
	mov	r0, r4
	bl	furi_string_free
	mov	r0, r5
	add	sp, sp, #12
	@ sp needed
	pop	{r4, r5, pc}
.L82:
	movs	r5, #104
	b	.L80
.L83:
	movs	r5, #114
	b	.L80
.L88:
	.align	2
.L87:
	.word	.LC6
	.word	.LC7
	.word	.LC8
	.size	tar_archive_get_mode_for_path, .-tar_archive_get_mode_for_path
	.section	.text.tar_archive_alloc,"ax",%progbits
	.align	1
	.global	tar_archive_alloc
	.syntax unified
	.thumb
	.thumb_func
	.type	tar_archive_alloc, %function
tar_archive_alloc:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, lr}
	mov	r5, r0
	cbnz	r0, .L90
	mov	ip, #2
	.syntax unified
	sukima537:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L90:
	mov	r0, #792
	bl	malloc
	mov	r4, r0
	str	r5, [r0]
	mov	r0, r5
	bl	storage_file_alloc
	movs	r3, #0
	str	r0, [r4, #4]
	str	r3, [r4, #776]
	mov	r0, r4
	pop	{r3, r4, r5, pc}
	.size	tar_archive_alloc, .-tar_archive_alloc
	.section	.text.tar_archive_open,"ax",%progbits
	.align	1
	.global	tar_archive_open
	.syntax unified
	.thumb
	.thumb_func
	.type	tar_archive_open, %function
tar_archive_open:
	@ args = 0, pretend = 0, frame = 8
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r2, r4, r5, r6, r7, r8, r9, lr}
	mov	r6, r2
	mov	r7, r0
	cbnz	r0, .L92
	mov	ip, #2
	.syntax unified
	sukima569:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L92:
	cmp	r2, #114
	beq	.L105
	bhi	.L94
	sub	r3, r2, #103
	cmp	r3, #1
	bhi	.L95
	movs	r4, #1
	mov	r9, #0
	mov	r3, r4
	mov	r2, r4
.L93:
	ldr	r5, [r7, #4]
	mov	r0, r5
	bl	storage_file_open
	mov	r8, r0
	cbnz	r0, .L96
.L95:
	mov	r8, #0
.L97:
	mov	r0, r8
	add	sp, sp, #12
	@ sp needed
	pop	{r4, r5, r6, r7, r8, r9, pc}
.L94:
	cmp	r2, #119
	bne	.L95
	mov	r9, #1
	movs	r4, #0
	movs	r3, #16
	movs	r2, #2
	b	.L93
.L105:
	mov	r9, #0
	movs	r3, #1
	mov	r4, r9
	mov	r2, r3
	b	.L93
.L96:
	cbnz	r4, .L98
	ldr	r2, .L109
	mov	r3, r5
.L108:
	mov	r1, r9
	add	r0, r7, #8
	bl	mtar_init
	b	.L97
.L98:
	movs	r0, #20
	bl	malloc
	cmp	r6, #104
	mov	r4, r0
	str	r5, [r0, #12]
	bne	.L100
	movs	r2, #7
	mov	r1, sp
	mov	r0, r5
	bl	storage_file_read
	cmp	r0, #7
	bne	.L106
	ldr	r3, .L109+4
	ldr	r2, [sp]
	cmp	r2, r3
	beq	.L102
.L106:
	mov	r0, r5
	bl	storage_file_close
	mov	r0, r4
	bl	free
	b	.L95
.L102:
	movs	r3, #0
	strb	r3, [r4]
	ldrb	r3, [sp, #5]	@ zero_extendqisi2
	strh	r3, [r4, #4]	@ movhi
	ldrb	r3, [sp, #6]	@ zero_extendqisi2
	strh	r3, [r4, #6]	@ movhi
.L107:
	mov	r3, #10240
	strh	r3, [r4, #8]	@ movhi
.L103:
	mov	r1, r4
	ldr	r2, .L109+8
	ldrb	r0, [r1], #4	@ zero_extendqisi2
	mov	r3, r5
	bl	compress_stream_decoder_alloc
	str	r0, [r4, #16]
	cmp	r0, #0
	beq	.L106
	ldr	r2, .L109+12
	mov	r3, r4
	b	.L108
.L100:
	cmp	r6, #103
	bne	.L103
	movs	r3, #1
	strb	r3, [r0]
	mov	r3, #32768
	str	r3, [r0, #4]
	b	.L107
.L110:
	.align	2
.L109:
	.word	filesystem_ops
	.word	1396986696
	.word	file_read_cb
	.word	compressed_ops
	.size	tar_archive_open, .-tar_archive_open
	.section	.text.tar_archive_free,"ax",%progbits
	.align	1
	.global	tar_archive_free
	.syntax unified
	.thumb
	.thumb_func
	.type	tar_archive_free, %function
tar_archive_free:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, lr}
	mov	r4, r0
	cbnz	r0, .L112
	mov	ip, #2
	.syntax unified
	sukima732:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L112:
	add	r5, r0, #8
	mov	r0, r5
	bl	mtar_is_open
	cbz	r0, .L113
	mov	r0, r5
	bl	mtar_close
.L113:
	ldr	r0, [r4, #4]
	bl	storage_file_free
	mov	r0, r4
	pop	{r3, r4, r5, lr}
	b	free
	.size	tar_archive_free, .-tar_archive_free
	.section	.text.tar_archive_set_file_callback,"ax",%progbits
	.align	1
	.global	tar_archive_set_file_callback
	.syntax unified
	.thumb
	.thumb_func
	.type	tar_archive_set_file_callback, %function
tar_archive_set_file_callback:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, lr}
	cbnz	r0, .L118
	mov	ip, #2
	.syntax unified
	sukima765:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L118:
	strd	r1, r2, [r0, #776]
	pop	{r3, pc}
	.size	tar_archive_set_file_callback, .-tar_archive_set_file_callback
	.section	.text.tar_archive_set_read_callback,"ax",%progbits
	.align	1
	.global	tar_archive_set_read_callback
	.syntax unified
	.thumb
	.thumb_func
	.type	tar_archive_set_read_callback, %function
tar_archive_set_read_callback:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, lr}
	cbnz	r0, .L120
	mov	ip, #2
	.syntax unified
	sukima784:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L120:
	strd	r1, r2, [r0, #784]
	pop	{r3, pc}
	.size	tar_archive_set_read_callback, .-tar_archive_set_read_callback
	.section	.text.tar_archive_get_entries_count,"ax",%progbits
	.align	1
	.global	tar_archive_get_entries_count
	.syntax unified
	.thumb
	.thumb_func
	.type	tar_archive_get_entries_count, %function
tar_archive_get_entries_count:
	@ args = 0, pretend = 0, frame = 8
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r2, lr}
	cbnz	r0, .L122
	mov	ip, #2
	.syntax unified
	sukima803:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L122:
	movs	r3, #0
	ldr	r1, .L127
	str	r3, [sp, #4]
	add	r2, sp, #4
	adds	r0, r0, #8
	bl	mtar_foreach
	cbz	r0, .L123
	mov	r3, #-1
	str	r3, [sp, #4]
.L123:
	ldr	r0, [sp, #4]
	add	sp, sp, #12
	@ sp needed
	ldr	pc, [sp], #4
.L128:
	.align	2
.L127:
	.word	tar_archive_entry_counter
	.size	tar_archive_get_entries_count, .-tar_archive_get_entries_count
	.section	.text.tar_archive_get_read_progress,"ax",%progbits
	.align	1
	.global	tar_archive_get_read_progress
	.syntax unified
	.thumb
	.thumb_func
	.type	tar_archive_get_read_progress, %function
tar_archive_get_read_progress:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, lr}
	mov	r6, r1
	mov	r5, r2
	mov	r4, r0
	cbnz	r0, .L130
	mov	ip, #2
	.syntax unified
	sukima852:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L130:
	adds	r0, r0, #8
	bl	mtar_access_mode
	cbnz	r0, .L135
	cbz	r6, .L132
	ldr	r0, [r4, #4]
	bl	storage_file_tell
	str	r0, [r6]
.L132:
	cbnz	r5, .L133
.L134:
	movs	r0, #1
.L131:
	pop	{r4, r5, r6, pc}
.L133:
	ldr	r0, [r4, #4]
	bl	storage_file_size
	str	r0, [r5]
	b	.L134
.L135:
	movs	r0, #0
	b	.L131
	.size	tar_archive_get_read_progress, .-tar_archive_get_read_progress
	.section	.text.tar_archive_dir_add_element,"ax",%progbits
	.align	1
	.global	tar_archive_dir_add_element
	.syntax unified
	.thumb
	.thumb_func
	.type	tar_archive_dir_add_element, %function
tar_archive_dir_add_element:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, lr}
	cbnz	r0, .L140
	bl	tar_archive_dir_add_element.part.0
.L140:
	adds	r0, r0, #8
	bl	mtar_write_dir_header
	clz	r0, r0
	lsrs	r0, r0, #5
	pop	{r3, pc}
	.size	tar_archive_dir_add_element, .-tar_archive_dir_add_element
	.section	.text.tar_archive_finalize,"ax",%progbits
	.align	1
	.global	tar_archive_finalize
	.syntax unified
	.thumb
	.thumb_func
	.type	tar_archive_finalize, %function
tar_archive_finalize:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, lr}
	cbnz	r0, .L142
	mov	ip, #2
	.syntax unified
	sukima933:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L142:
	adds	r0, r0, #8
	bl	mtar_finalize
	clz	r0, r0
	lsrs	r0, r0, #5
	pop	{r3, pc}
	.size	tar_archive_finalize, .-tar_archive_finalize
	.section	.text.tar_archive_file_add_header,"ax",%progbits
	.align	1
	.global	tar_archive_file_add_header
	.syntax unified
	.thumb
	.thumb_func
	.type	tar_archive_file_add_header, %function
tar_archive_file_add_header:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, lr}
	cbnz	r0, .L144
	bl	tar_archive_file_add_header.part.0
.L144:
	adds	r0, r0, #8
	bl	mtar_write_file_header
	clz	r0, r0
	lsrs	r0, r0, #5
	pop	{r3, pc}
	.size	tar_archive_file_add_header, .-tar_archive_file_add_header
	.section	.text.tar_archive_file_add_data_block,"ax",%progbits
	.align	1
	.global	tar_archive_file_add_data_block
	.syntax unified
	.thumb
	.thumb_func
	.type	tar_archive_file_add_data_block, %function
tar_archive_file_add_data_block:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	mov	r4, r2
	cbnz	r0, .L146
	bl	tar_archive_file_add_data_block.part.0
.L146:
	adds	r0, r0, #8
	bl	mtar_write_data
	subs	r3, r0, r4
	rsbs	r0, r3, #0
	adcs	r0, r0, r3
	pop	{r4, pc}
	.size	tar_archive_file_add_data_block, .-tar_archive_file_add_data_block
	.section	.text.tar_archive_file_finalize,"ax",%progbits
	.align	1
	.global	tar_archive_file_finalize
	.syntax unified
	.thumb
	.thumb_func
	.type	tar_archive_file_finalize, %function
tar_archive_file_finalize:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, lr}
	cbnz	r0, .L148
	bl	tar_archive_file_finalize.part.0
.L148:
	adds	r0, r0, #8
	bl	mtar_end_data
	clz	r0, r0
	lsrs	r0, r0, #5
	pop	{r3, pc}
	.size	tar_archive_file_finalize, .-tar_archive_file_finalize
	.section	.text.tar_archive_store_data,"ax",%progbits
	.align	1
	.global	tar_archive_store_data
	.syntax unified
	.thumb
	.thumb_func
	.type	tar_archive_store_data, %function
tar_archive_store_data:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, lr}
	mov	r6, r2
	mov	r5, r3
	mov	r4, r0
	cbnz	r0, .L150
	mov	ip, #2
	.syntax unified
	sukima1044:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L150:
	mov	r2, r3
	bl	tar_archive_file_add_header
	cbnz	r0, .L151
.L153:
	movs	r0, #0
.L152:
	and	r0, r0, #1
	pop	{r4, r5, r6, pc}
.L151:
	mov	r2, r5
	mov	r1, r6
	mov	r0, r4
	bl	tar_archive_file_add_data_block
	cmp	r0, #0
	beq	.L153
	mov	r0, r4
	bl	tar_archive_file_finalize
	b	.L152
	.size	tar_archive_store_data, .-tar_archive_store_data
	.section	.rodata.tar_archive_unpack_to.str1.1,"aMS",%progbits,1
@ Furi log format
.LC9:
	.ascii	"Restoring '%s'\000"
	.section	.text.tar_archive_unpack_to,"ax",%progbits
	.align	1
	.global	tar_archive_unpack_to
	.syntax unified
	.thumb
	.thumb_func
	.type	tar_archive_unpack_to, %function
tar_archive_unpack_to:
	@ args = 0, pretend = 0, frame = 16
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r2, r3, r4, lr}
	mov	r3, r1
	mov	r4, r0
	cbnz	r0, .L158
	mov	ip, #2
	.syntax unified
	sukima1092:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L158:
	strd	r0, r1, [sp, #4]
	str	r2, [sp, #12]
	ldr	r1, .L159
	ldr	r2, .L159+4
	movs	r0, #4
	bl	furi_log_print_format
	ldr	r1, .L159+8
	add	r2, sp, #4
	add	r0, r4, #8
	bl	mtar_foreach
	clz	r0, r0
	lsrs	r0, r0, #5
	add	sp, sp, #16
	@ sp needed
	pop	{r4, pc}
.L160:
	.align	2
.L159:
	.word	.LC1
	.word	.LC9
	.word	archive_extract_foreach_cb
	.size	tar_archive_unpack_to, .-tar_archive_unpack_to
	.section	.text.tar_archive_add_file,"ax",%progbits
	.align	1
	.global	tar_archive_add_file
	.syntax unified
	.thumb
	.thumb_func
	.type	tar_archive_add_file, %function
tar_archive_add_file:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r2, r4, r5, r6, r7, r8, r9, r10, fp, lr}
	mov	r8, r1
	mov	r9, r2
	mov	r10, r3
	mov	r4, r0
	cbnz	r0, .L162
	mov	ip, #2
	.syntax unified
	sukima1144:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L162:
	mov	r0, #10240
	bl	malloc
	mov	r6, r0
	ldr	r0, [r4]
	ldr	fp, .L177+4
	bl	storage_file_alloc
	movs	r7, #9
	mov	r5, r0
.L164:
	movs	r3, #1
	mov	r2, r3
	mov	r1, r8
	mov	r0, r5
	bl	storage_file_open
	cbnz	r0, .L163
	ldr	r1, .L177
	str	r7, [sp]
	mov	r3, r8
	mov	r2, fp
	movs	r0, #3
	bl	furi_log_print_format
	mov	r0, r5
	bl	storage_file_close
	movs	r0, #25
	bl	furi_delay_ms
	subs	r7, r7, #1
	bcs	.L164
.L163:
	mov	r0, r5
	bl	storage_file_is_open
	cbnz	r0, .L165
.L168:
	movs	r4, #0
.L166:
	mov	r0, r5
	bl	storage_file_free
	mov	r0, r6
	bl	free
	mov	r0, r4
	add	sp, sp, #12
	@ sp needed
	pop	{r4, r5, r6, r7, r8, r9, r10, fp, pc}
.L165:
	mov	r2, r10
	mov	r1, r9
	mov	r0, r4
	bl	tar_archive_file_add_header
	cmp	r0, #0
	beq	.L168
.L167:
	mov	r2, #10240
	mov	r1, r6
	mov	r0, r5
	bl	storage_file_read
	uxth	r3, r0
	cbnz	r3, .L170
	mov	r0, r4
	bl	tar_archive_file_finalize
	b	.L169
.L170:
	uxth	r2, r0
	mov	r1, r6
	mov	r0, r4
	bl	tar_archive_file_add_data_block
	cmp	r0, #0
	bne	.L167
.L169:
	and	r4, r0, #1
	b	.L166
.L178:
	.align	2
.L177:
	.word	.LC1
	.word	.LC0
	.size	tar_archive_add_file, .-tar_archive_add_file
	.section	.rodata.tar_archive_add_dir.str1.1,"aMS",%progbits,1
@ Furi log format
.LC10:
	.ascii	"Backing up '%s', '%s'\000"
	.section	.text.tar_archive_add_dir,"ax",%progbits
	.align	1
	.global	tar_archive_add_dir
	.syntax unified
	.thumb
	.thumb_func
	.type	tar_archive_add_dir, %function
tar_archive_add_dir:
	@ args = 0, pretend = 0, frame = 24
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, r8, r9, r10, fp, lr}
	mov	fp, r1
	sub	sp, sp, #36
	mov	r8, r2
	mov	r7, r0
	cbnz	r0, .L180
.L201:
	mov	ip, #2
	.syntax unified
	sukima1265:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L180:
	cmp	r2, #0
	beq	.L201
	ldr	r0, [r0]
	bl	storage_file_alloc
	ldr	r2, .L202
	ldr	r1, .L202+4
	str	r8, [sp]
	mov	r3, fp
	mov	r10, r0
	movs	r0, #4
	bl	furi_log_print_format
	movs	r0, #254
	bl	malloc
	mov	r1, fp
	mov	r6, r0
	mov	r0, r10
	bl	storage_dir_open
	mov	r9, r0
	cbz	r0, .L188
.L191:
	movs	r3, #254
	mov	r2, r6
	add	r1, sp, #16
	mov	r0, r10
	bl	storage_dir_read
	cbz	r0, .L183
	bl	furi_string_alloc
	mov	r4, r0
	bl	furi_string_alloc
	mov	r1, r6
	mov	r2, r0
	mov	r5, r0
	mov	r0, fp
	bl	path_concat
	ldrb	r3, [r8]	@ zero_extendqisi2
	cbz	r3, .L184
	mov	r2, r4
	mov	r1, r6
	mov	r0, r8
	bl	path_concat
.L185:
	add	r0, sp, #16
	bl	file_info_is_dir
	cbz	r0, .L186
	mov	r0, r4
	bl	furi_string_get_cstr
	mov	r1, r0
	mov	r0, r7
	bl	tar_archive_dir_add_element
	cbnz	r0, .L187
.L189:
	mov	r0, r4
	bl	furi_string_free
	mov	r0, r5
	bl	furi_string_free
.L188:
	mov	r9, #0
.L183:
	mov	r0, r6
	bl	free
	mov	r0, r10
	bl	storage_file_free
	mov	r0, r9
	add	sp, sp, #36
	@ sp needed
	pop	{r4, r5, r6, r7, r8, r9, r10, fp, pc}
.L184:
	mov	r1, r6
	mov	r0, r4
	bl	furi_string_set_str
	b	.L185
.L187:
	mov	r0, r5
	bl	furi_string_get_cstr
	str	r0, [sp, #12]
	mov	r0, r4
	bl	furi_string_get_cstr
	ldr	r1, [sp, #12]
	mov	r2, r0
	mov	r0, r7
	bl	tar_archive_add_dir
	cmp	r0, #0
	beq	.L189
	mov	r0, r4
	bl	furi_string_free
	mov	r0, r5
	bl	furi_string_free
	b	.L191
.L186:
	mov	r0, r5
	bl	furi_string_get_cstr
	str	r0, [sp, #12]
	mov	r0, r4
	bl	furi_string_get_cstr
	ldr	r3, [sp, #24]
	ldr	r1, [sp, #12]
	mov	r2, r0
	mov	r0, r7
	bl	tar_archive_add_file
	str	r0, [sp, #12]
	mov	r0, r4
	bl	furi_string_free
	mov	r0, r5
	bl	furi_string_free
	ldr	r3, [sp, #12]
	cmp	r3, #0
	bne	.L191
	b	.L188
.L203:
	.align	2
.L202:
	.word	.LC10
	.word	.LC1
	.size	tar_archive_add_dir, .-tar_archive_add_dir
	.section	.text.tar_archive_unpack_file,"ax",%progbits
	.align	1
	.global	tar_archive_unpack_file
	.syntax unified
	.thumb
	.thumb_func
	.type	tar_archive_unpack_file, %function
tar_archive_unpack_file:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, lr}
	mov	r5, r2
	mov	r4, r0
	cbnz	r0, .L205
.L210:
	mov	ip, #2
	.syntax unified
	sukima1431:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L205:
	cmp	r1, #0
	beq	.L210
	cmp	r2, #0
	beq	.L210
	adds	r0, r0, #8
	bl	mtar_find
	cbnz	r0, .L208
	mov	r1, r5
	mov	r0, r4
	pop	{r3, r4, r5, lr}
	b	archive_extract_current_file
.L208:
	movs	r0, #0
	pop	{r3, r4, r5, pc}
	.size	tar_archive_unpack_file, .-tar_archive_unpack_file
	.global	compressed_ops
	.section	.rodata.compressed_ops,"a"
	.align	2
	.type	compressed_ops, %object
	.size	compressed_ops, 16
compressed_ops:
	.word	mtar_compressed_file_read
	.word	0
	.word	mtar_compressed_file_seek
	.word	mtar_compressed_file_close
	.global	filesystem_ops
	.section	.rodata.filesystem_ops,"a"
	.align	2
	.type	filesystem_ops, %object
	.size	filesystem_ops, 16
filesystem_ops:
	.word	mtar_storage_file_read
	.word	mtar_storage_file_write
	.word	mtar_storage_file_seek
	.word	mtar_storage_file_close
