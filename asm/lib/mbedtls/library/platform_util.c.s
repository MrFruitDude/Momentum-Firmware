@ Main firmware build of lib/mbedtls/library/platform_util.c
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
	.file	"platform_util.c"
	.text
	.section	.text.mbedtls_platform_zeroize,"ax",%progbits
	.align	1
	.global	mbedtls_platform_zeroize
	.syntax unified
	.thumb
	.thumb_func
	.type	mbedtls_platform_zeroize, %function
mbedtls_platform_zeroize:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	mov	r2, r1
	mov	r4, r0
	cbz	r1, .L1
	ldr	r3, .L6
	movs	r1, #0
	ldr	r3, [r3]
	blx	r3
.L1:
	pop	{r4, pc}
.L7:
	.align	2
.L6:
	.word	memset_func
	.size	mbedtls_platform_zeroize, .-mbedtls_platform_zeroize
	.section	.text.mbedtls_zeroize_and_free,"ax",%progbits
	.align	1
	.global	mbedtls_zeroize_and_free
	.syntax unified
	.thumb
	.thumb_func
	.type	mbedtls_zeroize_and_free, %function
mbedtls_zeroize_and_free:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	mov	r4, r0
	cbz	r0, .L9
	ldr	r3, .L13
	blx	r3
.L9:
	mov	r0, r4
	ldr	r3, .L13+4
	pop	{r4, lr}
	bx	r3	@ indirect register sibling call
.L14:
	.align	2
.L13:
	.word	mbedtls_platform_zeroize
	.word	free
	.size	mbedtls_zeroize_and_free, .-mbedtls_zeroize_and_free
	.section	.data.memset_func,"aw"
	.align	2
	.type	memset_func, %object
	.size	memset_func, 4
memset_func:
	.word	memset
