@ Main firmware build of lib/subghz/protocols/magellan.c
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
	.file	"magellan.c"
	.text
	.section	.text.subghz_protocol_encoder_magellan_alloc,"ax",%progbits
	.align	1
	.global	subghz_protocol_encoder_magellan_alloc
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_encoder_magellan_alloc, %function
subghz_protocol_encoder_magellan_alloc:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	ldr	r0, .L15
	movs	r3, #3
	mov	r2, #256
	movs	r1, #72
	b	subghz_block_encoder_alloc
.L16:
	.align	2
.L15:
	.word	subghz_protocol_magellan
	.size	subghz_protocol_encoder_magellan_alloc, .-subghz_protocol_encoder_magellan_alloc
	.section	.text.subghz_protocol_encoder_magellan_deserialize,"ax",%progbits
	.align	1
	.global	subghz_protocol_encoder_magellan_deserialize
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_encoder_magellan_deserialize, %function
subghz_protocol_encoder_magellan_deserialize:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r4, r5, r6, lr}
	movs	r2, #32
	mov	r4, r0
	bl	subghz_block_encoder_deserialize
	mov	r5, r0
	cbnz	r0, .L19
	ldr	r3, [r4, #20]
	ldr	r2, .L21
	mov	r0, r3
	movs	r6, #1
	str	r2, [r0], #8
	ldr	r2, .L21+4
	str	r2, [r3, #4]
	movs	r1, #12
	movs	r2, #200
	bl	subghz_block_upload_pairs
	ldr	r2, .L21+8
	str	r6, [sp]
	movs	r3, #4
	mov	r1, r6
	bl	subghz_block_upload_edges
	str	r6, [sp, #4]
	ldrb	r3, [r4, #52]	@ zero_extendqisi2
	str	r3, [sp]
	ldrd	r2, [r4, #32]
	ldr	r1, .L21+12
	bl	subghz_block_upload_bits
	ldr	r2, .L21+16
	ldr	r3, .L21+20
	strd	r2, r3, [r0]
	ldr	r2, [r4, #20]
	strb	r6, [r4, #4]
	add	r3, r0, #8
	subs	r3, r3, r2
	asrs	r3, r3, #2
	str	r3, [r4, #16]
.L19:
	mov	r0, r5
	add	sp, sp, #8
	@ sp needed
	pop	{r4, r5, r6, pc}
.L22:
	.align	2
.L21:
	.word	-2147482848
	.word	1073742024
	.word	start.0
	.word	subghz_protocol_magellan_bits
	.word	-2147483448
	.word	1073781824
	.size	subghz_protocol_encoder_magellan_deserialize, .-subghz_protocol_encoder_magellan_deserialize
	.section	.text.subghz_protocol_decoder_magellan_alloc,"ax",%progbits
	.align	1
	.global	subghz_protocol_decoder_magellan_alloc
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_decoder_magellan_alloc, %function
subghz_protocol_decoder_magellan_alloc:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	ldr	r0, .L24
	movs	r1, #96
	b	subghz_block_decoder_alloc
.L25:
	.align	2
.L24:
	.word	subghz_protocol_magellan
	.size	subghz_protocol_decoder_magellan_alloc, .-subghz_protocol_decoder_magellan_alloc
	.section	.rodata.subghz_protocol_decoder_magellan_get_string.str1.1,"aMS",%progbits,1
.LC0:
	.ascii	"Nothing\000"
.LC1:
	.ascii	"Door\000"
.LC2:
	.ascii	"Motion\000"
.LC3:
	.ascii	"Smoke Alarm\000"
.LC4:
	.ascii	"REM1\000"
.LC5:
	.ascii	"Unknown\000"
.LC6:
	.ascii	"Reset\000"
.LC7:
	.ascii	"Arm1\000"
.LC8:
	.ascii	"Sealed\000"
.LC9:
	.ascii	"Btn1\000"
.LC10:
	.ascii	"Alarm\000"
.LC11:
	.ascii	"Btn2\000"
.LC12:
	.ascii	"Tamper\000"
.LC13:
	.ascii	"Btn3\000"
.LC14:
	.ascii	"Alarm + Tamper\000"
.LC15:
	.ascii	"LowBatt\000"
.LC16:
	.ascii	"BattOk\000"
.LC17:
	.ascii	"Learn\000"
.LC18:
	.ascii	"%s %dbit\015\012Key:0x%08lX\015\012Sn:%03ld%03ld, E"
	.ascii	"vent:0x%02X\015\012Stat:\000"
.LC19:
	.ascii	"Off1\000"
.LC20:
	.ascii	"%s - %s\000"
.LC21:
	.ascii	"REM2\000"
	.section	.text.subghz_protocol_decoder_magellan_get_string,"ax",%progbits
	.align	1
	.global	subghz_protocol_decoder_magellan_get_string
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_decoder_magellan_get_string, %function
subghz_protocol_decoder_magellan_get_string:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r2, r3, r4, r5, r6, lr}
	mov	r4, r0
	mov	r5, r1
	ldrd	r0, r1, [r0, #48]
	lsrs	r0, r0, #8
	movs	r2, #24
	orr	r0, r0, r1, lsl #24
	lsrs	r1, r1, #8
	bl	subghz_protocol_blocks_reverse_key
	movs	r6, #8
	ldr	r1, .L56
	uxth	r3, r0
	str	r3, [r4, #64]
	ubfx	r2, r0, #16, #8
	lsrs	r3, r3, r6
	uxtb	r0, r0
	strb	r2, [r1, #11]
	strb	r2, [r4, #70]
	strh	r6, [r1, #14]	@ movhi
	str	r0, [sp, #8]
	str	r2, [sp, #12]
	str	r3, [sp, #4]
	ldr	r3, [r4, #48]
	str	r3, [sp]
	ldrh	r3, [r4, #68]
	ldr	r1, .L56+4
	ldr	r2, [r4, #40]
	mov	r0, r5
	bl	furi_string_cat_printf
	ldrb	r1, [r4, #70]	@ zero_extendqisi2
	lsrs	r3, r1, #4
	cmp	r3, #6
	bhi	.L30
	tbb	[pc, r3]
.L32:
	.byte	(.L49-.L32)/2
	.byte	(.L37-.L32)/2
	.byte	(.L36-.L32)/2
	.byte	(.L35-.L32)/2
	.byte	(.L34-.L32)/2
	.byte	(.L33-.L32)/2
	.byte	(.L31-.L32)/2
	.p2align 1
.L37:
	ldr	r2, .L56+8
.L38:
	and	r1, r1, #15
	cmp	r1, #11
	bhi	.L39
	tbb	[pc, r1]
.L41:
	.byte	(.L48-.L41)/2
	.byte	(.L47-.L41)/2
	.byte	(.L46-.L41)/2
	.byte	(.L45-.L41)/2
	.byte	(.L39-.L41)/2
	.byte	(.L39-.L41)/2
	.byte	(.L39-.L41)/2
	.byte	(.L39-.L41)/2
	.byte	(.L44-.L41)/2
	.byte	(.L50-.L41)/2
	.byte	(.L42-.L41)/2
	.byte	(.L40-.L41)/2
	.p2align 1
.L36:
	ldr	r2, .L56+12
	b	.L38
.L35:
	ldr	r2, .L56+16
	b	.L38
.L34:
	ldr	r2, .L56+20
	b	.L38
.L33:
	ldr	r3, .L56+24
	ldr	r2, .L56+20
.L43:
	ldr	r1, .L56+28
	mov	r0, r5
	add	sp, sp, #16
	@ sp needed
	pop	{r4, r5, r6, lr}
	b	furi_string_cat_printf
.L31:
	ldr	r3, .L56+24
	ldr	r2, .L56+32
	b	.L43
.L30:
	ldr	r2, .L56+36
	b	.L38
.L49:
	ldr	r2, .L56+40
	b	.L38
.L44:
	ldr	r3, .L56+44
	b	.L43
.L48:
	tst	r3, #12
	ldr	r1, .L56+48
	ldr	r3, .L56+52
.L55:
	it	ne
	movne	r3, r1
	b	.L43
.L47:
	tst	r3, #12
	ldr	r1, .L56+56
	ldr	r3, .L56+60
	b	.L55
.L46:
	tst	r3, #12
	ldr	r1, .L56+64
	ldr	r3, .L56+68
	b	.L55
.L45:
	tst	r3, #12
	ldr	r1, .L56+72
	ldr	r3, .L56+76
	b	.L55
.L42:
	ldr	r3, .L56+80
	b	.L43
.L40:
	ldr	r3, .L56+84
	b	.L43
.L39:
	ldr	r3, .L56+36
	b	.L43
.L50:
	ldr	r3, .L56+88
	b	.L43
.L57:
	.align	2
.L56:
	.word	subghz_block_generic_global
	.word	.LC18
	.word	.LC1
	.word	.LC2
	.word	.LC3
	.word	.LC4
	.word	.LC19
	.word	.LC20
	.word	.LC21
	.word	.LC5
	.word	.LC0
	.word	.LC6
	.word	.LC7
	.word	.LC8
	.word	.LC9
	.word	.LC10
	.word	.LC11
	.word	.LC12
	.word	.LC13
	.word	.LC14
	.word	.LC16
	.word	.LC17
	.word	.LC15
	.size	subghz_protocol_decoder_magellan_get_string, .-subghz_protocol_decoder_magellan_get_string
	.section	.text.subghz_protocol_magellan_crc8,"ax",%progbits
	.align	1
	.global	subghz_protocol_magellan_crc8
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_magellan_crc8, %function
subghz_protocol_magellan_crc8:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	mov	r2, r0
	add	r1, r1, r0
	movs	r0, #0
.L59:
	cmp	r2, r1
	bne	.L63
	pop	{r4, pc}
.L63:
	ldrb	r3, [r2], #1	@ zero_extendqisi2
	movs	r4, #8
	eors	r0, r0, r3
.L62:
	tst	r0, #128
	lsl	r3, r0, #1
	it	ne
	eorne	r3, r3, #49
	subs	r4, r4, #1
	uxtb	r0, r3
	bne	.L62
	b	.L59
	.size	subghz_protocol_magellan_crc8, .-subghz_protocol_magellan_crc8
	.section	.text.subghz_protocol_decoder_magellan_feed,"ax",%progbits
	.align	1
	.global	subghz_protocol_decoder_magellan_feed
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_decoder_magellan_feed, %function
subghz_protocol_decoder_magellan_feed:
	@ args = 0, pretend = 0, frame = 8
	@ frame_needed = 0, uses_anonymous_args = 0
	ldr	r3, [r0, #16]
	push	{r0, r1, r2, r4, r5, r6, r7, lr}
	mov	r4, r0
	cmp	r3, #4
	bhi	.L65
	tbb	[pc, r3]
.L68:
	.byte	(.L72-.L68)/2
	.byte	(.L71-.L68)/2
	.byte	(.L70-.L68)/2
	.byte	(.L69-.L68)/2
	.byte	(.L67-.L68)/2
	.p2align 1
.L72:
	cbz	r1, .L65
	cmp	r2, #199
	ite	ls
	rsbls	r3, r2, #200
	subhi	r3, r2, #200
	cmp	r3, #99
	bhi	.L65
	movs	r3, #1
	strd	r3, r2, [r4, #16]
	movs	r3, #0
.L117:
	strh	r3, [r4, #88]	@ movhi
	b	.L65
.L71:
	cbz	r1, .L75
.L84:
	str	r2, [r4, #20]
.L65:
	add	sp, sp, #12
	@ sp needed
	pop	{r4, r5, r6, r7, pc}
.L75:
	ldr	r3, [r4, #20]
	cmp	r3, #199
	ite	ls
	rsbls	r3, r3, #200
	subhi	r3, r3, #200
	cmp	r3, #99
	bhi	.L78
	cmp	r2, #199
	bhi	.L79
	rsb	r2, r2, #200
	cmp	r2, #99
	bls	.L80
.L78:
	movs	r3, #0
	b	.L116
.L79:
	sub	r3, r2, #200
	cmp	r3, #99
	bhi	.L81
.L80:
	ldrh	r3, [r4, #88]
	adds	r3, r3, #1
	b	.L117
.L81:
	cmp	r2, #400
	ite	cc
	rsbcc	r2, r2, #400
	subcs	r2, r2, #400
	cmp	r2, #199
	bhi	.L78
	ldrh	r3, [r4, #88]
	cmp	r3, #10
	bls	.L78
	movs	r3, #2
.L116:
	str	r3, [r4, #16]
	b	.L65
.L70:
	cmp	r1, #0
	bne	.L84
	ldr	r3, [r4, #20]
	cmp	r3, #1200
	ite	cc
	rsbcc	r3, r3, #1200
	subcs	r3, r3, #1200
	cmp	r3, #300
	bcs	.L78
	cmp	r2, #400
	ite	cc
	rsbcc	r2, r2, #400
	subcs	r2, r2, #400
	cmp	r2, #199
	bhi	.L78
	movs	r3, #3
	str	r3, [r4, #16]
	movs	r2, #0
	movs	r3, #0
	strd	r2, [r4, #24]
	movs	r3, #0
	strb	r3, [r4, #32]
	b	.L65
.L69:
	cmp	r1, #0
	beq	.L78
	str	r2, [r4, #20]
	movs	r3, #4
	b	.L116
.L67:
	cmp	r1, #0
	bne	.L78
	ldr	r3, [r4, #20]
	cmp	r3, #199
	bhi	.L89
	rsb	r3, r3, #200
	cmp	r3, #99
	bls	.L90
.L91:
	cmp	r2, #1200
	bcc	.L78
	ldrb	r6, [r4, #32]	@ zero_extendqisi2
	cmp	r6, #32
	bne	.L101
	ldrd	r5, r7, [r4, #24]
	lsrs	r3, r5, #24
	strb	r3, [sp, #4]
	lsrs	r3, r5, #16
	strb	r3, [sp, #5]
	movs	r1, #3
	lsrs	r3, r5, #8
	add	r0, sp, #4
	strb	r3, [sp, #6]
	bl	subghz_protocol_magellan_crc8
	and	r3, r5, #255
	cmp	r3, r0
	bne	.L101
	ldr	r3, [r4, #4]
	strh	r6, [r4, #68]	@ movhi
	strd	r5, r7, [r4, #48]
	cbz	r3, .L101
	ldr	r1, [r4, #8]
	mov	r0, r4
	blx	r3
.L101:
	movs	r3, #0
	movs	r2, #0
	strd	r2, [r4, #24]
	movs	r3, #0
	strb	r3, [r4, #32]
	b	.L116
.L89:
	sub	r1, r3, #200
	cmp	r1, #99
	bhi	.L92
.L90:
	cmp	r2, #400
	bcs	.L93
	rsb	r2, r2, #400
	cmp	r2, #99
	bhi	.L78
.L94:
	movs	r1, #1
.L119:
	add	r0, r4, #16
	bl	subghz_protocol_blocks_add_bit
	movs	r3, #3
	b	.L116
.L93:
	sub	r3, r2, #400
	cmp	r3, #99
	bhi	.L91
	b	.L94
.L92:
	cmp	r3, #400
	ite	cc
	rsbcc	r3, r3, #400
	subcs	r3, r3, #400
	cmp	r3, #99
	bhi	.L91
	cmp	r2, #199
	bhi	.L98
	rsb	r2, r2, #200
	cmp	r2, #99
	bhi	.L78
.L99:
	movs	r1, #0
	b	.L119
.L98:
	sub	r3, r2, #200
	cmp	r3, #99
	bhi	.L91
	b	.L99
	.size	subghz_protocol_decoder_magellan_feed, .-subghz_protocol_decoder_magellan_feed
	.section	.rodata.start.0,"a"
	.align	1
	.type	start.0, %object
	.size	start.0, 8
start.0:
	.short	200
	.short	400
	.short	1200
	.short	400
	.section	.rodata.subghz_protocol_magellan_bits,"a"
	.align	1
	.type	subghz_protocol_magellan_bits, %object
	.size	subghz_protocol_magellan_bits, 10
subghz_protocol_magellan_bits:
	.short	400
	.short	200
	.short	200
	.short	400
	.byte	1
	.space	1
	.global	subghz_protocol_magellan
	.section	.rodata.str1.1,"aMS",%progbits,1
.LC22:
	.ascii	"Magellan\000"
	.section	.rodata.subghz_protocol_magellan,"a"
	.align	2
	.type	subghz_protocol_magellan, %object
	.size	subghz_protocol_magellan, 20
subghz_protocol_magellan:
	.word	.LC22
	.byte	1
	.space	1
	.short	938
	.word	subghz_protocol_magellan_encoder
	.word	subghz_protocol_magellan_decoder
	.byte	4
	.space	3
	.global	subghz_protocol_magellan_encoder
	.section	.rodata.subghz_protocol_magellan_encoder,"a"
	.align	2
	.type	subghz_protocol_magellan_encoder, %object
	.size	subghz_protocol_magellan_encoder, 20
subghz_protocol_magellan_encoder:
	.word	subghz_protocol_encoder_magellan_alloc
	.word	subghz_protocol_encoder_magellan_free
	.word	subghz_protocol_encoder_magellan_deserialize
	.word	subghz_protocol_encoder_magellan_stop
	.word	subghz_protocol_encoder_magellan_yield
	.global	subghz_protocol_magellan_decoder
	.section	.rodata.subghz_protocol_magellan_decoder,"a"
	.align	2
	.type	subghz_protocol_magellan_decoder, %object
	.size	subghz_protocol_magellan_decoder, 40
subghz_protocol_magellan_decoder:
	.word	subghz_protocol_decoder_magellan_alloc
	.word	subghz_protocol_decoder_magellan_free
	.word	subghz_protocol_decoder_magellan_feed
	.word	subghz_protocol_decoder_magellan_reset
	.word	0
	.word	subghz_protocol_decoder_magellan_get_string
	.word	subghz_protocol_decoder_magellan_serialize
	.word	subghz_protocol_decoder_magellan_deserialize
	.word	subghz_protocol_decoder_magellan_get_hash_data
	.word	0
