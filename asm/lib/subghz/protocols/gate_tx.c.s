@ Main firmware build of lib/subghz/protocols/gate_tx.c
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
	.file	"gate_tx.c"
	.text
	.section	.text.subghz_protocol_encoder_gate_tx_alloc,"ax",%progbits
	.align	1
	.global	subghz_protocol_encoder_gate_tx_alloc
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_encoder_gate_tx_alloc, %function
subghz_protocol_encoder_gate_tx_alloc:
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
	.word	subghz_protocol_gate_tx
	.size	subghz_protocol_encoder_gate_tx_alloc, .-subghz_protocol_encoder_gate_tx_alloc
	.section	.text.subghz_protocol_encoder_gate_tx_deserialize,"ax",%progbits
	.align	1
	.global	subghz_protocol_encoder_gate_tx_deserialize
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_encoder_gate_tx_deserialize, %function
subghz_protocol_encoder_gate_tx_deserialize:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	ldr	r2, .L20
	b	subghz_block_encoder_deserialize_pwm
.L21:
	.align	2
.L20:
	.word	subghz_protocol_gate_tx_pwm
	.size	subghz_protocol_encoder_gate_tx_deserialize, .-subghz_protocol_encoder_gate_tx_deserialize
	.section	.text.subghz_protocol_decoder_gate_tx_alloc,"ax",%progbits
	.align	1
	.global	subghz_protocol_decoder_gate_tx_alloc
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_decoder_gate_tx_alloc, %function
subghz_protocol_decoder_gate_tx_alloc:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	ldr	r0, .L23
	movs	r1, #88
	b	subghz_block_decoder_alloc
.L24:
	.align	2
.L23:
	.word	subghz_protocol_gate_tx
	.size	subghz_protocol_decoder_gate_tx_alloc, .-subghz_protocol_decoder_gate_tx_alloc
	.section	.text.subghz_protocol_decoder_gate_tx_feed,"ax",%progbits
	.align	1
	.global	subghz_protocol_decoder_gate_tx_feed
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_decoder_gate_tx_feed, %function
subghz_protocol_decoder_gate_tx_feed:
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
	movw	r3, #16449
	cmp	r2, r3
	itete	ls
	rsbls	r2, r2, #16384
	subhi	r2, r2, #16384
	addls	r2, r2, #66
	subhi	r2, r2, #66
	movw	r3, #4699
	cmp	r2, r3
	bhi	.L25
	movs	r3, #1
.L66:
	str	r3, [r4, #16]
	b	.L25
.L30:
	cmp	r1, #0
	beq	.L34
	cmp	r2, #700
	ite	cc
	rsbcc	r2, r2, #700
	subcs	r2, r2, #700
	cmp	r2, #300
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
	cmp	r2, #3600
	bcc	.L37
	movs	r3, #1
	str	r3, [r4, #16]
	ldrb	r3, [r4, #32]	@ zero_extendqisi2
	cmp	r3, #24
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
	cmp	r3, #350
	bcs	.L41
	rsb	r3, r3, #350
	cmp	r3, #99
	bls	.L42
.L34:
	movs	r3, #0
	b	.L66
.L41:
	sub	r1, r3, #350
	cmp	r1, #99
	bhi	.L43
	cmp	r2, #700
	bcs	.L44
	rsb	r1, r2, #700
	cmp	r1, #300
	bcs	.L46
.L45:
	movs	r1, #0
.L65:
	add	r0, r4, #16
	bl	subghz_protocol_blocks_add_bit
	movs	r3, #2
	b	.L66
.L42:
	cmp	r2, #700
	bcs	.L44
	rsb	r2, r2, #700
.L63:
	cmp	r2, #300
	bcs	.L34
	b	.L45
.L44:
	sub	r2, r2, #700
	b	.L63
.L43:
	cmp	r3, #700
	bcs	.L48
.L46:
	rsb	r3, r3, #700
.L49:
	cmp	r3, #300
	bcs	.L34
	cmp	r2, #350
	ite	cc
	rsbcc	r2, r2, #350
	subcs	r2, r2, #350
	cmp	r2, #99
	bhi	.L34
	movs	r1, #1
	b	.L65
.L48:
	sub	r3, r3, #700
	b	.L49
	.size	subghz_protocol_decoder_gate_tx_feed, .-subghz_protocol_decoder_gate_tx_feed
	.section	.text.subghz_protocol_decoder_gate_tx_deserialize,"ax",%progbits
	.align	1
	.global	subghz_protocol_decoder_gate_tx_deserialize
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_decoder_gate_tx_deserialize, %function
subghz_protocol_decoder_gate_tx_deserialize:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	movs	r2, #24
	adds	r0, r0, #40
	b	subghz_block_generic_deserialize_check_count_bit
	.size	subghz_protocol_decoder_gate_tx_deserialize, .-subghz_protocol_decoder_gate_tx_deserialize
	.section	.rodata.subghz_protocol_decoder_gate_tx_get_string.str1.1,"aMS",%progbits,1
.LC0:
	.ascii	"%s %dbit\015\012Key:%06lX\015\012Sn:%05lX  Btn:%X\015"
	.ascii	"\012\000"
	.section	.text.subghz_protocol_decoder_gate_tx_get_string,"ax",%progbits
	.align	1
	.global	subghz_protocol_decoder_gate_tx_get_string
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_decoder_gate_tx_get_string, %function
subghz_protocol_decoder_gate_tx_get_string:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, lr}
	ldrb	r2, [r0, #68]	@ zero_extendqisi2
	sub	sp, sp, #20
	mov	r4, r0
	mov	r5, r1
	ldrd	r0, [r0, #48]
	bl	subghz_protocol_blocks_reverse_key
	lsls	r2, r0, #12
	ubfx	r3, r0, #20, #4
	and	r2, r2, #1044480
	orrs	r2, r2, r3
	lsrs	r3, r0, #4
	ldr	r1, .L71
	and	r3, r3, #4080
	orrs	r2, r2, r3
	ubfx	r3, r0, #16, #4
	movs	r0, #4
	str	r2, [r4, #64]
	strb	r3, [r4, #70]
	strb	r3, [r1, #11]
	strh	r0, [r1, #14]	@ movhi
	strd	r2, r3, [sp, #4]
	ldr	r3, [r4, #48]
	ldr	r1, .L71+4
	bic	r3, r3, #-16777216
	str	r3, [sp]
	ldrh	r3, [r4, #68]
	ldr	r2, [r4, #40]
	mov	r0, r5
	bl	furi_string_cat_printf
	add	sp, sp, #20
	@ sp needed
	pop	{r4, r5, pc}
.L72:
	.align	2
.L71:
	.word	subghz_block_generic_global
	.word	.LC0
	.size	subghz_protocol_decoder_gate_tx_get_string, .-subghz_protocol_decoder_gate_tx_get_string
	.global	subghz_protocol_gate_tx
	.section	.rodata.str1.1,"aMS",%progbits,1
.LC1:
	.ascii	"GateTX\000"
	.section	.rodata.subghz_protocol_gate_tx,"a"
	.align	2
	.type	subghz_protocol_gate_tx, %object
	.size	subghz_protocol_gate_tx, 20
subghz_protocol_gate_tx:
	.word	.LC1
	.byte	1
	.space	1
	.short	938
	.word	subghz_protocol_gate_tx_encoder
	.word	subghz_protocol_gate_tx_decoder
	.space	4
	.global	subghz_protocol_gate_tx_encoder
	.section	.rodata.subghz_protocol_gate_tx_encoder,"a"
	.align	2
	.type	subghz_protocol_gate_tx_encoder, %object
	.size	subghz_protocol_gate_tx_encoder, 20
subghz_protocol_gate_tx_encoder:
	.word	subghz_protocol_encoder_gate_tx_alloc
	.word	subghz_protocol_encoder_gate_tx_free
	.word	subghz_protocol_encoder_gate_tx_deserialize
	.word	subghz_protocol_encoder_gate_tx_stop
	.word	subghz_protocol_encoder_gate_tx_yield
	.global	subghz_protocol_gate_tx_decoder
	.section	.rodata.subghz_protocol_gate_tx_decoder,"a"
	.align	2
	.type	subghz_protocol_gate_tx_decoder, %object
	.size	subghz_protocol_gate_tx_decoder, 40
subghz_protocol_gate_tx_decoder:
	.word	subghz_protocol_decoder_gate_tx_alloc
	.word	subghz_protocol_decoder_gate_tx_free
	.word	subghz_protocol_decoder_gate_tx_feed
	.word	subghz_protocol_decoder_gate_tx_reset
	.word	0
	.word	subghz_protocol_decoder_gate_tx_get_string
	.word	subghz_protocol_decoder_gate_tx_serialize
	.word	subghz_protocol_decoder_gate_tx_deserialize
	.word	subghz_protocol_decoder_gate_tx_get_hash_data
	.word	0
	.section	.rodata.subghz_protocol_gate_tx_pwm,"a"
	.align	1
	.type	subghz_protocol_gate_tx_pwm, %object
	.size	subghz_protocol_gate_tx_pwm, 26
subghz_protocol_gate_tx_pwm:
	.short	350
	.short	700
	.short	700
	.short	350
	.space	2
	.byte	24
	.byte	2
	.space	6
	.short	17150
	.short	700
	.space	4
@ The same code is also used as:
	.global	subghz_protocol_decoder_keyfinder_deserialize
	.thumb_set	subghz_protocol_decoder_keyfinder_deserialize, subghz_protocol_decoder_gate_tx_deserialize
	.global	subghz_protocol_decoder_marantec24_deserialize
	.thumb_set	subghz_protocol_decoder_marantec24_deserialize, subghz_protocol_decoder_gate_tx_deserialize
	.global	subghz_protocol_decoder_megacode_deserialize
	.thumb_set	subghz_protocol_decoder_megacode_deserialize, subghz_protocol_decoder_gate_tx_deserialize
