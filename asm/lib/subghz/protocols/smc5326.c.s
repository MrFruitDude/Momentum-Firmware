@ Main firmware build of lib/subghz/protocols/smc5326.c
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
	.file	"smc5326.c"
	.text
	.section	.text.subghz_protocol_encoder_smc5326_alloc,"ax",%progbits
	.align	1
	.global	subghz_protocol_encoder_smc5326_alloc
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_encoder_smc5326_alloc, %function
subghz_protocol_encoder_smc5326_alloc:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	ldr	r0, .L15
	movs	r3, #3
	movs	r2, #128
	movs	r1, #80
	b	subghz_block_encoder_alloc
.L16:
	.align	2
.L15:
	.word	subghz_protocol_smc5326
	.size	subghz_protocol_encoder_smc5326_alloc, .-subghz_protocol_encoder_smc5326_alloc
	.section	.text.subghz_protocol_decoder_smc5326_deserialize,"ax",%progbits
	.align	1
	.global	subghz_protocol_decoder_smc5326_deserialize
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_decoder_smc5326_deserialize, %function
subghz_protocol_decoder_smc5326_deserialize:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, lr}
	movs	r2, #25
	mov	r4, r0
	adds	r0, r0, #40
	mov	r5, r1
	bl	subghz_block_generic_deserialize_check_count_bit
	cbnz	r0, .L19
	add	r1, r4, #88
	mov	r0, r5
	pop	{r3, r4, r5, lr}
	b	subghz_block_read_te
.L19:
	pop	{r3, r4, r5, pc}
	.size	subghz_protocol_decoder_smc5326_deserialize, .-subghz_protocol_decoder_smc5326_deserialize
	.section	.text.subghz_protocol_decoder_smc5326_alloc,"ax",%progbits
	.align	1
	.global	subghz_protocol_decoder_smc5326_alloc
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_decoder_smc5326_alloc, %function
subghz_protocol_decoder_smc5326_alloc:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	ldr	r0, .L22
	movs	r1, #96
	b	subghz_block_decoder_alloc
.L23:
	.align	2
.L22:
	.word	subghz_protocol_smc5326
	.size	subghz_protocol_decoder_smc5326_alloc, .-subghz_protocol_decoder_smc5326_alloc
	.section	.text.subghz_protocol_decoder_smc5326_feed,"ax",%progbits
	.align	1
	.global	subghz_protocol_decoder_smc5326_feed
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_decoder_smc5326_feed, %function
subghz_protocol_decoder_smc5326_feed:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	ldr	r3, [r0, #16]
	cmp	r3, #1
	push	{r4, r5, r6, lr}
	mov	r4, r0
	beq	.L25
	cmp	r3, #2
	beq	.L26
	cbnz	r3, .L24
	cbnz	r1, .L24
	cmp	r2, #7200
	ite	cc
	rsbcc	r2, r2, #7200
	subcs	r2, r2, #7200
	cmp	r2, #2400
	bcs	.L24
	movs	r3, #1
	str	r3, [r0, #16]
.L32:
	movs	r3, #0
	movs	r2, #0
	strd	r2, [r4, #24]
	movs	r3, #0
	strb	r3, [r4, #32]
	str	r3, [r4, #88]
.L24:
	pop	{r4, r5, r6, pc}
.L25:
	cmp	r1, #0
	beq	.L24
	ldr	r3, [r0, #88]
	str	r2, [r0, #20]
	add	r3, r3, r2
	str	r3, [r0, #88]
	movs	r3, #2
.L59:
	str	r3, [r4, #16]
	b	.L24
.L26:
	cbnz	r1, .L30
	cmp	r2, #1800
	bcc	.L31
	ldrb	r2, [r0, #32]	@ zero_extendqisi2
	movs	r3, #1
	cmp	r2, #25
	str	r3, [r0, #16]
	bne	.L32
	ldrd	r6, r5, [r0, #24]
	ldr	r3, [r0, #92]
	cmp	r1, r5
	it	eq
	cmpeq	r3, r6
	bne	.L34
	cbz	r3, .L34
	ldr	r3, [r0, #88]
	strh	r2, [r0, #68]	@ movhi
	movs	r1, #101
	udiv	r3, r3, r1
	str	r3, [r0, #88]
	ldr	r3, [r0, #4]
	strd	r6, r5, [r0, #48]
	cbz	r3, .L34
	ldr	r1, [r0, #8]
	blx	r3
.L34:
	ldr	r3, [r4, #24]
	str	r3, [r4, #92]
	b	.L32
.L31:
	ldr	r3, [r0, #88]
	add	r3, r3, r2
	str	r3, [r0, #88]
	ldr	r3, [r0, #20]
	cmp	r3, #300
	bcs	.L36
	rsb	r3, r3, #300
	cmp	r3, #199
	bls	.L37
.L30:
	movs	r3, #0
	b	.L59
.L36:
	sub	r1, r3, #300
	cmp	r1, #199
	bhi	.L38
	cmp	r2, #900
	bcs	.L39
	rsb	r1, r2, #900
	cmp	r1, #600
	bcs	.L41
.L40:
	movs	r1, #0
.L60:
	add	r0, r4, #16
	bl	subghz_protocol_blocks_add_bit
	movs	r3, #1
	b	.L59
.L37:
	cmp	r2, #900
	bcs	.L39
	rsb	r2, r2, #900
.L57:
	cmp	r2, #600
	bcs	.L30
	b	.L40
.L39:
	sub	r2, r2, #900
	b	.L57
.L38:
	cmp	r3, #900
	bcs	.L43
.L41:
	rsb	r3, r3, #900
.L44:
	cmp	r3, #600
	bcs	.L30
	cmp	r2, #300
	ite	cc
	rsbcc	r2, r2, #300
	subcs	r2, r2, #300
	cmp	r2, #199
	bhi	.L30
	movs	r1, #1
	b	.L60
.L43:
	sub	r3, r3, #900
	b	.L44
	.size	subghz_protocol_decoder_smc5326_feed, .-subghz_protocol_decoder_smc5326_feed
	.section	.rodata.subghz_protocol_decoder_smc5326_get_string.str1.1,"aMS",%progbits,1
.LC0:
	.ascii	"B1 \000"
.LC1:
	.ascii	"\000"
.LC2:
	.ascii	"B2 \000"
.LC3:
	.ascii	"B3 \000"
.LC4:
	.ascii	"B4 \000"
.LC5:
	.ascii	"%s %ubit\015\012Key:%07lX         Te:%luus\015\012\000"
.LC6:
	.ascii	"\015\012\000"
.LC7:
	.ascii	"    \000"
.LC8:
	.ascii	"%s%s%s%s\015\012\000"
	.section	.text.subghz_protocol_decoder_smc5326_get_string,"ax",%progbits
	.align	1
	.global	subghz_protocol_decoder_smc5326_get_string
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_decoder_smc5326_get_string, %function
subghz_protocol_decoder_smc5326_get_string:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r2, r4, r5, r6, r7, lr}
	ldr	r3, [r0, #48]
	ldr	r2, [r0, #88]
	str	r2, [sp, #4]
	ubfx	r6, r3, #9, #16
	bic	r3, r3, #-33554432
	mov	r4, r1
	str	r3, [sp]
	ldrh	r3, [r0, #68]
	ldr	r2, [r0, #40]
	ldr	r1, .L71
	ldr	r7, .L71+4
	mov	r5, r0
	mov	r0, r4
	bl	furi_string_cat_printf
	movs	r3, #43
	movs	r2, #8
	mov	r1, r6
	mov	r0, r4
	bl	subghz_block_cat_dip3_line
	mov	r0, r4
	ldr	r1, .L71+8
	bl	furi_string_cat_str
	movs	r3, #111
	movs	r2, #8
	mov	r1, r6
	mov	r0, r4
	bl	subghz_block_cat_dip3_line
	mov	r0, r4
	ldr	r1, .L71+12
	bl	furi_string_cat_str
	ldr	r1, [r5, #48]
	ldr	r0, .L71+16
	ldr	r5, .L71+20
	ubfx	r3, r1, #3, #2
	cmp	r3, #3
	it	ne
	movne	r5, r0
	ldr	r3, .L71+24
	ubfx	r2, r1, #5, #2
	ubfx	ip, r1, #7, #2
	cmp	r2, #3
	it	ne
	movne	r3, r0
	ubfx	r1, r1, #1, #2
	ldr	r2, .L71+28
	cmp	r1, #3
	it	ne
	movne	r7, r0
	cmp	ip, #3
	it	ne
	movne	r2, r0
	strd	r5, r7, [sp]
	ldr	r1, .L71+32
	mov	r0, r4
	bl	furi_string_cat_printf
	mov	r1, r6
	mov	r0, r4
	movs	r3, #45
	movs	r2, #8
	bl	subghz_block_cat_dip3_line
	ldr	r1, .L71+8
	mov	r0, r4
	add	sp, sp, #12
	@ sp needed
	pop	{r4, r5, r6, r7, lr}
	b	furi_string_cat_str
.L72:
	.align	2
.L71:
	.word	.LC5
	.word	.LC4
	.word	.LC6
	.word	.LC7
	.word	.LC1
	.word	.LC3
	.word	.LC2
	.word	.LC0
	.word	.LC8
	.size	subghz_protocol_decoder_smc5326_get_string, .-subghz_protocol_decoder_smc5326_get_string
	.section	.text.subghz_protocol_encoder_smc5326_deserialize,"ax",%progbits
	.align	1
	.global	subghz_protocol_encoder_smc5326_deserialize
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_encoder_smc5326_deserialize, %function
subghz_protocol_encoder_smc5326_deserialize:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, lr}
	movs	r2, #25
	mov	r4, r0
	adds	r0, r0, #24
	mov	r5, r1
	bl	subghz_block_generic_deserialize_check_count_bit
	cbnz	r0, .L73
	add	r1, r4, #72
	mov	r0, r5
	bl	subghz_block_read_te
	cbnz	r0, .L73
	mov	r1, r5
	mov	r0, r4
	bl	subghz_block_encoder_read_repeat
	ldr	r2, [r4, #72]
	ldr	r1, .L75
	mov	r0, r4
	pop	{r3, r4, r5, lr}
	b	subghz_block_encoder_start
.L73:
	pop	{r3, r4, r5, pc}
.L76:
	.align	2
.L75:
	.word	subghz_protocol_smc5326_pwm
	.size	subghz_protocol_encoder_smc5326_deserialize, .-subghz_protocol_encoder_smc5326_deserialize
	.section	.rodata.subghz_protocol_decoder_smc5326_serialize.str1.1,"aMS",%progbits,1
.LC9:
	.ascii	"TE\000"
@ Furi log format
.LC10:
	.ascii	"Unable to add TE\000"
.LC11:
	.ascii	"SubGhzProtocolSmc5326\000"
	.section	.text.subghz_protocol_decoder_smc5326_serialize,"ax",%progbits
	.align	1
	.global	subghz_protocol_decoder_smc5326_serialize
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_decoder_smc5326_serialize, %function
subghz_protocol_decoder_smc5326_serialize:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, lr}
	mov	r5, r0
	adds	r0, r0, #40
	mov	r6, r1
	bl	subghz_block_generic_serialize
	mov	r4, r0
	cbnz	r0, .L77
	ldr	r1, .L79
	movs	r3, #1
	add	r2, r5, #88
	mov	r0, r6
	bl	flipper_format_write_uint32
	cbnz	r0, .L77
	ldr	r2, .L79+4
	ldr	r1, .L79+8
	movs	r0, #2
	bl	furi_log_print_format
	mvn	r4, #8
.L77:
	mov	r0, r4
	pop	{r4, r5, r6, pc}
.L80:
	.align	2
.L79:
	.word	.LC9
	.word	.LC10
	.word	.LC11
	.size	subghz_protocol_decoder_smc5326_serialize, .-subghz_protocol_decoder_smc5326_serialize
	.section	.rodata.subghz_protocol_smc5326_pwm,"a"
	.align	1
	.type	subghz_protocol_smc5326_pwm, %object
	.size	subghz_protocol_smc5326_pwm, 26
subghz_protocol_smc5326_pwm:
	.short	1
	.short	3
	.short	3
	.short	1
	.byte	1
	.space	1
	.space	2
	.byte	2
	.space	5
	.short	1
	.short	25
	.space	4
	.global	subghz_protocol_smc5326
	.section	.rodata.str1.1,"aMS",%progbits,1
.LC12:
	.ascii	"SMC5326\000"
	.section	.rodata.subghz_protocol_smc5326,"a"
	.align	2
	.type	subghz_protocol_smc5326, %object
	.size	subghz_protocol_smc5326, 20
subghz_protocol_smc5326:
	.word	.LC12
	.byte	1
	.space	1
	.short	958
	.word	subghz_protocol_smc5326_encoder
	.word	subghz_protocol_smc5326_decoder
	.space	4
	.global	subghz_protocol_smc5326_encoder
	.section	.rodata.subghz_protocol_smc5326_encoder,"a"
	.align	2
	.type	subghz_protocol_smc5326_encoder, %object
	.size	subghz_protocol_smc5326_encoder, 20
subghz_protocol_smc5326_encoder:
	.word	subghz_protocol_encoder_smc5326_alloc
	.word	subghz_protocol_encoder_smc5326_free
	.word	subghz_protocol_encoder_smc5326_deserialize
	.word	subghz_protocol_encoder_smc5326_stop
	.word	subghz_protocol_encoder_smc5326_yield
	.global	subghz_protocol_smc5326_decoder
	.section	.rodata.subghz_protocol_smc5326_decoder,"a"
	.align	2
	.type	subghz_protocol_smc5326_decoder, %object
	.size	subghz_protocol_smc5326_decoder, 40
subghz_protocol_smc5326_decoder:
	.word	subghz_protocol_decoder_smc5326_alloc
	.word	subghz_protocol_decoder_smc5326_free
	.word	subghz_protocol_decoder_smc5326_feed
	.word	subghz_protocol_decoder_smc5326_reset
	.word	0
	.word	subghz_protocol_decoder_smc5326_get_string
	.word	subghz_protocol_decoder_smc5326_serialize
	.word	subghz_protocol_decoder_smc5326_deserialize
	.word	subghz_protocol_decoder_smc5326_get_hash_data
	.word	0
