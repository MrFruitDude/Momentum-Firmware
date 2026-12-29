@ Main firmware build of lib/update_util/update_operation.c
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
	.file	"update_operation.c"
	.text
	.section	.rodata.update_operation_describe_preparation_result.str1.1,"aMS",%progbits,1
.LC0:
	.ascii	"...\000"
	.section	.text.update_operation_describe_preparation_result,"ax",%progbits
	.align	1
	.global	update_operation_describe_preparation_result
	.syntax unified
	.thumb
	.thumb_func
	.type	update_operation_describe_preparation_result, %function
update_operation_describe_preparation_result:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	cmp	r0, #11
	itte	ls
	ldrls	r3, .L4
	ldrls	r0, [r3, r0, lsl #2]
	ldrhi	r0, .L4+4
	bx	lr
.L5:
	.align	2
.L4:
	.word	update_prepare_result_descr
	.word	.LC0
	.size	update_operation_describe_preparation_result, .-update_operation_describe_preparation_result
	.section	.rodata.update_operation_get_current_package_manifest_path.str1.1,"aMS",%progbits,1
.LC1:
	.ascii	"/ext/.fupdate\000"
.LC2:
	.ascii	"/ext/update\000"
.LC3:
	.ascii	"update.fuf\000"
	.section	.text.update_operation_get_current_package_manifest_path,"ax",%progbits
	.align	1
	.global	update_operation_get_current_package_manifest_path
	.syntax unified
	.thumb
	.thumb_func
	.type	update_operation_get_current_package_manifest_path, %function
update_operation_get_current_package_manifest_path:
	@ args = 0, pretend = 0, frame = 16
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, r8, r9, lr}
	mov	r5, r0
	sub	sp, sp, #20
	mov	r0, r1
	mov	r7, r1
	bl	furi_string_reset
	ldr	r1, .L26
	movs	r2, #0
	mov	r0, r5
	bl	storage_common_stat
	mov	r8, r0
	cbnz	r0, .L7
	mov	r0, #256
	bl	malloc
	mov	r4, r0
	mov	r0, r5
	bl	storage_file_alloc
	movs	r3, #1
	ldr	r1, .L26
	mov	r2, r3
	mov	r6, r0
	bl	storage_file_open
	cbz	r0, .L9
	mov	r2, #256
	mov	r1, r4
	mov	r0, r6
	bl	storage_file_read
	bics	r3, r0, #256
	beq	.L9
	mov	r2, r8
	mov	r1, r4
	mov	r0, r5
	bl	storage_common_stat
	cbnz	r0, .L9
	mov	r1, r4
	mov	r0, r7
	bl	furi_string_set_str
.L9:
	mov	r0, r4
	bl	free
	mov	r0, r6
	bl	storage_file_free
.L11:
	mov	r0, r7
	bl	furi_string_empty
	eor	r0, r0, #1
	uxtb	r0, r0
	add	sp, sp, #20
	@ sp needed
	pop	{r4, r5, r6, r7, r8, r9, pc}
.L7:
	bl	furi_string_alloc
	mov	r4, r0
	movs	r0, #6
	bl	furi_hal_rtc_get_register
	ldr	r1, .L26+4
	mov	r8, r0
	mov	r0, r4
	bl	furi_string_set_str
	cmp	r8, #0
	beq	.L12
	mov	r0, r5
	bl	storage_file_alloc
	movs	r1, #0
	mov	r5, r0
	movs	r2, #16
	mov	r0, sp
	bl	memset
	movs	r0, #254
	bl	malloc
	ldr	r1, .L26+4
	mov	r6, r0
	mov	r0, r5
	bl	storage_dir_open
	cbnz	r0, .L17
.L25:
	mov	r0, r6
	bl	free
	mov	r0, r5
	bl	storage_file_free
	mov	r0, r4
	bl	furi_string_reset
.L16:
	mov	r0, r4
	bl	furi_string_free
	b	.L11
.L17:
	mov	r9, #0
.L13:
	movs	r3, #254
	mov	r2, r6
	mov	r1, sp
	mov	r0, r5
	bl	storage_dir_read
	cmp	r0, #0
	beq	.L25
	add	r9, r9, #1
	cmp	r8, r9
	bne	.L13
	mov	r1, r6
	mov	r0, r4
	bl	path_append
	mov	r0, r6
	bl	free
	mov	r0, r5
	bl	storage_file_free
.L12:
	mov	r0, r4
	bl	furi_string_get_cstr
	ldr	r1, .L26+8
	mov	r2, r7
	bl	path_concat
	b	.L16
.L27:
	.align	2
.L26:
	.word	.LC1
	.word	.LC2
	.word	.LC3
	.size	update_operation_get_current_package_manifest_path, .-update_operation_get_current_package_manifest_path
	.section	.rodata.update_operation_prepare.str1.1,"aMS",%progbits,1
.LC4:
	.ascii	"storage\000"
.LC5:
	.ascii	"/int\000"
@ Furi log format
.LC6:
	.ascii	"Manifest pointer check failed: '%s' != "
	.ascii	"'%s'\000"
.LC7:
	.ascii	"update\000"
	.section	.text.update_operation_prepare,"ax",%progbits
	.align	1
	.global	update_operation_prepare
	.syntax unified
	.thumb
	.thumb_func
	.type	update_operation_prepare, %function
update_operation_prepare:
	@ args = 0, pretend = 0, frame = 16
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, r8, r9, r10, fp, lr}
	mov	r5, r0
	sub	sp, sp, #28
	ldr	r0, .L48
	bl	furi_record_open
	mov	r7, r0
	bl	update_manifest_alloc
	mov	r6, r0
	mov	r0, r7
	bl	storage_file_alloc
	str	r0, [sp, #12]
	bl	furi_string_alloc
	mov	r9, r0
	bl	furi_string_alloc
	movs	r2, #0
	ldr	r1, .L48+4
	mov	r8, r0
	add	r3, sp, #16
	mov	r0, r7
	bl	storage_common_fs_info
	mov	r2, r0
	cmp	r0, #0
	bne	.L41
	ldr	r3, [sp, #16]
	cmp	r3, #8192
	ldr	r3, [sp, #20]
	sbcs	r3, r3, #0
	bcc	.L41
	mov	r1, r5
	mov	r0, r7
	bl	storage_common_stat
	mov	r4, r0
	cmp	r0, #0
	bne	.L42
	mov	r1, r5
	mov	r0, r6
	bl	update_manifest_init
	cmp	r0, #0
	beq	.L43
	ldr	r3, [r6]
	cmp	r3, #1
	bls	.L44
	bl	furi_hal_version_get_hw_target
	cbnz	r0, .L30
.L32:
	mov	r1, r9
	mov	r0, r5
	bl	path_extract_dirname
	ldr	r0, [r6, #12]
	bl	furi_string_get_cstr
	mov	r1, r0
	mov	r0, r9
	bl	path_append
	mov	r0, r9
	bl	furi_string_get_cstr
	movs	r3, #1
	mov	r1, r0
	mov	r2, r3
	ldr	r0, [sp, #12]
	bl	storage_file_open
	cbnz	r0, .L31
	movs	r4, #4
.L29:
	mov	r0, r9
	bl	furi_string_free
	mov	r0, r8
	bl	furi_string_free
	ldr	r0, [sp, #12]
	bl	storage_file_free
	mov	r0, r6
	bl	update_manifest_free
	ldr	r0, .L48
	bl	furi_record_close
	mov	r0, r4
	add	sp, sp, #28
	@ sp needed
	pop	{r4, r5, r6, r7, r8, r9, r10, fp, pc}
.L30:
	bl	furi_hal_version_get_hw_target
	ldr	r3, [r6, #8]
	cmp	r0, r3
	beq	.L32
	movs	r4, #8
	b	.L29
.L31:
	movs	r2, #0
	ldr	r0, [sp, #12]
	mov	r1, r2
	bl	crc32_calc_file
	ldr	r3, [r6, #16]
	cmp	r3, r0
	bne	.L46
	mov	r0, r5
	bl	strlen
	mov	fp, r0
	cbnz	r0, .L33
	mov	ip, #2
	.syntax unified
	sukima312:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L33:
	mov	r0, r7
	bl	storage_file_alloc
	cmp	fp, #253
	mov	r10, r0
	bls	.L34
.L47:
	bl	storage_file_free
	movs	r4, #6
	b	.L29
.L34:
	ldr	r1, .L48+8
	movs	r3, #16
	movs	r2, #2
	bl	storage_file_open
	cbnz	r0, .L36
.L37:
	mov	r0, r10
	b	.L47
.L36:
	mov	r2, fp
	mov	r1, r5
	mov	r0, r10
	bl	storage_file_write
	cmp	fp, r0
	bne	.L37
	mov	r0, r10
	bl	storage_file_free
	mov	r1, r8
	mov	r0, r7
	bl	update_operation_get_current_package_manifest_path
	cbnz	r0, .L38
.L39:
	mov	r0, r8
	bl	furi_string_get_cstr
	ldr	r2, .L48+12
	ldr	r1, .L48+16
	str	r5, [sp]
	mov	r3, r0
	movs	r0, #2
	bl	furi_log_print_format
	movs	r4, #7
	b	.L29
.L38:
	mov	r1, r5
	mov	r0, r8
	bl	furi_string_cmpi_str
	cmp	r0, #0
	bne	.L39
	movs	r0, #2
	bl	furi_hal_rtc_set_boot_mode
	b	.L29
.L41:
	movs	r4, #10
	b	.L29
.L42:
	movs	r4, #2
	b	.L29
.L43:
	movs	r4, #3
	b	.L29
.L44:
	movs	r4, #9
	b	.L29
.L46:
	movs	r4, #5
	b	.L29
.L49:
	.align	2
.L48:
	.word	.LC4
	.word	.LC5
	.word	.LC1
	.word	.LC6
	.word	.LC7
	.size	update_operation_prepare, .-update_operation_prepare
	.section	.text.update_operation_is_armed,"ax",%progbits
	.align	1
	.global	update_operation_is_armed
	.syntax unified
	.thumb
	.thumb_func
	.type	update_operation_is_armed, %function
update_operation_is_armed:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, lr}
	bl	furi_hal_rtc_get_boot_mode
	mov	r5, r0
	movs	r0, #6
	bl	furi_hal_rtc_get_register
	mov	r6, r0
	ldr	r0, .L54
	bl	furi_record_open
	ldr	r1, .L54+4
	movs	r2, #0
	bl	storage_common_stat
	subs	r5, r5, #2
	mov	r4, r0
	uxtb	r5, r5
	ldr	r0, .L54
	bl	furi_record_close
	cmp	r5, #2
	bhi	.L52
	mvn	r3, #-2147483648
	cmp	r6, r3
	bne	.L53
	clz	r0, r4
	lsrs	r0, r0, #5
.L51:
	pop	{r4, r5, r6, pc}
.L52:
	movs	r0, #0
	b	.L51
.L53:
	movs	r0, #1
	b	.L51
.L55:
	.align	2
.L54:
	.word	.LC4
	.word	.LC1
	.size	update_operation_is_armed, .-update_operation_is_armed
	.section	.text.update_operation_disarm,"ax",%progbits
	.align	1
	.global	update_operation_disarm
	.syntax unified
	.thumb
	.thumb_func
	.type	update_operation_disarm, %function
update_operation_disarm:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	movs	r0, #0
	ldr	r4, .L57
	bl	furi_hal_rtc_set_boot_mode
	mvn	r1, #-2147483648
	movs	r0, #6
	bl	furi_hal_rtc_set_register
	mov	r0, r4
	bl	furi_record_open
	ldr	r1, .L57+4
	bl	storage_simply_remove
	mov	r0, r4
	pop	{r4, lr}
	b	furi_record_close
.L58:
	.align	2
.L57:
	.word	.LC4
	.word	.LC1
	.size	update_operation_disarm, .-update_operation_disarm
	.section	.rodata.str1.1,"aMS",%progbits,1
.LC8:
	.ascii	"OK\000"
.LC9:
	.ascii	"Invalid manifest name or location\000"
.LC10:
	.ascii	"Update folder not found\000"
.LC11:
	.ascii	"Invalid manifest data\000"
.LC12:
	.ascii	"Missing Stage2 loader\000"
.LC13:
	.ascii	"Corrupted Stage2 loader\000"
.LC14:
	.ascii	"Failed to create update pointer file\000"
.LC15:
	.ascii	"Update pointer file error (corrupted FS?)\000"
.LC16:
	.ascii	"Hardware target mismatch\000"
.LC17:
	.ascii	"Update package is too old\000"
.LC18:
	.ascii	"Need more free space in internal storage\000"
.LC19:
	.ascii	"Unknown error\000"
	.section	.rodata.update_prepare_result_descr,"a"
	.align	2
	.type	update_prepare_result_descr, %object
	.size	update_prepare_result_descr, 48
update_prepare_result_descr:
	.word	.LC8
	.word	.LC9
	.word	.LC10
	.word	.LC11
	.word	.LC12
	.word	.LC13
	.word	.LC14
	.word	.LC15
	.word	.LC16
	.word	.LC17
	.word	.LC18
	.word	.LC19
