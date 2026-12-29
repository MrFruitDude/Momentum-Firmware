@ uint32_t crypto1_prng_successor(uint32_t x, uint32_t n)
@
@ The upper half of the swapped number is a 16-bit generator with the rule
@   s[k+16] = s[k] ^ s[k+2] ^ s[k+3] ^ s[k+5]
@ and its bits then move on into the lower half. So after n steps, n >= 16, the
@ number is s[n-16] to s[n+15], and nothing is left of the original lower half.
@
@ Up to 15 steps:	8 steps at once, none of their new bits is needed inside of them.
@ From 16 steps:	all 32 bits follow the rule, and then also its square
@ 		s[k+32] = s[k] ^ s[k+4] ^ s[k+6] ^ s[k+10]
@ 		which gives 22 new bits at once.
@ Many steps:	s[k+n] is the sum of the s[k+i] for which y^i is in y^n modulo
@ 		y^16 + y^5 + y^3 + y^2 + 1. y^n takes one squaring per bit of n.
@ 		The search for the distance of two nonces needs this: it tries
@ 		all n up to 65534 one after the other.
@
@ r0	number, s[k] in bit 0
@ r1	steps left
@ r2, r3	free
	.section	.text.crypto1_prng_successor,"ax",%progbits
	.align	2
	.global	crypto1_prng_successor
	.syntax unified
	.thumb
	.thumb_func
	.type	crypto1_prng_successor, %function

	.macro	c1_step8
	lsrs	r2, r0, #16
	eor	r2, r2, r0, lsr #18
	eor	r2, r2, r0, lsr #19
	eor	r2, r2, r0, lsr #21
	lsrs	r0, r0, #8
	orr	r0, r0, r2, lsl #24
	.endm

	@ r2 = the 22 bits that follow r0
	.macro	c1_next22
	eor	r2, r0, r0, lsr #4
	eor	r2, r2, r0, lsr #6
	eor	r2, r2, r0, lsr #10
	.endm

	@ y^16 = y^5 + y^3 + y^2 + 1
	.macro	c1_reduce
	lsrs	r3, r2, #16
	uxth	r2, r2
	eor	r2, r2, r3
	eor	r2, r2, r3, lsl #2
	eor	r2, r2, r3, lsl #3
	eor	r2, r2, r3, lsl #5
	.endm

crypto1_prng_successor:
	rev	r0, r0
	subs	r1, r1, #16
	blo	4f
	c1_step8
	c1_step8
	cmp	r1, #1024
	bhs	6f
	subs	r1, r1, #22
	blo	2f
	.align	3
1:	c1_next22
	lsrs	r0, r0, #22
	orr	r0, r0, r2, lsl #10
	subs	r1, r1, #22
	bhs	1b
2:	adds	r1, r1, #22		@ 0 to 21 steps left
	c1_next22
3:	lsrs	r0, r0, r1		@ the last r1 steps, with their bits in r2
	rsb	r1, r1, #32
	lsls	r2, r2, r1		@ a shift by 32 gives 0
	orrs	r0, r0, r2
	rev	r0, r0
	bx	lr

4:	adds	r1, r1, #8		@ less than 16 steps
	bcc	5f
	c1_step8
	subs	r1, r1, #8
5:	adds	r1, r1, #8		@ 0 to 7 steps left
	lsrs	r2, r0, #16
	eor	r2, r2, r0, lsr #18
	eor	r2, r2, r0, lsr #19
	eor	r2, r2, r0, lsr #21
	b	3b

	@ The rule repeats after 65535 steps
6:	uxth	r2, r1
	add	r1, r2, r1, lsr #16
	uxth	r2, r1
	add	r1, r2, r1, lsr #16
	lsrs	r3, r1, #12
	movs	r2, #1
	lsls	r2, r2, r3		@ y^(upper 4 of the 16 bits)
	lsls	r1, r1, #20
	orr	r1, r1, #0x80000	@ marks the end of the other 12 bits
	.align	3
7:	orr	r2, r2, r2, lsl #8	@ square: a 0 between all bits
	and	r2, r2, #0x00ff00ff
	orr	r2, r2, r2, lsl #4
	and	r2, r2, #0x0f0f0f0f
	orr	r2, r2, r2, lsl #2
	and	r2, r2, #0x33333333
	orr	r2, r2, r2, lsl #1
	and	r2, r2, #0x55555555
	lsls	r1, r1, #1
	it	cs
	lslcs	r2, r2, #1
	c1_reduce
	c1_reduce			@ the first one can leave 5 bits
	cmp	r1, #0x80000000
	bne	7b
	movs	r3, #0
	.align	3
8:	lsrs	r2, r2, #1		@ y^n is never 0, the last bit ends the loop
	it	cs
	eorcs	r3, r3, r0
	lsr	r0, r0, #1		@ must not change the flags
	bne	8b
	lsls	r0, r3, #16
	c1_step8
	c1_step8
	rev	r0, r0
	bx	lr
	.purgem	c1_step8
	.purgem	c1_next22
	.purgem	c1_reduce
	.size	crypto1_prng_successor, .-crypto1_prng_successor
