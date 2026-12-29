@ int memcmp(const void* a, const void* b, size_t n)
@
@ Whole words while at least 4 bytes are left, so nothing outside of the buffers is read.
@ Single LDR may be unaligned. Returns the difference of the first two bytes that differ, like
@ the version from the C library. No stack.
@
@ r0 a   r1 b   r2 bytes left   r3, r12 data
	.section	.text.memcmp,"ax",%progbits
	.p2align	3
	.global	memcmp
	.syntax unified
	.thumb
	.thumb_func
	.type	memcmp, %function
memcmp:
	subs	r2, r2, #4
	blo	.Lmemcmp_tail
.Lmemcmp_loop:
	ldr	r3, [r0], #4
	ldr	ip, [r1], #4
	cmp	r3, ip
	bne	.Lmemcmp_word
	subs	r2, r2, #4
	bhs	.Lmemcmp_loop
.Lmemcmp_tail:
	adds	r2, r2, #4
	beq	.Lmemcmp_equal
.Lmemcmp_byte:
	ldrb	r3, [r0], #1
	ldrb	ip, [r1], #1
	subs	r3, r3, ip
	bne	.Lmemcmp_end
	subs	r2, r2, #1
	bne	.Lmemcmp_byte
.Lmemcmp_equal:
	movs	r3, #0
.Lmemcmp_end:
	mov	r0, r3
	bx	lr

.Lmemcmp_word:
	@ Move the first byte that differs to the bottom of both words
	eor	r2, r3, ip
	rbit	r2, r2
	clz	r2, r2
	bic	r2, r2, #7
	lsrs	r3, r3, r2
	lsr	ip, ip, r2
	uxtb	r0, r3
	uxtb	ip, ip
	sub	r0, r0, ip
	bx	lr
	.size	memcmp, .-memcmp
