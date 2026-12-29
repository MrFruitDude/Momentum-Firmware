@ void subghz_receiver_decode(SubGhzReceiver* instance, bool level, uint32_t duration)
@
@ Runs for every received pulse, with nearly 60 decoders. Only those that are in the
@ middle of a signal (their bit in active is set) or that want this pulse as first pulse
@ (subghz_receiver_first_pulses, see receiver.c) are called, in the same order as in C.
@
@ active is right after every pulse: only a feed that is called here takes a decoder out
@ of step 0, and its parser_step is read right after that. A reset leaves the bit set, then
@ the decoder gets one more pulse in step 0. That does nothing and the bit is cleared.
@
@ r4 decoders to call, the next one is the highest bit     r5 word of the masks (0, 1), level in bit 31
@ r6 instance      r7 duration      r8 decoder object
@ SubGhzReceiver: 0 slot count, 8 slots, 12 filter, 14 ignore_filter, 15 is_known, 24 active[2]
@ SubGhzProtocol: 6 flag, 12 decoder (8 feed), 16 filter      decoder object: 16 parser_step
	.section	.text.subghz_receiver_decode,"ax",%progbits
	.align	3
	.global	subghz_receiver_decode
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_receiver_decode, %function

	@ Calls feed of the decoder r8 if the filters allow it, else goes to \skip
	.macro	srd_call skip
	ldr	r3, [r8]		@ protocol
	ldrh	r2, [r6, #12]
	ldrh	r1, [r3, #6]
	tst	r1, r2
	beq	\skip
	ldrb	r1, [r3, #16]
	ldrb	r2, [r6, #14]
	tst	r1, r2
	bne	\skip
	ldr	r3, [r3, #12]
	mov	r0, r8
	ldr	r3, [r3, #8]
	lsrs	r1, r5, #31
	mov	r2, r7
	blx	r3
	.endm

subghz_receiver_decode:
	push	{r4, r5, r6, r7, r8, lr}
	mov	r6, r0
	mov	r7, r2
	cmp	r0, #0
	beq	.Lsrd_crash
	ldrb	r3, [r0, #15]
	lsls	r5, r1, #31
	cmp	r3, #0
	beq	.Lsrd_plain

	@ Row of the table = 8 * power + (units >> power) - 7, for units = duration / 8
	@ from 8 << 0 to (16 << 10) - 1, else 0. The base below is 7 rows lower.
	lsrs	r2, r2, #3
	clz	r3, r2
	rsb	r3, r3, #28
	cmp	r3, #11			@ below 8 units it is negative
	itte	lo
	lsrlo	r2, r2, r3
	addlo	r2, r2, r3, lsl #3
	movhs	r2, #7
	movw	r3, #:lower16:(subghz_receiver_first_pulses - 7 * 8)
	movt	r3, #:upper16:(subghz_receiver_first_pulses - 7 * 8)
	cbz	r1, 1f
	add	r3, r3, #89 * 8		@ high level: skip 89 rows
1:	add	r3, r3, r2, lsl #3
	ldrd	r0, r1, [r3]
	ldrd	r4, r3, [r6, #24]
	orrs	r4, r4, r0
	orrs	r3, r3, r1
	strd	r4, r3, [r6, #24]
	cbz	r4, 5f

2:	clz	r0, r4
	ldr	r1, [r6, #8]
	add	r0, r0, r5, lsl #5	@ moves the level out
	ldr	r8, [r1, r0, lsl #2]
	srd_call 3f
3:	ldr	r0, [r8, #16]
	clz	r2, r4
	mov	r1, #0x80000000
	lsrs	r1, r1, r2
	cbnz	r0, 4f
	add	r3, r6, r5, lsl #2
	ldr	r2, [r3, #24]
	bics	r2, r2, r1
	str	r2, [r3, #24]
4:	bics	r4, r4, r1
	bne	2b

5:	lsls	r0, r5, #31		@ was this the second word?
	bne	.Lsrd_done
	adds	r5, r5, #1
	ldr	r4, [r6, #28]
	cmp	r4, #0
	bne	2b
.Lsrd_done:
	pop	{r4, r5, r6, r7, r8, pc}

	@ Another list of protocols: all decoders get the pulse. r4 = index
.Lsrd_plain:
	movs	r4, #0
6:	ldr	r1, [r6]
	cmp	r4, r1
	bhs	.Lsrd_done
	ldr	r0, [r6, #8]
	ldr	r8, [r0, r4, lsl #2]
	adds	r4, r4, #1
	srd_call 6b
	b	6b

.Lsrd_crash:
	mov	ip, #2
	bl	__furi_crash_implementation
	.purgem	srd_call
	.size	subghz_receiver_decode, .-subghz_receiver_decode
