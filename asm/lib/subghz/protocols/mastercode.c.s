@ Main firmware build of lib/subghz/protocols/mastercode.c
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
	.file	"mastercode.c"
	.text
	.section	.text.subghz_protocol_encoder_mastercode_stop,"ax",%progbits
	.align	1
	.global	subghz_protocol_encoder_mastercode_stop
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_encoder_mastercode_stop, %function
subghz_protocol_encoder_mastercode_stop:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	movs	r3, #0
	strb	r3, [r0, #4]
	bx	lr
	.size	subghz_protocol_encoder_mastercode_stop, .-subghz_protocol_encoder_mastercode_stop
	.section	.text.subghz_protocol_encoder_mastercode_yield,"ax",%progbits
	.align	1
	.global	subghz_protocol_encoder_mastercode_yield
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_encoder_mastercode_yield, %function
subghz_protocol_encoder_mastercode_yield:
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
	.size	subghz_protocol_encoder_mastercode_yield, .-subghz_protocol_encoder_mastercode_yield
	.section	.text.subghz_protocol_decoder_mastercode_reset,"ax",%progbits
	.align	1
	.global	subghz_protocol_decoder_mastercode_reset
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_decoder_mastercode_reset, %function
subghz_protocol_decoder_mastercode_reset:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	movs	r3, #0
	str	r3, [r0, #16]
	bx	lr
	.size	subghz_protocol_decoder_mastercode_reset, .-subghz_protocol_decoder_mastercode_reset
	.section	.rodata.subghz_protocol_encoder_mastercode_alloc.str1.1,"aMS",%progbits,1
.LC0:
	.ascii	"Mastercode\000"
	.section	.text.subghz_protocol_encoder_mastercode_alloc,"ax",%progbits
	.align	1
	.global	subghz_protocol_encoder_mastercode_alloc
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_encoder_mastercode_alloc, %function
subghz_protocol_encoder_mastercode_alloc:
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
	movs	r3, #72
	mov	r4, r0
	str	r3, [r0, #16]
	mov	r0, #288
	bl	malloc
	movs	r3, #0
	str	r0, [r4, #20]
	strb	r3, [r4, #4]
	mov	r0, r4
	pop	{r4, pc}
.L16:
	.align	2
.L15:
	.word	subghz_protocol_mastercode
	.word	.LC0
	.size	subghz_protocol_encoder_mastercode_alloc, .-subghz_protocol_encoder_mastercode_alloc
	.section	.text.subghz_protocol_decoder_mastercode_alloc,"ax",%progbits
	.align	1
	.global	subghz_protocol_decoder_mastercode_alloc
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_decoder_mastercode_alloc, %function
subghz_protocol_decoder_mastercode_alloc:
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
	.word	subghz_protocol_mastercode
	.word	.LC0
	.size	subghz_protocol_decoder_mastercode_alloc, .-subghz_protocol_decoder_mastercode_alloc
	.section	.text.subghz_protocol_encoder_mastercode_free,"ax",%progbits
	.align	1
	.global	subghz_protocol_encoder_mastercode_free
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_encoder_mastercode_free, %function
subghz_protocol_encoder_mastercode_free:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	mov	r4, r0
	ldr	r0, [r0, #20]
	bl	free
	mov	r0, r4
	pop	{r4, lr}
	b	free
	.size	subghz_protocol_encoder_mastercode_free, .-subghz_protocol_encoder_mastercode_free
	.section	.text.subghz_protocol_decoder_mastercode_free,"ax",%progbits
	.align	1
	.global	subghz_protocol_decoder_mastercode_free
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_decoder_mastercode_free, %function
subghz_protocol_decoder_mastercode_free:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	b	free
	.size	subghz_protocol_decoder_mastercode_free, .-subghz_protocol_decoder_mastercode_free
	.section	.text.subghz_protocol_decoder_mastercode_deserialize,"ax",%progbits
	.align	1
	.global	subghz_protocol_decoder_mastercode_deserialize
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_decoder_mastercode_deserialize, %function
subghz_protocol_decoder_mastercode_deserialize:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	movs	r2, #36
	adds	r0, r0, #40
	b	subghz_block_generic_deserialize_check_count_bit
	.size	subghz_protocol_decoder_mastercode_deserialize, .-subghz_protocol_decoder_mastercode_deserialize
	.section	.text.subghz_protocol_decoder_mastercode_feed,"ax",%progbits
	.align	1
	.global	subghz_protocol_decoder_mastercode_feed
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_decoder_mastercode_feed, %function
subghz_protocol_decoder_mastercode_feed:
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
	movw	r3, #16079
	cmp	r2, r3
	itete	ls
	rsbls	r2, r2, #16064
	subhi	r2, r2, #16064
	addls	r2, r2, #16
	subhi	r2, r2, #16
	movw	r3, #2249
	cmp	r2, r3
	bhi	.L23
.L47:
	movs	r3, #1
	str	r3, [r4, #16]
	movs	r2, #0
	movs	r3, #0
	strd	r2, [r4, #24]
	movs	r3, #0
	strb	r3, [r4, #32]
.L23:
	pop	{r4, pc}
.L24:
	cbz	r1, .L29
	str	r2, [r0, #20]
	movs	r3, #2
.L57:
	str	r3, [r4, #16]
	b	.L23
.L29:
	movs	r3, #0
	b	.L57
.L25:
	cmp	r1, #0
	bne	.L29
	ldr	r3, [r0, #20]
	cmp	r3, #1072
	bcs	.L30
	rsb	r1, r3, #1072
	cmp	r1, #149
	bls	.L31
.L32:
	rsb	r3, r3, #2144
	adds	r3, r3, #1
.L37:
	cmp	r3, #1200
	bcs	.L38
	cmp	r2, #1072
	bcs	.L39
	rsb	r2, r2, #1072
	cmp	r2, #149
	bhi	.L29
.L40:
	movs	r1, #1
	b	.L56
.L30:
	sub	r1, r3, #1072
	cmp	r1, #149
	bhi	.L33
.L31:
	cmp	r2, #2144
	itete	ls
	rsbls	r0, r2, #2144
	mvnhi	ip, #2144
	addls	r0, r0, #1
	addhi	r0, r2, ip
	cmp	r0, #1200
	bcs	.L33
	movs	r1, #0
.L56:
	add	r0, r4, #16
	bl	subghz_protocol_blocks_add_bit
	movs	r3, #1
	b	.L57
.L33:
	cmp	r3, #2144
	bls	.L32
	mvn	r0, #2144
	add	r3, r3, r0
	b	.L37
.L39:
	sub	r0, r2, #1072
	cmp	r0, #149
	bls	.L40
.L38:
	movw	r0, #16079
	cmp	r2, r0
	itete	ls
	rsbls	r2, r2, #16064
	subhi	r2, r2, #16064
	addls	r2, r2, #16
	subhi	r2, r2, #16
	movw	r0, #2249
	cmp	r2, r0
	bhi	.L29
	cmp	r1, #149
	bhi	.L43
	movs	r1, #0
.L55:
	add	r0, r4, #16
	bl	subghz_protocol_blocks_add_bit
.L44:
	ldrb	r3, [r4, #32]	@ zero_extendqisi2
	cmp	r3, #36
	bne	.L47
	ldrd	r0, [r4, #24]
	strh	r3, [r4, #68]	@ movhi
	ldr	r3, [r4, #4]
	strd	r0, [r4, #48]
	cmp	r3, #0
	beq	.L47
	ldr	r1, [r4, #8]
	mov	r0, r4
	blx	r3
	b	.L47
.L43:
	cmp	r3, #1200
	bcs	.L45
	movs	r1, #1
	b	.L55
.L45:
	movs	r3, #0
	str	r3, [r4, #16]
	b	.L44
	.size	subghz_protocol_decoder_mastercode_feed, .-subghz_protocol_decoder_mastercode_feed
	.section	.text.subghz_protocol_decoder_mastercode_get_hash_data,"ax",%progbits
	.align	1
	.global	subghz_protocol_decoder_mastercode_get_hash_data
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_decoder_mastercode_get_hash_data, %function
subghz_protocol_decoder_mastercode_get_hash_data:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	ldrb	r1, [r0, #32]	@ zero_extendqisi2
	lsrs	r1, r1, #3
	adds	r1, r1, #1
	adds	r0, r0, #16
	b	subghz_protocol_blocks_get_hash_data_long
	.size	subghz_protocol_decoder_mastercode_get_hash_data, .-subghz_protocol_decoder_mastercode_get_hash_data
	.section	.text.subghz_protocol_decoder_mastercode_serialize,"ax",%progbits
	.align	1
	.global	subghz_protocol_decoder_mastercode_serialize
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_decoder_mastercode_serialize, %function
subghz_protocol_decoder_mastercode_serialize:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	adds	r0, r0, #40
	b	subghz_block_generic_serialize
	.size	subghz_protocol_decoder_mastercode_serialize, .-subghz_protocol_decoder_mastercode_serialize
	.section	.rodata.subghz_protocol_decoder_mastercode_get_string.str1.1,"aMS",%progbits,1
.LC1:
	.ascii	"%s %dbit\015\012Key:%llX   Btn:%X\015\012  +:   %c%"
	.ascii	"c%c%c%c%c%c%c\015\012  o:   %c%c%c%c%c%c%c%c\015\012"
	.ascii	"  -:   %c%c%c%c%c%c%c%c\015\012\000"
	.section	.text.subghz_protocol_decoder_mastercode_get_string,"ax",%progbits
	.align	1
	.global	subghz_protocol_decoder_mastercode_get_string
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_decoder_mastercode_get_string, %function
subghz_protocol_decoder_mastercode_get_string:
	@ args = 0, pretend = 0, frame = 8
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, r8, r9, r10, fp, lr}
	ldr	r3, [r0, #48]
	ldr	r4, .L109
	sub	sp, sp, #124
	lsrs	r2, r3, #4
	ldr	r3, [r0, #52]
	str	r1, [sp, #116]
	ldr	r1, [r0, #48]
	orr	r2, r2, r3, lsl #28
	uxth	r3, r2
	ubfx	r1, r1, #2, #2
	str	r3, [r0, #64]
	and	r2, r2, #3
	str	r1, [sp, #8]
	strb	r1, [r0, #70]
	ldr	r1, [sp, #8]
	strb	r1, [r4, #11]
	ubfx	lr, r3, #2, #2
	cmp	r2, #3
	mov	r5, #2
	strh	r5, [r4, #14]	@ movhi
	ubfx	ip, r3, #4, #2
	ite	eq
	moveq	r4, #42
	movne	r4, #95
	cmp	lr, #3
	str	r4, [sp, #12]
	ubfx	r7, r3, #6, #2
	ite	eq
	moveq	r4, #42
	movne	r4, #95
	cmp	ip, #3
	str	r4, [sp, #16]
	ubfx	r6, r3, #8, #2
	ite	eq
	moveq	r4, #42
	movne	r4, #95
	cmp	r7, #3
	str	r4, [sp, #20]
	ubfx	r5, r3, #10, #2
	ite	eq
	moveq	r4, #42
	movne	r4, #95
	cmp	r6, #3
	str	r4, [sp, #24]
	ite	eq
	moveq	r4, #42
	movne	r4, #95
	cmp	r5, #3
	str	r4, [sp, #28]
	ite	eq
	moveq	r4, #42
	movne	r4, #95
	str	r4, [sp, #32]
	ubfx	r4, r3, #12, #2
	cmp	r4, #3
	lsr	r3, r3, #14
	ite	eq
	moveq	r1, #42
	movne	r1, #95
	cmp	r3, #3
	str	r1, [sp, #36]
	ite	eq
	moveq	r1, #42
	movne	r1, #95
	cmp	r2, #2
	str	r1, [sp, #40]
	ite	eq
	moveq	r1, #42
	movne	r1, #95
	cmp	lr, #2
	str	r1, [sp, #44]
	ite	eq
	moveq	r1, #42
	movne	r1, #95
	cmp	ip, #2
	str	r1, [sp, #48]
	ite	eq
	moveq	r1, #42
	movne	r1, #95
	cmp	r7, #2
	str	r1, [sp, #52]
	ite	eq
	moveq	r1, #42
	movne	r1, #95
	cmp	r6, #2
	ite	eq
	moveq	r8, #42
	movne	r8, #95
	cmp	r5, #2
	ite	eq
	moveq	r9, #42
	movne	r9, #95
	cmp	r4, #2
	ite	eq
	moveq	r10, #42
	movne	r10, #95
	cmp	r3, #2
	ite	eq
	moveq	fp, #42
	movne	fp, #95
	cmp	r2, #0
	ite	ne
	movne	r2, #95
	moveq	r2, #42
	cmp	lr, #0
	ite	ne
	movne	lr, #95
	moveq	lr, #42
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
	cmp	r3, #0
	ite	ne
	movne	r3, #95
	moveq	r3, #42
	strd	r2, lr, [sp, #76]
	strd	r4, r3, [sp, #100]
	strd	ip, r7, [sp, #84]
	str	r1, [sp, #56]
	strd	r6, r5, [sp, #92]
	strd	r10, fp, [sp, #68]
	strd	r8, r9, [sp, #60]
	ldr	r3, [r0, #48]
	str	r3, [sp]
	ldr	r3, [r0, #52]
	str	r3, [sp, #4]
	ldrh	r3, [r0, #68]
	ldr	r2, [r0, #40]
	ldr	r1, .L109+4
	ldr	r0, [sp, #116]
	bl	furi_string_cat_printf
	add	sp, sp, #124
	@ sp needed
	pop	{r4, r5, r6, r7, r8, r9, r10, fp, pc}
.L110:
	.align	2
.L109:
	.word	subghz_block_generic_global
	.word	.LC1
	.size	subghz_protocol_decoder_mastercode_get_string, .-subghz_protocol_decoder_mastercode_get_string
	.section	.rodata.subghz_protocol_encoder_mastercode_deserialize.str1.1,"aMS",%progbits,1
.LC2:
	.ascii	"Repeat\000"
.LC3:
	.ascii	"Size upload exceeds allocated encoder buffer.\000"
.LC4:
	.ascii	"SubGhzProtocolMastercode\000"
	.section	.text.subghz_protocol_encoder_mastercode_deserialize,"ax",%progbits
	.align	1
	.global	subghz_protocol_encoder_mastercode_deserialize
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_encoder_mastercode_deserialize, %function
subghz_protocol_encoder_mastercode_deserialize:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, r6, r7, r8, r9, lr}
	movs	r2, #36
	mov	r4, r0
	adds	r0, r0, #24
	mov	r6, r1
	bl	subghz_block_generic_deserialize_check_count_bit
	mov	r5, r0
	cbnz	r0, .L111
	ldr	r1, .L120
	movs	r3, #1
	add	r2, r4, #8
	mov	r0, r6
	bl	flipper_format_read_uint32
	ldrh	r3, [r4, #52]
	ldr	r1, [r4, #16]
	cmp	r1, r3, lsl #1
	lsl	r2, r3, #1
	bcs	.L113
	ldr	r2, .L120+4
	ldr	r1, .L120+8
	movs	r0, #2
	bl	furi_log_print_format
	mvn	r5, #11
.L111:
	mov	r0, r5
	pop	{r3, r4, r5, r6, r7, r8, r9, pc}
.L113:
	ldrd	lr, r8, [r4, #32]
	ldr	r6, [r4, #20]
	str	r2, [r4, #16]
	uxtb	r3, r3
	mov	r1, r5
.L114:
	uxtb	r2, r3
	cmp	r2, #1
	add	ip, r6, r1
	add	r7, r1, #4
	bhi	.L116
	tst	lr, #1
	ittee	eq
	moveq	r2, #1072
	movweq	r3, #16081
	movwne	r2, #2145
	movwne	r3, #15008
	orr	r3, r3, #1073741824
	orr	r2, r2, #-2147483648
	str	r2, [ip]
	str	r3, [r6, r7]
	movs	r3, #1
	strb	r3, [r4, #4]
	b	.L111
.L116:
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
	movpl	r0, #1072
	movwpl	r2, #2145
	movwmi	r0, #2145
	movmi	r2, #1072
	orr	r0, r0, #-2147483648
	orr	r2, r2, #1073741824
	str	r0, [ip]
	adds	r1, r1, #8
	str	r2, [r6, r7]
	b	.L114
.L121:
	.align	2
.L120:
	.word	.LC2
	.word	.LC3
	.word	.LC4
	.size	subghz_protocol_encoder_mastercode_deserialize, .-subghz_protocol_encoder_mastercode_deserialize
	.global	subghz_protocol_mastercode
	.section	.rodata.subghz_protocol_mastercode,"a"
	.align	2
	.type	subghz_protocol_mastercode, %object
	.size	subghz_protocol_mastercode, 20
subghz_protocol_mastercode:
	.word	.LC0
	.byte	1
	.space	1
	.short	938
	.word	subghz_protocol_mastercode_encoder
	.word	subghz_protocol_mastercode_decoder
	.space	4
	.global	subghz_protocol_mastercode_encoder
	.section	.rodata.subghz_protocol_mastercode_encoder,"a"
	.align	2
	.type	subghz_protocol_mastercode_encoder, %object
	.size	subghz_protocol_mastercode_encoder, 20
subghz_protocol_mastercode_encoder:
	.word	subghz_protocol_encoder_mastercode_alloc
	.word	subghz_protocol_encoder_mastercode_free
	.word	subghz_protocol_encoder_mastercode_deserialize
	.word	subghz_protocol_encoder_mastercode_stop
	.word	subghz_protocol_encoder_mastercode_yield
	.global	subghz_protocol_mastercode_decoder
	.section	.rodata.subghz_protocol_mastercode_decoder,"a"
	.align	2
	.type	subghz_protocol_mastercode_decoder, %object
	.size	subghz_protocol_mastercode_decoder, 40
subghz_protocol_mastercode_decoder:
	.word	subghz_protocol_decoder_mastercode_alloc
	.word	subghz_protocol_decoder_mastercode_free
	.word	subghz_protocol_decoder_mastercode_feed
	.word	subghz_protocol_decoder_mastercode_reset
	.word	0
	.word	subghz_protocol_decoder_mastercode_get_string
	.word	subghz_protocol_decoder_mastercode_serialize
	.word	subghz_protocol_decoder_mastercode_deserialize
	.word	subghz_protocol_decoder_mastercode_get_hash_data
	.word	0
