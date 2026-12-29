@ Main firmware build of lib/subghz/protocols/nord_ice.c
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
	.file	"nord_ice.c"
	.text
	.section	.text.subghz_protocol_encoder_nord_ice_alloc,"ax",%progbits
	.align	1
	.global	subghz_protocol_encoder_nord_ice_alloc
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_encoder_nord_ice_alloc, %function
subghz_protocol_encoder_nord_ice_alloc:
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
	.word	subghz_protocol_nord_ice
	.size	subghz_protocol_encoder_nord_ice_alloc, .-subghz_protocol_encoder_nord_ice_alloc
	.section	.text.subghz_protocol_encoder_nord_ice_deserialize,"ax",%progbits
	.align	1
	.global	subghz_protocol_encoder_nord_ice_deserialize
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_encoder_nord_ice_deserialize, %function
subghz_protocol_encoder_nord_ice_deserialize:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	ldr	r2, .L20
	b	subghz_block_encoder_deserialize_pwm
.L21:
	.align	2
.L20:
	.word	subghz_protocol_nord_ice_pwm
	.size	subghz_protocol_encoder_nord_ice_deserialize, .-subghz_protocol_encoder_nord_ice_deserialize
	.section	.text.subghz_protocol_decoder_nord_ice_alloc,"ax",%progbits
	.align	1
	.global	subghz_protocol_decoder_nord_ice_alloc
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_decoder_nord_ice_alloc, %function
subghz_protocol_decoder_nord_ice_alloc:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	ldr	r0, .L23
	movs	r1, #88
	b	subghz_block_decoder_alloc
.L24:
	.align	2
.L23:
	.word	subghz_protocol_nord_ice
	.size	subghz_protocol_decoder_nord_ice_alloc, .-subghz_protocol_decoder_nord_ice_alloc
	.section	.text.subghz_protocol_decoder_nord_ice_feed,"ax",%progbits
	.align	1
	.global	subghz_protocol_decoder_nord_ice_feed
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_decoder_nord_ice_feed, %function
subghz_protocol_decoder_nord_ice_feed:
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
	movw	r3, #7499
	cmp	r2, r3
	ldr	r3, [sp, #4]
	itete	ls
	rsbls	r3, r3, #7488
	subhi	r3, r3, #7488
	addls	r3, r3, #12
	subhi	r3, r3, #12
	movw	r2, #1649
	cmp	r3, r2
	bhi	.L25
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
	movw	r3, #7499
	cmp	r2, r3
	ldr	r3, [sp, #4]
	itete	ls
	rsbls	r3, r3, #7488
	subhi	r3, r3, #7488
	addls	r3, r3, #12
	subhi	r3, r3, #12
	movw	r2, #1649
	cmp	r3, r2
	bhi	.L31
	cmp	r1, #149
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
	cmp	r3, #149
	bhi	.L47
	movs	r1, #1
	add	r0, r4, #16
	bl	subghz_protocol_blocks_add_bit
.L47:
	ldrb	r3, [r4, #32]	@ zero_extendqisi2
	cmp	r3, #33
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
	cmp	r2, #800
	ldr	r2, [sp, #4]
	ite	cc
	rsbcc	r2, r2, #800
	subcs	r2, r2, #800
	cmp	r2, #149
	bhi	.L35
	movs	r1, #0
.L58:
	add	r0, r4, #16
	bl	subghz_protocol_blocks_add_bit
	b	.L59
.L35:
	cmp	r3, #800
	ite	cc
	rsbcc	r3, r3, #800
	subcs	r3, r3, #800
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
	.size	subghz_protocol_decoder_nord_ice_feed, .-subghz_protocol_decoder_nord_ice_feed
	.section	.text.subghz_protocol_decoder_nord_ice_deserialize,"ax",%progbits
	.align	1
	.global	subghz_protocol_decoder_nord_ice_deserialize
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_decoder_nord_ice_deserialize, %function
subghz_protocol_decoder_nord_ice_deserialize:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	movs	r2, #33
	adds	r0, r0, #40
	b	subghz_block_generic_deserialize_check_count_bit
	.size	subghz_protocol_decoder_nord_ice_deserialize, .-subghz_protocol_decoder_nord_ice_deserialize
	.section	.rodata.subghz_protocol_decoder_nord_ice_get_string.str1.1,"aMS",%progbits,1
.LC0:
	.ascii	"%s %db\015\012Key: 0x%08llX\015\012Yek: 0x%08llX\015"
	.ascii	"\012Serial: 0x%07lX\015\012Btn: %02X\000"
	.section	.text.subghz_protocol_decoder_nord_ice_get_string,"ax",%progbits
	.align	1
	.global	subghz_protocol_decoder_nord_ice_get_string
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_decoder_nord_ice_get_string, %function
subghz_protocol_decoder_nord_ice_get_string:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, lr}
	mov	r4, r0
	mov	r5, r1
	ldrd	r0, r1, [r0, #48]
	lsrs	r2, r0, #15
	orr	r2, r2, r1, lsl #17
	ubfx	r3, r0, #0, #9
	orr	r3, r3, r2, lsl #9
	str	r3, [r4, #64]
	ubfx	r3, r0, #9, #6
	sub	sp, sp, #28
	ldrb	r2, [r4, #68]	@ zero_extendqisi2
	strb	r3, [r4, #70]
	bl	subghz_protocol_blocks_reverse_key
	ldrb	r3, [r4, #70]	@ zero_extendqisi2
	str	r3, [sp, #20]
	and	r1, r1, #15
	ldr	r3, [r4, #64]
	str	r3, [sp, #16]
	strd	r0, r1, [sp, #8]
	ldrd	r2, r3, [r4, #48]
	and	r3, r3, #15
	strd	r2, r3, [sp]
	ldr	r1, .L64
	ldrh	r3, [r4, #68]
	ldr	r2, [r4, #40]
	mov	r0, r5
	bl	furi_string_cat_printf
	add	sp, sp, #28
	@ sp needed
	pop	{r4, r5, pc}
.L65:
	.align	2
.L64:
	.word	.LC0
	.size	subghz_protocol_decoder_nord_ice_get_string, .-subghz_protocol_decoder_nord_ice_get_string
	.global	subghz_protocol_nord_ice
	.section	.rodata.str1.1,"aMS",%progbits,1
.LC1:
	.ascii	"Nord ICE\000"
	.section	.rodata.subghz_protocol_nord_ice,"a"
	.align	2
	.type	subghz_protocol_nord_ice, %object
	.size	subghz_protocol_nord_ice, 20
subghz_protocol_nord_ice:
	.word	.LC1
	.byte	1
	.space	1
	.short	938
	.word	subghz_protocol_nord_ice_encoder
	.word	subghz_protocol_nord_ice_decoder
	.space	4
	.global	subghz_protocol_nord_ice_encoder
	.section	.rodata.subghz_protocol_nord_ice_encoder,"a"
	.align	2
	.type	subghz_protocol_nord_ice_encoder, %object
	.size	subghz_protocol_nord_ice_encoder, 20
subghz_protocol_nord_ice_encoder:
	.word	subghz_protocol_encoder_nord_ice_alloc
	.word	subghz_protocol_encoder_nord_ice_free
	.word	subghz_protocol_encoder_nord_ice_deserialize
	.word	subghz_protocol_encoder_nord_ice_stop
	.word	subghz_protocol_encoder_nord_ice_yield
	.global	subghz_protocol_nord_ice_decoder
	.section	.rodata.subghz_protocol_nord_ice_decoder,"a"
	.align	2
	.type	subghz_protocol_nord_ice_decoder, %object
	.size	subghz_protocol_nord_ice_decoder, 40
subghz_protocol_nord_ice_decoder:
	.word	subghz_protocol_decoder_nord_ice_alloc
	.word	subghz_protocol_decoder_nord_ice_free
	.word	subghz_protocol_decoder_nord_ice_feed
	.word	subghz_protocol_decoder_nord_ice_reset
	.word	0
	.word	subghz_protocol_decoder_nord_ice_get_string
	.word	subghz_protocol_decoder_nord_ice_serialize
	.word	subghz_protocol_decoder_nord_ice_deserialize
	.word	subghz_protocol_decoder_nord_ice_get_hash_data
	.word	0
	.section	.rodata.subghz_protocol_nord_ice_pwm,"a"
	.align	1
	.type	subghz_protocol_nord_ice_pwm, %object
	.size	subghz_protocol_nord_ice_pwm, 26
subghz_protocol_nord_ice_pwm:
	.short	300
	.short	800
	.short	800
	.short	300
	.byte	1
	.space	1
	.byte	33
	.space	3
	.short	7500
	.short	7500
	.space	8
