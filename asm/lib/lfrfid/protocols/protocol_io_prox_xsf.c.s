@ Main firmware build of lib/lfrfid/protocols/protocol_io_prox_xsf.c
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
	.file	"protocol_io_prox_xsf.c"
	.text
	.section	.text.protocol_io_prox_xsf_get_data,"ax",%progbits
	.align	1
	.global	protocol_io_prox_xsf_get_data
	.syntax unified
	.thumb
	.thumb_func
	.type	protocol_io_prox_xsf_get_data, %function
protocol_io_prox_xsf_get_data:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	adds	r0, r0, #20
	bx	lr
	.size	protocol_io_prox_xsf_get_data, .-protocol_io_prox_xsf_get_data
	.section	.text.protocol_io_prox_xsf_alloc,"ax",%progbits
	.align	1
	.global	protocol_io_prox_xsf_alloc
	.syntax unified
	.thumb
	.thumb_func
	.type	protocol_io_prox_xsf_alloc, %function
protocol_io_prox_xsf_alloc:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	movs	r0, #24
	bl	malloc
	movs	r3, #6
	mov	r4, r0
	movs	r2, #100
	movs	r1, #8
	movs	r0, #44
	bl	fsk_demod_alloc
	movs	r2, #64
	str	r0, [r4, #8]
	movs	r1, #10
	movs	r0, #8
	bl	fsk_osc_alloc
	str	r0, [r4]
	mov	r0, r4
	pop	{r4, pc}
	.size	protocol_io_prox_xsf_alloc, .-protocol_io_prox_xsf_alloc
	.section	.text.protocol_io_prox_xsf_free,"ax",%progbits
	.align	1
	.global	protocol_io_prox_xsf_free
	.syntax unified
	.thumb
	.thumb_func
	.type	protocol_io_prox_xsf_free, %function
protocol_io_prox_xsf_free:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	mov	r4, r0
	ldr	r0, [r0, #8]
	bl	fsk_demod_free
	ldr	r0, [r4]
	bl	fsk_osc_free
	mov	r0, r4
	pop	{r4, lr}
	b	free
	.size	protocol_io_prox_xsf_free, .-protocol_io_prox_xsf_free
	.section	.text.protocol_io_prox_xsf_decoder_start,"ax",%progbits
	.align	1
	.global	protocol_io_prox_xsf_decoder_start
	.syntax unified
	.thumb
	.thumb_func
	.type	protocol_io_prox_xsf_decoder_start, %function
protocol_io_prox_xsf_decoder_start:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	movs	r3, #0
	str	r3, [r0, #12]	@ unaligned
	str	r3, [r0, #16]	@ unaligned
	bx	lr
	.size	protocol_io_prox_xsf_decoder_start, .-protocol_io_prox_xsf_decoder_start
	.section	.text.protocol_io_prox_xsf_compute_checksum,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	protocol_io_prox_xsf_compute_checksum, %function
protocol_io_prox_xsf_compute_checksum:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, lr}
	mov	r6, r0
	movs	r5, #9
	movs	r4, #0
.L6:
	mov	r1, r5
	movs	r2, #8
	mov	r0, r6
	bl	bit_lib_get_bits
	adds	r5, r5, #9
	add	r4, r4, r0
	cmp	r5, #54
	uxtb	r4, r4
	bne	.L6
	mvns	r0, r4
	uxtb	r0, r0
	pop	{r4, r5, r6, pc}
	.size	protocol_io_prox_xsf_compute_checksum, .-protocol_io_prox_xsf_compute_checksum
	.section	.text.protocol_io_prox_xsf_encode,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	protocol_io_prox_xsf_encode, %function
protocol_io_prox_xsf_encode:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, lr}
	movs	r2, #0
	mov	r4, r1
	mov	r5, r0
	movs	r3, #8
	mov	r1, r2
	mov	r0, r4
	bl	bit_lib_set_bits
	mov	r0, r4
	movs	r2, #0
	movs	r1, #8
	bl	bit_lib_set_bit
	movs	r3, #8
	mov	r0, r4
	movs	r2, #240
	movs	r1, #9
	bl	bit_lib_set_bits
	mov	r0, r4
	movs	r2, #1
	movs	r1, #17
	bl	bit_lib_set_bit
	ldrb	r2, [r5]	@ zero_extendqisi2
	movs	r3, #8
	mov	r0, r4
	movs	r1, #18
	bl	bit_lib_set_bits
	mov	r0, r4
	movs	r2, #1
	movs	r1, #26
	bl	bit_lib_set_bit
	ldrb	r2, [r5, #1]	@ zero_extendqisi2
	movs	r3, #8
	mov	r0, r4
	movs	r1, #27
	bl	bit_lib_set_bits
	mov	r0, r4
	movs	r2, #1
	movs	r1, #35
	bl	bit_lib_set_bit
	ldrb	r2, [r5, #2]	@ zero_extendqisi2
	movs	r3, #8
	mov	r0, r4
	movs	r1, #36
	bl	bit_lib_set_bits
	mov	r0, r4
	movs	r2, #1
	movs	r1, #44
	bl	bit_lib_set_bit
	movs	r3, #8
	ldrb	r2, [r5, #3]	@ zero_extendqisi2
	mov	r0, r4
	movs	r1, #45
	bl	bit_lib_set_bits
	movs	r2, #1
	movs	r1, #53
	mov	r0, r4
	bl	bit_lib_set_bit
	mov	r0, r4
	bl	protocol_io_prox_xsf_compute_checksum
	movs	r3, #8
	mov	r2, r0
	movs	r1, #54
	mov	r0, r4
	bl	bit_lib_set_bits
	mov	r0, r4
	movs	r2, #1
	movs	r1, #62
	bl	bit_lib_set_bit
	mov	r0, r4
	movs	r2, #1
	pop	{r3, r4, r5, lr}
	movs	r1, #63
	b	bit_lib_set_bit
	.size	protocol_io_prox_xsf_encode, .-protocol_io_prox_xsf_encode
	.section	.text.protocol_io_prox_xsf_encoder_start,"ax",%progbits
	.align	1
	.global	protocol_io_prox_xsf_encoder_start
	.syntax unified
	.thumb
	.thumb_func
	.type	protocol_io_prox_xsf_encoder_start, %function
protocol_io_prox_xsf_encoder_start:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	add	r1, r0, #12
	mov	r4, r0
	adds	r0, r0, #20
	bl	protocol_io_prox_xsf_encode
	movs	r3, #0
	ldr	r0, [r4]
	strb	r3, [r4, #4]
	bl	fsk_osc_reset
	movs	r0, #1
	pop	{r4, pc}
	.size	protocol_io_prox_xsf_encoder_start, .-protocol_io_prox_xsf_encoder_start
	.section	.text.protocol_io_prox_xsf_encoder_yield,"ax",%progbits
	.align	1
	.global	protocol_io_prox_xsf_encoder_yield
	.syntax unified
	.thumb
	.thumb_func
	.type	protocol_io_prox_xsf_encoder_yield, %function
protocol_io_prox_xsf_encoder_yield:
	@ args = 0, pretend = 0, frame = 8
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r4, lr}
	mov	r4, r0
	ldrb	r1, [r0, #4]	@ zero_extendqisi2
	adds	r0, r0, #12
	bl	bit_lib_get_bit
	add	r3, sp, #4
	mov	r1, r0
	add	r2, sp, #3
	ldr	r0, [r4]
	bl	fsk_osc_next_half
	cbz	r0, .L11
	ldrb	r3, [r4, #4]	@ zero_extendqisi2
	adds	r3, r3, #1
	and	r3, r3, #63
	strb	r3, [r4, #4]
.L11:
	ldrb	r0, [sp, #3]	@ zero_extendqisi2
	ldr	r3, [sp, #4]
	adds	r0, r0, #1
	bic	r3, r3, #-1073741824
	orr	r0, r3, r0, lsl #30
	add	sp, sp, #8
	@ sp needed
	pop	{r4, pc}
	.size	protocol_io_prox_xsf_encoder_yield, .-protocol_io_prox_xsf_encoder_yield
	.section	.rodata.protocol_io_prox_xsf_render_data.str1.1,"aMS",%progbits,1
.LC0:
	.ascii	"FC: %hhu\012V: %hhu\012Card: %hu\000"
	.section	.text.protocol_io_prox_xsf_render_data,"ax",%progbits
	.align	1
	.global	protocol_io_prox_xsf_render_data
	.syntax unified
	.thumb
	.thumb_func
	.type	protocol_io_prox_xsf_render_data, %function
protocol_io_prox_xsf_render_data:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r2, lr}
	mov	r2, r0
	mov	r0, r1
	ldrh	r3, [r2, #22]	@ unaligned
	ldr	r1, .L16
	rev16	r3, r3
	uxth	r3, r3
	str	r3, [sp]
	ldrb	r3, [r2, #21]	@ zero_extendqisi2
	ldrb	r2, [r2, #20]	@ zero_extendqisi2
	bl	furi_string_printf
	add	sp, sp, #12
	@ sp needed
	ldr	pc, [sp], #4
.L17:
	.align	2
.L16:
	.word	.LC0
	.size	protocol_io_prox_xsf_render_data, .-protocol_io_prox_xsf_render_data
	.section	.rodata.protocol_io_prox_xsf_render_brief_data.str1.1,"aMS",%progbits,1
.LC1:
	.ascii	"FC: %hhu, V: %hhu\012Card: %hu\000"
	.section	.text.protocol_io_prox_xsf_render_brief_data,"ax",%progbits
	.align	1
	.global	protocol_io_prox_xsf_render_brief_data
	.syntax unified
	.thumb
	.thumb_func
	.type	protocol_io_prox_xsf_render_brief_data, %function
protocol_io_prox_xsf_render_brief_data:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r2, lr}
	mov	r2, r0
	mov	r0, r1
	ldrh	r3, [r2, #22]	@ unaligned
	ldr	r1, .L19
	rev16	r3, r3
	uxth	r3, r3
	str	r3, [sp]
	ldrb	r3, [r2, #21]	@ zero_extendqisi2
	ldrb	r2, [r2, #20]	@ zero_extendqisi2
	bl	furi_string_printf
	add	sp, sp, #12
	@ sp needed
	ldr	pc, [sp], #4
.L20:
	.align	2
.L19:
	.word	.LC1
	.size	protocol_io_prox_xsf_render_brief_data, .-protocol_io_prox_xsf_render_brief_data
	.section	.text.protocol_io_prox_xsf_decode,"ax",%progbits
	.align	1
	.global	protocol_io_prox_xsf_decode
	.syntax unified
	.thumb
	.thumb_func
	.type	protocol_io_prox_xsf_decode, %function
protocol_io_prox_xsf_decode:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, lr}
	movs	r2, #8
	mov	r4, r1
	movs	r1, #18
	mov	r5, r0
	bl	bit_lib_get_bits
	movs	r2, #8
	strb	r0, [r4]
	movs	r1, #27
	mov	r0, r5
	bl	bit_lib_get_bits
	movs	r2, #8
	strb	r0, [r4, #1]
	movs	r1, #36
	mov	r0, r5
	bl	bit_lib_get_bits
	movs	r2, #8
	strb	r0, [r4, #2]
	movs	r1, #45
	mov	r0, r5
	bl	bit_lib_get_bits
	strb	r0, [r4, #3]
	pop	{r3, r4, r5, pc}
	.size	protocol_io_prox_xsf_decode, .-protocol_io_prox_xsf_decode
	.section	.text.protocol_io_prox_xsf_decoder_feed,"ax",%progbits
	.align	1
	.global	protocol_io_prox_xsf_decoder_feed
	.syntax unified
	.thumb
	.thumb_func
	.type	protocol_io_prox_xsf_decoder_feed, %function
protocol_io_prox_xsf_decoder_feed:
	@ args = 0, pretend = 0, frame = 8
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, lr}
	sub	sp, sp, #20
	add	r3, sp, #12
	str	r3, [sp]
	mov	r4, r0
	add	r3, sp, #11
	ldr	r0, [r0, #8]
	bl	fsk_demod_feed
	movs	r6, #0
	add	r5, r4, #12
.L23:
	ldr	r3, [sp, #12]
	cmp	r3, r6
	bhi	.L26
	movs	r0, #0
	b	.L25
.L26:
	ldrb	r2, [sp, #11]	@ zero_extendqisi2
	movs	r1, #8
	mov	r0, r5
	bl	bit_lib_push_bit
	ldrb	r3, [r4, #12]	@ zero_extendqisi2
	cbnz	r3, .L24
	ldrb	r3, [r4, #13]	@ zero_extendqisi2
	lsrs	r3, r3, #6
	cmp	r3, #1
	bne	.L24
	ldrb	r3, [r4, #14]	@ zero_extendqisi2
	lsls	r7, r3, #25
	bpl	.L24
	ldrb	r3, [r4, #15]	@ zero_extendqisi2
	lsls	r0, r3, #26
	bpl	.L24
	ldrb	r3, [r4, #16]	@ zero_extendqisi2
	lsls	r1, r3, #27
	bpl	.L24
	ldrb	r3, [r4, #17]	@ zero_extendqisi2
	lsls	r2, r3, #28
	bpl	.L24
	ldrb	r3, [r4, #18]	@ zero_extendqisi2
	lsls	r3, r3, #29
	bpl	.L24
	ldrb	r3, [r4, #19]	@ zero_extendqisi2
	and	r3, r3, #3
	cmp	r3, #3
	bne	.L24
	mov	r0, r5
	bl	protocol_io_prox_xsf_compute_checksum
	movs	r2, #8
	mov	r7, r0
	movs	r1, #54
	mov	r0, r5
	bl	bit_lib_get_bits
	cmp	r7, r0
	bne	.L24
	mov	r0, r5
	add	r1, r4, #20
	bl	protocol_io_prox_xsf_decode
	movs	r0, #1
.L25:
	add	sp, sp, #20
	@ sp needed
	pop	{r4, r5, r6, r7, pc}
.L24:
	adds	r6, r6, #1
	b	.L23
	.size	protocol_io_prox_xsf_decoder_feed, .-protocol_io_prox_xsf_decoder_feed
	.section	.text.protocol_io_prox_xsf_write_data,"ax",%progbits
	.align	1
	.global	protocol_io_prox_xsf_write_data
	.syntax unified
	.thumb
	.thumb_func
	.type	protocol_io_prox_xsf_write_data, %function
protocol_io_prox_xsf_write_data:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, lr}
	add	r4, r0, #12
	add	r6, r0, #20
	mov	r5, r1
	mov	r0, r6
	mov	r1, r4
	bl	protocol_io_prox_xsf_encode
	mov	r1, r6
	mov	r0, r4
	bl	protocol_io_prox_xsf_decode
	mov	r1, r4
	mov	r0, r6
	bl	protocol_io_prox_xsf_encode
	ldrb	r1, [r5]	@ zero_extendqisi2
	cbnz	r1, .L44
	ldr	r3, .L45
	str	r3, [r5, #4]
	movs	r2, #32
	mov	r0, r4
	bl	bit_lib_get_bits_32
	movs	r2, #32
	str	r0, [r5, #8]
	mov	r1, r2
	mov	r0, r4
	bl	bit_lib_get_bits_32
	movs	r3, #3
	str	r0, [r5, #12]
	str	r3, [r5, #36]
	movs	r0, #1
.L43:
	pop	{r4, r5, r6, pc}
.L44:
	movs	r0, #0
	b	.L43
.L46:
	.align	2
.L45:
	.word	1339456
	.size	protocol_io_prox_xsf_write_data, .-protocol_io_prox_xsf_write_data
	.global	protocol_io_prox_xsf
	.section	.rodata.str1.1,"aMS",%progbits,1
.LC2:
	.ascii	"IoProxXSF\000"
.LC3:
	.ascii	"Kantech\000"
	.section	.rodata.protocol_io_prox_xsf,"a"
	.align	2
	.type	protocol_io_prox_xsf, %object
	.size	protocol_io_prox_xsf, 64
protocol_io_prox_xsf:
	.word	4
	.word	.LC2
	.word	.LC3
	.word	1
	.byte	3
	.space	3
	.word	protocol_io_prox_xsf_alloc
	.word	protocol_io_prox_xsf_free
	.word	protocol_io_prox_xsf_get_data
	.word	protocol_io_prox_xsf_decoder_start
	.word	protocol_io_prox_xsf_decoder_feed
	.word	protocol_io_prox_xsf_encoder_start
	.word	protocol_io_prox_xsf_encoder_yield
	.space	4
	.word	protocol_io_prox_xsf_render_data
	.word	protocol_io_prox_xsf_render_brief_data
	.word	protocol_io_prox_xsf_write_data
