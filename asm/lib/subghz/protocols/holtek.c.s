@ Main firmware build of lib/subghz/protocols/holtek.c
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
	.file	"holtek.c"
	.text
	.section	.text.subghz_protocol_encoder_holtek_alloc,"ax",%progbits
	.align	1
	.global	subghz_protocol_encoder_holtek_alloc
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_encoder_holtek_alloc, %function
subghz_protocol_encoder_holtek_alloc:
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
	.word	subghz_protocol_holtek
	.size	subghz_protocol_encoder_holtek_alloc, .-subghz_protocol_encoder_holtek_alloc
	.section	.text.subghz_protocol_encoder_holtek_deserialize,"ax",%progbits
	.align	1
	.global	subghz_protocol_encoder_holtek_deserialize
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_encoder_holtek_deserialize, %function
subghz_protocol_encoder_holtek_deserialize:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	ldr	r2, .L20
	b	subghz_block_encoder_deserialize_pwm
.L21:
	.align	2
.L20:
	.word	subghz_protocol_holtek_pwm
	.size	subghz_protocol_encoder_holtek_deserialize, .-subghz_protocol_encoder_holtek_deserialize
	.section	.text.subghz_protocol_decoder_holtek_alloc,"ax",%progbits
	.align	1
	.global	subghz_protocol_decoder_holtek_alloc
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_decoder_holtek_alloc, %function
subghz_protocol_decoder_holtek_alloc:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	ldr	r0, .L23
	movs	r1, #88
	b	subghz_block_decoder_alloc
.L24:
	.align	2
.L23:
	.word	subghz_protocol_holtek
	.size	subghz_protocol_decoder_holtek_alloc, .-subghz_protocol_decoder_holtek_alloc
	.section	.text.subghz_protocol_decoder_holtek_feed,"ax",%progbits
	.align	1
	.global	subghz_protocol_decoder_holtek_feed
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_decoder_holtek_feed, %function
subghz_protocol_decoder_holtek_feed:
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
	movw	r3, #15479
	cmp	r2, r3
	itete	ls
	rsbls	r2, r2, #15424
	subhi	r2, r2, #15424
	addls	r2, r2, #56
	subhi	r2, r2, #56
	cmp	r2, #3600
	bcs	.L25
.L67:
	movs	r3, #1
	b	.L66
.L30:
	cmp	r1, #0
	beq	.L34
	cmp	r2, #430
	ite	cc
	rsbcc	r2, r2, #430
	subcs	r2, r2, #430
	cmp	r2, #99
	bhi	.L34
	movs	r3, #2
	str	r3, [r4, #16]
	movs	r2, #0
	movs	r3, #0
	strd	r2, [r4, #24]
	movs	r3, #0
	strb	r3, [r4, #32]
.L25:
	pop	{r4, pc}
.L29:
	cbnz	r1, .L34
	movw	r3, #4399
	cmp	r2, r3
	bls	.L37
	ldrb	r3, [r4, #32]	@ zero_extendqisi2
	cmp	r3, #40
	bne	.L39
	ldrd	r1, r2, [r4, #24]
	and	r0, r2, #240
	cmp	r0, #80
	bne	.L39
	strh	r3, [r4, #68]	@ movhi
	ldr	r3, [r4, #4]
	strd	r1, r2, [r4, #48]
	cbz	r3, .L39
	ldr	r1, [r4, #8]
	mov	r0, r4
	blx	r3
.L39:
	movs	r3, #0
	movs	r2, #0
	strd	r2, [r4, #24]
	movs	r3, #0
	strb	r3, [r4, #32]
	b	.L67
.L37:
	str	r2, [r4, #20]
	movs	r3, #3
	b	.L66
.L27:
	cbz	r1, .L34
	ldr	r3, [r4, #20]
	cmp	r3, #430
	bcs	.L41
	rsb	r3, r3, #430
	cmp	r3, #99
	bls	.L42
.L34:
	movs	r3, #0
.L66:
	str	r3, [r4, #16]
	b	.L25
.L41:
	sub	r1, r3, #430
	cmp	r1, #99
	movw	r1, #869
	bhi	.L43
	cmp	r2, r1
.L68:
	bhi	.L44
	rsb	r2, r2, #868
	adds	r2, r2, #2
.L62:
	cmp	r2, #199
	bhi	.L34
	movs	r1, #0
.L65:
	add	r0, r4, #16
	bl	subghz_protocol_blocks_add_bit
	movs	r3, #2
	b	.L66
.L42:
	movw	r3, #869
	cmp	r2, r3
	b	.L68
.L44:
	subw	r2, r2, #870
	b	.L62
.L43:
	cmp	r3, r1
	itte	ls
	rsbls	r3, r3, #868
	addls	r3, r3, #2
	subwhi	r3, r3, #870
	cmp	r3, #199
	bhi	.L34
	cmp	r2, #430
	ite	cc
	rsbcc	r2, r2, #430
	subcs	r2, r2, #430
	cmp	r2, #99
	bhi	.L34
	movs	r1, #1
	b	.L65
	.size	subghz_protocol_decoder_holtek_feed, .-subghz_protocol_decoder_holtek_feed
	.section	.rodata.subghz_protocol_decoder_holtek_get_string.str1.1,"aMS",%progbits,1
.LC0:
	.ascii	"%s %dbit\015\012Key:0x%lX%08lX\015\012Sn:0x%05lX Bt"
	.ascii	"n:%X \000"
.LC1:
	.ascii	"ON\015\012\000"
.LC2:
	.ascii	"OFF\015\012\000"
	.section	.text.subghz_protocol_decoder_holtek_get_string,"ax",%progbits
	.align	1
	.global	subghz_protocol_decoder_holtek_get_string
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_decoder_holtek_get_string, %function
subghz_protocol_decoder_holtek_get_string:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r2, r3, r4, r5, r6, lr}
	mov	r4, r0
	ldrd	r0, r3, [r0, #48]
	and	r2, r3, #240
	cmp	r2, #80
	mov	r5, r1
	mov	r6, #0
	bne	.L73
	lsrs	r0, r0, #16
	orr	r0, r0, r3, lsl #16
	movs	r2, #20
	ubfx	r0, r0, #0, #20
	mov	r1, r6
	bl	subghz_protocol_blocks_reverse_key
	ldr	r2, [r4, #48]
	str	r0, [r4, #64]
	and	r1, r2, #15
	cmp	r1, #10
	uxth	r3, r2
	beq	.L74
	orr	r2, r1, #16
	strb	r2, [r4, #70]
.L75:
	ldrb	r3, [r4, #70]	@ zero_extendqisi2
	ldr	r2, .L83
	movs	r1, #4
	strb	r3, [r2, #11]
	lsrs	r3, r3, #4
	strh	r1, [r2, #14]	@ movhi
	ldrd	r1, r2, [r4, #48]
	str	r3, [sp, #12]
	ldr	r3, [r4, #64]
	str	r2, [sp]
	strd	r1, r3, [sp, #4]
	mov	r0, r5
	ldrh	r3, [r4, #68]
	ldr	r2, [r4, #40]
	ldr	r1, .L83+4
	bl	furi_string_cat_printf
	ldrb	r3, [r4, #70]	@ zero_extendqisi2
	and	r3, r3, #15
	cmp	r3, #14
	bne	.L79
	ldr	r1, .L83+8
.L82:
	mov	r0, r5
	add	sp, sp, #16
	@ sp needed
	pop	{r4, r5, r6, lr}
	b	furi_string_cat_printf
.L74:
	ubfx	r2, r3, #4, #4
	cmp	r2, #10
	beq	.L76
	orr	r3, r2, #32
.L81:
	strb	r3, [r4, #70]
	b	.L75
.L76:
	ubfx	r2, r3, #8, #4
	cmp	r2, #10
	beq	.L77
	orr	r3, r2, #48
	b	.L81
.L77:
	lsrs	r3, r3, #12
	cmp	r3, #10
	beq	.L78
	orr	r3, r3, #64
	b	.L81
.L78:
	strb	r6, [r4, #70]
	b	.L75
.L73:
	str	r6, [r4, #64]
	strb	r6, [r4, #70]
	str	r6, [r4, #72]
	b	.L75
.L79:
	cmp	r3, #11
	bne	.L72
	ldr	r1, .L83+12
	b	.L82
.L72:
	add	sp, sp, #16
	@ sp needed
	pop	{r4, r5, r6, pc}
.L84:
	.align	2
.L83:
	.word	subghz_block_generic_global
	.word	.LC0
	.word	.LC1
	.word	.LC2
	.size	subghz_protocol_decoder_holtek_get_string, .-subghz_protocol_decoder_holtek_get_string
	.global	subghz_protocol_holtek
	.section	.rodata.str1.1,"aMS",%progbits,1
.LC3:
	.ascii	"Holtek\000"
	.section	.rodata.subghz_protocol_holtek,"a"
	.align	2
	.type	subghz_protocol_holtek, %object
	.size	subghz_protocol_holtek, 20
subghz_protocol_holtek:
	.word	.LC3
	.byte	1
	.space	1
	.short	958
	.word	subghz_protocol_holtek_encoder
	.word	subghz_protocol_holtek_decoder
	.space	4
	.global	subghz_protocol_holtek_encoder
	.section	.rodata.subghz_protocol_holtek_encoder,"a"
	.align	2
	.type	subghz_protocol_holtek_encoder, %object
	.size	subghz_protocol_holtek_encoder, 20
subghz_protocol_holtek_encoder:
	.word	subghz_protocol_encoder_holtek_alloc
	.word	subghz_protocol_encoder_holtek_free
	.word	subghz_protocol_encoder_holtek_deserialize
	.word	subghz_protocol_encoder_holtek_stop
	.word	subghz_protocol_encoder_holtek_yield
	.global	subghz_protocol_holtek_decoder
	.section	.rodata.subghz_protocol_holtek_decoder,"a"
	.align	2
	.type	subghz_protocol_holtek_decoder, %object
	.size	subghz_protocol_holtek_decoder, 40
subghz_protocol_holtek_decoder:
	.word	subghz_protocol_decoder_holtek_alloc
	.word	subghz_protocol_decoder_holtek_free
	.word	subghz_protocol_decoder_holtek_feed
	.word	subghz_protocol_decoder_holtek_reset
	.word	0
	.word	subghz_protocol_decoder_holtek_get_string
	.word	subghz_protocol_decoder_holtek_serialize
	.word	subghz_protocol_decoder_holtek_deserialize
	.word	subghz_protocol_decoder_holtek_get_hash_data
	.word	0
	.section	.rodata.subghz_protocol_holtek_pwm,"a"
	.align	1
	.type	subghz_protocol_holtek_pwm, %object
	.size	subghz_protocol_holtek_pwm, 26
subghz_protocol_holtek_pwm:
	.short	430
	.short	870
	.short	870
	.short	430
	.space	2
	.byte	40
	.byte	2
	.space	6
	.short	15480
	.short	430
	.space	4
