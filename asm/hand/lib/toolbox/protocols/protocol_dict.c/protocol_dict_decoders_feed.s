@ ProtocolId protocol_dict_decoders_feed(ProtocolDict* dict, bool level, uint32_t duration)
@
@ Calls feed of every protocol. All of them get the pulse, the
@ result is the first one that has decoded something.
@ ProtocolDict: 0 base (list of protocols), 4 count, 8 data      ProtocolBase: 12 features, 36 feed
@
@ r4 next in base     r5 next in data     r6 how many are left     r7 result, PROTOCOL_NO = -1
@ r8 level            r9 duration         r10 count
	.section	.text.protocol_dict_decoders_feed,"ax",%progbits
	.align	3
	.global	protocol_dict_decoders_feed
	.syntax unified
	.thumb
	.thumb_func
	.type	protocol_dict_decoders_feed, %function
protocol_dict_decoders_feed:
	push	{r4, r5, r6, r7, r8, r9, r10, lr}
	cbz	r0, 5f
	mov	r8, r1
	mov	r9, r2
	ldr	r4, [r0]
	ldr	r6, [r0, #4]
	add	r5, r0, #8
	mov	r7, #-1
	mov	r10, r6
	cbz	r6, 4f
	.align	3
1:	ldr	r3, [r4], #4
	ldr	r0, [r5], #4
	ldr	r3, [r3, #36]
	cbz	r3, 2f
	mov	r1, r8
	mov	r2, r9
	blx	r3
	cbnz	r0, 3f
2:	subs	r6, r6, #1
	bne	1b
4:	mov	r0, r7
	pop	{r4, r5, r6, r7, r8, r9, r10, pc}

3:	cmp	r7, #-1
	it	eq
	subeq	r7, r10, r6
	b	2b

5:	mov	ip, #2
	bl	__furi_crash_implementation
	.size	protocol_dict_decoders_feed, .-protocol_dict_decoders_feed
