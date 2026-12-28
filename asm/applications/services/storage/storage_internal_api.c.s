@ Main firmware build of applications/services/storage/storage_internal_api.c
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
	.file	"storage_internal_api.c"
	.text
	.section	.rodata.storage_int_backup.str1.1,"aMS",%progbits,1
.LC0:
	.ascii	"\000"
.LC1:
	.ascii	"/int\000"
	.section	.text.storage_int_backup,"ax",%progbits
	.align	1
	.global	storage_int_backup
	.syntax unified
	.thumb
	.thumb_func
	.type	storage_int_backup, %function
storage_int_backup:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, lr}
	mov	r5, r1
	cbnz	r0, .L2
	mov	ip, #2
	.syntax unified
	sukima12:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L2:
	bl	tar_archive_alloc
	movs	r2, #119
	mov	r1, r5
	mov	r4, r0
	bl	tar_archive_open
	cbz	r0, .L5
	ldr	r2, .L8
	ldr	r1, .L8+4
	mov	r0, r4
	bl	tar_archive_add_dir
	cbz	r0, .L5
	mov	r0, r4
	bl	tar_archive_finalize
	cbz	r0, .L5
	mov	r0, r4
	bl	tar_archive_free
	movs	r0, #0
.L6:
	pop	{r3, r4, r5, pc}
.L5:
	mov	r0, r4
	bl	tar_archive_free
	movs	r0, #7
	b	.L6
.L9:
	.align	2
.L8:
	.word	.LC0
	.word	.LC1
	.size	storage_int_backup, .-storage_int_backup
	.section	.text.storage_int_restore,"ax",%progbits
	.align	1
	.global	storage_int_restore
	.syntax unified
	.thumb
	.thumb_func
	.type	storage_int_restore, %function
storage_int_restore:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, lr}
	mov	r6, r1
	mov	r5, r2
	cbnz	r0, .L11
	mov	ip, #2
	.syntax unified
	sukima76:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L11:
	bl	tar_archive_alloc
	movs	r2, #114
	mov	r1, r6
	mov	r4, r0
	bl	tar_archive_open
	cbz	r0, .L13
	ldr	r1, .L16
	mov	r2, r5
	mov	r0, r4
	bl	tar_archive_unpack_to
	cbz	r0, .L13
	mov	r0, r4
	bl	tar_archive_free
	movs	r0, #0
.L14:
	pop	{r4, r5, r6, pc}
.L13:
	mov	r0, r4
	bl	tar_archive_free
	movs	r0, #7
	b	.L14
.L17:
	.align	2
.L16:
	.word	.LC1
	.size	storage_int_restore, .-storage_int_restore
