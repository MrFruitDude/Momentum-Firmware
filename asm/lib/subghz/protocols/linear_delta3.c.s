@ Main firmware build of lib/subghz/protocols/linear_delta3.c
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
	.file	"linear_delta3.c"
	.text
	.section	.text.subghz_protocol_encoder_linear_delta3_stop,"ax",%progbits
	.align	1
	.global	subghz_protocol_encoder_linear_delta3_stop
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_encoder_linear_delta3_stop, %function
subghz_protocol_encoder_linear_delta3_stop:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	movs	r3, #0
	strb	r3, [r0, #4]
	bx	lr
	.size	subghz_protocol_encoder_linear_delta3_stop, .-subghz_protocol_encoder_linear_delta3_stop
	.section	.text.subghz_protocol_encoder_linear_delta3_yield,"ax",%progbits
	.align	1
	.global	subghz_protocol_encoder_linear_delta3_yield
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_encoder_linear_delta3_yield, %function
subghz_protocol_encoder_linear_delta3_yield:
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
	.size	subghz_protocol_encoder_linear_delta3_yield, .-subghz_protocol_encoder_linear_delta3_yield
	.section	.text.subghz_protocol_decoder_linear_delta3_reset,"ax",%progbits
	.align	1
	.global	subghz_protocol_decoder_linear_delta3_reset
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_decoder_linear_delta3_reset, %function
subghz_protocol_decoder_linear_delta3_reset:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	movs	r3, #0
	str	r3, [r0, #16]
	str	r3, [r0, #88]
	bx	lr
	.size	subghz_protocol_decoder_linear_delta3_reset, .-subghz_protocol_decoder_linear_delta3_reset
	.section	.rodata.subghz_protocol_encoder_linear_delta3_alloc.str1.1,"aMS",%progbits,1
.LC0:
	.ascii	"LinearDelta3\000"
	.section	.text.subghz_protocol_encoder_linear_delta3_alloc,"ax",%progbits
	.align	1
	.global	subghz_protocol_encoder_linear_delta3_alloc
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_encoder_linear_delta3_alloc, %function
subghz_protocol_encoder_linear_delta3_alloc:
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
	movs	r3, #16
	mov	r4, r0
	str	r3, [r0, #16]
	movs	r0, #64
	bl	malloc
	movs	r3, #0
	str	r0, [r4, #20]
	strb	r3, [r4, #4]
	mov	r0, r4
	pop	{r4, pc}
.L16:
	.align	2
.L15:
	.word	subghz_protocol_linear_delta3
	.word	.LC0
	.size	subghz_protocol_encoder_linear_delta3_alloc, .-subghz_protocol_encoder_linear_delta3_alloc
	.section	.text.subghz_protocol_decoder_linear_delta3_alloc,"ax",%progbits
	.align	1
	.global	subghz_protocol_decoder_linear_delta3_alloc
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_decoder_linear_delta3_alloc, %function
subghz_protocol_decoder_linear_delta3_alloc:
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
	.word	subghz_protocol_linear_delta3
	.word	.LC0
	.size	subghz_protocol_decoder_linear_delta3_alloc, .-subghz_protocol_decoder_linear_delta3_alloc
	.section	.text.subghz_protocol_encoder_linear_delta3_free,"ax",%progbits
	.align	1
	.global	subghz_protocol_encoder_linear_delta3_free
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_encoder_linear_delta3_free, %function
subghz_protocol_encoder_linear_delta3_free:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	mov	r4, r0
	ldr	r0, [r0, #20]
	bl	free
	mov	r0, r4
	pop	{r4, lr}
	b	free
	.size	subghz_protocol_encoder_linear_delta3_free, .-subghz_protocol_encoder_linear_delta3_free
	.section	.text.subghz_protocol_decoder_linear_delta3_free,"ax",%progbits
	.align	1
	.global	subghz_protocol_decoder_linear_delta3_free
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_decoder_linear_delta3_free, %function
subghz_protocol_decoder_linear_delta3_free:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	b	free
	.size	subghz_protocol_decoder_linear_delta3_free, .-subghz_protocol_decoder_linear_delta3_free
	.section	.text.subghz_protocol_decoder_linear_delta3_deserialize,"ax",%progbits
	.align	1
	.global	subghz_protocol_decoder_linear_delta3_deserialize
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_decoder_linear_delta3_deserialize, %function
subghz_protocol_decoder_linear_delta3_deserialize:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	movs	r2, #8
	adds	r0, r0, #40
	b	subghz_block_generic_deserialize_check_count_bit
	.size	subghz_protocol_decoder_linear_delta3_deserialize, .-subghz_protocol_decoder_linear_delta3_deserialize
	.section	.text.subghz_protocol_decoder_linear_delta3_feed,"ax",%progbits
	.align	1
	.global	subghz_protocol_decoder_linear_delta3_feed
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_decoder_linear_delta3_feed, %function
subghz_protocol_decoder_linear_delta3_feed:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, lr}
	ldr	r3, [r0, #16]
	cmp	r3, #1
	mov	r4, r0
	beq	.L24
	cmp	r3, #2
	beq	.L25
	cmp	r3, #0
	bne	.L23
	cmp	r1, #0
	bne	.L23
	movw	r3, #34999
	cmp	r2, r3
	itete	ls
	rsbls	r2, r2, #34816
	subhi	r2, r2, #34816
	addls	r2, r2, #184
	subhi	r2, r2, #184
	cmp	r2, #3600
	bcs	.L23
	movs	r3, #0
	movs	r2, #0
	strd	r2, [r0, #24]
	movs	r3, #0
	strb	r3, [r0, #32]
.L66:
	movs	r3, #1
	b	.L68
.L24:
	cmp	r1, #0
	beq	.L31
	str	r2, [r0, #20]
	movs	r3, #2
.L68:
	str	r3, [r4, #16]
	b	.L23
.L25:
	cmp	r1, #0
	bne	.L31
	ldr	r3, [r0, #20]
	movw	r0, #4999
	cmp	r2, r0
	bls	.L32
	cmp	r3, #500
	str	r1, [r4, #16]
	bcs	.L33
	rsb	r3, r3, #500
	cmp	r3, #149
	bhi	.L35
.L34:
	movs	r1, #1
.L61:
	add	r0, r4, #16
	bl	subghz_protocol_blocks_add_bit
.L35:
	ldrb	r2, [r4, #32]	@ zero_extendqisi2
	cmp	r2, #8
	bne	.L23
	ldrd	r0, r1, [r4, #24]
	ldr	r5, [r4, #88]
	movs	r3, #0
	cmp	r3, r1
	it	eq
	cmpeq	r5, r0
	bne	.L40
	cbz	r5, .L40
	str	r3, [r4, #64]
	strb	r3, [r4, #70]
	ldr	r3, [r4, #4]
	strh	r2, [r4, #68]	@ movhi
	strd	r0, r1, [r4, #48]
	cbz	r3, .L40
	ldr	r1, [r4, #8]
	mov	r0, r4
	blx	r3
.L40:
	movs	r3, #1
	str	r3, [r4, #16]
	ldr	r3, [r4, #24]
	str	r3, [r4, #88]
.L23:
	pop	{r3, r4, r5, pc}
.L33:
	sub	r2, r3, #500
	cmp	r2, #149
	bls	.L34
	cmp	r3, #2000
	ite	cc
	rsbcc	r3, r3, #2000
	subcs	r3, r3, #2000
	cmp	r3, #149
	bhi	.L35
	movs	r1, #0
	b	.L61
.L32:
	cmp	r3, #500
	bcs	.L42
	rsb	r3, r3, #500
	cmp	r3, #149
	bls	.L43
.L31:
	movs	r3, #0
	b	.L68
.L42:
	sub	r1, r3, #500
	cmp	r1, #149
	bhi	.L44
.L43:
	movw	r3, #3499
	cmp	r2, r3
	itte	ls
	rsbls	r2, r2, #3488
	addls	r2, r2, #12
	subwhi	r2, r2, #3500
	cmp	r2, #149
	bhi	.L31
	movs	r1, #1
.L67:
	add	r0, r4, #16
	bl	subghz_protocol_blocks_add_bit
	b	.L66
.L44:
	cmp	r3, #2000
	ite	cc
	rsbcc	r3, r3, #2000
	subcs	r3, r3, #2000
	cmp	r3, #149
	bhi	.L31
	cmp	r2, #2000
	ite	cc
	rsbcc	r2, r2, #2000
	subcs	r2, r2, #2000
	cmp	r2, #149
	bhi	.L31
	movs	r1, #0
	b	.L67
	.size	subghz_protocol_decoder_linear_delta3_feed, .-subghz_protocol_decoder_linear_delta3_feed
	.section	.text.subghz_protocol_decoder_linear_delta3_get_hash_data,"ax",%progbits
	.align	1
	.global	subghz_protocol_decoder_linear_delta3_get_hash_data
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_decoder_linear_delta3_get_hash_data, %function
subghz_protocol_decoder_linear_delta3_get_hash_data:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	ldrb	r1, [r0, #32]	@ zero_extendqisi2
	adds	r0, r0, #16
	lsrs	r1, r1, #3
	b	subghz_protocol_blocks_get_hash_data_long
	.size	subghz_protocol_decoder_linear_delta3_get_hash_data, .-subghz_protocol_decoder_linear_delta3_get_hash_data
	.section	.text.subghz_protocol_decoder_linear_delta3_serialize,"ax",%progbits
	.align	1
	.global	subghz_protocol_decoder_linear_delta3_serialize
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_decoder_linear_delta3_serialize, %function
subghz_protocol_decoder_linear_delta3_serialize:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	adds	r0, r0, #40
	b	subghz_block_generic_serialize
	.size	subghz_protocol_decoder_linear_delta3_serialize, .-subghz_protocol_decoder_linear_delta3_serialize
	.section	.rodata.subghz_protocol_decoder_linear_delta3_get_string.str1.1,"aMS",%progbits,1
.LC1:
	.ascii	"%s %dbit\015\012Key:0x%lX\015\012DIP:%c%c%c%c%c%c%c"
	.ascii	"%c\015\012\000"
	.section	.text.subghz_protocol_decoder_linear_delta3_get_string,"ax",%progbits
	.align	1
	.global	subghz_protocol_decoder_linear_delta3_get_string
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_decoder_linear_delta3_get_string, %function
subghz_protocol_decoder_linear_delta3_get_string:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	mov	r2, r0
	push	{r4, r5, r6, r7, r8, lr}
	ldr	r3, [r2, #48]
	tst	r3, #128
	ite	ne
	movne	r4, #48
	moveq	r4, #49
	tst	r3, #64
	ite	ne
	movne	r5, #48
	moveq	r5, #49
	tst	r3, #32
	ite	ne
	movne	r6, #48
	moveq	r6, #49
	tst	r3, #16
	ite	ne
	movne	r7, #48
	moveq	r7, #49
	tst	r3, #8
	ite	ne
	movne	ip, #48
	moveq	ip, #49
	tst	r3, #4
	ite	ne
	movne	lr, #48
	moveq	lr, #49
	mov	r0, r1
	tst	r3, #2
	uxtb	r1, r3
	and	r3, r3, #1
	sub	sp, sp, #40
	ite	ne
	movne	r8, #48
	moveq	r8, #49
	rsb	r3, r3, #49
	strd	r8, r3, [sp, #28]
	strd	ip, lr, [sp, #20]
	strd	r6, r7, [sp, #12]
	strd	r4, r5, [sp, #4]
	str	r1, [sp]
	ldrh	r3, [r2, #68]
	ldr	r1, .L88
	ldr	r2, [r2, #40]
	bl	furi_string_cat_printf
	add	sp, sp, #40
	@ sp needed
	pop	{r4, r5, r6, r7, r8, pc}
.L89:
	.align	2
.L88:
	.word	.LC1
	.size	subghz_protocol_decoder_linear_delta3_get_string, .-subghz_protocol_decoder_linear_delta3_get_string
	.section	.rodata.subghz_protocol_encoder_linear_delta3_deserialize.str1.1,"aMS",%progbits,1
.LC2:
	.ascii	"Repeat\000"
.LC3:
	.ascii	"Size upload exceeds allocated encoder buffer.\000"
.LC4:
	.ascii	"SubGhzProtocolLinearDelta3\000"
	.section	.text.subghz_protocol_encoder_linear_delta3_deserialize,"ax",%progbits
	.align	1
	.global	subghz_protocol_encoder_linear_delta3_deserialize
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_encoder_linear_delta3_deserialize, %function
subghz_protocol_encoder_linear_delta3_deserialize:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, r6, r7, r8, r9, lr}
	movs	r2, #8
	mov	r4, r0
	adds	r0, r0, #24
	mov	r6, r1
	bl	subghz_block_generic_deserialize_check_count_bit
	mov	r5, r0
	cbnz	r0, .L90
	ldr	r1, .L99
	movs	r3, #1
	add	r2, r4, #8
	mov	r0, r6
	bl	flipper_format_read_uint32
	ldrh	r3, [r4, #52]
	ldr	r1, [r4, #16]
	cmp	r1, r3, lsl #1
	lsl	r2, r3, #1
	bcs	.L92
	ldr	r2, .L99+4
	ldr	r1, .L99+8
	movs	r0, #2
	bl	furi_log_print_format
	mvn	r5, #11
.L90:
	mov	r0, r5
	pop	{r3, r4, r5, r6, r7, r8, r9, pc}
.L92:
	ldrd	lr, r8, [r4, #32]
	ldr	r6, [r4, #20]
	str	r2, [r4, #16]
	uxtb	r3, r3
	mov	r1, r5
.L93:
	uxtb	r2, r3
	cmp	r2, #1
	add	ip, r6, r1
	add	r7, r1, #4
	bhi	.L95
	tst	lr, #1
	ittee	eq
	moveq	r2, #2000
	movweq	r3, #35000
	movne	r2, #500
	movwne	r3, #36500
	orr	r3, r3, #1073741824
	orr	r2, r2, #-2147483648
	str	r2, [ip]
	str	r3, [r6, r7]
	movs	r3, #1
	strb	r3, [r4, #4]
	b	.L90
.L95:
	subs	r3, r3, #1
	rsb	r9, r3, #32
	sub	r0, r3, #32
	lsr	r2, lr, r3
	lsl	r9, r8, r9
	lsr	r0, r8, r0
	orr	r2, r2, r9
	orrs	r2, r2, r0
	lsls	r2, r2, #31
	ittee	pl
	movpl	r2, #2000
	movpl	r0, r2
	movmi	r2, #500
	movwmi	r0, #3500
	orr	r2, r2, #-2147483648
	orr	r0, r0, #1073741824
	str	r2, [ip]
	adds	r1, r1, #8
	str	r0, [r6, r7]
	b	.L93
.L100:
	.align	2
.L99:
	.word	.LC2
	.word	.LC3
	.word	.LC4
	.size	subghz_protocol_encoder_linear_delta3_deserialize, .-subghz_protocol_encoder_linear_delta3_deserialize
	.global	subghz_protocol_linear_delta3
	.section	.rodata.subghz_protocol_linear_delta3,"a"
	.align	2
	.type	subghz_protocol_linear_delta3, %object
	.size	subghz_protocol_linear_delta3, 20
subghz_protocol_linear_delta3:
	.word	.LC0
	.byte	1
	.space	1
	.short	934
	.word	subghz_protocol_linear_delta3_encoder
	.word	subghz_protocol_linear_delta3_decoder
	.space	4
	.global	subghz_protocol_linear_delta3_encoder
	.section	.rodata.subghz_protocol_linear_delta3_encoder,"a"
	.align	2
	.type	subghz_protocol_linear_delta3_encoder, %object
	.size	subghz_protocol_linear_delta3_encoder, 20
subghz_protocol_linear_delta3_encoder:
	.word	subghz_protocol_encoder_linear_delta3_alloc
	.word	subghz_protocol_encoder_linear_delta3_free
	.word	subghz_protocol_encoder_linear_delta3_deserialize
	.word	subghz_protocol_encoder_linear_delta3_stop
	.word	subghz_protocol_encoder_linear_delta3_yield
	.global	subghz_protocol_linear_delta3_decoder
	.section	.rodata.subghz_protocol_linear_delta3_decoder,"a"
	.align	2
	.type	subghz_protocol_linear_delta3_decoder, %object
	.size	subghz_protocol_linear_delta3_decoder, 40
subghz_protocol_linear_delta3_decoder:
	.word	subghz_protocol_decoder_linear_delta3_alloc
	.word	subghz_protocol_decoder_linear_delta3_free
	.word	subghz_protocol_decoder_linear_delta3_feed
	.word	subghz_protocol_decoder_linear_delta3_reset
	.word	0
	.word	subghz_protocol_decoder_linear_delta3_get_string
	.word	subghz_protocol_decoder_linear_delta3_serialize
	.word	subghz_protocol_decoder_linear_delta3_deserialize
	.word	subghz_protocol_decoder_linear_delta3_get_hash_data
	.word	0
