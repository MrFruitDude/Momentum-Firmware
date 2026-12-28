@ Main firmware build of applications/services/gui/modules/validators.c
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
	.file	"validators.c"
	.text
	.section	.rodata.validator_is_file_callback.str1.1,"aMS",%progbits,1
.LC0:
	.ascii	"%s/%s%s\000"
.LC1:
	.ascii	"storage\000"
.LC2:
	.ascii	"This name\012exists!\012Choose\012another one.\000"
	.section	.text.validator_is_file_callback,"ax",%progbits
	.align	1
	.global	validator_is_file_callback
	.syntax unified
	.thumb
	.thumb_func
	.type	validator_is_file_callback, %function
validator_is_file_callback:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, lr}
	mov	r5, r0
	mov	r6, r1
	mov	r4, r2
	cbnz	r2, .L2
	mov	ip, #2
	.syntax unified
	sukima13:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L2:
	ldr	r0, [r2, #8]
	cbz	r0, .L3
	mov	r1, r5
	bl	strcmp
	cbz	r0, .L6
.L3:
	ldr	r3, [r4, #4]
	ldr	r1, [r4]
	ldr	r0, .L10
	mov	r2, r5
	bl	furi_string_alloc_printf
	mov	r4, r0
	ldr	r0, .L10+4
	bl	furi_record_open
	mov	r5, r0
	mov	r0, r4
	bl	furi_string_get_cstr
	movs	r2, #0
	mov	r1, r0
	mov	r0, r5
	bl	storage_common_stat
	cmp	r0, #0
	ite	ne
	movne	r5, #1
	moveq	r5, #0
	bne	.L5
	ldr	r1, .L10+8
	mov	r0, r6
	bl	furi_string_printf
.L5:
	mov	r0, r4
	bl	furi_string_free
	ldr	r0, .L10+4
	bl	furi_record_close
.L4:
	mov	r0, r5
	pop	{r4, r5, r6, pc}
.L6:
	movs	r5, #1
	b	.L4
.L11:
	.align	2
.L10:
	.word	.LC0
	.word	.LC1
	.word	.LC2
	.size	validator_is_file_callback, .-validator_is_file_callback
	.section	.text.validator_is_file_alloc_init,"ax",%progbits
	.align	1
	.global	validator_is_file_alloc_init
	.syntax unified
	.thumb
	.thumb_func
	.type	validator_is_file_alloc_init, %function
validator_is_file_alloc_init:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, r6, r7, lr}
	mov	r7, r0
	movs	r0, #12
	mov	r6, r1
	mov	r5, r2
	bl	malloc
	mov	r4, r0
	mov	r0, r7
	bl	strdup
	strd	r0, r6, [r4]
	cbz	r5, .L12
	mov	r0, r5
	bl	strdup
	str	r0, [r4, #8]
.L12:
	mov	r0, r4
	pop	{r3, r4, r5, r6, r7, pc}
	.size	validator_is_file_alloc_init, .-validator_is_file_alloc_init
	.section	.text.validator_is_file_free,"ax",%progbits
	.align	1
	.global	validator_is_file_free
	.syntax unified
	.thumb
	.thumb_func
	.type	validator_is_file_free, %function
validator_is_file_free:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	mov	r4, r0
	cbnz	r0, .L18
	mov	ip, #2
	.syntax unified
	sukima122:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L18:
	ldr	r0, [r0]
	bl	free
	ldr	r0, [r4, #8]
	bl	free
	mov	r0, r4
	pop	{r4, lr}
	b	free
	.size	validator_is_file_free, .-validator_is_file_free
