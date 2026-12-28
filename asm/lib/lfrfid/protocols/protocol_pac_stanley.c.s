@ Main firmware build of lib/lfrfid/protocols/protocol_pac_stanley.c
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
	.file	"protocol_pac_stanley.c"
	.text
	.section	.text.protocol_pac_stanley_get_data,"ax",%progbits
	.align	1
	.global	protocol_pac_stanley_get_data
	.syntax unified
	.thumb
	.thumb_func
	.type	protocol_pac_stanley_get_data, %function
protocol_pac_stanley_get_data:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	adds	r0, r0, #25
	bx	lr
	.size	protocol_pac_stanley_get_data, .-protocol_pac_stanley_get_data
	.section	.text.protocol_pac_stanley_alloc,"ax",%progbits
	.align	1
	.global	protocol_pac_stanley_alloc
	.syntax unified
	.thumb
	.thumb_func
	.type	protocol_pac_stanley_alloc, %function
protocol_pac_stanley_alloc:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	movs	r0, #32
	b	malloc
	.size	protocol_pac_stanley_alloc, .-protocol_pac_stanley_alloc
	.section	.text.protocol_pac_stanley_free,"ax",%progbits
	.align	1
	.global	protocol_pac_stanley_free
	.syntax unified
	.thumb
	.thumb_func
	.type	protocol_pac_stanley_free, %function
protocol_pac_stanley_free:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	b	free
	.size	protocol_pac_stanley_free, .-protocol_pac_stanley_free
	.section	.text.protocol_pac_stanley_decoder_start,"ax",%progbits
	.align	1
	.global	protocol_pac_stanley_decoder_start
	.syntax unified
	.thumb
	.thumb_func
	.type	protocol_pac_stanley_decoder_start, %function
protocol_pac_stanley_decoder_start:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	movs	r3, #0
	str	r3, [r0, #25]	@ unaligned
	strh	r3, [r0]	@ movhi
	bx	lr
	.size	protocol_pac_stanley_decoder_start, .-protocol_pac_stanley_decoder_start
	.section	.text.protocol_pac_stanley_encoder_yield,"ax",%progbits
	.align	1
	.global	protocol_pac_stanley_encoder_yield
	.syntax unified
	.thumb
	.thumb_func
	.type	protocol_pac_stanley_encoder_yield, %function
protocol_pac_stanley_encoder_yield:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, r6, r7, lr}
	mov	r4, r0
	add	r6, r0, #8
	ldr	r1, [r0, #4]
	mov	r0, r6
	bl	bit_lib_get_bit
	ldr	r1, [r4, #4]
	adds	r1, r1, #1
	mov	r5, r0
	and	r1, r1, #127
	movs	r7, #32
.L6:
	str	r1, [r4, #4]
	mov	r0, r6
	bl	bit_lib_get_bit
	cmp	r0, r5
	beq	.L7
	adds	r0, r5, #1
	orr	r0, r7, r0, lsl #30
	pop	{r3, r4, r5, r6, r7, pc}
.L7:
	ldr	r1, [r4, #4]
	adds	r7, r7, #32
	adds	r1, r1, #1
	uxth	r7, r7
	and	r1, r1, #127
	b	.L6
	.size	protocol_pac_stanley_encoder_yield, .-protocol_pac_stanley_encoder_yield
	.section	.text.protocol_pac_stanley_decode,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	protocol_pac_stanley_decode, %function
protocol_pac_stanley_decode:
	@ args = 0, pretend = 0, frame = 8
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r4, r5, r6, r7, r8, lr}
	mov	r6, sp
	mov	r4, r0
	movs	r5, #39
	mov	r7, r6
	add	r8, r0, #8
.L9:
	mov	r1, r5
	movs	r2, #8
	mov	r0, r8
	bl	bit_lib_get_bits
	bl	bit_lib_reverse_8_fast
	adds	r5, r5, #10
	and	r0, r0, #127
	cmp	r5, #119
	strb	r0, [r6], #1
	bne	.L9
	add	r1, r4, #25
	mov	r0, r7
	bl	hex_chars_to_uint8
	add	sp, sp, #8
	@ sp needed
	pop	{r4, r5, r6, r7, r8, pc}
	.size	protocol_pac_stanley_decode, .-protocol_pac_stanley_decode
	.section	.text.protocol_pac_stanley_decoder_feed,"ax",%progbits
	.align	1
	.global	protocol_pac_stanley_decoder_feed
	.syntax unified
	.thumb
	.thumb_func
	.type	protocol_pac_stanley_decoder_feed, %function
protocol_pac_stanley_decoder_feed:
	@ args = 0, pretend = 0, frame = 8
	@ frame_needed = 0, uses_anonymous_args = 0
	cmp	r2, #4000
	push	{r0, r1, r4, r5, r6, r7, r8, r9, r10, lr}
	mov	r4, r0
	mov	r8, r1
	mov	r6, r2
	bls	.L12
.L19:
	mov	r8, #0
.L13:
	mov	r0, r8
	add	sp, sp, #8
	@ sp needed
	pop	{r4, r5, r6, r7, r8, r9, r10, pc}
.L12:
	vmov	s0, r2	@ int
	vcvt.f32.s32	s0, s0, #8
	bl	roundf
	vcvt.u32.f32	s15, s0
	vstr.32	s15, [sp, #4]	@ int
	ldrb	r5, [sp, #4]	@ zero_extendqisi2
	cmp	r5, #8
	bls	.L14
	ldrb	r3, [r4, #1]	@ zero_extendqisi2
	cmp	r3, #0
	beq	.L15
	movs	r3, #0
	strb	r3, [r4, #1]
.L17:
	movs	r6, #0
	add	r7, r4, #8
.L20:
	ldrb	r2, [r4]	@ zero_extendqisi2
	movs	r1, #17
	eor	r2, r8, r2
	mov	r0, r7
	adds	r6, r6, #1
	bl	bit_lib_push_bit
	uxtb	r3, r6
	cmp	r3, r5
	bcc	.L20
	movs	r2, #8
	movs	r1, #0
	mov	r0, r7
	bl	bit_lib_get_bits
	cmp	r0, #255
	bne	.L19
	movs	r1, #8
	mov	r0, r7
	bl	bit_lib_get_bit
	cmp	r0, #0
	bne	.L19
	movs	r1, #9
	mov	r0, r7
	bl	bit_lib_get_bit
	mov	r5, r0
	cmp	r0, #0
	bne	.L19
	movs	r1, #10
	mov	r0, r7
	bl	bit_lib_get_bit
	mov	r8, r0
	cmp	r0, #0
	beq	.L19
	movs	r2, #8
	movs	r1, #11
	mov	r0, r7
	bl	bit_lib_get_bits
	cmp	r0, #2
	bne	.L19
	movs	r2, #8
	movs	r1, #128
	mov	r0, r7
	bl	bit_lib_get_bits
	cmp	r0, #255
	bne	.L19
	mov	r9, #39
.L22:
	movs	r2, #8
	mov	r1, r9
	mov	r0, r7
	bl	bit_lib_get_bits
	bl	bit_lib_reverse_8_fast
	and	r10, r0, #127
	mov	r6, r0
	movs	r1, #1
	mov	r0, r10
	bl	bit_lib_test_parity_32
	ubfx	r6, r6, #7, #8
	cmp	r0, r6
	bne	.L19
	cmp	r9, #119
	beq	.L21
	eor	r5, r5, r10
	add	r9, r9, #10
	b	.L22
.L15:
	movs	r3, #1
	strb	r3, [r4, #1]
	eor	r3, r8, r3
	strb	r3, [r4]
	movs	r5, #8
	b	.L17
.L14:
	cmp	r5, #0
	bne	.L17
	cmp	r6, #60
	bls	.L19
	movs	r5, #1
	b	.L17
.L21:
	cmp	r5, r10
	bne	.L19
	mov	r0, r4
	bl	protocol_pac_stanley_decode
	b	.L13
	.size	protocol_pac_stanley_decoder_feed, .-protocol_pac_stanley_decoder_feed
	.section	.text.protocol_pac_stanley_encoder_start,"ax",%progbits
	.align	1
	.global	protocol_pac_stanley_encoder_start
	.syntax unified
	.thumb
	.thumb_func
	.type	protocol_pac_stanley_encoder_start, %function
protocol_pac_stanley_encoder_start:
	@ args = 0, pretend = 0, frame = 16
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, lr}
	mov	r6, r0
	movs	r2, #17
	movs	r1, #0
	adds	r0, r0, #8
	bl	memset
	movw	r3, #12338
	movs	r2, #8
	add	r1, sp, #6
	add	r0, r6, #25
	strh	r3, [sp, #4]	@ movhi
	movs	r4, #5
	bl	uint8_to_hex_chars
	adds	r1, r6, #7
	movs	r2, #3
	movs	r0, #64
.L28:
	udiv	r3, r2, r4
	add	r3, r3, r3, lsl #2
	subs	r3, r2, r3
	lsls	r3, r3, #1
	adds	r2, r2, #1
	asr	r3, r0, r3
	cmp	r2, #19
	strb	r3, [r1, #1]!
	bne	.L28
	movw	r3, #8447
	strh	r3, [r6, #8]	@ movhi
	add	r10, sp, #4
	mov	r9, #2
	mov	r8, #0
.L31:
	uxtb	r5, r9
	adds	r7, r5, #3
	and	r7, r7, #3
	lsls	r7, r7, #1
	add	r3, r9, #-1
	rsb	r7, r7, #7
	add	r5, r5, r3, lsr #2
	cmp	r9, #12
	uxtb	r7, r7
	uxtb	r5, r5
	beq	.L29
	ldrb	r0, [r10]	@ zero_extendqisi2
	bl	bit_lib_reverse_8_fast
	movs	r1, #1
	mov	r4, r0
	bl	bit_lib_test_parity_32
	cmp	r9, #3
	orr	r3, r0, r4
	uxth	r3, r3
	bls	.L30
	ldrb	r2, [r10]	@ zero_extendqisi2
	eor	r8, r8, r2
.L30:
	adds	r1, r6, r5
	lsls	r3, r3, r7
	ldrb	r0, [r1, #8]	@ zero_extendqisi2
	ubfx	r2, r3, #8, #8
	adds	r5, r5, #1
	orrs	r2, r2, r0
	add	r5, r5, r6
	strb	r2, [r1, #8]
	ldrb	r2, [r5, #8]	@ zero_extendqisi2
	add	r9, r9, #1
	orrs	r3, r3, r2
	cmp	r9, #13
	strb	r3, [r5, #8]
	add	r10, r10, #1
	bne	.L31
	movs	r3, #0
	movs	r0, #1
	str	r3, [r6, #4]
	add	sp, sp, #16
	@ sp needed
	pop	{r4, r5, r6, r7, r8, r9, r10, pc}
.L29:
	mov	r0, r8
	bl	bit_lib_reverse_8_fast
	movs	r1, #1
	mov	r4, r0
	mov	r0, r8
	bl	bit_lib_test_parity_32
	and	r4, r4, #254
	orr	r3, r4, r0
	uxth	r3, r3
	b	.L30
	.size	protocol_pac_stanley_encoder_start, .-protocol_pac_stanley_encoder_start
	.section	.rodata.protocol_pac_stanley_render_data.str1.1,"aMS",%progbits,1
.LC0:
	.ascii	"CIN: %08lX\000"
	.section	.text.protocol_pac_stanley_render_data,"ax",%progbits
	.align	1
	.global	protocol_pac_stanley_render_data
	.syntax unified
	.thumb
	.thumb_func
	.type	protocol_pac_stanley_render_data, %function
protocol_pac_stanley_render_data:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	movs	r2, #32
	mov	r4, r1
	adds	r0, r0, #25
	movs	r1, #0
	bl	bit_lib_get_bits_32
	ldr	r1, .L35
	mov	r2, r0
	mov	r0, r4
	pop	{r4, lr}
	b	furi_string_printf
.L36:
	.align	2
.L35:
	.word	.LC0
	.size	protocol_pac_stanley_render_data, .-protocol_pac_stanley_render_data
	.section	.text.protocol_pac_stanley_write_data,"ax",%progbits
	.align	1
	.global	protocol_pac_stanley_write_data
	.syntax unified
	.thumb
	.thumb_func
	.type	protocol_pac_stanley_write_data, %function
protocol_pac_stanley_write_data:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, lr}
	mov	r4, r0
	mov	r5, r1
	bl	protocol_pac_stanley_encoder_start
	mov	r0, r4
	bl	protocol_pac_stanley_decode
	mov	r0, r4
	bl	protocol_pac_stanley_encoder_start
	ldrb	r1, [r5]	@ zero_extendqisi2
	cbnz	r1, .L39
	ldr	r3, .L40
	str	r3, [r5, #4]
	adds	r4, r4, #8
	movs	r2, #32
	mov	r0, r4
	bl	bit_lib_get_bits_32
	movs	r2, #32
	mov	r1, r2
	str	r0, [r5, #8]
	mov	r0, r4
	bl	bit_lib_get_bits_32
	movs	r2, #32
	str	r0, [r5, #12]
	movs	r1, #64
	mov	r0, r4
	bl	bit_lib_get_bits_32
	movs	r2, #32
	str	r0, [r5, #16]
	movs	r1, #96
	mov	r0, r4
	bl	bit_lib_get_bits_32
	movs	r3, #5
	str	r0, [r5, #20]
	str	r3, [r5, #36]
	movs	r0, #1
.L38:
	pop	{r3, r4, r5, pc}
.L39:
	movs	r0, #0
	b	.L38
.L41:
	.align	2
.L40:
	.word	524416
	.size	protocol_pac_stanley_write_data, .-protocol_pac_stanley_write_data
	.global	protocol_pac_stanley
	.section	.rodata.str1.1,"aMS",%progbits,1
.LC1:
	.ascii	"PAC/Stanley\000"
.LC2:
	.ascii	"N/A\000"
	.section	.rodata.protocol_pac_stanley,"a"
	.align	2
	.type	protocol_pac_stanley, %object
	.size	protocol_pac_stanley, 64
protocol_pac_stanley:
	.word	4
	.word	.LC1
	.word	.LC2
	.word	1
	.byte	3
	.space	3
	.word	protocol_pac_stanley_alloc
	.word	protocol_pac_stanley_free
	.word	protocol_pac_stanley_get_data
	.word	protocol_pac_stanley_decoder_start
	.word	protocol_pac_stanley_decoder_feed
	.word	protocol_pac_stanley_encoder_start
	.word	protocol_pac_stanley_encoder_yield
	.space	4
	.word	protocol_pac_stanley_render_data
	.word	protocol_pac_stanley_render_data
	.word	protocol_pac_stanley_write_data
