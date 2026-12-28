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
	.section	.text.protocol_gproxii_alloc,"ax",%progbits
	.align	1
	.global	protocol_gproxii_alloc
	.syntax unified
	.thumb
	.thumb_func
	.type	protocol_gproxii_alloc, %function
protocol_gproxii_alloc:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	movs	r0, #32
	b	malloc
	.size	protocol_gproxii_alloc, .-protocol_gproxii_alloc
	.section	.text.protocol_gproxii_free,"ax",%progbits
	.align	1
	.global	protocol_gproxii_free
	.syntax unified
	.thumb
	.thumb_func
	.type	protocol_gproxii_free, %function
protocol_gproxii_free:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	b	free
	.size	protocol_gproxii_free, .-protocol_gproxii_free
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
	.section	.text.protocol_gproxii_write_data,"ax",%progbits
	.align	1
	.global	protocol_gproxii_write_data
	.syntax unified
	.thumb
	.thumb_func
	.type	protocol_gproxii_write_data, %function
protocol_gproxii_write_data:
	@ args = 0, pretend = 0, frame = 16
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r2, r3, r4, r5, r6, r7, r8, lr}
	mov	r5, r1
	ldrb	r1, [r1]	@ zero_extendqisi2
	cbnz	r1, .L14
	ldr	r3, .L20
	str	r3, [r5, #4]
	add	r4, r0, #20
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
.L15:
	movs	r0, #1
.L16:
	add	sp, sp, #16
	@ sp needed
	pop	{r4, r5, r6, r7, r8, pc}
.L14:
	cmp	r1, #1
	mov	r4, #0
	bne	.L18
	strd	r4, r4, [sp, #4]
	ldr	r3, .L20+4
	str	r3, [r5, #20]
	str	r4, [sp, #12]
	add	r6, r0, #20
.L17:
	ubfx	r7, r4, #5, #3
	add	r3, sp, #16
	add	r7, r3, r7, lsl #2
	rsb	r1, r4, #95
	ldr	r3, [r7, #-12]
	mov	r0, r6
	lsl	r8, r3, #1
	bl	bit_lib_get_bit
	adds	r4, r4, #1
	orr	r0, r0, r8
	eor	r0, r0, #1
	cmp	r4, #96
	str	r0, [r7, #-12]
	bne	.L17
	ldr	r3, [sp, #12]
	str	r3, [r5, #24]
	ldr	r3, [sp, #8]
	str	r3, [r5, #28]
	ldr	r3, [sp, #4]
	str	r3, [r5, #32]
	movs	r3, #240
	strh	r3, [r5, #68]	@ movhi
	b	.L15
.L18:
	mov	r0, r4
	b	.L16
.L21:
	.align	2
.L20:
	.word	1376352
	.word	114847
	.size	protocol_gproxii_write_data, .-protocol_gproxii_write_data
	.section	.text.wiegand_check,"ax",%progbits
	.align	1
	.global	wiegand_check
	.syntax unified
	.thumb
	.thumb_func
	.type	wiegand_check, %function
wiegand_check:
	@ args = 4, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, r6, r7, lr}
	mov	r5, r0
	ldr	r0, [sp, #24]
	cmp	r0, #26
	beq	.L33
	cmp	r0, #36
	beq	.L34
	mov	ip, #0
	.syntax unified
	sukima234:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L33:
	movs	r0, #12
	movs	r4, #0
.L23:
	rsb	ip, r0, #32
	sub	r7, r0, #32
	lsr	r6, r5, r0
	lsl	ip, r1, ip
	orr	r6, r6, ip
	lsr	r7, r1, r7
	orrs	r6, r6, r7
	lsls	r6, r6, #31
	it	mi
	addmi	r4, r4, #1
	add	r0, r0, #1
	it	mi
	uxtbmi	r4, r4
	cmp	r0, #24
	bne	.L23
	and	r4, r4, #1
	cmp	r4, r2
	mov	r0, #0
	bne	.L27
	movs	r2, #1
.L29:
	rsb	r7, r0, #32
	sub	r6, r0, #32
	lsr	r4, r5, r0
	lsl	r7, r1, r7
	orrs	r4, r4, r7
	lsr	r6, r1, r6
	orrs	r4, r4, r6
	lsls	r7, r4, #31
	it	mi
	addmi	r2, r2, #1
	add	r0, r0, #1
	it	mi
	uxtbmi	r2, r2
	cmp	r0, #12
	bne	.L29
.L42:
	and	r2, r2, #1
	subs	r3, r2, r3
	rsbs	r0, r3, #0
	adcs	r0, r0, r3
.L27:
	pop	{r3, r4, r5, r6, r7, pc}
.L34:
	movs	r0, #17
	movs	r4, #0
.L24:
	rsb	ip, r0, #32
	sub	r7, r0, #32
	lsr	r6, r5, r0
	lsl	ip, r1, ip
	orr	r6, r6, ip
	lsr	r7, r1, r7
	orrs	r6, r6, r7
	lsls	r6, r6, #31
	it	mi
	addmi	r4, r4, #1
	add	r0, r0, #1
	it	mi
	uxtbmi	r4, r4
	cmp	r0, #34
	bne	.L24
	and	r4, r4, #1
	cmp	r4, r2
	mov	r0, #0
	bne	.L27
	movs	r2, #1
.L32:
	rsb	r7, r0, #32
	sub	r6, r0, #32
	lsr	r4, r5, r0
	lsl	r7, r1, r7
	orrs	r4, r4, r7
	lsr	r6, r1, r6
	orrs	r4, r4, r6
	lsls	r4, r4, #31
	it	mi
	addmi	r2, r2, #1
	add	r0, r0, #1
	it	mi
	uxtbmi	r2, r2
	cmp	r0, #17
	bne	.L32
	b	.L42
	.size	wiegand_check, .-wiegand_check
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
	mov	r5, r0
	movs	r2, #6
	movs	r1, #0
	mov	r0, r6
	bl	bit_lib_get_bits
	cmp	r0, #62
	beq	.L44
.L46:
	movs	r0, #0
.L45:
	add	sp, sp, #8
	@ sp needed
	pop	{r4, r5, r6, r7, r8, pc}
.L44:
	movs	r7, #5
	str	r7, [sp]
	movs	r3, #2
	movs	r2, #90
	movs	r1, #6
	mov	r0, r6
	bl	bit_lib_test_parity
	cmp	r0, #0
	beq	.L46
	add	r4, r5, #8
	movs	r3, #6
	str	r3, [sp]
	movs	r2, #90
	mov	r3, r6
	movs	r1, #0
	mov	r0, r4
	bl	bit_lib_copy_bits
	mov	r3, r7
	movs	r2, #90
	movs	r1, #0
	mov	r0, r4
	bl	bit_lib_remove_bit_every_nth
	adds	r6, r5, #7
	add	r7, r5, #16
.L47:
	ldrb	r0, [r6, #1]!	@ zero_extendqisi2
	bl	bit_lib_reverse_8_fast
	cmp	r6, r7
	strb	r0, [r6]
	bne	.L47
	ldrb	r1, [r5, #8]	@ zero_extendqisi2
	mov	r3, r4
.L48:
	ldrb	r2, [r3, #1]!	@ zero_extendqisi2
	eors	r2, r2, r1
	cmp	r3, r7
	strb	r2, [r3]
	bne	.L48
	movs	r2, #6
	movs	r1, #8
	mov	r0, r4
	bl	bit_lib_get_bits
	cmp	r0, #26
	mov	r5, r0
	bne	.L49
	movs	r2, #24
	movs	r1, #33
	mov	r0, r4
	bl	bit_lib_get_bits_64
	movs	r2, #1
	mov	r7, r0
	mov	r6, r1
	mov	r0, r4
	movs	r1, #32
	bl	bit_lib_get_bits
	movs	r2, #1
	mov	r8, r0
	movs	r1, #57
.L55:
	mov	r0, r4
	bl	bit_lib_get_bits
	subs	r3, r0, #0
	it	ne
	movne	r3, #1
	subs	r2, r8, #0
	str	r5, [sp]
	it	ne
	movne	r2, #1
	mov	r0, r7
	mov	r1, r6
	bl	wiegand_check
	b	.L45
.L49:
	cmp	r0, #36
	bne	.L46
	movs	r2, #34
	movs	r1, #33
	mov	r0, r4
	bl	bit_lib_get_bits_64
	movs	r2, #1
	mov	r7, r0
	mov	r6, r1
	mov	r0, r4
	movs	r1, #32
	bl	bit_lib_get_bits
	movs	r2, #1
	mov	r8, r0
	movs	r1, #67
	b	.L55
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
	bhi	.L57
	ldrb	r3, [r0]	@ zero_extendqisi2
	cbz	r3, .L61
	movs	r2, #1
	movs	r1, #12
	adds	r0, r0, #20
	bl	bit_lib_push_bit
	movs	r3, #0
	strb	r3, [r4]
.L59:
	mov	r0, r4
	pop	{r4, lr}
	b	protocol_gproxii_can_be_decoded
.L57:
	sub	r2, r2, #392
	cmp	r2, #240
	bhi	.L63
	ldrb	r2, [r0]	@ zero_extendqisi2
	cbnz	r2, .L63
	movs	r1, #12
	adds	r0, r0, #20
	bl	bit_lib_push_bit
	b	.L59
.L61:
	movs	r3, #1
.L58:
	strb	r3, [r4]
	movs	r0, #0
	pop	{r4, pc}
.L63:
	movs	r3, #0
	b	.L58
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
	mov	r5, r1
	bl	protocol_gproxii_can_be_decoded
	movs	r2, #8
	movs	r1, #0
	mov	r0, r4
	bl	bit_lib_get_bits
	movs	r2, #6
	movs	r1, #8
	mov	r7, r0
	mov	r0, r4
	bl	bit_lib_get_bits
	movs	r2, #2
	mov	r6, r0
	movs	r1, #14
	mov	r0, r4
	bl	bit_lib_get_bits
	cmp	r6, #26
	mov	r8, r0
	bne	.L66
	movs	r2, #8
	movs	r1, #33
	mov	r0, r4
	bl	bit_lib_get_bits
	movs	r2, #16
	mov	r9, r0
	movs	r1, #41
.L69:
	mov	r0, r4
	bl	bit_lib_get_bits_16
	mov	r2, r9
	mov	r3, r0
	ldr	r1, .L70
	str	r6, [sp]
	mov	r0, r5
	bl	furi_string_cat_printf
	movs	r2, #16
	mov	r1, r2
	mov	r0, r4
	bl	bit_lib_get_bits_16
	ldr	r1, .L70+4
	str	r0, [sp]
	mov	r3, r8
	mov	r2, r7
	mov	r0, r5
	bl	furi_string_cat_printf
	add	sp, sp, #12
	@ sp needed
	pop	{r4, r5, r6, r7, r8, r9, pc}
.L66:
	cmp	r6, #36
	bne	.L68
	movs	r2, #14
	movs	r1, #33
	mov	r0, r4
	bl	bit_lib_get_bits_16
	movs	r2, #16
	mov	r9, r0
	movs	r1, #51
	b	.L69
.L68:
	ldr	r1, .L70+8
	mov	r0, r5
	add	sp, sp, #12
	@ sp needed
	pop	{r4, r5, r6, r7, r8, r9, lr}
	b	furi_string_cat_printf
.L71:
	.align	2
.L70:
	.word	.LC0
	.word	.LC1
	.word	.LC2
	.size	protocol_gproxii_render_data, .-protocol_gproxii_render_data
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
