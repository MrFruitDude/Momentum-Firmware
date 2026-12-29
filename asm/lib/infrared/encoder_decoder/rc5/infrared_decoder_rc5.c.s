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
	.section	.text.infrared_decoder_rc5_check_ready,"ax",%progbits
	.align	1
	.global	infrared_decoder_rc5_check_ready
	.syntax unified
	.thumb
	.thumb_func
	.type	infrared_decoder_rc5_check_ready, %function
infrared_decoder_rc5_check_ready:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	ldr	r0, [r0]
	b	infrared_common_decoder_check_ready
	.size	infrared_decoder_rc5_check_ready, .-infrared_decoder_rc5_check_ready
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
	ldrb	r5, [r4, #55]	@ zero_extendqisi2
	mvns	r0, r0
	mvns	r5, r5
	uxtb	r0, r0
	uxtb	r5, r5
	strb	r0, [r4, #54]
	strb	r5, [r4, #55]
	ldr	r7, [r4, #54]
	ands	r3, r7, #1
	beq	.L11
	tst	r7, #2
	ite	eq
	moveq	r8, #7
	movne	r8, #6
	bl	reverse
	and	r6, r0, #31
	mov	r0, r5
	bl	reverse
	ldr	r10, [r4, #36]
	ldr	r9, [r4, #4]
	cmp	r10, r6
	ubfx	r7, r7, #2, #1
	ubfx	r0, r0, #2, #8
	bne	.L15
	ldr	r3, [r4, #40]
	cmp	r3, r0
	bne	.L15
	ldrsb	r3, [r4, #32]
	cmp	r3, r8
	bne	.L15
	ldrb	r3, [r9, #4]	@ zero_extendqisi2
	subs	r2, r3, r7
	rsbs	r3, r2, #0
	adcs	r3, r3, r2
.L10:
	strb	r3, [r4, #44]
	strb	r7, [r9, #4]
	strd	r6, r0, [r4, #36]
	strb	r8, [r4, #32]
	movs	r0, #1
.L8:
	pop	{r4, r5, r6, r7, r8, r9, r10, pc}
.L15:
	movs	r3, #0
	b	.L10
.L11:
	mov	r0, r3
	b	.L8
	.size	infrared_decoder_rc5_interpret, .-infrared_decoder_rc5_interpret
	.section	.text.infrared_decoder_rc5_alloc,"ax",%progbits
	.align	1
	.global	infrared_decoder_rc5_alloc
	.syntax unified
	.thumb
	.thumb_func
	.type	infrared_decoder_rc5_alloc, %function
infrared_decoder_rc5_alloc:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	movs	r0, #8
	bl	malloc
	movs	r3, #0
	mov	r4, r0
	strb	r3, [r0, #4]
	ldr	r0, .L17
	bl	infrared_common_decoder_alloc
	str	r0, [r4]
	str	r4, [r0, #4]
	mov	r0, r4
	pop	{r4, pc}
.L18:
	.align	2
.L17:
	.word	infrared_protocol_rc5
	.size	infrared_decoder_rc5_alloc, .-infrared_decoder_rc5_alloc
	.section	.text.infrared_decoder_rc5_decode,"ax",%progbits
	.align	1
	.global	infrared_decoder_rc5_decode
	.syntax unified
	.thumb
	.thumb_func
	.type	infrared_decoder_rc5_decode, %function
infrared_decoder_rc5_decode:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	ldr	r0, [r0]
	b	infrared_common_decode
	.size	infrared_decoder_rc5_decode, .-infrared_decoder_rc5_decode
	.section	.text.infrared_decoder_rc5_free,"ax",%progbits
	.align	1
	.global	infrared_decoder_rc5_free
	.syntax unified
	.thumb
	.thumb_func
	.type	infrared_decoder_rc5_free, %function
infrared_decoder_rc5_free:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	mov	r4, r0
	ldr	r0, [r0]
	bl	infrared_common_decoder_free
	mov	r0, r4
	pop	{r4, lr}
	b	free
	.size	infrared_decoder_rc5_free, .-infrared_decoder_rc5_free
	.section	.text.infrared_decoder_rc5_reset,"ax",%progbits
	.align	1
	.global	infrared_decoder_rc5_reset
	.syntax unified
	.thumb
	.thumb_func
	.type	infrared_decoder_rc5_reset, %function
infrared_decoder_rc5_reset:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	ldr	r0, [r0]
	b	infrared_common_decoder_reset
	.size	infrared_decoder_rc5_reset, .-infrared_decoder_rc5_reset
@ The same code is also used as:
	.global	folded_lib_infrared_encoder_decoder_rc5_infrared_decoder_rc5_c_reverse
	.thumb_set	folded_lib_infrared_encoder_decoder_rc5_infrared_decoder_rc5_c_reverse, reverse
	.global	infrared_decoder_rc6_check_ready
	.thumb_set	infrared_decoder_rc6_check_ready, infrared_decoder_rc5_check_ready
	.global	infrared_decoder_rc6_decode
	.thumb_set	infrared_decoder_rc6_decode, infrared_decoder_rc5_decode
	.global	infrared_decoder_rc6_free
	.thumb_set	infrared_decoder_rc6_free, infrared_decoder_rc5_free
	.global	infrared_decoder_rc6_reset
	.thumb_set	infrared_decoder_rc6_reset, infrared_decoder_rc5_reset
