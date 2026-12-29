@ Main firmware build of lib/nfc/helpers/crypto1.c
@ hand-written: crypto1_bit crypto1_byte crypto1_lfsr_rollback_word crypto1_prng_successor crypto1_word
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
	.file	"crypto1.c"
	.text
	.section	.text.crypto1_filter,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	crypto1_filter, %function
crypto1_filter:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	ldr	r3, .L2
	ubfx	r2, r0, #4, #4
	asrs	r3, r3, r2
	ldr	r2, .L2+4
	ubfx	r1, r0, #8, #4
	asrs	r2, r2, r1
	and	r2, r2, #4
	and	r3, r3, #8
	orrs	r3, r3, r2
	ldr	r2, .L2+8
	and	r1, r0, #15
	asrs	r2, r2, r1
	and	r2, r2, #16
	orrs	r3, r3, r2
	ldr	r2, .L2+12
	ubfx	r1, r0, #12, #4
	asrs	r2, r2, r1
	and	r2, r2, #2
	orrs	r3, r3, r2
	ubfx	r0, r0, #16, #4
	movw	r2, #55608
	asrs	r2, r2, r0
	and	r2, r2, #1
	ldr	r0, .L2+16
	orrs	r3, r3, r2
	lsrs	r0, r0, r3
	and	r0, r0, #1
	bx	lr
.L3:
	.align	2
.L2:
	.word	444864
	.word	247984
	.word	991936
	.word	123992
	.word	-329783286
	.size	crypto1_filter, .-crypto1_filter
	.section	.text.crypto1_alloc,"ax",%progbits
	.align	1
	.global	crypto1_alloc
	.syntax unified
	.thumb
	.thumb_func
	.type	crypto1_alloc, %function
crypto1_alloc:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	movs	r0, #8
	b	malloc
	.size	crypto1_alloc, .-crypto1_alloc
	.section	.text.crypto1_free,"ax",%progbits
	.align	1
	.global	crypto1_free
	.syntax unified
	.thumb
	.thumb_func
	.type	crypto1_free, %function
crypto1_free:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	b	free
	.size	crypto1_free, .-crypto1_free
	.section	.text.crypto1_reset,"ax",%progbits
	.align	1
	.global	crypto1_reset
	.syntax unified
	.thumb
	.thumb_func
	.type	crypto1_reset, %function
crypto1_reset:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	movs	r3, #0
	strd	r3, r3, [r0]
	bx	lr
	.size	crypto1_reset, .-crypto1_reset
	.section	.text.crypto1_init,"ax",%progbits
	.align	1
	.global	crypto1_init
	.syntax unified
	.thumb
	.thumb_func
	.type	crypto1_init, %function
crypto1_init:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, lr}
	movs	r5, #0
	mov	r7, r5
	movs	r1, #47
.L8:
	uxtb	r6, r1
	subs	r4, r6, #1
	eor	r4, r4, #7
	uxtb	r4, r4
	rsb	lr, r4, #32
	sub	ip, r4, #32
	lsl	lr, r3, lr
	lsr	r4, r2, r4
	lsr	ip, r3, ip
	orr	r4, r4, lr
	eor	r1, r1, #7
	orr	r4, r4, ip
	and	r4, r4, #1
	rsb	ip, r1, #32
	orr	r7, r4, r7, lsl #1
	lsl	ip, r3, ip
	sub	r4, r1, #32
	lsr	r1, r2, r1
	lsr	r4, r3, r4
	orr	r1, r1, ip
	orrs	r1, r1, r4
	and	r1, r1, #1
	subs	r6, r6, #2
	orr	r5, r1, r5, lsl #1
	sxtb	r1, r6
	adds	r4, r1, #1
	bne	.L8
	strd	r7, r5, [r0]
	pop	{r4, r5, r6, r7, pc}
	.size	crypto1_init, .-crypto1_init
@ uint8_t crypto1_bit(Crypto1*, uint8_t in, int is_encrypted)
@
@ Both filter layers are looked up in registers, and the halves swap their
@ roles instead of their values.
	.section	.text.crypto1_bit,"ax",%progbits
	.align	2
	.global	crypto1_bit
	.syntax unified
	.thumb
	.thumb_func
	.type	crypto1_bit, %function

	@ r3 = filter(\s), only bit 0 counts. Uses lr.
	.macro	c1_filter s
	ubfx	lr, \s, #16, #4
	lsr	lr, r7, lr
	and	r3, lr, #1
	ubfx	lr, \s, #12, #4
	lsr	lr, r6, lr
	bfi	r3, lr, #1, #1
	ubfx	lr, \s, #8, #4
	lsr	lr, r6, lr
	bfi	r3, lr, #2, #1
	ubfx	lr, \s, #4, #4
	lsr	lr, r7, lr
	bfi	r3, lr, #3, #1
	and	lr, \s, #15
	lsr	lr, r6, lr
	bfi	r3, lr, #4, #1
	lsr	r3, r8, r3
	.endm

	@ bit 0 of lr = parity of lr
	.macro	c1_parity
	eor	lr, lr, lr, lsr #16
	eor	lr, lr, lr, lsr #8
	eor	lr, lr, lr, lsr #4
	eor	lr, lr, lr, lsr #2
	eor	lr, lr, lr, lsr #1
	.endm

	@ One clock. Keystream goes into r2 from the top, input comes from bit 0 of r11.
	@ The new bit goes into \e, which is the odd half for the next clock.
	.macro	c1_step o, e
	c1_filter \o
	and	lr, \o, r9
	and	r1, \e, r10
	eor	lr, lr, r1
	c1_parity
	lsrs	r1, r3, #1
	rrx	r2, r2
	and	r3, r3, ip
	eor	lr, lr, r3
	eor	lr, lr, r11
	lsrs	lr, lr, #1
	adc	\e, \e, \e
	lsr	r11, r11, #1
	.endm

crypto1_bit:
	push	{r4, r5, r6, r7, r8, r9, r10, r11, lr}
	cmp	r2, #0
	ite	ne
	movne	ip, #1
	moveq	ip, #0
	cmp	r1, #0
	ite	ne
	movne	r11, #1
	moveq	r11, #0
	ldrd	r4, r5, [r0]		@ odd, even
	movw	r6, #0xf22c		@ first layer of the filter: bits 0-3, 8-11, 12-15
	movw	r7, #0xd938		@ first layer of the filter: bits 4-7, 16-19
	ldr	r8, =0xec57e80a		@ second layer of the filter
	ldr	r9, =0x29ce5c		@ feedback of the odd half
	ldr	r10, =0x870804		@ feedback of the even half
	c1_step	r4, r5
	strd	r5, r4, [r0]
	lsrs	r0, r2, #31
	pop	{r4, r5, r6, r7, r8, r9, r10, r11, pc}
	.ltorg
	.purgem	c1_step
	.purgem	c1_filter
	.purgem	c1_parity
	.size	crypto1_bit, .-crypto1_bit
@ uint8_t crypto1_byte(Crypto1*, uint8_t in, int is_encrypted)
@
@ Both filter layers are looked up in registers, and the halves swap their
@ roles instead of their values.
	.section	.text.crypto1_byte,"ax",%progbits
	.align	2
	.global	crypto1_byte
	.syntax unified
	.thumb
	.thumb_func
	.type	crypto1_byte, %function

	@ r3 = filter(\s), only bit 0 counts. Uses lr.
	.macro	c1_filter s
	ubfx	lr, \s, #16, #4
	lsr	lr, r7, lr
	and	r3, lr, #1
	ubfx	lr, \s, #12, #4
	lsr	lr, r6, lr
	bfi	r3, lr, #1, #1
	ubfx	lr, \s, #8, #4
	lsr	lr, r6, lr
	bfi	r3, lr, #2, #1
	ubfx	lr, \s, #4, #4
	lsr	lr, r7, lr
	bfi	r3, lr, #3, #1
	and	lr, \s, #15
	lsr	lr, r6, lr
	bfi	r3, lr, #4, #1
	lsr	r3, r8, r3
	.endm

	@ bit 0 of lr = parity of lr
	.macro	c1_parity
	eor	lr, lr, lr, lsr #16
	eor	lr, lr, lr, lsr #8
	eor	lr, lr, lr, lsr #4
	eor	lr, lr, lr, lsr #2
	eor	lr, lr, lr, lsr #1
	.endm

	@ One clock. Keystream goes into r2 from the top, input comes from bit 0 of r11.
	@ The new bit goes into \e, which is the odd half for the next clock.
	.macro	c1_step o, e
	c1_filter \o
	and	lr, \o, r9
	and	r1, \e, r10
	eor	lr, lr, r1
	c1_parity
	lsrs	r1, r3, #1
	rrx	r2, r2
	and	r3, r3, ip
	eor	lr, lr, r3
	eor	lr, lr, r11
	lsrs	lr, lr, #1
	adc	\e, \e, \e
	lsr	r11, r11, #1
	.endm

crypto1_byte:
	push	{r0, r4, r5, r6, r7, r8, r9, r10, r11, lr}
	cmp	r2, #0
	ite	ne
	movne	ip, #1
	moveq	ip, #0
	mov	r11, r1
	ldrd	r4, r5, [r0]		@ odd, even
	movw	r6, #0xf22c		@ first layer of the filter: bits 0-3, 8-11, 12-15
	movw	r7, #0xd938		@ first layer of the filter: bits 4-7, 16-19
	ldr	r8, =0xec57e80a		@ second layer of the filter
	ldr	r9, =0x29ce5c		@ feedback of the odd half
	ldr	r10, =0x870804		@ feedback of the even half
	movs	r0, #4
1:	c1_step	r4, r5
	c1_step	r5, r4
	subs	r0, r0, #1
	bne	1b
	pop	{r1}
	strd	r4, r5, [r1]
	lsrs	r0, r2, #24
	pop	{r4, r5, r6, r7, r8, r9, r10, r11, pc}
	.ltorg
	.purgem	c1_step
	.purgem	c1_filter
	.purgem	c1_parity
	.size	crypto1_byte, .-crypto1_byte
@ uint32_t crypto1_word(Crypto1*, uint32_t in, int is_encrypted)
@
@ Both filter layers are looked up in registers, and the halves swap their
@ roles instead of their values.
	.section	.text.crypto1_word,"ax",%progbits
	.align	2
	.global	crypto1_word
	.syntax unified
	.thumb
	.thumb_func
	.type	crypto1_word, %function

	@ r3 = filter(\s), only bit 0 counts. Uses lr.
	.macro	c1_filter s
	ubfx	lr, \s, #16, #4
	lsr	lr, r7, lr
	and	r3, lr, #1
	ubfx	lr, \s, #12, #4
	lsr	lr, r6, lr
	bfi	r3, lr, #1, #1
	ubfx	lr, \s, #8, #4
	lsr	lr, r6, lr
	bfi	r3, lr, #2, #1
	ubfx	lr, \s, #4, #4
	lsr	lr, r7, lr
	bfi	r3, lr, #3, #1
	and	lr, \s, #15
	lsr	lr, r6, lr
	bfi	r3, lr, #4, #1
	lsr	r3, r8, r3
	.endm

	@ bit 0 of lr = parity of lr
	.macro	c1_parity
	eor	lr, lr, lr, lsr #16
	eor	lr, lr, lr, lsr #8
	eor	lr, lr, lr, lsr #4
	eor	lr, lr, lr, lsr #2
	eor	lr, lr, lr, lsr #1
	.endm

	@ One clock. Keystream goes into r2 from the top, input comes from bit 0 of r11.
	@ The new bit goes into \e, which is the odd half for the next clock.
	.macro	c1_step o, e
	c1_filter \o
	and	lr, \o, r9
	and	r1, \e, r10
	eor	lr, lr, r1
	c1_parity
	lsrs	r1, r3, #1
	rrx	r2, r2
	and	r3, r3, ip
	eor	lr, lr, r3
	eor	lr, lr, r11
	lsrs	lr, lr, #1
	adc	\e, \e, \e
	lsr	r11, r11, #1
	.endm

crypto1_word:
	push	{r0, r4, r5, r6, r7, r8, r9, r10, r11, lr}
	cmp	r2, #0
	ite	ne
	movne	ip, #1
	moveq	ip, #0
	rev	r11, r1			@ bytes go in from the highest one
	ldrd	r4, r5, [r0]		@ odd, even
	movw	r6, #0xf22c		@ first layer of the filter: bits 0-3, 8-11, 12-15
	movw	r7, #0xd938		@ first layer of the filter: bits 4-7, 16-19
	ldr	r8, =0xec57e80a		@ second layer of the filter
	ldr	r9, =0x29ce5c		@ feedback of the odd half
	ldr	r10, =0x870804		@ feedback of the even half
	movs	r0, #16
1:	c1_step	r4, r5
	c1_step	r5, r4
	subs	r0, r0, #1
	bne	1b
	pop	{r1}
	strd	r4, r5, [r1]
	rev	r0, r2
	pop	{r4, r5, r6, r7, r8, r9, r10, r11, pc}
	.ltorg
	.purgem	c1_step
	.purgem	c1_filter
	.purgem	c1_parity
	.size	crypto1_word, .-crypto1_word
@ uint32_t crypto1_prng_successor(uint32_t x, uint32_t n)
@
@ 8 steps at once: none of their new bits is needed inside of the same 8 steps.
	.section	.text.crypto1_prng_successor,"ax",%progbits
	.align	2
	.global	crypto1_prng_successor
	.syntax unified
	.thumb
	.thumb_func
	.type	crypto1_prng_successor, %function

crypto1_prng_successor:
	rev	r0, r0
	subs	r1, r1, #8
	blo	2f
1:	lsrs	r2, r0, #16
	eor	r2, r2, r0, lsr #18
	eor	r2, r2, r0, lsr #19
	eor	r2, r2, r0, lsr #21
	lsrs	r0, r0, #8
	orr	r0, r0, r2, lsl #24
	subs	r1, r1, #8
	bhs	1b
2:	adds	r1, r1, #8		@ up to 7 steps left
	beq	3f
	lsrs	r2, r0, #16
	eor	r2, r2, r0, lsr #18
	eor	r2, r2, r0, lsr #19
	eor	r2, r2, r0, lsr #21
	lsrs	r0, r0, r1
	rsb	r1, r1, #32
	lsls	r2, r2, r1
	orrs	r0, r0, r2
3:	rev	r0, r0
	bx	lr
	.size	crypto1_prng_successor, .-crypto1_prng_successor
	.section	.text.crypto1_decrypt,"ax",%progbits
	.align	1
	.global	crypto1_decrypt
	.syntax unified
	.thumb
	.thumb_func
	.type	crypto1_decrypt, %function
crypto1_decrypt:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, r8, lr}
	mov	r6, r0
	mov	r0, r1
	mov	r5, r2
	mov	r7, r1
	bl	bit_buffer_get_size
	mov	r1, r0
	mov	r4, r0
	mov	r0, r5
	bl	bit_buffer_set_size
	mov	r0, r7
	bl	bit_buffer_get_data
	cmp	r4, #7
	mov	r8, r0
	bls	.L23
	lsrs	r4, r4, #3
	movs	r7, #0
.L24:
	movs	r2, #0
	mov	r1, r2
	mov	r0, r6
	bl	crypto1_byte
	ldrb	r3, [r8, r7]	@ zero_extendqisi2
	eor	r2, r0, r3
	mov	r1, r7
	uxtb	r2, r2
	mov	r0, r5
	adds	r7, r7, #1
	bl	bit_buffer_set_byte
	cmp	r4, r7
	bne	.L24
	pop	{r4, r5, r6, r7, r8, pc}
.L23:
	movs	r2, #0
	ldrb	r7, [r0]	@ zero_extendqisi2
	mov	r1, r2
	mov	r0, r6
	bl	crypto1_bit
	movs	r2, #0
	mov	r1, r2
	mov	r8, r0
	mov	r0, r6
	bl	crypto1_bit
	movs	r2, #0
	mov	r1, r2
	mov	r4, r0
	mov	r0, r6
	bl	crypto1_bit
	ubfx	r3, r7, #1, #1
	ubfx	r2, r7, #2, #1
	eors	r4, r4, r3
	uxtb	r3, r4
	eor	r4, r0, r2
	uxtb	r4, r4
	movs	r2, #0
	lsls	r4, r4, #2
	mov	r1, r2
	orr	r4, r4, r3, lsl #1
	mov	r0, r6
	and	r3, r7, #1
	eor	r8, r8, r3
	bl	crypto1_bit
	orr	r4, r4, r8
	ubfx	r7, r7, #3, #1
	eors	r0, r0, r7
	sxtb	r4, r4
	orr	r4, r4, r0, lsl #3
	uxtb	r2, r4
	mov	r0, r5
	movs	r1, #0
	pop	{r4, r5, r6, r7, r8, lr}
	b	bit_buffer_set_byte
	.size	crypto1_decrypt, .-crypto1_decrypt
	.section	.text.crypto1_encrypt,"ax",%progbits
	.align	1
	.global	crypto1_encrypt
	.syntax unified
	.thumb
	.thumb_func
	.type	crypto1_encrypt, %function
crypto1_encrypt:
	@ args = 0, pretend = 0, frame = 8
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r2, r4, r5, r6, r7, r8, r9, r10, fp, lr}
	mov	r7, r0
	mov	r0, r2
	mov	r4, r2
	mov	r6, r3
	mov	r10, r1
	bl	bit_buffer_get_size
	mov	r1, r0
	mov	r5, r0
	mov	r0, r6
	bl	bit_buffer_set_size
	mov	r0, r4
	bl	bit_buffer_get_data
	cmp	r5, #7
	mov	r8, r0
	bls	.L31
	lsrs	r5, r5, #3
	movs	r4, #0
.L28:
	cmp	r10, #0
	beq	.L32
	ldrb	r1, [r10, r4]	@ zero_extendqisi2
.L30:
	movs	r2, #0
	mov	r0, r7
	bl	crypto1_byte
	ldrb	r3, [r8, r4]	@ zero_extendqisi2
	str	r3, [sp, #4]
	eor	r9, r0, r3
	ldr	r0, [r7]
	bl	crypto1_filter
	ldr	r3, [sp, #4]
	mov	fp, r0
	mov	r0, r3
	bl	nfc_util_odd_parity8
	uxtb	r9, r9
	eor	r0, r0, fp
	and	r3, r0, #1
	mov	r1, r4
	mov	r2, r9
	mov	r0, r6
	adds	r4, r4, #1
	bl	bit_buffer_set_byte_with_parity
	cmp	r5, r4
	bne	.L28
	add	sp, sp, #12
	@ sp needed
	pop	{r4, r5, r6, r7, r8, r9, r10, fp, pc}
.L29:
	movs	r2, #0
	mov	r1, r2
	mov	r0, r7
	bl	crypto1_bit
	ldrb	r4, [r8]	@ zero_extendqisi2
	asr	r4, r4, r9
	and	r4, r4, #1
	eor	r2, r4, r0
	lsl	r2, r2, r9
	orr	r2, r10, r2
	uxtb	r10, r2
	add	r9, r9, #1
.L27:
	cmp	r9, r5
	bne	.L29
	mov	r2, r10
	movs	r1, #0
	mov	r0, r6
	add	sp, sp, #12
	@ sp needed
	pop	{r4, r5, r6, r7, r8, r9, r10, fp, lr}
	b	bit_buffer_set_byte
.L31:
	mov	r9, #0
	mov	r10, r9
	b	.L27
.L32:
	mov	r1, r10
	b	.L30
	.size	crypto1_encrypt, .-crypto1_encrypt
	.section	.text.crypto1_encrypt_reader_nonce,"ax",%progbits
	.align	1
	.global	crypto1_encrypt_reader_nonce
	.syntax unified
	.thumb
	.thumb_func
	.type	crypto1_encrypt_reader_nonce, %function
crypto1_encrypt_reader_nonce:
	@ args = 20, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, r6, r7, r8, r9, r10, fp, lr}
	ldr	r9, [sp, #52]
	ldrb	r8, [sp, #56]	@ zero_extendqisi2
	mov	r4, r0
	movs	r1, #8
	mov	r0, r9
	mov	r7, r2
	mov	r5, r3
	bl	bit_buffer_set_size_bytes
	ldr	r0, [sp, #44]
	movs	r1, #4
	bl	bit_lib_bytes_to_num_be
	mov	r2, r7
	mov	r6, r0
	mov	r3, r5
	mov	r0, r4
	bl	crypto1_init
	ldr	r1, [sp, #40]
	eors	r1, r1, r6
	cmp	r8, #0
	beq	.L35
	movs	r2, #1
	mov	r0, r4
	bl	crypto1_word
	eors	r6, r6, r0
.L36:
	ldr	r7, [sp, #48]
	movs	r5, #0
	subs	r7, r7, #1
.L37:
	ldrb	r1, [r7, #1]!	@ zero_extendqisi2
	movs	r2, #0
	mov	r0, r4
	bl	crypto1_byte
	ldrb	fp, [r7]	@ zero_extendqisi2
	eor	r8, r0, fp
	ldr	r0, [r4]
	bl	crypto1_filter
	mov	r10, r0
	mov	r0, fp
	bl	nfc_util_odd_parity8
	uxtb	r8, r8
	eor	r0, r0, r10
	and	r3, r0, #1
	mov	r1, r5
	mov	r2, r8
	mov	r0, r9
	adds	r5, r5, #1
	bl	bit_buffer_set_byte_with_parity
	cmp	r5, #4
	strb	r8, [r7]
	bne	.L37
	mov	r0, r6
	movs	r1, #32
	bl	crypto1_prng_successor
	mov	r6, r0
.L38:
	movs	r1, #8
	mov	r0, r6
	bl	crypto1_prng_successor
	movs	r2, #0
	mov	r1, r2
	mov	r6, r0
	mov	r0, r4
	bl	crypto1_byte
	uxtb	r10, r6
	eor	r7, r0, r10
	ldr	r0, [r4]
	bl	crypto1_filter
	mov	r8, r0
	mov	r0, r10
	bl	nfc_util_odd_parity8
	uxtb	r7, r7
	eor	r0, r0, r8
	and	r3, r0, #1
	mov	r1, r5
	mov	r2, r7
	mov	r0, r9
	adds	r5, r5, #1
	bl	bit_buffer_set_byte_with_parity
	cmp	r5, #8
	bne	.L38
	pop	{r3, r4, r5, r6, r7, r8, r9, r10, fp, pc}
.L35:
	mov	r2, r8
	mov	r0, r4
	bl	crypto1_word
	b	.L36
	.size	crypto1_encrypt_reader_nonce, .-crypto1_encrypt_reader_nonce
@ uint32_t crypto1_lfsr_rollback_word(Crypto1*, uint32_t in, int fb)
@
@ Both filter layers are looked up in registers, and the halves swap their
@ roles instead of their values.
	.section	.text.crypto1_lfsr_rollback_word,"ax",%progbits
	.align	2
	.global	crypto1_lfsr_rollback_word
	.syntax unified
	.thumb
	.thumb_func
	.type	crypto1_lfsr_rollback_word, %function

	@ r3 = filter(\s), only bit 0 counts. Uses lr.
	.macro	c1_filter s
	ubfx	lr, \s, #16, #4
	lsr	lr, r7, lr
	and	r3, lr, #1
	ubfx	lr, \s, #12, #4
	lsr	lr, r6, lr
	bfi	r3, lr, #1, #1
	ubfx	lr, \s, #8, #4
	lsr	lr, r6, lr
	bfi	r3, lr, #2, #1
	ubfx	lr, \s, #4, #4
	lsr	lr, r7, lr
	bfi	r3, lr, #3, #1
	and	lr, \s, #15
	lsr	lr, r6, lr
	bfi	r3, lr, #4, #1
	lsr	r3, r8, r3
	.endm

	@ bit 0 of lr = parity of lr
	.macro	c1_parity
	eor	lr, lr, lr, lsr #16
	eor	lr, lr, lr, lsr #8
	eor	lr, lr, lr, lsr #4
	eor	lr, lr, lr, lsr #2
	eor	lr, lr, lr, lsr #1
	.endm

	@ One clock back. Keystream goes into r2 from the bottom, input comes from the top of r11.
	.macro	c1_back o, e
	c1_filter \e
	lsrs	r1, r3, #1
	adc	r2, r2, r2
	bic	\o, \o, #0xff000000
	and	lr, \o, #1
	lsr	\o, \o, #1
	and	r1, \o, r10
	eor	lr, lr, r1
	and	r1, \e, r9
	eor	lr, lr, r1
	c1_parity
	and	r3, r3, ip
	eor	lr, lr, r3
	eor	lr, lr, r11, lsr #31
	lsl	r11, r11, #1
	and	lr, lr, #1
	orr	\o, \o, lr, lsl #23
	.endm

crypto1_lfsr_rollback_word:
	push	{r0, r4, r5, r6, r7, r8, r9, r10, r11, lr}
	cmp	r2, #0
	ite	ne
	movne	ip, #1
	moveq	ip, #0
	rev	r11, r1
	ldrd	r4, r5, [r0]		@ odd, even
	movw	r6, #0xf22c		@ first layer of the filter: bits 0-3, 8-11, 12-15
	movw	r7, #0xd938		@ first layer of the filter: bits 4-7, 16-19
	ldr	r8, =0xec57e80a		@ second layer of the filter
	ldr	r9, =0x29ce5c		@ feedback of the odd half
	ldr	r10, =0x870804		@ feedback of the even half
	movs	r0, #16
1:	c1_back	r4, r5
	c1_back	r5, r4
	subs	r0, r0, #1
	bne	1b
	pop	{r1}
	strd	r4, r5, [r1]
	rev	r0, r2
	pop	{r4, r5, r6, r7, r8, r9, r10, r11, pc}
	.ltorg
	.purgem	c1_back
	.purgem	c1_filter
	.purgem	c1_parity
	.size	crypto1_lfsr_rollback_word, .-crypto1_lfsr_rollback_word
	.section	.text.crypto1_nonce_matches_encrypted_parity_bits,"ax",%progbits
	.align	1
	.global	crypto1_nonce_matches_encrypted_parity_bits
	.syntax unified
	.thumb
	.thumb_func
	.type	crypto1_nonce_matches_encrypted_parity_bits, %function
crypto1_nonce_matches_encrypted_parity_bits:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, lr}
	mov	r4, r1
	mov	r6, r0
	lsrs	r0, r0, #24
	mov	r5, r2
	bl	nfc_util_even_parity8
	lsrs	r3, r4, #16
	eor	r3, r3, r5, lsr #3
	and	r3, r3, #1
	cmp	r0, r3
	beq	.L47
.L49:
	movs	r0, #0
.L48:
	pop	{r4, r5, r6, pc}
.L47:
	ubfx	r0, r6, #16, #8
	bl	nfc_util_even_parity8
	lsrs	r3, r4, #8
	eor	r3, r3, r5, lsr #2
	and	r3, r3, #1
	cmp	r0, r3
	bne	.L49
	ubfx	r0, r6, #8, #8
	bl	nfc_util_even_parity8
	eor	r4, r4, r5, lsr #1
	and	r4, r4, #1
	subs	r3, r4, r0
	rsbs	r0, r3, #0
	adcs	r0, r0, r3
	b	.L48
	.size	crypto1_nonce_matches_encrypted_parity_bits, .-crypto1_nonce_matches_encrypted_parity_bits
	.section	.text.crypto1_is_weak_prng_nonce,"ax",%progbits
	.align	1
	.global	crypto1_is_weak_prng_nonce
	.syntax unified
	.thumb
	.thumb_func
	.type	crypto1_is_weak_prng_nonce, %function
crypto1_is_weak_prng_nonce:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	cbz	r0, .L51
	lsrs	r3, r0, #16
	lsls	r3, r3, #8
	orr	r3, r3, r0, lsr #24
	uxth	r3, r3
	movs	r1, #16
.L52:
	lsrs	r2, r3, #3
	eor	r2, r2, r3, lsr #2
	eors	r2, r2, r3
	eor	r2, r2, r3, lsr #5
	lsls	r2, r2, #15
	uxth	r2, r2
	orr	r3, r2, r3, lsr #1
	subs	r2, r1, #1
	ands	r1, r2, #255
	bne	.L52
	rev16	r3, r3
	uxth	r0, r0
	uxth	r3, r3
	subs	r3, r3, r0
	rsbs	r0, r3, #0
	adcs	r0, r0, r3
.L51:
	bx	lr
	.size	crypto1_is_weak_prng_nonce, .-crypto1_is_weak_prng_nonce
	.section	.text.crypto1_decrypt_nt_enc,"ax",%progbits
	.align	1
	.global	crypto1_decrypt_nt_enc
	.syntax unified
	.thumb
	.thumb_func
	.type	crypto1_decrypt_nt_enc, %function
crypto1_decrypt_nt_enc:
	@ args = 0, pretend = 0, frame = 16
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, lr}
	sub	sp, sp, #20
	mov	r5, r1
	mov	r4, r0
	movs	r1, #6
	mov	r0, sp
	stm	r0, {r2, r3}
	bl	bit_lib_bytes_to_num_be
	eors	r4, r4, r5
	mov	r3, r1
	mov	r2, r0
	add	r0, sp, #8
	bl	crypto1_init
	mov	r1, r4
	movs	r2, #1
	add	r0, sp, #8
	bl	crypto1_word
	movs	r2, #1
	mov	r1, r4
	add	r0, sp, #8
	bl	crypto1_lfsr_rollback_word
	eors	r0, r0, r5
	add	sp, sp, #20
	@ sp needed
	pop	{r4, r5, pc}
	.size	crypto1_decrypt_nt_enc, .-crypto1_decrypt_nt_enc
@ The same code is also used as:
	.global	iso14443_4_layer_free
	.thumb_set	iso14443_4_layer_free, crypto1_free
