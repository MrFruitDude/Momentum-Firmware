@ Main firmware build of lib/subghz/protocols/marantec.c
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
	.file	"marantec.c"
	.text
	.section	.text.subghz_protocol_encoder_marantec_alloc,"ax",%progbits
	.align	1
	.global	subghz_protocol_encoder_marantec_alloc
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_encoder_marantec_alloc, %function
subghz_protocol_encoder_marantec_alloc:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	ldr	r0, .L14
	movs	r3, #3
	mov	r2, #256
	movs	r1, #72
	b	subghz_block_encoder_alloc
.L15:
	.align	2
.L14:
	.word	subghz_protocol_marantec
	.size	subghz_protocol_encoder_marantec_alloc, .-subghz_protocol_encoder_marantec_alloc
	.section	.text.subghz_protocol_decoder_marantec_alloc,"ax",%progbits
	.align	1
	.global	subghz_protocol_decoder_marantec_alloc
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_decoder_marantec_alloc, %function
subghz_protocol_decoder_marantec_alloc:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	ldr	r0, .L19
	movs	r1, #96
	b	subghz_block_decoder_alloc
.L20:
	.align	2
.L19:
	.word	subghz_protocol_marantec
	.size	subghz_protocol_decoder_marantec_alloc, .-subghz_protocol_decoder_marantec_alloc
	.section	.text.subghz_protocol_decoder_marantec_feed,"ax",%progbits
	.align	1
	.global	subghz_protocol_decoder_marantec_feed
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_decoder_marantec_feed, %function
subghz_protocol_decoder_marantec_feed:
	@ args = 0, pretend = 0, frame = 16
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r2, r3, r4, lr}
	ldr	r3, [r0, #16]
	str	r2, [sp, #4]
	mov	r4, r0
	cbz	r3, .L23
	cmp	r3, #2
	beq	.L24
.L22:
	add	sp, sp, #16
	@ sp needed
	pop	{r4, pc}
.L23:
	cmp	r1, #0
	bne	.L22
	ldr	r2, [sp, #4]
	movw	r3, #9999
	cmp	r2, r3
	ldr	r3, [sp, #4]
	itete	ls
	rsbls	r3, r3, #9984
	subhi	r3, r3, #9984
	addls	r3, r3, #16
	subhi	r3, r3, #16
	cmp	r3, #1600
	bcs	.L22
	movs	r3, #2
	str	r3, [r0, #16]
.L36:
	movs	r2, #1
	movs	r3, #0
	strd	r2, [r4, #24]
	ldrb	r0, [r4, #88]	@ zero_extendqisi2
	movs	r3, #1
	strb	r3, [r4, #32]
	add	r2, r4, #88
	movs	r3, #0
	movs	r1, #8
	add	sp, sp, #16
	@ sp needed
	pop	{r4, lr}
	b	manchester_advance
.L24:
	ldr	r3, [sp, #4]
	cbnz	r1, .L28
	cmp	r3, #1000
	ldr	r3, [sp, #4]
	ite	cc
	rsbcc	r3, r3, #1000
	subcs	r3, r3, #1000
	cmp	r3, #199
	bls	.L43
	ldr	r3, [sp, #4]
	cmp	r3, #2000
	ldr	r3, [sp, #4]
	ite	cc
	rsbcc	r3, r3, #2000
	subcs	r3, r3, #2000
	cmp	r3, #199
	bls	.L44
	ldr	r2, [sp, #4]
	movw	r3, #4199
	cmp	r2, r3
	bls	.L34
	ldrb	r3, [r0, #32]	@ zero_extendqisi2
	cmp	r3, #49
	bne	.L36
	ldrd	r0, [r0, #24]
	strh	r3, [r4, #68]	@ movhi
	ldr	r3, [r4, #4]
	strd	r0, [r4, #48]
	cmp	r3, #0
	beq	.L36
	ldr	r1, [r4, #8]
	mov	r0, r4
	blx	r3
	b	.L36
.L34:
	movs	r3, #0
	str	r3, [r4, #16]
	b	.L22
.L28:
	cmp	r3, #1000
	ldr	r3, [sp, #4]
	ite	cc
	rsbcc	r3, r3, #1000
	subcs	r3, r3, #1000
	cmp	r3, #199
	bls	.L45
	ldr	r3, [sp, #4]
	cmp	r3, #2000
	ldr	r3, [sp, #4]
	ite	cc
	rsbcc	r3, r3, #2000
	subcs	r3, r3, #2000
	cmp	r3, #199
	bhi	.L34
	movs	r1, #6
.L31:
	ldrb	r0, [r4, #88]	@ zero_extendqisi2
	add	r3, sp, #15
	add	r2, r4, #88
	bl	manchester_advance
	cmp	r0, #0
	beq	.L22
	ldrd	r3, r2, [r4, #24]
	ldrb	r1, [sp, #15]	@ zero_extendqisi2
	adds	r3, r3, r3
	orr	r3, r3, r1
	adcs	r2, r2, r2
	strd	r3, r2, [r4, #24]
	ldrb	r3, [r4, #32]	@ zero_extendqisi2
	adds	r3, r3, #1
	strb	r3, [r4, #32]
	b	.L22
.L43:
	movs	r1, #0
	b	.L31
.L44:
	movs	r1, #4
	b	.L31
.L45:
	movs	r1, #2
	b	.L31
	.size	subghz_protocol_decoder_marantec_feed, .-subghz_protocol_decoder_marantec_feed
	.section	.text.subghz_protocol_decoder_marantec_deserialize,"ax",%progbits
	.align	1
	.global	subghz_protocol_decoder_marantec_deserialize
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_decoder_marantec_deserialize, %function
subghz_protocol_decoder_marantec_deserialize:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	movs	r2, #49
	adds	r0, r0, #40
	b	subghz_block_generic_deserialize_check_count_bit
	.size	subghz_protocol_decoder_marantec_deserialize, .-subghz_protocol_decoder_marantec_deserialize
	.section	.text.subghz_protocol_encoder_marantec_deserialize,"ax",%progbits
	.align	1
	.global	subghz_protocol_encoder_marantec_deserialize
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_encoder_marantec_deserialize, %function
subghz_protocol_encoder_marantec_deserialize:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r4, r5, r6, lr}
	movs	r2, #49
	mov	r4, r0
	bl	subghz_block_encoder_deserialize
	mov	r6, r0
	cbnz	r0, .L55
	ldrd	r2, r3, [r4, #32]
	lsrs	r5, r2, #12
	ubfx	r1, r2, #16, #4
	orr	r5, r5, r3, lsl #20
	strb	r1, [r4, #54]
	bic	r5, r5, #255
	ubfx	r1, r2, #8, #8
	orrs	r5, r5, r1
	mov	r1, #1000
	str	r5, [r4, #48]
	str	r1, [sp, #4]
	ldrb	r1, [r4, #52]	@ zero_extendqisi2
	str	r1, [sp]
	mov	r1, r0
	ldr	r0, [r4, #20]
	bl	subghz_block_upload_manchester
	ldr	r2, [r4, #20]
	ldr	r3, .L61
	str	r3, [r2]
	ldrb	r3, [r0, #-1]	@ zero_extendqisi2
	and	r3, r3, #192
	cmp	r3, #128
	it	ne
	subne	r0, r0, #4
	subs	r3, r0, r2
	asrs	r3, r3, #2
	str	r3, [r4, #16]
	movs	r3, #0
	str	r3, [r4, #12]
	movs	r3, #1
	strb	r3, [r4, #4]
.L55:
	mov	r0, r6
	add	sp, sp, #8
	@ sp needed
	pop	{r4, r5, r6, pc}
.L62:
	.align	2
.L61:
	.word	1073751824
	.size	subghz_protocol_encoder_marantec_deserialize, .-subghz_protocol_encoder_marantec_deserialize
	.section	.text.subghz_protocol_marantec_crc8,"ax",%progbits
	.align	1
	.global	subghz_protocol_marantec_crc8
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_marantec_crc8, %function
subghz_protocol_marantec_crc8:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	mov	r2, r0
	add	r1, r1, r0
	movs	r0, #1
.L64:
	cmp	r2, r1
	bne	.L68
	pop	{r4, pc}
.L68:
	ldrb	r3, [r2], #1	@ zero_extendqisi2
	movs	r4, #8
	eors	r0, r0, r3
.L67:
	tst	r0, #128
	lsl	r3, r0, #1
	it	ne
	eorne	r3, r3, #29
	subs	r4, r4, #1
	uxtb	r0, r3
	bne	.L67
	b	.L64
	.size	subghz_protocol_marantec_crc8, .-subghz_protocol_marantec_crc8
	.section	.rodata.subghz_protocol_decoder_marantec_get_string.str1.1,"aMS",%progbits,1
.LC0:
	.ascii	"Valid\000"
.LC1:
	.ascii	"Invalid\000"
.LC2:
	.ascii	"%s %db\015\012Key: 0x%lX%08lX\015\012Sn: 0x%07lX \015"
	.ascii	"\012CRC: 0x%02X - %s\015\012Btn: %X\015\012\000"
	.section	.text.subghz_protocol_decoder_marantec_get_string,"ax",%progbits
	.align	1
	.global	subghz_protocol_decoder_marantec_get_string
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_decoder_marantec_get_string, %function
subghz_protocol_decoder_marantec_get_string:
	@ args = 0, pretend = 0, frame = 8
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, r8, r9, lr}
	ldrd	r6, r7, [r0, #48]
	lsrs	r2, r6, #8
	lsrs	r3, r6, #12
	orr	r2, r2, r7, lsl #24
	ubfx	r9, r6, #16, #4
	orr	r3, r3, r7, lsl #20
	sub	sp, sp, #36
	mov	r4, r0
	strb	r9, [r0, #70]
	bic	r3, r3, #255
	uxtb	r0, r2
	orr	r5, r3, r0
	lsrs	r3, r7, #16
	mov	r8, r1
	strb	r3, [sp, #24]
	ubfx	r1, r6, #16, #8
	lsrs	r3, r7, #8
	str	r5, [r4, #64]
	strb	r3, [sp, #25]
	strb	r1, [sp, #28]
	lsrs	r3, r6, #24
	movs	r1, #6
	add	r0, sp, #24
	strb	r3, [sp, #27]
	strb	r2, [sp, #29]
	strb	r7, [sp, #26]
	bl	subghz_protocol_marantec_crc8
	ldr	r3, .L73
	movs	r2, #4
	strb	r9, [r3, #11]
	strh	r2, [r3, #14]	@ movhi
	and	r1, r6, #255
	ldr	r2, [r4, #40]
	ldrh	r3, [r4, #68]
	ldr	r4, .L73+4
	cmp	r0, r1
	ldr	r1, .L73+8
	it	eq
	moveq	r1, r4
	strd	r1, r9, [sp, #16]
	strd	r5, r0, [sp, #8]
	strd	r7, r6, [sp]
	ldr	r1, .L73+12
	mov	r0, r8
	bl	furi_string_cat_printf
	add	sp, sp, #36
	@ sp needed
	pop	{r4, r5, r6, r7, r8, r9, pc}
.L74:
	.align	2
.L73:
	.word	subghz_block_generic_global
	.word	.LC0
	.word	.LC1
	.word	.LC2
	.size	subghz_protocol_decoder_marantec_get_string, .-subghz_protocol_decoder_marantec_get_string
	.global	subghz_protocol_marantec
	.section	.rodata.str1.1,"aMS",%progbits,1
.LC3:
	.ascii	"Marantec\000"
	.section	.rodata.subghz_protocol_marantec,"a"
	.align	2
	.type	subghz_protocol_marantec, %object
	.size	subghz_protocol_marantec, 20
subghz_protocol_marantec:
	.word	.LC3
	.byte	1
	.space	1
	.short	938
	.word	subghz_protocol_marantec_encoder
	.word	subghz_protocol_marantec_decoder
	.space	4
	.global	subghz_protocol_marantec_encoder
	.section	.rodata.subghz_protocol_marantec_encoder,"a"
	.align	2
	.type	subghz_protocol_marantec_encoder, %object
	.size	subghz_protocol_marantec_encoder, 20
subghz_protocol_marantec_encoder:
	.word	subghz_protocol_encoder_marantec_alloc
	.word	subghz_protocol_encoder_marantec_free
	.word	subghz_protocol_encoder_marantec_deserialize
	.word	subghz_protocol_encoder_marantec_stop
	.word	subghz_protocol_encoder_marantec_yield
	.global	subghz_protocol_marantec_decoder
	.section	.rodata.subghz_protocol_marantec_decoder,"a"
	.align	2
	.type	subghz_protocol_marantec_decoder, %object
	.size	subghz_protocol_marantec_decoder, 40
subghz_protocol_marantec_decoder:
	.word	subghz_protocol_decoder_marantec_alloc
	.word	subghz_protocol_decoder_marantec_free
	.word	subghz_protocol_decoder_marantec_feed
	.word	subghz_protocol_decoder_marantec_reset
	.word	0
	.word	subghz_protocol_decoder_marantec_get_string
	.word	subghz_protocol_decoder_marantec_serialize
	.word	subghz_protocol_decoder_marantec_deserialize
	.word	subghz_protocol_decoder_marantec_get_hash_data
	.word	0
