@ Main firmware build of lib/subghz/protocols/holtek_ht12x.c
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
	.file	"holtek_ht12x.c"
	.text
	.section	.text.subghz_protocol_encoder_holtek_th12x_alloc,"ax",%progbits
	.align	1
	.global	subghz_protocol_encoder_holtek_th12x_alloc
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_encoder_holtek_th12x_alloc, %function
subghz_protocol_encoder_holtek_th12x_alloc:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	ldr	r0, .L15
	movs	r3, #3
	movs	r2, #128
	movs	r1, #80
	b	subghz_block_encoder_alloc
.L16:
	.align	2
.L15:
	.word	subghz_protocol_holtek_th12x
	.size	subghz_protocol_encoder_holtek_th12x_alloc, .-subghz_protocol_encoder_holtek_th12x_alloc
	.section	.text.subghz_protocol_decoder_holtek_th12x_deserialize,"ax",%progbits
	.align	1
	.global	subghz_protocol_decoder_holtek_th12x_deserialize
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_decoder_holtek_th12x_deserialize, %function
subghz_protocol_decoder_holtek_th12x_deserialize:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, lr}
	movs	r2, #12
	mov	r4, r0
	adds	r0, r0, #40
	mov	r5, r1
	bl	subghz_block_generic_deserialize_check_count_bit
	cbnz	r0, .L19
	add	r1, r4, #88
	mov	r0, r5
	pop	{r3, r4, r5, lr}
	b	subghz_block_read_te
.L19:
	pop	{r3, r4, r5, pc}
	.size	subghz_protocol_decoder_holtek_th12x_deserialize, .-subghz_protocol_decoder_holtek_th12x_deserialize
	.section	.text.subghz_protocol_decoder_holtek_th12x_alloc,"ax",%progbits
	.align	1
	.global	subghz_protocol_decoder_holtek_th12x_alloc
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_decoder_holtek_th12x_alloc, %function
subghz_protocol_decoder_holtek_th12x_alloc:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	ldr	r0, .L22
	movs	r1, #96
	b	subghz_block_decoder_alloc
.L23:
	.align	2
.L22:
	.word	subghz_protocol_holtek_th12x
	.size	subghz_protocol_decoder_holtek_th12x_alloc, .-subghz_protocol_decoder_holtek_th12x_alloc
	.section	.text.subghz_protocol_decoder_holtek_th12x_feed,"ax",%progbits
	.align	1
	.global	subghz_protocol_decoder_holtek_th12x_feed
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_decoder_holtek_th12x_feed, %function
subghz_protocol_decoder_holtek_th12x_feed:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, lr}
	ldr	r3, [r0, #16]
	mov	r4, r0
	cmp	r3, #3
	bhi	.L24
	tbb	[pc, r3]
.L27:
	.byte	(.L30-.L27)/2
	.byte	(.L29-.L27)/2
	.byte	(.L28-.L27)/2
	.byte	(.L26-.L27)/2
	.p2align 1
.L30:
	cbnz	r1, .L24
	cmp	r2, #8960
	ite	cc
	rsbcc	r2, r2, #8960
	subcs	r2, r2, #8960
	cmp	r2, #4000
	bcs	.L24
.L71:
	movs	r3, #1
	b	.L70
.L29:
	cbz	r1, .L36
	cmp	r2, #320
	ite	cc
	rsbcc	r3, r2, #320
	subcs	r3, r2, #320
	cmp	r3, #199
	bhi	.L36
	movs	r0, #0
	movs	r1, #0
	movs	r3, #2
	strd	r0, [r4, #24]
	str	r3, [r4, #16]
	movs	r3, #0
	strb	r3, [r4, #32]
	str	r2, [r4, #88]
.L24:
	pop	{r3, r4, r5, pc}
.L36:
	movs	r3, #0
.L70:
	str	r3, [r4, #16]
	b	.L24
.L28:
	cmp	r1, #0
	bne	.L36
	movw	r3, #3399
	cmp	r2, r3
	bls	.L37
	ldrb	r2, [r4, #32]	@ zero_extendqisi2
	cmp	r2, #12
	bne	.L38
	ldrd	r5, r0, [r4, #24]
	ldr	r3, [r4, #92]
	cmp	r1, r0
	it	eq
	cmpeq	r3, r5
	bne	.L40
	cbz	r3, .L40
	ldr	r3, [r4, #88]
	strh	r2, [r4, #68]	@ movhi
	movs	r1, #37
	udiv	r3, r3, r1
	str	r3, [r4, #88]
	ldr	r3, [r4, #4]
	strd	r5, r0, [r4, #48]
	cbz	r3, .L40
	ldr	r1, [r4, #8]
	mov	r0, r4
	blx	r3
.L40:
	ldr	r3, [r4, #24]
	str	r3, [r4, #92]
.L38:
	movs	r3, #0
	movs	r2, #0
	strd	r2, [r4, #24]
	movs	r3, #0
	strb	r3, [r4, #32]
	str	r3, [r4, #88]
	b	.L71
.L37:
	ldr	r3, [r4, #88]
	str	r2, [r4, #20]
	add	r3, r3, r2
	str	r3, [r4, #88]
	movs	r3, #3
	b	.L70
.L26:
	cmp	r1, #0
	beq	.L36
	ldr	r3, [r4, #88]
	add	r3, r3, r2
	str	r3, [r4, #88]
	ldr	r3, [r4, #20]
	cmp	r3, #640
	bcs	.L42
	rsb	r1, r3, #640
	cmp	r1, #400
	bcc	.L43
.L44:
	rsb	r3, r3, #320
.L51:
	cmp	r3, #199
	bhi	.L36
	cmp	r2, #640
	ite	cc
	rsbcc	r2, r2, #640
	subcs	r2, r2, #640
	cmp	r2, #400
	bcs	.L36
	movs	r1, #0
	b	.L69
.L42:
	sub	r3, r3, #640
	cmp	r3, #400
	bcs	.L36
	cmp	r2, #320
	ite	cc
	rsbcc	r2, r2, #320
	subcs	r2, r2, #320
	cmp	r2, #199
	bhi	.L36
.L46:
	movs	r1, #1
.L69:
	add	r0, r4, #16
	bl	subghz_protocol_blocks_add_bit
	movs	r3, #2
	b	.L70
.L43:
	cmp	r2, #320
	ite	cc
	rsbcc	r1, r2, #320
	subcs	r1, r2, #320
	cmp	r1, #199
	bls	.L46
	cmp	r3, #320
	bcc	.L44
	sub	r3, r3, #320
	b	.L51
	.size	subghz_protocol_decoder_holtek_th12x_feed, .-subghz_protocol_decoder_holtek_th12x_feed
	.section	.rodata.subghz_protocol_decoder_holtek_th12x_get_string.str1.1,"aMS",%progbits,1
.LC0:
	.ascii	"B1 \000"
.LC1:
	.ascii	"\000"
.LC2:
	.ascii	"B2 \000"
.LC3:
	.ascii	"B3 \000"
.LC4:
	.ascii	"B4 \000"
.LC5:
	.ascii	"%s %db\015\012Key:0x%03lX\015\012Btn: \000"
.LC6:
	.ascii	"%s%s%s%s\015\012\000"
.LC7:
	.ascii	"DIP:hgfedcba\015\012\000"
.LC8:
	.ascii	"Te:%luus\015\012\000"
	.section	.text.subghz_protocol_decoder_holtek_th12x_get_string,"ax",%progbits
	.align	1
	.global	subghz_protocol_decoder_holtek_th12x_get_string
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_decoder_holtek_th12x_get_string, %function
subghz_protocol_decoder_holtek_th12x_get_string:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	ldr	r3, [r0, #48]
	push	{r0, r1, r4, r5, r6, lr}
	ubfx	r2, r3, #4, #8
	str	r2, [r0, #72]
	ldr	r2, .L82
	ldr	r6, .L82+4
	mov	r5, r1
	and	r1, r3, #15
	strb	r1, [r0, #70]
	strb	r1, [r2, #11]
	ubfx	r3, r3, #0, #12
	movs	r1, #4
	mov	r4, r0
	strh	r1, [r2, #14]	@ movhi
	str	r3, [sp]
	ldrh	r3, [r0, #68]
	ldr	r2, [r0, #40]
	ldr	r1, .L82+8
	mov	r0, r5
	bl	furi_string_cat_printf
	ldrb	r0, [r4, #70]	@ zero_extendqisi2
	ldr	r1, .L82+12
	ldr	r2, .L82+16
	ldr	r3, .L82+20
	tst	r0, #8
	it	ne
	movne	r2, r1
	tst	r0, #4
	it	ne
	movne	r3, r1
	tst	r0, #2
	it	ne
	movne	r6, r1
	tst	r0, #1
	ldr	r0, .L82+24
	it	eq
	moveq	r1, r0
	strd	r6, r1, [sp]
	mov	r0, r5
	ldr	r1, .L82+28
	bl	furi_string_cat_printf
	ldr	r1, [r4, #72]
	ldr	r2, .L82+32
	mov	r0, r5
	mvns	r1, r1
	bl	subghz_block_cat_dip
	ldr	r2, [r4, #88]
	ldr	r1, .L82+36
	mov	r0, r5
	add	sp, sp, #8
	@ sp needed
	pop	{r4, r5, r6, lr}
	b	furi_string_cat_printf
.L83:
	.align	2
.L82:
	.word	subghz_block_generic_global
	.word	.LC3
	.word	.LC5
	.word	.LC1
	.word	.LC0
	.word	.LC2
	.word	.LC4
	.word	.LC6
	.word	.LC7
	.word	.LC8
	.size	subghz_protocol_decoder_holtek_th12x_get_string, .-subghz_protocol_decoder_holtek_th12x_get_string
	.section	.text.subghz_protocol_encoder_holtek_th12x_deserialize,"ax",%progbits
	.align	1
	.global	subghz_protocol_encoder_holtek_th12x_deserialize
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_encoder_holtek_th12x_deserialize, %function
subghz_protocol_encoder_holtek_th12x_deserialize:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, lr}
	movs	r2, #12
	mov	r4, r0
	adds	r0, r0, #24
	mov	r5, r1
	bl	subghz_block_generic_deserialize_check_count_bit
	cbnz	r0, .L84
	add	r1, r4, #72
	mov	r0, r5
	bl	subghz_block_read_te
	cbnz	r0, .L84
	mov	r1, r5
	mov	r0, r4
	bl	subghz_block_encoder_read_repeat
	ldr	r2, [r4, #72]
	ldr	r1, .L86
	mov	r0, r4
	pop	{r3, r4, r5, lr}
	b	subghz_block_encoder_start
.L84:
	pop	{r3, r4, r5, pc}
.L87:
	.align	2
.L86:
	.word	subghz_protocol_holtek_th12x_pwm
	.size	subghz_protocol_encoder_holtek_th12x_deserialize, .-subghz_protocol_encoder_holtek_th12x_deserialize
	.section	.rodata.subghz_protocol_decoder_holtek_th12x_serialize.str1.1,"aMS",%progbits,1
.LC9:
	.ascii	"TE\000"
@ Furi log format
.LC10:
	.ascii	"Unable to add TE\000"
.LC11:
	.ascii	"SubGhzProtocolHoltekHt12x\000"
	.section	.text.subghz_protocol_decoder_holtek_th12x_serialize,"ax",%progbits
	.align	1
	.global	subghz_protocol_decoder_holtek_th12x_serialize
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_decoder_holtek_th12x_serialize, %function
subghz_protocol_decoder_holtek_th12x_serialize:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, lr}
	mov	r5, r0
	adds	r0, r0, #40
	mov	r6, r1
	bl	subghz_block_generic_serialize
	mov	r4, r0
	cbnz	r0, .L88
	ldr	r1, .L90
	movs	r3, #1
	add	r2, r5, #88
	mov	r0, r6
	bl	flipper_format_write_uint32
	cbnz	r0, .L88
	ldr	r2, .L90+4
	ldr	r1, .L90+8
	movs	r0, #2
	bl	furi_log_print_format
	mvn	r4, #8
.L88:
	mov	r0, r4
	pop	{r4, r5, r6, pc}
.L91:
	.align	2
.L90:
	.word	.LC9
	.word	.LC10
	.word	.LC11
	.size	subghz_protocol_decoder_holtek_th12x_serialize, .-subghz_protocol_decoder_holtek_th12x_serialize
	.section	.rodata.subghz_protocol_holtek_th12x_pwm,"a"
	.align	1
	.type	subghz_protocol_holtek_th12x_pwm, %object
	.size	subghz_protocol_holtek_th12x_pwm, 26
subghz_protocol_holtek_th12x_pwm:
	.short	1
	.short	2
	.short	2
	.short	1
	.space	2
	.space	1
	.byte	2
	.space	6
	.short	36
	.short	1
	.space	4
	.global	subghz_protocol_holtek_th12x
	.section	.rodata.str1.1,"aMS",%progbits,1
.LC12:
	.ascii	"Holtek_HT12X\000"
	.section	.rodata.subghz_protocol_holtek_th12x,"a"
	.align	2
	.type	subghz_protocol_holtek_th12x, %object
	.size	subghz_protocol_holtek_th12x, 20
subghz_protocol_holtek_th12x:
	.word	.LC12
	.byte	1
	.space	1
	.short	1022
	.word	subghz_protocol_holtek_th12x_encoder
	.word	subghz_protocol_holtek_th12x_decoder
	.space	4
	.global	subghz_protocol_holtek_th12x_encoder
	.section	.rodata.subghz_protocol_holtek_th12x_encoder,"a"
	.align	2
	.type	subghz_protocol_holtek_th12x_encoder, %object
	.size	subghz_protocol_holtek_th12x_encoder, 20
subghz_protocol_holtek_th12x_encoder:
	.word	subghz_protocol_encoder_holtek_th12x_alloc
	.word	subghz_protocol_encoder_holtek_th12x_free
	.word	subghz_protocol_encoder_holtek_th12x_deserialize
	.word	subghz_protocol_encoder_holtek_th12x_stop
	.word	subghz_protocol_encoder_holtek_th12x_yield
	.global	subghz_protocol_holtek_th12x_decoder
	.section	.rodata.subghz_protocol_holtek_th12x_decoder,"a"
	.align	2
	.type	subghz_protocol_holtek_th12x_decoder, %object
	.size	subghz_protocol_holtek_th12x_decoder, 40
subghz_protocol_holtek_th12x_decoder:
	.word	subghz_protocol_decoder_holtek_th12x_alloc
	.word	subghz_protocol_decoder_holtek_th12x_free
	.word	subghz_protocol_decoder_holtek_th12x_feed
	.word	subghz_protocol_decoder_holtek_th12x_reset
	.word	0
	.word	subghz_protocol_decoder_holtek_th12x_get_string
	.word	subghz_protocol_decoder_holtek_th12x_serialize
	.word	subghz_protocol_decoder_holtek_th12x_deserialize
	.word	subghz_protocol_decoder_holtek_th12x_get_hash_data
	.word	0
