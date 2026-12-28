@ uint32_t crypto1_prng_successor(uint32_t x, uint32_t n)
@
@ 8 steps at once: none of their new bits is needed inside of the same 8 steps.
	.section	.text.crypto1_prng_successor,"ax",%progbits
	.align	2
	.global	crypto1_prng_successor
	.syntax unified
	.thumb
	.thumb_func
	.type	crypto1_prng_successor, %function

crypto1_prng_successor:
	rev	r0, r0
	subs	r1, r1, #8
	blo	2f
1:	lsrs	r2, r0, #16
	eor	r2, r2, r0, lsr #18
	eor	r2, r2, r0, lsr #19
	eor	r2, r2, r0, lsr #21
	lsrs	r0, r0, #8
	orr	r0, r0, r2, lsl #24
	subs	r1, r1, #8
	bhs	1b
2:	adds	r1, r1, #8		@ up to 7 steps left
	beq	3f
	lsrs	r2, r0, #16
	eor	r2, r2, r0, lsr #18
	eor	r2, r2, r0, lsr #19
	eor	r2, r2, r0, lsr #21
	lsrs	r0, r0, r1
	rsb	r1, r1, #32
	lsls	r2, r2, r1
	orrs	r0, r0, r2
3:	rev	r0, r0
	bx	lr
	.size	crypto1_prng_successor, .-crypto1_prng_successor
