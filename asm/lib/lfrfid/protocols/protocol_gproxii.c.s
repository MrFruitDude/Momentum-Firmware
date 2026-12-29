@ Main firmware build of lib/lfrfid/protocols/protocol_gproxii.c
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
	.file	"protocol_gproxii.c"
	.text
	.section	.text.protocol_gproxii_get_data,"ax",%progbits
	.align	1
	.global	protocol_gproxii_get_data
	.syntax unified
	.thumb
	.thumb_func
	.type	protocol_gproxii_get_data, %function
protocol_gproxii_get_data:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	adds	r0, r0, #20
	bx	lr
	.size	protocol_gproxii_get_data, .-protocol_gproxii_get_data
	.section	.text.protocol_gproxii_encoder_start,"ax",%progbits
	.align	1
	.global	protocol_gproxii_encoder_start
	.syntax unified
	.thumb
	.thumb_func
	.type	protocol_gproxii_encoder_start, %function
protocol_gproxii_encoder_start:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	movs	r3, #0
	str	r3, [r0, #4]
	strh	r3, [r0]	@ movhi
	movs	r0, #1
	bx	lr
	.size	protocol_gproxii_encoder_start, .-protocol_gproxii_encoder_start
	.section	.text.protocol_gproxii_decoder_start,"ax",%progbits
	.align	1
	.global	protocol_gproxii_decoder_start
	.syntax unified
	.thumb
	.thumb_func
	.type	protocol_gproxii_decoder_start, %function
protocol_gproxii_decoder_start:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	movs	r3, #0
	str	r3, [r0, #20]	@ unaligned
	str	r3, [r0, #24]	@ unaligned
	str	r3, [r0, #28]	@ unaligned
	str	r3, [r0, #8]	@ unaligned
	str	r3, [r0, #12]	@ unaligned
	str	r3, [r0, #16]	@ unaligned
	strb	r3, [r0]
	bx	lr
	.size	protocol_gproxii_decoder_start, .-protocol_gproxii_decoder_start
	.section	.text.protocol_gproxii_encoder_yield,"ax",%progbits
	.align	1
	.global	protocol_gproxii_encoder_yield
	.syntax unified
	.thumb
	.thumb_func
	.type	protocol_gproxii_encoder_yield, %function
protocol_gproxii_encoder_yield:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	ldrb	r3, [r0, #1]	@ zero_extendqisi2
	ldr	r1, [r0, #4]
	eor	r3, r3, #1
	push	{r4, lr}
	mov	r4, r0
	strb	r3, [r0, #1]
	adds	r0, r0, #20
	bl	bit_lib_get_bit
	cbz	r0, .L7
	ldrb	r3, [r4]	@ zero_extendqisi2
	cbz	r3, .L8
	ldr	r3, [r4, #4]
	movs	r2, #96
	adds	r3, r3, #1
	udiv	r1, r3, r2
	mls	r3, r2, r1, r3
	str	r3, [r4, #4]
	movs	r0, #0
.L8:
	strb	r0, [r4]
	movs	r0, #32
.L9:
	ldrb	r3, [r4, #1]	@ zero_extendqisi2
	adds	r3, r3, #1
	orr	r0, r0, r3, lsl #30
	pop	{r4, pc}
.L7:
	ldr	r3, [r4, #4]
	movs	r2, #96
	adds	r3, r3, #1
	udiv	r1, r3, r2
	mls	r3, r2, r1, r3
	str	r3, [r4, #4]
	movs	r0, #64
	b	.L9
	.size	protocol_gproxii_encoder_yield, .-protocol_gproxii_encoder_yield
	.global	__paritysi2
	.section	.text.protocol_gproxii_can_be_decoded,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	protocol_gproxii_can_be_decoded, %function
protocol_gproxii_can_be_decoded:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r4, r5, r6, r7, r8, lr}
	add	r6, r0, #20
	mov	r4, r0
	movs	r2, #6
	movs	r1, #0
	mov	r0, r6
	bl	bit_lib_get_bits
	cmp	r0, #62
	beq	.L14
.L16:
	movs	r0, #0
.L15:
	add	sp, sp, #8
	@ sp needed
	pop	{r4, r5, r6, r7, r8, pc}
.L14:
	movs	r7, #5
	str	r7, [sp]
	movs	r3, #2
	movs	r2, #90
	movs	r1, #6
	mov	r0, r6
	bl	bit_lib_test_parity
	cmp	r0, #0
	beq	.L16
	add	r5, r4, #8
	movs	r3, #6
	str	r3, [sp]
	movs	r2, #90
	mov	r3, r6
	movs	r1, #0
	mov	r0, r5
	bl	bit_lib_copy_bits
	mov	r3, r7
	movs	r2, #90
	movs	r1, #0
	mov	r0, r5
	bl	bit_lib_remove_bit_every_nth
	adds	r6, r4, #7
	add	r7, r4, #16
.L17:
	ldrb	r0, [r6, #1]!	@ zero_extendqisi2
	bl	bit_lib_reverse_8_fast
	cmp	r6, r7
	strb	r0, [r6]
	bne	.L17
	ldrb	r1, [r4, #8]	@ zero_extendqisi2
	mov	r3, r5
.L18:
	ldrb	r2, [r3, #1]!	@ zero_extendqisi2
	eors	r2, r2, r1
	cmp	r3, r7
	strb	r2, [r3]
	bne	.L18
	movs	r2, #6
	movs	r1, #8
	mov	r0, r5
	bl	bit_lib_get_bits
	cmp	r0, #26
	beq	.L19
	cmp	r0, #36
	bne	.L16
.L19:
	asrs	r4, r0, #1
	subs	r4, r4, #1
	uxtb	r4, r4
	lsls	r2, r4, #1
	and	r2, r2, #254
	mov	r0, r5
	movs	r1, #33
	bl	bit_lib_get_bits_64
	mov	r7, r1
	mov	r6, r0
	movs	r1, #32
	mov	r0, r5
	bl	bit_lib_get_bit
	movs	r1, #33
	mov	r8, r0
	add	r1, r1, r4, lsl #1
	mov	r0, r5
	bl	bit_lib_get_bit
	rsb	r2, r4, #32
	lsl	r2, r7, r2
	mov	r5, r0
	sub	r3, r4, #32
	lsr	r0, r6, r4
	orrs	r0, r0, r2
	lsr	r3, r7, r3
	orrs	r0, r0, r3
	bl	__paritysi2
	cmp	r0, r8
	bne	.L21
	mov	r0, #-1
	lsls	r0, r0, r4
	bic	r0, r6, r0
	bl	__paritysi2
	eors	r0, r0, r5
.L20:
	and	r0, r0, #1
	b	.L15
.L21:
	movs	r0, #0
	b	.L20
	.size	protocol_gproxii_can_be_decoded, .-protocol_gproxii_can_be_decoded
	.section	.text.protocol_gproxii_decoder_feed,"ax",%progbits
	.align	1
	.global	protocol_gproxii_decoder_feed
	.syntax unified
	.thumb
	.thumb_func
	.type	protocol_gproxii_decoder_feed, %function
protocol_gproxii_decoder_feed:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	sub	r3, r2, #136
	cmp	r3, #240
	push	{r4, lr}
	mov	r4, r0
	bhi	.L31
	ldrb	r3, [r0]	@ zero_extendqisi2
	cbz	r3, .L35
	movs	r2, #1
	movs	r1, #12
	adds	r0, r0, #20
	bl	bit_lib_push_bit
	movs	r3, #0
	strb	r3, [r4]
.L33:
	mov	r0, r4
	pop	{r4, lr}
	b	protocol_gproxii_can_be_decoded
.L31:
	sub	r2, r2, #392
	cmp	r2, #240
	bhi	.L37
	ldrb	r2, [r0]	@ zero_extendqisi2
	cbnz	r2, .L37
	movs	r1, #12
	adds	r0, r0, #20
	bl	bit_lib_push_bit
	b	.L33
.L35:
	movs	r3, #1
.L32:
	strb	r3, [r4]
	movs	r0, #0
	pop	{r4, pc}
.L37:
	movs	r3, #0
	b	.L32
	.size	protocol_gproxii_decoder_feed, .-protocol_gproxii_decoder_feed
	.section	.rodata.protocol_gproxii_render_data.str1.1,"aMS",%progbits,1
.LC0:
	.ascii	"FC: %u Card: %u LEN: %hhu\012\000"
.LC1:
	.ascii	"XOR: %hhu CRC: %hhu P: %04hX\000"
.LC2:
	.ascii	"Read Error\012\000"
	.section	.text.protocol_gproxii_render_data,"ax",%progbits
	.align	1
	.global	protocol_gproxii_render_data
	.syntax unified
	.thumb
	.thumb_func
	.type	protocol_gproxii_render_data, %function
protocol_gproxii_render_data:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r2, r4, r5, r6, r7, r8, r9, lr}
	mov	r4, r0
	adds	r4, r4, #8
	mov	r6, r1
	bl	protocol_gproxii_can_be_decoded
	movs	r2, #8
	movs	r1, #0
	mov	r0, r4
	bl	bit_lib_get_bits
	movs	r2, #6
	movs	r1, #8
	mov	r8, r0
	mov	r0, r4
	bl	bit_lib_get_bits
	movs	r2, #2
	mov	r7, r0
	movs	r1, #14
	mov	r0, r4
	bl	bit_lib_get_bits
	cmp	r7, #26
	mov	r9, r0
	bne	.L40
	movs	r1, #33
	movs	r2, #8
	mov	r0, r4
	bl	bit_lib_get_bits_16
	movs	r1, #41
	mov	r5, r0
.L41:
	movs	r2, #16
	mov	r0, r4
	bl	bit_lib_get_bits_16
	mov	r2, r5
	mov	r3, r0
	ldr	r1, .L45
	str	r7, [sp]
	mov	r0, r6
	bl	furi_string_cat_printf
	movs	r2, #16
	mov	r1, r2
	mov	r0, r4
	bl	bit_lib_get_bits_16
	ldr	r1, .L45+4
	str	r0, [sp]
	mov	r3, r9
	mov	r2, r8
	mov	r0, r6
	bl	furi_string_cat_printf
	add	sp, sp, #12
	@ sp needed
	pop	{r4, r5, r6, r7, r8, r9, pc}
.L40:
	cmp	r7, #36
	bne	.L42
	movs	r1, #33
	movs	r2, #14
	mov	r0, r4
	bl	bit_lib_get_bits_16
	movs	r1, #51
	mov	r5, r0
	b	.L41
.L42:
	ldr	r1, .L45+8
	mov	r0, r6
	add	sp, sp, #12
	@ sp needed
	pop	{r4, r5, r6, r7, r8, r9, lr}
	b	furi_string_cat_printf
.L46:
	.align	2
.L45:
	.word	.LC0
	.word	.LC1
	.word	.LC2
	.size	protocol_gproxii_render_data, .-protocol_gproxii_render_data
	.section	.text.protocol_gproxii_write_data,"ax",%progbits
	.align	1
	.global	protocol_gproxii_write_data
	.syntax unified
	.thumb
	.thumb_func
	.type	protocol_gproxii_write_data, %function
protocol_gproxii_write_data:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	mov	r4, r1
	add	r3, r0, #20
	ldr	r2, .L53
	ldr	r1, .L53+4
	mov	r0, r4
	bl	lfrfid_protocol_write
	cbz	r0, .L48
	ldrb	r3, [r4]	@ zero_extendqisi2
	cmp	r3, #1
	bne	.L48
	ldr	r3, [r4, #24]
	mvns	r3, r3
	str	r3, [r4, #24]
	ldr	r3, [r4, #28]
	mvns	r3, r3
	str	r3, [r4, #28]
	ldr	r3, [r4, #32]
	mvns	r3, r3
	str	r3, [r4, #32]
.L48:
	pop	{r4, pc}
.L54:
	.align	2
.L53:
	.word	114847
	.word	1376352
	.size	protocol_gproxii_write_data, .-protocol_gproxii_write_data
	.global	protocol_gproxii
	.section	.rodata.str1.1,"aMS",%progbits,1
.LC3:
	.ascii	"GProxII\000"
.LC4:
	.ascii	"Guardall\000"
	.section	.rodata.protocol_gproxii,"a"
	.align	2
	.type	protocol_gproxii, %object
	.size	protocol_gproxii, 64
protocol_gproxii:
	.word	12
	.word	.LC3
	.word	.LC4
	.word	1
	.byte	3
	.space	3
	.word	protocol_gproxii_alloc
	.word	protocol_gproxii_free
	.word	protocol_gproxii_get_data
	.word	protocol_gproxii_decoder_start
	.word	protocol_gproxii_decoder_feed
	.word	protocol_gproxii_encoder_start
	.word	protocol_gproxii_encoder_yield
	.space	4
	.word	protocol_gproxii_render_data
	.word	protocol_gproxii_render_data
	.word	protocol_gproxii_write_data
@ The same code is also used as:
	.global	protocol_io_prox_xsf_get_data
	.thumb_set	protocol_io_prox_xsf_get_data, protocol_gproxii_get_data
