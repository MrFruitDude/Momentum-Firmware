@ Main firmware build of lib/toolbox/compress.c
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
	.file	"compress.c"
	.text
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
	cbz	r2, .L2
	mov	r2, r5
	mov	r1, r3
.L4:
	bl	memcpy
	ldr	r3, [r4]
	add	r3, r3, r5
	str	r3, [r4]
	ldr	r3, [r4, #4]
	subs	r3, r3, r5
	str	r3, [r4, #4]
	mov	r0, r5
	pop	{r3, r4, r5, pc}
.L2:
	mov	r2, r5
	mov	r0, r3
	b	.L4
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
.L7:
	add	r3, sp, #4
	mov	r2, r7
	mov	r1, r5
	mov	r0, r6
	bl	heatshrink_decoder_poll
	subs	r4, r0, #0
	blt	.L6
	ldr	r2, [sp, #4]
	ldr	r0, [sp, #32]
	mov	r1, r5
	blx	r8
	ldr	r3, [sp, #4]
	cmp	r3, r0
	bne	.L6
	cmp	r4, #1
	beq	.L7
	movs	r0, #1
.L8:
	add	sp, sp, #8
	@ sp needed
	pop	{r4, r5, r6, r7, r8, pc}
.L6:
	movs	r0, #0
	b	.L8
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
.L15:
	mov	r2, r4
	mov	r1, r7
	mov	r0, fp
	blx	r10
	mov	r9, #0
	mov	r8, r0
.L12:
	cmp	r9, r8
	bcc	.L14
	cmp	r8, #0
	bne	.L15
.L16:
	mov	r0, r5
	bl	heatshrink_decoder_finish
	cmp	r0, #0
	bne	.L19
	mov	r4, r0
	b	.L17
.L14:
	add	r3, sp, #12
	sub	r2, r8, r9
	add	r1, r7, r9
	mov	r0, r5
	bl	heatshrink_decoder_sink
	cmp	r0, #0
	blt	.L18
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
	bne	.L12
.L18:
	movs	r4, #1
.L17:
	mov	r0, r7
	bl	free
	mov	r0, r6
	bl	free
	eor	r0, r4, #1
	add	sp, sp, #20
	@ sp needed
	pop	{r4, r5, r6, r7, r8, r9, r10, fp, pc}
.L19:
	blt	.L18
	ldr	r3, [sp, #60]
	str	r3, [sp]
	mov	r2, r4
	ldr	r3, [sp, #56]
	mov	r1, r6
	mov	r0, r5
	bl	compress_decoder_poll
	cmp	r0, #0
	bne	.L16
	b	.L18
	.size	compress_decode_stream_internal, .-compress_decode_stream_internal
	.section	.text.compress_decode_internal,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	compress_decode_internal, %function
compress_decode_internal:
	@ args = 8, pretend = 0, frame = 24
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, r8, lr}
	sub	sp, sp, #32
	ldrd	r7, r6, [sp, #56]
	mov	r8, r0
	cbnz	r0, .L28
.L40:
	mov	ip, #2
	.syntax unified
	sukima213:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L28:
	cmp	r1, #0
	beq	.L40
	cmp	r3, #0
	beq	.L40
	cmp	r6, #0
	beq	.L40
	ldrb	r4, [r1]	@ zero_extendqisi2
	cbz	r4, .L32
	adds	r2, r1, #4
	str	r2, [sp, #8]
	ldrh	r2, [r1, #2]
	str	r2, [sp, #12]
	strd	r3, r7, [sp, #20]
	movs	r2, #1
	movs	r3, #0
	strb	r2, [sp, #16]
	strb	r3, [sp, #28]
	bl	heatshrink_decoder_reset
	ldr	r2, .L41
	add	r3, sp, #20
	strd	r2, r3, [sp]
	mov	r1, #256
	add	r3, sp, #8
	mov	r0, r8
	bl	compress_decode_stream_internal
	cbz	r0, .L34
	ldr	r3, [sp, #24]
	subs	r3, r7, r3
	str	r3, [r6]
.L34:
	add	sp, sp, #32
	@ sp needed
	pop	{r4, r5, r6, r7, r8, pc}
.L32:
	subs	r5, r2, #1
	cmp	r5, r7
	bhi	.L35
	adds	r1, r1, #1
	mov	r0, r3
	bl	memcpy
	str	r5, [r6]
	movs	r0, #1
	b	.L34
.L35:
	mov	r0, r4
	b	.L34
.L42:
	.align	2
.L41:
	.word	memory_stream_io_callback
	.size	compress_decode_internal, .-compress_decode_internal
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
	movs	r0, #12
	bl	malloc
	movs	r2, #4
	mov	r4, r0
	movs	r1, #8
	mov	r0, #256
	bl	heatshrink_decoder_alloc
	str	r0, [r4]
	bl	heatshrink_decoder_reset
	adds	r0, r5, #4
	str	r0, [r4, #8]
	bl	malloc
	str	r0, [r4, #4]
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
	cbnz	r0, .L45
	mov	ip, #2
	.syntax unified
	sukima327:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L45:
	ldr	r0, [r0, #4]
	bl	free
	ldr	r0, [r4]
	bl	heatshrink_decoder_free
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
	@ args = 0, pretend = 0, frame = 8
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, lr}
	mov	r3, r1
	sub	sp, sp, #20
	mov	r5, r2
	mov	r4, r0
	cbnz	r0, .L47
.L55:
	mov	ip, #2
	.syntax unified
	sukima356:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L47:
	cmp	r1, #0
	beq	.L55
	cmp	r2, #0
	beq	.L55
	ldrb	r2, [r1]	@ zero_extendqisi2
	cbz	r2, .L50
	add	r3, sp, #12
	str	r3, [sp, #4]
	movs	r2, #0
	ldr	r3, [r0, #8]
	str	r2, [sp, #12]
	ldrh	r2, [r1, #2]
	str	r3, [sp]
	ldr	r3, [r0, #4]
	ldr	r0, [r0]
	adds	r2, r2, #4
	bl	compress_decode_internal
	cmp	r0, #0
	beq	.L55
	ldr	r3, [r4, #4]
.L53:
	str	r3, [r5]
	add	sp, sp, #20
	@ sp needed
	pop	{r4, r5, pc}
.L50:
	adds	r3, r3, #1
	b	.L53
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
	cbz	r0, .L57
.L59:
	mov	ip, #2
	.syntax unified
	sukima415:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L57:
	cmp	r1, #0
	beq	.L59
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
	cbnz	r0, .L61
	mov	ip, #2
	.syntax unified
	sukima442:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L61:
	ldr	r0, [r0, #4]
	cbz	r0, .L62
	bl	heatshrink_encoder_free
.L62:
	ldr	r0, [r4, #8]
	cbz	r0, .L63
	bl	heatshrink_decoder_free
.L63:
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
	cbnz	r3, .L71
	ldr	r3, [r0]
	ldrb	r1, [r3, #2]	@ zero_extendqisi2
	ldrb	r0, [r3]	@ zero_extendqisi2
	bl	heatshrink_encoder_alloc
	str	r0, [r4, #4]
.L71:
	ldr	r8, [r4, #4]
	cmp	r8, #0
	bne	.L72
.L93:
	mov	ip, #2
	.syntax unified
	sukima499:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L72:
	cmp	r9, #0
	beq	.L93
	cmp	r5, #0
	beq	.L93
	movs	r7, #0
	mov	r0, r8
	strd	r7, r7, [sp, #4]
	bl	heatshrink_encoder_reset
	movs	r4, #4
.L83:
	add	r3, sp, #4
	subs	r2, r5, r7
	add	r1, r9, r7
	mov	r0, r8
	bl	heatshrink_encoder_sink
	cbnz	r0, .L85
	ldr	fp, [sp, #4]
.L76:
	ldr	r2, [sp, #56]
	add	r3, sp, #8
	subs	r2, r2, r4
	adds	r1, r6, r4
	mov	r0, r8
	bl	heatshrink_encoder_poll
	cmp	r0, #0
	blt	.L85
	ldr	r3, [sp, #8]
	cmp	r0, #1
	add	r4, r4, r3
	beq	.L76
	add	r7, r7, fp
	cmp	r5, r7
	bhi	.L83
	movs	r7, #0
	b	.L75
.L85:
	movs	r7, #1
.L75:
	mov	r0, r8
	bl	heatshrink_encoder_finish
	cmp	r0, #0
	blt	.L78
.L79:
	ldr	r2, [sp, #56]
	add	r3, sp, #8
	subs	r2, r2, r4
	adds	r1, r6, r4
	mov	r0, r8
	bl	heatshrink_encoder_poll
	cmp	r0, #0
	blt	.L78
	ldr	r3, [sp, #8]
	mov	r0, r8
	add	r4, r4, r3
	bl	heatshrink_encoder_finish
	cmp	r0, #0
	bne	.L79
	cbnz	r7, .L78
	adds	r3, r5, #1
	cmp	r4, r3
	bcs	.L78
	movs	r3, #1
	strh	r3, [sp, #12]	@ movhi
	subs	r3, r4, #4
	strh	r3, [sp, #14]	@ movhi
	ldr	r3, [sp, #12]
	str	r3, [r6]	@ unaligned
	str	r4, [r10]
.L80:
	movs	r0, #1
.L91:
	add	sp, sp, #20
	@ sp needed
	pop	{r4, r5, r6, r7, r8, r9, r10, fp, pc}
.L78:
	ldr	r3, [sp, #56]
	cmp	r5, r3
	mov	r3, #0
	bcs	.L81
	mov	r0, r6
	mov	r2, r5
	strb	r3, [r0], #1
	mov	r1, r9
	adds	r5, r5, #1
	bl	memcpy
	str	r5, [r10]
	b	.L80
.L81:
	str	r3, [r10]
	mov	r0, r3
	b	.L91
	.size	compress_encode, .-compress_encode
	.section	.text.compress_decode,"ax",%progbits
	.align	1
	.global	compress_decode
	.syntax unified
	.thumb
	.thumb_func
	.type	compress_decode, %function
compress_decode:
	@ args = 8, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, r8, r9, r10, lr}
	mov	r7, r3
	ldr	r3, [r0, #8]
	ldrd	r8, r9, [sp, #32]
	mov	r4, r0
	mov	r5, r1
	mov	r6, r2
	cbnz	r3, .L95
	ldr	r3, [r0]
	ldrb	r2, [r3, #2]	@ zero_extendqisi2
	ldrb	r1, [r3]	@ zero_extendqisi2
	ldrh	r0, [r3, #4]
	bl	heatshrink_decoder_alloc
	str	r0, [r4, #8]
.L95:
	strd	r8, r9, [sp, #32]
	mov	r3, r7
	ldr	r0, [r4, #8]
	mov	r2, r6
	mov	r1, r5
	pop	{r4, r5, r6, r7, r8, r9, r10, lr}
	b	compress_decode_internal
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
	cbnz	r3, .L97
	ldrb	r2, [r5, #2]	@ zero_extendqisi2
	ldrb	r1, [r5]	@ zero_extendqisi2
	ldrh	r0, [r5, #4]
	bl	heatshrink_decoder_alloc
	str	r0, [r4, #8]
.L97:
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
	bls	.L99
.L108:
	mov	ip, #2
	.syntax unified
	sukima730:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L99:
	cmp	r1, #0
	beq	.L108
	movs	r0, #32
	bl	malloc
	movs	r3, #0
	strd	r7, r8, [r0, #16]
	mov	r4, r0
	strb	r6, [r0, #24]
	str	r3, [r0]
	str	r3, [r0, #8]
	cbnz	r6, .L101
	ldrh	r6, [r5, #4]
	str	r6, [r0, #4]
	mov	r0, r6
	bl	malloc
	ldrb	r2, [r5, #2]	@ zero_extendqisi2
	str	r0, [r4, #12]
	ldrb	r1, [r5]	@ zero_extendqisi2
	mov	r0, r6
	bl	heatshrink_decoder_alloc
	cbnz	r0, .L102
.L107:
	ldr	r0, [r4, #12]
	bl	free
	mov	r0, r4
	bl	free
	movs	r4, #0
	b	.L98
.L102:
	str	r0, [r4, #28]
.L98:
	mov	r0, r4
	add	sp, sp, #8
	@ sp needed
	pop	{r4, r5, r6, r7, r8, pc}
.L101:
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
	cbnz	r0, .L105
	mov	r0, r5
	bl	gzip_inflate_free
	b	.L107
.L105:
	str	r5, [r4, #28]
	b	.L98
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
	cbnz	r0, .L110
	mov	ip, #2
	.syntax unified
	sukima824:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L110:
	ldrb	r3, [r0, #24]	@ zero_extendqisi2
	cbnz	r3, .L111
	ldr	r0, [r0, #28]
	bl	heatshrink_decoder_free
.L112:
	ldr	r0, [r4, #12]
	bl	free
	mov	r0, r4
	pop	{r4, lr}
	b	free
.L111:
	cmp	r3, #1
	bne	.L112
	ldr	r0, [r0, #28]
	bl	gzip_inflate_free
	b	.L112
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
	cbnz	r0, .L114
.L147:
	mov	ip, #2
	.syntax unified
	sukima867:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L114:
	cmp	r1, #0
	beq	.L147
	ldrb	r9, [r0, #24]	@ zero_extendqisi2
	cmp	r9, #0
	bne	.L146
	movs	r5, #1
	mov	r7, r2
	mov	r10, r5
.L116:
	ldr	r0, [r4, #28]
	str	r9, [sp, #4]
	add	r3, sp, #4
	mov	r2, r7
	mov	r1, r6
	bl	heatshrink_decoder_poll
	cmp	r0, #0
	blt	.L119
	ldr	r3, [sp, #4]
	cmp	r0, #1
	sub	r7, r7, r3
	add	r6, r6, r3
	bne	.L120
	cmp	r7, #0
	bne	.L116
.L122:
	ldr	r3, [r4]
	add	r3, r3, r8
	str	r3, [r4]
	movs	r0, #1
.L129:
	add	sp, sp, #8
	@ sp needed
	pop	{r4, r5, r6, r7, r8, r9, r10, pc}
.L120:
	cmp	r7, #0
	beq	.L122
	cbz	r5, .L127
	ldrd	r2, r1, [r4, #4]
	cmp	r1, r2
	bcs	.L127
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
.L127:
	ldr	r2, [r4, #8]
	ldr	r0, [r4, #28]
	cmp	r2, #0
	beq	.L116
	cmp	r10, #0
	beq	.L116
	ldr	r1, [r4, #12]
	str	r9, [sp, #4]
	add	r3, sp, #4
	bl	heatshrink_decoder_sink
	cmp	r0, #0
	ite	eq
	moveq	r10, #1
	movne	r10, #0
	blt	.L119
	ldr	r2, [r4, #8]
	ldr	r1, [sp, #4]
	subs	r2, r2, r1
	str	r2, [r4, #8]
	cmp	r1, #0
	beq	.L127
	cmp	r2, #0
	beq	.L127
	ldr	r0, [r4, #12]
	add	r1, r1, r0
	bl	memmove
	b	.L127
.L146:
	cmp	r9, #1
	bne	.L119
	ldr	r0, [r0, #28]
	bl	gzip_inflate_read
	cmp	r0, #0
	bne	.L122
.L119:
	movs	r0, #0
	b	.L129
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
	cbnz	r0, .L149
.L159:
	mov	ip, #2
	.syntax unified
	sukima1008:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L149:
	ldr	r3, [r0]
	cmp	r3, r1
	beq	.L155
	bcs	.L159
	ldr	r0, [r0, #4]
	bl	malloc
	mov	r7, r0
.L152:
	ldr	r2, [r4]
	cmp	r2, r6
	bcc	.L154
	movs	r5, #1
	b	.L153
.L154:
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
	bne	.L152
.L153:
	mov	r0, r7
	bl	free
.L150:
	mov	r0, r5
	pop	{r3, r4, r5, r6, r7, pc}
.L155:
	movs	r5, #1
	b	.L150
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
	cbnz	r0, .L161
	mov	ip, #2
	.syntax unified
	sukima1070:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L161:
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
	cbnz	r0, .L163
	mov	ip, #2
	.syntax unified
	sukima1092:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L163:
	ldrb	r3, [r0, #24]	@ zero_extendqisi2
	cbnz	r3, .L164
	ldr	r0, [r0, #28]
	bl	heatshrink_decoder_reset
.L165:
	movs	r3, #0
	str	r3, [r4]
	str	r3, [r4, #8]
	movs	r0, #1
	b	.L168
.L164:
	cmp	r3, #1
	bne	.L165
	ldr	r0, [r0, #28]
	bl	gzip_inflate_start
	cmp	r0, #0
	bne	.L165
.L168:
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
