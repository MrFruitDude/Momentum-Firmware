@ Main firmware build of lib/subghz/protocols/revers_rb2.c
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
	.file	"revers_rb2.c"
	.text
	.section	.text.subghz_protocol_encoder_revers_rb2_alloc,"ax",%progbits
	.align	1
	.global	subghz_protocol_encoder_revers_rb2_alloc
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_encoder_revers_rb2_alloc, %function
subghz_protocol_encoder_revers_rb2_alloc:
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
	.word	subghz_protocol_revers_rb2
	.size	subghz_protocol_encoder_revers_rb2_alloc, .-subghz_protocol_encoder_revers_rb2_alloc
	.section	.text.subghz_protocol_decoder_revers_rb2_alloc,"ax",%progbits
	.align	1
	.global	subghz_protocol_decoder_revers_rb2_alloc
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_decoder_revers_rb2_alloc, %function
subghz_protocol_decoder_revers_rb2_alloc:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	ldr	r0, .L19
	movs	r1, #96
	b	subghz_block_decoder_alloc
.L20:
	.align	2
.L19:
	.word	subghz_protocol_revers_rb2
	.size	subghz_protocol_decoder_revers_rb2_alloc, .-subghz_protocol_decoder_revers_rb2_alloc
	.section	.text.subghz_protocol_decoder_revers_rb2_reset,"ax",%progbits
	.align	1
	.global	subghz_protocol_decoder_revers_rb2_reset
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_decoder_revers_rb2_reset, %function
subghz_protocol_decoder_revers_rb2_reset:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	movs	r3, #0
	str	r3, [r0, #16]
	strh	r3, [r0, #90]	@ movhi
	add	r2, r0, #88
	movs	r1, #8
	ldrb	r0, [r0, #88]	@ zero_extendqisi2
	b	manchester_advance
	.size	subghz_protocol_decoder_revers_rb2_reset, .-subghz_protocol_decoder_revers_rb2_reset
	.section	.rodata.subghz_protocol_decoder_revers_rb2_get_string.str1.1,"aMS",%progbits,1
.LC0:
	.ascii	"%s %db\015\012Key:%lX%08lX\015\012Sn:0x%08lX \015\012"
	.ascii	"\000"
	.section	.text.subghz_protocol_decoder_revers_rb2_get_string,"ax",%progbits
	.align	1
	.global	subghz_protocol_decoder_revers_rb2_get_string
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_decoder_revers_rb2_get_string, %function
subghz_protocol_decoder_revers_rb2_get_string:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r2, r3, r4, lr}
	mov	r2, r0
	mov	r0, r1
	ldrd	r4, r1, [r2, #48]
	lsrs	r3, r4, #10
	orr	r3, r3, r1, lsl #22
	str	r3, [r2, #64]
	strd	r4, r3, [sp, #4]
	str	r1, [sp]
	ldrh	r3, [r2, #68]
	ldr	r1, .L26
	ldr	r2, [r2, #40]
	bl	furi_string_cat_printf
	add	sp, sp, #16
	@ sp needed
	pop	{r4, pc}
.L27:
	.align	2
.L26:
	.word	.LC0
	.size	subghz_protocol_decoder_revers_rb2_get_string, .-subghz_protocol_decoder_revers_rb2_get_string
	.section	.text.subghz_protocol_encoder_revers_rb2_deserialize,"ax",%progbits
	.align	1
	.global	subghz_protocol_encoder_revers_rb2_deserialize
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_encoder_revers_rb2_deserialize, %function
subghz_protocol_encoder_revers_rb2_deserialize:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r2, r4, r5, lr}
	movs	r2, #64
	mov	r4, r0
	bl	subghz_block_encoder_deserialize
	mov	r5, r0
	cbnz	r0, .L28
	ldrd	r2, r3, [r4, #32]
	lsrs	r1, r2, #10
	orr	r1, r1, r3, lsl #22
	str	r1, [r4, #48]
	movs	r1, #250
	str	r1, [sp, #4]
	ldrb	r1, [r4, #52]	@ zero_extendqisi2
	str	r1, [sp]
	mov	r1, r0
	ldr	r0, [r4, #20]
	bl	subghz_block_upload_manchester
	mov	r1, #320
	bl	subghz_block_upload_pause
	ldr	r3, [r4, #20]
	subs	r0, r0, r3
	asrs	r0, r0, #2
	movs	r3, #1
	str	r0, [r4, #16]
	strb	r3, [r4, #4]
.L28:
	mov	r0, r5
	add	sp, sp, #12
	@ sp needed
	pop	{r4, r5, pc}
	.size	subghz_protocol_encoder_revers_rb2_deserialize, .-subghz_protocol_encoder_revers_rb2_deserialize
	.section	.text.subghz_protocol_decoder_revers_rb2_addbit,"ax",%progbits
	.align	1
	.global	subghz_protocol_decoder_revers_rb2_addbit
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_decoder_revers_rb2_addbit, %function
subghz_protocol_decoder_revers_rb2_addbit:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, lr}
	ldrd	r3, r5, [r0, #24]
	ldrb	r2, [r0, #32]	@ zero_extendqisi2
	adds	r2, r2, #1
	adds	r3, r3, r3
	uxtb	r2, r2
	adcs	r5, r5, r5
	orrs	r3, r3, r1
	cmp	r2, #64
	strd	r3, r5, [r0, #24]
	mov	r4, r0
	strb	r2, [r0, #32]
	bls	.L31
	movs	r3, #0
	movs	r2, #0
	strd	r2, [r0, #24]
	movs	r3, #0
	strb	r3, [r0, #32]
.L30:
	pop	{r4, r5, r6, pc}
.L31:
	bne	.L30
	ubfx	r1, r5, #16, #8
	cmp	r1, #255
	bne	.L30
	ubfx	r1, r3, #0, #10
	cmp	r1, #512
	bne	.L30
	strd	r3, r5, [r0, #48]
	ldr	r3, [r0, #4]
	strh	r2, [r0, #68]	@ movhi
	cbz	r3, .L33
	ldr	r1, [r0, #8]
	blx	r3
.L33:
	movs	r2, #0
	movs	r3, #0
	strd	r2, [r4, #24]
	movs	r3, #0
	strb	r3, [r4, #32]
	ldrb	r0, [r4, #88]	@ zero_extendqisi2
	add	r2, r4, #88
	movs	r1, #8
	pop	{r4, r5, r6, lr}
	b	manchester_advance
	.size	subghz_protocol_decoder_revers_rb2_addbit, .-subghz_protocol_decoder_revers_rb2_addbit
	.section	.text.subghz_protocol_decoder_revers_rb2_feed,"ax",%progbits
	.align	1
	.global	subghz_protocol_decoder_revers_rb2_feed
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_decoder_revers_rb2_feed, %function
subghz_protocol_decoder_revers_rb2_feed:
	@ args = 0, pretend = 0, frame = 16
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r2, r3, r4, lr}
	str	r2, [sp, #4]
	ldr	r2, [r0, #16]
	cmp	r2, #1
	mov	r4, r0
	beq	.L38
	cmp	r2, #2
	beq	.L39
	cmp	r2, #0
	bne	.L37
	cmp	r1, #0
	bne	.L37
	ldr	r3, [sp, #4]
	cmp	r3, #600
	ldr	r3, [sp, #4]
	ite	cc
	rsbcc	r3, r3, #600
	subcs	r3, r3, #600
	cmp	r3, #159
	bhi	.L37
	movs	r3, #1
	str	r3, [r0, #16]
	movs	r2, #0
	movs	r3, #0
	strd	r2, [r0, #24]
	movs	r3, #0
	strb	r3, [r0, #32]
	add	r2, r0, #88
	ldrb	r0, [r0, #88]	@ zero_extendqisi2
	movs	r1, #8
	add	sp, sp, #16
	@ sp needed
	pop	{r4, lr}
	b	manchester_advance
.L38:
	ldr	r3, [sp, #4]
	cbnz	r1, .L44
	cmp	r3, #249
	ldr	r3, [sp, #4]
	ite	ls
	rsbls	r3, r3, #250
	subhi	r3, r3, #250
	cmp	r3, #159
	bhi	.L47
	ldr	r3, [r0, #20]
	cmp	r3, #1
	ittt	eq
	ldrheq	r3, [r0, #90]
	addeq	r3, r3, #1
	strheq	r3, [r0, #90]	@ movhi
	movs	r2, #0
.L49:
	ldrh	r3, [r4, #90]
	str	r2, [r4, #20]
	cmp	r3, #4
	bne	.L37
	movs	r2, #0
	movs	r0, #15
	movs	r1, #0
	strb	r3, [r4, #32]
	strd	r0, [r4, #24]
	strh	r2, [r4, #90]	@ movhi
	movs	r3, #2
	b	.L71
.L47:
	movs	r3, #0
	strh	r3, [r4, #90]	@ movhi
	str	r3, [r4, #20]
.L71:
	str	r3, [r4, #16]
.L37:
	add	sp, sp, #16
	@ sp needed
	pop	{r4, pc}
.L44:
	cmp	r3, #249
	ldr	r3, [sp, #4]
	ite	ls
	rsbls	r3, r3, #250
	subhi	r3, r3, #250
	cmp	r3, #159
	bhi	.L47
	ldr	r3, [r0, #20]
	cmp	r3, #0
	bne	.L49
	ldrh	r3, [r0, #90]
	adds	r3, r3, #1
	strh	r3, [r0, #90]	@ movhi
	b	.L49
.L39:
	ldr	r3, [sp, #4]
	cbnz	r1, .L53
	cmp	r3, #249
	ldr	r3, [sp, #4]
	ite	ls
	rsbls	r3, r3, #250
	subhi	r3, r3, #250
	cmp	r3, #159
	bls	.L65
	ldr	r3, [sp, #4]
	cmp	r3, #500
	ldr	r3, [sp, #4]
	ite	cc
	rsbcc	r3, r3, #500
	subcs	r3, r3, #500
	cmp	r3, #159
	bls	.L66
.L63:
	movs	r3, #0
	b	.L71
.L53:
	cmp	r3, #249
	ldr	r3, [sp, #4]
	ite	ls
	rsbls	r3, r3, #250
	subhi	r3, r3, #250
	cmp	r3, #159
	bls	.L67
	ldr	r3, [sp, #4]
	cmp	r3, #500
	ldr	r3, [sp, #4]
	ite	cc
	rsbcc	r3, r3, #500
	subcs	r3, r3, #500
	cmp	r3, #159
	bhi	.L63
	movs	r1, #6
.L56:
	ldrb	r0, [r4, #88]	@ zero_extendqisi2
	add	r3, sp, #15
	add	r2, r4, #88
	bl	manchester_advance
	cmp	r0, #0
	beq	.L37
	ldrb	r1, [sp, #15]	@ zero_extendqisi2
	mov	r0, r4
	bl	subghz_protocol_decoder_revers_rb2_addbit
	b	.L37
.L65:
	movs	r1, #0
	b	.L56
.L66:
	movs	r1, #4
	b	.L56
.L67:
	movs	r1, #2
	b	.L56
	.size	subghz_protocol_decoder_revers_rb2_feed, .-subghz_protocol_decoder_revers_rb2_feed
	.global	subghz_protocol_revers_rb2
	.section	.rodata.str1.1,"aMS",%progbits,1
.LC1:
	.ascii	"Revers_RB2\000"
	.section	.rodata.subghz_protocol_revers_rb2,"a"
	.align	2
	.type	subghz_protocol_revers_rb2, %object
	.size	subghz_protocol_revers_rb2, 20
subghz_protocol_revers_rb2:
	.word	.LC1
	.byte	1
	.space	1
	.short	938
	.word	subghz_protocol_revers_rb2_encoder
	.word	subghz_protocol_revers_rb2_decoder
	.byte	1
	.space	3
	.global	subghz_protocol_revers_rb2_encoder
	.section	.rodata.subghz_protocol_revers_rb2_encoder,"a"
	.align	2
	.type	subghz_protocol_revers_rb2_encoder, %object
	.size	subghz_protocol_revers_rb2_encoder, 20
subghz_protocol_revers_rb2_encoder:
	.word	subghz_protocol_encoder_revers_rb2_alloc
	.word	subghz_protocol_encoder_revers_rb2_free
	.word	subghz_protocol_encoder_revers_rb2_deserialize
	.word	subghz_protocol_encoder_revers_rb2_stop
	.word	subghz_protocol_encoder_revers_rb2_yield
	.global	subghz_protocol_revers_rb2_decoder
	.section	.rodata.subghz_protocol_revers_rb2_decoder,"a"
	.align	2
	.type	subghz_protocol_revers_rb2_decoder, %object
	.size	subghz_protocol_revers_rb2_decoder, 40
subghz_protocol_revers_rb2_decoder:
	.word	subghz_protocol_decoder_revers_rb2_alloc
	.word	subghz_protocol_decoder_revers_rb2_free
	.word	subghz_protocol_decoder_revers_rb2_feed
	.word	subghz_protocol_decoder_revers_rb2_reset
	.word	subghz_protocol_decoder_revers_rb2_get_hash_data
	.word	subghz_protocol_decoder_revers_rb2_get_string
	.word	subghz_protocol_decoder_revers_rb2_serialize
	.word	subghz_protocol_decoder_revers_rb2_deserialize
	.space	8
