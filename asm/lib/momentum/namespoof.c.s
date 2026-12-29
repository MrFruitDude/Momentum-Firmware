@ Main firmware build of lib/momentum/namespoof.c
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
	.file	"namespoof.c"
	.text
	.section	.rodata.namespoof_init.str1.1,"aMS",%progbits,1
.LC0:
	.ascii	"storage\000"
.LC1:
	.ascii	"/ext/dolphin/name.settings\000"
.LC2:
	.ascii	"Flipper Name File\000"
.LC3:
	.ascii	"Name\000"
	.section	.text.namespoof_init,"ax",%progbits
	.align	1
	.global	namespoof_init
	.syntax unified
	.thumb
	.thumb_func
	.type	namespoof_init, %function
namespoof_init:
	@ args = 0, pretend = 0, frame = 8
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r2, r4, r5, r6, r7, lr}
	bl	furi_string_alloc
	mov	r4, r0
	ldr	r0, .L18
	bl	furi_record_open
	bl	flipper_format_file_alloc
	mov	r5, r0
	movs	r0, #0
	bl	version_get_custom_name
	ldr	r1, .L18+4
	mov	r6, r0
	mov	r0, r5
	bl	flipper_format_file_open_existing
	cbz	r0, .L2
	add	r2, sp, #4
	mov	r1, r4
	mov	r0, r5
	bl	flipper_format_read_header
	cbz	r0, .L2
	ldr	r1, .L18+8
	mov	r0, r4
	bl	furi_string_cmp_str
	mov	r7, r0
	cbnz	r0, .L2
	ldr	r3, [sp, #4]
	cmp	r3, #1
	bne	.L2
	ldr	r1, .L18+12
	mov	r2, r4
	mov	r0, r5
	bl	flipper_format_read_string
	cbz	r0, .L2
	mov	r0, r4
	bl	furi_string_get_cstr
	bl	strdup
	mov	r1, r0
	mov	r0, r7
	bl	version_set_custom_name
	mov	r0, r7
	bl	furi_hal_version_set_name
	cbnz	r6, .L3
.L4:
	mov	r0, r5
	bl	flipper_format_free
	ldr	r0, .L18
	bl	furi_record_close
	mov	r0, r4
	add	sp, sp, #12
	@ sp needed
	pop	{r4, r5, r6, r7, lr}
	b	furi_string_free
.L2:
	cmp	r6, #0
	beq	.L4
	movs	r1, #0
	mov	r0, r1
	bl	version_set_custom_name
	bl	furi_hal_version_init
.L3:
	mov	r0, r6
	bl	free
	b	.L4
.L19:
	.align	2
.L18:
	.word	.LC0
	.word	.LC1
	.word	.LC2
	.word	.LC3
	.size	namespoof_init, .-namespoof_init
