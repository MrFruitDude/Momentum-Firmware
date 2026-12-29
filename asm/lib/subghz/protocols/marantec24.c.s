@ Main firmware build of lib/subghz/protocols/marantec24.c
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
	.file	"marantec24.c"
	.text
	.section	.text.subghz_protocol_encoder_marantec24_alloc,"ax",%progbits
	.align	1
	.global	subghz_protocol_encoder_marantec24_alloc
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_encoder_marantec24_alloc, %function
subghz_protocol_encoder_marantec24_alloc:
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
	.word	subghz_protocol_marantec24
	.size	subghz_protocol_encoder_marantec24_alloc, .-subghz_protocol_encoder_marantec24_alloc
	.section	.text.subghz_protocol_encoder_marantec24_deserialize,"ax",%progbits
	.align	1
	.global	subghz_protocol_encoder_marantec24_deserialize
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_encoder_marantec24_deserialize, %function
subghz_protocol_encoder_marantec24_deserialize:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	ldr	r2, .L20
	b	subghz_block_encoder_deserialize_pwm
.L21:
	.align	2
.L20:
	.word	subghz_protocol_marantec24_pwm
	.size	subghz_protocol_encoder_marantec24_deserialize, .-subghz_protocol_encoder_marantec24_deserialize
	.section	.text.subghz_protocol_decoder_marantec24_alloc,"ax",%progbits
	.align	1
	.global	subghz_protocol_decoder_marantec24_alloc
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_decoder_marantec24_alloc, %function
subghz_protocol_decoder_marantec24_alloc:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	ldr	r0, .L23
	movs	r1, #88
	b	subghz_block_decoder_alloc
.L24:
	.align	2
.L23:
	.word	subghz_protocol_marantec24
	.size	subghz_protocol_decoder_marantec24_alloc, .-subghz_protocol_decoder_marantec24_alloc
	.section	.text.subghz_protocol_decoder_marantec24_feed,"ax",%progbits
	.align	1
	.global	subghz_protocol_decoder_marantec24_feed
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_decoder_marantec24_feed, %function
subghz_protocol_decoder_marantec24_feed:
	@ args = 0, pretend = 0, frame = 8
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r4, lr}
	ldr	r3, [r0, #16]
	str	r2, [sp, #4]
	cmp	r3, #1
	mov	r4, r0
	beq	.L26
	cmp	r3, #2
	beq	.L27
	cbnz	r3, .L25
	cbnz	r1, .L25
	ldr	r3, [sp, #4]
	cmp	r3, #14400
	ldr	r3, [sp, #4]
	ite	cc
	rsbcc	r3, r3, #14400
	subcs	r3, r3, #14400
	cmp	r3, #800
	bcs	.L25
	movs	r3, #0
	movs	r2, #0
	strd	r2, [r0, #24]
	movs	r3, #0
	strb	r3, [r0, #32]
.L59:
	movs	r3, #1
	b	.L57
.L26:
	cbz	r1, .L31
	ldr	r3, [sp, #4]
	str	r3, [r0, #20]
	movs	r3, #2
.L57:
	str	r3, [r4, #16]
.L25:
	add	sp, sp, #8
	@ sp needed
	pop	{r4, pc}
.L31:
	movs	r3, #0
	b	.L57
.L27:
	cmp	r1, #0
	bne	.L31
	ldr	r3, [r0, #20]
	cmp	r3, #1600
	bcs	.L32
	rsb	r1, r3, #1600
	cmp	r1, #199
	bls	.L33
.L34:
	cmp	r3, #800
	ite	cc
	rsbcc	r3, r3, #800
	subcs	r3, r3, #800
	cmp	r3, #199
	bhi	.L35
	ldr	r3, [sp, #4]
	cmp	r3, #3200
	ldr	r3, [sp, #4]
	ite	cc
	rsbcc	r3, r3, #3200
	subcs	r3, r3, #3200
	cmp	r3, #199
	bhi	.L35
	movs	r1, #1
	b	.L58
.L32:
	sub	r1, r3, #1600
	cmp	r1, #199
	bhi	.L35
.L33:
	ldr	r2, [sp, #4]
	cmp	r2, #2400
	ldr	r2, [sp, #4]
	ite	cc
	rsbcc	r2, r2, #2400
	subcs	r2, r2, #2400
	cmp	r2, #199
	bhi	.L34
	movs	r1, #0
.L58:
	add	r0, r4, #16
	bl	subghz_protocol_blocks_add_bit
	b	.L59
.L35:
	ldr	r3, [sp, #4]
	cmp	r3, #14400
	ldr	r3, [sp, #4]
	ite	cc
	rsbcc	r3, r3, #14400
	subcs	r3, r3, #14400
	cmp	r3, #800
	bcs	.L31
	cmp	r1, #199
	bhi	.L44
	movs	r1, #0
	add	r0, r4, #16
	bl	subghz_protocol_blocks_add_bit
.L44:
	ldr	r3, [r4, #20]
	cmp	r3, #800
	ite	cc
	rsbcc	r3, r3, #800
	subcs	r3, r3, #800
	cmp	r3, #199
	bhi	.L47
	movs	r1, #1
	add	r0, r4, #16
	bl	subghz_protocol_blocks_add_bit
.L47:
	ldrb	r3, [r4, #32]	@ zero_extendqisi2
	cmp	r3, #24
	bne	.L49
	ldrd	r0, [r4, #24]
	strh	r3, [r4, #68]	@ movhi
	ldr	r3, [r4, #4]
	strd	r0, [r4, #48]
	cbz	r3, .L49
	ldr	r1, [r4, #8]
	mov	r0, r4
	blx	r3
.L49:
	movs	r3, #0
	movs	r2, #0
	strd	r2, [r4, #24]
	movs	r3, #0
	strb	r3, [r4, #32]
	b	.L57
	.size	subghz_protocol_decoder_marantec24_feed, .-subghz_protocol_decoder_marantec24_feed
	.section	.rodata.subghz_protocol_decoder_marantec24_get_string.str1.1,"aMS",%progbits,1
.LC0:
	.ascii	"%s %db\015\012Key: 0x%06lX\015\012Serial: 0x%05lX\015"
	.ascii	"\012Btn: %01X\000"
	.section	.text.subghz_protocol_decoder_marantec24_get_string,"ax",%progbits
	.align	1
	.global	subghz_protocol_decoder_marantec24_get_string
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_decoder_marantec24_get_string, %function
subghz_protocol_decoder_marantec24_get_string:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r2, r3, r4, r5, r6, lr}
	mov	r2, r0
	ldrd	r3, r4, [r2, #48]
	ldr	r5, .L64
	mov	r0, r1
	lsrs	r1, r3, #4
	orr	r1, r1, r4, lsl #28
	movs	r6, #4
	and	r4, r3, #15
	str	r1, [r2, #64]
	strb	r4, [r2, #70]
	strb	r4, [r5, #11]
	strh	r6, [r5, #14]	@ movhi
	strd	r1, r4, [sp, #4]
	bic	r3, r3, #-16777216
	str	r3, [sp]
	ldrh	r3, [r2, #68]
	ldr	r1, .L64+4
	ldr	r2, [r2, #40]
	bl	furi_string_cat_printf
	add	sp, sp, #16
	@ sp needed
	pop	{r4, r5, r6, pc}
.L65:
	.align	2
.L64:
	.word	subghz_block_generic_global
	.word	.LC0
	.size	subghz_protocol_decoder_marantec24_get_string, .-subghz_protocol_decoder_marantec24_get_string
	.global	subghz_protocol_marantec24
	.section	.rodata.str1.1,"aMS",%progbits,1
.LC1:
	.ascii	"Marantec24\000"
	.section	.rodata.subghz_protocol_marantec24,"a"
	.align	2
	.type	subghz_protocol_marantec24, %object
	.size	subghz_protocol_marantec24, 20
subghz_protocol_marantec24:
	.word	.LC1
	.byte	1
	.space	1
	.short	946
	.word	subghz_protocol_marantec24_encoder
	.word	subghz_protocol_marantec24_decoder
	.space	4
	.global	subghz_protocol_marantec24_encoder
	.section	.rodata.subghz_protocol_marantec24_encoder,"a"
	.align	2
	.type	subghz_protocol_marantec24_encoder, %object
	.size	subghz_protocol_marantec24_encoder, 20
subghz_protocol_marantec24_encoder:
	.word	subghz_protocol_encoder_marantec24_alloc
	.word	subghz_protocol_encoder_marantec24_free
	.word	subghz_protocol_encoder_marantec24_deserialize
	.word	subghz_protocol_encoder_marantec24_stop
	.word	subghz_protocol_encoder_marantec24_yield
	.global	subghz_protocol_marantec24_decoder
	.section	.rodata.subghz_protocol_marantec24_decoder,"a"
	.align	2
	.type	subghz_protocol_marantec24_decoder, %object
	.size	subghz_protocol_marantec24_decoder, 40
subghz_protocol_marantec24_decoder:
	.word	subghz_protocol_decoder_marantec24_alloc
	.word	subghz_protocol_decoder_marantec24_free
	.word	subghz_protocol_decoder_marantec24_feed
	.word	subghz_protocol_decoder_marantec24_reset
	.word	0
	.word	subghz_protocol_decoder_marantec24_get_string
	.word	subghz_protocol_decoder_marantec24_serialize
	.word	subghz_protocol_decoder_marantec24_deserialize
	.word	subghz_protocol_decoder_marantec24_get_hash_data
	.word	0
	.section	.rodata.subghz_protocol_marantec24_pwm,"a"
	.align	1
	.type	subghz_protocol_marantec24_pwm, %object
	.size	subghz_protocol_marantec24_pwm, 26
subghz_protocol_marantec24_pwm:
	.short	1600
	.short	2400
	.short	800
	.short	3200
	.byte	1
	.space	1
	.byte	24
	.space	3
	.short	15200
	.short	15200
	.space	8
