@ Main firmware build of lib/subghz/protocols/linear.c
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
	.file	"linear.c"
	.text
	.section	.text.subghz_protocol_encoder_linear_alloc,"ax",%progbits
	.align	1
	.global	subghz_protocol_encoder_linear_alloc
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_encoder_linear_alloc, %function
subghz_protocol_encoder_linear_alloc:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	ldr	r0, .L15
	movs	r3, #3
	movs	r2, #28
	movs	r1, #72
	b	subghz_block_encoder_alloc
.L16:
	.align	2
.L15:
	.word	subghz_protocol_linear
	.size	subghz_protocol_encoder_linear_alloc, .-subghz_protocol_encoder_linear_alloc
	.section	.text.subghz_protocol_encoder_linear_deserialize,"ax",%progbits
	.align	1
	.global	subghz_protocol_encoder_linear_deserialize
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_encoder_linear_deserialize, %function
subghz_protocol_encoder_linear_deserialize:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	ldr	r2, .L20
	b	subghz_block_encoder_deserialize_pwm
.L21:
	.align	2
.L20:
	.word	subghz_protocol_linear_pwm
	.size	subghz_protocol_encoder_linear_deserialize, .-subghz_protocol_encoder_linear_deserialize
	.section	.text.subghz_protocol_decoder_linear_alloc,"ax",%progbits
	.align	1
	.global	subghz_protocol_decoder_linear_alloc
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_decoder_linear_alloc, %function
subghz_protocol_decoder_linear_alloc:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	ldr	r0, .L23
	movs	r1, #88
	b	subghz_block_decoder_alloc
.L24:
	.align	2
.L23:
	.word	subghz_protocol_linear
	.size	subghz_protocol_decoder_linear_alloc, .-subghz_protocol_decoder_linear_alloc
	.section	.text.subghz_protocol_decoder_linear_feed,"ax",%progbits
	.align	1
	.global	subghz_protocol_decoder_linear_feed
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_decoder_linear_feed, %function
subghz_protocol_decoder_linear_feed:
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
	movw	r3, #20999
	cmp	r2, r3
	itete	ls
	rsbls	r2, r2, #20992
	subhi	r2, r2, #20992
	addls	r2, r2, #8
	subhi	r2, r2, #8
	movw	r3, #5249
	cmp	r2, r3
	bhi	.L25
	movs	r3, #0
	movs	r2, #0
	strd	r2, [r0, #24]
	movs	r3, #0
	strb	r3, [r0, #32]
.L66:
	movs	r3, #1
	b	.L64
.L26:
	cmp	r1, #0
	beq	.L33
	str	r2, [r0, #20]
	movs	r3, #2
.L64:
	str	r3, [r4, #16]
.L25:
	pop	{r4, pc}
.L27:
	cmp	r1, #0
	bne	.L33
	movw	r3, #2499
	cmp	r2, r3
	bls	.L34
	movw	r3, #20999
	cmp	r2, r3
	itete	ls
	rsbls	r2, r2, #20992
	subhi	r2, r2, #20992
	addls	r2, r2, #8
	subhi	r2, r2, #8
	movw	r3, #5250
	cmp	r2, r3
	str	r1, [r0, #16]
	bhi	.L25
	ldr	r3, [r0, #20]
	cmp	r3, #500
	bcs	.L37
	rsb	r3, r3, #500
	cmp	r3, #350
	bcs	.L39
.L38:
	movs	r1, #0
.L59:
	add	r0, r4, #16
	bl	subghz_protocol_blocks_add_bit
.L39:
	ldrb	r3, [r4, #32]	@ zero_extendqisi2
	cmp	r3, #10
	bne	.L25
	ldrd	r0, [r4, #24]
	strh	r3, [r4, #68]	@ movhi
	ldr	r3, [r4, #4]
	movs	r2, #0
	strd	r0, [r4, #48]
	str	r2, [r4, #64]
	strb	r2, [r4, #70]
	cmp	r3, #0
	beq	.L25
	ldr	r1, [r4, #8]
	mov	r0, r4
	pop	{r4, lr}
	bx	r3	@ indirect register sibling call
.L37:
	sub	r2, r3, #500
	cmp	r2, #350
	bcc	.L38
	movw	r2, #1499
	cmp	r3, r2
	itte	ls
	rsbls	r3, r3, #1496
	addls	r3, r3, #4
	subwhi	r3, r3, #1500
	cmp	r3, #350
	bcs	.L39
	movs	r1, #1
	b	.L59
.L34:
	ldr	r3, [r0, #20]
	cmp	r3, #500
	bcs	.L43
	rsb	r3, r3, #500
	cmp	r3, #350
	bcc	.L44
.L33:
	movs	r3, #0
	b	.L64
.L43:
	sub	r1, r3, #500
	cmp	r1, #350
	movw	r1, #1499
	bcs	.L45
	cmp	r2, r1
.L69:
	itte	ls
	rsbls	r2, r2, #1496
	addls	r2, r2, #4
	subwhi	r2, r2, #1500
	cmp	r2, #350
	bcs	.L33
	movs	r1, #0
.L65:
	add	r0, r4, #16
	bl	subghz_protocol_blocks_add_bit
	b	.L66
.L44:
	movw	r3, #1499
	cmp	r2, r3
	b	.L69
.L45:
	cmp	r3, r1
	itte	ls
	rsbls	r3, r3, #1496
	addls	r3, r3, #4
	subwhi	r3, r3, #1500
	cmp	r3, #350
	bcs	.L33
	cmp	r2, #500
	ite	cc
	rsbcc	r2, r2, #500
	subcs	r2, r2, #500
	cmp	r2, #350
	bcs	.L33
	movs	r1, #1
	b	.L65
	.size	subghz_protocol_decoder_linear_feed, .-subghz_protocol_decoder_linear_feed
	.section	.text.subghz_protocol_decoder_linear_deserialize,"ax",%progbits
	.align	1
	.global	subghz_protocol_decoder_linear_deserialize
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_decoder_linear_deserialize, %function
subghz_protocol_decoder_linear_deserialize:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	movs	r2, #10
	adds	r0, r0, #40
	b	subghz_block_generic_deserialize_check_count_bit
	.size	subghz_protocol_decoder_linear_deserialize, .-subghz_protocol_decoder_linear_deserialize
	.section	.rodata.subghz_protocol_decoder_linear_get_string.str1.1,"aMS",%progbits,1
.LC0:
	.ascii	"%s %dbit\015\012Key:0x%03lX\015\012Yek:0x%03lX\015\012"
	.ascii	"\000"
.LC1:
	.ascii	"DIP:jihgfedcba\015\012\000"
	.section	.text.subghz_protocol_decoder_linear_get_string,"ax",%progbits
	.align	1
	.global	subghz_protocol_decoder_linear_get_string
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_decoder_linear_get_string, %function
subghz_protocol_decoder_linear_get_string:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r4, r5, r6, lr}
	mov	r4, r0
	mov	r5, r1
	ldrd	r0, r1, [r0, #48]
	ldrb	r2, [r4, #68]	@ zero_extendqisi2
	mvns	r0, r0
	mvns	r1, r1
	ubfx	r6, r0, #0, #10
	bl	subghz_protocol_blocks_reverse_key
	ubfx	r0, r0, #0, #10
	strd	r6, r0, [sp]
	ldr	r1, .L74
	ldr	r2, [r4, #40]
	ldrh	r3, [r4, #68]
	mov	r0, r5
	bl	furi_string_cat_printf
	ldr	r2, .L74+4
	mov	r1, r6
	mov	r0, r5
	add	sp, sp, #8
	@ sp needed
	pop	{r4, r5, r6, lr}
	b	subghz_block_cat_dip
.L75:
	.align	2
.L74:
	.word	.LC0
	.word	.LC1
	.size	subghz_protocol_decoder_linear_get_string, .-subghz_protocol_decoder_linear_get_string
	.global	subghz_protocol_linear
	.section	.rodata.str1.1,"aMS",%progbits,1
.LC2:
	.ascii	"Linear\000"
	.section	.rodata.subghz_protocol_linear,"a"
	.align	2
	.type	subghz_protocol_linear, %object
	.size	subghz_protocol_linear, 20
subghz_protocol_linear:
	.word	.LC2
	.byte	1
	.space	1
	.short	934
	.word	subghz_protocol_linear_encoder
	.word	subghz_protocol_linear_decoder
	.space	4
	.global	subghz_protocol_linear_encoder
	.section	.rodata.subghz_protocol_linear_encoder,"a"
	.align	2
	.type	subghz_protocol_linear_encoder, %object
	.size	subghz_protocol_linear_encoder, 20
subghz_protocol_linear_encoder:
	.word	subghz_protocol_encoder_linear_alloc
	.word	subghz_protocol_encoder_linear_free
	.word	subghz_protocol_encoder_linear_deserialize
	.word	subghz_protocol_encoder_linear_stop
	.word	subghz_protocol_encoder_linear_yield
	.global	subghz_protocol_linear_decoder
	.section	.rodata.subghz_protocol_linear_decoder,"a"
	.align	2
	.type	subghz_protocol_linear_decoder, %object
	.size	subghz_protocol_linear_decoder, 40
subghz_protocol_linear_decoder:
	.word	subghz_protocol_decoder_linear_alloc
	.word	subghz_protocol_decoder_linear_free
	.word	subghz_protocol_decoder_linear_feed
	.word	subghz_protocol_decoder_linear_reset
	.word	0
	.word	subghz_protocol_decoder_linear_get_string
	.word	subghz_protocol_decoder_linear_serialize
	.word	subghz_protocol_decoder_linear_deserialize
	.word	subghz_protocol_decoder_linear_get_hash_data
	.word	0
	.section	.rodata.subghz_protocol_linear_pwm,"a"
	.align	1
	.type	subghz_protocol_linear_pwm, %object
	.size	subghz_protocol_linear_pwm, 26
subghz_protocol_linear_pwm:
	.short	500
	.short	1500
	.short	1500
	.short	500
	.byte	1
	.space	1
	.byte	10
	.space	3
	.short	22000
	.short	21000
	.space	8
