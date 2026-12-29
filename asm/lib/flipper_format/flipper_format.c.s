@ Main firmware build of lib/flipper_format/flipper_format.c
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
	.file	"flipper_format.c"
	.text
	.section	.text.flipper_format_seek_to_end.part.0,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	flipper_format_seek_to_end.part.0, %function
flipper_format_seek_to_end.part.0:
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
	.size	flipper_format_seek_to_end.part.0, .-flipper_format_seek_to_end.part.0
	.thumb_set flipper_format_update_uint32.part.0,flipper_format_seek_to_end.part.0
	.thumb_set flipper_format_update_string_cstr.part.0,flipper_format_seek_to_end.part.0
	.thumb_set flipper_format_update_string.part.0,flipper_format_seek_to_end.part.0
	.thumb_set flipper_format_write_comment_cstr.part.0,flipper_format_seek_to_end.part.0
	.thumb_set flipper_format_write_hex.part.0,flipper_format_seek_to_end.part.0
	.thumb_set flipper_format_write_float.part.0,flipper_format_seek_to_end.part.0
	.thumb_set flipper_format_write_bool.part.0,flipper_format_seek_to_end.part.0
	.thumb_set flipper_format_write_int32.part.0,flipper_format_seek_to_end.part.0
	.thumb_set flipper_format_write_header_cstr.part.0,flipper_format_seek_to_end.part.0
	.thumb_set flipper_format_write_uint32.part.0,flipper_format_seek_to_end.part.0
	.thumb_set flipper_format_read_uint32.part.0,flipper_format_seek_to_end.part.0
	.thumb_set flipper_format_write_string_cstr.part.0,flipper_format_seek_to_end.part.0
	.thumb_set flipper_format_write_string.part.0,flipper_format_seek_to_end.part.0
	.thumb_set flipper_format_read_string.part.0,flipper_format_seek_to_end.part.0
	.section	.text.flipper_format_get_raw_stream,"ax",%progbits
	.align	1
	.global	flipper_format_get_raw_stream
	.syntax unified
	.thumb
	.thumb_func
	.type	flipper_format_get_raw_stream, %function
flipper_format_get_raw_stream:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	ldr	r0, [r0]
	bx	lr
	.size	flipper_format_get_raw_stream, .-flipper_format_get_raw_stream
	.section	.text.flipper_format_string_alloc,"ax",%progbits
	.align	1
	.global	flipper_format_string_alloc
	.syntax unified
	.thumb
	.thumb_func
	.type	flipper_format_string_alloc, %function
flipper_format_string_alloc:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	movs	r0, #8
	bl	malloc
	mov	r4, r0
	bl	string_stream_alloc
	movs	r3, #0
	str	r0, [r4]
	strb	r3, [r4, #4]
	mov	r0, r4
	pop	{r4, pc}
	.size	flipper_format_string_alloc, .-flipper_format_string_alloc
	.section	.text.flipper_format_file_alloc,"ax",%progbits
	.align	1
	.global	flipper_format_file_alloc
	.syntax unified
	.thumb
	.thumb_func
	.type	flipper_format_file_alloc, %function
flipper_format_file_alloc:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, lr}
	mov	r5, r0
	movs	r0, #8
	bl	malloc
	mov	r4, r0
	mov	r0, r5
	bl	file_stream_alloc
	movs	r3, #0
	str	r0, [r4]
	strb	r3, [r4, #4]
	mov	r0, r4
	pop	{r3, r4, r5, pc}
	.size	flipper_format_file_alloc, .-flipper_format_file_alloc
	.section	.text.flipper_format_buffered_file_alloc,"ax",%progbits
	.align	1
	.global	flipper_format_buffered_file_alloc
	.syntax unified
	.thumb
	.thumb_func
	.type	flipper_format_buffered_file_alloc, %function
flipper_format_buffered_file_alloc:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, lr}
	mov	r5, r0
	movs	r0, #8
	bl	malloc
	mov	r4, r0
	mov	r0, r5
	bl	buffered_file_stream_alloc
	movs	r3, #0
	str	r0, [r4]
	strb	r3, [r4, #4]
	mov	r0, r4
	pop	{r3, r4, r5, pc}
	.size	flipper_format_buffered_file_alloc, .-flipper_format_buffered_file_alloc
	.section	.text.flipper_format_file_open_existing,"ax",%progbits
	.align	1
	.global	flipper_format_file_open_existing
	.syntax unified
	.thumb
	.thumb_func
	.type	flipper_format_file_open_existing, %function
flipper_format_file_open_existing:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	cbnz	r0, .L7
	mov	ip, #2
	.syntax unified
	sukima93:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L7:
	pop	{r4, lr}
	ldr	r0, [r0]
	movs	r3, #1
	movs	r2, #3
	b	file_stream_open
	.size	flipper_format_file_open_existing, .-flipper_format_file_open_existing
	.section	.text.flipper_format_buffered_file_open_existing,"ax",%progbits
	.align	1
	.global	flipper_format_buffered_file_open_existing
	.syntax unified
	.thumb
	.thumb_func
	.type	flipper_format_buffered_file_open_existing, %function
flipper_format_buffered_file_open_existing:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	cbnz	r0, .L9
	mov	ip, #2
	.syntax unified
	sukima115:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L9:
	pop	{r4, lr}
	ldr	r0, [r0]
	movs	r3, #1
	movs	r2, #3
	b	buffered_file_stream_open
	.size	flipper_format_buffered_file_open_existing, .-flipper_format_buffered_file_open_existing
	.section	.text.flipper_format_file_open_append,"ax",%progbits
	.align	1
	.global	flipper_format_file_open_append
	.syntax unified
	.thumb
	.thumb_func
	.type	flipper_format_file_open_append, %function
flipper_format_file_open_append:
	@ args = 0, pretend = 0, frame = 8
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r2, r4, r5, lr}
	mov	r4, r0
	cbnz	r0, .L11
	mov	ip, #2
	.syntax unified
	sukima138:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L11:
	movs	r2, #3
	movs	r3, #4
	ldr	r0, [r0]
	bl	file_stream_open
	mov	r5, r0
	ldr	r0, [r4]
	bl	stream_size
	movs	r2, #2
	mov	r1, r0
	cbz	r0, .L12
	ldr	r0, [r4]
	mov	r1, #-1
	bl	stream_seek
	mov	r5, r0
	cbz	r0, .L13
	ldr	r0, [r4]
	movs	r2, #1
	add	r1, sp, #7
	bl	stream_read
	uxth	r0, r0
	cmp	r0, #1
	bne	.L13
	ldrb	r3, [sp, #7]	@ zero_extendqisi2
	cmp	r3, #10
	beq	.L15
	ldr	r0, [r4]
	bl	flipper_format_stream_write_eol
	cbnz	r0, .L15
.L13:
	movs	r5, #0
.L15:
	mov	r0, r5
	add	sp, sp, #12
	@ sp needed
	pop	{r4, r5, pc}
.L12:
	ldr	r0, [r4]
	bl	stream_seek
	b	.L15
	.size	flipper_format_file_open_append, .-flipper_format_file_open_append
	.section	.text.flipper_format_file_open_always,"ax",%progbits
	.align	1
	.global	flipper_format_file_open_always
	.syntax unified
	.thumb
	.thumb_func
	.type	flipper_format_file_open_always, %function
flipper_format_file_open_always:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	cbnz	r0, .L21
	mov	ip, #2
	.syntax unified
	sukima210:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L21:
	pop	{r4, lr}
	ldr	r0, [r0]
	movs	r3, #16
	movs	r2, #3
	b	file_stream_open
	.size	flipper_format_file_open_always, .-flipper_format_file_open_always
	.section	.text.flipper_format_buffered_file_open_always,"ax",%progbits
	.align	1
	.global	flipper_format_buffered_file_open_always
	.syntax unified
	.thumb
	.thumb_func
	.type	flipper_format_buffered_file_open_always, %function
flipper_format_buffered_file_open_always:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	cbnz	r0, .L23
	mov	ip, #2
	.syntax unified
	sukima232:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L23:
	pop	{r4, lr}
	ldr	r0, [r0]
	movs	r3, #16
	movs	r2, #3
	b	buffered_file_stream_open
	.size	flipper_format_buffered_file_open_always, .-flipper_format_buffered_file_open_always
	.section	.text.flipper_format_file_open_new,"ax",%progbits
	.align	1
	.global	flipper_format_file_open_new
	.syntax unified
	.thumb
	.thumb_func
	.type	flipper_format_file_open_new, %function
flipper_format_file_open_new:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	cbnz	r0, .L25
	mov	ip, #2
	.syntax unified
	sukima254:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L25:
	pop	{r4, lr}
	ldr	r0, [r0]
	movs	r3, #8
	movs	r2, #3
	b	file_stream_open
	.size	flipper_format_file_open_new, .-flipper_format_file_open_new
	.section	.text.flipper_format_file_close,"ax",%progbits
	.align	1
	.global	flipper_format_file_close
	.syntax unified
	.thumb
	.thumb_func
	.type	flipper_format_file_close, %function
flipper_format_file_close:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, lr}
	cbnz	r0, .L27
	mov	ip, #2
	.syntax unified
	sukima276:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L27:
	pop	{r3, lr}
	ldr	r0, [r0]
	b	file_stream_close
	.size	flipper_format_file_close, .-flipper_format_file_close
	.section	.text.flipper_format_buffered_file_close,"ax",%progbits
	.align	1
	.global	flipper_format_buffered_file_close
	.syntax unified
	.thumb
	.thumb_func
	.type	flipper_format_buffered_file_close, %function
flipper_format_buffered_file_close:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, lr}
	cbnz	r0, .L29
	mov	ip, #2
	.syntax unified
	sukima296:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L29:
	pop	{r3, lr}
	ldr	r0, [r0]
	b	buffered_file_stream_close
	.size	flipper_format_buffered_file_close, .-flipper_format_buffered_file_close
	.section	.text.flipper_format_free,"ax",%progbits
	.align	1
	.global	flipper_format_free
	.syntax unified
	.thumb
	.thumb_func
	.type	flipper_format_free, %function
flipper_format_free:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	mov	r4, r0
	cbnz	r0, .L31
	mov	ip, #2
	.syntax unified
	sukima317:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L31:
	ldr	r0, [r0]
	bl	stream_free
	mov	r0, r4
	pop	{r4, lr}
	b	free
	.size	flipper_format_free, .-flipper_format_free
	.section	.text.flipper_format_set_strict_mode,"ax",%progbits
	.align	1
	.global	flipper_format_set_strict_mode
	.syntax unified
	.thumb
	.thumb_func
	.type	flipper_format_set_strict_mode, %function
flipper_format_set_strict_mode:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	strb	r1, [r0, #4]
	bx	lr
	.size	flipper_format_set_strict_mode, .-flipper_format_set_strict_mode
	.section	.text.flipper_format_rewind,"ax",%progbits
	.align	1
	.global	flipper_format_rewind
	.syntax unified
	.thumb
	.thumb_func
	.type	flipper_format_rewind, %function
flipper_format_rewind:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, lr}
	cbnz	r0, .L34
	mov	ip, #2
	.syntax unified
	sukima350:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L34:
	pop	{r3, lr}
	ldr	r0, [r0]
	b	stream_rewind
	.size	flipper_format_rewind, .-flipper_format_rewind
	.section	.text.flipper_format_tell,"ax",%progbits
	.align	1
	.global	flipper_format_tell
	.syntax unified
	.thumb
	.thumb_func
	.type	flipper_format_tell, %function
flipper_format_tell:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, lr}
	cbnz	r0, .L36
	mov	ip, #2
	.syntax unified
	sukima370:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L36:
	pop	{r3, lr}
	ldr	r0, [r0]
	b	stream_tell
	.size	flipper_format_tell, .-flipper_format_tell
	.section	.text.flipper_format_seek,"ax",%progbits
	.align	1
	.global	flipper_format_seek
	.syntax unified
	.thumb
	.thumb_func
	.type	flipper_format_seek, %function
flipper_format_seek:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, lr}
	cbnz	r0, .L38
	mov	ip, #2
	.syntax unified
	sukima390:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L38:
	pop	{r3, lr}
	ldr	r0, [r0]
	b	stream_seek
	.size	flipper_format_seek, .-flipper_format_seek
	.section	.text.flipper_format_seek_to_end,"ax",%progbits
	.align	1
	.global	flipper_format_seek_to_end
	.syntax unified
	.thumb
	.thumb_func
	.type	flipper_format_seek_to_end, %function
flipper_format_seek_to_end:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, lr}
	cbnz	r0, .L40
	bl	flipper_format_seek_to_end.part.0
.L40:
	pop	{r3, lr}
	ldr	r0, [r0]
	movs	r2, #2
	movs	r1, #0
	b	stream_seek
	.size	flipper_format_seek_to_end, .-flipper_format_seek_to_end
	.section	.text.flipper_format_key_exist,"ax",%progbits
	.align	1
	.global	flipper_format_key_exist
	.syntax unified
	.thumb
	.thumb_func
	.type	flipper_format_key_exist, %function
flipper_format_key_exist:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, lr}
	mov	r4, r0
	ldr	r0, [r0]
	mov	r5, r1
	bl	stream_tell
	movs	r2, #1
	mov	r6, r0
	movs	r1, #0
	ldr	r0, [r4]
	bl	stream_seek
	mov	r1, r5
	ldr	r0, [r4]
	movs	r2, #0
	bl	flipper_format_stream_seek_to_key
	movs	r2, #1
	mov	r5, r0
	mov	r1, r6
	ldr	r0, [r4]
	bl	stream_seek
	mov	r0, r5
	pop	{r4, r5, r6, pc}
	.size	flipper_format_key_exist, .-flipper_format_key_exist
	.section	.text.flipper_format_get_value_count,"ax",%progbits
	.align	1
	.global	flipper_format_get_value_count
	.syntax unified
	.thumb
	.thumb_func
	.type	flipper_format_get_value_count, %function
flipper_format_get_value_count:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	cbnz	r0, .L43
	mov	ip, #2
	.syntax unified
	sukima459:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L43:
	ldrb	r3, [r0, #4]	@ zero_extendqisi2
	ldr	r0, [r0]
	pop	{r4, lr}
	b	flipper_format_stream_get_value_count
	.size	flipper_format_get_value_count, .-flipper_format_get_value_count
	.section	.text.flipper_format_read_string,"ax",%progbits
	.align	1
	.global	flipper_format_read_string
	.syntax unified
	.thumb
	.thumb_func
	.type	flipper_format_read_string, %function
flipper_format_read_string:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r2, lr}
	mov	r3, r2
	cbnz	r0, .L45
	bl	flipper_format_read_string.part.0
.L45:
	ldrb	r2, [r0, #4]	@ zero_extendqisi2
	str	r2, [sp, #4]
	movs	r2, #1
	str	r2, [sp]
	ldr	r0, [r0]
	bl	flipper_format_stream_read_value_line
	add	sp, sp, #12
	@ sp needed
	ldr	pc, [sp], #4
	.size	flipper_format_read_string, .-flipper_format_read_string
	.section	.text.flipper_format_write_string,"ax",%progbits
	.align	1
	.global	flipper_format_write_string
	.syntax unified
	.thumb
	.thumb_func
	.type	flipper_format_write_string, %function
flipper_format_write_string:
	@ args = 0, pretend = 0, frame = 16
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, lr}
	mov	r4, r0
	sub	sp, sp, #20
	mov	r0, r2
	cbnz	r4, .L47
	bl	flipper_format_write_string.part.0
.L47:
	movs	r5, #1
	str	r1, [sp]
	strb	r5, [sp, #4]
	bl	furi_string_get_cstr
	mov	r1, sp
	strd	r0, r5, [sp, #8]
	ldr	r0, [r4]
	bl	flipper_format_stream_write_value_line
	add	sp, sp, #20
	@ sp needed
	pop	{r4, r5, pc}
	.size	flipper_format_write_string, .-flipper_format_write_string
	.section	.text.flipper_format_write_string_cstr,"ax",%progbits
	.align	1
	.global	flipper_format_write_string_cstr
	.syntax unified
	.thumb
	.thumb_func
	.type	flipper_format_write_string_cstr, %function
flipper_format_write_string_cstr:
	@ args = 0, pretend = 0, frame = 16
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r2, r3, r4, lr}
	cbnz	r0, .L49
	bl	flipper_format_write_string_cstr.part.0
.L49:
	movs	r3, #1
	str	r1, [sp]
	ldr	r0, [r0]
	strb	r3, [sp, #4]
	mov	r1, sp
	strd	r2, r3, [sp, #8]
	bl	flipper_format_stream_write_value_line
	add	sp, sp, #20
	@ sp needed
	ldr	pc, [sp], #4
	.size	flipper_format_write_string_cstr, .-flipper_format_write_string_cstr
	.section	.text.flipper_format_read_hex_uint64,"ax",%progbits
	.align	1
	.global	flipper_format_read_hex_uint64
	.syntax unified
	.thumb
	.thumb_func
	.type	flipper_format_read_hex_uint64, %function
flipper_format_read_hex_uint64:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r4, lr}
	cbnz	r0, .L51
	mov	ip, #2
	.syntax unified
	sukima569:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L51:
	ldrb	r4, [r0, #4]	@ zero_extendqisi2
	strd	r3, r4, [sp]
	mov	r3, r2
	ldr	r0, [r0]
	movs	r2, #6
	bl	flipper_format_stream_read_value_line
	add	sp, sp, #8
	@ sp needed
	pop	{r4, pc}
	.size	flipper_format_read_hex_uint64, .-flipper_format_read_hex_uint64
	.section	.text.flipper_format_write_hex_uint64,"ax",%progbits
	.align	1
	.global	flipper_format_write_hex_uint64
	.syntax unified
	.thumb
	.thumb_func
	.type	flipper_format_write_hex_uint64, %function
flipper_format_write_hex_uint64:
	@ args = 0, pretend = 0, frame = 16
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r2, r3, r4, lr}
	cbnz	r0, .L53
	mov	ip, #2
	.syntax unified
	sukima597:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L53:
	str	r1, [sp]
	movs	r1, #6
	strb	r1, [sp, #4]
	ldr	r0, [r0]
	mov	r1, sp
	strd	r2, r3, [sp, #8]
	bl	flipper_format_stream_write_value_line
	add	sp, sp, #20
	@ sp needed
	ldr	pc, [sp], #4
	.size	flipper_format_write_hex_uint64, .-flipper_format_write_hex_uint64
	.section	.text.flipper_format_read_uint32,"ax",%progbits
	.align	1
	.global	flipper_format_read_uint32
	.syntax unified
	.thumb
	.thumb_func
	.type	flipper_format_read_uint32, %function
flipper_format_read_uint32:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r4, lr}
	cbnz	r0, .L55
	bl	flipper_format_read_uint32.part.0
.L55:
	ldrb	r4, [r0, #4]	@ zero_extendqisi2
	strd	r3, r4, [sp]
	mov	r3, r2
	ldr	r0, [r0]
	movs	r2, #5
	bl	flipper_format_stream_read_value_line
	add	sp, sp, #8
	@ sp needed
	pop	{r4, pc}
	.size	flipper_format_read_uint32, .-flipper_format_read_uint32
	.section	.rodata.flipper_format_read_header.str1.1,"aMS",%progbits,1
.LC0:
	.ascii	"Filetype\000"
.LC1:
	.ascii	"Version\000"
	.section	.text.flipper_format_read_header,"ax",%progbits
	.align	1
	.global	flipper_format_read_header
	.syntax unified
	.thumb
	.thumb_func
	.type	flipper_format_read_header, %function
flipper_format_read_header:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, lr}
	mov	r5, r2
	mov	r4, r0
	cbnz	r0, .L57
	mov	ip, #2
	.syntax unified
	sukima655:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L57:
	mov	r2, r1
	ldr	r1, .L60
	bl	flipper_format_read_string
	cbz	r0, .L58
	ldr	r1, .L60+4
	movs	r3, #1
	mov	r2, r5
	mov	r0, r4
	bl	flipper_format_read_uint32
.L58:
	and	r0, r0, #1
	pop	{r3, r4, r5, pc}
.L61:
	.align	2
.L60:
	.word	.LC0
	.word	.LC1
	.size	flipper_format_read_header, .-flipper_format_read_header
	.section	.text.flipper_format_write_uint32,"ax",%progbits
	.align	1
	.global	flipper_format_write_uint32
	.syntax unified
	.thumb
	.thumb_func
	.type	flipper_format_write_uint32, %function
flipper_format_write_uint32:
	@ args = 0, pretend = 0, frame = 16
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r2, r3, r4, lr}
	cbnz	r0, .L63
	bl	flipper_format_write_uint32.part.0
.L63:
	str	r1, [sp]
	movs	r1, #5
	strb	r1, [sp, #4]
	ldr	r0, [r0]
	mov	r1, sp
	strd	r2, r3, [sp, #8]
	bl	flipper_format_stream_write_value_line
	add	sp, sp, #20
	@ sp needed
	ldr	pc, [sp], #4
	.size	flipper_format_write_uint32, .-flipper_format_write_uint32
	.section	.text.flipper_format_write_header_cstr,"ax",%progbits
	.align	1
	.global	flipper_format_write_header_cstr
	.syntax unified
	.thumb
	.thumb_func
	.type	flipper_format_write_header_cstr, %function
flipper_format_write_header_cstr:
	@ args = 0, pretend = 0, frame = 8
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r4, lr}
	mov	r4, r0
	str	r2, [sp, #4]
	cbnz	r0, .L65
	bl	flipper_format_write_header_cstr.part.0
.L65:
	mov	r2, r1
	ldr	r1, .L68
	bl	flipper_format_write_string_cstr
	cbz	r0, .L66
	ldr	r1, .L68+4
	movs	r3, #1
	add	r2, sp, #4
	mov	r0, r4
	bl	flipper_format_write_uint32
.L66:
	and	r0, r0, #1
	add	sp, sp, #8
	@ sp needed
	pop	{r4, pc}
.L69:
	.align	2
.L68:
	.word	.LC0
	.word	.LC1
	.size	flipper_format_write_header_cstr, .-flipper_format_write_header_cstr
	.section	.text.flipper_format_write_header,"ax",%progbits
	.align	1
	.global	flipper_format_write_header
	.syntax unified
	.thumb
	.thumb_func
	.type	flipper_format_write_header, %function
flipper_format_write_header:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, lr}
	mov	r4, r0
	mov	r5, r2
	mov	r0, r1
	cbnz	r4, .L71
	mov	ip, #2
	.syntax unified
	sukima774:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L71:
	bl	furi_string_get_cstr
	mov	r2, r5
	mov	r1, r0
	mov	r0, r4
	pop	{r3, r4, r5, lr}
	b	flipper_format_write_header_cstr
	.size	flipper_format_write_header, .-flipper_format_write_header
	.section	.text.flipper_format_read_int32,"ax",%progbits
	.align	1
	.global	flipper_format_read_int32
	.syntax unified
	.thumb
	.thumb_func
	.type	flipper_format_read_int32, %function
flipper_format_read_int32:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r4, lr}
	ldrb	r4, [r0, #4]	@ zero_extendqisi2
	strd	r3, r4, [sp]
	mov	r3, r2
	ldr	r0, [r0]
	movs	r2, #4
	bl	flipper_format_stream_read_value_line
	add	sp, sp, #8
	@ sp needed
	pop	{r4, pc}
	.size	flipper_format_read_int32, .-flipper_format_read_int32
	.section	.text.flipper_format_write_int32,"ax",%progbits
	.align	1
	.global	flipper_format_write_int32
	.syntax unified
	.thumb
	.thumb_func
	.type	flipper_format_write_int32, %function
flipper_format_write_int32:
	@ args = 0, pretend = 0, frame = 16
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r2, r3, r4, lr}
	cbnz	r0, .L74
	bl	flipper_format_write_int32.part.0
.L74:
	str	r1, [sp]
	movs	r1, #4
	strb	r1, [sp, #4]
	ldr	r0, [r0]
	mov	r1, sp
	strd	r2, r3, [sp, #8]
	bl	flipper_format_stream_write_value_line
	add	sp, sp, #20
	@ sp needed
	ldr	pc, [sp], #4
	.size	flipper_format_write_int32, .-flipper_format_write_int32
	.section	.text.flipper_format_read_bool,"ax",%progbits
	.align	1
	.global	flipper_format_read_bool
	.syntax unified
	.thumb
	.thumb_func
	.type	flipper_format_read_bool, %function
flipper_format_read_bool:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r4, lr}
	ldrb	r4, [r0, #4]	@ zero_extendqisi2
	strd	r3, r4, [sp]
	mov	r3, r2
	ldr	r0, [r0]
	movs	r2, #7
	bl	flipper_format_stream_read_value_line
	add	sp, sp, #8
	@ sp needed
	pop	{r4, pc}
	.size	flipper_format_read_bool, .-flipper_format_read_bool
	.section	.text.flipper_format_write_bool,"ax",%progbits
	.align	1
	.global	flipper_format_write_bool
	.syntax unified
	.thumb
	.thumb_func
	.type	flipper_format_write_bool, %function
flipper_format_write_bool:
	@ args = 0, pretend = 0, frame = 16
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r2, r3, r4, lr}
	cbnz	r0, .L77
	bl	flipper_format_write_bool.part.0
.L77:
	str	r1, [sp]
	movs	r1, #7
	strb	r1, [sp, #4]
	ldr	r0, [r0]
	mov	r1, sp
	strd	r2, r3, [sp, #8]
	bl	flipper_format_stream_write_value_line
	add	sp, sp, #20
	@ sp needed
	ldr	pc, [sp], #4
	.size	flipper_format_write_bool, .-flipper_format_write_bool
	.section	.text.flipper_format_read_float,"ax",%progbits
	.align	1
	.global	flipper_format_read_float
	.syntax unified
	.thumb
	.thumb_func
	.type	flipper_format_read_float, %function
flipper_format_read_float:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r4, lr}
	ldrb	r4, [r0, #4]	@ zero_extendqisi2
	strd	r3, r4, [sp]
	mov	r3, r2
	ldr	r0, [r0]
	movs	r2, #3
	bl	flipper_format_stream_read_value_line
	add	sp, sp, #8
	@ sp needed
	pop	{r4, pc}
	.size	flipper_format_read_float, .-flipper_format_read_float
	.section	.text.flipper_format_write_float,"ax",%progbits
	.align	1
	.global	flipper_format_write_float
	.syntax unified
	.thumb
	.thumb_func
	.type	flipper_format_write_float, %function
flipper_format_write_float:
	@ args = 0, pretend = 0, frame = 16
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r2, r3, r4, lr}
	cbnz	r0, .L80
	bl	flipper_format_write_float.part.0
.L80:
	str	r1, [sp]
	movs	r1, #3
	strb	r1, [sp, #4]
	ldr	r0, [r0]
	mov	r1, sp
	strd	r2, r3, [sp, #8]
	bl	flipper_format_stream_write_value_line
	add	sp, sp, #20
	@ sp needed
	ldr	pc, [sp], #4
	.size	flipper_format_write_float, .-flipper_format_write_float
	.section	.text.flipper_format_read_hex,"ax",%progbits
	.align	1
	.global	flipper_format_read_hex
	.syntax unified
	.thumb
	.thumb_func
	.type	flipper_format_read_hex, %function
flipper_format_read_hex:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r4, lr}
	ldrb	r4, [r0, #4]	@ zero_extendqisi2
	strd	r3, r4, [sp]
	mov	r3, r2
	ldr	r0, [r0]
	movs	r2, #2
	bl	flipper_format_stream_read_value_line
	add	sp, sp, #8
	@ sp needed
	pop	{r4, pc}
	.size	flipper_format_read_hex, .-flipper_format_read_hex
	.section	.text.flipper_format_write_hex,"ax",%progbits
	.align	1
	.global	flipper_format_write_hex
	.syntax unified
	.thumb
	.thumb_func
	.type	flipper_format_write_hex, %function
flipper_format_write_hex:
	@ args = 0, pretend = 0, frame = 16
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r2, r3, r4, lr}
	cbnz	r0, .L83
	bl	flipper_format_write_hex.part.0
.L83:
	str	r1, [sp]
	movs	r1, #2
	strb	r1, [sp, #4]
	ldr	r0, [r0]
	mov	r1, sp
	strd	r2, r3, [sp, #8]
	bl	flipper_format_stream_write_value_line
	add	sp, sp, #20
	@ sp needed
	ldr	pc, [sp], #4
	.size	flipper_format_write_hex, .-flipper_format_write_hex
	.section	.text.flipper_format_write_comment_cstr,"ax",%progbits
	.align	1
	.global	flipper_format_write_comment_cstr
	.syntax unified
	.thumb
	.thumb_func
	.type	flipper_format_write_comment_cstr, %function
flipper_format_write_comment_cstr:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, lr}
	cbnz	r0, .L85
	bl	flipper_format_write_comment_cstr.part.0
.L85:
	pop	{r3, lr}
	ldr	r0, [r0]
	b	flipper_format_stream_write_comment_cstr
	.size	flipper_format_write_comment_cstr, .-flipper_format_write_comment_cstr
	.section	.text.flipper_format_write_comment,"ax",%progbits
	.align	1
	.global	flipper_format_write_comment
	.syntax unified
	.thumb
	.thumb_func
	.type	flipper_format_write_comment, %function
flipper_format_write_comment:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	mov	r4, r0
	mov	r0, r1
	cbnz	r4, .L87
	mov	ip, #2
	.syntax unified
	sukima1014:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L87:
	bl	furi_string_get_cstr
	mov	r1, r0
	mov	r0, r4
	pop	{r4, lr}
	b	flipper_format_write_comment_cstr
	.size	flipper_format_write_comment, .-flipper_format_write_comment
	.section	.text.flipper_format_write_empty_line,"ax",%progbits
	.align	1
	.global	flipper_format_write_empty_line
	.syntax unified
	.thumb
	.thumb_func
	.type	flipper_format_write_empty_line, %function
flipper_format_write_empty_line:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, lr}
	cbnz	r0, .L89
	mov	ip, #2
	.syntax unified
	sukima1037:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L89:
	pop	{r3, lr}
	ldr	r0, [r0]
	b	flipper_format_stream_write_eol
	.size	flipper_format_write_empty_line, .-flipper_format_write_empty_line
	.section	.text.flipper_format_delete_key,"ax",%progbits
	.align	1
	.global	flipper_format_delete_key
	.syntax unified
	.thumb
	.thumb_func
	.type	flipper_format_delete_key, %function
flipper_format_delete_key:
	@ args = 0, pretend = 0, frame = 16
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r2, r3, r4, lr}
	cbnz	r0, .L91
	mov	ip, #2
	.syntax unified
	sukima1057:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L91:
	movs	r3, #0
	ldrb	r2, [r0, #4]	@ zero_extendqisi2
	str	r1, [sp]
	ldr	r0, [r0]
	strb	r3, [sp, #4]
	mov	r1, sp
	strd	r3, r3, [sp, #8]
	bl	flipper_format_stream_delete_key_and_write
	add	sp, sp, #20
	@ sp needed
	ldr	pc, [sp], #4
	.size	flipper_format_delete_key, .-flipper_format_delete_key
	.section	.text.flipper_format_update_string,"ax",%progbits
	.align	1
	.global	flipper_format_update_string
	.syntax unified
	.thumb
	.thumb_func
	.type	flipper_format_update_string, %function
flipper_format_update_string:
	@ args = 0, pretend = 0, frame = 16
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, lr}
	mov	r4, r0
	sub	sp, sp, #20
	mov	r0, r2
	cbnz	r4, .L93
	bl	flipper_format_update_string.part.0
.L93:
	movs	r5, #1
	str	r1, [sp]
	strb	r5, [sp, #4]
	bl	furi_string_get_cstr
	ldrb	r2, [r4, #4]	@ zero_extendqisi2
	strd	r0, r5, [sp, #8]
	mov	r1, sp
	ldr	r0, [r4]
	bl	flipper_format_stream_delete_key_and_write
	add	sp, sp, #20
	@ sp needed
	pop	{r4, r5, pc}
	.size	flipper_format_update_string, .-flipper_format_update_string
	.section	.text.flipper_format_update_string_cstr,"ax",%progbits
	.align	1
	.global	flipper_format_update_string_cstr
	.syntax unified
	.thumb
	.thumb_func
	.type	flipper_format_update_string_cstr, %function
flipper_format_update_string_cstr:
	@ args = 0, pretend = 0, frame = 16
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r2, r3, r4, lr}
	cbnz	r0, .L95
	bl	flipper_format_update_string_cstr.part.0
.L95:
	movs	r3, #1
	strd	r2, r3, [sp, #8]
	str	r1, [sp]
	ldrb	r2, [r0, #4]	@ zero_extendqisi2
	ldr	r0, [r0]
	strb	r3, [sp, #4]
	mov	r1, sp
	bl	flipper_format_stream_delete_key_and_write
	add	sp, sp, #20
	@ sp needed
	ldr	pc, [sp], #4
	.size	flipper_format_update_string_cstr, .-flipper_format_update_string_cstr
	.section	.text.flipper_format_update_uint32,"ax",%progbits
	.align	1
	.global	flipper_format_update_uint32
	.syntax unified
	.thumb
	.thumb_func
	.type	flipper_format_update_uint32, %function
flipper_format_update_uint32:
	@ args = 0, pretend = 0, frame = 16
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r2, r3, r4, lr}
	cbnz	r0, .L97
	bl	flipper_format_update_uint32.part.0
.L97:
	str	r1, [sp]
	movs	r1, #5
	strd	r2, r3, [sp, #8]
	strb	r1, [sp, #4]
	ldrb	r2, [r0, #4]	@ zero_extendqisi2
	ldr	r0, [r0]
	mov	r1, sp
	bl	flipper_format_stream_delete_key_and_write
	add	sp, sp, #20
	@ sp needed
	ldr	pc, [sp], #4
	.size	flipper_format_update_uint32, .-flipper_format_update_uint32
	.section	.text.flipper_format_update_int32,"ax",%progbits
	.align	1
	.global	flipper_format_update_int32
	.syntax unified
	.thumb
	.thumb_func
	.type	flipper_format_update_int32, %function
flipper_format_update_int32:
	@ args = 0, pretend = 0, frame = 16
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r2, r3, r4, lr}
	str	r1, [sp]
	movs	r1, #4
	strd	r2, r3, [sp, #8]
	strb	r1, [sp, #4]
	ldrb	r2, [r0, #4]	@ zero_extendqisi2
	ldr	r0, [r0]
	mov	r1, sp
	bl	flipper_format_stream_delete_key_and_write
	add	sp, sp, #20
	@ sp needed
	ldr	pc, [sp], #4
	.size	flipper_format_update_int32, .-flipper_format_update_int32
	.section	.text.flipper_format_update_bool,"ax",%progbits
	.align	1
	.global	flipper_format_update_bool
	.syntax unified
	.thumb
	.thumb_func
	.type	flipper_format_update_bool, %function
flipper_format_update_bool:
	@ args = 0, pretend = 0, frame = 16
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r2, r3, r4, lr}
	str	r1, [sp]
	movs	r1, #7
	strd	r2, r3, [sp, #8]
	strb	r1, [sp, #4]
	ldrb	r2, [r0, #4]	@ zero_extendqisi2
	ldr	r0, [r0]
	mov	r1, sp
	bl	flipper_format_stream_delete_key_and_write
	add	sp, sp, #20
	@ sp needed
	ldr	pc, [sp], #4
	.size	flipper_format_update_bool, .-flipper_format_update_bool
	.section	.text.flipper_format_update_float,"ax",%progbits
	.align	1
	.global	flipper_format_update_float
	.syntax unified
	.thumb
	.thumb_func
	.type	flipper_format_update_float, %function
flipper_format_update_float:
	@ args = 0, pretend = 0, frame = 16
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r2, r3, r4, lr}
	str	r1, [sp]
	movs	r1, #3
	strd	r2, r3, [sp, #8]
	strb	r1, [sp, #4]
	ldrb	r2, [r0, #4]	@ zero_extendqisi2
	ldr	r0, [r0]
	mov	r1, sp
	bl	flipper_format_stream_delete_key_and_write
	add	sp, sp, #20
	@ sp needed
	ldr	pc, [sp], #4
	.size	flipper_format_update_float, .-flipper_format_update_float
	.section	.text.flipper_format_update_hex,"ax",%progbits
	.align	1
	.global	flipper_format_update_hex
	.syntax unified
	.thumb
	.thumb_func
	.type	flipper_format_update_hex, %function
flipper_format_update_hex:
	@ args = 0, pretend = 0, frame = 16
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r2, r3, r4, lr}
	str	r1, [sp]
	movs	r1, #2
	strd	r2, r3, [sp, #8]
	strb	r1, [sp, #4]
	ldrb	r2, [r0, #4]	@ zero_extendqisi2
	ldr	r0, [r0]
	mov	r1, sp
	bl	flipper_format_stream_delete_key_and_write
	add	sp, sp, #20
	@ sp needed
	ldr	pc, [sp], #4
	.size	flipper_format_update_hex, .-flipper_format_update_hex
	.section	.text.flipper_format_insert_or_update_string,"ax",%progbits
	.align	1
	.global	flipper_format_insert_or_update_string
	.syntax unified
	.thumb
	.thumb_func
	.type	flipper_format_insert_or_update_string, %function
flipper_format_insert_or_update_string:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, lr}
	mov	r4, r0
	mov	r5, r1
	mov	r6, r2
	bl	flipper_format_key_exist
	cbnz	r0, .L103
	mov	r0, r4
	bl	flipper_format_seek_to_end
	mov	r2, r6
	mov	r1, r5
	mov	r0, r4
	pop	{r4, r5, r6, lr}
	b	flipper_format_write_string
.L103:
	mov	r2, r6
	mov	r1, r5
	mov	r0, r4
	pop	{r4, r5, r6, lr}
	b	flipper_format_update_string
	.size	flipper_format_insert_or_update_string, .-flipper_format_insert_or_update_string
	.section	.text.flipper_format_insert_or_update_string_cstr,"ax",%progbits
	.align	1
	.global	flipper_format_insert_or_update_string_cstr
	.syntax unified
	.thumb
	.thumb_func
	.type	flipper_format_insert_or_update_string_cstr, %function
flipper_format_insert_or_update_string_cstr:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, lr}
	mov	r4, r0
	mov	r5, r1
	mov	r6, r2
	bl	flipper_format_key_exist
	cbnz	r0, .L105
	mov	r0, r4
	bl	flipper_format_seek_to_end
	mov	r2, r6
	mov	r1, r5
	mov	r0, r4
	pop	{r4, r5, r6, lr}
	b	flipper_format_write_string_cstr
.L105:
	mov	r2, r6
	mov	r1, r5
	mov	r0, r4
	pop	{r4, r5, r6, lr}
	b	flipper_format_update_string_cstr
	.size	flipper_format_insert_or_update_string_cstr, .-flipper_format_insert_or_update_string_cstr
	.section	.text.flipper_format_insert_or_update_uint32,"ax",%progbits
	.align	1
	.global	flipper_format_insert_or_update_uint32
	.syntax unified
	.thumb
	.thumb_func
	.type	flipper_format_insert_or_update_uint32, %function
flipper_format_insert_or_update_uint32:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, r8, lr}
	mov	r4, r0
	mov	r5, r1
	mov	r6, r2
	mov	r7, r3
	bl	flipper_format_key_exist
	cbnz	r0, .L107
	mov	r0, r4
	bl	flipper_format_seek_to_end
	mov	r3, r7
	mov	r2, r6
	mov	r1, r5
	mov	r0, r4
	pop	{r4, r5, r6, r7, r8, lr}
	b	flipper_format_write_uint32
.L107:
	mov	r3, r7
	mov	r2, r6
	mov	r1, r5
	mov	r0, r4
	pop	{r4, r5, r6, r7, r8, lr}
	b	flipper_format_update_uint32
	.size	flipper_format_insert_or_update_uint32, .-flipper_format_insert_or_update_uint32
	.section	.text.flipper_format_insert_or_update_int32,"ax",%progbits
	.align	1
	.global	flipper_format_insert_or_update_int32
	.syntax unified
	.thumb
	.thumb_func
	.type	flipper_format_insert_or_update_int32, %function
flipper_format_insert_or_update_int32:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, r8, lr}
	mov	r4, r0
	mov	r5, r1
	mov	r6, r2
	mov	r7, r3
	bl	flipper_format_key_exist
	cbnz	r0, .L109
	mov	r0, r4
	bl	flipper_format_seek_to_end
	mov	r3, r7
	mov	r2, r6
	mov	r1, r5
	mov	r0, r4
	pop	{r4, r5, r6, r7, r8, lr}
	b	flipper_format_write_int32
.L109:
	mov	r3, r7
	mov	r2, r6
	mov	r1, r5
	mov	r0, r4
	pop	{r4, r5, r6, r7, r8, lr}
	b	flipper_format_update_int32
	.size	flipper_format_insert_or_update_int32, .-flipper_format_insert_or_update_int32
	.section	.text.flipper_format_insert_or_update_bool,"ax",%progbits
	.align	1
	.global	flipper_format_insert_or_update_bool
	.syntax unified
	.thumb
	.thumb_func
	.type	flipper_format_insert_or_update_bool, %function
flipper_format_insert_or_update_bool:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, r8, lr}
	mov	r4, r0
	mov	r5, r1
	mov	r6, r2
	mov	r7, r3
	bl	flipper_format_key_exist
	cbnz	r0, .L111
	mov	r0, r4
	bl	flipper_format_seek_to_end
	mov	r3, r7
	mov	r2, r6
	mov	r1, r5
	mov	r0, r4
	pop	{r4, r5, r6, r7, r8, lr}
	b	flipper_format_write_bool
.L111:
	mov	r3, r7
	mov	r2, r6
	mov	r1, r5
	mov	r0, r4
	pop	{r4, r5, r6, r7, r8, lr}
	b	flipper_format_update_bool
	.size	flipper_format_insert_or_update_bool, .-flipper_format_insert_or_update_bool
	.section	.text.flipper_format_insert_or_update_float,"ax",%progbits
	.align	1
	.global	flipper_format_insert_or_update_float
	.syntax unified
	.thumb
	.thumb_func
	.type	flipper_format_insert_or_update_float, %function
flipper_format_insert_or_update_float:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, r8, lr}
	mov	r4, r0
	mov	r5, r1
	mov	r6, r2
	mov	r7, r3
	bl	flipper_format_key_exist
	cbnz	r0, .L113
	mov	r0, r4
	bl	flipper_format_seek_to_end
	mov	r3, r7
	mov	r2, r6
	mov	r1, r5
	mov	r0, r4
	pop	{r4, r5, r6, r7, r8, lr}
	b	flipper_format_write_float
.L113:
	mov	r3, r7
	mov	r2, r6
	mov	r1, r5
	mov	r0, r4
	pop	{r4, r5, r6, r7, r8, lr}
	b	flipper_format_update_float
	.size	flipper_format_insert_or_update_float, .-flipper_format_insert_or_update_float
	.section	.text.flipper_format_insert_or_update_hex,"ax",%progbits
	.align	1
	.global	flipper_format_insert_or_update_hex
	.syntax unified
	.thumb
	.thumb_func
	.type	flipper_format_insert_or_update_hex, %function
flipper_format_insert_or_update_hex:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, r8, lr}
	mov	r4, r0
	mov	r5, r1
	mov	r6, r2
	mov	r7, r3
	bl	flipper_format_key_exist
	cbnz	r0, .L115
	mov	r0, r4
	bl	flipper_format_seek_to_end
	mov	r3, r7
	mov	r2, r6
	mov	r1, r5
	mov	r0, r4
	pop	{r4, r5, r6, r7, r8, lr}
	b	flipper_format_write_hex
.L115:
	mov	r3, r7
	mov	r2, r6
	mov	r1, r5
	mov	r0, r4
	pop	{r4, r5, r6, r7, r8, lr}
	b	flipper_format_update_hex
	.size	flipper_format_insert_or_update_hex, .-flipper_format_insert_or_update_hex
