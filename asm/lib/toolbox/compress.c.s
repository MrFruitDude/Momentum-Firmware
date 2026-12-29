@ Main firmware build of lib/toolbox/compress.c
@ hand-written: compress_icon_unpack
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
	.file	"compress.c"
	.text
@ static bool compress_icon_unpack(const uint8_t* in, size_t in_size, uint8_t* out, size_t out_size)
@
@ heatshrink with a window of 256 and up to 16 bytes at once: a 1 and a byte (9 bits), or a 0,
@ distance - 1 with 8 bits and size - 1 with 4 bits (13 bits). The output is also the window.
@ Copies whole words when the distance allows it, so up to 3 bytes after the last one are written.
@ The caller has room for them (COMPRESS_ICON_SPARE_SIZE).
@
@ r0 next input byte    r1 end of the input    r2 next output byte   r3 end of the output
@ r4 bits, next one highest, zeros after the last one   r5 number of bits in r4, minus 13
@ r6 start of the output   r7 byte or where to copy from   r12 end of the copy   lr data
	.section	.text.compress_icon_unpack,"ax",%progbits
	.p2align	3
	.syntax unified
	.thumb
	.thumb_func
	.type	compress_icon_unpack, %function
compress_icon_unpack:
	push	{r4, r5, r6, r7, lr}
	add	r1, r1, r0
	add	r3, r3, r2
	mov	r6, r2
	movs	r4, #0
	mvn	r5, #12				@ no bits yet
	b	.Licon_refill

	.p2align	3
.Licon_byte:
	lsrs	r7, r4, #24
	lsls	r4, r4, #8
	strb	r7, [r2], #1
	subs	r5, r5, #9
	bge	.Licon_item
.Licon_refill:					@ 0 to 12 bits left
	subs	r7, r1, r0
	cmp	r7, #2
	blo	.Licon_last
	ldrh	r7, [r0], #2
	rsb	r12, r5, #3			@ 16 - bits in r4
	rev16	r7, r7
	lsl	r7, r7, r12
	orrs	r4, r4, r7
	adds	r5, r5, #16
.Licon_item:					@ at least 13 bits, or a byte with at least 9
	lsls	r4, r4, #1
	bcc	.Licon_copy
	cmp	r2, r3
	bne	.Licon_byte
.Licon_full:
	movs	r0, #0
	pop	{r4, r5, r6, r7, pc}

.Licon_copy:
	lsrs	r7, r4, #24			@ distance - 1
	lsls	r4, r4, #8
	add	r12, r2, r4, lsr #28
	add	r12, r12, #1
	lsls	r4, r4, #4
	cmp	r12, r3
	bhi	.Licon_full
	cmp	r7, #3
	sub	r7, r2, r7
	sub	r7, r7, #1			@ keeps the flags
	blo	.Licon_near
	cmp	r7, r6
	blo	.Licon_empty
.Licon_words:
	ldr	lr, [r7], #4
	str	lr, [r2], #4
	cmp	r2, r12
	blo	.Licon_words
	mov	r2, r12
	subs	r5, r5, #13
	bge	.Licon_item
	b	.Licon_refill

	@ Distance 1 to 3, or from before the first byte, where the window is empty
.Licon_near:
	cmp	r7, r6
.Licon_empty:
	ite	hs
	ldrbhs	lr, [r7]
	movlo	lr, #0
	adds	r7, r7, #1
	strb	lr, [r2], #1
	cmp	r2, r12
	blo	.Licon_near
	subs	r5, r5, #13
	bge	.Licon_item
	b	.Licon_refill

.Licon_last:					@ r7 = 0 or 1 bytes of input
	cbz	r7, .Licon_end
	ldrb	r7, [r0], #1
	rsb	r12, r5, #11			@ 24 - bits in r4
	lsl	r7, r7, r12
	orrs	r4, r4, r7
	adds	r5, r5, #8
	bpl	.Licon_item
.Licon_end:					@ only a byte can still be complete
	cmn	r5, #4
	blt	.Licon_done
	cmp	r4, #0
	bmi	.Licon_item
.Licon_done:
	movs	r0, #1
	pop	{r4, r5, r6, r7, pc}
	.size	compress_icon_unpack, .-compress_icon_unpack
	.section	.text.memory_stream_io_callback,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	memory_stream_io_callback, %function
memory_stream_io_callback:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, lr}
	mov	r4, r0
	mov	r0, r1
	ldr	r3, [r4, #4]
	cmp	r2, r3
	it	cs
	movcs	r2, r3
	mov	r5, r2
	ldrb	r2, [r4, #8]	@ zero_extendqisi2
	ldr	r3, [r4]
	cbz	r2, .L17
	mov	r2, r5
	mov	r1, r3
.L19:
	bl	memcpy
	ldr	r3, [r4]
	add	r3, r3, r5
	str	r3, [r4]
	ldr	r3, [r4, #4]
	subs	r3, r3, r5
	str	r3, [r4, #4]
	mov	r0, r5
	pop	{r3, r4, r5, pc}
.L17:
	mov	r2, r5
	mov	r0, r3
	b	.L19
	.size	memory_stream_io_callback, .-memory_stream_io_callback
	.section	.text.compress_decoder_poll,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	compress_decoder_poll, %function
compress_decoder_poll:
	@ args = 4, pretend = 0, frame = 8
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r4, r5, r6, r7, r8, lr}
	mov	r6, r0
	mov	r5, r1
	mov	r7, r2
	mov	r8, r3
.L22:
	add	r3, sp, #4
	mov	r2, r7
	mov	r1, r5
	mov	r0, r6
	bl	heatshrink_decoder_poll
	subs	r4, r0, #0
	blt	.L21
	ldr	r2, [sp, #4]
	ldr	r0, [sp, #32]
	mov	r1, r5
	blx	r8
	ldr	r3, [sp, #4]
	cmp	r3, r0
	bne	.L21
	cmp	r4, #1
	beq	.L22
	movs	r0, #1
.L23:
	add	sp, sp, #8
	@ sp needed
	pop	{r4, r5, r6, r7, r8, pc}
.L21:
	movs	r0, #0
	b	.L23
	.size	compress_decoder_poll, .-compress_decoder_poll
	.section	.text.compress_decode_stream_internal,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	compress_decode_stream_internal, %function
compress_decode_stream_internal:
	@ args = 8, pretend = 0, frame = 8
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, r8, r9, r10, fp, lr}
	sub	sp, sp, #20
	mov	r5, r0
	mov	fp, r3
	mov	r0, r1
	movs	r3, #0
	mov	r4, r1
	mov	r10, r2
	str	r3, [sp, #12]
	bl	malloc
	mov	r7, r0
	mov	r0, r4
	bl	malloc
	mov	r6, r0
.L30:
	mov	r2, r4
	mov	r1, r7
	mov	r0, fp
	blx	r10
	mov	r9, #0
	mov	r8, r0
.L27:
	cmp	r9, r8
	bcc	.L29
	cmp	r8, #0
	bne	.L30
.L31:
	mov	r0, r5
	bl	heatshrink_decoder_finish
	cmp	r0, #0
	bne	.L34
	mov	r4, r0
	b	.L32
.L29:
	add	r3, sp, #12
	sub	r2, r8, r9
	add	r1, r7, r9
	mov	r0, r5
	bl	heatshrink_decoder_sink
	cmp	r0, #0
	blt	.L33
	ldr	r3, [sp, #12]
	add	r9, r9, r3
	ldr	r3, [sp, #60]
	str	r3, [sp]
	mov	r2, r4
	ldr	r3, [sp, #56]
	mov	r1, r6
	mov	r0, r5
	bl	compress_decoder_poll
	cmp	r0, #0
	bne	.L27
.L33:
	movs	r4, #1
.L32:
	mov	r0, r7
	bl	free
	mov	r0, r6
	bl	free
	eor	r0, r4, #1
	add	sp, sp, #20
	@ sp needed
	pop	{r4, r5, r6, r7, r8, r9, r10, fp, pc}
.L34:
	blt	.L33
	ldr	r3, [sp, #60]
	str	r3, [sp]
	mov	r2, r4
	ldr	r3, [sp, #56]
	mov	r1, r6
	mov	r0, r5
	bl	compress_decoder_poll
	cmp	r0, #0
	bne	.L31
	b	.L33
	.size	compress_decode_stream_internal, .-compress_decode_stream_internal
	.section	.text.compress_icon_alloc,"ax",%progbits
	.align	1
	.global	compress_icon_alloc
	.syntax unified
	.thumb
	.thumb_func
	.type	compress_icon_alloc, %function
compress_icon_alloc:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, lr}
	mov	r5, r0
	movs	r0, #8
	bl	malloc
	adds	r3, r5, #4
	mov	r4, r0
	str	r3, [r0, #4]
	adds	r0, r5, #7
	bl	malloc
	str	r0, [r4]
	mov	r0, r4
	pop	{r3, r4, r5, pc}
	.size	compress_icon_alloc, .-compress_icon_alloc
	.section	.text.compress_icon_free,"ax",%progbits
	.align	1
	.global	compress_icon_free
	.syntax unified
	.thumb
	.thumb_func
	.type	compress_icon_free, %function
compress_icon_free:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	mov	r4, r0
	cbnz	r0, .L44
	mov	ip, #2
	.syntax unified
	sukima335:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L44:
	ldr	r0, [r0]
	bl	free
	mov	r0, r4
	pop	{r4, lr}
	b	free
	.size	compress_icon_free, .-compress_icon_free
	.section	.text.compress_icon_decode,"ax",%progbits
	.align	1
	.global	compress_icon_decode
	.syntax unified
	.thumb
	.thumb_func
	.type	compress_icon_decode, %function
compress_icon_decode:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, lr}
	mov	r4, r1
	mov	r6, r2
	mov	r5, r0
	cbnz	r0, .L46
.L53:
	mov	ip, #2
	.syntax unified
	sukima361:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L46:
	cmp	r1, #0
	beq	.L53
	cmp	r2, #0
	beq	.L53
	ldrb	r3, [r1]	@ zero_extendqisi2
	cbz	r3, .L49
	ldrd	r2, r3, [r0]
	ldrh	r1, [r1, #2]
	adds	r0, r4, #4
	bl	compress_icon_unpack
	cmp	r0, #0
	beq	.L53
	ldr	r4, [r5]
.L51:
	str	r4, [r6]
	pop	{r4, r5, r6, pc}
.L49:
	adds	r4, r4, #1
	b	.L51
	.size	compress_icon_decode, .-compress_icon_decode
	.section	.text.compress_alloc,"ax",%progbits
	.align	1
	.global	compress_alloc
	.syntax unified
	.thumb
	.thumb_func
	.type	compress_alloc, %function
compress_alloc:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, lr}
	mov	r5, r1
	mov	r4, r0
	cbz	r0, .L55
.L57:
	mov	ip, #2
	.syntax unified
	sukima411:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L55:
	cmp	r1, #0
	beq	.L57
	movs	r0, #12
	bl	malloc
	strd	r5, r4, [r0]
	str	r4, [r0, #8]
	pop	{r3, r4, r5, pc}
	.size	compress_alloc, .-compress_alloc
	.section	.text.compress_free,"ax",%progbits
	.align	1
	.global	compress_free
	.syntax unified
	.thumb
	.thumb_func
	.type	compress_free, %function
compress_free:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	mov	r4, r0
	cbnz	r0, .L59
	mov	ip, #2
	.syntax unified
	sukima438:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L59:
	ldr	r0, [r0, #4]
	cbz	r0, .L60
	bl	heatshrink_encoder_free
.L60:
	ldr	r0, [r4, #8]
	cbz	r0, .L61
	bl	heatshrink_decoder_free
.L61:
	mov	r0, r4
	pop	{r4, lr}
	b	free
	.size	compress_free, .-compress_free
	.section	.text.compress_encode,"ax",%progbits
	.align	1
	.global	compress_encode
	.syntax unified
	.thumb
	.thumb_func
	.type	compress_encode, %function
compress_encode:
	@ args = 8, pretend = 0, frame = 16
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, r8, r9, r10, fp, lr}
	mov	r6, r3
	sub	sp, sp, #20
	ldr	r3, [r0, #4]
	ldr	r10, [sp, #60]
	mov	r4, r0
	mov	r9, r1
	mov	r5, r2
	cbnz	r3, .L69
	ldr	r3, [r0]
	ldrb	r1, [r3, #2]	@ zero_extendqisi2
	ldrb	r0, [r3]	@ zero_extendqisi2
	bl	heatshrink_encoder_alloc
	str	r0, [r4, #4]
.L69:
	ldr	r8, [r4, #4]
	cmp	r8, #0
	bne	.L70
.L91:
	mov	ip, #2
	.syntax unified
	sukima495:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L70:
	cmp	r9, #0
	beq	.L91
	cmp	r5, #0
	beq	.L91
	movs	r7, #0
	mov	r0, r8
	strd	r7, r7, [sp, #4]
	bl	heatshrink_encoder_reset
	movs	r4, #4
.L81:
	add	r3, sp, #4
	subs	r2, r5, r7
	add	r1, r9, r7
	mov	r0, r8
	bl	heatshrink_encoder_sink
	cbnz	r0, .L83
	ldr	fp, [sp, #4]
.L74:
	ldr	r2, [sp, #56]
	add	r3, sp, #8
	subs	r2, r2, r4
	adds	r1, r6, r4
	mov	r0, r8
	bl	heatshrink_encoder_poll
	cmp	r0, #0
	blt	.L83
	ldr	r3, [sp, #8]
	cmp	r0, #1
	add	r4, r4, r3
	beq	.L74
	add	r7, r7, fp
	cmp	r5, r7
	bhi	.L81
	movs	r7, #0
	b	.L73
.L83:
	movs	r7, #1
.L73:
	mov	r0, r8
	bl	heatshrink_encoder_finish
	cmp	r0, #0
	blt	.L76
.L77:
	ldr	r2, [sp, #56]
	add	r3, sp, #8
	subs	r2, r2, r4
	adds	r1, r6, r4
	mov	r0, r8
	bl	heatshrink_encoder_poll
	cmp	r0, #0
	blt	.L76
	ldr	r3, [sp, #8]
	mov	r0, r8
	add	r4, r4, r3
	bl	heatshrink_encoder_finish
	cmp	r0, #0
	bne	.L77
	cbnz	r7, .L76
	adds	r3, r5, #1
	cmp	r4, r3
	bcs	.L76
	movs	r3, #1
	strh	r3, [sp, #12]	@ movhi
	subs	r3, r4, #4
	strh	r3, [sp, #14]	@ movhi
	ldr	r3, [sp, #12]
	str	r3, [r6]	@ unaligned
	str	r4, [r10]
.L78:
	movs	r0, #1
.L89:
	add	sp, sp, #20
	@ sp needed
	pop	{r4, r5, r6, r7, r8, r9, r10, fp, pc}
.L76:
	ldr	r3, [sp, #56]
	cmp	r5, r3
	mov	r3, #0
	bcs	.L79
	mov	r0, r6
	mov	r2, r5
	strb	r3, [r0], #1
	mov	r1, r9
	adds	r5, r5, #1
	bl	memcpy
	str	r5, [r10]
	b	.L78
.L79:
	str	r3, [r10]
	mov	r0, r3
	b	.L89
	.size	compress_encode, .-compress_encode
	.section	.text.compress_decode,"ax",%progbits
	.align	1
	.global	compress_decode
	.syntax unified
	.thumb
	.thumb_func
	.type	compress_decode, %function
compress_decode:
	@ args = 8, pretend = 0, frame = 24
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, r8, r9, lr}
	mov	r6, r3
	ldr	r3, [r0, #8]
	sub	sp, sp, #36
	ldrd	r8, r7, [sp, #64]
	mov	r4, r0
	mov	r5, r1
	mov	r9, r2
	cbnz	r3, .L93
	ldr	r3, [r0]
	ldrb	r2, [r3, #2]	@ zero_extendqisi2
	ldrb	r1, [r3]	@ zero_extendqisi2
	ldrh	r0, [r3, #4]
	bl	heatshrink_decoder_alloc
	str	r0, [r4, #8]
.L93:
	ldr	r4, [r4, #8]
	cbnz	r4, .L94
.L106:
	mov	ip, #2
	.syntax unified
	sukima667:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L94:
	cmp	r5, #0
	beq	.L106
	cmp	r6, #0
	beq	.L106
	cmp	r7, #0
	beq	.L106
	ldrb	r0, [r5]	@ zero_extendqisi2
	cbz	r0, .L98
	adds	r3, r5, #4
	str	r3, [sp, #8]
	ldrh	r3, [r5, #2]
	str	r3, [sp, #12]
	movs	r3, #1
	strb	r3, [sp, #16]
	mov	r0, r4
	movs	r3, #0
	strb	r3, [sp, #28]
	strd	r6, r8, [sp, #20]
	bl	heatshrink_decoder_reset
	ldr	r2, .L107
	add	r3, sp, #20
	strd	r2, r3, [sp]
	mov	r1, #256
	add	r3, sp, #8
	mov	r0, r4
	bl	compress_decode_stream_internal
	cbz	r0, .L100
	ldr	r3, [sp, #24]
	sub	r3, r8, r3
	str	r3, [r7]
.L100:
	add	sp, sp, #36
	@ sp needed
	pop	{r4, r5, r6, r7, r8, r9, pc}
.L98:
	add	r4, r9, #-1
	cmp	r8, r4
	bcc	.L100
	mov	r2, r9
	adds	r1, r5, #1
	mov	r0, r6
	bl	memcpy
	str	r4, [r7]
	movs	r0, #1
	b	.L100
.L108:
	.align	2
.L107:
	.word	memory_stream_io_callback
	.size	compress_decode, .-compress_decode
	.section	.text.compress_decode_streamed,"ax",%progbits
	.align	1
	.global	compress_decode_streamed
	.syntax unified
	.thumb
	.thumb_func
	.type	compress_decode_streamed, %function
compress_decode_streamed:
	@ args = 4, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r4, r5, r6, r7, r8, lr}
	mov	r8, r3
	ldr	r3, [r0, #8]
	ldr	r5, [r0]
	mov	r4, r0
	mov	r6, r1
	mov	r7, r2
	cbnz	r3, .L110
	ldrb	r2, [r5, #2]	@ zero_extendqisi2
	ldrb	r1, [r5]	@ zero_extendqisi2
	ldrh	r0, [r5, #4]
	bl	heatshrink_decoder_alloc
	str	r0, [r4, #8]
.L110:
	ldr	r0, [r4, #8]
	bl	heatshrink_decoder_reset
	ldr	r3, [sp, #32]
	ldrh	r1, [r5, #4]
	strd	r8, r3, [sp]
	mov	r2, r6
	ldr	r0, [r4, #8]
	mov	r3, r7
	bl	compress_decode_stream_internal
	add	sp, sp, #8
	@ sp needed
	pop	{r4, r5, r6, r7, r8, pc}
	.size	compress_decode_streamed, .-compress_decode_streamed
	.section	.text.compress_stream_decoder_alloc,"ax",%progbits
	.align	1
	.global	compress_stream_decoder_alloc
	.syntax unified
	.thumb
	.thumb_func
	.type	compress_stream_decoder_alloc, %function
compress_stream_decoder_alloc:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	cmp	r0, #1
	push	{r0, r1, r4, r5, r6, r7, r8, lr}
	mov	r6, r0
	mov	r5, r1
	mov	r7, r2
	mov	r8, r3
	bls	.L112
.L121:
	mov	ip, #2
	.syntax unified
	sukima797:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L112:
	cmp	r1, #0
	beq	.L121
	movs	r0, #32
	bl	malloc
	movs	r3, #0
	strd	r7, r8, [r0, #16]
	mov	r4, r0
	strb	r6, [r0, #24]
	str	r3, [r0]
	str	r3, [r0, #8]
	cbnz	r6, .L114
	ldrh	r6, [r5, #4]
	str	r6, [r0, #4]
	mov	r0, r6
	bl	malloc
	ldrb	r2, [r5, #2]	@ zero_extendqisi2
	str	r0, [r4, #12]
	ldrb	r1, [r5]	@ zero_extendqisi2
	mov	r0, r6
	bl	heatshrink_decoder_alloc
	cbnz	r0, .L115
.L120:
	ldr	r0, [r4, #12]
	bl	free
	mov	r0, r4
	bl	free
	movs	r4, #0
	b	.L111
.L115:
	str	r0, [r4, #28]
.L111:
	mov	r0, r4
	add	sp, sp, #8
	@ sp needed
	pop	{r4, r5, r6, r7, r8, pc}
.L114:
	ldrh	r6, [r5, #4]
	str	r6, [r0, #4]
	mov	r0, r6
	bl	malloc
	str	r0, [r4, #12]
	str	r8, [sp]
	mov	r1, r0
	mov	r3, r7
	ldr	r0, [r5]
	mov	r2, r6
	bl	gzip_inflate_alloc
	mov	r5, r0
	bl	gzip_inflate_start
	cbnz	r0, .L118
	mov	r0, r5
	bl	gzip_inflate_free
	b	.L120
.L118:
	str	r5, [r4, #28]
	b	.L111
	.size	compress_stream_decoder_alloc, .-compress_stream_decoder_alloc
	.section	.text.compress_stream_decoder_free,"ax",%progbits
	.align	1
	.global	compress_stream_decoder_free
	.syntax unified
	.thumb
	.thumb_func
	.type	compress_stream_decoder_free, %function
compress_stream_decoder_free:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	mov	r4, r0
	cbnz	r0, .L123
	mov	ip, #2
	.syntax unified
	sukima891:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L123:
	ldrb	r3, [r0, #24]	@ zero_extendqisi2
	cbnz	r3, .L124
	ldr	r0, [r0, #28]
	bl	heatshrink_decoder_free
.L125:
	ldr	r0, [r4, #12]
	bl	free
	mov	r0, r4
	pop	{r4, lr}
	b	free
.L124:
	cmp	r3, #1
	bne	.L125
	ldr	r0, [r0, #28]
	bl	gzip_inflate_free
	b	.L125
	.size	compress_stream_decoder_free, .-compress_stream_decoder_free
	.section	.text.compress_stream_decoder_read,"ax",%progbits
	.align	1
	.global	compress_stream_decoder_read
	.syntax unified
	.thumb
	.thumb_func
	.type	compress_stream_decoder_read, %function
compress_stream_decoder_read:
	@ args = 0, pretend = 0, frame = 8
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r4, r5, r6, r7, r8, r9, r10, lr}
	mov	r6, r1
	mov	r8, r2
	mov	r4, r0
	cbnz	r0, .L127
.L160:
	mov	ip, #2
	.syntax unified
	sukima934:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L127:
	cmp	r1, #0
	beq	.L160
	ldrb	r9, [r0, #24]	@ zero_extendqisi2
	cmp	r9, #0
	bne	.L159
	movs	r5, #1
	mov	r7, r2
	mov	r10, r5
.L129:
	ldr	r0, [r4, #28]
	str	r9, [sp, #4]
	add	r3, sp, #4
	mov	r2, r7
	mov	r1, r6
	bl	heatshrink_decoder_poll
	cmp	r0, #0
	blt	.L132
	ldr	r3, [sp, #4]
	cmp	r0, #1
	sub	r7, r7, r3
	add	r6, r6, r3
	bne	.L133
	cmp	r7, #0
	bne	.L129
.L135:
	ldr	r3, [r4]
	add	r3, r3, r8
	str	r3, [r4]
	movs	r0, #1
.L142:
	add	sp, sp, #8
	@ sp needed
	pop	{r4, r5, r6, r7, r8, r9, r10, pc}
.L133:
	cmp	r7, #0
	beq	.L135
	cbz	r5, .L140
	ldrd	r2, r1, [r4, #4]
	cmp	r1, r2
	bcs	.L140
	ldrd	r0, r3, [r4, #12]
	subs	r2, r2, r1
	add	r1, r1, r0
	ldr	r0, [r4, #20]
	blx	r3
	ldr	r3, [r4, #8]
	subs	r5, r0, #0
	add	r3, r3, r0
	str	r3, [r4, #8]
	it	ne
	movne	r5, #1
.L140:
	ldr	r2, [r4, #8]
	ldr	r0, [r4, #28]
	cmp	r2, #0
	beq	.L129
	cmp	r10, #0
	beq	.L129
	ldr	r1, [r4, #12]
	str	r9, [sp, #4]
	add	r3, sp, #4
	bl	heatshrink_decoder_sink
	cmp	r0, #0
	ite	eq
	moveq	r10, #1
	movne	r10, #0
	blt	.L132
	ldr	r2, [r4, #8]
	ldr	r1, [sp, #4]
	subs	r2, r2, r1
	str	r2, [r4, #8]
	cmp	r1, #0
	beq	.L140
	cmp	r2, #0
	beq	.L140
	ldr	r0, [r4, #12]
	add	r1, r1, r0
	bl	memmove
	b	.L140
.L159:
	cmp	r9, #1
	bne	.L132
	ldr	r0, [r0, #28]
	bl	gzip_inflate_read
	cmp	r0, #0
	bne	.L135
.L132:
	movs	r0, #0
	b	.L142
	.size	compress_stream_decoder_read, .-compress_stream_decoder_read
	.section	.text.compress_stream_decoder_seek,"ax",%progbits
	.align	1
	.global	compress_stream_decoder_seek
	.syntax unified
	.thumb
	.thumb_func
	.type	compress_stream_decoder_seek, %function
compress_stream_decoder_seek:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, r6, r7, lr}
	mov	r6, r1
	mov	r4, r0
	cbnz	r0, .L162
.L172:
	mov	ip, #2
	.syntax unified
	sukima1075:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L162:
	ldr	r3, [r0]
	cmp	r3, r1
	beq	.L168
	bcs	.L172
	ldr	r0, [r0, #4]
	bl	malloc
	mov	r7, r0
.L165:
	ldr	r2, [r4]
	cmp	r2, r6
	bcc	.L167
	movs	r5, #1
	b	.L166
.L167:
	ldr	r3, [r4, #4]
	subs	r2, r6, r2
	cmp	r2, r3
	it	cs
	movcs	r2, r3
	mov	r1, r7
	mov	r0, r4
	bl	compress_stream_decoder_read
	mov	r5, r0
	cmp	r0, #0
	bne	.L165
.L166:
	mov	r0, r7
	bl	free
.L163:
	mov	r0, r5
	pop	{r3, r4, r5, r6, r7, pc}
.L168:
	movs	r5, #1
	b	.L163
	.size	compress_stream_decoder_seek, .-compress_stream_decoder_seek
	.section	.text.compress_stream_decoder_tell,"ax",%progbits
	.align	1
	.global	compress_stream_decoder_tell
	.syntax unified
	.thumb
	.thumb_func
	.type	compress_stream_decoder_tell, %function
compress_stream_decoder_tell:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, lr}
	cbnz	r0, .L174
	mov	ip, #2
	.syntax unified
	sukima1137:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L174:
	ldr	r0, [r0]
	pop	{r3, pc}
	.size	compress_stream_decoder_tell, .-compress_stream_decoder_tell
	.section	.text.compress_stream_decoder_rewind,"ax",%progbits
	.align	1
	.global	compress_stream_decoder_rewind
	.syntax unified
	.thumb
	.thumb_func
	.type	compress_stream_decoder_rewind, %function
compress_stream_decoder_rewind:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	mov	r4, r0
	cbnz	r0, .L176
	mov	ip, #2
	.syntax unified
	sukima1159:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L176:
	ldrb	r3, [r0, #24]	@ zero_extendqisi2
	cbnz	r3, .L177
	ldr	r0, [r0, #28]
	bl	heatshrink_decoder_reset
.L178:
	movs	r3, #0
	str	r3, [r4]
	str	r3, [r4, #8]
	movs	r0, #1
	b	.L181
.L177:
	cmp	r3, #1
	bne	.L178
	ldr	r0, [r0, #28]
	bl	gzip_inflate_start
	cmp	r0, #0
	bne	.L178
.L181:
	pop	{r4, pc}
	.size	compress_stream_decoder_rewind, .-compress_stream_decoder_rewind
	.global	compress_config_heatshrink_default
	.section	.rodata.compress_config_heatshrink_default,"a"
	.align	1
	.type	compress_config_heatshrink_default, %object
	.size	compress_config_heatshrink_default, 6
compress_config_heatshrink_default:
	.short	8
	.short	4
	.short	256
