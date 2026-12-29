@ Main firmware build of lib/subghz/protocols/nero_sketch.c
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
	.file	"nero_sketch.c"
	.text
	.section	.text.subghz_protocol_encoder_nero_sketch_alloc,"ax",%progbits
	.align	1
	.global	subghz_protocol_encoder_nero_sketch_alloc
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_encoder_nero_sketch_alloc, %function
subghz_protocol_encoder_nero_sketch_alloc:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	ldr	r0, .L15
	movs	r3, #3
	mov	r2, #256
	movs	r1, #72
	b	subghz_block_encoder_alloc
.L16:
	.align	2
.L15:
	.word	subghz_protocol_nero_sketch
	.size	subghz_protocol_encoder_nero_sketch_alloc, .-subghz_protocol_encoder_nero_sketch_alloc
	.section	.text.subghz_protocol_encoder_nero_sketch_deserialize,"ax",%progbits
	.align	1
	.global	subghz_protocol_encoder_nero_sketch_deserialize
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_encoder_nero_sketch_deserialize, %function
subghz_protocol_encoder_nero_sketch_deserialize:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	ldr	r2, .L20
	b	subghz_block_encoder_deserialize_pwm
.L21:
	.align	2
.L20:
	.word	subghz_protocol_nero_sketch_pwm
	.size	subghz_protocol_encoder_nero_sketch_deserialize, .-subghz_protocol_encoder_nero_sketch_deserialize
	.section	.text.subghz_protocol_decoder_nero_sketch_alloc,"ax",%progbits
	.align	1
	.global	subghz_protocol_decoder_nero_sketch_alloc
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_decoder_nero_sketch_alloc, %function
subghz_protocol_decoder_nero_sketch_alloc:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	ldr	r0, .L23
	movs	r1, #96
	b	subghz_block_decoder_alloc
.L24:
	.align	2
.L23:
	.word	subghz_protocol_nero_sketch
	.size	subghz_protocol_decoder_nero_sketch_alloc, .-subghz_protocol_decoder_nero_sketch_alloc
	.section	.text.subghz_protocol_decoder_nero_sketch_feed,"ax",%progbits
	.align	1
	.global	subghz_protocol_decoder_nero_sketch_feed
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_decoder_nero_sketch_feed, %function
subghz_protocol_decoder_nero_sketch_feed:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	ldr	r3, [r0, #16]
	push	{r4, lr}
	mov	r4, r0
	cmp	r3, #3
	bhi	.L25
	tbb	[pc, r3]
.L28:
	.byte	(.L31-.L28)/2
	.byte	(.L30-.L28)/2
	.byte	(.L29-.L28)/2
	.byte	(.L27-.L28)/2
	.p2align 1
.L31:
	cbz	r1, .L25
	cmp	r2, #330
	ite	cc
	rsbcc	r3, r2, #330
	subcs	r3, r2, #330
	cmp	r3, #149
	bhi	.L25
	movs	r3, #1
	strd	r3, r2, [r4, #16]
	movs	r3, #0
.L77:
	strh	r3, [r4, #88]	@ movhi
	b	.L25
.L30:
	cbz	r1, .L34
	cmp	r2, #330
	bcs	.L35
	rsb	r3, r2, #330
.L39:
	cmp	r3, #149
	bhi	.L37
.L36:
	str	r2, [r4, #20]
.L25:
	pop	{r4, pc}
.L35:
	sub	r3, r2, #330
	cmp	r3, #149
	bls	.L36
	cmp	r2, #1320
	ite	cc
	rsbcc	r3, r2, #1320
	subcs	r3, r2, #1320
	b	.L39
.L34:
	cmp	r2, #330
	ite	cc
	rsbcc	r2, r2, #330
	subcs	r2, r2, #330
	cmp	r2, #149
	bhi	.L37
	ldr	r3, [r4, #20]
	cmp	r3, #330
	bcs	.L42
	rsb	r3, r3, #330
	cmp	r3, #149
	bls	.L43
.L37:
	movs	r3, #0
.L76:
	str	r3, [r4, #16]
	b	.L25
.L42:
	sub	r2, r3, #330
	cmp	r2, #149
	bhi	.L44
.L43:
	ldrh	r3, [r4, #88]
	adds	r3, r3, #1
	b	.L77
.L44:
	cmp	r3, #1320
	ite	cc
	rsbcc	r3, r3, #1320
	subcs	r3, r3, #1320
	cmp	r3, #149
	bhi	.L37
	ldrh	r3, [r4, #88]
	cmp	r3, #40
	bls	.L37
	movs	r3, #2
	str	r3, [r4, #16]
.L49:
	movs	r3, #0
	movs	r2, #0
	strd	r2, [r4, #24]
	movs	r3, #0
	strb	r3, [r4, #32]
	b	.L25
.L29:
	cmp	r1, #0
	beq	.L37
	cmp	r2, #960
	bcc	.L47
	movs	r3, #0
	str	r3, [r4, #16]
	ldrb	r3, [r4, #32]	@ zero_extendqisi2
	cmp	r3, #40
	bne	.L49
	ldrd	r0, [r4, #24]
	strh	r3, [r4, #68]	@ movhi
	ldr	r3, [r4, #4]
	strd	r0, [r4, #48]
	cmp	r3, #0
	beq	.L49
	ldr	r1, [r4, #8]
	mov	r0, r4
	blx	r3
	b	.L49
.L47:
	str	r2, [r4, #20]
	movs	r3, #3
	b	.L76
.L27:
	cmp	r1, #0
	bne	.L37
	ldr	r3, [r4, #20]
	cmp	r3, #330
	bcs	.L51
	rsb	r3, r3, #330
	cmp	r3, #149
	bhi	.L37
.L52:
	cmp	r2, #660
	ite	cc
	rsbcc	r2, r2, #660
	subcs	r2, r2, #660
	cmp	r2, #149
	bhi	.L37
	movs	r1, #0
.L75:
	add	r0, r4, #16
	bl	subghz_protocol_blocks_add_bit
	movs	r3, #2
	b	.L76
.L51:
	sub	r1, r3, #330
	cmp	r1, #149
	bls	.L52
	cmp	r3, #660
	ite	cc
	rsbcc	r3, r3, #660
	subcs	r3, r3, #660
	cmp	r3, #149
	bhi	.L37
	cmp	r2, #330
	ite	cc
	rsbcc	r2, r2, #330
	subcs	r2, r2, #330
	cmp	r2, #149
	bhi	.L37
	movs	r1, #1
	b	.L75
	.size	subghz_protocol_decoder_nero_sketch_feed, .-subghz_protocol_decoder_nero_sketch_feed
	.section	.rodata.subghz_protocol_decoder_nero_sketch_get_string.str1.1,"aMS",%progbits,1
.LC0:
	.ascii	"%s %dbit\015\012Key:0x%lX%08lX\015\012Yek:0x%lX%08l"
	.ascii	"X\015\012\000"
	.section	.text.subghz_protocol_decoder_nero_sketch_get_string,"ax",%progbits
	.align	1
	.global	subghz_protocol_decoder_nero_sketch_get_string
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_decoder_nero_sketch_get_string, %function
subghz_protocol_decoder_nero_sketch_get_string:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, lr}
	ldrd	r7, r6, [r0, #48]
	sub	sp, sp, #20
	mov	r4, r0
	ldrb	r2, [r0, #68]	@ zero_extendqisi2
	mov	r5, r1
	mov	r0, r7
	mov	r1, r6
	bl	subghz_protocol_blocks_reverse_key
	strd	r6, r7, [sp]
	strd	r1, r0, [sp, #8]
	ldr	r1, .L84
	ldrh	r3, [r4, #68]
	ldr	r2, [r4, #40]
	mov	r0, r5
	bl	furi_string_cat_printf
	add	sp, sp, #20
	@ sp needed
	pop	{r4, r5, r6, r7, pc}
.L85:
	.align	2
.L84:
	.word	.LC0
	.size	subghz_protocol_decoder_nero_sketch_get_string, .-subghz_protocol_decoder_nero_sketch_get_string
	.section	.rodata.subghz_protocol_nero_sketch_pwm,"a"
	.align	1
	.type	subghz_protocol_nero_sketch_pwm, %object
	.size	subghz_protocol_nero_sketch_pwm, 26
subghz_protocol_nero_sketch_pwm:
	.short	330
	.short	660
	.short	660
	.short	330
	.byte	1
	.space	1
	.byte	40
	.byte	2
	.byte	2
	.byte	47
	.space	4
	.short	1320
	.short	330
	.short	990
	.short	330
	.global	subghz_protocol_nero_sketch
	.section	.rodata.str1.1,"aMS",%progbits,1
.LC1:
	.ascii	"Nero Sketch\000"
	.section	.rodata.subghz_protocol_nero_sketch,"a"
	.align	2
	.type	subghz_protocol_nero_sketch, %object
	.size	subghz_protocol_nero_sketch, 20
subghz_protocol_nero_sketch:
	.word	.LC1
	.byte	1
	.space	1
	.short	938
	.word	subghz_protocol_nero_sketch_encoder
	.word	subghz_protocol_nero_sketch_decoder
	.space	4
	.global	subghz_protocol_nero_sketch_encoder
	.section	.rodata.subghz_protocol_nero_sketch_encoder,"a"
	.align	2
	.type	subghz_protocol_nero_sketch_encoder, %object
	.size	subghz_protocol_nero_sketch_encoder, 20
subghz_protocol_nero_sketch_encoder:
	.word	subghz_protocol_encoder_nero_sketch_alloc
	.word	subghz_protocol_encoder_nero_sketch_free
	.word	subghz_protocol_encoder_nero_sketch_deserialize
	.word	subghz_protocol_encoder_nero_sketch_stop
	.word	subghz_protocol_encoder_nero_sketch_yield
	.global	subghz_protocol_nero_sketch_decoder
	.section	.rodata.subghz_protocol_nero_sketch_decoder,"a"
	.align	2
	.type	subghz_protocol_nero_sketch_decoder, %object
	.size	subghz_protocol_nero_sketch_decoder, 40
subghz_protocol_nero_sketch_decoder:
	.word	subghz_protocol_decoder_nero_sketch_alloc
	.word	subghz_protocol_decoder_nero_sketch_free
	.word	subghz_protocol_decoder_nero_sketch_feed
	.word	subghz_protocol_decoder_nero_sketch_reset
	.word	0
	.word	subghz_protocol_decoder_nero_sketch_get_string
	.word	subghz_protocol_decoder_nero_sketch_serialize
	.word	subghz_protocol_decoder_nero_sketch_deserialize
	.word	subghz_protocol_decoder_nero_sketch_get_hash_data
	.word	0
