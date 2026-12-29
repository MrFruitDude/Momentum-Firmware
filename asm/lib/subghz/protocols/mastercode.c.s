@ Main firmware build of lib/subghz/protocols/mastercode.c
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
	.file	"mastercode.c"
	.text
	.section	.text.subghz_protocol_encoder_mastercode_alloc,"ax",%progbits
	.align	1
	.global	subghz_protocol_encoder_mastercode_alloc
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_encoder_mastercode_alloc, %function
subghz_protocol_encoder_mastercode_alloc:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	movs	r2, #72
	ldr	r0, .L15
	movs	r3, #3
	mov	r1, r2
	b	subghz_block_encoder_alloc
.L16:
	.align	2
.L15:
	.word	subghz_protocol_mastercode
	.size	subghz_protocol_encoder_mastercode_alloc, .-subghz_protocol_encoder_mastercode_alloc
	.section	.text.subghz_protocol_encoder_mastercode_deserialize,"ax",%progbits
	.align	1
	.global	subghz_protocol_encoder_mastercode_deserialize
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_encoder_mastercode_deserialize, %function
subghz_protocol_encoder_mastercode_deserialize:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	ldr	r2, .L20
	b	subghz_block_encoder_deserialize_pwm
.L21:
	.align	2
.L20:
	.word	subghz_protocol_mastercode_pwm
	.size	subghz_protocol_encoder_mastercode_deserialize, .-subghz_protocol_encoder_mastercode_deserialize
	.section	.text.subghz_protocol_decoder_mastercode_alloc,"ax",%progbits
	.align	1
	.global	subghz_protocol_decoder_mastercode_alloc
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_decoder_mastercode_alloc, %function
subghz_protocol_decoder_mastercode_alloc:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	ldr	r0, .L23
	movs	r1, #88
	b	subghz_block_decoder_alloc
.L24:
	.align	2
.L23:
	.word	subghz_protocol_mastercode
	.size	subghz_protocol_decoder_mastercode_alloc, .-subghz_protocol_decoder_mastercode_alloc
	.section	.text.subghz_protocol_decoder_mastercode_feed,"ax",%progbits
	.align	1
	.global	subghz_protocol_decoder_mastercode_feed
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_decoder_mastercode_feed, %function
subghz_protocol_decoder_mastercode_feed:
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
	movw	r3, #16079
	cmp	r2, r3
	itete	ls
	rsbls	r2, r2, #16064
	subhi	r2, r2, #16064
	addls	r2, r2, #16
	subhi	r2, r2, #16
	movw	r3, #2249
	cmp	r2, r3
	bhi	.L25
.L49:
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
.L59:
	str	r3, [r4, #16]
	b	.L25
.L31:
	movs	r3, #0
	b	.L59
.L27:
	cmp	r1, #0
	bne	.L31
	ldr	r3, [r0, #20]
	cmp	r3, #1072
	bcs	.L32
	rsb	r1, r3, #1072
	cmp	r1, #149
	bls	.L33
.L34:
	rsb	r3, r3, #2144
	adds	r3, r3, #1
.L39:
	cmp	r3, #1200
	bcs	.L40
	cmp	r2, #1072
	bcs	.L41
	rsb	r2, r2, #1072
	cmp	r2, #149
	bhi	.L31
.L42:
	movs	r1, #1
	b	.L58
.L32:
	sub	r1, r3, #1072
	cmp	r1, #149
	bhi	.L35
.L33:
	cmp	r2, #2144
	itete	ls
	rsbls	r0, r2, #2144
	mvnhi	ip, #2144
	addls	r0, r0, #1
	addhi	r0, r2, ip
	cmp	r0, #1200
	bcs	.L35
	movs	r1, #0
.L58:
	add	r0, r4, #16
	bl	subghz_protocol_blocks_add_bit
	movs	r3, #1
	b	.L59
.L35:
	cmp	r3, #2144
	bls	.L34
	mvn	r0, #2144
	add	r3, r3, r0
	b	.L39
.L41:
	sub	r0, r2, #1072
	cmp	r0, #149
	bls	.L42
.L40:
	movw	r0, #16079
	cmp	r2, r0
	itete	ls
	rsbls	r2, r2, #16064
	subhi	r2, r2, #16064
	addls	r2, r2, #16
	subhi	r2, r2, #16
	movw	r0, #2249
	cmp	r2, r0
	bhi	.L31
	cmp	r1, #149
	bhi	.L45
	movs	r1, #0
.L57:
	add	r0, r4, #16
	bl	subghz_protocol_blocks_add_bit
.L46:
	ldrb	r3, [r4, #32]	@ zero_extendqisi2
	cmp	r3, #36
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
.L45:
	cmp	r3, #1200
	bcs	.L47
	movs	r1, #1
	b	.L57
.L47:
	movs	r3, #0
	str	r3, [r4, #16]
	b	.L46
	.size	subghz_protocol_decoder_mastercode_feed, .-subghz_protocol_decoder_mastercode_feed
	.section	.text.subghz_protocol_decoder_mastercode_deserialize,"ax",%progbits
	.align	1
	.global	subghz_protocol_decoder_mastercode_deserialize
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_decoder_mastercode_deserialize, %function
subghz_protocol_decoder_mastercode_deserialize:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	movs	r2, #36
	adds	r0, r0, #40
	b	subghz_block_generic_deserialize_check_count_bit
	.size	subghz_protocol_decoder_mastercode_deserialize, .-subghz_protocol_decoder_mastercode_deserialize
	.section	.rodata.subghz_protocol_decoder_mastercode_get_string.str1.1,"aMS",%progbits,1
.LC0:
	.ascii	"%s %dbit\015\012Key:%llX   Btn:%X\015\012\000"
	.section	.text.subghz_protocol_decoder_mastercode_get_string,"ax",%progbits
	.align	1
	.global	subghz_protocol_decoder_mastercode_get_string
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_decoder_mastercode_get_string, %function
subghz_protocol_decoder_mastercode_get_string:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r2, r3, r4, r5, r6, lr}
	mov	r4, r0
	ldrd	r3, r0, [r0, #48]
	mov	r5, r1
	ubfx	r2, r3, #4, #16
	ldr	r1, .L66
	str	r2, [r4, #64]
	movs	r6, #2
	ubfx	r2, r3, #2, #2
	strb	r2, [r1, #11]
	strb	r2, [r4, #70]
	strh	r6, [r1, #14]	@ movhi
	strd	r3, r0, [sp]
	str	r2, [sp, #8]
	ldrh	r3, [r4, #68]
	ldr	r1, .L66+4
	ldr	r2, [r4, #40]
	mov	r0, r5
	bl	furi_string_cat_printf
	movs	r3, #0
	ldr	r0, [r4, #64]
	mov	r1, r3
.L64:
	lsr	r2, r0, r3
	adds	r3, r3, #2
	and	r2, r2, #3
	cmp	r3, #16
	orr	r1, r2, r1, lsl #2
	bne	.L64
	movs	r2, #8
	mov	r0, r5
	add	sp, sp, #16
	@ sp needed
	pop	{r4, r5, r6, lr}
	b	subghz_block_cat_dip3
.L67:
	.align	2
.L66:
	.word	subghz_block_generic_global
	.word	.LC0
	.size	subghz_protocol_decoder_mastercode_get_string, .-subghz_protocol_decoder_mastercode_get_string
	.global	subghz_protocol_mastercode
	.section	.rodata.str1.1,"aMS",%progbits,1
.LC1:
	.ascii	"Mastercode\000"
	.section	.rodata.subghz_protocol_mastercode,"a"
	.align	2
	.type	subghz_protocol_mastercode, %object
	.size	subghz_protocol_mastercode, 20
subghz_protocol_mastercode:
	.word	.LC1
	.byte	1
	.space	1
	.short	938
	.word	subghz_protocol_mastercode_encoder
	.word	subghz_protocol_mastercode_decoder
	.space	4
	.global	subghz_protocol_mastercode_encoder
	.section	.rodata.subghz_protocol_mastercode_encoder,"a"
	.align	2
	.type	subghz_protocol_mastercode_encoder, %object
	.size	subghz_protocol_mastercode_encoder, 20
subghz_protocol_mastercode_encoder:
	.word	subghz_protocol_encoder_mastercode_alloc
	.word	subghz_protocol_encoder_mastercode_free
	.word	subghz_protocol_encoder_mastercode_deserialize
	.word	subghz_protocol_encoder_mastercode_stop
	.word	subghz_protocol_encoder_mastercode_yield
	.global	subghz_protocol_mastercode_decoder
	.section	.rodata.subghz_protocol_mastercode_decoder,"a"
	.align	2
	.type	subghz_protocol_mastercode_decoder, %object
	.size	subghz_protocol_mastercode_decoder, 40
subghz_protocol_mastercode_decoder:
	.word	subghz_protocol_decoder_mastercode_alloc
	.word	subghz_protocol_decoder_mastercode_free
	.word	subghz_protocol_decoder_mastercode_feed
	.word	subghz_protocol_decoder_mastercode_reset
	.word	0
	.word	subghz_protocol_decoder_mastercode_get_string
	.word	subghz_protocol_decoder_mastercode_serialize
	.word	subghz_protocol_decoder_mastercode_deserialize
	.word	subghz_protocol_decoder_mastercode_get_hash_data
	.word	0
	.section	.rodata.subghz_protocol_mastercode_pwm,"a"
	.align	1
	.type	subghz_protocol_mastercode_pwm, %object
	.size	subghz_protocol_mastercode_pwm, 26
subghz_protocol_mastercode_pwm:
	.short	1072
	.short	2145
	.short	2145
	.short	1072
	.byte	1
	.space	1
	.byte	36
	.space	3
	.short	16081
	.short	15008
	.space	8
