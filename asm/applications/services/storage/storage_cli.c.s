@ Main firmware build of applications/services/storage/storage_cli.c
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
	.file	"storage_cli.c"
	.text
	.section	.rodata.storage_cli_print_error.str1.1,"aMS",%progbits,1
.LC0:
	.ascii	"Storage error: %s\015\012\000"
	.section	.text.storage_cli_print_error,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	storage_cli_print_error, %function
storage_cli_print_error:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, lr}
	bl	storage_error_get_desc
	pop	{r3, lr}
	mov	r1, r0
	ldr	r0, .L2
	b	printf
.L3:
	.align	2
.L2:
	.word	.LC0
	.size	storage_cli_print_error, .-storage_cli_print_error
	.section	.rodata.tar_extract_file_callback.str1.1,"aMS",%progbits,1
.LC1:
	.ascii	"D\000"
.LC2:
	.ascii	"F\000"
.LC3:
	.ascii	"\011%s %s\015\012\000"
	.section	.text.tar_extract_file_callback,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	tar_extract_file_callback, %function
tar_extract_file_callback:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, lr}
	mov	r2, r0
	ldr	r3, .L7
	ldr	r0, .L7+4
	cmp	r1, #0
	ite	eq
	moveq	r1, r0
	movne	r1, r3
	ldr	r0, .L7+8
	bl	printf
	movs	r0, #1
	pop	{r3, pc}
.L8:
	.align	2
.L7:
	.word	.LC1
	.word	.LC2
	.word	.LC3
	.size	tar_extract_file_callback, .-tar_extract_file_callback
	.section	.rodata.storage_cli_timestamp.str1.1,"aMS",%progbits,1
.LC4:
	.ascii	"storage\000"
.LC5:
	.ascii	"Invalid arguments\015\000"
.LC6:
	.ascii	"Timestamp %lu\015\012\000"
	.section	.text.storage_cli_timestamp,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	storage_cli_timestamp, %function
storage_cli_timestamp:
	@ args = 0, pretend = 0, frame = 8
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r2, r4, r5, lr}
	ldr	r0, .L12
	mov	r5, r1
	bl	furi_record_open
	movs	r3, #0
	mov	r4, r0
	mov	r0, r5
	str	r3, [sp, #4]
	bl	furi_string_get_cstr
	add	r2, sp, #4
	mov	r1, r0
	mov	r0, r4
	bl	storage_common_timestamp
	cbz	r0, .L10
	ldr	r0, .L12+4
	bl	puts
.L11:
	ldr	r0, .L12
	bl	furi_record_close
	add	sp, sp, #12
	@ sp needed
	pop	{r4, r5, pc}
.L10:
	ldr	r1, [sp, #4]
	ldr	r0, .L12+8
	bl	printf
	b	.L11
.L13:
	.align	2
.L12:
	.word	.LC4
	.word	.LC5
	.word	.LC6
	.size	storage_cli_timestamp, .-storage_cli_timestamp
	.section	.text.storage_cli_mkdir,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	storage_cli_mkdir, %function
storage_cli_mkdir:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, lr}
	ldr	r0, .L19
	mov	r5, r1
	bl	furi_record_open
	mov	r4, r0
	mov	r0, r5
	bl	furi_string_get_cstr
	mov	r1, r0
	mov	r0, r4
	bl	storage_common_mkdir
	cbz	r0, .L15
	bl	storage_cli_print_error
.L15:
	pop	{r3, r4, r5, lr}
	ldr	r0, .L19
	b	furi_record_close
.L20:
	.align	2
.L19:
	.word	.LC4
	.size	storage_cli_mkdir, .-storage_cli_mkdir
	.section	.rodata.storage_cli_write.str1.1,"aMS",%progbits,1
.LC7:
	.ascii	"Just write your text data. New line by Ctrl+Enter, "
	.ascii	"exit by Ctrl+C.\015\000"
.LC8:
	.ascii	"\015\000"
	.section	.text.storage_cli_write,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	storage_cli_write, %function
storage_cli_write:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, r8, lr}
	ldr	r0, .L35
	mov	r6, r1
	bl	furi_record_open
	bl	storage_file_alloc
	mov	r4, r0
	mov	r0, #512
	bl	malloc
	mov	r5, r0
	mov	r0, r6
	bl	furi_string_get_cstr
	movs	r3, #4
	mov	r1, r0
	movs	r2, #2
	mov	r0, r4
	bl	storage_file_open
	cmp	r0, #0
	beq	.L22
	ldr	r0, .L35+4
	ldr	r8, .L35+12
	bl	puts
	movs	r7, #0
.L23:
	bl	getchar
	cmp	r0, #3
	ubfx	r6, r7, #0, #9
	bne	.L24
	cbz	r6, .L26
.L25:
	mov	r2, r6
	mov	r1, r5
	mov	r0, r4
	bl	storage_file_write
	cmp	r6, r0
	beq	.L27
.L34:
	mov	r0, r4
	bl	storage_file_get_error
	bl	storage_cli_print_error
	b	.L27
.L24:
	adds	r3, r0, #1
	bne	.L26
	cmp	r6, #0
	bne	.L25
.L27:
	ldr	r0, .L35+8
	bl	puts
.L30:
	mov	r0, r4
	bl	storage_file_close
	mov	r0, r5
	bl	free
	mov	r0, r4
	bl	storage_file_free
	pop	{r4, r5, r6, r7, r8, lr}
	ldr	r0, .L35
	b	furi_record_close
.L26:
	strb	r0, [r5, r6]
	uxtb	r0, r0
	bl	putchar
	ldr	r3, [r8]
	adds	r7, r7, #1
	ldr	r0, [r3, #8]
	bl	fflush
	ubfx	r3, r7, #0, #9
	cmp	r3, #0
	bne	.L23
	mov	r2, #512
	mov	r1, r5
	mov	r0, r4
	bl	storage_file_write
	cmp	r0, #512
	beq	.L23
	b	.L34
.L22:
	mov	r0, r4
	bl	storage_file_get_error
	bl	storage_cli_print_error
	b	.L30
.L36:
	.align	2
.L35:
	.word	.LC4
	.word	.LC7
	.word	.LC8
	.word	_impure_ptr
	.size	storage_cli_write, .-storage_cli_write
	.section	.rodata.storage_cli_read.str1.1,"aMS",%progbits,1
.LC9:
	.ascii	"Size: %lu\015\012\000"
	.section	.text.storage_cli_read,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	storage_cli_read, %function
storage_cli_read:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, r6, r7, lr}
	mov	r7, r0
	ldr	r0, .L43
	mov	r5, r1
	bl	furi_record_open
	bl	storage_file_alloc
	mov	r4, r0
	mov	r0, r5
	bl	furi_string_get_cstr
	movs	r3, #1
	mov	r1, r0
	mov	r2, r3
	mov	r0, r4
	bl	storage_file_open
	cbz	r0, .L38
	movs	r0, #128
	bl	malloc
	mov	r5, r0
	mov	r0, r4
	bl	storage_file_size
	mov	r1, r0
	ldr	r0, .L43+4
	bl	printf
.L40:
	movs	r2, #128
	mov	r1, r5
	mov	r0, r4
	bl	storage_file_read
	mov	r1, r5
	mov	r6, r0
	mov	r2, r0
	mov	r0, r7
	bl	pipe_send
	cmp	r0, r6
	bne	.L39
	cmp	r0, #0
	bne	.L40
.L39:
	ldr	r0, .L43+8
	bl	puts
	mov	r0, r5
	bl	free
.L41:
	mov	r0, r4
	bl	storage_file_close
	mov	r0, r4
	bl	storage_file_free
	pop	{r3, r4, r5, r6, r7, lr}
	ldr	r0, .L43
	b	furi_record_close
.L38:
	mov	r0, r4
	bl	storage_file_get_error
	bl	storage_cli_print_error
	b	.L41
.L44:
	.align	2
.L43:
	.word	.LC4
	.word	.LC9
	.word	.LC8
	.size	storage_cli_read, .-storage_cli_read
	.section	.rodata.storage_cli_stat.str1.1,"aMS",%progbits,1
.LC10:
	.ascii	"/\000"
.LC11:
	.ascii	"Storage\015\000"
.LC12:
	.ascii	"/ext\000"
.LC13:
	.ascii	"/int\000"
.LC14:
	.ascii	"/any\000"
.LC15:
	.ascii	"Storage, %luKiB total, %luKiB free\015\012\000"
.LC16:
	.ascii	"Directory\015\000"
.LC17:
	.ascii	"File, size: %lub\015\012\000"
	.section	.text.storage_cli_stat,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	storage_cli_stat, %function
storage_cli_stat:
	@ args = 0, pretend = 0, frame = 24
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, lr}
	ldr	r0, .L66
	sub	sp, sp, #28
	mov	r4, r1
	bl	furi_record_open
	ldr	r1, .L66+4
	mov	r5, r0
	mov	r0, r4
	bl	furi_string_cmp_str
	cbnz	r0, .L46
	ldr	r0, .L66+8
.L65:
	bl	puts
	b	.L47
.L46:
	ldr	r1, .L66+12
	mov	r0, r4
	bl	furi_string_cmp_str
	cbnz	r0, .L48
.L51:
	mov	r0, r4
	bl	furi_string_get_cstr
	add	r3, sp, #8
	mov	r1, r0
	mov	r2, sp
	mov	r0, r5
	bl	storage_common_fs_info
	cmp	r0, #0
	bne	.L54
	ldr	r2, [sp, #8]
	ldr	r3, [sp, #12]
	ldr	r1, [sp]
	ldr	r0, .L66+16
	lsrs	r2, r2, #10
	orr	r2, r2, r3, lsl #22
	ldr	r3, [sp, #4]
	lsrs	r1, r1, #10
	orr	r1, r1, r3, lsl #22
	bl	printf
.L47:
	ldr	r0, .L66
	add	sp, sp, #28
	@ sp needed
	pop	{r4, r5, lr}
	b	furi_record_close
.L48:
	ldr	r1, .L66+20
	mov	r0, r4
	bl	furi_string_cmp_str
	cmp	r0, #0
	beq	.L51
	ldr	r1, .L66+24
	mov	r0, r4
	bl	furi_string_cmp_str
	cmp	r0, #0
	beq	.L51
	mov	r0, r4
	bl	furi_string_get_cstr
	add	r2, sp, #8
	mov	r1, r0
	mov	r0, r5
	bl	storage_common_stat
	cbnz	r0, .L54
	add	r0, sp, #8
	bl	file_info_is_dir
	cbz	r0, .L55
	ldr	r0, .L66+28
	b	.L65
.L55:
	ldr	r1, [sp, #16]
	ldr	r0, .L66+32
	bl	printf
	b	.L47
.L54:
	bl	storage_cli_print_error
	b	.L47
.L67:
	.align	2
.L66:
	.word	.LC4
	.word	.LC10
	.word	.LC11
	.word	.LC12
	.word	.LC15
	.word	.LC13
	.word	.LC14
	.word	.LC16
	.word	.LC17
	.size	storage_cli_stat, .-storage_cli_stat
	.section	.rodata.storage_cli_md5.str1.1,"aMS",%progbits,1
.LC18:
	.ascii	"%s\015\012\000"
	.section	.text.storage_cli_md5,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	storage_cli_md5, %function
storage_cli_md5:
	@ args = 0, pretend = 0, frame = 8
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r4, r5, r6, lr}
	ldr	r0, .L71
	mov	r6, r1
	bl	furi_record_open
	bl	storage_file_alloc
	mov	r4, r0
	bl	furi_string_alloc
	mov	r5, r0
	mov	r0, r6
	bl	furi_string_get_cstr
	add	r3, sp, #7
	mov	r1, r0
	mov	r2, r5
	mov	r0, r4
	bl	md5_string_calc_file
	cbz	r0, .L69
	mov	r0, r5
	bl	furi_string_get_cstr
	mov	r1, r0
	ldr	r0, .L71+4
	bl	printf
.L70:
	mov	r0, r5
	bl	furi_string_free
	mov	r0, r4
	bl	storage_file_close
	mov	r0, r4
	bl	storage_file_free
	ldr	r0, .L71
	bl	furi_record_close
	add	sp, sp, #8
	@ sp needed
	pop	{r4, r5, r6, pc}
.L69:
	ldrb	r0, [sp, #7]	@ zero_extendqisi2
	bl	storage_cli_print_error
	b	.L70
.L72:
	.align	2
.L71:
	.word	.LC4
	.word	.LC18
	.size	storage_cli_md5, .-storage_cli_md5
	.section	.rodata.storage_cli_print_usage.str1.1,"aMS",%progbits,1
.LC19:
	.ascii	"\011\000"
.LC20:
	.ascii	"\011\011\000"
.LC21:
	.ascii	"Usage:\015\000"
.LC22:
	.ascii	"storage <cmd> <path> <args>\015\000"
.LC23:
	.ascii	"The path must start with /int or /ext\015\000"
.LC24:
	.ascii	"Cmd list:\015\000"
.LC25:
	.ascii	"\011%s%s - %s\015\012\000"
	.section	.text.storage_cli_print_usage,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	storage_cli_print_usage, %function
storage_cli_print_usage:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, r6, r7, r8, r9, lr}
	ldr	r0, .L78
	ldr	r4, .L78+4
	ldr	r9, .L78+24
	ldr	r8, .L78+28
	ldr	r7, .L78+8
	bl	puts
	ldr	r0, .L78+12
	bl	puts
	ldr	r0, .L78+16
	bl	puts
	ldr	r0, .L78+20
	bl	puts
	movs	r5, #0
.L75:
	ldr	r6, [r4]
	mov	r0, r6
	bl	strlen
	adds	r5, r5, #1
	cmp	r0, #8
	ite	ls
	movls	r2, r9
	movhi	r2, r8
	ldr	r3, [r4, #4]
	mov	r1, r6
	mov	r0, r7
	bl	printf
	cmp	r5, #17
	add	r4, r4, #12
	bne	.L75
	pop	{r3, r4, r5, r6, r7, r8, r9, pc}
.L79:
	.align	2
.L78:
	.word	.LC21
	.word	storage_cli_commands
	.word	.LC25
	.word	.LC22
	.word	.LC23
	.word	.LC24
	.word	.LC20
	.word	.LC19
	.size	storage_cli_print_usage, .-storage_cli_print_usage
	.section	.text.storage_cli,"ax",%progbits
	.align	1
	.global	storage_cli
	.syntax unified
	.thumb
	.thumb_func
	.type	storage_cli, %function
storage_cli:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, r6, r7, r8, r9, r10, fp, lr}
	mov	r6, r1
	mov	r8, r0
	bl	furi_string_alloc
	mov	r4, r0
	bl	furi_string_alloc
	mov	r1, r4
	mov	r5, r0
	mov	r0, r6
	bl	args_read_string_and_trim
	cbnz	r0, .L81
.L83:
	bl	storage_cli_print_usage
.L82:
	mov	r0, r5
	bl	furi_string_free
	mov	r0, r4
	pop	{r3, r4, r5, r6, r7, r8, r9, r10, fp, lr}
	b	furi_string_free
.L81:
	mov	r1, r5
	mov	r0, r6
	bl	args_read_probably_quoted_string_and_trim
	cmp	r0, #0
	beq	.L83
	ldr	r9, .L90
	movs	r7, #0
	mov	r10, #12
.L85:
	mul	r3, r10, r7
	mov	r0, r4
	ldr	r1, [r9, r3]
	add	fp, r3, r9
	bl	furi_string_cmp_str
	cbnz	r0, .L84
	ldr	r3, [fp, #8]
	mov	r2, r6
	mov	r1, r5
	mov	r0, r8
	blx	r3
	b	.L82
.L84:
	adds	r7, r7, #1
	cmp	r7, #17
	bne	.L85
	b	.L83
.L91:
	.align	2
.L90:
	.word	storage_cli_commands
	.size	storage_cli, .-storage_cli
	.section	.rodata.storage_cli_extract.str1.1,"aMS",%progbits,1
.LC26:
	.ascii	"success\000"
.LC27:
	.ascii	"failed\000"
.LC28:
	.ascii	"Failed to open archive\015\000"
.LC29:
	.ascii	"Unpacking to %s\015\012\000"
.LC30:
	.ascii	"Decompression %s in %lu ticks \015\012\000"
	.section	.text.storage_cli_extract,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	storage_cli_extract, %function
storage_cli_extract:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, r6, r7, lr}
	mov	r6, r1
	mov	r5, r2
	bl	furi_string_alloc
	mov	r4, r0
	mov	r1, r0
	mov	r0, r5
	bl	args_read_probably_quoted_string_and_trim
	cbnz	r0, .L93
	bl	storage_cli_print_usage
	mov	r0, r4
	pop	{r3, r4, r5, r6, r7, lr}
	b	furi_string_free
.L93:
	ldr	r0, .L98
	bl	furi_record_open
	bl	tar_archive_alloc
	mov	r5, r0
	mov	r0, r6
	bl	furi_string_get_cstr
	bl	tar_archive_get_mode_for_path
	mov	r7, r0
	mov	r0, r6
	bl	furi_string_get_cstr
	mov	r2, r7
	mov	r1, r0
	mov	r0, r5
	bl	tar_archive_open
	cbnz	r0, .L94
	ldr	r0, .L98+4
	bl	puts
.L95:
	mov	r0, r5
	bl	tar_archive_free
	mov	r0, r4
	bl	furi_string_free
	pop	{r3, r4, r5, r6, r7, lr}
	ldr	r0, .L98
	b	furi_record_close
.L94:
	bl	furi_get_tick
	movs	r2, #0
	ldr	r1, .L98+8
	mov	r7, r0
	mov	r0, r5
	bl	tar_archive_set_file_callback
	mov	r0, r4
	bl	furi_string_get_cstr
	mov	r1, r0
	ldr	r0, .L98+12
	bl	printf
	mov	r0, r4
	bl	furi_string_get_cstr
	movs	r2, #0
	mov	r1, r0
	mov	r0, r5
	bl	tar_archive_unpack_to
	mov	r6, r0
	bl	furi_get_tick
	ldr	r3, .L98+16
	ldr	r1, .L98+20
	subs	r2, r0, r7
	cmp	r6, #0
	it	ne
	movne	r1, r3
	ldr	r0, .L98+24
	bl	printf
	b	.L95
.L99:
	.align	2
.L98:
	.word	.LC4
	.word	.LC28
	.word	tar_extract_file_callback
	.word	.LC29
	.word	.LC26
	.word	.LC27
	.word	.LC30
	.size	storage_cli_extract, .-storage_cli_extract
	.section	.rodata.storage_cli_info.str1.1,"aMS",%progbits,1
.LC31:
	.ascii	"Unknown\000"
.LC32:
	.ascii	"Label: %s\015\012Type: Virtual\015\012%luKiB total\015"
	.ascii	"\012%luKiB free\015\012\000"
.LC33:
	.ascii	"Label: %s\015\012Type: %s\015\012%luKiB total\015\012"
	.ascii	"%luKiB free\015\012%02x%s %s v%i.%i\015\012SN:%04lx"
	.ascii	" %02i/%i\015\012\000"
	.section	.text.storage_cli_info,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	storage_cli_info, %function
storage_cli_info:
	@ args = 0, pretend = 0, frame = 80
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, lr}
	ldr	r0, .L111
	sub	sp, sp, #124
	mov	r5, r1
	bl	furi_record_open
	ldr	r1, .L111+4
	mov	r4, r0
	mov	r0, r5
	bl	furi_string_cmp_str
	cbnz	r0, .L101
	ldr	r1, .L111+4
	add	r3, sp, #48
	add	r2, sp, #40
	mov	r0, r4
	bl	storage_common_fs_info
	cbz	r0, .L102
.L110:
	bl	storage_cli_print_error
	b	.L105
.L102:
	bl	furi_hal_version_get_name_ptr
	cbz	r0, .L109
	bl	furi_hal_version_get_name_ptr
	mov	r1, r0
.L104:
	ldr	r3, [sp, #48]
	ldr	r0, [sp, #52]
	ldr	r2, [sp, #40]
	lsrs	r3, r3, #10
	orr	r3, r3, r0, lsl #22
	ldr	r0, [sp, #44]
	lsrs	r2, r2, #10
	orr	r2, r2, r0, lsl #22
	ldr	r0, .L111+8
	bl	printf
.L105:
	ldr	r0, .L111
	add	sp, sp, #124
	@ sp needed
	pop	{r4, r5, lr}
	b	furi_record_close
.L109:
	ldr	r1, .L111+12
	b	.L104
.L101:
	ldr	r1, .L111+16
	mov	r0, r5
	bl	furi_string_cmp_str
	cbnz	r0, .L106
	add	r1, sp, #48
	mov	r0, r4
	bl	storage_sd_info
	cmp	r0, #0
	bne	.L110
	ldrb	r0, [sp, #48]	@ zero_extendqisi2
	bl	sd_api_get_fs_type_text
	ldrh	r3, [sp, #118]
	str	r3, [sp, #32]
	ldrb	r3, [sp, #116]	@ zero_extendqisi2
	str	r3, [sp, #28]
	ldr	r3, [sp, #112]
	str	r3, [sp, #24]
	ldrb	r3, [sp, #109]	@ zero_extendqisi2
	str	r3, [sp, #20]
	ldrb	r3, [sp, #108]	@ zero_extendqisi2
	str	r3, [sp, #16]
	add	r3, sp, #102
	str	r3, [sp, #12]
	add	r3, sp, #99
	str	r3, [sp, #8]
	ldrb	r3, [sp, #98]	@ zero_extendqisi2
	str	r3, [sp, #4]
	ldr	r3, [sp, #56]
	str	r3, [sp]
	mov	r2, r0
	ldr	r3, [sp, #52]
	ldr	r0, .L111+20
	add	r1, sp, #64
	bl	printf
	b	.L105
.L106:
	bl	storage_cli_print_usage
	b	.L105
.L112:
	.align	2
.L111:
	.word	.LC4
	.word	.LC13
	.word	.LC32
	.word	.LC31
	.word	.LC12
	.word	.LC33
	.size	storage_cli_info, .-storage_cli_info
	.section	.rodata.storage_cli_read_chunks.str1.1,"aMS",%progbits,1
.LC34:
	.ascii	"Size: %llu\015\012\000"
.LC35:
	.ascii	"\015\012Ready?\015\000"
	.section	.text.storage_cli_read_chunks,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	storage_cli_read_chunks, %function
storage_cli_read_chunks:
	@ args = 0, pretend = 0, frame = 8
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r2, r4, r5, r6, r7, r8, r9, r10, fp, lr}
	mov	r9, r0
	ldr	r0, .L125
	mov	r6, r2
	mov	r5, r1
	bl	furi_record_open
	bl	storage_file_alloc
	mov	r4, r0
	mov	r0, r6
	bl	furi_string_get_cstr
	movs	r3, #10
	add	r2, sp, #4
	movs	r1, #0
	bl	strint_to_uint32
	cbz	r0, .L114
	bl	storage_cli_print_usage
.L115:
	mov	r0, r4
	bl	storage_file_close
	mov	r0, r4
	bl	storage_file_free
	ldr	r0, .L125
	bl	furi_record_close
	add	sp, sp, #12
	@ sp needed
	pop	{r4, r5, r6, r7, r8, r9, r10, fp, pc}
.L114:
	mov	r0, r5
	bl	furi_string_get_cstr
	movs	r3, #1
	mov	r1, r0
	mov	r2, r3
	mov	r0, r4
	bl	storage_file_open
	cbz	r0, .L116
	mov	r0, r4
	bl	storage_file_size
	mov	r2, r0
	mov	r5, r0
	mov	r3, r1
	ldr	r0, .L125+4
	mov	r7, r1
	bl	printf
	ldr	r0, [sp, #4]
	cbz	r0, .L117
	bl	malloc
	ldr	r10, .L125+12
	mov	r8, r0
.L118:
	orrs	r3, r5, r7
	beq	.L120
	mov	r0, r10
	bl	puts
	bl	getchar
	adds	r0, r0, #1
	bne	.L119
.L120:
	mov	r0, r8
	bl	free
.L117:
	ldr	r0, .L125+8
	bl	puts
	b	.L115
.L119:
	ldr	r2, [sp, #4]
	mov	r1, r8
	mov	r0, r4
	bl	storage_file_read
	mov	r1, r8
	mov	fp, r0
	mov	r2, r0
	mov	r0, r9
	bl	pipe_send
	cmp	r0, fp
	bne	.L120
	subs	r6, r5, r0
	mov	r5, r6
	sbc	r7, r7, #0
	b	.L118
.L116:
	mov	r0, r4
	bl	storage_file_get_error
	bl	storage_cli_print_error
	b	.L115
.L126:
	.align	2
.L125:
	.word	.LC4
	.word	.LC34
	.word	.LC8
	.word	.LC35
	.size	storage_cli_read_chunks, .-storage_cli_read_chunks
	.section	.rodata.storage_cli_write_chunk.str1.1,"aMS",%progbits,1
.LC36:
	.ascii	"Ready\015\000"
	.section	.text.storage_cli_write_chunk,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	storage_cli_write_chunk, %function
storage_cli_write_chunk:
	@ args = 0, pretend = 0, frame = 8
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r2, r4, r5, r6, r7, lr}
	mov	r7, r0
	ldr	r0, .L138
	mov	r6, r2
	mov	r5, r1
	bl	furi_record_open
	bl	storage_file_alloc
	mov	r4, r0
	mov	r0, r6
	bl	furi_string_get_cstr
	movs	r3, #10
	add	r2, sp, #4
	movs	r1, #0
	bl	strint_to_uint32
	cbz	r0, .L128
	bl	storage_cli_print_usage
.L129:
	mov	r0, r4
	bl	storage_file_free
	ldr	r0, .L138
	bl	furi_record_close
	add	sp, sp, #12
	@ sp needed
	pop	{r4, r5, r6, r7, pc}
.L128:
	mov	r0, r5
	bl	furi_string_get_cstr
	movs	r3, #4
	mov	r1, r0
	movs	r2, #2
	mov	r0, r4
	bl	storage_file_open
	cbz	r0, .L130
	ldr	r0, .L138+4
	bl	puts
	mov	r0, #1024
	bl	malloc
	mov	r6, r0
.L131:
	ldr	r5, [sp, #4]
	cbz	r5, .L133
	cmp	r5, #1024
	it	cs
	movcs	r5, #1024
	mov	r2, r5
	mov	r1, r6
	mov	r0, r7
	bl	pipe_receive
	cmp	r5, r0
	bne	.L133
	mov	r2, r5
	mov	r1, r6
	mov	r0, r4
	bl	storage_file_write
	cmp	r5, r0
	beq	.L134
	mov	r0, r4
	bl	storage_file_get_error
	bl	storage_cli_print_error
.L133:
	mov	r0, r6
	bl	free
.L137:
	mov	r0, r4
	bl	storage_file_close
	b	.L129
.L134:
	ldr	r3, [sp, #4]
	subs	r3, r3, r5
	str	r3, [sp, #4]
	b	.L131
.L130:
	mov	r0, r4
	bl	storage_file_get_error
	bl	storage_cli_print_error
	b	.L137
.L139:
	.align	2
.L138:
	.word	.LC4
	.word	.LC36
	.size	storage_cli_write_chunk, .-storage_cli_write_chunk
	.section	.rodata.storage_cli_print_item.str1.1,"aMS",%progbits,1
.LC37:
	.ascii	"\011[D] %s\015\012\000"
.LC38:
	.ascii	"\011[F] %s %lub\015\012\000"
	.section	.text.storage_cli_print_item,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	storage_cli_print_item, %function
storage_cli_print_item:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, lr}
	mov	r5, r0
	mov	r4, r1
	bl	file_info_is_dir
	cbz	r0, .L141
	mov	r1, r4
	ldr	r0, .L142
	pop	{r3, r4, r5, lr}
	b	printf
.L141:
	ldr	r2, [r5, #8]
	ldr	r0, .L142+4
	mov	r1, r4
	pop	{r3, r4, r5, lr}
	b	printf
.L143:
	.align	2
.L142:
	.word	.LC37
	.word	.LC38
	.size	storage_cli_print_item, .-storage_cli_print_item
	.section	.rodata.storage_cli_tree.str1.1,"aMS",%progbits,1
.LC39:
	.ascii	"\011Empty\015\000"
	.section	.text.storage_cli_tree,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	storage_cli_tree, %function
storage_cli_tree:
	@ args = 0, pretend = 0, frame = 16
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, lr}
	ldr	r7, .L154
	sub	sp, sp, #20
	mov	r6, r0
	mov	r4, r1
.L146:
	mov	r1, r7
	mov	r0, r4
	bl	furi_string_cmp_str
	mov	r5, r0
	cbnz	r0, .L145
	mov	r0, r4
	ldr	r1, .L154+4
	bl	furi_string_set_str
	mov	r1, r4
	mov	r0, r6
	mov	r2, r5
	bl	storage_cli_tree
	ldr	r1, .L154+8
	mov	r0, r4
	bl	furi_string_set_str
	b	.L146
.L145:
	ldr	r0, .L154+12
	bl	furi_record_open
	bl	dir_walk_alloc
	mov	r5, r0
	bl	furi_string_alloc
	mov	r6, r0
	mov	r0, r4
	bl	furi_string_get_cstr
	mov	r1, r0
	mov	r0, r5
	bl	dir_walk_open
	mov	r4, r0
	cbnz	r0, .L152
	mov	r0, r5
	bl	dir_walk_get_error
	bl	storage_cli_print_error
	b	.L151
.L149:
	mov	r0, r6
	bl	furi_string_get_cstr
	mov	r1, r0
	mov	r0, sp
	bl	storage_cli_print_item
	mov	r7, r4
.L147:
	mov	r2, sp
	mov	r1, r6
	mov	r0, r5
	bl	dir_walk_read
	cmp	r0, #0
	beq	.L149
	cbnz	r7, .L151
	ldr	r0, .L154+16
	bl	puts
.L151:
	mov	r0, r6
	bl	furi_string_free
	mov	r0, r5
	bl	dir_walk_free
	ldr	r0, .L154+12
	add	sp, sp, #20
	@ sp needed
	pop	{r4, r5, r6, r7, lr}
	b	furi_record_close
.L152:
	movs	r7, #0
	b	.L147
.L155:
	.align	2
.L154:
	.word	.LC10
	.word	.LC13
	.word	.LC12
	.word	.LC4
	.word	.LC39
	.size	storage_cli_tree, .-storage_cli_tree
	.section	.text.storage_cli_list.part.0,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	storage_cli_list.part.0, %function
storage_cli_list.part.0:
	@ args = 0, pretend = 0, frame = 272
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, lr}
	mov	r5, r0
	sub	sp, sp, #272
	ldr	r0, .L164
	bl	furi_record_open
	bl	storage_file_alloc
	mov	r4, r0
	mov	r0, r5
	bl	furi_string_get_cstr
	mov	r1, r0
	mov	r0, r4
	bl	storage_dir_open
	cbnz	r0, .L162
	mov	r0, r4
	bl	storage_file_get_error
	bl	storage_cli_print_error
	b	.L161
.L159:
	add	r1, sp, #16
	mov	r0, sp
	bl	storage_cli_print_item
	mov	r6, r5
.L157:
	movs	r3, #254
	add	r2, sp, #16
	mov	r1, sp
	mov	r0, r4
	bl	storage_dir_read
	mov	r5, r0
	cmp	r0, #0
	bne	.L159
	cbnz	r6, .L161
	ldr	r0, .L164+4
	bl	puts
.L161:
	mov	r0, r4
	bl	storage_dir_close
	mov	r0, r4
	bl	storage_file_free
	ldr	r0, .L164
	add	sp, sp, #272
	@ sp needed
	pop	{r4, r5, r6, lr}
	b	furi_record_close
.L162:
	movs	r6, #0
	b	.L157
.L165:
	.align	2
.L164:
	.word	.LC4
	.word	.LC39
	.size	storage_cli_list.part.0, .-storage_cli_list.part.0
	.section	.rodata.storage_cli_list.str1.1,"aMS",%progbits,1
.LC40:
	.ascii	"\011[D] int\015\000"
.LC41:
	.ascii	"\011[D] ext\015\000"
.LC42:
	.ascii	"\011[D] any\015\000"
	.section	.text.storage_cli_list,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	storage_cli_list, %function
storage_cli_list:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	mov	r4, r1
	mov	r0, r4
	ldr	r1, .L168
	bl	furi_string_cmp_str
	cbnz	r0, .L167
	ldr	r0, .L168+4
	bl	puts
	ldr	r0, .L168+8
	bl	puts
	pop	{r4, lr}
	ldr	r0, .L168+12
	b	puts
.L167:
	mov	r0, r4
	pop	{r4, lr}
	b	storage_cli_list.part.0
.L169:
	.align	2
.L168:
	.word	.LC10
	.word	.LC40
	.word	.LC41
	.word	.LC42
	.size	storage_cli_list, .-storage_cli_list
	.section	.rodata.storage_cli_format.str1.1,"aMS",%progbits,1
.LC43:
	.ascii	"Formatting SD card, All data will be lost! Are you "
	.ascii	"sure (y/n)?\015\000"
.LC44:
	.ascii	"Formatting, please wait...\015\000"
.LC45:
	.ascii	"SD card was successfully formatted.\015\000"
.LC46:
	.ascii	"Cancelled.\015\000"
	.section	.text.storage_cli_format,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	storage_cli_format, %function
storage_cli_format:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	mov	r4, r1
	mov	r0, r4
	ldr	r1, .L176
	bl	furi_string_cmp_str
	cbnz	r0, .L171
	pop	{r4, lr}
	movs	r0, #8
	b	storage_cli_print_error
.L171:
	ldr	r1, .L176+4
	mov	r0, r4
	bl	furi_string_cmp_str
	cbnz	r0, .L172
	ldr	r0, .L176+8
	bl	puts
	bl	getchar
	and	r0, r0, #223
	cmp	r0, #89
	bne	.L173
	ldr	r0, .L176+12
	bl	furi_record_open
	mov	r4, r0
	ldr	r0, .L176+16
	bl	puts
	mov	r0, r4
	bl	storage_sd_format
	cbz	r0, .L174
	bl	storage_cli_print_error
.L175:
	pop	{r4, lr}
	ldr	r0, .L176+12
	b	furi_record_close
.L174:
	ldr	r0, .L176+20
	bl	puts
	b	.L175
.L173:
	pop	{r4, lr}
	ldr	r0, .L176+24
	b	puts
.L172:
	pop	{r4, lr}
	b	storage_cli_print_usage
.L177:
	.align	2
.L176:
	.word	.LC13
	.word	.LC12
	.word	.LC43
	.word	.LC4
	.word	.LC44
	.word	.LC45
	.word	.LC46
	.size	storage_cli_format, .-storage_cli_format
	.section	.rodata.storage_cli_factory_reset.str1.1,"aMS",%progbits,1
.LC47:
	.ascii	"All data will be lost! Are you sure (y/n)?\015\000"
.LC48:
	.ascii	"Data will be wiped after reboot.\015\000"
.LC49:
	.ascii	"power\000"
.LC50:
	.ascii	"Safe choice.\015\000"
	.section	.text.storage_cli_factory_reset,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	storage_cli_factory_reset, %function
storage_cli_factory_reset:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, lr}
	ldr	r0, .L180
	bl	puts
	bl	getchar
	and	r0, r0, #223
	cmp	r0, #89
	bne	.L179
	ldr	r0, .L180+4
	bl	puts
	bl	furi_hal_rtc_reset_registers
	movs	r0, #2
	bl	furi_hal_rtc_set_flag
	ldr	r0, .L180+8
	bl	furi_record_open
	pop	{r3, lr}
	movs	r1, #0
	b	power_reboot
.L179:
	pop	{r3, lr}
	ldr	r0, .L180+12
	b	puts
.L181:
	.align	2
.L180:
	.word	.LC47
	.word	.LC48
	.word	.LC49
	.word	.LC50
	.size	storage_cli_factory_reset, .-storage_cli_factory_reset
	.section	.text.storage_cli_two_paths,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	storage_cli_two_paths, %function
storage_cli_two_paths:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, r8, lr}
	mov	r7, r0
	ldr	r0, .L188
	mov	r8, r1
	mov	r5, r2
	bl	furi_record_open
	mov	r6, r0
	bl	furi_string_alloc
	mov	r4, r0
	mov	r1, r0
	mov	r0, r8
	bl	args_read_probably_quoted_string_and_trim
	cbnz	r0, .L183
	bl	storage_cli_print_usage
.L184:
	mov	r0, r4
	bl	furi_string_free
	pop	{r4, r5, r6, r7, r8, lr}
	ldr	r0, .L188
	b	furi_record_close
.L183:
	mov	r0, r7
	bl	furi_string_get_cstr
	mov	r7, r0
	mov	r0, r4
	bl	furi_string_get_cstr
	mov	r1, r7
	mov	r2, r0
	mov	r0, r6
	blx	r5
	cmp	r0, #0
	beq	.L184
	bl	storage_cli_print_error
	b	.L184
.L189:
	.align	2
.L188:
	.word	.LC4
	.size	storage_cli_two_paths, .-storage_cli_two_paths
	.section	.text.storage_cli_migrate,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	storage_cli_migrate, %function
storage_cli_migrate:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	mov	r0, r1
	mov	r1, r2
	ldr	r2, .L191
	b	storage_cli_two_paths
.L192:
	.align	2
.L191:
	.word	storage_common_migrate
	.size	storage_cli_migrate, .-storage_cli_migrate
	.section	.text.storage_cli_rename,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	storage_cli_rename, %function
storage_cli_rename:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	mov	r0, r1
	mov	r1, r2
	ldr	r2, .L194
	b	storage_cli_two_paths
.L195:
	.align	2
.L194:
	.word	storage_common_rename_safe
	.size	storage_cli_rename, .-storage_cli_rename
	.section	.text.storage_cli_copy,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	storage_cli_copy, %function
storage_cli_copy:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	mov	r0, r1
	mov	r1, r2
	ldr	r2, .L197
	b	storage_cli_two_paths
.L198:
	.align	2
.L197:
	.word	storage_common_copy
	.size	storage_cli_copy, .-storage_cli_copy
	.section	.text.storage_cli_remove,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	storage_cli_remove, %function
storage_cli_remove:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, lr}
	ldr	r0, .L204
	mov	r5, r1
	bl	furi_record_open
	mov	r4, r0
	mov	r0, r5
	bl	furi_string_get_cstr
	mov	r1, r0
	mov	r0, r4
	bl	storage_common_remove
	cbz	r0, .L200
	bl	storage_cli_print_error
.L200:
	pop	{r3, r4, r5, lr}
	ldr	r0, .L204
	b	furi_record_close
.L205:
	.align	2
.L204:
	.word	.LC4
	.size	storage_cli_remove, .-storage_cli_remove
	.section	.rodata.storage_on_system_start.str1.1,"aMS",%progbits,1
.LC51:
	.ascii	"cli\000"
.LC52:
	.ascii	"factory_reset\000"
	.section	.text.storage_on_system_start,"ax",%progbits
	.align	1
	.global	storage_on_system_start
	.syntax unified
	.thumb
	.thumb_func
	.type	storage_on_system_start, %function
storage_on_system_start:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r4, r5, r6, lr}
	ldr	r5, .L207
	mov	r0, r5
	bl	furi_record_open
	movs	r6, #0
	mov	r4, r0
	ldr	r3, .L207+4
	ldr	r1, .L207+8
	str	r6, [sp]
	movs	r2, #9
	bl	cli_registry_add_command
	mov	r0, r4
	ldr	r3, .L207+12
	ldr	r1, .L207+16
	str	r6, [sp]
	movs	r2, #1
	bl	cli_registry_add_command
	mov	r0, r5
	add	sp, sp, #8
	@ sp needed
	pop	{r4, r5, r6, lr}
	b	furi_record_close
.L208:
	.align	2
.L207:
	.word	.LC51
	.word	storage_cli
	.word	.LC4
	.word	storage_cli_factory_reset
	.word	.LC52
	.size	storage_on_system_start, .-storage_on_system_start
	.section	.rodata.str1.1,"aMS",%progbits,1
.LC53:
	.ascii	"write_chunk\000"
.LC54:
	.ascii	"read data from cli and append it to file, <args> sh"
	.ascii	"ould contain how many bytes you want to write\000"
.LC55:
	.ascii	"read_chunks\000"
.LC56:
	.ascii	"read data from file and print file size and content"
	.ascii	" to cli, <args> should contain how many bytes you w"
	.ascii	"ant to read in block\000"
.LC57:
	.ascii	"list\000"
.LC58:
	.ascii	"list files and dirs\000"
.LC59:
	.ascii	"md5\000"
.LC60:
	.ascii	"md5 hash of the file\000"
.LC61:
	.ascii	"stat\000"
.LC62:
	.ascii	"info about file or dir\000"
.LC63:
	.ascii	"info\000"
.LC64:
	.ascii	"get FS info\000"
.LC65:
	.ascii	"tree\000"
.LC66:
	.ascii	"list files and dirs, recursive\000"
.LC67:
	.ascii	"read\000"
.LC68:
	.ascii	"read text from file and print file size and content"
	.ascii	" to cli\000"
.LC69:
	.ascii	"write\000"
.LC70:
	.ascii	"read text from cli and append it to file, stops by "
	.ascii	"ctrl+c\000"
.LC71:
	.ascii	"copy\000"
.LC72:
	.ascii	"copy file to new file, <args> must contain new path"
	.ascii	"\000"
.LC73:
	.ascii	"remove\000"
.LC74:
	.ascii	"delete the file or directory\000"
.LC75:
	.ascii	"rename\000"
.LC76:
	.ascii	"move file to new file, <args> must contain new path"
	.ascii	"\000"
.LC77:
	.ascii	"migrate\000"
.LC78:
	.ascii	"move folder to new path, renaming duplicates by add"
	.ascii	"ing numbers to the end\000"
.LC79:
	.ascii	"mkdir\000"
.LC80:
	.ascii	"creates a new directory\000"
.LC81:
	.ascii	"timestamp\000"
.LC82:
	.ascii	"last modification timestamp\000"
.LC83:
	.ascii	"extract\000"
.LC84:
	.ascii	"extract tar archive to destination\000"
.LC85:
	.ascii	"format\000"
.LC86:
	.ascii	"format filesystem\000"
	.section	.rodata.storage_cli_commands,"a"
	.align	2
	.type	storage_cli_commands, %object
	.size	storage_cli_commands, 204
storage_cli_commands:
	.word	.LC53
	.word	.LC54
	.word	storage_cli_write_chunk
	.word	.LC55
	.word	.LC56
	.word	storage_cli_read_chunks
	.word	.LC57
	.word	.LC58
	.word	storage_cli_list
	.word	.LC59
	.word	.LC60
	.word	storage_cli_md5
	.word	.LC61
	.word	.LC62
	.word	storage_cli_stat
	.word	.LC63
	.word	.LC64
	.word	storage_cli_info
	.word	.LC65
	.word	.LC66
	.word	storage_cli_tree
	.word	.LC67
	.word	.LC68
	.word	storage_cli_read
	.word	.LC69
	.word	.LC70
	.word	storage_cli_write
	.word	.LC71
	.word	.LC72
	.word	storage_cli_copy
	.word	.LC73
	.word	.LC74
	.word	storage_cli_remove
	.word	.LC75
	.word	.LC76
	.word	storage_cli_rename
	.word	.LC77
	.word	.LC78
	.word	storage_cli_migrate
	.word	.LC79
	.word	.LC80
	.word	storage_cli_mkdir
	.word	.LC81
	.word	.LC82
	.word	storage_cli_timestamp
	.word	.LC83
	.word	.LC84
	.word	storage_cli_extract
	.word	.LC85
	.word	.LC86
	.word	storage_cli_format
