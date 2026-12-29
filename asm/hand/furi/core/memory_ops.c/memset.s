@ void* memset(void* dst, int c, size_t n)
@
@ Same rules as the C file: only single STR, destination aligned before the first word, nothing
@ outside of the buffer, no stack. Aligned buffers of 8 bytes and more run straight through.
@
@ r0 dst, stays the return value   r1 byte, later repeated in the whole word
@ r2 bytes left                    r3 next byte to write
	.section	.text.memset,"ax",%progbits
	.p2align	3
	.global	memset
	.syntax unified
	.thumb
	.thumb_func
	.type	memset, %function
memset:
	mov	r3, r0
	cmp	r2, #8
	blo	.Lmemset_bytes
	tst	r0, #3
	bne	.Lmemset_align
.Lmemset_aligned:
	bfi	r1, r1, #8, #8
	bfi	r1, r1, #16, #16
	subs.w	r2, r2, #16		@ wide, so that the loop starts at a multiple of 8
	blo	.Lmemset_tail
	@ 32 bytes per pass. With an odd number of 16 byte blocks, start in the middle.
	tst	r2, #16
	beq	.Lmemset_half
	.p2align	3
.Lmemset_loop:
	str	r1, [r3], #4
	str	r1, [r3], #4
	str	r1, [r3], #4
	str	r1, [r3], #4
.Lmemset_half:
	str	r1, [r3], #4
	str	r1, [r3], #4
	str	r1, [r3], #4
	str	r1, [r3], #4
	subs	r2, r2, #32
	bhs	.Lmemset_loop
.Lmemset_tail:
	@ r2 went below zero by a multiple of 16, so its lowest 4 bits are still the bytes left
	lsls	r2, r2, #29		@ C = 8 bytes, N = 4 bytes
	itt	cs
	strcs	r1, [r3], #4
	strcs	r1, [r3], #4
	it	mi
	strmi	r1, [r3], #4
	lsls	r2, r2, #2		@ C = 2 bytes, N = 1 byte
	it	cs
	strhcs	r1, [r3], #2
	it	mi
	strbmi	r1, [r3]
	bx	lr

.Lmemset_align:
	strb	r1, [r3], #1
	subs	r2, r2, #1
	tst	r3, #3
	bne	.Lmemset_align
	b	.Lmemset_aligned

.Lmemset_bytes:
	cbz	r2, .Lmemset_end
.Lmemset_byte:
	strb	r1, [r3], #1
	subs	r2, r2, #1
	bne	.Lmemset_byte
.Lmemset_end:
	bx	lr
	.size	memset, .-memset
