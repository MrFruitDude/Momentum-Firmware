@ size_t strlen(const char* s)
@
@ Looks at one aligned word at a time. An aligned word never crosses the end of a memory region,
@ so the bytes around the string are safe to read.
@
@ r0 s   r1 next word   r2 data   r3 bit 7 of every byte that is zero
	.section	.text.strlen,"ax",%progbits
	.p2align	3
	.global	strlen
	.syntax unified
	.thumb
	.thumb_func
	.type	strlen, %function
strlen:
	bic	r1, r0, #3
	ldr	r2, [r1], #4
	ands	r3, r0, #3
	beq	.Lstrlen_check
	@ Fill the bytes before the string with ones, so that they don't count as its end
	lsls	r3, r3, #3
	mov	ip, #-1
	lsl	ip, ip, r3
	orn	r2, r2, ip
	b	.Lstrlen_check
	.p2align	3
.Lstrlen_loop:
	ldr	r2, [r1], #4
.Lstrlen_check:
	@ The lowest bit that is set belongs to the first zero byte. Higher ones may be wrong.
	sub	r3, r2, #0x01010101
	bic	r3, r3, r2
	ands	r3, r3, #0x80808080
	beq	.Lstrlen_loop
	rbit	r3, r3
	clz	r3, r3			@ 7, 15, 23 or 31
	subs	r1, r1, r0
	subs	r1, r1, #4
	add	r0, r1, r3, lsr #3
	bx	lr
	.size	strlen, .-strlen
