@ uint32_t crypto1_word(Crypto1*, uint32_t in, int is_encrypted)
@
@ Both filter layers are looked up in registers, and the halves swap their
@ roles instead of their values.
	.section	.text.crypto1_word,"ax",%progbits
	.align	2
	.global	crypto1_word
	.syntax unified
	.thumb
	.thumb_func
	.type	crypto1_word, %function

	@ r3 = filter(\s), only bit 0 counts. Uses lr.
	.macro	c1_filter s
	ubfx	lr, \s, #16, #4
	lsr	lr, r7, lr
	and	r3, lr, #1
	ubfx	lr, \s, #12, #4
	lsr	lr, r6, lr
	bfi	r3, lr, #1, #1
	ubfx	lr, \s, #8, #4
	lsr	lr, r6, lr
	bfi	r3, lr, #2, #1
	ubfx	lr, \s, #4, #4
	lsr	lr, r7, lr
	bfi	r3, lr, #3, #1
	and	lr, \s, #15
	lsr	lr, r6, lr
	bfi	r3, lr, #4, #1
	lsr	r3, r8, r3
	.endm

	@ bit 0 of lr = parity of lr
	.macro	c1_parity
	eor	lr, lr, lr, lsr #16
	eor	lr, lr, lr, lsr #8
	eor	lr, lr, lr, lsr #4
	eor	lr, lr, lr, lsr #2
	eor	lr, lr, lr, lsr #1
	.endm

	@ One clock. Keystream goes into r2 from the top, input comes from bit 0 of r11.
	@ The new bit goes into \e, which is the odd half for the next clock.
	.macro	c1_step o, e
	c1_filter \o
	and	lr, \o, r9
	and	r1, \e, r10
	eor	lr, lr, r1
	c1_parity
	lsrs	r1, r3, #1
	rrx	r2, r2
	and	r3, r3, ip
	eor	lr, lr, r3
	eor	lr, lr, r11
	lsrs	lr, lr, #1
	adc	\e, \e, \e
	lsr	r11, r11, #1
	.endm

crypto1_word:
	push	{r0, r4, r5, r6, r7, r8, r9, r10, r11, lr}
	cmp	r2, #0
	ite	ne
	movne	ip, #1
	moveq	ip, #0
	rev	r11, r1			@ bytes go in from the highest one
	ldrd	r4, r5, [r0]		@ odd, even
	movw	r6, #0xf22c		@ first layer of the filter: bits 0-3, 8-11, 12-15
	movw	r7, #0xd938		@ first layer of the filter: bits 4-7, 16-19
	ldr	r8, =0xec57e80a		@ second layer of the filter
	ldr	r9, =0x29ce5c		@ feedback of the odd half
	ldr	r10, =0x870804		@ feedback of the even half
	movs	r0, #16
1:	c1_step	r4, r5
	c1_step	r5, r4
	subs	r0, r0, #1
	bne	1b
	pop	{r1}
	strd	r4, r5, [r1]
	rev	r0, r2
	pop	{r4, r5, r6, r7, r8, r9, r10, r11, pc}
	.ltorg
	.purgem	c1_step
	.purgem	c1_filter
	.purgem	c1_parity
	.size	crypto1_word, .-crypto1_word
