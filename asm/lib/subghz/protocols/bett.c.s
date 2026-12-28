@ Main firmware build of lib/subghz/protocols/bett.c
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
	.file	"bett.c"
	.text
	.section	.text.subghz_protocol_encoder_bett_stop,"ax",%progbits
	.align	1
	.global	subghz_protocol_encoder_bett_stop
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_encoder_bett_stop, %function
subghz_protocol_encoder_bett_stop:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	movs	r3, #0
	strb	r3, [r0, #4]
	bx	lr
	.size	subghz_protocol_encoder_bett_stop, .-subghz_protocol_encoder_bett_stop
	.section	.text.subghz_protocol_encoder_bett_yield,"ax",%progbits
	.align	1
	.global	subghz_protocol_encoder_bett_yield
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_encoder_bett_yield, %function
subghz_protocol_encoder_bett_yield:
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
	.size	subghz_protocol_encoder_bett_yield, .-subghz_protocol_encoder_bett_yield
	.section	.text.subghz_protocol_decoder_bett_reset,"ax",%progbits
	.align	1
	.global	subghz_protocol_decoder_bett_reset
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_decoder_bett_reset, %function
subghz_protocol_decoder_bett_reset:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	movs	r3, #0
	str	r3, [r0, #16]
	bx	lr
	.size	subghz_protocol_decoder_bett_reset, .-subghz_protocol_decoder_bett_reset
	.section	.rodata.subghz_protocol_encoder_bett_alloc.str1.1,"aMS",%progbits,1
.LC0:
	.ascii	"BETT\000"
	.section	.text.subghz_protocol_encoder_bett_alloc,"ax",%progbits
	.align	1
	.global	subghz_protocol_encoder_bett_alloc
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_encoder_bett_alloc, %function
subghz_protocol_encoder_bett_alloc:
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
	movs	r3, #52
	mov	r4, r0
	str	r3, [r0, #16]
	movs	r0, #208
	bl	malloc
	movs	r3, #0
	str	r0, [r4, #20]
	strb	r3, [r4, #4]
	mov	r0, r4
	pop	{r4, pc}
.L16:
	.align	2
.L15:
	.word	subghz_protocol_bett
	.word	.LC0
	.size	subghz_protocol_encoder_bett_alloc, .-subghz_protocol_encoder_bett_alloc
	.section	.text.subghz_protocol_decoder_bett_alloc,"ax",%progbits
	.align	1
	.global	subghz_protocol_decoder_bett_alloc
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_decoder_bett_alloc, %function
subghz_protocol_decoder_bett_alloc:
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
	.word	subghz_protocol_bett
	.word	.LC0
	.size	subghz_protocol_decoder_bett_alloc, .-subghz_protocol_decoder_bett_alloc
	.section	.text.subghz_protocol_encoder_bett_free,"ax",%progbits
	.align	1
	.global	subghz_protocol_encoder_bett_free
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_encoder_bett_free, %function
subghz_protocol_encoder_bett_free:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	mov	r4, r0
	ldr	r0, [r0, #20]
	bl	free
	mov	r0, r4
	pop	{r4, lr}
	b	free
	.size	subghz_protocol_encoder_bett_free, .-subghz_protocol_encoder_bett_free
	.section	.text.subghz_protocol_decoder_bett_free,"ax",%progbits
	.align	1
	.global	subghz_protocol_decoder_bett_free
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_decoder_bett_free, %function
subghz_protocol_decoder_bett_free:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	b	free
	.size	subghz_protocol_decoder_bett_free, .-subghz_protocol_decoder_bett_free
	.section	.text.subghz_protocol_decoder_bett_deserialize,"ax",%progbits
	.align	1
	.global	subghz_protocol_decoder_bett_deserialize
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_decoder_bett_deserialize, %function
subghz_protocol_decoder_bett_deserialize:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	movs	r2, #18
	adds	r0, r0, #40
	b	subghz_block_generic_deserialize_check_count_bit
	.size	subghz_protocol_decoder_bett_deserialize, .-subghz_protocol_decoder_bett_deserialize
	.section	.text.subghz_protocol_decoder_bett_feed,"ax",%progbits
	.align	1
	.global	subghz_protocol_decoder_bett_feed
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_decoder_bett_feed, %function
subghz_protocol_decoder_bett_feed:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	ldr	r3, [r0, #16]
	cmp	r3, #1
	push	{r4, lr}
	mov	r4, r0
	beq	.L24
	cmp	r3, #2
	beq	.L25
	cmp	r3, #0
	bne	.L23
	cmp	r1, #0
	bne	.L23
	movw	r3, #14959
	cmp	r2, r3
	itete	ls
	rsbls	r2, r2, #14912
	subhi	r2, r2, #14912
	addls	r2, r2, #48
	subhi	r2, r2, #48
	movw	r3, #2249
	cmp	r2, r3
	bhi	.L23
	movs	r3, #0
	movs	r2, #0
	strd	r2, [r0, #24]
	movs	r3, #0
	strb	r3, [r0, #32]
.L36:
	movs	r3, #2
.L52:
	str	r3, [r4, #16]
	b	.L23
.L24:
	cbnz	r1, .L23
	movw	r3, #14959
	cmp	r2, r3
	movw	r1, #2249
	bhi	.L29
	rsb	r3, r2, #14912
	adds	r3, r3, #48
	cmp	r3, r1
	bls	.L30
	cmp	r2, #340
	bcs	.L35
	rsb	r2, r2, #340
	cmp	r2, #149
	bls	.L36
.L32:
	movs	r3, #0
	b	.L52
.L29:
	sub	r2, r2, #14912
	subs	r2, r2, #48
	cmp	r2, r1
	bhi	.L32
.L30:
	ldrb	r3, [r4, #32]	@ zero_extendqisi2
	cmp	r3, #18
	bne	.L33
	ldrd	r0, [r4, #24]
	strh	r3, [r4, #68]	@ movhi
	ldr	r3, [r4, #4]
	strd	r0, [r4, #48]
	cbz	r3, .L34
	ldr	r1, [r4, #8]
	mov	r0, r4
	blx	r3
.L34:
	movs	r3, #0
	movs	r2, #0
	strd	r2, [r4, #24]
	movs	r3, #0
	strb	r3, [r4, #32]
.L23:
	pop	{r4, pc}
.L33:
	movs	r3, #0
	str	r3, [r4, #16]
	b	.L34
.L35:
	sub	r3, r2, #340
	cmp	r3, #149
	bls	.L36
	cmp	r2, #2000
	ite	cc
	rsbcc	r2, r2, #2000
	subcs	r2, r2, #2000
	cmp	r2, #450
	bcc	.L36
	b	.L32
.L25:
	cmp	r1, #0
	beq	.L32
	cmp	r2, #2000
	bcs	.L39
	rsb	r3, r2, #2000
	cmp	r3, #450
	bcs	.L51
.L40:
	movs	r1, #1
.L53:
	add	r0, r4, #16
	bl	subghz_protocol_blocks_add_bit
	movs	r3, #1
	b	.L52
.L39:
	sub	r2, r2, #2000
	cmp	r2, #450
	bcs	.L32
	b	.L40
.L51:
	cmp	r2, #340
	ite	cc
	rsbcc	r2, r2, #340
	subcs	r2, r2, #340
	cmp	r2, #149
	bhi	.L32
	movs	r1, #0
	b	.L53
	.size	subghz_protocol_decoder_bett_feed, .-subghz_protocol_decoder_bett_feed
	.section	.text.subghz_protocol_decoder_bett_get_hash_data,"ax",%progbits
	.align	1
	.global	subghz_protocol_decoder_bett_get_hash_data
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_decoder_bett_get_hash_data, %function
subghz_protocol_decoder_bett_get_hash_data:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	ldrb	r1, [r0, #32]	@ zero_extendqisi2
	lsrs	r1, r1, #3
	adds	r1, r1, #1
	adds	r0, r0, #16
	b	subghz_protocol_blocks_get_hash_data_long
	.size	subghz_protocol_decoder_bett_get_hash_data, .-subghz_protocol_decoder_bett_get_hash_data
	.section	.text.subghz_protocol_decoder_bett_serialize,"ax",%progbits
	.align	1
	.global	subghz_protocol_decoder_bett_serialize
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_decoder_bett_serialize, %function
subghz_protocol_decoder_bett_serialize:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	adds	r0, r0, #40
	b	subghz_block_generic_serialize
	.size	subghz_protocol_decoder_bett_serialize, .-subghz_protocol_decoder_bett_serialize
	.section	.rodata.subghz_protocol_decoder_bett_get_string.str1.1,"aMS",%progbits,1
.LC1:
	.ascii	"%s %dbit\015\012Key:%05lX\015\012  +:   %c%c%c%c%c%"
	.ascii	"c%c%c%c\015\012  o:   %c%c%c%c%c%c%c%c%c\015\012  -"
	.ascii	":   %c%c%c%c%c%c%c%c%c\015\012\000"
	.section	.text.subghz_protocol_decoder_bett_get_string,"ax",%progbits
	.align	1
	.global	subghz_protocol_decoder_bett_get_string
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_decoder_bett_get_string, %function
subghz_protocol_decoder_bett_get_string:
	@ args = 0, pretend = 0, frame = 48
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, r8, r9, r10, fp, lr}
	ldr	r3, [r0, #48]
	sub	sp, sp, #164
	ubfx	lr, r3, #16, #2
	ubfx	r2, r3, #0, #18
	ubfx	ip, r3, #14, #2
	cmp	lr, #3
	str	r2, [sp, #152]
	ubfx	r7, r3, #12, #2
	ite	eq
	moveq	r2, #42
	movne	r2, #95
	cmp	ip, #3
	str	r2, [sp, #120]
	ubfx	r6, r3, #10, #2
	ite	eq
	moveq	r2, #42
	movne	r2, #95
	cmp	r7, #3
	str	r2, [sp, #124]
	ubfx	r5, r3, #8, #2
	ite	eq
	moveq	r2, #42
	movne	r2, #95
	cmp	r6, #3
	str	r2, [sp, #128]
	ubfx	r4, r3, #6, #2
	ite	eq
	moveq	r2, #42
	movne	r2, #95
	cmp	r5, #3
	str	r2, [sp, #132]
	str	r1, [sp, #156]
	it	eq
	moveq	r2, #42
	ubfx	r1, r3, #4, #2
	it	ne
	movne	r2, #95
	cmp	r4, #3
	str	r2, [sp, #136]
	ite	eq
	moveq	r2, #42
	movne	r2, #95
	cmp	r1, #3
	str	r2, [sp, #140]
	ite	eq
	moveq	r2, #42
	movne	r2, #95
	str	r2, [sp, #144]
	ubfx	r2, r3, #2, #2
	cmp	r2, #3
	and	r3, r3, #3
	str	r2, [sp, #116]
	ite	eq
	moveq	r2, #42
	movne	r2, #95
	cmp	r3, #3
	str	r2, [sp, #148]
	ite	eq
	moveq	r2, #42
	movne	r2, #95
	cmp	lr, #2
	str	r2, [sp, #36]
	ite	eq
	moveq	r2, #42
	movne	r2, #95
	cmp	ip, #2
	str	r2, [sp, #40]
	ite	eq
	moveq	r2, #42
	movne	r2, #95
	cmp	r7, #2
	str	r2, [sp, #44]
	ite	eq
	moveq	r2, #42
	movne	r2, #95
	cmp	r6, #2
	str	r2, [sp, #48]
	ite	eq
	moveq	r2, #42
	movne	r2, #95
	cmp	r5, #2
	str	r2, [sp, #52]
	ite	eq
	moveq	r2, #42
	movne	r2, #95
	str	r2, [sp, #56]
	cmp	r4, #2
	ldr	r2, [sp, #116]
	ite	eq
	moveq	r8, #42
	movne	r8, #95
	cmp	r1, #2
	ite	eq
	moveq	r9, #42
	movne	r9, #95
	cmp	r2, #2
	ite	eq
	moveq	r10, #42
	movne	r10, #95
	cmp	r3, #2
	ite	eq
	moveq	fp, #42
	movne	fp, #95
	cmp	lr, #0
	ite	eq
	moveq	lr, #42
	movne	lr, #95
	cmp	ip, #0
	ite	ne
	movne	ip, #95
	moveq	ip, #42
	cmp	r7, #0
	ite	ne
	movne	r7, #95
	moveq	r7, #42
	cmp	r6, #0
	ite	ne
	movne	r6, #95
	moveq	r6, #42
	cmp	r5, #0
	ite	ne
	movne	r5, #95
	moveq	r5, #42
	cmp	r4, #0
	ite	ne
	movne	r4, #95
	moveq	r4, #42
	cmp	r1, #0
	ite	ne
	movne	r1, #95
	moveq	r1, #42
	cmp	r2, #0
	ite	ne
	movne	r2, #95
	moveq	r2, #42
	cmp	r3, #0
	ite	ne
	movne	r3, #95
	moveq	r3, #42
	strd	r2, r3, [sp, #104]
	strd	r4, r1, [sp, #96]
	strd	ip, r7, [sp, #80]
	strd	fp, lr, [sp, #72]
	strd	r6, r5, [sp, #88]
	strd	r9, r10, [sp, #64]
	str	r8, [sp, #60]
	ldr	r3, [sp, #148]
	str	r3, [sp, #32]
	ldr	r3, [sp, #144]
	str	r3, [sp, #28]
	ldr	r3, [sp, #140]
	str	r3, [sp, #24]
	ldr	r3, [sp, #136]
	str	r3, [sp, #20]
	ldr	r3, [sp, #132]
	str	r3, [sp, #16]
	ldr	r3, [sp, #128]
	str	r3, [sp, #12]
	ldr	r3, [sp, #124]
	str	r3, [sp, #8]
	ldr	r3, [sp, #120]
	str	r3, [sp, #4]
	ldr	r3, [sp, #152]
	str	r3, [sp]
	ldrh	r3, [r0, #68]
	ldr	r2, [r0, #40]
	ldr	r1, .L111
	ldr	r0, [sp, #156]
	bl	furi_string_cat_printf
	add	sp, sp, #164
	@ sp needed
	pop	{r4, r5, r6, r7, r8, r9, r10, fp, pc}
.L112:
	.align	2
.L111:
	.word	.LC1
	.size	subghz_protocol_decoder_bett_get_string, .-subghz_protocol_decoder_bett_get_string
	.section	.rodata.subghz_protocol_encoder_bett_deserialize.str1.1,"aMS",%progbits,1
.LC2:
	.ascii	"Deserialize error\000"
.LC3:
	.ascii	"SubGhzProtocolBett\000"
.LC4:
	.ascii	"Repeat\000"
.LC5:
	.ascii	"Size upload exceeds allocated encoder buffer.\000"
	.section	.text.subghz_protocol_encoder_bett_deserialize,"ax",%progbits
	.align	1
	.global	subghz_protocol_encoder_bett_deserialize
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_encoder_bett_deserialize, %function
subghz_protocol_encoder_bett_deserialize:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, r6, r7, r8, r9, lr}
	movs	r2, #18
	mov	r4, r0
	adds	r0, r0, #24
	mov	r6, r1
	bl	subghz_block_generic_deserialize_check_count_bit
	mov	r5, r0
	cbz	r0, .L114
	ldr	r2, .L123
	ldr	r1, .L123+4
	movs	r0, #2
	bl	furi_log_print_format
.L113:
	mov	r0, r5
	pop	{r3, r4, r5, r6, r7, r8, r9, pc}
.L114:
	ldr	r1, .L123+8
	movs	r3, #1
	add	r2, r4, #8
	mov	r0, r6
	bl	flipper_format_read_uint32
	ldrh	r3, [r4, #52]
	ldr	r1, [r4, #16]
	cmp	r1, r3, lsl #1
	lsl	r2, r3, #1
	bcs	.L116
	ldr	r2, .L123+12
	ldr	r1, .L123+4
	movs	r0, #2
	bl	furi_log_print_format
	mvn	r5, #11
	b	.L113
.L116:
	ldrd	lr, r8, [r4, #32]
	ldr	r6, [r4, #20]
	str	r2, [r4, #16]
	uxtb	r3, r3
	mov	r1, r5
.L117:
	uxtb	r2, r3
	cmp	r2, #1
	add	ip, r6, r1
	add	r7, r1, #4
	bhi	.L119
	tst	lr, #1
	ittee	eq
	moveq	r2, #340
	moveq	r3, #16000
	movne	r2, #2000
	movwne	r3, #14340
	orr	r3, r3, #1073741824
	orr	r2, r2, #-2147483648
	str	r2, [ip]
	str	r3, [r6, r7]
	movs	r3, #1
	strb	r3, [r4, #4]
	b	.L113
.L119:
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
	movpl	r0, #340
	movpl	r2, #2000
	movmi	r0, #2000
	movmi	r2, #340
	orr	r0, r0, #-2147483648
	orr	r2, r2, #1073741824
	str	r0, [ip]
	adds	r1, r1, #8
	str	r2, [r6, r7]
	b	.L117
.L124:
	.align	2
.L123:
	.word	.LC2
	.word	.LC3
	.word	.LC4
	.word	.LC5
	.size	subghz_protocol_encoder_bett_deserialize, .-subghz_protocol_encoder_bett_deserialize
	.global	subghz_protocol_bett
	.section	.rodata.subghz_protocol_bett,"a"
	.align	2
	.type	subghz_protocol_bett, %object
	.size	subghz_protocol_bett, 20
subghz_protocol_bett:
	.word	.LC0
	.byte	1
	.space	1
	.short	938
	.word	subghz_protocol_bett_encoder
	.word	subghz_protocol_bett_decoder
	.space	4
	.global	subghz_protocol_bett_encoder
	.section	.rodata.subghz_protocol_bett_encoder,"a"
	.align	2
	.type	subghz_protocol_bett_encoder, %object
	.size	subghz_protocol_bett_encoder, 20
subghz_protocol_bett_encoder:
	.word	subghz_protocol_encoder_bett_alloc
	.word	subghz_protocol_encoder_bett_free
	.word	subghz_protocol_encoder_bett_deserialize
	.word	subghz_protocol_encoder_bett_stop
	.word	subghz_protocol_encoder_bett_yield
	.global	subghz_protocol_bett_decoder
	.section	.rodata.subghz_protocol_bett_decoder,"a"
	.align	2
	.type	subghz_protocol_bett_decoder, %object
	.size	subghz_protocol_bett_decoder, 40
subghz_protocol_bett_decoder:
	.word	subghz_protocol_decoder_bett_alloc
	.word	subghz_protocol_decoder_bett_free
	.word	subghz_protocol_decoder_bett_feed
	.word	subghz_protocol_decoder_bett_reset
	.word	0
	.word	subghz_protocol_decoder_bett_get_string
	.word	subghz_protocol_decoder_bett_serialize
	.word	subghz_protocol_decoder_bett_deserialize
	.word	subghz_protocol_decoder_bett_get_hash_data
	.word	0
