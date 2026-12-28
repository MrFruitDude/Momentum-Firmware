@ Main firmware build of lib/toolbox/stream/file_stream.c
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
	.file	"file_stream.c"
	.text
	.section	.text.file_stream_drop_cache,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	file_stream_drop_cache, %function
file_stream_drop_cache:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	movs	r3, #0
	push	{r4, lr}
	str	r3, [r0, #32]
	ldrd	r1, r3, [r0, #20]
	cmp	r3, r1
	mov	r4, r0
	bne	.L2
.L4:
	movs	r0, #1
.L3:
	pop	{r4, pc}
.L2:
	ldr	r0, [r0, #8]
	movs	r2, #1
	bl	storage_file_seek
	cmp	r0, #0
	beq	.L3
	ldr	r3, [r4, #20]
	str	r3, [r4, #24]
	b	.L4
	.size	file_stream_drop_cache, .-file_stream_drop_cache
	.section	.text.file_stream_is_cached,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	file_stream_is_cached, %function
file_stream_is_cached:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	ldr	r3, [r0, #24]
	cmp	r3, r1
	push	{r4, lr}
	mov	r4, r0
	bcs	.L9
.L11:
	movs	r0, #0
.L10:
	pop	{r4, pc}
.L9:
	ldr	r2, [r0, #32]
	subs	r3, r3, r1
	cmp	r3, r2
	bcs	.L11
	bl	furi_hal_sd_is_present
	cmp	r0, #0
	beq	.L11
	bl	furi_get_tick
	ldr	r3, [r4, #36]
	subs	r0, r0, r3
	cmp	r0, #49
	ite	hi
	movhi	r0, #0
	movls	r0, #1
	b	.L10
	.size	file_stream_is_cached, .-file_stream_is_cached
	.section	.text.file_stream_move,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	file_stream_move, %function
file_stream_move:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, lr}
	mov	r4, r0
	mov	r6, r1
	bl	file_stream_is_cached
	mov	r5, r0
	cbnz	r0, .L16
	mov	r0, r4
	bl	file_stream_drop_cache
	cbz	r0, .L19
	ldr	r0, [r4, #8]
	movs	r2, #1
	mov	r1, r6
	bl	storage_file_seek
	cbnz	r0, .L18
	strb	r5, [r4, #12]
.L19:
	mov	r0, r5
	pop	{r4, r5, r6, pc}
.L18:
	str	r6, [r4, #24]
.L16:
	str	r6, [r4, #20]
	movs	r5, #1
	b	.L19
	.size	file_stream_move, .-file_stream_move
	.section	.text.file_stream_read,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	file_stream_read, %function
file_stream_read:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, r6, r7, r8, r9, r10, fp, lr}
	ldrb	r5, [r0, #12]	@ zero_extendqisi2
	mov	r4, r0
	mov	r8, r1
	mov	r6, r2
	cmp	r5, #0
	bne	.L24
.L25:
	cmp	r6, r5
	bls	.L23
	b	.L33
.L26:
	mov	r0, r4
	bl	file_stream_is_cached
	cbz	r0, .L29
.L37:
	ldrd	r1, r2, [r4, #20]
	subs	r3, r6, r5
	subs	r7, r2, r1
	cmp	r7, r3
	it	cs
	movcs	r7, r3
	ldr	r3, [r4, #32]
	add	r1, r1, r3
	ldr	r3, [r4, #28]
	subs	r1, r1, r2
	add	r1, r1, r3
	add	r0, r8, r5
	mov	r2, r7
	bl	memcpy
	ldr	r3, [r4, #20]
	add	r3, r3, r7
	str	r3, [r4, #20]
	ldrb	r3, [r4, #12]	@ zero_extendqisi2
	add	r5, r5, r7
	cmp	r3, #0
	beq	.L25
.L30:
	cmp	r6, r5
	bls	.L23
	ldrd	r1, r3, [r4, #20]
	cmp	r1, r3
	bne	.L26
.L29:
	mov	r0, r4
	bl	file_stream_drop_cache
	cbnz	r0, .L27
.L23:
	mov	r0, r5
	pop	{r3, r4, r5, r6, r7, r8, r9, r10, fp, pc}
.L27:
	ldrd	r2, r3, [r4, #16]
	sub	fp, r2, r3
	subs	r3, r6, r5
	cmp	r3, fp
	bcc	.L56
.L33:
	mov	r0, r4
	bl	file_stream_drop_cache
	cmp	r0, #0
	beq	.L23
	subs	r2, r6, r5
	ldr	r0, [r4, #8]
	add	r1, r8, r5
	bl	storage_file_read
	ldr	r3, [r4, #20]
	add	r3, r3, r0
	mov	r6, r0
	strd	r3, r3, [r4, #20]
	ldr	r0, [r4, #8]
	bl	storage_file_get_error
	cmp	r0, #0
	bne	.L40
.L41:
	add	r5, r5, r6
	b	.L23
.L56:
	ldr	r3, [r4, #28]
	cbnz	r3, .L35
	bl	memmgr_heap_get_max_free_block
	cmp	r0, #4096
	bcc	.L33
	movw	r0, #511
	bl	malloc
	str	r0, [r4, #28]
.L35:
	ldr	r3, [r4, #20]
	cmp	fp, r9
	ubfx	r7, r3, #0, #9
	rsb	r7, r7, #512
	it	cs
	movcs	fp, r9
	cmp	r7, fp
	it	cs
	movcs	r7, fp
	bl	furi_get_tick
	ldr	r1, [r4, #28]
	str	r0, [r4, #36]
	mov	r2, r7
	ldr	r0, [r4, #8]
	bl	storage_file_read
	ldr	r3, [r4, #20]
	str	r0, [r4, #32]
	add	r3, r3, r0
	str	r3, [r4, #24]
	ldr	r0, [r4, #8]
	bl	storage_file_get_error
	cbz	r0, .L36
	strb	r10, [r4, #12]
.L36:
	ldr	r3, [r4, #32]
	cmp	r3, #0
	bne	.L37
	b	.L23
.L24:
	cmp	r2, #510
	mov	r5, #0
	bhi	.L25
	movw	r9, #511
	mov	r10, r5
	b	.L30
.L40:
	movs	r3, #0
	strb	r3, [r4, #12]
	b	.L41
	.size	file_stream_read, .-file_stream_read
	.section	.text.file_stream_is_tracked,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	file_stream_is_tracked, %function
file_stream_is_tracked:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	ldrb	r3, [r0, #12]	@ zero_extendqisi2
	push	{r4, lr}
	mov	r4, r0
	cbz	r3, .L59
	ldr	r0, [r0, #8]
	bl	storage_file_get_error
	cbz	r0, .L59
	ldr	r0, [r4, #8]
	bl	storage_file_tell
.L59:
	ldrb	r0, [r4, #12]	@ zero_extendqisi2
	pop	{r4, pc}
	.size	file_stream_is_tracked, .-file_stream_is_tracked
	.section	.text.file_stream_free,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	file_stream_free, %function
file_stream_free:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	mov	r4, r0
	ldr	r0, [r0, #8]
	bl	storage_file_free
	ldr	r0, [r4, #28]
	bl	free
	mov	r0, r4
	pop	{r4, lr}
	b	free
	.size	file_stream_free, .-file_stream_free
	.section	.text.file_stream_clean,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	file_stream_clean, %function
file_stream_clean:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	mov	r4, r0
	bl	file_stream_drop_cache
	cbz	r0, .L65
	movs	r1, #0
	ldr	r0, [r4, #8]
	strb	r1, [r4, #12]
	movs	r2, #1
	bl	storage_file_seek
	ldr	r0, [r4, #8]
	pop	{r4, lr}
	b	storage_file_truncate
.L65:
	pop	{r4, pc}
	.size	file_stream_clean, .-file_stream_clean
	.section	.text.file_stream_eof,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	file_stream_eof, %function
file_stream_eof:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	mov	r4, r0
	bl	file_stream_is_tracked
	cbnz	r0, .L71
	ldr	r0, [r4, #8]
	pop	{r4, lr}
	b	storage_file_eof
.L71:
	ldrd	r3, r0, [r4, #16]
	subs	r3, r0, r3
	rsbs	r0, r3, #0
	adcs	r0, r0, r3
	pop	{r4, pc}
	.size	file_stream_eof, .-file_stream_eof
	.section	.text.file_stream_tell,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	file_stream_tell, %function
file_stream_tell:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	mov	r4, r0
	bl	file_stream_is_tracked
	cbz	r0, .L73
	ldr	r0, [r4, #20]
.L72:
	pop	{r4, pc}
.L73:
	ldr	r0, [r4, #8]
	bl	storage_file_tell
	b	.L72
	.size	file_stream_tell, .-file_stream_tell
	.section	.text.file_stream_size,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	file_stream_size, %function
file_stream_size:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	mov	r4, r0
	bl	file_stream_is_tracked
	cbz	r0, .L76
	ldr	r0, [r4, #16]
.L75:
	pop	{r4, pc}
.L76:
	ldr	r0, [r4, #8]
	bl	storage_file_size
	b	.L75
	.size	file_stream_size, .-file_stream_size
	.section	.text.file_stream_seek,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	file_stream_seek, %function
file_stream_seek:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, r6, r7, lr}
	mov	r4, r1
	mov	r6, r2
	mov	r5, r0
	bl	file_stream_tell
	mov	r7, r0
	mov	r0, r5
	bl	file_stream_size
	cmp	r6, #1
	mov	r1, r0
	beq	.L79
	cmp	r6, #2
	beq	.L80
	cbnz	r6, .L81
	adds	r4, r4, r7
.L86:
	bpl	.L82
.L81:
	movs	r1, #0
	b	.L87
.L79:
	cmp	r4, #0
	blt	.L81
.L82:
	subs	r3, r4, r1
	cmp	r3, #0
	ble	.L83
.L87:
	mov	r0, r5
	bl	file_stream_move
	movs	r0, #0
	pop	{r3, r4, r5, r6, r7, pc}
.L80:
	adds	r4, r4, r0
	b	.L86
.L83:
	mov	r1, r4
	mov	r0, r5
	pop	{r3, r4, r5, r6, r7, lr}
	b	file_stream_move
	.size	file_stream_seek, .-file_stream_seek
	.section	.text.file_stream_write,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	file_stream_write, %function
file_stream_write:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, lr}
	mov	r4, r0
	mov	r5, r1
	mov	r6, r2
	bl	file_stream_drop_cache
	cbz	r0, .L89
	movs	r3, #0
	ldr	r0, [r4, #8]
	strb	r3, [r4, #12]
	mov	r2, r6
	mov	r1, r5
	pop	{r4, r5, r6, lr}
	b	storage_file_write
.L89:
	pop	{r4, r5, r6, pc}
	.size	file_stream_write, .-file_stream_write
	.section	.text.file_stream_alloc,"ax",%progbits
	.align	1
	.global	file_stream_alloc
	.syntax unified
	.thumb
	.thumb_func
	.type	file_stream_alloc, %function
file_stream_alloc:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, lr}
	mov	r5, r0
	cbnz	r0, .L91
	mov	ip, #2
	.syntax unified
	sukima548:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L91:
	movs	r0, #40
	bl	malloc
	mov	r4, r0
	mov	r0, r5
	bl	storage_file_alloc
	movs	r3, #0
	strd	r3, r3, [r4, #20]
	str	r3, [r4, #28]
	strb	r3, [r4, #12]
	str	r3, [r4, #32]
	ldr	r3, .L92
	str	r3, [r4]
	strd	r5, r0, [r4, #4]
	mov	r0, r4
	pop	{r3, r4, r5, pc}
.L93:
	.align	2
.L92:
	.word	file_stream_vtable
	.size	file_stream_alloc, .-file_stream_alloc
	.section	.text.file_stream_open,"ax",%progbits
	.align	1
	.global	file_stream_open
	.syntax unified
	.thumb
	.thumb_func
	.type	file_stream_open, %function
file_stream_open:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, r8, lr}
	mov	r8, r1
	mov	r7, r2
	mov	r6, r3
	mov	r4, r0
	cbnz	r0, .L95
.L106:
	mov	ip, #2
	.syntax unified
	sukima593:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L95:
	ldr	r2, [r0]
	ldr	r3, .L107
	cmp	r2, r3
	bne	.L106
	movs	r5, #0
	strd	r5, r5, [r0, #20]
	strb	r5, [r0, #12]
	str	r5, [r0, #32]
	ldr	r0, [r0, #28]
	bl	free
	str	r5, [r4, #28]
	ldr	r0, [r4, #8]
	mov	r3, r6
	mov	r2, r7
	mov	r1, r8
	bl	storage_file_open
	mov	r5, r0
	cbz	r0, .L97
	lsls	r3, r7, #31
	bpl	.L97
	cmp	r6, #1
	bne	.L97
	ldr	r0, [r4, #8]
	bl	storage_file_size
	mov	r7, r0
	str	r0, [r4, #16]
	ldr	r0, [r4, #8]
	mov	r6, r1
	bl	storage_file_tell
	cmp	r7, #-2147483648
	sbcs	r6, r6, #0
	strd	r0, r0, [r4, #20]
	ite	cc
	movcc	r3, #1
	movcs	r3, #0
	strb	r3, [r4, #12]
.L97:
	mov	r0, r5
	pop	{r4, r5, r6, r7, r8, pc}
.L108:
	.align	2
.L107:
	.word	file_stream_vtable
	.size	file_stream_open, .-file_stream_open
	.section	.rodata.file_stream_delete_and_insert.str1.1,"aMS",%progbits,1
.LC0:
	.ascii	".pad\000"
.LC1:
	.ascii	".scratch\000"
.LC2:
	.ascii	"/ext\000"
.LC3:
	.ascii	"/ext/%s.pad\000"
	.section	.text.file_stream_delete_and_insert,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	file_stream_delete_and_insert, %function
file_stream_delete_and_insert:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r2, r4, r5, r6, r7, r8, r9, r10, fp, lr}
	mov	r4, r0
	ldr	r0, [r0, #4]
	mov	r7, r1
	mov	r10, r2
	mov	fp, r3
	bl	file_stream_alloc
	mov	r5, r0
	bl	furi_string_alloc
	movs	r3, #255
	strd	r0, r3, [sp]
	ldr	r2, .L131
	ldr	r3, .L131+4
	ldr	r1, .L131+8
	mov	r6, r0
	ldr	r0, [r4, #4]
	bl	storage_get_next_filename
	mov	r0, r6
	bl	furi_string_get_cstr
	mov	r1, r0
	ldr	r0, .L131+12
	bl	furi_string_alloc_printf
	mov	r8, r0
	mov	r0, r6
	bl	furi_string_free
	mov	r0, r8
	bl	furi_string_get_cstr
	movs	r3, #8
	mov	r1, r0
	movs	r2, #3
	mov	r0, r5
	bl	file_stream_open
	cbnz	r0, .L110
.L112:
	movs	r6, #0
.L111:
	mov	r0, r5
	bl	stream_free
	mov	r0, r8
	ldr	r4, [r4, #4]
	bl	furi_string_get_cstr
	mov	r1, r0
	mov	r0, r4
	bl	storage_common_remove
	mov	r0, r8
	bl	furi_string_free
	mov	r0, r6
	add	sp, sp, #12
	@ sp needed
	pop	{r4, r5, r6, r7, r8, r9, r10, fp, pc}
.L110:
	mov	r0, r4
	bl	stream_tell
	mov	r9, r0
	mov	r0, r4
	bl	stream_size
	mov	r6, r0
	mov	r0, r4
	bl	stream_rewind
	cmp	r0, #0
	beq	.L112
	mov	r2, r9
	mov	r1, r5
	mov	r0, r4
	bl	stream_copy
	cmp	r0, r9
	bne	.L112
	cmp	r10, #0
	bne	.L113
.L115:
	sub	r6, r6, r9
	cmp	r7, r6
	mov	r0, r5
	it	cs
	movcs	r7, r6
	bl	stream_tell
	movs	r2, #0
	mov	r9, r0
	mov	r1, r7
	mov	r0, r4
	bl	stream_seek
	cmp	r0, #0
	beq	.L112
	subs	r6, r6, r7
	mov	r2, r6
	mov	r1, r5
	mov	r0, r4
	bl	stream_copy
	cmp	r0, r6
	bne	.L112
	mov	r0, r5
	bl	stream_size
	mov	r6, r0
	mov	r0, r4
	bl	stream_rewind
	cmp	r0, #0
	beq	.L112
	mov	r0, r5
	bl	stream_rewind
	cmp	r0, #0
	beq	.L112
	mov	r2, r6
	mov	r1, r4
	mov	r0, r5
	bl	stream_copy
	cmp	r0, r6
	bne	.L112
	mov	r0, r4
	bl	file_stream_drop_cache
	cmp	r0, #0
	beq	.L112
	movs	r3, #0
	ldr	r0, [r4, #8]
	strb	r3, [r4, #12]
	bl	storage_file_truncate
	cmp	r0, #0
	beq	.L112
	movs	r2, #1
	mov	r1, r9
	mov	r0, r4
	bl	stream_seek
	mov	r6, r0
	b	.L111
.L113:
	mov	r1, fp
	mov	r0, r5
	blx	r10
	cmp	r0, #0
	bne	.L115
	b	.L112
.L132:
	.align	2
.L131:
	.word	.LC1
	.word	.LC0
	.word	.LC2
	.word	.LC3
	.size	file_stream_delete_and_insert, .-file_stream_delete_and_insert
	.section	.text.file_stream_close,"ax",%progbits
	.align	1
	.global	file_stream_close
	.syntax unified
	.thumb
	.thumb_func
	.type	file_stream_close, %function
file_stream_close:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, lr}
	mov	r4, r0
	cbnz	r0, .L134
.L136:
	mov	ip, #2
	.syntax unified
	sukima844:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L134:
	ldr	r2, [r0]
	ldr	r3, .L137
	cmp	r2, r3
	bne	.L136
	movs	r5, #0
	strd	r5, r5, [r0, #20]
	strb	r5, [r0, #12]
	str	r5, [r0, #32]
	ldr	r0, [r0, #28]
	bl	free
	ldr	r0, [r4, #8]
	str	r5, [r4, #28]
	pop	{r3, r4, r5, lr}
	b	storage_file_close
.L138:
	.align	2
.L137:
	.word	file_stream_vtable
	.size	file_stream_close, .-file_stream_close
	.section	.text.file_stream_get_error,"ax",%progbits
	.align	1
	.global	file_stream_get_error
	.syntax unified
	.thumb
	.thumb_func
	.type	file_stream_get_error, %function
file_stream_get_error:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, lr}
	cbnz	r0, .L140
.L142:
	mov	ip, #2
	.syntax unified
	sukima883:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L140:
	ldr	r2, [r0]
	ldr	r3, .L143
	cmp	r2, r3
	bne	.L142
	pop	{r3, lr}
	ldr	r0, [r0, #8]
	b	storage_file_get_error
.L144:
	.align	2
.L143:
	.word	file_stream_vtable
	.size	file_stream_get_error, .-file_stream_get_error
	.global	file_stream_vtable
	.section	.rodata.file_stream_vtable,"a"
	.align	2
	.type	file_stream_vtable, %object
	.size	file_stream_vtable, 36
file_stream_vtable:
	.word	file_stream_free
	.word	file_stream_eof
	.word	file_stream_clean
	.word	file_stream_seek
	.word	file_stream_tell
	.word	file_stream_size
	.word	file_stream_write
	.word	file_stream_read
	.word	file_stream_delete_and_insert
