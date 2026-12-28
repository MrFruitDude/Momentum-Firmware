@ Main firmware build of lib/lfrfid/protocols/protocol_keri.c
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
	.file	"protocol_keri.c"
	.text
	.section	.text.protocol_keri_get_data,"ax",%progbits
	.align	1
	.global	protocol_keri_get_data
	.syntax unified
	.thumb
	.thumb_func
	.type	protocol_keri_get_data, %function
protocol_keri_get_data:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	adds	r0, r0, #52
	bx	lr
	.size	protocol_keri_get_data, .-protocol_keri_get_data
	.section	.text.protocol_keri_alloc,"ax",%progbits
	.align	1
	.global	protocol_keri_alloc
	.syntax unified
	.thumb
	.thumb_func
	.type	protocol_keri_alloc, %function
protocol_keri_alloc:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	movs	r0, #61
	b	malloc
	.size	protocol_keri_alloc, .-protocol_keri_alloc
	.section	.text.protocol_keri_free,"ax",%progbits
	.align	1
	.global	protocol_keri_free
	.syntax unified
	.thumb
	.thumb_func
	.type	protocol_keri_free, %function
protocol_keri_free:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	b	free
	.size	protocol_keri_free, .-protocol_keri_free
	.section	.text.protocol_keri_decoder_start,"ax",%progbits
	.align	1
	.global	protocol_keri_decoder_start
	.syntax unified
	.thumb
	.thumb_func
	.type	protocol_keri_decoder_start, %function
protocol_keri_decoder_start:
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
	.size	protocol_keri_decoder_start, .-protocol_keri_decoder_start
	.section	.text.protocol_keri_encoder_yield,"ax",%progbits
	.align	1
	.global	protocol_keri_encoder_yield
	.syntax unified
	.thumb
	.thumb_func
	.type	protocol_keri_encoder_yield, %function
protocol_keri_encoder_yield:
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
	.size	protocol_keri_encoder_yield, .-protocol_keri_encoder_yield
	.section	.text.protocol_keri_decoder_save,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	protocol_keri_decoder_save, %function
protocol_keri_decoder_save:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	movs	r2, #32
	push	{r4, lr}
	mov	r4, r0
	mov	r0, r1
	mov	r1, r2
	bl	bit_lib_get_bits_32
	lsrs	r3, r0, #8
	strb	r3, [r4, #2]
	lsrs	r3, r0, #16
	strb	r3, [r4, #1]
	lsrs	r3, r0, #24
	strb	r0, [r4, #3]
	strb	r3, [r4]
	pop	{r4, pc}
	.size	protocol_keri_decoder_save, .-protocol_keri_decoder_save
	.section	.text.protocol_keri_encoder_start,"ax",%progbits
	.align	1
	.global	protocol_keri_encoder_start
	.syntax unified
	.thumb
	.thumb_func
	.type	protocol_keri_encoder_start, %function
protocol_keri_encoder_start:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r2, r4, r5, lr}
	mov	r3, r0
	movs	r5, #0
	movs	r2, #224
	str	r5, [r0, #4]	@ unaligned
	str	r5, [r0, #8]	@ unaligned
	strb	r5, [r0, #12]
	str	r2, [r3], #52
	movs	r2, #32
	mov	r1, r2
	str	r5, [sp]
	mov	r4, r0
	bl	bit_lib_copy_bits
	movs	r3, #1
	mov	r2, r3
	mov	r0, r4
	movs	r1, #32
	bl	bit_lib_set_bits
	movs	r1, #63
	mov	r0, r4
	bl	bit_lib_get_bit
	strb	r0, [r4, #58]
	movs	r0, #1
	strb	r5, [r4, #56]
	strb	r0, [r4, #59]
	strb	r0, [r4, #60]
	strb	r5, [r4, #57]
	add	sp, sp, #12
	@ sp needed
	pop	{r4, r5, pc}
	.size	protocol_keri_encoder_start, .-protocol_keri_encoder_start
	.section	.text.protocol_keri_write_data,"ax",%progbits
	.align	1
	.global	protocol_keri_write_data
	.syntax unified
	.thumb
	.thumb_func
	.type	protocol_keri_write_data, %function
protocol_keri_write_data:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, lr}
	ldrb	r3, [r0, #52]	@ zero_extendqisi2
	mov	r4, r1
	orn	r3, r3, #127
	strb	r3, [r0, #52]
	mov	r5, r0
	bl	protocol_keri_encoder_start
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
	.word	1614680128
	.size	protocol_keri_write_data, .-protocol_keri_write_data
	.section	.rodata.protocol_keri_render_data_internal.str1.1,"aMS",%progbits,1
.LC2:
	.ascii	"Internal ID: %lu\012FC: %lu; Card: %lu\000"
.LC3:
	.ascii	"Internal ID: %lu\012FC: %lu\012Card: %lu\000"
	.section	.text.protocol_keri_render_data_internal,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	protocol_keri_render_data_internal, %function
protocol_keri_render_data_internal:
	@ args = 0, pretend = 0, frame = 64
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, r8, r9, lr}
	adds	r0, r0, #52
	sub	sp, sp, #76
	mov	r6, r1
	mov	r7, r2
	movs	r1, #0
	movs	r2, #32
	bl	bit_lib_get_bits_32
	ldr	r3, .L30
	add	r4, sp, #8
	mov	ip, r0
	bic	r2, r0, #-2147483648
	add	lr, r3, #32
	mov	r8, r4
.L19:
	ldr	r0, [r3]	@ unaligned
	ldr	r1, [r3, #4]	@ unaligned
	mov	r5, r4
	stmia	r5!, {r0, r1}
	adds	r3, r3, #8
	cmp	r3, lr
	mov	r4, r5
	bne	.L19
	ldr	r3, .L30+4
	add	r4, sp, #40
	add	r9, r3, #32
	mov	lr, r4
.L20:
	ldr	r0, [r3]	@ unaligned
	ldr	r1, [r3, #4]	@ unaligned
	mov	r5, r4
	stmia	r5!, {r0, r1}
	adds	r3, r3, #8
	cmp	r3, r9
	mov	r4, r5
	bne	.L20
	movs	r4, #0
	mov	r0, r8
	mov	r1, r4
	mov	r3, r4
.L23:
	ldrb	r9, [r0], #1	@ zero_extendqisi2
	lsr	r5, ip, r4
	cmp	r9, #31
	ittt	ls
	andls	r8, r5, #1
	lslls	r8, r8, r9
	orrls	r1, r1, r8
	ldrb	r8, [lr], #1	@ zero_extendqisi2
	cmp	r8, #31
	itt	ls
	andls	r5, r5, #1
	lslls	r5, r5, r8
	add	r4, r4, #1
	it	ls
	orrls	r3, r3, r5
	cmp	r4, #32
	bne	.L23
	str	r1, [sp]
	cbz	r7, .L24
	ldr	r1, .L30+8
.L29:
	mov	r0, r6
	bl	furi_string_printf
	add	sp, sp, #76
	@ sp needed
	pop	{r4, r5, r6, r7, r8, r9, pc}
.L24:
	ldr	r1, .L30+12
	b	.L29
.L31:
	.align	2
.L30:
	.word	.LANCHOR0
	.word	.LANCHOR0+32
	.word	.LC2
	.word	.LC3
	.size	protocol_keri_render_data_internal, .-protocol_keri_render_data_internal
	.section	.text.protocol_keri_render_data,"ax",%progbits
	.align	1
	.global	protocol_keri_render_data
	.syntax unified
	.thumb
	.thumb_func
	.type	protocol_keri_render_data, %function
protocol_keri_render_data:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	movs	r2, #0
	b	protocol_keri_render_data_internal
	.size	protocol_keri_render_data, .-protocol_keri_render_data
	.section	.text.protocol_keri_render_brief_data,"ax",%progbits
	.align	1
	.global	protocol_keri_render_brief_data
	.syntax unified
	.thumb
	.thumb_func
	.type	protocol_keri_render_brief_data, %function
protocol_keri_render_brief_data:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	movs	r2, #1
	b	protocol_keri_render_data_internal
	.size	protocol_keri_render_brief_data, .-protocol_keri_render_brief_data
	.section	.text.protocol_keri_decoder_feed_internal,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	protocol_keri_decoder_feed_internal, %function
protocol_keri_decoder_feed_internal:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	adds	r1, r1, #127
	cmp	r1, #16320
	push	{r3, r4, r5, r6, r7, lr}
	mov	r7, r0
	mov	r4, r2
	bcc	.L35
.L41:
	movs	r0, #0
.L36:
	pop	{r3, r4, r5, r6, r7, pc}
.L35:
	movs	r6, #0
	movs	r3, #255
	udiv	r5, r1, r3
.L37:
	cmp	r6, r5
	beq	.L41
	mov	r2, r7
	movs	r1, #13
	mov	r0, r4
	bl	bit_lib_push_bit
	ldr	r3, [r4]
	cmp	r3, #224
	beq	.L38
.L39:
	adds	r6, r6, #1
	b	.L37
.L38:
	movs	r1, #32
	mov	r0, r4
	bl	bit_lib_get_bit
	cmp	r0, #0
	beq	.L39
	ldr	r3, [r4, #8]
	cmp	r3, #224
	bne	.L39
	movs	r1, #96
	mov	r0, r4
	bl	bit_lib_get_bit
	cmp	r0, #0
	bne	.L36
	b	.L39
	.size	protocol_keri_decoder_feed_internal, .-protocol_keri_decoder_feed_internal
	.section	.text.protocol_keri_decoder_feed,"ax",%progbits
	.align	1
	.global	protocol_keri_decoder_feed
	.syntax unified
	.thumb
	.thumb_func
	.type	protocol_keri_decoder_feed, %function
protocol_keri_decoder_feed:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	cmp	r2, #127
	push	{r3, r4, r5, r6, r7, lr}
	mov	r5, r0
	mov	r6, r1
	mov	r4, r2
	bls	.L46
	mov	r2, r0
	mov	r1, r4
	mov	r0, r6
	bl	protocol_keri_decoder_feed_internal
	cbz	r0, .L47
	mov	r1, r5
	add	r0, r5, #52
.L62:
	bl	protocol_keri_decoder_save
	movs	r0, #1
.L61:
	pop	{r3, r4, r5, r6, r7, pc}
.L47:
	add	r7, r5, #13
	mov	r2, r7
	mov	r1, r4
	eor	r0, r6, #1
	bl	protocol_keri_decoder_feed_internal
	cbz	r0, .L49
.L63:
	mov	r1, r7
	add	r0, r5, #52
	b	.L62
.L46:
	cmp	r2, #63
	bhi	.L51
.L55:
	movs	r0, #0
	b	.L61
.L51:
	cbz	r1, .L52
.L56:
	adds	r4, r4, #120
.L53:
	add	r7, r5, #26
	mov	r2, r7
	mov	r1, r4
	mov	r0, r6
	bl	protocol_keri_decoder_feed_internal
	cmp	r0, #0
	bne	.L63
	add	r7, r5, #39
	mov	r2, r7
	mov	r1, r4
	eor	r0, r6, #1
	bl	protocol_keri_decoder_feed_internal
	cmp	r0, #0
	beq	.L55
	b	.L63
.L52:
	cmp	r2, #120
	bls	.L53
.L57:
	subs	r4, r4, #120
	b	.L53
.L49:
	cmp	r6, #0
	bne	.L56
	b	.L57
	.size	protocol_keri_decoder_feed, .-protocol_keri_decoder_feed
	.global	protocol_keri
	.section	.rodata.str1.1,"aMS",%progbits,1
.LC4:
	.ascii	"Keri\000"
	.section	.rodata.protocol_keri,"a"
	.align	2
	.type	protocol_keri, %object
	.size	protocol_keri, 64
protocol_keri:
	.word	4
	.word	.LC4
	.word	.LC4
	.word	2
	.byte	6
	.space	3
	.word	protocol_keri_alloc
	.word	protocol_keri_free
	.word	protocol_keri_get_data
	.word	protocol_keri_decoder_start
	.word	protocol_keri_decoder_feed
	.word	protocol_keri_encoder_start
	.word	protocol_keri_encoder_yield
	.space	4
	.word	protocol_keri_render_data
	.word	protocol_keri_render_brief_data
	.word	protocol_keri_write_data
	.section	.rodata
	.set	.LANCHOR0,. + 0
.LC0:
	.ascii	"\377\377\377\377\015\014\024\005\020\006\025\021\010"
	.ascii	"\377\000\007\012\017\377\013\004\001\377\022\377\023"
	.ascii	"\002\016\003\011\377\377"
.LC1:
	.ascii	"\377\377\377\377\377\377\377\377\377\377\377\377\377"
	.ascii	"\000\377\377\377\377\002\377\377\377\003\377\004\377"
	.ascii	"\377\377\377\377\001\377"
