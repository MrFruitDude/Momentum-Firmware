@ bool manchester_advance(ManchesterState state, ManchesterEvent event, ManchesterState* next_state, bool* data)
@
@ The four bytes of the transitions table are in one register instead of the flash:
@ state 0 is the lowest byte, and an event (0, 2, 4, 6) is the bit position in it.
	.section	.text.manchester_advance,"ax",%progbits
	.align	3
	.global	manchester_advance
	.syntax unified
	.thumb
	.thumb_func
	.type	manchester_advance, %function
manchester_advance:
	movw	r12, #0x9101
	cmp	r1, #8			@ ManchesterEventReset
	beq	1f
	movt	r12, #0xFB9B
	add	r1, r1, r0, lsl #3
	lsr	r1, r12, r1
	and	r1, r1, #3		@ new state
	cmp	r1, r0
	beq	1f
	subs	r0, r1, #1		@ Mid1 = 0, Mid0 = 1
	cmp	r0, #1
	bhi	2f
	cbz	r3, 3f
	eor	r0, r0, #1
	strb	r0, [r3]
3:	strb	r1, [r2]
	movs	r0, #1
	bx	lr
1:	movs	r1, #1			@ back to Mid1
2:	strb	r1, [r2]
	movs	r0, #0
	bx	lr
	.size	manchester_advance, .-manchester_advance
