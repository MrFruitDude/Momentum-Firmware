@ void* memcpy(void* dst, const void* src, size_t n)
@
@ Same rules as the C file: only single LDR/STR, destination aligned before the first word,
@ nothing outside of the buffers, no stack. Overlapping buffers give the same result as copying
@ byte by byte from the start, callers rely on it. So every load is stored before the next one,
@ and a destination 1 to 3 bytes after the source is copied in bytes.
@
@ r0 dst, stays the return value   r1 next byte to read    r2 bytes left
@ r3 data                          r12 next byte to write
	.section	.text.memcpy,"ax",%progbits
	.p2align	3
	.global	memcpy
	.syntax unified
	.thumb
	.thumb_func
	.type	memcpy, %function
memcpy:
	mov	ip, r0
	cmp.w	r2, #8			@ wide, so that the loop starts at a multiple of 8
	blo	.Lmemcpy_bytes
	subs	r3, r0, r1
	cmp	r3, #4
	blo	.Lmemcpy_bytes
	tst	r0, #3
	bne	.Lmemcpy_align
.Lmemcpy_aligned:
	subs.w	r2, r2, #16
	blo	.Lmemcpy_tail
	@ 32 bytes per pass. With an odd number of 16 byte blocks, start in the middle.
	tst	r2, #16
	beq	.Lmemcpy_half
	.p2align	3
.Lmemcpy_loop:
	ldr	r3, [r1], #4
	str	r3, [ip], #4
	ldr	r3, [r1], #4
	str	r3, [ip], #4
	ldr	r3, [r1], #4
	str	r3, [ip], #4
	ldr	r3, [r1], #4
	str	r3, [ip], #4
.Lmemcpy_half:
	ldr	r3, [r1], #4
	str	r3, [ip], #4
	ldr	r3, [r1], #4
	str	r3, [ip], #4
	ldr	r3, [r1], #4
	str	r3, [ip], #4
	ldr	r3, [r1], #4
	str	r3, [ip], #4
	subs	r2, r2, #32
	bhs	.Lmemcpy_loop
.Lmemcpy_tail:
	@ r2 went below zero by a multiple of 16, so its lowest 4 bits are still the bytes left
	lsls	r2, r2, #28		@ N = 8 bytes, Z = nothing left
	it	eq
	bxeq	lr
	itttt	mi
	ldrmi	r3, [r1], #4
	strmi	r3, [ip], #4
	ldrmi	r3, [r1], #4
	strmi	r3, [ip], #4
	lsls	r2, r2, #2		@ C = 4 bytes, N = 2 bytes
	itt	cs
	ldrcs	r3, [r1], #4
	strcs	r3, [ip], #4
	itt	mi
	ldrhmi	r3, [r1], #2
	strhmi	r3, [ip], #2
	lsls	r2, r2, #1		@ N = 1 byte
	itt	mi
	ldrbmi	r3, [r1]
	strbmi	r3, [ip]
	bx	lr

.Lmemcpy_align:
	ldrb	r3, [r1], #1
	strb	r3, [ip], #1
	subs	r2, r2, #1
	tst	ip, #3
	bne	.Lmemcpy_align
	b	.Lmemcpy_aligned

.Lmemcpy_bytes:
	cbz	r2, .Lmemcpy_end
.Lmemcpy_byte:
	ldrb	r3, [r1], #1
	strb	r3, [ip], #1
	subs	r2, r2, #1
	bne	.Lmemcpy_byte
.Lmemcpy_end:
	bx	lr
	.size	memcpy, .-memcpy
