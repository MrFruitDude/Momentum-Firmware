@ Main firmware build of lib/subghz/protocols/marantec24.c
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
	.file	"marantec24.c"
	.text
	.section	.rodata.subghz_protocol_encoder_marantec24_alloc.str1.1,"aMS",%progbits,1
.LC0:
	.ascii	"Marantec24\000"
	.section	.text.subghz_protocol_encoder_marantec24_alloc,"ax",%progbits
	.align	1
	.global	subghz_protocol_encoder_marantec24_alloc
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_encoder_marantec24_alloc, %function
subghz_protocol_encoder_marantec24_alloc:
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
	.word	subghz_protocol_marantec24
	.word	.LC0
	.size	subghz_protocol_encoder_marantec24_alloc, .-subghz_protocol_encoder_marantec24_alloc
	.section	.text.subghz_protocol_decoder_marantec24_alloc,"ax",%progbits
	.align	1
	.global	subghz_protocol_decoder_marantec24_alloc
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_decoder_marantec24_alloc, %function
subghz_protocol_decoder_marantec24_alloc:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, lr}
	movs	r0, #88
	bl	malloc
	ldr	r2, .L18
	str	r2, [r0]
	ldr	r2, .L18+4
	str	r2, [r0, #40]
	pop	{r3, pc}
.L19:
	.align	2
.L18:
	.word	subghz_protocol_marantec24
	.word	.LC0
	.size	subghz_protocol_decoder_marantec24_alloc, .-subghz_protocol_decoder_marantec24_alloc
	.section	.rodata.subghz_protocol_encoder_marantec24_deserialize.str1.1,"aMS",%progbits,1
.LC1:
	.ascii	"Repeat\000"
	.section	.text.subghz_protocol_encoder_marantec24_deserialize,"ax",%progbits
	.align	1
	.global	subghz_protocol_encoder_marantec24_deserialize
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_encoder_marantec24_deserialize, %function
subghz_protocol_encoder_marantec24_deserialize:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	movs	r2, #24
	push	{r3, r4, r5, r6, r7, r8, r9, r10, fp, lr}
	mov	r4, r0
	add	r0, r0, r2
	mov	r6, r1
	bl	subghz_block_generic_deserialize_check_count_bit
	mov	r5, r0
	cbnz	r0, .L23
	movs	r3, #1
	add	r2, r4, #8
	mov	r0, r6
	ldr	r1, .L33
	bl	flipper_format_read_uint32
	ldrd	r6, r7, [r4, #32]
	lsrs	r3, r6, #4
	orr	r3, r3, r7, lsl #28
	ldrb	r0, [r4, #52]	@ zero_extendqisi2
	str	r3, [r4, #48]
	and	r3, r6, #15
	strb	r3, [r4, #54]
	mov	r2, r5
	mov	r3, r0
.L25:
	cbnz	r3, .L29
	lsls	r0, r0, #1
	movs	r3, #1
	str	r0, [r4, #16]
	strb	r3, [r4, #4]
.L23:
	mov	r0, r5
	pop	{r3, r4, r5, r6, r7, r8, r9, r10, fp, pc}
.L26:
	cmp	r3, #1
	beq	.L31
	mov	r1, #1600
	mov	r3, #2400
.L28:
	orr	r3, r3, #1073741824
	orr	r1, r1, #-2147483648
	str	r1, [fp]
	str	r3, [lr, r10]
	mov	r3, ip
.L29:
	add	ip, r3, #-1
	rsb	r9, r3, #33
	sub	r8, r3, #33
	lsr	r1, r6, ip
	lsl	r9, r7, r9
	orr	r1, r1, r9
	lsr	r8, r7, r8
	ldr	lr, [r4, #20]
	orr	r1, r1, r8
	tst	r1, #1
	add	fp, lr, r2
	add	r10, r2, #4
	uxtb	r3, r3
	add	r2, r2, #8
	beq	.L26
	cmp	r3, #1
	beq	.L30
	mov	r1, #800
	mov	r3, #3200
	b	.L28
.L30:
	mov	r3, #800
.L27:
	orr	r3, r3, #-2147483648
	str	r3, [fp]
	ldr	r3, .L33+4
	str	r3, [lr, r10]
	mov	r3, ip
	b	.L25
.L31:
	mov	r3, #1600
	b	.L27
.L34:
	.align	2
.L33:
	.word	.LC1
	.word	1073757024
	.size	subghz_protocol_encoder_marantec24_deserialize, .-subghz_protocol_encoder_marantec24_deserialize
	.section	.text.subghz_protocol_decoder_marantec24_feed,"ax",%progbits
	.align	1
	.global	subghz_protocol_decoder_marantec24_feed
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_decoder_marantec24_feed, %function
subghz_protocol_decoder_marantec24_feed:
	@ args = 0, pretend = 0, frame = 8
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r4, lr}
	ldr	r3, [r0, #16]
	str	r2, [sp, #4]
	cmp	r3, #1
	mov	r4, r0
	beq	.L36
	cmp	r3, #2
	beq	.L37
	cbnz	r3, .L35
	cbnz	r1, .L35
	ldr	r3, [sp, #4]
	cmp	r3, #14400
	ldr	r3, [sp, #4]
	ite	cc
	rsbcc	r3, r3, #14400
	subcs	r3, r3, #14400
	cmp	r3, #800
	bcs	.L35
	movs	r3, #0
	movs	r2, #0
	strd	r2, [r0, #24]
	movs	r3, #0
	strb	r3, [r0, #32]
.L69:
	movs	r3, #1
	b	.L67
.L36:
	cbz	r1, .L41
	ldr	r3, [sp, #4]
	str	r3, [r0, #20]
	movs	r3, #2
.L67:
	str	r3, [r4, #16]
.L35:
	add	sp, sp, #8
	@ sp needed
	pop	{r4, pc}
.L41:
	movs	r3, #0
	b	.L67
.L37:
	cmp	r1, #0
	bne	.L41
	ldr	r3, [r0, #20]
	cmp	r3, #1600
	bcs	.L42
	rsb	r1, r3, #1600
	cmp	r1, #199
	bls	.L43
.L44:
	cmp	r3, #800
	ite	cc
	rsbcc	r3, r3, #800
	subcs	r3, r3, #800
	cmp	r3, #199
	bhi	.L45
	ldr	r3, [sp, #4]
	cmp	r3, #3200
	ldr	r3, [sp, #4]
	ite	cc
	rsbcc	r3, r3, #3200
	subcs	r3, r3, #3200
	cmp	r3, #199
	bhi	.L45
	movs	r1, #1
	b	.L68
.L42:
	sub	r1, r3, #1600
	cmp	r1, #199
	bhi	.L45
.L43:
	ldr	r2, [sp, #4]
	cmp	r2, #2400
	ldr	r2, [sp, #4]
	ite	cc
	rsbcc	r2, r2, #2400
	subcs	r2, r2, #2400
	cmp	r2, #199
	bhi	.L44
	movs	r1, #0
.L68:
	add	r0, r4, #16
	bl	subghz_protocol_blocks_add_bit
	b	.L69
.L45:
	ldr	r3, [sp, #4]
	cmp	r3, #14400
	ldr	r3, [sp, #4]
	ite	cc
	rsbcc	r3, r3, #14400
	subcs	r3, r3, #14400
	cmp	r3, #800
	bcs	.L41
	cmp	r1, #199
	bhi	.L54
	movs	r1, #0
	add	r0, r4, #16
	bl	subghz_protocol_blocks_add_bit
.L54:
	ldr	r3, [r4, #20]
	cmp	r3, #800
	ite	cc
	rsbcc	r3, r3, #800
	subcs	r3, r3, #800
	cmp	r3, #199
	bhi	.L57
	movs	r1, #1
	add	r0, r4, #16
	bl	subghz_protocol_blocks_add_bit
.L57:
	ldrb	r3, [r4, #32]	@ zero_extendqisi2
	cmp	r3, #24
	bne	.L59
	ldrd	r0, [r4, #24]
	strh	r3, [r4, #68]	@ movhi
	ldr	r3, [r4, #4]
	strd	r0, [r4, #48]
	cbz	r3, .L59
	ldr	r1, [r4, #8]
	mov	r0, r4
	blx	r3
.L59:
	movs	r3, #0
	movs	r2, #0
	strd	r2, [r4, #24]
	movs	r3, #0
	strb	r3, [r4, #32]
	b	.L67
	.size	subghz_protocol_decoder_marantec24_feed, .-subghz_protocol_decoder_marantec24_feed
	.section	.rodata.subghz_protocol_decoder_marantec24_get_string.str1.1,"aMS",%progbits,1
.LC2:
	.ascii	"%s %db\015\012Key: 0x%06lX\015\012Serial: 0x%05lX\015"
	.ascii	"\012Btn: %01X\000"
	.section	.text.subghz_protocol_decoder_marantec24_get_string,"ax",%progbits
	.align	1
	.global	subghz_protocol_decoder_marantec24_get_string
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_decoder_marantec24_get_string, %function
subghz_protocol_decoder_marantec24_get_string:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r2, r3, r4, r5, r6, lr}
	mov	r2, r0
	ldrd	r3, r4, [r2, #48]
	ldr	r5, .L73
	mov	r0, r1
	lsrs	r1, r3, #4
	orr	r1, r1, r4, lsl #28
	movs	r6, #4
	and	r4, r3, #15
	str	r1, [r2, #64]
	strb	r4, [r2, #70]
	strb	r4, [r5, #11]
	strh	r6, [r5, #14]	@ movhi
	strd	r1, r4, [sp, #4]
	bic	r3, r3, #-16777216
	str	r3, [sp]
	ldrh	r3, [r2, #68]
	ldr	r1, .L73+4
	ldr	r2, [r2, #40]
	bl	furi_string_cat_printf
	add	sp, sp, #16
	@ sp needed
	pop	{r4, r5, r6, pc}
.L74:
	.align	2
.L73:
	.word	subghz_block_generic_global
	.word	.LC2
	.size	subghz_protocol_decoder_marantec24_get_string, .-subghz_protocol_decoder_marantec24_get_string
	.global	subghz_protocol_marantec24
	.section	.rodata.subghz_protocol_marantec24,"a"
	.align	2
	.type	subghz_protocol_marantec24, %object
	.size	subghz_protocol_marantec24, 20
subghz_protocol_marantec24:
	.word	.LC0
	.byte	1
	.space	1
	.short	946
	.word	subghz_protocol_marantec24_encoder
	.word	subghz_protocol_marantec24_decoder
	.space	4
	.global	subghz_protocol_marantec24_encoder
	.section	.rodata.subghz_protocol_marantec24_encoder,"a"
	.align	2
	.type	subghz_protocol_marantec24_encoder, %object
	.size	subghz_protocol_marantec24_encoder, 20
subghz_protocol_marantec24_encoder:
	.word	subghz_protocol_encoder_marantec24_alloc
	.word	subghz_protocol_encoder_marantec24_free
	.word	subghz_protocol_encoder_marantec24_deserialize
	.word	subghz_protocol_encoder_marantec24_stop
	.word	subghz_protocol_encoder_marantec24_yield
	.global	subghz_protocol_marantec24_decoder
	.section	.rodata.subghz_protocol_marantec24_decoder,"a"
	.align	2
	.type	subghz_protocol_marantec24_decoder, %object
	.size	subghz_protocol_marantec24_decoder, 40
subghz_protocol_marantec24_decoder:
	.word	subghz_protocol_decoder_marantec24_alloc
	.word	subghz_protocol_decoder_marantec24_free
	.word	subghz_protocol_decoder_marantec24_feed
	.word	subghz_protocol_decoder_marantec24_reset
	.word	0
	.word	subghz_protocol_decoder_marantec24_get_string
	.word	subghz_protocol_decoder_marantec24_serialize
	.word	subghz_protocol_decoder_marantec24_deserialize
	.word	subghz_protocol_decoder_marantec24_get_hash_data
	.word	0
