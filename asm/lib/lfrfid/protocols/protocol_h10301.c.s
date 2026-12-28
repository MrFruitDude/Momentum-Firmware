@ Main firmware build of lib/lfrfid/protocols/protocol_h10301.c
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
	.file	"protocol_h10301.c"
	.text
	.section	.text.protocol_h10301_get_data,"ax",%progbits
	.align	1
	.global	protocol_h10301_get_data
	.syntax unified
	.thumb
	.thumb_func
	.type	protocol_h10301_get_data, %function
protocol_h10301_get_data:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	adds	r0, r0, #28
	bx	lr
	.size	protocol_h10301_get_data, .-protocol_h10301_get_data
	.section	.text.protocol_h10301_decode,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	protocol_h10301_decode, %function
protocol_h10301_decode:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, lr}
	ldr	r5, [r0, #4]
	movs	r2, #18
	movs	r3, #0
.L6:
	lsr	r4, r5, r2
	and	r4, r4, #3
	cmp	r4, #1
	beq	.L3
	cmp	r4, #2
	beq	.L4
.L5:
	subs	r2, r2, #2
	adds	r4, r2, #2
	bne	.L6
	ldr	r4, [r0, #8]
	movs	r2, #30
.L10:
	lsr	r0, r4, r2
	and	r0, r0, #3
	cmp	r0, #1
	beq	.L7
	cmp	r0, #2
	beq	.L8
.L9:
	subs	r2, r2, #2
	adds	r0, r2, #2
	bne	.L10
	lsrs	r2, r3, #17
	strb	r2, [r1]
	lsrs	r2, r3, #9
	lsrs	r3, r3, #1
	strb	r2, [r1, #1]
	strb	r3, [r1, #2]
	pop	{r4, r5, pc}
.L3:
	lsls	r3, r3, #1
	b	.L5
.L4:
	lsls	r3, r3, #1
	orr	r3, r3, #1
	b	.L5
.L7:
	lsls	r3, r3, #1
	b	.L9
.L8:
	lsls	r3, r3, #1
	orr	r3, r3, #1
	b	.L9
	.size	protocol_h10301_decode, .-protocol_h10301_decode
	.section	.text.protocol_h10301_alloc,"ax",%progbits
	.align	1
	.global	protocol_h10301_alloc
	.syntax unified
	.thumb
	.thumb_func
	.type	protocol_h10301_alloc, %function
protocol_h10301_alloc:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	movs	r0, #32
	bl	malloc
	movs	r3, #5
	mov	r4, r0
	movs	r2, #100
	movs	r1, #6
	movs	r0, #44
	bl	fsk_demod_alloc
	movs	r2, #50
	str	r0, [r4]
	movs	r1, #10
	movs	r0, #8
	bl	fsk_osc_alloc
	str	r0, [r4, #4]
	mov	r0, r4
	pop	{r4, pc}
	.size	protocol_h10301_alloc, .-protocol_h10301_alloc
	.section	.text.protocol_h10301_free,"ax",%progbits
	.align	1
	.global	protocol_h10301_free
	.syntax unified
	.thumb
	.thumb_func
	.type	protocol_h10301_free, %function
protocol_h10301_free:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	mov	r4, r0
	ldr	r0, [r0]
	bl	fsk_demod_free
	ldr	r0, [r4, #4]
	bl	fsk_osc_free
	mov	r0, r4
	pop	{r4, lr}
	b	free
	.size	protocol_h10301_free, .-protocol_h10301_free
	.section	.text.protocol_h10301_decoder_start,"ax",%progbits
	.align	1
	.global	protocol_h10301_decoder_start
	.syntax unified
	.thumb
	.thumb_func
	.type	protocol_h10301_decoder_start, %function
protocol_h10301_decoder_start:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	movs	r3, #0
	str	r3, [r0, #16]	@ unaligned
	str	r3, [r0, #20]	@ unaligned
	str	r3, [r0, #24]	@ unaligned
	bx	lr
	.size	protocol_h10301_decoder_start, .-protocol_h10301_decoder_start
	.section	.text.protocol_h10301_decoder_feed,"ax",%progbits
	.align	1
	.global	protocol_h10301_decoder_feed
	.syntax unified
	.thumb
	.thumb_func
	.type	protocol_h10301_decoder_feed, %function
protocol_h10301_decoder_feed:
	@ args = 0, pretend = 0, frame = 8
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, r8, r9, r10, fp, lr}
	sub	sp, sp, #20
	add	r3, sp, #12
	str	r3, [sp]
	mov	r4, r0
	add	r3, sp, #11
	ldr	r0, [r0]
	bl	fsk_demod_feed
	ldr	ip, [sp, #12]
	cmp	ip, #0
	beq	.L17
	ldrd	r1, r0, [r4, #16]
	ldr	r5, [r4, #24]
	ldrb	lr, [sp, #11]	@ zero_extendqisi2
	ldr	r9, .L50
	ldr	r10, .L50+4
	movs	r7, #0
	movw	r8, #5462
.L32:
	lsrs	r3, r0, #31
	orr	r1, r3, r1, lsl #1
	lsrs	r3, r5, #31
	orr	r0, r3, r0, lsl #1
	lsrs	r3, r1, #24
	cmp	r3, #29
	orr	r5, lr, r5, lsl #1
	bne	.L18
	ubfx	r3, r1, #10, #14
	cmp	r3, r8
	bne	.L18
	and	r3, r9, r1, lsl #12
	orr	r3, r3, r0, lsr #20
	cmp	r3, r10
	bne	.L18
	movs	r2, #18
	movs	r3, #0
.L22:
	lsr	r6, r0, r2
	and	r6, r6, #3
	cmp	r6, #1
	beq	.L19
	cmp	r6, #2
	beq	.L20
.L18:
	adds	r7, r7, #1
	cmp	ip, r7
	bne	.L32
	strd	r0, r5, [r4, #20]
	str	r1, [r4, #16]
.L17:
	movs	r0, #0
	b	.L31
.L19:
	lsls	r3, r3, #1
.L21:
	subs	r2, r2, #2
	adds	r6, r2, #2
	bne	.L22
	movs	r2, #30
.L26:
	lsr	r6, r5, r2
	and	r6, r6, #3
	cmp	r6, #1
	beq	.L23
	cmp	r6, #2
	bne	.L18
	lsls	r3, r3, #1
	orr	r3, r3, #1
	b	.L25
.L20:
	lsls	r3, r3, #1
	orr	r3, r3, #1
	b	.L21
.L23:
	lsls	r3, r3, #1
.L25:
	subs	r2, r2, #2
	adds	r6, r2, #2
	bne	.L26
	movs	r2, #0
	mov	r6, r2
.L28:
	lsr	fp, r3, r2
	tst	fp, #1
	it	ne
	addne	r6, r6, #1
	add	r2, r2, #1
	it	ne
	uxtbne	r6, r6
	cmp	r2, #13
	bne	.L28
	lsls	r6, r6, #31
	bpl	.L18
	movs	r6, #0
.L30:
	lsr	fp, r3, r2
	tst	fp, #1
	it	ne
	addne	r6, r6, #1
	add	r2, r2, #1
	it	ne
	uxtbne	r6, r6
	cmp	r2, #26
	bne	.L30
	lsls	r3, r6, #31
	bmi	.L18
	strd	r0, r5, [r4, #20]
	str	r1, [r4, #16]
	add	r0, r4, #16
	add	r1, r4, #28
	bl	protocol_h10301_decode
	movs	r0, #1
.L31:
	add	sp, sp, #20
	@ sp needed
	pop	{r4, r5, r6, r7, r8, r9, r10, fp, pc}
.L51:
	.align	2
.L50:
	.word	4190208
	.word	1398102
	.size	protocol_h10301_decoder_feed, .-protocol_h10301_decoder_feed
	.section	.text.protocol_h10301_encoder_yield,"ax",%progbits
	.align	1
	.global	protocol_h10301_encoder_yield
	.syntax unified
	.thumb
	.thumb_func
	.type	protocol_h10301_encoder_yield, %function
protocol_h10301_encoder_yield:
	@ args = 0, pretend = 0, frame = 8
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r2, r4, r5, lr}
	ldr	r5, [r0, #12]
	movs	r3, #0
	mov	r4, r0
	str	r3, [sp, #4]
	cbnz	r5, .L58
	ldrb	r3, [r0, #8]	@ zero_extendqisi2
	lsrs	r2, r3, #5
	adds	r2, r2, #4
	mvns	r3, r3
	ldr	r1, [r0, r2, lsl #2]
	ldr	r0, [r0, #4]
	and	r3, r3, #31
	lsrs	r1, r1, r3
	add	r2, sp, #4
	and	r1, r1, #1
	bl	fsk_osc_next
	cbz	r0, .L55
	ldrb	r3, [r4, #8]	@ zero_extendqisi2
	adds	r3, r3, #1
	uxtb	r3, r3
	cmp	r3, #95
	ite	ls
	strbls	r3, [r4, #8]
	strbhi	r5, [r4, #8]
.L55:
	ldr	r5, [sp, #4]
	lsrs	r5, r5, #1
	mov	r3, r5
	movs	r0, #2
.L53:
	bic	r5, r5, #-1073741824
	orr	r0, r5, r0, lsl #30
	str	r3, [r4, #12]
	add	sp, sp, #12
	@ sp needed
	pop	{r4, r5, pc}
.L58:
	movs	r0, #1
	b	.L53
	.size	protocol_h10301_encoder_yield, .-protocol_h10301_encoder_yield
	.section	.rodata.protocol_h10301_render_data.str1.1,"aMS",%progbits,1
.LC0:
	.ascii	"FC: %hhu\012Card: %hu\000"
	.section	.text.protocol_h10301_render_data,"ax",%progbits
	.align	1
	.global	protocol_h10301_render_data
	.syntax unified
	.thumb
	.thumb_func
	.type	protocol_h10301_render_data, %function
protocol_h10301_render_data:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	mov	r2, r0
	mov	r0, r1
	ldrh	r3, [r2, #29]	@ unaligned
	ldr	r1, .L60
	ldrb	r2, [r2, #28]	@ zero_extendqisi2
	rev16	r3, r3
	uxth	r3, r3
	b	furi_string_printf
.L61:
	.align	2
.L60:
	.word	.LC0
	.size	protocol_h10301_render_data, .-protocol_h10301_render_data
	.section	.text.protocol_h10301_write_raw_bit,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	protocol_h10301_write_raw_bit, %function
protocol_h10301_write_raw_bit:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, lr}
	lsrs	r5, r1, #5
	mvns	r1, r1
	and	r1, r1, #31
	movs	r4, #1
	ldr	r3, [r2, r5, lsl #2]
	lsl	r1, r4, r1
	cbz	r0, .L63
	orrs	r3, r3, r1
.L64:
	str	r3, [r2, r5, lsl #2]
	pop	{r4, r5, pc}
.L63:
	bic	r3, r3, r1
	b	.L64
	.size	protocol_h10301_write_raw_bit, .-protocol_h10301_write_raw_bit
	.section	.text.protocol_h10301_write_bit,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	protocol_h10301_write_bit, %function
protocol_h10301_write_bit:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, lr}
	mov	r4, r1
	bl	protocol_h10301_write_raw_bit
	adds	r1, r4, #1
	uxtb	r1, r1
	pop	{r3, r4, r5, lr}
	eor	r0, r0, #1
	b	protocol_h10301_write_raw_bit
	.size	protocol_h10301_write_bit, .-protocol_h10301_write_bit
	.section	.text.protocol_h10301_encode,"ax",%progbits
	.align	1
	.global	protocol_h10301_encode
	.syntax unified
	.thumb
	.thumb_func
	.type	protocol_h10301_encode, %function
protocol_h10301_encode:
	@ args = 0, pretend = 0, frame = 16
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r2, r3, r4, r5, r6, r7, r8, lr}
	ldrb	r4, [r0, #1]	@ zero_extendqisi2
	ldrb	r3, [r0]	@ zero_extendqisi2
	movs	r5, #0
	lsls	r4, r4, #8
	orr	r4, r4, r3, lsl #16
	strd	r5, r5, [sp, #8]
	ldrb	r3, [r0, #2]	@ zero_extendqisi2
	mov	r6, r1
	orrs	r4, r4, r3
	movs	r3, #12
.L68:
	lsr	r2, r4, r3
	lsls	r2, r2, #31
	it	mi
	addmi	r5, r5, #1
	add	r3, r3, #1
	it	mi
	uxtbmi	r5, r5
	cmp	r3, #24
	bne	.L68
	movs	r7, #0
	mov	r8, #1
.L70:
	lsr	r3, r4, r7
	lsls	r3, r3, #31
	it	mi
	addmi	r8, r8, #1
	add	r7, r7, #1
	it	mi
	uxtbmi	r8, r8
	cmp	r7, #12
	bne	.L70
	mov	r3, #486539264
	add	r2, sp, #4
	movs	r1, #8
	movs	r0, #0
	str	r3, [sp, #4]
	bl	protocol_h10301_write_bit
	movs	r1, #10
	movs	r0, #0
	bl	protocol_h10301_write_bit
	mov	r1, r7
	movs	r0, #0
	bl	protocol_h10301_write_bit
	movs	r1, #14
	movs	r0, #0
	bl	protocol_h10301_write_bit
	movs	r1, #16
	movs	r0, #0
	bl	protocol_h10301_write_bit
	movs	r1, #18
	movs	r0, #0
	bl	protocol_h10301_write_bit
	movs	r1, #20
	movs	r0, #1
	bl	protocol_h10301_write_bit
	movs	r1, #22
	movs	r0, #0
	bl	protocol_h10301_write_bit
	movs	r1, #24
	movs	r0, #0
	bl	protocol_h10301_write_bit
	movs	r1, #26
	movs	r0, #0
	bl	protocol_h10301_write_bit
	movs	r1, #28
	movs	r0, #0
	bl	protocol_h10301_write_bit
	movs	r1, #30
	movs	r0, #0
	bl	protocol_h10301_write_bit
	movs	r1, #32
	movs	r0, #0
	bl	protocol_h10301_write_bit
	movs	r1, #34
	movs	r0, #0
	bl	protocol_h10301_write_bit
	movs	r1, #36
	movs	r0, #0
	bl	protocol_h10301_write_bit
	movs	r1, #38
	movs	r0, #0
	bl	protocol_h10301_write_bit
	movs	r1, #40
	movs	r0, #0
	bl	protocol_h10301_write_bit
	movs	r1, #42
	movs	r0, #1
	bl	protocol_h10301_write_bit
	and	r0, r5, #1
	movs	r1, #44
	bl	protocol_h10301_write_bit
	movs	r5, #23
.L71:
	rsb	r1, r5, r5, lsl #7
	lsls	r1, r1, #1
	lsr	r0, r4, r5
	adds	r1, r1, #92
	add	r2, sp, #4
	and	r1, r1, #254
	and	r0, r0, #1
	bl	protocol_h10301_write_bit
	subs	r5, r5, #1
	bcs	.L71
	and	r0, r8, #1
	movs	r1, #94
	bl	protocol_h10301_write_bit
	mov	r3, r2
	ldmia	r3!, {r0, r1}
	str	r0, [r6]	@ unaligned
	ldr	r0, [r3]
	str	r1, [r6, #4]	@ unaligned
	str	r0, [r6, #8]	@ unaligned
	add	sp, sp, #16
	@ sp needed
	pop	{r4, r5, r6, r7, r8, pc}
	.size	protocol_h10301_encode, .-protocol_h10301_encode
	.section	.text.protocol_h10301_encoder_start,"ax",%progbits
	.align	1
	.global	protocol_h10301_encoder_start
	.syntax unified
	.thumb
	.thumb_func
	.type	protocol_h10301_encoder_start, %function
protocol_h10301_encoder_start:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	add	r1, r0, #16
	mov	r4, r0
	adds	r0, r0, #28
	bl	protocol_h10301_encode
	movs	r3, #0
	strb	r3, [r4, #8]
	str	r3, [r4, #12]
	movs	r0, #1
	pop	{r4, pc}
	.size	protocol_h10301_encoder_start, .-protocol_h10301_encoder_start
	.section	.text.protocol_h10301_write_data,"ax",%progbits
	.align	1
	.global	protocol_h10301_write_data
	.syntax unified
	.thumb
	.thumb_func
	.type	protocol_h10301_write_data, %function
protocol_h10301_write_data:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, lr}
	mov	r5, r0
	mov	r4, r1
	bl	protocol_h10301_encoder_start
	add	r1, r5, #28
	add	r0, r5, #16
	bl	protocol_h10301_decode
	mov	r0, r5
	bl	protocol_h10301_encoder_start
	ldrb	r3, [r4]	@ zero_extendqisi2
	cbnz	r3, .L84
	ldr	r3, .L85
	str	r3, [r4, #4]
	ldr	r3, [r5, #16]
	str	r3, [r4, #8]
	ldr	r3, [r5, #20]
	str	r3, [r4, #12]
	ldr	r3, [r5, #24]
	str	r3, [r4, #16]
	movs	r3, #4
	str	r3, [r4, #36]
	movs	r0, #1
.L83:
	pop	{r3, r4, r5, pc}
.L84:
	movs	r0, #0
	b	.L83
.L86:
	.align	2
.L85:
	.word	1077344
	.size	protocol_h10301_write_data, .-protocol_h10301_write_data
	.global	protocol_h10301
	.section	.rodata.str1.1,"aMS",%progbits,1
.LC1:
	.ascii	"H10301\000"
.LC2:
	.ascii	"HID\000"
	.section	.rodata.protocol_h10301,"a"
	.align	2
	.type	protocol_h10301, %object
	.size	protocol_h10301, 64
protocol_h10301:
	.word	3
	.word	.LC1
	.word	.LC2
	.word	1
	.byte	3
	.space	3
	.word	protocol_h10301_alloc
	.word	protocol_h10301_free
	.word	protocol_h10301_get_data
	.word	protocol_h10301_decoder_start
	.word	protocol_h10301_decoder_feed
	.word	protocol_h10301_encoder_start
	.word	protocol_h10301_encoder_yield
	.space	4
	.word	protocol_h10301_render_data
	.word	protocol_h10301_render_data
	.word	protocol_h10301_write_data
