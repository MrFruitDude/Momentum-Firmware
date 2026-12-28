@ Main firmware build of lib/toolbox/path.c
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
	.file	"path.c"
	.text
	.section	.rodata.path_cleanup.str1.1,"aMS",%progbits,1
.LC0:
	.ascii	"  \012\015\011\000"
.LC1:
	.ascii	"/\000"
	.section	.text.path_cleanup,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	path_cleanup, %function
path_cleanup:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, lr}
	ldr	r1, .L4
	ldr	r5, .L4+4
	mov	r4, r0
	bl	furi_string_trim
.L2:
	mov	r1, r5
	mov	r0, r4
	bl	furi_string_end_with_str
	cbnz	r0, .L3
	pop	{r3, r4, r5, pc}
.L3:
	mov	r0, r4
	bl	furi_string_size
	subs	r1, r0, #1
	mov	r0, r4
	bl	furi_string_left
	b	.L2
.L5:
	.align	2
.L4:
	.word	.LC0
	.word	.LC1
	.size	path_cleanup, .-path_cleanup
	.section	.text.path_extract_filename_no_ext,"ax",%progbits
	.align	1
	.global	path_extract_filename_no_ext
	.syntax unified
	.thumb
	.thumb_func
	.type	path_extract_filename_no_ext, %function
path_extract_filename_no_ext:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, lr}
	mov	r4, r1
	mov	r1, r0
	cbnz	r0, .L7
.L12:
	mov	ip, #2
	.syntax unified
	sukima53:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L7:
	cmp	r4, #0
	beq	.L12
	mov	r0, r4
	bl	furi_string_set_str
	movs	r2, #0
	movs	r1, #47
	mov	r0, r4
	bl	furi_string_search_rchar
	movs	r2, #0
	mov	r5, r0
	movs	r1, #46
	mov	r0, r4
	bl	furi_string_search_rchar
	adds	r2, r5, #1
	ite	ne
	addne	r5, r5, #1
	moveq	r5, #0
	adds	r3, r0, #1
	bne	.L10
	mov	r0, r4
	bl	furi_string_size
.L10:
	subs	r2, r0, r5
	mov	r1, r5
	mov	r0, r4
	pop	{r3, r4, r5, lr}
	b	furi_string_mid
	.size	path_extract_filename_no_ext, .-path_extract_filename_no_ext
	.section	.text.path_extract_filename,"ax",%progbits
	.align	1
	.global	path_extract_filename
	.syntax unified
	.thumb
	.thumb_func
	.type	path_extract_filename, %function
path_extract_filename:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, r6, r7, lr}
	mov	r5, r1
	mov	r7, r2
	mov	r6, r0
	cbnz	r0, .L14
.L26:
	mov	ip, #2
	.syntax unified
	sukima104:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L14:
	cmp	r1, #0
	beq	.L26
	movs	r2, #0
	movs	r1, #47
	bl	furi_string_search_rchar
	cbz	r0, .L16
	adds	r4, r0, #1
	mov	r0, r6
	bl	furi_string_size
	mov	r2, r4
	subs	r3, r0, r4
	mov	r1, r6
	mov	r0, r5
	bl	furi_string_set_n
.L16:
	cbz	r7, .L13
	movs	r1, #46
	movs	r2, #0
	mov	r0, r5
	bl	furi_string_search_rchar
	mov	r1, r0
	cbz	r0, .L13
	mov	r0, r5
	pop	{r3, r4, r5, r6, r7, lr}
	b	furi_string_left
.L13:
	pop	{r3, r4, r5, r6, r7, pc}
	.size	path_extract_filename, .-path_extract_filename
	.section	.text.path_extract_ext_str,"ax",%progbits
	.align	1
	.global	path_extract_ext_str
	.syntax unified
	.thumb
	.thumb_func
	.type	path_extract_ext_str, %function
path_extract_ext_str:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, lr}
	movs	r2, #0
	mov	r6, r1
	movs	r1, #46
	mov	r5, r0
	bl	furi_string_search_rchar
	movs	r2, #0
	mov	r4, r0
	movs	r1, #47
	mov	r0, r5
	bl	furi_string_search_rchar
	adds	r3, r4, #1
	beq	.L28
	cmp	r4, r0
	bls	.L28
	mov	r0, r5
	bl	furi_string_size
	mov	r2, r4
	subs	r3, r0, r4
	mov	r1, r5
	mov	r0, r6
	pop	{r4, r5, r6, lr}
	b	furi_string_set_n
.L28:
	mov	r0, r6
	pop	{r4, r5, r6, lr}
	b	furi_string_reset
	.size	path_extract_ext_str, .-path_extract_ext_str
	.section	.text.path_extract_extension,"ax",%progbits
	.align	1
	.global	path_extract_extension
	.syntax unified
	.thumb
	.thumb_func
	.type	path_extract_extension, %function
path_extract_extension:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, r6, r7, lr}
	mov	r6, r1
	mov	r7, r2
	mov	r5, r0
	cbnz	r0, .L33
.L41:
	mov	ip, #2
	.syntax unified
	sukima206:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L33:
	cmp	r1, #0
	beq	.L41
	cmp	r2, #0
	beq	.L41
	movs	r2, #0
	movs	r1, #46
	bl	furi_string_search_rchar
	movs	r2, #0
	mov	r4, r0
	movs	r1, #47
	mov	r0, r5
	bl	furi_string_search_rchar
	adds	r3, r4, #1
	beq	.L32
	cmp	r4, r0
	bls	.L32
	mov	r0, r5
	bl	furi_string_get_cstr
	mov	r2, r7
	adds	r1, r0, r4
	mov	r0, r6
	pop	{r3, r4, r5, r6, r7, lr}
	b	strlcpy
.L32:
	pop	{r3, r4, r5, r6, r7, pc}
	.size	path_extract_extension, .-path_extract_extension
	.section	.text.path_extract_basename,"ax",%progbits
	.align	1
	.global	path_extract_basename
	.syntax unified
	.thumb
	.thumb_func
	.type	path_extract_basename, %function
path_extract_basename:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	mov	r4, r1
	mov	r1, r0
	cbnz	r0, .L43
.L46:
	mov	ip, #2
	.syntax unified
	sukima260:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L43:
	cmp	r4, #0
	beq	.L46
	mov	r0, r4
	bl	furi_string_set_str
	mov	r0, r4
	bl	path_cleanup
	movs	r2, #0
	movs	r1, #47
	mov	r0, r4
	bl	furi_string_search_rchar
	adds	r3, r0, #1
	beq	.L42
	adds	r1, r0, #1
	mov	r0, r4
	pop	{r4, lr}
	b	furi_string_right
.L42:
	pop	{r4, pc}
	.size	path_extract_basename, .-path_extract_basename
	.section	.text.path_extract_dirname,"ax",%progbits
	.align	1
	.global	path_extract_dirname
	.syntax unified
	.thumb
	.thumb_func
	.type	path_extract_dirname, %function
path_extract_dirname:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	mov	r4, r1
	mov	r1, r0
	cbnz	r0, .L48
.L51:
	mov	ip, #2
	.syntax unified
	sukima304:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L48:
	cmp	r4, #0
	beq	.L51
	mov	r0, r4
	bl	furi_string_set_str
	mov	r0, r4
	bl	path_cleanup
	movs	r1, #47
	movs	r2, #0
	mov	r0, r4
	bl	furi_string_search_rchar
	adds	r3, r0, #1
	mov	r1, r0
	beq	.L47
	mov	r0, r4
	pop	{r4, lr}
	b	furi_string_left
.L47:
	pop	{r4, pc}
	.size	path_extract_dirname, .-path_extract_dirname
	.section	.rodata.path_append.str1.1,"aMS",%progbits,1
.LC2:
	.ascii	"/%s\000"
	.section	.text.path_append,"ax",%progbits
	.align	1
	.global	path_append
	.syntax unified
	.thumb
	.thumb_func
	.type	path_append, %function
path_append:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, lr}
	mov	r4, r1
	mov	r5, r0
	cbnz	r0, .L53
.L55:
	mov	ip, #2
	.syntax unified
	sukima347:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L53:
	cmp	r1, #0
	beq	.L55
	bl	path_cleanup
	mov	r0, r4
	bl	furi_string_alloc_set_str
	ldr	r1, .L56
	mov	r4, r0
	bl	furi_string_trim
	ldr	r1, .L56+4
	mov	r0, r4
	bl	furi_string_trim
	mov	r0, r4
	bl	furi_string_get_cstr
	ldr	r1, .L56+8
	mov	r2, r0
	mov	r0, r5
	bl	furi_string_cat_printf
	mov	r0, r4
	pop	{r3, r4, r5, lr}
	b	furi_string_free
.L57:
	.align	2
.L56:
	.word	.LC0
	.word	.LC1
	.word	.LC2
	.size	path_append, .-path_append
	.section	.text.path_concat,"ax",%progbits
	.align	1
	.global	path_concat
	.syntax unified
	.thumb
	.thumb_func
	.type	path_concat, %function
path_concat:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, lr}
	mov	r5, r1
	mov	r4, r2
	mov	r1, r0
	cbnz	r0, .L59
.L63:
	mov	ip, #2
	.syntax unified
	sukima398:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L59:
	cmp	r5, #0
	beq	.L63
	cmp	r2, #0
	beq	.L63
	mov	r0, r2
	bl	furi_string_set_str
	mov	r1, r5
	mov	r0, r4
	pop	{r3, r4, r5, lr}
	b	path_append
	.size	path_concat, .-path_concat
	.section	.rodata.path_contains_only_ascii.str1.1,"aMS",%progbits,1
.LC3:
	.ascii	"\\<>*|\":?\000"
	.section	.text.path_contains_only_ascii,"ax",%progbits
	.align	1
	.global	path_contains_only_ascii
	.syntax unified
	.thumb
	.thumb_func
	.type	path_contains_only_ascii, %function
path_contains_only_ascii:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, lr}
	mov	r4, r0
	cbz	r0, .L71
	movs	r1, #47
	bl	strrchr
	cbz	r0, .L66
	adds	r4, r0, #1
.L66:
	ldr	r6, .L75
	subs	r4, r4, #1
.L67:
	ldrb	r5, [r4, #1]!	@ zero_extendqisi2
	cbnz	r5, .L68
	movs	r0, #1
.L65:
	pop	{r4, r5, r6, pc}
.L68:
	mov	r1, r5
	mov	r0, r6
	subs	r5, r5, #32
	bl	strchr
	cmp	r5, #94
	bhi	.L71
	cmp	r0, #0
	beq	.L67
.L71:
	movs	r0, #0
	b	.L65
.L76:
	.align	2
.L75:
	.word	.LC3
	.size	path_contains_only_ascii, .-path_contains_only_ascii
