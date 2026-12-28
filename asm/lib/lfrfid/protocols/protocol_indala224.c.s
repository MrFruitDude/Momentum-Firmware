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
	.section	.text.protocol_indala224_get_data,"ax",%progbits
	.align	1
	.global	protocol_indala224_get_data
	.syntax unified
	.thumb
	.thumb_func
	.type	protocol_indala224_get_data, %function
protocol_indala224_get_data:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	adds	r0, r0, #64
	bx	lr
	.size	protocol_indala224_get_data, .-protocol_indala224_get_data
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
	.section	.text.protocol_indala224_free,"ax",%progbits
	.align	1
	.global	protocol_indala224_free
	.syntax unified
	.thumb
	.thumb_func
	.type	protocol_indala224_free, %function
protocol_indala224_free:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	b	free
	.size	protocol_indala224_free, .-protocol_indala224_free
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
	push	{r3, r4, r5, lr}
	mov	r4, r1
	ldrb	r1, [r1]	@ zero_extendqisi2
	cbnz	r1, .L26
	ldr	r3, .L27
	str	r3, [r4, #4]
	add	r5, r0, #64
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
	movs	r2, #32
	str	r0, [r4, #20]
	movs	r1, #128
	mov	r0, r5
	bl	bit_lib_get_bits_32
	movs	r2, #32
	str	r0, [r4, #24]
	movs	r1, #160
	mov	r0, r5
	bl	bit_lib_get_bits_32
	movs	r2, #32
	str	r0, [r4, #28]
	movs	r1, #192
	mov	r0, r5
	bl	bit_lib_get_bits_32
	movs	r3, #8
	str	r0, [r4, #32]
	str	r3, [r4, #36]
	movs	r0, #1
.L25:
	pop	{r3, r4, r5, pc}
.L26:
	movs	r0, #0
	b	.L25
.L28:
	.align	2
.L27:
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
	bls	.L30
.L38:
	movs	r5, #0
.L31:
	mov	r0, r5
	pop	{r4, r5, r6, r7, r8, pc}
.L30:
	movs	r7, #0
	movs	r3, #255
	udiv	r6, r1, r3
.L32:
	cmp	r7, r6
	beq	.L38
	mov	r2, r8
	movs	r1, #32
	mov	r0, r4
	bl	bit_lib_push_bit
	movs	r1, #0
	mov	r0, r4
	bl	protocol_indala224_check_preamble
	mov	r5, r0
	cbnz	r0, .L33
.L35:
	adds	r7, r7, #1
	b	.L32
.L33:
	movs	r1, #224
	mov	r0, r4
	bl	protocol_indala224_check_preamble
	cmp	r0, #0
	bne	.L31
	movs	r2, #8
	movs	r1, #224
	mov	r0, r4
	bl	bit_lib_get_bits
	cmp	r0, #127
	bne	.L35
	movs	r2, #8
	movs	r1, #232
	mov	r0, r4
	bl	bit_lib_get_bits
	cmp	r0, #255
	bne	.L35
	movs	r2, #8
	movs	r1, #240
	mov	r0, r4
	bl	bit_lib_get_bits
	cmp	r0, #255
	bne	.L35
	movs	r2, #6
	movs	r1, #248
	mov	r0, r4
	bl	bit_lib_get_bits
	cmp	r0, #63
	bne	.L35
	b	.L31
	.size	protocol_indala224_decoder_feed_internal, .-protocol_indala224_decoder_feed_internal
	.section	.rodata.protocol_indala224_decoder_feed.str1.1,"aMS",%progbits,1
.LC0:
	.ascii	"Positive\000"
.LC1:
	.ascii	"Indala224\000"
.LC2:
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
	bhi	.L40
.L44:
	movs	r0, #0
.L41:
	pop	{r3, r4, r5, r6, r7, pc}
.L40:
	mov	r2, r0
	mov	r1, r5
	mov	r0, r6
	bl	protocol_indala224_decoder_feed_internal
	cbz	r0, .L42
	mov	r1, r4
	add	r0, r4, #64
	bl	protocol_indala224_decoder_save
	ldr	r2, .L49
.L48:
	ldr	r1, .L49+4
	movs	r0, #5
	bl	furi_log_print_format
	movs	r0, #1
	b	.L41
.L42:
	add	r7, r4, #32
	mov	r2, r7
	mov	r1, r5
	eor	r0, r6, #1
	bl	protocol_indala224_decoder_feed_internal
	cmp	r0, #0
	beq	.L44
	mov	r1, r7
	add	r0, r4, #64
	bl	protocol_indala224_decoder_save
	ldr	r2, .L49+8
	b	.L48
.L50:
	.align	2
.L49:
	.word	.LC0
	.word	.LC1
	.word	.LC2
	.size	protocol_indala224_decoder_feed, .-protocol_indala224_decoder_feed
	.section	.rodata.protocol_indala224_render_brief_data.str1.1,"aMS",%progbits,1
.LC3:
	.ascii	"Raw: %02X%02X%02X%02X\012     %02X%02X%02X%02X...\000"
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
	push	{r0, r1, r2, r3, r4, r5, r6, lr}
	mov	r2, r0
	mov	r0, r1
	ldrb	r3, [r2, #71]	@ zero_extendqisi2
	str	r3, [sp, #20]
	ldrb	r3, [r2, #70]	@ zero_extendqisi2
	str	r3, [sp, #16]
	ldrb	r3, [r2, #69]	@ zero_extendqisi2
	str	r3, [sp, #12]
	ldrb	r3, [r2, #68]	@ zero_extendqisi2
	str	r3, [sp, #8]
	ldrb	r3, [r2, #67]	@ zero_extendqisi2
	str	r3, [sp, #4]
	ldrb	r3, [r2, #66]	@ zero_extendqisi2
	str	r3, [sp]
	ldrb	r3, [r2, #65]	@ zero_extendqisi2
	ldr	r1, .L52
	ldrb	r2, [r2, #64]	@ zero_extendqisi2
	bl	furi_string_printf
	add	sp, sp, #28
	@ sp needed
	ldr	pc, [sp], #4
.L53:
	.align	2
.L52:
	.word	.LC3
	.size	protocol_indala224_render_brief_data, .-protocol_indala224_render_brief_data
	.section	.rodata.protocol_indala224_render_data.str1.1,"aMS",%progbits,1
.LC4:
	.ascii	"Raw: %02X%02X%02X%02X %02X%02X%02X%02X\012%02X%02X%"
	.ascii	"02X%02X %02X%02X%02X%02X\012%02X%02X%02X%02X %02X%0"
	.ascii	"2X%02X%02X\012%02X%02X%02X%02X\000"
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
	push	{lr}
	mov	r2, r0
	sub	sp, sp, #108
	ldrb	r3, [r2, #91]	@ zero_extendqisi2
	str	r3, [sp, #100]
	ldrb	r3, [r2, #90]	@ zero_extendqisi2
	str	r3, [sp, #96]
	ldrb	r3, [r2, #89]	@ zero_extendqisi2
	str	r3, [sp, #92]
	ldrb	r3, [r2, #88]	@ zero_extendqisi2
	str	r3, [sp, #88]
	ldrb	r3, [r2, #87]	@ zero_extendqisi2
	str	r3, [sp, #84]
	ldrb	r3, [r2, #86]	@ zero_extendqisi2
	str	r3, [sp, #80]
	ldrb	r3, [r2, #85]	@ zero_extendqisi2
	str	r3, [sp, #76]
	ldrb	r3, [r2, #84]	@ zero_extendqisi2
	str	r3, [sp, #72]
	ldrb	r3, [r2, #83]	@ zero_extendqisi2
	str	r3, [sp, #68]
	ldrb	r3, [r2, #82]	@ zero_extendqisi2
	str	r3, [sp, #64]
	ldrb	r3, [r2, #81]	@ zero_extendqisi2
	str	r3, [sp, #60]
	ldrb	r3, [r2, #80]	@ zero_extendqisi2
	str	r3, [sp, #56]
	ldrb	r3, [r2, #79]	@ zero_extendqisi2
	str	r3, [sp, #52]
	ldrb	r3, [r2, #78]	@ zero_extendqisi2
	str	r3, [sp, #48]
	ldrb	r3, [r2, #77]	@ zero_extendqisi2
	str	r3, [sp, #44]
	ldrb	r3, [r2, #76]	@ zero_extendqisi2
	str	r3, [sp, #40]
	ldrb	r3, [r2, #75]	@ zero_extendqisi2
	str	r3, [sp, #36]
	ldrb	r3, [r2, #74]	@ zero_extendqisi2
	str	r3, [sp, #32]
	ldrb	r3, [r2, #73]	@ zero_extendqisi2
	str	r3, [sp, #28]
	ldrb	r3, [r2, #72]	@ zero_extendqisi2
	str	r3, [sp, #24]
	ldrb	r3, [r2, #71]	@ zero_extendqisi2
	str	r3, [sp, #20]
	ldrb	r3, [r2, #70]	@ zero_extendqisi2
	str	r3, [sp, #16]
	ldrb	r3, [r2, #69]	@ zero_extendqisi2
	str	r3, [sp, #12]
	ldrb	r3, [r2, #68]	@ zero_extendqisi2
	str	r3, [sp, #8]
	ldrb	r3, [r2, #67]	@ zero_extendqisi2
	str	r3, [sp, #4]
	ldrb	r3, [r2, #66]	@ zero_extendqisi2
	str	r3, [sp]
	ldrb	r3, [r2, #65]	@ zero_extendqisi2
	ldrb	r2, [r2, #64]	@ zero_extendqisi2
	mov	r0, r1
	ldr	r1, .L55
	bl	furi_string_printf
	add	sp, sp, #108
	@ sp needed
	ldr	pc, [sp], #4
.L56:
	.align	2
.L55:
	.word	.LC4
	.size	protocol_indala224_render_data, .-protocol_indala224_render_data
	.global	protocol_indala224
	.section	.rodata.str1.1,"aMS",%progbits,1
.LC5:
	.ascii	"Motorola\000"
	.section	.rodata.protocol_indala224,"a"
	.align	2
	.type	protocol_indala224, %object
	.size	protocol_indala224, 64
protocol_indala224:
	.word	28
	.word	.LC1
	.word	.LC5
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
