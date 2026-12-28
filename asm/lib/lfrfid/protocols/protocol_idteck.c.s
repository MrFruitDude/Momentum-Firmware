@ Main firmware build of lib/lfrfid/protocols/protocol_idteck.c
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
	.file	"protocol_idteck.c"
	.text
	.section	.text.protocol_idteck_get_data,"ax",%progbits
	.align	1
	.global	protocol_idteck_get_data
	.syntax unified
	.thumb
	.thumb_func
	.type	protocol_idteck_get_data, %function
protocol_idteck_get_data:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	adds	r0, r0, #64
	bx	lr
	.size	protocol_idteck_get_data, .-protocol_idteck_get_data
	.section	.text.protocol_idteck_alloc,"ax",%progbits
	.align	1
	.global	protocol_idteck_alloc
	.syntax unified
	.thumb
	.thumb_func
	.type	protocol_idteck_alloc, %function
protocol_idteck_alloc:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	movs	r0, #77
	b	malloc
	.size	protocol_idteck_alloc, .-protocol_idteck_alloc
	.section	.text.protocol_idteck_free,"ax",%progbits
	.align	1
	.global	protocol_idteck_free
	.syntax unified
	.thumb
	.thumb_func
	.type	protocol_idteck_free, %function
protocol_idteck_free:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	b	free
	.size	protocol_idteck_free, .-protocol_idteck_free
	.section	.text.protocol_idteck_decoder_start,"ax",%progbits
	.align	1
	.global	protocol_idteck_decoder_start
	.syntax unified
	.thumb
	.thumb_func
	.type	protocol_idteck_decoder_start, %function
protocol_idteck_decoder_start:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, lr}
	movs	r5, #16
	mov	r4, r0
	mov	r2, r5
	movs	r1, #0
	bl	memset
	mov	r2, r5
	movs	r1, #0
	adds	r0, r4, r5
	bl	memset
	mov	r2, r5
	movs	r1, #0
	add	r0, r4, #32
	bl	memset
	mov	r2, r5
	add	r0, r4, #48
	movs	r1, #0
	pop	{r3, r4, r5, lr}
	b	memset
	.size	protocol_idteck_decoder_start, .-protocol_idteck_decoder_start
	.section	.text.protocol_idteck_decoder_feed_internal,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	protocol_idteck_decoder_feed_internal, %function
protocol_idteck_decoder_feed_internal:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	adds	r1, r1, #127
	cmp	r1, #16320
	push	{r4, r5, r6, r7, r8, lr}
	mov	r7, r0
	mov	r5, r2
	bcc	.L6
.L10:
	movs	r0, #0
.L7:
	pop	{r4, r5, r6, r7, r8, pc}
.L6:
	ldr	r8, .L12
	movs	r6, #0
	movs	r3, #255
	udiv	r4, r1, r3
.L8:
	cmp	r6, r4
	beq	.L10
	mov	r2, r7
	movs	r1, #16
	mov	r0, r5
	bl	bit_lib_push_bit
	ldr	r3, [r5]
	cmp	r3, r8
	beq	.L11
	adds	r6, r6, #1
	b	.L8
.L11:
	movs	r0, #1
	b	.L7
.L13:
	.align	2
.L12:
	.word	1263813705
	.size	protocol_idteck_decoder_feed_internal, .-protocol_idteck_decoder_feed_internal
	.section	.text.protocol_idteck_decoder_save,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	protocol_idteck_decoder_save, %function
protocol_idteck_decoder_save:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r2, lr}
	mov	r3, r1
	movs	r1, #0
	str	r1, [sp]
	movs	r2, #64
	bl	bit_lib_copy_bits
	add	sp, sp, #12
	@ sp needed
	ldr	pc, [sp], #4
	.size	protocol_idteck_decoder_save, .-protocol_idteck_decoder_save
	.section	.rodata.protocol_idteck_decoder_feed.str1.1,"aMS",%progbits,1
.LC0:
	.ascii	"Positive\000"
.LC1:
	.ascii	"Idteck\000"
.LC2:
	.ascii	"Negative\000"
.LC3:
	.ascii	"Positive Corrupted\000"
.LC4:
	.ascii	"Negative Corrupted\000"
	.section	.text.protocol_idteck_decoder_feed,"ax",%progbits
	.align	1
	.global	protocol_idteck_decoder_feed
	.syntax unified
	.thumb
	.thumb_func
	.type	protocol_idteck_decoder_feed, %function
protocol_idteck_decoder_feed:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	cmp	r2, #127
	push	{r3, r4, r5, r6, r7, lr}
	mov	r5, r0
	mov	r6, r1
	mov	r4, r2
	bls	.L16
	mov	r2, r0
	mov	r1, r4
	mov	r0, r6
	bl	protocol_idteck_decoder_feed_internal
	cbz	r0, .L17
	mov	r1, r5
	add	r0, r5, #64
	bl	protocol_idteck_decoder_save
	ldr	r2, .L33
.L32:
	ldr	r1, .L33+4
	movs	r0, #5
	bl	furi_log_print_format
	movs	r0, #1
.L31:
	pop	{r3, r4, r5, r6, r7, pc}
.L17:
	add	r7, r5, #16
	mov	r2, r7
	mov	r1, r4
	eor	r0, r6, #1
	bl	protocol_idteck_decoder_feed_internal
	cbz	r0, .L19
	mov	r1, r7
	add	r0, r5, #64
	bl	protocol_idteck_decoder_save
	ldr	r2, .L33+8
	b	.L32
.L16:
	cmp	r2, #63
	bhi	.L21
.L25:
	movs	r0, #0
	b	.L31
.L21:
	cbz	r1, .L22
.L26:
	adds	r4, r4, #120
.L23:
	add	r7, r5, #32
	mov	r2, r7
	mov	r1, r4
	mov	r0, r6
	bl	protocol_idteck_decoder_feed_internal
	cbz	r0, .L24
	mov	r1, r7
	add	r0, r5, #64
	bl	protocol_idteck_decoder_save
	ldr	r2, .L33+12
	b	.L32
.L22:
	cmp	r2, #120
	bls	.L23
.L27:
	subs	r4, r4, #120
	b	.L23
.L24:
	add	r7, r5, #48
	mov	r2, r7
	mov	r1, r4
	eor	r0, r6, #1
	bl	protocol_idteck_decoder_feed_internal
	cmp	r0, #0
	beq	.L25
	mov	r1, r7
	add	r0, r5, #64
	bl	protocol_idteck_decoder_save
	ldr	r2, .L33+16
	b	.L32
.L19:
	cmp	r6, #0
	bne	.L26
	b	.L27
.L34:
	.align	2
.L33:
	.word	.LC0
	.word	.LC1
	.word	.LC2
	.word	.LC3
	.word	.LC4
	.size	protocol_idteck_decoder_feed, .-protocol_idteck_decoder_feed
	.section	.text.protocol_idteck_encoder_start,"ax",%progbits
	.align	1
	.global	protocol_idteck_encoder_start
	.syntax unified
	.thumb
	.thumb_func
	.type	protocol_idteck_encoder_start, %function
protocol_idteck_encoder_start:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r2, r4, r5, lr}
	mov	r3, r0
	movs	r5, #0
	ldr	r2, .L36
	str	r5, [r0, #4]	@ unaligned
	str	r5, [r0, #8]	@ unaligned
	str	r5, [r0, #12]	@ unaligned
	str	r2, [r3], #64
	movs	r2, #32
	mov	r4, r0
	mov	r1, r2
	str	r2, [sp]
	bl	bit_lib_copy_bits
	movs	r1, #63
	mov	r0, r4
	bl	bit_lib_get_bit
	strb	r0, [r4, #74]
	movs	r0, #1
	strb	r5, [r4, #72]
	strb	r0, [r4, #75]
	strb	r0, [r4, #76]
	strb	r5, [r4, #73]
	add	sp, sp, #12
	@ sp needed
	pop	{r4, r5, pc}
.L37:
	.align	2
.L36:
	.word	1263813705
	.size	protocol_idteck_encoder_start, .-protocol_idteck_encoder_start
	.section	.text.protocol_idteck_encoder_yield,"ax",%progbits
	.align	1
	.global	protocol_idteck_encoder_yield
	.syntax unified
	.thumb
	.thumb_func
	.type	protocol_idteck_encoder_yield, %function
protocol_idteck_encoder_yield:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, lr}
	ldrb	r2, [r0, #76]	@ zero_extendqisi2
	ldrb	r5, [r0, #75]	@ zero_extendqisi2
	mov	r4, r0
	and	r5, r5, #3
	cbz	r2, .L39
	adds	r5, r5, #1
	movs	r3, #0
	and	r5, r5, #3
	strb	r3, [r0, #76]
.L40:
	lsls	r5, r5, #30
	orr	r0, r5, #1
	pop	{r3, r4, r5, pc}
.L39:
	movs	r3, #1
	strb	r3, [r0, #76]
	ldrb	r3, [r0, #73]	@ zero_extendqisi2
	adds	r3, r3, #1
	uxtb	r3, r3
	cmp	r3, #15
	bhi	.L41
	strb	r3, [r0, #73]
.L42:
	rsb	r5, r5, #2
	and	r5, r5, #3
	b	.L40
.L41:
	ldrb	r1, [r0, #72]	@ zero_extendqisi2
	strb	r2, [r0, #73]
	bl	bit_lib_get_bit
	ldrb	r3, [r4, #74]	@ zero_extendqisi2
	strb	r0, [r4, #74]
	cmp	r3, r0
	ittt	ne
	ldrbne	r3, [r4, #75]	@ zero_extendqisi2
	eorne	r3, r3, #1
	strbne	r3, [r4, #75]
	ldrb	r3, [r4, #72]	@ zero_extendqisi2
	adds	r3, r3, #1
	and	r3, r3, #63
	strb	r3, [r4, #72]
	b	.L42
	.size	protocol_idteck_encoder_yield, .-protocol_idteck_encoder_yield
	.section	.rodata.protocol_idteck_render_data.str1.1,"aMS",%progbits,1
.LC5:
	.ascii	"FC: %08lX\012Card: %08lX\000"
	.section	.text.protocol_idteck_render_data,"ax",%progbits
	.align	1
	.global	protocol_idteck_render_data
	.syntax unified
	.thumb
	.thumb_func
	.type	protocol_idteck_render_data, %function
protocol_idteck_render_data:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, lr}
	add	r4, r0, #64
	mov	r5, r1
	movs	r2, #32
	movs	r1, #0
	mov	r0, r4
	bl	bit_lib_get_bits_32
	movs	r2, #32
	mov	r6, r0
	mov	r1, r2
	mov	r0, r4
	bl	bit_lib_get_bits_32
	mov	r2, r6
	mov	r3, r0
	ldr	r1, .L45
	mov	r0, r5
	pop	{r4, r5, r6, lr}
	b	furi_string_printf
.L46:
	.align	2
.L45:
	.word	.LC5
	.size	protocol_idteck_render_data, .-protocol_idteck_render_data
	.section	.text.protocol_idteck_write_data,"ax",%progbits
	.align	1
	.global	protocol_idteck_write_data
	.syntax unified
	.thumb
	.thumb_func
	.type	protocol_idteck_write_data, %function
protocol_idteck_write_data:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, lr}
	mov	r4, r1
	mov	r5, r0
	bl	protocol_idteck_encoder_start
	ldrb	r1, [r4]	@ zero_extendqisi2
	cbnz	r1, .L49
	ldr	r3, .L50
	str	r3, [r4, #4]
	movs	r2, #32
	mov	r0, r5
	bl	bit_lib_get_bits_32
	movs	r2, #32
	str	r0, [r4, #8]
	mov	r1, r2
	mov	r0, r5
	bl	bit_lib_get_bits_32
	movs	r3, #3
	str	r0, [r4, #12]
	str	r3, [r4, #36]
	movs	r0, #1
.L48:
	pop	{r3, r4, r5, pc}
.L49:
	movs	r0, #0
	b	.L48
.L51:
	.align	2
.L50:
	.word	528448
	.size	protocol_idteck_write_data, .-protocol_idteck_write_data
	.global	protocol_idteck
	.section	.rodata.str1.1,"aMS",%progbits,1
.LC6:
	.ascii	"IDTECK\000"
	.section	.rodata.protocol_idteck,"a"
	.align	2
	.type	protocol_idteck, %object
	.size	protocol_idteck, 64
protocol_idteck:
	.word	8
	.word	.LC1
	.word	.LC6
	.word	2
	.byte	6
	.space	3
	.word	protocol_idteck_alloc
	.word	protocol_idteck_free
	.word	protocol_idteck_get_data
	.word	protocol_idteck_decoder_start
	.word	protocol_idteck_decoder_feed
	.word	protocol_idteck_encoder_start
	.word	protocol_idteck_encoder_yield
	.space	4
	.word	protocol_idteck_render_data
	.word	protocol_idteck_render_data
	.word	protocol_idteck_write_data
