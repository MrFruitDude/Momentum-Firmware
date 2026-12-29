@ Main firmware build of lib/subghz/protocols/linear_delta3.c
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
	.file	"linear_delta3.c"
	.text
	.section	.text.subghz_protocol_decoder_linear_delta3_reset,"ax",%progbits
	.align	1
	.global	subghz_protocol_decoder_linear_delta3_reset
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_decoder_linear_delta3_reset, %function
subghz_protocol_decoder_linear_delta3_reset:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	movs	r3, #0
	str	r3, [r0, #16]
	str	r3, [r0, #88]
	bx	lr
	.size	subghz_protocol_decoder_linear_delta3_reset, .-subghz_protocol_decoder_linear_delta3_reset
	.section	.text.subghz_protocol_encoder_linear_delta3_alloc,"ax",%progbits
	.align	1
	.global	subghz_protocol_encoder_linear_delta3_alloc
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_encoder_linear_delta3_alloc, %function
subghz_protocol_encoder_linear_delta3_alloc:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	ldr	r0, .L15
	movs	r3, #3
	movs	r2, #16
	movs	r1, #72
	b	subghz_block_encoder_alloc
.L16:
	.align	2
.L15:
	.word	subghz_protocol_linear_delta3
	.size	subghz_protocol_encoder_linear_delta3_alloc, .-subghz_protocol_encoder_linear_delta3_alloc
	.section	.text.subghz_protocol_encoder_linear_delta3_deserialize,"ax",%progbits
	.align	1
	.global	subghz_protocol_encoder_linear_delta3_deserialize
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_encoder_linear_delta3_deserialize, %function
subghz_protocol_encoder_linear_delta3_deserialize:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	ldr	r2, .L20
	b	subghz_block_encoder_deserialize_pwm
.L21:
	.align	2
.L20:
	.word	subghz_protocol_linear_delta3_pwm
	.size	subghz_protocol_encoder_linear_delta3_deserialize, .-subghz_protocol_encoder_linear_delta3_deserialize
	.section	.text.subghz_protocol_decoder_linear_delta3_alloc,"ax",%progbits
	.align	1
	.global	subghz_protocol_decoder_linear_delta3_alloc
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_decoder_linear_delta3_alloc, %function
subghz_protocol_decoder_linear_delta3_alloc:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	ldr	r0, .L23
	movs	r1, #96
	b	subghz_block_decoder_alloc
.L24:
	.align	2
.L23:
	.word	subghz_protocol_linear_delta3
	.size	subghz_protocol_decoder_linear_delta3_alloc, .-subghz_protocol_decoder_linear_delta3_alloc
	.section	.text.subghz_protocol_decoder_linear_delta3_feed,"ax",%progbits
	.align	1
	.global	subghz_protocol_decoder_linear_delta3_feed
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_decoder_linear_delta3_feed, %function
subghz_protocol_decoder_linear_delta3_feed:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, lr}
	ldr	r3, [r0, #16]
	cmp	r3, #1
	mov	r4, r0
	beq	.L26
	cmp	r3, #2
	beq	.L27
	cmp	r3, #0
	bne	.L25
	cmp	r1, #0
	bne	.L25
	movw	r3, #34999
	cmp	r2, r3
	itete	ls
	rsbls	r2, r2, #34816
	subhi	r2, r2, #34816
	addls	r2, r2, #184
	subhi	r2, r2, #184
	cmp	r2, #3600
	bcs	.L25
	movs	r3, #0
	movs	r2, #0
	strd	r2, [r0, #24]
	movs	r3, #0
	strb	r3, [r0, #32]
.L68:
	movs	r3, #1
	b	.L70
.L26:
	cmp	r1, #0
	beq	.L33
	str	r2, [r0, #20]
	movs	r3, #2
.L70:
	str	r3, [r4, #16]
	b	.L25
.L27:
	cmp	r1, #0
	bne	.L33
	ldr	r3, [r0, #20]
	movw	r0, #4999
	cmp	r2, r0
	bls	.L34
	cmp	r3, #500
	str	r1, [r4, #16]
	bcs	.L35
	rsb	r3, r3, #500
	cmp	r3, #149
	bhi	.L37
.L36:
	movs	r1, #1
.L63:
	add	r0, r4, #16
	bl	subghz_protocol_blocks_add_bit
.L37:
	ldrb	r2, [r4, #32]	@ zero_extendqisi2
	cmp	r2, #8
	bne	.L25
	ldrd	r0, r1, [r4, #24]
	ldr	r5, [r4, #88]
	movs	r3, #0
	cmp	r3, r1
	it	eq
	cmpeq	r5, r0
	bne	.L42
	cbz	r5, .L42
	str	r3, [r4, #64]
	strb	r3, [r4, #70]
	ldr	r3, [r4, #4]
	strh	r2, [r4, #68]	@ movhi
	strd	r0, r1, [r4, #48]
	cbz	r3, .L42
	ldr	r1, [r4, #8]
	mov	r0, r4
	blx	r3
.L42:
	movs	r3, #1
	str	r3, [r4, #16]
	ldr	r3, [r4, #24]
	str	r3, [r4, #88]
.L25:
	pop	{r3, r4, r5, pc}
.L35:
	sub	r2, r3, #500
	cmp	r2, #149
	bls	.L36
	cmp	r3, #2000
	ite	cc
	rsbcc	r3, r3, #2000
	subcs	r3, r3, #2000
	cmp	r3, #149
	bhi	.L37
	movs	r1, #0
	b	.L63
.L34:
	cmp	r3, #500
	bcs	.L44
	rsb	r3, r3, #500
	cmp	r3, #149
	bls	.L45
.L33:
	movs	r3, #0
	b	.L70
.L44:
	sub	r1, r3, #500
	cmp	r1, #149
	bhi	.L46
.L45:
	movw	r3, #3499
	cmp	r2, r3
	itte	ls
	rsbls	r2, r2, #3488
	addls	r2, r2, #12
	subwhi	r2, r2, #3500
	cmp	r2, #149
	bhi	.L33
	movs	r1, #1
.L69:
	add	r0, r4, #16
	bl	subghz_protocol_blocks_add_bit
	b	.L68
.L46:
	cmp	r3, #2000
	ite	cc
	rsbcc	r3, r3, #2000
	subcs	r3, r3, #2000
	cmp	r3, #149
	bhi	.L33
	cmp	r2, #2000
	ite	cc
	rsbcc	r2, r2, #2000
	subcs	r2, r2, #2000
	cmp	r2, #149
	bhi	.L33
	movs	r1, #0
	b	.L69
	.size	subghz_protocol_decoder_linear_delta3_feed, .-subghz_protocol_decoder_linear_delta3_feed
	.section	.text.subghz_protocol_decoder_linear_delta3_get_hash_data,"ax",%progbits
	.align	1
	.global	subghz_protocol_decoder_linear_delta3_get_hash_data
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_decoder_linear_delta3_get_hash_data, %function
subghz_protocol_decoder_linear_delta3_get_hash_data:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	ldrb	r1, [r0, #32]	@ zero_extendqisi2
	adds	r0, r0, #16
	lsrs	r1, r1, #3
	b	subghz_protocol_blocks_get_hash_data_long
	.size	subghz_protocol_decoder_linear_delta3_get_hash_data, .-subghz_protocol_decoder_linear_delta3_get_hash_data
	.section	.text.subghz_protocol_decoder_linear_delta3_deserialize,"ax",%progbits
	.align	1
	.global	subghz_protocol_decoder_linear_delta3_deserialize
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_decoder_linear_delta3_deserialize, %function
subghz_protocol_decoder_linear_delta3_deserialize:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	movs	r2, #8
	adds	r0, r0, #40
	b	subghz_block_generic_deserialize_check_count_bit
	.size	subghz_protocol_decoder_linear_delta3_deserialize, .-subghz_protocol_decoder_linear_delta3_deserialize
	.section	.rodata.subghz_protocol_decoder_linear_delta3_get_string.str1.1,"aMS",%progbits,1
.LC0:
	.ascii	"%s %dbit\015\012Key:0x%lX\015\012\000"
.LC1:
	.ascii	"DIP:hgfedcba\015\012\000"
	.section	.text.subghz_protocol_decoder_linear_delta3_get_string,"ax",%progbits
	.align	1
	.global	subghz_protocol_decoder_linear_delta3_get_string
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_decoder_linear_delta3_get_string, %function
subghz_protocol_decoder_linear_delta3_get_string:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r2, r4, r5, lr}
	ldrb	r5, [r0, #48]	@ zero_extendqisi2
	str	r5, [sp]
	mov	r4, r1
	ldrh	r3, [r0, #68]
	ldr	r2, [r0, #40]
	ldr	r1, .L77
	mov	r0, r4
	bl	furi_string_cat_printf
	ldr	r2, .L77+4
	mvns	r1, r5
	mov	r0, r4
	add	sp, sp, #12
	@ sp needed
	pop	{r4, r5, lr}
	b	subghz_block_cat_dip
.L78:
	.align	2
.L77:
	.word	.LC0
	.word	.LC1
	.size	subghz_protocol_decoder_linear_delta3_get_string, .-subghz_protocol_decoder_linear_delta3_get_string
	.global	subghz_protocol_linear_delta3
	.section	.rodata.str1.1,"aMS",%progbits,1
.LC2:
	.ascii	"LinearDelta3\000"
	.section	.rodata.subghz_protocol_linear_delta3,"a"
	.align	2
	.type	subghz_protocol_linear_delta3, %object
	.size	subghz_protocol_linear_delta3, 20
subghz_protocol_linear_delta3:
	.word	.LC2
	.byte	1
	.space	1
	.short	934
	.word	subghz_protocol_linear_delta3_encoder
	.word	subghz_protocol_linear_delta3_decoder
	.space	4
	.global	subghz_protocol_linear_delta3_encoder
	.section	.rodata.subghz_protocol_linear_delta3_encoder,"a"
	.align	2
	.type	subghz_protocol_linear_delta3_encoder, %object
	.size	subghz_protocol_linear_delta3_encoder, 20
subghz_protocol_linear_delta3_encoder:
	.word	subghz_protocol_encoder_linear_delta3_alloc
	.word	subghz_protocol_encoder_linear_delta3_free
	.word	subghz_protocol_encoder_linear_delta3_deserialize
	.word	subghz_protocol_encoder_linear_delta3_stop
	.word	subghz_protocol_encoder_linear_delta3_yield
	.global	subghz_protocol_linear_delta3_decoder
	.section	.rodata.subghz_protocol_linear_delta3_decoder,"a"
	.align	2
	.type	subghz_protocol_linear_delta3_decoder, %object
	.size	subghz_protocol_linear_delta3_decoder, 40
subghz_protocol_linear_delta3_decoder:
	.word	subghz_protocol_decoder_linear_delta3_alloc
	.word	subghz_protocol_decoder_linear_delta3_free
	.word	subghz_protocol_decoder_linear_delta3_feed
	.word	subghz_protocol_decoder_linear_delta3_reset
	.word	0
	.word	subghz_protocol_decoder_linear_delta3_get_string
	.word	subghz_protocol_decoder_linear_delta3_serialize
	.word	subghz_protocol_decoder_linear_delta3_deserialize
	.word	subghz_protocol_decoder_linear_delta3_get_hash_data
	.word	0
	.section	.rodata.subghz_protocol_linear_delta3_pwm,"a"
	.align	1
	.type	subghz_protocol_linear_delta3_pwm, %object
	.size	subghz_protocol_linear_delta3_pwm, 26
subghz_protocol_linear_delta3_pwm:
	.short	2000
	.short	2000
	.short	500
	.short	3500
	.byte	1
	.space	1
	.byte	8
	.space	3
	.short	-30536
	.short	-29036
	.space	8
