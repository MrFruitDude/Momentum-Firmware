@ Main firmware build of lib/lfrfid/protocols/protocol_fdx_a.c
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
	.file	"protocol_fdx_a.c"
	.text
	.section	.text.protocol_fdx_a_get_data,"ax",%progbits
	.align	1
	.global	protocol_fdx_a_get_data
	.syntax unified
	.thumb
	.thumb_func
	.type	protocol_fdx_a_get_data, %function
protocol_fdx_a_get_data:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	adds	r0, r0, #30
	bx	lr
	.size	protocol_fdx_a_get_data, .-protocol_fdx_a_get_data
	.section	.text.protocol_fdx_a_alloc,"ax",%progbits
	.align	1
	.global	protocol_fdx_a_alloc
	.syntax unified
	.thumb
	.thumb_func
	.type	protocol_fdx_a_alloc, %function
protocol_fdx_a_alloc:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	movs	r0, #40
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
	.size	protocol_fdx_a_alloc, .-protocol_fdx_a_alloc
	.section	.text.protocol_fdx_a_free,"ax",%progbits
	.align	1
	.global	protocol_fdx_a_free
	.syntax unified
	.thumb
	.thumb_func
	.type	protocol_fdx_a_free, %function
protocol_fdx_a_free:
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
	.size	protocol_fdx_a_free, .-protocol_fdx_a_free
	.section	.text.protocol_fdx_a_decoder_start,"ax",%progbits
	.align	1
	.global	protocol_fdx_a_decoder_start
	.syntax unified
	.thumb
	.thumb_func
	.type	protocol_fdx_a_decoder_start, %function
protocol_fdx_a_decoder_start:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	movs	r2, #14
	movs	r1, #0
	adds	r0, r0, #16
	b	memset
	.size	protocol_fdx_a_decoder_start, .-protocol_fdx_a_decoder_start
	.section	.text.protocol_fdx_a_decode,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	protocol_fdx_a_decode, %function
protocol_fdx_a_decode:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, r8, lr}
	mov	r8, r0
	mov	r7, r1
	movs	r5, #2
	movs	r6, #0
.L6:
	movs	r4, #6
.L10:
	ldrb	r3, [r8, r5]	@ zero_extendqisi2
	asrs	r3, r3, r4
	and	r3, r3, #3
	cmp	r3, #1
	bne	.L7
	movs	r2, #0
.L14:
	mov	r1, r6
	mov	r0, r7
	subs	r4, r4, #2
	bl	bit_lib_set_bit
	adds	r3, r4, #2
	add	r6, r6, #1
	bne	.L10
	adds	r5, r5, #1
	cmp	r5, #12
	bne	.L6
	movs	r0, #1
	b	.L9
.L7:
	cmp	r3, #2
	bne	.L11
	movs	r2, #1
	b	.L14
.L11:
	movs	r0, #0
.L9:
	pop	{r4, r5, r6, r7, r8, pc}
	.size	protocol_fdx_a_decode, .-protocol_fdx_a_decode
	.section	.text.protocol_fdx_a_decoder_feed,"ax",%progbits
	.align	1
	.global	protocol_fdx_a_decoder_feed
	.syntax unified
	.thumb
	.thumb_func
	.type	protocol_fdx_a_decoder_feed, %function
protocol_fdx_a_decoder_feed:
	@ args = 0, pretend = 0, frame = 24
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, r8, r9, r10, fp, lr}
	sub	sp, sp, #36
	add	r3, sp, #20
	str	r3, [sp]
	mov	r4, r0
	add	r3, sp, #19
	ldr	r0, [r0]
	bl	fsk_demod_feed
	ldr	r6, [sp, #20]
	cmp	r6, #0
	bne	.L28
.L17:
	mov	r0, r6
	add	sp, sp, #36
	@ sp needed
	pop	{r4, r5, r6, r7, r8, r9, r10, fp, pc}
.L27:
	ldrb	r2, [sp, #19]	@ zero_extendqisi2
	movs	r1, #14
	mov	r0, r10
	bl	bit_lib_push_bit
	ldrb	r3, [r4, #16]	@ zero_extendqisi2
	cmp	r3, #85
	bne	.L26
	ldrb	r3, [r4, #17]	@ zero_extendqisi2
	cmp	r3, #29
	bne	.L26
	ldrb	r3, [r4, #28]	@ zero_extendqisi2
	cmp	r3, #85
	bne	.L26
	ldrb	r3, [r4, #29]	@ zero_extendqisi2
	cmp	r3, #29
	bne	.L26
	add	r1, sp, #24
	mov	r0, r10
	bl	protocol_fdx_a_decode
	mov	r8, r0
	cbz	r0, .L26
	mov	r9, #0
	add	r5, sp, #24
	mov	fp, r9
.L24:
	ldrb	r0, [r5]	@ zero_extendqisi2
	movs	r1, #1
	bl	bit_lib_test_parity_32
	ldrb	r2, [r5], #1	@ zero_extendqisi2
	add	fp, fp, #1
	add	r0, r0, r9
	and	r2, r2, #127
	cmp	fp, #5
	uxtb	r9, r0
	strb	r2, [r5, #-1]
	bne	.L24
	cmp	r9, #0
	bne	.L26
	ldr	r1, [sp, #12]
	mov	r0, r10
	bl	protocol_fdx_a_decode
	mov	r6, r8
.L26:
	adds	r7, r7, #1
.L16:
	ldr	r3, [sp, #20]
	cmp	r3, r7
	bhi	.L27
	b	.L17
.L28:
	movs	r7, #0
	add	r3, r4, #30
	mov	r6, r7
	add	r10, r4, #16
	str	r3, [sp, #12]
	b	.L16
	.size	protocol_fdx_a_decoder_feed, .-protocol_fdx_a_decoder_feed
	.section	.text.protocol_fdx_a_encoder_yield,"ax",%progbits
	.align	1
	.global	protocol_fdx_a_encoder_yield
	.syntax unified
	.thumb
	.thumb_func
	.type	protocol_fdx_a_encoder_yield, %function
protocol_fdx_a_encoder_yield:
	@ args = 0, pretend = 0, frame = 8
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r4, lr}
	ldr	r3, [r0, #12]
	movs	r2, #0
	mov	r4, r0
	str	r2, [sp, #4]
	cbnz	r3, .L33
	ldrb	r1, [r0, #8]	@ zero_extendqisi2
	adds	r0, r0, #16
	bl	bit_lib_get_bit
	add	r2, sp, #4
	mov	r1, r0
	ldr	r0, [r4, #4]
	bl	fsk_osc_next
	cbz	r0, .L32
	ldrb	r3, [r4, #8]	@ zero_extendqisi2
	movs	r2, #96
	adds	r3, r3, #1
	udiv	r1, r3, r2
	mls	r3, r2, r1, r3
	strb	r3, [r4, #8]
.L32:
	ldr	r3, [sp, #4]
	lsrs	r3, r3, #1
	mov	r2, r3
	movs	r0, #2
.L31:
	bic	r3, r3, #-1073741824
	orr	r0, r3, r0, lsl #30
	str	r2, [r4, #12]
	add	sp, sp, #8
	@ sp needed
	pop	{r4, pc}
.L33:
	movs	r0, #1
	b	.L31
	.size	protocol_fdx_a_encoder_yield, .-protocol_fdx_a_encoder_yield
	.section	.rodata.protocol_fdx_a_render_data.str1.1,"aMS",%progbits,1
.LC0:
	.ascii	"ID: %010llX\012Parity: %c\000"
	.section	.text.protocol_fdx_a_render_data,"ax",%progbits
	.align	1
	.global	protocol_fdx_a_render_data
	.syntax unified
	.thumb
	.thumb_func
	.type	protocol_fdx_a_render_data, %function
protocol_fdx_a_render_data:
	@ args = 0, pretend = 0, frame = 8
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, lr}
	mov	r3, r0
	sub	sp, sp, #20
	ldr	r0, [r0, #30]	@ unaligned
	ldrb	r3, [r3, #34]	@ zero_extendqisi2
	str	r0, [sp, #8]
	mov	r7, r1
	strb	r3, [sp, #12]
	add	r6, sp, #8
	movs	r5, #5
	movs	r4, #0
.L38:
	ldrb	r0, [r6]	@ zero_extendqisi2
	movs	r1, #1
	bl	bit_lib_test_parity_32
	ldrb	r3, [r6], #1	@ zero_extendqisi2
	add	r4, r4, r0
	and	r3, r3, #127
	subs	r5, r5, #1
	uxtb	r4, r4
	strb	r3, [r6, #-1]
	bne	.L38
	movs	r2, #40
	mov	r1, r5
	add	r0, sp, #8
	bl	bit_lib_get_bits_64
	cmp	r4, #0
	mov	r3, r1
	ite	ne
	movne	r1, #45
	moveq	r1, #43
	mov	r2, r0
	str	r1, [sp]
	mov	r0, r7
	ldr	r1, .L42
	bl	furi_string_printf
	add	sp, sp, #20
	@ sp needed
	pop	{r4, r5, r6, r7, pc}
.L43:
	.align	2
.L42:
	.word	.LC0
	.size	protocol_fdx_a_render_data, .-protocol_fdx_a_render_data
	.section	.text.protocol_fdx_a_encoder_start,"ax",%progbits
	.align	1
	.global	protocol_fdx_a_encoder_start
	.syntax unified
	.thumb
	.thumb_func
	.type	protocol_fdx_a_encoder_start, %function
protocol_fdx_a_encoder_start:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, r8, lr}
	movw	r3, #7509
	movs	r5, #0
	movs	r6, #16
	strb	r5, [r0, #8]
	str	r5, [r0, #12]
	strh	r3, [r0, #16]	@ movhi
	add	r8, r0, #30
	adds	r4, r0, r6
.L47:
	mov	r1, r5
	mov	r0, r8
	bl	bit_lib_get_bit
	adds	r7, r6, #1
	mov	r2, r0
	cbz	r0, .L45
	movs	r2, #1
	mov	r1, r6
	mov	r0, r4
	bl	bit_lib_set_bit
	movs	r2, #0
.L49:
	mov	r1, r7
	mov	r0, r4
	adds	r5, r5, #1
	bl	bit_lib_set_bit
	cmp	r5, #40
	add	r6, r6, #2
	bne	.L47
	movs	r0, #1
	pop	{r4, r5, r6, r7, r8, pc}
.L45:
	mov	r1, r6
	mov	r0, r4
	bl	bit_lib_set_bit
	movs	r2, #1
	b	.L49
	.size	protocol_fdx_a_encoder_start, .-protocol_fdx_a_encoder_start
	.section	.text.protocol_fdx_a_write_data,"ax",%progbits
	.align	1
	.global	protocol_fdx_a_write_data
	.syntax unified
	.thumb
	.thumb_func
	.type	protocol_fdx_a_write_data, %function
protocol_fdx_a_write_data:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, r6, r7, lr}
	mov	r5, r0
	mov	r4, r1
	add	r6, r0, #29
	add	r7, r0, #34
.L52:
	ldrb	r0, [r6, #1]!	@ zero_extendqisi2
	movs	r1, #1
	bl	bit_lib_test_parity_32
	cbz	r0, .L51
	ldrb	r3, [r6]	@ zero_extendqisi2
	eor	r3, r3, #128
	strb	r3, [r6]
.L51:
	cmp	r6, r7
	bne	.L52
	mov	r0, r5
	add	r6, r5, #16
	bl	protocol_fdx_a_encoder_start
	add	r1, r5, #30
	mov	r0, r6
	bl	protocol_fdx_a_decode
	mov	r0, r5
	bl	protocol_fdx_a_encoder_start
	ldrb	r1, [r4]	@ zero_extendqisi2
	cbnz	r1, .L54
	ldr	r3, .L59
	str	r3, [r4, #4]
	movs	r2, #32
	mov	r0, r6
	bl	bit_lib_get_bits_32
	movs	r2, #32
	mov	r1, r2
	str	r0, [r4, #8]
	mov	r0, r6
	bl	bit_lib_get_bits_32
	movs	r2, #32
	str	r0, [r4, #12]
	movs	r1, #64
	mov	r0, r6
	bl	bit_lib_get_bits_32
	movs	r3, #4
	str	r0, [r4, #16]
	str	r3, [r4, #36]
	movs	r0, #1
.L53:
	pop	{r3, r4, r5, r6, r7, pc}
.L54:
	movs	r0, #0
	b	.L53
.L60:
	.align	2
.L59:
	.word	1077344
	.size	protocol_fdx_a_write_data, .-protocol_fdx_a_write_data
	.global	protocol_fdx_a
	.section	.rodata.str1.1,"aMS",%progbits,1
.LC1:
	.ascii	"FDX-A\000"
.LC2:
	.ascii	"FECAVA\000"
	.section	.rodata.protocol_fdx_a,"a"
	.align	2
	.type	protocol_fdx_a, %object
	.size	protocol_fdx_a, 64
protocol_fdx_a:
	.word	5
	.word	.LC1
	.word	.LC2
	.word	1
	.byte	3
	.space	3
	.word	protocol_fdx_a_alloc
	.word	protocol_fdx_a_free
	.word	protocol_fdx_a_get_data
	.word	protocol_fdx_a_decoder_start
	.word	protocol_fdx_a_decoder_feed
	.word	protocol_fdx_a_encoder_start
	.word	protocol_fdx_a_encoder_yield
	.space	4
	.word	protocol_fdx_a_render_data
	.word	protocol_fdx_a_render_data
	.word	protocol_fdx_a_write_data
