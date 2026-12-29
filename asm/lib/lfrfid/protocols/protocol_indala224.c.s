@ Main firmware build of lib/lfrfid/protocols/protocol_indala224.c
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
	.file	"protocol_indala224.c"
	.text
	.section	.text.protocol_indala224_alloc,"ax",%progbits
	.align	1
	.global	protocol_indala224_alloc
	.syntax unified
	.thumb
	.thumb_func
	.type	protocol_indala224_alloc, %function
protocol_indala224_alloc:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	movs	r0, #96
	b	malloc
	.size	protocol_indala224_alloc, .-protocol_indala224_alloc
	.section	.text.protocol_indala224_decoder_start,"ax",%progbits
	.align	1
	.global	protocol_indala224_decoder_start
	.syntax unified
	.thumb
	.thumb_func
	.type	protocol_indala224_decoder_start, %function
protocol_indala224_decoder_start:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, lr}
	movs	r5, #32
	mov	r4, r0
	mov	r2, r5
	movs	r1, #0
	bl	memset
	mov	r2, r5
	adds	r0, r4, r5
	movs	r1, #0
	pop	{r3, r4, r5, lr}
	b	memset
	.size	protocol_indala224_decoder_start, .-protocol_indala224_decoder_start
	.section	.text.protocol_indala224_check_preamble,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	protocol_indala224_check_preamble, %function
protocol_indala224_check_preamble:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, lr}
	movs	r2, #8
	mov	r4, r0
	mov	r5, r1
	bl	bit_lib_get_bits
	cmp	r0, #128
	beq	.L6
.L8:
	movs	r0, #0
.L7:
	pop	{r3, r4, r5, pc}
.L6:
	movs	r2, #8
	adds	r1, r5, r2
	mov	r0, r4
	bl	bit_lib_get_bits
	cmp	r0, #0
	bne	.L8
	movs	r2, #8
	add	r1, r5, #16
	mov	r0, r4
	bl	bit_lib_get_bits
	cmp	r0, #0
	bne	.L8
	movs	r2, #6
	add	r1, r5, #24
	mov	r0, r4
	bl	bit_lib_get_bits
	clz	r0, r0
	lsrs	r0, r0, #5
	b	.L7
	.size	protocol_indala224_check_preamble, .-protocol_indala224_check_preamble
	.section	.text.protocol_indala224_encoder_yield,"ax",%progbits
	.align	1
	.global	protocol_indala224_encoder_yield
	.syntax unified
	.thumb
	.thumb_func
	.type	protocol_indala224_encoder_yield, %function
protocol_indala224_encoder_yield:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, lr}
	ldrb	r2, [r0, #95]	@ zero_extendqisi2
	ldrb	r5, [r0, #94]	@ zero_extendqisi2
	mov	r4, r0
	and	r5, r5, #3
	cbz	r2, .L10
	adds	r5, r5, #1
	movs	r3, #0
	and	r5, r5, #3
	strb	r3, [r0, #95]
.L11:
	lsls	r5, r5, #30
	orr	r0, r5, #1
	pop	{r3, r4, r5, pc}
.L10:
	movs	r3, #1
	strb	r3, [r0, #95]
	ldrb	r3, [r0, #93]	@ zero_extendqisi2
	adds	r3, r3, #1
	uxtb	r3, r3
	cmp	r3, #15
	bhi	.L12
	strb	r3, [r0, #93]
.L13:
	rsb	r5, r5, #2
	and	r5, r5, #3
	b	.L11
.L12:
	ldrb	r1, [r0, #92]	@ zero_extendqisi2
	strb	r2, [r0, #93]
	bl	bit_lib_get_bit
	cbz	r0, .L14
	ldrb	r3, [r4, #94]	@ zero_extendqisi2
	eor	r3, r3, #1
	strb	r3, [r4, #94]
.L14:
	ldrb	r3, [r4, #92]	@ zero_extendqisi2
	movs	r2, #224
	adds	r3, r3, #1
	udiv	r1, r3, r2
	mls	r3, r2, r1, r3
	strb	r3, [r4, #92]
	b	.L13
	.size	protocol_indala224_encoder_yield, .-protocol_indala224_encoder_yield
	.section	.text.protocol_indala224_decoder_save,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	protocol_indala224_decoder_save, %function
protocol_indala224_decoder_save:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, r8, lr}
	mov	r7, r0
	mov	r6, r1
	movs	r4, #0
.L19:
	mov	r1, r4
	mov	r0, r6
	bl	bit_lib_get_bit
	mov	r8, r4
	adds	r4, r4, #1
	mov	r5, r0
	mov	r1, r4
	mov	r0, r6
	bl	bit_lib_get_bit
	eor	r2, r5, r0
	uxtb	r2, r2
	mov	r1, r8
	mov	r0, r7
	bl	bit_lib_set_bit
	cmp	r4, #224
	bne	.L19
	pop	{r4, r5, r6, r7, r8, pc}
	.size	protocol_indala224_decoder_save, .-protocol_indala224_decoder_save
	.section	.text.protocol_indala224_encoder_start,"ax",%progbits
	.align	1
	.global	protocol_indala224_encoder_start
	.syntax unified
	.thumb
	.thumb_func
	.type	protocol_indala224_encoder_start, %function
protocol_indala224_encoder_start:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	mov	r3, r0
	add	r2, r0, #64
	mov	r1, r0
	adds	r0, r0, #92
.L22:
	ldr	r4, [r2], #4	@ unaligned
	str	r4, [r1], #4	@ unaligned
	cmp	r2, r0
	bne	.L22
	movs	r2, #0
	movs	r0, #1
	strb	r2, [r3, #92]
	strb	r0, [r3, #94]
	strb	r0, [r3, #95]
	strb	r2, [r3, #93]
	pop	{r4, pc}
	.size	protocol_indala224_encoder_start, .-protocol_indala224_encoder_start
	.section	.rodata.protocol_indala224_render_data_internal.str1.1,"aMS",%progbits,1
.LC0:
	.ascii	"\012     \000"
.LC1:
	.ascii	"\012\000"
.LC2:
	.ascii	" \000"
.LC3:
	.ascii	"Raw: \000"
.LC4:
	.ascii	"%02X\000"
.LC5:
	.ascii	"...\000"
	.section	.text.protocol_indala224_render_data_internal,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	protocol_indala224_render_data_internal, %function
protocol_indala224_render_data_internal:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, r6, r7, r8, r9, r10, fp, lr}
	mov	r4, r1
	mov	r5, r0
	mov	r6, r2
	ldr	r1, .L32
	ldr	r9, .L32+12
	ldr	r10, .L32+16
	ldr	fp, .L32+20
	mov	r0, r4
	bl	furi_string_set_str
	cmp	r6, #0
	ite	ne
	movne	r8, #8
	moveq	r8, #28
	adds	r5, r5, #63
	movs	r7, #0
.L25:
	ldrb	r2, [r5, #1]!	@ zero_extendqisi2
	mov	r1, r9
	mov	r0, r4
	adds	r7, r7, #1
	bl	furi_string_cat_printf
	cmp	r8, r7
	bne	.L28
	cbz	r6, .L24
	mov	r0, r4
	ldr	r1, .L32+4
	pop	{r3, r4, r5, r6, r7, r8, r9, r10, fp, lr}
	b	furi_string_cat_str
.L28:
	lsls	r3, r7, #30
	bne	.L25
	cbnz	r6, .L30
	tst	r7, #7
	ldr	r1, .L32+8
	it	ne
	movne	r1, fp
.L27:
	mov	r0, r4
	bl	furi_string_cat_str
	b	.L25
.L30:
	mov	r1, r10
	b	.L27
.L24:
	pop	{r3, r4, r5, r6, r7, r8, r9, r10, fp, pc}
.L33:
	.align	2
.L32:
	.word	.LC3
	.word	.LC5
	.word	.LC1
	.word	.LC4
	.word	.LC0
	.word	.LC2
	.size	protocol_indala224_render_data_internal, .-protocol_indala224_render_data_internal
	.section	.text.protocol_indala224_render_data,"ax",%progbits
	.align	1
	.global	protocol_indala224_render_data
	.syntax unified
	.thumb
	.thumb_func
	.type	protocol_indala224_render_data, %function
protocol_indala224_render_data:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	movs	r2, #0
	b	protocol_indala224_render_data_internal
	.size	protocol_indala224_render_data, .-protocol_indala224_render_data
	.section	.text.protocol_indala224_render_brief_data,"ax",%progbits
	.align	1
	.global	protocol_indala224_render_brief_data
	.syntax unified
	.thumb
	.thumb_func
	.type	protocol_indala224_render_brief_data, %function
protocol_indala224_render_brief_data:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	movs	r2, #1
	b	protocol_indala224_render_data_internal
	.size	protocol_indala224_render_brief_data, .-protocol_indala224_render_brief_data
	.section	.text.protocol_indala224_write_data,"ax",%progbits
	.align	1
	.global	protocol_indala224_write_data
	.syntax unified
	.thumb
	.thumb_func
	.type	protocol_indala224_write_data, %function
protocol_indala224_write_data:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	mov	r3, r0
	adds	r3, r3, #64
	mov	r0, r1
	movs	r2, #0
	ldr	r1, .L37
	b	lfrfid_protocol_write
.L38:
	.align	2
.L37:
	.word	532704
	.size	protocol_indala224_write_data, .-protocol_indala224_write_data
	.section	.text.protocol_indala224_decoder_feed_internal,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	protocol_indala224_decoder_feed_internal, %function
protocol_indala224_decoder_feed_internal:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	adds	r1, r1, #127
	movw	r3, #57119
	cmp	r1, r3
	push	{r4, r5, r6, r7, r8, lr}
	mov	r8, r0
	mov	r4, r2
	bls	.L40
.L48:
	movs	r5, #0
.L41:
	mov	r0, r5
	pop	{r4, r5, r6, r7, r8, pc}
.L40:
	movs	r7, #0
	movs	r3, #255
	udiv	r6, r1, r3
.L42:
	cmp	r7, r6
	beq	.L48
	mov	r2, r8
	movs	r1, #32
	mov	r0, r4
	bl	bit_lib_push_bit
	movs	r1, #0
	mov	r0, r4
	bl	protocol_indala224_check_preamble
	mov	r5, r0
	cbnz	r0, .L43
.L45:
	adds	r7, r7, #1
	b	.L42
.L43:
	movs	r1, #224
	mov	r0, r4
	bl	protocol_indala224_check_preamble
	cmp	r0, #0
	bne	.L41
	movs	r2, #8
	movs	r1, #224
	mov	r0, r4
	bl	bit_lib_get_bits
	cmp	r0, #127
	bne	.L45
	movs	r2, #8
	movs	r1, #232
	mov	r0, r4
	bl	bit_lib_get_bits
	cmp	r0, #255
	bne	.L45
	movs	r2, #8
	movs	r1, #240
	mov	r0, r4
	bl	bit_lib_get_bits
	cmp	r0, #255
	bne	.L45
	movs	r2, #6
	movs	r1, #248
	mov	r0, r4
	bl	bit_lib_get_bits
	cmp	r0, #63
	bne	.L45
	b	.L41
	.size	protocol_indala224_decoder_feed_internal, .-protocol_indala224_decoder_feed_internal
	.section	.rodata.protocol_indala224_decoder_feed.str1.1,"aMS",%progbits,1
@ Furi log format
.LC6:
	.ascii	"Positive\000"
.LC7:
	.ascii	"Indala224\000"
@ Furi log format
.LC8:
	.ascii	"Negative\000"
	.section	.text.protocol_indala224_decoder_feed,"ax",%progbits
	.align	1
	.global	protocol_indala224_decoder_feed
	.syntax unified
	.thumb
	.thumb_func
	.type	protocol_indala224_decoder_feed, %function
protocol_indala224_decoder_feed:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	cmp	r2, #127
	push	{r3, r4, r5, r6, r7, lr}
	mov	r4, r0
	mov	r6, r1
	mov	r5, r2
	bhi	.L50
.L54:
	movs	r0, #0
.L51:
	pop	{r3, r4, r5, r6, r7, pc}
.L50:
	mov	r2, r0
	mov	r1, r5
	mov	r0, r6
	bl	protocol_indala224_decoder_feed_internal
	cbz	r0, .L52
	mov	r1, r4
	add	r0, r4, #64
	bl	protocol_indala224_decoder_save
	ldr	r2, .L59
.L58:
	ldr	r1, .L59+4
	movs	r0, #5
	bl	furi_log_print_format
	movs	r0, #1
	b	.L51
.L52:
	add	r7, r4, #32
	mov	r2, r7
	mov	r1, r5
	eor	r0, r6, #1
	bl	protocol_indala224_decoder_feed_internal
	cmp	r0, #0
	beq	.L54
	mov	r1, r7
	add	r0, r4, #64
	bl	protocol_indala224_decoder_save
	ldr	r2, .L59+8
	b	.L58
.L60:
	.align	2
.L59:
	.word	.LC6
	.word	.LC7
	.word	.LC8
	.size	protocol_indala224_decoder_feed, .-protocol_indala224_decoder_feed
	.global	protocol_indala224
	.section	.rodata.str1.1,"aMS",%progbits,1
.LC9:
	.ascii	"Motorola\000"
	.section	.rodata.protocol_indala224,"a"
	.align	2
	.type	protocol_indala224, %object
	.size	protocol_indala224, 64
protocol_indala224:
	.word	28
	.word	.LC7
	.word	.LC9
	.word	2
	.byte	6
	.space	3
	.word	protocol_indala224_alloc
	.word	protocol_indala224_free
	.word	protocol_indala224_get_data
	.word	protocol_indala224_decoder_start
	.word	protocol_indala224_decoder_feed
	.word	protocol_indala224_encoder_start
	.word	protocol_indala224_encoder_yield
	.space	4
	.word	protocol_indala224_render_data
	.word	protocol_indala224_render_brief_data
	.word	protocol_indala224_write_data
