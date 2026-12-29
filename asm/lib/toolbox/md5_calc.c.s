@ Main firmware build of lib/toolbox/md5_calc.c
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
	.file	"md5_calc.c"
	.text
	.section	.text.md5_calc_file_ex,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	md5_calc_file_ex, %function
md5_calc_file_ex:
	@ args = 8, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, r6, r7, r8, r9, r10, fp, lr}
	mov	r5, r3
	movs	r3, #1
	mov	r10, r2
	mov	r2, r3
	ldr	fp, [sp, #40]
	mov	r4, r0
	bl	storage_file_open
	mov	r7, r0
	cbnz	r0, .L2
	cbz	r5, .L4
	mov	r0, r4
	bl	storage_file_get_error
	strb	r0, [r5]
.L4:
	mov	r0, r7
	pop	{r3, r4, r5, r6, r7, r8, r9, r10, fp, pc}
.L2:
	mov	r0, #2048
	bl	malloc
	mov	r8, r0
	movs	r0, #88
	bl	malloc
	mov	r6, r0
	bl	mbedtls_md5_init
	mov	r0, r6
	bl	mbedtls_md5_starts
.L10:
	cmp	fp, #0
	bne	.L5
.L8:
	mov	r2, #2048
	mov	r1, r8
	mov	r0, r4
	bl	storage_file_read
	mov	r9, r0
	mov	r0, r4
	bl	storage_file_get_error
	cbz	r0, .L21
.L6:
	movs	r7, #0
.L9:
	mov	r1, r10
	mov	r0, r6
	bl	mbedtls_md5_finish
	mov	r0, r6
	bl	free
	mov	r0, r8
	bl	free
	cbz	r5, .L11
	mov	r0, r4
	bl	storage_file_get_error
	strb	r0, [r5]
.L11:
	mov	r0, r4
	bl	storage_file_close
	b	.L4
.L5:
	ldr	r0, [sp, #44]
	blx	fp
	cmp	r0, #0
	beq	.L8
	b	.L6
.L21:
	cmp	r9, #0
	beq	.L9
	mov	r2, r9
	mov	r1, r8
	mov	r0, r6
	bl	mbedtls_md5_update
	b	.L10
	.size	md5_calc_file_ex, .-md5_calc_file_ex
	.section	.text.md5_calc_file,"ax",%progbits
	.align	1
	.global	md5_calc_file
	.syntax unified
	.thumb
	.thumb_func
	.type	md5_calc_file, %function
md5_calc_file:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r4, lr}
	movs	r4, #0
	strd	r4, r4, [sp]
	bl	md5_calc_file_ex
	add	sp, sp, #8
	@ sp needed
	pop	{r4, pc}
	.size	md5_calc_file, .-md5_calc_file
	.section	.rodata.md5_string_calc_file_ex.str1.1,"aMS",%progbits,1
.LC0:
	.ascii	"\000"
.LC1:
	.ascii	"%02x\000"
	.section	.text.md5_string_calc_file_ex,"ax",%progbits
	.align	1
	.global	md5_string_calc_file_ex
	.syntax unified
	.thumb
	.thumb_func
	.type	md5_string_calc_file_ex, %function
md5_string_calc_file_ex:
	@ args = 8, pretend = 0, frame = 16
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, r8, lr}
	sub	sp, sp, #24
	mov	r6, r2
	ldr	r2, [sp, #52]
	str	r2, [sp, #4]
	ldr	r2, [sp, #48]
	str	r2, [sp]
	add	r2, sp, #8
	bl	md5_calc_file_ex
	mov	r5, r0
	cbz	r0, .L24
	ldr	r1, .L30
	ldr	r8, .L30+4
	mov	r0, r6
	bl	furi_string_set_str
	add	r4, sp, #8
	movs	r7, #0
.L25:
	ldrb	r2, [r4], #1	@ zero_extendqisi2
	mov	r1, r8
	mov	r0, r6
	adds	r7, r7, #1
	bl	furi_string_cat_printf
	cmp	r7, #16
	bne	.L25
.L24:
	mov	r0, r5
	add	sp, sp, #24
	@ sp needed
	pop	{r4, r5, r6, r7, r8, pc}
.L31:
	.align	2
.L30:
	.word	.LC0
	.word	.LC1
	.size	md5_string_calc_file_ex, .-md5_string_calc_file_ex
	.section	.text.md5_string_calc_file,"ax",%progbits
	.align	1
	.global	md5_string_calc_file
	.syntax unified
	.thumb
	.thumb_func
	.type	md5_string_calc_file, %function
md5_string_calc_file:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r4, lr}
	movs	r4, #0
	strd	r4, r4, [sp]
	bl	md5_string_calc_file_ex
	add	sp, sp, #8
	@ sp needed
	pop	{r4, pc}
	.size	md5_string_calc_file, .-md5_string_calc_file
