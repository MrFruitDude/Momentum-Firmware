@ Main firmware build of lib/lfrfid/protocols/protocol_noralsy.c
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
	.file	"protocol_noralsy.c"
	.text
	.section	.text.protocol_noralsy_get_data,"ax",%progbits
	.align	1
	.global	protocol_noralsy_get_data
	.syntax unified
	.thumb
	.thumb_func
	.type	protocol_noralsy_get_data, %function
protocol_noralsy_get_data:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	bx	lr
	.size	protocol_noralsy_get_data, .-protocol_noralsy_get_data
	.section	.text.protocol_noralsy_alloc,"ax",%progbits
	.align	1
	.global	protocol_noralsy_alloc
	.syntax unified
	.thumb
	.thumb_func
	.type	protocol_noralsy_alloc, %function
protocol_noralsy_alloc:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	movs	r0, #27
	b	malloc
	.size	protocol_noralsy_alloc, .-protocol_noralsy_alloc
	.section	.text.protocol_noralsy_free,"ax",%progbits
	.align	1
	.global	protocol_noralsy_free
	.syntax unified
	.thumb
	.thumb_func
	.type	protocol_noralsy_free, %function
protocol_noralsy_free:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	b	free
	.size	protocol_noralsy_free, .-protocol_noralsy_free
	.section	.text.protocol_noralsy_decoder_start,"ax",%progbits
	.align	1
	.global	protocol_noralsy_decoder_start
	.syntax unified
	.thumb
	.thumb_func
	.type	protocol_noralsy_decoder_start, %function
protocol_noralsy_decoder_start:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	movs	r3, #0
	str	r3, [r0, #12]	@ unaligned
	str	r3, [r0, #16]	@ unaligned
	str	r3, [r0, #20]	@ unaligned
	add	r2, r0, #26
	movs	r1, #8
	ldrb	r0, [r0, #26]	@ zero_extendqisi2
	b	manchester_advance
	.size	protocol_noralsy_decoder_start, .-protocol_noralsy_decoder_start
	.section	.text.protocol_noralsy_encoder_start,"ax",%progbits
	.align	1
	.global	protocol_noralsy_encoder_start
	.syntax unified
	.thumb
	.thumb_func
	.type	protocol_noralsy_encoder_start, %function
protocol_noralsy_encoder_start:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r2, lr}
	movs	r1, #0
	mov	r3, r0
	str	r1, [sp]
	movs	r2, #96
	adds	r0, r0, #12
	bl	bit_lib_copy_bits
	movs	r0, #1
	add	sp, sp, #12
	@ sp needed
	ldr	pc, [sp], #4
	.size	protocol_noralsy_encoder_start, .-protocol_noralsy_encoder_start
	.section	.text.protocol_noralsy_encoder_yield,"ax",%progbits
	.align	1
	.global	protocol_noralsy_encoder_yield
	.syntax unified
	.thumb
	.thumb_func
	.type	protocol_noralsy_encoder_yield, %function
protocol_noralsy_encoder_yield:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	mov	r4, r0
	ldrb	r1, [r0, #24]	@ zero_extendqisi2
	adds	r0, r0, #12
	bl	bit_lib_get_bit
	ldrb	r3, [r4, #25]	@ zero_extendqisi2
	cbz	r3, .L7
	movs	r3, #0
	strb	r3, [r4, #25]
.L8:
	adds	r0, r0, #1
	lsls	r0, r0, #30
	orr	r0, r0, #16
	pop	{r4, pc}
.L7:
	movs	r3, #1
	strb	r3, [r4, #25]
	ldrb	r3, [r4, #24]	@ zero_extendqisi2
	movs	r2, #96
	adds	r3, r3, #1
	eor	r0, r0, #1
	udiv	r1, r3, r2
	mls	r3, r2, r1, r3
	uxtb	r0, r0
	strb	r3, [r4, #24]
	b	.L8
	.size	protocol_noralsy_encoder_yield, .-protocol_noralsy_encoder_yield
	.section	.rodata.protocol_noralsy_render_data_internal.str1.1,"aMS",%progbits,1
.LC0:
	.ascii	"19\000"
.LC1:
	.ascii	"20\000"
.LC2:
	.ascii	"Card ID: %07lx\012Year: %s%02x\000"
	.section	.text.protocol_noralsy_render_data_internal,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	protocol_noralsy_render_data_internal, %function
protocol_noralsy_render_data_internal:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	movs	r2, #32
	push	{r0, r1, r4, r5, r6, lr}
	mov	r5, r1
	mov	r1, r2
	mov	r6, r0
	bl	bit_lib_get_bits_32
	movs	r2, #32
	mov	r4, r0
	movs	r1, #64
	mov	r0, r6
	bl	bit_lib_get_bits_32
	lsls	r2, r4, #8
	lsrs	r3, r4, #20
	uxth	r2, r2
	ldr	r1, .L12
	orr	r2, r2, r3, lsl #16
	ldr	r3, .L12+4
	ubfx	r4, r4, #12, #8
	cmp	r4, #96
	it	hi
	movhi	r3, r1
	orr	r2, r2, r0, lsr #24
	ldr	r1, .L12+8
	str	r4, [sp]
	mov	r0, r5
	bl	furi_string_printf
	add	sp, sp, #8
	@ sp needed
	pop	{r4, r5, r6, pc}
.L13:
	.align	2
.L12:
	.word	.LC0
	.word	.LC1
	.word	.LC2
	.size	protocol_noralsy_render_data_internal, .-protocol_noralsy_render_data_internal
	.section	.text.protocol_noralsy_render_data,"ax",%progbits
	.align	1
	.global	protocol_noralsy_render_data
	.syntax unified
	.thumb
	.thumb_func
	.type	protocol_noralsy_render_data, %function
protocol_noralsy_render_data:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	b	protocol_noralsy_render_data_internal
	.size	protocol_noralsy_render_data, .-protocol_noralsy_render_data
	.section	.text.protocol_noralsy_render_brief_data,"ax",%progbits
	.align	1
	.global	protocol_noralsy_render_brief_data
	.syntax unified
	.thumb
	.thumb_func
	.type	protocol_noralsy_render_brief_data, %function
protocol_noralsy_render_brief_data:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	b	protocol_noralsy_render_data_internal
	.size	protocol_noralsy_render_brief_data, .-protocol_noralsy_render_brief_data
	.section	.text.protocol_noralsy_write_data,"ax",%progbits
	.align	1
	.global	protocol_noralsy_write_data
	.syntax unified
	.thumb
	.thumb_func
	.type	protocol_noralsy_write_data, %function
protocol_noralsy_write_data:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r2, r4, r5, r6, r7, lr}
	mov	r6, r0
	movs	r5, #0
	add	r7, r6, #12
	mov	r4, r1
	bl	protocol_noralsy_encoder_start
	mov	r1, r5
	mov	r3, r7
	movs	r2, #96
	mov	r0, r6
	str	r5, [sp]
	bl	bit_lib_copy_bits
	mov	r0, r6
	bl	protocol_noralsy_encoder_start
	ldrb	r1, [r4]	@ zero_extendqisi2
	cbnz	r1, .L18
	ldr	r3, .L19
	str	r3, [r4, #4]
	movs	r2, #32
	mov	r0, r7
	bl	bit_lib_get_bits_32
	movs	r2, #32
	mov	r1, r2
	str	r0, [r4, #8]
	mov	r0, r7
	bl	bit_lib_get_bits_32
	movs	r2, #32
	str	r0, [r4, #12]
	movs	r1, #64
	mov	r0, r7
	bl	bit_lib_get_bits_32
	movs	r3, #4
	str	r0, [r4, #16]
	str	r3, [r4, #36]
	movs	r0, #1
.L17:
	add	sp, sp, #12
	@ sp needed
	pop	{r4, r5, r6, r7, pc}
.L18:
	mov	r0, r5
	b	.L17
.L20:
	.align	2
.L19:
	.word	557160
	.size	protocol_noralsy_write_data, .-protocol_noralsy_write_data
	.section	.text.protocol_noralsy_decoder_feed,"ax",%progbits
	.align	1
	.global	protocol_noralsy_decoder_feed
	.syntax unified
	.thumb
	.thumb_func
	.type	protocol_noralsy_decoder_feed, %function
protocol_noralsy_decoder_feed:
	@ args = 0, pretend = 0, frame = 8
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, lr}
	sub	r3, r2, #69
	cmp	r3, #118
	mov	r4, r0
	bhi	.L22
	eor	r1, r1, #1
	lsls	r1, r1, #1
	uxtb	r1, r1
.L23:
	ldrb	r0, [r4, #26]	@ zero_extendqisi2
	add	r3, sp, #15
	add	r2, r4, #26
	bl	manchester_advance
	mov	r8, r0
	cbnz	r0, .L25
.L30:
	mov	r8, #0
	b	.L24
.L22:
	subs	r2, r2, #197
	cmp	r2, #118
	bhi	.L30
	cmp	r1, #0
	ite	eq
	moveq	r1, #6
	movne	r1, #4
	b	.L23
.L25:
	add	r9, r4, #12
	ldrb	r2, [sp, #15]	@ zero_extendqisi2
	movs	r1, #12
	mov	r0, r9
	bl	bit_lib_push_bit
	movs	r2, #12
	movs	r1, #0
	mov	r0, r9
	bl	bit_lib_get_bits_16
	cmp	r0, #2992
	bne	.L30
	movs	r6, #0
	add	r7, r4, #16
	mov	r5, r6
.L28:
	mov	r1, r6
	movs	r2, #4
	mov	r0, r7
	bl	bit_lib_get_bits
	adds	r6, r6, #4
	eors	r5, r5, r0
	cmp	r6, #40
	uxtb	r5, r5
	bne	.L28
	and	r7, r5, #15
	movs	r5, #0
	mov	r6, r5
.L29:
	mov	r1, r5
	movs	r2, #4
	mov	r0, r9
	bl	bit_lib_get_bits
	adds	r5, r5, #4
	eors	r0, r0, r6
	cmp	r5, #76
	uxtb	r6, r0
	bne	.L29
	movs	r2, #4
	movs	r1, #72
	mov	r0, r9
	bl	bit_lib_get_bits
	movs	r2, #4
	mov	r10, r0
	mov	r1, r5
	mov	r0, r9
	bl	bit_lib_get_bits
	cmp	r10, r7
	bne	.L30
	and	r6, r6, #15
	cmp	r0, r6
	bne	.L30
	movs	r1, #0
	str	r1, [sp]
	mov	r3, r9
	movs	r2, #96
	mov	r0, r4
	bl	bit_lib_copy_bits
.L24:
	mov	r0, r8
	add	sp, sp, #16
	@ sp needed
	pop	{r4, r5, r6, r7, r8, r9, r10, pc}
	.size	protocol_noralsy_decoder_feed, .-protocol_noralsy_decoder_feed
	.global	protocol_noralsy
	.section	.rodata.str1.1,"aMS",%progbits,1
.LC3:
	.ascii	"Noralsy\000"
	.section	.rodata.protocol_noralsy,"a"
	.align	2
	.type	protocol_noralsy, %object
	.size	protocol_noralsy, 64
protocol_noralsy:
	.word	12
	.word	.LC3
	.word	.LC3
	.word	1
	.byte	3
	.space	3
	.word	protocol_noralsy_alloc
	.word	protocol_noralsy_free
	.word	protocol_noralsy_get_data
	.word	protocol_noralsy_decoder_start
	.word	protocol_noralsy_decoder_feed
	.word	protocol_noralsy_encoder_start
	.word	protocol_noralsy_encoder_yield
	.space	4
	.word	protocol_noralsy_render_data
	.word	protocol_noralsy_render_brief_data
	.word	protocol_noralsy_write_data
