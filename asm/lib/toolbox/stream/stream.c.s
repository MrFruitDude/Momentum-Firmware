@ Main firmware build of lib/toolbox/stream/stream.c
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
	.file	"stream.c"
	.text
	.section	.text.stream_free.part.0,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	stream_free.part.0, %function
stream_free.part.0:
	@ Volatile: function does not return.
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, lr}
	mov	ip, #2
	.syntax unified
	sukima7:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
	.size	stream_free.part.0, .-stream_free.part.0
	.thumb_set stream_insert_vaformat.part.0,stream_free.part.0
	.thumb_set stream_delete_and_insert_cstring.part.0,stream_free.part.0
	.thumb_set stream_delete_and_insert_string.part.0,stream_free.part.0
	.thumb_set stream_delete_and_insert_char.part.0,stream_free.part.0
	.thumb_set stream_write_vaformat.part.0,stream_free.part.0
	.thumb_set stream_write_string.part.0,stream_free.part.0
	.thumb_set stream_rewind.part.0,stream_free.part.0
	.thumb_set stream_delete_and_insert.part.0,stream_free.part.0
	.thumb_set stream_read.part.0,stream_free.part.0
	.thumb_set stream_write_struct.part.0,stream_free.part.0
	.thumb_set stream_write.part.0,stream_free.part.0
	.thumb_set stream_size.part.0,stream_free.part.0
	.thumb_set stream_tell.part.0,stream_free.part.0
	.thumb_set stream_seek.part.0,stream_free.part.0
	.section	.text.stream_free,"ax",%progbits
	.align	1
	.global	stream_free
	.syntax unified
	.thumb
	.thumb_func
	.type	stream_free, %function
stream_free:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	cbnz	r0, .L3
	bl	stream_free.part.0
.L3:
	ldr	r3, [r0]
	pop	{r4, lr}
	ldr	r3, [r3]
	bx	r3	@ indirect register sibling call
	.size	stream_free, .-stream_free
	.section	.text.stream_clean,"ax",%progbits
	.align	1
	.global	stream_clean
	.syntax unified
	.thumb
	.thumb_func
	.type	stream_clean, %function
stream_clean:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	cbnz	r0, .L5
	mov	ip, #2
	.syntax unified
	sukima39:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L5:
	ldr	r3, [r0]
	pop	{r4, lr}
	ldr	r3, [r3, #8]
	bx	r3	@ indirect register sibling call
	.size	stream_clean, .-stream_clean
	.section	.text.stream_eof,"ax",%progbits
	.align	1
	.global	stream_eof
	.syntax unified
	.thumb
	.thumb_func
	.type	stream_eof, %function
stream_eof:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	cbnz	r0, .L7
	mov	ip, #2
	.syntax unified
	sukima60:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L7:
	ldr	r3, [r0]
	pop	{r4, lr}
	ldr	r3, [r3, #4]
	bx	r3
	.size	stream_eof, .-stream_eof
	.section	.text.stream_seek,"ax",%progbits
	.align	1
	.global	stream_seek
	.syntax unified
	.thumb
	.thumb_func
	.type	stream_seek, %function
stream_seek:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	cbnz	r0, .L9
	bl	stream_seek.part.0
.L9:
	ldr	r3, [r0]
	pop	{r4, lr}
	ldr	r3, [r3, #12]
	bx	r3
	.size	stream_seek, .-stream_seek
	.section	.text.stream_tell,"ax",%progbits
	.align	1
	.global	stream_tell
	.syntax unified
	.thumb
	.thumb_func
	.type	stream_tell, %function
stream_tell:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	cbnz	r0, .L11
	bl	stream_tell.part.0
.L11:
	ldr	r3, [r0]
	pop	{r4, lr}
	ldr	r3, [r3, #16]
	bx	r3
	.size	stream_tell, .-stream_tell
	.section	.text.stream_size,"ax",%progbits
	.align	1
	.global	stream_size
	.syntax unified
	.thumb
	.thumb_func
	.type	stream_size, %function
stream_size:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	cbnz	r0, .L13
	bl	stream_size.part.0
.L13:
	ldr	r3, [r0]
	pop	{r4, lr}
	ldr	r3, [r3, #20]
	bx	r3
	.size	stream_size, .-stream_size
	.section	.text.stream_write,"ax",%progbits
	.align	1
	.global	stream_write
	.syntax unified
	.thumb
	.thumb_func
	.type	stream_write, %function
stream_write:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	cbnz	r0, .L15
	bl	stream_write.part.0
.L15:
	ldr	r3, [r0]
	pop	{r4, lr}
	ldr	r3, [r3, #24]
	bx	r3
	.size	stream_write, .-stream_write
	.section	.text.stream_write_struct,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	stream_write_struct, %function
stream_write_struct:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	mov	r4, r1
	cbnz	r0, .L17
	mov	ip, #2
	.syntax unified
	sukima159:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L17:
	cbnz	r1, .L18
	bl	stream_write_struct.part.0
.L18:
	ldrd	r1, r2, [r1]
	bl	stream_write
	ldr	r3, [r4, #4]
	subs	r3, r3, r0
	rsbs	r0, r3, #0
	adcs	r0, r0, r3
	pop	{r4, pc}
	.size	stream_write_struct, .-stream_write_struct
	.section	.text.stream_read,"ax",%progbits
	.align	1
	.global	stream_read
	.syntax unified
	.thumb
	.thumb_func
	.type	stream_read, %function
stream_read:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	cbnz	r0, .L20
	bl	stream_read.part.0
.L20:
	ldr	r3, [r0]
	pop	{r4, lr}
	ldr	r3, [r3, #28]
	bx	r3
	.size	stream_read, .-stream_read
	.section	.text.stream_seek_to_char,"ax",%progbits
	.align	1
	.global	stream_seek_to_char
	.syntax unified
	.thumb
	.thumb_func
	.type	stream_seek_to_char, %function
stream_seek_to_char:
	@ args = 0, pretend = 0, frame = 32
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, r8, r9, lr}
	mov	r6, r1
	sub	sp, sp, #36
	mov	r5, r2
	mov	r4, r0
	cbnz	r0, .L22
.L48:
	mov	ip, #2
	.syntax unified
	sukima219:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L22:
	bl	stream_tell
	mov	r7, r0
	cbnz	r5, .L23
	mov	r2, r5
	movs	r1, #1
	mov	r0, r4
	bl	stream_seek
	cbnz	r0, .L24
.L33:
	movs	r2, #1
	mov	r1, r7
	mov	r0, r4
	bl	stream_seek
	movs	r0, #0
.L46:
	add	sp, sp, #36
	@ sp needed
	pop	{r4, r5, r6, r7, r8, r9, pc}
.L24:
	movs	r2, #28
	movs	r1, #0
	add	r0, sp, #4
	str	r5, [sp]
	bl	memset
	mov	r1, sp
	movs	r2, #32
	mov	r0, r4
	bl	stream_read
	mov	r3, sp
	movs	r1, #0
.L26:
	cmp	r0, r1
	bne	.L30
	cmp	r0, #32
	beq	.L24
	b	.L33
.L30:
	ldrb	r2, [r3], #1	@ zero_extendqisi2
	cmp	r6, r2
	bne	.L27
	subs	r1, r1, r0
	movs	r2, #0
	mov	r0, r4
	bl	stream_seek
.L29:
	movs	r0, #1
	b	.L46
.L27:
	adds	r1, r1, #1
	b	.L26
.L23:
	cmp	r5, #1
	bne	.L33
	mov	r0, r4
	bl	stream_tell
	mov	r5, r0
	cmp	r0, #0
	beq	.L33
	mov	r8, #0
.L40:
	movs	r2, #28
	movs	r1, #0
	add	r0, sp, #4
	str	r8, [sp]
	bl	memset
	cmp	r5, #32
	mov	r9, r5
	it	cs
	movcs	r9, #32
	sub	r5, r5, r9
	movs	r2, #1
	mov	r1, r5
	mov	r0, r4
	bl	stream_seek
	cmp	r0, #0
	beq	.L48
	mov	r2, r9
	mov	r1, sp
	mov	r0, r4
	bl	stream_read
	subs	r3, r0, #1
.L35:
	adds	r2, r3, #1
	bne	.L38
	cmp	r0, #32
	beq	.L40
	b	.L33
.L38:
	ldrb	r1, [sp, r3]	@ zero_extendqisi2
	cmp	r1, r6
	add	r2, r3, #-1
	bne	.L41
	movs	r2, #1
	adds	r1, r5, r3
	mov	r0, r4
	bl	stream_seek
	cmp	r0, #0
	bne	.L29
	b	.L48
.L41:
	mov	r3, r2
	b	.L35
	.size	stream_seek_to_char, .-stream_seek_to_char
	.section	.text.stream_delete_and_insert,"ax",%progbits
	.align	1
	.global	stream_delete_and_insert
	.syntax unified
	.thumb
	.thumb_func
	.type	stream_delete_and_insert, %function
stream_delete_and_insert:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	cbnz	r0, .L50
	bl	stream_delete_and_insert.part.0
.L50:
	ldr	r4, [r0]
	ldr	r4, [r4, #32]
	mov	ip, r4
	pop	{r4, lr}
	bx	ip
	.size	stream_delete_and_insert, .-stream_delete_and_insert
	.section	.text.stream_read_line,"ax",%progbits
	.align	1
	.global	stream_read_line
	.syntax unified
	.thumb
	.thumb_func
	.type	stream_read_line, %function
stream_read_line:
	@ args = 0, pretend = 0, frame = 32
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, r8, lr}
	mov	r6, r1
	sub	sp, sp, #32
	mov	r7, r0
	cbnz	r0, .L52
.L70:
	mov	ip, #2
	.syntax unified
	sukima403:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L52:
	cmp	r1, #0
	beq	.L70
	mov	r0, r1
	bl	furi_string_reset
.L59:
	movs	r2, #32
	mov	r1, sp
	mov	r0, r7
	bl	stream_read
	uxth	r8, r0
	mov	r5, r0
	cmp	r8, #0
	beq	.L56
	movs	r4, #0
.L58:
	ldrb	r1, [sp, r4]	@ zero_extendqisi2
	cmp	r1, #10
	bne	.L55
	uxth	r5, r5
	subs	r5, r4, r5
	movs	r2, #0
	adds	r1, r5, #1
	mov	r0, r7
	bl	stream_seek
	cbz	r0, .L56
	add	r3, r4, #32
	add	r4, sp, r3
	mov	r0, r6
	ldrb	r1, [r4, #-32]	@ zero_extendqisi2
	bl	furi_string_push_back
.L56:
	mov	r0, r6
	bl	furi_string_size
	subs	r0, r0, #0
	it	ne
	movne	r0, #1
	add	sp, sp, #32
	@ sp needed
	pop	{r4, r5, r6, r7, r8, pc}
.L55:
	cmp	r1, #13
	beq	.L57
	mov	r0, r6
	bl	furi_string_push_back
.L57:
	adds	r4, r4, #1
	uxth	r3, r4
	cmp	r8, r3
	bhi	.L58
	b	.L59
	.size	stream_read_line, .-stream_read_line
	.section	.text.stream_rewind,"ax",%progbits
	.align	1
	.global	stream_rewind
	.syntax unified
	.thumb
	.thumb_func
	.type	stream_rewind, %function
stream_rewind:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, lr}
	cbnz	r0, .L72
	bl	stream_rewind.part.0
.L72:
	pop	{r3, lr}
	movs	r2, #1
	movs	r1, #0
	b	stream_seek
	.size	stream_rewind, .-stream_rewind
	.section	.text.stream_write_char,"ax",%progbits
	.align	1
	.global	stream_write_char
	.syntax unified
	.thumb
	.thumb_func
	.type	stream_write_char, %function
stream_write_char:
	@ args = 0, pretend = 0, frame = 8
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r2, lr}
	strb	r1, [sp, #7]
	cbnz	r0, .L74
	mov	ip, #2
	.syntax unified
	sukima515:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L74:
	movs	r2, #1
	add	r1, sp, #7
	bl	stream_write
	add	sp, sp, #12
	@ sp needed
	ldr	pc, [sp], #4
	.size	stream_write_char, .-stream_write_char
	.section	.text.stream_write_string,"ax",%progbits
	.align	1
	.global	stream_write_string
	.syntax unified
	.thumb
	.thumb_func
	.type	stream_write_string, %function
stream_write_string:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, lr}
	mov	r5, r1
	mov	r4, r0
	cbnz	r0, .L76
	bl	stream_write_string.part.0
.L76:
	mov	r0, r1
	bl	furi_string_get_cstr
	mov	r6, r0
	mov	r0, r5
	bl	furi_string_size
	mov	r1, r6
	mov	r2, r0
	mov	r0, r4
	pop	{r4, r5, r6, lr}
	b	stream_write
	.size	stream_write_string, .-stream_write_string
	.section	.text.stream_write_cstring,"ax",%progbits
	.align	1
	.global	stream_write_cstring
	.syntax unified
	.thumb
	.thumb_func
	.type	stream_write_cstring, %function
stream_write_cstring:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, lr}
	mov	r5, r1
	mov	r4, r0
	cbnz	r0, .L78
	mov	ip, #2
	.syntax unified
	sukima571:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L78:
	mov	r0, r1
	bl	strlen
	mov	r1, r5
	mov	r2, r0
	mov	r0, r4
	pop	{r3, r4, r5, lr}
	b	stream_write
	.size	stream_write_cstring, .-stream_write_cstring
	.section	.text.stream_write_vaformat,"ax",%progbits
	.align	1
	.global	stream_write_vaformat
	.syntax unified
	.thumb
	.thumb_func
	.type	stream_write_vaformat, %function
stream_write_vaformat:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, lr}
	mov	r5, r0
	mov	r0, r1
	mov	r1, r2
	cbnz	r5, .L80
	bl	stream_write_vaformat.part.0
.L80:
	bl	furi_string_alloc_vprintf
	mov	r1, r0
	mov	r4, r0
	mov	r0, r5
	bl	stream_write_string
	mov	r5, r0
	mov	r0, r4
	bl	furi_string_free
	mov	r0, r5
	pop	{r3, r4, r5, pc}
	.size	stream_write_vaformat, .-stream_write_vaformat
	.section	.text.stream_write_format,"ax",%progbits
	.align	1
	.global	stream_write_format
	.syntax unified
	.thumb
	.thumb_func
	.type	stream_write_format, %function
stream_write_format:
	@ args = 4, pretend = 12, frame = 8
	@ frame_needed = 0, uses_anonymous_args = 1
	push	{r1, r2, r3}
	push	{r0, r1, lr}
	cbnz	r0, .L82
	mov	ip, #2
	.syntax unified
	sukima627:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L82:
	add	r2, sp, #16
	ldr	r1, [sp, #12]
	str	r2, [sp, #4]
	bl	stream_write_vaformat
	add	sp, sp, #8
	@ sp needed
	ldr	lr, [sp], #4
	add	sp, sp, #12
	bx	lr
	.size	stream_write_format, .-stream_write_format
	.section	.text.stream_insert,"ax",%progbits
	.align	1
	.global	stream_insert
	.syntax unified
	.thumb
	.thumb_func
	.type	stream_insert, %function
stream_insert:
	@ args = 0, pretend = 0, frame = 8
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r2, lr}
	cbnz	r0, .L84
	mov	ip, #2
	.syntax unified
	sukima656:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L84:
	strd	r1, r2, [sp]
	mov	r3, sp
	ldr	r2, .L85
	movs	r1, #0
	bl	stream_delete_and_insert
	add	sp, sp, #12
	@ sp needed
	ldr	pc, [sp], #4
.L86:
	.align	2
.L85:
	.word	stream_write_struct
	.size	stream_insert, .-stream_insert
	.section	.text.stream_delete_and_insert_char,"ax",%progbits
	.align	1
	.global	stream_delete_and_insert_char
	.syntax unified
	.thumb
	.thumb_func
	.type	stream_delete_and_insert_char, %function
stream_delete_and_insert_char:
	@ args = 0, pretend = 0, frame = 16
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r2, r3, r4, lr}
	strb	r2, [sp, #7]
	cbnz	r0, .L88
	bl	stream_delete_and_insert_char.part.0
.L88:
	add	r3, sp, #7
	str	r3, [sp, #8]
	movs	r3, #1
	str	r3, [sp, #12]
	ldr	r2, .L89
	add	r3, sp, #8
	bl	stream_delete_and_insert
	add	sp, sp, #20
	@ sp needed
	ldr	pc, [sp], #4
.L90:
	.align	2
.L89:
	.word	stream_write_struct
	.size	stream_delete_and_insert_char, .-stream_delete_and_insert_char
	.section	.text.stream_insert_char,"ax",%progbits
	.align	1
	.global	stream_insert_char
	.syntax unified
	.thumb
	.thumb_func
	.type	stream_insert_char, %function
stream_insert_char:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, lr}
	mov	r2, r1
	cbnz	r0, .L92
	mov	ip, #2
	.syntax unified
	sukima729:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L92:
	pop	{r3, lr}
	movs	r1, #0
	b	stream_delete_and_insert_char
	.size	stream_insert_char, .-stream_insert_char
	.section	.text.stream_delete_and_insert_string,"ax",%progbits
	.align	1
	.global	stream_delete_and_insert_string
	.syntax unified
	.thumb
	.thumb_func
	.type	stream_delete_and_insert_string, %function
stream_delete_and_insert_string:
	@ args = 0, pretend = 0, frame = 8
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r4, r5, r6, lr}
	mov	r6, r1
	mov	r5, r2
	mov	r4, r0
	cbnz	r0, .L94
	bl	stream_delete_and_insert_string.part.0
.L94:
	mov	r0, r2
	bl	furi_string_get_cstr
	str	r0, [sp]
	mov	r0, r5
	bl	furi_string_size
	ldr	r2, .L95
	str	r0, [sp, #4]
	mov	r3, sp
	mov	r1, r6
	mov	r0, r4
	bl	stream_delete_and_insert
	add	sp, sp, #8
	@ sp needed
	pop	{r4, r5, r6, pc}
.L96:
	.align	2
.L95:
	.word	stream_write_struct
	.size	stream_delete_and_insert_string, .-stream_delete_and_insert_string
	.section	.text.stream_insert_string,"ax",%progbits
	.align	1
	.global	stream_insert_string
	.syntax unified
	.thumb
	.thumb_func
	.type	stream_insert_string, %function
stream_insert_string:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, lr}
	mov	r2, r1
	cbnz	r0, .L98
	mov	ip, #2
	.syntax unified
	sukima794:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L98:
	pop	{r3, lr}
	movs	r1, #0
	b	stream_delete_and_insert_string
	.size	stream_insert_string, .-stream_insert_string
	.section	.text.stream_delete_and_insert_cstring,"ax",%progbits
	.align	1
	.global	stream_delete_and_insert_cstring
	.syntax unified
	.thumb
	.thumb_func
	.type	stream_delete_and_insert_cstring, %function
stream_delete_and_insert_cstring:
	@ args = 0, pretend = 0, frame = 8
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r2, r4, r5, lr}
	mov	r4, r0
	mov	r5, r1
	mov	r0, r2
	cbnz	r4, .L100
	bl	stream_delete_and_insert_cstring.part.0
.L100:
	str	r2, [sp]
	bl	strlen
	ldr	r2, .L101
	str	r0, [sp, #4]
	mov	r3, sp
	mov	r1, r5
	mov	r0, r4
	bl	stream_delete_and_insert
	add	sp, sp, #12
	@ sp needed
	pop	{r4, r5, pc}
.L102:
	.align	2
.L101:
	.word	stream_write_struct
	.size	stream_delete_and_insert_cstring, .-stream_delete_and_insert_cstring
	.section	.text.stream_insert_cstring,"ax",%progbits
	.align	1
	.global	stream_insert_cstring
	.syntax unified
	.thumb
	.thumb_func
	.type	stream_insert_cstring, %function
stream_insert_cstring:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, lr}
	mov	r2, r1
	cbnz	r0, .L104
	mov	ip, #2
	.syntax unified
	sukima855:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L104:
	pop	{r3, lr}
	movs	r1, #0
	b	stream_delete_and_insert_cstring
	.size	stream_insert_cstring, .-stream_insert_cstring
	.section	.text.stream_delete_and_insert_vaformat,"ax",%progbits
	.align	1
	.global	stream_delete_and_insert_vaformat
	.syntax unified
	.thumb
	.thumb_func
	.type	stream_delete_and_insert_vaformat, %function
stream_delete_and_insert_vaformat:
	@ args = 0, pretend = 0, frame = 8
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r4, r5, r6, lr}
	mov	r5, r0
	mov	r6, r1
	mov	r0, r2
	mov	r1, r3
	cbnz	r5, .L106
	mov	ip, #2
	.syntax unified
	sukima879:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L106:
	bl	furi_string_alloc_vprintf
	mov	r4, r0
	bl	furi_string_get_cstr
	str	r0, [sp]
	mov	r0, r4
	bl	furi_string_size
	ldr	r2, .L107
	str	r0, [sp, #4]
	mov	r3, sp
	mov	r1, r6
	mov	r0, r5
	bl	stream_delete_and_insert
	mov	r5, r0
	mov	r0, r4
	bl	furi_string_free
	mov	r0, r5
	add	sp, sp, #8
	@ sp needed
	pop	{r4, r5, r6, pc}
.L108:
	.align	2
.L107:
	.word	stream_write_struct
	.size	stream_delete_and_insert_vaformat, .-stream_delete_and_insert_vaformat
	.section	.text.stream_insert_vaformat,"ax",%progbits
	.align	1
	.global	stream_insert_vaformat
	.syntax unified
	.thumb
	.thumb_func
	.type	stream_insert_vaformat, %function
stream_insert_vaformat:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	mov	r3, r2
	cbnz	r0, .L110
	bl	stream_insert_vaformat.part.0
.L110:
	mov	r2, r1
	pop	{r4, lr}
	movs	r1, #0
	b	stream_delete_and_insert_vaformat
	.size	stream_insert_vaformat, .-stream_insert_vaformat
	.section	.text.stream_insert_format,"ax",%progbits
	.align	1
	.global	stream_insert_format
	.syntax unified
	.thumb
	.thumb_func
	.type	stream_insert_format, %function
stream_insert_format:
	@ args = 4, pretend = 12, frame = 8
	@ frame_needed = 0, uses_anonymous_args = 1
	push	{r1, r2, r3}
	push	{r0, r1, lr}
	cbnz	r0, .L112
	mov	ip, #2
	.syntax unified
	sukima949:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L112:
	add	r2, sp, #16
	ldr	r1, [sp, #12]
	str	r2, [sp, #4]
	bl	stream_insert_vaformat
	add	sp, sp, #8
	@ sp needed
	ldr	lr, [sp], #4
	add	sp, sp, #12
	bx	lr
	.size	stream_insert_format, .-stream_insert_format
	.section	.text.stream_delete_and_insert_format,"ax",%progbits
	.align	1
	.global	stream_delete_and_insert_format
	.syntax unified
	.thumb
	.thumb_func
	.type	stream_delete_and_insert_format, %function
stream_delete_and_insert_format:
	@ args = 4, pretend = 8, frame = 8
	@ frame_needed = 0, uses_anonymous_args = 1
	push	{r2, r3}
	push	{r0, r1, r2, lr}
	cbnz	r0, .L114
	mov	ip, #2
	.syntax unified
	sukima979:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L114:
	add	r3, sp, #20
	ldr	r2, [sp, #16]
	str	r3, [sp, #4]
	bl	stream_delete_and_insert_vaformat
	add	sp, sp, #12
	@ sp needed
	ldr	lr, [sp], #4
	add	sp, sp, #8
	bx	lr
	.size	stream_delete_and_insert_format, .-stream_delete_and_insert_format
	.section	.text.stream_delete,"ax",%progbits
	.align	1
	.global	stream_delete
	.syntax unified
	.thumb
	.thumb_func
	.type	stream_delete, %function
stream_delete:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	cbnz	r0, .L116
	mov	ip, #2
	.syntax unified
	sukima1008:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L116:
	movs	r3, #0
	pop	{r4, lr}
	mov	r2, r3
	b	stream_delete_and_insert
	.size	stream_delete, .-stream_delete
	.section	.text.stream_copy,"ax",%progbits
	.align	1
	.global	stream_copy
	.syntax unified
	.thumb
	.thumb_func
	.type	stream_copy, %function
stream_copy:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, r8, r9, r10, lr}
	mov	r8, r1
	mov	r9, r2
	mov	r7, r0
	cbnz	r0, .L118
.L122:
	mov	ip, #2
	.syntax unified
	sukima1033:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L118:
	cmp	r1, #0
	beq	.L122
	mov	r0, #512
	bl	malloc
	movs	r4, #0
	mov	r5, r0
.L121:
	sub	r10, r9, r4
	cmp	r10, #512
	it	cs
	movcs	r10, #512
	cmp	r4, r9
	beq	.L120
	mov	r2, r10
	mov	r1, r5
	mov	r0, r7
	bl	stream_read
	uxth	r6, r0
	cmp	r6, r10
	bne	.L120
	mov	r2, r6
	mov	r1, r5
	mov	r0, r8
	bl	stream_write
	uxth	r3, r0
	cmp	r3, r6
	bne	.L120
	add	r4, r4, r3
	b	.L121
.L120:
	mov	r0, r5
	bl	free
	mov	r0, r4
	pop	{r4, r5, r6, r7, r8, r9, r10, pc}
	.size	stream_copy, .-stream_copy
	.section	.text.stream_copy_full,"ax",%progbits
	.align	1
	.global	stream_copy_full
	.syntax unified
	.thumb
	.thumb_func
	.type	stream_copy_full, %function
stream_copy_full:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, lr}
	mov	r5, r1
	mov	r4, r0
	cbnz	r0, .L124
.L132:
	mov	ip, #2
	.syntax unified
	sukima1096:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L124:
	cmp	r1, #0
	beq	.L132
	movs	r2, #1
	movs	r1, #0
	bl	stream_seek
	cbz	r0, .L127
	movs	r2, #1
	movs	r1, #0
	mov	r0, r5
	bl	stream_seek
	cbz	r0, .L127
	mov	r0, r4
	bl	stream_size
	mov	r1, r5
	mov	r2, r0
	mov	r0, r4
	pop	{r3, r4, r5, lr}
	b	stream_copy
.L127:
	movs	r0, #0
	pop	{r3, r4, r5, pc}
	.size	stream_copy_full, .-stream_copy_full
	.section	.text.stream_split,"ax",%progbits
	.align	1
	.global	stream_split
	.syntax unified
	.thumb
	.thumb_func
	.type	stream_split, %function
stream_split:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, r8, lr}
	mov	r7, r1
	mov	r8, r2
	mov	r4, r0
	cbnz	r0, .L134
	mov	ip, #2
	.syntax unified
	sukima1149:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L134:
	bl	stream_size
	mov	r5, r0
	mov	r0, r4
	bl	stream_tell
	subs	r5, r5, r0
	mov	r6, r0
	mov	r2, r5
	mov	r1, r8
	mov	r0, r4
	bl	stream_copy
	cmp	r5, r0
	bne	.L136
	mov	r0, r4
	bl	stream_rewind
	cbz	r0, .L136
	mov	r1, r7
	mov	r2, r6
	mov	r0, r4
	bl	stream_copy
	cmp	r0, r6
	mov	r1, r0
	bne	.L136
	mov	r0, r4
	movs	r2, #1
	pop	{r4, r5, r6, r7, r8, lr}
	b	stream_seek
.L136:
	movs	r0, #0
	pop	{r4, r5, r6, r7, r8, pc}
	.size	stream_split, .-stream_split
	.section	.text.stream_load_from_file,"ax",%progbits
	.align	1
	.global	stream_load_from_file
	.syntax unified
	.thumb
	.thumb_func
	.type	stream_load_from_file, %function
stream_load_from_file:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, lr}
	mov	r6, r0
	mov	r4, r2
	mov	r0, r1
	cbnz	r6, .L142
.L146:
	mov	ip, #2
	.syntax unified
	sukima1209:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L142:
	cmp	r1, #0
	beq	.L146
	bl	file_stream_alloc
	movs	r3, #1
	mov	r1, r4
	mov	r2, r3
	mov	r5, r0
	bl	file_stream_open
	mov	r4, r0
	cbz	r0, .L144
	mov	r0, r5
	bl	stream_size
	mov	r1, r6
	mov	r2, r0
	mov	r0, r5
	bl	stream_copy
	mov	r4, r0
.L144:
	mov	r0, r5
	bl	stream_free
	mov	r0, r4
	pop	{r4, r5, r6, pc}
	.size	stream_load_from_file, .-stream_load_from_file
	.section	.text.stream_save_to_file,"ax",%progbits
	.align	1
	.global	stream_save_to_file
	.syntax unified
	.thumb
	.thumb_func
	.type	stream_save_to_file, %function
stream_save_to_file:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, r6, r7, lr}
	mov	r5, r0
	mov	r4, r2
	mov	r0, r1
	mov	r7, r3
	cbnz	r5, .L148
.L152:
	mov	ip, #2
	.syntax unified
	sukima1259:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L148:
	cmp	r1, #0
	beq	.L152
	bl	file_stream_alloc
	mov	r1, r4
	mov	r3, r7
	movs	r2, #2
	mov	r6, r0
	bl	file_stream_open
	mov	r4, r0
	cbz	r0, .L150
	mov	r0, r5
	bl	stream_size
	mov	r1, r6
	mov	r2, r0
	mov	r0, r5
	bl	stream_copy
	mov	r4, r0
.L150:
	mov	r0, r6
	bl	stream_free
	mov	r0, r4
	pop	{r3, r4, r5, r6, r7, pc}
	.size	stream_save_to_file, .-stream_save_to_file
	.section	.rodata.stream_dump_data.str1.1,"aMS",%progbits,1
.LC0:
	.ascii	"stream %p\015\012\000"
.LC1:
	.ascii	"size = %zu\015\012\000"
.LC2:
	.ascii	"tell = %zu\015\012\000"
.LC3:
	.ascii	"DATA START\015\000"
.LC4:
	.ascii	"\015\000"
.LC5:
	.ascii	"DATA END\015\000"
	.section	.text.stream_dump_data,"ax",%progbits
	.align	1
	.global	stream_dump_data
	.syntax unified
	.thumb
	.thumb_func
	.type	stream_dump_data, %function
stream_dump_data:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, r8, lr}
	mov	r4, r0
	cbnz	r0, .L154
	mov	ip, #2
	.syntax unified
	sukima1305:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L154:
	bl	stream_size
	mov	r5, r0
	mov	r0, r4
	bl	stream_tell
	mov	r1, r4
	mov	r7, r0
	ldr	r0, .L159
	bl	printf
	mov	r1, r5
	ldr	r0, .L159+4
	bl	printf
	mov	r1, r7
	ldr	r0, .L159+8
	bl	printf
	ldr	r0, .L159+12
	bl	puts
	mov	r0, #512
	bl	malloc
	mov	r5, r0
	mov	r0, r4
	bl	stream_rewind
.L157:
	mov	r2, #512
	mov	r1, r5
	mov	r0, r4
	bl	stream_read
	cbz	r0, .L155
	mov	r8, r5
	adds	r6, r5, r0
.L156:
	ldrb	r0, [r8], #1	@ zero_extendqisi2
	bl	putchar
	cmp	r8, r6
	bne	.L156
	b	.L157
.L155:
	mov	r0, r5
	bl	free
	ldr	r0, .L159+16
	bl	puts
	ldr	r0, .L159+20
	bl	puts
	mov	r1, r7
	mov	r0, r4
	movs	r2, #1
	pop	{r4, r5, r6, r7, r8, lr}
	b	stream_seek
.L160:
	.align	2
.L159:
	.word	.LC0
	.word	.LC1
	.word	.LC2
	.word	.LC3
	.word	.LC4
	.word	.LC5
	.size	stream_dump_data, .-stream_dump_data
