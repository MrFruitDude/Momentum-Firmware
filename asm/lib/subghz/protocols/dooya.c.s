@ Main firmware build of lib/subghz/protocols/dooya.c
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
	.file	"dooya.c"
	.text
	.section	.text.subghz_protocol_encoder_dooya_alloc,"ax",%progbits
	.align	1
	.global	subghz_protocol_encoder_dooya_alloc
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_encoder_dooya_alloc, %function
subghz_protocol_encoder_dooya_alloc:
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
	.word	subghz_protocol_dooya
	.size	subghz_protocol_encoder_dooya_alloc, .-subghz_protocol_encoder_dooya_alloc
	.section	.text.subghz_protocol_decoder_dooya_alloc,"ax",%progbits
	.align	1
	.global	subghz_protocol_decoder_dooya_alloc
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_decoder_dooya_alloc, %function
subghz_protocol_decoder_dooya_alloc:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	ldr	r0, .L20
	movs	r1, #88
	b	subghz_block_decoder_alloc
.L21:
	.align	2
.L20:
	.word	subghz_protocol_dooya
	.size	subghz_protocol_decoder_dooya_alloc, .-subghz_protocol_decoder_dooya_alloc
	.section	.text.subghz_protocol_decoder_dooya_feed,"ax",%progbits
	.align	1
	.global	subghz_protocol_decoder_dooya_feed
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_decoder_dooya_feed, %function
subghz_protocol_decoder_dooya_feed:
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
	movw	r3, #8795
	cmp	r2, r3
	itete	ls
	rsbls	r2, r2, #8768
	subhi	r2, r2, #8768
	addls	r2, r2, #28
	subhi	r2, r2, #28
	cmp	r2, #2400
	bcs	.L22
	movs	r3, #1
.L69:
	str	r3, [r4, #16]
	b	.L22
.L27:
	cbnz	r1, .L33
	movw	r3, #1465
	cmp	r2, r3
	itte	ls
	rsbls	r2, r2, #1464
	addls	r2, r2, #2
	subwhi	r2, r2, #1466
	cmp	r2, #360
	bcs	.L36
	movs	r3, #2
	str	r3, [r4, #16]
	movs	r2, #0
	movs	r3, #0
	strd	r2, [r4, #24]
	movs	r3, #0
	strb	r3, [r4, #32]
.L22:
	pop	{r4, pc}
.L33:
	movw	r3, #4757
	cmp	r2, r3
	itete	ls
	rsbls	r2, r2, #4736
	subhi	r2, r2, #4736
	addls	r2, r2, #22
	subhi	r2, r2, #22
	cmp	r2, #600
	bcc	.L22
.L36:
	movs	r3, #0
	b	.L69
.L26:
	cmp	r1, #0
	beq	.L36
	str	r2, [r4, #20]
	movs	r3, #3
	b	.L69
.L24:
	cmp	r1, #0
	bne	.L36
	movw	r1, #2931
	cmp	r2, r1
	ldr	r3, [r4, #20]
	bls	.L39
	cmp	r3, #366
	bcs	.L40
	rsb	r3, r3, #366
	cmp	r3, #119
	bhi	.L36
.L41:
	movs	r1, #0
.L63:
	add	r0, r4, #16
	bl	subghz_protocol_blocks_add_bit
	movs	r3, #1
	str	r3, [r4, #16]
	ldrb	r3, [r4, #32]	@ zero_extendqisi2
	cmp	r3, #40
	bne	.L22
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
.L40:
	sub	r2, r3, #366
	cmp	r2, #119
	bls	.L41
	cmp	r3, #732
	itete	ls
	rsbls	r3, r3, #732
	mvnhi	ip, #732
	addls	r3, r3, #1
	addhi	r3, r3, ip
	cmp	r3, #239
	bhi	.L36
	movs	r1, #1
	b	.L63
.L39:
	cmp	r3, #366
	bcs	.L46
	rsb	r3, r3, #366
	cmp	r3, #119
	bhi	.L36
.L47:
	cmp	r2, #732
	itete	ls
	rsbls	r2, r2, #732
	mvnhi	r0, #732
	addls	r2, r2, #1
	addhi	r2, r2, r0
	cmp	r2, #239
	bhi	.L36
	movs	r1, #0
.L68:
	add	r0, r4, #16
	bl	subghz_protocol_blocks_add_bit
	movs	r3, #2
	b	.L69
.L46:
	sub	r1, r3, #366
	cmp	r1, #119
	bls	.L47
	cmp	r3, #732
	itete	ls
	rsbls	r3, r3, #732
	mvnhi	r1, #732
	addls	r3, r3, #1
	addhi	r3, r3, r1
	cmp	r3, #239
	bhi	.L36
	cmp	r2, #366
	ite	cc
	rsbcc	r2, r2, #366
	subcs	r2, r2, #366
	cmp	r2, #119
	bhi	.L36
	movs	r1, #1
	b	.L68
	.size	subghz_protocol_decoder_dooya_feed, .-subghz_protocol_decoder_dooya_feed
	.section	.text.subghz_protocol_decoder_dooya_deserialize,"ax",%progbits
	.align	1
	.global	subghz_protocol_decoder_dooya_deserialize
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_decoder_dooya_deserialize, %function
subghz_protocol_decoder_dooya_deserialize:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	movs	r2, #40
	add	r0, r0, r2
	b	subghz_block_generic_deserialize_check_count_bit
	.size	subghz_protocol_decoder_dooya_deserialize, .-subghz_protocol_decoder_dooya_deserialize
	.section	.rodata.subghz_protocol_decoder_dooya_get_string.str1.1,"aMS",%progbits,1
.LC0:
	.ascii	"Up_Long\000"
.LC1:
	.ascii	"Up_Short\000"
.LC2:
	.ascii	"Down_Long\000"
.LC3:
	.ascii	"Down_Short\000"
.LC4:
	.ascii	"Stop\000"
.LC5:
	.ascii	"Up+Down\000"
.LC6:
	.ascii	"Up+Stop\000"
.LC7:
	.ascii	"Down+Stop\000"
.LC8:
	.ascii	"P2\000"
.LC9:
	.ascii	"Unknown\000"
.LC10:
	.ascii	"%s %dbit\015\012Key:0x%010llX\015\012Sn:0x%08lX\015"
	.ascii	"\012Btn:%X - %s\015\012\000"
.LC11:
	.ascii	"Ch:Single\015\012\000"
.LC12:
	.ascii	"Ch:%lu\015\012\000"
	.section	.text.subghz_protocol_decoder_dooya_get_string,"ax",%progbits
	.align	1
	.global	subghz_protocol_decoder_dooya_get_string
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_decoder_dooya_get_string, %function
subghz_protocol_decoder_dooya_get_string:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, lr}
	mov	r7, r1
	ldrd	r1, r3, [r0, #48]
	mov	r6, r0
	tst	r1, #61440
	ite	ne
	ubfxne	r2, r1, #8, #4
	moveq	r2, #255
	uxtb	r5, r1
	lsrs	r0, r1, #16
	str	r2, [r6, #72]
	ldr	r2, .L92
	ldrh	ip, [r6, #68]
	strb	r5, [r2, #11]
	orr	r0, r0, r3, lsl #16
	movs	r4, #8
	cmp	r5, #85
	strh	r4, [r2, #14]	@ movhi
	sub	sp, sp, #28
	ldr	r2, [r6, #40]
	str	r0, [r6, #64]
	strb	r5, [r6, #70]
	beq	.L83
	bhi	.L78
	cmp	r5, #51
	beq	.L84
	bhi	.L79
	cmp	r5, #17
	beq	.L85
	ldr	r4, .L92+4
	ldr	lr, .L92+52
	cmp	r5, #30
	it	ne
	movne	r4, lr
.L77:
	strd	r1, r3, [sp]
	str	r0, [sp, #8]
	strd	r5, r4, [sp, #12]
	ldr	r1, .L92+8
	mov	r3, ip
	mov	r0, r7
	bl	furi_string_cat_printf
	ldr	r2, [r6, #72]
	cmp	r2, #255
	bne	.L81
	ldr	r1, .L92+12
	mov	r0, r7
	add	sp, sp, #28
	@ sp needed
	pop	{r4, r5, r6, r7, lr}
	b	furi_string_cat_printf
.L79:
	ldr	r4, .L92+16
	ldr	lr, .L92+52
	cmp	r5, #60
	it	ne
	movne	r4, lr
	b	.L77
.L78:
	cmp	r5, #129
	beq	.L88
	bhi	.L80
	cmp	r5, #121
	beq	.L89
	ldr	r4, .L92+20
	ldr	lr, .L92+52
	cmp	r5, #128
	it	ne
	movne	r4, lr
	b	.L77
.L80:
	ldr	r4, .L92+24
	ldr	lr, .L92+52
	cmp	r5, #204
	it	ne
	movne	r4, lr
	b	.L77
.L83:
	ldr	r4, .L92+28
	b	.L77
.L84:
	ldr	r4, .L92+32
	b	.L77
.L85:
	ldr	r4, .L92+36
	b	.L77
.L88:
	ldr	r4, .L92+40
	b	.L77
.L89:
	ldr	r4, .L92+44
	b	.L77
.L81:
	ldr	r1, .L92+48
	mov	r0, r7
	add	sp, sp, #28
	@ sp needed
	pop	{r4, r5, r6, r7, lr}
	b	furi_string_cat_printf
.L93:
	.align	2
.L92:
	.word	subghz_block_generic_global
	.word	.LC1
	.word	.LC10
	.word	.LC11
	.word	.LC3
	.word	.LC6
	.word	.LC8
	.word	.LC4
	.word	.LC2
	.word	.LC0
	.word	.LC7
	.word	.LC5
	.word	.LC12
	.word	.LC9
	.size	subghz_protocol_decoder_dooya_get_string, .-subghz_protocol_decoder_dooya_get_string
	.section	.text.subghz_protocol_encoder_dooya_deserialize,"ax",%progbits
	.align	1
	.global	subghz_protocol_encoder_dooya_deserialize
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_encoder_dooya_deserialize, %function
subghz_protocol_encoder_dooya_deserialize:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	movs	r3, #128
	push	{r4, lr}
	ldr	r2, .L98
	str	r3, [r0, #16]
	mov	r4, r0
	bl	subghz_block_encoder_deserialize_pwm
	cbnz	r0, .L94
	ldr	r2, [r4, #20]
	ldr	r1, [r4, #32]
	ldr	r3, [r2]
	lsls	r1, r1, #31
	ite	mi
	movwmi	r1, #733
	movpl	r1, #366
	ubfx	r3, r3, #0, #30
	add	r3, r3, r1
	ldr	r1, [r2]
	bfi	r1, r3, #0, #30
	ldr	r3, [r4, #16]
	str	r1, [r2]
	subs	r3, r3, #1
	str	r3, [r4, #16]
.L94:
	pop	{r4, pc}
.L99:
	.align	2
.L98:
	.word	subghz_protocol_dooya_pwm
	.size	subghz_protocol_encoder_dooya_deserialize, .-subghz_protocol_encoder_dooya_deserialize
	.global	subghz_protocol_dooya
	.section	.rodata.str1.1,"aMS",%progbits,1
.LC13:
	.ascii	"Dooya\000"
	.section	.rodata.subghz_protocol_dooya,"a"
	.align	2
	.type	subghz_protocol_dooya, %object
	.size	subghz_protocol_dooya, 20
subghz_protocol_dooya:
	.word	.LC13
	.byte	1
	.space	1
	.short	942
	.word	subghz_protocol_dooya_encoder
	.word	subghz_protocol_dooya_decoder
	.space	4
	.global	subghz_protocol_dooya_encoder
	.section	.rodata.subghz_protocol_dooya_encoder,"a"
	.align	2
	.type	subghz_protocol_dooya_encoder, %object
	.size	subghz_protocol_dooya_encoder, 20
subghz_protocol_dooya_encoder:
	.word	subghz_protocol_encoder_dooya_alloc
	.word	subghz_protocol_encoder_dooya_free
	.word	subghz_protocol_encoder_dooya_deserialize
	.word	subghz_protocol_encoder_dooya_stop
	.word	subghz_protocol_encoder_dooya_yield
	.global	subghz_protocol_dooya_decoder
	.section	.rodata.subghz_protocol_dooya_decoder,"a"
	.align	2
	.type	subghz_protocol_dooya_decoder, %object
	.size	subghz_protocol_dooya_decoder, 40
subghz_protocol_dooya_decoder:
	.word	subghz_protocol_decoder_dooya_alloc
	.word	subghz_protocol_decoder_dooya_free
	.word	subghz_protocol_decoder_dooya_feed
	.word	subghz_protocol_decoder_dooya_reset
	.word	0
	.word	subghz_protocol_decoder_dooya_get_string
	.word	subghz_protocol_decoder_dooya_serialize
	.word	subghz_protocol_decoder_dooya_deserialize
	.word	subghz_protocol_decoder_dooya_get_hash_data
	.word	0
	.section	.rodata.subghz_protocol_dooya_pwm,"a"
	.align	1
	.type	subghz_protocol_dooya_pwm, %object
	.size	subghz_protocol_dooya_pwm, 26
subghz_protocol_dooya_pwm:
	.short	366
	.short	733
	.short	733
	.short	366
	.byte	1
	.space	1
	.byte	40
	.byte	3
	.space	6
	.short	8796
	.short	4758
	.short	1466
	.space	2
@ The same code is also used as:
	.global	subghz_protocol_decoder_holtek_deserialize
	.thumb_set	subghz_protocol_decoder_holtek_deserialize, subghz_protocol_decoder_dooya_deserialize
	.global	subghz_protocol_decoder_nero_sketch_deserialize
	.thumb_set	subghz_protocol_decoder_nero_sketch_deserialize, subghz_protocol_decoder_dooya_deserialize
