@ Main firmware build of lib/lfrfid/protocols/protocol_em4100.c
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
	.file	"protocol_em4100.c"
	.text
	.section	.text.protocol_em4100_get_data,"ax",%progbits
	.align	1
	.global	protocol_em4100_get_data
	.syntax unified
	.thumb
	.thumb_func
	.type	protocol_em4100_get_data, %function
protocol_em4100_get_data:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	bx	lr
	.size	protocol_em4100_get_data, .-protocol_em4100_get_data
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
	.section	.text.protocol_em4100_free,"ax",%progbits
	.align	1
	.global	protocol_em4100_free
	.syntax unified
	.thumb
	.thumb_func
	.type	protocol_em4100_free, %function
protocol_em4100_free:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	b	free
	.size	protocol_em4100_free, .-protocol_em4100_free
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
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, r6, r7, lr}
	mov	r5, r0
	mov	r4, r1
	bl	protocol_em4100_encoder_start
	mov	r1, r5
	add	r0, r5, #8
	bl	em4100_decode.constprop.0
	mov	r0, r5
	bl	protocol_em4100_encoder_start
	ldrb	r3, [r4]	@ zero_extendqisi2
	cbnz	r3, .L51
	mov	r0, r5
	bl	protocol_em4100_get_t5577_bitrate
	ldrd	r3, r2, [r5, #8]
	orr	r0, r0, #32768
	strd	r2, r3, [r4, #8]
	orr	r0, r0, #64
	movs	r3, #3
	str	r0, [r4, #4]
	str	r3, [r4, #36]
.L52:
	movs	r0, #1
.L53:
	pop	{r3, r4, r5, r6, r7, pc}
.L51:
	cmp	r3, #1
	bne	.L55
	mov	r0, r5
	bl	protocol_em4100_get_em4305_bitrate
	ldrd	ip, r7, [r5, #8]
	orr	r0, r0, #98304
	orr	r0, r0, #64
	movs	r2, #0
	str	r0, [r4, #20]
	mov	r3, r2
	mov	r0, r2
.L54:
	rsb	r6, r2, #32
	sub	r5, r2, #32
	lsr	r1, ip, r2
	lsl	r6, r7, r6
	orrs	r1, r1, r6
	lsr	r5, r7, r5
	adds	r3, r3, r3
	orr	r1, r1, r5
	add	r2, r2, #1
	adcs	r0, r0, r0
	and	r1, r1, #1
	cmp	r2, #64
	orr	r3, r3, r1
	bne	.L54
	strd	r3, r0, [r4, #24]
	movs	r3, #112
	strh	r3, [r4, #68]	@ movhi
	b	.L52
.L55:
	movs	r0, #0
	b	.L53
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
	mvn	r2, #99
	mov	r3, #256
	sdiv	r2, r2, r0
	udiv	r3, r3, r0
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
	mov	r2, #256
	movs	r3, #100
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
	mvn	r2, #99
	mov	r3, #512
	sdiv	r2, r2, r0
	udiv	r3, r3, r0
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
	mov	r2, #512
	movs	r3, #100
	udiv	r2, r2, r0
	udiv	r0, r3, r0
	add	r0, r0, r2
	pop	{r3, pc}
	.size	protocol_em4100_get_long_time_high, .-protocol_em4100_get_long_time_high
	.section	.text.protocol_em4100_decoder_feed,"ax",%progbits
	.align	1
	.global	protocol_em4100_decoder_feed
	.syntax unified
	.thumb
	.thumb_func
	.type	protocol_em4100_decoder_feed, %function
protocol_em4100_decoder_feed:
	@ args = 0, pretend = 0, frame = 8
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r4, r5, r6, r7, r8, lr}
	mov	r5, r2
	mov	r4, r0
	bl	protocol_em4100_get_short_time_low
	cmp	r0, r5
	bcs	.L62
	mov	r0, r4
	bl	protocol_em4100_get_short_time_high
	cmp	r0, r5
	bls	.L62
	eor	r1, r1, #1
	lsls	r1, r1, #1
	uxtb	r1, r1
.L63:
	ldrb	r0, [r4, #26]	@ zero_extendqisi2
	add	r3, sp, #7
	add	r2, r4, #26
	bl	manchester_advance
	mov	r5, r0
	cbnz	r0, .L65
.L74:
	movs	r5, #0
.L79:
	mov	r0, r5
	add	sp, sp, #8
	@ sp needed
	pop	{r4, r5, r6, r7, r8, pc}
.L62:
	mov	r0, r4
	bl	protocol_em4100_get_long_time_low
	cmp	r0, r5
	bcs	.L74
	mov	r0, r4
	bl	protocol_em4100_get_long_time_high
	cmp	r0, r5
	bls	.L74
	cmp	r1, #0
	ite	ne
	movne	r1, #4
	moveq	r1, #6
	b	.L63
.L65:
	ldrd	r1, r0, [r4, #8]
	ldrd	r2, r3, [r4, #16]
	adds	r1, r1, r1
	ldrb	r6, [sp, #7]	@ zero_extendqisi2
	adcs	r0, r0, r0
	adds	r2, r2, r2
	orr	r1, r1, r3, lsr #31
	orr	r2, r2, r6
	adcs	r3, r3, r3
	strd	r2, r3, [r4, #16]
	lsrs	r3, r3, #23
	lsls	r3, r3, #23
	cmn	r3, #8388608
	strd	r1, r0, [r4, #8]
	bne	.L74
	lsrs	r2, r0, #23
	and	r6, r1, #1
	lsls	r2, r2, #23
	cmp	r2, r3
	it	eq
	cmpeq	r6, #0
	bne	.L74
	movs	r6, #50
.L68:
	mov	r2, r6
	movs	r7, #0
	add	r8, r6, #5
.L69:
	rsb	lr, r2, #32
	sub	ip, r2, #32
	lsr	r3, r1, r2
	lsl	lr, r0, lr
	orr	r3, r3, lr
	lsr	ip, r0, ip
	orr	r3, r3, ip
	and	r3, r3, #1
	adds	r2, r2, #1
	add	r7, r7, r3
	cmp	r8, r2
	uxtb	r7, r7
	bne	.L69
	lsls	r2, r7, #31
	bmi	.L74
	subs	r6, r6, #5
	bne	.L68
	movs	r6, #4
.L70:
	mov	r2, r6
	movs	r7, #0
	add	r8, r6, #55
.L71:
	rsb	lr, r2, #32
	sub	ip, r2, #32
	lsr	r3, r1, r2
	lsl	lr, r0, lr
	orr	r3, r3, lr
	lsr	ip, r0, ip
	orr	r3, r3, ip
	and	r3, r3, #1
	adds	r2, r2, #5
	add	r7, r7, r3
	cmp	r8, r2
	uxtb	r7, r7
	bne	.L71
	lsls	r3, r7, #31
	bmi	.L74
	subs	r6, r6, #1
	bne	.L70
	mov	r1, r4
	add	r0, r4, #8
	bl	em4100_decode.constprop.0
	b	.L79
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
