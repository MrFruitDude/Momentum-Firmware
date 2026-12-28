@ Main firmware build of lib/lfrfid/protocols/protocol_paradox.c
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
	.file	"protocol_paradox.c"
	.text
	.section	.text.protocol_paradox_get_data,"ax",%progbits
	.align	1
	.global	protocol_paradox_get_data
	.syntax unified
	.thumb
	.thumb_func
	.type	protocol_paradox_get_data, %function
protocol_paradox_get_data:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	adds	r0, r0, #25
	bx	lr
	.size	protocol_paradox_get_data, .-protocol_paradox_get_data
	.section	.text.protocol_paradox_alloc,"ax",%progbits
	.align	1
	.global	protocol_paradox_alloc
	.syntax unified
	.thumb
	.thumb_func
	.type	protocol_paradox_alloc, %function
protocol_paradox_alloc:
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
	.size	protocol_paradox_alloc, .-protocol_paradox_alloc
	.section	.text.protocol_paradox_free,"ax",%progbits
	.align	1
	.global	protocol_paradox_free
	.syntax unified
	.thumb
	.thumb_func
	.type	protocol_paradox_free, %function
protocol_paradox_free:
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
	.size	protocol_paradox_free, .-protocol_paradox_free
	.section	.text.protocol_paradox_decoder_start,"ax",%progbits
	.align	1
	.global	protocol_paradox_decoder_start
	.syntax unified
	.thumb
	.thumb_func
	.type	protocol_paradox_decoder_start, %function
protocol_paradox_decoder_start:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	movs	r2, #13
	movs	r1, #0
	adds	r0, r0, #12
	b	memset
	.size	protocol_paradox_decoder_start, .-protocol_paradox_decoder_start
	.section	.text.protocol_paradox_decode,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	protocol_paradox_decode, %function
protocol_paradox_decode:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, lr}
	mov	r6, r0
	mov	r4, r1
	movs	r5, #8
.L8:
	movs	r2, #2
	mov	r1, r5
	mov	r0, r6
	bl	bit_lib_get_bits
	cmp	r0, #1
	bne	.L6
	movs	r2, #0
.L10:
	movs	r1, #6
	mov	r0, r4
	bl	bit_lib_push_bit
.L7:
	adds	r5, r5, #2
	cmp	r5, #96
	bne	.L8
	mov	r0, r4
	movs	r2, #0
	movs	r1, #6
	bl	bit_lib_push_bit
	mov	r0, r4
	movs	r2, #0
	movs	r1, #6
	bl	bit_lib_push_bit
	mov	r0, r4
	movs	r2, #0
	movs	r1, #6
	bl	bit_lib_push_bit
	mov	r0, r4
	movs	r2, #0
	pop	{r4, r5, r6, lr}
	movs	r1, #6
	b	bit_lib_push_bit
.L6:
	movs	r2, #2
	mov	r1, r5
	mov	r0, r6
	bl	bit_lib_get_bits
	cmp	r0, #2
	bne	.L7
	movs	r2, #1
	b	.L10
	.size	protocol_paradox_decode, .-protocol_paradox_decode
	.section	.text.protocol_paradox_decoder_feed,"ax",%progbits
	.align	1
	.global	protocol_paradox_decoder_feed
	.syntax unified
	.thumb
	.thumb_func
	.type	protocol_paradox_decoder_feed, %function
protocol_paradox_decoder_feed:
	@ args = 0, pretend = 0, frame = 8
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r2, r3, r4, r5, r6, r7, r8, lr}
	add	r3, sp, #12
	str	r3, [sp]
	mov	r4, r0
	add	r3, sp, #11
	ldr	r0, [r0]
	bl	fsk_demod_feed
	ldr	r3, [sp, #12]
	cbnz	r3, .L18
.L17:
	movs	r0, #0
.L13:
	add	sp, sp, #16
	@ sp needed
	pop	{r4, r5, r6, r7, r8, pc}
.L14:
	adds	r7, r7, #1
.L12:
	ldr	r3, [sp, #12]
	cmp	r3, r7
	bls	.L17
	ldrb	r2, [sp, #11]	@ zero_extendqisi2
	movs	r1, #13
	mov	r0, r6
	bl	bit_lib_push_bit
	ldrb	r3, [r4, #12]	@ zero_extendqisi2
	cmp	r3, #15
	bne	.L14
	ldrb	r3, [r4, #24]	@ zero_extendqisi2
	cmp	r3, #15
	bne	.L14
	movs	r5, #8
.L15:
	mov	r1, r5
	mov	r0, r6
	bl	bit_lib_get_bit
	adds	r1, r5, #1
	mov	r8, r0
	mov	r0, r6
	bl	bit_lib_get_bit
	cmp	r8, r0
	beq	.L14
	adds	r5, r5, #2
	cmp	r5, #96
	bne	.L15
	mov	r0, r6
	add	r1, r4, #25
	bl	protocol_paradox_decode
	movs	r0, #1
	b	.L13
.L18:
	movs	r7, #0
	add	r6, r4, #12
	b	.L12
	.size	protocol_paradox_decoder_feed, .-protocol_paradox_decoder_feed
	.section	.text.protocol_paradox_encode,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	protocol_paradox_encode, %function
protocol_paradox_encode:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, lr}
	mov	r5, r1
	mov	r6, r0
	movs	r3, #8
	movs	r2, #15
	movs	r1, #0
	mov	r0, r5
	bl	bit_lib_set_bits
	movs	r4, #0
.L23:
	mov	r1, r4
	mov	r0, r6
	bl	bit_lib_get_bit
	lsls	r1, r4, #1
	adds	r1, r1, #8
	movs	r3, #2
	cbz	r0, .L21
	mov	r2, r3
.L25:
	mov	r0, r5
	adds	r4, r4, #1
	bl	bit_lib_set_bits
	cmp	r4, #44
	bne	.L23
	pop	{r4, r5, r6, pc}
.L21:
	movs	r2, #1
	b	.L25
	.size	protocol_paradox_encode, .-protocol_paradox_encode
	.section	.text.protocol_paradox_encoder_start,"ax",%progbits
	.align	1
	.global	protocol_paradox_encoder_start
	.syntax unified
	.thumb
	.thumb_func
	.type	protocol_paradox_encoder_start, %function
protocol_paradox_encoder_start:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	add	r1, r0, #12
	mov	r4, r0
	adds	r0, r0, #25
	bl	protocol_paradox_encode
	movs	r3, #0
	ldr	r0, [r4, #4]
	strb	r3, [r4, #8]
	bl	fsk_osc_reset
	movs	r0, #1
	pop	{r4, pc}
	.size	protocol_paradox_encoder_start, .-protocol_paradox_encoder_start
	.section	.text.protocol_paradox_encoder_yield,"ax",%progbits
	.align	1
	.global	protocol_paradox_encoder_yield
	.syntax unified
	.thumb
	.thumb_func
	.type	protocol_paradox_encoder_yield, %function
protocol_paradox_encoder_yield:
	@ args = 0, pretend = 0, frame = 8
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r4, lr}
	mov	r4, r0
	ldrb	r1, [r0, #8]	@ zero_extendqisi2
	adds	r0, r0, #12
	bl	bit_lib_get_bit
	add	r3, sp, #4
	mov	r1, r0
	add	r2, sp, #3
	ldr	r0, [r4, #4]
	bl	fsk_osc_next_half
	cbz	r0, .L28
	ldrb	r3, [r4, #8]	@ zero_extendqisi2
	movs	r2, #96
	adds	r3, r3, #1
	udiv	r1, r3, r2
	mls	r3, r2, r1, r3
	strb	r3, [r4, #8]
.L28:
	ldrb	r0, [sp, #3]	@ zero_extendqisi2
	ldr	r3, [sp, #4]
	adds	r0, r0, #1
	bic	r3, r3, #-1073741824
	orr	r0, r3, r0, lsl #30
	add	sp, sp, #8
	@ sp needed
	pop	{r4, pc}
	.size	protocol_paradox_encoder_yield, .-protocol_paradox_encoder_yield
	.section	.text.protocol_paradox_calculate_checksum,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	protocol_paradox_calculate_checksum, %function
protocol_paradox_calculate_checksum:
	@ args = 0, pretend = 0, frame = 24
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	sub	sp, sp, #40
	movs	r4, #0
	lsrs	r3, r1, #8
	mov	r2, r4
	strb	r0, [sp, #22]
	strb	r1, [sp, #24]
	add	r0, sp, #28
	movs	r1, #9
	strb	r3, [sp, #23]
	strh	r4, [sp, #20]	@ movhi
	bl	bit_lib_push_bit
	mov	r2, r4
	movs	r1, #9
	add	r0, sp, #28
	bl	bit_lib_push_bit
	mov	r2, r4
	movs	r1, #9
	add	r0, sp, #28
	bl	bit_lib_push_bit
	mov	r2, r4
	movs	r1, #9
	add	r0, sp, #28
	bl	bit_lib_push_bit
	movs	r4, #6
.L35:
	mov	r1, r4
	add	r0, sp, #20
	bl	bit_lib_get_bit
	mov	r2, r0
	cbz	r0, .L33
	movs	r2, #1
	movs	r1, #9
	add	r0, sp, #28
	bl	bit_lib_push_bit
	movs	r2, #0
.L37:
	movs	r1, #9
	add	r0, sp, #28
	adds	r4, r4, #1
	bl	bit_lib_push_bit
	cmp	r4, #40
	bne	.L35
	movs	r3, #1
	movs	r2, #6
	strd	r3, r2, [sp, #4]
	str	r3, [sp]
	movs	r2, #49
	movs	r3, #0
	movs	r1, #9
	add	r0, sp, #28
	bl	bit_lib_crc8
	uxtb	r0, r0
	add	sp, sp, #40
	@ sp needed
	pop	{r4, pc}
.L33:
	movs	r1, #9
	add	r0, sp, #28
	bl	bit_lib_push_bit
	movs	r2, #1
	b	.L37
	.size	protocol_paradox_calculate_checksum, .-protocol_paradox_calculate_checksum
	.section	.rodata.protocol_paradox_render_data.str1.1,"aMS",%progbits,1
.LC0:
	.ascii	"FC: %hhu\012Card: %hu\012CRC: %hhu\012Calc CRC: %hh"
	.ascii	"u\000"
.LC1:
	.ascii	"\012CRC Mismatch, Invalid Card!\000"
	.section	.text.protocol_paradox_render_data,"ax",%progbits
	.align	1
	.global	protocol_paradox_render_data
	.syntax unified
	.thumb
	.thumb_func
	.type	protocol_paradox_render_data, %function
protocol_paradox_render_data:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r4, r5, r6, r7, r8, lr}
	add	r4, r0, #25
	mov	r5, r1
	movs	r2, #8
	movs	r1, #10
	mov	r0, r4
	bl	bit_lib_get_bits
	movs	r2, #16
	mov	r7, r0
	movs	r1, #18
	mov	r0, r4
	bl	bit_lib_get_bits_16
	movs	r2, #8
	mov	r8, r0
	movs	r1, #34
	mov	r0, r4
	bl	bit_lib_get_bits_16
	mov	r1, r8
	uxtb	r6, r0
	mov	r0, r7
	bl	protocol_paradox_calculate_checksum
	ldr	r1, .L40
	strd	r6, r0, [sp]
	mov	r4, r0
	mov	r3, r8
	mov	r2, r7
	mov	r0, r5
	bl	furi_string_printf
	cmp	r6, r4
	beq	.L38
	ldr	r1, .L40+4
	mov	r0, r5
	add	sp, sp, #8
	@ sp needed
	pop	{r4, r5, r6, r7, r8, lr}
	b	furi_string_cat_str
.L38:
	add	sp, sp, #8
	@ sp needed
	pop	{r4, r5, r6, r7, r8, pc}
.L41:
	.align	2
.L40:
	.word	.LC0
	.word	.LC1
	.size	protocol_paradox_render_data, .-protocol_paradox_render_data
	.section	.rodata.protocol_paradox_render_brief_data.str1.1,"aMS",%progbits,1
.LC2:
	.ascii	"FC: %hhu; Card: %hu\000"
	.section	.text.protocol_paradox_render_brief_data,"ax",%progbits
	.align	1
	.global	protocol_paradox_render_brief_data
	.syntax unified
	.thumb
	.thumb_func
	.type	protocol_paradox_render_brief_data, %function
protocol_paradox_render_brief_data:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, r8, lr}
	add	r4, r0, #25
	mov	r5, r1
	movs	r2, #8
	movs	r1, #10
	mov	r0, r4
	bl	bit_lib_get_bits
	movs	r2, #16
	mov	r6, r0
	movs	r1, #18
	mov	r0, r4
	bl	bit_lib_get_bits_16
	movs	r2, #8
	mov	r7, r0
	movs	r1, #34
	mov	r0, r4
	bl	bit_lib_get_bits_16
	mov	r1, r7
	mov	r4, r0
	mov	r0, r6
	bl	protocol_paradox_calculate_checksum
	uxtb	r4, r4
	mov	r8, r0
	ldr	r1, .L44
	mov	r3, r7
	mov	r2, r6
	mov	r0, r5
	bl	furi_string_printf
	cmp	r4, r8
	beq	.L42
	mov	r0, r5
	ldr	r1, .L44+4
	pop	{r4, r5, r6, r7, r8, lr}
	b	furi_string_cat_str
.L42:
	pop	{r4, r5, r6, r7, r8, pc}
.L45:
	.align	2
.L44:
	.word	.LC2
	.word	.LC1
	.size	protocol_paradox_render_brief_data, .-protocol_paradox_render_brief_data
	.section	.text.protocol_paradox_write_data,"ax",%progbits
	.align	1
	.global	protocol_paradox_write_data
	.syntax unified
	.thumb
	.thumb_func
	.type	protocol_paradox_write_data, %function
protocol_paradox_write_data:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, lr}
	add	r4, r0, #12
	add	r6, r0, #25
	mov	r5, r1
	mov	r0, r6
	mov	r1, r4
	bl	protocol_paradox_encode
	mov	r1, r6
	mov	r0, r4
	bl	protocol_paradox_decode
	mov	r1, r4
	mov	r0, r6
	bl	protocol_paradox_encode
	ldrb	r1, [r5]	@ zero_extendqisi2
	cbnz	r1, .L48
	ldr	r3, .L49
	str	r3, [r5, #4]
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
	movs	r3, #4
	str	r0, [r5, #16]
	str	r3, [r5, #36]
	movs	r0, #1
.L47:
	pop	{r4, r5, r6, pc}
.L48:
	movs	r0, #0
	b	.L47
.L50:
	.align	2
.L49:
	.word	1077344
	.size	protocol_paradox_write_data, .-protocol_paradox_write_data
	.global	protocol_paradox
	.section	.rodata.str1.1,"aMS",%progbits,1
.LC3:
	.ascii	"Paradox\000"
	.section	.rodata.protocol_paradox,"a"
	.align	2
	.type	protocol_paradox, %object
	.size	protocol_paradox, 64
protocol_paradox:
	.word	6
	.word	.LC3
	.word	.LC3
	.word	1
	.byte	3
	.space	3
	.word	protocol_paradox_alloc
	.word	protocol_paradox_free
	.word	protocol_paradox_get_data
	.word	protocol_paradox_decoder_start
	.word	protocol_paradox_decoder_feed
	.word	protocol_paradox_encoder_start
	.word	protocol_paradox_encoder_yield
	.space	4
	.word	protocol_paradox_render_data
	.word	protocol_paradox_render_brief_data
	.word	protocol_paradox_write_data
