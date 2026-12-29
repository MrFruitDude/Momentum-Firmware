@ int mbedtls_internal_md5_process(mbedtls_md5_context* ctx, const unsigned char data[64])
@
@ The whole state stays in registers and the message is read where it is, so
@ there is no copy of it on the stack that would have to be wiped afterwards.
@
@ Every round is a loop over 8 steps that runs twice: in all four rounds, step
@ n + 8 uses the message word that is 8 words (32 bytes) away from the one of
@ step n. r5 and r6 point to the two halves of the message and swap in between.
@ That way the function fits into the 1 KB instruction cache. The constants are
@ 256 bytes on a 32-byte boundary, which is just what the data cache holds.
@
@ r0-r3	a, b, c, d
@ r4	result of the round function, or a message word
@ r5, r6	halves of the message, may be at any address: only LDR is used on them
@ r7	message word
@ r8-r11	constants of the next four steps
@ r12	next constants
@ lr	r5 + r6, to swap them
	.section	.text.mbedtls_internal_md5_process,"ax",%progbits
	.align	5
	.global	mbedtls_internal_md5_process
	.syntax unified
	.thumb
	.thumb_func
	.type	mbedtls_internal_md5_process, %function

	@ Two message words for the next two steps. The second one is added to its
	@ constant because its register is needed again.
	.macro	md5_load a, k1, k2, h1, o1, h2, o2
	ldr	r7, [\h1, #\o1]
	ldr	r4, [\h2, #\o2]
	add	\a, \k1
	add	\a, r7
	add	\k2, r4
	.endm

	@ a = b + rol(a + f, s)
	.macro	md5_end a, b, s
	add	\a, r4
	add	\a, \b, \a, ror #(32 - \s)
	.endm

	@ d ^ (b & (c ^ d))
	.macro	md5_f1 a, b, c, d, s
	eor	r4, \c, \d
	ands	r4, \b
	eors	r4, \d
	md5_end	\a, \b, \s
	.endm

	@ c ^ (d & (b ^ c))
	.macro	md5_f2 a, b, c, d, s
	eor	r4, \b, \c
	ands	r4, \d
	eors	r4, \c
	md5_end	\a, \b, \s
	.endm

	@ c ^ (b | ~d)
	.macro	md5_f4 a, b, c, d, s
	orn	r4, \b, \d
	eors	r4, \c
	md5_end	\a, \b, \s
	.endm

	@ Two steps with b ^ c ^ d. They share one of the exclusive ors.
	.macro	md5_f3 a, b, c, d, k, s1, s2
	eor	r4, \b, \c
	eor	r7, r4, \d
	add	\a, r7
	add	\a, \b, \a, ror #(32 - \s1)
	eors	r4, \a
	add	\d, \k
	md5_end	\d, \a, \s2
	.endm

	@ Swaps the halves and goes back after the first time
	.macro	md5_again
	sub	r5, lr, r5
	sub	r6, lr, r6
	cmp	r5, r6
	bhi	1b
	.endm

mbedtls_internal_md5_process:
	push	{r0, r4, r5, r6, r7, r8, r9, r10, r11, lr}
	mov	r5, r1
	add	r6, r1, #32
	add	lr, r5, r6
	adr	r12, 5f
	add	r3, r0, #8
	ldm	r3, {r0, r1, r2, r3}

	.align	3
1:	ldm	r12!, {r8, r9, r10, r11}
	md5_load	r0, r8, r9, r5, 0, r5, 4
	md5_f1	r0, r1, r2, r3, 7
	add	r3, r9
	md5_f1	r3, r0, r1, r2, 12
	md5_load	r2, r10, r11, r5, 8, r5, 12
	md5_f1	r2, r3, r0, r1, 17
	add	r1, r11
	md5_f1	r1, r2, r3, r0, 22
	ldm	r12!, {r8, r9, r10, r11}
	md5_load	r0, r8, r9, r5, 16, r5, 20
	md5_f1	r0, r1, r2, r3, 7
	add	r3, r9
	md5_f1	r3, r0, r1, r2, 12
	md5_load	r2, r10, r11, r5, 24, r5, 28
	md5_f1	r2, r3, r0, r1, 17
	add	r1, r11
	md5_f1	r1, r2, r3, r0, 22
	md5_again

	@ Words 1, 6, 11, 0, 5, 10, 15, 4
	.align	3
1:	ldm	r12!, {r8, r9, r10, r11}
	md5_load	r0, r8, r9, r5, 4, r5, 24
	md5_f2	r0, r1, r2, r3, 5
	add	r3, r9
	md5_f2	r3, r0, r1, r2, 9
	md5_load	r2, r10, r11, r6, 12, r5, 0
	md5_f2	r2, r3, r0, r1, 14
	add	r1, r11
	md5_f2	r1, r2, r3, r0, 20
	ldm	r12!, {r8, r9, r10, r11}
	md5_load	r0, r8, r9, r5, 20, r6, 8
	md5_f2	r0, r1, r2, r3, 5
	add	r3, r9
	md5_f2	r3, r0, r1, r2, 9
	md5_load	r2, r10, r11, r6, 28, r5, 16
	md5_f2	r2, r3, r0, r1, 14
	add	r1, r11
	md5_f2	r1, r2, r3, r0, 20
	md5_again

	@ Words 5, 8, 11, 14, 1, 4, 7, 10
	.align	3
1:	ldm	r12!, {r8, r9, r10, r11}
	md5_load	r0, r8, r9, r5, 20, r6, 0
	md5_f3	r0, r1, r2, r3, r9, 4, 11
	md5_load	r2, r10, r11, r6, 12, r6, 24
	md5_f3	r2, r3, r0, r1, r11, 16, 23
	ldm	r12!, {r8, r9, r10, r11}
	md5_load	r0, r8, r9, r5, 4, r5, 16
	md5_f3	r0, r1, r2, r3, r9, 4, 11
	md5_load	r2, r10, r11, r5, 28, r6, 8
	md5_f3	r2, r3, r0, r1, r11, 16, 23
	md5_again

	@ Words 0, 7, 14, 5, 12, 3, 10, 1
	.align	3
1:	ldm	r12!, {r8, r9, r10, r11}
	md5_load	r0, r8, r9, r5, 0, r5, 28
	md5_f4	r0, r1, r2, r3, 6
	add	r3, r9
	md5_f4	r3, r0, r1, r2, 10
	md5_load	r2, r10, r11, r6, 24, r5, 20
	md5_f4	r2, r3, r0, r1, 15
	add	r1, r11
	md5_f4	r1, r2, r3, r0, 21
	ldm	r12!, {r8, r9, r10, r11}
	md5_load	r0, r8, r9, r6, 16, r5, 12
	md5_f4	r0, r1, r2, r3, 6
	add	r3, r9
	md5_f4	r3, r0, r1, r2, 10
	md5_load	r2, r10, r11, r6, 8, r5, 4
	md5_f4	r2, r3, r0, r1, 15
	add	r1, r11
	md5_f4	r1, r2, r3, r0, 21
	md5_again

	pop	{r12}			@ ctx, its state is at 8
	add	r12, r12, #8
	ldm	r12, {r4, r5, r6, r7}
	add	r0, r4
	add	r1, r5
	add	r2, r6
	add	r3, r7
	stm	r12, {r0, r1, r2, r3}
	movs	r0, #0
	pop	{r4, r5, r6, r7, r8, r9, r10, r11, pc}

	.align	5
5:	.word	0xd76aa478, 0xe8c7b756, 0x242070db, 0xc1bdceee
	.word	0xf57c0faf, 0x4787c62a, 0xa8304613, 0xfd469501
	.word	0x698098d8, 0x8b44f7af, 0xffff5bb1, 0x895cd7be
	.word	0x6b901122, 0xfd987193, 0xa679438e, 0x49b40821
	.word	0xf61e2562, 0xc040b340, 0x265e5a51, 0xe9b6c7aa
	.word	0xd62f105d, 0x02441453, 0xd8a1e681, 0xe7d3fbc8
	.word	0x21e1cde6, 0xc33707d6, 0xf4d50d87, 0x455a14ed
	.word	0xa9e3e905, 0xfcefa3f8, 0x676f02d9, 0x8d2a4c8a
	.word	0xfffa3942, 0x8771f681, 0x6d9d6122, 0xfde5380c
	.word	0xa4beea44, 0x4bdecfa9, 0xf6bb4b60, 0xbebfbc70
	.word	0x289b7ec6, 0xeaa127fa, 0xd4ef3085, 0x04881d05
	.word	0xd9d4d039, 0xe6db99e5, 0x1fa27cf8, 0xc4ac5665
	.word	0xf4292244, 0x432aff97, 0xab9423a7, 0xfc93a039
	.word	0x655b59c3, 0x8f0ccc92, 0xffeff47d, 0x85845dd1
	.word	0x6fa87e4f, 0xfe2ce6e0, 0xa3014314, 0x4e0811a1
	.word	0xf7537e82, 0xbd3af235, 0x2ad7d2bb, 0xeb86d391
	.purgem	md5_load
	.purgem	md5_end
	.purgem	md5_f1
	.purgem	md5_f2
	.purgem	md5_f3
	.purgem	md5_f4
	.purgem	md5_again
	.size	mbedtls_internal_md5_process, .-mbedtls_internal_md5_process
