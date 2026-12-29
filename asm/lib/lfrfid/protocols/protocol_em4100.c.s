@ Main firmware build of lib/lfrfid/protocols/protocol_em4100.c
@ hand-written: protocol_em4100_decoder_feed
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
	.file	"protocol_em4100.c"
	.text
	.section	.text.protocol_em4100_encoder_yield,"ax",%progbits
	.align	1
	.global	protocol_em4100_encoder_yield
	.syntax unified
	.thumb
	.thumb_func
	.type	protocol_em4100_encoder_yield, %function
protocol_em4100_encoder_yield:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, lr}
	ldrd	r3, r5, [r0, #8]
	ldrb	r2, [r0, #24]	@ zero_extendqisi2
	rsb	r6, r2, #63
	sub	r4, r2, #31
	lsl	r4, r5, r4
	rsb	r1, r2, #31
	lsrs	r3, r3, r6
	orrs	r3, r3, r4
	lsr	r1, r5, r1
	orrs	r3, r3, r1
	ldrb	r4, [r0, #25]	@ zero_extendqisi2
	ldrb	r1, [r0, #27]	@ zero_extendqisi2
	lsrs	r1, r1, #1
	cbz	r4, .L3
	movs	r2, #0
	and	r3, r3, #1
	strb	r2, [r0, #25]
.L4:
	adds	r3, r3, #1
	orr	r0, r1, r3, lsl #30
	pop	{r4, r5, r6, pc}
.L3:
	adds	r2, r2, #1
	uxtb	r2, r2
	cmp	r2, #64
	it	cs
	movcs	r2, #0
	mvns	r3, r3
	movs	r4, #1
	and	r3, r3, #1
	strb	r4, [r0, #25]
	strb	r2, [r0, #24]
	b	.L4
	.size	protocol_em4100_encoder_yield, .-protocol_em4100_encoder_yield
	.section	.text.protocol_em4100_alloc,"ax",%progbits
	.align	1
	.global	protocol_em4100_alloc
	.syntax unified
	.thumb
	.thumb_func
	.type	protocol_em4100_alloc, %function
protocol_em4100_alloc:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, lr}
	movs	r0, #32
	bl	malloc
	movs	r3, #64
	strb	r3, [r0, #27]
	pop	{r3, pc}
	.size	protocol_em4100_alloc, .-protocol_em4100_alloc
	.section	.text.protocol_em4100_16_alloc,"ax",%progbits
	.align	1
	.global	protocol_em4100_16_alloc
	.syntax unified
	.thumb
	.thumb_func
	.type	protocol_em4100_16_alloc, %function
protocol_em4100_16_alloc:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, lr}
	movs	r0, #32
	bl	malloc
	movs	r3, #16
	strb	r3, [r0, #27]
	pop	{r3, pc}
	.size	protocol_em4100_16_alloc, .-protocol_em4100_16_alloc
	.section	.text.protocol_em4100_32_alloc,"ax",%progbits
	.align	1
	.global	protocol_em4100_32_alloc
	.syntax unified
	.thumb
	.thumb_func
	.type	protocol_em4100_32_alloc, %function
protocol_em4100_32_alloc:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, lr}
	movs	r0, #32
	bl	malloc
	movs	r3, #32
	strb	r3, [r0, #27]
	pop	{r3, pc}
	.size	protocol_em4100_32_alloc, .-protocol_em4100_32_alloc
	.section	.text.protocol_em4100_decoder_start,"ax",%progbits
	.align	1
	.global	protocol_em4100_decoder_start
	.syntax unified
	.thumb
	.thumb_func
	.type	protocol_em4100_decoder_start, %function
protocol_em4100_decoder_start:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	push	{r4, r5}
	movs	r3, #0
	str	r3, [r0]	@ unaligned
	strb	r3, [r0, #4]
	movs	r4, #0
	movs	r5, #0
	strd	r4, [r0, #8]
	add	r2, r0, #26
	pop	{r4, r5}
	ldrb	r0, [r0, #26]	@ zero_extendqisi2
	movs	r1, #8
	b	manchester_advance
	.size	protocol_em4100_decoder_start, .-protocol_em4100_decoder_start
	.section	.rodata.protocol_em4100_render_data.str1.1,"aMS",%progbits,1
.LC0:
	.ascii	"FC: %03u Card: %05hu CL:%hhu\012DEZ 8: %08lu\012DEZ"
	.ascii	" 10: %010lu\000"
	.section	.text.protocol_em4100_render_data,"ax",%progbits
	.align	1
	.global	protocol_em4100_render_data
	.syntax unified
	.thumb
	.thumb_func
	.type	protocol_em4100_render_data, %function
protocol_em4100_render_data:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, lr}
	mov	r4, r0
	mov	r0, r1
	ldr	r1, [r4, #1]	@ unaligned
	ldrb	r2, [r4, #2]	@ zero_extendqisi2
	ldrh	r3, [r4, #3]	@ unaligned
	sub	sp, sp, #20
	rev	r1, r1
	str	r1, [sp, #8]
	ldrb	r5, [r4, #3]	@ zero_extendqisi2
	lsls	r1, r2, #16
	orr	r1, r1, r5, lsl #8
	ldrb	r5, [r4, #4]	@ zero_extendqisi2
	orrs	r1, r1, r5
	str	r1, [sp, #4]
	ldrb	r1, [r4, #27]	@ zero_extendqisi2
	str	r1, [sp]
	rev16	r3, r3
	ldr	r1, .L13
	uxth	r3, r3
	bl	furi_string_printf
	add	sp, sp, #20
	@ sp needed
	pop	{r4, r5, pc}
.L14:
	.align	2
.L13:
	.word	.LC0
	.size	protocol_em4100_render_data, .-protocol_em4100_render_data
	.section	.text.em4100_decode.constprop.0,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	em4100_decode.constprop.0, %function
em4100_decode.constprop.0:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	movs	r2, #0
	push	{r4, r5, r6, r7, r8, lr}
	ldrd	r3, r6, [r0]
	str	r2, [r1]	@ unaligned
	strb	r2, [r1, #4]
	movs	r2, #9
.L16:
	adds	r3, r3, r3
	add	r2, r2, #-1
	adcs	r6, r6, r6
	ands	r2, r2, #255
	bne	.L16
	mov	r5, r2
	mov	r0, r2
.L17:
	movs	r4, #0
	mov	r7, r6
	mov	ip, r4
.L19:
	adds	r8, r3, r3
	adc	lr, r7, r7
	cmp	ip, #4
	mov	r3, r8
	mov	r6, lr
	beq	.L18
	lsls	r4, r4, #1
	orr	r4, r4, r7, lsr #31
	uxtb	r4, r4
	add	ip, ip, #1
	mov	r7, lr
	b	.L19
.L18:
	lsls	r0, r0, #4
	uxtb	r0, r0
	orrs	r0, r0, r4
	lsls	r4, r5, #31
	bpl	.L20
	ldrb	r4, [r1, r2]	@ zero_extendqisi2
	orrs	r0, r0, r4
	strb	r0, [r1, r2]
	adds	r2, r2, #1
	uxtb	r2, r2
	movs	r0, #0
.L20:
	adds	r5, r5, #1
	uxtb	r5, r5
	cmp	r5, #10
	bne	.L17
	pop	{r4, r5, r6, r7, r8, pc}
	.size	em4100_decode.constprop.0, .-em4100_decode.constprop.0
	.section	.text.protocol_em4100_encoder_start,"ax",%progbits
	.align	1
	.global	protocol_em4100_encoder_start
	.syntax unified
	.thumb
	.thumb_func
	.type	protocol_em4100_encoder_start, %function
protocol_em4100_encoder_start:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, lr}
	movw	r3, #511
	subs	r4, r0, #1
	adds	r5, r0, #4
	movs	r2, #0
.L30:
	ldrb	r7, [r4, #1]!	@ zero_extendqisi2
	movs	r1, #7
	movs	r6, #0
.L28:
	asr	ip, r7, r1
	adds	r3, r3, r3
	and	ip, ip, #1
	add	r1, r1, #-1
	add	r6, r6, ip
	adcs	r2, r2, r2
	cmp	r1, #3
	uxtb	r6, r6
	orr	r3, r3, ip
	bne	.L28
	adds	r3, r3, r3
	and	r6, r6, #1
	orr	r3, r3, r6
	adcs	r2, r2, r2
	movs	r6, #0
.L29:
	asr	ip, r7, r1
	adds	r3, r3, r3
	and	ip, ip, #1
	add	r6, r6, ip
	adcs	r2, r2, r2
	subs	r1, r1, #1
	uxtb	r6, r6
	orr	r3, r3, ip
	bcs	.L29
	adds	r3, r3, r3
	adcs	r2, r2, r2
	and	r6, r6, #1
	cmp	r5, r4
	orr	r3, r3, r6
	bne	.L30
	movs	r6, #4
.L31:
	movs	r5, #4
	movs	r1, #0
.L32:
	rsb	ip, r5, #32
	sub	r7, r5, #32
	lsr	r4, r3, r5
	lsl	ip, r2, ip
	orr	r4, r4, ip
	lsr	r7, r2, r7
	orrs	r4, r4, r7
	and	r4, r4, #1
	adds	r5, r5, #5
	add	r1, r1, r4
	cmp	r5, #54
	uxtb	r1, r1
	bne	.L32
	adds	r3, r3, r3
	add	r6, r6, #-1
	adcs	r2, r2, r2
	and	r1, r1, #1
	ands	r6, r6, #255
	orr	r3, r3, r1
	bne	.L31
	adds	r3, r3, r3
	adcs	r2, r2, r2
	strd	r3, r2, [r0, #8]
	mov	r3, #256
	strh	r3, [r0, #24]	@ movhi
	movs	r0, #1
	pop	{r4, r5, r6, r7, pc}
	.size	protocol_em4100_encoder_start, .-protocol_em4100_encoder_start
	.section	.text.protocol_em4100_get_time_divisor,"ax",%progbits
	.align	1
	.global	protocol_em4100_get_time_divisor
	.syntax unified
	.thumb
	.thumb_func
	.type	protocol_em4100_get_time_divisor, %function
protocol_em4100_get_time_divisor:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	ldrb	r3, [r0, #27]	@ zero_extendqisi2
	cmp	r3, #16
	beq	.L40
	cmp	r3, #32
	ite	eq
	moveq	r0, #2
	movne	r0, #1
	bx	lr
.L40:
	movs	r0, #4
	bx	lr
	.size	protocol_em4100_get_time_divisor, .-protocol_em4100_get_time_divisor
	.section	.text.protocol_em4100_get_t5577_bitrate,"ax",%progbits
	.align	1
	.global	protocol_em4100_get_t5577_bitrate
	.syntax unified
	.thumb
	.thumb_func
	.type	protocol_em4100_get_t5577_bitrate, %function
protocol_em4100_get_t5577_bitrate:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	ldrb	r3, [r0, #27]	@ zero_extendqisi2
	cmp	r3, #16
	beq	.L44
	cmp	r3, #32
	ite	eq
	moveq	r0, #524288
	movne	r0, #1310720
	bx	lr
.L44:
	mov	r0, #262144
	bx	lr
	.size	protocol_em4100_get_t5577_bitrate, .-protocol_em4100_get_t5577_bitrate
	.section	.text.protocol_em4100_get_em4305_bitrate,"ax",%progbits
	.align	1
	.global	protocol_em4100_get_em4305_bitrate
	.syntax unified
	.thumb
	.thumb_func
	.type	protocol_em4100_get_em4305_bitrate, %function
protocol_em4100_get_em4305_bitrate:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	ldrb	r3, [r0, #27]	@ zero_extendqisi2
	cmp	r3, #16
	beq	.L48
	cmp	r3, #32
	ite	eq
	moveq	r0, #15
	movne	r0, #31
	bx	lr
.L48:
	movs	r0, #7
	bx	lr
	.size	protocol_em4100_get_em4305_bitrate, .-protocol_em4100_get_em4305_bitrate
	.section	.text.protocol_em4100_write_data,"ax",%progbits
	.align	1
	.global	protocol_em4100_write_data
	.syntax unified
	.thumb
	.thumb_func
	.type	protocol_em4100_write_data, %function
protocol_em4100_write_data:
	@ args = 0, pretend = 0, frame = 8
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r4, r5, r6, lr}
	mov	r4, r0
	mov	r5, r1
	bl	protocol_em4100_encoder_start
	mov	r1, r4
	add	r0, r4, #8
	bl	em4100_decode.constprop.0
	mov	r0, r4
	bl	protocol_em4100_encoder_start
	ldr	r3, [r4, #8]
	ldr	r2, [r4, #12]
	rev	r3, r3
	rev	r2, r2
	mov	r0, r4
	strd	r2, r3, [sp]
	bl	protocol_em4100_get_t5577_bitrate
	mov	r6, r0
	mov	r0, r4
	bl	protocol_em4100_get_em4305_bitrate
	orr	r1, r6, #32768
	orr	r2, r0, #98304
	mov	r3, sp
	orr	r2, r2, #64
	orr	r1, r1, #64
	mov	r0, r5
	bl	lfrfid_protocol_write
	add	sp, sp, #8
	@ sp needed
	pop	{r4, r5, r6, pc}
	.size	protocol_em4100_write_data, .-protocol_em4100_write_data
	.section	.text.protocol_em4100_get_short_time_low,"ax",%progbits
	.align	1
	.global	protocol_em4100_get_short_time_low
	.syntax unified
	.thumb
	.thumb_func
	.type	protocol_em4100_get_short_time_low, %function
protocol_em4100_get_short_time_low:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, lr}
	bl	protocol_em4100_get_time_divisor
	mov	r3, #256
	mvn	r2, #99
	udiv	r3, r3, r0
	sdiv	r2, r2, r0
	adds	r0, r3, r2
	uxth	r0, r0
	pop	{r3, pc}
	.size	protocol_em4100_get_short_time_low, .-protocol_em4100_get_short_time_low
	.section	.text.protocol_em4100_get_short_time_high,"ax",%progbits
	.align	1
	.global	protocol_em4100_get_short_time_high
	.syntax unified
	.thumb
	.thumb_func
	.type	protocol_em4100_get_short_time_high, %function
protocol_em4100_get_short_time_high:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, lr}
	bl	protocol_em4100_get_time_divisor
	movs	r3, #100
	mov	r2, #256
	udiv	r2, r2, r0
	udiv	r0, r3, r0
	add	r0, r0, r2
	pop	{r3, pc}
	.size	protocol_em4100_get_short_time_high, .-protocol_em4100_get_short_time_high
	.section	.text.protocol_em4100_get_long_time_low,"ax",%progbits
	.align	1
	.global	protocol_em4100_get_long_time_low
	.syntax unified
	.thumb
	.thumb_func
	.type	protocol_em4100_get_long_time_low, %function
protocol_em4100_get_long_time_low:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, lr}
	bl	protocol_em4100_get_time_divisor
	mov	r3, #512
	mvn	r2, #99
	udiv	r3, r3, r0
	sdiv	r2, r2, r0
	adds	r0, r3, r2
	uxth	r0, r0
	pop	{r3, pc}
	.size	protocol_em4100_get_long_time_low, .-protocol_em4100_get_long_time_low
	.section	.text.protocol_em4100_get_long_time_high,"ax",%progbits
	.align	1
	.global	protocol_em4100_get_long_time_high
	.syntax unified
	.thumb
	.thumb_func
	.type	protocol_em4100_get_long_time_high, %function
protocol_em4100_get_long_time_high:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, lr}
	bl	protocol_em4100_get_time_divisor
	movs	r3, #100
	mov	r2, #512
	udiv	r2, r2, r0
	udiv	r0, r3, r0
	add	r0, r0, r2
	pop	{r3, pc}
	.size	protocol_em4100_get_long_time_high, .-protocol_em4100_get_long_time_high
@ bool protocol_em4100_decoder_feed(ProtocolEM4100* proto, bool level, uint32_t duration)
@
@ Three decoders use this for every pulse: for 64, 32 and 16 clocks per bit. In C the
@ limits are divided by 1, 2 or 4. All of them can be divided by 4, so it is the same
@ to multiply the duration and compare with the limits for 64 clocks:
@ short is 157 to 355 us, long is 413 to 611 us.
@ manchester_advance, em4100_can_be_decoded and em4100_decode are part of this version.
@
@ ProtocolEM4100: 0 data[5], 8 encoded_data, 16 encoded_epilogue, 26 decoder_manchester_state,
@ 27 clock_per_bit
	.section	.text.protocol_em4100_decoder_feed,"ax",%progbits
	.align	3
	.global	protocol_em4100_decoder_feed
	.syntax unified
	.thumb
	.thumb_func
	.type	protocol_em4100_decoder_feed, %function
protocol_em4100_decoder_feed:
	ldrb	r3, [r0, #27]
	cmp	r2, #612		@ too long for all three, so the shifts can't overflow
	bhs	.Lem_no
	cmp	r3, #32
	it	eq
	lsleq	r2, r2, #1
	cmp	r3, #16
	it	eq
	lsleq	r2, r2, #2
	eor	r1, r1, #1
	sub	r3, r2, #157
	lsls	r1, r1, #1		@ event: short low 0, short high 2, long + 4
	cmp	r3, #355 - 157
	bls	1f
	subw	r3, r2, #413
	cmp	r3, #611 - 413
	bhi	.Lem_no
	adds	r1, r1, #4

1:	ldrb	r3, [r0, #26]		@ same as manchester_advance
	movw	r12, #0x9101
	movt	r12, #0xFB9B
	add	r1, r1, r3, lsl #3
	lsr	r1, r12, r1
	and	r1, r1, #3
	cmp	r1, r3
	it	eq
	moveq	r1, #1
	strb	r1, [r0, #26]
	beq	.Lem_no
	subs	r1, r1, #1		@ Mid1 = 0: bit 1, Mid0 = 1: bit 0, others: no bit
	cmp	r1, #1
	bhi	.Lem_no

	push	{r4, r5}
	eor	r1, r1, #1
	ldrd	r4, r5, [r0, #8]	@ encoded_data
	ldrd	r2, r3, [r0, #16]	@ encoded_epilogue
	adds	r4, r4, r4
	adc	r5, r5, r5
	orr	r4, r4, r3, lsr #31
	adds	r2, r2, r2
	adc	r3, r3, r3
	orr	r2, r2, r1
	strd	r4, r5, [r0, #8]
	strd	r2, r3, [r0, #16]
	asrs	r1, r3, #23		@ both must start with nine 1 bits
	adds	r1, r1, #1
	bne	2f
	asrs	r1, r5, #23
	adds	r1, r1, #1
	bne	2f
	lsls	r1, r4, #31		@ stop bit is 0
	beq	3f
2:	pop	{r4, r5}
.Lem_no:
	movs	r0, #0
	bx	lr

	@ 11 groups of 5 bits from the lowest bit on: a row of 4 column parities and the
	@ stop bit, then 10 rows of 4 data bits and their parity
	@ r1 group     r2 bit n = parity of n     r3 all groups xor     r12 rows left
3:	movw	r2, #0x6996
	movt	r2, #0x9669
	and	r3, r4, #31
	mov	r12, #10
4:	lsrs	r4, r4, #5
	orr	r4, r4, r5, lsl #27
	lsrs	r5, r5, #5
	and	r1, r4, #31
	eors	r3, r3, r1
	lsr	r1, r2, r1
	lsls	r1, r1, #31
	bmi	2b
	subs	r12, r12, #1
	bne	4b
	tst	r3, #0x1E
	bne	2b

	ldrd	r4, r5, [r0, #8]	@ two rows are one byte, the last byte is lowest
	mov	r12, #4
5:	ubfx	r1, r4, #6, #4
	ubfx	r2, r4, #11, #4
	orr	r1, r1, r2, lsl #4
	strb	r1, [r0, r12]
	lsrs	r4, r4, #10
	orr	r4, r4, r5, lsl #22
	lsrs	r5, r5, #10
	subs	r12, r12, #1
	bpl	5b
	pop	{r4, r5}
	movs	r0, #1
	bx	lr
	.size	protocol_em4100_decoder_feed, .-protocol_em4100_decoder_feed
	.global	protocol_em4100_16
	.section	.rodata.str1.1,"aMS",%progbits,1
.LC1:
	.ascii	"EM4100/16\000"
.LC2:
	.ascii	"EM-Micro\000"
	.section	.rodata.protocol_em4100_16,"a"
	.align	2
	.type	protocol_em4100_16, %object
	.size	protocol_em4100_16, 64
protocol_em4100_16:
	.word	5
	.word	.LC1
	.word	.LC2
	.word	3
	.byte	3
	.space	3
	.word	protocol_em4100_16_alloc
	.word	protocol_em4100_free
	.word	protocol_em4100_get_data
	.word	protocol_em4100_decoder_start
	.word	protocol_em4100_decoder_feed
	.word	protocol_em4100_encoder_start
	.word	protocol_em4100_encoder_yield
	.space	4
	.word	protocol_em4100_render_data
	.word	protocol_em4100_render_data
	.word	protocol_em4100_write_data
	.global	protocol_em4100_32
	.section	.rodata.str1.1
.LC3:
	.ascii	"EM4100/32\000"
	.section	.rodata.protocol_em4100_32,"a"
	.align	2
	.type	protocol_em4100_32, %object
	.size	protocol_em4100_32, 64
protocol_em4100_32:
	.word	5
	.word	.LC3
	.word	.LC2
	.word	3
	.byte	3
	.space	3
	.word	protocol_em4100_32_alloc
	.word	protocol_em4100_free
	.word	protocol_em4100_get_data
	.word	protocol_em4100_decoder_start
	.word	protocol_em4100_decoder_feed
	.word	protocol_em4100_encoder_start
	.word	protocol_em4100_encoder_yield
	.space	4
	.word	protocol_em4100_render_data
	.word	protocol_em4100_render_data
	.word	protocol_em4100_write_data
	.global	protocol_em4100
	.section	.rodata.str1.1
.LC4:
	.ascii	"EM4100\000"
	.section	.rodata.protocol_em4100,"a"
	.align	2
	.type	protocol_em4100, %object
	.size	protocol_em4100, 64
protocol_em4100:
	.word	5
	.word	.LC4
	.word	.LC2
	.word	3
	.byte	3
	.space	3
	.word	protocol_em4100_alloc
	.word	protocol_em4100_free
	.word	protocol_em4100_get_data
	.word	protocol_em4100_decoder_start
	.word	protocol_em4100_decoder_feed
	.word	protocol_em4100_encoder_start
	.word	protocol_em4100_encoder_yield
	.space	4
	.word	protocol_em4100_render_data
	.word	protocol_em4100_render_data
	.word	protocol_em4100_write_data
