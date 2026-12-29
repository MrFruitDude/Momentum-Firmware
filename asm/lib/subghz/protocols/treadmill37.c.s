@ Main firmware build of lib/subghz/protocols/treadmill37.c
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
	.file	"treadmill37.c"
	.text
	.section	.text.subghz_protocol_encoder_treadmill37_alloc,"ax",%progbits
	.align	1
	.global	subghz_protocol_encoder_treadmill37_alloc
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_encoder_treadmill37_alloc, %function
subghz_protocol_encoder_treadmill37_alloc:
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
	.word	subghz_protocol_treadmill37
	.size	subghz_protocol_encoder_treadmill37_alloc, .-subghz_protocol_encoder_treadmill37_alloc
	.section	.text.subghz_protocol_encoder_treadmill37_deserialize,"ax",%progbits
	.align	1
	.global	subghz_protocol_encoder_treadmill37_deserialize
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_encoder_treadmill37_deserialize, %function
subghz_protocol_encoder_treadmill37_deserialize:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	ldr	r2, .L20
	b	subghz_block_encoder_deserialize_pwm
.L21:
	.align	2
.L20:
	.word	subghz_protocol_treadmill37_pwm
	.size	subghz_protocol_encoder_treadmill37_deserialize, .-subghz_protocol_encoder_treadmill37_deserialize
	.section	.text.subghz_protocol_decoder_treadmill37_alloc,"ax",%progbits
	.align	1
	.global	subghz_protocol_decoder_treadmill37_alloc
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_decoder_treadmill37_alloc, %function
subghz_protocol_decoder_treadmill37_alloc:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	ldr	r0, .L23
	movs	r1, #88
	b	subghz_block_decoder_alloc
.L24:
	.align	2
.L23:
	.word	subghz_protocol_treadmill37
	.size	subghz_protocol_decoder_treadmill37_alloc, .-subghz_protocol_decoder_treadmill37_alloc
	.section	.text.subghz_protocol_decoder_treadmill37_feed,"ax",%progbits
	.align	1
	.global	subghz_protocol_decoder_treadmill37_feed
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_decoder_treadmill37_feed, %function
subghz_protocol_decoder_treadmill37_feed:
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
	ldr	r2, [sp, #4]
	movw	r3, #5999
	cmp	r2, r3
	ldr	r3, [sp, #4]
	itete	ls
	rsbls	r3, r3, #5984
	subhi	r3, r3, #5984
	addls	r3, r3, #16
	subhi	r3, r3, #16
	cmp	r3, #600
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
	cmp	r3, #300
	bcs	.L32
	rsb	r1, r3, #300
	cmp	r1, #149
	bls	.L33
.L34:
	ldr	r2, [sp, #4]
	movw	r3, #5999
	cmp	r2, r3
	ldr	r3, [sp, #4]
	itete	ls
	rsbls	r3, r3, #5984
	subhi	r3, r3, #5984
	addls	r3, r3, #16
	subhi	r3, r3, #16
	cmp	r3, #600
	bcs	.L31
	cmp	r1, #149
	bhi	.L44
	movs	r1, #0
	add	r0, r4, #16
	bl	subghz_protocol_blocks_add_bit
.L44:
	ldr	r3, [r4, #20]
	cmp	r3, #900
	ite	cc
	rsbcc	r3, r3, #900
	subcs	r3, r3, #900
	cmp	r3, #149
	bhi	.L47
	movs	r1, #1
	add	r0, r4, #16
	bl	subghz_protocol_blocks_add_bit
.L47:
	ldrb	r3, [r4, #32]	@ zero_extendqisi2
	cmp	r3, #37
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
.L32:
	sub	r1, r3, #300
	cmp	r1, #149
	bhi	.L35
.L33:
	ldr	r2, [sp, #4]
	cmp	r2, #900
	ldr	r2, [sp, #4]
	ite	cc
	rsbcc	r2, r2, #900
	subcs	r2, r2, #900
	cmp	r2, #149
	bhi	.L35
	movs	r1, #0
.L58:
	add	r0, r4, #16
	bl	subghz_protocol_blocks_add_bit
	b	.L59
.L35:
	cmp	r3, #900
	ite	cc
	rsbcc	r3, r3, #900
	subcs	r3, r3, #900
	cmp	r3, #149
	bhi	.L34
	ldr	r3, [sp, #4]
	cmp	r3, #300
	ldr	r3, [sp, #4]
	ite	cc
	rsbcc	r3, r3, #300
	subcs	r3, r3, #300
	cmp	r3, #149
	bhi	.L34
	movs	r1, #1
	b	.L58
	.size	subghz_protocol_decoder_treadmill37_feed, .-subghz_protocol_decoder_treadmill37_feed
	.section	.rodata.subghz_protocol_decoder_treadmill37_get_string.str1.1,"aMS",%progbits,1
.LC0:
	.ascii	"%s %db\015\012Key: 0x%08llX\015\012Yek: 0x%08llX\015"
	.ascii	"\012Serial: 0x%06lX\015\012Btn: %04lX\000"
	.section	.text.subghz_protocol_decoder_treadmill37_get_string,"ax",%progbits
	.align	1
	.global	subghz_protocol_decoder_treadmill37_get_string
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_decoder_treadmill37_get_string, %function
subghz_protocol_decoder_treadmill37_get_string:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, lr}
	mov	r4, r0
	mov	r5, r1
	ldrd	r0, r1, [r0, #48]
	lsrs	r3, r0, #17
	orr	r3, r3, r1, lsl #15
	str	r3, [r4, #64]
	ubfx	r3, r0, #1, #16
	sub	sp, sp, #28
	ldrb	r2, [r4, #68]	@ zero_extendqisi2
	str	r3, [r4, #72]
	bl	subghz_protocol_blocks_reverse_key
	ldr	r3, [r4, #72]
	str	r3, [sp, #20]
	uxtb	r1, r1
	ldr	r3, [r4, #64]
	str	r3, [sp, #16]
	strd	r0, r1, [sp, #8]
	ldr	r2, [r4, #48]
	ldrb	r3, [r4, #52]	@ zero_extendqisi2
	ldr	r1, .L64
	strd	r2, r3, [sp]
	mov	r0, r5
	ldrh	r3, [r4, #68]
	ldr	r2, [r4, #40]
	bl	furi_string_cat_printf
	add	sp, sp, #28
	@ sp needed
	pop	{r4, r5, pc}
.L65:
	.align	2
.L64:
	.word	.LC0
	.size	subghz_protocol_decoder_treadmill37_get_string, .-subghz_protocol_decoder_treadmill37_get_string
	.global	subghz_protocol_treadmill37
	.section	.rodata.str1.1,"aMS",%progbits,1
.LC1:
	.ascii	"Treadmill37\000"
	.section	.rodata.subghz_protocol_treadmill37,"a"
	.align	2
	.type	subghz_protocol_treadmill37, %object
	.size	subghz_protocol_treadmill37, 20
subghz_protocol_treadmill37:
	.word	.LC1
	.byte	1
	.space	1
	.short	938
	.word	subghz_protocol_treadmill37_encoder
	.word	subghz_protocol_treadmill37_decoder
	.space	4
	.global	subghz_protocol_treadmill37_encoder
	.section	.rodata.subghz_protocol_treadmill37_encoder,"a"
	.align	2
	.type	subghz_protocol_treadmill37_encoder, %object
	.size	subghz_protocol_treadmill37_encoder, 20
subghz_protocol_treadmill37_encoder:
	.word	subghz_protocol_encoder_treadmill37_alloc
	.word	subghz_protocol_encoder_treadmill37_free
	.word	subghz_protocol_encoder_treadmill37_deserialize
	.word	subghz_protocol_encoder_treadmill37_stop
	.word	subghz_protocol_encoder_treadmill37_yield
	.global	subghz_protocol_treadmill37_decoder
	.section	.rodata.subghz_protocol_treadmill37_decoder,"a"
	.align	2
	.type	subghz_protocol_treadmill37_decoder, %object
	.size	subghz_protocol_treadmill37_decoder, 40
subghz_protocol_treadmill37_decoder:
	.word	subghz_protocol_decoder_treadmill37_alloc
	.word	subghz_protocol_decoder_treadmill37_free
	.word	subghz_protocol_decoder_treadmill37_feed
	.word	subghz_protocol_decoder_treadmill37_reset
	.word	0
	.word	subghz_protocol_decoder_treadmill37_get_string
	.word	subghz_protocol_decoder_treadmill37_serialize
	.word	subghz_protocol_decoder_treadmill37_deserialize
	.word	subghz_protocol_decoder_treadmill37_get_hash_data
	.word	0
	.section	.rodata.subghz_protocol_treadmill37_pwm,"a"
	.align	1
	.type	subghz_protocol_treadmill37_pwm, %object
	.size	subghz_protocol_treadmill37_pwm, 26
subghz_protocol_treadmill37_pwm:
	.short	300
	.short	900
	.short	900
	.short	300
	.byte	1
	.space	1
	.byte	37
	.space	3
	.short	6000
	.short	6000
	.space	8
