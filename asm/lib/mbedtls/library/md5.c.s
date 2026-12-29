@ Main firmware build of lib/mbedtls/library/md5.c
@ hand-written: -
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
	.section	.text.mbedtls_internal_md5_process,"ax",%progbits
	.align	1
	.global	mbedtls_internal_md5_process
	.syntax unified
	.thumb
	.thumb_func
	.type	mbedtls_internal_md5_process, %function
mbedtls_internal_md5_process:
	@ args = 0, pretend = 0, frame = 128
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, r8, r9, r10, fp, lr}
	sub	sp, sp, #132
	ldr	r3, [r1, #4]	@ unaligned
	str	r3, [sp, #4]
	str	r3, [sp, #52]
	ldr	r3, [r1, #8]	@ unaligned
	str	r3, [sp, #8]
	str	r3, [sp, #56]
	ldr	r3, [r1, #12]	@ unaligned
	str	r3, [sp, #12]
	str	r3, [sp, #60]
	ldr	r3, [r1, #16]	@ unaligned
	str	r3, [sp, #16]
	str	r3, [sp, #64]
	ldr	r3, [r1, #24]	@ unaligned
	str	r3, [sp, #20]
	str	r3, [sp, #72]
	ldr	r3, [r1, #32]	@ unaligned
	str	r3, [sp, #24]
	str	r3, [sp, #80]
	ldr	r3, [r1, #36]	@ unaligned
	str	r3, [sp, #28]
	str	r3, [sp, #84]
	ldr	r3, [r1, #40]	@ unaligned
	ldr	r9, [r1]	@ unaligned
	ldr	ip, [r1, #20]	@ unaligned
	ldr	r8, [r1, #28]	@ unaligned
	str	r3, [sp, #32]
	str	r3, [sp, #88]
	ldr	r3, [r1, #44]	@ unaligned
	str	ip, [sp, #68]
	str	r9, [sp, #48]
	str	r8, [sp, #76]
	str	r3, [sp, #36]
	str	r3, [sp, #92]
	ldr	r3, [r1, #52]	@ unaligned
	str	r3, [sp, #40]
	str	r3, [sp, #100]
	ldr	r3, [r1, #60]	@ unaligned
	str	r3, [sp, #44]
	str	r3, [sp, #108]
	ldrd	fp, r3, [r0, #12]
	ldr	r2, [r0, #20]
	ldr	r7, [r1, #48]	@ unaligned
	ldr	lr, [r1, #56]	@ unaligned
	ldr	r1, [r0, #20]
	ldr	r5, [r0, #16]
	ldr	r6, [sp, #12]
	ldr	r10, .L15+64
	str	r7, [sp, #96]
	eor	r4, r3, r2
	and	r4, r4, fp
	eors	r4, r4, r2
	ldr	r3, .L15
	ldr	r2, [r0, #8]
	str	lr, [sp, #104]
	add	r3, r3, r2
	add	r3, r3, r9
	add	r4, r4, r3
	ldr	r3, [r0, #16]
	add	r4, fp, r4, ror #25
	eor	r2, fp, r3
	ands	r2, r2, r4
	eors	r2, r2, r3
	ldr	r3, .L15+4
	add	r3, r3, r1
	ldr	r1, [sp, #4]
	add	r3, r3, r1
	ldr	r1, .L15+8
	add	r2, r2, r3
	add	r2, r4, r2, ror #20
	eor	r3, fp, r4
	add	r1, r1, r5
	ldr	r5, [sp, #8]
	ands	r3, r3, r2
	add	r1, r1, r5
	eor	r3, r3, fp
	add	r3, r3, r1
	ldr	r1, .L15+12
	add	r3, r2, r3, ror #15
	eor	r5, r4, r2
	ands	r5, r5, r3
	add	r1, r1, fp
	add	r1, r1, r6
	eors	r5, r5, r4
	ldr	r6, [sp, #16]
	add	r5, r5, r1
	add	r5, r3, r5, ror #10
	eor	r1, r2, r3
	ands	r1, r1, r5
	add	r10, r10, r6
	add	r10, r10, r4
	eors	r1, r1, r2
	add	r1, r1, r10
	ldr	r10, .L15+68
	ldr	r6, [sp, #20]
	add	r1, r5, r1, ror #25
	eor	r4, r3, r5
	ands	r4, r4, r1
	add	r10, r10, ip
	add	r10, r10, r2
	eors	r4, r4, r3
	add	r4, r4, r10
	ldr	r10, .L15+72
	add	r4, r1, r4, ror #20
	eor	r2, r5, r1
	ands	r2, r2, r4
	add	r10, r10, r6
	add	r10, r10, r3
	eors	r2, r2, r5
	add	r2, r2, r10
	ldr	r10, .L15+76
	ldr	r6, [sp, #24]
	add	r2, r4, r2, ror #15
	eor	r3, r1, r4
	ands	r3, r3, r2
	add	r10, r10, r8
	add	r10, r10, r5
	eors	r3, r3, r1
	add	r3, r3, r10
	ldr	r10, .L15+80
	add	r3, r2, r3, ror #10
	eor	r5, r4, r2
	ands	r5, r5, r3
	add	r10, r10, r6
	add	r10, r10, r1
	eors	r5, r5, r4
	ldr	r6, [sp, #28]
	add	r5, r5, r10
	ldr	r10, .L15+84
	add	r5, r3, r5, ror #25
	eor	r1, r2, r3
	ands	r1, r1, r5
	add	r10, r10, r6
	add	r10, r10, r4
	ldr	r6, [sp, #32]
	eors	r1, r1, r2
	add	r1, r1, r10
	add	r1, r5, r1, ror #20
	eor	r4, r3, r5
	sub	r10, r6, #41984
	ands	r4, r4, r1
	sub	r10, r10, #79
	add	r10, r10, r2
	eors	r4, r4, r3
	ldr	r6, [sp, #36]
	add	r4, r4, r10
	ldr	r10, .L15+88
	add	r4, r1, r4, ror #15
	eor	r2, r5, r1
	ands	r2, r2, r4
	add	r10, r10, r6
	add	r10, r10, r3
	eors	r2, r2, r5
	add	r2, r2, r10
	ldr	r10, .L15+92
	ldr	r6, [sp, #40]
	add	r2, r4, r2, ror #10
	eor	r3, r1, r4
	ands	r3, r3, r2
	add	r10, r10, r7
	add	r10, r10, r5
	eors	r3, r3, r1
	add	r3, r3, r10
	ldr	r5, .L15+16
	add	r3, r2, r3, ror #25
	eor	r10, r4, r2
	and	r10, r10, r3
	add	r5, r5, r6
	add	r5, r5, r1
	eor	r10, r10, r4
	add	r10, r10, r5
	ldr	r5, .L15+20
	ldr	r6, [sp, #44]
	add	r10, r3, r10, ror #20
	eor	r1, r2, r3
	and	r1, r1, r10
	add	r5, r5, lr
	add	r5, r5, r4
	eors	r1, r1, r2
	add	r1, r1, r5
	ldr	r5, .L15+24
	add	r1, r10, r1, ror #15
	eor	r4, r3, r10
	ands	r4, r4, r1
	add	r5, r5, r6
	add	r5, r5, r2
	eors	r4, r4, r3
	add	r4, r4, r5
	add	r4, r1, r4, ror #10
	ldr	r6, [sp, #4]
	ldr	r2, .L15+28
	eor	r5, r1, r4
	and	r5, r5, r10
	add	r2, r2, r6
	add	r2, r2, r3
	eors	r5, r5, r1
	add	r5, r5, r2
	add	r5, r4, r5, ror #27
	ldr	r6, [sp, #20]
	ldr	r3, .L15+32
	eor	r2, r4, r5
	ands	r2, r2, r1
	add	r3, r3, r6
	add	r3, r3, r10
	eors	r2, r2, r4
	add	r2, r2, r3
	add	r2, r5, r2, ror #23
	ldr	r6, [sp, #36]
	ldr	r10, .L15+96
	eor	r3, r5, r2
	ands	r3, r3, r4
	add	r10, r10, r6
	add	r10, r10, r1
	eors	r3, r3, r5
	add	r3, r3, r10
	add	r3, r2, r3, ror #18
	ldr	r10, .L15+100
	ldr	r6, [sp, #32]
	eor	r1, r2, r3
	ands	r1, r1, r5
	add	r10, r10, r9
	add	r10, r10, r4
	eors	r1, r1, r2
	add	r1, r1, r10
	add	r1, r3, r1, ror #12
	ldr	r10, .L15+104
	eor	r4, r3, r1
	ands	r4, r4, r2
	add	r10, r10, ip
	add	r10, r10, r5
	eors	r4, r4, r3
	add	r4, r4, r10
	add	r4, r1, r4, ror #27
	ldr	r10, .L15+108
	eor	r5, r1, r4
	ands	r5, r5, r3
	add	r10, r10, r6
	add	r10, r10, r2
	eors	r5, r5, r1
	add	r5, r5, r10
	add	r5, r4, r5, ror #23
	ldr	r6, [sp, #44]
	ldr	r10, .L15+112
	eor	r2, r4, r5
	ands	r2, r2, r1
	add	r10, r10, r6
	add	r10, r10, r3
	eors	r2, r2, r4
	add	r2, r2, r10
	add	r2, r5, r2, ror #18
	ldr	r6, [sp, #16]
	ldr	r10, .L15+116
	eor	r3, r5, r2
	ands	r3, r3, r4
	add	r10, r10, r6
	add	r10, r10, r1
	eors	r3, r3, r5
	add	r3, r3, r10
	add	r3, r2, r3, ror #12
	ldr	r6, [sp, #28]
	ldr	r10, .L15+120
	eor	r1, r2, r3
	ands	r1, r1, r5
	add	r10, r10, r6
	add	r10, r10, r4
	eors	r1, r1, r2
	add	r1, r1, r10
	add	r1, r3, r1, ror #27
	ldr	r10, .L15+124
	ldr	r6, [sp, #12]
	eor	r4, r3, r1
	ands	r4, r4, r2
	add	r10, r10, lr
	add	r10, r10, r5
	eors	r4, r4, r3
	add	r4, r4, r10
	add	r4, r1, r4, ror #23
	ldr	r10, .L15+128
	eor	r5, r1, r4
	ands	r5, r5, r3
	add	r10, r10, r6
	add	r10, r10, r2
	eors	r5, r5, r1
	add	r5, r5, r10
	add	r5, r4, r5, ror #18
	ldr	r6, [sp, #24]
	ldr	r10, .L15+132
	eor	r2, r4, r5
	ands	r2, r2, r1
	add	r10, r10, r6
	add	r10, r10, r3
	eors	r2, r2, r4
	add	r2, r2, r10
	add	r2, r5, r2, ror #12
	ldr	r6, [sp, #40]
	ldr	r10, .L15+136
	eor	r3, r5, r2
	ands	r3, r3, r4
	add	r10, r10, r6
	add	r10, r10, r1
	eors	r3, r3, r5
	add	r3, r3, r10
	add	r3, r2, r3, ror #27
	ldr	r6, [sp, #8]
	ldr	r10, .L15+140
	eor	r1, r2, r3
	ands	r1, r1, r5
	add	r10, r10, r6
	add	r10, r10, r4
	eors	r1, r1, r2
	add	r1, r1, r10
	add	r1, r3, r1, ror #23
	ldr	r10, .L15+144
	eor	r4, r3, r1
	ands	r4, r4, r2
	add	r10, r10, r8
	add	r10, r10, r5
	eors	r4, r4, r3
	add	r4, r4, r10
	add	r4, r1, r4, ror #18
	ldr	r10, .L15+148
	eor	r5, r1, r4
	mov	r6, r5
	add	r10, r10, r7
	ands	r5, r5, r3
	add	r10, r10, r2
	eors	r5, r5, r1
	sub	r2, ip, #376832
	add	r5, r5, r10
	subw	r2, r2, #1726
	add	r5, r4, r5, ror #12
	add	r2, r2, r3
	mov	r3, r6
	eors	r3, r3, r5
	ldr	r6, [sp, #24]
	ldr	r10, .L15+152
	add	r2, r2, r3
	add	r3, r5, r2, ror #28
	add	r10, r10, r6
	eor	r2, r4, r5
	eors	r2, r2, r3
	add	r10, r10, r1
	ldr	r6, [sp, #36]
	add	r1, r2, r10
	ldr	r2, .L15+36
	add	r1, r3, r1, ror #21
	eor	r10, r5, r3
	add	r2, r2, r6
	add	r2, r2, r4
	eor	r10, r10, r1
	ldr	r4, .L15+40
	ldr	r6, [sp, #4]
	add	r10, r10, r2
	add	r10, r1, r10, ror #16
	eor	r2, r3, r1
	add	r4, r4, lr
	add	r4, r4, r5
	eor	r2, r2, r10
	ldr	r5, .L15+44
	add	r2, r2, r4
	add	r2, r10, r2, ror #9
	eor	r4, r1, r10
	add	r5, r5, r6
	eors	r4, r4, r2
	add	r5, r5, r3
	ldr	r6, [sp, #16]
	adds	r3, r4, r5
	ldr	r4, .L15+48
	add	r3, r2, r3, ror #28
	eor	r5, r10, r2
	add	r4, r4, r6
	add	r4, r4, r1
	eors	r5, r5, r3
	ldr	r1, .L15+52
	ldr	r6, [sp, #32]
	add	r5, r5, r4
	add	r5, r3, r5, ror #21
	eor	r4, r2, r3
	add	r1, r1, r8
	add	r1, r1, r10
	eors	r4, r4, r5
	ldr	r10, .L15+156
	add	r4, r4, r1
	add	r4, r5, r4, ror #16
	eor	r1, r3, r5
	add	r10, r10, r6
	add	r10, r10, r2
	ldr	r6, [sp, #40]
	ldr	r2, .L15+56
	eors	r1, r1, r4
	add	r1, r1, r10
	add	r1, r4, r1, ror #9
	eor	r10, r5, r4
	add	r2, r2, r6
	add	r2, r2, r3
	eor	r10, r10, r1
	ldr	r3, .L15+60
	ldr	r6, [sp, #12]
	b	.L16
.L17:
	.align	2
.L15:
	.word	-680876936
	.word	-389564586
	.word	606105819
	.word	-1044525330
	.word	-40341101
	.word	-1502002290
	.word	1236535329
	.word	-165796510
	.word	-1069501632
	.word	1839030562
	.word	-35309556
	.word	-1530992060
	.word	1272893353
	.word	-155497632
	.word	681279174
	.word	-358537222
	.word	-176418897
	.word	1200080426
	.word	-1473231341
	.word	-45705983
	.word	1770035416
	.word	-1958414417
	.word	-1990404162
	.word	1804603682
	.word	643717713
	.word	-373897302
	.word	-701558691
	.word	38016083
	.word	-660478335
	.word	-405537848
	.word	568446438
	.word	-1019803690
	.word	-187363961
	.word	1163531501
	.word	-1444681467
	.word	-51403784
	.word	1735328473
	.word	-1926607734
	.word	-2022574463
	.word	-1094730640
.L16:
	add	r10, r10, r2
	add	r10, r1, r10, ror #28
	eor	r2, r4, r1
	add	r3, r3, r9
	add	r3, r3, r5
	eor	r2, r2, r10
	ldr	r5, .L18
	add	r2, r2, r3
	add	r2, r10, r2, ror #21
	eor	r3, r1, r10
	add	r5, r5, r6
	add	r5, r5, r4
	ldr	r6, [sp, #20]
	ldr	r4, .L18+4
	eors	r3, r3, r2
	add	r3, r3, r5
	add	r3, r2, r3, ror #16
	eor	r5, r10, r2
	add	r4, r4, r6
	add	r4, r4, r1
	ldr	r6, [sp, #28]
	ldr	r1, .L18+8
	eors	r5, r5, r3
	add	r5, r5, r4
	add	r5, r3, r5, ror #9
	eor	r4, r2, r3
	add	r1, r1, r6
	add	r1, r1, r10
	eors	r4, r4, r5
	ldr	r10, .L18+76
	ldr	r6, [sp, #44]
	add	r4, r4, r1
	add	r4, r5, r4, ror #28
	eor	r1, r3, r5
	add	r10, r10, r7
	add	r10, r10, r2
	eors	r1, r1, r4
	ldr	r2, .L18+12
	add	r1, r1, r10
	add	r1, r4, r1, ror #21
	eor	r10, r5, r4
	add	r2, r2, r6
	add	r2, r2, r3
	ldr	r6, [sp, #8]
	ldr	r3, .L18+16
	eor	r10, r10, r1
	add	r10, r10, r2
	add	r10, r1, r10, ror #16
	eor	r2, r4, r1
	add	r3, r3, r6
	add	r3, r3, r5
	eor	r2, r2, r10
	add	r2, r2, r3
	ldr	r5, .L18+20
	ldr	r6, [sp, #12]
	add	r2, r10, r2, ror #9
	orn	r3, r2, r1
	add	r5, r5, r9
	add	r5, r5, r4
	eor	r3, r3, r10
	add	r3, r3, r5
	ldr	r5, .L18+24
	add	r3, r2, r3, ror #26
	orn	r4, r3, r10
	add	r5, r5, r8
	add	r5, r5, r1
	eors	r4, r4, r2
	add	r4, r4, r5
	ldr	r5, .L18+28
	add	r4, r3, r4, ror #22
	orn	r1, r4, r2
	add	r5, r5, lr
	add	r5, r5, r10
	eors	r1, r1, r3
	add	r1, r1, r5
	ldr	lr, .L18+80
	add	r1, r4, r1, ror #17
	orn	r5, r1, r3
	add	lr, lr, ip
	add	lr, lr, r2
	eors	r5, r5, r4
	add	r5, r5, lr
	ldr	ip, .L18+84
	add	r5, r1, r5, ror #11
	orn	r2, r5, r4
	add	ip, ip, r7
	add	ip, ip, r3
	eors	r2, r2, r1
	add	r2, r2, ip
	ldr	r7, .L18+32
	add	r2, r5, r2, ror #26
	orn	r3, r2, r1
	add	r7, r7, r6
	add	r7, r7, r4
	ldr	r6, [sp, #32]
	eors	r3, r3, r5
	add	r3, r3, r7
	add	r3, r2, r3, ror #22
	sub	r6, r6, #1048576
	orn	r4, r3, r5
	subw	r6, r6, #2947
	add	r6, r6, r1
	eors	r4, r4, r2
	ldr	r7, [sp, #4]
	add	r4, r4, r6
	ldr	r6, .L18+36
	add	r4, r3, r4, ror #17
	orn	r1, r4, r2
	add	r6, r6, r7
	add	r6, r6, r5
	eors	r1, r1, r3
	ldr	r7, [sp, #24]
	add	r1, r1, r6
	ldr	r6, .L18+40
	add	r1, r4, r1, ror #11
	orn	r5, r1, r3
	add	r6, r6, r7
	add	r6, r6, r2
	eors	r5, r5, r4
	ldr	r7, [sp, #44]
	add	r5, r5, r6
	ldr	r6, .L18+44
	add	r5, r1, r5, ror #26
	orn	r2, r5, r4
	add	r6, r6, r7
	add	r6, r6, r3
	eors	r2, r2, r1
	ldr	r7, [sp, #20]
	add	r2, r2, r6
	ldr	r6, .L18+48
	add	r2, r5, r2, ror #22
	orn	r3, r2, r1
	add	r6, r6, r7
	add	r6, r6, r4
	eors	r3, r3, r5
	ldr	r7, [sp, #40]
	add	r3, r3, r6
	ldr	r6, .L18+52
	add	r3, r2, r3, ror #17
	orn	r4, r3, r5
	add	r6, r6, r7
	add	r6, r6, r1
	eors	r4, r4, r2
	ldr	r7, [sp, #16]
	add	r4, r4, r6
	ldr	r6, .L18+56
	add	r4, r3, r4, ror #11
	orn	r1, r4, r2
	add	r6, r6, r7
	add	r6, r6, r5
	eors	r1, r1, r3
	ldr	r7, [sp, #36]
	add	r1, r1, r6
	ldr	r6, .L18+60
	add	r1, r4, r1, ror #26
	orn	r5, r1, r3
	add	r6, r6, r7
	eors	r5, r5, r4
	add	r6, r6, r2
	ldr	r7, [sp, #8]
	str	r1, [sp, #112]
	adds	r2, r5, r6
	ldr	r6, .L18+64
	add	r2, r1, r2, ror #22
	orn	r5, r2, r4
	add	r6, r6, r7
	eors	r5, r5, r1
	add	r6, r6, r3
	adds	r3, r5, r6
	add	r3, r2, r3, ror #17
	str	r2, [sp, #124]
	str	r3, [sp, #120]
	ldr	r6, .L18+68
	ldr	r7, [sp, #28]
	orn	r5, r3, r1
	add	r6, r6, r7
	eors	r5, r5, r2
	add	r6, r6, r4
	adds	r4, r5, r6
	ldr	r5, [r0, #8]
	add	r1, r1, r5
	str	r1, [r0, #8]
	ldr	r1, [r0, #16]
	add	r4, r3, r4, ror #11
	add	r3, r3, r1
	str	r3, [r0, #16]
	ldr	r3, [r0, #20]
	str	r4, [sp, #116]
	add	r2, r2, r3
	add	r4, r4, fp
	str	r4, [r0, #12]
	str	r2, [r0, #20]
	ldr	r3, .L18+72
	add	r0, sp, #48
	movs	r1, #80
	blx	r3
	movs	r0, #0
	add	sp, sp, #132
	@ sp needed
	pop	{r4, r5, r6, r7, r8, r9, r10, fp, pc}
.L19:
	.align	2
.L18:
	.word	-722521979
	.word	76029189
	.word	-640364487
	.word	530742520
	.word	-995338651
	.word	-198630844
	.word	1126891415
	.word	-1416354905
	.word	-1894986606
	.word	-2054922799
	.word	1873313359
	.word	-30611744
	.word	-1560198380
	.word	1309151649
	.word	-145523070
	.word	-1120210379
	.word	718787259
	.word	-343485551
	.word	mbedtls_platform_zeroize
	.word	-421815835
	.word	-57434055
	.word	1700485571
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
