@ Main firmware build of lib/subghz/protocols/smc5326.c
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
	.file	"smc5326.c"
	.text
	.section	.text.subghz_protocol_encoder_smc5326_stop,"ax",%progbits
	.align	1
	.global	subghz_protocol_encoder_smc5326_stop
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_encoder_smc5326_stop, %function
subghz_protocol_encoder_smc5326_stop:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	movs	r3, #0
	strb	r3, [r0, #4]
	bx	lr
	.size	subghz_protocol_encoder_smc5326_stop, .-subghz_protocol_encoder_smc5326_stop
	.section	.text.subghz_protocol_encoder_smc5326_yield,"ax",%progbits
	.align	1
	.global	subghz_protocol_encoder_smc5326_yield
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_encoder_smc5326_yield, %function
subghz_protocol_encoder_smc5326_yield:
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
	.size	subghz_protocol_encoder_smc5326_yield, .-subghz_protocol_encoder_smc5326_yield
	.section	.text.subghz_protocol_decoder_smc5326_reset,"ax",%progbits
	.align	1
	.global	subghz_protocol_decoder_smc5326_reset
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_decoder_smc5326_reset, %function
subghz_protocol_decoder_smc5326_reset:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	movs	r3, #0
	str	r3, [r0, #16]
	str	r3, [r0, #92]
	bx	lr
	.size	subghz_protocol_decoder_smc5326_reset, .-subghz_protocol_decoder_smc5326_reset
	.section	.rodata.subghz_protocol_encoder_smc5326_alloc.str1.1,"aMS",%progbits,1
.LC0:
	.ascii	"SMC5326\000"
	.section	.text.subghz_protocol_encoder_smc5326_alloc,"ax",%progbits
	.align	1
	.global	subghz_protocol_encoder_smc5326_alloc
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_encoder_smc5326_alloc, %function
subghz_protocol_encoder_smc5326_alloc:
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
	.word	subghz_protocol_smc5326
	.word	.LC0
	.size	subghz_protocol_encoder_smc5326_alloc, .-subghz_protocol_encoder_smc5326_alloc
	.section	.text.subghz_protocol_decoder_smc5326_alloc,"ax",%progbits
	.align	1
	.global	subghz_protocol_decoder_smc5326_alloc
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_decoder_smc5326_alloc, %function
subghz_protocol_decoder_smc5326_alloc:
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
	.word	subghz_protocol_smc5326
	.word	.LC0
	.size	subghz_protocol_decoder_smc5326_alloc, .-subghz_protocol_decoder_smc5326_alloc
	.section	.text.subghz_protocol_encoder_smc5326_free,"ax",%progbits
	.align	1
	.global	subghz_protocol_encoder_smc5326_free
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_encoder_smc5326_free, %function
subghz_protocol_encoder_smc5326_free:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	mov	r4, r0
	ldr	r0, [r0, #20]
	bl	free
	mov	r0, r4
	pop	{r4, lr}
	b	free
	.size	subghz_protocol_encoder_smc5326_free, .-subghz_protocol_encoder_smc5326_free
	.section	.text.subghz_protocol_decoder_smc5326_free,"ax",%progbits
	.align	1
	.global	subghz_protocol_decoder_smc5326_free
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_decoder_smc5326_free, %function
subghz_protocol_decoder_smc5326_free:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	b	free
	.size	subghz_protocol_decoder_smc5326_free, .-subghz_protocol_decoder_smc5326_free
	.section	.text.subghz_protocol_decoder_smc5326_feed,"ax",%progbits
	.align	1
	.global	subghz_protocol_decoder_smc5326_feed
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_decoder_smc5326_feed, %function
subghz_protocol_decoder_smc5326_feed:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	ldr	r3, [r0, #16]
	cmp	r3, #1
	push	{r4, r5, r6, lr}
	mov	r4, r0
	beq	.L23
	cmp	r3, #2
	beq	.L24
	cbnz	r3, .L22
	cbnz	r1, .L22
	cmp	r2, #7200
	ite	cc
	rsbcc	r2, r2, #7200
	subcs	r2, r2, #7200
	cmp	r2, #2400
	bcs	.L22
	movs	r3, #1
	str	r3, [r0, #16]
.L30:
	movs	r3, #0
	movs	r2, #0
	strd	r2, [r4, #24]
	movs	r3, #0
	strb	r3, [r4, #32]
	str	r3, [r4, #88]
.L22:
	pop	{r4, r5, r6, pc}
.L23:
	cmp	r1, #0
	beq	.L22
	ldr	r3, [r0, #88]
	str	r2, [r0, #20]
	add	r3, r3, r2
	str	r3, [r0, #88]
	movs	r3, #2
.L57:
	str	r3, [r4, #16]
	b	.L22
.L24:
	cbnz	r1, .L28
	cmp	r2, #1800
	bcc	.L29
	ldrb	r2, [r0, #32]	@ zero_extendqisi2
	movs	r3, #1
	cmp	r2, #25
	str	r3, [r0, #16]
	bne	.L30
	ldrd	r6, r5, [r0, #24]
	ldr	r3, [r0, #92]
	cmp	r1, r5
	it	eq
	cmpeq	r3, r6
	bne	.L32
	cbz	r3, .L32
	ldr	r3, [r0, #88]
	strh	r2, [r0, #68]	@ movhi
	movs	r1, #101
	udiv	r3, r3, r1
	str	r3, [r0, #88]
	ldr	r3, [r0, #4]
	strd	r6, r5, [r0, #48]
	cbz	r3, .L32
	ldr	r1, [r0, #8]
	blx	r3
.L32:
	ldr	r3, [r4, #24]
	str	r3, [r4, #92]
	b	.L30
.L29:
	ldr	r3, [r0, #88]
	add	r3, r3, r2
	str	r3, [r0, #88]
	ldr	r3, [r0, #20]
	cmp	r3, #300
	bcs	.L34
	rsb	r3, r3, #300
	cmp	r3, #199
	bls	.L35
.L28:
	movs	r3, #0
	b	.L57
.L34:
	sub	r1, r3, #300
	cmp	r1, #199
	bhi	.L36
	cmp	r2, #900
	bcs	.L37
	rsb	r1, r2, #900
	cmp	r1, #600
	bcs	.L39
.L38:
	movs	r1, #0
.L58:
	add	r0, r4, #16
	bl	subghz_protocol_blocks_add_bit
	movs	r3, #1
	b	.L57
.L35:
	cmp	r2, #900
	bcs	.L37
	rsb	r2, r2, #900
.L55:
	cmp	r2, #600
	bcs	.L28
	b	.L38
.L37:
	sub	r2, r2, #900
	b	.L55
.L36:
	cmp	r3, #900
	bcs	.L41
.L39:
	rsb	r3, r3, #900
.L42:
	cmp	r3, #600
	bcs	.L28
	cmp	r2, #300
	ite	cc
	rsbcc	r2, r2, #300
	subcs	r2, r2, #300
	cmp	r2, #199
	bhi	.L28
	movs	r1, #1
	b	.L58
.L41:
	sub	r3, r3, #900
	b	.L42
	.size	subghz_protocol_decoder_smc5326_feed, .-subghz_protocol_decoder_smc5326_feed
	.section	.text.subghz_protocol_decoder_smc5326_get_hash_data,"ax",%progbits
	.align	1
	.global	subghz_protocol_decoder_smc5326_get_hash_data
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_decoder_smc5326_get_hash_data, %function
subghz_protocol_decoder_smc5326_get_hash_data:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	ldrb	r1, [r0, #32]	@ zero_extendqisi2
	lsrs	r1, r1, #3
	adds	r1, r1, #1
	adds	r0, r0, #16
	b	subghz_protocol_blocks_get_hash_data_long
	.size	subghz_protocol_decoder_smc5326_get_hash_data, .-subghz_protocol_decoder_smc5326_get_hash_data
	.section	.rodata.subghz_protocol_decoder_smc5326_get_string.str1.1,"aMS",%progbits,1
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
	.ascii	"%s %ubit\015\012Key:%07lX         Te:%luus\015\012 "
	.ascii	" +:   %c%c%c%c%c%c%c%c\015\012  o:   %c%c%c%c%c%c%c"
	.ascii	"%c    \000"
.LC7:
	.ascii	"%s%s%s%s\015\012\000"
.LC8:
	.ascii	"  -:   %c%c%c%c%c%c%c%c\015\012\000"
	.section	.text.subghz_protocol_decoder_smc5326_get_string,"ax",%progbits
	.align	1
	.global	subghz_protocol_decoder_smc5326_get_string
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_decoder_smc5326_get_string, %function
subghz_protocol_decoder_smc5326_get_string:
	@ args = 0, pretend = 0, frame = 40
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, r8, r9, r10, fp, lr}
	ldr	r4, [r0, #48]
	sub	sp, sp, #116
	bic	r3, r4, #-33554432
	str	r3, [sp, #80]
	ubfx	r3, r4, #23, #2
	cmp	r3, #3
	ubfx	r6, r4, #21, #2
	str	r3, [sp, #72]
	ubfx	fp, r4, #19, #2
	ite	eq
	moveq	r3, #42
	movne	r3, #95
	cmp	r6, #3
	str	r3, [sp, #84]
	ubfx	r10, r4, #17, #2
	ite	eq
	moveq	r3, #42
	movne	r3, #95
	cmp	fp, #3
	str	r3, [sp, #88]
	ubfx	r9, r4, #15, #2
	ite	eq
	moveq	r3, #42
	movne	r3, #95
	cmp	r10, #3
	str	r3, [sp, #92]
	ubfx	r8, r4, #13, #2
	ite	eq
	moveq	r3, #42
	movne	r3, #95
	cmp	r9, #3
	str	r3, [sp, #96]
	ubfx	r7, r4, #11, #2
	ite	eq
	moveq	r3, #42
	movne	r3, #95
	cmp	r8, #3
	str	r3, [sp, #100]
	ldr	r2, [sp, #72]
	str	r1, [sp, #76]
	ite	eq
	moveq	r3, #42
	movne	r3, #95
	ubfx	r4, r4, #9, #2
	cmp	r7, #3
	str	r3, [sp, #104]
	ite	eq
	moveq	r3, #42
	movne	r3, #95
	cmp	r4, #3
	str	r3, [sp, #108]
	ite	eq
	moveq	r3, #42
	movne	r3, #95
	cmp	r2, #2
	ite	eq
	moveq	r2, #42
	movne	r2, #95
	cmp	r6, #2
	ite	eq
	moveq	r1, #42
	movne	r1, #95
	cmp	fp, #2
	mov	r5, r0
	ite	eq
	moveq	r0, #42
	movne	r0, #95
	cmp	r10, #2
	ite	eq
	moveq	ip, #42
	movne	ip, #95
	cmp	r9, #2
	ite	eq
	moveq	lr, #42
	movne	lr, #95
	cmp	r8, #2
	str	r3, [sp, #36]
	ite	eq
	moveq	r3, #42
	movne	r3, #95
	cmp	r7, #2
	str	r3, [sp, #60]
	ite	eq
	moveq	r3, #42
	movne	r3, #95
	cmp	r4, #2
	str	r3, [sp, #64]
	ite	eq
	moveq	r3, #42
	movne	r3, #95
	str	r3, [sp, #68]
	ldr	r3, [sp, #108]
	str	r3, [sp, #32]
	ldr	r3, [sp, #104]
	str	r3, [sp, #28]
	ldr	r3, [sp, #100]
	str	r3, [sp, #24]
	ldr	r3, [sp, #96]
	str	r3, [sp, #20]
	ldr	r3, [sp, #92]
	str	r2, [sp, #40]
	strd	ip, lr, [sp, #52]
	strd	r1, r0, [sp, #44]
	str	r3, [sp, #16]
	ldr	r3, [sp, #88]
	str	r3, [sp, #12]
	ldr	r3, [sp, #84]
	str	r3, [sp, #8]
	ldr	r3, [r5, #88]
	str	r3, [sp, #4]
	ldr	r3, [sp, #80]
	str	r3, [sp]
	ldrh	r3, [r5, #68]
	ldr	r2, [r5, #40]
	ldr	r1, .L117
	ldr	r0, [sp, #76]
	bl	furi_string_cat_printf
	ldr	r1, [r5, #48]
	ldr	r0, .L117+4
	ldr	r5, .L117+8
	ubfx	ip, r1, #3, #2
	cmp	ip, #3
	it	ne
	movne	r5, r0
	ldr	ip, .L117+28
	ubfx	r2, r1, #7, #2
	ubfx	r3, r1, #5, #2
	ubfx	r1, r1, #1, #2
	cmp	r1, #3
	it	ne
	movne	ip, r0
	ldr	r1, .L117+12
	cmp	r3, #3
	ite	ne
	movne	r3, r0
	moveq	r3, r1
	ldr	r1, .L117+16
	strd	r5, ip, [sp]
	cmp	r2, #3
	ite	eq
	moveq	r2, r1
	movne	r2, r0
	ldr	r1, .L117+20
	ldr	r0, [sp, #76]
	bl	furi_string_cat_printf
	ldr	r3, [sp, #72]
	cmp	r3, #0
	ite	ne
	movne	r2, #95
	moveq	r2, #42
	cmp	r6, #0
	ite	ne
	movne	r3, #95
	moveq	r3, #42
	cmp	fp, #0
	ite	ne
	movne	r1, #95
	moveq	r1, #42
	cmp	r10, #0
	ite	ne
	movne	r0, #95
	moveq	r0, #42
	cmp	r9, #0
	ite	ne
	movne	r5, #95
	moveq	r5, #42
	cmp	r8, #0
	ite	ne
	movne	ip, #95
	moveq	ip, #42
	cmp	r7, #0
	ite	ne
	movne	r7, #95
	moveq	r7, #42
	cmp	r4, #0
	ite	ne
	movne	r4, #95
	moveq	r4, #42
	strd	r1, r0, [sp]
	strd	r7, r4, [sp, #16]
	strd	r5, ip, [sp, #8]
	ldr	r1, .L117+24
	ldr	r0, [sp, #76]
	bl	furi_string_cat_printf
	add	sp, sp, #116
	@ sp needed
	pop	{r4, r5, r6, r7, r8, r9, r10, fp, pc}
.L118:
	.align	2
.L117:
	.word	.LC6
	.word	.LC2
	.word	.LC4
	.word	.LC3
	.word	.LC1
	.word	.LC7
	.word	.LC8
	.word	.LC5
	.size	subghz_protocol_decoder_smc5326_get_string, .-subghz_protocol_decoder_smc5326_get_string
	.section	.rodata.subghz_protocol_encoder_smc5326_deserialize.str1.1,"aMS",%progbits,1
.LC9:
	.ascii	"Rewind error\000"
.LC10:
	.ascii	"SubGhzProtocolSmc5326\000"
.LC11:
	.ascii	"TE\000"
.LC12:
	.ascii	"Missing TE\000"
.LC13:
	.ascii	"Repeat\000"
.LC14:
	.ascii	"Size upload exceeds allocated encoder buffer.\000"
	.section	.text.subghz_protocol_encoder_smc5326_deserialize,"ax",%progbits
	.align	1
	.global	subghz_protocol_encoder_smc5326_deserialize
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_encoder_smc5326_deserialize, %function
subghz_protocol_encoder_smc5326_deserialize:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, r6, r7, r8, r9, r10, fp, lr}
	movs	r2, #25
	mov	r4, r0
	adds	r0, r0, #24
	mov	r6, r1
	bl	subghz_block_generic_deserialize_check_count_bit
	mov	r5, r0
	cbnz	r0, .L119
	mov	r0, r6
	bl	flipper_format_rewind
	cbnz	r0, .L121
	ldr	r2, .L128
	ldr	r1, .L128+4
	movs	r0, #2
	bl	furi_log_print_format
	mvn	r5, #9
.L119:
	mov	r0, r5
	pop	{r3, r4, r5, r6, r7, r8, r9, r10, fp, pc}
.L121:
	ldr	r1, .L128+8
	movs	r3, #1
	add	r2, r4, #72
	mov	r0, r6
	bl	flipper_format_read_uint32
	cbnz	r0, .L122
	ldr	r2, .L128+12
	ldr	r1, .L128+4
	movs	r0, #2
	bl	furi_log_print_format
	mvn	r5, #8
	b	.L119
.L122:
	ldr	r1, .L128+16
	movs	r3, #1
	add	r2, r4, #8
	mov	r0, r6
	bl	flipper_format_read_uint32
	ldrh	r3, [r4, #52]
	ldr	r0, [r4, #16]
	adds	r2, r3, #1
	cmp	r0, r2, lsl #1
	lsl	r1, r2, #1
	bcs	.L123
	ldr	r2, .L128+20
	ldr	r1, .L128+4
	movs	r0, #2
	bl	furi_log_print_format
	mvn	r5, #11
	b	.L119
.L123:
	ldr	r2, [r4, #72]
	ldr	r6, [r4, #20]
	str	r1, [r4, #16]
	uxtb	r3, r3
	add	r7, r2, r2, lsl #1
	subs	r3, r3, #1
	bic	lr, r2, #-1073741824
	bic	r7, r7, #-1073741824
	mov	r0, r5
.L124:
	adds	r1, r3, #1
	add	ip, r6, r0
	add	r8, r0, #4
	bne	.L126
	ldr	r3, [r6, r0]
	bfi	r3, lr, #0, #30
	str	r3, [r6, r0]
	ldrb	r3, [ip, #3]	@ zero_extendqisi2
	movs	r1, #2
	bfi	r3, r1, #6, #2
	strb	r3, [ip, #3]
	movs	r3, #25
	muls	r2, r3, r2
	bic	r2, r2, #-1073741824
	orr	r2, r2, #1073741824
	movs	r3, #1
	str	r2, [r6, r8]
	strb	r3, [r4, #4]
	b	.L119
.L126:
	ldrd	r1, fp, [r4, #32]
	rsb	r10, r3, #32
	sub	r9, r3, #32
	lsrs	r1, r1, r3
	lsl	r10, fp, r10
	lsr	r9, fp, r9
	orr	r1, r1, r10
	orr	r1, r1, r9
	lsls	r1, r1, #31
	ittee	pl
	movpl	r9, lr
	movpl	r1, r7
	movmi	r9, r7
	movmi	r1, lr
	orr	r9, r9, #-2147483648
	orr	r1, r1, #1073741824
	str	r9, [ip]
	adds	r0, r0, #8
	str	r1, [r6, r8]
	subs	r3, r3, #1
	b	.L124
.L129:
	.align	2
.L128:
	.word	.LC9
	.word	.LC10
	.word	.LC11
	.word	.LC12
	.word	.LC13
	.word	.LC14
	.size	subghz_protocol_encoder_smc5326_deserialize, .-subghz_protocol_encoder_smc5326_deserialize
	.section	.text.subghz_protocol_decoder_smc5326_deserialize,"ax",%progbits
	.align	1
	.global	subghz_protocol_decoder_smc5326_deserialize
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_decoder_smc5326_deserialize, %function
subghz_protocol_decoder_smc5326_deserialize:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, lr}
	movs	r2, #25
	mov	r6, r0
	adds	r0, r0, #40
	mov	r5, r1
	bl	subghz_block_generic_deserialize_check_count_bit
	mov	r4, r0
	cbnz	r0, .L130
	mov	r0, r5
	bl	flipper_format_rewind
	cbnz	r0, .L132
	ldr	r2, .L133
	ldr	r1, .L133+4
	movs	r0, #2
	bl	furi_log_print_format
	mvn	r4, #9
.L130:
	mov	r0, r4
	pop	{r4, r5, r6, pc}
.L132:
	ldr	r1, .L133+8
	movs	r3, #1
	add	r2, r6, #88
	mov	r0, r5
	bl	flipper_format_read_uint32
	cmp	r0, #0
	bne	.L130
	ldr	r2, .L133+12
	ldr	r1, .L133+4
	movs	r0, #2
	bl	furi_log_print_format
	mvn	r4, #8
	b	.L130
.L134:
	.align	2
.L133:
	.word	.LC9
	.word	.LC10
	.word	.LC11
	.word	.LC12
	.size	subghz_protocol_decoder_smc5326_deserialize, .-subghz_protocol_decoder_smc5326_deserialize
	.section	.rodata.subghz_protocol_decoder_smc5326_serialize.str1.1,"aMS",%progbits,1
.LC15:
	.ascii	"Unable to add TE\000"
	.section	.text.subghz_protocol_decoder_smc5326_serialize,"ax",%progbits
	.align	1
	.global	subghz_protocol_decoder_smc5326_serialize
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_decoder_smc5326_serialize, %function
subghz_protocol_decoder_smc5326_serialize:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, lr}
	mov	r5, r0
	adds	r0, r0, #40
	mov	r6, r1
	bl	subghz_block_generic_serialize
	mov	r4, r0
	cbnz	r0, .L135
	ldr	r1, .L137
	movs	r3, #1
	add	r2, r5, #88
	mov	r0, r6
	bl	flipper_format_write_uint32
	cbnz	r0, .L135
	ldr	r2, .L137+4
	ldr	r1, .L137+8
	movs	r0, #2
	bl	furi_log_print_format
	mvn	r4, #8
.L135:
	mov	r0, r4
	pop	{r4, r5, r6, pc}
.L138:
	.align	2
.L137:
	.word	.LC11
	.word	.LC15
	.word	.LC10
	.size	subghz_protocol_decoder_smc5326_serialize, .-subghz_protocol_decoder_smc5326_serialize
	.global	subghz_protocol_smc5326
	.section	.rodata.subghz_protocol_smc5326,"a"
	.align	2
	.type	subghz_protocol_smc5326, %object
	.size	subghz_protocol_smc5326, 20
subghz_protocol_smc5326:
	.word	.LC0
	.byte	1
	.space	1
	.short	958
	.word	subghz_protocol_smc5326_encoder
	.word	subghz_protocol_smc5326_decoder
	.space	4
	.global	subghz_protocol_smc5326_encoder
	.section	.rodata.subghz_protocol_smc5326_encoder,"a"
	.align	2
	.type	subghz_protocol_smc5326_encoder, %object
	.size	subghz_protocol_smc5326_encoder, 20
subghz_protocol_smc5326_encoder:
	.word	subghz_protocol_encoder_smc5326_alloc
	.word	subghz_protocol_encoder_smc5326_free
	.word	subghz_protocol_encoder_smc5326_deserialize
	.word	subghz_protocol_encoder_smc5326_stop
	.word	subghz_protocol_encoder_smc5326_yield
	.global	subghz_protocol_smc5326_decoder
	.section	.rodata.subghz_protocol_smc5326_decoder,"a"
	.align	2
	.type	subghz_protocol_smc5326_decoder, %object
	.size	subghz_protocol_smc5326_decoder, 40
subghz_protocol_smc5326_decoder:
	.word	subghz_protocol_decoder_smc5326_alloc
	.word	subghz_protocol_decoder_smc5326_free
	.word	subghz_protocol_decoder_smc5326_feed
	.word	subghz_protocol_decoder_smc5326_reset
	.word	0
	.word	subghz_protocol_decoder_smc5326_get_string
	.word	subghz_protocol_decoder_smc5326_serialize
	.word	subghz_protocol_decoder_smc5326_deserialize
	.word	subghz_protocol_decoder_smc5326_get_hash_data
	.word	0
