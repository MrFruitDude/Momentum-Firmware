@ Main firmware build of lib/subghz/protocols/elplast.c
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
	.file	"elplast.c"
	.text
	.section	.text.subghz_protocol_encoder_elplast_alloc,"ax",%progbits
	.align	1
	.global	subghz_protocol_encoder_elplast_alloc
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_encoder_elplast_alloc, %function
subghz_protocol_encoder_elplast_alloc:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	ldr	r0, .L15
	movs	r3, #3
	movs	r2, #64
	movs	r1, #72
	b	subghz_block_encoder_alloc
.L16:
	.align	2
.L15:
	.word	subghz_protocol_elplast
	.size	subghz_protocol_encoder_elplast_alloc, .-subghz_protocol_encoder_elplast_alloc
	.section	.text.subghz_protocol_encoder_elplast_deserialize,"ax",%progbits
	.align	1
	.global	subghz_protocol_encoder_elplast_deserialize
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_encoder_elplast_deserialize, %function
subghz_protocol_encoder_elplast_deserialize:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	ldr	r2, .L20
	b	subghz_block_encoder_deserialize_pwm
.L21:
	.align	2
.L20:
	.word	subghz_protocol_elplast_pwm
	.size	subghz_protocol_encoder_elplast_deserialize, .-subghz_protocol_encoder_elplast_deserialize
	.section	.text.subghz_protocol_decoder_elplast_alloc,"ax",%progbits
	.align	1
	.global	subghz_protocol_decoder_elplast_alloc
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_decoder_elplast_alloc, %function
subghz_protocol_decoder_elplast_alloc:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	ldr	r0, .L23
	movs	r1, #88
	b	subghz_block_decoder_alloc
.L24:
	.align	2
.L23:
	.word	subghz_protocol_elplast
	.size	subghz_protocol_decoder_elplast_alloc, .-subghz_protocol_decoder_elplast_alloc
	.section	.text.subghz_protocol_decoder_elplast_feed,"ax",%progbits
	.align	1
	.global	subghz_protocol_decoder_elplast_feed
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_decoder_elplast_feed, %function
subghz_protocol_decoder_elplast_feed:
	@ args = 0, pretend = 0, frame = 8
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r4, lr}
	ldr	r3, [r0, #16]
	str	r2, [sp, #4]
	cmp	r3, #1
	mov	r4, r0
	beq	.L26
	cmp	r3, #2
	beq	.L27
	cbnz	r3, .L25
	cbnz	r1, .L25
	ldr	r2, [sp, #4]
	movw	r3, #12399
	cmp	r2, r3
	ldr	r3, [sp, #4]
	itete	ls
	rsbls	r3, r3, #12352
	subhi	r3, r3, #12352
	addls	r3, r3, #48
	subhi	r3, r3, #48
	cmp	r3, #2080
	bcs	.L25
	movs	r3, #0
	movs	r2, #0
	strd	r2, [r0, #24]
	movs	r3, #0
	strb	r3, [r0, #32]
.L59:
	movs	r3, #1
	b	.L57
.L26:
	cbz	r1, .L31
	ldr	r3, [sp, #4]
	str	r3, [r0, #20]
	movs	r3, #2
.L57:
	str	r3, [r4, #16]
.L25:
	add	sp, sp, #8
	@ sp needed
	pop	{r4, pc}
.L31:
	movs	r3, #0
	b	.L57
.L27:
	cmp	r1, #0
	bne	.L31
	ldr	r3, [r0, #20]
	movw	r2, #1549
	cmp	r3, r2
	bhi	.L32
	rsb	r2, r3, #1544
	adds	r2, r2, #6
	cmp	r2, #159
	bls	.L33
.L34:
	cmp	r3, #229
	ite	ls
	rsbls	r3, r3, #230
	subhi	r3, r3, #230
	cmp	r3, #159
	bhi	.L35
	ldr	r1, [sp, #4]
	movw	r3, #1549
	cmp	r1, r3
	ldr	r3, [sp, #4]
	itte	ls
	rsbls	r3, r3, #1544
	addls	r3, r3, #6
	subwhi	r3, r3, #1550
	cmp	r3, #159
	bhi	.L35
	movs	r1, #0
	b	.L58
.L32:
	subw	r2, r3, #1550
	cmp	r2, #159
	bhi	.L35
.L33:
	ldr	r1, [sp, #4]
	cmp	r1, #229
	ldr	r1, [sp, #4]
	ite	ls
	rsbls	r1, r1, #230
	subhi	r1, r1, #230
	cmp	r1, #159
	bhi	.L34
	movs	r1, #1
.L58:
	add	r0, r4, #16
	bl	subghz_protocol_blocks_add_bit
	b	.L59
.L35:
	ldr	r1, [sp, #4]
	movw	r3, #12399
	cmp	r1, r3
	ldr	r3, [sp, #4]
	itete	ls
	rsbls	r3, r3, #12352
	subhi	r3, r3, #12352
	addls	r3, r3, #48
	subhi	r3, r3, #48
	cmp	r3, #2080
	bcs	.L31
	cmp	r2, #159
	bhi	.L44
	movs	r1, #1
	add	r0, r4, #16
	bl	subghz_protocol_blocks_add_bit
.L44:
	ldr	r3, [r4, #20]
	cmp	r3, #229
	ite	ls
	rsbls	r3, r3, #230
	subhi	r3, r3, #230
	cmp	r3, #159
	bhi	.L47
	movs	r1, #0
	add	r0, r4, #16
	bl	subghz_protocol_blocks_add_bit
.L47:
	ldrb	r3, [r4, #32]	@ zero_extendqisi2
	cmp	r3, #18
	bne	.L49
	ldrd	r0, [r4, #24]
	strh	r3, [r4, #68]	@ movhi
	ldr	r3, [r4, #4]
	strd	r0, [r4, #48]
	cbz	r3, .L49
	ldr	r1, [r4, #8]
	mov	r0, r4
	blx	r3
.L49:
	movs	r3, #0
	movs	r2, #0
	strd	r2, [r4, #24]
	movs	r3, #0
	strb	r3, [r4, #32]
	b	.L57
	.size	subghz_protocol_decoder_elplast_feed, .-subghz_protocol_decoder_elplast_feed
	.section	.rodata.subghz_protocol_decoder_elplast_get_string.str1.1,"aMS",%progbits,1
.LC0:
	.ascii	"%s %db\015\012Key: 0x%05lX\015\012Yek: 0x%05lX\000"
	.section	.text.subghz_protocol_decoder_elplast_get_string,"ax",%progbits
	.align	1
	.global	subghz_protocol_decoder_elplast_get_string
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_decoder_elplast_get_string, %function
subghz_protocol_decoder_elplast_get_string:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r2, r4, r5, lr}
	mov	r4, r0
	ldrb	r2, [r0, #68]	@ zero_extendqisi2
	mov	r5, r1
	ldrd	r0, [r0, #48]
	bl	subghz_protocol_blocks_reverse_key
	str	r0, [sp, #4]
	ldr	r3, [r4, #48]
	ldr	r1, .L64
	bic	r3, r3, #-16777216
	str	r3, [sp]
	ldrh	r3, [r4, #68]
	ldr	r2, [r4, #40]
	mov	r0, r5
	bl	furi_string_cat_printf
	add	sp, sp, #12
	@ sp needed
	pop	{r4, r5, pc}
.L65:
	.align	2
.L64:
	.word	.LC0
	.size	subghz_protocol_decoder_elplast_get_string, .-subghz_protocol_decoder_elplast_get_string
	.global	subghz_protocol_elplast
	.section	.rodata.str1.1,"aMS",%progbits,1
.LC1:
	.ascii	"Elplast\000"
	.section	.rodata.subghz_protocol_elplast,"a"
	.align	2
	.type	subghz_protocol_elplast, %object
	.size	subghz_protocol_elplast, 20
subghz_protocol_elplast:
	.word	.LC1
	.byte	1
	.space	1
	.short	938
	.word	subghz_protocol_elplast_encoder
	.word	subghz_protocol_elplast_decoder
	.space	4
	.global	subghz_protocol_elplast_encoder
	.section	.rodata.subghz_protocol_elplast_encoder,"a"
	.align	2
	.type	subghz_protocol_elplast_encoder, %object
	.size	subghz_protocol_elplast_encoder, 20
subghz_protocol_elplast_encoder:
	.word	subghz_protocol_encoder_elplast_alloc
	.word	subghz_protocol_encoder_elplast_free
	.word	subghz_protocol_encoder_elplast_deserialize
	.word	subghz_protocol_encoder_elplast_stop
	.word	subghz_protocol_encoder_elplast_yield
	.global	subghz_protocol_elplast_decoder
	.section	.rodata.subghz_protocol_elplast_decoder,"a"
	.align	2
	.type	subghz_protocol_elplast_decoder, %object
	.size	subghz_protocol_elplast_decoder, 40
subghz_protocol_elplast_decoder:
	.word	subghz_protocol_decoder_elplast_alloc
	.word	subghz_protocol_decoder_elplast_free
	.word	subghz_protocol_decoder_elplast_feed
	.word	subghz_protocol_decoder_elplast_reset
	.word	0
	.word	subghz_protocol_decoder_elplast_get_string
	.word	subghz_protocol_decoder_elplast_serialize
	.word	subghz_protocol_decoder_elplast_deserialize
	.word	subghz_protocol_decoder_elplast_get_hash_data
	.word	0
	.section	.rodata.subghz_protocol_elplast_pwm,"a"
	.align	1
	.type	subghz_protocol_elplast_pwm, %object
	.size	subghz_protocol_elplast_pwm, 26
subghz_protocol_elplast_pwm:
	.short	230
	.short	1550
	.short	1550
	.short	230
	.byte	1
	.space	1
	.byte	18
	.space	3
	.short	12400
	.short	12400
	.space	8
