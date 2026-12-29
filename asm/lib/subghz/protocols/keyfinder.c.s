@ Main firmware build of lib/subghz/protocols/keyfinder.c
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
	.file	"keyfinder.c"
	.text
	.section	.text.subghz_protocol_encoder_keyfinder_alloc,"ax",%progbits
	.align	1
	.global	subghz_protocol_encoder_keyfinder_alloc
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_encoder_keyfinder_alloc, %function
subghz_protocol_encoder_keyfinder_alloc:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	ldr	r0, .L15
	movs	r3, #5
	movs	r2, #60
	movs	r1, #72
	b	subghz_block_encoder_alloc
.L16:
	.align	2
.L15:
	.word	subghz_protocol_keyfinder
	.size	subghz_protocol_encoder_keyfinder_alloc, .-subghz_protocol_encoder_keyfinder_alloc
	.section	.text.subghz_protocol_decoder_keyfinder_alloc,"ax",%progbits
	.align	1
	.global	subghz_protocol_decoder_keyfinder_alloc
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_decoder_keyfinder_alloc, %function
subghz_protocol_decoder_keyfinder_alloc:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	ldr	r0, .L20
	movs	r1, #96
	b	subghz_block_decoder_alloc
.L21:
	.align	2
.L20:
	.word	subghz_protocol_keyfinder
	.size	subghz_protocol_decoder_keyfinder_alloc, .-subghz_protocol_decoder_keyfinder_alloc
	.section	.text.subghz_protocol_decoder_keyfinder_feed,"ax",%progbits
	.align	1
	.global	subghz_protocol_decoder_keyfinder_feed
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_decoder_keyfinder_feed, %function
subghz_protocol_decoder_keyfinder_feed:
	@ args = 0, pretend = 0, frame = 8
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r4, lr}
	ldr	r3, [r0, #16]
	str	r2, [sp, #4]
	mov	r4, r0
	cmp	r3, #3
	bhi	.L22
	tbb	[pc, r3]
.L25:
	.byte	(.L28-.L25)/2
	.byte	(.L27-.L25)/2
	.byte	(.L26-.L25)/2
	.byte	(.L24-.L25)/2
	.p2align 1
.L28:
	cbnz	r1, .L22
	ldr	r3, [sp, #4]
	cmp	r3, #4000
	ldr	r3, [sp, #4]
	movw	r2, #749
	ite	cc
	rsbcc	r3, r3, #4000
	subcs	r3, r3, #4000
	cmp	r3, r2
	bhi	.L22
	movs	r3, #0
	movs	r2, #0
	strd	r2, [r0, #24]
	movs	r3, #0
	strb	r3, [r0, #32]
.L61:
	movs	r3, #1
	b	.L60
.L27:
	ldrb	r3, [r0, #32]	@ zero_extendqisi2
	cmp	r3, #24
	bne	.L33
	ldr	r3, [sp, #4]
	cbz	r1, .L34
	cmp	r3, #400
	ldr	r3, [sp, #4]
	ite	cc
	rsbcc	r3, r3, #400
	subcs	r3, r3, #400
	cmp	r3, #149
	bhi	.L38
	ldrb	r3, [r0, #88]	@ zero_extendqisi2
	adds	r3, r3, #1
	uxtb	r3, r3
	cmp	r3, #4
	strb	r3, [r0, #88]
	bne	.L22
	movs	r3, #3
	str	r3, [r0, #16]
	movs	r3, #0
	strb	r3, [r0, #88]
.L22:
	add	sp, sp, #8
	@ sp needed
	pop	{r4, pc}
.L34:
	cmp	r3, #400
	ldr	r3, [sp, #4]
	ite	cc
	rsbcc	r3, r3, #400
	subcs	r3, r3, #400
	cmp	r3, #149
	bls	.L22
.L38:
	movs	r3, #0
	movs	r2, #0
	strd	r2, [r4, #24]
	movs	r3, #0
	strb	r3, [r4, #32]
	strb	r3, [r4, #88]
.L60:
	str	r3, [r4, #16]
	b	.L22
.L33:
	cbz	r1, .L42
	ldr	r3, [sp, #4]
	str	r3, [r0, #20]
	movs	r3, #2
	b	.L60
.L26:
	cbnz	r1, .L42
	ldr	r3, [r0, #20]
	cmp	r3, #400
	bcs	.L43
	rsb	r2, r3, #400
	cmp	r2, #149
	bls	.L44
.L42:
	movs	r3, #0
	b	.L60
.L43:
	sub	r2, r3, #400
	cmp	r2, #149
	bhi	.L45
.L44:
	ldr	r2, [sp, #4]
	cmp	r2, #1200
	ldr	r2, [sp, #4]
	ite	cc
	rsbcc	r2, r2, #1200
	subcs	r2, r2, #1200
	cmp	r2, #149
	bhi	.L45
	movs	r1, #1
.L59:
	add	r0, r4, #16
	bl	subghz_protocol_blocks_add_bit
	b	.L61
.L45:
	cmp	r3, #1200
	ite	cc
	rsbcc	r3, r3, #1200
	subcs	r3, r3, #1200
	cmp	r3, #149
	bhi	.L42
	ldr	r3, [sp, #4]
	cmp	r3, #400
	ldr	r3, [sp, #4]
	ite	cc
	rsbcc	r3, r3, #400
	subcs	r3, r3, #400
	cmp	r3, #149
	bhi	.L42
	movs	r1, #0
	b	.L59
.L24:
	ldrb	r3, [r0, #32]	@ zero_extendqisi2
	cmp	r3, #24
	bne	.L38
	ldrd	r0, [r0, #24]
	strh	r3, [r4, #68]	@ movhi
	ldr	r3, [r4, #4]
	strd	r0, [r4, #48]
	cmp	r3, #0
	beq	.L38
	ldr	r1, [r4, #8]
	mov	r0, r4
	blx	r3
	b	.L38
	.size	subghz_protocol_decoder_keyfinder_feed, .-subghz_protocol_decoder_keyfinder_feed
	.section	.text.subghz_protocol_decoder_keyfinder_get_hash_data,"ax",%progbits
	.align	1
	.global	subghz_protocol_decoder_keyfinder_get_hash_data
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_decoder_keyfinder_get_hash_data, %function
subghz_protocol_decoder_keyfinder_get_hash_data:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	ldrb	r1, [r0, #32]	@ zero_extendqisi2
	lsrs	r1, r1, #3
	adds	r1, r1, #1
	adds	r0, r0, #16
	b	subghz_protocol_blocks_get_hash_data
	.size	subghz_protocol_decoder_keyfinder_get_hash_data, .-subghz_protocol_decoder_keyfinder_get_hash_data
	.section	.rodata.subghz_protocol_decoder_keyfinder_get_string.str1.1,"aMS",%progbits,1
.LC0:
	.ascii	"%s %db\015\012Key: 0x%06lX\015\012Yek: 0x%06lX\015\012"
	.ascii	"Serial: 0x%05lX\015\012ID: 0x%0X\000"
	.section	.text.subghz_protocol_decoder_keyfinder_get_string,"ax",%progbits
	.align	1
	.global	subghz_protocol_decoder_keyfinder_get_string
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_decoder_keyfinder_get_string, %function
subghz_protocol_decoder_keyfinder_get_string:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, lr}
	mov	r4, r0
	mov	r5, r1
	ldrd	r0, r1, [r0, #48]
	lsrs	r3, r0, #4
	orr	r3, r3, r1, lsl #28
	str	r3, [r4, #64]
	and	r3, r0, #15
	sub	sp, sp, #20
	ldrb	r2, [r4, #68]	@ zero_extendqisi2
	strb	r3, [r4, #70]
	bl	subghz_protocol_blocks_reverse_key
	ldrb	r3, [r4, #70]	@ zero_extendqisi2
	str	r3, [sp, #12]
	ldr	r3, [r4, #64]
	str	r3, [sp, #8]
	bic	r0, r0, #-16777216
	str	r0, [sp, #4]
	ldr	r3, [r4, #48]
	ldr	r1, .L66
	bic	r3, r3, #-16777216
	str	r3, [sp]
	ldrh	r3, [r4, #68]
	ldr	r2, [r4, #40]
	mov	r0, r5
	bl	furi_string_cat_printf
	add	sp, sp, #20
	@ sp needed
	pop	{r4, r5, pc}
.L67:
	.align	2
.L66:
	.word	.LC0
	.size	subghz_protocol_decoder_keyfinder_get_string, .-subghz_protocol_decoder_keyfinder_get_string
	.section	.text.subghz_protocol_encoder_keyfinder_deserialize,"ax",%progbits
	.align	1
	.global	subghz_protocol_encoder_keyfinder_deserialize
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_encoder_keyfinder_deserialize, %function
subghz_protocol_encoder_keyfinder_deserialize:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r4, r5, r6, lr}
	movs	r2, #24
	mov	r4, r0
	bl	subghz_block_encoder_deserialize
	mov	r5, r0
	cbnz	r0, .L68
	ldrd	r2, r3, [r4, #32]
	lsrs	r1, r2, #4
	orr	r1, r1, r3, lsl #28
	str	r1, [r4, #48]
	movs	r6, #1
	and	r1, r2, #15
	strb	r1, [r4, #54]
	str	r6, [sp, #4]
	ldrb	r1, [r4, #52]	@ zero_extendqisi2
	str	r1, [sp]
	ldr	r0, [r4, #20]
	ldr	r1, .L70
	bl	subghz_block_upload_bits
	mov	r2, #400
	movs	r1, #4
	bl	subghz_block_upload_pairs
	ldr	r3, [r0, #-4]
	mov	r2, #4000
	bfi	r3, r2, #0, #30
	str	r3, [r0, #-4]
	ldr	r3, [r4, #20]
	strb	r6, [r4, #4]
	subs	r3, r0, r3
	asrs	r3, r3, #2
	str	r3, [r4, #16]
.L68:
	mov	r0, r5
	add	sp, sp, #8
	@ sp needed
	pop	{r4, r5, r6, pc}
.L71:
	.align	2
.L70:
	.word	subghz_protocol_keyfinder_bits
	.size	subghz_protocol_encoder_keyfinder_deserialize, .-subghz_protocol_encoder_keyfinder_deserialize
	.section	.rodata.subghz_protocol_keyfinder_bits,"a"
	.align	1
	.type	subghz_protocol_keyfinder_bits, %object
	.size	subghz_protocol_keyfinder_bits, 10
subghz_protocol_keyfinder_bits:
	.short	1200
	.short	400
	.short	400
	.short	1200
	.byte	1
	.space	1
	.global	subghz_protocol_keyfinder
	.section	.rodata.str1.1,"aMS",%progbits,1
.LC1:
	.ascii	"KeyFinder\000"
	.section	.rodata.subghz_protocol_keyfinder,"a"
	.align	2
	.type	subghz_protocol_keyfinder, %object
	.size	subghz_protocol_keyfinder, 20
subghz_protocol_keyfinder:
	.word	.LC1
	.byte	1
	.space	1
	.short	938
	.word	subghz_protocol_keyfinder_encoder
	.word	subghz_protocol_keyfinder_decoder
	.space	4
	.global	subghz_protocol_keyfinder_encoder
	.section	.rodata.subghz_protocol_keyfinder_encoder,"a"
	.align	2
	.type	subghz_protocol_keyfinder_encoder, %object
	.size	subghz_protocol_keyfinder_encoder, 20
subghz_protocol_keyfinder_encoder:
	.word	subghz_protocol_encoder_keyfinder_alloc
	.word	subghz_protocol_encoder_keyfinder_free
	.word	subghz_protocol_encoder_keyfinder_deserialize
	.word	subghz_protocol_encoder_keyfinder_stop
	.word	subghz_protocol_encoder_keyfinder_yield
	.global	subghz_protocol_keyfinder_decoder
	.section	.rodata.subghz_protocol_keyfinder_decoder,"a"
	.align	2
	.type	subghz_protocol_keyfinder_decoder, %object
	.size	subghz_protocol_keyfinder_decoder, 40
subghz_protocol_keyfinder_decoder:
	.word	subghz_protocol_decoder_keyfinder_alloc
	.word	subghz_protocol_decoder_keyfinder_free
	.word	subghz_protocol_decoder_keyfinder_feed
	.word	subghz_protocol_decoder_keyfinder_reset
	.word	subghz_protocol_decoder_keyfinder_get_hash_data
	.word	subghz_protocol_decoder_keyfinder_get_string
	.word	subghz_protocol_decoder_keyfinder_serialize
	.word	subghz_protocol_decoder_keyfinder_deserialize
	.space	8
@ The same code is also used as:
	.global	subghz_protocol_decoder_revers_rb2_get_hash_data
	.thumb_set	subghz_protocol_decoder_revers_rb2_get_hash_data, subghz_protocol_decoder_keyfinder_get_hash_data
	.global	subghz_protocol_decoder_roger_get_hash_data
	.thumb_set	subghz_protocol_decoder_roger_get_hash_data, subghz_protocol_decoder_keyfinder_get_hash_data
