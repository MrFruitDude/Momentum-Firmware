@ Main firmware build of lib/lfrfid/protocols/protocol_viking.c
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
	.file	"protocol_viking.c"
	.text
	.section	.text.protocol_viking_get_data,"ax",%progbits
	.align	1
	.global	protocol_viking_get_data
	.syntax unified
	.thumb
	.thumb_func
	.type	protocol_viking_get_data, %function
protocol_viking_get_data:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	bx	lr
	.size	protocol_viking_get_data, .-protocol_viking_get_data
	.section	.text.protocol_viking_alloc,"ax",%progbits
	.align	1
	.global	protocol_viking_alloc
	.syntax unified
	.thumb
	.thumb_func
	.type	protocol_viking_alloc, %function
protocol_viking_alloc:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	movs	r0, #18
	b	malloc
	.size	protocol_viking_alloc, .-protocol_viking_alloc
	.section	.text.protocol_viking_free,"ax",%progbits
	.align	1
	.global	protocol_viking_free
	.syntax unified
	.thumb
	.thumb_func
	.type	protocol_viking_free, %function
protocol_viking_free:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	b	free
	.size	protocol_viking_free, .-protocol_viking_free
	.section	.text.protocol_viking_decoder_start,"ax",%progbits
	.align	1
	.global	protocol_viking_decoder_start
	.syntax unified
	.thumb
	.thumb_func
	.type	protocol_viking_decoder_start, %function
protocol_viking_decoder_start:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	movs	r3, #0
	str	r3, [r0, #8]	@ unaligned
	str	r3, [r0, #4]	@ unaligned
	str	r3, [r0, #11]	@ unaligned
	add	r2, r0, #17
	movs	r1, #8
	ldrb	r0, [r0, #17]	@ zero_extendqisi2
	b	manchester_advance
	.size	protocol_viking_decoder_start, .-protocol_viking_decoder_start
	.section	.text.protocol_viking_decoder_feed,"ax",%progbits
	.align	1
	.global	protocol_viking_decoder_feed
	.syntax unified
	.thumb
	.thumb_func
	.type	protocol_viking_decoder_feed, %function
protocol_viking_decoder_feed:
	@ args = 0, pretend = 0, frame = 8
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r2, r3, r4, r5, r6, r7, r8, lr}
	sub	r3, r2, #69
	cmp	r3, #118
	mov	r7, r0
	bhi	.L6
	eor	r1, r1, #1
	lsls	r1, r1, #1
	uxtb	r1, r1
.L7:
	ldrb	r0, [r7, #17]	@ zero_extendqisi2
	add	r3, sp, #15
	add	r2, r7, #17
	bl	manchester_advance
	mov	r6, r0
	cbnz	r0, .L9
.L12:
	movs	r6, #0
	b	.L8
.L6:
	subs	r2, r2, #197
	cmp	r2, #118
	bhi	.L12
	cmp	r1, #0
	ite	eq
	moveq	r1, #6
	movne	r1, #4
	b	.L7
.L9:
	adds	r5, r7, #4
	ldrb	r2, [sp, #15]	@ zero_extendqisi2
	movs	r1, #11
	mov	r0, r5
	bl	bit_lib_push_bit
	movs	r2, #16
	movs	r1, #0
	mov	r0, r5
	bl	bit_lib_get_bits_16
	cmp	r0, #61952
	bne	.L12
	movs	r2, #8
	movs	r1, #16
	mov	r0, r5
	bl	bit_lib_get_bits
	cmp	r0, #0
	bne	.L12
	movs	r2, #16
	movs	r1, #64
	mov	r0, r5
	bl	bit_lib_get_bits_16
	cmp	r0, #61952
	bne	.L12
	movs	r2, #8
	movs	r1, #80
	mov	r0, r5
	bl	bit_lib_get_bits
	mov	r8, r0
	cmp	r0, #0
	bne	.L12
	mov	r1, r0
	movs	r2, #8
	mov	r0, r5
	bl	bit_lib_get_bits
	movs	r2, #8
	mov	r1, r2
	mov	r4, r0
	mov	r0, r5
	bl	bit_lib_get_bits
	movs	r2, #8
	eors	r4, r4, r0
	movs	r1, #16
	mov	r0, r5
	bl	bit_lib_get_bits
	uxtb	r4, r4
	eors	r4, r4, r0
	movs	r2, #8
	movs	r1, #24
	mov	r0, r5
	bl	bit_lib_get_bits
	uxtb	r4, r4
	eors	r4, r4, r0
	movs	r2, #8
	movs	r1, #32
	mov	r0, r5
	bl	bit_lib_get_bits
	uxtb	r4, r4
	eors	r4, r4, r0
	movs	r2, #8
	movs	r1, #40
	mov	r0, r5
	bl	bit_lib_get_bits
	uxtb	r4, r4
	eors	r4, r4, r0
	movs	r2, #8
	movs	r1, #48
	mov	r0, r5
	bl	bit_lib_get_bits
	uxtb	r4, r4
	eors	r4, r4, r0
	movs	r2, #8
	movs	r1, #56
	mov	r0, r5
	bl	bit_lib_get_bits
	uxtb	r4, r4
	eors	r4, r4, r0
	uxtb	r4, r4
	cmp	r4, #168
	bne	.L12
	movs	r3, #24
	str	r3, [sp]
	movs	r2, #32
	mov	r3, r5
	mov	r1, r8
	mov	r0, r7
	bl	bit_lib_copy_bits
.L8:
	mov	r0, r6
	add	sp, sp, #16
	@ sp needed
	pop	{r4, r5, r6, r7, r8, pc}
	.size	protocol_viking_decoder_feed, .-protocol_viking_decoder_feed
	.section	.text.protocol_viking_encoder_start,"ax",%progbits
	.align	1
	.global	protocol_viking_encoder_start
	.syntax unified
	.thumb
	.thumb_func
	.type	protocol_viking_encoder_start, %function
protocol_viking_encoder_start:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r4, r5, r6, lr}
	adds	r4, r0, #4
	mov	r5, r0
	movs	r3, #8
	mov	r0, r4
	movs	r2, #242
	movs	r1, #0
	bl	bit_lib_set_bits
	movs	r3, #8
	mov	r1, r3
	mov	r0, r4
	movs	r2, #0
	bl	bit_lib_set_bits
	movs	r6, #0
	mov	r0, r4
	movs	r3, #8
	movs	r2, #0
	movs	r1, #16
	bl	bit_lib_set_bits
	mov	r3, r5
	mov	r0, r4
	str	r6, [sp]
	movs	r2, #32
	movs	r1, #24
	bl	bit_lib_copy_bits
	mov	r1, r6
	movs	r2, #32
	mov	r0, r5
	bl	bit_lib_get_bits_32
	lsrs	r2, r0, #8
	eor	r2, r2, r0, lsr #24
	eors	r2, r2, r0
	eor	r2, r2, r0, lsr #16
	eor	r2, r2, #90
	mov	r0, r4
	movs	r3, #8
	uxtb	r2, r2
	movs	r1, #56
	bl	bit_lib_set_bits
	movs	r0, #1
	add	sp, sp, #8
	@ sp needed
	pop	{r4, r5, r6, pc}
	.size	protocol_viking_encoder_start, .-protocol_viking_encoder_start
	.section	.text.protocol_viking_encoder_yield,"ax",%progbits
	.align	1
	.global	protocol_viking_encoder_yield
	.syntax unified
	.thumb
	.thumb_func
	.type	protocol_viking_encoder_yield, %function
protocol_viking_encoder_yield:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	mov	r4, r0
	ldrb	r1, [r0, #15]	@ zero_extendqisi2
	adds	r0, r0, #4
	bl	bit_lib_get_bit
	ldrb	r3, [r4, #16]	@ zero_extendqisi2
	cbz	r3, .L16
	movs	r3, #0
	strb	r3, [r4, #16]
.L17:
	adds	r0, r0, #1
	lsls	r0, r0, #30
	orr	r0, r0, #16
	pop	{r4, pc}
.L16:
	movs	r3, #1
	strb	r3, [r4, #16]
	ldrb	r3, [r4, #15]	@ zero_extendqisi2
	adds	r3, r3, #1
	eor	r0, r0, #1
	and	r3, r3, #63
	uxtb	r0, r0
	strb	r3, [r4, #15]
	b	.L17
	.size	protocol_viking_encoder_yield, .-protocol_viking_encoder_yield
	.section	.rodata.protocol_viking_render_data.str1.1,"aMS",%progbits,1
.LC0:
	.ascii	"ID: %08lX\000"
	.section	.text.protocol_viking_render_data,"ax",%progbits
	.align	1
	.global	protocol_viking_render_data
	.syntax unified
	.thumb
	.thumb_func
	.type	protocol_viking_render_data, %function
protocol_viking_render_data:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	movs	r2, #32
	mov	r4, r1
	movs	r1, #0
	bl	bit_lib_get_bits_32
	ldr	r1, .L19
	mov	r2, r0
	mov	r0, r4
	pop	{r4, lr}
	b	furi_string_printf
.L20:
	.align	2
.L19:
	.word	.LC0
	.size	protocol_viking_render_data, .-protocol_viking_render_data
	.section	.text.protocol_viking_write_data,"ax",%progbits
	.align	1
	.global	protocol_viking_write_data
	.syntax unified
	.thumb
	.thumb_func
	.type	protocol_viking_write_data, %function
protocol_viking_write_data:
	@ args = 0, pretend = 0, frame = 8
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r2, r3, r4, r5, r6, r7, r8, lr}
	mov	r4, r0
	mov	r5, r1
	adds	r7, r4, #4
	bl	protocol_viking_encoder_start
	movs	r3, #24
	movs	r1, #0
	str	r3, [sp]
	movs	r2, #32
	mov	r3, r7
	mov	r0, r4
	bl	bit_lib_copy_bits
	mov	r0, r4
	bl	protocol_viking_encoder_start
	ldrb	r1, [r5]	@ zero_extendqisi2
	cbnz	r1, .L22
	ldr	r3, .L28
	str	r3, [r5, #4]
	movs	r2, #32
	mov	r0, r7
	bl	bit_lib_get_bits_32
	movs	r2, #32
	str	r0, [r5, #8]
	mov	r1, r2
	mov	r0, r7
	bl	bit_lib_get_bits_32
	movs	r3, #3
	str	r0, [r5, #12]
	str	r3, [r5, #36]
.L23:
	movs	r0, #1
.L24:
	add	sp, sp, #16
	@ sp needed
	pop	{r4, r5, r6, r7, r8, pc}
.L22:
	cmp	r1, #1
	mov	r4, #0
	bne	.L26
	strd	r4, r4, [sp, #8]
	ldr	r3, .L28+4
	str	r3, [r5, #20]
.L25:
	ubfx	r6, r4, #5, #3
	add	r3, sp, #16
	add	r6, r3, r6, lsl #2
	rsb	r1, r4, #63
	ldr	r3, [r6, #-8]
	mov	r0, r7
	lsl	r8, r3, #1
	bl	bit_lib_get_bit
	adds	r4, r4, #1
	orr	r0, r0, r8
	cmp	r4, #64
	str	r0, [r6, #-8]
	bne	.L25
	ldr	r3, [sp, #12]
	str	r3, [r5, #24]
	ldr	r3, [sp, #8]
	str	r3, [r5, #28]
	movs	r3, #112
	strh	r3, [r5, #68]	@ movhi
	b	.L23
.L26:
	mov	r0, r4
	b	.L24
.L29:
	.align	2
.L28:
	.word	557120
	.word	98383
	.size	protocol_viking_write_data, .-protocol_viking_write_data
	.global	protocol_viking
	.section	.rodata.str1.1,"aMS",%progbits,1
.LC1:
	.ascii	"Viking\000"
	.section	.rodata.protocol_viking,"a"
	.align	2
	.type	protocol_viking, %object
	.size	protocol_viking, 64
protocol_viking:
	.word	4
	.word	.LC1
	.word	.LC1
	.word	1
	.byte	3
	.space	3
	.word	protocol_viking_alloc
	.word	protocol_viking_free
	.word	protocol_viking_get_data
	.word	protocol_viking_decoder_start
	.word	protocol_viking_decoder_feed
	.word	protocol_viking_encoder_start
	.word	protocol_viking_encoder_yield
	.space	4
	.word	protocol_viking_render_data
	.word	protocol_viking_render_data
	.word	protocol_viking_write_data
