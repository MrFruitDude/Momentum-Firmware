@ bool crypto1_is_weak_prng_nonce(uint32_t nonce)
@
@ The second half of a weak nonce follows from the first one after 16 steps of a
@ 16-bit generator. 8 steps at once: none of their new bits is needed inside of
@ the same 8 steps.
	.section	.text.crypto1_is_weak_prng_nonce,"ax",%progbits
	.align	2
	.global	crypto1_is_weak_prng_nonce
	.syntax unified
	.thumb
	.thumb_func
	.type	crypto1_is_weak_prng_nonce, %function

	.macro	c1_step8
	eor	r2, r1, r1, lsr #2
	eor	r2, r2, r1, lsr #3
	eor	r2, r2, r1, lsr #5
	uxtb	r2, r2
	lsrs	r1, r1, #8
	orr	r1, r1, r2, lsl #8
	.endm

crypto1_is_weak_prng_nonce:
	cbz	r0, 1f
	rev	r1, r0
	uxth	r1, r1			@ first half, with its bytes swapped
	c1_step8
	c1_step8
	rev16	r0, r0
	eors	r0, r0, r1
	lsls	r0, r0, #16		@ 0 when the halves match
	clz	r0, r0
	lsrs	r0, r0, #5
1:	bx	lr
	.purgem	c1_step8
	.size	crypto1_is_weak_prng_nonce, .-crypto1_is_weak_prng_nonce
