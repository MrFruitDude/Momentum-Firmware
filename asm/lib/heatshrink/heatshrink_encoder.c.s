@ Main firmware build of lib/heatshrink/heatshrink_encoder.c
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
	.file	"heatshrink_encoder.c"
	.text
	.section	.text.push_bits,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	push_bits, %function
push_bits:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, r8, lr}
	cmp	r1, #8
	ldrb	r4, [r0, #14]	@ zero_extendqisi2
	bne	.L2
	cmp	r4, #128
	bne	.L2
	ldr	r1, [r3, #8]
	ldr	r0, [r3]
	ldr	r3, [r1]
	adds	r4, r3, #1
	str	r4, [r1]
	strb	r2, [r0, r3]
.L1:
	pop	{r4, r5, r6, r7, r8, pc}
.L2:
	subs	r1, r1, #1
	movs	r7, #1
	mov	ip, #128
.L7:
	lsl	r5, r7, r1
	tst	r5, r2
	it	ne
	ldrbne	r5, [r0, #13]	@ zero_extendqisi2
	ldrb	r4, [r0, #14]	@ zero_extendqisi2
	itt	ne
	orrne	r5, r5, r4
	strbne	r5, [r0, #13]
	lsrs	r4, r4, #1
	beq	.L5
	strb	r4, [r0, #14]
.L6:
	subs	r1, r1, #1
	bcs	.L7
	b	.L1
.L5:
	strb	ip, [r0, #14]
	ldr	r6, [r3, #8]
	ldr	lr, [r3]
	ldr	r5, [r6]
	add	r8, r5, #1
	str	r8, [r6]
	ldrb	r6, [r0, #13]	@ zero_extendqisi2
	strb	r6, [lr, r5]
	strb	r4, [r0, #13]
	b	.L6
	.size	push_bits, .-push_bits
	.section	.text.push_outgoing_bits,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	push_outgoing_bits, %function
push_outgoing_bits:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, lr}
	ldrb	r4, [r0, #10]	@ zero_extendqisi2
	ldrh	r2, [r0, #8]
	cmp	r4, #8
	mov	r5, r0
	mov	r3, r1
	bls	.L13
	subs	r4, r4, #8
	asrs	r2, r2, r4
	uxtb	r2, r2
	movs	r4, #8
.L14:
	mov	r1, r4
	mov	r0, r5
	bl	push_bits
	ldrb	r3, [r5, #10]	@ zero_extendqisi2
	subs	r3, r3, r4
	strb	r3, [r5, #10]
.L15:
	mov	r0, r4
	pop	{r3, r4, r5, pc}
.L13:
	cmp	r4, #0
	beq	.L15
	uxtb	r2, r2
	b	.L14
	.size	push_outgoing_bits, .-push_outgoing_bits
	.section	.text.do_indexing,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	do_indexing, %function
do_indexing:
	@ args = 0, pretend = 0, frame = 512
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, lr}
	mov	r4, r0
	sub	sp, sp, #516
	ldr	r5, [r0, #20]
	mov	r2, #512
	movs	r1, #255
	mov	r0, sp
	bl	memset
	ldrb	r2, [r4, #15]	@ zero_extendqisi2
	mov	r0, r4
	movs	r3, #1
	lsls	r3, r3, r2
	ldrh	r2, [r0], #23
	add	r3, r3, r2
	uxth	r3, r3
	mov	r1, r5
	movs	r2, #0
.L20:
	uxth	r4, r2
	cmp	r3, r4
	bhi	.L21
	add	sp, sp, #516
	@ sp needed
	pop	{r4, r5, pc}
.L21:
	ldrb	r4, [r0, #1]!	@ zero_extendqisi2
	ldrsh	r5, [sp, r4, lsl #1]
	strh	r5, [r1, #2]!	@ movhi
	strh	r2, [sp, r4, lsl #1]	@ movhi
	adds	r2, r2, #1
	b	.L20
	.size	do_indexing, .-do_indexing
	.section	.text.heatshrink_encoder_free,"ax",%progbits
	.align	1
	.global	heatshrink_encoder_free
	.syntax unified
	.thumb
	.thumb_func
	.type	heatshrink_encoder_free, %function
heatshrink_encoder_free:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	mov	r4, r0
	ldr	r0, [r0, #20]
	bl	free
	mov	r0, r4
	pop	{r4, lr}
	b	free
	.size	heatshrink_encoder_free, .-heatshrink_encoder_free
	.section	.text.heatshrink_encoder_reset,"ax",%progbits
	.align	1
	.global	heatshrink_encoder_reset
	.syntax unified
	.thumb
	.thumb_func
	.type	heatshrink_encoder_reset, %function
heatshrink_encoder_reset:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	ldrb	r3, [r0, #15]	@ zero_extendqisi2
	movs	r2, #2
	mov	r4, r0
	lsls	r2, r2, r3
	movs	r1, #0
	adds	r0, r0, #24
	bl	memset
	movs	r3, #0
	str	r3, [r4]
	strh	r3, [r4, #4]	@ movhi
	str	r3, [r4, #8]
	strh	r3, [r4, #12]	@ movhi
	movs	r3, #128
	strb	r3, [r4, #14]
	pop	{r4, pc}
	.size	heatshrink_encoder_reset, .-heatshrink_encoder_reset
	.section	.text.heatshrink_encoder_alloc,"ax",%progbits
	.align	1
	.global	heatshrink_encoder_alloc
	.syntax unified
	.thumb
	.thumb_func
	.type	heatshrink_encoder_alloc, %function
heatshrink_encoder_alloc:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, r6, r7, lr}
	subs	r3, r0, #4
	cmp	r3, #11
	mov	r6, r0
	mov	r7, r1
	bls	.L25
.L29:
	movs	r4, #0
.L24:
	mov	r0, r4
	pop	{r3, r4, r5, r6, r7, pc}
.L25:
	cmp	r1, #2
	bls	.L29
	cmp	r0, r1
	bls	.L29
	movs	r5, #2
	lsls	r5, r5, r0
	add	r0, r5, #24
	bl	malloc
	mov	r4, r0
	cmp	r0, #0
	beq	.L29
	strb	r6, [r0, #15]
	strb	r7, [r0, #16]
	lsls	r5, r5, #1
	bl	heatshrink_encoder_reset
	adds	r0, r5, #2
	bl	malloc
	str	r0, [r4, #20]
	cbnz	r0, .L28
	mov	r0, r4
	bl	free
	b	.L29
.L28:
	strh	r5, [r0]	@ movhi
	b	.L24
	.size	heatshrink_encoder_alloc, .-heatshrink_encoder_alloc
	.section	.text.heatshrink_encoder_sink,"ax",%progbits
	.align	1
	.global	heatshrink_encoder_sink
	.syntax unified
	.thumb
	.thumb_func
	.type	heatshrink_encoder_sink, %function
heatshrink_encoder_sink:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, r6, r7, r8, r9, lr}
	mov	r9, r2
	mov	r6, r3
	mov	r4, r0
	cbz	r0, .L38
	cbz	r1, .L38
	cbz	r3, .L38
	ldrb	r3, [r0, #11]	@ zero_extendqisi2
	lsls	r3, r3, #31
	bmi	.L40
	ldrb	r3, [r0, #12]	@ zero_extendqisi2
	cbnz	r3, .L40
	ldrb	r3, [r0, #15]	@ zero_extendqisi2
	ldrh	r0, [r0]
	movs	r7, #1
	lsl	r3, r7, r3
	uxth	r3, r3
	subs	r5, r3, r0
	uxth	r5, r5
	add	r0, r0, r3
	cmp	r2, r5
	uxth	r0, r0
	it	cs
	movcs	r9, r5
	adds	r0, r0, #24
	mov	r2, r9
	add	r0, r0, r4
	bl	memcpy
	ldrh	r3, [r4]
	str	r9, [r6]
	uxth	r8, r9
	add	r3, r3, r8
	cmp	r5, r8
	strh	r3, [r4]	@ movhi
	it	eq
	strbeq	r7, [r4, #12]
	movs	r0, #0
.L34:
	pop	{r3, r4, r5, r6, r7, r8, r9, pc}
.L38:
	mov	r0, #-1
	b	.L34
.L40:
	mvn	r0, #1
	b	.L34
	.size	heatshrink_encoder_sink, .-heatshrink_encoder_sink
	.section	.text.heatshrink_encoder_poll,"ax",%progbits
	.align	1
	.global	heatshrink_encoder_poll
	.syntax unified
	.thumb
	.thumb_func
	.type	heatshrink_encoder_poll, %function
heatshrink_encoder_poll:
	@ args = 0, pretend = 0, frame = 48
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, r8, r9, r10, fp, lr}
	mov	r10, r1
	sub	sp, sp, #52
	mov	r6, r2
	mov	r5, r3
	mov	r4, r0
	cmp	r0, #0
	beq	.L82
	cmp	r1, #0
	beq	.L82
	cmp	r3, #0
	beq	.L82
	cbnz	r2, .L43
.L44:
	mvn	r0, #1
.L90:
	add	sp, sp, #52
	@ sp needed
	pop	{r4, r5, r6, r7, r8, r9, r10, fp, pc}
.L43:
	strd	r1, r2, [sp, #36]
	movs	r3, #0
	str	r3, [r5]
	str	r5, [sp, #44]
.L79:
	ldrb	r3, [r4, #12]	@ zero_extendqisi2
	cmp	r3, #9
	bhi	.L44
	tbh	[pc, r3, lsl #1]
.L46:
	.2byte	(.L45-.L46)/2
	.2byte	(.L54-.L46)/2
	.2byte	(.L53-.L46)/2
	.2byte	(.L52-.L46)/2
	.2byte	(.L51-.L46)/2
	.2byte	(.L50-.L46)/2
	.2byte	(.L49-.L46)/2
	.2byte	(.L48-.L46)/2
	.2byte	(.L47-.L46)/2
	.2byte	(.L45-.L46)/2
	.p2align 1
.L54:
	mov	r0, r4
	bl	do_indexing
.L93:
	movs	r3, #2
	b	.L94
.L53:
	ldrb	r3, [r4, #16]	@ zero_extendqisi2
	str	r3, [sp, #12]
	ldrb	r1, [r4, #11]	@ zero_extendqisi2
	ldr	r2, [sp, #12]
	ldrh	r7, [r4, #2]
	movs	r3, #1
	lsls	r1, r1, #31
	lsl	r3, r3, r2
	ldrh	r2, [r4]
	bpl	.L56
	cmp	r7, r2
	blt	.L58
	movs	r3, #8
	b	.L94
.L56:
	uxth	r1, r3
	subs	r1, r2, r1
	cmp	r7, r1
	bgt	.L84
.L58:
	ldrb	r1, [r4, #15]	@ zero_extendqisi2
	str	r1, [sp, #8]
	ldr	r0, [sp, #8]
	ldr	r8, [r4, #20]
	movs	r1, #1
	lsls	r1, r1, r0
	add	r1, r1, r7
	uxth	r0, r3
	subs	r2, r2, r7
	uxth	r1, r1
	cmp	r2, r0
	str	r1, [sp]
	ite	ge
	movge	r3, r0
	uxthlt	r3, r2
	ldr	r2, [sp]
	str	r3, [sp, #4]
	add	r3, r4, #24
	str	r3, [sp, #16]
	add	r3, r3, r2
	str	r3, [sp, #20]
	add	r3, r8, r2, lsl #1
	sxth	r2, r7
	str	r2, [sp, #24]
	ldr	r2, [sp, #20]
	ldrsh	r3, [r3, #2]
	subs	r2, r2, #1
	movw	fp, #65535
	movs	r0, #0
	str	r2, [sp, #28]
.L61:
	ldr	r2, [sp, #24]
	cmp	r3, r2
	blt	.L67
	ldr	r2, [sp, #16]
	add	r9, r2, r3
	ldr	r2, [sp, #20]
	ldrb	lr, [r9, r0]	@ zero_extendqisi2
	ldrb	ip, [r2, r0]	@ zero_extendqisi2
	cmp	lr, ip
	beq	.L85
.L66:
	add	r3, r8, r3, lsl #1
	ldrsh	r3, [r3, #2]
	b	.L61
.L85:
	mov	lr, #1
.L62:
	ldr	r2, [sp, #4]
	uxth	ip, lr
	cmp	ip, r2
	bcs	.L64
	ldrb	r2, [r9, lr]	@ zero_extendqisi2
	add	lr, lr, #1
	mov	r1, r2
	ldr	r2, [sp, #28]
	ldrb	r2, [r2, lr]	@ zero_extendqisi2
	cmp	r2, r1
	beq	.L62
.L64:
	cmp	ip, r0
	bls	.L66
	ldr	r2, [sp, #4]
	cmp	ip, r2
	uxth	fp, r3
	mov	r0, ip
	bne	.L66
.L67:
	ldr	r3, [sp, #8]
	ldr	r2, [sp, #12]
	adds	r3, r3, #1
	add	r3, r3, r2
	cmp	r0, r3, lsr #3
	bls	.L69
	ldr	r3, [sp]
	sub	r1, r3, fp
	uxth	r1, r1
	movw	r3, #65535
	cmp	r1, r3
	bne	.L70
.L69:
	adds	r7, r7, #1
	strh	r7, [r4, #2]	@ movhi
	movs	r0, #0
.L71:
	strh	r0, [r4, #4]	@ movhi
	movs	r3, #3
.L94:
	strb	r3, [r4, #12]
	b	.L79
.L70:
	strh	r1, [r4, #6]	@ movhi
	b	.L71
.L84:
	movs	r3, #7
	b	.L94
.L52:
	ldr	r3, [r5]
	cmp	r6, r3
	bls	.L72
	ldrh	r3, [r4, #4]
	cbnz	r3, .L73
	movs	r2, #1
	add	r3, sp, #36
	mov	r1, r2
	mov	r0, r4
	bl	push_bits
	movs	r3, #4
	b	.L94
.L73:
	add	r3, sp, #36
	movs	r2, #0
	movs	r1, #1
	mov	r0, r4
	bl	push_bits
	ldrh	r3, [r4, #6]
	subs	r3, r3, #1
	strh	r3, [r4, #8]	@ movhi
	ldrb	r3, [r4, #15]	@ zero_extendqisi2
	strb	r3, [r4, #10]
	movs	r3, #5
	b	.L94
.L51:
	ldr	r3, [r5]
	cmp	r6, r3
	bls	.L72
	ldrb	r1, [r4, #15]	@ zero_extendqisi2
	ldrh	r2, [r4, #2]
	movs	r3, #1
	lsls	r3, r3, r1
	subs	r2, r2, #1
	add	r2, r2, r3
	uxtah	r2, r4, r2
	add	r3, sp, #36
	ldrb	r2, [r2, #24]	@ zero_extendqisi2
	movs	r1, #8
	mov	r0, r4
	bl	push_bits
	b	.L93
.L50:
	ldr	r3, [r5]
	cmp	r3, r6
	bcs	.L72
	add	r1, sp, #36
	mov	r0, r4
	bl	push_outgoing_bits
	cbz	r0, .L75
	movs	r3, #5
.L96:
	strb	r3, [r4, #12]
.L72:
	ldr	r3, [r5]
	cmp	r3, r6
	bne	.L79
	movs	r0, #1
	b	.L90
.L75:
	ldrh	r3, [r4, #4]
	subs	r3, r3, #1
	strh	r3, [r4, #8]	@ movhi
	ldrb	r3, [r4, #16]	@ zero_extendqisi2
	strb	r3, [r4, #10]
	movs	r3, #6
	b	.L94
.L49:
	ldr	r3, [r5]
	cmp	r6, r3
	bls	.L72
	add	r1, sp, #36
	mov	r0, r4
	bl	push_outgoing_bits
	cbnz	r0, .L76
	ldrh	r3, [r4, #2]
	ldrh	r2, [r4, #4]
	strh	r0, [r4, #4]	@ movhi
	add	r3, r3, r2
	strh	r3, [r4, #2]	@ movhi
	b	.L93
.L76:
	movs	r3, #6
	b	.L96
.L48:
	ldrb	r2, [r4, #15]	@ zero_extendqisi2
	ldrh	r7, [r4, #2]
	movs	r3, #1
	lsls	r3, r3, r2
	uxth	r1, r3
	subs	r2, r1, r7
	uxth	r0, r2
	uxtah	r2, r1, r2
	adds	r1, r1, #24
	subs	r1, r1, r0
	uxth	r2, r2
	add	r1, r1, r4
	add	r0, r4, #24
	bl	memmove
	ldrh	r3, [r4]
	movs	r2, #0
	subs	r3, r3, r7
	strh	r2, [r4, #2]	@ movhi
	strh	r3, [r4]	@ movhi
	strb	r2, [r4, #12]
	b	.L79
.L47:
	ldrb	r2, [r4, #14]	@ zero_extendqisi2
	cmp	r2, #128
	beq	.L77
	ldr	r2, [r5]
	cmp	r6, r2
	bls	.L78
	adds	r3, r2, #1
	str	r3, [r5]
	ldrb	r3, [r4, #13]	@ zero_extendqisi2
	strb	r3, [r10, r2]
.L77:
	movs	r3, #9
.L78:
	strb	r3, [r4, #12]
.L45:
	movs	r0, #0
	b	.L90
.L82:
	mov	r0, #-1
	b	.L90
	.size	heatshrink_encoder_poll, .-heatshrink_encoder_poll
	.section	.text.heatshrink_encoder_finish,"ax",%progbits
	.align	1
	.global	heatshrink_encoder_finish
	.syntax unified
	.thumb
	.thumb_func
	.type	heatshrink_encoder_finish, %function
heatshrink_encoder_finish:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	cbz	r0, .L100
	ldrb	r3, [r0, #11]	@ zero_extendqisi2
	orr	r3, r3, #1
	strb	r3, [r0, #11]
	ldrb	r3, [r0, #12]	@ zero_extendqisi2
	cbnz	r3, .L99
	movs	r3, #1
	strb	r3, [r0, #12]
.L99:
	ldrb	r0, [r0, #12]	@ zero_extendqisi2
	subs	r0, r0, #9
	it	ne
	movne	r0, #1
	bx	lr
.L100:
	mov	r0, #-1
	bx	lr
	.size	heatshrink_encoder_finish, .-heatshrink_encoder_finish
