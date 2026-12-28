@ Main firmware build of lib/lfrfid/protocols/protocol_electra.c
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
	.file	"protocol_electra.c"
	.text
	.section	.text.protocol_electra_get_data,"ax",%progbits
	.align	1
	.global	protocol_electra_get_data
	.syntax unified
	.thumb
	.thumb_func
	.type	protocol_electra_get_data, %function
protocol_electra_get_data:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	bx	lr
	.size	protocol_electra_get_data, .-protocol_electra_get_data
	.section	.text.protocol_electra_encoder_yield,"ax",%progbits
	.align	1
	.global	protocol_electra_encoder_yield
	.syntax unified
	.thumb
	.thumb_func
	.type	protocol_electra_encoder_yield, %function
protocol_electra_encoder_yield:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, lr}
	ldrb	r2, [r0, #24]	@ zero_extendqisi2
	ldrb	r4, [r0, #25]	@ zero_extendqisi2
	cmp	r2, #63
	bhi	.L3
	ldrd	r3, r7, [r0, #8]
	rsb	r6, r2, #63
	sub	r5, r2, #31
	rsb	r1, r2, #31
	lsrs	r3, r3, r6
	lsl	r5, r7, r5
	orrs	r3, r3, r5
	lsr	r1, r7, r1
	orrs	r3, r3, r1
	and	r3, r3, #1
	cbnz	r4, .L4
	movs	r1, #1
	strb	r1, [r0, #25]
	adds	r1, r2, r1
	eor	r3, r3, #1
	uxtb	r1, r1
.L5:
	strb	r1, [r0, #24]
	b	.L7
.L3:
	ldrd	r3, r7, [r0, #16]
	rsb	r6, r2, #127
	sub	r5, r2, #95
	rsb	r1, r2, #95
	lsrs	r3, r3, r6
	lsl	r5, r7, r5
	orrs	r3, r3, r5
	lsr	r1, r7, r1
	orrs	r3, r3, r1
	and	r3, r3, #1
	cbz	r4, .L6
.L4:
	movs	r2, #0
	strb	r2, [r0, #25]
.L7:
	adds	r0, r3, #1
	lsls	r0, r0, #30
	orr	r0, r0, #32
	pop	{r4, r5, r6, r7, pc}
.L6:
	movs	r1, #1
	add	r2, r2, r1
	strb	r1, [r0, #25]
	uxtb	r1, r2
	lsls	r2, r2, #24
	eor	r3, r3, #1
	bpl	.L5
	strb	r4, [r0, #24]
	b	.L7
	.size	protocol_electra_encoder_yield, .-protocol_electra_encoder_yield
	.section	.text.protocol_electra_alloc,"ax",%progbits
	.align	1
	.global	protocol_electra_alloc
	.syntax unified
	.thumb
	.thumb_func
	.type	protocol_electra_alloc, %function
protocol_electra_alloc:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	movs	r0, #32
	b	malloc
	.size	protocol_electra_alloc, .-protocol_electra_alloc
	.section	.text.protocol_electra_free,"ax",%progbits
	.align	1
	.global	protocol_electra_free
	.syntax unified
	.thumb
	.thumb_func
	.type	protocol_electra_free, %function
protocol_electra_free:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	b	free
	.size	protocol_electra_free, .-protocol_electra_free
	.section	.text.protocol_electra_decoder_start,"ax",%progbits
	.align	1
	.global	protocol_electra_decoder_start
	.syntax unified
	.thumb
	.thumb_func
	.type	protocol_electra_decoder_start, %function
protocol_electra_decoder_start:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	push	{r4, r5}
	movs	r3, #0
	movs	r4, #0
	movs	r5, #0
	str	r3, [r0]	@ unaligned
	str	r3, [r0, #4]	@ unaligned
	strd	r4, [r0, #8]
	strd	r4, [r0, #16]
	add	r2, r0, #26
	pop	{r4, r5}
	ldrb	r0, [r0, #26]	@ zero_extendqisi2
	movs	r1, #8
	b	manchester_advance
	.size	protocol_electra_decoder_start, .-protocol_electra_decoder_start
	.section	.text.electra_decode.constprop.0,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	electra_decode.constprop.0, %function
electra_decode.constprop.0:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, r8, r9, lr}
	ldrd	r3, r7, [r0]
	movs	r0, #0
	str	r0, [r2]	@ unaligned
	str	r0, [r2, #4]	@ unaligned
	movs	r0, #9
.L13:
	adds	r3, r3, r3
	add	r0, r0, #-1
	adcs	r7, r7, r7
	ands	r0, r0, #255
	bne	.L13
	mov	ip, r0
	mov	lr, r0
.L14:
	movs	r4, #0
	mov	r5, r7
	mov	r6, r4
.L16:
	adds	r9, r3, r3
	adc	r8, r5, r5
	cmp	r6, #4
	mov	r3, r9
	mov	r7, r8
	beq	.L15
	lsls	r4, r4, #1
	orr	r4, r4, r5, lsr #31
	uxtb	r4, r4
	adds	r6, r6, #1
	mov	r5, r8
	b	.L16
.L15:
	lsl	r5, lr, #4
	uxtb	r5, r5
	tst	ip, #1
	orr	lr, r5, r4
	beq	.L17
	ldrb	r4, [r2, r0]	@ zero_extendqisi2
	orr	r4, lr, r4
	strb	r4, [r2, r0]
	adds	r0, r0, #1
	uxtb	r0, r0
	mov	lr, #0
.L17:
	add	ip, ip, #1
	uxtb	ip, ip
	cmp	ip, #10
	bne	.L14
	ldrb	r3, [r1, #7]	@ zero_extendqisi2
	strb	r3, [r2, #5]
	ldrb	r3, [r1, #6]	@ zero_extendqisi2
	strb	r3, [r2, #6]
	ldrb	r3, [r1, #5]	@ zero_extendqisi2
	strb	r3, [r2, #7]
	pop	{r4, r5, r6, r7, r8, r9, pc}
	.size	electra_decode.constprop.0, .-electra_decode.constprop.0
	.section	.rodata.protocol_electra_decoder_feed.str1.1,"aMS",%progbits,1
.LC0:
	.ascii	"Unexpected column parity found. EM4100 data: %016ll"
	.ascii	"X\000"
.LC1:
	.ascii	"ELECTRA\000"
.LC2:
	.ascii	"Unexpected epilogue filler found: %016llX\000"
	.section	.text.protocol_electra_decoder_feed,"ax",%progbits
	.align	1
	.global	protocol_electra_decoder_feed
	.syntax unified
	.thumb
	.thumb_func
	.type	protocol_electra_decoder_feed, %function
protocol_electra_decoder_feed:
	@ args = 0, pretend = 0, frame = 16
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, r8, r9, r10, fp, lr}
	sub	r3, r2, #157
	cmp	r3, #198
	sub	sp, sp, #28
	mov	r4, r0
	bhi	.L25
	eor	r1, r1, #1
	lsls	r1, r1, #1
	uxtb	r1, r1
.L26:
	ldrb	r0, [r4, #26]	@ zero_extendqisi2
	add	r3, sp, #23
	add	r2, r4, #26
	bl	manchester_advance
	mov	r8, r0
	cmp	r0, #0
	beq	.L42
	ldrd	r3, r5, [r4, #8]
	ldrd	r2, r7, [r4, #16]
	adds	r3, r3, r3
	ldrb	r1, [sp, #23]	@ zero_extendqisi2
	ldr	ip, .L52+12
	adcs	r5, r5, r5
	adds	r2, r2, r2
	orr	r3, r3, r7, lsr #31
	adcs	r7, r7, r7
	orrs	r2, r2, r1
	lsrs	r1, r7, #23
	movs	r0, #0
	lsls	r1, r1, #23
	cmp	r1, ip
	it	eq
	cmpeq	r0, r0
	strd	r3, r5, [r4, #8]
	strd	r2, r7, [r4, #16]
	beq	.L42
	lsrs	r1, r5, #23
	and	r6, r3, #1
	lsls	r1, r1, #23
	cmp	r1, ip
	it	eq
	cmpeq	r6, r0
	bne	.L42
	add	r1, r4, #16
	mov	ip, #50
.L33:
	mov	r6, ip
	mov	lr, #0
	add	r9, ip, #5
.L32:
	rsb	fp, r6, #32
	sub	r10, r6, #32
	lsr	r0, r3, r6
	lsl	fp, r5, fp
	orr	r0, r0, fp
	lsr	r10, r5, r10
	orr	r0, r0, r10
	and	r0, r0, #1
	adds	r6, r6, #1
	add	r0, r0, lr
	cmp	r9, r6
	uxtb	lr, r0
	bne	.L32
	tst	lr, #1
	bne	.L42
	subs	ip, ip, #5
	bne	.L33
	add	r0, r4, #8
	mov	lr, #4
.L34:
	add	r6, lr, #55
	mov	ip, lr
	mov	r9, #0
	str	r6, [sp, #12]
.L35:
	rsb	fp, ip, #32
	sub	r10, ip, #32
	lsr	r6, r3, ip
	lsl	fp, r5, fp
	orr	r6, r6, fp
	lsr	r10, r5, r10
	orr	r6, r6, r10
	and	r6, r6, #1
	add	r6, r6, r9
	uxtb	r9, r6
	ldr	r6, [sp, #12]
	add	ip, ip, #5
	cmp	r6, ip
	bne	.L35
	tst	r9, #1
	beq	.L36
	movs	r1, #8
	bl	bit_lib_bytes_to_num_be
	strd	r0, [sp]
	ldr	r2, .L52
.L51:
	ldr	r1, .L52+4
	movs	r0, #5
	bl	furi_log_print_format
.L42:
	mov	r8, #0
.L49:
	mov	r0, r8
	add	sp, sp, #28
	@ sp needed
	pop	{r4, r5, r6, r7, r8, r9, r10, fp, pc}
.L25:
	mvn	r3, #412
	add	r2, r2, r3
	cmp	r2, #198
	bhi	.L42
	cmp	r1, #0
	ite	eq
	moveq	r1, #6
	movne	r1, #4
	b	.L26
.L36:
	subs	lr, lr, #1
	bne	.L34
	ubfx	r6, r7, #8, #8
	add	r3, r4, #15
	add	r5, r4, #20
.L40:
	ldrb	ip, [r3, #1]!	@ zero_extendqisi2
	cmp	ip, r6
	beq	.L39
	strd	r2, r7, [sp]
	ldr	r2, .L52+8
	b	.L51
.L39:
	cmp	r5, r3
	bne	.L40
	mov	r2, r4
	bl	electra_decode.constprop.0
	b	.L49
.L53:
	.align	2
.L52:
	.word	.LC0
	.word	.LC1
	.word	.LC2
	.word	-8388608
	.size	protocol_electra_decoder_feed, .-protocol_electra_decoder_feed
	.section	.text.protocol_electra_encoder_start,"ax",%progbits
	.align	1
	.global	protocol_electra_encoder_start
	.syntax unified
	.thumb
	.thumb_func
	.type	protocol_electra_encoder_start, %function
protocol_electra_encoder_start:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, lr}
	movw	r3, #511
	subs	r4, r0, #1
	adds	r5, r0, #4
	movs	r2, #0
.L57:
	ldrb	r7, [r4, #1]!	@ zero_extendqisi2
	movs	r1, #7
	movs	r6, #0
.L55:
	asr	ip, r7, r1
	adds	r3, r3, r3
	and	ip, ip, #1
	add	r1, r1, #-1
	add	r6, r6, ip
	adcs	r2, r2, r2
	cmp	r1, #3
	uxtb	r6, r6
	orr	r3, r3, ip
	bne	.L55
	adds	r3, r3, r3
	and	r6, r6, #1
	orr	r3, r3, r6
	adcs	r2, r2, r2
	movs	r6, #0
.L56:
	asr	ip, r7, r1
	adds	r3, r3, r3
	and	ip, ip, #1
	add	r6, r6, ip
	adcs	r2, r2, r2
	subs	r1, r1, #1
	uxtb	r6, r6
	orr	r3, r3, ip
	bcs	.L56
	adds	r3, r3, r3
	adcs	r2, r2, r2
	and	r6, r6, #1
	cmp	r5, r4
	orr	r3, r3, r6
	bne	.L57
	movs	r1, #4
.L58:
	movs	r6, #4
	movs	r4, #0
.L59:
	rsb	ip, r6, #32
	sub	r7, r6, #32
	lsr	r5, r3, r6
	lsl	ip, r2, ip
	orr	r5, r5, ip
	lsr	r7, r2, r7
	orrs	r5, r5, r7
	and	r5, r5, #1
	adds	r6, r6, #5
	add	r4, r4, r5
	cmp	r6, #54
	uxtb	r4, r4
	bne	.L59
	adds	r3, r3, r3
	add	r1, r1, #-1
	adcs	r2, r2, r2
	and	r4, r4, #1
	ands	r1, r1, #255
	orr	r3, r3, r4
	bne	.L58
	adds	r3, r3, r3
	adcs	r2, r2, r2
	strd	r3, r2, [r0, #8]
	ldrh	r2, [r0, #5]	@ unaligned
	ldrb	r4, [r0, #7]	@ zero_extendqisi2
	mov	r3, #256
	rev16	r2, r2
	strh	r3, [r0, #24]	@ movhi
	uxth	r2, r2
	mov	r3, r1
	movs	r1, #6
.L61:
	subs	r1, r1, #1
	lsls	r3, r3, #8
	ands	r1, r1, #255
	orr	r3, r3, r2, lsr #24
	orr	r2, r4, r2, lsl #8
	bne	.L61
	strd	r2, r3, [r0, #16]
	movs	r0, #1
	pop	{r4, r5, r6, r7, pc}
	.size	protocol_electra_encoder_start, .-protocol_electra_encoder_start
	.section	.text.protocol_electra_write_data,"ax",%progbits
	.align	1
	.global	protocol_electra_write_data
	.syntax unified
	.thumb
	.thumb_func
	.type	protocol_electra_write_data, %function
protocol_electra_write_data:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, r8, r9, r10, lr}
	mov	r5, r0
	mov	r4, r1
	bl	protocol_electra_encoder_start
	mov	r2, r5
	add	r1, r5, #16
	add	r0, r5, #8
	bl	electra_decode.constprop.0
	mov	r0, r5
	bl	protocol_electra_encoder_start
	ldrb	r3, [r4]	@ zero_extendqisi2
	cbnz	r3, .L68
	ldr	r3, .L74
	str	r3, [r4, #4]
	ldrd	r3, r2, [r5, #8]
	strd	r2, r3, [r4, #8]
	ldrd	r3, r2, [r5, #16]
	strd	r2, r3, [r4, #16]
	movs	r3, #5
	str	r3, [r4, #36]
.L69:
	movs	r0, #1
.L70:
	pop	{r4, r5, r6, r7, r8, r9, r10, pc}
.L68:
	cmp	r3, #1
	bne	.L72
	movs	r2, #0
	ldr	r3, .L74+4
	str	r3, [r4, #20]
	ldrd	ip, r6, [r5, #8]
	ldrd	r7, lr, [r5, #16]
	mov	r3, r2
	mov	r5, r2
	mov	r1, r2
	mov	r0, r2
.L71:
	adds	r1, r1, r1
	rsb	r10, r2, #32
	adc	r9, r0, r0
	sub	r8, r2, #32
	lsr	r0, ip, r2
	lsl	r10, r6, r10
	orr	r0, r0, r10
	lsr	r8, r6, r8
	orr	r0, r0, r8
	and	r0, r0, #1
	rsb	r10, r2, #32
	sub	r8, r2, #32
	orrs	r1, r1, r0
	lsl	r10, lr, r10
	mov	r0, r9
	adds	r9, r3, r3
	lsr	r3, r7, r2
	orr	r3, r3, r10
	lsr	r8, lr, r8
	orr	r3, r3, r8
	add	r2, r2, #1
	adcs	r5, r5, r5
	and	r3, r3, #1
	cmp	r2, #64
	orr	r3, r3, r9
	bne	.L71
	strd	r3, r5, [r4, #32]
	mov	r3, #496
	strd	r1, r0, [r4, #24]
	strh	r3, [r4, #68]	@ movhi
	b	.L69
.L72:
	movs	r0, #0
	b	.L70
.L75:
	.align	2
.L74:
	.word	1343616
	.word	131167
	.size	protocol_electra_write_data, .-protocol_electra_write_data
	.section	.rodata.protocol_electra_render_data.str1.1,"aMS",%progbits,1
.LC3:
	.ascii	"Epilogue: %016llX\000"
	.section	.text.protocol_electra_render_data,"ax",%progbits
	.align	1
	.global	protocol_electra_render_data
	.syntax unified
	.thumb
	.thumb_func
	.type	protocol_electra_render_data, %function
protocol_electra_render_data:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, lr}
	mov	r4, r1
	mov	r5, r0
	bl	protocol_electra_encoder_start
	ldrd	r2, [r5, #16]
	mov	r0, r4
	ldr	r1, .L77
	pop	{r4, r5, r6, lr}
	b	furi_string_printf
.L78:
	.align	2
.L77:
	.word	.LC3
	.size	protocol_electra_render_data, .-protocol_electra_render_data
	.global	protocol_electra
	.section	.rodata.str1.1,"aMS",%progbits,1
.LC4:
	.ascii	"Electra\000"
	.section	.rodata.protocol_electra,"a"
	.align	2
	.type	protocol_electra, %object
	.size	protocol_electra, 64
protocol_electra:
	.word	8
	.word	.LC4
	.word	.LC4
	.word	3
	.byte	3
	.space	3
	.word	protocol_electra_alloc
	.word	protocol_electra_free
	.word	protocol_electra_get_data
	.word	protocol_electra_decoder_start
	.word	protocol_electra_decoder_feed
	.word	protocol_electra_encoder_start
	.word	protocol_electra_encoder_yield
	.space	4
	.word	protocol_electra_render_data
	.word	protocol_electra_render_data
	.word	protocol_electra_write_data
@ The same code is also used as:
	.global	protocol_em4100_get_data
	.thumb_set	protocol_em4100_get_data, protocol_electra_get_data
	.global	protocol_gallagher_get_data
	.thumb_set	protocol_gallagher_get_data, protocol_electra_get_data
	.global	protocol_insta_fob_get_data
	.thumb_set	protocol_insta_fob_get_data, protocol_electra_get_data
	.global	protocol_noralsy_get_data
	.thumb_set	protocol_noralsy_get_data, protocol_electra_get_data
	.global	protocol_securakey_get_data
	.thumb_set	protocol_securakey_get_data, protocol_electra_get_data
	.global	protocol_viking_get_data
	.thumb_set	protocol_viking_get_data, protocol_electra_get_data
	.global	protocol_gproxii_alloc
	.thumb_set	protocol_gproxii_alloc, protocol_electra_alloc
	.global	protocol_pac_stanley_alloc
	.thumb_set	protocol_pac_stanley_alloc, protocol_electra_alloc
	.global	protocol_em4100_free
	.thumb_set	protocol_em4100_free, protocol_electra_free
	.global	protocol_fdx_b_free
	.thumb_set	protocol_fdx_b_free, protocol_electra_free
	.global	protocol_gallagher_free
	.thumb_set	protocol_gallagher_free, protocol_electra_free
	.global	protocol_gproxii_free
	.thumb_set	protocol_gproxii_free, protocol_electra_free
	.global	protocol_idteck_free
	.thumb_set	protocol_idteck_free, protocol_electra_free
	.global	protocol_indala224_free
	.thumb_set	protocol_indala224_free, protocol_electra_free
	.global	protocol_indala26_free
	.thumb_set	protocol_indala26_free, protocol_electra_free
	.global	protocol_jablotron_free
	.thumb_set	protocol_jablotron_free, protocol_electra_free
	.global	protocol_keri_free
	.thumb_set	protocol_keri_free, protocol_electra_free
	.global	protocol_nexwatch_free
	.thumb_set	protocol_nexwatch_free, protocol_electra_free
	.global	protocol_noralsy_free
	.thumb_set	protocol_noralsy_free, protocol_electra_free
	.global	protocol_pac_stanley_free
	.thumb_set	protocol_pac_stanley_free, protocol_electra_free
	.global	protocol_securakey_free
	.thumb_set	protocol_securakey_free, protocol_electra_free
	.global	protocol_viking_free
	.thumb_set	protocol_viking_free, protocol_electra_free
	.global	fsk_demod_free
	.thumb_set	fsk_demod_free, protocol_electra_free
	.global	fsk_osc_free
	.thumb_set	fsk_osc_free, protocol_electra_free
	.global	varint_pair_free
	.thumb_set	varint_pair_free, protocol_electra_free
