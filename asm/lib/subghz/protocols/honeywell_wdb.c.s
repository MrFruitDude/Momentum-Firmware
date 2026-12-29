@ Main firmware build of lib/subghz/protocols/honeywell_wdb.c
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
	.file	"honeywell_wdb.c"
	.text
	.section	.text.subghz_protocol_encoder_honeywell_wdb_alloc,"ax",%progbits
	.align	1
	.global	subghz_protocol_encoder_honeywell_wdb_alloc
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_encoder_honeywell_wdb_alloc, %function
subghz_protocol_encoder_honeywell_wdb_alloc:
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
	.word	subghz_protocol_honeywell_wdb
	.size	subghz_protocol_encoder_honeywell_wdb_alloc, .-subghz_protocol_encoder_honeywell_wdb_alloc
	.section	.text.subghz_protocol_encoder_honeywell_wdb_deserialize,"ax",%progbits
	.align	1
	.global	subghz_protocol_encoder_honeywell_wdb_deserialize
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_encoder_honeywell_wdb_deserialize, %function
subghz_protocol_encoder_honeywell_wdb_deserialize:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	ldr	r2, .L20
	b	subghz_block_encoder_deserialize_pwm
.L21:
	.align	2
.L20:
	.word	subghz_protocol_honeywell_wdb_pwm
	.size	subghz_protocol_encoder_honeywell_wdb_deserialize, .-subghz_protocol_encoder_honeywell_wdb_deserialize
	.section	.text.subghz_protocol_decoder_honeywell_wdb_alloc,"ax",%progbits
	.align	1
	.global	subghz_protocol_decoder_honeywell_wdb_alloc
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_decoder_honeywell_wdb_alloc, %function
subghz_protocol_decoder_honeywell_wdb_alloc:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	ldr	r0, .L23
	movs	r1, #104
	b	subghz_block_decoder_alloc
.L24:
	.align	2
.L23:
	.word	subghz_protocol_honeywell_wdb
	.size	subghz_protocol_decoder_honeywell_wdb_alloc, .-subghz_protocol_decoder_honeywell_wdb_alloc
	.section	.text.subghz_protocol_decoder_honeywell_wdb_feed,"ax",%progbits
	.align	1
	.global	subghz_protocol_decoder_honeywell_wdb_feed
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_decoder_honeywell_wdb_feed, %function
subghz_protocol_decoder_honeywell_wdb_feed:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, lr}
	ldr	r3, [r0, #16]
	cmp	r3, #2
	mov	r4, r0
	beq	.L26
	cmp	r3, #3
	beq	.L27
	cmp	r3, #0
	bne	.L25
	cmp	r1, #0
	bne	.L25
	cmp	r2, #480
	ite	cc
	rsbcc	r2, r2, #480
	subcs	r2, r2, #480
	cmp	r2, #59
	bhi	.L25
	movs	r3, #0
	strb	r3, [r0, #32]
	movs	r2, #0
	movs	r3, #0
	strd	r2, [r0, #24]
.L59:
	movs	r3, #2
	b	.L57
.L26:
	cbz	r1, .L31
	cmp	r2, #480
	ite	cc
	rsbcc	r3, r2, #480
	subcs	r3, r2, #480
	cmp	r3, #59
	bhi	.L34
	ldrb	r3, [r0, #32]	@ zero_extendqisi2
	cmp	r3, #48
	bne	.L31
	ldrd	r5, r1, [r0, #24]
	lsrs	r0, r5, #1
	orr	r0, r0, r1, lsl #31
	movs	r2, #47
	lsrs	r1, r1, #1
	bl	subghz_protocol_blocks_get_parity
	and	r5, r5, #1
	cmp	r5, r0
	bne	.L31
	ldrd	r2, [r4, #24]
	strd	r2, [r4, #48]
	ldrb	r3, [r4, #32]	@ zero_extendqisi2
	strh	r3, [r4, #68]	@ movhi
	ldr	r3, [r4, #4]
	cbz	r3, .L31
	ldr	r1, [r4, #8]
	mov	r0, r4
	blx	r3
.L31:
	movs	r3, #0
.L57:
	str	r3, [r4, #16]
.L25:
	pop	{r3, r4, r5, pc}
.L34:
	str	r2, [r0, #20]
	movs	r3, #3
	b	.L57
.L27:
	cmp	r1, #0
	bne	.L31
	ldr	r3, [r0, #20]
	cmp	r3, #159
	bhi	.L37
	rsb	r3, r3, #160
	cmp	r3, #59
	bhi	.L31
.L60:
	cmp	r2, #320
	ite	cc
	rsbcc	r2, r2, #320
	subcs	r2, r2, #320
	cmp	r2, #59
	bhi	.L31
	movs	r1, #0
.L58:
	add	r0, r4, #16
	bl	subghz_protocol_blocks_add_bit
	b	.L59
.L37:
	sub	r1, r3, #160
	cmp	r1, #59
	bls	.L60
	cmp	r3, #320
	ite	cc
	rsbcc	r3, r3, #320
	subcs	r3, r3, #320
	cmp	r3, #59
	bhi	.L31
	cmp	r2, #159
	ite	ls
	rsbls	r2, r2, #160
	subhi	r2, r2, #160
	cmp	r2, #59
	bhi	.L31
	movs	r1, #1
	b	.L58
	.size	subghz_protocol_decoder_honeywell_wdb_feed, .-subghz_protocol_decoder_honeywell_wdb_feed
	.section	.text.subghz_protocol_decoder_honeywell_wdb_deserialize,"ax",%progbits
	.align	1
	.global	subghz_protocol_decoder_honeywell_wdb_deserialize
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_decoder_honeywell_wdb_deserialize, %function
subghz_protocol_decoder_honeywell_wdb_deserialize:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	movs	r2, #48
	adds	r0, r0, #40
	b	subghz_block_generic_deserialize_check_count_bit
	.size	subghz_protocol_decoder_honeywell_wdb_deserialize, .-subghz_protocol_decoder_honeywell_wdb_deserialize
	.section	.rodata.subghz_protocol_decoder_honeywell_wdb_get_string.str1.1,"aMS",%progbits,1
.LC0:
	.ascii	"Doorbell\000"
.LC1:
	.ascii	"PIR-Motion\000"
.LC2:
	.ascii	"Unknown\000"
.LC3:
	.ascii	"Normal\000"
.LC4:
	.ascii	"High\000"
.LC5:
	.ascii	"Full\000"
.LC6:
	.ascii	"%s %dbit\015\012Key:0x%lX%08lX\015\012Sn:0x%05lX\015"
	.ascii	"\012DT:%s  Al:%s\015\012SK:%01X R:%01X LBat:%01X\015"
	.ascii	"\012\000"
	.section	.text.subghz_protocol_decoder_honeywell_wdb_get_string,"ax",%progbits
	.align	1
	.global	subghz_protocol_decoder_honeywell_wdb_get_string
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_decoder_honeywell_wdb_get_string, %function
subghz_protocol_decoder_honeywell_wdb_get_string:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	mov	r2, r0
	mov	r0, r1
	ldrd	r3, r1, [r2, #48]
	push	{r4, r5, r6, r7, lr}
	lsrs	r4, r3, #28
	orr	r4, r4, r1, lsl #4
	ubfx	r6, r4, #0, #20
	ubfx	r4, r3, #20, #2
	cmp	r4, #1
	sub	sp, sp, #36
	beq	.L67
	ldr	r5, .L71
	cmp	r4, #2
	ldr	r4, .L71+4
	it	ne
	movne	r4, r5
.L65:
	ubfx	r5, r3, #16, #2
	cmp	r5, #3
	str	r6, [r2, #64]
	str	r4, [r2, #88]
	beq	.L69
	ldr	r7, .L71+8
	cmp	r5, #0
	ldr	r5, .L71+12
	it	eq
	moveq	r5, r7
.L66:
	ubfx	ip, r3, #3, #1
	ubfx	lr, r3, #1, #1
	ubfx	r7, r3, #4, #1
	str	r5, [r2, #92]
	strb	r7, [r2, #96]
	strb	ip, [r2, #97]
	strb	lr, [r2, #98]
	strd	r1, r3, [sp]
	strd	ip, lr, [sp, #24]
	strd	r5, r7, [sp, #16]
	strd	r6, r4, [sp, #8]
	ldr	r1, .L71+16
	ldrh	r3, [r2, #68]
	ldr	r2, [r2, #40]
	bl	furi_string_cat_printf
	add	sp, sp, #36
	@ sp needed
	pop	{r4, r5, r6, r7, pc}
.L67:
	ldr	r4, .L71+20
	b	.L65
.L69:
	ldr	r5, .L71+24
	b	.L66
.L72:
	.align	2
.L71:
	.word	.LC2
	.word	.LC0
	.word	.LC3
	.word	.LC4
	.word	.LC6
	.word	.LC1
	.word	.LC5
	.size	subghz_protocol_decoder_honeywell_wdb_get_string, .-subghz_protocol_decoder_honeywell_wdb_get_string
	.global	subghz_protocol_honeywell_wdb
	.section	.rodata.str1.1,"aMS",%progbits,1
.LC7:
	.ascii	"Honeywell\000"
	.section	.rodata.subghz_protocol_honeywell_wdb,"a"
	.align	2
	.type	subghz_protocol_honeywell_wdb, %object
	.size	subghz_protocol_honeywell_wdb, 20
subghz_protocol_honeywell_wdb:
	.word	.LC7
	.byte	1
	.space	1
	.short	942
	.word	subghz_protocol_honeywell_wdb_encoder
	.word	subghz_protocol_honeywell_wdb_decoder
	.byte	4
	.space	3
	.global	subghz_protocol_honeywell_wdb_encoder
	.section	.rodata.subghz_protocol_honeywell_wdb_encoder,"a"
	.align	2
	.type	subghz_protocol_honeywell_wdb_encoder, %object
	.size	subghz_protocol_honeywell_wdb_encoder, 20
subghz_protocol_honeywell_wdb_encoder:
	.word	subghz_protocol_encoder_honeywell_wdb_alloc
	.word	subghz_protocol_encoder_honeywell_wdb_free
	.word	subghz_protocol_encoder_honeywell_wdb_deserialize
	.word	subghz_protocol_encoder_honeywell_wdb_stop
	.word	subghz_protocol_encoder_honeywell_wdb_yield
	.global	subghz_protocol_honeywell_wdb_decoder
	.section	.rodata.subghz_protocol_honeywell_wdb_decoder,"a"
	.align	2
	.type	subghz_protocol_honeywell_wdb_decoder, %object
	.size	subghz_protocol_honeywell_wdb_decoder, 40
subghz_protocol_honeywell_wdb_decoder:
	.word	subghz_protocol_decoder_honeywell_wdb_alloc
	.word	subghz_protocol_decoder_honeywell_wdb_free
	.word	subghz_protocol_decoder_honeywell_wdb_feed
	.word	subghz_protocol_decoder_honeywell_wdb_reset
	.word	0
	.word	subghz_protocol_decoder_honeywell_wdb_get_string
	.word	subghz_protocol_decoder_honeywell_wdb_serialize
	.word	subghz_protocol_decoder_honeywell_wdb_deserialize
	.word	subghz_protocol_decoder_honeywell_wdb_get_hash_data
	.word	0
	.section	.rodata.subghz_protocol_honeywell_wdb_pwm,"a"
	.align	1
	.type	subghz_protocol_honeywell_wdb_pwm, %object
	.size	subghz_protocol_honeywell_wdb_pwm, 26
subghz_protocol_honeywell_wdb_pwm:
	.short	160
	.short	320
	.short	320
	.short	160
	.byte	1
	.space	1
	.byte	48
	.byte	1
	.byte	1
	.space	5
	.short	480
	.short	480
	.space	4
@ The same code is also used as:
	.global	subghz_protocol_decoder_ido_deserialize
	.thumb_set	subghz_protocol_decoder_ido_deserialize, subghz_protocol_decoder_honeywell_wdb_deserialize
