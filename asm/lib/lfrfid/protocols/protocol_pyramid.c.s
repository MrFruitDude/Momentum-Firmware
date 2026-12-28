@ Main firmware build of lib/lfrfid/protocols/protocol_pyramid.c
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
	.file	"protocol_pyramid.c"
	.text
	.section	.text.protocol_pyramid_get_data,"ax",%progbits
	.align	1
	.global	protocol_pyramid_get_data
	.syntax unified
	.thumb
	.thumb_func
	.type	protocol_pyramid_get_data, %function
protocol_pyramid_get_data:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	adds	r0, r0, #35
	bx	lr
	.size	protocol_pyramid_get_data, .-protocol_pyramid_get_data
	.section	.text.protocol_pyramid_alloc,"ax",%progbits
	.align	1
	.global	protocol_pyramid_alloc
	.syntax unified
	.thumb
	.thumb_func
	.type	protocol_pyramid_alloc, %function
protocol_pyramid_alloc:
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
	.size	protocol_pyramid_alloc, .-protocol_pyramid_alloc
	.section	.text.protocol_pyramid_free,"ax",%progbits
	.align	1
	.global	protocol_pyramid_free
	.syntax unified
	.thumb
	.thumb_func
	.type	protocol_pyramid_free, %function
protocol_pyramid_free:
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
	.size	protocol_pyramid_free, .-protocol_pyramid_free
	.section	.text.protocol_pyramid_decoder_start,"ax",%progbits
	.align	1
	.global	protocol_pyramid_decoder_start
	.syntax unified
	.thumb
	.thumb_func
	.type	protocol_pyramid_decoder_start, %function
protocol_pyramid_decoder_start:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	movs	r2, #19
	movs	r1, #0
	adds	r0, r0, #16
	b	memset
	.size	protocol_pyramid_decoder_start, .-protocol_pyramid_decoder_start
	.section	.text.protocol_pyramid_decode,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	protocol_pyramid_decode, %function
protocol_pyramid_decode:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r2, r4, r5, lr}
	add	r5, r0, #35
	mov	r4, r0
	movs	r3, #8
	mov	r0, r5
	movs	r2, #26
	movs	r1, #0
	bl	bit_lib_set_bits
	adds	r4, r4, #16
	movs	r2, #8
	movs	r3, #81
	str	r3, [sp]
	mov	r1, r2
	mov	r3, r4
	mov	r0, r5
	bl	bit_lib_copy_bits
	movs	r2, #16
	movs	r3, #89
	str	r3, [sp]
	mov	r1, r2
	mov	r3, r4
	mov	r0, r5
	bl	bit_lib_copy_bits
	add	sp, sp, #12
	@ sp needed
	pop	{r4, r5, pc}
	.size	protocol_pyramid_decode, .-protocol_pyramid_decode
	.section	.text.protocol_pyramid_decoder_feed,"ax",%progbits
	.align	1
	.global	protocol_pyramid_decoder_feed
	.syntax unified
	.thumb
	.thumb_func
	.type	protocol_pyramid_decoder_feed, %function
protocol_pyramid_decoder_feed:
	@ args = 0, pretend = 0, frame = 24
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, r8, r9, r10, fp, lr}
	sub	sp, sp, #44
	add	r3, sp, #20
	str	r3, [sp]
	mov	r7, r0
	add	r3, sp, #19
	ldr	r0, [r0]
	bl	fsk_demod_feed
	ldr	r6, [sp, #20]
	cmp	r6, #0
	bne	.L16
.L8:
	mov	r0, r6
	add	sp, sp, #44
	@ sp needed
	pop	{r4, r5, r6, r7, r8, r9, r10, fp, pc}
.L15:
	ldrb	r2, [sp, #19]	@ zero_extendqisi2
	movs	r1, #19
	mov	r0, r5
	bl	bit_lib_push_bit
	movs	r2, #16
	movs	r1, #0
	mov	r0, r5
	bl	bit_lib_get_bits_16
	cmp	r0, #1
	bne	.L11
	movs	r2, #8
	movs	r1, #16
	mov	r0, r5
	bl	bit_lib_get_bits
	cmp	r0, #1
	bne	.L11
	movs	r2, #16
	movs	r1, #128
	mov	r0, r5
	bl	bit_lib_get_bits_16
	cmp	r0, #1
	bne	.L11
	movs	r2, #8
	movs	r1, #136
	mov	r0, r5
	bl	bit_lib_get_bits
	cmp	r0, #1
	bne	.L11
	movs	r2, #8
	movs	r1, #120
	mov	r0, r5
	bl	bit_lib_get_bits
	movs	r3, #0
	strd	r3, r3, [sp, #24]
	add	r4, sp, #24
	mov	r10, r0
	str	r3, [sp, #32]
	strb	r3, [sp, #36]
	mov	r9, #16
	mov	fp, r4
.L12:
	mov	r1, r9
	movs	r2, #8
	mov	r0, r5
	bl	bit_lib_get_bits
	add	r9, r9, #8
	cmp	r9, #120
	strb	r0, [r4], #1
	bne	.L12
	movs	r3, #1
	movs	r4, #0
	strd	r3, r4, [sp, #4]
	str	r3, [sp]
	movs	r2, #49
	mov	r3, r4
	movs	r1, #13
	mov	r0, fp
	bl	bit_lib_crc8
	uxtb	r0, r0
	cmp	r10, r0
	bne	.L11
	movs	r3, #8
	mov	r2, r9
	mov	r1, r3
	mov	r0, r5
	bl	bit_lib_remove_bit_every_nth
.L14:
	mov	r1, r4
	mov	r0, r5
	bl	bit_lib_get_bit
	mov	r9, r0
	cbnz	r0, .L13
	adds	r4, r4, #1
	cmp	r4, #105
	bne	.L14
.L11:
	add	r8, r8, #1
.L7:
	ldr	r3, [sp, #20]
	cmp	r3, r8
	bhi	.L15
	b	.L8
.L13:
	rsb	r4, r4, #105
	uxtb	r4, r4
	cmp	r4, #26
	bne	.L11
	mov	r0, r7
	bl	protocol_pyramid_decode
	mov	r6, r9
	b	.L11
.L16:
	mov	r8, #0
	mov	r6, r8
	add	r5, r7, #16
	b	.L7
	.size	protocol_pyramid_decoder_feed, .-protocol_pyramid_decoder_feed
	.section	.text.protocol_pyramid_encoder_yield,"ax",%progbits
	.align	1
	.global	protocol_pyramid_encoder_yield
	.syntax unified
	.thumb
	.thumb_func
	.type	protocol_pyramid_encoder_yield, %function
protocol_pyramid_encoder_yield:
	@ args = 0, pretend = 0, frame = 8
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r4, lr}
	ldr	r3, [r0, #12]
	movs	r2, #0
	mov	r4, r0
	str	r2, [sp, #4]
	cbnz	r3, .L22
	ldrb	r1, [r0, #8]	@ zero_extendqisi2
	adds	r0, r0, #16
	bl	bit_lib_get_bit
	add	r2, sp, #4
	mov	r1, r0
	ldr	r0, [r4, #4]
	bl	fsk_osc_next
	cbz	r0, .L21
	ldrb	r3, [r4, #8]	@ zero_extendqisi2
	adds	r3, r3, #1
	and	r3, r3, #127
	strb	r3, [r4, #8]
.L21:
	ldr	r3, [sp, #4]
	lsrs	r3, r3, #1
	mov	r2, r3
	movs	r0, #2
.L20:
	bic	r3, r3, #-1073741824
	orr	r0, r3, r0, lsl #30
	str	r2, [r4, #12]
	add	sp, sp, #8
	@ sp needed
	pop	{r4, pc}
.L22:
	movs	r0, #1
	b	.L20
	.size	protocol_pyramid_encoder_yield, .-protocol_pyramid_encoder_yield
	.section	.rodata.protocol_pyramid_render_data.str1.1,"aMS",%progbits,1
.LC0:
	.ascii	"Format: %hhu\012\000"
.LC1:
	.ascii	"FC: %03hhu; Card: %05hu\000"
.LC2:
	.ascii	"Data: Unknown\000"
	.section	.text.protocol_pyramid_render_data,"ax",%progbits
	.align	1
	.global	protocol_pyramid_render_data
	.syntax unified
	.thumb
	.thumb_func
	.type	protocol_pyramid_render_data, %function
protocol_pyramid_render_data:
	@ args = 0, pretend = 0, frame = 8
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r2, r3, r4, r5, r6, lr}
	ldrb	r6, [r0, #35]	@ zero_extendqisi2
	mov	r5, r1
	mov	r4, r0
	ldr	r1, .L30
	mov	r2, r6
	mov	r0, r5
	bl	furi_string_printf
	cmp	r6, #26
	bne	.L27
	movs	r6, #8
	adds	r4, r4, #35
	mov	r3, r4
	mov	r2, r6
	add	r0, sp, #13
	str	r6, [sp]
	movs	r1, #0
	bl	bit_lib_copy_bits
	movs	r3, #16
	str	r3, [sp]
	mov	r2, r6
	mov	r3, r4
	mov	r1, r6
	add	r0, sp, #14
	bl	bit_lib_copy_bits
	movs	r3, #24
	str	r3, [sp]
	mov	r2, r6
	mov	r3, r4
	add	r0, sp, #14
	movs	r1, #0
	bl	bit_lib_copy_bits
	ldrh	r3, [sp, #14]
	ldrb	r2, [sp, #13]	@ zero_extendqisi2
	ldr	r1, .L30+4
	mov	r0, r5
	bl	furi_string_cat_printf
	add	sp, sp, #16
	@ sp needed
	pop	{r4, r5, r6, pc}
.L27:
	ldr	r1, .L30+8
	mov	r0, r5
	add	sp, sp, #16
	@ sp needed
	pop	{r4, r5, r6, lr}
	b	furi_string_cat_printf
.L31:
	.align	2
.L30:
	.word	.LC0
	.word	.LC1
	.word	.LC2
	.size	protocol_pyramid_render_data, .-protocol_pyramid_render_data
	.section	.text.protocol_pyramid_get_parity,"ax",%progbits
	.align	1
	.global	protocol_pyramid_get_parity
	.syntax unified
	.thumb
	.thumb_func
	.type	protocol_pyramid_get_parity, %function
protocol_pyramid_get_parity:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, r6, r7, lr}
	mov	r7, r0
	mov	r6, r1
	mov	r4, r2
	movs	r5, #0
.L33:
	cmp	r4, #0
	bgt	.L34
	and	r0, r5, #1
	subs	r0, r0, r6
	it	ne
	movne	r0, #1
	pop	{r3, r4, r5, r6, r7, pc}
.L34:
	subs	r4, r4, #1
	mov	r1, r4
	mov	r0, r7
	bl	bit_lib_get_bit
	add	r5, r5, r0
	b	.L33
	.size	protocol_pyramid_get_parity, .-protocol_pyramid_get_parity
	.section	.text.protocol_pyramid_add_wiegand_parity,"ax",%progbits
	.align	1
	.global	protocol_pyramid_add_wiegand_parity
	.syntax unified
	.thumb
	.thumb_func
	.type	protocol_pyramid_add_wiegand_parity, %function
protocol_pyramid_add_wiegand_parity:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r4, r5, r6, r7, r8, lr}
	lsr	r8, r3, #1
	mov	r7, r2
	mov	r5, r0
	mov	r6, r1
	mov	r2, r8
	movs	r1, #0
	mov	r0, r7
	mov	r4, r3
	bl	protocol_pyramid_get_parity
	mov	r1, r6
	mov	r2, r0
	mov	r0, r5
	bl	bit_lib_set_bit
	movs	r3, #0
	str	r3, [sp]
	mov	r2, r4
	mov	r3, r7
	adds	r1, r6, #1
	mov	r0, r5
	bl	bit_lib_copy_bits
	mov	r2, r8
	adds	r0, r7, r2
	movs	r1, #1
	bl	protocol_pyramid_get_parity
	adds	r1, r4, r6
	mov	r2, r0
	adds	r1, r1, #1
	mov	r0, r5
	add	sp, sp, #8
	@ sp needed
	pop	{r4, r5, r6, r7, r8, lr}
	b	bit_lib_set_bit
	.size	protocol_pyramid_add_wiegand_parity, .-protocol_pyramid_add_wiegand_parity
	.section	.text.protocol_pyramid_encode,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	protocol_pyramid_encode, %function
protocol_pyramid_encode:
	@ args = 0, pretend = 0, frame = 40
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, lr}
	add	r7, r0, #16
	sub	sp, sp, #60
	movs	r4, #16
	mov	r5, r0
	movs	r2, #19
	movs	r1, #0
	mov	r0, r7
	bl	memset
	mov	r2, r4
	movs	r1, #0
	add	r0, sp, #40
	movs	r6, #8
	bl	memset
	adds	r5, r5, #35
	movs	r2, #1
	movs	r1, #79
	add	r0, sp, #40
	bl	bit_lib_set_bit
	movs	r1, #0
	mov	r3, r5
	mov	r2, r6
	str	r6, [sp]
	add	r0, sp, #20
	strh	r1, [sp, #20]	@ movhi
	strb	r1, [sp, #22]
	bl	bit_lib_copy_bits
	mov	r3, r5
	mov	r1, r6
	mov	r2, r4
	add	r0, sp, #20
	str	r4, [sp]
	bl	bit_lib_copy_bits
	movs	r3, #24
	add	r2, sp, #20
	movs	r1, #80
	add	r0, sp, #40
	bl	protocol_pyramid_add_wiegand_parity
	movs	r3, #1
	strd	r6, r3, [sp, #4]
	movs	r3, #102
	str	r3, [sp]
	mov	r1, r6
	mov	r3, r6
	mov	r2, r7
	add	r0, sp, #40
	bl	bit_lib_add_parity
	add	r5, sp, #24
	mov	r6, r5
.L37:
	mov	r1, r4
	movs	r2, #8
	mov	r0, r7
	bl	bit_lib_get_bits
	adds	r4, r4, #8
	cmp	r4, #120
	strb	r0, [r5], #1
	bne	.L37
	movs	r2, #1
	movs	r3, #0
	strd	r2, r3, [sp, #4]
	str	r2, [sp]
	movs	r1, #13
	movs	r2, #49
	mov	r0, r6
	bl	bit_lib_crc8
	movs	r3, #8
	uxtb	r2, r0
	mov	r1, r4
	mov	r0, r7
	bl	bit_lib_set_bits
	add	sp, sp, #60
	@ sp needed
	pop	{r4, r5, r6, r7, pc}
	.size	protocol_pyramid_encode, .-protocol_pyramid_encode
	.section	.text.protocol_pyramid_encoder_start,"ax",%progbits
	.align	1
	.global	protocol_pyramid_encoder_start
	.syntax unified
	.thumb
	.thumb_func
	.type	protocol_pyramid_encoder_start, %function
protocol_pyramid_encoder_start:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, lr}
	movs	r2, #0
	strb	r2, [r0, #8]
	str	r2, [r0, #12]
	bl	protocol_pyramid_encode
	movs	r0, #1
	pop	{r3, pc}
	.size	protocol_pyramid_encoder_start, .-protocol_pyramid_encoder_start
	.section	.text.protocol_pyramid_write_data,"ax",%progbits
	.align	1
	.global	protocol_pyramid_write_data
	.syntax unified
	.thumb
	.thumb_func
	.type	protocol_pyramid_write_data, %function
protocol_pyramid_write_data:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, lr}
	mov	r6, r0
	mov	r4, r1
	add	r5, r6, #16
	bl	protocol_pyramid_encode
	movs	r3, #8
	mov	r1, r3
	movs	r2, #120
	mov	r0, r5
	bl	bit_lib_remove_bit_every_nth
	mov	r0, r6
	bl	protocol_pyramid_decode
	mov	r0, r6
	bl	protocol_pyramid_encoder_start
	ldrb	r1, [r4]	@ zero_extendqisi2
	cbnz	r1, .L42
	ldr	r3, .L43
	str	r3, [r4, #4]
	movs	r2, #32
	mov	r0, r5
	bl	bit_lib_get_bits_32
	movs	r2, #32
	mov	r1, r2
	str	r0, [r4, #8]
	mov	r0, r5
	bl	bit_lib_get_bits_32
	movs	r2, #32
	str	r0, [r4, #12]
	movs	r1, #64
	mov	r0, r5
	bl	bit_lib_get_bits_32
	movs	r2, #32
	str	r0, [r4, #16]
	movs	r1, #96
	mov	r0, r5
	bl	bit_lib_get_bits_32
	movs	r3, #5
	str	r0, [r4, #20]
	str	r3, [r4, #36]
	movs	r0, #1
.L41:
	pop	{r4, r5, r6, pc}
.L42:
	movs	r0, #0
	b	.L41
.L44:
	.align	2
.L43:
	.word	1077376
	.size	protocol_pyramid_write_data, .-protocol_pyramid_write_data
	.global	protocol_pyramid
	.section	.rodata.str1.1,"aMS",%progbits,1
.LC3:
	.ascii	"Pyramid\000"
.LC4:
	.ascii	"Farpointe\000"
	.section	.rodata.protocol_pyramid,"a"
	.align	2
	.type	protocol_pyramid, %object
	.size	protocol_pyramid, 64
protocol_pyramid:
	.word	4
	.word	.LC3
	.word	.LC4
	.word	1
	.byte	3
	.space	3
	.word	protocol_pyramid_alloc
	.word	protocol_pyramid_free
	.word	protocol_pyramid_get_data
	.word	protocol_pyramid_decoder_start
	.word	protocol_pyramid_decoder_feed
	.word	protocol_pyramid_encoder_start
	.word	protocol_pyramid_encoder_yield
	.space	4
	.word	protocol_pyramid_render_data
	.word	protocol_pyramid_render_data
	.word	protocol_pyramid_write_data
