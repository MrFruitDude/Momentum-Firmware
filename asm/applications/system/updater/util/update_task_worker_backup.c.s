@ Main firmware build of applications/system/updater/util/update_task_worker_backup.c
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
	.file	"update_task_worker_backup.c"
	.text
	.section	.text.update_task_resource_unpack_cb,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	update_task_resource_unpack_cb, %function
update_task_resource_unpack_cb:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	mov	r3, r0
	mov	r0, r2
	movs	r2, #100
	muls	r3, r2, r3
	adds	r1, r1, #1
	udiv	r3, r3, r1
	movs	r1, #0
	uxtb	r2, r3
	b	update_task_set_progress
	.size	update_task_resource_unpack_cb, .-update_task_resource_unpack_cb
	.section	.rodata.update_task_worker_backup_restore.str1.1,"aMS",%progbits,1
.LC0:
	.ascii	"backup.tar\000"
@ Furi log format
.LC1:
	.ascii	"Cleaning up old manifest\000"
.LC2:
	.ascii	"UpdWorkerBackup\000"
.LC3:
	.ascii	"/ext/Manifest\000"
@ Furi log format
.LC4:
	.ascii	"No existing manifest\000"
.LC5:
	.ascii	"/ext\000"
@ Furi log format
.LC6:
	.ascii	"Removing %s\000"
@ Furi log format
.LC7:
	.ascii	"%s remove failed, cause %s\000"
@ Furi log format
.LC8:
	.ascii	"Removing folder %s\000"
.LC9:
	.ascii	"/int/.momentum_firstboot.flag\000"
.LC10:
	.ascii	"/ext/.config/firstboot.flag\000"
.LC11:
	.ascii	"/ext/.config/momentum_firstboot.flag\000"
.LC12:
	.ascii	"firstboot.bin\000"
.LC13:
	.ascii	"/int/.slideshow\000"
	.section	.text.update_task_worker_backup_restore,"ax",%progbits
	.align	1
	.global	update_task_worker_backup_restore
	.syntax unified
	.thumb
	.thumb_func
	.type	update_task_worker_backup_restore, %function
update_task_worker_backup_restore:
	@ args = 0, pretend = 0, frame = 8
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, r8, r9, r10, fp, lr}
	ldrb	r6, [r0, #48]	@ zero_extendqisi2
	cmp	r6, #2
	sub	sp, sp, #20
	mov	r4, r0
	bne	.L3
	bl	update_task_parse_manifest
	cbnz	r0, .L4
.L10:
	mov	r0, r4
	movs	r2, #0
	movs	r1, #18
	bl	update_task_set_progress
	mov	r0, #-1
.L2:
	add	sp, sp, #20
	@ sp needed
	pop	{r4, r5, r6, r7, r8, r9, r10, fp, pc}
.L3:
	cmp	r6, #4
	bne	.L6
	bl	update_task_parse_manifest
	cmp	r0, #0
	beq	.L10
	bl	furi_string_alloc
	mov	r5, r0
	ldr	r0, [r4, #32]
	bl	tar_archive_alloc
	mov	r7, r0
	ldr	r0, [r4, #20]
	bl	furi_string_get_cstr
	ldr	r1, .L50
	mov	r2, r5
	bl	path_concat
	movs	r1, #12
	movs	r2, #0
	mov	r0, r4
	bl	update_task_set_progress
	mov	r0, r5
	ldr	r6, [r4, #32]
	bl	furi_string_get_cstr
	mov	r1, r0
	mov	r0, r6
	bl	int_backup_unpack
	cbnz	r0, .L11
.L13:
	mov	r0, r7
	bl	tar_archive_free
.L49:
	mov	r0, r5
	bl	furi_string_free
	b	.L10
.L4:
	bl	furi_string_alloc
	mov	r5, r0
	ldr	r0, [r4, #20]
	bl	furi_string_get_cstr
	ldr	r1, .L50
	mov	r2, r5
	bl	path_concat
	mov	r1, r6
	movs	r2, #0
	mov	r0, r4
	bl	update_task_set_progress
	movs	r0, #0
	bl	furi_hal_rtc_set_boot_mode
	mov	r0, r5
	ldr	r6, [r4, #32]
	bl	furi_string_get_cstr
	mov	r1, r0
	mov	r0, r6
	bl	int_backup_create
	cmp	r0, #0
	beq	.L49
	movs	r0, #3
	bl	furi_hal_rtc_set_boot_mode
	mov	r0, r5
	bl	furi_string_free
.L9:
	movs	r2, #100
	movs	r1, #17
	mov	r0, r4
	bl	update_task_set_progress
.L6:
	movs	r0, #0
	b	.L2
.L11:
	ldrb	r3, [r4, #8]	@ zero_extendqisi2
	lsls	r3, r3, #25
	bpl	.L12
	ldr	r0, [r4, #20]
	bl	furi_string_get_cstr
	ldr	r3, [r4, #24]
	mov	r6, r0
	ldr	r0, [r3, #44]
	bl	furi_string_get_cstr
	mov	r2, r5
	mov	r1, r0
	mov	r0, r6
	bl	path_concat
	mov	r0, r5
	bl	furi_string_get_cstr
	mov	r6, r0
	mov	r0, r5
	bl	furi_string_get_cstr
	bl	tar_archive_get_mode_for_path
	mov	r1, r6
	mov	r2, r0
	mov	r0, r7
	bl	tar_archive_open
	cmp	r0, #0
	beq	.L13
	ldr	r0, [r4, #32]
	bl	resource_manifest_reader_alloc
	ldr	r1, .L50+4
	ldr	r2, .L50+8
	mov	r9, r0
	movs	r0, #5
	bl	furi_log_print_format
	ldr	r1, .L50+12
	mov	r0, r9
	bl	resource_manifest_reader_open
	cmp	r0, #0
	bne	.L31
	ldr	r2, .L50+16
	ldr	r1, .L50+4
	movs	r0, #3
	bl	furi_log_print_format
.L15:
	mov	r0, r9
	bl	resource_manifest_reader_free
	movs	r2, #0
	movs	r1, #15
	mov	r0, r4
	bl	update_task_set_progress
	ldr	r1, .L50+20
	mov	r2, r4
	mov	r0, r7
	bl	tar_archive_set_read_callback
	ldr	r1, .L50+24
	movs	r2, #0
	mov	r0, r7
	bl	tar_archive_unpack_to
	cmp	r0, #0
	beq	.L13
.L12:
	ldrsb	r3, [r4, #8]
	cmp	r3, #0
	blt	.L25
.L47:
	mov	r0, r7
	bl	tar_archive_free
	mov	r0, r5
	bl	furi_string_free
	bl	update_operation_disarm
	b	.L9
.L16:
	add	fp, fp, #1
.L14:
	mov	r0, r9
	bl	resource_manifest_reader_next
	mov	r8, r0
	cmp	r0, #0
	bne	.L16
	mov	r0, r9
	bl	resource_manifest_rewind
	mov	r2, r8
	movs	r1, #13
	mov	r0, r4
	bl	update_task_set_progress
.L17:
	mov	r0, r9
	bl	resource_manifest_reader_next
	mov	r6, r0
	cmp	r0, #0
	bne	.L20
	mov	r2, r0
	movs	r1, #14
	mov	r0, r4
	bl	update_task_set_progress
.L21:
	mov	r0, r9
	bl	resource_manifest_reader_previous
	mov	r10, r0
	cmp	r0, #0
	beq	.L15
	udiv	r2, r6, fp
	movs	r1, #0
	uxtb	r2, r2
	mov	r0, r4
	bl	update_task_set_progress
	ldrb	r3, [r10]	@ zero_extendqisi2
	cmp	r3, #3
	bne	.L22
	bl	furi_string_alloc
	mov	r8, r0
	ldr	r0, [r10, #4]
	bl	furi_string_get_cstr
	mov	r2, r8
	mov	r1, r0
	ldr	r0, .L50+24
	bl	path_concat
	mov	r0, r8
	bl	furi_string_get_cstr
	ldr	r2, .L50+28
	ldr	r1, .L50+4
	mov	r3, r0
	movs	r0, #5
	bl	furi_log_print_format
	mov	r0, r8
	ldr	r10, [r4, #32]
	bl	furi_string_get_cstr
	mov	r1, r0
	mov	r0, r10
	bl	storage_common_remove
	tst	r0, #253
	mov	r10, r0
	beq	.L23
	mov	r0, r8
	bl	furi_string_get_cstr
	str	r0, [sp, #12]
	mov	r0, r10
	bl	storage_error_get_desc
	ldr	r3, [sp, #12]
	str	r0, [sp]
	ldr	r2, .L50+32
	ldr	r1, .L50+4
	movs	r0, #2
	bl	furi_log_print_format
.L23:
	mov	r0, r8
	bl	furi_string_free
.L22:
	adds	r6, r6, #100
	b	.L21
.L31:
	mov	fp, #1
	b	.L14
.L20:
	movs	r1, #0
	mov	r0, r4
	udiv	r2, r8, fp
	uxtb	r2, r2
	bl	update_task_set_progress
	ldrb	r3, [r6]	@ zero_extendqisi2
	cmp	r3, #4
	bne	.L18
	bl	furi_string_alloc
	mov	r10, r0
	ldr	r0, [r6, #4]
	bl	furi_string_get_cstr
	mov	r2, r10
	mov	r1, r0
	ldr	r0, .L50+24
	bl	path_concat
	mov	r0, r10
	bl	furi_string_get_cstr
	ldr	r2, .L50+36
	ldr	r1, .L50+4
	mov	r3, r0
	movs	r0, #5
	bl	furi_log_print_format
	mov	r0, r10
	ldr	r6, [r4, #32]
	bl	furi_string_get_cstr
	mov	r1, r0
	mov	r0, r6
	bl	storage_common_remove
	tst	r0, #253
	mov	r6, r0
	beq	.L19
	mov	r0, r10
	bl	furi_string_get_cstr
	str	r0, [sp, #12]
	mov	r0, r6
	bl	storage_error_get_desc
	ldr	r3, [sp, #12]
	str	r0, [sp]
	ldr	r2, .L50+32
	ldr	r1, .L50+4
	movs	r0, #2
	bl	furi_log_print_format
.L19:
	mov	r0, r10
	bl	furi_string_free
.L18:
	add	r8, r8, #100
	b	.L17
.L25:
	movs	r2, #0
	movs	r1, #16
	mov	r0, r4
	bl	update_task_set_progress
	ldr	r0, [r4, #20]
	bl	furi_string_alloc_set
	ldr	r2, .L50+40
	ldr	r1, .L50+44
	mov	r6, r0
	ldr	r0, [r4, #32]
	bl	storage_common_rename
	ldr	r2, .L50+40
	ldr	r1, .L50+48
	ldr	r0, [r4, #32]
	bl	storage_common_rename
	ldr	r1, .L50+40
	ldr	r0, [r4, #32]
	movs	r2, #0
	bl	storage_common_stat
	cmp	r0, #3
	bne	.L27
	ldr	r0, [r4, #32]
	bl	storage_file_alloc
	ldr	r1, .L50+40
	movs	r3, #16
	movs	r2, #2
	mov	r8, r0
	bl	storage_file_open
	cbz	r0, .L28
	mov	r0, r8
	bl	storage_file_close
.L28:
	mov	r0, r8
	bl	storage_file_free
	ldr	r1, .L50+52
	mov	r0, r6
	bl	path_append
	mov	r0, r6
	ldr	r8, [r4, #32]
	bl	furi_string_get_cstr
	movs	r2, #0
	mov	r1, r0
	mov	r0, r8
	bl	storage_common_stat
	cbz	r0, .L29
	ldr	r1, [r4, #20]
	mov	r0, r6
	bl	furi_string_set
.L27:
	ldr	r3, [r4, #24]
	ldr	r0, [r3, #432]
	bl	furi_string_get_cstr
	mov	r1, r0
	mov	r0, r6
	bl	path_append
.L29:
	ldr	r1, .L50+56
	ldr	r0, [r4, #32]
	bl	storage_common_remove
	mov	r0, r6
	ldr	r8, [r4, #32]
	bl	furi_string_get_cstr
	ldr	r2, .L50+56
	mov	r1, r0
	mov	r0, r8
	bl	storage_common_copy
	mov	r0, r6
	bl	furi_string_free
	movs	r2, #100
	movs	r1, #16
	mov	r0, r4
	bl	update_task_set_progress
	b	.L47
.L51:
	.align	2
.L50:
	.word	.LC0
	.word	.LC2
	.word	.LC1
	.word	.LC3
	.word	.LC4
	.word	update_task_resource_unpack_cb
	.word	.LC5
	.word	.LC8
	.word	.LC7
	.word	.LC6
	.word	.LC9
	.word	.LC10
	.word	.LC11
	.word	.LC12
	.word	.LC13
	.size	update_task_worker_backup_restore, .-update_task_worker_backup_restore
