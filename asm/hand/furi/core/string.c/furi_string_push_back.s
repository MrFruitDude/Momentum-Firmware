@ void furi_string_push_back(FuriString* v, char c)
@
@ There is nearly always room for one more character. That case is done here without a call.
@
@ string_t: size at 0, capacity at 4, pointer at 8. With pointer = NULL the text itself is in
@ the first 7 bytes and its size in byte 7.
@
@ r0 v   r1 c   r2 text, later its end   r3 size + 2   r12 capacity
	.section	.text.furi_string_push_back,"ax",%progbits
	.p2align	3
	.global	furi_string_push_back
	.syntax unified
	.thumb
	.thumb_func
	.type	furi_string_push_back, %function
furi_string_push_back:
	ldr	r2, [r0, #8]
	cbz	r2, .Lpush_back_short
	ldrd	r3, ip, [r0]
	adds	r3, r3, #2
	cmp	r3, ip
	bhi	.Lpush_back_grow
	add	r2, r2, r3
	strb	r1, [r2, #-2]
	movs	r1, #0
	strb	r1, [r2, #-1]
	subs	r3, r3, #1
	str	r3, [r0]
	bx	lr

.Lpush_back_short:
	ldrb	r3, [r0, #7]
	adds	r3, r3, #2
	cmp	r3, #7
	bhi	.Lpush_back_grow
	adds	r2, r0, r3
	strb	r1, [r2, #-2]
	movs	r1, #0
	strb	r1, [r2, #-1]
	subs	r3, r3, #1
	strb	r3, [r0, #7]
	bx	lr

.Lpush_back_grow:
	push	{r0, r1, r3, lr}	@ as much stack as the compiled version
	mov	r1, r3
	bl	m_str1ng_fit2size
	pop	{r1, r2, r3, lr}	@ v, c, size + 2
	add	r0, r0, r3
	strb	r2, [r0, #-2]
	movs	r2, #0
	strb	r2, [r0, #-1]
	subs	r3, r3, #1
	str	r3, [r1]		@ after growing, the text is never inside of v
	bx	lr
	.size	furi_string_push_back, .-furi_string_push_back
