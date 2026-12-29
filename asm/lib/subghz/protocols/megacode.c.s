@ Main firmware build of lib/subghz/protocols/megacode.c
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
	.file	"megacode.c"
	.text
	.section	.text.subghz_protocol_encoder_megacode_alloc,"ax",%progbits
	.align	1
	.global	subghz_protocol_encoder_megacode_alloc
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_encoder_megacode_alloc, %function
subghz_protocol_encoder_megacode_alloc:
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
	.word	subghz_protocol_megacode
	.size	subghz_protocol_encoder_megacode_alloc, .-subghz_protocol_encoder_megacode_alloc
	.section	.text.subghz_protocol_decoder_megacode_alloc,"ax",%progbits
	.align	1
	.global	subghz_protocol_decoder_megacode_alloc
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_decoder_megacode_alloc, %function
subghz_protocol_decoder_megacode_alloc:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	ldr	r0, .L20
	movs	r1, #96
	b	subghz_block_decoder_alloc
.L21:
	.align	2
.L20:
	.word	subghz_protocol_megacode
	.size	subghz_protocol_decoder_megacode_alloc, .-subghz_protocol_decoder_megacode_alloc
	.section	.text.subghz_protocol_decoder_megacode_feed,"ax",%progbits
	.align	1
	.global	subghz_protocol_decoder_megacode_feed
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_decoder_megacode_feed, %function
subghz_protocol_decoder_megacode_feed:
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
	movw	r3, #12999
	cmp	r2, r3
	itete	ls
	rsbls	r2, r2, #12992
	subhi	r2, r2, #12992
	addls	r2, r2, #8
	subhi	r2, r2, #8
	movw	r3, #3399
	cmp	r2, r3
	bhi	.L22
	movs	r3, #1
.L63:
	str	r3, [r4, #16]
	b	.L22
.L27:
	cmp	r1, #0
	beq	.L33
	cmp	r2, #1000
	ite	cc
	rsbcc	r2, r2, #1000
	subcs	r2, r2, #1000
	cmp	r2, #199
	bhi	.L33
	movs	r3, #2
	str	r3, [r4, #16]
	movs	r2, #0
	movs	r3, #0
	strd	r2, [r4, #24]
	movs	r3, #0
	strb	r3, [r4, #32]
	movs	r1, #1
	add	r0, r4, #16
	bl	subghz_protocol_blocks_add_bit
	movs	r3, #1
	strb	r3, [r4, #88]
.L22:
	pop	{r4, pc}
.L26:
	cmp	r1, #0
	bne	.L33
	movw	r3, #9999
	cmp	r2, r3
	bls	.L36
	ldrb	r3, [r4, #32]	@ zero_extendqisi2
	str	r1, [r4, #16]
	cmp	r3, #24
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
.L36:
	ldrb	r3, [r4, #88]	@ zero_extendqisi2
	cbnz	r3, .L37
	subw	r2, r2, #3000
.L37:
	str	r2, [r4, #20]
	movs	r3, #3
	b	.L63
.L24:
	cbz	r1, .L33
	ldr	r3, [r4, #20]
	movw	r1, #4999
	cmp	r3, r1
	bhi	.L38
	rsb	r1, r3, #4992
	adds	r1, r1, #8
	cmp	r1, #1000
	bcs	.L39
.L64:
	cmp	r2, #1000
	bcc	.L42
	sub	r2, r2, #1000
	b	.L58
.L42:
	rsb	r2, r2, #1000
.L58:
	cmp	r2, #199
	bhi	.L33
	movs	r1, #1
	add	r0, r4, #16
	bl	subghz_protocol_blocks_add_bit
	movs	r3, #1
.L62:
	strb	r3, [r4, #88]
	movs	r3, #2
	b	.L63
.L38:
	sub	r3, r3, #4992
	subs	r3, r3, #8
	cmp	r3, #1000
	bcc	.L64
.L33:
	movs	r3, #0
	b	.L63
.L39:
	cmp	r3, #2000
	ite	cc
	rsbcc	r3, r3, #2000
	subcs	r3, r3, #2000
	cmp	r3, #400
	bcs	.L33
	cmp	r2, #1000
	ite	cc
	rsbcc	r2, r2, #1000
	subcs	r2, r2, #1000
	cmp	r2, #199
	bhi	.L33
	movs	r1, #0
	add	r0, r4, #16
	bl	subghz_protocol_blocks_add_bit
	movs	r3, #0
	b	.L62
	.size	subghz_protocol_decoder_megacode_feed, .-subghz_protocol_decoder_megacode_feed
	.section	.rodata.subghz_protocol_decoder_megacode_get_string.str1.1,"aMS",%progbits,1
.LC0:
	.ascii	"%s %dbit\015\012Key:0x%06lX\015\012Sn:0x%04lX - %lu"
	.ascii	"\015\012Facility:%lX Btn:%X\015\012\000"
	.section	.text.subghz_protocol_decoder_megacode_get_string,"ax",%progbits
	.align	1
	.global	subghz_protocol_decoder_megacode_get_string
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_decoder_megacode_get_string, %function
subghz_protocol_decoder_megacode_get_string:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	mov	r2, r0
	push	{r4, r5, r6, r7, lr}
	mov	r0, r1
	ldrd	r4, r1, [r2, #48]
	lsrs	r3, r4, #23
	orr	r3, r3, r1, lsl #9
	subs	r3, r3, #1
	orrs	r3, r3, r1, lsr #23
	it	ne
	movne	r3, #0
	ldr	r6, .L71
	sub	sp, sp, #28
	ittee	ne
	movne	r5, r3
	movne	r1, r3
	ubfxeq	r3, r4, #3, #16
	andeq	r5, r4, #7
	it	eq
	ubfxeq	r1, r4, #19, #4
	movs	r7, #3
	str	r3, [r2, #64]
	strb	r5, [r2, #70]
	str	r1, [r2, #72]
	strb	r5, [r6, #11]
	strh	r7, [r6, #14]	@ movhi
	strd	r1, r5, [sp, #12]
	strd	r3, r3, [sp, #4]
	str	r4, [sp]
	ldrh	r3, [r2, #68]
	ldr	r1, .L71+4
	ldr	r2, [r2, #40]
	bl	furi_string_cat_printf
	add	sp, sp, #28
	@ sp needed
	pop	{r4, r5, r6, r7, pc}
.L72:
	.align	2
.L71:
	.word	subghz_block_generic_global
	.word	.LC0
	.size	subghz_protocol_decoder_megacode_get_string, .-subghz_protocol_decoder_megacode_get_string
	.section	.rodata.subghz_protocol_encoder_megacode_deserialize.str1.1,"aMS",%progbits,1
@ Furi log format
.LC1:
	.ascii	"Size upload exceeds allocated encoder b"
	.ascii	"uffer.\000"
.LC2:
	.ascii	"SubGhzProtocolMegaCode\000"
	.section	.text.subghz_protocol_encoder_megacode_deserialize,"ax",%progbits
	.align	1
	.global	subghz_protocol_encoder_megacode_deserialize
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_encoder_megacode_deserialize, %function
subghz_protocol_encoder_megacode_deserialize:
	@ args = 0, pretend = 0, frame = 8
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r2, r4, r5, r6, r7, r8, r9, r10, fp, lr}
	movs	r2, #24
	mov	r4, r0
	bl	subghz_block_encoder_deserialize
	cbnz	r0, .L73
	ldrh	ip, [r4, #52]
	ldr	r2, [r4, #16]
	cmp	r2, ip, lsl #1
	lsl	r3, ip, #1
	bcs	.L75
	movs	r0, #2
	ldr	r2, .L86
	ldr	r1, .L86+4
	bl	furi_log_print_format
	mvn	r0, #11
.L73:
	add	sp, sp, #12
	@ sp needed
	pop	{r4, r5, r6, r7, r8, r9, r10, fp, pc}
.L75:
	ldrd	lr, r10, [r4, #32]
	subs	r2, r3, #1
	ldr	r7, [r4, #20]
	ldr	r1, .L86+8
	str	r3, [r4, #16]
	subs	r5, r3, #3
	str	r1, [r7, r2, lsl #2]
	subs	r3, r3, #2
	and	r2, lr, #1
	str	r2, [sp, #4]
	mov	r6, r2
	add	r3, r7, r3, lsl #2
	movs	r2, #1
	movw	fp, #5000
.L76:
	cmp	ip, r2
	bhi	.L81
	ldr	r3, [sp, #4]
	movw	r2, #14000
	cmp	r3, #0
	add	r5, r5, #1
	movw	r3, #11000
	it	eq
	moveq	r3, r2
	orr	r3, r3, #1073741824
	str	r3, [r7, r5, lsl #2]
	movs	r3, #1
	strb	r3, [r4, #4]
	b	.L73
.L81:
	rsb	r9, r2, #32
	sub	r8, r2, #32
	lsr	r1, lr, r2
	lsl	r9, r10, r9
	orr	r1, r1, r9
	lsr	r8, r10, r8
	orr	r1, r1, r8
	ands	r1, r1, #1
	beq	.L77
	cmp	r6, #0
	ite	eq
	moveq	r1, #2000
	movne	r1, fp
	orr	r1, r1, #1073741824
	str	r1, [r3]
	movs	r6, #1
.L79:
	ldr	r1, .L86+8
	str	r1, [r3, #-4]
	adds	r2, r2, #1
	uxtb	r2, r2
	subs	r5, r5, #2
	subs	r3, r3, #8
	b	.L76
.L77:
	cmp	r6, #0
	ite	eq
	moveq	r6, fp
	movne	r6, #8000
	orr	r6, r6, #1073741824
	str	r6, [r3]
	mov	r6, r1
	b	.L79
.L87:
	.align	2
.L86:
	.word	.LC1
	.word	.LC2
	.word	-2147482648
	.size	subghz_protocol_encoder_megacode_deserialize, .-subghz_protocol_encoder_megacode_deserialize
	.global	subghz_protocol_megacode
	.section	.rodata.str1.1,"aMS",%progbits,1
.LC3:
	.ascii	"MegaCode\000"
	.section	.rodata.subghz_protocol_megacode,"a"
	.align	2
	.type	subghz_protocol_megacode, %object
	.size	subghz_protocol_megacode, 20
subghz_protocol_megacode:
	.word	.LC3
	.byte	1
	.space	1
	.short	934
	.word	subghz_protocol_megacode_encoder
	.word	subghz_protocol_megacode_decoder
	.space	4
	.global	subghz_protocol_megacode_encoder
	.section	.rodata.subghz_protocol_megacode_encoder,"a"
	.align	2
	.type	subghz_protocol_megacode_encoder, %object
	.size	subghz_protocol_megacode_encoder, 20
subghz_protocol_megacode_encoder:
	.word	subghz_protocol_encoder_megacode_alloc
	.word	subghz_protocol_encoder_megacode_free
	.word	subghz_protocol_encoder_megacode_deserialize
	.word	subghz_protocol_encoder_megacode_stop
	.word	subghz_protocol_encoder_megacode_yield
	.global	subghz_protocol_megacode_decoder
	.section	.rodata.subghz_protocol_megacode_decoder,"a"
	.align	2
	.type	subghz_protocol_megacode_decoder, %object
	.size	subghz_protocol_megacode_decoder, 40
subghz_protocol_megacode_decoder:
	.word	subghz_protocol_decoder_megacode_alloc
	.word	subghz_protocol_decoder_megacode_free
	.word	subghz_protocol_decoder_megacode_feed
	.word	subghz_protocol_decoder_megacode_reset
	.word	0
	.word	subghz_protocol_decoder_megacode_get_string
	.word	subghz_protocol_decoder_megacode_serialize
	.word	subghz_protocol_decoder_megacode_deserialize
	.word	subghz_protocol_decoder_megacode_get_hash_data
	.word	0
