@ Main firmware build of applications/main/archive/helpers/archive_files.c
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
	.file	"archive_files.c"
	.text
	.section	.rodata.archive_set_file_type.str1.1,"aMS",%progbits,1
.LC0:
	.ascii	".txt\000"
	.section	.text.archive_set_file_type,"ax",%progbits
	.align	1
	.global	archive_set_file_type
	.syntax unified
	.thumb
	.thumb_func
	.type	archive_set_file_type, %function
archive_set_file_type:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, r8, r9, r10, lr}
	mov	r6, r0
	mov	r0, r1
	strb	r3, [r6, #17]
	cbz	r3, .L2
	bl	archive_get_app_type
	ldr	r3, .L21
	ldrb	r3, [r3, r0]	@ zero_extendqisi2
.L3:
	strb	r3, [r6, #4]
	pop	{r4, r5, r6, r7, r8, r9, r10, pc}
.L2:
	cbnz	r2, .L10
	ldr	r8, .L21+8
	ldr	r10, .L21+12
	mvn	r4, #4
.L9:
	ldr	r7, [r8], #4
	ldrb	r3, [r7]	@ zero_extendqisi2
	cmp	r3, #63
	beq	.L4
	cmp	r3, #42
	beq	.L4
	ldr	r0, [r6]
	mov	r1, r7
	bl	furi_string_end_withi_str
	cbz	r0, .L4
	mov	r1, r10
	mov	r0, r7
	adds	r5, r4, #5
	bl	strcmp
	cbnz	r0, .L5
	cmp	r4, #3
	bhi	.L4
	ldr	r3, .L21+4
	ldr	r9, [r3, r4, lsl #2]
	mov	r0, r9
	bl	strlen
	mov	r7, r0
	ldr	r0, [r6]
	bl	furi_string_size
	cmp	r0, r7
	bcc	.L7
	ldr	r0, [r6]
	bl	furi_string_get_cstr
	subs	r2, r7, #4
	add	r1, r9, #4
	adds	r0, r0, #4
	bl	memcmp
	cbnz	r0, .L7
.L5:
	uxtb	r3, r5
	b	.L3
.L7:
	adds	r4, r4, #1
	b	.L9
.L4:
	adds	r4, r4, #1
	cmp	r4, #19
	bne	.L9
	movs	r3, #22
	b	.L3
.L10:
	movs	r3, #19
	b	.L3
.L22:
	.align	2
.L21:
	.word	app_file_types
	.word	CSWTCH.6
	.word	known_ext
	.word	.LC0
	.size	archive_set_file_type, .-archive_set_file_type
	.section	.rodata.archive_get_items.str1.1,"aMS",%progbits,1
.LC1:
	.ascii	"/app:\000"
	.section	.text.archive_get_items,"ax",%progbits
	.align	1
	.global	archive_get_items
	.syntax unified
	.thumb
	.thumb_func
	.type	archive_get_items, %function
archive_get_items:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, lr}
	mov	r4, r0
	mov	r5, r1
	bl	archive_get_tab
	cbnz	r0, .L24
	mov	r0, r4
	pop	{r3, r4, r5, lr}
	b	archive_favorites_read
.L24:
	ldr	r1, .L26
	movs	r2, #5
	mov	r0, r5
	bl	strncmp
	cbnz	r0, .L25
	mov	r1, r5
	mov	r0, r4
	pop	{r3, r4, r5, lr}
	b	archive_app_read_dir
.L25:
	movs	r0, #0
	pop	{r3, r4, r5, pc}
.L27:
	.align	2
.L26:
	.word	.LC1
	.size	archive_get_items, .-archive_get_items
	.section	.rodata.archive_file_append.str1.1,"aMS",%progbits,1
.LC2:
	.ascii	"storage\000"
	.section	.text.archive_file_append,"ax",%progbits
	.align	1
	.global	archive_file_append
	.syntax unified
	.thumb
	.thumb_func
	.type	archive_file_append, %function
archive_file_append:
	@ args = 4, pretend = 12, frame = 8
	@ frame_needed = 0, uses_anonymous_args = 1
	push	{r1, r2, r3}
	push	{r0, r1, r2, r4, r5, r6, lr}
	add	r1, sp, #28
	mov	r6, r0
	ldr	r0, [r1], #4
	str	r1, [sp, #4]
	bl	furi_string_alloc_vprintf
	mov	r5, r0
	ldr	r0, .L33
	bl	furi_record_open
	bl	storage_file_alloc
	movs	r3, #4
	movs	r2, #2
	mov	r1, r6
	mov	r4, r0
	bl	storage_file_open
	cbz	r0, .L29
	mov	r0, r5
	bl	furi_string_get_cstr
	mov	r6, r0
	mov	r0, r5
	bl	furi_string_size
	mov	r1, r6
	mov	r2, r0
	mov	r0, r4
	bl	storage_file_write
.L29:
	mov	r0, r5
	bl	furi_string_free
	mov	r0, r4
	bl	storage_file_close
	mov	r0, r4
	bl	storage_file_free
	ldr	r0, .L33
	bl	furi_record_close
	add	sp, sp, #12
	@ sp needed
	pop	{r4, r5, r6, lr}
	add	sp, sp, #12
	bx	lr
.L34:
	.align	2
.L33:
	.word	.LC2
	.size	archive_file_append, .-archive_file_append
	.section	.rodata.archive_delete_file.str1.1,"aMS",%progbits,1
.LC3:
	.ascii	"%s\000"
	.section	.text.archive_delete_file,"ax",%progbits
	.align	1
	.global	archive_delete_file
	.syntax unified
	.thumb
	.thumb_func
	.type	archive_delete_file, %function
archive_delete_file:
	@ args = 4, pretend = 12, frame = 24
	@ frame_needed = 0, uses_anonymous_args = 1
	push	{r1, r2, r3}
	push	{r4, r5, r6, lr}
	sub	sp, sp, #28
	add	r1, sp, #44
	mov	r6, r0
	ldr	r0, [r1], #4
	str	r1, [sp, #4]
	bl	furi_string_alloc_vprintf
	mov	r4, r0
	ldr	r0, .L46
	bl	furi_record_open
	mov	r5, r0
	mov	r0, r4
	bl	furi_string_get_cstr
	add	r2, sp, #8
	mov	r1, r0
	mov	r0, r5
	bl	storage_common_stat
	add	r0, sp, #8
	bl	file_info_is_dir
	cbz	r0, .L36
	mov	r0, r4
	bl	furi_string_get_cstr
	mov	r1, r0
	mov	r0, r5
	bl	storage_simply_remove_recursive
	mov	r5, r0
.L37:
	ldr	r0, .L46
	bl	furi_record_close
	mov	r0, r4
	bl	furi_string_get_cstr
	mov	r1, r0
	ldr	r0, .L46+4
	bl	archive_is_favorite
	cbz	r0, .L38
	mov	r0, r4
	bl	furi_string_get_cstr
	mov	r1, r0
	ldr	r0, .L46+4
	bl	archive_favorites_delete
.L38:
	cbz	r5, .L39
	mov	r0, r6
	bl	archive_file_array_rm_selected
.L39:
	mov	r0, r4
	bl	furi_string_free
	add	sp, sp, #28
	@ sp needed
	pop	{r4, r5, r6, lr}
	add	sp, sp, #12
	bx	lr
.L36:
	mov	r0, r4
	bl	furi_string_get_cstr
	mov	r1, r0
	mov	r0, r5
	bl	storage_common_remove
	clz	r5, r0
	lsrs	r5, r5, #5
	b	.L37
.L47:
	.align	2
.L46:
	.word	.LC2
	.word	.LC3
	.size	archive_delete_file, .-archive_delete_file
	.section	.rodata.archive_copy_rename_file_or_dir.str1.1,"aMS",%progbits,1
.LC4:
	.ascii	"Copy\000"
.LC5:
	.ascii	"Move\000"
@ Furi log format
.LC6:
	.ascii	"%s from %s to %s\000"
.LC7:
	.ascii	"Archive\000"
.LC8:
	.ascii	"/%s%s\000"
@ Furi log format
.LC9:
	.ascii	"%s from %s to %s is DONE\000"
@ Furi log format
.LC10:
	.ascii	"%s from %s to %s failed: %s, Code: %d\000"
	.section	.text.archive_copy_rename_file_or_dir,"ax",%progbits
	.align	1
	.global	archive_copy_rename_file_or_dir
	.syntax unified
	.thumb
	.thumb_func
	.type	archive_copy_rename_file_or_dir, %function
archive_copy_rename_file_or_dir:
	@ args = 4, pretend = 0, frame = 24
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, r8, r9, r10, fp, lr}
	subs	r8, r3, #0
	sub	sp, sp, #44
	ldr	r3, .L71
	ldrb	r6, [sp, #80]	@ zero_extendqisi2
	mov	r4, r2
	ldr	r2, .L71+4
	mov	r0, r4
	ite	ne
	movne	r10, r2
	moveq	r10, r3
	mov	r5, r1
	bl	furi_string_get_cstr
	mov	r3, r10
	ldr	r2, .L71+8
	ldr	r1, .L71+12
	strd	r5, r0, [sp]
	movs	r0, #4
	bl	furi_log_print_format
	ldr	r0, .L71+16
	bl	furi_record_open
	add	r2, sp, #24
	mov	r1, r5
	mov	r7, r0
	bl	storage_common_stat
	mov	r0, r4
	bl	furi_string_get_cstr
	bl	path_contains_only_ascii
	cbnz	r0, .L50
	ldr	r0, .L71+16
	bl	furi_record_close
	cmp	r8, #0
	bne	.L52
	ldr	r0, .L71+20
	mov	r1, r5
	bl	archive_is_favorite
	cbz	r0, .L52
	mov	r0, r4
	bl	furi_string_get_cstr
	mov	r1, r0
	mov	r0, r5
	bl	archive_favorites_rename
.L52:
	movs	r6, #6
	b	.L60
.L50:
	cmp	r8, #0
	beq	.L53
	cmp	r6, #0
	bne	.L54
.L63:
	mov	r0, r4
	bl	furi_string_get_cstr
	mov	r1, r5
	mov	r2, r0
	mov	r0, r7
	bl	storage_common_copy
	mov	r6, r0
	ldr	r0, .L71+16
	bl	furi_record_close
.L55:
	cbnz	r6, .L60
	mov	r0, r4
	bl	furi_string_get_cstr
	ldr	r2, .L71+24
	ldr	r1, .L71+12
	strd	r5, r0, [sp]
	mov	r3, r10
	movs	r0, #4
	bl	furi_log_print_format
.L66:
	mov	r0, r6
	add	sp, sp, #44
	@ sp needed
	pop	{r4, r5, r6, r7, r8, r9, r10, fp, pc}
.L53:
	mov	r0, r4
	bl	furi_string_get_cstr
	mov	r1, r0
	mov	r0, r5
	bl	strcmp
	cbnz	r0, .L58
	ldr	r0, .L71+16
	bl	furi_record_close
	ldr	r0, .L71+20
	mov	r1, r5
	bl	archive_is_favorite
	cbnz	r0, .L59
.L61:
	movs	r6, #2
.L60:
	mov	r0, r4
	bl	furi_string_get_cstr
	mov	r4, r0
	mov	r0, r6
	bl	filesystem_api_error_get_desc
	strd	r5, r4, [sp]
	strd	r0, r6, [sp, #8]
	ldr	r2, .L71+28
	ldr	r1, .L71+12
	mov	r3, r10
	movs	r0, #2
	bl	furi_log_print_format
	b	.L66
.L59:
	mov	r0, r4
	bl	furi_string_get_cstr
	mov	r1, r0
	mov	r0, r5
	bl	archive_favorites_rename
	b	.L61
.L58:
	cmp	r6, #0
	beq	.L62
.L54:
	mov	r0, r4
	bl	furi_string_get_cstr
	mov	r1, r0
	mov	r0, r7
	bl	storage_common_exists
	cmp	r0, #0
	beq	.L57
	bl	furi_string_alloc
	mov	r6, r0
	bl	furi_string_alloc
	mov	fp, r0
	bl	furi_string_alloc
	mov	r9, r0
	mov	r0, r4
	bl	furi_string_get_cstr
	mov	r1, r6
	bl	path_extract_dirname
	movs	r2, #1
	mov	r1, fp
	mov	r0, r4
	bl	path_extract_filename
	mov	r1, r9
	mov	r0, r4
	bl	path_extract_ext_str
	mov	r0, r6
	bl	furi_string_get_cstr
	str	r0, [sp, #20]
	mov	r0, fp
	bl	furi_string_get_cstr
	str	r0, [sp, #16]
	mov	r0, r9
	bl	furi_string_get_cstr
	mov	r3, r0
	movs	r0, #255
	ldrd	r2, r1, [sp, #16]
	strd	r4, r0, [sp]
	mov	r0, r7
	bl	storage_get_next_filename
	mov	r0, r4
	bl	furi_string_get_cstr
	str	r0, [sp, #16]
	mov	r0, r9
	bl	furi_string_get_cstr
	ldr	r2, [sp, #16]
	ldr	r1, .L71+32
	mov	r3, r0
	mov	r0, r6
	bl	furi_string_cat_printf
	mov	r1, r6
	mov	r0, r4
	bl	furi_string_set
	mov	r0, r6
	bl	furi_string_free
	mov	r0, fp
	bl	furi_string_free
	mov	r0, r9
	bl	furi_string_free
.L57:
	cmp	r8, #0
	bne	.L63
.L62:
	mov	r0, r4
	bl	furi_string_get_cstr
	mov	r1, r5
	mov	r2, r0
	mov	r0, r7
	bl	storage_common_rename_safe
	mov	r6, r0
	ldr	r0, .L71+16
	bl	furi_record_close
	ldr	r0, .L71+20
	mov	r1, r5
	bl	archive_is_favorite
	cmp	r0, #0
	beq	.L55
	mov	r0, r4
	bl	furi_string_get_cstr
	mov	r1, r0
	mov	r0, r5
	bl	archive_favorites_rename
	b	.L55
.L72:
	.align	2
.L71:
	.word	.LC5
	.word	.LC4
	.word	.LC6
	.word	.LC7
	.word	.LC2
	.word	.LC3
	.word	.LC9
	.word	.LC10
	.word	.LC8
	.size	archive_copy_rename_file_or_dir, .-archive_copy_rename_file_or_dir
	.section	.rodata.str1.1,"aMS",%progbits,1
.LC11:
	.ascii	"/ext/subghz/playlist\000"
.LC12:
	.ascii	"/ext/subghz/remote\000"
.LC13:
	.ascii	"/ext/infrared/remote\000"
.LC14:
	.ascii	"/ext/badusb\000"
	.section	.rodata.CSWTCH.6,"a"
	.align	2
	.type	CSWTCH.6, %object
	.size	CSWTCH.6, 16
CSWTCH.6:
	.word	.LC11
	.word	.LC12
	.word	.LC13
	.word	.LC14
	.section	.rodata.str1.1
.LC15:
	.ascii	".ibtn\000"
.LC16:
	.ascii	".nfc\000"
.LC17:
	.ascii	".sub\000"
.LC18:
	.ascii	".rfid\000"
.LC19:
	.ascii	".ir\000"
.LC20:
	.ascii	".wav\000"
.LC21:
	.ascii	".mag\000"
.LC22:
	.ascii	".xr\000"
.LC23:
	.ascii	".picopass\000"
.LC24:
	.ascii	"?\000"
.LC25:
	.ascii	".fuf\000"
.LC26:
	.ascii	".fap\000"
.LC27:
	.ascii	".js\000"
.LC28:
	.ascii	"*\000"
.LC29:
	.ascii	".img\000"
.LC30:
	.ascii	".psf\000"
.LC31:
	.ascii	".fap|.js\000"
	.section	.rodata.known_ext,"a"
	.align	2
	.type	known_ext, %object
	.size	known_ext, 96
known_ext:
	.word	.LC15
	.word	.LC16
	.word	.LC17
	.word	.LC18
	.word	.LC19
	.word	.LC0
	.word	.LC0
	.word	.LC0
	.word	.LC0
	.word	.LC20
	.word	.LC21
	.word	.LC22
	.word	.LC23
	.word	.LC24
	.word	.LC25
	.word	.LC26
	.word	.LC27
	.word	.LC28
	.word	.LC29
	.word	.LC24
	.word	.LC24
	.word	.LC30
	.word	.LC28
	.word	.LC31
	.section	.rodata.app_file_types,"a"
	.type	app_file_types, %object
	.size	app_file_types, 4
app_file_types:
	.byte	13
	.byte	20
	.byte	17
	.byte	22
