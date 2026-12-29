@ Main firmware build of lib/subghz/protocols/clemsa.c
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
	.file	"clemsa.c"
	.text
	.section	.text.subghz_protocol_encoder_clemsa_alloc,"ax",%progbits
	.align	1
	.global	subghz_protocol_encoder_clemsa_alloc
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_encoder_clemsa_alloc, %function
subghz_protocol_encoder_clemsa_alloc:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	ldr	r0, .L15
	movs	r3, #3
	movs	r2, #52
	movs	r1, #72
	b	subghz_block_encoder_alloc
.L16:
	.align	2
.L15:
	.word	subghz_protocol_clemsa
	.size	subghz_protocol_encoder_clemsa_alloc, .-subghz_protocol_encoder_clemsa_alloc
	.section	.text.subghz_protocol_encoder_clemsa_deserialize,"ax",%progbits
	.align	1
	.global	subghz_protocol_encoder_clemsa_deserialize
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_encoder_clemsa_deserialize, %function
subghz_protocol_encoder_clemsa_deserialize:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	ldr	r2, .L20
	b	subghz_block_encoder_deserialize_pwm
.L21:
	.align	2
.L20:
	.word	subghz_protocol_clemsa_pwm
	.size	subghz_protocol_encoder_clemsa_deserialize, .-subghz_protocol_encoder_clemsa_deserialize
	.section	.text.subghz_protocol_decoder_clemsa_alloc,"ax",%progbits
	.align	1
	.global	subghz_protocol_decoder_clemsa_alloc
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_decoder_clemsa_alloc, %function
subghz_protocol_decoder_clemsa_alloc:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	ldr	r0, .L23
	movs	r1, #88
	b	subghz_block_decoder_alloc
.L24:
	.align	2
.L23:
	.word	subghz_protocol_clemsa
	.size	subghz_protocol_decoder_clemsa_alloc, .-subghz_protocol_decoder_clemsa_alloc
	.section	.text.subghz_protocol_decoder_clemsa_feed,"ax",%progbits
	.align	1
	.global	subghz_protocol_decoder_clemsa_feed
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_decoder_clemsa_feed, %function
subghz_protocol_decoder_clemsa_feed:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	ldr	r3, [r0, #16]
	cmp	r3, #1
	push	{r4, lr}
	mov	r4, r0
	beq	.L26
	cmp	r3, #2
	beq	.L27
	cbnz	r3, .L25
	cbnz	r1, .L25
	movw	r3, #19634
	cmp	r2, r3
	itete	ls
	rsbls	r2, r2, #19584
	subhi	r2, r2, #19584
	addls	r2, r2, #51
	subhi	r2, r2, #51
	movw	r3, #3749
	cmp	r2, r3
	bhi	.L25
.L48:
	movs	r3, #1
	str	r3, [r4, #16]
	movs	r2, #0
	movs	r3, #0
	strd	r2, [r4, #24]
	movs	r3, #0
	strb	r3, [r4, #32]
.L25:
	pop	{r4, pc}
.L26:
	cbz	r1, .L31
	str	r2, [r0, #20]
	movs	r3, #2
.L58:
	str	r3, [r4, #16]
	b	.L25
.L31:
	movs	r3, #0
	b	.L58
.L27:
	cmp	r1, #0
	bne	.L31
	ldr	r3, [r0, #20]
	cmp	r3, #384
	bhi	.L32
	rsb	r1, r3, #384
	adds	r1, r1, #1
	cmp	r1, #149
	bls	.L33
	rsb	r3, r3, #2688
	adds	r3, r3, #7
.L34:
	movw	r0, #19634
	cmp	r2, r0
	itete	ls
	rsbls	r2, r2, #19584
	subhi	r2, r2, #19584
	addls	r2, r2, #51
	subhi	r2, r2, #51
	movw	r0, #3749
	cmp	r2, r0
	bhi	.L31
	cmp	r1, #149
	bhi	.L44
	movs	r1, #0
.L56:
	add	r0, r4, #16
	bl	subghz_protocol_blocks_add_bit
.L45:
	ldrb	r3, [r4, #32]	@ zero_extendqisi2
	cmp	r3, #18
	bne	.L48
	ldrd	r0, [r4, #24]
	strh	r3, [r4, #68]	@ movhi
	ldr	r3, [r4, #4]
	strd	r0, [r4, #48]
	cmp	r3, #0
	beq	.L48
	ldr	r1, [r4, #8]
	mov	r0, r4
	blx	r3
	b	.L48
.L32:
	mvn	ip, #384
	add	r1, r3, ip
	cmp	r1, #149
	bhi	.L35
.L33:
	movw	r0, #2694
	cmp	r2, r0
	itte	ls
	rsbls	r0, r2, #2688
	addls	r0, r0, #7
	subwhi	r0, r2, #2695
	cmp	r0, #450
	bcs	.L35
	movs	r1, #0
.L57:
	add	r0, r4, #16
	bl	subghz_protocol_blocks_add_bit
	movs	r3, #1
	b	.L58
.L35:
	movw	r0, #2694
	cmp	r3, r0
	itte	ls
	rsbls	r3, r3, #2688
	addls	r3, r3, #7
	subwhi	r3, r3, #2695
	cmp	r3, #450
	bcs	.L34
	cmp	r2, #384
	bhi	.L40
	rsb	r2, r2, #384
	adds	r2, r2, #1
	cmp	r2, #149
	bhi	.L31
.L41:
	movs	r1, #1
	b	.L57
.L40:
	mvn	r0, #384
	adds	r0, r2, r0
	cmp	r0, #149
	bhi	.L34
	b	.L41
.L44:
	cmp	r3, #450
	bcs	.L46
	movs	r1, #1
	b	.L56
.L46:
	movs	r3, #0
	str	r3, [r4, #16]
	b	.L45
	.size	subghz_protocol_decoder_clemsa_feed, .-subghz_protocol_decoder_clemsa_feed
	.section	.rodata.subghz_protocol_decoder_clemsa_get_string.str1.1,"aMS",%progbits,1
.LC0:
	.ascii	"%s %dbit\015\012Key:%05lX   Btn:%X\015\012\000"
	.section	.text.subghz_protocol_decoder_clemsa_get_string,"ax",%progbits
	.align	1
	.global	subghz_protocol_decoder_clemsa_get_string
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_decoder_clemsa_get_string, %function
subghz_protocol_decoder_clemsa_get_string:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r2, r4, r5, lr}
	ldr	r3, [r0, #48]
	ubfx	r2, r3, #2, #16
	str	r2, [r0, #64]
	mov	r5, r1
	and	r2, r3, #3
	ldr	r1, .L63
	strb	r2, [r0, #70]
	mov	r4, r0
	ubfx	r3, r3, #0, #18
	movs	r0, #2
	strb	r2, [r1, #11]
	strh	r0, [r1, #14]	@ movhi
	str	r2, [sp, #4]
	str	r3, [sp]
	ldr	r2, [r4, #40]
	ldrh	r3, [r4, #68]
	ldr	r1, .L63+4
	mov	r0, r5
	bl	furi_string_cat_printf
	ldr	r1, [r4, #64]
	movs	r2, #8
	mov	r0, r5
	add	sp, sp, #12
	@ sp needed
	pop	{r4, r5, lr}
	b	subghz_block_cat_dip3
.L64:
	.align	2
.L63:
	.word	subghz_block_generic_global
	.word	.LC0
	.size	subghz_protocol_decoder_clemsa_get_string, .-subghz_protocol_decoder_clemsa_get_string
	.global	subghz_protocol_clemsa
	.section	.rodata.str1.1,"aMS",%progbits,1
.LC1:
	.ascii	"Clemsa\000"
	.section	.rodata.subghz_protocol_clemsa,"a"
	.align	2
	.type	subghz_protocol_clemsa, %object
	.size	subghz_protocol_clemsa, 20
subghz_protocol_clemsa:
	.word	.LC1
	.byte	1
	.space	1
	.short	938
	.word	subghz_protocol_clemsa_encoder
	.word	subghz_protocol_clemsa_decoder
	.space	4
	.global	subghz_protocol_clemsa_encoder
	.section	.rodata.subghz_protocol_clemsa_encoder,"a"
	.align	2
	.type	subghz_protocol_clemsa_encoder, %object
	.size	subghz_protocol_clemsa_encoder, 20
subghz_protocol_clemsa_encoder:
	.word	subghz_protocol_encoder_clemsa_alloc
	.word	subghz_protocol_encoder_clemsa_free
	.word	subghz_protocol_encoder_clemsa_deserialize
	.word	subghz_protocol_encoder_clemsa_stop
	.word	subghz_protocol_encoder_clemsa_yield
	.global	subghz_protocol_clemsa_decoder
	.section	.rodata.subghz_protocol_clemsa_decoder,"a"
	.align	2
	.type	subghz_protocol_clemsa_decoder, %object
	.size	subghz_protocol_clemsa_decoder, 40
subghz_protocol_clemsa_decoder:
	.word	subghz_protocol_decoder_clemsa_alloc
	.word	subghz_protocol_decoder_clemsa_free
	.word	subghz_protocol_decoder_clemsa_feed
	.word	subghz_protocol_decoder_clemsa_reset
	.word	0
	.word	subghz_protocol_decoder_clemsa_get_string
	.word	subghz_protocol_decoder_clemsa_serialize
	.word	subghz_protocol_decoder_clemsa_deserialize
	.word	subghz_protocol_decoder_clemsa_get_hash_data
	.word	0
	.section	.rodata.subghz_protocol_clemsa_pwm,"a"
	.align	1
	.type	subghz_protocol_clemsa_pwm, %object
	.size	subghz_protocol_clemsa_pwm, 26
subghz_protocol_clemsa_pwm:
	.short	385
	.short	2695
	.short	2695
	.short	385
	.byte	1
	.space	1
	.byte	18
	.space	3
	.short	21560
	.short	19250
	.space	8
