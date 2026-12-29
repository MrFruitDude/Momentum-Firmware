@ Main firmware build of lib/heatshrink/heatshrink_decoder.c
@ hand-written: heatshrink_decoder_poll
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
	.file	"heatshrink_decoder.c"
	.text
	.section	.text.get_bits,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	get_bits, %function
get_bits:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	cmp	r1, #15
	push	{r4, r5, r6, r7, lr}
	mov	r3, r0
	bls	.L2
.L6:
	movw	r0, #65535
.L3:
	pop	{r4, r5, r6, r7, pc}
.L2:
	ldrh	r0, [r0]
	cbz	r0, .L4
	movs	r2, #0
	mov	r0, r2
.L7:
	mov	ip, #128
.L5:
	cmp	r2, r1
	bge	.L3
	ldrb	r6, [r3, #12]	@ zero_extendqisi2
	cbnz	r6, .L8
	ldrh	r7, [r3]
	cmp	r7, #0
	beq	.L6
	ldrh	r5, [r3, #2]
	adds	r4, r5, #1
	uxth	r4, r4
	add	r5, r5, r3
	strh	r4, [r3, #2]	@ movhi
	ldrb	r5, [r5, #18]	@ zero_extendqisi2
	strb	r5, [r3, #11]
	cmp	r7, r4
	itt	eq
	strheq	r6, [r3, #2]	@ movhi
	strheq	r6, [r3]	@ movhi
	strb	ip, [r3, #12]
.L8:
	ldrb	r4, [r3, #12]	@ zero_extendqisi2
	ldrb	r5, [r3, #11]	@ zero_extendqisi2
	lsls	r0, r0, #1
	tst	r4, r5
	uxth	r0, r0
	lsr	r4, r4, #1
	it	ne
	orrne	r0, r0, #1
	strb	r4, [r3, #12]
	adds	r2, r2, #1
	b	.L5
.L4:
	ldrb	r4, [r3, #12]	@ zero_extendqisi2
	subs	r5, r1, #1
	movs	r2, #1
	lsls	r2, r2, r5
	cmp	r4, r2
	blt	.L6
	mov	r2, r0
	b	.L7
	.size	get_bits, .-get_bits
	.section	.text.heatshrink_decoder_free,"ax",%progbits
	.align	1
	.global	heatshrink_decoder_free
	.syntax unified
	.thumb
	.thumb_func
	.type	heatshrink_decoder_free, %function
heatshrink_decoder_free:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	b	free
	.size	heatshrink_decoder_free, .-heatshrink_decoder_free
	.section	.text.heatshrink_decoder_reset,"ax",%progbits
	.align	1
	.global	heatshrink_decoder_reset
	.syntax unified
	.thumb
	.thumb_func
	.type	heatshrink_decoder_reset, %function
heatshrink_decoder_reset:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	ldrb	r2, [r0, #13]	@ zero_extendqisi2
	movs	r3, #1
	lsls	r3, r3, r2
	ldrh	r2, [r0, #16]
	mov	r4, r0
	add	r2, r2, r3
	movs	r1, #0
	adds	r0, r0, #18
	bl	memset
	movs	r3, #0
	strh	r3, [r4, #10]	@ movhi
	strb	r3, [r4, #12]
	strh	r3, [r4]	@ movhi
	strh	r3, [r4, #2]	@ movhi
	strh	r3, [r4, #4]	@ movhi
	strh	r3, [r4, #6]	@ movhi
	strh	r3, [r4, #8]	@ movhi
	pop	{r4, pc}
	.size	heatshrink_decoder_reset, .-heatshrink_decoder_reset
	.section	.text.heatshrink_decoder_alloc,"ax",%progbits
	.align	1
	.global	heatshrink_decoder_alloc
	.syntax unified
	.thumb
	.thumb_func
	.type	heatshrink_decoder_alloc, %function
heatshrink_decoder_alloc:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, r6, r7, lr}
	subs	r3, r1, #4
	cmp	r3, #11
	mov	r7, r0
	mov	r5, r1
	mov	r6, r2
	bhi	.L21
	cbz	r0, .L21
	cmp	r2, #2
	bls	.L21
	cmp	r1, r2
	bls	.L21
	movs	r0, #1
	lsls	r0, r0, r1
	add	r0, r0, r7
	adds	r0, r0, #18
	bl	malloc
	mov	r4, r0
	cbnz	r0, .L22
.L21:
	movs	r4, #0
.L20:
	mov	r0, r4
	pop	{r3, r4, r5, r6, r7, pc}
.L22:
	strh	r7, [r0, #16]	@ movhi
	strb	r5, [r0, #13]
	strb	r6, [r0, #14]
	bl	heatshrink_decoder_reset
	b	.L20
	.size	heatshrink_decoder_alloc, .-heatshrink_decoder_alloc
	.section	.text.heatshrink_decoder_sink,"ax",%progbits
	.align	1
	.global	heatshrink_decoder_sink
	.syntax unified
	.thumb
	.thumb_func
	.type	heatshrink_decoder_sink, %function
heatshrink_decoder_sink:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, r6, r7, lr}
	mov	r5, r2
	mov	r6, r3
	mov	r4, r0
	cbz	r0, .L32
	cbz	r1, .L32
	cbz	r3, .L32
	ldrh	r0, [r0]
	ldrh	r3, [r4, #16]
	subs	r3, r3, r0
	bne	.L29
	str	r3, [r6]
	movs	r0, #1
.L28:
	pop	{r3, r4, r5, r6, r7, pc}
.L29:
	cmp	r2, r3
	it	cs
	movcs	r5, r3
	adds	r0, r0, #18
	mov	r2, r5
	add	r0, r0, r4
	bl	memcpy
	ldrh	r3, [r4]
	add	r3, r3, r5
	strh	r3, [r4]	@ movhi
	movs	r0, #0
	str	r5, [r6]
	b	.L28
.L32:
	mov	r0, #-1
	b	.L28
	.size	heatshrink_decoder_sink, .-heatshrink_decoder_sink
@ HSD_poll_res heatshrink_decoder_poll(heatshrink_decoder*, uint8_t* out, size_t size, size_t* used)
@
@ Same states as the C version, but they stay in the program counter and the
@ decoder fields stay in registers until it has to stop. Bits are taken in one
@ step instead of one by one. All fields end up the same as with the C version.
@
@ r4 decoder         r5 next output byte   r6 output space left   r7 input, newest byte lowest
@ r8 bits left in r7 r9 next input byte    r10 input bytes left   r11 head_index
@ r12 window mask    lr window
	.section	.text.heatshrink_decoder_poll,"ax",%progbits
	.align	2
	.global	heatshrink_decoder_poll
	.syntax unified
	.thumb
	.thumb_func
	.type	heatshrink_decoder_poll, %function

	@ r0 = next \cnt bits with other bits above them, or stop in \state
	.macro	hs_bits cnt, state
	cmp	r8, \cnt
	bhs	77f
	movs	r3, #\state
	cmp	r10, #0
	beq	.Lhs_stop
	ldrb	r2, [r9], #1
	sub	r10, r10, #1
	orr	r7, r2, r7, lsl #8
	add	r8, r8, #8
77:	sub	r8, r8, \cnt
	lsr	r0, r7, r8
	.endm

heatshrink_decoder_poll:
	cmp	r0, #0
	it	ne
	cmpne	r1, #0
	it	ne
	cmpne	r3, #0
	beq	.Lhs_null
	push	{r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, ip, lr}
	mov	r4, r0
	mov	r5, r1
	mov	r6, r2
	movs	r0, #0
	str	r0, [r3]
	ldrb	r3, [r4, #10]		@ state
	cmp	r3, #6
	bhi	.Lhs_unknown

	ldrh	r0, [r4]		@ input_size
	ldrh	r1, [r4, #2]		@ input_index
	add	r9, r4, #18
	ldrh	r2, [r4, #16]		@ input_buffer_size
	sub	r10, r0, r1
	add	lr, r9, r2
	add	r9, r9, r1
	ldrb	r0, [r4, #12]		@ bit_index
	ldrb	r7, [r4, #11]		@ current_byte
	clz	r0, r0
	rsb	r8, r0, #32
	ldrb	r0, [r4, #13]		@ window_sz2
	mov	ip, #-1
	lsl	ip, ip, r0
	mvn	ip, ip
	ldrh	r11, [r4, #8]		@ head_index
	tbh	[pc, r3, lsl #1]
.Lhs_states:
	.2byte	(.Lhs_tag - .Lhs_states) / 2
	.2byte	(.Lhs_literal - .Lhs_states) / 2
	.2byte	(.Lhs_index_msb - .Lhs_states) / 2
	.2byte	(.Lhs_index_lsb - .Lhs_states) / 2
	.2byte	(.Lhs_count_msb - .Lhs_states) / 2
	.2byte	(.Lhs_count_lsb - .Lhs_states) / 2
	.2byte	(.Lhs_copy - .Lhs_states) / 2

.Lhs_literal:
	movs	r3, #1
	cbz	r6, .Lhs_stop
	hs_bits	#8, 1
	and	r1, r11, ip
	strb	r0, [r5], #1
	add	r11, r11, #1
	strb	r0, [lr, r1]
	subs	r6, r6, #1
.Lhs_tag:
	hs_bits	#1, 0
	lsls	r0, r0, #31
	bne	.Lhs_literal
	ldrb	r1, [r4, #13]
	cmp	r1, #8
	bhi	.Lhs_index_msb
	strh	r0, [r4, #6]		@ output_index = 0
	b	.Lhs_index_lsb

.Lhs_stop:	@ r3 = state to continue with
	ldrd	r0, r1, [sp], #8	@ size, used
	strb	r3, [r4, #10]
	subs	r0, r0, r6
	str	r0, [r1]
	strb	r7, [r4, #11]
	movs	r0, #1
	lsl	r0, r0, r8
	lsrs	r0, r0, #1
	strb	r0, [r4, #12]
	strh	r11, [r4, #8]
	ldrh	r0, [r4]
	cmp	r10, #0
	itee	eq
	streq	r10, [r4]		@ all input used: input_size = input_index = 0
	subne	r0, r0, r10
	strhne	r0, [r4, #2]
	clz	r0, r6
	lsrs	r0, r0, #5		@ HSDR_POLL_MORE if the output is full
	pop	{r4, r5, r6, r7, r8, r9, r10, r11, ip, pc}

.Lhs_index_msb:
	ldrb	r1, [r4, #13]
	subs	r1, r1, #8
	hs_bits	r1, 2
	rsb	r1, r1, #32
	lsls	r0, r0, r1
	lsrs	r0, r0, r1
	lsls	r0, r0, #8
	strh	r0, [r4, #6]
.Lhs_index_lsb:
	ldrb	r1, [r4, #13]
	cmp	r1, #8
	it	hi
	movhi	r1, #8
	hs_bits	r1, 3
	rsb	r1, r1, #32
	lsls	r0, r0, r1
	lsrs	r0, r0, r1
	ldrh	r2, [r4, #6]
	orrs	r0, r0, r2
	adds	r0, r0, #1
	strh	r0, [r4, #6]		@ output_index
	movs	r0, #0
	strh	r0, [r4, #4]		@ output_count
	ldrb	r1, [r4, #14]		@ lookahead_sz2
	cmp	r1, #8
	bls	.Lhs_count_lsb
.Lhs_count_msb:
	ldrb	r1, [r4, #14]
	subs	r1, r1, #8
	hs_bits	r1, 4
	rsb	r1, r1, #32
	lsls	r0, r0, r1
	lsrs	r0, r0, r1
	lsls	r0, r0, #8
	strh	r0, [r4, #4]
.Lhs_count_lsb:
	ldrb	r1, [r4, #14]
	cmp	r1, #8
	it	hi
	movhi	r1, #8
	hs_bits	r1, 5
	rsb	r1, r1, #32
	lsls	r0, r0, r1
	lsrs	r0, r0, r1
	ldrh	r2, [r4, #4]
	orrs	r0, r0, r2
	adds	r0, r0, #1
	strh	r0, [r4, #4]
.Lhs_copy:
	movs	r3, #6
	cmp	r6, #0
	beq	.Lhs_stop
	ldrh	r0, [r4, #4]
	ldrh	r1, [r4, #6]
	cmp	r0, r6
	it	hs
	movhs	r0, r6			@ r0 = bytes to copy now
	ldrh	r2, [r4, #4]
	subs	r6, r6, r0
	subs	r2, r2, r0
	strh	r2, [r4, #4]
	sub	r1, r11, r1		@ r1 = position to copy from
	cbz	r0, 2f
1:	and	r2, r1, ip
	adds	r1, r1, #1
	ldrb	r3, [lr, r2]
	and	r2, r11, ip
	strb	r3, [r5], #1
	add	r11, r11, #1
	strb	r3, [lr, r2]
	subs	r0, r0, #1
	bne	1b
2:	ldrh	r2, [r4, #4]
	movs	r3, #6
	cmp	r2, #0
	bne	.Lhs_stop
	b	.Lhs_tag

.Lhs_null:
	mov	r0, #-1			@ HSDR_POLL_ERROR_NULL
	bx	lr
.Lhs_unknown:
	mvn	r0, #1			@ HSDR_POLL_ERROR_UNKNOWN
	add	sp, sp, #8
	pop	{r4, r5, r6, r7, r8, r9, r10, r11, ip, pc}
	.purgem	hs_bits
	.size	heatshrink_decoder_poll, .-heatshrink_decoder_poll
	.section	.text.heatshrink_decoder_finish,"ax",%progbits
	.align	1
	.global	heatshrink_decoder_finish
	.syntax unified
	.thumb
	.thumb_func
	.type	heatshrink_decoder_finish, %function
heatshrink_decoder_finish:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	cbz	r0, .L69
	ldrb	r3, [r0, #10]	@ zero_extendqisi2
	cmp	r3, #5
	bhi	.L70
	ldrh	r0, [r0]
	subs	r0, r0, #0
	it	ne
	movne	r0, #1
	bx	lr
.L69:
	mov	r0, #-1
	bx	lr
.L70:
	movs	r0, #1
	bx	lr
	.size	heatshrink_decoder_finish, .-heatshrink_decoder_finish
