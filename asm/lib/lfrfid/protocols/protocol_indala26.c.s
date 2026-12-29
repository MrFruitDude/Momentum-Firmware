@ Main firmware build of lib/lfrfid/protocols/protocol_indala26.c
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
	.file	"protocol_indala26.c"
	.text
	.section	.text.protocol_indala26_get_data,"ax",%progbits
	.align	1
	.global	protocol_indala26_get_data
	.syntax unified
	.thumb
	.thumb_func
	.type	protocol_indala26_get_data, %function
protocol_indala26_get_data:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	adds	r0, r0, #52
	bx	lr
	.size	protocol_indala26_get_data, .-protocol_indala26_get_data
	.section	.text.protocol_indala26_alloc,"ax",%progbits
	.align	1
	.global	protocol_indala26_alloc
	.syntax unified
	.thumb
	.thumb_func
	.type	protocol_indala26_alloc, %function
protocol_indala26_alloc:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	movs	r0, #61
	b	malloc
	.size	protocol_indala26_alloc, .-protocol_indala26_alloc
	.section	.text.protocol_indala26_decoder_start,"ax",%progbits
	.align	1
	.global	protocol_indala26_decoder_start
	.syntax unified
	.thumb
	.thumb_func
	.type	protocol_indala26_decoder_start, %function
protocol_indala26_decoder_start:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, lr}
	movs	r5, #13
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
	add	r0, r4, #26
	bl	memset
	mov	r2, r5
	add	r0, r4, #39
	movs	r1, #0
	pop	{r3, r4, r5, lr}
	b	memset
	.size	protocol_indala26_decoder_start, .-protocol_indala26_decoder_start
	.section	.text.protocol_indala26_encoder_yield,"ax",%progbits
	.align	1
	.global	protocol_indala26_encoder_yield
	.syntax unified
	.thumb
	.thumb_func
	.type	protocol_indala26_encoder_yield, %function
protocol_indala26_encoder_yield:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, lr}
	ldrb	r2, [r0, #60]	@ zero_extendqisi2
	ldrb	r5, [r0, #59]	@ zero_extendqisi2
	mov	r4, r0
	and	r5, r5, #3
	cbz	r2, .L6
	adds	r5, r5, #1
	movs	r3, #0
	and	r5, r5, #3
	strb	r3, [r0, #60]
.L7:
	lsls	r5, r5, #30
	orr	r0, r5, #1
	pop	{r3, r4, r5, pc}
.L6:
	movs	r3, #1
	strb	r3, [r0, #60]
	ldrb	r3, [r0, #57]	@ zero_extendqisi2
	adds	r3, r3, #1
	uxtb	r3, r3
	cmp	r3, #15
	bhi	.L8
	strb	r3, [r0, #57]
.L9:
	rsb	r5, r5, #2
	and	r5, r5, #3
	b	.L7
.L8:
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
	adds	r3, r3, #1
	and	r3, r3, #63
	strb	r3, [r4, #56]
	b	.L9
	.size	protocol_indala26_encoder_yield, .-protocol_indala26_encoder_yield
	.section	.text.protocol_indala26_decoder_save,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	protocol_indala26_decoder_save, %function
protocol_indala26_decoder_save:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r2, r4, r5, lr}
	movs	r3, #33
	mov	r4, r1
	str	r3, [sp]
	movs	r2, #22
	mov	r3, r1
	movs	r1, #0
	mov	r5, r0
	bl	bit_lib_copy_bits
	movs	r3, #55
	str	r3, [sp]
	mov	r0, r5
	mov	r3, r4
	movs	r2, #5
	movs	r1, #22
	bl	bit_lib_copy_bits
	movs	r3, #62
	str	r3, [sp]
	movs	r2, #2
	mov	r3, r4
	movs	r1, #27
	mov	r0, r5
	bl	bit_lib_copy_bits
	add	sp, sp, #12
	@ sp needed
	pop	{r4, r5, pc}
	.size	protocol_indala26_decoder_save, .-protocol_indala26_decoder_save
	.section	.text.protocol_indala26_encoder_start,"ax",%progbits
	.align	1
	.global	protocol_indala26_encoder_start
	.syntax unified
	.thumb
	.thumb_func
	.type	protocol_indala26_encoder_start, %function
protocol_indala26_encoder_start:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r4, r5, r6, lr}
	mov	r6, r0
	movs	r5, #0
	movs	r3, #160
	str	r5, [r0, #4]	@ unaligned
	str	r5, [r0, #8]	@ unaligned
	strb	r5, [r0, #12]
	str	r3, [r6], #52
	mov	r4, r0
	movs	r2, #1
	movs	r1, #32
	bl	bit_lib_set_bit
	mov	r3, r6
	mov	r0, r4
	str	r5, [sp]
	movs	r2, #22
	movs	r1, #33
	bl	bit_lib_copy_bits
	movs	r3, #22
	str	r3, [sp]
	mov	r0, r4
	mov	r3, r6
	movs	r2, #5
	movs	r1, #55
	bl	bit_lib_copy_bits
	movs	r3, #27
	str	r3, [sp]
	movs	r2, #2
	mov	r3, r6
	mov	r0, r4
	movs	r1, #62
	bl	bit_lib_copy_bits
	movs	r1, #63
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
	.size	protocol_indala26_encoder_start, .-protocol_indala26_encoder_start
	.section	.text.protocol_indala26_write_data,"ax",%progbits
	.align	1
	.global	protocol_indala26_write_data
	.syntax unified
	.thumb
	.thumb_func
	.type	protocol_indala26_write_data, %function
protocol_indala26_write_data:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, lr}
	mov	r4, r1
	mov	r5, r0
	bl	protocol_indala26_encoder_start
	ldrb	r1, [r4]	@ zero_extendqisi2
	cbnz	r1, .L15
	ldr	r3, .L16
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
.L14:
	pop	{r3, r4, r5, pc}
.L15:
	movs	r0, #0
	b	.L14
.L17:
	.align	2
.L16:
	.word	528448
	.size	protocol_indala26_write_data, .-protocol_indala26_write_data
	.section	.text.protocol_indala26_decoder_feed_internal,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	protocol_indala26_decoder_feed_internal, %function
protocol_indala26_decoder_feed_internal:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	adds	r1, r1, #127
	cmp	r1, #16320
	push	{r4, r5, r6, r7, r8, lr}
	mov	r8, r0
	mov	r4, r2
	bcc	.L19
.L25:
	movs	r5, #0
.L20:
	mov	r0, r5
	pop	{r4, r5, r6, r7, r8, pc}
.L19:
	movs	r7, #0
	movs	r3, #255
	udiv	r6, r1, r3
.L21:
	cmp	r7, r6
	beq	.L25
	mov	r2, r8
	movs	r1, #13
	mov	r0, r4
	bl	bit_lib_push_bit
	ldr	r3, [r4]
	cmp	r3, #160
	beq	.L22
.L23:
	adds	r7, r7, #1
	b	.L21
.L22:
	movs	r1, #32
	mov	r0, r4
	bl	bit_lib_get_bit
	cmp	r0, #0
	beq	.L23
	ldr	r3, [r4, #8]
	cmp	r3, #160
	bne	.L23
	movs	r1, #96
	mov	r0, r4
	bl	bit_lib_get_bit
	mov	r5, r0
	cmp	r0, #0
	beq	.L23
	movs	r1, #61
	mov	r0, r4
	bl	bit_lib_get_bit
	cmp	r0, #0
	bne	.L23
	movs	r1, #60
	mov	r0, r4
	bl	bit_lib_get_bit
	cmp	r0, #0
	beq	.L20
	b	.L23
	.size	protocol_indala26_decoder_feed_internal, .-protocol_indala26_decoder_feed_internal
	.section	.rodata.protocol_indala26_decoder_feed.str1.1,"aMS",%progbits,1
.LC0:
	.ascii	"Positive\000"
.LC1:
	.ascii	"Indala26\000"
.LC2:
	.ascii	"Negative\000"
.LC3:
	.ascii	"Positive Corrupted\000"
.LC4:
	.ascii	"Negative Corrupted\000"
	.section	.text.protocol_indala26_decoder_feed,"ax",%progbits
	.align	1
	.global	protocol_indala26_decoder_feed
	.syntax unified
	.thumb
	.thumb_func
	.type	protocol_indala26_decoder_feed, %function
protocol_indala26_decoder_feed:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	cmp	r2, #127
	push	{r3, r4, r5, r6, r7, lr}
	mov	r5, r0
	mov	r6, r1
	mov	r4, r2
	bls	.L33
	mov	r2, r0
	mov	r1, r4
	mov	r0, r6
	bl	protocol_indala26_decoder_feed_internal
	cbz	r0, .L34
	mov	r1, r5
	add	r0, r5, #52
	bl	protocol_indala26_decoder_save
	ldr	r2, .L50
.L49:
	ldr	r1, .L50+4
	movs	r0, #5
	bl	furi_log_print_format
	movs	r0, #1
.L48:
	pop	{r3, r4, r5, r6, r7, pc}
.L34:
	add	r7, r5, #13
	mov	r2, r7
	mov	r1, r4
	eor	r0, r6, #1
	bl	protocol_indala26_decoder_feed_internal
	cbz	r0, .L36
	mov	r1, r7
	add	r0, r5, #52
	bl	protocol_indala26_decoder_save
	ldr	r2, .L50+8
	b	.L49
.L33:
	cmp	r2, #63
	bhi	.L38
.L42:
	movs	r0, #0
	b	.L48
.L38:
	cbz	r1, .L39
.L43:
	adds	r4, r4, #120
.L40:
	add	r7, r5, #26
	mov	r2, r7
	mov	r1, r4
	mov	r0, r6
	bl	protocol_indala26_decoder_feed_internal
	cbz	r0, .L41
	mov	r1, r7
	add	r0, r5, #52
	bl	protocol_indala26_decoder_save
	ldr	r2, .L50+12
	b	.L49
.L39:
	cmp	r2, #120
	bls	.L40
.L44:
	subs	r4, r4, #120
	b	.L40
.L41:
	add	r7, r5, #39
	mov	r2, r7
	mov	r1, r4
	eor	r0, r6, #1
	bl	protocol_indala26_decoder_feed_internal
	cmp	r0, #0
	beq	.L42
	mov	r1, r7
	add	r0, r5, #52
	bl	protocol_indala26_decoder_save
	ldr	r2, .L50+16
	b	.L49
.L36:
	cmp	r6, #0
	bne	.L43
	b	.L44
.L51:
	.align	2
.L50:
	.word	.LC0
	.word	.LC1
	.word	.LC2
	.word	.LC3
	.word	.LC4
	.size	protocol_indala26_decoder_feed, .-protocol_indala26_decoder_feed
	.section	.rodata.protocol_indala26_render_data_internal.str1.1,"aMS",%progbits,1
.LC5:
	.ascii	"FC: %u\012Card: %u\000"
.LC6:
	.ascii	"FC: %u\012Card: %u\012Parity: %c\012Checksum: %c\000"
	.section	.text.protocol_indala26_render_data_internal,"ax",%progbits
	.align	1
	.global	protocol_indala26_render_data_internal
	.syntax unified
	.thumb
	.thumb_func
	.type	protocol_indala26_render_data_internal, %function
protocol_indala26_render_data_internal:
	@ args = 0, pretend = 0, frame = 72
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, r8, r9, r10, fp, lr}
	add	r4, r0, #52
	sub	sp, sp, #84
	mov	fp, r1
	mov	r0, r4
	movs	r1, #24
	str	r2, [sp, #76]
	bl	bit_lib_get_bit
	movs	r1, #16
	str	r0, [sp, #8]
	mov	r0, r4
	bl	bit_lib_get_bit
	movs	r1, #11
	str	r0, [sp, #12]
	mov	r0, r4
	bl	bit_lib_get_bit
	movs	r1, #14
	str	r0, [sp, #16]
	mov	r0, r4
	bl	bit_lib_get_bit
	movs	r1, #15
	str	r0, [sp, #20]
	mov	r0, r4
	bl	bit_lib_get_bit
	movs	r1, #20
	str	r0, [sp, #24]
	mov	r0, r4
	bl	bit_lib_get_bit
	movs	r1, #6
	mov	r5, r0
	mov	r0, r4
	bl	bit_lib_get_bit
	movs	r1, #25
	str	r0, [sp, #28]
	mov	r0, r4
	bl	bit_lib_get_bit
	movs	r1, #9
	str	r0, [sp, #32]
	mov	r0, r4
	bl	bit_lib_get_bit
	movs	r1, #12
	str	r0, [sp, #36]
	mov	r0, r4
	bl	bit_lib_get_bit
	movs	r1, #10
	str	r0, [sp, #40]
	mov	r0, r4
	bl	bit_lib_get_bit
	movs	r1, #7
	str	r0, [sp, #44]
	mov	r0, r4
	bl	bit_lib_get_bit
	movs	r1, #19
	str	r0, [sp, #48]
	mov	r0, r4
	bl	bit_lib_get_bit
	movs	r1, #3
	str	r0, [sp, #52]
	mov	r0, r4
	bl	bit_lib_get_bit
	movs	r1, #2
	str	r0, [sp, #56]
	mov	r0, r4
	bl	bit_lib_get_bit
	movs	r1, #18
	str	r0, [sp, #60]
	mov	r0, r4
	bl	bit_lib_get_bit
	movs	r1, #13
	str	r0, [sp, #64]
	mov	r0, r4
	bl	bit_lib_get_bit
	movs	r1, #0
	str	r0, [sp, #72]
	mov	r0, r4
	bl	bit_lib_get_bit
	movs	r1, #4
	mov	r10, r0
	mov	r0, r4
	bl	bit_lib_get_bit
	movs	r1, #21
	mov	r9, r0
	mov	r0, r4
	bl	bit_lib_get_bit
	movs	r1, #23
	mov	r8, r0
	mov	r0, r4
	bl	bit_lib_get_bit
	movs	r1, #26
	mov	r7, r0
	mov	r0, r4
	bl	bit_lib_get_bit
	movs	r1, #17
	mov	r6, r0
	mov	r0, r4
	bl	bit_lib_get_bit
	movs	r1, #8
	str	r0, [sp, #68]
	mov	r0, r4
	bl	bit_lib_get_bit
	ldrd	r2, r3, [sp, #8]
	orr	r1, r3, r2, lsl #1
	ldr	r3, [sp, #16]
	sxtb	r1, r1
	orr	r1, r3, r1, lsl #1
	ldr	r3, [sp, #20]
	sxtb	r1, r1
	orr	r1, r3, r1, lsl #1
	ldr	r3, [sp, #24]
	sxtb	r1, r1
	orr	r1, r3, r1, lsl #1
	sxtb	r1, r1
	ldr	r3, [sp, #28]
	orr	r5, r5, r1, lsl #1
	sxtb	r5, r5
	orr	r5, r3, r5, lsl #1
	ldr	r3, [sp, #32]
	orr	r5, r3, r5, lsl #1
	ldrd	r2, r3, [sp, #36]
	orr	r1, r3, r2, lsl #1
	ldr	r3, [sp, #44]
	ldr	r2, [sp, #72]
	sxth	r1, r1
	orr	r1, r3, r1, lsl #1
	ldr	r3, [sp, #48]
	sxth	r1, r1
	orr	r1, r3, r1, lsl #1
	ldr	r3, [sp, #52]
	sxth	r1, r1
	orr	r1, r3, r1, lsl #1
	ldr	r3, [sp, #56]
	sxth	r1, r1
	orr	r1, r3, r1, lsl #1
	ldr	r3, [sp, #60]
	sxth	r1, r1
	orr	r1, r3, r1, lsl #1
	ldr	r3, [sp, #64]
	sxth	r1, r1
	orr	r1, r3, r1, lsl #1
	sxth	r1, r1
	orr	r2, r2, r1, lsl #1
	sxth	r2, r2
	orr	r10, r10, r2, lsl #1
	sxth	r10, r10
	orr	r9, r9, r10, lsl #1
	sxth	r9, r9
	orr	r8, r8, r9, lsl #1
	sxth	r8, r8
	orr	r7, r7, r8, lsl #1
	sxth	r7, r7
	ldr	r3, [sp, #68]
	orr	r6, r6, r7, lsl #1
	sxth	r6, r6
	orr	r2, r3, r6, lsl #1
	orr	r8, r0, r2, lsl #1
	movs	r1, #27
	mov	r0, r4
	bl	bit_lib_get_bit
	movs	r1, #28
	mov	r7, r0
	mov	r0, r4
	bl	bit_lib_get_bit
	orr	r0, r0, r7, lsl #1
	movs	r1, #1
	sxtb	r7, r0
	mov	r0, r4
	bl	bit_lib_get_bit
	uxtb	r5, r5
	uxth	r8, r8
	orr	r6, r8, r5, lsl #16
	movs	r1, #5
	mov	r9, r0
	mov	r0, r4
	bl	bit_lib_get_bit
	add	r1, r6, r6, lsr #2
	ubfx	r2, r6, #14, #1
	add	r2, r2, r1
	ubfx	r1, r6, #12, #1
	add	r2, r2, r1
	ubfx	r1, r6, #9, #1
	add	r2, r2, r1
	ubfx	r1, r6, #8, #1
	add	r2, r2, r1
	ubfx	r1, r6, #6, #1
	add	r2, r2, r1
	add	r2, r2, r6, lsr #5
	tst	r2, #1
	ldr	r3, [sp, #76]
	beq	.L53
	cmp	r7, #1
.L74:
	ite	ne
	movne	r7, #0
	moveq	r7, #1
	movs	r1, #12
	movs	r2, #0
.L56:
	lsr	r4, r6, r1
	lsls	r4, r4, #31
	it	mi
	addmi	r2, r2, #1
	add	r1, r1, #1
	it	mi
	uxtbmi	r2, r2
	cmp	r1, #24
	bne	.L56
	movs	r4, #0
	movs	r1, #1
.L58:
	lsr	ip, r6, r4
	tst	ip, #1
	it	ne
	addne	r1, r1, #1
	add	r4, r4, #1
	it	ne
	uxtbne	r1, r1
	cmp	r4, #12
	bne	.L58
	and	r1, r1, #1
	cmp	r1, r0
	beq	.L59
	cbnz	r3, .L60
	movs	r2, #45
.L61:
	cmp	r7, #0
	ite	eq
	moveq	r3, #45
	movne	r3, #43
	strd	r2, r3, [sp]
	ldr	r1, .L75
	mov	r3, r8
	mov	r2, r5
	mov	r0, fp
	bl	furi_string_printf
	add	sp, sp, #84
	@ sp needed
	pop	{r4, r5, r6, r7, r8, r9, r10, fp, pc}
.L53:
	cmp	r7, #2
	b	.L74
.L59:
	cbz	r3, .L62
.L60:
	ldr	r1, .L75+4
	mov	r3, r8
	mov	r2, r5
	mov	r0, fp
	add	sp, sp, #84
	@ sp needed
	pop	{r4, r5, r6, r7, r8, r9, r10, fp, lr}
	b	furi_string_printf
.L62:
	and	r2, r2, #1
	cmp	r2, r9
	ite	ne
	movne	r2, #45
	moveq	r2, #43
	b	.L61
.L76:
	.align	2
.L75:
	.word	.LC6
	.word	.LC5
	.size	protocol_indala26_render_data_internal, .-protocol_indala26_render_data_internal
	.section	.text.protocol_indala26_render_data,"ax",%progbits
	.align	1
	.global	protocol_indala26_render_data
	.syntax unified
	.thumb
	.thumb_func
	.type	protocol_indala26_render_data, %function
protocol_indala26_render_data:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	movs	r2, #0
	b	protocol_indala26_render_data_internal
	.size	protocol_indala26_render_data, .-protocol_indala26_render_data
	.section	.text.protocol_indala26_render_brief_data,"ax",%progbits
	.align	1
	.global	protocol_indala26_render_brief_data
	.syntax unified
	.thumb
	.thumb_func
	.type	protocol_indala26_render_brief_data, %function
protocol_indala26_render_brief_data:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	movs	r2, #1
	b	protocol_indala26_render_data_internal
	.size	protocol_indala26_render_brief_data, .-protocol_indala26_render_brief_data
	.global	protocol_indala26
	.section	.rodata.str1.1,"aMS",%progbits,1
.LC7:
	.ascii	"Motorola\000"
	.section	.rodata.protocol_indala26,"a"
	.align	2
	.type	protocol_indala26, %object
	.size	protocol_indala26, 64
protocol_indala26:
	.word	4
	.word	.LC1
	.word	.LC7
	.word	2
	.byte	6
	.space	3
	.word	protocol_indala26_alloc
	.word	protocol_indala26_free
	.word	protocol_indala26_get_data
	.word	protocol_indala26_decoder_start
	.word	protocol_indala26_decoder_feed
	.word	protocol_indala26_encoder_start
	.word	protocol_indala26_encoder_yield
	.space	4
	.word	protocol_indala26_render_data
	.word	protocol_indala26_render_brief_data
	.word	protocol_indala26_write_data
@ The same code is also used as:
	.global	protocol_keri_get_data
	.thumb_set	protocol_keri_get_data, protocol_indala26_get_data
	.global	protocol_keri_alloc
	.thumb_set	protocol_keri_alloc, protocol_indala26_alloc
	.global	protocol_nexwatch_alloc
	.thumb_set	protocol_nexwatch_alloc, protocol_indala26_alloc
	.global	protocol_keri_decoder_start
	.thumb_set	protocol_keri_decoder_start, protocol_indala26_decoder_start
	.global	protocol_keri_encoder_yield
	.thumb_set	protocol_keri_encoder_yield, protocol_indala26_encoder_yield
