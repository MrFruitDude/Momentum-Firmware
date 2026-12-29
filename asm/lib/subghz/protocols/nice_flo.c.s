@ Main firmware build of lib/subghz/protocols/nice_flo.c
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
	.file	"nice_flo.c"
	.text
	.section	.text.subghz_protocol_encoder_nice_flo_alloc,"ax",%progbits
	.align	1
	.global	subghz_protocol_encoder_nice_flo_alloc
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_encoder_nice_flo_alloc, %function
subghz_protocol_encoder_nice_flo_alloc:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	ldr	r0, .L15
	movs	r3, #3
	movs	r2, #52
	movs	r1, #72
	b	subghz_block_encoder_alloc
.L16:
	.align	2
.L15:
	.word	subghz_protocol_nice_flo
	.size	subghz_protocol_encoder_nice_flo_alloc, .-subghz_protocol_encoder_nice_flo_alloc
	.section	.text.subghz_protocol_decoder_nice_flo_alloc,"ax",%progbits
	.align	1
	.global	subghz_protocol_decoder_nice_flo_alloc
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_decoder_nice_flo_alloc, %function
subghz_protocol_decoder_nice_flo_alloc:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	ldr	r0, .L20
	movs	r1, #88
	b	subghz_block_decoder_alloc
.L21:
	.align	2
.L20:
	.word	subghz_protocol_nice_flo
	.size	subghz_protocol_decoder_nice_flo_alloc, .-subghz_protocol_decoder_nice_flo_alloc
	.section	.text.subghz_protocol_decoder_nice_flo_feed,"ax",%progbits
	.align	1
	.global	subghz_protocol_decoder_nice_flo_feed
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_decoder_nice_flo_feed, %function
subghz_protocol_decoder_nice_flo_feed:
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
	movw	r3, #25199
	cmp	r2, r3
	itete	ls
	rsbls	r2, r2, #25088
	subhi	r2, r2, #25088
	addls	r2, r2, #112
	subhi	r2, r2, #112
	movw	r3, #7249
	cmp	r2, r3
	bhi	.L22
	movs	r3, #1
.L62:
	str	r3, [r4, #16]
	b	.L22
.L27:
	cbz	r1, .L22
	cmp	r2, #700
	ite	cc
	rsbcc	r2, r2, #700
	subcs	r2, r2, #700
	cmp	r2, #249
	bhi	.L35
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
	cbnz	r1, .L35
	cmp	r2, #2800
	bcc	.L36
	movs	r3, #1
	str	r3, [r4, #16]
	ldrb	r3, [r4, #32]	@ zero_extendqisi2
	cmp	r3, #11
	bls	.L22
	str	r1, [r4, #64]
	strb	r1, [r4, #70]
	ldrd	r0, [r4, #24]
	strh	r3, [r4, #68]	@ movhi
	ldr	r3, [r4, #4]
	strd	r0, [r4, #48]
	cmp	r3, #0
	beq	.L22
	ldr	r1, [r4, #8]
	mov	r0, r4
	pop	{r4, lr}
	bx	r3	@ indirect register sibling call
.L36:
	str	r2, [r4, #20]
	movs	r3, #3
	b	.L62
.L24:
	cbz	r1, .L35
	ldr	r3, [r4, #20]
	cmp	r3, #700
	bcs	.L37
	rsb	r3, r3, #700
	cmp	r3, #249
	bls	.L63
.L35:
	movs	r3, #0
	b	.L62
.L37:
	sub	r1, r3, #700
	cmp	r1, #249
	bhi	.L39
.L63:
	cmp	r2, #1400
	ite	cc
	rsbcc	r2, r2, #1400
	subcs	r2, r2, #1400
	cmp	r2, #249
	bhi	.L35
	movs	r1, #0
.L61:
	add	r0, r4, #16
	bl	subghz_protocol_blocks_add_bit
	movs	r3, #2
	b	.L62
.L39:
	cmp	r3, #1400
	ite	cc
	rsbcc	r3, r3, #1400
	subcs	r3, r3, #1400
	cmp	r3, #249
	bhi	.L35
	cmp	r2, #700
	ite	cc
	rsbcc	r2, r2, #700
	subcs	r2, r2, #700
	cmp	r2, #249
	bhi	.L35
	movs	r1, #1
	b	.L61
	.size	subghz_protocol_decoder_nice_flo_feed, .-subghz_protocol_decoder_nice_flo_feed
	.section	.rodata.subghz_protocol_decoder_nice_flo_get_string.str1.1,"aMS",%progbits,1
.LC0:
	.ascii	"%s %dbit\015\012Key:0x%06lX\015\012Yek:0x%06lX\015\012"
	.ascii	"\000"
	.section	.text.subghz_protocol_decoder_nice_flo_get_string,"ax",%progbits
	.align	1
	.global	subghz_protocol_decoder_nice_flo_get_string
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_decoder_nice_flo_get_string, %function
subghz_protocol_decoder_nice_flo_get_string:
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
	strd	r6, r0, [sp]
	ldr	r1, .L67
	ldrh	r3, [r4, #68]
	ldr	r2, [r4, #40]
	mov	r0, r5
	bl	furi_string_cat_printf
	add	sp, sp, #8
	@ sp needed
	pop	{r4, r5, r6, pc}
.L68:
	.align	2
.L67:
	.word	.LC0
	.size	subghz_protocol_decoder_nice_flo_get_string, .-subghz_protocol_decoder_nice_flo_get_string
	.section	.rodata.subghz_protocol_decoder_nice_flo_deserialize.str1.1,"aMS",%progbits,1
@ Furi log format
.LC1:
	.ascii	"Wrong number of bits in key\000"
.LC2:
	.ascii	"SubGhzProtocolNiceFlo\000"
	.section	.text.subghz_protocol_decoder_nice_flo_deserialize,"ax",%progbits
	.align	1
	.global	subghz_protocol_decoder_nice_flo_deserialize
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_decoder_nice_flo_deserialize, %function
subghz_protocol_decoder_nice_flo_deserialize:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	mov	r4, r0
	adds	r0, r0, #40
	bl	subghz_block_generic_deserialize
	cbnz	r0, .L69
	ldrh	r3, [r4, #68]
	subs	r3, r3, #12
	uxth	r3, r3
	cmp	r3, #12
	bls	.L69
	movs	r0, #2
	ldr	r2, .L71
	ldr	r1, .L71+4
	bl	furi_log_print_format
	mvn	r0, #10
.L69:
	pop	{r4, pc}
.L72:
	.align	2
.L71:
	.word	.LC1
	.word	.LC2
	.size	subghz_protocol_decoder_nice_flo_deserialize, .-subghz_protocol_decoder_nice_flo_deserialize
	.section	.text.subghz_protocol_encoder_nice_flo_deserialize,"ax",%progbits
	.align	1
	.global	subghz_protocol_encoder_nice_flo_deserialize
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_encoder_nice_flo_deserialize, %function
subghz_protocol_encoder_nice_flo_deserialize:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, lr}
	mov	r4, r0
	adds	r0, r0, #24
	mov	r5, r1
	bl	subghz_block_generic_deserialize
	cbnz	r0, .L73
	ldrh	r3, [r4, #52]
	subs	r3, r3, #12
	uxth	r3, r3
	cmp	r3, #12
	bls	.L75
	movs	r0, #2
	ldr	r2, .L76
	ldr	r1, .L76+4
	bl	furi_log_print_format
	mvn	r0, #10
.L73:
	pop	{r3, r4, r5, pc}
.L75:
	mov	r1, r5
	mov	r0, r4
	bl	subghz_block_encoder_read_repeat
	mov	r0, r4
	ldr	r1, .L76+8
	pop	{r3, r4, r5, lr}
	movs	r2, #1
	b	subghz_block_encoder_start
.L77:
	.align	2
.L76:
	.word	.LC1
	.word	.LC2
	.word	subghz_protocol_nice_flo_pwm
	.size	subghz_protocol_encoder_nice_flo_deserialize, .-subghz_protocol_encoder_nice_flo_deserialize
	.section	.rodata.subghz_protocol_nice_flo_pwm,"a"
	.align	1
	.type	subghz_protocol_nice_flo_pwm, %object
	.size	subghz_protocol_nice_flo_pwm, 26
subghz_protocol_nice_flo_pwm:
	.short	700
	.short	1400
	.short	1400
	.short	700
	.space	2
	.space	1
	.byte	2
	.space	6
	.short	25200
	.short	700
	.space	4
	.global	subghz_protocol_nice_flo
	.section	.rodata.str1.1,"aMS",%progbits,1
.LC3:
	.ascii	"Nice FLO\000"
	.section	.rodata.subghz_protocol_nice_flo,"a"
	.align	2
	.type	subghz_protocol_nice_flo, %object
	.size	subghz_protocol_nice_flo, 20
subghz_protocol_nice_flo:
	.word	.LC3
	.byte	1
	.space	1
	.short	942
	.word	subghz_protocol_nice_flo_encoder
	.word	subghz_protocol_nice_flo_decoder
	.space	4
	.global	subghz_protocol_nice_flo_encoder
	.section	.rodata.subghz_protocol_nice_flo_encoder,"a"
	.align	2
	.type	subghz_protocol_nice_flo_encoder, %object
	.size	subghz_protocol_nice_flo_encoder, 20
subghz_protocol_nice_flo_encoder:
	.word	subghz_protocol_encoder_nice_flo_alloc
	.word	subghz_protocol_encoder_nice_flo_free
	.word	subghz_protocol_encoder_nice_flo_deserialize
	.word	subghz_protocol_encoder_nice_flo_stop
	.word	subghz_protocol_encoder_nice_flo_yield
	.global	subghz_protocol_nice_flo_decoder
	.section	.rodata.subghz_protocol_nice_flo_decoder,"a"
	.align	2
	.type	subghz_protocol_nice_flo_decoder, %object
	.size	subghz_protocol_nice_flo_decoder, 40
subghz_protocol_nice_flo_decoder:
	.word	subghz_protocol_decoder_nice_flo_alloc
	.word	subghz_protocol_decoder_nice_flo_free
	.word	subghz_protocol_decoder_nice_flo_feed
	.word	subghz_protocol_decoder_nice_flo_reset
	.word	0
	.word	subghz_protocol_decoder_nice_flo_get_string
	.word	subghz_protocol_decoder_nice_flo_serialize
	.word	subghz_protocol_decoder_nice_flo_deserialize
	.word	subghz_protocol_decoder_nice_flo_get_hash_data
	.word	0
