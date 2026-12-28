@ Main firmware build of lib/toolbox/stream/buffered_file_stream.c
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
	.file	"buffered_file_stream.c"
	.text
	.section	.text.buffered_file_stream_flush,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	buffered_file_stream_flush, %function
buffered_file_stream_flush:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, lr}
	mov	r4, r0
	ldr	r0, [r0, #8]
	bl	stream_cache_size
	mov	r5, r0
	ldr	r0, [r4, #8]
	bl	stream_cache_pos
	mov	r6, r0
	ldrd	r1, r0, [r4, #4]
	bl	stream_cache_flush
	cbz	r0, .L2
	subs	r1, r5, r6
	cmp	r1, #0
	ble	.L2
	ldr	r0, [r4, #4]
	movs	r2, #0
	rsbs	r1, r1, #0
	bl	stream_seek
.L2:
	movs	r3, #0
	strb	r3, [r4, #12]
	pop	{r4, r5, r6, pc}
	.size	buffered_file_stream_flush, .-buffered_file_stream_flush
	.section	.text.buffered_file_stream_unread,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	buffered_file_stream_unread, %function
buffered_file_stream_unread:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, lr}
	mov	r4, r0
	ldr	r0, [r0, #8]
	bl	stream_cache_size
	mov	r5, r0
	cbz	r0, .L9
	ldr	r0, [r4, #8]
	bl	stream_cache_pos
	cmp	r5, r0
	bls	.L10
	subs	r1, r0, r5
	movs	r2, #0
	ldr	r0, [r4, #4]
	bl	stream_seek
	mov	r5, r0
.L8:
	ldr	r0, [r4, #8]
	bl	stream_cache_drop
.L7:
	mov	r0, r5
	pop	{r3, r4, r5, pc}
.L10:
	movs	r5, #1
	b	.L8
.L9:
	movs	r5, #1
	b	.L7
	.size	buffered_file_stream_unread, .-buffered_file_stream_unread
	.section	.text.buffered_file_stream_delete_and_insert,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	buffered_file_stream_delete_and_insert, %function
buffered_file_stream_delete_and_insert:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, r8, lr}
	mov	r8, r3
	ldrb	r3, [r0, #12]	@ zero_extendqisi2
	mov	r5, r0
	mov	r6, r1
	mov	r7, r2
	cbz	r3, .L12
	bl	buffered_file_stream_flush
.L15:
	eor	r4, r0, #1
	uxtb	r4, r4
	cbnz	r4, .L14
	ldr	r0, [r5, #4]
	mov	r3, r8
	mov	r2, r7
	mov	r1, r6
	pop	{r4, r5, r6, r7, r8, lr}
	b	stream_delete_and_insert
.L12:
	bl	buffered_file_stream_unread
	b	.L15
.L14:
	movs	r0, #0
	pop	{r4, r5, r6, r7, r8, pc}
	.size	buffered_file_stream_delete_and_insert, .-buffered_file_stream_delete_and_insert
	.section	.text.buffered_file_stream_read,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	buffered_file_stream_read, %function
buffered_file_stream_read:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, r6, r7, lr}
	mov	r5, r0
	mov	r7, r1
	mov	r6, r2
	cbz	r2, .L17
	mov	r4, r2
.L22:
	subs	r1, r6, r4
	mov	r2, r4
	ldr	r0, [r5, #8]
	add	r1, r1, r7
	bl	stream_cache_read
	subs	r4, r4, r0
	bne	.L18
.L17:
	movs	r4, #0
.L19:
	subs	r0, r6, r4
	pop	{r3, r4, r5, r6, r7, pc}
.L18:
	ldrb	r3, [r5, #12]	@ zero_extendqisi2
	cbnz	r3, .L20
.L23:
	ldrd	r1, r0, [r5, #4]
	bl	stream_cache_fill
	cmp	r0, #0
	bne	.L22
	b	.L19
.L20:
	mov	r0, r5
	bl	buffered_file_stream_flush
	cmp	r0, #0
	bne	.L23
	b	.L19
	.size	buffered_file_stream_read, .-buffered_file_stream_read
	.section	.text.buffered_file_stream_write,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	buffered_file_stream_write, %function
buffered_file_stream_write:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, r6, r7, r8, r9, lr}
	ldrb	r3, [r0, #12]	@ zero_extendqisi2
	mov	r5, r0
	mov	r7, r1
	mov	r6, r2
	cbnz	r3, .L31
	bl	buffered_file_stream_unread
	cbnz	r0, .L31
	mov	r4, r6
.L32:
	subs	r0, r6, r4
	pop	{r3, r4, r5, r6, r7, r8, r9, pc}
.L33:
	ldrd	r1, r0, [r5, #4]
	strb	r8, [r5, #12]
	bl	stream_cache_flush
	cbnz	r0, .L34
	b	.L32
.L31:
	cbz	r6, .L35
	mov	r4, r6
	mov	r9, #1
	mov	r8, #0
.L34:
	subs	r1, r6, r4
	mov	r2, r4
	ldr	r0, [r5, #8]
	strb	r9, [r5, #12]
	add	r1, r1, r7
	bl	stream_cache_write
	subs	r4, r4, r0
	bne	.L33
.L35:
	movs	r4, #0
	b	.L32
	.size	buffered_file_stream_write, .-buffered_file_stream_write
	.section	.text.buffered_file_stream_size,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	buffered_file_stream_size, %function
buffered_file_stream_size:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, r6, r7, lr}
	mov	r4, r0
	ldr	r0, [r0, #4]
	bl	stream_size
	ldrb	r3, [r4, #12]	@ zero_extendqisi2
	mov	r5, r0
	cbz	r3, .L38
	ldr	r0, [r4, #4]
	bl	stream_tell
	subs	r7, r5, r0
	mov	r6, r0
	ldr	r0, [r4, #8]
	bl	stream_cache_size
	cmp	r7, r0
	it	cc
	addcc	r5, r6, r0
.L38:
	mov	r0, r5
	pop	{r3, r4, r5, r6, r7, pc}
	.size	buffered_file_stream_size, .-buffered_file_stream_size
	.section	.text.buffered_file_stream_tell,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	buffered_file_stream_tell, %function
buffered_file_stream_tell:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, lr}
	mov	r5, r0
	ldr	r0, [r0, #4]
	bl	stream_tell
	mov	r4, r0
	ldr	r0, [r5, #8]
	bl	stream_cache_pos
	ldrb	r3, [r5, #12]	@ zero_extendqisi2
	add	r4, r4, r0
	cbnz	r3, .L45
	ldr	r0, [r5, #8]
	bl	stream_cache_size
	subs	r4, r4, r0
.L45:
	mov	r0, r4
	pop	{r3, r4, r5, pc}
	.size	buffered_file_stream_tell, .-buffered_file_stream_tell
	.section	.text.buffered_file_stream_clean,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	buffered_file_stream_clean, %function
buffered_file_stream_clean:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	movs	r3, #0
	mov	r4, r0
	strb	r3, [r0, #12]
	ldr	r0, [r0, #8]
	bl	stream_cache_drop
	ldr	r0, [r4, #4]
	pop	{r4, lr}
	b	stream_clean
	.size	buffered_file_stream_clean, .-buffered_file_stream_clean
	.section	.text.buffered_file_stream_eof,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	buffered_file_stream_eof, %function
buffered_file_stream_eof:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, r8, lr}
	mov	r5, r0
	ldr	r0, [r0, #4]
	bl	stream_eof
	mov	r6, r0
	ldr	r0, [r5, #8]
	bl	stream_cache_at_end
	ldrb	r3, [r5, #12]	@ zero_extendqisi2
	mov	r4, r0
	cbnz	r3, .L49
	cmp	r6, #0
	ite	ne
	movne	r4, r0
	moveq	r4, #0
.L51:
	mov	r0, r4
	pop	{r4, r5, r6, r7, r8, pc}
.L49:
	ldr	r0, [r5, #4]
	bl	stream_size
	mov	r8, r0
	ldr	r0, [r5, #4]
	bl	stream_tell
	mov	r7, r0
	ldr	r0, [r5, #8]
	bl	stream_cache_size
	cmp	r8, r7
	it	eq
	moveq	r4, r6
	cmp	r0, r4
	ite	cc
	movcc	r4, #0
	movcs	r4, #1
	b	.L51
	.size	buffered_file_stream_eof, .-buffered_file_stream_eof
	.section	.text.buffered_file_stream_alloc,"ax",%progbits
	.align	1
	.global	buffered_file_stream_alloc
	.syntax unified
	.thumb
	.thumb_func
	.type	buffered_file_stream_alloc, %function
buffered_file_stream_alloc:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, lr}
	mov	r5, r0
	movs	r0, #16
	bl	malloc
	mov	r4, r0
	mov	r0, r5
	bl	file_stream_alloc
	str	r0, [r4, #4]
	bl	stream_cache_alloc
	movs	r3, #0
	strb	r3, [r4, #12]
	ldr	r3, .L55
	str	r0, [r4, #8]
	str	r3, [r4]
	mov	r0, r4
	pop	{r3, r4, r5, pc}
.L56:
	.align	2
.L55:
	.word	buffered_file_stream_vtable
	.size	buffered_file_stream_alloc, .-buffered_file_stream_alloc
	.section	.text.buffered_file_stream_open,"ax",%progbits
	.align	1
	.global	buffered_file_stream_open
	.syntax unified
	.thumb
	.thumb_func
	.type	buffered_file_stream_open, %function
buffered_file_stream_open:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, lr}
	cbnz	r0, .L58
.L60:
	mov	ip, #2
	.syntax unified
	sukima413:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L58:
	ldr	r5, [r0]
	ldr	r4, .L61
	cmp	r5, r4
	bne	.L60
	pop	{r4, r5, r6, lr}
	ldr	r0, [r0, #4]
	b	file_stream_open
.L62:
	.align	2
.L61:
	.word	buffered_file_stream_vtable
	.size	buffered_file_stream_open, .-buffered_file_stream_open
	.section	.text.buffered_file_stream_close,"ax",%progbits
	.align	1
	.global	buffered_file_stream_close
	.syntax unified
	.thumb
	.thumb_func
	.type	buffered_file_stream_close, %function
buffered_file_stream_close:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	mov	r4, r0
	cbnz	r0, .L64
.L70:
	mov	ip, #2
	.syntax unified
	sukima446:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L64:
	ldr	r2, [r0]
	ldr	r3, .L71
	cmp	r2, r3
	bne	.L70
	ldrb	r3, [r0, #12]	@ zero_extendqisi2
	cbz	r3, .L66
	bl	buffered_file_stream_flush
.L69:
	eor	r3, r0, #1
	uxtb	r3, r3
	cbnz	r3, .L68
	ldr	r0, [r4, #4]
	pop	{r4, lr}
	b	file_stream_close
.L66:
	bl	buffered_file_stream_unread
	b	.L69
.L68:
	movs	r0, #0
	pop	{r4, pc}
.L72:
	.align	2
.L71:
	.word	buffered_file_stream_vtable
	.size	buffered_file_stream_close, .-buffered_file_stream_close
	.section	.text.buffered_file_stream_sync,"ax",%progbits
	.align	1
	.global	buffered_file_stream_sync
	.syntax unified
	.thumb
	.thumb_func
	.type	buffered_file_stream_sync, %function
buffered_file_stream_sync:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, lr}
	cbnz	r0, .L74
.L77:
	mov	ip, #2
	.syntax unified
	sukima503:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L74:
	ldr	r1, [r0]
	ldr	r2, .L78
	cmp	r1, r2
	bne	.L77
	ldrb	r3, [r0, #12]	@ zero_extendqisi2
	cbz	r3, .L76
	pop	{r3, lr}
	b	buffered_file_stream_flush
.L76:
	movs	r0, #1
	pop	{r3, pc}
.L79:
	.align	2
.L78:
	.word	buffered_file_stream_vtable
	.size	buffered_file_stream_sync, .-buffered_file_stream_sync
	.section	.text.buffered_file_stream_seek,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	buffered_file_stream_seek, %function
buffered_file_stream_seek:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, lr}
	mov	r5, r0
	mov	r4, r1
	mov	r6, r2
	cbnz	r2, .L81
	ldr	r0, [r0, #8]
	bl	stream_cache_seek
	subs	r4, r4, r0
	cmp	r4, #0
	bge	.L82
	ldr	r0, [r5, #8]
	bl	stream_cache_size
	subs	r4, r4, r0
	bne	.L81
.L84:
	movs	r0, #1
.L83:
	pop	{r4, r5, r6, pc}
.L82:
	beq	.L84
.L81:
	ldrb	r3, [r5, #12]	@ zero_extendqisi2
	cbz	r3, .L85
	mov	r0, r5
	bl	buffered_file_stream_sync
	cmp	r0, #0
	beq	.L83
.L86:
	ldr	r0, [r5, #4]
	mov	r2, r6
	mov	r1, r4
	pop	{r4, r5, r6, lr}
	b	stream_seek
.L85:
	ldr	r0, [r5, #8]
	bl	stream_cache_drop
	b	.L86
	.size	buffered_file_stream_seek, .-buffered_file_stream_seek
	.section	.text.buffered_file_stream_free,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	buffered_file_stream_free, %function
buffered_file_stream_free:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	mov	r4, r0
	cbnz	r0, .L88
	mov	ip, #2
	.syntax unified
	sukima607:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L88:
	bl	buffered_file_stream_sync
	ldr	r0, [r4, #4]
	bl	stream_free
	ldr	r0, [r4, #8]
	bl	stream_cache_free
	mov	r0, r4
	pop	{r4, lr}
	b	free
	.size	buffered_file_stream_free, .-buffered_file_stream_free
	.section	.text.buffered_file_stream_get_error,"ax",%progbits
	.align	1
	.global	buffered_file_stream_get_error
	.syntax unified
	.thumb
	.thumb_func
	.type	buffered_file_stream_get_error, %function
buffered_file_stream_get_error:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, lr}
	cbnz	r0, .L90
.L92:
	mov	ip, #2
	.syntax unified
	sukima633:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L90:
	ldr	r2, [r0]
	ldr	r3, .L93
	cmp	r2, r3
	bne	.L92
	pop	{r3, lr}
	ldr	r0, [r0, #4]
	b	file_stream_get_error
.L94:
	.align	2
.L93:
	.word	buffered_file_stream_vtable
	.size	buffered_file_stream_get_error, .-buffered_file_stream_get_error
	.global	buffered_file_stream_vtable
	.section	.rodata.buffered_file_stream_vtable,"a"
	.align	2
	.type	buffered_file_stream_vtable, %object
	.size	buffered_file_stream_vtable, 36
buffered_file_stream_vtable:
	.word	buffered_file_stream_free
	.word	buffered_file_stream_eof
	.word	buffered_file_stream_clean
	.word	buffered_file_stream_seek
	.word	buffered_file_stream_tell
	.word	buffered_file_stream_size
	.word	buffered_file_stream_write
	.word	buffered_file_stream_read
	.word	buffered_file_stream_delete_and_insert
