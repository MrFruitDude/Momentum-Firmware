@ Main firmware build of lib/subghz/protocols/bett.c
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
	.file	"bett.c"
	.text
	.section	.text.subghz_protocol_encoder_bett_alloc,"ax",%progbits
	.align	1
	.global	subghz_protocol_encoder_bett_alloc
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_encoder_bett_alloc, %function
subghz_protocol_encoder_bett_alloc:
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
	.word	subghz_protocol_bett
	.size	subghz_protocol_encoder_bett_alloc, .-subghz_protocol_encoder_bett_alloc
	.section	.text.subghz_protocol_decoder_bett_alloc,"ax",%progbits
	.align	1
	.global	subghz_protocol_decoder_bett_alloc
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_decoder_bett_alloc, %function
subghz_protocol_decoder_bett_alloc:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	ldr	r0, .L20
	movs	r1, #88
	b	subghz_block_decoder_alloc
.L21:
	.align	2
.L20:
	.word	subghz_protocol_bett
	.size	subghz_protocol_decoder_bett_alloc, .-subghz_protocol_decoder_bett_alloc
	.section	.text.subghz_protocol_decoder_bett_feed,"ax",%progbits
	.align	1
	.global	subghz_protocol_decoder_bett_feed
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_decoder_bett_feed, %function
subghz_protocol_decoder_bett_feed:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	ldr	r3, [r0, #16]
	cmp	r3, #1
	push	{r4, lr}
	mov	r4, r0
	beq	.L23
	cmp	r3, #2
	beq	.L24
	cmp	r3, #0
	bne	.L22
	cmp	r1, #0
	bne	.L22
	movw	r3, #14959
	cmp	r2, r3
	itete	ls
	rsbls	r2, r2, #14912
	subhi	r2, r2, #14912
	addls	r2, r2, #48
	subhi	r2, r2, #48
	movw	r3, #2249
	cmp	r2, r3
	bhi	.L22
	movs	r3, #0
	movs	r2, #0
	strd	r2, [r0, #24]
	movs	r3, #0
	strb	r3, [r0, #32]
.L35:
	movs	r3, #2
.L51:
	str	r3, [r4, #16]
	b	.L22
.L23:
	cbnz	r1, .L22
	movw	r3, #14959
	cmp	r2, r3
	movw	r1, #2249
	bhi	.L28
	rsb	r3, r2, #14912
	adds	r3, r3, #48
	cmp	r3, r1
	bls	.L29
	cmp	r2, #340
	bcs	.L34
	rsb	r2, r2, #340
	cmp	r2, #149
	bls	.L35
.L31:
	movs	r3, #0
	b	.L51
.L28:
	sub	r2, r2, #14912
	subs	r2, r2, #48
	cmp	r2, r1
	bhi	.L31
.L29:
	ldrb	r3, [r4, #32]	@ zero_extendqisi2
	cmp	r3, #18
	bne	.L32
	ldrd	r0, [r4, #24]
	strh	r3, [r4, #68]	@ movhi
	ldr	r3, [r4, #4]
	strd	r0, [r4, #48]
	cbz	r3, .L33
	ldr	r1, [r4, #8]
	mov	r0, r4
	blx	r3
.L33:
	movs	r3, #0
	movs	r2, #0
	strd	r2, [r4, #24]
	movs	r3, #0
	strb	r3, [r4, #32]
.L22:
	pop	{r4, pc}
.L32:
	movs	r3, #0
	str	r3, [r4, #16]
	b	.L33
.L34:
	sub	r3, r2, #340
	cmp	r3, #149
	bls	.L35
	cmp	r2, #2000
	ite	cc
	rsbcc	r2, r2, #2000
	subcs	r2, r2, #2000
	cmp	r2, #450
	bcc	.L35
	b	.L31
.L24:
	cmp	r1, #0
	beq	.L31
	cmp	r2, #2000
	bcs	.L38
	rsb	r3, r2, #2000
	cmp	r3, #450
	bcs	.L50
.L39:
	movs	r1, #1
.L52:
	add	r0, r4, #16
	bl	subghz_protocol_blocks_add_bit
	movs	r3, #1
	b	.L51
.L38:
	sub	r2, r2, #2000
	cmp	r2, #450
	bcs	.L31
	b	.L39
.L50:
	cmp	r2, #340
	ite	cc
	rsbcc	r2, r2, #340
	subcs	r2, r2, #340
	cmp	r2, #149
	bhi	.L31
	movs	r1, #0
	b	.L52
	.size	subghz_protocol_decoder_bett_feed, .-subghz_protocol_decoder_bett_feed
	.section	.rodata.subghz_protocol_decoder_bett_get_string.str1.1,"aMS",%progbits,1
.LC0:
	.ascii	"%s %dbit\015\012Key:%05lX\015\012\000"
	.section	.text.subghz_protocol_decoder_bett_get_string,"ax",%progbits
	.align	1
	.global	subghz_protocol_decoder_bett_get_string
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_decoder_bett_get_string, %function
subghz_protocol_decoder_bett_get_string:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r2, r4, r5, lr}
	ldr	r5, [r0, #48]
	ubfx	r5, r5, #0, #18
	mov	r4, r1
	str	r5, [sp]
	ldrh	r3, [r0, #68]
	ldr	r2, [r0, #40]
	ldr	r1, .L57
	mov	r0, r4
	bl	furi_string_cat_printf
	movs	r2, #9
	mov	r1, r5
	mov	r0, r4
	add	sp, sp, #12
	@ sp needed
	pop	{r4, r5, lr}
	b	subghz_block_cat_dip3
.L58:
	.align	2
.L57:
	.word	.LC0
	.size	subghz_protocol_decoder_bett_get_string, .-subghz_protocol_decoder_bett_get_string
	.section	.rodata.subghz_protocol_encoder_bett_deserialize.str1.1,"aMS",%progbits,1
@ Furi log format
.LC1:
	.ascii	"Deserialize error\000"
.LC2:
	.ascii	"SubGhzProtocolBett\000"
	.section	.text.subghz_protocol_encoder_bett_deserialize,"ax",%progbits
	.align	1
	.global	subghz_protocol_encoder_bett_deserialize
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_encoder_bett_deserialize, %function
subghz_protocol_encoder_bett_deserialize:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	ldr	r2, .L64
	bl	subghz_block_encoder_deserialize_pwm
	mov	r4, r0
	cbz	r0, .L59
	ldr	r2, .L64+4
	ldr	r1, .L64+8
	movs	r0, #2
	bl	furi_log_print_format
.L59:
	mov	r0, r4
	pop	{r4, pc}
.L65:
	.align	2
.L64:
	.word	subghz_protocol_bett_pwm
	.word	.LC1
	.word	.LC2
	.size	subghz_protocol_encoder_bett_deserialize, .-subghz_protocol_encoder_bett_deserialize
	.global	subghz_protocol_bett
	.section	.rodata.str1.1,"aMS",%progbits,1
.LC3:
	.ascii	"BETT\000"
	.section	.rodata.subghz_protocol_bett,"a"
	.align	2
	.type	subghz_protocol_bett, %object
	.size	subghz_protocol_bett, 20
subghz_protocol_bett:
	.word	.LC3
	.byte	1
	.space	1
	.short	938
	.word	subghz_protocol_bett_encoder
	.word	subghz_protocol_bett_decoder
	.space	4
	.global	subghz_protocol_bett_encoder
	.section	.rodata.subghz_protocol_bett_encoder,"a"
	.align	2
	.type	subghz_protocol_bett_encoder, %object
	.size	subghz_protocol_bett_encoder, 20
subghz_protocol_bett_encoder:
	.word	subghz_protocol_encoder_bett_alloc
	.word	subghz_protocol_encoder_bett_free
	.word	subghz_protocol_encoder_bett_deserialize
	.word	subghz_protocol_encoder_bett_stop
	.word	subghz_protocol_encoder_bett_yield
	.global	subghz_protocol_bett_decoder
	.section	.rodata.subghz_protocol_bett_decoder,"a"
	.align	2
	.type	subghz_protocol_bett_decoder, %object
	.size	subghz_protocol_bett_decoder, 40
subghz_protocol_bett_decoder:
	.word	subghz_protocol_decoder_bett_alloc
	.word	subghz_protocol_decoder_bett_free
	.word	subghz_protocol_decoder_bett_feed
	.word	subghz_protocol_decoder_bett_reset
	.word	0
	.word	subghz_protocol_decoder_bett_get_string
	.word	subghz_protocol_decoder_bett_serialize
	.word	subghz_protocol_decoder_bett_deserialize
	.word	subghz_protocol_decoder_bett_get_hash_data
	.word	0
	.section	.rodata.subghz_protocol_bett_pwm,"a"
	.align	1
	.type	subghz_protocol_bett_pwm, %object
	.size	subghz_protocol_bett_pwm, 26
subghz_protocol_bett_pwm:
	.short	340
	.short	2000
	.short	2000
	.short	340
	.byte	1
	.space	1
	.byte	18
	.space	3
	.short	16000
	.short	14340
	.space	8
