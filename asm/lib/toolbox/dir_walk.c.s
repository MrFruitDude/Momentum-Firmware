@ Main firmware build of lib/toolbox/dir_walk.c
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
	.file	"dir_walk.c"
	.text
	.section	.text.dir_walk_alloc,"ax",%progbits
	.align	1
	.global	dir_walk_alloc
	.syntax unified
	.thumb
	.thumb_func
	.type	dir_walk_alloc, %function
dir_walk_alloc:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, lr}
	mov	r5, r0
	cbnz	r0, .L2
	mov	ip, #2
	.syntax unified
	sukima11:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L2:
	movs	r0, #36
	bl	malloc
	mov	r4, r0
	bl	furi_string_alloc
	str	r0, [r4, #4]
	mov	r0, r5
	bl	storage_file_alloc
	movs	r3, #0
	movs	r2, #1
	str	r0, [r4]
	strd	r3, r3, [r4, #28]
	str	r3, [r4, #8]
	strb	r2, [r4, #16]
	str	r3, [r4, #20]
	mov	r0, r4
	pop	{r3, r4, r5, pc}
	.size	dir_walk_alloc, .-dir_walk_alloc
	.section	.text.dir_walk_free,"ax",%progbits
	.align	1
	.global	dir_walk_free
	.syntax unified
	.thumb
	.thumb_func
	.type	dir_walk_free, %function
dir_walk_free:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, lr}
	mov	r4, r0
	cbnz	r0, .L4
	mov	ip, #2
	.syntax unified
	sukima48:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L4:
	ldr	r0, [r0]
	bl	storage_file_free
	ldr	r0, [r4, #4]
	bl	furi_string_free
	movs	r3, #0
	ldr	r0, [r4, #8]
	str	r3, [r4, #8]
.L5:
	cbnz	r0, .L6
	mov	r0, r4
	pop	{r3, r4, r5, lr}
	b	free
.L6:
	ldr	r5, [r0]
	bl	free
	mov	r0, r5
	b	.L5
	.size	dir_walk_free, .-dir_walk_free
	.section	.text.dir_walk_set_recursive,"ax",%progbits
	.align	1
	.global	dir_walk_set_recursive
	.syntax unified
	.thumb
	.thumb_func
	.type	dir_walk_set_recursive, %function
dir_walk_set_recursive:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, lr}
	cbnz	r0, .L8
	mov	ip, #2
	.syntax unified
	sukima87:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L8:
	strb	r1, [r0, #16]
	pop	{r3, pc}
	.size	dir_walk_set_recursive, .-dir_walk_set_recursive
	.section	.text.dir_walk_set_filter_cb,"ax",%progbits
	.align	1
	.global	dir_walk_set_filter_cb
	.syntax unified
	.thumb
	.thumb_func
	.type	dir_walk_set_filter_cb, %function
dir_walk_set_filter_cb:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, lr}
	cbnz	r0, .L10
	mov	ip, #2
	.syntax unified
	sukima106:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L10:
	strd	r1, r2, [r0, #20]
	pop	{r3, pc}
	.size	dir_walk_set_filter_cb, .-dir_walk_set_filter_cb
	.section	.text.dir_walk_set_recurse_filter,"ax",%progbits
	.align	1
	.global	dir_walk_set_recurse_filter
	.syntax unified
	.thumb
	.thumb_func
	.type	dir_walk_set_recurse_filter, %function
dir_walk_set_recurse_filter:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	strd	r1, r2, [r0, #28]
	bx	lr
	.size	dir_walk_set_recurse_filter, .-dir_walk_set_recurse_filter
	.section	.text.dir_walk_open,"ax",%progbits
	.align	1
	.global	dir_walk_open
	.syntax unified
	.thumb
	.thumb_func
	.type	dir_walk_open, %function
dir_walk_open:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, lr}
	mov	r5, r1
	mov	r4, r0
	cbnz	r0, .L13
	mov	ip, #2
	.syntax unified
	sukima138:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L13:
	ldr	r0, [r0, #4]
	bl	furi_string_set_str
	movs	r3, #0
	ldr	r0, [r4]
	str	r3, [r4, #12]
	mov	r1, r5
	pop	{r3, r4, r5, lr}
	b	storage_dir_open
	.size	dir_walk_open, .-dir_walk_open
	.section	.text.dir_walk_get_error,"ax",%progbits
	.align	1
	.global	dir_walk_get_error
	.syntax unified
	.thumb
	.thumb_func
	.type	dir_walk_get_error, %function
dir_walk_get_error:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, lr}
	cbnz	r0, .L15
	mov	ip, #2
	.syntax unified
	sukima163:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L15:
	pop	{r3, lr}
	ldr	r0, [r0]
	b	storage_file_get_error
	.size	dir_walk_get_error, .-dir_walk_get_error
	.section	.rodata.dir_walk_read.str1.1,"aMS",%progbits,1
.LC0:
	.ascii	"%s/%s\000"
.LC1:
	.ascii	"/%s\000"
	.section	.text.dir_walk_read,"ax",%progbits
	.align	1
	.global	dir_walk_read
	.syntax unified
	.thumb
	.thumb_func
	.type	dir_walk_read, %function
dir_walk_read:
	@ args = 0, pretend = 0, frame = 48
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, r8, r9, r10, fp, lr}
	mov	r9, r1
	sub	sp, sp, #52
	mov	r10, r2
	mov	r4, r0
	cbnz	r0, .L17
	mov	ip, #2
	.syntax unified
	sukima187:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L17:
	movs	r0, #254
	bl	malloc
	mov	r5, r0
.L44:
	movs	r3, #254
	mov	r2, r5
	mov	r1, sp
	ldr	r0, [r4]
	bl	storage_dir_read
	ldr	r0, [r4]
	bl	storage_file_get_error
	mov	r7, r0
	cmp	r0, #0
	bne	.L18
	ldr	r3, [r4, #12]
	adds	r3, r3, #1
	str	r3, [r4, #12]
	ldr	r3, [r4, #20]
	cmp	r3, #0
	bne	.L19
.L22:
	cmp	r9, #0
	bne	.L20
.L21:
	cmp	r10, #0
	bne	.L24
.L68:
	mov	r0, sp
	bl	file_info_is_dir
	cmp	r0, #0
	beq	.L37
	ldrb	r8, [r4, #16]	@ zero_extendqisi2
	cmp	r8, #0
	beq	.L37
.L26:
	ldr	r1, .L69
	ldr	r0, [r4, #4]
	mov	r2, r5
	bl	furi_string_cat_printf
	movs	r6, #0
.L32:
	ldr	r3, [r4, #32]
	cmp	r6, r3
	bcc	.L34
	ldr	r3, [r4, #12]
	ldr	r0, [r4]
	str	r3, [sp, #16]
	mov	fp, #0
	add	r1, sp, #20
	strd	fp, fp, [sp, #20]
	str	fp, [sp, #28]
	bl	storage_dir_tell
	add	r3, sp, #16
	ldm	r3, {r0, r1, r2, r3}
	add	r6, sp, #32
	stm	r6, {r0, r1, r2, r3}
	movs	r0, #20
	bl	malloc
	cmp	r0, #0
	bne	.L67
	bl	abort
.L19:
	ldr	r2, [r4, #24]
	mov	r1, sp
	mov	r0, r5
	blx	r3
	mov	r8, r0
	cmp	r0, #0
	bne	.L22
	mov	r0, sp
	bl	file_info_is_dir
	cmp	r0, #0
	beq	.L44
	ldrb	r3, [r4, #16]	@ zero_extendqisi2
	cmp	r3, #0
	beq	.L44
	b	.L26
.L20:
	ldr	r0, [r4, #4]
	bl	furi_string_get_cstr
	ldr	r1, .L69+4
	mov	r2, r0
	mov	r3, r5
	mov	r0, r9
	bl	furi_string_printf
	b	.L21
.L24:
	mov	r6, sp
	mov	r2, r10
	add	ip, sp, #16
.L28:
	mov	r3, r6
	ldmia	r3!, {r0, r1}
	cmp	r3, ip
	str	r0, [r2]	@ unaligned
	str	r1, [r2, #4]	@ unaligned
	mov	r6, r3
	add	r2, r2, #8
	bne	.L28
	b	.L68
.L34:
	ldr	r3, [r4, #28]
	ldr	r0, [r4, #4]
	ldr	r1, [r3, r6, lsl #2]
	bl	furi_string_equal_str
	cmp	r0, #0
	bne	.L33
	adds	r6, r6, #1
	b	.L32
.L67:
	ldr	r3, [r4, #8]
	str	r3, [r0]
	add	ip, r0, #4
	str	r0, [r4, #8]
	ldm	r6, {r0, r1, r2, r3}
	str	fp, [r4, #12]
	stm	ip, {r0, r1, r2, r3}
	ldr	r0, [r4]
	bl	storage_dir_close
	ldrd	r6, r0, [r4]
	bl	furi_string_get_cstr
	mov	r1, r0
	mov	r0, r6
	bl	storage_dir_open
	b	.L31
.L18:
	ldr	r0, [r4]
	bl	storage_file_get_error
	cmp	r0, #3
	bne	.L48
	ldr	r3, [r4, #8]
	movs	r2, #0
	mov	r1, r3
.L38:
	cmp	r1, #0
	bne	.L39
	cmp	r2, #0
	beq	.L49
	adds	r2, r3, #4
	add	r7, sp, #32
	add	ip, r3, #20
.L40:
	ldr	r0, [r2]	@ unaligned
	ldr	r1, [r2, #4]	@ unaligned
	mov	r6, r7
	stmia	r6!, {r0, r1}
	adds	r2, r2, #8
	cmp	r2, ip
	mov	r7, r6
	bne	.L40
	ldr	r2, [r3]
	str	r2, [r4, #8]
	mov	r0, r3
	movs	r6, #0
	bl	free
	ldr	r0, [r4]
	str	r6, [r4, #12]
	bl	storage_dir_close
	mov	r2, r6
	movs	r1, #47
	ldr	r0, [r4, #4]
	bl	furi_string_search_rchar
	adds	r2, r0, #1
	mov	r1, r0
	beq	.L41
	ldr	r0, [r4, #4]
	bl	furi_string_left
.L41:
	ldrd	r6, r0, [r4]
	bl	furi_string_get_cstr
	mov	r1, r0
	mov	r0, r6
	bl	storage_dir_open
	ldr	r0, [r4]
	add	r1, sp, #36
	bl	storage_dir_seek
	cbz	r0, .L42
	ldr	r3, [sp, #32]
	str	r3, [r4, #12]
	b	.L44
.L39:
	ldr	r1, [r1]
	adds	r2, r2, #1
	b	.L38
.L42:
	ldr	r3, [r4, #12]
	ldr	r2, [sp, #32]
	cmp	r2, r3
	beq	.L44
	ldr	r0, [r4]
	movs	r3, #254
	mov	r2, r5
	mov	r1, sp
	bl	storage_dir_read
	cbz	r0, .L48
	ldr	r3, [r4, #12]
	adds	r3, r3, #1
	str	r3, [r4, #12]
	b	.L42
.L48:
	movs	r7, #1
	b	.L37
.L49:
	movs	r7, #2
	b	.L37
.L33:
	movs	r1, #47
	ldr	r0, [r4, #4]
	movs	r2, #0
	bl	furi_string_search_rchar
	adds	r3, r0, #1
	mov	r1, r0
	beq	.L31
	ldr	r0, [r4, #4]
	bl	furi_string_left
.L31:
	cmp	r8, #0
	beq	.L44
.L37:
	mov	r0, r5
	bl	free
	mov	r0, r7
	add	sp, sp, #52
	@ sp needed
	pop	{r4, r5, r6, r7, r8, r9, r10, fp, pc}
.L70:
	.align	2
.L69:
	.word	.LC1
	.word	.LC0
	.size	dir_walk_read, .-dir_walk_read
	.section	.text.dir_walk_close,"ax",%progbits
	.align	1
	.global	dir_walk_close
	.syntax unified
	.thumb
	.thumb_func
	.type	dir_walk_close, %function
dir_walk_close:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, lr}
	mov	r4, r0
	cbnz	r0, .L72
	mov	ip, #2
	.syntax unified
	sukima509:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L72:
	ldr	r0, [r0]
	bl	storage_file_is_open
	cbz	r0, .L73
	ldr	r0, [r4]
	bl	storage_dir_close
.L73:
	movs	r3, #0
	ldr	r5, [r4, #8]
	str	r3, [r4, #8]
.L74:
	cbnz	r5, .L75
	ldr	r0, [r4, #4]
	bl	furi_string_reset
	str	r5, [r4, #12]
	pop	{r4, r5, r6, pc}
.L75:
	ldr	r6, [r5]
	mov	r0, r5
	bl	free
	mov	r5, r6
	b	.L74
	.size	dir_walk_close, .-dir_walk_close
