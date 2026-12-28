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
	.section	.text.subghz_protocol_encoder_holtek_th12x_stop,"ax",%progbits
	.align	1
	.global	subghz_protocol_encoder_holtek_th12x_stop
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_encoder_holtek_th12x_stop, %function
subghz_protocol_encoder_holtek_th12x_stop:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	movs	r3, #0
	strb	r3, [r0, #4]
	bx	lr
	.size	subghz_protocol_encoder_holtek_th12x_stop, .-subghz_protocol_encoder_holtek_th12x_stop
	.section	.text.subghz_protocol_encoder_holtek_th12x_yield,"ax",%progbits
	.align	1
	.global	subghz_protocol_encoder_holtek_th12x_yield
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_encoder_holtek_th12x_yield, %function
subghz_protocol_encoder_holtek_th12x_yield:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	ldr	r1, [r0, #8]
	push	{r4, lr}
	cbz	r1, .L3
	ldrb	r3, [r0, #4]	@ zero_extendqisi2
	cbnz	r3, .L4
.L3:
	movs	r3, #0
	strb	r3, [r0, #4]
	mov	r0, r3
	bfi	r0, r3, #30, #2
.L5:
	pop	{r4, pc}
.L4:
	ldr	r2, [r0, #12]
	ldr	r3, [r0, #20]
	ldr	r4, [r0, #16]
	ldr	r3, [r3, r2, lsl #2]
	adds	r2, r2, #1
	cmp	r2, r4
	str	r2, [r0, #12]
	bne	.L6
	ldr	r2, .L11
	ldrb	r2, [r2, #16]	@ zero_extendqisi2
	cbnz	r2, .L7
	subs	r1, r1, #1
	str	r1, [r0, #8]
.L7:
	movs	r2, #0
	str	r2, [r0, #12]
.L6:
	mov	r0, r3
	b	.L5
.L12:
	.align	2
.L11:
	.word	subghz_block_generic_global
	.size	subghz_protocol_encoder_holtek_th12x_yield, .-subghz_protocol_encoder_holtek_th12x_yield
	.section	.text.subghz_protocol_decoder_holtek_th12x_reset,"ax",%progbits
	.align	1
	.global	subghz_protocol_decoder_holtek_th12x_reset
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_decoder_holtek_th12x_reset, %function
subghz_protocol_decoder_holtek_th12x_reset:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	movs	r3, #0
	str	r3, [r0, #16]
	bx	lr
	.size	subghz_protocol_decoder_holtek_th12x_reset, .-subghz_protocol_decoder_holtek_th12x_reset
	.section	.rodata.subghz_protocol_encoder_holtek_th12x_alloc.str1.1,"aMS",%progbits,1
.LC0:
	.ascii	"Holtek_HT12X\000"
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
	push	{r4, lr}
	movs	r0, #80
	bl	malloc
	ldr	r3, .L15
	str	r3, [r0]
	ldr	r3, .L15+4
	str	r3, [r0, #24]
	movs	r3, #3
	str	r3, [r0, #8]
	movs	r3, #128
	mov	r4, r0
	str	r3, [r0, #16]
	mov	r0, #512
	bl	malloc
	movs	r3, #0
	str	r0, [r4, #20]
	strb	r3, [r4, #4]
	mov	r0, r4
	pop	{r4, pc}
.L16:
	.align	2
.L15:
	.word	subghz_protocol_holtek_th12x
	.word	.LC0
	.size	subghz_protocol_encoder_holtek_th12x_alloc, .-subghz_protocol_encoder_holtek_th12x_alloc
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
	push	{r3, lr}
	movs	r0, #96
	bl	malloc
	ldr	r2, .L18
	str	r2, [r0]
	ldr	r2, .L18+4
	str	r2, [r0, #40]
	pop	{r3, pc}
.L19:
	.align	2
.L18:
	.word	subghz_protocol_holtek_th12x
	.word	.LC0
	.size	subghz_protocol_decoder_holtek_th12x_alloc, .-subghz_protocol_decoder_holtek_th12x_alloc
	.section	.text.subghz_protocol_encoder_holtek_th12x_free,"ax",%progbits
	.align	1
	.global	subghz_protocol_encoder_holtek_th12x_free
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_encoder_holtek_th12x_free, %function
subghz_protocol_encoder_holtek_th12x_free:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	mov	r4, r0
	ldr	r0, [r0, #20]
	bl	free
	mov	r0, r4
	pop	{r4, lr}
	b	free
	.size	subghz_protocol_encoder_holtek_th12x_free, .-subghz_protocol_encoder_holtek_th12x_free
	.section	.text.subghz_protocol_decoder_holtek_th12x_free,"ax",%progbits
	.align	1
	.global	subghz_protocol_decoder_holtek_th12x_free
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_decoder_holtek_th12x_free, %function
subghz_protocol_decoder_holtek_th12x_free:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	b	free
	.size	subghz_protocol_decoder_holtek_th12x_free, .-subghz_protocol_decoder_holtek_th12x_free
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
	cmp	r2, #8960
	ite	cc
	rsbcc	r2, r2, #8960
	subcs	r2, r2, #8960
	cmp	r2, #4000
	bcs	.L22
.L69:
	movs	r3, #1
	b	.L68
.L27:
	cbz	r1, .L34
	cmp	r2, #320
	ite	cc
	rsbcc	r3, r2, #320
	subcs	r3, r2, #320
	cmp	r3, #199
	bhi	.L34
	movs	r0, #0
	movs	r1, #0
	movs	r3, #2
	strd	r0, [r4, #24]
	str	r3, [r4, #16]
	movs	r3, #0
	strb	r3, [r4, #32]
	str	r2, [r4, #88]
.L22:
	pop	{r3, r4, r5, pc}
.L34:
	movs	r3, #0
.L68:
	str	r3, [r4, #16]
	b	.L22
.L26:
	cmp	r1, #0
	bne	.L34
	movw	r3, #3399
	cmp	r2, r3
	bls	.L35
	ldrb	r2, [r4, #32]	@ zero_extendqisi2
	cmp	r2, #12
	bne	.L36
	ldrd	r5, r0, [r4, #24]
	ldr	r3, [r4, #92]
	cmp	r1, r0
	it	eq
	cmpeq	r3, r5
	bne	.L38
	cbz	r3, .L38
	ldr	r3, [r4, #88]
	strh	r2, [r4, #68]	@ movhi
	movs	r1, #37
	udiv	r3, r3, r1
	str	r3, [r4, #88]
	ldr	r3, [r4, #4]
	strd	r5, r0, [r4, #48]
	cbz	r3, .L38
	ldr	r1, [r4, #8]
	mov	r0, r4
	blx	r3
.L38:
	ldr	r3, [r4, #24]
	str	r3, [r4, #92]
.L36:
	movs	r3, #0
	movs	r2, #0
	strd	r2, [r4, #24]
	movs	r3, #0
	strb	r3, [r4, #32]
	str	r3, [r4, #88]
	b	.L69
.L35:
	ldr	r3, [r4, #88]
	str	r2, [r4, #20]
	add	r3, r3, r2
	str	r3, [r4, #88]
	movs	r3, #3
	b	.L68
.L24:
	cmp	r1, #0
	beq	.L34
	ldr	r3, [r4, #88]
	add	r3, r3, r2
	str	r3, [r4, #88]
	ldr	r3, [r4, #20]
	cmp	r3, #640
	bcs	.L40
	rsb	r1, r3, #640
	cmp	r1, #400
	bcc	.L41
.L42:
	rsb	r3, r3, #320
.L49:
	cmp	r3, #199
	bhi	.L34
	cmp	r2, #640
	ite	cc
	rsbcc	r2, r2, #640
	subcs	r2, r2, #640
	cmp	r2, #400
	bcs	.L34
	movs	r1, #0
	b	.L67
.L40:
	sub	r3, r3, #640
	cmp	r3, #400
	bcs	.L34
	cmp	r2, #320
	ite	cc
	rsbcc	r2, r2, #320
	subcs	r2, r2, #320
	cmp	r2, #199
	bhi	.L34
.L44:
	movs	r1, #1
.L67:
	add	r0, r4, #16
	bl	subghz_protocol_blocks_add_bit
	movs	r3, #2
	b	.L68
.L41:
	cmp	r2, #320
	ite	cc
	rsbcc	r1, r2, #320
	subcs	r1, r2, #320
	cmp	r1, #199
	bls	.L44
	cmp	r3, #320
	bcc	.L42
	sub	r3, r3, #320
	b	.L49
	.size	subghz_protocol_decoder_holtek_th12x_feed, .-subghz_protocol_decoder_holtek_th12x_feed
	.section	.text.subghz_protocol_decoder_holtek_th12x_get_hash_data,"ax",%progbits
	.align	1
	.global	subghz_protocol_decoder_holtek_th12x_get_hash_data
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_decoder_holtek_th12x_get_hash_data, %function
subghz_protocol_decoder_holtek_th12x_get_hash_data:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	ldrb	r1, [r0, #32]	@ zero_extendqisi2
	lsrs	r1, r1, #3
	adds	r1, r1, #1
	adds	r0, r0, #16
	b	subghz_protocol_blocks_get_hash_data_long
	.size	subghz_protocol_decoder_holtek_th12x_get_hash_data, .-subghz_protocol_decoder_holtek_th12x_get_hash_data
	.section	.rodata.subghz_protocol_decoder_holtek_th12x_get_string.str1.1,"aMS",%progbits,1
.LC1:
	.ascii	"B1 \000"
.LC2:
	.ascii	"\000"
.LC3:
	.ascii	"B2 \000"
.LC4:
	.ascii	"B3 \000"
.LC5:
	.ascii	"B4 \000"
.LC6:
	.ascii	"%s %db\015\012Key:0x%03lX\015\012Btn: \000"
.LC7:
	.ascii	"%s%s%s%s\015\012\000"
.LC8:
	.ascii	"DIP:%c%c%c%c%c%c%c%c\015\012Te:%luus\015\012\000"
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
	push	{r4, r5, r6, r7, lr}
	ldr	r3, [r0, #48]
	ldr	r4, .L94
	ubfx	r2, r3, #4, #8
	str	r2, [r0, #72]
	ldr	r2, .L94+4
	sub	sp, sp, #36
	mov	r6, r1
	and	r1, r3, #15
	strb	r1, [r0, #70]
	strb	r1, [r2, #11]
	ubfx	r3, r3, #0, #12
	movs	r1, #4
	mov	r5, r0
	strh	r1, [r2, #14]	@ movhi
	str	r3, [sp]
	ldrh	r3, [r0, #68]
	ldr	r2, [r0, #40]
	ldr	r1, .L94+8
	mov	r0, r6
	bl	furi_string_cat_printf
	ldrb	r1, [r5, #70]	@ zero_extendqisi2
	ldr	r2, .L94+12
	ldr	r3, .L94+16
	ldr	r0, .L94+20
	tst	r1, #8
	it	ne
	movne	r2, r4
	tst	r1, #4
	it	ne
	movne	r3, r4
	tst	r1, #2
	it	ne
	movne	r0, r4
	tst	r1, #1
	ldr	r1, .L94+24
	it	eq
	moveq	r4, r1
	strd	r0, r4, [sp]
	ldr	r1, .L94+28
	mov	r0, r6
	bl	furi_string_cat_printf
	ldr	r4, [r5, #72]
	ldr	r5, [r5, #88]
	str	r5, [sp, #24]
	tst	r4, #128
	ite	ne
	movne	r2, #48
	moveq	r2, #49
	tst	r4, #64
	ite	ne
	movne	r3, #48
	moveq	r3, #49
	tst	r4, #32
	ite	ne
	movne	r1, #48
	moveq	r1, #49
	tst	r4, #16
	ite	ne
	movne	r0, #48
	moveq	r0, #49
	tst	r4, #8
	ite	ne
	movne	r7, #48
	moveq	r7, #49
	tst	r4, #4
	ite	ne
	movne	ip, #48
	moveq	ip, #49
	tst	r4, #2
	and	r4, r4, #1
	ite	ne
	movne	lr, #48
	moveq	lr, #49
	rsb	r4, r4, #49
	strd	r1, r0, [sp]
	strd	lr, r4, [sp, #16]
	strd	r7, ip, [sp, #8]
	ldr	r1, .L94+32
	mov	r0, r6
	bl	furi_string_cat_printf
	add	sp, sp, #36
	@ sp needed
	pop	{r4, r5, r6, r7, pc}
.L95:
	.align	2
.L94:
	.word	.LC2
	.word	subghz_block_generic_global
	.word	.LC6
	.word	.LC1
	.word	.LC3
	.word	.LC4
	.word	.LC5
	.word	.LC7
	.word	.LC8
	.size	subghz_protocol_decoder_holtek_th12x_get_string, .-subghz_protocol_decoder_holtek_th12x_get_string
	.section	.rodata.subghz_protocol_encoder_holtek_th12x_deserialize.str1.1,"aMS",%progbits,1
.LC9:
	.ascii	"Rewind error\000"
.LC10:
	.ascii	"SubGhzProtocolHoltekHt12x\000"
.LC11:
	.ascii	"TE\000"
.LC12:
	.ascii	"Missing TE\000"
.LC13:
	.ascii	"Repeat\000"
.LC14:
	.ascii	"Size upload exceeds allocated encoder buffer.\000"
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
	push	{r4, r5, r6, r7, r8, lr}
	movs	r2, #12
	mov	r4, r0
	adds	r0, r0, #24
	mov	r6, r1
	bl	subghz_block_generic_deserialize_check_count_bit
	mov	r5, r0
	cbnz	r0, .L96
	mov	r0, r6
	bl	flipper_format_rewind
	cbnz	r0, .L98
	ldr	r2, .L106
	ldr	r1, .L106+4
	movs	r0, #2
	bl	furi_log_print_format
	mvn	r5, #9
.L96:
	mov	r0, r5
	pop	{r4, r5, r6, r7, r8, pc}
.L98:
	ldr	r1, .L106+8
	movs	r3, #1
	add	r2, r4, #72
	mov	r0, r6
	bl	flipper_format_read_uint32
	cbnz	r0, .L99
	ldr	r2, .L106+12
	ldr	r1, .L106+4
	movs	r0, #2
	bl	furi_log_print_format
	mvn	r5, #8
	b	.L96
.L99:
	ldr	r1, .L106+16
	movs	r3, #1
	add	r2, r4, #8
	mov	r0, r6
	bl	flipper_format_read_uint32
	ldrh	r3, [r4, #52]
	ldr	r0, [r4, #16]
	adds	r2, r3, #1
	cmp	r0, r2, lsl #1
	lsl	r1, r2, #1
	bcs	.L100
	ldr	r2, .L106+20
	ldr	r1, .L106+4
	movs	r0, #2
	bl	furi_log_print_format
	mvn	r5, #11
	b	.L96
.L100:
	ldr	r6, [r4, #72]
	ldr	r7, [r4, #20]
	str	r1, [r4, #16]
	movs	r2, #36
	muls	r2, r6, r2
	bic	r2, r2, #-1073741824
	bic	r0, r6, #-1073741824
	orr	r2, r2, #1073741824
	str	r2, [r7]
	lsls	r6, r6, #1
	orr	r2, r0, #-2147483648
	str	r2, [r7, #4]
	bic	r6, r6, #-1073741824
	adds	r7, r7, #8
	uxtb	r3, r3
.L105:
	subs	r3, r3, #1
	bcs	.L103
	movs	r3, #1
	strb	r3, [r4, #4]
	b	.L96
.L103:
	ldrd	r2, r8, [r4, #32]
	rsb	lr, r3, #32
	sub	r1, r3, #32
	lsrs	r2, r2, r3
	lsl	lr, r8, lr
	lsr	r1, r8, r1
	orr	r2, r2, lr
	orrs	r2, r2, r1
	lsls	r2, r2, #31
	add	ip, r7, #4
	ittee	pl
	movpl	r1, r0
	movpl	r2, r6
	movmi	r1, r6
	movmi	r2, r0
	orr	r1, r1, #1073741824
	orr	r2, r2, #-2147483648
	str	r1, [r7], #8
	str	r2, [ip]
	b	.L105
.L107:
	.align	2
.L106:
	.word	.LC9
	.word	.LC10
	.word	.LC11
	.word	.LC12
	.word	.LC13
	.word	.LC14
	.size	subghz_protocol_encoder_holtek_th12x_deserialize, .-subghz_protocol_encoder_holtek_th12x_deserialize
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
	push	{r4, r5, r6, lr}
	movs	r2, #12
	mov	r6, r0
	adds	r0, r0, #40
	mov	r5, r1
	bl	subghz_block_generic_deserialize_check_count_bit
	mov	r4, r0
	cbnz	r0, .L108
	mov	r0, r5
	bl	flipper_format_rewind
	cbnz	r0, .L110
	ldr	r2, .L111
	ldr	r1, .L111+4
	movs	r0, #2
	bl	furi_log_print_format
	mvn	r4, #9
.L108:
	mov	r0, r4
	pop	{r4, r5, r6, pc}
.L110:
	ldr	r1, .L111+8
	movs	r3, #1
	add	r2, r6, #88
	mov	r0, r5
	bl	flipper_format_read_uint32
	cmp	r0, #0
	bne	.L108
	ldr	r2, .L111+12
	ldr	r1, .L111+4
	movs	r0, #2
	bl	furi_log_print_format
	mvn	r4, #8
	b	.L108
.L112:
	.align	2
.L111:
	.word	.LC9
	.word	.LC10
	.word	.LC11
	.word	.LC12
	.size	subghz_protocol_decoder_holtek_th12x_deserialize, .-subghz_protocol_decoder_holtek_th12x_deserialize
	.section	.rodata.subghz_protocol_decoder_holtek_th12x_serialize.str1.1,"aMS",%progbits,1
.LC15:
	.ascii	"Unable to add TE\000"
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
	cbnz	r0, .L113
	ldr	r1, .L115
	movs	r3, #1
	add	r2, r5, #88
	mov	r0, r6
	bl	flipper_format_write_uint32
	cbnz	r0, .L113
	ldr	r2, .L115+4
	ldr	r1, .L115+8
	movs	r0, #2
	bl	furi_log_print_format
	mvn	r4, #8
.L113:
	mov	r0, r4
	pop	{r4, r5, r6, pc}
.L116:
	.align	2
.L115:
	.word	.LC11
	.word	.LC15
	.word	.LC10
	.size	subghz_protocol_decoder_holtek_th12x_serialize, .-subghz_protocol_decoder_holtek_th12x_serialize
	.global	subghz_protocol_holtek_th12x
	.section	.rodata.subghz_protocol_holtek_th12x,"a"
	.align	2
	.type	subghz_protocol_holtek_th12x, %object
	.size	subghz_protocol_holtek_th12x, 20
subghz_protocol_holtek_th12x:
	.word	.LC0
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
