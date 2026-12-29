@ void crypto1_init(Crypto1* crypto1, uint64_t key)
@
@ Turns the bits around in every byte of the key. Then the even bits are the odd
@ half of the state and the odd bits are the even half.
@
@ r0	state: odd half, even half
@ r2, r3	key
@ r1	free
	.section	.text.crypto1_init,"ax",%progbits
	.align	2
	.global	crypto1_init
	.syntax unified
	.thumb
	.thumb_func
	.type	crypto1_init, %function

	@ Moves the even bits of \x to its low half and the odd bits to its high half
	.macro	c1_unshuffle x
	eor	r1, \x, \x, lsr #1
	and	r1, r1, #0x22222222
	eor	\x, \x, r1
	eor	\x, \x, r1, lsl #1
	eor	r1, \x, \x, lsr #2
	and	r1, r1, #0x0c0c0c0c
	eor	\x, \x, r1
	eor	\x, \x, r1, lsl #2
	eor	r1, \x, \x, lsr #4
	and	r1, r1, #0x00f000f0
	eor	\x, \x, r1
	eor	\x, \x, r1, lsl #4
	eor	r1, \x, \x, lsr #8
	and	r1, r1, #0x0000ff00
	eor	\x, \x, r1
	eor	\x, \x, r1, lsl #8
	.endm

crypto1_init:
	rbit	r2, r2
	rbit	r3, r3
	rev	r2, r2
	rev	r3, r3
	uxth	r3, r3			@ the key has 48 bits
	c1_unshuffle	r2
	c1_unshuffle	r3
	pkhbt	r1, r2, r3, lsl #16
	pkhtb	r2, r3, r2, asr #16
	strd	r1, r2, [r0]
	bx	lr
	.purgem	c1_unshuffle
	.size	crypto1_init, .-crypto1_init
