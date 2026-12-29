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
	.thumb_set flipper_format_update_string_cstr.part.0,flipper_format_seek_to_end.part.0
	.thumb_set flipper_format_update_string.part.0,flipper_format_seek_to_end.part.0
	.thumb_set flipper_format_write_comment_cstr.part.0,flipper_format_seek_to_end.part.0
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
	.section	.text.flipper_format_insert_or_update,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	flipper_format_insert_or_update, %function
flipper_format_insert_or_update:
	@ args = 0, pretend = 0, frame = 16
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, lr}
	sub	sp, sp, #20
	lsrs	r5, r3, #16
	uxth	r3, r3
	mov	r4, r0
	str	r1, [sp]
	strb	r5, [sp, #4]
	str	r2, [sp, #8]
	str	r3, [sp, #12]
	bl	flipper_format_key_exist
	cbnz	r0, .L43
	mov	r0, r4
	bl	flipper_format_seek_to_end
	ldr	r0, [r4]
	mov	r1, sp
	bl	flipper_format_stream_write_value_line
.L44:
	add	sp, sp, #20
	@ sp needed
	pop	{r4, r5, pc}
.L43:
	ldrb	r2, [r4, #4]	@ zero_extendqisi2
	ldr	r0, [r4]
	mov	r1, sp
	bl	flipper_format_stream_delete_key_and_write
	b	.L44
	.size	flipper_format_insert_or_update, .-flipper_format_insert_or_update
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
	cbnz	r0, .L46
	mov	ip, #2
	.syntax unified
	sukima504:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L46:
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
	cbnz	r0, .L48
	bl	flipper_format_read_string.part.0
.L48:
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
	cbnz	r4, .L50
	bl	flipper_format_write_string.part.0
.L50:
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
	cbnz	r0, .L52
	bl	flipper_format_write_string_cstr.part.0
.L52:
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
	cbnz	r0, .L54
	mov	ip, #2
	.syntax unified
	sukima614:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L54:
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
	cbnz	r0, .L56
	mov	ip, #2
	.syntax unified
	sukima642:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L56:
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
	cbnz	r0, .L58
	bl	flipper_format_read_uint32.part.0
.L58:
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
	cbnz	r0, .L60
	mov	ip, #2
	.syntax unified
	sukima700:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L60:
	mov	r2, r1
	ldr	r1, .L63
	bl	flipper_format_read_string
	cbz	r0, .L61
	ldr	r1, .L63+4
	movs	r3, #1
	mov	r2, r5
	mov	r0, r4
	bl	flipper_format_read_uint32
.L61:
	and	r0, r0, #1
	pop	{r3, r4, r5, pc}
.L64:
	.align	2
.L63:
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
	cbnz	r0, .L66
	bl	flipper_format_write_uint32.part.0
.L66:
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
	cbnz	r0, .L68
	bl	flipper_format_write_header_cstr.part.0
.L68:
	mov	r2, r1
	ldr	r1, .L71
	bl	flipper_format_write_string_cstr
	cbz	r0, .L69
	ldr	r1, .L71+4
	movs	r3, #1
	add	r2, sp, #4
	mov	r0, r4
	bl	flipper_format_write_uint32
.L69:
	and	r0, r0, #1
	add	sp, sp, #8
	@ sp needed
	pop	{r4, pc}
.L72:
	.align	2
.L71:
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
	cbnz	r4, .L74
	mov	ip, #2
	.syntax unified
	sukima819:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L74:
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
	cbnz	r0, .L77
	mov	ip, #2
	.syntax unified
	sukima864:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L77:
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
	cbnz	r0, .L80
	mov	ip, #2
	.syntax unified
	sukima915:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L80:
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
	cbnz	r0, .L83
	mov	ip, #2
	.syntax unified
	sukima966:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L83:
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
	cbnz	r0, .L86
	mov	ip, #2
	.syntax unified
	sukima1017:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L86:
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
	cbnz	r0, .L88
	bl	flipper_format_write_comment_cstr.part.0
.L88:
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
	cbnz	r4, .L90
	mov	ip, #2
	.syntax unified
	sukima1067:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L90:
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
	cbnz	r0, .L92
	mov	ip, #2
	.syntax unified
	sukima1090:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L92:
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
	cbnz	r0, .L94
	mov	ip, #2
	.syntax unified
	sukima1110:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L94:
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
	cbnz	r4, .L96
	bl	flipper_format_update_string.part.0
.L96:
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
	cbnz	r0, .L98
	bl	flipper_format_update_string_cstr.part.0
.L98:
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
	cbnz	r0, .L100
	mov	ip, #2
	.syntax unified
	sukima1207:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L100:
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
	cbnz	r0, .L106
	mov	r0, r4
	bl	flipper_format_seek_to_end
	mov	r2, r6
	mov	r1, r5
	mov	r0, r4
	pop	{r4, r5, r6, lr}
	b	flipper_format_write_string
.L106:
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
	cbnz	r0, .L108
	mov	r0, r4
	bl	flipper_format_seek_to_end
	mov	r2, r6
	mov	r1, r5
	mov	r0, r4
	pop	{r4, r5, r6, lr}
	b	flipper_format_write_string_cstr
.L108:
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
	@ link register save eliminated.
	orr	r3, r3, #327680
	b	flipper_format_insert_or_update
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
	@ link register save eliminated.
	orr	r3, r3, #262144
	b	flipper_format_insert_or_update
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
	@ link register save eliminated.
	orr	r3, r3, #458752
	b	flipper_format_insert_or_update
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
	@ link register save eliminated.
	orr	r3, r3, #196608
	b	flipper_format_insert_or_update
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
	@ link register save eliminated.
	orr	r3, r3, #131072
	b	flipper_format_insert_or_update
	.size	flipper_format_insert_or_update_hex, .-flipper_format_insert_or_update_hex
	.section	.text.flipper_format_read_field,"ax",%progbits
	.align	1
	.global	flipper_format_read_field
	.syntax unified
	.thumb
	.thumb_func
	.type	flipper_format_read_field, %function
flipper_format_read_field:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r2, r4, r5, lr}
	ldrb	r5, [r0, #4]	@ zero_extendqisi2
	ldrh	r4, [r2, #6]
	str	r5, [sp, #4]
	ldrb	r5, [r2, #5]	@ zero_extendqisi2
	str	r5, [sp]
	ldrb	r2, [r2, #4]	@ zero_extendqisi2
	ldr	r0, [r0]
	add	r3, r3, r4
	bl	flipper_format_stream_read_value_line
	add	sp, sp, #12
	@ sp needed
	pop	{r4, r5, pc}
	.size	flipper_format_read_field, .-flipper_format_read_field
	.section	.text.flipper_format_write_field,"ax",%progbits
	.align	1
	.global	flipper_format_write_field
	.syntax unified
	.thumb
	.thumb_func
	.type	flipper_format_write_field, %function
flipper_format_write_field:
	@ args = 0, pretend = 0, frame = 16
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r2, r3, r4, lr}
	str	r1, [sp]
	ldrb	r1, [r2, #4]	@ zero_extendqisi2
	strb	r1, [sp, #4]
	ldrh	r1, [r2, #6]
	ldr	r0, [r0]
	add	r3, r3, r1
	str	r3, [sp, #8]
	mov	r1, sp
	ldrb	r3, [r2, #5]	@ zero_extendqisi2
	str	r3, [sp, #12]
	bl	flipper_format_stream_write_value_line
	add	sp, sp, #20
	@ sp needed
	ldr	pc, [sp], #4
	.size	flipper_format_write_field, .-flipper_format_write_field
	.section	.text.flipper_format_read_fields,"ax",%progbits
	.align	1
	.global	flipper_format_read_fields
	.syntax unified
	.thumb
	.thumb_func
	.type	flipper_format_read_fields, %function
flipper_format_read_fields:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, r8, lr}
	mov	r7, r0
	mov	r5, r1
	mov	r6, r2
	mov	r8, r3
	movs	r4, #0
.L117:
	cmp	r4, r6
	bne	.L119
	movs	r0, #1
.L118:
	pop	{r4, r5, r6, r7, r8, pc}
.L119:
	ldr	r1, [r5, r4, lsl #3]
	mov	r3, r8
	add	r2, r5, r4, lsl #3
	mov	r0, r7
	bl	flipper_format_read_field
	cmp	r0, #0
	beq	.L118
	adds	r4, r4, #1
	b	.L117
	.size	flipper_format_read_fields, .-flipper_format_read_fields
	.section	.text.flipper_format_write_fields,"ax",%progbits
	.align	1
	.global	flipper_format_write_fields
	.syntax unified
	.thumb
	.thumb_func
	.type	flipper_format_write_fields, %function
flipper_format_write_fields:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, r8, lr}
	mov	r7, r0
	mov	r5, r1
	mov	r6, r2
	mov	r8, r3
	movs	r4, #0
.L124:
	cmp	r4, r6
	bne	.L126
	movs	r0, #1
.L125:
	pop	{r4, r5, r6, r7, r8, pc}
.L126:
	ldr	r1, [r5, r4, lsl #3]
	mov	r3, r8
	add	r2, r5, r4, lsl #3
	mov	r0, r7
	bl	flipper_format_write_field
	cmp	r0, #0
	beq	.L125
	adds	r4, r4, #1
	b	.L124
	.size	flipper_format_write_fields, .-flipper_format_write_fields
