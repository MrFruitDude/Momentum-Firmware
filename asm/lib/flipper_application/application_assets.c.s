@ Main firmware build of lib/flipper_application/application_assets.c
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
	.file	"application_assets.c"
	.text
	.section	.text.flipper_application_assets_alloc_and_load_data,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	flipper_application_assets_alloc_and_load_data, %function
flipper_application_assets_alloc_and_load_data:
	@ args = 0, pretend = 0, frame = 8
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r2, r4, r5, r6, r7, lr}
	movs	r2, #4
	movs	r3, #0
	mov	r5, r1
	add	r1, sp, r2
	mov	r6, r0
	str	r3, [sp, #4]
	bl	storage_file_read
	cmp	r0, #4
	bne	.L2
	ldr	r7, [sp, #4]
	mov	r0, r7
	bl	malloc
	mov	r2, r7
	mov	r1, r0
	mov	r4, r0
	mov	r0, r6
	bl	storage_file_read
	ldr	r3, [sp, #4]
	cmp	r0, r3
	beq	.L3
	mov	r0, r4
	bl	free
.L2:
	movs	r4, #0
.L1:
	mov	r0, r4
	add	sp, sp, #12
	@ sp needed
	pop	{r4, r5, r6, r7, pc}
.L3:
	cmp	r5, #0
	beq	.L1
	str	r0, [r5]
	b	.L1
	.size	flipper_application_assets_alloc_and_load_data, .-flipper_application_assets_alloc_and_load_data
	.section	.rodata.flipper_application_assets_alloc_app_full_path.str1.1,"aMS",%progbits,1
.LC0:
	.ascii	"/ext/apps_assets/\000"
	.section	.text.flipper_application_assets_alloc_app_full_path,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	flipper_application_assets_alloc_app_full_path, %function
flipper_application_assets_alloc_app_full_path:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, lr}
	mov	r5, r0
	ldr	r0, .L8
	bl	furi_string_alloc_set_str
	mov	r1, r5
	mov	r4, r0
	bl	furi_string_cat
	mov	r0, r4
	pop	{r3, r4, r5, pc}
.L9:
	.align	2
.L8:
	.word	.LC0
	.size	flipper_application_assets_alloc_app_full_path, .-flipper_application_assets_alloc_app_full_path
	.section	.rodata.flipper_application_assets_load.str1.1,"aMS",%progbits,1
.LC1:
	.ascii	"storage\000"
.LC2:
	.ascii	"/.assets.signature\000"
.LC3:
	.ascii	"/ext/apps_assets\000"
.LC4:
	.ascii	"/\000"
	.section	.text.flipper_application_assets_load,"ax",%progbits
	.align	1
	.global	flipper_application_assets_load
	.syntax unified
	.thumb
	.thumb_func
	.type	flipper_application_assets_load, %function
flipper_application_assets_load:
	@ args = 0, pretend = 0, frame = 48
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, r8, r9, r10, fp, lr}
	sub	sp, sp, #52
	mov	r4, r2
	str	r0, [sp]
	ldr	r0, .L61
	mov	r7, r1
	bl	furi_record_open
	movs	r3, #0
	str	r3, [sp, #24]
	mov	r6, r0
	bl	furi_string_alloc
	mov	r1, r0
	mov	r5, r0
	mov	r0, r7
	bl	path_extract_filename_no_ext
	mov	r0, r5
	bl	flipper_application_assets_alloc_app_full_path
	movs	r2, #1
	str	r0, [sp, #12]
	mov	r1, r4
	ldr	r0, [sp]
	bl	storage_file_seek
	cbz	r0, .L12
	ldr	r0, [sp]
	movs	r2, #16
	add	r1, sp, #32
	bl	storage_file_read
	cmp	r0, #16
	bne	.L12
	ldr	r3, .L61+4
	ldr	r2, [sp, #32]
	cmp	r2, r3
	bne	.L12
	ldr	r4, [sp, #36]
	cmp	r4, #1
	bne	.L12
	mov	r0, r6
	bl	storage_file_alloc
	mov	r7, r0
	mov	r0, r5
	bl	flipper_application_assets_alloc_app_full_path
	ldr	r1, .L61+8
	mov	r8, r0
	bl	furi_string_cat_str
	ldr	r0, [sp]
	add	r1, sp, #24
	bl	flipper_application_assets_alloc_and_load_data
	str	r0, [sp, #4]
	cbnz	r0, .L14
	mov	r0, r7
	bl	storage_file_free
	mov	r0, r8
	bl	furi_string_free
.L12:
	movs	r4, #0
.L15:
	ldr	r0, .L61
	bl	furi_record_close
	ldr	r0, [sp, #12]
	bl	furi_string_free
	mov	r0, r5
	bl	furi_string_free
	mov	r0, r4
	add	sp, sp, #52
	@ sp needed
	pop	{r4, r5, r6, r7, r8, r9, r10, fp, pc}
.L14:
	mov	r0, r8
	bl	furi_string_get_cstr
	mov	r3, r4
	mov	r1, r0
	movs	r2, #3
	mov	r0, r7
	bl	storage_file_open
	mov	r4, r0
	mov	r0, r7
	cbnz	r4, .L16
.L60:
	bl	storage_file_free
	mov	r0, r8
	bl	furi_string_free
.L17:
	mov	r0, r5
	bl	flipper_application_assets_alloc_app_full_path
	mov	r4, r0
	bl	furi_string_get_cstr
	mov	r1, r0
	mov	r0, r6
	bl	storage_simply_remove_recursive
	mov	r0, r4
	bl	furi_string_free
	ldr	r1, .L61+12
	mov	r0, r6
	bl	storage_simply_mkdir
	cbnz	r0, .L20
.L22:
	movs	r4, #0
	b	.L19
.L16:
	bl	storage_file_size
	mov	r9, r0
	bl	malloc
	mov	r2, r9
	mov	r1, r0
	mov	r10, r0
	mov	r0, r7
	bl	storage_file_read
	cmp	r9, r0
	beq	.L18
	mov	r0, r10
	bl	free
	mov	r0, r7
	b	.L60
.L18:
	mov	r2, r9
	mov	r1, r10
	ldr	r0, [sp, #4]
	bl	memcmp
	mov	r9, r0
	mov	r0, r10
	bl	free
	mov	r0, r7
	bl	storage_file_free
	mov	r0, r8
	bl	furi_string_free
	cmp	r9, #0
	bne	.L17
.L19:
	ldr	r0, [sp, #4]
	bl	free
	b	.L15
.L20:
	ldr	r0, [sp, #12]
	bl	furi_string_get_cstr
	mov	r1, r0
	mov	r0, r6
	bl	storage_simply_mkdir
	mov	r4, r0
	cmp	r0, #0
	beq	.L22
	ldr	fp, [sp, #40]
	cmp	fp, #0
	bne	.L23
.L30:
	ldr	r3, [sp, #44]
	str	r3, [sp, #8]
	cmp	r3, #0
	bne	.L24
.L25:
	mov	r0, r5
	bl	flipper_application_assets_alloc_app_full_path
	ldr	r1, .L61+8
	mov	r7, r0
	bl	furi_string_cat_str
	mov	r0, r6
	bl	storage_file_alloc
	mov	r6, r0
	mov	r0, r7
	bl	furi_string_get_cstr
	movs	r3, #16
	mov	r1, r0
	movs	r2, #2
	mov	r0, r6
	bl	storage_file_open
	cbz	r0, .L32
	ldr	r2, [sp, #24]
	ldr	r1, [sp, #4]
	mov	r0, r6
	bl	storage_file_write
.L32:
	mov	r0, r6
	bl	storage_file_free
	mov	r0, r7
	bl	furi_string_free
	b	.L19
.L23:
	mov	r0, r5
	bl	flipper_application_assets_alloc_app_full_path
	str	r0, [sp, #8]
	bl	furi_string_alloc
	mov	r8, #0
	add	r3, fp, #-1
	mov	r7, r0
	mov	r10, r8
	str	r3, [sp, #16]
.L29:
	ldr	r0, [sp]
	movs	r1, #0
	bl	flipper_application_assets_alloc_and_load_data
	mov	r9, r0
	cbz	r0, .L38
	ldr	r1, [sp, #8]
	mov	r0, r7
	bl	furi_string_set
	ldr	r1, .L61+16
	mov	r0, r7
	bl	furi_string_cat_str
	mov	r1, r9
	mov	r0, r7
	bl	furi_string_cat_str
	mov	r0, r7
	bl	furi_string_get_cstr
	mov	r1, r0
	mov	r0, r6
	bl	storage_simply_mkdir
	mov	r2, r0
	str	r0, [sp, #20]
	mov	r0, r9
	cmp	r2, #0
	beq	.L27
	bl	free
	ldrd	r3, r2, [sp, #16]
	cmp	r3, r10
	it	eq
	moveq	r8, r2
	add	r10, r10, #1
	cmp	fp, r10
	bne	.L29
.L38:
	mov	r0, r7
	bl	furi_string_free
	ldr	r0, [sp, #8]
	bl	furi_string_free
	cmp	r8, #0
	bne	.L30
	b	.L22
.L24:
	mov	r8, #0
	str	r8, [sp, #28]
	bl	furi_string_alloc
	mov	r7, r0
	mov	r0, r6
	bl	storage_file_alloc
	mov	r10, r0
	mov	r0, r5
	bl	flipper_application_assets_alloc_app_full_path
	mov	fp, r8
	str	r0, [sp, #16]
.L36:
	ldr	r0, [sp]
	movs	r1, #0
	bl	flipper_application_assets_alloc_and_load_data
	mov	r9, r0
	cmp	r0, #0
	beq	.L37
	ldr	r0, [sp]
	movs	r2, #4
	add	r1, sp, #28
	bl	storage_file_read
	cmp	r0, #4
	bne	.L34
	ldr	r1, [sp, #16]
	mov	r0, r7
	bl	furi_string_set
	ldr	r1, .L61+16
	mov	r0, r7
	bl	furi_string_cat_str
	mov	r1, r9
	mov	r0, r7
	bl	furi_string_cat_str
	mov	r0, r7
	bl	furi_string_get_cstr
	movs	r3, #16
	mov	r1, r0
	movs	r2, #2
	mov	r0, r10
	bl	storage_file_open
	cbz	r0, .L34
	ldr	r2, [sp, #28]
	ldr	r0, [sp]
	mov	r1, r10
	bl	storage_file_copy_to_file
	str	r0, [sp, #20]
	cbz	r0, .L34
	mov	r0, r10
	bl	storage_file_close
	mov	r0, r9
	bl	free
	ldr	r3, [sp, #8]
	subs	r2, r3, #1
	ldr	r3, [sp, #20]
	cmp	r2, fp
	it	eq
	moveq	r8, r3
	ldr	r3, [sp, #8]
	add	fp, fp, #1
	cmp	r3, fp
	bne	.L36
.L37:
	mov	r0, r10
	bl	storage_file_free
	mov	r0, r7
	bl	furi_string_free
	cmp	r8, #0
	bne	.L25
	b	.L22
.L34:
	mov	r0, r9
	bl	free
	b	.L37
.L27:
	bl	free
	b	.L38
.L62:
	.align	2
.L61:
	.word	.LC1
	.word	1330403908
	.word	.LC2
	.word	.LC3
	.word	.LC4
	.size	flipper_application_assets_load, .-flipper_application_assets_load
