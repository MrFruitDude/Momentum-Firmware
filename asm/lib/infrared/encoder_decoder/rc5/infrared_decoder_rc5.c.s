@ Main firmware build of lib/infrared/encoder_decoder/rc5/infrared_decoder_rc5.c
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
	.file	"infrared_decoder_rc5.c"
	.text
	.section	.text.reverse,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	reverse, %function
reverse:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	movs	r2, #0
	push	{r4, lr}
	mov	r1, r0
	movs	r4, #1
	mov	r0, r2
.L3:
	asr	r3, r1, r2
	ands	r3, r3, #1
	ittt	ne
	rsbne	r3, r2, #7
	lslne	r3, r4, r3
	sxtbne	r3, r3
	adds	r2, r2, #1
	orrs	r3, r3, r0
	cmp	r2, #8
	uxtb	r0, r3
	bne	.L3
	pop	{r4, pc}
	.size	reverse, .-reverse
	.section	.text.infrared_decoder_rc5_interpret,"ax",%progbits
	.align	1
	.global	infrared_decoder_rc5_interpret
	.syntax unified
	.thumb
	.thumb_func
	.type	infrared_decoder_rc5_interpret, %function
infrared_decoder_rc5_interpret:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, r8, r9, r10, lr}
	mov	r4, r0
	ldrb	r0, [r0, #54]	@ zero_extendqisi2
	ldrb	r6, [r4, #55]	@ zero_extendqisi2
	mvns	r0, r0
	mvns	r6, r6
	uxtb	r0, r0
	uxtb	r6, r6
	strb	r0, [r4, #54]
	strb	r6, [r4, #55]
	ldr	r2, [r4, #54]
	ands	r3, r2, #1
	beq	.L10
	tst	r2, #2
	ite	eq
	moveq	r8, #7
	movne	r8, #6
	ubfx	r9, r2, #2, #1
	bl	reverse
	and	r7, r0, #31
	mov	r0, r6
	bl	reverse
	ldr	r10, [r4, #36]
	ldr	r5, [r4, #4]
	cmp	r10, r7
	ubfx	r0, r0, #2, #8
	bne	.L14
	ldr	r3, [r4, #40]
	cmp	r3, r0
	bne	.L14
	ldrsb	r3, [r4, #32]
	cmp	r3, r8
	bne	.L14
	subs	r3, r5, #0
	it	ne
	movne	r3, #1
	sub	r2, r3, r9
	rsbs	r3, r2, #0
	adcs	r3, r3, r2
.L9:
	strd	r7, r0, [r4, #36]
	strb	r3, [r4, #44]
	str	r9, [r4, #4]
	strb	r8, [r4, #32]
	movs	r0, #1
.L7:
	pop	{r4, r5, r6, r7, r8, r9, r10, pc}
.L14:
	movs	r3, #0
	b	.L9
.L10:
	mov	r0, r3
	b	.L7
	.size	infrared_decoder_rc5_interpret, .-infrared_decoder_rc5_interpret
@ The same code is also used as:
	.global	folded_lib_infrared_encoder_decoder_rc5_infrared_decoder_rc5_c_reverse
	.thumb_set	folded_lib_infrared_encoder_decoder_rc5_infrared_decoder_rc5_c_reverse, reverse
