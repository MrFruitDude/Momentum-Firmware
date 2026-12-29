@ bool protocol_em4100_decoder_feed(ProtocolEM4100* proto, bool level, uint32_t duration)
@
@ Three decoders use this for every pulse: for 64, 32 and 16 clocks per bit. In C the
@ limits are divided by 1, 2 or 4. All of them can be divided by 4, so it is the same
@ to multiply the duration and compare with the limits for 64 clocks:
@ short is 157 to 355 us, long is 413 to 611 us.
@ manchester_advance, em4100_can_be_decoded and em4100_decode are part of this version.
@
@ ProtocolEM4100: 0 data[5], 8 encoded_data, 16 encoded_epilogue, 26 decoder_manchester_state,
@ 27 clock_per_bit
	.section	.text.protocol_em4100_decoder_feed,"ax",%progbits
	.align	3
	.global	protocol_em4100_decoder_feed
	.syntax unified
	.thumb
	.thumb_func
	.type	protocol_em4100_decoder_feed, %function
protocol_em4100_decoder_feed:
	ldrb	r3, [r0, #27]
	cmp	r2, #612		@ too long for all three, so the shifts can't overflow
	bhs	.Lem_no
	cmp	r3, #32
	it	eq
	lsleq	r2, r2, #1
	cmp	r3, #16
	it	eq
	lsleq	r2, r2, #2
	eor	r1, r1, #1
	sub	r3, r2, #157
	lsls	r1, r1, #1		@ event: short low 0, short high 2, long + 4
	cmp	r3, #355 - 157
	bls	1f
	subw	r3, r2, #413
	cmp	r3, #611 - 413
	bhi	.Lem_no
	adds	r1, r1, #4

1:	ldrb	r3, [r0, #26]		@ same as manchester_advance
	movw	r12, #0x9101
	movt	r12, #0xFB9B
	add	r1, r1, r3, lsl #3
	lsr	r1, r12, r1
	and	r1, r1, #3
	cmp	r1, r3
	it	eq
	moveq	r1, #1
	strb	r1, [r0, #26]
	beq	.Lem_no
	subs	r1, r1, #1		@ Mid1 = 0: bit 1, Mid0 = 1: bit 0, others: no bit
	cmp	r1, #1
	bhi	.Lem_no

	push	{r4, r5}
	eor	r1, r1, #1
	ldrd	r4, r5, [r0, #8]	@ encoded_data
	ldrd	r2, r3, [r0, #16]	@ encoded_epilogue
	adds	r4, r4, r4
	adc	r5, r5, r5
	orr	r4, r4, r3, lsr #31
	adds	r2, r2, r2
	adc	r3, r3, r3
	orr	r2, r2, r1
	strd	r4, r5, [r0, #8]
	strd	r2, r3, [r0, #16]
	asrs	r1, r3, #23		@ both must start with nine 1 bits
	adds	r1, r1, #1
	bne	2f
	asrs	r1, r5, #23
	adds	r1, r1, #1
	bne	2f
	lsls	r1, r4, #31		@ stop bit is 0
	beq	3f
2:	pop	{r4, r5}
.Lem_no:
	movs	r0, #0
	bx	lr

	@ 11 groups of 5 bits from the lowest bit on: a row of 4 column parities and the
	@ stop bit, then 10 rows of 4 data bits and their parity
	@ r1 group     r2 bit n = parity of n     r3 all groups xor     r12 rows left
3:	movw	r2, #0x6996
	movt	r2, #0x9669
	and	r3, r4, #31
	mov	r12, #10
4:	lsrs	r4, r4, #5
	orr	r4, r4, r5, lsl #27
	lsrs	r5, r5, #5
	and	r1, r4, #31
	eors	r3, r3, r1
	lsr	r1, r2, r1
	lsls	r1, r1, #31
	bmi	2b
	subs	r12, r12, #1
	bne	4b
	tst	r3, #0x1E
	bne	2b

	ldrd	r4, r5, [r0, #8]	@ two rows are one byte, the last byte is lowest
	mov	r12, #4
5:	ubfx	r1, r4, #6, #4
	ubfx	r2, r4, #11, #4
	orr	r1, r1, r2, lsl #4
	strb	r1, [r0, r12]
	lsrs	r4, r4, #10
	orr	r4, r4, r5, lsl #22
	lsrs	r5, r5, #10
	subs	r12, r12, #1
	bpl	5b
	pop	{r4, r5}
	movs	r0, #1
	bx	lr
	.size	protocol_em4100_decoder_feed, .-protocol_em4100_decoder_feed
