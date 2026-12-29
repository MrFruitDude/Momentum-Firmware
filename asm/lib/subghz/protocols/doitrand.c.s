@ Main firmware build of lib/subghz/protocols/doitrand.c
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
	.file	"doitrand.c"
	.text
	.section	.text.subghz_protocol_encoder_doitrand_alloc,"ax",%progbits
	.align	1
	.global	subghz_protocol_encoder_doitrand_alloc
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_encoder_doitrand_alloc, %function
subghz_protocol_encoder_doitrand_alloc:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	ldr	r0, .L15
	movs	r3, #3
	movs	r2, #128
	movs	r1, #72
	b	subghz_block_encoder_alloc
.L16:
	.align	2
.L15:
	.word	subghz_protocol_doitrand
	.size	subghz_protocol_encoder_doitrand_alloc, .-subghz_protocol_encoder_doitrand_alloc
	.section	.text.subghz_protocol_encoder_doitrand_deserialize,"ax",%progbits
	.align	1
	.global	subghz_protocol_encoder_doitrand_deserialize
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_encoder_doitrand_deserialize, %function
subghz_protocol_encoder_doitrand_deserialize:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	ldr	r2, .L20
	b	subghz_block_encoder_deserialize_pwm
.L21:
	.align	2
.L20:
	.word	subghz_protocol_doitrand_pwm
	.size	subghz_protocol_encoder_doitrand_deserialize, .-subghz_protocol_encoder_doitrand_deserialize
	.section	.text.subghz_protocol_decoder_doitrand_alloc,"ax",%progbits
	.align	1
	.global	subghz_protocol_decoder_doitrand_alloc
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_decoder_doitrand_alloc, %function
subghz_protocol_decoder_doitrand_alloc:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	ldr	r0, .L23
	movs	r1, #88
	b	subghz_block_decoder_alloc
.L24:
	.align	2
.L23:
	.word	subghz_protocol_doitrand
	.size	subghz_protocol_decoder_doitrand_alloc, .-subghz_protocol_decoder_doitrand_alloc
	.section	.text.subghz_protocol_decoder_doitrand_feed,"ax",%progbits
	.align	1
	.global	subghz_protocol_decoder_doitrand_feed
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_decoder_doitrand_feed, %function
subghz_protocol_decoder_doitrand_feed:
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
	cbnz	r1, .L25
	movw	r3, #24799
	cmp	r2, r3
	itete	ls
	rsbls	r2, r2, #24704
	subhi	r2, r2, #24704
	addls	r2, r2, #96
	subhi	r2, r2, #96
	movw	r3, #4499
	cmp	r2, r3
	bhi	.L25
	movs	r3, #1
.L66:
	str	r3, [r4, #16]
	b	.L25
.L30:
	cmp	r1, #0
	beq	.L34
	cmp	r2, #800
	ite	cc
	rsbcc	r2, r2, #800
	subcs	r2, r2, #800
	cmp	r2, #450
	bcs	.L34
	movs	r3, #2
	str	r3, [r4, #16]
.L39:
	movs	r3, #0
	movs	r2, #0
	strd	r2, [r4, #24]
	movs	r3, #0
	strb	r3, [r4, #32]
.L25:
	pop	{r4, pc}
.L29:
	cmp	r1, #0
	bne	.L25
	movw	r3, #4149
	cmp	r2, r3
	bls	.L37
	movs	r3, #1
	str	r3, [r4, #16]
	ldrb	r3, [r4, #32]	@ zero_extendqisi2
	cmp	r3, #37
	bne	.L39
	ldrd	r0, [r4, #24]
	strh	r3, [r4, #68]	@ movhi
	ldr	r3, [r4, #4]
	strd	r0, [r4, #48]
	cmp	r3, #0
	beq	.L39
	ldr	r1, [r4, #8]
	mov	r0, r4
	blx	r3
	b	.L39
.L37:
	str	r2, [r4, #20]
	movs	r3, #3
	b	.L66
.L27:
	cbz	r1, .L34
	ldr	r3, [r4, #20]
	cmp	r3, #400
	bcs	.L41
	rsb	r3, r3, #400
	cmp	r3, #149
	bls	.L42
.L34:
	movs	r3, #0
	b	.L66
.L41:
	sub	r1, r3, #400
	cmp	r1, #149
	movw	r1, #1099
	bhi	.L43
	cmp	r2, r1
.L67:
	bhi	.L44
	rsb	r2, r2, #1096
	adds	r2, r2, #4
.L62:
	cmp	r2, #450
	bcs	.L34
	movs	r1, #0
.L65:
	add	r0, r4, #16
	bl	subghz_protocol_blocks_add_bit
	movs	r3, #2
	b	.L66
.L42:
	movw	r3, #1099
	cmp	r2, r3
	b	.L67
.L44:
	subw	r2, r2, #1100
	b	.L62
.L43:
	cmp	r3, r1
	itte	ls
	rsbls	r3, r3, #1096
	addls	r3, r3, #4
	subwhi	r3, r3, #1100
	cmp	r3, #450
	bcs	.L34
	cmp	r2, #400
	ite	cc
	rsbcc	r2, r2, #400
	subcs	r2, r2, #400
	cmp	r2, #149
	bhi	.L34
	movs	r1, #1
	b	.L65
	.size	subghz_protocol_decoder_doitrand_feed, .-subghz_protocol_decoder_doitrand_feed
	.section	.text.subghz_protocol_decoder_doitrand_deserialize,"ax",%progbits
	.align	1
	.global	subghz_protocol_decoder_doitrand_deserialize
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_decoder_doitrand_deserialize, %function
subghz_protocol_decoder_doitrand_deserialize:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	movs	r2, #37
	adds	r0, r0, #40
	b	subghz_block_generic_deserialize_check_count_bit
	.size	subghz_protocol_decoder_doitrand_deserialize, .-subghz_protocol_decoder_doitrand_deserialize
	.section	.rodata.subghz_protocol_decoder_doitrand_get_string.str1.1,"aMS",%progbits,1
.LC0:
	.ascii	"%s %dbit\015\012Key:%02lX%08lX\015\012Btn:%X\015\012"
	.ascii	"\000"
.LC1:
	.ascii	"DIP:aihgfmlkjb\015\012\000"
	.section	.text.subghz_protocol_decoder_doitrand_get_string,"ax",%progbits
	.align	1
	.global	subghz_protocol_decoder_doitrand_get_string
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_decoder_doitrand_get_string, %function
subghz_protocol_decoder_doitrand_get_string:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r2, r3, r4, r5, r6, lr}
	mov	r4, r0
	ldrd	r3, r0, [r0, #48]
	mov	r5, r1
	lsrs	r1, r3, #24
	orr	r1, r1, r0, lsl #8
	ubfx	r2, r3, #15, #1
	orrs	r2, r2, r1
	ldr	r1, .L72
	str	r2, [r4, #72]
	movs	r6, #2
	ubfx	r2, r3, #18, #2
	strb	r2, [r4, #70]
	strb	r2, [r1, #11]
	strh	r6, [r1, #14]	@ movhi
	strd	r3, r2, [sp, #4]
	str	r0, [sp]
	ldr	r2, [r4, #40]
	ldrh	r3, [r4, #68]
	ldr	r1, .L72+4
	mov	r0, r5
	bl	furi_string_cat_printf
	ldr	r2, .L72+8
	ldr	r1, [r4, #72]
	mov	r0, r5
	add	sp, sp, #16
	@ sp needed
	pop	{r4, r5, r6, lr}
	b	subghz_block_cat_dip
.L73:
	.align	2
.L72:
	.word	subghz_block_generic_global
	.word	.LC0
	.word	.LC1
	.size	subghz_protocol_decoder_doitrand_get_string, .-subghz_protocol_decoder_doitrand_get_string
	.global	subghz_protocol_doitrand
	.section	.rodata.str1.1,"aMS",%progbits,1
.LC2:
	.ascii	"Doitrand\000"
	.section	.rodata.subghz_protocol_doitrand,"a"
	.align	2
	.type	subghz_protocol_doitrand, %object
	.size	subghz_protocol_doitrand, 20
subghz_protocol_doitrand:
	.word	.LC2
	.byte	1
	.space	1
	.short	938
	.word	subghz_protocol_doitrand_encoder
	.word	subghz_protocol_doitrand_decoder
	.space	4
	.global	subghz_protocol_doitrand_encoder
	.section	.rodata.subghz_protocol_doitrand_encoder,"a"
	.align	2
	.type	subghz_protocol_doitrand_encoder, %object
	.size	subghz_protocol_doitrand_encoder, 20
subghz_protocol_doitrand_encoder:
	.word	subghz_protocol_encoder_doitrand_alloc
	.word	subghz_protocol_encoder_doitrand_free
	.word	subghz_protocol_encoder_doitrand_deserialize
	.word	subghz_protocol_encoder_doitrand_stop
	.word	subghz_protocol_encoder_doitrand_yield
	.global	subghz_protocol_doitrand_decoder
	.section	.rodata.subghz_protocol_doitrand_decoder,"a"
	.align	2
	.type	subghz_protocol_doitrand_decoder, %object
	.size	subghz_protocol_doitrand_decoder, 40
subghz_protocol_doitrand_decoder:
	.word	subghz_protocol_decoder_doitrand_alloc
	.word	subghz_protocol_decoder_doitrand_free
	.word	subghz_protocol_decoder_doitrand_feed
	.word	subghz_protocol_decoder_doitrand_reset
	.word	0
	.word	subghz_protocol_decoder_doitrand_get_string
	.word	subghz_protocol_decoder_doitrand_serialize
	.word	subghz_protocol_decoder_doitrand_deserialize
	.word	subghz_protocol_decoder_doitrand_get_hash_data
	.word	0
	.section	.rodata.subghz_protocol_doitrand_pwm,"a"
	.align	1
	.type	subghz_protocol_doitrand_pwm, %object
	.size	subghz_protocol_doitrand_pwm, 26
subghz_protocol_doitrand_pwm:
	.short	400
	.short	1100
	.short	1100
	.short	400
	.space	2
	.byte	37
	.byte	2
	.space	6
	.short	24800
	.short	700
	.space	4
@ The same code is also used as:
	.global	subghz_protocol_decoder_treadmill37_deserialize
	.thumb_set	subghz_protocol_decoder_treadmill37_deserialize, subghz_protocol_decoder_doitrand_deserialize
