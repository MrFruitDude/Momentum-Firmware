@ HSD_poll_res heatshrink_decoder_poll(heatshrink_decoder*, uint8_t* out, size_t size, size_t* used)
@
@ Same states as the C version, but they stay in the program counter and the
@ decoder fields stay in registers until it has to stop. Bits are taken in one
@ step instead of one by one. All fields end up the same as with the C version.
@
@ r4 decoder         r5 next output byte   r6 output space left   r7 input, newest byte lowest
@ r8 bits left in r7 r9 next input byte    r10 input bytes left   r11 head_index
@ r12 window mask    lr window
	.section	.text.heatshrink_decoder_poll,"ax",%progbits
	.align	2
	.global	heatshrink_decoder_poll
	.syntax unified
	.thumb
	.thumb_func
	.type	heatshrink_decoder_poll, %function

	@ r0 = next \cnt bits with other bits above them, or stop in \state
	.macro	hs_bits cnt, state
	cmp	r8, \cnt
	bhs	77f
	movs	r3, #\state
	cmp	r10, #0
	beq	.Lhs_stop
	ldrb	r2, [r9], #1
	sub	r10, r10, #1
	orr	r7, r2, r7, lsl #8
	add	r8, r8, #8
77:	sub	r8, r8, \cnt
	lsr	r0, r7, r8
	.endm

heatshrink_decoder_poll:
	cmp	r0, #0
	it	ne
	cmpne	r1, #0
	it	ne
	cmpne	r3, #0
	beq	.Lhs_null
	push	{r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, ip, lr}
	mov	r4, r0
	mov	r5, r1
	mov	r6, r2
	movs	r0, #0
	str	r0, [r3]
	ldrb	r3, [r4, #10]		@ state
	cmp	r3, #6
	bhi	.Lhs_unknown

	ldrh	r0, [r4]		@ input_size
	ldrh	r1, [r4, #2]		@ input_index
	add	r9, r4, #18
	ldrh	r2, [r4, #16]		@ input_buffer_size
	sub	r10, r0, r1
	add	lr, r9, r2
	add	r9, r9, r1
	ldrb	r0, [r4, #12]		@ bit_index
	ldrb	r7, [r4, #11]		@ current_byte
	clz	r0, r0
	rsb	r8, r0, #32
	ldrb	r0, [r4, #13]		@ window_sz2
	mov	ip, #-1
	lsl	ip, ip, r0
	mvn	ip, ip
	ldrh	r11, [r4, #8]		@ head_index
	tbh	[pc, r3, lsl #1]
.Lhs_states:
	.2byte	(.Lhs_tag - .Lhs_states) / 2
	.2byte	(.Lhs_literal - .Lhs_states) / 2
	.2byte	(.Lhs_index_msb - .Lhs_states) / 2
	.2byte	(.Lhs_index_lsb - .Lhs_states) / 2
	.2byte	(.Lhs_count_msb - .Lhs_states) / 2
	.2byte	(.Lhs_count_lsb - .Lhs_states) / 2
	.2byte	(.Lhs_copy - .Lhs_states) / 2

.Lhs_literal:
	movs	r3, #1
	cbz	r6, .Lhs_stop
	hs_bits	#8, 1
	and	r1, r11, ip
	strb	r0, [r5], #1
	add	r11, r11, #1
	strb	r0, [lr, r1]
	subs	r6, r6, #1
.Lhs_tag:
	hs_bits	#1, 0
	lsls	r0, r0, #31
	bne	.Lhs_literal
	ldrb	r1, [r4, #13]
	cmp	r1, #8
	bhi	.Lhs_index_msb
	strh	r0, [r4, #6]		@ output_index = 0
	b	.Lhs_index_lsb

.Lhs_stop:	@ r3 = state to continue with
	ldrd	r0, r1, [sp], #8	@ size, used
	strb	r3, [r4, #10]
	subs	r0, r0, r6
	str	r0, [r1]
	strb	r7, [r4, #11]
	movs	r0, #1
	lsl	r0, r0, r8
	lsrs	r0, r0, #1
	strb	r0, [r4, #12]
	strh	r11, [r4, #8]
	ldrh	r0, [r4]
	cmp	r10, #0
	itee	eq
	streq	r10, [r4]		@ all input used: input_size = input_index = 0
	subne	r0, r0, r10
	strhne	r0, [r4, #2]
	clz	r0, r6
	lsrs	r0, r0, #5		@ HSDR_POLL_MORE if the output is full
	pop	{r4, r5, r6, r7, r8, r9, r10, r11, ip, pc}

.Lhs_index_msb:
	ldrb	r1, [r4, #13]
	subs	r1, r1, #8
	hs_bits	r1, 2
	rsb	r1, r1, #32
	lsls	r0, r0, r1
	lsrs	r0, r0, r1
	lsls	r0, r0, #8
	strh	r0, [r4, #6]
.Lhs_index_lsb:
	ldrb	r1, [r4, #13]
	cmp	r1, #8
	it	hi
	movhi	r1, #8
	hs_bits	r1, 3
	rsb	r1, r1, #32
	lsls	r0, r0, r1
	lsrs	r0, r0, r1
	ldrh	r2, [r4, #6]
	orrs	r0, r0, r2
	adds	r0, r0, #1
	strh	r0, [r4, #6]		@ output_index
	movs	r0, #0
	strh	r0, [r4, #4]		@ output_count
	ldrb	r1, [r4, #14]		@ lookahead_sz2
	cmp	r1, #8
	bls	.Lhs_count_lsb
.Lhs_count_msb:
	ldrb	r1, [r4, #14]
	subs	r1, r1, #8
	hs_bits	r1, 4
	rsb	r1, r1, #32
	lsls	r0, r0, r1
	lsrs	r0, r0, r1
	lsls	r0, r0, #8
	strh	r0, [r4, #4]
.Lhs_count_lsb:
	ldrb	r1, [r4, #14]
	cmp	r1, #8
	it	hi
	movhi	r1, #8
	hs_bits	r1, 5
	rsb	r1, r1, #32
	lsls	r0, r0, r1
	lsrs	r0, r0, r1
	ldrh	r2, [r4, #4]
	orrs	r0, r0, r2
	adds	r0, r0, #1
	strh	r0, [r4, #4]
.Lhs_copy:
	movs	r3, #6
	cmp	r6, #0
	beq	.Lhs_stop
	ldrh	r0, [r4, #4]
	ldrh	r1, [r4, #6]
	cmp	r0, r6
	it	hs
	movhs	r0, r6			@ r0 = bytes to copy now
	ldrh	r2, [r4, #4]
	subs	r6, r6, r0
	subs	r2, r2, r0
	strh	r2, [r4, #4]
	sub	r1, r11, r1		@ r1 = position to copy from
	cbz	r0, 2f
1:	and	r2, r1, ip
	adds	r1, r1, #1
	ldrb	r3, [lr, r2]
	and	r2, r11, ip
	strb	r3, [r5], #1
	add	r11, r11, #1
	strb	r3, [lr, r2]
	subs	r0, r0, #1
	bne	1b
2:	ldrh	r2, [r4, #4]
	movs	r3, #6
	cmp	r2, #0
	bne	.Lhs_stop
	b	.Lhs_tag

.Lhs_null:
	mov	r0, #-1			@ HSDR_POLL_ERROR_NULL
	bx	lr
.Lhs_unknown:
	mvn	r0, #1			@ HSDR_POLL_ERROR_UNKNOWN
	add	sp, sp, #8
	pop	{r4, r5, r6, r7, r8, r9, r10, r11, ip, pc}
	.purgem	hs_bits
	.size	heatshrink_decoder_poll, .-heatshrink_decoder_poll
