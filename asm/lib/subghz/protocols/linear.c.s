@ Main firmware build of lib/subghz/protocols/linear.c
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
	.file	"linear.c"
	.text
	.section	.text.subghz_protocol_encoder_linear_stop,"ax",%progbits
	.align	1
	.global	subghz_protocol_encoder_linear_stop
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_encoder_linear_stop, %function
subghz_protocol_encoder_linear_stop:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	movs	r3, #0
	strb	r3, [r0, #4]
	bx	lr
	.size	subghz_protocol_encoder_linear_stop, .-subghz_protocol_encoder_linear_stop
	.section	.text.subghz_protocol_encoder_linear_yield,"ax",%progbits
	.align	1
	.global	subghz_protocol_encoder_linear_yield
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_encoder_linear_yield, %function
subghz_protocol_encoder_linear_yield:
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
	.size	subghz_protocol_encoder_linear_yield, .-subghz_protocol_encoder_linear_yield
	.section	.text.subghz_protocol_decoder_linear_reset,"ax",%progbits
	.align	1
	.global	subghz_protocol_decoder_linear_reset
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_decoder_linear_reset, %function
subghz_protocol_decoder_linear_reset:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	movs	r3, #0
	str	r3, [r0, #16]
	bx	lr
	.size	subghz_protocol_decoder_linear_reset, .-subghz_protocol_decoder_linear_reset
	.section	.rodata.subghz_protocol_encoder_linear_alloc.str1.1,"aMS",%progbits,1
.LC0:
	.ascii	"Linear\000"
	.section	.text.subghz_protocol_encoder_linear_alloc,"ax",%progbits
	.align	1
	.global	subghz_protocol_encoder_linear_alloc
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_encoder_linear_alloc, %function
subghz_protocol_encoder_linear_alloc:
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
	movs	r3, #28
	mov	r4, r0
	str	r3, [r0, #16]
	movs	r0, #112
	bl	malloc
	movs	r3, #0
	str	r0, [r4, #20]
	strb	r3, [r4, #4]
	mov	r0, r4
	pop	{r4, pc}
.L16:
	.align	2
.L15:
	.word	subghz_protocol_linear
	.word	.LC0
	.size	subghz_protocol_encoder_linear_alloc, .-subghz_protocol_encoder_linear_alloc
	.section	.text.subghz_protocol_decoder_linear_alloc,"ax",%progbits
	.align	1
	.global	subghz_protocol_decoder_linear_alloc
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_decoder_linear_alloc, %function
subghz_protocol_decoder_linear_alloc:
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
	.word	subghz_protocol_linear
	.word	.LC0
	.size	subghz_protocol_decoder_linear_alloc, .-subghz_protocol_decoder_linear_alloc
	.section	.text.subghz_protocol_encoder_linear_free,"ax",%progbits
	.align	1
	.global	subghz_protocol_encoder_linear_free
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_encoder_linear_free, %function
subghz_protocol_encoder_linear_free:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	mov	r4, r0
	ldr	r0, [r0, #20]
	bl	free
	mov	r0, r4
	pop	{r4, lr}
	b	free
	.size	subghz_protocol_encoder_linear_free, .-subghz_protocol_encoder_linear_free
	.section	.text.subghz_protocol_decoder_linear_free,"ax",%progbits
	.align	1
	.global	subghz_protocol_decoder_linear_free
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_decoder_linear_free, %function
subghz_protocol_decoder_linear_free:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	b	free
	.size	subghz_protocol_decoder_linear_free, .-subghz_protocol_decoder_linear_free
	.section	.text.subghz_protocol_decoder_linear_deserialize,"ax",%progbits
	.align	1
	.global	subghz_protocol_decoder_linear_deserialize
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_decoder_linear_deserialize, %function
subghz_protocol_decoder_linear_deserialize:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	movs	r2, #10
	adds	r0, r0, #40
	b	subghz_block_generic_deserialize_check_count_bit
	.size	subghz_protocol_decoder_linear_deserialize, .-subghz_protocol_decoder_linear_deserialize
	.section	.text.subghz_protocol_decoder_linear_feed,"ax",%progbits
	.align	1
	.global	subghz_protocol_decoder_linear_feed
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_decoder_linear_feed, %function
subghz_protocol_decoder_linear_feed:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	ldr	r3, [r0, #16]
	cmp	r3, #1
	push	{r4, lr}
	mov	r4, r0
	beq	.L24
	cmp	r3, #2
	beq	.L25
	cbnz	r3, .L23
	cbnz	r1, .L23
	movw	r3, #20999
	cmp	r2, r3
	itete	ls
	rsbls	r2, r2, #20992
	subhi	r2, r2, #20992
	addls	r2, r2, #8
	subhi	r2, r2, #8
	movw	r3, #5249
	cmp	r2, r3
	bhi	.L23
	movs	r3, #0
	movs	r2, #0
	strd	r2, [r0, #24]
	movs	r3, #0
	strb	r3, [r0, #32]
.L64:
	movs	r3, #1
	b	.L62
.L24:
	cmp	r1, #0
	beq	.L31
	str	r2, [r0, #20]
	movs	r3, #2
.L62:
	str	r3, [r4, #16]
.L23:
	pop	{r4, pc}
.L25:
	cmp	r1, #0
	bne	.L31
	movw	r3, #2499
	cmp	r2, r3
	bls	.L32
	movw	r3, #20999
	cmp	r2, r3
	itete	ls
	rsbls	r2, r2, #20992
	subhi	r2, r2, #20992
	addls	r2, r2, #8
	subhi	r2, r2, #8
	movw	r3, #5250
	cmp	r2, r3
	str	r1, [r0, #16]
	bhi	.L23
	ldr	r3, [r0, #20]
	cmp	r3, #500
	bcs	.L35
	rsb	r3, r3, #500
	cmp	r3, #350
	bcs	.L37
.L36:
	movs	r1, #0
.L57:
	add	r0, r4, #16
	bl	subghz_protocol_blocks_add_bit
.L37:
	ldrb	r3, [r4, #32]	@ zero_extendqisi2
	cmp	r3, #10
	bne	.L23
	ldrd	r0, [r4, #24]
	strh	r3, [r4, #68]	@ movhi
	ldr	r3, [r4, #4]
	movs	r2, #0
	strd	r0, [r4, #48]
	str	r2, [r4, #64]
	strb	r2, [r4, #70]
	cmp	r3, #0
	beq	.L23
	ldr	r1, [r4, #8]
	mov	r0, r4
	pop	{r4, lr}
	bx	r3	@ indirect register sibling call
.L35:
	sub	r2, r3, #500
	cmp	r2, #350
	bcc	.L36
	movw	r2, #1499
	cmp	r3, r2
	itte	ls
	rsbls	r3, r3, #1496
	addls	r3, r3, #4
	subwhi	r3, r3, #1500
	cmp	r3, #350
	bcs	.L37
	movs	r1, #1
	b	.L57
.L32:
	ldr	r3, [r0, #20]
	cmp	r3, #500
	bcs	.L41
	rsb	r3, r3, #500
	cmp	r3, #350
	bcc	.L42
.L31:
	movs	r3, #0
	b	.L62
.L41:
	sub	r1, r3, #500
	cmp	r1, #350
	movw	r1, #1499
	bcs	.L43
	cmp	r2, r1
.L67:
	itte	ls
	rsbls	r2, r2, #1496
	addls	r2, r2, #4
	subwhi	r2, r2, #1500
	cmp	r2, #350
	bcs	.L31
	movs	r1, #0
.L63:
	add	r0, r4, #16
	bl	subghz_protocol_blocks_add_bit
	b	.L64
.L42:
	movw	r3, #1499
	cmp	r2, r3
	b	.L67
.L43:
	cmp	r3, r1
	itte	ls
	rsbls	r3, r3, #1496
	addls	r3, r3, #4
	subwhi	r3, r3, #1500
	cmp	r3, #350
	bcs	.L31
	cmp	r2, #500
	ite	cc
	rsbcc	r2, r2, #500
	subcs	r2, r2, #500
	cmp	r2, #350
	bcs	.L31
	movs	r1, #1
	b	.L63
	.size	subghz_protocol_decoder_linear_feed, .-subghz_protocol_decoder_linear_feed
	.section	.text.subghz_protocol_decoder_linear_get_hash_data,"ax",%progbits
	.align	1
	.global	subghz_protocol_decoder_linear_get_hash_data
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_decoder_linear_get_hash_data, %function
subghz_protocol_decoder_linear_get_hash_data:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	ldrb	r1, [r0, #32]	@ zero_extendqisi2
	lsrs	r1, r1, #3
	adds	r1, r1, #1
	adds	r0, r0, #16
	b	subghz_protocol_blocks_get_hash_data_long
	.size	subghz_protocol_decoder_linear_get_hash_data, .-subghz_protocol_decoder_linear_get_hash_data
	.section	.text.subghz_protocol_decoder_linear_serialize,"ax",%progbits
	.align	1
	.global	subghz_protocol_decoder_linear_serialize
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_decoder_linear_serialize, %function
subghz_protocol_decoder_linear_serialize:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	adds	r0, r0, #40
	b	subghz_block_generic_serialize
	.size	subghz_protocol_decoder_linear_serialize, .-subghz_protocol_decoder_linear_serialize
	.section	.rodata.subghz_protocol_decoder_linear_get_string.str1.1,"aMS",%progbits,1
.LC1:
	.ascii	"%s %dbit\015\012Key:0x%03lX\015\012Yek:0x%03lX\015\012"
	.ascii	"DIP:%c%c%c%c%c%c%c%c%c%c\015\012\000"
	.section	.text.subghz_protocol_decoder_linear_get_string,"ax",%progbits
	.align	1
	.global	subghz_protocol_decoder_linear_get_string
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_decoder_linear_get_string, %function
subghz_protocol_decoder_linear_get_string:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, r8, r9, r10, fp, lr}
	mov	r6, r1
	ldrd	r4, r1, [r0, #48]
	mvns	r4, r4
	sub	sp, sp, #52
	ldrb	r2, [r0, #68]	@ zero_extendqisi2
	mov	r5, r0
	mvns	r1, r1
	mov	r0, r4
	bl	subghz_protocol_blocks_reverse_key
	tst	r4, #512
	ite	ne
	movne	r3, #49
	moveq	r3, #48
	tst	r4, #256
	ite	ne
	movne	r2, #49
	moveq	r2, #48
	tst	r4, #128
	ite	ne
	movne	r1, #49
	moveq	r1, #48
	tst	r4, #64
	ite	ne
	movne	ip, #49
	moveq	ip, #48
	tst	r4, #32
	ite	ne
	movne	lr, #49
	moveq	lr, #48
	tst	r4, #16
	ite	ne
	movne	r8, #49
	moveq	r8, #48
	tst	r4, #8
	ite	ne
	movne	r9, #49
	moveq	r9, #48
	tst	r4, #4
	ubfx	r7, r4, #0, #10
	ite	ne
	movne	r10, #49
	moveq	r10, #48
	tst	r4, #2
	and	r4, r4, #1
	ite	ne
	movne	fp, #49
	moveq	fp, #48
	ubfx	r0, r0, #0, #10
	adds	r4, r4, #48
	strd	r1, ip, [sp, #16]
	strd	r7, r0, [sp]
	strd	fp, r4, [sp, #40]
	strd	r9, r10, [sp, #32]
	strd	lr, r8, [sp, #24]
	strd	r3, r2, [sp, #8]
	ldr	r1, .L89
	ldrh	r3, [r5, #68]
	ldr	r2, [r5, #40]
	mov	r0, r6
	bl	furi_string_cat_printf
	add	sp, sp, #52
	@ sp needed
	pop	{r4, r5, r6, r7, r8, r9, r10, fp, pc}
.L90:
	.align	2
.L89:
	.word	.LC1
	.size	subghz_protocol_decoder_linear_get_string, .-subghz_protocol_decoder_linear_get_string
	.section	.rodata.subghz_protocol_encoder_linear_deserialize.str1.1,"aMS",%progbits,1
.LC2:
	.ascii	"Repeat\000"
.LC3:
	.ascii	"Size upload exceeds allocated encoder buffer.\000"
.LC4:
	.ascii	"SubGhzProtocolLinear\000"
	.section	.text.subghz_protocol_encoder_linear_deserialize,"ax",%progbits
	.align	1
	.global	subghz_protocol_encoder_linear_deserialize
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_encoder_linear_deserialize, %function
subghz_protocol_encoder_linear_deserialize:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, r6, r7, r8, r9, lr}
	movs	r2, #10
	mov	r4, r0
	adds	r0, r0, #24
	mov	r6, r1
	bl	subghz_block_generic_deserialize_check_count_bit
	mov	r5, r0
	cbnz	r0, .L91
	ldr	r1, .L100
	movs	r3, #1
	add	r2, r4, #8
	mov	r0, r6
	bl	flipper_format_read_uint32
	ldrh	r3, [r4, #52]
	ldr	r1, [r4, #16]
	cmp	r1, r3, lsl #1
	lsl	r2, r3, #1
	bcs	.L93
	ldr	r2, .L100+4
	ldr	r1, .L100+8
	movs	r0, #2
	bl	furi_log_print_format
	mvn	r5, #11
.L91:
	mov	r0, r5
	pop	{r3, r4, r5, r6, r7, r8, r9, pc}
.L93:
	ldrd	lr, r8, [r4, #32]
	ldr	r6, [r4, #20]
	str	r2, [r4, #16]
	uxtb	r3, r3
	mov	r1, r5
.L94:
	uxtb	r2, r3
	cmp	r2, #1
	add	ip, r6, r1
	add	r7, r1, #4
	bhi	.L96
	tst	lr, #1
	ittee	eq
	moveq	r2, #500
	movweq	r3, #22000
	movwne	r2, #1500
	movwne	r3, #21000
	orr	r3, r3, #1073741824
	orr	r2, r2, #-2147483648
	str	r2, [ip]
	str	r3, [r6, r7]
	movs	r3, #1
	strb	r3, [r4, #4]
	b	.L91
.L96:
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
	movpl	r0, #500
	movwpl	r2, #1500
	movwmi	r0, #1500
	movmi	r2, #500
	orr	r0, r0, #-2147483648
	orr	r2, r2, #1073741824
	str	r0, [ip]
	adds	r1, r1, #8
	str	r2, [r6, r7]
	b	.L94
.L101:
	.align	2
.L100:
	.word	.LC2
	.word	.LC3
	.word	.LC4
	.size	subghz_protocol_encoder_linear_deserialize, .-subghz_protocol_encoder_linear_deserialize
	.global	subghz_protocol_linear
	.section	.rodata.subghz_protocol_linear,"a"
	.align	2
	.type	subghz_protocol_linear, %object
	.size	subghz_protocol_linear, 20
subghz_protocol_linear:
	.word	.LC0
	.byte	1
	.space	1
	.short	934
	.word	subghz_protocol_linear_encoder
	.word	subghz_protocol_linear_decoder
	.space	4
	.global	subghz_protocol_linear_encoder
	.section	.rodata.subghz_protocol_linear_encoder,"a"
	.align	2
	.type	subghz_protocol_linear_encoder, %object
	.size	subghz_protocol_linear_encoder, 20
subghz_protocol_linear_encoder:
	.word	subghz_protocol_encoder_linear_alloc
	.word	subghz_protocol_encoder_linear_free
	.word	subghz_protocol_encoder_linear_deserialize
	.word	subghz_protocol_encoder_linear_stop
	.word	subghz_protocol_encoder_linear_yield
	.global	subghz_protocol_linear_decoder
	.section	.rodata.subghz_protocol_linear_decoder,"a"
	.align	2
	.type	subghz_protocol_linear_decoder, %object
	.size	subghz_protocol_linear_decoder, 40
subghz_protocol_linear_decoder:
	.word	subghz_protocol_decoder_linear_alloc
	.word	subghz_protocol_decoder_linear_free
	.word	subghz_protocol_decoder_linear_feed
	.word	subghz_protocol_decoder_linear_reset
	.word	0
	.word	subghz_protocol_decoder_linear_get_string
	.word	subghz_protocol_decoder_linear_serialize
	.word	subghz_protocol_decoder_linear_deserialize
	.word	subghz_protocol_decoder_linear_get_hash_data
	.word	0
