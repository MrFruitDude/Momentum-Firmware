@ Main firmware build of lib/subghz/protocols/honeywell.c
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
	.file	"honeywell.c"
	.text
	.section	.text.subghz_protocol_decoder_honeywell_reset,"ax",%progbits
	.align	1
	.global	subghz_protocol_decoder_honeywell_reset
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_decoder_honeywell_reset, %function
subghz_protocol_decoder_honeywell_reset:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	movs	r3, #0
	movs	r2, #0
	strd	r2, [r0, #24]
	movs	r3, #0
	strb	r3, [r0, #32]
	bx	lr
	.size	subghz_protocol_decoder_honeywell_reset, .-subghz_protocol_decoder_honeywell_reset
	.section	.text.subghz_protocol_decoder_honeywell_alloc,"ax",%progbits
	.align	1
	.global	subghz_protocol_decoder_honeywell_alloc
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_decoder_honeywell_alloc, %function
subghz_protocol_decoder_honeywell_alloc:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	ldr	r0, .L15
	movs	r1, #96
	b	subghz_block_decoder_alloc
.L16:
	.align	2
.L15:
	.word	subghz_protocol_honeywell
	.size	subghz_protocol_decoder_honeywell_alloc, .-subghz_protocol_decoder_honeywell_alloc
	.section	.text.subghz_protocol_encoder_honeywell_alloc,"ax",%progbits
	.align	1
	.global	subghz_protocol_encoder_honeywell_alloc
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_encoder_honeywell_alloc, %function
subghz_protocol_encoder_honeywell_alloc:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	ldr	r0, .L18
	movs	r3, #4
	movs	r2, #138
	movs	r1, #72
	b	subghz_block_encoder_alloc
.L19:
	.align	2
.L18:
	.word	subghz_protocol_honeywell
	.size	subghz_protocol_encoder_honeywell_alloc, .-subghz_protocol_encoder_honeywell_alloc
	.section	.rodata.subghz_protocol_encoder_honeywell_deserialize.str1.1,"aMS",%progbits,1
@ Furi log format
.LC0:
	.ascii	"Rewind error\000"
.LC1:
	.ascii	"SubGhzProtocolHoneywell\000"
	.section	.text.subghz_protocol_encoder_honeywell_deserialize,"ax",%progbits
	.align	1
	.global	subghz_protocol_encoder_honeywell_deserialize
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_encoder_honeywell_deserialize, %function
subghz_protocol_encoder_honeywell_deserialize:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r2, r4, r5, r6, r7, lr}
	movs	r2, #0
	mov	r4, r0
	mov	r6, r1
	bl	subghz_block_encoder_deserialize
	mov	r5, r0
	cbnz	r0, .L23
	movs	r3, #63
	movs	r2, #143
	strd	r3, r2, [sp]
	mov	r1, r0
	ldrd	r2, [r4, #32]
	ldr	r0, [r4, #20]
	bl	subghz_block_upload_manchester
	ldr	r3, [r4, #20]
	mov	r1, #280
.L24:
	cmp	r0, r3
	bhi	.L26
	ldr	r1, .L32
	bl	subghz_block_upload_pause
	ldr	r3, [r4, #20]
	subs	r3, r0, r3
	asrs	r3, r3, #2
	str	r3, [r4, #16]
	mov	r0, r6
	bl	flipper_format_rewind
	cbnz	r0, .L27
	ldr	r2, .L32+4
	ldr	r1, .L32+8
	movs	r0, #2
	bl	furi_log_print_format
.L23:
	mov	r5, #-1
.L22:
	mov	r0, r5
	add	sp, sp, #12
	@ sp needed
	pop	{r4, r5, r6, r7, pc}
.L26:
	ldr	r2, [r3]
	ubfx	r7, r2, #0, #30
	cmp	r7, #143
	itt	ne
	bfine	r2, r1, #0, #30
	strne	r2, [r3]
	adds	r3, r3, #4
	b	.L24
.L27:
	movs	r3, #1
	strb	r3, [r4, #4]
	b	.L22
.L33:
	.align	2
.L32:
	.word	84000
	.word	.LC0
	.word	.LC1
	.size	subghz_protocol_encoder_honeywell_deserialize, .-subghz_protocol_encoder_honeywell_deserialize
	.section	.rodata.subghz_protocol_decoder_honeywell_get_string.str1.1,"aMS",%progbits,1
.LC2:
	.ascii	"open\000"
.LC3:
	.ascii	"closed\000"
.LC4:
	.ascii	"%s\015\012%dbit  Sn:%07lu  Ch:%u\015\012LowBat:%d  "
	.ascii	"HB: %d  Cont: %s\015\012Key:%08lX%08lX\015\012State"
	.ascii	": L1:%u  L2:%u  L3:%u  L4:%u\000"
	.section	.text.subghz_protocol_decoder_honeywell_get_string,"ax",%progbits
	.align	1
	.global	subghz_protocol_decoder_honeywell_get_string
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_decoder_honeywell_get_string, %function
subghz_protocol_decoder_honeywell_get_string:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	mov	r2, r0
	push	{r4, r5, r6, r7, r8, r9, r10, fp, lr}
	ldrd	r3, r5, [r2, #48]
	mov	r0, r1
	lsrs	r1, r3, #24
	orr	r1, r1, r5, lsl #8
	ldr	fp, .L39+8
	ubfx	r4, r1, #0, #20
	tst	r3, #8388608
	ldr	r1, .L39
	str	r4, [r2, #64]
	sub	sp, sp, #52
	ubfx	lr, r3, #23, #1
	ubfx	ip, r3, #18, #1
	it	eq
	moveq	r1, fp
	ubfx	r10, r3, #22, #1
	ubfx	r8, r3, #21, #1
	ubfx	r9, r3, #20, #1
	ubfx	r7, r3, #19, #1
	ubfx	r6, r5, #12, #4
	strd	ip, r1, [sp, #12]
	strd	r9, r10, [sp, #36]
	strd	lr, r8, [sp, #28]
	strd	r5, r3, [sp, #20]
	strd	r6, r7, [sp, #4]
	str	r4, [sp]
	ldrh	r3, [r2, #68]
	ldr	r1, .L39+4
	ldr	r2, [r2, #40]
	bl	furi_string_cat_printf
	add	sp, sp, #52
	@ sp needed
	pop	{r4, r5, r6, r7, r8, r9, r10, fp, pc}
.L40:
	.align	2
.L39:
	.word	.LC2
	.word	.LC4
	.word	.LC3
	.size	subghz_protocol_decoder_honeywell_get_string, .-subghz_protocol_decoder_honeywell_get_string
	.section	.text.subghz_protocol_decoder_honeywell_deserialize,"ax",%progbits
	.align	1
	.global	subghz_protocol_decoder_honeywell_deserialize
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_decoder_honeywell_deserialize, %function
subghz_protocol_decoder_honeywell_deserialize:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, lr}
	mov	r4, r0
	adds	r0, r0, #40
	bl	subghz_block_generic_deserialize
	cbnz	r0, .L41
	ldrh	r3, [r4, #68]
	cmp	r3, #64
	beq	.L41
	cmp	r3, #61
	bls	.L44
	ldrd	r2, r3, [r4, #48]
	lsrs	r5, r2, #24
	orr	r5, r5, r3, lsl #8
	ubfx	r1, r2, #8, #16
	bic	r3, r3, #-16777216
	orr	r1, r1, r5, lsl #16
	bic	r3, r3, #255
	orr	r3, r3, r1, lsr #24
	and	r2, r2, #255
	orr	r3, r3, #-16777216
	orr	r2, r2, r1, lsl #8
	strd	r2, r3, [r4, #48]
	movs	r3, #64
	strh	r3, [r4, #68]	@ movhi
.L41:
	pop	{r3, r4, r5, pc}
.L44:
	mvn	r0, #10
	b	.L41
	.size	subghz_protocol_decoder_honeywell_deserialize, .-subghz_protocol_decoder_honeywell_deserialize
	.section	.text.subghz_protocol_honeywell_crc16,"ax",%progbits
	.align	1
	.global	subghz_protocol_honeywell_crc16
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_honeywell_crc16, %function
subghz_protocol_honeywell_crc16:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, lr}
	add	r1, r1, r0
	mov	r4, r0
	mov	r0, r3
.L49:
	cmp	r4, r1
	bne	.L53
	pop	{r4, r5, pc}
.L53:
	ldrb	r3, [r4], #1	@ zero_extendqisi2
	movs	r5, #8
	eor	r0, r0, r3, lsl #8
.L52:
	tst	r0, #32768
	lsl	r3, r0, #1
	itte	ne
	uxthne	r3, r3
	eorne	r0, r3, r2
	uxtheq	r0, r3
	subs	r5, r5, #1
	bne	.L52
	b	.L49
	.size	subghz_protocol_honeywell_crc16, .-subghz_protocol_honeywell_crc16
	.section	.text.subghz_protocol_decoder_honeywell_feed,"ax",%progbits
	.align	1
	.global	subghz_protocol_decoder_honeywell_feed
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_decoder_honeywell_feed, %function
subghz_protocol_decoder_honeywell_feed:
	@ args = 0, pretend = 0, frame = 8
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r2, r4, r5, r6, r7, lr}
	mov	r4, r0
	cbnz	r1, .L56
	cmp	r2, #142
	bhi	.L57
	rsb	r2, r2, #143
	cmp	r2, #50
	bls	.L58
.L59:
	movs	r3, #0
	movs	r2, #0
	strd	r2, [r4, #24]
	movs	r3, #0
	strb	r3, [r4, #32]
	b	.L55
.L57:
	sub	r3, r2, #143
	cmp	r3, #50
	bls	.L58
	cmp	r2, #280
	ite	cc
	rsbcc	r2, r2, #280
	subcs	r2, r2, #280
	cmp	r2, #101
	bhi	.L59
	movs	r1, #4
	b	.L58
.L56:
	cmp	r2, #142
	bhi	.L62
	rsb	r2, r2, #143
	cmp	r2, #50
	bhi	.L59
.L79:
	movs	r1, #2
	b	.L58
.L62:
	sub	r3, r2, #143
	cmp	r3, #50
	bls	.L79
	cmp	r2, #280
	ite	cc
	rsbcc	r2, r2, #280
	subcs	r2, r2, #280
	cmp	r2, #101
	bhi	.L59
	movs	r1, #6
.L58:
	ldrb	r0, [r4, #88]	@ zero_extendqisi2
	add	r3, sp, #3
	add	r2, r4, #88
	bl	manchester_advance
	cmp	r0, #0
	beq	.L55
	ldrd	r5, r3, [r4, #24]
	ldrb	r2, [sp, #3]	@ zero_extendqisi2
	adds	r5, r5, r5
	orr	r5, r5, r2
	ldrb	r2, [r4, #32]	@ zero_extendqisi2
	add	r2, r2, #1
	uxtb	r2, r2
	adcs	r3, r3, r3
	cmp	r2, #61
	strd	r5, r3, [r4, #24]
	strb	r2, [r4, #32]
	bls	.L55
	lsrs	r1, r3, #16
	bic	r6, r1, #16384
	movw	r0, #16382
	cmp	r6, r0
	beq	.L68
	movw	r0, #65534
	cmp	r1, r0
	bne	.L69
.L68:
	lsrs	r2, r5, #16
	lsrs	r7, r5, #24
	lsrs	r6, r3, #8
	orr	r7, r7, r3, lsl #8
	strb	r3, [sp, #5]
	strb	r2, [sp, #7]
	ubfx	r2, r3, #12, #4
	movw	r3, #1044
	lsrs	r3, r3, r2
	ands	r3, r3, #1
	strb	r6, [sp, #4]
	strb	r7, [sp, #6]
	beq	.L70
	movs	r3, #0
	movw	r2, #32848
.L83:
	movs	r1, #4
	add	r0, sp, r1
	bl	subghz_protocol_honeywell_crc16
	uxth	r3, r5
	cmp	r3, r0
	bne	.L59
	ubfx	r2, r5, #8, #16
	uxth	r3, r6
	orr	r2, r2, r7, lsl #16
	lsls	r3, r3, #8
	orr	r3, r3, r2, lsr #24
	and	r5, r5, #255
	orr	r3, r3, #-16777216
	orr	r5, r5, r2, lsl #8
	strd	r5, r3, [r4, #48]
	movs	r3, #64
	strh	r3, [r4, #68]	@ movhi
	ldr	r3, [r4, #4]
	cmp	r3, #0
	beq	.L59
	ldr	r1, [r4, #8]
	mov	r0, r4
	blx	r3
	b	.L59
.L70:
	cmp	r2, #8
	bne	.L59
	movw	r2, #32773
	b	.L83
.L69:
	cmp	r2, #63
	bhi	.L59
.L55:
	add	sp, sp, #12
	@ sp needed
	pop	{r4, r5, r6, r7, pc}
	.size	subghz_protocol_decoder_honeywell_feed, .-subghz_protocol_decoder_honeywell_feed
	.global	subghz_protocol_honeywell
	.section	.rodata.str1.1,"aMS",%progbits,1
.LC5:
	.ascii	"Honeywell Sec\000"
	.section	.rodata.subghz_protocol_honeywell,"a"
	.align	2
	.type	subghz_protocol_honeywell, %object
	.size	subghz_protocol_honeywell, 20
subghz_protocol_honeywell:
	.word	.LC5
	.byte	1
	.space	1
	.short	934
	.word	subghz_protocol_honeywell_encoder
	.word	subghz_protocol_honeywell_decoder
	.byte	4
	.space	3
	.global	subghz_protocol_honeywell_encoder
	.section	.rodata.subghz_protocol_honeywell_encoder,"a"
	.align	2
	.type	subghz_protocol_honeywell_encoder, %object
	.size	subghz_protocol_honeywell_encoder, 20
subghz_protocol_honeywell_encoder:
	.word	subghz_protocol_encoder_honeywell_alloc
	.word	subghz_protocol_encoder_honeywell_free
	.word	subghz_protocol_encoder_honeywell_deserialize
	.word	subghz_protocol_encoder_honeywell_stop
	.word	subghz_protocol_encoder_honeywell_yield
	.global	subghz_protocol_honeywell_decoder
	.section	.rodata.subghz_protocol_honeywell_decoder,"a"
	.align	2
	.type	subghz_protocol_honeywell_decoder, %object
	.size	subghz_protocol_honeywell_decoder, 40
subghz_protocol_honeywell_decoder:
	.word	subghz_protocol_decoder_honeywell_alloc
	.word	subghz_protocol_decoder_honeywell_free
	.word	subghz_protocol_decoder_honeywell_feed
	.word	subghz_protocol_decoder_honeywell_reset
	.word	0
	.word	subghz_protocol_decoder_honeywell_get_string
	.word	subghz_protocol_decoder_honeywell_serialize
	.word	subghz_protocol_decoder_honeywell_deserialize
	.word	subghz_protocol_decoder_honeywell_get_hash_data
	.word	0
