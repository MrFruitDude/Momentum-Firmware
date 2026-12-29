@ Main firmware build of lib/subghz/protocols/legrand.c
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
	.file	"legrand.c"
	.text
	.section	.text.subghz_protocol_decoder_legrand_reset,"ax",%progbits
	.align	1
	.global	subghz_protocol_decoder_legrand_reset
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_decoder_legrand_reset, %function
subghz_protocol_decoder_legrand_reset:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	movs	r3, #0
	str	r3, [r0, #16]
	str	r3, [r0, #92]
	bx	lr
	.size	subghz_protocol_decoder_legrand_reset, .-subghz_protocol_decoder_legrand_reset
	.section	.text.subghz_protocol_encoder_legrand_alloc,"ax",%progbits
	.align	1
	.global	subghz_protocol_encoder_legrand_alloc
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_encoder_legrand_alloc, %function
subghz_protocol_encoder_legrand_alloc:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	ldr	r0, .L15
	movs	r3, #3
	movs	r2, #37
	movs	r1, #80
	b	subghz_block_encoder_alloc
.L16:
	.align	2
.L15:
	.word	subghz_protocol_legrand
	.size	subghz_protocol_encoder_legrand_alloc, .-subghz_protocol_encoder_legrand_alloc
	.section	.text.subghz_protocol_decoder_legrand_deserialize,"ax",%progbits
	.align	1
	.global	subghz_protocol_decoder_legrand_deserialize
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_decoder_legrand_deserialize, %function
subghz_protocol_decoder_legrand_deserialize:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, lr}
	movs	r2, #18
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
	.size	subghz_protocol_decoder_legrand_deserialize, .-subghz_protocol_decoder_legrand_deserialize
	.section	.text.subghz_protocol_decoder_legrand_alloc,"ax",%progbits
	.align	1
	.global	subghz_protocol_decoder_legrand_alloc
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_decoder_legrand_alloc, %function
subghz_protocol_decoder_legrand_alloc:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	ldr	r0, .L22
	movs	r1, #96
	b	subghz_block_decoder_alloc
.L23:
	.align	2
.L22:
	.word	subghz_protocol_legrand
	.size	subghz_protocol_decoder_legrand_alloc, .-subghz_protocol_decoder_legrand_alloc
	.section	.text.subghz_protocol_decoder_legrand_feed,"ax",%progbits
	.align	1
	.global	subghz_protocol_decoder_legrand_feed
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_decoder_legrand_feed, %function
subghz_protocol_decoder_legrand_feed:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, lr}
	ldr	r3, [r0, #16]
	mov	r5, r0
	mov	r4, r2
	cmp	r3, #3
	bhi	.L24
	tbb	[pc, r3]
.L27:
	.byte	(.L30-.L27)/2
	.byte	(.L29-.L27)/2
	.byte	(.L28-.L27)/2
	.byte	(.L26-.L27)/2
	.p2align 1
.L30:
	cbnz	r1, .L24
	movw	r3, #5999
	cmp	r4, r3
	itete	ls
	rsbls	r4, r4, #5984
	subhi	r4, r4, #5984
	addls	r4, r4, #16
	subhi	r4, r4, #16
	cmp	r4, #1200
	bcs	.L24
	movs	r3, #1
	str	r3, [r0, #16]
	movs	r2, #0
	movs	r3, #0
	strd	r2, [r0, #24]
	movs	r3, #0
	strb	r3, [r0, #32]
	str	r3, [r0, #88]
.L24:
	pop	{r3, r4, r5, pc}
.L29:
	cmp	r1, #0
	beq	.L41
	cmp	r4, #374
	bhi	.L34
	rsb	r3, r4, #374
	adds	r3, r3, #1
	cmp	r3, #149
	bhi	.L36
.L35:
	movs	r1, #0
	add	r0, r5, #16
	bl	subghz_protocol_blocks_add_bit
	ldr	r3, [r5, #88]
	add	r3, r3, r4, lsl #2
	str	r3, [r5, #88]
.L38:
	rsb	r3, r4, #1120
	adds	r3, r3, #5
.L40:
	cmp	r3, #450
	bcs	.L36
	movs	r1, #1
	add	r0, r5, #16
	bl	subghz_protocol_blocks_add_bit
	ldr	r3, [r5, #88]
	movs	r2, #3
	udiv	r2, r4, r2
	add	r3, r3, r2, lsl #2
	str	r3, [r5, #88]
.L36:
	ldrb	r3, [r5, #32]	@ zero_extendqisi2
	cmp	r3, #0
	beq	.L41
.L58:
	movs	r3, #2
.L84:
	str	r3, [r5, #16]
	b	.L24
.L34:
	mvn	r1, #374
	adds	r3, r4, r1
	cmp	r3, #149
	bls	.L35
	movw	r3, #1124
	cmp	r4, r3
	bls	.L38
	subw	r3, r4, #1125
	b	.L40
.L28:
	cmp	r1, #0
	bne	.L41
	ldr	r3, [r0, #88]
	str	r4, [r0, #20]
	add	r3, r3, r4
	str	r3, [r0, #88]
	movs	r3, #3
	b	.L84
.L26:
	cmp	r1, #0
	beq	.L41
	ldr	r3, [r0, #20]
	movw	r2, #1124
	cmp	r3, r2
	bhi	.L42
	rsb	r1, r3, #1120
	adds	r1, r1, #5
	cmp	r1, #450
	bcc	.L43
	cmp	r3, #374
	bhi	.L46
	rsb	r3, r3, #374
	adds	r3, r3, #1
.L86:
	cmp	r3, #149
	bhi	.L41
	cmp	r4, r2
.L77:
	bhi	.L47
	rsb	r3, r4, #1120
	adds	r3, r3, #5
.L79:
	cmp	r3, #450
	bcs	.L41
.L49:
	movs	r1, #1
	add	r0, r5, #16
	bl	subghz_protocol_blocks_add_bit
.L48:
	ldr	r3, [r5, #88]
	add	r4, r4, r3
	ldrb	r3, [r5, #32]	@ zero_extendqisi2
	str	r4, [r5, #88]
	cmp	r3, #17
	bls	.L58
	ldr	r0, [r5, #92]
	ldrd	r1, r2, [r5, #24]
	cbz	r0, .L60
	cmp	r2, #0
	it	eq
	cmpeq	r0, r1
	bne	.L60
	lsls	r0, r3, #2
	strh	r3, [r5, #68]	@ movhi
	ldr	r3, [r5, #4]
	udiv	r4, r4, r0
	strd	r1, r2, [r5, #48]
	str	r4, [r5, #88]
	cbz	r3, .L60
	ldr	r1, [r5, #8]
	mov	r0, r5
	blx	r3
.L60:
	ldr	r3, [r5, #24]
	str	r3, [r5, #92]
	b	.L41
.L42:
	subw	r2, r3, #1125
	cmp	r2, #450
	bcc	.L43
.L41:
	movs	r3, #0
	b	.L84
.L47:
	subw	r3, r4, #1125
	b	.L79
.L43:
	cmp	r4, #374
	itete	ls
	rsbls	r2, r4, #374
	mvnhi	r2, #374
	addls	r2, r2, #1
	addhi	r2, r4, r2
	cmp	r2, #149
	bls	.L51
	mvn	ip, #374
	add	r3, r3, ip
	cmp	r3, #149
	bhi	.L41
	movw	r3, #1124
	cmp	r4, r3
	b	.L77
.L51:
	movs	r1, #0
	add	r0, r5, #16
	bl	subghz_protocol_blocks_add_bit
	ldr	r3, [r5, #20]
	cmp	r3, #374
	bhi	.L55
	rsb	r3, r3, #374
	adds	r3, r3, #1
.L89:
	cmp	r3, #149
	bhi	.L48
	movw	r3, #1124
	cmp	r4, r3
	itte	ls
	rsbls	r3, r4, #1120
	addls	r3, r3, #5
	subwhi	r3, r4, #1125
	cmp	r3, #450
	bcs	.L48
	b	.L49
.L55:
	mvn	r0, #374
	add	r3, r3, r0
	b	.L89
.L46:
	mvn	r1, #374
	add	r3, r3, r1
	b	.L86
	.size	subghz_protocol_decoder_legrand_feed, .-subghz_protocol_decoder_legrand_feed
	.section	.rodata.subghz_protocol_decoder_legrand_get_string.str1.1,"aMS",%progbits,1
.LC0:
	.ascii	"%s %dbit\015\012Key:0x%05lX\015\012Te:%luus\015\012"
	.ascii	"\000"
	.section	.text.subghz_protocol_decoder_legrand_get_string,"ax",%progbits
	.align	1
	.global	subghz_protocol_decoder_legrand_get_string
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_decoder_legrand_get_string, %function
subghz_protocol_decoder_legrand_get_string:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r2, lr}
	mov	r2, r0
	mov	r0, r1
	ldr	r3, [r2, #88]
	str	r3, [sp, #4]
	ldr	r3, [r2, #48]
	ldr	r1, .L93
	bic	r3, r3, #-16777216
	str	r3, [sp]
	ldrh	r3, [r2, #68]
	ldr	r2, [r2, #40]
	bl	furi_string_cat_printf
	add	sp, sp, #12
	@ sp needed
	ldr	pc, [sp], #4
.L94:
	.align	2
.L93:
	.word	.LC0
	.size	subghz_protocol_decoder_legrand_get_string, .-subghz_protocol_decoder_legrand_get_string
	.section	.text.subghz_protocol_encoder_legrand_deserialize,"ax",%progbits
	.align	1
	.global	subghz_protocol_encoder_legrand_deserialize
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_encoder_legrand_deserialize, %function
subghz_protocol_encoder_legrand_deserialize:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r4, r5, r6, lr}
	movs	r2, #18
	mov	r4, r0
	adds	r0, r0, #24
	mov	r6, r1
	bl	subghz_block_generic_deserialize_check_count_bit
	mov	r5, r0
	cbnz	r0, .L95
	add	r1, r4, #72
	mov	r0, r6
	bl	subghz_block_read_te
	mov	r5, r0
	cbnz	r0, .L95
	mov	r1, r6
	mov	r0, r4
	bl	subghz_block_encoder_read_repeat
	ldr	r2, [r4, #72]
	ldr	r0, [r4, #20]
	ldr	r1, .L97
	lsls	r3, r2, #4
	bic	r3, r3, #-1073741824
	orr	r3, r3, #1073741824
	str	r3, [r0], #4
	str	r2, [sp, #4]
	ldrb	r3, [r4, #52]	@ zero_extendqisi2
	str	r3, [sp]
	ldrd	r2, [r4, #32]
	bl	subghz_block_upload_bits
	movs	r3, #1
	strb	r3, [r4, #4]
.L95:
	mov	r0, r5
	add	sp, sp, #8
	@ sp needed
	pop	{r4, r5, r6, pc}
.L98:
	.align	2
.L97:
	.word	subghz_protocol_legrand_bits
	.size	subghz_protocol_encoder_legrand_deserialize, .-subghz_protocol_encoder_legrand_deserialize
	.section	.rodata.subghz_protocol_decoder_legrand_serialize.str1.1,"aMS",%progbits,1
.LC1:
	.ascii	"TE\000"
@ Furi log format
.LC2:
	.ascii	"Unable to add TE\000"
.LC3:
	.ascii	"SubGhzProtocolLegrand\000"
	.section	.text.subghz_protocol_decoder_legrand_serialize,"ax",%progbits
	.align	1
	.global	subghz_protocol_decoder_legrand_serialize
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_decoder_legrand_serialize, %function
subghz_protocol_decoder_legrand_serialize:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, lr}
	mov	r5, r0
	adds	r0, r0, #40
	mov	r6, r1
	bl	subghz_block_generic_serialize
	mov	r4, r0
	cbnz	r0, .L99
	ldr	r1, .L101
	movs	r3, #1
	add	r2, r5, #88
	mov	r0, r6
	bl	flipper_format_write_uint32
	cbnz	r0, .L99
	ldr	r2, .L101+4
	ldr	r1, .L101+8
	movs	r0, #2
	bl	furi_log_print_format
	mvn	r4, #8
.L99:
	mov	r0, r4
	pop	{r4, r5, r6, pc}
.L102:
	.align	2
.L101:
	.word	.LC1
	.word	.LC2
	.word	.LC3
	.size	subghz_protocol_decoder_legrand_serialize, .-subghz_protocol_decoder_legrand_serialize
	.section	.rodata.subghz_protocol_legrand_bits,"a"
	.align	1
	.type	subghz_protocol_legrand_bits, %object
	.size	subghz_protocol_legrand_bits, 10
subghz_protocol_legrand_bits:
	.short	3
	.short	1
	.short	1
	.short	3
	.space	2
	.global	subghz_protocol_legrand
	.section	.rodata.str1.1,"aMS",%progbits,1
.LC4:
	.ascii	"Legrand\000"
	.section	.rodata.subghz_protocol_legrand,"a"
	.align	2
	.type	subghz_protocol_legrand, %object
	.size	subghz_protocol_legrand, 20
subghz_protocol_legrand:
	.word	.LC4
	.byte	1
	.space	1
	.short	938
	.word	subghz_protocol_legrand_encoder
	.word	subghz_protocol_legrand_decoder
	.byte	4
	.space	3
	.global	subghz_protocol_legrand_encoder
	.section	.rodata.subghz_protocol_legrand_encoder,"a"
	.align	2
	.type	subghz_protocol_legrand_encoder, %object
	.size	subghz_protocol_legrand_encoder, 20
subghz_protocol_legrand_encoder:
	.word	subghz_protocol_encoder_legrand_alloc
	.word	subghz_protocol_encoder_legrand_free
	.word	subghz_protocol_encoder_legrand_deserialize
	.word	subghz_protocol_encoder_legrand_stop
	.word	subghz_protocol_encoder_legrand_yield
	.global	subghz_protocol_legrand_decoder
	.section	.rodata.subghz_protocol_legrand_decoder,"a"
	.align	2
	.type	subghz_protocol_legrand_decoder, %object
	.size	subghz_protocol_legrand_decoder, 40
subghz_protocol_legrand_decoder:
	.word	subghz_protocol_decoder_legrand_alloc
	.word	subghz_protocol_decoder_legrand_free
	.word	subghz_protocol_decoder_legrand_feed
	.word	subghz_protocol_decoder_legrand_reset
	.word	0
	.word	subghz_protocol_decoder_legrand_get_string
	.word	subghz_protocol_decoder_legrand_serialize
	.word	subghz_protocol_decoder_legrand_deserialize
	.word	subghz_protocol_decoder_legrand_get_hash_data
	.word	0
@ The same code is also used as:
	.global	subghz_protocol_decoder_princeton_reset
	.thumb_set	subghz_protocol_decoder_princeton_reset, subghz_protocol_decoder_legrand_reset
	.global	subghz_protocol_decoder_smc5326_reset
	.thumb_set	subghz_protocol_decoder_smc5326_reset, subghz_protocol_decoder_legrand_reset
