@ Main firmware build of applications/services/rpc/rpc_storage.c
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
	.file	"rpc_storage.c"
	.text
	.section	.text.rpc_system_storage_md5_should_stop,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	rpc_system_storage_md5_should_stop, %function
rpc_system_storage_md5_should_stop:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	b	rpc_session_is_closed
	.size	rpc_system_storage_md5_should_stop, .-rpc_system_storage_md5_should_stop
	.section	.text.rpc_system_storage_reset_state,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	rpc_system_storage_reset_state, %function
rpc_system_storage_reset_state:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	mov	r4, r0
	mov	r0, r1
	ldrb	r3, [r4, #12]	@ zero_extendqisi2
	cbz	r3, .L2
	cbz	r2, .L4
	ldr	r1, [r4, #16]
	movs	r2, #14
	bl	rpc_send_and_release_empty
.L4:
	ldrb	r3, [r4, #12]	@ zero_extendqisi2
	cmp	r3, #1
	bne	.L5
	ldr	r0, [r4, #8]
	bl	storage_file_close
	ldr	r0, [r4, #8]
	bl	storage_file_free
.L5:
	movs	r3, #0
	strb	r3, [r4, #12]
.L2:
	pop	{r4, pc}
	.size	rpc_system_storage_reset_state, .-rpc_system_storage_reset_state
	.section	.rodata.rpc_system_storage_tar_extract_process.str1.1,"aMS",%progbits,1
.LC4:
	.ascii	"TarExtract\000"
.LC5:
	.ascii	"RpcStorage\000"
	.section	.text.rpc_system_storage_tar_extract_process,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	rpc_system_storage_tar_extract_process, %function
rpc_system_storage_tar_extract_process:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, r8, lr}
	mov	r5, r1
	ldr	r2, .L17
	ldr	r1, .L17+4
	mov	r4, r0
	movs	r0, #5
	bl	furi_log_print_format
	ldr	r7, [r5]
	mov	r0, r5
	movs	r2, #1
	mov	r1, r7
	bl	rpc_system_storage_reset_state
	ldr	r0, [r5, #4]
	bl	tar_archive_alloc
	ldrd	r8, r6, [r4, #24]
	mov	r5, r0
	mov	r0, r6
	bl	path_contains_only_ascii
	cbz	r0, .L14
	mov	r0, r8
	bl	tar_archive_get_mode_for_path
	mov	r1, r8
	mov	r2, r0
	mov	r0, r5
	bl	tar_archive_open
	cbz	r0, .L15
	mov	r1, r6
	movs	r2, #0
	mov	r0, r5
	bl	tar_archive_unpack_to
	cmp	r0, #0
	ite	ne
	movne	r6, #0
	moveq	r6, #11
.L13:
	mov	r0, r5
	bl	tar_archive_free
	ldr	r1, [r4]
	mov	r2, r6
	mov	r0, r7
	pop	{r4, r5, r6, r7, r8, lr}
	b	rpc_send_and_release_empty
.L14:
	movs	r6, #10
	b	.L13
.L15:
	movs	r6, #8
	b	.L13
.L18:
	.align	2
.L17:
	.word	.LC4
	.word	.LC5
	.size	rpc_system_storage_tar_extract_process, .-rpc_system_storage_tar_extract_process
	.section	.rodata.rpc_system_storage_backup_restore_process.str1.1,"aMS",%progbits,1
.LC6:
	.ascii	"BackupRestore\000"
	.section	.text.rpc_system_storage_backup_restore_process,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	rpc_system_storage_backup_restore_process, %function
rpc_system_storage_backup_restore_process:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, lr}
	mov	r4, r1
	mov	r5, r0
	ldr	r2, .L20
	ldr	r1, .L20+4
	movs	r0, #5
	bl	furi_log_print_format
	ldr	r6, [r4]
	movs	r2, #1
	mov	r1, r6
	mov	r0, r4
	bl	rpc_system_storage_reset_state
	ldr	r1, [r5, #24]
	ldr	r0, [r4, #4]
	bl	int_backup_unpack
	eor	r2, r0, #1
	ldr	r1, [r5]
	mov	r0, r6
	uxtb	r2, r2
	pop	{r4, r5, r6, lr}
	b	rpc_send_and_release_empty
.L21:
	.align	2
.L20:
	.word	.LC6
	.word	.LC5
	.size	rpc_system_storage_backup_restore_process, .-rpc_system_storage_backup_restore_process
	.section	.rodata.rpc_system_storage_backup_create_process.str1.1,"aMS",%progbits,1
.LC7:
	.ascii	"BackupCreate\000"
	.section	.text.rpc_system_storage_backup_create_process,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	rpc_system_storage_backup_create_process, %function
rpc_system_storage_backup_create_process:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, lr}
	mov	r4, r1
	mov	r5, r0
	ldr	r2, .L23
	ldr	r1, .L23+4
	movs	r0, #5
	bl	furi_log_print_format
	ldr	r6, [r4]
	movs	r2, #1
	mov	r1, r6
	mov	r0, r4
	bl	rpc_system_storage_reset_state
	ldr	r1, [r5, #24]
	ldr	r0, [r4, #4]
	bl	int_backup_create
	eor	r2, r0, #1
	ldr	r1, [r5]
	mov	r0, r6
	uxtb	r2, r2
	pop	{r4, r5, r6, lr}
	b	rpc_send_and_release_empty
.L24:
	.align	2
.L23:
	.word	.LC7
	.word	.LC5
	.size	rpc_system_storage_backup_create_process, .-rpc_system_storage_backup_create_process
	.section	.text.rpc_system_storage_get_error,"ax",%progbits
	.align	1
	.global	rpc_system_storage_get_error
	.syntax unified
	.thumb
	.thumb_func
	.type	rpc_system_storage_get_error, %function
rpc_system_storage_get_error:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	cmp	r0, #9
	itte	ls
	ldrls	r3, .L28
	ldrbls	r0, [r3, r0]	@ zero_extendqisi2
	movhi	r0, #1
	bx	lr
.L29:
	.align	2
.L28:
	.word	CSWTCH.12
	.size	rpc_system_storage_get_error, .-rpc_system_storage_get_error
	.section	.rodata.rpc_system_storage_rename_process.str1.1,"aMS",%progbits,1
.LC8:
	.ascii	"Rename\000"
	.section	.text.rpc_system_storage_rename_process,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	rpc_system_storage_rename_process, %function
rpc_system_storage_rename_process:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, lr}
	mov	r5, r1
	ldr	r2, .L33
	ldr	r1, .L33+4
	mov	r4, r0
	movs	r0, #5
	bl	furi_log_print_format
	ldr	r6, [r5]
	mov	r0, r5
	movs	r2, #1
	mov	r1, r6
	bl	rpc_system_storage_reset_state
	ldr	r0, [r4, #28]
	bl	path_contains_only_ascii
	cbz	r0, .L32
	ldrd	r1, r2, [r4, #24]
	ldr	r0, [r5, #4]
	bl	storage_common_rename
	bl	rpc_system_storage_get_error
	mov	r2, r0
.L31:
	ldr	r1, [r4]
	mov	r0, r6
	pop	{r4, r5, r6, lr}
	b	rpc_send_and_release_empty
.L32:
	movs	r2, #10
	b	.L31
.L34:
	.align	2
.L33:
	.word	.LC8
	.word	.LC5
	.size	rpc_system_storage_rename_process, .-rpc_system_storage_rename_process
	.section	.rodata.rpc_system_storage_md5sum_process.str1.1,"aMS",%progbits,1
.LC9:
	.ascii	"Md5sum\000"
.LC10:
	.ascii	"%s\000"
	.section	.text.rpc_system_storage_md5sum_process,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	rpc_system_storage_md5sum_process, %function
rpc_system_storage_md5sum_process:
	@ args = 0, pretend = 0, frame = 552
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, r8, lr}
	mov	r5, r1
	ldr	r2, .L39
	ldr	r1, .L39+4
	sub	sp, sp, #560
	mov	r4, r0
	movs	r0, #5
	bl	furi_log_print_format
	ldr	r6, [r5]
	movs	r2, #1
	mov	r1, r6
	mov	r0, r5
	bl	rpc_system_storage_reset_state
	ldr	r8, [r4, #24]
	cmp	r8, #0
	bne	.L36
	ldr	r1, [r4]
	movs	r2, #15
	mov	r0, r6
	add	sp, sp, #560
	@ sp needed
	pop	{r4, r5, r6, r7, r8, lr}
	b	rpc_send_and_release_empty
.L36:
	ldr	r0, [r5, #4]
	bl	storage_file_alloc
	mov	r7, r0
	bl	furi_string_alloc
	ldr	r3, .L39+8
	str	r3, [sp]
	mov	r5, r0
	mov	r2, r0
	str	r6, [sp, #4]
	add	r3, sp, #15
	mov	r1, r8
	mov	r0, r7
	bl	md5_string_calc_file_ex
	cbz	r0, .L37
	mov	r2, #544
	movs	r1, #0
	add	r0, sp, #16
	bl	memset
	ldr	r3, [r4]
	str	r3, [sp, #16]
	mov	r0, r5
	movs	r3, #15
	strh	r3, [sp, #32]	@ movhi
	bl	furi_string_get_cstr
	movs	r1, #33
	mov	r3, r0
	ldr	r2, .L39+12
	add	r0, sp, #40
	bl	snprintf
	add	r1, sp, #16
	mov	r0, r6
	bl	rpc_send_and_release
.L38:
	mov	r0, r5
	bl	furi_string_free
	mov	r0, r7
	bl	storage_file_free
	add	sp, sp, #560
	@ sp needed
	pop	{r4, r5, r6, r7, r8, pc}
.L37:
	ldrb	r0, [sp, #15]	@ zero_extendqisi2
	ldr	r1, [r4]
	bl	rpc_system_storage_get_error
	mov	r2, r0
	mov	r0, r6
	bl	rpc_send_and_release_empty
	b	.L38
.L40:
	.align	2
.L39:
	.word	.LC9
	.word	.LC5
	.word	rpc_system_storage_md5_should_stop
	.word	.LC10
	.size	rpc_system_storage_md5sum_process, .-rpc_system_storage_md5sum_process
	.section	.rodata.rpc_system_storage_mkdir_process.str1.1,"aMS",%progbits,1
.LC11:
	.ascii	"Mkdir\000"
	.section	.text.rpc_system_storage_mkdir_process,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	rpc_system_storage_mkdir_process, %function
rpc_system_storage_mkdir_process:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, r6, r7, lr}
	mov	r4, r1
	ldr	r2, .L45
	ldr	r1, .L45+4
	mov	r5, r0
	movs	r0, #5
	bl	furi_log_print_format
	ldr	r7, [r4]
	movs	r2, #1
	mov	r1, r7
	mov	r0, r4
	bl	rpc_system_storage_reset_state
	ldr	r6, [r5, #24]
	cbz	r6, .L43
	mov	r0, r6
	bl	path_contains_only_ascii
	cbz	r0, .L44
	ldr	r0, [r4, #4]
	mov	r1, r6
	bl	storage_common_mkdir
	bl	rpc_system_storage_get_error
	mov	r2, r0
.L42:
	ldr	r1, [r5]
	mov	r0, r7
	pop	{r3, r4, r5, r6, r7, lr}
	b	rpc_send_and_release_empty
.L43:
	movs	r2, #15
	b	.L42
.L44:
	movs	r2, #10
	b	.L42
.L46:
	.align	2
.L45:
	.word	.LC11
	.word	.LC5
	.size	rpc_system_storage_mkdir_process, .-rpc_system_storage_mkdir_process
	.section	.rodata.rpc_system_storage_delete_process.str1.1,"aMS",%progbits,1
.LC12:
	.ascii	"Delete\000"
	.section	.text.rpc_system_storage_delete_process,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	rpc_system_storage_delete_process, %function
rpc_system_storage_delete_process:
	@ args = 0, pretend = 0, frame = 16
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, r8, r9, r10, fp, lr}
	mov	r4, r1
	ldr	r2, .L66
	ldr	r1, .L66+4
	sub	sp, sp, #20
	mov	r6, r0
	movs	r0, #5
	bl	furi_log_print_format
	ldr	r7, [r4]
	movs	r2, #1
	mov	r1, r7
	mov	r0, r4
	bl	rpc_system_storage_reset_state
	ldr	r9, [r6, #24]
	cmp	r9, #0
	beq	.L59
	ldr	r0, [r4, #4]
	mov	r1, r9
	bl	storage_common_remove
	cmp	r0, #5
	mov	r8, r0
	bne	.L49
	ldr	r5, [r4, #4]
	mov	r2, sp
	mov	r1, r9
	mov	r0, r5
	bl	storage_common_stat
	cbnz	r0, .L51
	mov	r0, sp
	bl	file_info_is_dir
	cbz	r0, .L51
	mov	r0, r5
	bl	storage_file_alloc
	mov	r1, r9
	mov	r5, r0
	bl	storage_dir_open
	mov	r10, r0
	cbnz	r0, .L53
	mov	r0, r5
	bl	storage_dir_close
	mov	r0, r5
	bl	storage_file_free
.L51:
	mov	r0, r8
	bl	rpc_system_storage_get_error
	mov	r2, r0
	b	.L48
.L53:
	movs	r0, #254
	bl	malloc
	mov	fp, r0
.L54:
	movs	r3, #254
	mov	r2, fp
	mov	r1, sp
	mov	r0, r5
	bl	storage_dir_read
	cbnz	r0, .L56
.L55:
	mov	r0, fp
	bl	free
	mov	r0, r5
	bl	storage_dir_close
	mov	r0, r5
	bl	storage_file_free
	cmp	r10, #0
	bne	.L51
	ldrb	r3, [r6, #28]	@ zero_extendqisi2
	cbz	r3, .L61
	ldr	r0, [r4, #4]
	mov	r1, r9
	bl	storage_simply_remove_recursive
	eor	r2, r0, #1
	uxtb	r2, r2
.L48:
	ldr	r1, [r6]
	mov	r0, r7
	add	sp, sp, #20
	@ sp needed
	pop	{r4, r5, r6, r7, r8, r9, r10, fp, lr}
	b	rpc_send_and_release_empty
.L56:
	mov	r0, fp
	bl	path_contains_only_ascii
	cmp	r0, #0
	beq	.L54
	mov	r10, #0
	b	.L55
.L49:
	cmp	r0, #3
	bne	.L51
	movs	r2, #0
	b	.L48
.L59:
	movs	r2, #15
	b	.L48
.L61:
	movs	r2, #18
	b	.L48
.L67:
	.align	2
.L66:
	.word	.LC12
	.word	.LC5
	.size	rpc_system_storage_delete_process, .-rpc_system_storage_delete_process
	.section	.rodata.rpc_system_storage_write_process.str1.1,"aMS",%progbits,1
.LC13:
	.ascii	"Write\000"
	.section	.text.rpc_system_storage_write_process,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	rpc_system_storage_write_process, %function
rpc_system_storage_write_process:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, r8, lr}
	mov	r5, r0
	ldr	r2, .L89
	mov	r4, r1
	movs	r0, #5
	ldr	r1, .L89+4
	bl	furi_log_print_format
	ldr	r0, [r5, #24]
	ldr	r6, [r4]
	bl	path_contains_only_ascii
	ldr	r1, [r5]
	cbnz	r0, .L69
	str	r1, [r4, #16]
	movs	r2, #10
.L88:
	mov	r0, r6
	bl	rpc_send_and_release_empty
	mov	r1, r6
	mov	r0, r4
	movs	r2, #0
	pop	{r4, r5, r6, r7, r8, lr}
	b	rpc_system_storage_reset_state
.L69:
	ldr	r3, [r4, #16]
	ldrb	r2, [r4, #12]	@ zero_extendqisi2
	cmp	r1, r3
	beq	.L70
	cmp	r2, #1
	bne	.L71
	mov	r1, r6
	mov	r0, r4
	bl	rpc_system_storage_reset_state
.L70:
	ldrb	r3, [r4, #12]	@ zero_extendqisi2
	cmp	r3, #1
	bne	.L71
	ldr	r7, [r4, #8]
.L72:
	ldrb	r3, [r5, #28]	@ zero_extendqisi2
	cbnz	r3, .L74
.L76:
	ldrb	r3, [r5, #5]	@ zero_extendqisi2
	eor	r3, r3, #1
.L75:
	cbz	r3, .L68
	movs	r2, #0
	b	.L77
.L71:
	ldr	r0, [r4, #4]
	bl	storage_file_alloc
	ldr	r3, [r5]
	str	r3, [r4, #16]
	movs	r3, #1
	strb	r3, [r4, #12]
	ldr	r1, [r5, #24]
	str	r0, [r4, #8]
	movs	r3, #16
	movs	r2, #2
	bl	storage_file_open
	ldr	r7, [r4, #8]
	cmp	r0, #0
	bne	.L72
.L73:
	mov	r0, r7
	bl	storage_file_get_error
	bl	rpc_system_storage_get_error
	subs	r2, r0, #0
	it	eq
	moveq	r2, #11
.L77:
	ldr	r1, [r4, #16]
	b	.L88
.L74:
	ldr	r1, [r5, #44]
	cmp	r1, #0
	beq	.L76
	ldrh	r8, [r1]
	cmp	r8, #0
	beq	.L76
	mov	r2, r8
	adds	r1, r1, #2
	mov	r0, r7
	bl	storage_file_write
	ldrb	r3, [r5, #5]	@ zero_extendqisi2
	cmp	r8, r0
	eor	r3, r3, #1
	beq	.L75
	b	.L73
.L68:
	pop	{r4, r5, r6, r7, r8, pc}
.L90:
	.align	2
.L89:
	.word	.LC13
	.word	.LC5
	.size	rpc_system_storage_write_process, .-rpc_system_storage_write_process
	.section	.rodata.rpc_system_storage_stat_process.str1.1,"aMS",%progbits,1
.LC14:
	.ascii	"Stat\000"
	.section	.text.rpc_system_storage_stat_process,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	rpc_system_storage_stat_process, %function
rpc_system_storage_stat_process:
	@ args = 0, pretend = 0, frame = 16
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, lr}
	mov	r5, r1
	sub	sp, sp, #20
	mov	r6, r0
	ldr	r2, .L94
	ldr	r1, .L94+4
	movs	r0, #5
	bl	furi_log_print_format
	ldr	r7, [r5]
	movs	r2, #1
	mov	r1, r7
	mov	r0, r5
	bl	rpc_system_storage_reset_state
	mov	r0, #544
	bl	malloc
	ldr	r3, [r6]
	str	r3, [r0]
	mov	r4, r0
	mov	r2, sp
	ldr	r1, [r6, #24]
	ldr	r0, [r5, #4]
	bl	storage_common_stat
	mov	r2, r0
	bl	rpc_system_storage_get_error
	strb	r0, [r4, #4]
	cbz	r2, .L92
	movs	r3, #4
	strh	r3, [r4, #16]	@ movhi
.L93:
	mov	r0, r7
	mov	r1, r4
	bl	rpc_send_and_release
	mov	r0, r4
	add	sp, sp, #20
	@ sp needed
	pop	{r4, r5, r6, r7, lr}
	b	free
.L92:
	movs	r3, #25
	strh	r3, [r4, #16]	@ movhi
	movs	r3, #1
	strb	r3, [r4, #24]
	mov	r0, sp
	bl	file_info_is_dir
	ldr	r3, [sp, #8]
	strb	r0, [r4, #28]
	str	r3, [r4, #36]
	b	.L93
.L95:
	.align	2
.L94:
	.word	.LC14
	.word	.LC5
	.size	rpc_system_storage_stat_process, .-rpc_system_storage_stat_process
	.section	.rodata.rpc_system_storage_timestamp_process.str1.1,"aMS",%progbits,1
.LC15:
	.ascii	"Timestamp\000"
	.section	.text.rpc_system_storage_timestamp_process,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	rpc_system_storage_timestamp_process, %function
rpc_system_storage_timestamp_process:
	@ args = 0, pretend = 0, frame = 8
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r2, r4, r5, r6, r7, lr}
	mov	r5, r1
	mov	r6, r0
	ldr	r2, .L99
	ldr	r1, .L99+4
	movs	r0, #5
	bl	furi_log_print_format
	ldr	r7, [r5]
	movs	r2, #1
	mov	r1, r7
	mov	r0, r5
	bl	rpc_system_storage_reset_state
	mov	r0, #544
	bl	malloc
	ldr	r3, [r6]
	str	r3, [r0]
	mov	r4, r0
	movs	r3, #0
	add	r2, sp, #4
	ldr	r1, [r6, #24]
	ldr	r0, [r5, #4]
	str	r3, [sp, #4]
	bl	storage_common_timestamp
	mov	r2, r0
	bl	rpc_system_storage_get_error
	strb	r0, [r4, #4]
	cbz	r2, .L97
	movs	r3, #4
	strh	r3, [r4, #16]	@ movhi
.L98:
	mov	r0, r7
	mov	r1, r4
	bl	rpc_send_and_release
	mov	r0, r4
	add	sp, sp, #12
	@ sp needed
	pop	{r4, r5, r6, r7, lr}
	b	free
.L97:
	movs	r3, #60
	strh	r3, [r4, #16]	@ movhi
	ldr	r3, [sp, #4]
	str	r3, [r4, #24]
	b	.L98
.L100:
	.align	2
.L99:
	.word	.LC15
	.word	.LC5
	.size	rpc_system_storage_timestamp_process, .-rpc_system_storage_timestamp_process
	.section	.rodata.rpc_system_storage_info_process.str1.1,"aMS",%progbits,1
.LC16:
	.ascii	"Info\000"
	.section	.text.rpc_system_storage_info_process,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	rpc_system_storage_info_process, %function
rpc_system_storage_info_process:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, r6, r7, lr}
	mov	r5, r1
	mov	r6, r0
	ldr	r2, .L104
	ldr	r1, .L104+4
	movs	r0, #5
	bl	furi_log_print_format
	ldr	r7, [r5]
	movs	r2, #1
	mov	r1, r7
	mov	r0, r5
	bl	rpc_system_storage_reset_state
	mov	r0, #544
	bl	malloc
	mov	r3, r0
	ldr	r2, [r6]
	str	r2, [r3], #32
	mov	r4, r0
	ldr	r1, [r6, #24]
	add	r2, r0, #24
	ldr	r0, [r5, #4]
	bl	storage_common_fs_info
	mov	r2, r0
	bl	rpc_system_storage_get_error
	cmp	r2, #0
	ite	ne
	movne	r3, #4
	moveq	r3, #29
	strb	r0, [r4, #4]
	strh	r3, [r4, #16]	@ movhi
	mov	r0, r7
	mov	r1, r4
	bl	rpc_send_and_release
	mov	r0, r4
	pop	{r3, r4, r5, r6, r7, lr}
	b	free
.L105:
	.align	2
.L104:
	.word	.LC16
	.word	.LC5
	.size	rpc_system_storage_info_process, .-rpc_system_storage_info_process
	.section	.rodata.rpc_system_storage_list_process.str1.1,"aMS",%progbits,1
.LC17:
	.ascii	"List\000"
.LC18:
	.ascii	"/\000"
.LC20:
	.ascii	"%s/%s\000"
	.section	.text.rpc_system_storage_list_process,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	rpc_system_storage_list_process, %function
rpc_system_storage_list_process:
	@ args = 0, pretend = 0, frame = 576
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, r8, r9, r10, fp, lr}
	mov	r7, r1
	sub	sp, sp, #588
	ldr	r2, .L131
	ldr	r1, .L131+4
	mov	r5, r0
	movs	r0, #5
	bl	furi_log_print_format
	ldr	r8, [r7]
	movs	r2, #1
	mov	r1, r8
	mov	r0, r7
	bl	rpc_system_storage_reset_state
	ldr	r1, .L131+8
	ldr	r0, [r5, #24]
	bl	strcmp
	mov	r4, r0
	cbnz	r0, .L107
	ldr	r3, .L131+12
	ldr	r6, [r5]
	ldr	r7, [r7]
	ldm	r3, {r0, r1, r2}
	add	r5, sp, #24
	stm	r5, {r0, r1, r2}
	mov	r2, #544
	mov	r1, r4
	add	r0, sp, #40
	bl	memset
	movs	r3, #8
	str	r6, [sp, #40]
	strh	r3, [sp, #56]	@ movhi
	add	r6, sp, #40
	mov	r8, #1
.L108:
	ldrh	r3, [sp, #64]
	ldr	r0, [r5], #4
	adds	r3, r3, #1
	strh	r3, [sp, #64]	@ movhi
	strb	r8, [r6, #28]
	bl	strdup
	adds	r4, r4, #1
	cmp	r4, #3
	str	r0, [r6, #32]
	add	r6, r6, #52
	bne	.L108
	add	r1, sp, #40
	mov	r0, r7
	bl	rpc_send_and_release
.L106:
	add	sp, sp, #588
	@ sp needed
	pop	{r4, r5, r6, r7, r8, r9, r10, fp, pc}
.L107:
	ldr	r0, [r7, #4]
	bl	storage_file_alloc
	mov	r2, #544
	movs	r1, #0
	mov	r6, r0
	add	r0, sp, #40
	bl	memset
	ldr	r3, [r5]
	str	r3, [sp, #40]
	movs	r3, #8
	strh	r3, [sp, #56]	@ movhi
	ldrb	r3, [r5, #28]	@ zero_extendqisi2
	str	r3, [sp, #20]
	bl	furi_string_alloc
	mov	r9, r0
	bl	furi_string_alloc
	mov	r10, r0
	ldr	r0, [r7, #4]
	bl	storage_file_alloc
	mov	r1, r6
	str	r0, [sp, #12]
	bl	storage_file_set_dir
	ldr	r1, [r5, #24]
	mov	r0, r6
	bl	storage_dir_open
	mov	r4, r0
	cmp	r0, #0
	bne	.L122
	mov	r0, r6
	bl	storage_file_get_error
	bl	rpc_system_storage_get_error
	movs	r3, #4
	strb	r0, [sp, #44]
	strh	r3, [sp, #56]	@ movhi
.L111:
	movs	r3, #0
	add	r1, sp, #40
	mov	r0, r8
	strb	r3, [sp, #45]
	strh	r4, [sp, #64]	@ movhi
	bl	rpc_send_and_release
	mov	r0, r9
	bl	furi_string_free
	mov	r0, r10
	bl	furi_string_free
	mov	r0, r6
	bl	storage_dir_close
	mov	r0, r6
	bl	storage_file_free
	ldr	r0, [sp, #12]
	bl	storage_file_free
	b	.L106
.L130:
	movs	r0, #254
	bl	malloc
	movs	r3, #254
	mov	r7, r0
	mov	r2, r0
	add	r1, sp, #24
	mov	r0, r6
	bl	storage_dir_read
	cmp	r0, #0
	beq	.L112
	mov	r0, r7
	bl	path_contains_only_ascii
	cbnz	r0, .L113
.L116:
	mov	r0, r7
	bl	free
.L110:
	mov	r0, r8
	bl	rpc_session_is_closed
	mov	fp, r0
	cmp	r0, #0
	beq	.L130
	b	.L111
.L113:
	ldr	r2, [r5, #32]
	cbz	r2, .L115
	ldrd	r1, r3, [sp, #32]
	cmp	r2, r1
	sbcs	r3, fp, r3
	bcc	.L116
.L115:
	cmp	r4, #8
	bne	.L117
	movs	r3, #1
	add	r1, sp, #40
	mov	r0, r8
	strh	r4, [sp, #64]	@ movhi
	strb	r3, [sp, #45]
	bl	rpc_send_and_release
	movs	r4, #0
.L117:
	add	r0, sp, #24
	bl	file_info_is_dir
	movs	r3, #52
	mul	fp, r3, r4
	add	r3, sp, #40
	add	r3, r3, fp
	ldr	r2, [sp, #32]
	str	r2, [r3, #36]
	movs	r2, #0
	strb	r0, [r3, #28]
	str	r2, [r3, #40]
	str	r7, [r3, #32]
	ldr	r3, [sp, #20]
	cbz	r3, .L119
	add	r0, sp, #24
	bl	file_info_is_dir
	str	r0, [sp, #16]
	cbnz	r0, .L119
	ldr	r2, [r5, #24]
	ldr	r1, .L131+16
	mov	r3, r7
	mov	r0, r10
	bl	furi_string_printf
	mov	r0, r10
	bl	furi_string_get_cstr
	ldr	r3, .L131+20
	str	r3, [sp]
	mov	r1, r0
	ldr	r3, [sp, #16]
	ldr	r0, [sp, #12]
	str	r8, [sp, #4]
	mov	r2, r9
	bl	md5_string_calc_file_ex
	cbz	r0, .L119
	mov	r0, r9
	bl	furi_string_get_cstr
	add	r7, sp, #40
	mov	r3, r0
	add	r0, fp, #44
	ldr	r2, .L131+24
	movs	r1, #33
	add	r0, r0, r7
	bl	snprintf
.L119:
	adds	r4, r4, #1
	b	.L110
.L112:
	mov	r0, r7
	bl	free
	b	.L111
.L122:
	movs	r4, #0
	b	.L110
.L132:
	.align	2
.L131:
	.word	.LC17
	.word	.LC5
	.word	.LC18
	.word	.LANCHOR0
	.word	.LC20
	.word	rpc_system_storage_md5_should_stop
	.word	.LC10
	.size	rpc_system_storage_list_process, .-rpc_system_storage_list_process
	.section	.rodata.rpc_system_storage_read_process.str1.1,"aMS",%progbits,1
.LC21:
	.ascii	"Read\000"
	.section	.text.rpc_system_storage_read_process,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	rpc_system_storage_read_process, %function
rpc_system_storage_read_process:
	@ args = 0, pretend = 0, frame = 8
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r2, r4, r5, r6, r7, r8, r9, r10, fp, lr}
	mov	r5, r1
	ldr	r2, .L145
	ldr	r1, .L145+4
	mov	r8, r0
	movs	r0, #5
	bl	furi_log_print_format
	ldr	r7, [r5]
	movs	r2, #1
	mov	r1, r7
	mov	r0, r5
	bl	rpc_system_storage_reset_state
	mov	r0, #544
	bl	malloc
	mov	r4, r0
	ldr	r0, [r5, #4]
	ldr	r9, [r8, #24]
	bl	storage_file_alloc
	movs	r3, #1
	mov	r2, r3
	mov	r1, r9
	mov	r6, r0
	bl	storage_file_open
	cbz	r0, .L134
	mov	r0, r6
	bl	storage_file_size
	ldr	r3, [r8]
	str	r3, [r4]
	mov	r9, #10
	movs	r3, #0
	mov	r5, r0
	strh	r9, [r4, #16]	@ movhi
	strb	r3, [r4, #4]
	cmp	r0, #0
	beq	.L135
	mov	r10, #1
.L139:
	cmp	r5, #512
	mov	fp, r5
	it	cs
	movcs	fp, #512
	strb	r10, [r4, #24]
	add	r0, fp, #2
	bl	malloc
	mov	r2, fp
	str	r0, [r4, #40]
	adds	r1, r0, #2
	str	r0, [sp, #4]
	mov	r0, r6
	bl	storage_file_read
	ldr	r3, [sp, #4]
	strh	r0, [r3]	@ movhi
	uxth	r3, r0
	cmp	r3, fp
	beq	.L136
	movs	r3, #0
	strb	r3, [r4, #5]
.L134:
	mov	r0, r6
	ldr	r5, [r8]
	bl	storage_file_get_error
	bl	rpc_system_storage_get_error
	mov	r1, r5
	mov	r2, r0
	mov	r0, r7
	bl	rpc_send_and_release_empty
	b	.L140
.L136:
	subs	r5, r5, r3
	bne	.L137
	strb	r5, [r4, #5]
.L144:
	mov	r1, r4
	mov	r0, r7
	bl	rpc_send_and_release
.L140:
	mov	r0, r4
	bl	free
	mov	r0, r6
	bl	storage_file_close
	mov	r0, r6
	add	sp, sp, #12
	@ sp needed
	pop	{r4, r5, r6, r7, r8, r9, r10, fp, lr}
	b	storage_file_free
.L137:
	mov	r0, r7
	strb	r10, [r4, #5]
	mov	r1, r4
	bl	rpc_send_and_release
	mov	r0, r7
	bl	rpc_session_is_closed
	cmp	r0, #0
	bne	.L140
	ldr	r3, [r8]
	str	r3, [r4]
	strh	r9, [r4, #16]	@ movhi
	strb	r0, [r4, #4]
	b	.L139
.L135:
	movs	r0, #2
	bl	malloc
	movs	r3, #1
	str	r0, [r4, #40]
	strh	r5, [r0]	@ movhi
	strb	r3, [r4, #24]
	strb	r5, [r4, #5]
	b	.L144
.L146:
	.align	2
.L145:
	.word	.LC21
	.word	.LC5
	.size	rpc_system_storage_read_process, .-rpc_system_storage_read_process
	.section	.rodata.rpc_system_storage_alloc.str1.1,"aMS",%progbits,1
.LC22:
	.ascii	"storage\000"
	.section	.text.rpc_system_storage_alloc,"ax",%progbits
	.align	1
	.global	rpc_system_storage_alloc
	.syntax unified
	.thumb
	.thumb_func
	.type	rpc_system_storage_alloc, %function
rpc_system_storage_alloc:
	@ args = 0, pretend = 0, frame = 16
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, lr}
	mov	r4, r0
	sub	sp, sp, #20
	movs	r0, #20
	bl	malloc
	mov	r5, r0
	ldr	r0, .L148
	bl	furi_record_open
	movs	r3, #0
	strd	r4, r0, [r5]
	strb	r3, [r5, #12]
	str	r3, [sp, #4]
	add	r2, sp, #4
	ldr	r3, .L148+4
	str	r3, [sp, #8]
	mov	r0, r4
	movs	r1, #28
	str	r5, [sp, #12]
	bl	rpc_add_handler
	ldr	r3, .L148+8
	str	r3, [sp, #8]
	add	r2, sp, #4
	mov	r0, r4
	movs	r1, #59
	bl	rpc_add_handler
	ldr	r3, .L148+12
	str	r3, [sp, #8]
	add	r2, sp, #4
	mov	r0, r4
	movs	r1, #24
	bl	rpc_add_handler
	ldr	r3, .L148+16
	str	r3, [sp, #8]
	add	r2, sp, #4
	mov	r0, r4
	movs	r1, #7
	bl	rpc_add_handler
	ldr	r3, .L148+20
	str	r3, [sp, #8]
	add	r2, sp, #4
	mov	r0, r4
	movs	r1, #9
	bl	rpc_add_handler
	ldr	r3, .L148+24
	str	r3, [sp, #8]
	add	r2, sp, #4
	mov	r0, r4
	movs	r1, #11
	bl	rpc_add_handler
	ldr	r3, .L148+28
	str	r3, [sp, #8]
	add	r2, sp, #4
	mov	r0, r4
	movs	r1, #12
	bl	rpc_add_handler
	ldr	r3, .L148+32
	str	r3, [sp, #8]
	add	r2, sp, #4
	mov	r0, r4
	movs	r1, #13
	bl	rpc_add_handler
	ldr	r3, .L148+36
	str	r3, [sp, #8]
	add	r2, sp, #4
	mov	r0, r4
	movs	r1, #14
	bl	rpc_add_handler
	ldr	r3, .L148+40
	str	r3, [sp, #8]
	add	r2, sp, #4
	mov	r0, r4
	movs	r1, #30
	bl	rpc_add_handler
	ldr	r3, .L148+44
	str	r3, [sp, #8]
	add	r2, sp, #4
	mov	r0, r4
	movs	r1, #42
	bl	rpc_add_handler
	ldr	r3, .L148+48
	str	r3, [sp, #8]
	add	r2, sp, #4
	mov	r0, r4
	movs	r1, #43
	bl	rpc_add_handler
	ldr	r3, .L148+52
	str	r3, [sp, #8]
	mov	r0, r4
	add	r2, sp, #4
	movs	r1, #71
	bl	rpc_add_handler
	mov	r0, r5
	add	sp, sp, #20
	@ sp needed
	pop	{r4, r5, pc}
.L149:
	.align	2
.L148:
	.word	.LC22
	.word	rpc_system_storage_info_process
	.word	rpc_system_storage_timestamp_process
	.word	rpc_system_storage_stat_process
	.word	rpc_system_storage_list_process
	.word	rpc_system_storage_read_process
	.word	rpc_system_storage_write_process
	.word	rpc_system_storage_delete_process
	.word	rpc_system_storage_mkdir_process
	.word	rpc_system_storage_md5sum_process
	.word	rpc_system_storage_rename_process
	.word	rpc_system_storage_backup_create_process
	.word	rpc_system_storage_backup_restore_process
	.word	rpc_system_storage_tar_extract_process
	.size	rpc_system_storage_alloc, .-rpc_system_storage_alloc
	.section	.text.rpc_system_storage_free,"ax",%progbits
	.align	1
	.global	rpc_system_storage_free
	.syntax unified
	.thumb
	.thumb_func
	.type	rpc_system_storage_free, %function
rpc_system_storage_free:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	ldr	r1, [r0]
	movs	r2, #0
	mov	r4, r0
	bl	rpc_system_storage_reset_state
	ldr	r0, .L151
	bl	furi_record_close
	mov	r0, r4
	pop	{r4, lr}
	b	free
.L152:
	.align	2
.L151:
	.word	.LC22
	.size	rpc_system_storage_free, .-rpc_system_storage_free
	.section	.rodata.CSWTCH.12,"a"
	.type	CSWTCH.12, %object
	.size	CSWTCH.12, 10
CSWTCH.12:
	.byte	0
	.byte	5
	.byte	6
	.byte	7
	.byte	8
	.byte	9
	.byte	10
	.byte	11
	.byte	12
	.byte	13
	.section	.rodata.str1.1,"aMS",%progbits,1
.LC0:
	.ascii	"any\000"
.LC1:
	.ascii	"int\000"
.LC2:
	.ascii	"ext\000"
	.section	.rodata
	.align	2
	.set	.LANCHOR0,. + 0
.LC19:
	.word	.LC0
	.word	.LC1
	.word	.LC2
