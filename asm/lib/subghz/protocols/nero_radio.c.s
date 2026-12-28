@ Main firmware build of lib/subghz/protocols/nero_radio.c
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
	.file	"nero_radio.c"
	.text
	.section	.text.subghz_protocol_encoder_nero_radio_stop,"ax",%progbits
	.align	1
	.global	subghz_protocol_encoder_nero_radio_stop
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_encoder_nero_radio_stop, %function
subghz_protocol_encoder_nero_radio_stop:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	movs	r3, #0
	strb	r3, [r0, #4]
	bx	lr
	.size	subghz_protocol_encoder_nero_radio_stop, .-subghz_protocol_encoder_nero_radio_stop
	.section	.text.subghz_protocol_encoder_nero_radio_yield,"ax",%progbits
	.align	1
	.global	subghz_protocol_encoder_nero_radio_yield
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_encoder_nero_radio_yield, %function
subghz_protocol_encoder_nero_radio_yield:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	ldr	r1, [r0, #8]
	push	{r4, lr}
	cbz	r1, .L3
	ldrb	r3, [r0, #4]	@ zero_extendqisi2
	cbnz	r3, .L4
.L3:
	movs	r3, #0
	strb	r3, [r0, #4]
	mov	r0, r3
	bfi	r0, r3, #30, #2
.L5:
	pop	{r4, pc}
.L4:
	ldr	r2, [r0, #12]
	ldr	r3, [r0, #20]
	ldr	r4, [r0, #16]
	ldr	r3, [r3, r2, lsl #2]
	adds	r2, r2, #1
	cmp	r2, r4
	str	r2, [r0, #12]
	bne	.L6
	ldr	r2, .L11
	ldrb	r2, [r2, #16]	@ zero_extendqisi2
	cbnz	r2, .L7
	subs	r1, r1, #1
	str	r1, [r0, #8]
.L7:
	movs	r2, #0
	str	r2, [r0, #12]
.L6:
	mov	r0, r3
	b	.L5
.L12:
	.align	2
.L11:
	.word	subghz_block_generic_global
	.size	subghz_protocol_encoder_nero_radio_yield, .-subghz_protocol_encoder_nero_radio_yield
	.section	.text.subghz_protocol_decoder_nero_radio_reset,"ax",%progbits
	.align	1
	.global	subghz_protocol_decoder_nero_radio_reset
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_decoder_nero_radio_reset, %function
subghz_protocol_decoder_nero_radio_reset:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	movs	r3, #0
	str	r3, [r0, #16]
	bx	lr
	.size	subghz_protocol_decoder_nero_radio_reset, .-subghz_protocol_decoder_nero_radio_reset
	.section	.rodata.subghz_protocol_encoder_nero_radio_alloc.str1.1,"aMS",%progbits,1
.LC0:
	.ascii	"Nero Radio\000"
	.section	.text.subghz_protocol_encoder_nero_radio_alloc,"ax",%progbits
	.align	1
	.global	subghz_protocol_encoder_nero_radio_alloc
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_encoder_nero_radio_alloc, %function
subghz_protocol_encoder_nero_radio_alloc:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	movs	r0, #72
	bl	malloc
	ldr	r3, .L15
	str	r3, [r0]
	ldr	r3, .L15+4
	str	r3, [r0, #24]
	movs	r3, #3
	str	r3, [r0, #8]
	mov	r3, #256
	mov	r4, r0
	str	r3, [r0, #16]
	mov	r0, #1024
	bl	malloc
	movs	r3, #0
	str	r0, [r4, #20]
	strb	r3, [r4, #4]
	mov	r0, r4
	pop	{r4, pc}
.L16:
	.align	2
.L15:
	.word	subghz_protocol_nero_radio
	.word	.LC0
	.size	subghz_protocol_encoder_nero_radio_alloc, .-subghz_protocol_encoder_nero_radio_alloc
	.section	.text.subghz_protocol_decoder_nero_radio_alloc,"ax",%progbits
	.align	1
	.global	subghz_protocol_decoder_nero_radio_alloc
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_decoder_nero_radio_alloc, %function
subghz_protocol_decoder_nero_radio_alloc:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, lr}
	movs	r0, #96
	bl	malloc
	ldr	r2, .L18
	str	r2, [r0]
	ldr	r2, .L18+4
	str	r2, [r0, #40]
	pop	{r3, pc}
.L19:
	.align	2
.L18:
	.word	subghz_protocol_nero_radio
	.word	.LC0
	.size	subghz_protocol_decoder_nero_radio_alloc, .-subghz_protocol_decoder_nero_radio_alloc
	.section	.text.subghz_protocol_encoder_nero_radio_free,"ax",%progbits
	.align	1
	.global	subghz_protocol_encoder_nero_radio_free
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_encoder_nero_radio_free, %function
subghz_protocol_encoder_nero_radio_free:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	mov	r4, r0
	ldr	r0, [r0, #20]
	bl	free
	mov	r0, r4
	pop	{r4, lr}
	b	free
	.size	subghz_protocol_encoder_nero_radio_free, .-subghz_protocol_encoder_nero_radio_free
	.section	.text.subghz_protocol_decoder_nero_radio_free,"ax",%progbits
	.align	1
	.global	subghz_protocol_decoder_nero_radio_free
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_decoder_nero_radio_free, %function
subghz_protocol_decoder_nero_radio_free:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	b	free
	.size	subghz_protocol_decoder_nero_radio_free, .-subghz_protocol_decoder_nero_radio_free
	.section	.text.subghz_protocol_decoder_nero_radio_deserialize,"ax",%progbits
	.align	1
	.global	subghz_protocol_decoder_nero_radio_deserialize
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_decoder_nero_radio_deserialize, %function
subghz_protocol_decoder_nero_radio_deserialize:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	movs	r2, #56
	mov	r4, r0
	adds	r0, r0, #40
	bl	subghz_block_generic_deserialize_check_count_bit
	cmn	r0, #11
	bne	.L22
	ldrh	r3, [r4, #68]
	cmp	r3, #57
	it	eq
	moveq	r0, #0
.L22:
	pop	{r4, pc}
	.size	subghz_protocol_decoder_nero_radio_deserialize, .-subghz_protocol_decoder_nero_radio_deserialize
	.section	.text.subghz_protocol_decoder_nero_radio_feed,"ax",%progbits
	.align	1
	.global	subghz_protocol_decoder_nero_radio_feed
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_decoder_nero_radio_feed, %function
subghz_protocol_decoder_nero_radio_feed:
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
	cbz	r1, .L25
	cmp	r2, #199
	ite	ls
	rsbls	r3, r2, #200
	subhi	r3, r2, #200
	cmp	r3, #79
	bhi	.L25
	movs	r3, #1
	strd	r3, r2, [r4, #16]
	movs	r3, #0
.L84:
	strh	r3, [r4, #88]	@ movhi
	b	.L25
.L30:
	cbz	r1, .L34
	cmp	r2, #199
	bhi	.L35
	rsb	r3, r2, #200
.L39:
	cmp	r3, #79
	bhi	.L37
.L36:
	str	r2, [r4, #20]
.L25:
	pop	{r4, pc}
.L35:
	sub	r3, r2, #200
	cmp	r3, #79
	bls	.L36
	cmp	r2, #800
	ite	cc
	rsbcc	r3, r2, #800
	subcs	r3, r2, #800
	b	.L39
.L34:
	cmp	r2, #199
	ite	ls
	rsbls	r2, r2, #200
	subhi	r2, r2, #200
	cmp	r2, #79
	bhi	.L37
	ldr	r3, [r4, #20]
	cmp	r3, #199
	bhi	.L42
	rsb	r3, r3, #200
	cmp	r3, #79
	bls	.L43
.L37:
	movs	r3, #0
.L83:
	str	r3, [r4, #16]
	b	.L25
.L42:
	sub	r2, r3, #200
	cmp	r2, #79
	bhi	.L44
.L43:
	ldrh	r3, [r4, #88]
	adds	r3, r3, #1
	b	.L84
.L44:
	cmp	r3, #800
	ite	cc
	rsbcc	r3, r3, #800
	subcs	r3, r3, #800
	cmp	r3, #79
	bhi	.L37
	ldrh	r3, [r4, #88]
	cmp	r3, #40
	bls	.L37
	movs	r3, #2
	str	r3, [r4, #16]
	movs	r2, #0
	movs	r3, #0
	strd	r2, [r4, #24]
	movs	r3, #0
	strb	r3, [r4, #32]
	b	.L25
.L29:
	cmp	r1, #0
	beq	.L37
	str	r2, [r4, #20]
	movs	r3, #3
	b	.L83
.L27:
	cmp	r1, #0
	bne	.L37
	movw	r1, #1249
	cmp	r2, r1
	ldr	r3, [r4, #20]
	bls	.L47
	cmp	r3, #199
	bhi	.L48
	rsb	r3, r3, #200
	cmp	r3, #79
	bhi	.L50
.L49:
	movs	r1, #0
.L77:
	add	r0, r4, #16
	bl	subghz_protocol_blocks_add_bit
.L50:
	movs	r3, #0
	str	r3, [r4, #16]
	ldrb	r3, [r4, #32]	@ zero_extendqisi2
	sub	r2, r3, #56
	cmp	r2, #1
	bhi	.L55
	ldrd	r0, [r4, #24]
	strh	r3, [r4, #68]	@ movhi
	ldr	r3, [r4, #4]
	strd	r0, [r4, #48]
	cbz	r3, .L55
	ldr	r1, [r4, #8]
	mov	r0, r4
	blx	r3
.L55:
	movs	r3, #0
	movs	r2, #0
	strd	r2, [r4, #24]
	movs	r3, #0
	strb	r3, [r4, #32]
	b	.L83
.L48:
	sub	r2, r3, #200
	cmp	r2, #79
	bls	.L49
	cmp	r3, #400
	ite	cc
	rsbcc	r3, r3, #400
	subcs	r3, r3, #400
	cmp	r3, #79
	bhi	.L50
	movs	r1, #1
	b	.L77
.L47:
	cmp	r3, #199
	bhi	.L57
	rsb	r3, r3, #200
	cmp	r3, #79
	bhi	.L37
.L58:
	cmp	r2, #400
	ite	cc
	rsbcc	r2, r2, #400
	subcs	r2, r2, #400
	cmp	r2, #79
	bhi	.L37
	movs	r1, #0
.L82:
	add	r0, r4, #16
	bl	subghz_protocol_blocks_add_bit
	movs	r3, #2
	b	.L83
.L57:
	sub	r1, r3, #200
	cmp	r1, #79
	bls	.L58
	cmp	r3, #400
	ite	cc
	rsbcc	r3, r3, #400
	subcs	r3, r3, #400
	cmp	r3, #79
	bhi	.L37
	cmp	r2, #199
	ite	ls
	rsbls	r2, r2, #200
	subhi	r2, r2, #200
	cmp	r2, #79
	bhi	.L37
	movs	r1, #1
	b	.L82
	.size	subghz_protocol_decoder_nero_radio_feed, .-subghz_protocol_decoder_nero_radio_feed
	.section	.text.subghz_protocol_decoder_nero_radio_get_hash_data,"ax",%progbits
	.align	1
	.global	subghz_protocol_decoder_nero_radio_get_hash_data
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_decoder_nero_radio_get_hash_data, %function
subghz_protocol_decoder_nero_radio_get_hash_data:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	ldrb	r1, [r0, #32]	@ zero_extendqisi2
	lsrs	r1, r1, #3
	adds	r1, r1, #1
	adds	r0, r0, #16
	b	subghz_protocol_blocks_get_hash_data_long
	.size	subghz_protocol_decoder_nero_radio_get_hash_data, .-subghz_protocol_decoder_nero_radio_get_hash_data
	.section	.text.subghz_protocol_decoder_nero_radio_serialize,"ax",%progbits
	.align	1
	.global	subghz_protocol_decoder_nero_radio_serialize
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_decoder_nero_radio_serialize, %function
subghz_protocol_decoder_nero_radio_serialize:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	adds	r0, r0, #40
	b	subghz_block_generic_serialize
	.size	subghz_protocol_decoder_nero_radio_serialize, .-subghz_protocol_decoder_nero_radio_serialize
	.section	.rodata.subghz_protocol_decoder_nero_radio_get_string.str1.1,"aMS",%progbits,1
.LC1:
	.ascii	"%s %dbit\015\012Key:0x%lX%08lX\015\012Yek:0x%lX%08l"
	.ascii	"X\015\012Sn: 0x%llX \015\012CRC?: 0x%02X\015\012Btn"
	.ascii	": %X\015\012\000"
	.section	.text.subghz_protocol_decoder_nero_radio_get_string,"ax",%progbits
	.align	1
	.global	subghz_protocol_decoder_nero_radio_get_string
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_decoder_nero_radio_get_string, %function
subghz_protocol_decoder_nero_radio_get_string:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, r8, r9, lr}
	ldrd	r9, r8, [r0, #48]
	sub	sp, sp, #36
	mov	r4, r0
	ldrb	r2, [r0, #68]	@ zero_extendqisi2
	mov	r7, r1
	mov	r0, r9
	mov	r1, r8
	bl	subghz_protocol_blocks_reverse_key
	ldrd	r2, r3, [r4, #48]
	lsrs	r6, r2, #28
	orr	r6, r6, r3, lsl #4
	lsrs	r3, r3, #28
	ubfx	r5, r2, #8, #16
	lsls	r3, r3, #16
	orr	r3, r3, r6, lsr #16
	orr	r5, r5, r6, lsl #16
	ldr	r6, .L90
	ubfx	ip, r2, #24, #4
	mov	lr, #4
	strd	r5, r3, [r4, #56]
	strb	ip, [r4, #70]
	strb	ip, [r6, #11]
	strh	lr, [r6, #14]	@ movhi
	strd	r1, r0, [sp, #8]
	strd	r5, r3, [sp, #16]
	strd	r8, r9, [sp]
	uxtb	r2, r2
	str	ip, [sp, #28]
	str	r2, [sp, #24]
	ldrh	r3, [r4, #68]
	ldr	r2, [r4, #40]
	ldr	r1, .L90+4
	mov	r0, r7
	bl	furi_string_cat_printf
	add	sp, sp, #36
	@ sp needed
	pop	{r4, r5, r6, r7, r8, r9, pc}
.L91:
	.align	2
.L90:
	.word	subghz_block_generic_global
	.word	.LC1
	.size	subghz_protocol_decoder_nero_radio_get_string, .-subghz_protocol_decoder_nero_radio_get_string
	.section	.rodata.subghz_protocol_encoder_nero_radio_deserialize.str1.1,"aMS",%progbits,1
.LC2:
	.ascii	"Repeat\000"
.LC3:
	.ascii	"Size upload exceeds allocated encoder buffer.\000"
.LC4:
	.ascii	"SubGhzProtocolNeroRadio\000"
	.section	.text.subghz_protocol_encoder_nero_radio_deserialize,"ax",%progbits
	.align	1
	.global	subghz_protocol_encoder_nero_radio_deserialize
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_encoder_nero_radio_deserialize, %function
subghz_protocol_encoder_nero_radio_deserialize:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, r6, r7, lr}
	movs	r2, #56
	mov	r4, r0
	adds	r0, r0, #24
	mov	r5, r1
	bl	subghz_block_generic_deserialize_check_count_bit
	cmn	r0, #11
	bne	.L93
	ldrh	r3, [r4, #52]
	cmp	r3, #57
	bne	.L92
.L94:
	ldr	r1, .L111
	movs	r3, #1
	add	r2, r4, #8
	mov	r0, r5
	bl	flipper_format_read_uint32
	ldrh	r0, [r4, #52]
	ldr	r1, [r4, #16]
	add	r3, r0, #50
	cmp	r1, r3, lsl #1
	lsl	r2, r3, #1
	bcs	.L96
	movs	r0, #2
	ldr	r2, .L111+4
	ldr	r1, .L111+8
	bl	furi_log_print_format
	mvn	r0, #11
	b	.L92
.L93:
	cmp	r0, #0
	beq	.L94
.L92:
	pop	{r3, r4, r5, r6, r7, pc}
.L96:
	ldr	r3, [r4, #20]
	ldr	r6, .L111+12
	ldr	r1, .L111+16
	str	r2, [r4, #16]
	add	r5, r3, #392
	mov	r2, r3
.L97:
	strd	r6, r1, [r2]
	adds	r2, r2, #8
	cmp	r2, r5
	bne	.L97
	ldr	r2, .L111+20
	ldrd	ip, lr, [r4, #32]
	strd	r2, r1, [r3, #392]
	add	r1, r3, #400
	uxtb	r3, r0
.L98:
	uxtb	r2, r3
	cmp	r2, #1
	add	r5, r1, #4
	bhi	.L100
	tst	ip, #1
	movw	r3, #1300
	movw	r6, #4600
	ite	ne
	movne	r2, #400
	moveq	r2, #200
	cmp	r0, #57
	it	ne
	movne	r3, r6
	orr	r3, r3, #1073741824
	orr	r2, r2, #-2147483648
	str	r2, [r1]
	str	r3, [r5]
	movs	r3, #1
	strb	r3, [r4, #4]
	movs	r0, #0
	b	.L92
.L100:
	subs	r3, r3, #1
	rsb	r7, r3, #32
	sub	r6, r3, #32
	lsr	r2, ip, r3
	lsl	r7, lr, r7
	lsr	r6, lr, r6
	orrs	r2, r2, r7
	orrs	r2, r2, r6
	lsls	r2, r2, #31
	ittee	pl
	movpl	r6, #200
	movpl	r2, #400
	movmi	r6, #400
	movmi	r2, #200
	orr	r6, r6, #-2147483648
	orr	r2, r2, #1073741824
	str	r6, [r1], #8
	str	r2, [r5]
	b	.L98
.L112:
	.align	2
.L111:
	.word	.LC2
	.word	.LC3
	.word	.LC4
	.word	-2147483448
	.word	1073742024
	.word	-2147482818
	.size	subghz_protocol_encoder_nero_radio_deserialize, .-subghz_protocol_encoder_nero_radio_deserialize
	.global	subghz_protocol_nero_radio
	.section	.rodata.subghz_protocol_nero_radio,"a"
	.align	2
	.type	subghz_protocol_nero_radio, %object
	.size	subghz_protocol_nero_radio, 20
subghz_protocol_nero_radio:
	.word	.LC0
	.byte	1
	.space	1
	.short	938
	.word	subghz_protocol_nero_radio_encoder
	.word	subghz_protocol_nero_radio_decoder
	.space	4
	.global	subghz_protocol_nero_radio_encoder
	.section	.rodata.subghz_protocol_nero_radio_encoder,"a"
	.align	2
	.type	subghz_protocol_nero_radio_encoder, %object
	.size	subghz_protocol_nero_radio_encoder, 20
subghz_protocol_nero_radio_encoder:
	.word	subghz_protocol_encoder_nero_radio_alloc
	.word	subghz_protocol_encoder_nero_radio_free
	.word	subghz_protocol_encoder_nero_radio_deserialize
	.word	subghz_protocol_encoder_nero_radio_stop
	.word	subghz_protocol_encoder_nero_radio_yield
	.global	subghz_protocol_nero_radio_decoder
	.section	.rodata.subghz_protocol_nero_radio_decoder,"a"
	.align	2
	.type	subghz_protocol_nero_radio_decoder, %object
	.size	subghz_protocol_nero_radio_decoder, 40
subghz_protocol_nero_radio_decoder:
	.word	subghz_protocol_decoder_nero_radio_alloc
	.word	subghz_protocol_decoder_nero_radio_free
	.word	subghz_protocol_decoder_nero_radio_feed
	.word	subghz_protocol_decoder_nero_radio_reset
	.word	0
	.word	subghz_protocol_decoder_nero_radio_get_string
	.word	subghz_protocol_decoder_nero_radio_serialize
	.word	subghz_protocol_decoder_nero_radio_deserialize
	.word	subghz_protocol_decoder_nero_radio_get_hash_data
	.word	0
