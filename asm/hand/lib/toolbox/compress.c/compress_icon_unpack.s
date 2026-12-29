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
