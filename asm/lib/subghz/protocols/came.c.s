@ Main firmware build of lib/subghz/protocols/came.c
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
	.file	"came.c"
	.text
	.section	.text.subghz_protocol_encoder_came_alloc,"ax",%progbits
	.align	1
	.global	subghz_protocol_encoder_came_alloc
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_encoder_came_alloc, %function
subghz_protocol_encoder_came_alloc:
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
	.word	subghz_protocol_came
	.size	subghz_protocol_encoder_came_alloc, .-subghz_protocol_encoder_came_alloc
	.section	.text.subghz_protocol_decoder_came_alloc,"ax",%progbits
	.align	1
	.global	subghz_protocol_decoder_came_alloc
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_decoder_came_alloc, %function
subghz_protocol_decoder_came_alloc:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	ldr	r0, .L20
	movs	r1, #88
	b	subghz_block_decoder_alloc
.L21:
	.align	2
.L20:
	.word	subghz_protocol_came
	.size	subghz_protocol_decoder_came_alloc, .-subghz_protocol_decoder_came_alloc
	.section	.text.subghz_protocol_decoder_came_feed,"ax",%progbits
	.align	1
	.global	subghz_protocol_decoder_came_feed
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_decoder_came_feed, %function
subghz_protocol_decoder_came_feed:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	ldr	r3, [r0, #16]
	push	{r4, lr}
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
	cmp	r2, #17920
	ite	cc
	rsbcc	r2, r2, #17920
	subcs	r2, r2, #17920
	movw	r3, #9449
	cmp	r2, r3
	bhi	.L22
	movs	r3, #1
.L70:
	str	r3, [r4, #16]
	b	.L22
.L27:
	cbz	r1, .L22
	cmp	r2, #320
	ite	cc
	rsbcc	r2, r2, #320
	subcs	r2, r2, #320
	cmp	r2, #149
	bhi	.L36
	movs	r3, #2
	str	r3, [r4, #16]
	movs	r2, #0
	movs	r3, #0
	strd	r2, [r4, #24]
	movs	r3, #0
	strb	r3, [r4, #32]
.L22:
	pop	{r4, pc}
.L26:
	cbnz	r1, .L36
	cmp	r2, #1280
	bcc	.L37
	ldrb	r2, [r4, #32]	@ zero_extendqisi2
	movs	r3, #1
	cmp	r2, #12
	str	r3, [r4, #16]
	beq	.L38
	sub	r3, r2, #18
	uxtb	r3, r3
	cmp	r3, #24
	bhi	.L22
	ldr	r1, .L72
	lsr	r3, r1, r3
	lsls	r3, r3, #31
	bpl	.L22
.L38:
	movs	r3, #0
	ldrd	r0, [r4, #24]
	str	r3, [r4, #64]
	strb	r3, [r4, #70]
	ldr	r3, [r4, #4]
	strh	r2, [r4, #68]	@ movhi
	strd	r0, [r4, #48]
	cmp	r3, #0
	beq	.L22
	ldr	r1, [r4, #8]
	mov	r0, r4
	pop	{r4, lr}
	bx	r3	@ indirect register sibling call
.L37:
	str	r2, [r4, #20]
	movs	r3, #3
	b	.L70
.L24:
	cbz	r1, .L36
	ldr	r3, [r4, #20]
	cmp	r3, #320
	bcs	.L39
	rsb	r3, r3, #320
	cmp	r3, #149
	bls	.L71
.L36:
	movs	r3, #0
	b	.L70
.L39:
	sub	r1, r3, #320
	cmp	r1, #149
	bhi	.L41
.L71:
	cmp	r2, #640
	ite	cc
	rsbcc	r2, r2, #640
	subcs	r2, r2, #640
	cmp	r2, #149
	bhi	.L36
	movs	r1, #0
.L69:
	add	r0, r4, #16
	bl	subghz_protocol_blocks_add_bit
	movs	r3, #2
	b	.L70
.L41:
	cmp	r3, #640
	ite	cc
	rsbcc	r3, r3, #640
	subcs	r3, r3, #640
	cmp	r3, #149
	bhi	.L36
	cmp	r2, #320
	ite	cc
	rsbcc	r2, r2, #320
	subcs	r2, r2, #320
	cmp	r2, #149
	bhi	.L36
	movs	r1, #1
	b	.L69
.L73:
	.align	2
.L72:
	.word	16777409
	.size	subghz_protocol_decoder_came_feed, .-subghz_protocol_decoder_came_feed
	.section	.rodata.subghz_protocol_decoder_came_get_string.str1.1,"aMS",%progbits,1
.LC0:
	.ascii	"Prastel\000"
.LC1:
	.ascii	"Airforce\000"
.LC2:
	.ascii	"%s %dbit\015\012Key:0x%08lX\015\012Yek:0x%08lX\015\012"
	.ascii	"\000"
	.section	.text.subghz_protocol_decoder_came_get_string,"ax",%progbits
	.align	1
	.global	subghz_protocol_decoder_came_get_string
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_decoder_came_get_string, %function
subghz_protocol_decoder_came_get_string:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r4, r5, r6, lr}
	mov	r4, r0
	ldr	r6, [r0, #48]
	ldrb	r2, [r0, #68]	@ zero_extendqisi2
	mov	r5, r1
	mov	r0, r6
	ldr	r1, [r4, #52]
	bl	subghz_protocol_blocks_reverse_key
	ldrh	r3, [r4, #68]
	ldr	r2, [r4, #40]
	cmp	r3, #25
	beq	.L79
	cmp	r3, #42
	beq	.L79
	ldr	r1, .L81
	cmp	r3, #18
	it	eq
	moveq	r2, r1
.L77:
	strd	r6, r0, [sp]
	ldr	r1, .L81+4
	mov	r0, r5
	bl	furi_string_cat_printf
	add	sp, sp, #8
	@ sp needed
	pop	{r4, r5, r6, pc}
.L79:
	ldr	r2, .L81+8
	b	.L77
.L82:
	.align	2
.L81:
	.word	.LC1
	.word	.LC2
	.word	.LC0
	.size	subghz_protocol_decoder_came_get_string, .-subghz_protocol_decoder_came_get_string
	.section	.rodata.subghz_protocol_decoder_came_deserialize.str1.1,"aMS",%progbits,1
@ Furi log format
.LC3:
	.ascii	"Wrong number of bits in key\000"
.LC4:
	.ascii	"SubGhzProtocolCame\000"
	.section	.text.subghz_protocol_decoder_came_deserialize,"ax",%progbits
	.align	1
	.global	subghz_protocol_decoder_came_deserialize
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_decoder_came_deserialize, %function
subghz_protocol_decoder_came_deserialize:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	mov	r4, r0
	adds	r0, r0, #40
	bl	subghz_block_generic_deserialize
	cbnz	r0, .L83
	ldrh	r3, [r4, #68]
	cmp	r3, #42
	bls	.L83
	movs	r0, #2
	ldr	r2, .L85
	ldr	r1, .L85+4
	bl	furi_log_print_format
	mvn	r0, #10
.L83:
	pop	{r4, pc}
.L86:
	.align	2
.L85:
	.word	.LC3
	.word	.LC4
	.size	subghz_protocol_decoder_came_deserialize, .-subghz_protocol_decoder_came_deserialize
	.section	.text.subghz_protocol_encoder_came_deserialize,"ax",%progbits
	.align	1
	.global	subghz_protocol_encoder_came_deserialize
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_encoder_came_deserialize, %function
subghz_protocol_encoder_came_deserialize:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, lr}
	mov	r4, r0
	adds	r0, r0, #24
	mov	r5, r1
	bl	subghz_block_generic_deserialize
	cbnz	r0, .L87
	ldrh	r3, [r4, #52]
	cmp	r3, #42
	bls	.L89
	movs	r0, #2
	ldr	r2, .L92
	ldr	r1, .L92+4
	bl	furi_log_print_format
	mvn	r0, #10
.L87:
	pop	{r3, r4, r5, pc}
.L89:
	mov	r1, r5
	mov	r0, r4
	bl	subghz_block_encoder_read_repeat
	ldr	r1, .L92+8
	movs	r2, #1
	mov	r0, r4
	bl	subghz_block_encoder_start
	cmp	r0, #0
	bne	.L87
	ldrh	r3, [r4, #52]
	subs	r3, r3, #12
	uxth	r3, r3
	cmp	r3, #30
	itt	ls
	ldrls	r2, .L92+12
	ldrbls	r3, [r2, r3]	@ zero_extendqisi2
	ldr	r2, [r4, #20]
	mov	r1, #320
	it	hi
	movhi	r3, #16
	muls	r3, r1, r3
	ldr	r1, [r2]
	bfi	r1, r3, #0, #30
	str	r1, [r2]
	b	.L87
.L93:
	.align	2
.L92:
	.word	.LC3
	.word	.LC4
	.word	subghz_protocol_came_pwm
	.word	CSWTCH.17
	.size	subghz_protocol_encoder_came_deserialize, .-subghz_protocol_encoder_came_deserialize
	.section	.rodata.CSWTCH.17,"a"
	.type	CSWTCH.17, %object
	.size	CSWTCH.17, 31
CSWTCH.17:
	.byte	47
	.byte	16
	.byte	16
	.byte	16
	.byte	16
	.byte	16
	.byte	47
	.byte	16
	.byte	16
	.byte	16
	.byte	16
	.byte	16
	.byte	76
	.byte	36
	.byte	16
	.byte	16
	.byte	16
	.byte	16
	.byte	16
	.byte	16
	.byte	16
	.byte	16
	.byte	16
	.byte	16
	.byte	16
	.byte	16
	.byte	16
	.byte	16
	.byte	16
	.byte	16
	.byte	76
	.section	.rodata.subghz_protocol_came_pwm,"a"
	.align	1
	.type	subghz_protocol_came_pwm, %object
	.size	subghz_protocol_came_pwm, 26
subghz_protocol_came_pwm:
	.short	320
	.short	640
	.short	640
	.short	320
	.space	2
	.space	1
	.byte	2
	.space	6
	.short	5120
	.short	320
	.space	4
	.global	subghz_protocol_came
	.section	.rodata.str1.1,"aMS",%progbits,1
.LC5:
	.ascii	"CAME\000"
	.section	.rodata.subghz_protocol_came,"a"
	.align	2
	.type	subghz_protocol_came, %object
	.size	subghz_protocol_came, 20
subghz_protocol_came:
	.word	.LC5
	.byte	1
	.space	1
	.short	942
	.word	subghz_protocol_came_encoder
	.word	subghz_protocol_came_decoder
	.space	4
	.global	subghz_protocol_came_encoder
	.section	.rodata.subghz_protocol_came_encoder,"a"
	.align	2
	.type	subghz_protocol_came_encoder, %object
	.size	subghz_protocol_came_encoder, 20
subghz_protocol_came_encoder:
	.word	subghz_protocol_encoder_came_alloc
	.word	subghz_protocol_encoder_came_free
	.word	subghz_protocol_encoder_came_deserialize
	.word	subghz_protocol_encoder_came_stop
	.word	subghz_protocol_encoder_came_yield
	.global	subghz_protocol_came_decoder
	.section	.rodata.subghz_protocol_came_decoder,"a"
	.align	2
	.type	subghz_protocol_came_decoder, %object
	.size	subghz_protocol_came_decoder, 40
subghz_protocol_came_decoder:
	.word	subghz_protocol_decoder_came_alloc
	.word	subghz_protocol_decoder_came_free
	.word	subghz_protocol_decoder_came_feed
	.word	subghz_protocol_decoder_came_reset
	.word	0
	.word	subghz_protocol_decoder_came_get_string
	.word	subghz_protocol_decoder_came_serialize
	.word	subghz_protocol_decoder_came_deserialize
	.word	subghz_protocol_decoder_came_get_hash_data
	.word	0
