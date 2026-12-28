@ Main firmware build of lib/subghz/protocols/ido.c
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
	.file	"ido.c"
	.text
	.section	.text.subghz_protocol_decoder_ido_reset,"ax",%progbits
	.align	1
	.global	subghz_protocol_decoder_ido_reset
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_decoder_ido_reset, %function
subghz_protocol_decoder_ido_reset:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	movs	r3, #0
	str	r3, [r0, #16]
	bx	lr
	.size	subghz_protocol_decoder_ido_reset, .-subghz_protocol_decoder_ido_reset
	.section	.rodata.subghz_protocol_decoder_ido_alloc.str1.1,"aMS",%progbits,1
.LC0:
	.ascii	"iDo 117/111\000"
	.section	.text.subghz_protocol_decoder_ido_alloc,"ax",%progbits
	.align	1
	.global	subghz_protocol_decoder_ido_alloc
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_decoder_ido_alloc, %function
subghz_protocol_decoder_ido_alloc:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, lr}
	movs	r0, #88
	bl	malloc
	ldr	r2, .L3
	str	r2, [r0]
	ldr	r2, .L3+4
	str	r2, [r0, #40]
	pop	{r3, pc}
.L4:
	.align	2
.L3:
	.word	subghz_protocol_ido
	.word	.LC0
	.size	subghz_protocol_decoder_ido_alloc, .-subghz_protocol_decoder_ido_alloc
	.section	.text.subghz_protocol_decoder_ido_free,"ax",%progbits
	.align	1
	.global	subghz_protocol_decoder_ido_free
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_decoder_ido_free, %function
subghz_protocol_decoder_ido_free:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	b	free
	.size	subghz_protocol_decoder_ido_free, .-subghz_protocol_decoder_ido_free
	.section	.text.subghz_protocol_decoder_ido_feed,"ax",%progbits
	.align	1
	.global	subghz_protocol_decoder_ido_feed
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_decoder_ido_feed, %function
subghz_protocol_decoder_ido_feed:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	ldr	r3, [r0, #16]
	push	{r4, lr}
	mov	r4, r0
	cmp	r3, #3
	bhi	.L6
	tbb	[pc, r3]
.L9:
	.byte	(.L12-.L9)/2
	.byte	(.L11-.L9)/2
	.byte	(.L10-.L9)/2
	.byte	(.L8-.L9)/2
	.p2align 1
.L12:
	cbz	r1, .L6
	movw	r3, #4499
	cmp	r2, r3
	itete	ls
	rsbls	r2, r2, #4480
	subhi	r2, r2, #4480
	addls	r2, r2, #20
	subhi	r2, r2, #20
	movw	r3, #749
	cmp	r2, r3
	bhi	.L6
	movs	r3, #1
.L41:
	str	r3, [r4, #16]
	b	.L6
.L11:
	cmp	r1, #0
	bne	.L15
	movw	r3, #4499
	cmp	r2, r3
	itete	ls
	rsbls	r2, r2, #4480
	subhi	r2, r2, #4480
	addls	r2, r2, #20
	subhi	r2, r2, #20
	movw	r3, #749
	cmp	r2, r3
	bhi	.L15
	movs	r3, #2
	str	r3, [r4, #16]
.L20:
	movs	r3, #0
	movs	r2, #0
	strd	r2, [r4, #24]
	movs	r3, #0
	strb	r3, [r4, #32]
.L6:
	pop	{r4, pc}
.L10:
	cmp	r1, #0
	beq	.L15
	cmp	r2, #2400
	bcc	.L18
	movs	r3, #1
	str	r3, [r4, #16]
	ldrb	r3, [r4, #32]	@ zero_extendqisi2
	cmp	r3, #47
	bls	.L20
	ldrd	r0, [r4, #24]
	strh	r3, [r4, #68]	@ movhi
	ldr	r3, [r4, #4]
	strd	r0, [r4, #48]
	cmp	r3, #0
	beq	.L20
	ldr	r1, [r4, #8]
	mov	r0, r4
	blx	r3
	b	.L20
.L18:
	str	r2, [r4, #20]
	movs	r3, #3
	b	.L41
.L8:
	cbnz	r1, .L15
	ldr	r3, [r4, #20]
	cmp	r3, #450
	ite	cc
	rsbcc	r3, r3, #450
	subcs	r3, r3, #450
	cmp	r3, #149
	bhi	.L24
	movw	r3, #1449
	cmp	r2, r3
	bhi	.L25
	rsb	r3, r2, #1448
	adds	r3, r3, #2
	cmp	r3, #450
	bcs	.L27
.L26:
	movs	r1, #0
.L40:
	add	r0, r4, #16
	bl	subghz_protocol_blocks_add_bit
	movs	r3, #2
	b	.L41
.L25:
	subw	r2, r2, #1450
	cmp	r2, #450
	bcc	.L26
.L15:
	movs	r3, #0
	b	.L41
.L24:
	cmp	r3, #450
	bcs	.L15
.L27:
	cmp	r2, #450
	ite	cc
	rsbcc	r2, r2, #450
	subcs	r2, r2, #450
	cmp	r2, #149
	bhi	.L15
	movs	r1, #1
	b	.L40
	.size	subghz_protocol_decoder_ido_feed, .-subghz_protocol_decoder_ido_feed
	.section	.text.subghz_protocol_decoder_ido_get_hash_data,"ax",%progbits
	.align	1
	.global	subghz_protocol_decoder_ido_get_hash_data
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_decoder_ido_get_hash_data, %function
subghz_protocol_decoder_ido_get_hash_data:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	ldrb	r1, [r0, #32]	@ zero_extendqisi2
	lsrs	r1, r1, #3
	adds	r1, r1, #1
	adds	r0, r0, #16
	b	subghz_protocol_blocks_get_hash_data_long
	.size	subghz_protocol_decoder_ido_get_hash_data, .-subghz_protocol_decoder_ido_get_hash_data
	.section	.text.subghz_protocol_decoder_ido_serialize,"ax",%progbits
	.align	1
	.global	subghz_protocol_decoder_ido_serialize
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_decoder_ido_serialize, %function
subghz_protocol_decoder_ido_serialize:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	adds	r0, r0, #40
	b	subghz_block_generic_serialize
	.size	subghz_protocol_decoder_ido_serialize, .-subghz_protocol_decoder_ido_serialize
	.section	.text.subghz_protocol_decoder_ido_deserialize,"ax",%progbits
	.align	1
	.global	subghz_protocol_decoder_ido_deserialize
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_decoder_ido_deserialize, %function
subghz_protocol_decoder_ido_deserialize:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	movs	r2, #48
	adds	r0, r0, #40
	b	subghz_block_generic_deserialize_check_count_bit
	.size	subghz_protocol_decoder_ido_deserialize, .-subghz_protocol_decoder_ido_deserialize
	.section	.rodata.subghz_protocol_decoder_ido_get_string.str1.1,"aMS",%progbits,1
.LC1:
	.ascii	"%s %dbit\015\012Key:0x%lX%08lX\015\012Fix:%06lX \015"
	.ascii	"\012Hop:%06lX \015\012Sn:%05lX Btn:%X\015\012\000"
	.section	.text.subghz_protocol_decoder_ido_get_string,"ax",%progbits
	.align	1
	.global	subghz_protocol_decoder_ido_get_string
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_decoder_ido_get_string, %function
subghz_protocol_decoder_ido_get_string:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, lr}
	ldrb	r2, [r0, #68]	@ zero_extendqisi2
	sub	sp, sp, #24
	mov	r4, r0
	mov	r5, r1
	ldrd	r0, [r0, #48]
	bl	subghz_protocol_blocks_reverse_key
	ubfx	r3, r0, #0, #20
	ubfx	r0, r0, #20, #4
	ldrb	r2, [r4, #68]	@ zero_extendqisi2
	str	r3, [r4, #64]
	strb	r0, [r4, #70]
	ldrd	r0, [r4, #48]
	bl	subghz_protocol_blocks_reverse_key
	ldr	r2, .L46
	ldrb	r3, [r4, #70]	@ zero_extendqisi2
	strb	r3, [r2, #11]
	movs	r6, #4
	strh	r6, [r2, #14]	@ movhi
	ldrd	r6, r2, [r4, #48]
	str	r3, [sp, #20]
	ldr	r3, [r4, #64]
	str	r3, [sp, #16]
	lsrs	r3, r0, #24
	bic	r0, r0, #-16777216
	strd	r6, r0, [sp, #4]
	orr	r3, r3, r1, lsl #8
	bic	r3, r3, #-16777216
	str	r3, [sp, #12]
	str	r2, [sp]
	ldrh	r3, [r4, #68]
	ldr	r2, [r4, #40]
	ldr	r1, .L46+4
	mov	r0, r5
	bl	furi_string_cat_printf
	add	sp, sp, #24
	@ sp needed
	pop	{r4, r5, r6, pc}
.L47:
	.align	2
.L46:
	.word	subghz_block_generic_global
	.word	.LC1
	.size	subghz_protocol_decoder_ido_get_string, .-subghz_protocol_decoder_ido_get_string
	.global	subghz_protocol_ido
	.section	.rodata.subghz_protocol_ido,"a"
	.align	2
	.type	subghz_protocol_ido, %object
	.size	subghz_protocol_ido, 20
subghz_protocol_ido:
	.word	.LC0
	.byte	2
	.space	1
	.short	170
	.word	subghz_protocol_ido_encoder
	.word	subghz_protocol_ido_decoder
	.space	4
	.global	subghz_protocol_ido_encoder
	.section	.rodata.subghz_protocol_ido_encoder,"a"
	.align	2
	.type	subghz_protocol_ido_encoder, %object
	.size	subghz_protocol_ido_encoder, 20
subghz_protocol_ido_encoder:
	.space	20
	.global	subghz_protocol_ido_decoder
	.section	.rodata.subghz_protocol_ido_decoder,"a"
	.align	2
	.type	subghz_protocol_ido_decoder, %object
	.size	subghz_protocol_ido_decoder, 40
subghz_protocol_ido_decoder:
	.word	subghz_protocol_decoder_ido_alloc
	.word	subghz_protocol_decoder_ido_free
	.word	subghz_protocol_decoder_ido_feed
	.word	subghz_protocol_decoder_ido_reset
	.word	0
	.word	subghz_protocol_decoder_ido_get_string
	.word	subghz_protocol_decoder_ido_serialize
	.word	subghz_protocol_decoder_ido_deserialize
	.word	subghz_protocol_decoder_ido_get_hash_data
	.word	0
