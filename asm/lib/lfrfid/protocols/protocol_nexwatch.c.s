@ Main firmware build of lib/lfrfid/protocols/protocol_nexwatch.c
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
	.file	"protocol_nexwatch.c"
	.text
	.section	.text.protocol_nexwatch_get_data,"ax",%progbits
	.align	1
	.global	protocol_nexwatch_get_data
	.syntax unified
	.thumb
	.thumb_func
	.type	protocol_nexwatch_get_data, %function
protocol_nexwatch_get_data:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	adds	r0, r0, #48
	bx	lr
	.size	protocol_nexwatch_get_data, .-protocol_nexwatch_get_data
	.section	.text.protocol_nexwatch_alloc,"ax",%progbits
	.align	1
	.global	protocol_nexwatch_alloc
	.syntax unified
	.thumb
	.thumb_func
	.type	protocol_nexwatch_alloc, %function
protocol_nexwatch_alloc:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	movs	r0, #61
	b	malloc
	.size	protocol_nexwatch_alloc, .-protocol_nexwatch_alloc
	.section	.text.protocol_nexwatch_free,"ax",%progbits
	.align	1
	.global	protocol_nexwatch_free
	.syntax unified
	.thumb
	.thumb_func
	.type	protocol_nexwatch_free, %function
protocol_nexwatch_free:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	b	free
	.size	protocol_nexwatch_free, .-protocol_nexwatch_free
	.section	.text.protocol_nexwatch_decoder_start,"ax",%progbits
	.align	1
	.global	protocol_nexwatch_decoder_start
	.syntax unified
	.thumb
	.thumb_func
	.type	protocol_nexwatch_decoder_start, %function
protocol_nexwatch_decoder_start:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	movs	r3, #0
	str	r3, [r0]	@ unaligned
	str	r3, [r0, #4]	@ unaligned
	str	r3, [r0, #8]	@ unaligned
	str	r3, [r0, #12]	@ unaligned
	str	r3, [r0, #16]	@ unaligned
	str	r3, [r0, #20]	@ unaligned
	str	r3, [r0, #24]	@ unaligned
	str	r3, [r0, #28]	@ unaligned
	str	r3, [r0, #32]	@ unaligned
	str	r3, [r0, #36]	@ unaligned
	str	r3, [r0, #40]	@ unaligned
	str	r3, [r0, #44]	@ unaligned
	bx	lr
	.size	protocol_nexwatch_decoder_start, .-protocol_nexwatch_decoder_start
	.section	.text.protocol_nexwatch_decoder_save,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	protocol_nexwatch_decoder_save, %function
protocol_nexwatch_decoder_save:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, lr}
	mov	r5, r1
	mov	r4, r0
	movs	r2, #32
	movs	r1, #40
	mov	r0, r5
	bl	bit_lib_get_bits_32
	lsrs	r3, r0, #8
	strb	r3, [r4, #3]
	lsrs	r3, r0, #16
	strb	r0, [r4, #4]
	strb	r3, [r4, #2]
	lsrs	r0, r0, #24
	movs	r3, #0
	strb	r0, [r4, #1]
	strb	r3, [r4]
	movs	r2, #24
	movs	r1, #72
	mov	r0, r5
	bl	bit_lib_get_bits_32
	lsrs	r3, r0, #8
	strb	r0, [r4, #7]
	lsrs	r0, r0, #16
	strb	r3, [r4, #6]
	strb	r0, [r4, #5]
	pop	{r3, r4, r5, pc}
	.size	protocol_nexwatch_decoder_save, .-protocol_nexwatch_decoder_save
	.section	.text.protocol_nexwatch_encoder_start,"ax",%progbits
	.align	1
	.global	protocol_nexwatch_encoder_start
	.syntax unified
	.thumb
	.thumb_func
	.type	protocol_nexwatch_encoder_start, %function
protocol_nexwatch_encoder_start:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r4, r5, r6, lr}
	mov	r6, r0
	movs	r5, #0
	movs	r3, #86
	str	r5, [r0, #4]	@ unaligned
	str	r5, [r0, #8]	@ unaligned
	str	r3, [r6], #48
	movs	r2, #32
	mov	r3, r6
	mov	r1, r2
	str	r5, [sp]
	mov	r4, r0
	bl	bit_lib_copy_bits
	movs	r2, #32
	str	r2, [sp]
	mov	r3, r6
	mov	r0, r4
	movs	r1, #64
	bl	bit_lib_copy_bits
	movs	r1, #95
	mov	r0, r4
	bl	bit_lib_get_bit
	strb	r0, [r4, #58]
	movs	r0, #1
	strb	r5, [r4, #56]
	strb	r0, [r4, #59]
	strb	r0, [r4, #60]
	strb	r5, [r4, #57]
	add	sp, sp, #8
	@ sp needed
	pop	{r4, r5, r6, pc}
	.size	protocol_nexwatch_encoder_start, .-protocol_nexwatch_encoder_start
	.section	.text.protocol_nexwatch_encoder_yield,"ax",%progbits
	.align	1
	.global	protocol_nexwatch_encoder_yield
	.syntax unified
	.thumb
	.thumb_func
	.type	protocol_nexwatch_encoder_yield, %function
protocol_nexwatch_encoder_yield:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, lr}
	ldrb	r2, [r0, #60]	@ zero_extendqisi2
	ldrb	r5, [r0, #59]	@ zero_extendqisi2
	mov	r4, r0
	and	r5, r5, #3
	cbz	r2, .L8
	adds	r5, r5, #1
	movs	r3, #0
	and	r5, r5, #3
	strb	r3, [r0, #60]
.L9:
	lsls	r5, r5, #30
	orr	r0, r5, #1
	pop	{r3, r4, r5, pc}
.L8:
	movs	r3, #1
	strb	r3, [r0, #60]
	ldrb	r3, [r0, #57]	@ zero_extendqisi2
	adds	r3, r3, #1
	uxtb	r3, r3
	cmp	r3, #15
	bhi	.L10
	strb	r3, [r0, #57]
.L11:
	rsb	r5, r5, #2
	and	r5, r5, #3
	b	.L9
.L10:
	ldrb	r1, [r0, #56]	@ zero_extendqisi2
	strb	r2, [r0, #57]
	bl	bit_lib_get_bit
	ldrb	r3, [r4, #58]	@ zero_extendqisi2
	strb	r0, [r4, #58]
	cmp	r3, r0
	ittt	ne
	ldrbne	r3, [r4, #59]	@ zero_extendqisi2
	eorne	r3, r3, #1
	strbne	r3, [r4, #59]
	ldrb	r3, [r4, #56]	@ zero_extendqisi2
	movs	r2, #96
	adds	r3, r3, #1
	udiv	r1, r3, r2
	mls	r3, r2, r1, r3
	strb	r3, [r4, #56]
	b	.L11
	.size	protocol_nexwatch_encoder_yield, .-protocol_nexwatch_encoder_yield
	.section	.text.protocol_nexwatch_write_data,"ax",%progbits
	.align	1
	.global	protocol_nexwatch_write_data
	.syntax unified
	.thumb
	.thumb_func
	.type	protocol_nexwatch_write_data, %function
protocol_nexwatch_write_data:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, lr}
	mov	r4, r1
	mov	r5, r0
	bl	protocol_nexwatch_encoder_start
	ldrb	r1, [r4]	@ zero_extendqisi2
	cbnz	r1, .L15
	ldr	r3, .L16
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
	movs	r3, #4
	str	r0, [r4, #16]
	str	r3, [r4, #36]
	movs	r0, #1
.L14:
	pop	{r3, r4, r5, pc}
.L15:
	movs	r0, #0
	b	.L14
.L17:
	.align	2
.L16:
	.word	528480
	.size	protocol_nexwatch_write_data, .-protocol_nexwatch_write_data
	.section	.rodata.protocol_nexwatch_render_data_internal.str1.1,"aMS",%progbits,1
.LC0:
	.ascii	"Unknown\000"
.LC2:
	.ascii	"ID: %lu\012Mode: %hhu; Type: %s\000"
.LC3:
	.ascii	"ID: %lu\012Mode: %hhu\012Type: %s\000"
.LC1:
	.ascii	"\037\033\027\023\017\013\007\003\036\032\026\022\016"
	.ascii	"\012\006\002\035\031\025\021\015\011\005\001\034\030"
	.ascii	"\024\020\014\010\004\000"
	.section	.text.protocol_nexwatch_render_data_internal,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	protocol_nexwatch_render_data_internal, %function
protocol_nexwatch_render_data_internal:
	@ args = 0, pretend = 0, frame = 48
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, r8, r9, r10, fp, lr}
	sub	sp, sp, #60
	add	r4, r0, #48
	str	r2, [sp, #16]
	mov	r7, r1
	movs	r2, #32
	movs	r1, #8
	mov	r0, r4
	bl	bit_lib_get_bits_32
	ldr	r3, .L30
	add	r5, sp, #24
	mov	r6, r0
	add	lr, r3, #32
	mov	r2, r5
.L19:
	ldr	r0, [r3]	@ unaligned
	ldr	r1, [r3, #4]	@ unaligned
	mov	ip, r5
	stmia	ip!, {r0, r1}
	adds	r3, r3, #8
	cmp	r3, lr
	mov	r5, ip
	bne	.L19
	mov	r1, r2
	movs	r5, #0
	movs	r2, #31
.L20:
	ldrb	r3, [r1], #1	@ zero_extendqisi2
	lsr	r3, r6, r3
	and	r3, r3, #1
	lsls	r3, r3, r2
	subs	r2, r2, #1
	orr	r5, r5, r3
	bcs	.L20
	movs	r2, #4
	movs	r1, #40
	mov	r0, r4
	bl	bit_lib_get_bits
	movs	r2, #4
	movs	r1, #44
	mov	r9, r0
	mov	r0, r4
	bl	bit_lib_get_bits
	movs	r2, #8
	str	r0, [sp, #12]
	movs	r1, #48
	mov	r0, r4
	bl	bit_lib_get_bits
	rsb	r6, r5, r5, lsr #24
	ldr	r3, .L30+4
	sub	r6, r6, r5, lsr #16
	sub	r6, r6, r5, lsr #8
	mov	r8, r0
	uxtb	r6, r6
	movs	r4, #0
	mov	fp, r3
.L22:
	ldr	r0, [sp, #12]
	ldrb	r10, [r3]	@ zero_extendqisi2
	str	r3, [sp, #20]
	bl	bit_lib_reverse_8_fast
	sub	r2, r6, r0, lsr #4
	sub	r2, r2, r10
	uxtb	r0, r2
	bl	bit_lib_reverse_8_fast
	ldr	r3, [sp, #20]
	cmp	r8, r0
	strb	r0, [r3, #14]
	beq	.L21
	adds	r4, r4, #1
	cmp	r4, #3
	add	r3, r3, #15
	bne	.L22
	ldr	r4, .L30+8
.L23:
	ldr	r3, [sp, #16]
	str	r4, [sp]
	cbz	r3, .L24
	ldr	r1, .L30+12
	mov	r3, r9
	mov	r2, r5
.L29:
	mov	r0, r7
	bl	furi_string_printf
	add	sp, sp, #60
	@ sp needed
	pop	{r4, r5, r6, r7, r8, r9, r10, fp, pc}
.L21:
	rsb	r4, r4, r4, lsl #4
	adds	r4, r4, #1
	add	r4, r4, fp
	b	.L23
.L24:
	ldr	r1, .L30+16
	mov	r3, r9
	mov	r2, r5
	b	.L29
.L31:
	.align	2
.L30:
	.word	.LC1
	.word	magic_items
	.word	.LC0
	.word	.LC2
	.word	.LC3
	.size	protocol_nexwatch_render_data_internal, .-protocol_nexwatch_render_data_internal
	.section	.text.protocol_nexwatch_render_data,"ax",%progbits
	.align	1
	.global	protocol_nexwatch_render_data
	.syntax unified
	.thumb
	.thumb_func
	.type	protocol_nexwatch_render_data, %function
protocol_nexwatch_render_data:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	movs	r2, #0
	b	protocol_nexwatch_render_data_internal
	.size	protocol_nexwatch_render_data, .-protocol_nexwatch_render_data
	.section	.text.protocol_nexwatch_render_brief_data,"ax",%progbits
	.align	1
	.global	protocol_nexwatch_render_brief_data
	.syntax unified
	.thumb
	.thumb_func
	.type	protocol_nexwatch_render_brief_data, %function
protocol_nexwatch_render_brief_data:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	movs	r2, #1
	b	protocol_nexwatch_render_data_internal
	.size	protocol_nexwatch_render_brief_data, .-protocol_nexwatch_render_brief_data
	.section	.text.protocol_nexwatch_decoder_feed_internal,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	protocol_nexwatch_decoder_feed_internal, %function
protocol_nexwatch_decoder_feed_internal:
	@ args = 0, pretend = 0, frame = 8
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r2, r4, r5, r6, r7, r8, r9, r10, fp, lr}
	movw	r3, #24479
	add	r5, r1, #127
	cmp	r5, r3
	mov	r7, r0
	mov	r4, r2
	bls	.L35
.L43:
	movs	r0, #0
.L36:
	add	sp, sp, #12
	@ sp needed
	pop	{r4, r5, r6, r7, r8, r9, r10, fp, pc}
.L35:
	movs	r6, #0
	movs	r3, #255
	udiv	r5, r5, r3
.L37:
	cmp	r6, r5
	beq	.L43
	mov	r2, r7
	movs	r1, #12
	mov	r0, r4
	bl	bit_lib_push_bit
	movs	r2, #8
	movs	r1, #0
	mov	r0, r4
	bl	bit_lib_get_bits
	cmp	r0, #86
	bne	.L38
	movs	r2, #32
	movs	r1, #8
	mov	r0, r4
	bl	bit_lib_get_bits_32
	mov	r9, r0
	cbz	r0, .L39
.L38:
	adds	r6, r6, #1
	b	.L37
.L39:
	movs	r2, #4
	movs	r1, #76
	mov	r0, r4
	bl	bit_lib_get_bits
	str	r9, [sp]
	strb	r9, [sp, #4]
	mov	r9, sp
	mov	r8, r0
	mov	fp, r9
	mov	r10, #40
.L40:
	mov	r1, r10
	movs	r2, #8
	mov	r0, r4
	bl	bit_lib_get_bits
	add	r10, r10, #8
	cmp	r10, #80
	strb	r0, [fp], #1
	bne	.L40
	ldrb	r3, [sp, #4]	@ zero_extendqisi2
	bic	r3, r3, #15
	strb	r3, [sp, #4]
	movs	r3, #0
	mov	r2, r3
.L41:
	ldrb	r0, [r9], #1	@ zero_extendqisi2
	adds	r2, r2, #1
	and	r1, r0, #15
	uxtb	r2, r2
	eor	r1, r1, r0, lsr #4
	cmp	r2, #5
	eor	r3, r3, r1
	bne	.L41
	lsls	r2, r3, #3
	and	r2, r2, #8
	orr	r2, r2, r3, lsr #3
	and	r3, r3, #6
	orrs	r3, r3, r2
	uxtb	r3, r3
	cmp	r8, r3
	bne	.L38
	movs	r0, #1
	b	.L36
	.size	protocol_nexwatch_decoder_feed_internal, .-protocol_nexwatch_decoder_feed_internal
	.section	.text.protocol_nexwatch_decoder_feed,"ax",%progbits
	.align	1
	.global	protocol_nexwatch_decoder_feed
	.syntax unified
	.thumb
	.thumb_func
	.type	protocol_nexwatch_decoder_feed, %function
protocol_nexwatch_decoder_feed:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	cmp	r2, #127
	push	{r3, r4, r5, r6, r7, lr}
	mov	r5, r0
	mov	r6, r1
	mov	r4, r2
	bls	.L47
	mov	r2, r0
	mov	r1, r4
	mov	r0, r6
	bl	protocol_nexwatch_decoder_feed_internal
	cbz	r0, .L48
	mov	r1, r5
	add	r0, r5, #48
.L63:
	bl	protocol_nexwatch_decoder_save
	movs	r0, #1
.L62:
	pop	{r3, r4, r5, r6, r7, pc}
.L48:
	add	r7, r5, #12
	mov	r2, r7
	mov	r1, r4
	eor	r0, r6, #1
	bl	protocol_nexwatch_decoder_feed_internal
	cbz	r0, .L50
.L64:
	mov	r1, r7
	add	r0, r5, #48
	b	.L63
.L47:
	cmp	r2, #63
	bhi	.L52
.L56:
	movs	r0, #0
	b	.L62
.L52:
	cbz	r1, .L53
.L57:
	adds	r4, r4, #120
.L54:
	add	r7, r5, #24
	mov	r2, r7
	mov	r1, r4
	mov	r0, r6
	bl	protocol_nexwatch_decoder_feed_internal
	cmp	r0, #0
	bne	.L64
	add	r7, r5, #36
	mov	r2, r7
	mov	r1, r4
	eor	r0, r6, #1
	bl	protocol_nexwatch_decoder_feed_internal
	cmp	r0, #0
	beq	.L56
	b	.L64
.L53:
	cmp	r2, #120
	bls	.L54
.L58:
	subs	r4, r4, #120
	b	.L54
.L50:
	cmp	r6, #0
	bne	.L57
	b	.L58
	.size	protocol_nexwatch_decoder_feed, .-protocol_nexwatch_decoder_feed
	.global	protocol_nexwatch
	.section	.rodata.str1.1,"aMS",%progbits,1
.LC4:
	.ascii	"Nexwatch\000"
.LC5:
	.ascii	"Honeywell\000"
	.section	.rodata.protocol_nexwatch,"a"
	.align	2
	.type	protocol_nexwatch, %object
	.size	protocol_nexwatch, 64
protocol_nexwatch:
	.word	8
	.word	.LC4
	.word	.LC5
	.word	2
	.byte	6
	.space	3
	.word	protocol_nexwatch_alloc
	.word	protocol_nexwatch_free
	.word	protocol_nexwatch_get_data
	.word	protocol_nexwatch_decoder_start
	.word	protocol_nexwatch_decoder_feed
	.word	protocol_nexwatch_encoder_start
	.word	protocol_nexwatch_encoder_yield
	.space	4
	.word	protocol_nexwatch_render_data
	.word	protocol_nexwatch_render_brief_data
	.word	protocol_nexwatch_write_data
	.section	.data.magic_items,"aw"
	.type	magic_items, %object
	.size	magic_items, 45
magic_items:
	.byte	-66
	.ascii	"Quadrakey\000"
	.space	3
	.byte	0
	.byte	-120
	.ascii	"Nexkey\000"
	.space	6
	.byte	0
	.byte	-122
	.ascii	"Honeywell\000"
	.space	3
	.byte	0
