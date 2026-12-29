@ Main firmware build of applications/main/archive/helpers/archive_apps.c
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
	.file	"archive_apps.c"
	.text
	.section	.text.archive_get_app_type,"ax",%progbits
	.align	1
	.global	archive_get_app_type
	.syntax unified
	.thumb
	.thumb_func
	.type	archive_get_app_type, %function
archive_get_app_type:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, r6, r7, lr}
	movs	r1, #58
	bl	strchr
	cbz	r0, .L5
	ldr	r6, .L7
	adds	r5, r0, #1
	movs	r4, #0
.L4:
	ldr	r7, [r6], #4
	mov	r0, r7
	bl	strlen
	mov	r1, r7
	mov	r2, r0
	mov	r0, r5
	bl	strncmp
	cbnz	r0, .L3
	uxtb	r0, r4
.L2:
	pop	{r3, r4, r5, r6, r7, pc}
.L3:
	adds	r4, r4, #1
	cmp	r4, #3
	bne	.L4
.L5:
	movs	r0, #3
	b	.L2
.L8:
	.align	2
.L7:
	.word	known_apps
	.size	archive_get_app_type, .-archive_get_app_type
	.section	.rodata.archive_app_is_available.str1.1,"aMS",%progbits,1
.LC0:
	.ascii	"storage\000"
.LC1:
	.ascii	"/ext/u2f/key.u2f\000"
.LC2:
	.ascii	"/ext/u2f/cnt.u2f\000"
	.section	.text.archive_app_is_available,"ax",%progbits
	.align	1
	.global	archive_app_is_available
	.syntax unified
	.thumb
	.thumb_func
	.type	archive_app_is_available, %function
archive_app_is_available:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, lr}
	mov	r0, r1
	bl	archive_get_app_type
	cbnz	r0, .L10
	ldr	r0, .L16
	bl	furi_record_open
	ldr	r1, .L16+4
	mov	r5, r0
	bl	storage_file_exists
	mov	r4, r0
	cbz	r0, .L11
	ldr	r1, .L16+8
	mov	r0, r5
	bl	storage_file_exists
	mov	r4, r0
.L11:
	ldr	r0, .L16
	bl	furi_record_close
.L12:
	mov	r0, r4
	pop	{r3, r4, r5, pc}
.L10:
	subs	r4, r0, #1
	uxtb	r4, r4
	cmp	r4, #1
	ite	hi
	movhi	r4, #0
	movls	r4, #1
	b	.L12
.L17:
	.align	2
.L16:
	.word	.LC0
	.word	.LC1
	.word	.LC2
	.size	archive_app_is_available, .-archive_app_is_available
	.section	.rodata.archive_app_read_dir.str1.1,"aMS",%progbits,1
.LC3:
	.ascii	"/app:u2f/U2F Token\000"
	.section	.text.archive_app_read_dir,"ax",%progbits
	.align	1
	.global	archive_app_read_dir
	.syntax unified
	.thumb
	.thumb_func
	.type	archive_app_read_dir, %function
archive_app_read_dir:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, lr}
	mov	r4, r0
	mov	r0, r1
	mov	r5, r1
	bl	archive_get_app_type
	cbnz	r0, .L19
	mov	r0, r4
	bl	archive_file_array_rm_all
	ldr	r1, .L24
.L23:
	mov	r0, r4
	bl	archive_add_app_item
	movs	r0, #1
.L22:
	pop	{r3, r4, r5, pc}
.L19:
	cmp	r0, #1
	bne	.L21
	mov	r0, r4
	bl	archive_file_array_rm_all
	mov	r1, r5
	b	.L23
.L21:
	subs	r3, r0, #2
	rsbs	r0, r3, #0
	adcs	r0, r0, r3
	b	.L22
.L25:
	.align	2
.L24:
	.word	.LC3
	.size	archive_app_read_dir, .-archive_app_read_dir
	.section	.text.archive_app_delete_file,"ax",%progbits
	.align	1
	.global	archive_app_delete_file
	.syntax unified
	.thumb
	.thumb_func
	.type	archive_app_delete_file, %function
archive_app_delete_file:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, lr}
	mov	r4, r0
	mov	r0, r1
	bl	archive_get_app_type
	cbnz	r0, .L26
	ldr	r0, .L37
	bl	furi_record_open
	ldr	r1, .L37+4
	mov	r6, r0
	bl	storage_common_remove
	ldr	r1, .L37+8
	mov	r5, r0
	mov	r0, r6
	bl	storage_common_remove
	cmp	r5, #0
	it	ne
	cmpne	r0, #0
	ldr	r0, .L37
	ite	eq
	moveq	r5, #1
	movne	r5, #0
	bl	furi_record_close
	ldr	r0, .L37+12
	bl	archive_is_favorite
	cbz	r0, .L29
	ldr	r0, .L37+12
	bl	archive_favorites_delete
.L29:
	cbz	r5, .L26
	mov	r0, r4
	pop	{r4, r5, r6, lr}
	b	archive_file_array_rm_selected
.L26:
	pop	{r4, r5, r6, pc}
.L38:
	.align	2
.L37:
	.word	.LC0
	.word	.LC1
	.word	.LC2
	.word	.LC3
	.size	archive_app_delete_file, .-archive_app_delete_file
	.section	.rodata.str1.1,"aMS",%progbits,1
.LC4:
	.ascii	"u2f\000"
.LC5:
	.ascii	"setting\000"
.LC6:
	.ascii	"search\000"
	.section	.rodata.known_apps,"a"
	.align	2
	.type	known_apps, %object
	.size	known_apps, 12
known_apps:
	.word	.LC4
	.word	.LC5
	.word	.LC6
