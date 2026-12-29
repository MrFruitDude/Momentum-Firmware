@ Main firmware build of lib/mbedtls/library/md5.c
@ hand-written: mbedtls_internal_md5_process
@ Made by scripts/asm_firmware.py. Edit asm/hand/ or the C source instead.
	.cpu cortex-m4
	.arch armv7e-m
	.fpu fpv4-sp-d16
	.eabi_attribute 27, 1
	.eabi_attribute 28, 1
	.eabi_attribute 20, 1
	.eabi_attribute 21, 1
	.eabi_attribute 23, 3
	.eabi_attribute 24, 1
	.eabi_attribute 25, 1
	.eabi_attribute 26, 1
	.eabi_attribute 30, 4
	.eabi_attribute 34, 1
	.eabi_attribute 18, 4
	.file	"md5.c"
	.text
	.section	.text.mbedtls_md5_init,"ax",%progbits
	.align	1
	.global	mbedtls_md5_init
	.syntax unified
	.thumb
	.thumb_func
	.type	mbedtls_md5_init, %function
mbedtls_md5_init:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	ldr	r3, .L2
	movs	r2, #88
	movs	r1, #0
	bx	r3
.L3:
	.align	2
.L2:
	.word	memset
	.size	mbedtls_md5_init, .-mbedtls_md5_init
	.section	.text.mbedtls_md5_free,"ax",%progbits
	.align	1
	.global	mbedtls_md5_free
	.syntax unified
	.thumb
	.thumb_func
	.type	mbedtls_md5_free, %function
mbedtls_md5_free:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	cbz	r0, .L4
	ldr	r3, .L6
	movs	r1, #88
	bx	r3	@ indirect register sibling call
.L4:
	bx	lr
.L7:
	.align	2
.L6:
	.word	mbedtls_platform_zeroize
	.size	mbedtls_md5_free, .-mbedtls_md5_free
	.section	.text.mbedtls_md5_clone,"ax",%progbits
	.align	1
	.global	mbedtls_md5_clone
	.syntax unified
	.thumb
	.thumb_func
	.type	mbedtls_md5_clone, %function
mbedtls_md5_clone:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, lr}
	movs	r2, #88
	ldr	r3, .L9
	blx	r3
	pop	{r3, pc}
.L10:
	.align	2
.L9:
	.word	memcpy
	.size	mbedtls_md5_clone, .-mbedtls_md5_clone
	.section	.text.mbedtls_md5_starts,"ax",%progbits
	.align	1
	.global	mbedtls_md5_starts
	.syntax unified
	.thumb
	.thumb_func
	.type	mbedtls_md5_starts, %function
mbedtls_md5_starts:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	mov	r3, r0
	ldr	r2, .L12
	str	r2, [r3, #8]
	add	r2, r2, #-2004318072
	str	r2, [r3, #12]
	add	r2, r2, #-1459617792
	sub	r2, r2, #1228800
	subw	r2, r2, #3723
	movs	r0, #0
	str	r2, [r3, #16]
	sub	r2, r2, #-2004318072
	strd	r0, r0, [r3]
	str	r2, [r3, #20]
	bx	lr
.L13:
	.align	2
.L12:
	.word	1732584193
	.size	mbedtls_md5_starts, .-mbedtls_md5_starts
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
	.section	.text.mbedtls_md5_update,"ax",%progbits
	.align	1
	.global	mbedtls_md5_update
	.syntax unified
	.thumb
	.thumb_func
	.type	mbedtls_md5_update, %function
mbedtls_md5_update:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, r6, r7, r8, r9, lr}
	mov	r5, r0
	mov	r6, r1
	mov	r4, r2
	cbz	r2, .L22
	ldr	r3, [r0]
	and	r7, r3, #63
	adds	r3, r3, r2
	str	r3, [r0]
	ittt	cs
	ldrcs	r3, [r0, #4]
	addcs	r3, r3, #1
	strcs	r3, [r0, #4]
	cbz	r7, .L26
	rsb	r9, r7, #64
	cmp	r2, r9
	bcc	.L26
	add	r8, r0, #24
	ldr	r3, .L40
	mov	r2, r9
	add	r0, r8, r7
	blx	r3
	ldr	r3, .L40+4
	mov	r1, r8
	mov	r0, r5
	blx	r3
	cbnz	r0, .L20
	add	r4, r4, r7
	add	r6, r6, r9
	subs	r4, r4, #64
	mov	r7, r0
.L26:
	ldr	r8, .L40+4
	add	r6, r6, r4
	b	.L28
.L29:
	mov	r0, r5
	blx	r8
	cbnz	r0, .L20
	subs	r4, r4, #64
.L28:
	cmp	r4, #63
	sub	r1, r6, r4
	bhi	.L29
	cbz	r4, .L22
	add	r0, r5, #24
	ldr	r3, .L40
	mov	r2, r4
	add	r0, r0, r7
	blx	r3
.L22:
	movs	r0, #0
.L20:
	pop	{r3, r4, r5, r6, r7, r8, r9, pc}
.L41:
	.align	2
.L40:
	.word	memcpy
	.word	mbedtls_internal_md5_process
	.size	mbedtls_md5_update, .-mbedtls_md5_update
	.section	.text.mbedtls_md5_finish,"ax",%progbits
	.align	1
	.global	mbedtls_md5_finish
	.syntax unified
	.thumb
	.thumb_func
	.type	mbedtls_md5_finish, %function
mbedtls_md5_finish:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, r6, r7, r8, r9, lr}
	ldr	r3, [r0]
	ldr	r9, .L47+4
	ldr	r8, .L47+8
	and	r3, r3, #63
	adds	r2, r3, #1
	add	r3, r3, r0
	mov	r6, r1
	add	r7, r0, #24
	movs	r1, #128
	cmp	r2, #56
	mov	r4, r0
	strb	r1, [r3, #24]
	add	r0, r7, r2
	bhi	.L43
	rsb	r2, r2, #56
	movs	r1, #0
.L46:
	blx	r9
	ldrd	r3, r1, [r4]
	lsrs	r2, r3, #29
	orr	r2, r2, r1, lsl #3
	lsls	r3, r3, #3
	str	r3, [r4, #80]	@ unaligned
	str	r2, [r4, #84]	@ unaligned
	mov	r1, r7
	mov	r0, r4
	blx	r8
	mov	r5, r0
	cbnz	r0, .L45
	ldr	r3, [r4, #8]
	str	r3, [r6]	@ unaligned
	ldr	r3, [r4, #12]
	str	r3, [r6, #4]	@ unaligned
	ldr	r3, [r4, #16]
	str	r3, [r6, #8]	@ unaligned
	ldr	r3, [r4, #20]
	str	r3, [r6, #12]	@ unaligned
.L45:
	mov	r0, r4
	ldr	r3, .L47
	blx	r3
	mov	r0, r5
	pop	{r3, r4, r5, r6, r7, r8, r9, pc}
.L43:
	rsb	r2, r2, #64
	movs	r1, #0
	blx	r9
	mov	r1, r7
	mov	r0, r4
	blx	r8
	mov	r5, r0
	cmp	r0, #0
	bne	.L45
	mov	r1, r0
	movs	r2, #56
	mov	r0, r7
	b	.L46
.L48:
	.align	2
.L47:
	.word	mbedtls_md5_free
	.word	memset
	.word	mbedtls_internal_md5_process
	.size	mbedtls_md5_finish, .-mbedtls_md5_finish
	.section	.text.mbedtls_md5,"ax",%progbits
	.align	1
	.global	mbedtls_md5
	.syntax unified
	.thumb
	.thumb_func
	.type	mbedtls_md5, %function
mbedtls_md5:
	@ args = 0, pretend = 0, frame = 88
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, lr}
	sub	sp, sp, #88
	mov	r4, r0
	ldr	r3, .L51
	mov	r0, sp
	mov	r6, r1
	mov	r5, r2
	blx	r3
	movs	r3, #0
	strd	r3, r3, [sp]
	ldr	r3, .L51+4
	str	r3, [sp, #8]
	add	r3, r3, #-2004318072
	str	r3, [sp, #12]
	add	r3, r3, #-1459617792
	sub	r3, r3, #1228800
	subw	r3, r3, #3723
	str	r3, [sp, #16]
	sub	r3, r3, #-2004318072
	str	r3, [sp, #20]
	mov	r1, r4
	ldr	r3, .L51+8
	mov	r2, r6
	mov	r0, sp
	blx	r3
	mov	r4, r0
	cbnz	r0, .L50
	ldr	r3, .L51+12
	mov	r1, r5
	mov	r0, sp
	blx	r3
	mov	r4, r0
.L50:
	mov	r0, sp
	ldr	r3, .L51+16
	movs	r1, #88
	blx	r3
	mov	r0, r4
	add	sp, sp, #88
	@ sp needed
	pop	{r4, r5, r6, pc}
.L52:
	.align	2
.L51:
	.word	mbedtls_md5_init
	.word	1732584193
	.word	mbedtls_md5_update
	.word	mbedtls_md5_finish
	.word	mbedtls_platform_zeroize
	.size	mbedtls_md5, .-mbedtls_md5
