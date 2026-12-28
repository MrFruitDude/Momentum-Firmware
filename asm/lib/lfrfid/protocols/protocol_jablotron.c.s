@ Main firmware build of lib/lfrfid/protocols/protocol_jablotron.c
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
	.file	"protocol_jablotron.c"
	.text
	.section	.text.protocol_jablotron_get_data,"ax",%progbits
	.align	1
	.global	protocol_jablotron_get_data
	.syntax unified
	.thumb
	.thumb_func
	.type	protocol_jablotron_get_data, %function
protocol_jablotron_get_data:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	adds	r0, r0, #18
	bx	lr
	.size	protocol_jablotron_get_data, .-protocol_jablotron_get_data
	.section	.text.protocol_jablotron_alloc,"ax",%progbits
	.align	1
	.global	protocol_jablotron_alloc
	.syntax unified
	.thumb
	.thumb_func
	.type	protocol_jablotron_alloc, %function
protocol_jablotron_alloc:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	movs	r0, #24
	b	malloc
	.size	protocol_jablotron_alloc, .-protocol_jablotron_alloc
	.section	.text.protocol_jablotron_free,"ax",%progbits
	.align	1
	.global	protocol_jablotron_free
	.syntax unified
	.thumb
	.thumb_func
	.type	protocol_jablotron_free, %function
protocol_jablotron_free:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	b	free
	.size	protocol_jablotron_free, .-protocol_jablotron_free
	.section	.text.protocol_jablotron_decoder_start,"ax",%progbits
	.align	1
	.global	protocol_jablotron_decoder_start
	.syntax unified
	.thumb
	.thumb_func
	.type	protocol_jablotron_decoder_start, %function
protocol_jablotron_decoder_start:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	movs	r3, #0
	str	r3, [r0, #8]	@ unaligned
	str	r3, [r0, #12]	@ unaligned
	strh	r3, [r0, #16]	@ unaligned
	strb	r3, [r0]
	bx	lr
	.size	protocol_jablotron_decoder_start, .-protocol_jablotron_decoder_start
	.section	.text.protocol_jablotron_encoder_yield,"ax",%progbits
	.align	1
	.global	protocol_jablotron_encoder_yield
	.syntax unified
	.thumb
	.thumb_func
	.type	protocol_jablotron_encoder_yield, %function
protocol_jablotron_encoder_yield:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	ldrb	r3, [r0, #1]	@ zero_extendqisi2
	ldr	r1, [r0, #4]
	eor	r3, r3, #1
	push	{r4, lr}
	mov	r4, r0
	strb	r3, [r0, #1]
	adds	r0, r0, #8
	bl	bit_lib_get_bit
	cbz	r0, .L6
	ldr	r3, [r4, #4]
	adds	r3, r3, #1
	and	r3, r3, #63
	str	r3, [r4, #4]
	movs	r0, #64
.L7:
	ldrb	r3, [r4, #1]	@ zero_extendqisi2
	adds	r3, r3, #1
	orr	r0, r0, r3, lsl #30
	pop	{r4, pc}
.L6:
	ldrb	r3, [r4]	@ zero_extendqisi2
	cbz	r3, .L9
	ldr	r3, [r4, #4]
	adds	r3, r3, #1
	and	r3, r3, #63
	str	r3, [r4, #4]
.L8:
	strb	r0, [r4]
	movs	r0, #32
	b	.L7
.L9:
	movs	r0, #1
	b	.L8
	.size	protocol_jablotron_encoder_yield, .-protocol_jablotron_encoder_yield
	.section	.text.protocol_jablotron_checksum,"ax",%progbits
	.align	1
	.global	protocol_jablotron_checksum
	.syntax unified
	.thumb
	.thumb_func
	.type	protocol_jablotron_checksum, %function
protocol_jablotron_checksum:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, lr}
	mov	r6, r0
	movs	r5, #16
	movs	r4, #0
.L11:
	mov	r1, r5
	movs	r2, #8
	mov	r0, r6
	bl	bit_lib_get_bits
	adds	r5, r5, #8
	add	r4, r4, r0
	cmp	r5, #56
	uxtb	r4, r4
	bne	.L11
	eor	r0, r4, #58
	pop	{r4, r5, r6, pc}
	.size	protocol_jablotron_checksum, .-protocol_jablotron_checksum
	.section	.text.protocol_jablotron_encoder_start,"ax",%progbits
	.align	1
	.global	protocol_jablotron_encoder_start
	.syntax unified
	.thumb
	.thumb_func
	.type	protocol_jablotron_encoder_start, %function
protocol_jablotron_encoder_start:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r4, r5, r6, lr}
	add	r5, r0, #8
	mov	r4, r0
	movs	r3, #8
	mov	r0, r5
	movs	r2, #255
	movs	r1, #0
	bl	bit_lib_set_bits
	movs	r3, #8
	movs	r6, #0
	mov	r1, r3
	mov	r0, r5
	movs	r2, #255
	bl	bit_lib_set_bits
	add	r3, r4, #18
	movs	r2, #40
	movs	r1, #16
	mov	r0, r5
	str	r6, [sp]
	bl	bit_lib_copy_bits
	mov	r0, r5
	bl	protocol_jablotron_checksum
	movs	r3, #8
	mov	r2, r0
	movs	r1, #56
	mov	r0, r5
	bl	bit_lib_set_bits
	movs	r0, #1
	str	r6, [r4, #4]
	strh	r6, [r4]	@ movhi
	add	sp, sp, #8
	@ sp needed
	pop	{r4, r5, r6, pc}
	.size	protocol_jablotron_encoder_start, .-protocol_jablotron_encoder_start
	.section	.text.protocol_jablotron_card_id,"ax",%progbits
	.align	1
	.global	protocol_jablotron_card_id
	.syntax unified
	.thumb
	.thumb_func
	.type	protocol_jablotron_card_id, %function
protocol_jablotron_card_id:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, lr}
	adds	r3, r0, #4
	subs	r5, r0, #1
	movs	r0, #0
	mov	r1, r0
	movs	r6, #100
	movs	r7, #10
.L15:
	ldrb	r4, [r5, #1]!	@ zero_extendqisi2
	umull	r0, r2, r0, r6
	mla	r1, r6, r1, r2
	lsrs	r2, r4, #4
	and	r4, r4, #15
	smlabb	r2, r7, r2, r4
	adds	r0, r2, r0
	adc	r1, r1, #0
	cmp	r3, r5
	bne	.L15
	pop	{r4, r5, r6, r7, pc}
	.size	protocol_jablotron_card_id, .-protocol_jablotron_card_id
	.section	.rodata.protocol_jablotron_render_data.str1.1,"aMS",%progbits,1
.LC0:
	.ascii	"Card: %llX\000"
	.section	.text.protocol_jablotron_render_data,"ax",%progbits
	.align	1
	.global	protocol_jablotron_render_data
	.syntax unified
	.thumb
	.thumb_func
	.type	protocol_jablotron_render_data, %function
protocol_jablotron_render_data:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	adds	r0, r0, #18
	mov	r4, r1
	bl	protocol_jablotron_card_id
	mov	r2, r0
	mov	r3, r1
	mov	r0, r4
	ldr	r1, .L18
	pop	{r4, lr}
	b	furi_string_printf
.L19:
	.align	2
.L18:
	.word	.LC0
	.size	protocol_jablotron_render_data, .-protocol_jablotron_render_data
	.section	.text.protocol_jablotron_decode,"ax",%progbits
	.align	1
	.global	protocol_jablotron_decode
	.syntax unified
	.thumb
	.thumb_func
	.type	protocol_jablotron_decode, %function
protocol_jablotron_decode:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r2, lr}
	movs	r3, #16
	str	r3, [sp]
	movs	r2, #40
	add	r3, r0, #8
	movs	r1, #0
	adds	r0, r0, #18
	bl	bit_lib_copy_bits
	add	sp, sp, #12
	@ sp needed
	ldr	pc, [sp], #4
	.size	protocol_jablotron_decode, .-protocol_jablotron_decode
	.section	.text.protocol_jablotron_decoder_feed,"ax",%progbits
	.align	1
	.global	protocol_jablotron_decoder_feed
	.syntax unified
	.thumb
	.thumb_func
	.type	protocol_jablotron_decoder_feed, %function
protocol_jablotron_decoder_feed:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	sub	r3, r2, #136
	cmp	r3, #240
	push	{r4, r5, r6, lr}
	mov	r4, r0
	bhi	.L22
	ldrb	r3, [r0]	@ zero_extendqisi2
	cbnz	r3, .L23
	movs	r3, #1
.L30:
	strb	r3, [r4]
.L24:
	movs	r0, #0
.L27:
	pop	{r4, r5, r6, pc}
.L23:
	movs	r2, #0
	movs	r1, #10
	adds	r0, r0, #8
	bl	bit_lib_push_bit
	movs	r3, #0
	strb	r3, [r4]
.L25:
	add	r5, r4, #8
	movs	r2, #16
	movs	r1, #0
	mov	r0, r5
	bl	bit_lib_get_bits_16
	movw	r3, #65535
	cmp	r0, r3
	mov	r6, r0
	bne	.L24
	movs	r2, #16
	movs	r1, #64
	mov	r0, r5
	bl	bit_lib_get_bits_16
	cmp	r0, r6
	bne	.L24
	movs	r2, #8
	movs	r1, #56
	mov	r0, r5
	bl	bit_lib_get_bits
	mov	r6, r0
	mov	r0, r5
	bl	protocol_jablotron_checksum
	cmp	r6, r0
	bne	.L24
	mov	r0, r4
	bl	protocol_jablotron_decode
	movs	r0, #1
	b	.L27
.L22:
	sub	r2, r2, #392
	cmp	r2, #240
	bhi	.L26
	ldrb	r3, [r0]	@ zero_extendqisi2
	cbnz	r3, .L26
	movs	r2, #1
	movs	r1, #10
	adds	r0, r0, #8
	bl	bit_lib_push_bit
	b	.L25
.L26:
	movs	r3, #0
	b	.L30
	.size	protocol_jablotron_decoder_feed, .-protocol_jablotron_decoder_feed
	.section	.text.protocol_jablotron_write_data,"ax",%progbits
	.align	1
	.global	protocol_jablotron_write_data
	.syntax unified
	.thumb
	.thumb_func
	.type	protocol_jablotron_write_data, %function
protocol_jablotron_write_data:
	@ args = 0, pretend = 0, frame = 8
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r4, r5, r6, r7, r8, lr}
	mov	r6, r0
	mov	r5, r1
	bl	protocol_jablotron_encoder_start
	mov	r0, r6
	bl	protocol_jablotron_decode
	mov	r0, r6
	bl	protocol_jablotron_encoder_start
	ldrb	r1, [r5]	@ zero_extendqisi2
	cbnz	r1, .L32
	ldr	r3, .L38
	str	r3, [r5, #4]
	adds	r6, r6, #8
	movs	r2, #32
	mov	r0, r6
	bl	bit_lib_get_bits_32
	movs	r2, #32
	str	r0, [r5, #8]
	mov	r1, r2
	mov	r0, r6
	bl	bit_lib_get_bits_32
	movs	r3, #3
	str	r0, [r5, #12]
	str	r3, [r5, #36]
.L33:
	movs	r0, #1
.L34:
	add	sp, sp, #8
	@ sp needed
	pop	{r4, r5, r6, r7, r8, pc}
.L32:
	cmp	r1, #1
	mov	r4, #0
	bne	.L36
	strd	r4, r4, [sp]
	ldr	r3, .L38+4
	str	r3, [r5, #20]
	adds	r6, r6, #8
.L35:
	ubfx	r7, r4, #5, #3
	add	r3, sp, #8
	add	r7, r3, r7, lsl #2
	rsb	r1, r4, #63
	ldr	r3, [r7, #-8]
	mov	r0, r6
	lsl	r8, r3, #1
	bl	bit_lib_get_bit
	adds	r4, r4, #1
	orr	r0, r0, r8
	cmp	r4, #64
	str	r0, [r7, #-8]
	bne	.L35
	ldr	r3, [sp, #4]
	str	r3, [r5, #24]
	ldr	r3, [sp]
	str	r3, [r5, #28]
	movs	r3, #112
	strh	r3, [r5, #68]	@ movhi
	b	.L33
.L36:
	mov	r0, r4
	b	.L34
.L39:
	.align	2
.L38:
	.word	1409088
	.word	98463
	.size	protocol_jablotron_write_data, .-protocol_jablotron_write_data
	.global	protocol_jablotron
	.section	.rodata.str1.1,"aMS",%progbits,1
.LC1:
	.ascii	"Jablotron\000"
	.section	.rodata.protocol_jablotron,"a"
	.align	2
	.type	protocol_jablotron, %object
	.size	protocol_jablotron, 64
protocol_jablotron:
	.word	5
	.word	.LC1
	.word	.LC1
	.word	1
	.byte	3
	.space	3
	.word	protocol_jablotron_alloc
	.word	protocol_jablotron_free
	.word	protocol_jablotron_get_data
	.word	protocol_jablotron_decoder_start
	.word	protocol_jablotron_decoder_feed
	.word	protocol_jablotron_encoder_start
	.word	protocol_jablotron_encoder_yield
	.space	4
	.word	protocol_jablotron_render_data
	.word	protocol_jablotron_render_data
	.word	protocol_jablotron_write_data
