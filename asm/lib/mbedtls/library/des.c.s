@ Main firmware build of lib/mbedtls/library/des.c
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
	.file	"des.c"
	.text
	.section	.text.mbedtls_des_init,"ax",%progbits
	.align	1
	.global	mbedtls_des_init
	.syntax unified
	.thumb
	.thumb_func
	.type	mbedtls_des_init, %function
mbedtls_des_init:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	ldr	r3, .L2
	movs	r2, #128
	movs	r1, #0
	bx	r3
.L3:
	.align	2
.L2:
	.word	memset
	.size	mbedtls_des_init, .-mbedtls_des_init
	.section	.text.mbedtls_des_free,"ax",%progbits
	.align	1
	.global	mbedtls_des_free
	.syntax unified
	.thumb
	.thumb_func
	.type	mbedtls_des_free, %function
mbedtls_des_free:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	cbz	r0, .L4
	ldr	r3, .L6
	movs	r1, #128
	bx	r3	@ indirect register sibling call
.L4:
	bx	lr
.L7:
	.align	2
.L6:
	.word	mbedtls_platform_zeroize
	.size	mbedtls_des_free, .-mbedtls_des_free
	.section	.text.mbedtls_des3_init,"ax",%progbits
	.align	1
	.global	mbedtls_des3_init
	.syntax unified
	.thumb
	.thumb_func
	.type	mbedtls_des3_init, %function
mbedtls_des3_init:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	ldr	r3, .L9
	mov	r2, #384
	movs	r1, #0
	bx	r3
.L10:
	.align	2
.L9:
	.word	memset
	.size	mbedtls_des3_init, .-mbedtls_des3_init
	.section	.text.mbedtls_des3_free,"ax",%progbits
	.align	1
	.global	mbedtls_des3_free
	.syntax unified
	.thumb
	.thumb_func
	.type	mbedtls_des3_free, %function
mbedtls_des3_free:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	cbz	r0, .L11
	ldr	r3, .L13
	mov	r1, #384
	bx	r3	@ indirect register sibling call
.L11:
	bx	lr
.L14:
	.align	2
.L13:
	.word	mbedtls_platform_zeroize
	.size	mbedtls_des3_free, .-mbedtls_des3_free
	.section	.text.mbedtls_des_key_set_parity,"ax",%progbits
	.align	1
	.global	mbedtls_des_key_set_parity
	.syntax unified
	.thumb
	.thumb_func
	.type	mbedtls_des_key_set_parity, %function
mbedtls_des_key_set_parity:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	ldr	r1, .L18
	subs	r3, r0, #1
	adds	r0, r0, #7
.L16:
	ldrb	r2, [r3, #1]!	@ zero_extendqisi2
	lsrs	r2, r2, #1
	cmp	r3, r0
	ldrb	r2, [r1, r2]	@ zero_extendqisi2
	strb	r2, [r3]
	bne	.L16
	bx	lr
.L19:
	.align	2
.L18:
	.word	odd_parity_table
	.size	mbedtls_des_key_set_parity, .-mbedtls_des_key_set_parity
	.section	.text.mbedtls_des_key_check_key_parity,"ax",%progbits
	.align	1
	.global	mbedtls_des_key_check_key_parity
	.syntax unified
	.thumb
	.thumb_func
	.type	mbedtls_des_key_check_key_parity, %function
mbedtls_des_key_check_key_parity:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	ldr	r1, .L25
	subs	r3, r0, #1
	adds	r0, r0, #7
.L22:
	ldrb	r2, [r3, #1]!	@ zero_extendqisi2
	lsrs	r4, r2, #1
	ldrb	r4, [r1, r4]	@ zero_extendqisi2
	cmp	r4, r2
	bne	.L23
	cmp	r3, r0
	bne	.L22
	movs	r0, #0
.L20:
	pop	{r4, pc}
.L23:
	movs	r0, #1
	b	.L20
.L26:
	.align	2
.L25:
	.word	odd_parity_table
	.size	mbedtls_des_key_check_key_parity, .-mbedtls_des_key_check_key_parity
	.section	.text.mbedtls_des_key_check_weak,"ax",%progbits
	.align	1
	.global	mbedtls_des_key_check_weak
	.syntax unified
	.thumb
	.thumb_func
	.type	mbedtls_des_key_check_weak, %function
mbedtls_des_key_check_weak:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, r6, r7, lr}
	ldr	r5, .L32
	ldr	r7, .L32+4
	mov	r6, r0
	movs	r4, #0
.L29:
	movs	r2, #8
	mov	r1, r6
	mov	r0, r5
	blx	r7
	cbz	r0, .L30
	adds	r4, r4, #1
	cmp	r4, #16
	add	r5, r5, #8
	bne	.L29
	movs	r0, #0
.L27:
	pop	{r3, r4, r5, r6, r7, pc}
.L30:
	movs	r0, #1
	b	.L27
.L33:
	.align	2
.L32:
	.word	weak_key_table
	.word	memcmp
	.size	mbedtls_des_key_check_weak, .-mbedtls_des_key_check_weak
	.section	.text.mbedtls_des_setkey,"ax",%progbits
	.align	1
	.global	mbedtls_des_setkey
	.syntax unified
	.thumb
	.thumb_func
	.type	mbedtls_des_setkey, %function
mbedtls_des_setkey:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, r8, r9, r10, lr}
	ldr	r2, [r1]	@ unaligned
	ldr	r3, [r1, #4]	@ unaligned
	ldr	r4, .L41
	rev	r2, r2
	rev	r3, r3
	eor	r1, r2, r3, lsr #4
	and	r1, r1, #252645135
	eors	r2, r2, r1
	eor	r3, r3, r1, lsl #4
	eor	r1, r2, r3
	and	r1, r1, #269488144
	eors	r2, r2, r1
	eors	r3, r3, r1
	ubfx	r1, r2, #21, #4
	mov	r7, #33024
	ldr	r5, [r4, r1, lsl #2]
	and	r1, r2, #15
	ldr	r6, [r4, r1, lsl #2]
	ubfx	r1, r2, #24, #4
	ldr	r1, [r4, r1, lsl #2]
	orr	r1, r1, r6, lsl #3
	lsrs	r6, r2, #29
	ldr	r6, [r4, r6, lsl #2]
	orr	r1, r1, r6, lsl #4
	ubfx	r6, r2, #8, #4
	ldr	r6, [r4, r6, lsl #2]
	orr	r1, r1, r6, lsl #2
	ubfx	r6, r2, #16, #4
	ldr	r6, [r4, r6, lsl #2]
	orr	r1, r1, r6, lsl #1
	ubfx	r6, r2, #5, #4
	ubfx	r2, r2, #13, #4
	ldr	r6, [r4, r6, lsl #2]
	ldr	r2, [r4, r2, lsl #2]
	ldr	r4, .L41+4
	orr	r1, r1, r6, lsl #7
	orr	r1, r1, r2, lsl #6
	ubfx	r2, r3, #20, #4
	orr	r1, r1, r5, lsl #5
	lsrs	r6, r3, #28
	ldr	r5, [r4, r2, lsl #2]
	ldr	r6, [r4, r6, lsl #2]
	ubfx	r2, r3, #25, #4
	bic	r1, r1, #-268435456
	ldr	r2, [r4, r2, lsl #2]
	orr	r2, r2, r6, lsl #4
	ubfx	r6, r3, #1, #4
	ldr	r6, [r4, r6, lsl #2]
	orr	r2, r2, r6, lsl #3
	ubfx	r6, r3, #9, #4
	ldr	r6, [r4, r6, lsl #2]
	orr	r2, r2, r6, lsl #2
	ubfx	r6, r3, #17, #4
	ldr	r6, [r4, r6, lsl #2]
	orr	r2, r2, r6, lsl #1
	ubfx	r6, r3, #4, #4
	ubfx	r3, r3, #12, #4
	ldr	r6, [r4, r6, lsl #2]
	ldr	r3, [r4, r3, lsl #2]
	orr	r2, r2, r6, lsl #7
	orr	r2, r2, r3, lsl #6
	orr	r2, r2, r5, lsl #5
	bic	r2, r2, #-268435456
	movs	r4, #0
	adds	r5, r0, #4
	movw	r6, #2056
.L38:
	cmp	r4, #1
	ble	.L35
	lsr	r3, r7, r4
	lsls	r3, r3, #31
	bpl	.L36
.L35:
	lsrs	r3, r1, #27
	orr	r3, r3, r1, lsl #1
	bic	r1, r3, #-268435456
	lsrs	r3, r2, #27
	orr	r3, r3, r2, lsl #1
.L40:
	bic	r2, r3, #-268435456
	lsl	r8, r1, #28
	lsls	r3, r1, #4
	and	r8, r8, #268435456
	and	r3, r3, #603979776
	orr	r3, r3, r8
	and	r8, r2, #256
	orr	r3, r3, r8
	lsl	r8, r1, #14
	and	r8, r8, #134217728
	orr	r3, r3, r8
	lsl	r8, r1, #18
	and	r8, r8, #34078720
	orr	r3, r3, r8
	lsl	r8, r1, #6
	and	r8, r8, #16777216
	orr	r3, r3, r8
	lsl	r8, r1, #9
	and	r8, r8, #2097152
	orr	r3, r3, r8
	lsr	r8, r1, #1
	lsl	r9, r1, #10
	and	r8, r8, #1048576
	orr	r3, r3, r8
	and	r8, r9, #262144
	orr	r3, r3, r8
	lsl	r8, r1, #2
	and	r8, r8, #131072
	orr	r3, r3, r8
	lsr	r8, r1, #10
	and	r8, r8, #65536
	orr	r3, r3, r8
	lsr	r8, r2, #13
	and	r8, r8, #8192
	orr	r3, r3, r8
	lsr	r8, r2, #4
	and	r8, r8, #4096
	orr	r3, r3, r8
	lsl	r8, r2, #6
	and	r8, r8, #2048
	orr	r3, r3, r8
	lsr	r8, r2, #1
	lsr	lr, r2, #14
	and	r8, r8, #1024
	orr	r3, r3, r8
	and	r8, lr, #512
	orr	r3, r3, r8
	lsr	r8, r2, #5
	and	r8, r8, #32
	orr	r3, r3, r8
	lsr	r8, r2, #10
	lsr	ip, r2, #3
	and	r8, r8, #16
	orr	r3, r3, r8
	and	r8, ip, #8
	orr	r3, r3, r8
	lsr	r8, r2, #18
	and	r8, r8, #4
	orr	r3, r3, r8
	lsr	r8, r2, #26
	and	r8, r8, #2
	orr	r3, r3, r8
	ubfx	r8, r2, #24, #1
	orr	r3, r3, r8
	str	r3, [r0, r4, lsl #3]
	lsl	r8, r1, #15
	lsls	r3, r1, #17
	and	r10, r8, #536870912
	and	r3, r3, #268435456
	orr	r3, r3, r10
	and	r10, r2, #512
	and	r9, r9, #134217728
	orr	r3, r3, r10
	orr	r3, r3, r9
	lsl	r9, r1, #22
	and	r9, r9, #67108864
	orr	r3, r3, r9
	lsr	r9, r1, #2
	and	r9, r9, #33554432
	orr	r3, r3, r9
	lsl	r9, r1, #1
	and	r9, r9, #16777216
	orr	r3, r3, r9
	lsl	r9, r1, #16
	and	r9, r9, #2097152
	orr	r3, r3, r9
	lsl	r9, r1, #11
	and	r9, r9, #1048576
	orr	r3, r3, r9
	lsl	r9, r1, #3
	and	r9, r9, #524288
	orr	r3, r3, r9
	lsr	r9, r1, #6
	and	r9, r9, #262144
	and	r8, r8, #131072
	orr	r3, r3, r9
	orr	r3, r3, r8
	lsr	r8, r1, #4
	and	r8, r8, #65536
	orr	r3, r3, r8
	lsr	r8, r2, #2
	and	r8, r8, #8192
	orr	r3, r3, r8
	lsl	r8, r2, #8
	and	r8, r8, #4096
	and	lr, lr, r6
	orr	r3, r3, r8
	orr	r3, r3, lr
	lsr	lr, r2, #9
	and	lr, lr, #1024
	orr	r3, r3, lr
	lsl	lr, r2, #7
	and	lr, lr, #256
	orr	r3, r3, lr
	lsr	lr, r2, #7
	and	lr, lr, #32
	and	ip, ip, #17
	orr	r3, r3, lr
	orr	r3, r3, ip
	lsl	ip, r2, #2
	and	ip, ip, #4
	orr	r3, r3, ip
	lsr	ip, r2, #21
	and	ip, ip, #2
	orr	r3, r3, ip
	str	r3, [r5, r4, lsl #3]
	adds	r4, r4, #1
	cmp	r4, #16
	bne	.L38
	pop	{r4, r5, r6, r7, r8, r9, r10, pc}
.L36:
	lsrs	r3, r1, #26
	orr	r3, r3, r1, lsl #2
	bic	r1, r3, #-268435456
	lsrs	r3, r2, #26
	orr	r3, r3, r2, lsl #2
	b	.L40
.L42:
	.align	2
.L41:
	.word	LHs
	.word	RHs
	.size	mbedtls_des_setkey, .-mbedtls_des_setkey
	.section	.text.des3_set2key,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	des3_set2key, %function
des3_set2key:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, r6, r7, lr}
	mov	r4, r1
	mov	r6, r2
	mov	r1, r2
	ldr	r7, .L46
	blx	r7
	mov	r5, r0
	add	r1, r6, #8
	add	r0, r4, #128
	blx	r7
	mov	r1, r4
	mov	r0, r5
	sub	r4, r5, #128
	mov	r3, r5
	mov	r2, r1
.L44:
	ldr	r5, [r0, #120]
	str	r5, [r1]
	ldr	r5, [r0, #124]
	str	r5, [r1, #4]
	ldr	r5, [r2, #248]
	str	r5, [r3, #128]
	ldr	r5, [r2, #252]
	str	r5, [r3, #132]
	ldr	r5, [r3]
	str	r5, [r3, #256]
	ldr	r5, [r3, #4]
	str	r5, [r3, #260]
	ldr	r5, [r1]
	str	r5, [r1, #256]
	subs	r0, r0, #8
	ldr	r5, [r1, #4]
	str	r5, [r1, #260]
	cmp	r0, r4
	add	r1, r1, #8
	sub	r2, r2, #8
	add	r3, r3, #8
	bne	.L44
	pop	{r3, r4, r5, r6, r7, pc}
.L47:
	.align	2
.L46:
	.word	mbedtls_des_setkey
	.size	des3_set2key, .-des3_set2key
	.section	.text.des3_set3key,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	des3_set3key, %function
des3_set3key:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, r6, r7, lr}
	mov	r6, r2
	mov	r5, r1
	ldr	r7, .L51
	mov	r1, r2
	blx	r7
	mov	r4, r0
	add	r1, r6, #8
	add	r0, r5, #128
	blx	r7
	add	r0, r4, #256
	add	r1, r6, #16
	blx	r7
	mov	r0, r4
	mov	r1, r5
	subs	r4, r4, #128
	mov	r3, r0
	mov	r2, r5
.L49:
	ldr	r5, [r0, #376]
	str	r5, [r1]
	ldr	r5, [r0, #380]
	str	r5, [r1, #4]
	ldr	r5, [r2, #248]
	str	r5, [r3, #128]
	ldr	r5, [r2, #252]
	str	r5, [r3, #132]
	ldr	r5, [r0, #120]
	str	r5, [r1, #256]
	ldr	r5, [r0, #124]
	str	r5, [r1, #260]
	subs	r0, r0, #8
	cmp	r4, r0
	add	r1, r1, #8
	sub	r2, r2, #8
	add	r3, r3, #8
	bne	.L49
	pop	{r3, r4, r5, r6, r7, pc}
.L52:
	.align	2
.L51:
	.word	mbedtls_des_setkey
	.size	des3_set3key, .-des3_set3key
	.section	.text.mbedtls_des_setkey_enc,"ax",%progbits
	.align	1
	.global	mbedtls_des_setkey_enc
	.syntax unified
	.thumb
	.thumb_func
	.type	mbedtls_des_setkey_enc, %function
mbedtls_des_setkey_enc:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, lr}
	ldr	r3, .L54
	blx	r3
	movs	r0, #0
	pop	{r3, pc}
.L55:
	.align	2
.L54:
	.word	mbedtls_des_setkey
	.size	mbedtls_des_setkey_enc, .-mbedtls_des_setkey_enc
	.section	.text.mbedtls_des_setkey_dec,"ax",%progbits
	.align	1
	.global	mbedtls_des_setkey_dec
	.syntax unified
	.thumb
	.thumb_func
	.type	mbedtls_des_setkey_dec, %function
mbedtls_des_setkey_dec:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	ldr	r3, .L59
	push	{r4, lr}
	blx	r3
	add	r2, r0, #64
	mov	r3, r0
.L57:
	ldr	r4, [r3, #120]
	ldr	r1, [r0]
	str	r4, [r0]
	ldr	r4, [r3, #124]
	str	r1, [r3, #120]
	ldr	r1, [r0, #4]
	str	r4, [r0, #4]
	adds	r0, r0, #8
	cmp	r0, r2
	str	r1, [r3, #124]
	sub	r3, r3, #8
	bne	.L57
	movs	r0, #0
	pop	{r4, pc}
.L60:
	.align	2
.L59:
	.word	mbedtls_des_setkey
	.size	mbedtls_des_setkey_dec, .-mbedtls_des_setkey_dec
	.section	.text.mbedtls_des3_set2key_enc,"ax",%progbits
	.align	1
	.global	mbedtls_des3_set2key_enc
	.syntax unified
	.thumb
	.thumb_func
	.type	mbedtls_des3_set2key_enc, %function
mbedtls_des3_set2key_enc:
	@ args = 0, pretend = 0, frame = 384
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{lr}
	sub	sp, sp, #388
	mov	r2, r1
	ldr	r3, .L62
	mov	r1, sp
	blx	r3
	mov	r0, sp
	ldr	r3, .L62+4
	mov	r1, #384
	blx	r3
	movs	r0, #0
	add	sp, sp, #388
	@ sp needed
	ldr	pc, [sp], #4
.L63:
	.align	2
.L62:
	.word	des3_set2key
	.word	mbedtls_platform_zeroize
	.size	mbedtls_des3_set2key_enc, .-mbedtls_des3_set2key_enc
	.section	.text.mbedtls_des3_set2key_dec,"ax",%progbits
	.align	1
	.global	mbedtls_des3_set2key_dec
	.syntax unified
	.thumb
	.thumb_func
	.type	mbedtls_des3_set2key_dec, %function
mbedtls_des3_set2key_dec:
	@ args = 0, pretend = 0, frame = 384
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{lr}
	sub	sp, sp, #388
	mov	r2, r1
	ldr	r3, .L65
	mov	r1, r0
	mov	r0, sp
	blx	r3
	mov	r0, sp
	ldr	r3, .L65+4
	mov	r1, #384
	blx	r3
	movs	r0, #0
	add	sp, sp, #388
	@ sp needed
	ldr	pc, [sp], #4
.L66:
	.align	2
.L65:
	.word	des3_set2key
	.word	mbedtls_platform_zeroize
	.size	mbedtls_des3_set2key_dec, .-mbedtls_des3_set2key_dec
	.section	.text.mbedtls_des3_set3key_enc,"ax",%progbits
	.align	1
	.global	mbedtls_des3_set3key_enc
	.syntax unified
	.thumb
	.thumb_func
	.type	mbedtls_des3_set3key_enc, %function
mbedtls_des3_set3key_enc:
	@ args = 0, pretend = 0, frame = 384
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{lr}
	sub	sp, sp, #388
	mov	r2, r1
	ldr	r3, .L68
	mov	r1, sp
	blx	r3
	mov	r0, sp
	ldr	r3, .L68+4
	mov	r1, #384
	blx	r3
	movs	r0, #0
	add	sp, sp, #388
	@ sp needed
	ldr	pc, [sp], #4
.L69:
	.align	2
.L68:
	.word	des3_set3key
	.word	mbedtls_platform_zeroize
	.size	mbedtls_des3_set3key_enc, .-mbedtls_des3_set3key_enc
	.section	.text.mbedtls_des3_set3key_dec,"ax",%progbits
	.align	1
	.global	mbedtls_des3_set3key_dec
	.syntax unified
	.thumb
	.thumb_func
	.type	mbedtls_des3_set3key_dec, %function
mbedtls_des3_set3key_dec:
	@ args = 0, pretend = 0, frame = 384
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{lr}
	sub	sp, sp, #388
	mov	r2, r1
	ldr	r3, .L71
	mov	r1, r0
	mov	r0, sp
	blx	r3
	mov	r0, sp
	ldr	r3, .L71+4
	mov	r1, #384
	blx	r3
	movs	r0, #0
	add	sp, sp, #388
	@ sp needed
	ldr	pc, [sp], #4
.L72:
	.align	2
.L71:
	.word	des3_set3key
	.word	mbedtls_platform_zeroize
	.size	mbedtls_des3_set3key_dec, .-mbedtls_des3_set3key_dec
	.section	.text.mbedtls_des_crypt_ecb,"ax",%progbits
	.align	1
	.global	mbedtls_des_crypt_ecb
	.syntax unified
	.thumb
	.thumb_func
	.type	mbedtls_des_crypt_ecb, %function
mbedtls_des_crypt_ecb:
	@ args = 0, pretend = 0, frame = 8
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r2, r4, r5, r6, r7, r8, r9, r10, fp, lr}
	mov	ip, r2
	ldr	r3, [r1, #4]	@ unaligned
	ldr	r2, [r1]	@ unaligned
	ldr	lr, .L76+24
	ldr	r6, .L76
	ldr	r8, .L76+28
	ldr	r7, .L76+4
	ldr	r5, .L76+8
	rev	r2, r2
	rev	r3, r3
	eor	r1, r3, r2, lsr #4
	and	r1, r1, #252645135
	eors	r3, r3, r1
	eor	r2, r2, r1, lsl #4
	eor	r1, r3, r2, lsr #16
	uxth	r1, r1
	eors	r3, r3, r1
	eor	r2, r2, r1, lsl #16
	eor	r1, r2, r3, lsr #2
	and	r1, r1, #858993459
	eors	r2, r2, r1
	eor	r3, r3, r1, lsl #2
	eor	r1, r2, r3, lsr #8
	and	r1, r1, #16711935
	eors	r2, r2, r1
	eor	r3, r3, r1, lsl #8
	eor	r1, r2, r3, ror #31
	and	r1, r1, #-1431655766
	eors	r2, r2, r1
	eor	r3, r1, r3, ror #31
	add	r1, r0, #144
	ror	r2, r2, #31
	add	r4, r0, #16
	str	r1, [sp, #4]
.L74:
	ldr	r1, [r4, #-16]
	ldr	r0, .L76+12
	eor	r10, r3, r1
	ldr	r1, [r4, #-12]
	eor	r9, r1, r3, ror #4
	and	fp, r10, #63
	and	r1, r9, #63
	ldr	fp, [lr, fp, lsl #2]
	ldr	r1, [r6, r1, lsl #2]
	eor	r1, fp, r1
	ubfx	fp, r10, #8, #6
	adds	r4, r4, #16
	ldr	fp, [r8, fp, lsl #2]
	eor	r1, r1, fp
	ubfx	fp, r10, #16, #6
	ldr	fp, [r0, fp, lsl #2]
	ldr	r0, .L76+16
	eor	fp, r1, fp
	ubfx	r1, r10, #24, #6
	ldr	r1, [r7, r1, lsl #2]
	eor	r10, fp, r1
	ubfx	r1, r9, #8, #6
	ldr	r1, [r5, r1, lsl #2]
	eor	r10, r10, r1
	ubfx	r1, r9, #16, #6
	ldr	r1, [r0, r1, lsl #2]
	ldr	r0, .L76+20
	eor	r10, r10, r1
	ubfx	r1, r9, #24, #6
	ldr	r1, [r0, r1, lsl #2]
	ldr	r0, .L76+12
	eor	r1, r10, r1
	eors	r2, r2, r1
	ldr	r1, [r4, #-24]
	eor	r10, r2, r1
	ldr	r1, [r4, #-20]
	and	fp, r10, #63
	eor	r9, r1, r2, ror #4
	ubfx	r1, r10, #8, #6
	ldr	fp, [lr, fp, lsl #2]
	ldr	r1, [r8, r1, lsl #2]
	eor	r1, r1, fp
	eors	r1, r1, r3
	ubfx	r3, r10, #16, #6
	ldr	r3, [r0, r3, lsl #2]
	ldr	r0, .L76+16
	eors	r3, r3, r1
	ubfx	r1, r10, #24, #6
	ldr	r1, [r7, r1, lsl #2]
	eors	r1, r1, r3
	and	r3, r9, #63
	ldr	r3, [r6, r3, lsl #2]
	eors	r1, r1, r3
	ubfx	r3, r9, #8, #6
	ldr	r3, [r5, r3, lsl #2]
	eors	r1, r1, r3
	ubfx	r3, r9, #16, #6
	ldr	r3, [r0, r3, lsl #2]
	ldr	r0, .L76+20
	eors	r3, r3, r1
	ubfx	r1, r9, #24, #6
	ldr	r1, [r0, r1, lsl #2]
	eors	r3, r3, r1
	ldr	r1, [sp, #4]
	cmp	r1, r4
	bne	.L74
	eor	r1, r2, r3, ror #1
	and	r1, r1, #-1431655766
	eors	r2, r2, r1
	eor	r3, r1, r3, ror #1
	ror	r2, r2, #1
	eor	r1, r3, r2, lsr #8
	and	r1, r1, #16711935
	eors	r3, r3, r1
	eor	r2, r2, r1, lsl #8
	eor	r1, r3, r2, lsr #2
	and	r1, r1, #858993459
	eors	r3, r3, r1
	eor	r2, r2, r1, lsl #2
	eor	r1, r2, r3, lsr #16
	uxth	r1, r1
	eors	r2, r2, r1
	eor	r3, r3, r1, lsl #16
	eor	r1, r2, r3, lsr #4
	and	r1, r1, #252645135
	eor	r3, r3, r1, lsl #4
	eors	r2, r2, r1
	rev	r3, r3
	rev	r2, r2
	movs	r0, #0
	str	r3, [ip]	@ unaligned
	str	r2, [ip, #4]	@ unaligned
	add	sp, sp, #12
	@ sp needed
	pop	{r4, r5, r6, r7, r8, r9, r10, fp, pc}
.L77:
	.align	2
.L76:
	.word	SB7
	.word	SB2
	.word	SB5
	.word	SB4
	.word	SB3
	.word	SB1
	.word	SB8
	.word	SB6
	.size	mbedtls_des_crypt_ecb, .-mbedtls_des_crypt_ecb
	.section	.text.mbedtls_des_crypt_cbc,"ax",%progbits
	.align	1
	.global	mbedtls_des_crypt_cbc
	.syntax unified
	.thumb
	.thumb_func
	.type	mbedtls_des_crypt_cbc, %function
mbedtls_des_crypt_cbc:
	@ args = 8, pretend = 0, frame = 8
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r2, r4, r5, r6, r7, r8, r9, r10, fp, lr}
	ands	r6, r2, #7
	ldrd	r9, r8, [sp, #48]
	mov	r7, r0
	mov	r4, r2
	mov	r5, r3
	bne	.L86
	cmp	r1, #1
	beq	.L87
	ldr	r10, .L89
.L81:
	cmp	r4, r6
	add	ip, r9, r6
	add	fp, r8, r6
	beq	.L85
	ldr	r0, [r9, r6]	@ unaligned
	ldr	r1, [ip, #4]	@ unaligned
	mov	r3, sp
	stmia	r3!, {r0, r1}
	mov	r2, fp
	mov	r1, ip
	mov	r0, r7
	blx	r10
	adds	r6, r6, #8
	cbnz	r0, .L78
	ldr	r2, [r5]	@ unaligned
	ldr	r3, [fp]	@ unaligned
	eors	r3, r3, r2
	str	r3, [fp]	@ unaligned
	ldr	r2, [r5, #4]	@ unaligned
	ldr	r3, [fp, #4]	@ unaligned
	eors	r3, r3, r2
	str	r3, [fp, #4]	@ unaligned
	mov	r3, sp
	ldmia	r3!, {r0, r1}
	str	r0, [r5]	@ unaligned
	str	r1, [r5, #4]	@ unaligned
	b	.L81
.L87:
	ldr	r10, .L89
	add	r9, r9, r2
	add	r8, r8, r2
	b	.L80
.L82:
	ldr	r3, [r2]	@ unaligned
	ldr	r1, [r5]	@ unaligned
	eors	r3, r3, r1
	str	r3, [r6]	@ unaligned
	ldr	r3, [r2, #4]	@ unaligned
	ldr	r2, [r5, #4]	@ unaligned
	eors	r3, r3, r2
	str	r3, [r6, #4]	@ unaligned
	mov	r2, r6
	mov	r1, r6
	mov	r0, r7
	blx	r10
	cbnz	r0, .L78
	ldr	r3, [r6]	@ unaligned
	str	r3, [r5]	@ unaligned
	ldr	r3, [r6, #4]	@ unaligned
	str	r3, [r5, #4]	@ unaligned
	subs	r4, r4, #8
.L80:
	sub	r2, r9, r4
	sub	r6, r8, r4
	cmp	r4, #0
	bne	.L82
.L85:
	movs	r0, #0
.L78:
	add	sp, sp, #12
	@ sp needed
	pop	{r4, r5, r6, r7, r8, r9, r10, fp, pc}
.L86:
	mvn	r0, #49
	b	.L78
.L90:
	.align	2
.L89:
	.word	mbedtls_des_crypt_ecb
	.size	mbedtls_des_crypt_cbc, .-mbedtls_des_crypt_cbc
	.section	.text.mbedtls_des3_crypt_ecb,"ax",%progbits
	.align	1
	.global	mbedtls_des3_crypt_ecb
	.syntax unified
	.thumb
	.thumb_func
	.type	mbedtls_des3_crypt_ecb, %function
mbedtls_des3_crypt_ecb:
	@ args = 0, pretend = 0, frame = 16
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, r8, r9, r10, fp, lr}
	sub	sp, sp, #20
	ldr	r3, [r1, #4]	@ unaligned
	ldr	lr, .L98+20
	ldr	r6, .L98
	ldr	r8, .L98+24
	ldr	ip, .L98+28
	ldr	r7, .L98+4
	ldr	r5, .L98+8
	strd	r0, r2, [sp, #4]
	ldr	r2, [r1]	@ unaligned
	rev	r3, r3
	rev	r2, r2
	eor	r1, r3, r2, lsr #4
	and	r1, r1, #252645135
	eors	r3, r3, r1
	eor	r2, r2, r1, lsl #4
	eor	r1, r3, r2, lsr #16
	uxth	r1, r1
	eors	r3, r3, r1
	eor	r2, r2, r1, lsl #16
	eor	r1, r2, r3, lsr #2
	and	r1, r1, #858993459
	eors	r2, r2, r1
	eor	r3, r3, r1, lsl #2
	eor	r1, r2, r3, lsr #8
	and	r1, r1, #16711935
	eors	r2, r2, r1
	eor	r3, r3, r1, lsl #8
	eor	r1, r2, r3, ror #31
	and	r1, r1, #-1431655766
	eors	r2, r2, r1
	eor	r3, r1, r3, ror #31
	mov	r1, r0
	adds	r1, r1, #144
	ror	r2, r2, #31
	add	r4, r0, #16
	str	r1, [sp, #12]
.L92:
	ldr	r1, [r4, #-16]
	ldr	r0, .L98+12
	eor	r10, r3, r1
	ldr	r1, [r4, #-12]
	eor	r9, r1, r3, ror #4
	and	fp, r10, #63
	and	r1, r9, #63
	ldr	fp, [lr, fp, lsl #2]
	ldr	r1, [r6, r1, lsl #2]
	eor	r1, fp, r1
	ubfx	fp, r10, #8, #6
	adds	r4, r4, #16
	ldr	fp, [r8, fp, lsl #2]
	eor	r1, r1, fp
	ubfx	fp, r10, #16, #6
	ldr	fp, [ip, fp, lsl #2]
	eor	fp, r1, fp
	ubfx	r1, r10, #24, #6
	ldr	r1, [r7, r1, lsl #2]
	eor	r10, fp, r1
	ubfx	r1, r9, #8, #6
	ldr	r1, [r5, r1, lsl #2]
	eor	r10, r10, r1
	ubfx	r1, r9, #16, #6
	ldr	r1, [r0, r1, lsl #2]
	ldr	r0, .L98+16
	eor	r10, r10, r1
	ubfx	r1, r9, #24, #6
	ldr	r1, [r0, r1, lsl #2]
	ldr	r0, .L98+12
	eor	r1, r10, r1
	eors	r2, r2, r1
	ldr	r1, [r4, #-24]
	eor	r10, r2, r1
	ldr	r1, [r4, #-20]
	and	fp, r10, #63
	eor	r9, r1, r2, ror #4
	ubfx	r1, r10, #8, #6
	ldr	fp, [lr, fp, lsl #2]
	ldr	r1, [r8, r1, lsl #2]
	eor	r1, r1, fp
	eors	r1, r1, r3
	ubfx	r3, r10, #16, #6
	ldr	r3, [ip, r3, lsl #2]
	eors	r3, r3, r1
	ubfx	r1, r10, #24, #6
	ldr	r1, [r7, r1, lsl #2]
	eors	r1, r1, r3
	and	r3, r9, #63
	ldr	r3, [r6, r3, lsl #2]
	eors	r1, r1, r3
	ubfx	r3, r9, #8, #6
	ldr	r3, [r5, r3, lsl #2]
	eors	r1, r1, r3
	ubfx	r3, r9, #16, #6
	ldr	r3, [r0, r3, lsl #2]
	ldr	r0, .L98+16
	eors	r3, r3, r1
	ubfx	r1, r9, #24, #6
	ldr	r1, [r0, r1, lsl #2]
	eors	r3, r3, r1
	ldr	r1, [sp, #12]
	cmp	r1, r4
	bne	.L92
	ldr	r1, [sp, #4]
	ldr	lr, .L98+20
	ldr	r8, .L98+24
	ldr	ip, .L98+28
	ldr	r7, .L98+4
	add	r4, r1, #144
	add	r1, r1, #272
	str	r1, [sp, #12]
.L93:
	ldr	r1, [r4, #-16]
	ldr	r0, .L98
	ldr	r6, .L98+8
	ldr	r5, .L98+16
	eor	r10, r2, r1
	ldr	r1, [r4, #-12]
	eor	r9, r1, r2, ror #4
	and	fp, r10, #63
	and	r1, r9, #63
	ldr	fp, [lr, fp, lsl #2]
	ldr	r1, [r0, r1, lsl #2]
	ldr	r0, .L98+12
	eor	r1, fp, r1
	ubfx	fp, r10, #8, #6
	adds	r4, r4, #16
	ldr	fp, [r8, fp, lsl #2]
	eor	r1, r1, fp
	ubfx	fp, r10, #16, #6
	ldr	fp, [ip, fp, lsl #2]
	eor	fp, r1, fp
	ubfx	r1, r10, #24, #6
	ldr	r1, [r7, r1, lsl #2]
	eor	r10, fp, r1
	ubfx	r1, r9, #8, #6
	ldr	r1, [r6, r1, lsl #2]
	eor	r10, r10, r1
	ubfx	r1, r9, #16, #6
	ldr	r1, [r0, r1, lsl #2]
	eor	r10, r10, r1
	ubfx	r1, r9, #24, #6
	ldr	r1, [r5, r1, lsl #2]
	eor	r1, r10, r1
	eors	r3, r3, r1
	ldr	r1, [r4, #-24]
	eor	r10, r3, r1
	ldr	r1, [r4, #-20]
	and	fp, r10, #63
	eor	r9, r1, r3, ror #4
	ubfx	r1, r10, #8, #6
	ldr	fp, [lr, fp, lsl #2]
	ldr	r1, [r8, r1, lsl #2]
	eor	r1, r1, fp
	eors	r1, r1, r2
	ubfx	r2, r10, #16, #6
	ldr	r2, [ip, r2, lsl #2]
	eors	r2, r2, r1
	ubfx	r1, r10, #24, #6
	ldr	r1, [r7, r1, lsl #2]
	eor	r10, r1, r2
	ldr	r1, .L98
	and	r2, r9, #63
	ldr	r2, [r1, r2, lsl #2]
	eor	r1, r10, r2
	ubfx	r2, r9, #8, #6
	ldr	r2, [r6, r2, lsl #2]
	eors	r1, r1, r2
	ubfx	r2, r9, #16, #6
	ldr	r2, [r0, r2, lsl #2]
	eors	r2, r2, r1
	ubfx	r1, r9, #24, #6
	ldr	r1, [r5, r1, lsl #2]
	eors	r2, r2, r1
	ldr	r1, [sp, #12]
	cmp	r1, r4
	bne	.L93
	ldr	r1, [sp, #4]
	ldr	lr, .L98+20
	ldr	r6, .L98
	ldr	r8, .L98+24
	ldr	ip, .L98+28
	ldr	r7, .L98+4
	add	r4, r1, #272
	add	r1, r1, #400
	str	r1, [sp, #4]
.L94:
	ldr	r1, [r4, #-16]
	ldr	r0, .L98+8
	ldr	r5, .L98+12
	eor	r10, r3, r1
	ldr	r1, [r4, #-12]
	eor	r9, r1, r3, ror #4
	and	fp, r10, #63
	and	r1, r9, #63
	ldr	fp, [lr, fp, lsl #2]
	ldr	r1, [r6, r1, lsl #2]
	eor	r1, fp, r1
	ubfx	fp, r10, #8, #6
	adds	r4, r4, #16
	ldr	fp, [r8, fp, lsl #2]
	eor	r1, r1, fp
	ubfx	fp, r10, #16, #6
	ldr	fp, [ip, fp, lsl #2]
	eor	fp, r1, fp
	ubfx	r1, r10, #24, #6
	ldr	r1, [r7, r1, lsl #2]
	eor	r10, fp, r1
	ubfx	r1, r9, #8, #6
	ldr	r1, [r0, r1, lsl #2]
	ldr	r0, .L98+16
	eor	r10, r10, r1
	ubfx	r1, r9, #16, #6
	ldr	r1, [r5, r1, lsl #2]
	eor	r10, r10, r1
	ubfx	r1, r9, #24, #6
	ldr	r1, [r0, r1, lsl #2]
	eor	r1, r10, r1
	eors	r2, r2, r1
	ldr	r1, [r4, #-24]
	eor	r10, r2, r1
	ldr	r1, [r4, #-20]
	and	fp, r10, #63
	eor	r9, r1, r2, ror #4
	ubfx	r1, r10, #8, #6
	ldr	fp, [lr, fp, lsl #2]
	ldr	r1, [r8, r1, lsl #2]
	eor	r1, r1, fp
	eors	r1, r1, r3
	ubfx	r3, r10, #16, #6
	ldr	r3, [ip, r3, lsl #2]
	eors	r3, r3, r1
	ubfx	r1, r10, #24, #6
	ldr	r1, [r7, r1, lsl #2]
	eors	r1, r1, r3
	and	r3, r9, #63
	ldr	r3, [r6, r3, lsl #2]
	eor	r10, r1, r3
	ldr	r1, .L98+8
	ubfx	r3, r9, #8, #6
	ldr	r3, [r1, r3, lsl #2]
	eor	r1, r10, r3
	ubfx	r3, r9, #16, #6
	ldr	r3, [r5, r3, lsl #2]
	eors	r3, r3, r1
	ubfx	r1, r9, #24, #6
	ldr	r1, [r0, r1, lsl #2]
	eors	r3, r3, r1
	ldr	r1, [sp, #4]
	cmp	r1, r4
	bne	.L94
	eor	r1, r2, r3, ror #1
	and	r1, r1, #-1431655766
	eors	r2, r2, r1
	eor	r3, r1, r3, ror #1
	ror	r2, r2, #1
	eor	r1, r3, r2, lsr #8
	and	r1, r1, #16711935
	eors	r3, r3, r1
	eor	r2, r2, r1, lsl #8
	eor	r1, r3, r2, lsr #2
	and	r1, r1, #858993459
	eors	r3, r3, r1
	eor	r2, r2, r1, lsl #2
	eor	r1, r2, r3, lsr #16
	uxth	r1, r1
	eors	r2, r2, r1
	eor	r3, r3, r1, lsl #16
	eor	r1, r2, r3, lsr #4
	and	r1, r1, #252645135
	ldr	r0, [sp, #8]
	eor	r3, r3, r1, lsl #4
	eors	r2, r2, r1
	rev	r3, r3
	rev	r2, r2
	str	r3, [r0]	@ unaligned
	str	r2, [r0, #4]	@ unaligned
	movs	r0, #0
	add	sp, sp, #20
	@ sp needed
	pop	{r4, r5, r6, r7, r8, r9, r10, fp, pc}
.L99:
	.align	2
.L98:
	.word	SB7
	.word	SB2
	.word	SB5
	.word	SB3
	.word	SB1
	.word	SB8
	.word	SB6
	.word	SB4
	.size	mbedtls_des3_crypt_ecb, .-mbedtls_des3_crypt_ecb
	.section	.text.mbedtls_des3_crypt_cbc,"ax",%progbits
	.align	1
	.global	mbedtls_des3_crypt_cbc
	.syntax unified
	.thumb
	.thumb_func
	.type	mbedtls_des3_crypt_cbc, %function
mbedtls_des3_crypt_cbc:
	@ args = 8, pretend = 0, frame = 8
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r2, r4, r5, r6, r7, r8, r9, r10, fp, lr}
	ands	r6, r2, #7
	ldrd	r9, r8, [sp, #48]
	mov	r7, r0
	mov	r4, r2
	mov	r5, r3
	bne	.L108
	cmp	r1, #1
	beq	.L109
	ldr	r10, .L111
.L103:
	cmp	r4, r6
	add	ip, r9, r6
	add	fp, r8, r6
	beq	.L107
	ldr	r0, [r9, r6]	@ unaligned
	ldr	r1, [ip, #4]	@ unaligned
	mov	r3, sp
	stmia	r3!, {r0, r1}
	mov	r2, fp
	mov	r1, ip
	mov	r0, r7
	blx	r10
	adds	r6, r6, #8
	cbnz	r0, .L100
	ldr	r2, [r5]	@ unaligned
	ldr	r3, [fp]	@ unaligned
	eors	r3, r3, r2
	str	r3, [fp]	@ unaligned
	ldr	r2, [r5, #4]	@ unaligned
	ldr	r3, [fp, #4]	@ unaligned
	eors	r3, r3, r2
	str	r3, [fp, #4]	@ unaligned
	mov	r3, sp
	ldmia	r3!, {r0, r1}
	str	r0, [r5]	@ unaligned
	str	r1, [r5, #4]	@ unaligned
	b	.L103
.L109:
	ldr	r10, .L111
	add	r9, r9, r2
	add	r8, r8, r2
	b	.L102
.L104:
	ldr	r3, [r2]	@ unaligned
	ldr	r1, [r5]	@ unaligned
	eors	r3, r3, r1
	str	r3, [r6]	@ unaligned
	ldr	r3, [r2, #4]	@ unaligned
	ldr	r2, [r5, #4]	@ unaligned
	eors	r3, r3, r2
	str	r3, [r6, #4]	@ unaligned
	mov	r2, r6
	mov	r1, r6
	mov	r0, r7
	blx	r10
	cbnz	r0, .L100
	ldr	r3, [r6]	@ unaligned
	str	r3, [r5]	@ unaligned
	ldr	r3, [r6, #4]	@ unaligned
	str	r3, [r5, #4]	@ unaligned
	subs	r4, r4, #8
.L102:
	sub	r2, r9, r4
	sub	r6, r8, r4
	cmp	r4, #0
	bne	.L104
.L107:
	movs	r0, #0
.L100:
	add	sp, sp, #12
	@ sp needed
	pop	{r4, r5, r6, r7, r8, r9, r10, fp, pc}
.L108:
	mvn	r0, #49
	b	.L100
.L112:
	.align	2
.L111:
	.word	mbedtls_des3_crypt_ecb
	.size	mbedtls_des3_crypt_cbc, .-mbedtls_des3_crypt_cbc
	.section	.rodata.weak_key_table,"a"
	.type	weak_key_table, %object
	.size	weak_key_table, 128
weak_key_table:
	.ascii	"\001\001\001\001\001\001\001\001"
	.ascii	"\376\376\376\376\376\376\376\376"
	.ascii	"\037\037\037\037\016\016\016\016"
	.ascii	"\340\340\340\340\361\361\361\361"
	.ascii	"\001\037\001\037\001\016\001\016"
	.ascii	"\037\001\037\001\016\001\016\001"
	.ascii	"\001\340\001\340\001\361\001\361"
	.ascii	"\340\001\340\001\361\001\361\001"
	.ascii	"\001\376\001\376\001\376\001\376"
	.ascii	"\376\001\376\001\376\001\376\001"
	.ascii	"\037\340\037\340\016\361\016\361"
	.ascii	"\340\037\340\037\361\016\361\016"
	.ascii	"\037\376\037\376\016\376\016\376"
	.ascii	"\376\037\376\037\376\016\376\016"
	.ascii	"\340\376\340\376\361\376\361\376"
	.ascii	"\376\340\376\340\376\361\376\361"
	.section	.rodata.odd_parity_table,"a"
	.type	odd_parity_table, %object
	.size	odd_parity_table, 128
odd_parity_table:
	.ascii	"\001\002\004\007\010\013\015\016\020\023\025\026\031"
	.ascii	"\032\034\037 #%&)*,/12478;=>@CEFIJLOQRTWX[]^abdghkm"
	.ascii	"npsuvyz|\177\200\203\205\206\211\212\214\217\221\222"
	.ascii	"\224\227\230\233\235\236\241\242\244\247\250\253\255"
	.ascii	"\256\260\263\265\266\271\272\274\277\301\302\304\307"
	.ascii	"\310\313\315\316\320\323\325\326\331\332\334\337\340"
	.ascii	"\343\345\346\351\352\354\357\361\362\364\367\370\373"
	.ascii	"\375\376"
	.section	.rodata.RHs,"a"
	.align	2
	.type	RHs, %object
	.size	RHs, 64
RHs:
	.word	0
	.word	16777216
	.word	65536
	.word	16842752
	.word	256
	.word	16777472
	.word	65792
	.word	16843008
	.word	1
	.word	16777217
	.word	65537
	.word	16842753
	.word	257
	.word	16777473
	.word	65793
	.word	16843009
	.section	.rodata.LHs,"a"
	.align	2
	.type	LHs, %object
	.size	LHs, 64
LHs:
	.word	0
	.word	1
	.word	256
	.word	257
	.word	65536
	.word	65537
	.word	65792
	.word	65793
	.word	16777216
	.word	16777217
	.word	16777472
	.word	16777473
	.word	16842752
	.word	16842753
	.word	16843008
	.word	16843009
	.section	.rodata.SB8,"a"
	.align	2
	.type	SB8, %object
	.size	SB8, 256
SB8:
	.word	268439616
	.word	4096
	.word	262144
	.word	268701760
	.word	268435456
	.word	268439616
	.word	64
	.word	268435456
	.word	262208
	.word	268697600
	.word	268701760
	.word	266240
	.word	268701696
	.word	266304
	.word	4096
	.word	64
	.word	268697600
	.word	268435520
	.word	268439552
	.word	4160
	.word	266240
	.word	262208
	.word	268697664
	.word	268701696
	.word	4160
	.word	0
	.word	0
	.word	268697664
	.word	268435520
	.word	268439552
	.word	266304
	.word	262144
	.word	266304
	.word	262144
	.word	268701696
	.word	4096
	.word	64
	.word	268697664
	.word	4096
	.word	266304
	.word	268439552
	.word	64
	.word	268435520
	.word	268697600
	.word	268697664
	.word	268435456
	.word	262144
	.word	268439616
	.word	0
	.word	268701760
	.word	262208
	.word	268435520
	.word	268697600
	.word	268439552
	.word	268439616
	.word	0
	.word	268701760
	.word	266240
	.word	266240
	.word	4160
	.word	4160
	.word	262208
	.word	268435456
	.word	268701696
	.section	.rodata.SB7,"a"
	.align	2
	.type	SB7, %object
	.size	SB7, 256
SB7:
	.word	2097152
	.word	69206018
	.word	67110914
	.word	0
	.word	2048
	.word	67110914
	.word	2099202
	.word	69208064
	.word	69208066
	.word	2097152
	.word	0
	.word	67108866
	.word	2
	.word	67108864
	.word	69206018
	.word	2050
	.word	67110912
	.word	2099202
	.word	2097154
	.word	67110912
	.word	67108866
	.word	69206016
	.word	69208064
	.word	2097154
	.word	69206016
	.word	2048
	.word	2050
	.word	69208066
	.word	2099200
	.word	2
	.word	67108864
	.word	2099200
	.word	67108864
	.word	2099200
	.word	2097152
	.word	67110914
	.word	67110914
	.word	69206018
	.word	69206018
	.word	2
	.word	2097154
	.word	67108864
	.word	67110912
	.word	2097152
	.word	69208064
	.word	2050
	.word	2099202
	.word	69208064
	.word	2050
	.word	67108866
	.word	69208066
	.word	69206016
	.word	2099200
	.word	0
	.word	2
	.word	69208066
	.word	0
	.word	2099202
	.word	69206016
	.word	2048
	.word	67108866
	.word	67110912
	.word	2048
	.word	2097154
	.section	.rodata.SB6,"a"
	.align	2
	.type	SB6, %object
	.size	SB6, 256
SB6:
	.word	536870928
	.word	541065216
	.word	16384
	.word	541081616
	.word	541065216
	.word	16
	.word	541081616
	.word	4194304
	.word	536887296
	.word	4210704
	.word	4194304
	.word	536870928
	.word	4194320
	.word	536887296
	.word	536870912
	.word	16400
	.word	0
	.word	4194320
	.word	536887312
	.word	16384
	.word	4210688
	.word	536887312
	.word	16
	.word	541065232
	.word	541065232
	.word	0
	.word	4210704
	.word	541081600
	.word	16400
	.word	4210688
	.word	541081600
	.word	536870912
	.word	536887296
	.word	16
	.word	541065232
	.word	4210688
	.word	541081616
	.word	4194304
	.word	16400
	.word	536870928
	.word	4194304
	.word	536887296
	.word	536870912
	.word	16400
	.word	536870928
	.word	541081616
	.word	4210688
	.word	541065216
	.word	4210704
	.word	541081600
	.word	0
	.word	541065232
	.word	16
	.word	16384
	.word	541065216
	.word	4210704
	.word	16384
	.word	4194320
	.word	536887312
	.word	0
	.word	541081600
	.word	536870912
	.word	4194320
	.word	536887312
	.section	.rodata.SB5,"a"
	.align	2
	.type	SB5, %object
	.size	SB5, 256
SB5:
	.word	256
	.word	34078976
	.word	34078720
	.word	1107296512
	.word	524288
	.word	256
	.word	1073741824
	.word	34078720
	.word	1074266368
	.word	524288
	.word	33554688
	.word	1074266368
	.word	1107296512
	.word	1107820544
	.word	524544
	.word	1073741824
	.word	33554432
	.word	1074266112
	.word	1074266112
	.word	0
	.word	1073742080
	.word	1107820800
	.word	1107820800
	.word	33554688
	.word	1107820544
	.word	1073742080
	.word	0
	.word	1107296256
	.word	34078976
	.word	33554432
	.word	1107296256
	.word	524544
	.word	524288
	.word	1107296512
	.word	256
	.word	33554432
	.word	1073741824
	.word	34078720
	.word	1107296512
	.word	1074266368
	.word	33554688
	.word	1073741824
	.word	1107820544
	.word	34078976
	.word	1074266368
	.word	256
	.word	33554432
	.word	1107820544
	.word	1107820800
	.word	524544
	.word	1107296256
	.word	1107820800
	.word	34078720
	.word	0
	.word	1074266112
	.word	1107296256
	.word	524544
	.word	33554688
	.word	1073742080
	.word	524288
	.word	0
	.word	1074266112
	.word	34078976
	.word	1073742080
	.section	.rodata.SB4,"a"
	.align	2
	.type	SB4, %object
	.size	SB4, 256
SB4:
	.word	8396801
	.word	8321
	.word	8321
	.word	128
	.word	8396928
	.word	8388737
	.word	8388609
	.word	8193
	.word	0
	.word	8396800
	.word	8396800
	.word	8396929
	.word	129
	.word	0
	.word	8388736
	.word	8388609
	.word	1
	.word	8192
	.word	8388608
	.word	8396801
	.word	128
	.word	8388608
	.word	8193
	.word	8320
	.word	8388737
	.word	1
	.word	8320
	.word	8388736
	.word	8192
	.word	8396928
	.word	8396929
	.word	129
	.word	8388736
	.word	8388609
	.word	8396800
	.word	8396929
	.word	129
	.word	0
	.word	0
	.word	8396800
	.word	8320
	.word	8388736
	.word	8388737
	.word	1
	.word	8396801
	.word	8321
	.word	8321
	.word	128
	.word	8396929
	.word	129
	.word	1
	.word	8192
	.word	8388609
	.word	8193
	.word	8396928
	.word	8388737
	.word	8193
	.word	8320
	.word	8388608
	.word	8396801
	.word	128
	.word	8388608
	.word	8192
	.word	8396928
	.section	.rodata.SB3,"a"
	.align	2
	.type	SB3, %object
	.size	SB3, 256
SB3:
	.word	520
	.word	134349312
	.word	0
	.word	134348808
	.word	134218240
	.word	0
	.word	131592
	.word	134218240
	.word	131080
	.word	134217736
	.word	134217736
	.word	131072
	.word	134349320
	.word	131080
	.word	134348800
	.word	520
	.word	134217728
	.word	8
	.word	134349312
	.word	512
	.word	131584
	.word	134348800
	.word	134348808
	.word	131592
	.word	134218248
	.word	131584
	.word	131072
	.word	134218248
	.word	8
	.word	134349320
	.word	512
	.word	134217728
	.word	134349312
	.word	134217728
	.word	131080
	.word	520
	.word	131072
	.word	134349312
	.word	134218240
	.word	0
	.word	512
	.word	131080
	.word	134349320
	.word	134218240
	.word	134217736
	.word	512
	.word	0
	.word	134348808
	.word	134218248
	.word	131072
	.word	134217728
	.word	134349320
	.word	8
	.word	131592
	.word	131584
	.word	134217736
	.word	134348800
	.word	134218248
	.word	520
	.word	134348800
	.word	131592
	.word	8
	.word	134348808
	.word	131584
	.section	.rodata.SB2,"a"
	.align	2
	.type	SB2, %object
	.size	SB2, 256
SB2:
	.word	-2146402272
	.word	-2147450880
	.word	32768
	.word	1081376
	.word	1048576
	.word	32
	.word	-2146435040
	.word	-2147450848
	.word	-2147483616
	.word	-2146402272
	.word	-2146402304
	.word	-2147483648
	.word	-2147450880
	.word	1048576
	.word	32
	.word	-2146435040
	.word	1081344
	.word	1048608
	.word	-2147450848
	.word	0
	.word	-2147483648
	.word	32768
	.word	1081376
	.word	-2146435072
	.word	1048608
	.word	-2147483616
	.word	0
	.word	1081344
	.word	32800
	.word	-2146402304
	.word	-2146435072
	.word	32800
	.word	0
	.word	1081376
	.word	-2146435040
	.word	1048576
	.word	-2147450848
	.word	-2146435072
	.word	-2146402304
	.word	32768
	.word	-2146435072
	.word	-2147450880
	.word	32
	.word	-2146402272
	.word	1081376
	.word	32
	.word	32768
	.word	-2147483648
	.word	32800
	.word	-2146402304
	.word	1048576
	.word	-2147483616
	.word	1048608
	.word	-2147450848
	.word	-2147483616
	.word	1048608
	.word	1081344
	.word	0
	.word	-2147450880
	.word	32800
	.word	-2147483648
	.word	-2146435040
	.word	-2146402272
	.word	1081344
	.section	.rodata.SB1,"a"
	.align	2
	.type	SB1, %object
	.size	SB1, 256
SB1:
	.word	16843776
	.word	0
	.word	65536
	.word	16843780
	.word	16842756
	.word	66564
	.word	4
	.word	65536
	.word	1024
	.word	16843776
	.word	16843780
	.word	1024
	.word	16778244
	.word	16842756
	.word	16777216
	.word	4
	.word	1028
	.word	16778240
	.word	16778240
	.word	66560
	.word	66560
	.word	16842752
	.word	16842752
	.word	16778244
	.word	65540
	.word	16777220
	.word	16777220
	.word	65540
	.word	0
	.word	1028
	.word	66564
	.word	16777216
	.word	65536
	.word	16843780
	.word	4
	.word	16842752
	.word	16843776
	.word	16777216
	.word	16777216
	.word	1024
	.word	16842756
	.word	65536
	.word	66560
	.word	16777220
	.word	1024
	.word	4
	.word	16778244
	.word	66564
	.word	16843780
	.word	65540
	.word	16842752
	.word	16778244
	.word	16777220
	.word	1028
	.word	66564
	.word	16843776
	.word	1028
	.word	16778240
	.word	16778240
	.word	0
	.word	65540
	.word	66560
	.word	0
	.word	16842756
