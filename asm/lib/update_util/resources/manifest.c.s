@ Main firmware build of lib/update_util/resources/manifest.c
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
	.file	"manifest.c"
	.text
	.section	.text.resource_manifest_reader_alloc,"ax",%progbits
	.align	1
	.global	resource_manifest_reader_alloc
	.syntax unified
	.thumb
	.thumb_func
	.type	resource_manifest_reader_alloc, %function
resource_manifest_reader_alloc:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, lr}
	mov	r5, r0
	movs	r0, #40
	bl	malloc
	mov	r4, r0
	str	r5, [r0]
	mov	r0, r5
	bl	buffered_file_stream_alloc
	movs	r2, #28
	movs	r1, #0
	str	r0, [r4, #4]
	add	r0, r4, #12
	bl	memset
	bl	furi_string_alloc
	str	r0, [r4, #16]
	bl	furi_string_alloc
	str	r0, [r4, #8]
	mov	r0, r4
	pop	{r3, r4, r5, pc}
	.size	resource_manifest_reader_alloc, .-resource_manifest_reader_alloc
	.section	.text.resource_manifest_reader_free,"ax",%progbits
	.align	1
	.global	resource_manifest_reader_free
	.syntax unified
	.thumb
	.thumb_func
	.type	resource_manifest_reader_free, %function
resource_manifest_reader_free:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	mov	r4, r0
	ldr	r0, [r0, #8]
	bl	furi_string_free
	ldr	r0, [r4, #16]
	bl	furi_string_free
	ldr	r0, [r4, #4]
	bl	buffered_file_stream_close
	ldr	r0, [r4, #4]
	bl	stream_free
	mov	r0, r4
	pop	{r4, lr}
	b	free
	.size	resource_manifest_reader_free, .-resource_manifest_reader_free
	.section	.text.resource_manifest_reader_open,"ax",%progbits
	.align	1
	.global	resource_manifest_reader_open
	.syntax unified
	.thumb
	.thumb_func
	.type	resource_manifest_reader_open, %function
resource_manifest_reader_open:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	movs	r3, #1
	ldr	r0, [r0, #4]
	mov	r2, r3
	b	buffered_file_stream_open
	.size	resource_manifest_reader_open, .-resource_manifest_reader_open
	.section	.rodata.resource_manifest_reader_next.str1.1,"aMS",%progbits,1
.LC0:
	.ascii	"  \012\015\011\000"
	.section	.text.resource_manifest_reader_next,"ax",%progbits
	.align	1
	.global	resource_manifest_reader_next
	.syntax unified
	.thumb
	.thumb_func
	.type	resource_manifest_reader_next, %function
resource_manifest_reader_next:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, r6, r7, lr}
	mov	r4, r0
	ldr	r0, [r0, #16]
	ldr	r7, .L20
	bl	furi_string_reset
	add	r5, r4, #24
	movs	r1, #0
	strb	r1, [r4, #12]
	str	r1, [r4, #20]
	movs	r2, #16
	mov	r0, r5
	bl	memset
	movs	r6, #4
.L18:
	ldrd	r0, r1, [r4, #4]
	bl	stream_read_line
	cbnz	r0, .L5
.L12:
	movs	r0, #0
.L4:
	pop	{r3, r4, r5, r6, r7, pc}
.L5:
	ldr	r0, [r4, #8]
	mov	r1, r7
	bl	furi_string_trim
	ldr	r0, [r4, #8]
	movs	r1, #0
	bl	furi_string_get_char
	cmp	r0, #84
	beq	.L14
	bhi	.L8
	cmp	r0, #68
	beq	.L15
	cmp	r0, #70
	bne	.L18
	ldr	r0, [r4, #8]
	strb	r6, [r4, #12]
	movs	r1, #2
	bl	furi_string_right
	ldr	r0, [r4, #8]
	movs	r2, #0
	movs	r1, #58
	bl	furi_string_search_char
	cmp	r0, #32
	bne	.L18
	ldr	r0, [r4, #8]
	bl	furi_string_get_cstr
	mov	r1, r5
	bl	hex_chars_to_uint8
	movs	r1, #33
	ldr	r0, [r4, #8]
	bl	furi_string_right
	ldr	r0, [r4, #8]
	bl	furi_string_get_cstr
	add	r2, r4, #20
	movs	r3, #10
	movs	r1, #0
	bl	strint_to_uint32
	mov	r2, r0
	cmp	r0, #0
	bne	.L12
	movs	r1, #58
	ldr	r0, [r4, #8]
	bl	furi_string_search_char
	adds	r1, r0, #1
.L19:
	ldr	r0, [r4, #8]
	bl	furi_string_right
	ldr	r0, [r4, #16]
	ldr	r1, [r4, #8]
	bl	furi_string_set
	add	r0, r4, #12
	b	.L4
.L8:
	cmp	r0, #86
	bne	.L18
	movs	r3, #1
	b	.L7
.L14:
	movs	r3, #2
.L7:
	strb	r3, [r4, #12]
	movs	r1, #2
	b	.L19
.L15:
	movs	r3, #3
	b	.L7
.L21:
	.align	2
.L20:
	.word	.LC0
	.size	resource_manifest_reader_next, .-resource_manifest_reader_next
	.section	.text.resource_manifest_reader_previous,"ax",%progbits
	.align	1
	.global	resource_manifest_reader_previous
	.syntax unified
	.thumb
	.thumb_func
	.type	resource_manifest_reader_previous, %function
resource_manifest_reader_previous:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, r6, r7, r8, r9, lr}
	mov	r5, r0
	ldr	r0, [r0, #4]
	bl	stream_tell
	mov	r6, r0
	ldr	r0, [r5, #4]
	bl	stream_eof
	add	r9, r6, #-1
	mov	r7, r0
	rsb	r8, r0, #2
.L26:
	ldr	r0, [r5, #4]
	movs	r2, #1
	movs	r1, #10
	bl	stream_seek_to_char
	mov	r4, r0
	cbz	r0, .L23
	ldr	r0, [r5, #4]
	bl	stream_tell
	cmp	r0, r9
	bcs	.L26
	cmp	r8, #1
	beq	.L25
	mov	r8, #1
	b	.L26
.L23:
	cmp	r8, #1
	bne	.L27
	mov	r1, r0
	mov	r2, r8
	ldr	r0, [r5, #4]
	bl	stream_seek
.L25:
	mov	r0, r5
	bl	resource_manifest_reader_next
	mov	r4, r0
	cbz	r7, .L22
	movs	r2, #0
	mov	r1, #-1
.L36:
	ldr	r0, [r5, #4]
	bl	stream_seek
.L22:
	mov	r0, r4
	pop	{r3, r4, r5, r6, r7, r8, r9, pc}
.L27:
	movs	r2, #1
	mov	r1, r6
	b	.L36
	.size	resource_manifest_reader_previous, .-resource_manifest_reader_previous
	.section	.text.resource_manifest_rewind,"ax",%progbits
	.align	1
	.global	resource_manifest_rewind
	.syntax unified
	.thumb
	.thumb_func
	.type	resource_manifest_rewind, %function
resource_manifest_rewind:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	ldr	r0, [r0, #4]
	movs	r2, #1
	movs	r1, #0
	b	stream_seek
	.size	resource_manifest_rewind, .-resource_manifest_rewind
