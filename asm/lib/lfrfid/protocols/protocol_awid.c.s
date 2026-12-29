@ Main firmware build of lib/lfrfid/protocols/protocol_awid.c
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
	.file	"protocol_awid.c"
	.text
	.section	.text.protocol_awid_get_data,"ax",%progbits
	.align	1
	.global	protocol_awid_get_data
	.syntax unified
	.thumb
	.thumb_func
	.type	protocol_awid_get_data, %function
protocol_awid_get_data:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	adds	r0, r0, #25
	bx	lr
	.size	protocol_awid_get_data, .-protocol_awid_get_data
	.section	.text.protocol_awid_alloc,"ax",%progbits
	.align	1
	.global	protocol_awid_alloc
	.syntax unified
	.thumb
	.thumb_func
	.type	protocol_awid_alloc, %function
protocol_awid_alloc:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	movs	r0, #36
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
	.size	protocol_awid_alloc, .-protocol_awid_alloc
	.section	.text.protocol_awid_free,"ax",%progbits
	.align	1
	.global	protocol_awid_free
	.syntax unified
	.thumb
	.thumb_func
	.type	protocol_awid_free, %function
protocol_awid_free:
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
	.size	protocol_awid_free, .-protocol_awid_free
	.section	.text.protocol_awid_decoder_start,"ax",%progbits
	.align	1
	.global	protocol_awid_decoder_start
	.syntax unified
	.thumb
	.thumb_func
	.type	protocol_awid_decoder_start, %function
protocol_awid_decoder_start:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	movs	r2, #13
	movs	r1, #0
	adds	r0, r0, #12
	b	memset
	.size	protocol_awid_decoder_start, .-protocol_awid_decoder_start
	.section	.text.protocol_awid_decoder_feed,"ax",%progbits
	.align	1
	.global	protocol_awid_decoder_feed
	.syntax unified
	.thumb
	.thumb_func
	.type	protocol_awid_decoder_feed, %function
protocol_awid_decoder_feed:
	@ args = 0, pretend = 0, frame = 8
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, lr}
	sub	sp, sp, #20
	add	r3, sp, #12
	str	r3, [sp]
	mov	r4, r0
	add	r3, sp, #11
	ldr	r0, [r0]
	bl	fsk_demod_feed
	ldr	r3, [sp, #12]
	cmp	r3, #0
	bne	.L13
.L12:
	movs	r0, #0
.L7:
	add	sp, sp, #20
	@ sp needed
	pop	{r4, r5, r6, r7, pc}
.L10:
	adds	r6, r6, #1
.L6:
	ldr	r3, [sp, #12]
	cmp	r3, r6
	bls	.L12
	ldrb	r2, [sp, #11]	@ zero_extendqisi2
	movs	r1, #13
	mov	r0, r5
	bl	bit_lib_push_bit
	ldrb	r3, [r4, #12]	@ zero_extendqisi2
	cmp	r3, #1
	bne	.L10
	ldrb	r3, [r4, #24]	@ zero_extendqisi2
	cmp	r3, #1
	bne	.L10
	movs	r7, #4
	str	r7, [sp]
	movs	r2, #88
	movs	r1, #8
	mov	r0, r5
	bl	bit_lib_test_parity
	cmp	r0, #0
	bne	.L10
	mov	r3, r7
	movs	r2, #88
	movs	r1, #8
	mov	r0, r5
	bl	bit_lib_remove_bit_every_nth
	movs	r2, #8
	mov	r1, r2
	mov	r0, r5
	bl	bit_lib_get_bits
	cmp	r0, #26
	beq	.L9
	sub	r3, r0, #34
	uxtb	r3, r3
	cmp	r3, #16
	bhi	.L10
	ldr	r2, .L20
	lsr	r3, r2, r3
	lsls	r3, r3, #31
	bpl	.L10
.L9:
	movs	r3, #8
	str	r3, [sp]
	add	r0, r4, #25
	mov	r3, r5
	movs	r2, #66
	movs	r1, #0
	bl	bit_lib_copy_bits
	movs	r0, #1
	b	.L7
.L13:
	movs	r6, #0
	add	r5, r4, #12
	b	.L6
.L21:
	.align	2
.L20:
	.word	65549
	.size	protocol_awid_decoder_feed, .-protocol_awid_decoder_feed
	.section	.text.protocol_awid_encode,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	protocol_awid_encode, %function
protocol_awid_encode:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, r6, r7, lr}
	mov	r6, r1
	movs	r2, #13
	movs	r1, #0
	mov	r7, r0
	mov	r0, r6
	bl	memset
	movs	r3, #8
	movs	r2, #1
	movs	r1, #0
	mov	r0, r6
	bl	bit_lib_set_bits
	movs	r4, #0
.L23:
	movs	r2, #3
	add	r1, r4, r4, lsl #1
	mov	r0, r7
	bl	bit_lib_get_bits
	lsls	r5, r0, #1
	uxtb	r5, r5
	movs	r1, #1
	mov	r0, r5
	bl	bit_lib_test_parity_32
	lsls	r1, r4, #2
	orr	r2, r0, r5
	movs	r3, #4
	uxtb	r2, r2
	adds	r1, r1, #8
	mov	r0, r6
	adds	r4, r4, #1
	bl	bit_lib_set_bits
	cmp	r4, #22
	bne	.L23
	pop	{r3, r4, r5, r6, r7, pc}
	.size	protocol_awid_encode, .-protocol_awid_encode
	.section	.text.protocol_awid_encoder_start,"ax",%progbits
	.align	1
	.global	protocol_awid_encoder_start
	.syntax unified
	.thumb
	.thumb_func
	.type	protocol_awid_encoder_start, %function
protocol_awid_encoder_start:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	add	r1, r0, #12
	mov	r4, r0
	adds	r0, r0, #25
	bl	protocol_awid_encode
	movs	r3, #0
	ldr	r0, [r4, #4]
	strb	r3, [r4, #8]
	bl	fsk_osc_reset
	movs	r0, #1
	pop	{r4, pc}
	.size	protocol_awid_encoder_start, .-protocol_awid_encoder_start
	.section	.text.protocol_awid_encoder_yield,"ax",%progbits
	.align	1
	.global	protocol_awid_encoder_yield
	.syntax unified
	.thumb
	.thumb_func
	.type	protocol_awid_encoder_yield, %function
protocol_awid_encoder_yield:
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
	cbz	r0, .L27
	ldrb	r3, [r4, #8]	@ zero_extendqisi2
	movs	r2, #96
	adds	r3, r3, #1
	udiv	r1, r3, r2
	mls	r3, r2, r1, r3
	strb	r3, [r4, #8]
.L27:
	ldrb	r0, [sp, #3]	@ zero_extendqisi2
	ldr	r3, [sp, #4]
	adds	r0, r0, #1
	bic	r3, r3, #-1073741824
	orr	r0, r3, r0, lsl #30
	add	sp, sp, #8
	@ sp needed
	pop	{r4, pc}
	.size	protocol_awid_encoder_yield, .-protocol_awid_encoder_yield
	.section	.rodata.protocol_awid_render_data.str1.1,"aMS",%progbits,1
.LC0:
	.ascii	"Format: %hhu\012\000"
.LC1:
	.ascii	"FC: %hhu\012Card: %hu\000"
.LC2:
	.ascii	"Data: \000"
.LC3:
	.ascii	"%02hhX\000"
	.section	.text.protocol_awid_render_data,"ax",%progbits
	.align	1
	.global	protocol_awid_render_data
	.syntax unified
	.thumb
	.thumb_func
	.type	protocol_awid_render_data, %function
protocol_awid_render_data:
	@ args = 0, pretend = 0, frame = 8
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, lr}
	ldrb	r6, [r0, #25]	@ zero_extendqisi2
	mov	r5, r1
	sub	sp, sp, #20
	ldr	r1, .L36
	mov	r4, r0
	mov	r2, r6
	mov	r0, r5
	bl	furi_string_printf
	cmp	r6, #26
	bne	.L32
	adds	r4, r4, #25
	movs	r3, #9
	str	r3, [sp]
	movs	r2, #8
	mov	r3, r4
	movs	r1, #0
	add	r0, sp, #13
	bl	bit_lib_copy_bits
	movs	r2, #8
	movs	r3, #17
	mov	r1, r2
	str	r3, [sp]
	add	r0, sp, #14
	mov	r3, r4
	bl	bit_lib_copy_bits
	movs	r3, #25
	str	r3, [sp]
	movs	r2, #8
	mov	r3, r4
	movs	r1, #0
	add	r0, sp, #14
	bl	bit_lib_copy_bits
	ldrh	r3, [sp, #14]
	ldrb	r2, [sp, #13]	@ zero_extendqisi2
	ldr	r1, .L36+4
	mov	r0, r5
	bl	furi_string_cat_printf
.L31:
	add	sp, sp, #20
	@ sp needed
	pop	{r4, r5, r6, r7, pc}
.L32:
	ldr	r1, .L36+8
	ldr	r7, .L36+12
	mov	r0, r5
	bl	furi_string_cat_printf
	add	r6, r4, #24
	adds	r4, r4, #33
.L34:
	ldrb	r2, [r6, #1]!	@ zero_extendqisi2
	mov	r1, r7
	mov	r0, r5
	bl	furi_string_cat_printf
	cmp	r6, r4
	bne	.L34
	b	.L31
.L37:
	.align	2
.L36:
	.word	.LC0
	.word	.LC1
	.word	.LC2
	.word	.LC3
	.size	protocol_awid_render_data, .-protocol_awid_render_data
	.section	.rodata.protocol_awid_render_brief_data.str1.1,"aMS",%progbits,1
.LC4:
	.ascii	"Format: %hhu\000"
.LC5:
	.ascii	"; FC: %hhu\012Card: %hu\000"
.LC6:
	.ascii	"\012Data: Unknown\000"
	.section	.text.protocol_awid_render_brief_data,"ax",%progbits
	.align	1
	.global	protocol_awid_render_brief_data
	.syntax unified
	.thumb
	.thumb_func
	.type	protocol_awid_render_brief_data, %function
protocol_awid_render_brief_data:
	@ args = 0, pretend = 0, frame = 8
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r2, r3, r4, r5, r6, lr}
	ldrb	r6, [r0, #25]	@ zero_extendqisi2
	mov	r5, r1
	mov	r4, r0
	ldr	r1, .L42
	mov	r2, r6
	mov	r0, r5
	bl	furi_string_printf
	cmp	r6, #26
	bne	.L39
	adds	r4, r4, #25
	movs	r3, #9
	str	r3, [sp]
	add	r0, sp, #13
	mov	r3, r4
	movs	r2, #8
	movs	r1, #0
	bl	bit_lib_copy_bits
	movs	r2, #8
	movs	r3, #17
	str	r3, [sp]
	mov	r1, r2
	mov	r3, r4
	add	r0, sp, #14
	bl	bit_lib_copy_bits
	movs	r3, #25
	str	r3, [sp]
	add	r0, sp, #14
	mov	r3, r4
	movs	r2, #8
	movs	r1, #0
	bl	bit_lib_copy_bits
	ldrh	r3, [sp, #14]
	ldrb	r2, [sp, #13]	@ zero_extendqisi2
	ldr	r1, .L42+4
	mov	r0, r5
	bl	furi_string_cat_printf
	add	sp, sp, #16
	@ sp needed
	pop	{r4, r5, r6, pc}
.L39:
	ldr	r1, .L42+8
	mov	r0, r5
	add	sp, sp, #16
	@ sp needed
	pop	{r4, r5, r6, lr}
	b	furi_string_cat_str
.L43:
	.align	2
.L42:
	.word	.LC4
	.word	.LC5
	.word	.LC6
	.size	protocol_awid_render_brief_data, .-protocol_awid_render_brief_data
	.section	.text.protocol_awid_write_data,"ax",%progbits
	.align	1
	.global	protocol_awid_write_data
	.syntax unified
	.thumb
	.thumb_func
	.type	protocol_awid_write_data, %function
protocol_awid_write_data:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r4, r5, r6, lr}
	ldrb	r3, [r0, #25]	@ zero_extendqisi2
	cmp	r3, #26
	mov	r5, r1
	beq	.L45
	subs	r3, r3, #34
	uxtb	r3, r3
	cmp	r3, #16
	bhi	.L46
	ldr	r2, .L52
	lsr	r3, r2, r3
	lsls	r3, r3, #31
	bmi	.L45
.L46:
	movs	r3, #26
	strb	r3, [r0, #25]
.L45:
	add	r4, r0, #12
	add	r6, r0, #25
	mov	r1, r4
	mov	r0, r6
	bl	protocol_awid_encode
	movs	r3, #4
	movs	r2, #88
	movs	r1, #8
	mov	r0, r4
	bl	bit_lib_remove_bit_every_nth
	movs	r3, #8
	str	r3, [sp]
	movs	r2, #66
	mov	r3, r4
	movs	r1, #0
	mov	r0, r6
	bl	bit_lib_copy_bits
	mov	r1, r4
	mov	r0, r6
	bl	protocol_awid_encode
	ldrb	r1, [r5]	@ zero_extendqisi2
	cbnz	r1, .L48
	ldr	r3, .L52+4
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
	add	sp, sp, #8
	@ sp needed
	pop	{r4, r5, r6, pc}
.L48:
	movs	r0, #0
	b	.L47
.L53:
	.align	2
.L52:
	.word	65549
	.word	1077344
	.size	protocol_awid_write_data, .-protocol_awid_write_data
	.global	protocol_awid
	.section	.rodata.str1.1,"aMS",%progbits,1
.LC7:
	.ascii	"AWID\000"
	.section	.rodata.protocol_awid,"a"
	.align	2
	.type	protocol_awid, %object
	.size	protocol_awid, 64
protocol_awid:
	.word	9
	.word	.LC7
	.word	.LC7
	.word	1
	.byte	3
	.space	3
	.word	protocol_awid_alloc
	.word	protocol_awid_free
	.word	protocol_awid_get_data
	.word	protocol_awid_decoder_start
	.word	protocol_awid_decoder_feed
	.word	protocol_awid_encoder_start
	.word	protocol_awid_encoder_yield
	.space	4
	.word	protocol_awid_render_data
	.word	protocol_awid_render_brief_data
	.word	protocol_awid_write_data
@ The same code is also used as:
	.global	protocol_pac_stanley_get_data
	.thumb_set	protocol_pac_stanley_get_data, protocol_awid_get_data
	.global	protocol_paradox_get_data
	.thumb_set	protocol_paradox_get_data, protocol_awid_get_data
	.global	protocol_hid_generic_alloc
	.thumb_set	protocol_hid_generic_alloc, protocol_awid_alloc
	.global	protocol_fdx_a_free
	.thumb_set	protocol_fdx_a_free, protocol_awid_free
	.global	protocol_h10301_free
	.thumb_set	protocol_h10301_free, protocol_awid_free
	.global	protocol_hid_ex_generic_free
	.thumb_set	protocol_hid_ex_generic_free, protocol_awid_free
	.global	protocol_hid_generic_free
	.thumb_set	protocol_hid_generic_free, protocol_awid_free
	.global	protocol_paradox_free
	.thumb_set	protocol_paradox_free, protocol_awid_free
	.global	protocol_pyramid_free
	.thumb_set	protocol_pyramid_free, protocol_awid_free
	.global	protocol_paradox_decoder_start
	.thumb_set	protocol_paradox_decoder_start, protocol_awid_decoder_start
	.global	protocol_paradox_encoder_yield
	.thumb_set	protocol_paradox_encoder_yield, protocol_awid_encoder_yield
