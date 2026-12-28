@ Main firmware build of lib/subghz/protocols/keeloq_common.c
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
	.file	"keeloq_common.c"
	.text
	.section	.text.subghz_protocol_keeloq_common_manufacturer_nl_extend,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_keeloq_common_manufacturer_nl_extend, %function
subghz_protocol_keeloq_common_manufacturer_nl_extend:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, r8, r9, lr}
	ldr	r6, .L7
	movs	r5, #0
.L2:
	cmp	r5, r3
	bne	.L5
	pop	{r4, r5, r6, r7, r8, r9, pc}
.L5:
	cmp	r5, #528
	bcs	.L3
	rsb	r4, r5, #15
	and	r4, r4, #63
	lsr	lr, r1, r4
	rsb	ip, r4, #32
	cmp	lr, #31
	it	ls
	subls	r4, r4, #32
	lsl	ip, r2, ip
	orr	ip, ip, lr
	ite	ls
	lsrls	r4, r2, r4
	movhi	r4, #0
	orr	r4, ip, r4
	lsr	ip, r0, #29
	ubfx	r9, r0, #25, #1
	and	ip, ip, #2
	ubfx	r8, r0, #19, #1
	orr	ip, ip, r9
	ubfx	r7, r0, #15, #1
	ubfx	lr, r0, #8, #1
	add	ip, r8, ip, lsl #1
	eor	r7, r7, r0, ror #1
	add	lr, lr, ip, lsl #1
	and	r0, r0, #1
	add	r0, r0, lr, lsl #1
	asr	r0, r6, r0
	and	r0, r0, #1
	eors	r0, r0, r7
	and	r4, r4, #1
	eors	r0, r0, r4
.L3:
	adds	r5, r5, #1
	b	.L2
.L8:
	.align	2
.L7:
	.word	979137582
	.size	subghz_protocol_keeloq_common_manufacturer_nl_extend, .-subghz_protocol_keeloq_common_manufacturer_nl_extend
	.section	.text.subghz_protocol_keeloq_common_encrypt,"ax",%progbits
	.align	1
	.global	subghz_protocol_keeloq_common_encrypt
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_keeloq_common_encrypt, %function
subghz_protocol_keeloq_common_encrypt:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, lr}
	ldr	r7, .L12
	movs	r5, #0
.L10:
	lsrs	r1, r0, #31
	ubfx	r4, r0, #26, #1
	add	r4, r4, r1, lsl #1
	ubfx	r1, r0, #20, #1
	add	r1, r1, r4, lsl #1
	ubfx	r4, r0, #9, #1
	add	r4, r4, r1, lsl #1
	ubfx	r1, r0, #1, #1
	add	r1, r1, r4, lsl #1
	and	r4, r5, #63
	rsb	lr, r4, #32
	sub	ip, r4, #32
	lsl	lr, r3, lr
	lsr	r4, r2, r4
	orr	r4, r4, lr
	lsr	ip, r3, ip
	eor	r6, r0, r0, lsr #16
	orr	r4, r4, ip
	asr	r1, r7, r1
	eors	r4, r4, r6
	eors	r1, r1, r4
	adds	r5, r5, #1
	lsls	r1, r1, #31
	cmp	r5, #528
	orr	r0, r1, r0, lsr #1
	bne	.L10
	pop	{r4, r5, r6, r7, pc}
.L13:
	.align	2
.L12:
	.word	979137582
	.size	subghz_protocol_keeloq_common_encrypt, .-subghz_protocol_keeloq_common_encrypt
	.section	.text.subghz_protocol_keeloq_common_decrypt,"ax",%progbits
	.align	1
	.global	subghz_protocol_keeloq_common_decrypt
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_keeloq_common_decrypt, %function
subghz_protocol_keeloq_common_decrypt:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, lr}
	ldr	r6, .L17
	movs	r4, #15
	mvn	r5, #512
.L15:
	ubfx	r1, r0, #15, #1
	eor	r7, r1, r0, ror #31
	and	r1, r4, #63
	rsb	lr, r1, #32
	sub	ip, r1, #32
	lsl	lr, r3, lr
	lsr	r1, r2, r1
	lsr	ip, r3, ip
	orr	r1, r1, lr
	orr	r1, r1, ip
	and	r1, r1, #1
	ubfx	ip, r0, #30, #1
	eors	r1, r1, r7
	ubfx	r7, r0, #25, #1
	add	r7, r7, ip, lsl #1
	ubfx	ip, r0, #19, #1
	add	ip, ip, r7, lsl #1
	ubfx	r7, r0, #8, #1
	add	r7, r7, ip, lsl #1
	and	r0, r0, #1
	add	r0, r0, r7, lsl #1
	asr	r0, r6, r0
	subs	r4, r4, #1
	and	r0, r0, #1
	cmp	r4, r5
	eor	r0, r0, r1
	bne	.L15
	pop	{r4, r5, r6, r7, pc}
.L18:
	.align	2
.L17:
	.word	979137582
	.size	subghz_protocol_keeloq_common_decrypt, .-subghz_protocol_keeloq_common_decrypt
	.section	.text.subghz_protocol_keeloq_common_normal_learning,"ax",%progbits
	.align	1
	.global	subghz_protocol_keeloq_common_normal_learning
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_keeloq_common_normal_learning, %function
subghz_protocol_keeloq_common_normal_learning:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, lr}
	bic	r4, r0, #-268435456
	orr	r0, r4, #536870912
	bl	subghz_protocol_keeloq_common_decrypt
	mov	r5, r0
	orr	r0, r4, #1610612736
	bl	subghz_protocol_keeloq_common_decrypt
	mov	r1, r0
	mov	r0, r5
	pop	{r3, r4, r5, pc}
	.size	subghz_protocol_keeloq_common_normal_learning, .-subghz_protocol_keeloq_common_normal_learning
	.section	.text.subghz_protocol_keeloq_common_secure_learning,"ax",%progbits
	.align	1
	.global	subghz_protocol_keeloq_common_secure_learning
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_keeloq_common_secure_learning, %function
subghz_protocol_keeloq_common_secure_learning:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, lr}
	bic	r0, r0, #-268435456
	mov	r5, r1
	bl	subghz_protocol_keeloq_common_decrypt
	mov	r4, r0
	mov	r0, r5
	bl	subghz_protocol_keeloq_common_decrypt
	mov	r1, r4
	pop	{r3, r4, r5, pc}
	.size	subghz_protocol_keeloq_common_secure_learning, .-subghz_protocol_keeloq_common_secure_learning
	.section	.text.subghz_protocol_keeloq_common_magic_xor_type1_learning,"ax",%progbits
	.align	1
	.global	subghz_protocol_keeloq_common_magic_xor_type1_learning
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_keeloq_common_magic_xor_type1_learning, %function
subghz_protocol_keeloq_common_magic_xor_type1_learning:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	bic	r1, r0, #-268435456
	eor	r0, r1, r2
	eors	r1, r1, r3
	bx	lr
	.size	subghz_protocol_keeloq_common_magic_xor_type1_learning, .-subghz_protocol_keeloq_common_magic_xor_type1_learning
	.section	.text.subghz_protocol_keeloq_common_faac_learning,"ax",%progbits
	.align	1
	.global	subghz_protocol_keeloq_common_faac_learning
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_keeloq_common_faac_learning, %function
subghz_protocol_keeloq_common_faac_learning:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, lr}
	mov	r4, r0
	bl	subghz_protocol_keeloq_common_encrypt
	lsrs	r4, r4, #16
	lsls	r4, r4, #16
	mov	r5, r0
	orr	r0, r4, #21504
	orr	r0, r0, #77
	bl	subghz_protocol_keeloq_common_encrypt
	mov	r1, r5
	pop	{r3, r4, r5, pc}
	.size	subghz_protocol_keeloq_common_faac_learning, .-subghz_protocol_keeloq_common_faac_learning
	.section	.text.subghz_protocol_keeloq_common_magic_serial_type1_learning,"ax",%progbits
	.align	1
	.global	subghz_protocol_keeloq_common_magic_serial_type1_learning
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_keeloq_common_magic_serial_type1_learning, %function
subghz_protocol_keeloq_common_magic_serial_type1_learning:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	add	r1, r0, r0, lsr #8
	mov	r3, r0
	and	r1, r1, #255
	mov	r0, r2
	orr	r1, r1, r3, lsl #8
	bx	lr
	.size	subghz_protocol_keeloq_common_magic_serial_type1_learning, .-subghz_protocol_keeloq_common_magic_serial_type1_learning
	.section	.text.subghz_protocol_keeloq_common_magic_serial_type2_learning,"ax",%progbits
	.align	1
	.global	subghz_protocol_keeloq_common_magic_serial_type2_learning
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_keeloq_common_magic_serial_type2_learning, %function
subghz_protocol_keeloq_common_magic_serial_type2_learning:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	mov	r1, r0
	rev	r1, r1
	mov	r0, r2
	bx	lr
	.size	subghz_protocol_keeloq_common_magic_serial_type2_learning, .-subghz_protocol_keeloq_common_magic_serial_type2_learning
	.section	.text.subghz_protocol_keeloq_common_magic_serial_type3_learning,"ax",%progbits
	.align	1
	.global	subghz_protocol_keeloq_common_magic_serial_type3_learning
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_keeloq_common_magic_serial_type3_learning, %function
subghz_protocol_keeloq_common_magic_serial_type3_learning:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	and	r2, r2, #-16777216
	bic	r0, r0, #-16777216
	orrs	r0, r0, r2
	mov	r1, r3
	bx	lr
	.size	subghz_protocol_keeloq_common_magic_serial_type3_learning, .-subghz_protocol_keeloq_common_magic_serial_type3_learning
	.section	.text.subghz_protocol_keeloq_common_decrypt_derived,"ax",%progbits
	.align	1
	.global	subghz_protocol_keeloq_common_decrypt_derived
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_keeloq_common_decrypt_derived, %function
subghz_protocol_keeloq_common_decrypt_derived:
	@ args = 4, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	mov	r1, r2
	mov	r2, r3
	ldr	r3, [sp]
	b	subghz_protocol_keeloq_common_manufacturer_nl_extend
	.size	subghz_protocol_keeloq_common_decrypt_derived, .-subghz_protocol_keeloq_common_decrypt_derived
	.section	.text.subghz_protocol_keeloq_common_learning_aerf,"ax",%progbits
	.align	1
	.global	subghz_protocol_keeloq_common_learning_aerf
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_keeloq_common_learning_aerf, %function
subghz_protocol_keeloq_common_learning_aerf:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, lr}
	bic	r4, r0, #-268435456
	mov	r1, r2
	orr	r0, r4, #536870912
	mov	r2, r3
	movs	r3, #64
	bl	subghz_protocol_keeloq_common_manufacturer_nl_extend
	mov	r5, r0
	orr	r0, r4, #1610612736
	bl	subghz_protocol_keeloq_common_manufacturer_nl_extend
	mov	r1, r0
	mov	r0, r5
	pop	{r3, r4, r5, pc}
	.size	subghz_protocol_keeloq_common_learning_aerf, .-subghz_protocol_keeloq_common_learning_aerf
	.section	.text.subghz_protocol_keeloq_common_learning_erreka,"ax",%progbits
	.align	1
	.global	subghz_protocol_keeloq_common_learning_erreka
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_keeloq_common_learning_erreka, %function
subghz_protocol_keeloq_common_learning_erreka:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	bic	r0, r0, #-268435456
	push	{r4, r5, r6, lr}
	orr	r0, r0, #536870912
	mov	r5, r1
	lsls	r4, r5, #4
	bl	subghz_protocol_keeloq_common_decrypt
	lsrs	r1, r5, #4
	and	r1, r1, #251662080
	and	r4, r4, #-268374016
	orrs	r4, r4, r1
	and	r5, r5, #16711935
	mov	r6, r0
	orr	r0, r4, r5
	orr	r0, r0, #1610612736
	bl	subghz_protocol_keeloq_common_decrypt
	mov	r1, r0
	mov	r0, r6
	pop	{r4, r5, r6, pc}
	.size	subghz_protocol_keeloq_common_learning_erreka, .-subghz_protocol_keeloq_common_learning_erreka
	.section	.text.subghz_protocol_keeloq_common_learning_pujol,"ax",%progbits
	.align	1
	.global	subghz_protocol_keeloq_common_learning_pujol
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_keeloq_common_learning_pujol, %function
subghz_protocol_keeloq_common_learning_pujol:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, lr}
	bic	r4, r0, #-268435456
	orr	r0, r4, #536870912
	bl	subghz_protocol_keeloq_common_decrypt
	mov	r5, r0
	orr	r0, r4, #1610612736
	bl	subghz_protocol_keeloq_common_decrypt
	mov	r1, r0
	ror	r1, r1, #16
	ror	r0, r5, #16
	pop	{r3, r4, r5, pc}
	.size	subghz_protocol_keeloq_common_learning_pujol, .-subghz_protocol_keeloq_common_learning_pujol
