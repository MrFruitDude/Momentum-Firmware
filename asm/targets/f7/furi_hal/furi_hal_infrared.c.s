@ Main firmware build of targets/f7/furi_hal/furi_hal_infrared.c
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
	.file	"furi_hal_infrared.c"
	.text
	.section	.text.furi_hal_infrared_tx_dma_set_polarity,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	furi_hal_infrared_tx_dma_set_polarity, %function
furi_hal_infrared_tx_dma_set_polarity:
	@ args = 0, pretend = 0, frame = 8
	@ frame_needed = 0, uses_anonymous_args = 0
	cmp	r0, #1
	push	{r0, r1, r4, r5, r6, r7, r8, lr}
	mov	r5, r0
	mov	r4, r1
	bls	.L2
.L14:
	mov	ip, #2
	.syntax unified
	sukima13:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L2:
	ldr	r3, .L15
	ldrb	r3, [r3]	@ zero_extendqisi2
	cmp	r3, #5
	bhi	.L14
	ldr	r6, .L15+4
	add	r3, r6, r0, lsl #4
	lsl	r8, r0, #4
	ldr	r3, [r3, #24]
	cmp	r3, #0
	beq	.L14
	mov	r7, sp
	mov	r0, r7
	bl	__furi_critical_enter
	ldr	r3, .L15+8
	ldr	r1, [r3, #8]
	ands	r1, r1, #1
	it	ne
	ldrne	r2, [r3, #8]
	add	r8, r8, r6
	itt	ne
	bicne	r2, r2, #1
	strne	r2, [r3, #8]
	ldr	r2, [r8, #24]
	str	r2, [r3, #20]
	add	r6, r6, r5, lsl #4
	ldr	r2, [r3, #12]
	ldr	r0, [r6, #32]
	lsrs	r2, r2, #16
	add	r4, r4, r0
	lsls	r2, r2, #16
	orrs	r4, r4, r2
	str	r4, [r3, #12]
	cbz	r1, .L6
	ldr	r2, [r3, #8]
	orr	r2, r2, #1
	str	r2, [r3, #8]
.L6:
	ldm	r7, {r0, r1}
	add	sp, sp, #8
	@ sp needed
	pop	{r4, r5, r6, r7, r8, lr}
	b	__furi_critical_exit
.L16:
	.align	2
.L15:
	.word	furi_hal_infrared_state
	.word	infrared_tim_tx
	.word	1073873920
	.size	furi_hal_infrared_tx_dma_set_polarity, .-furi_hal_infrared_tx_dma_set_polarity
	.section	.text.furi_hal_infrared_tx_dma_set_buffer,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	furi_hal_infrared_tx_dma_set_buffer, %function
furi_hal_infrared_tx_dma_set_buffer:
	@ args = 0, pretend = 0, frame = 8
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r2, r4, r5, r6, r7, lr}
	ldr	r3, .L23
	ldrb	r3, [r3]	@ zero_extendqisi2
	cmp	r3, #5
	mov	r4, r0
	bls	.L18
.L22:
	mov	ip, #2
	.syntax unified
	sukima93:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L18:
	ldr	r6, .L23+4
	add	r7, r6, r0, lsl #4
	ldr	r3, [r7, #28]
	cmp	r3, #0
	beq	.L22
	mov	r5, sp
	mov	r0, r5
	bl	__furi_critical_enter
	ldr	r3, .L23+8
	ldr	r1, [r7, #28]
	ldr	r2, [r3, #28]
	tst	r2, #1
	add	r4, r4, #2
	bne	.L20
	str	r1, [r3, #40]
	ldr	r2, [r3, #32]
	lsls	r4, r4, #4
	lsrs	r2, r2, #16
	ldr	r1, [r6, r4]
	lsls	r2, r2, #16
	orrs	r2, r2, r1
	str	r2, [r3, #32]
.L21:
	ldm	r5, {r0, r1}
	add	sp, sp, #12
	@ sp needed
	pop	{r4, r5, r6, r7, lr}
	b	__furi_critical_exit
.L20:
	ldr	r2, [r3, #28]
	bic	r2, r2, #1
	str	r2, [r3, #28]
	str	r1, [r3, #40]
	ldr	r2, [r3, #32]
	lsls	r4, r4, #4
	lsrs	r2, r2, #16
	ldr	r1, [r6, r4]
	lsls	r2, r2, #16
	orrs	r2, r2, r1
	str	r2, [r3, #32]
	ldr	r2, [r3, #28]
	orr	r2, r2, #1
	str	r2, [r3, #28]
	b	.L21
.L24:
	.align	2
.L23:
	.word	furi_hal_infrared_state
	.word	infrared_tim_tx
	.word	1073873920
	.size	furi_hal_infrared_tx_dma_set_buffer, .-furi_hal_infrared_tx_dma_set_buffer
	.section	.text.furi_hal_infrared_tx_fill_buffer,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	furi_hal_infrared_tx_fill_buffer, %function
furi_hal_infrared_tx_fill_buffer:
	@ args = 0, pretend = 0, frame = 8
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, r8, r9, r10, lr}
	vpush.64	{d8}
	ldr	r3, .L54
	ldrb	r2, [r3]	@ zero_extendqisi2
	cmp	r2, #1
	sub	sp, sp, #8
	mov	r7, r1
	bne	.L26
.L53:
	mov	ip, #2
	.syntax unified
	sukima179:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L26:
	ldrb	r3, [r3]	@ zero_extendqisi2
	cmp	r3, #5
	bhi	.L53
	ldr	r4, .L54+4
	ldr	r3, [r4, #8]
	cmp	r3, #0
	beq	.L53
	add	r3, r4, r0, lsl #4
	lsl	r8, r0, #4
	ldr	r2, [r3, #28]
	cmp	r2, #0
	beq	.L53
	ldr	r3, [r3, #24]
	cmp	r3, #0
	beq	.L53
	movs	r2, #0
	str	r2, [sp, #4]
	strb	r2, [sp, #3]
	cbz	r1, .L31
	movs	r2, #72
	strb	r2, [r3]
	movs	r7, #1
.L31:
	adds	r6, r0, #2
	lsl	r9, r6, #4
	movs	r5, #0
	str	r5, [r4, r9]
	add	r9, r9, r4
.L32:
	ldr	r3, [r9]
	cmp	r3, #199
	bls	.L44
	subs	r4, r5, #2
	subs	r5, r5, #1
	uxtb	r5, r5
	rsbs	r3, r4, #0
	adcs	r3, r3, r4
	cmp	r5, #1
	ite	hi
	movhi	r5, #0
	movls	r5, #1
	strb	r3, [r9, #5]
	strb	r5, [r9, #4]
.L25:
	add	sp, sp, #8
	@ sp needed
	vldm	sp!, {d8}
	pop	{r4, r5, r6, r7, r8, r9, r10, pc}
.L33:
	ldr	r3, [r4, #8]
	ldr	r0, [r4, #16]
	add	r2, sp, #3
	add	r1, sp, #4
	blx	r3
	vldr.32	s15, [sp, #4]	@ int
	vldr.32	s14, [r4]
	vcvt.f32.u32	s15, s15
	mov	r10, r0
	vdiv.f32	s16, s15, s14
	vldr.32	s15, [r4, #4]
	vadd.f32	s16, s16, s15
	vmov.f32	s0, s16
	bl	roundf
	vcvt.u32.f32	s15, s0
	vmov	r3, s15	@ int
	vcvt.f32.u32	s15, s15
	vsub.f32	s16, s16, s15
	vstr.32	s16, [r4, #4]
	cbnz	r3, .L38
	ldr	r3, [r9]
	cmp	r3, #0
	bne	.L37
	cmp	r10, #1
	bne	.L37
.L42:
	lsls	r3, r6, #4
	ldr	r3, [r4, r3]
	cmp	r3, #199
	bls	.L39
.L40:
	subs	r0, r5, #2
	subs	r5, r5, #1
	uxtb	r5, r5
	rsbs	r1, r0, #0
	adcs	r1, r1, r0
	lsls	r2, r6, #4
	cmp	r5, #1
	add	r6, r4, r6, lsl #4
	ite	hi
	movhi	r5, #0
	movls	r5, #1
	strb	r1, [r6, #5]
	strb	r5, [r6, #4]
	cmp	r3, #0
	bne	.L25
	add	r8, r8, r4
	ldr	r1, [r8, #28]
	strh	r3, [r1]	@ movhi
	ldr	r3, [r8, #24]
	movs	r1, #72
	strb	r1, [r3]
	movs	r3, #1
	str	r3, [r4, r2]
	b	.L25
.L38:
	subs	r3, r3, #1
	cmp	r3, #65536
	ldrb	r2, [sp, #3]	@ zero_extendqisi2
	bcc	.L41
	str	r3, [r4, #60]
	strb	r10, [r4, #65]
	strb	r2, [r4, #64]
	b	.L42
.L41:
	add	r1, r4, r8
	cmp	r2, #0
	ldr	r2, [r1, #24]
	ldr	r1, [r1, #28]
	ite	eq
	moveq	r0, #72
	movne	r0, #120
	strb	r0, [r2, r7]
	ldr	r2, [r9]
	strh	r3, [r1, r2, lsl #1]	@ movhi
	adds	r2, r2, #1
	str	r2, [r9]
	adds	r7, r7, #1
	b	.L37
.L44:
	cmp	r5, #0
	bne	.L40
.L39:
	ldr	r2, [r4, #60]
	cmp	r2, #0
	beq	.L33
	add	r1, r4, r8
	cmp	r2, #65536
	ldr	r1, [r1, #28]
	ittee	cc
	ldrbcc	r5, [r4, #65]	@ zero_extendqisi2
	strhcc	r2, [r1, r3, lsl #1]	@ movhi
	movwcs	ip, #65535
	strhcs	ip, [r1, r3, lsl #1]	@ movhi
	lsls	r0, r3, #1
	adds	r3, r3, #1
	ldrh	r1, [r1, r0]
	str	r3, [r9]
	subs	r2, r2, r1
	str	r2, [r4, #60]
	ldrb	r2, [r4, #64]	@ zero_extendqisi2
	cmp	r2, #0
	add	r2, r4, r8
	it	eq
	moveq	r1, #72
	ldr	r2, [r2, #24]
	it	ne
	movne	r1, #120
	strb	r1, [r2, r7]
	mov	r10, r5
	adds	r7, r7, #1
.L37:
	mov	r5, r10
	b	.L32
.L55:
	.align	2
.L54:
	.word	furi_hal_infrared_state
	.word	infrared_tim_tx
	.size	furi_hal_infrared_tx_fill_buffer, .-furi_hal_infrared_tx_fill_buffer
	.section	.text.furi_hal_infrared_get_current_dma_tx_buffer,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	furi_hal_infrared_get_current_dma_tx_buffer, %function
furi_hal_infrared_get_current_dma_tx_buffer:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, lr}
	ldr	r2, .L60
	ldr	r3, .L60+4
	ldr	r1, [r2, #28]
	ldr	r3, [r3, #40]
	cmp	r1, r3
	beq	.L58
	ldr	r2, [r2, #44]
	cmp	r2, r3
	beq	.L59
	mov	ip, #0
	.syntax unified
	sukima406:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L58:
	movs	r0, #0
.L57:
	pop	{r3, pc}
.L59:
	movs	r0, #1
	b	.L57
.L61:
	.align	2
.L60:
	.word	infrared_tim_tx
	.word	1073873920
	.size	furi_hal_infrared_get_current_dma_tx_buffer, .-furi_hal_infrared_get_current_dma_tx_buffer
	.section	.text.furi_hal_infrared_tx_dma_polarity_isr,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	furi_hal_infrared_tx_dma_polarity_isr, %function
furi_hal_infrared_tx_dma_polarity_isr:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, lr}
	ldr	r3, .L82
	ldr	r2, [r3]
	lsls	r0, r2, #28
	bpl	.L63
	movs	r2, #8
	str	r2, [r3, #4]
	mov	ip, #0
.L81:
	.syntax unified
	sukima447:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L63:
	ldr	r2, [r3]
	lsls	r1, r2, #30
	bpl	.L62
	ldr	r2, [r3, #8]
	lsls	r2, r2, #30
	bpl	.L62
	mov	ip, #2
	str	ip, [r3, #4]
	ldr	r3, .L82+4
	ldrb	r2, [r3]	@ zero_extendqisi2
	cmp	r2, ip
	beq	.L65
	ldrb	r2, [r3]	@ zero_extendqisi2
	cmp	r2, #3
	beq	.L65
	ldrb	r3, [r3]	@ zero_extendqisi2
	cmp	r3, #4
	bne	.L81
.L65:
	bl	furi_hal_infrared_get_current_dma_tx_buffer
	pop	{r3, lr}
	movs	r1, #0
	b	furi_hal_infrared_tx_dma_set_polarity
.L62:
	pop	{r3, pc}
.L83:
	.align	2
.L82:
	.word	1073873920
	.word	furi_hal_infrared_state
	.size	furi_hal_infrared_tx_dma_polarity_isr, .-furi_hal_infrared_tx_dma_polarity_isr
	.section	.text.furi_hal_infrared_tim_rx_isr,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	furi_hal_infrared_tim_rx_isr, %function
furi_hal_infrared_tim_rx_isr:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	mov	r3, #1073741824
	push	{r4, lr}
	ldr	r2, [r3, #16]
	lsls	r0, r2, #28
	bpl	.L86
	mvn	r2, #8
	str	r2, [r3, #16]
	ldr	r3, .L113
	ldrb	r3, [r3]	@ zero_extendqisi2
	cmp	r3, #1
	beq	.L87
.L112:
	mov	ip, #2
.L95:
	.syntax unified
	sukima523:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L87:
	ldr	r3, .L113+4
	ldr	r2, [r3]
	ldrh	r3, [r3, #4]
	ldr	r2, [r2, #16]
	bics	r3, r3, r2
	bne	.L86
	ldr	r2, .L113+8
	ldr	r3, [r2, #8]
	cbz	r3, .L86
	ldr	r0, [r2, #12]
	blx	r3
.L86:
	mov	r2, #1073741824
	ldr	r3, [r2, #16]
	lsls	r1, r3, #30
	bpl	.L92
	mvn	r3, #2
	str	r3, [r2, #16]
	ldr	r3, .L113
	ldrb	r3, [r3]	@ zero_extendqisi2
	cmp	r3, #1
	uxtb	r1, r3
	bne	.L112
	ldr	r3, [r2, #24]
	ands	ip, r3, #3
	beq	.L95
	ldr	r3, .L113+12
	ldr	r0, .L113+8
	ldr	r4, [r2, #52]
	ldr	r2, [r3]
	ldr	r3, [r0]
	cbz	r3, .L92
	ldr	r0, [r0, #4]
	subs	r2, r4, r2
	blx	r3
.L92:
	mov	r2, #1073741824
	ldr	r3, [r2, #16]
	lsls	r3, r3, #29
	bpl	.L84
	mvn	r3, #4
	str	r3, [r2, #16]
	ldr	r3, .L113
	ldrb	r3, [r3]	@ zero_extendqisi2
	cmp	r3, #1
	bne	.L112
	ldr	r3, [r2, #24]
	ands	ip, r3, #768
	beq	.L95
	ldr	r3, .L113+12
	ldr	r0, .L113+8
	ldr	r2, [r2, #56]
	str	r2, [r3]
	ldr	r3, [r0]
	cbz	r3, .L84
	pop	{r4, lr}
	ldr	r0, [r0, #4]
	movs	r1, #0
	bx	r3	@ indirect register sibling call
.L84:
	pop	{r4, pc}
.L114:
	.align	2
.L113:
	.word	furi_hal_infrared_state
	.word	gpio_infrared_rx
	.word	infrared_tim_rx
	.word	previous_captured_ch2.0
	.size	furi_hal_infrared_tim_rx_isr, .-furi_hal_infrared_tim_rx_isr
	.section	.text.furi_hal_infrared_tx_dma_isr,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	furi_hal_infrared_tx_dma_isr, %function
furi_hal_infrared_tx_dma_isr:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, r8, lr}
	ldr	r4, .L180
	ldr	r3, [r4]
	lsls	r5, r3, #24
	bpl	.L116
	movs	r3, #128
	str	r3, [r4, #4]
	mov	ip, #0
.L178:
	.syntax unified
	sukima642:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L116:
	ldr	r3, [r4]
	lsls	r0, r3, #25
	bpl	.L119
	ldr	r3, [r4, #28]
	lsls	r1, r3, #29
	bpl	.L119
	movs	r3, #64
	str	r3, [r4, #4]
	bl	furi_hal_infrared_get_current_dma_tx_buffer
	ldr	r6, .L180+4
	adds	r3, r0, #2
	add	r3, r6, r3, lsl #4
	ldrb	ip, [r3, #5]	@ zero_extendqisi2
	cmp	ip, #0
	beq	.L118
.L176:
	ldr	r3, [r4, #28]
	bic	r3, r3, #4
	str	r3, [r4, #28]
	b	.L119
.L118:
	ldrb	r3, [r3, #4]	@ zero_extendqisi2
	cbz	r3, .L120
	ldr	r3, .L180+8
	ldrb	r2, [r3]	@ zero_extendqisi2
	cmp	r2, #2
	bne	.L121
.L120:
	clz	r5, r0
	lsrs	r5, r5, #5
	add	r6, r6, r5, lsl #4
	movs	r1, #0
	mov	r0, r5
	bl	furi_hal_infrared_tx_fill_buffer
	ldrb	r3, [r6, #37]	@ zero_extendqisi2
	cmp	r3, #0
	bne	.L176
.L119:
	ldr	r3, [r4]
	lsls	r2, r3, #26
	bpl	.L115
	ldr	r3, [r4, #28]
	lsls	r3, r3, #30
	bpl	.L115
	movs	r3, #32
	ldr	r5, .L180+8
	str	r3, [r4, #4]
	ldrb	r3, [r5]	@ zero_extendqisi2
	cmp	r3, #4
	beq	.L125
	ldrb	r3, [r5]	@ zero_extendqisi2
	cmp	r3, #3
	beq	.L125
	ldrb	r3, [r5]	@ zero_extendqisi2
	cmp	r3, #2
	beq	.L125
.L179:
	mov	ip, #2
	b	.L178
.L121:
	ldrb	r3, [r3]	@ zero_extendqisi2
	cmp	r3, #3
	beq	.L119
	b	.L178
.L125:
	bl	furi_hal_infrared_get_current_dma_tx_buffer
	ldrb	r3, [r5]	@ zero_extendqisi2
	ldr	r6, .L180+4
	mov	r7, r0
	cmp	r3, #4
	clz	r0, r0
	lsr	r0, r0, #5
	bne	.L126
	ldr	r3, [r4, #8]
	bic	r3, r3, #2
	str	r3, [r4, #8]
	ldr	r3, [r4, #28]
	bic	r3, r3, #4
	str	r3, [r4, #28]
	ldr	r3, [r4, #28]
	bic	r3, r3, #2
	str	r3, [r4, #28]
	ldrb	r3, [r5]	@ zero_extendqisi2
	cmp	r3, #4
	bne	.L179
	ldr	r3, [r4, #8]
	ldr	r2, .L180+12
	ldr	r0, [r6, #56]
	bic	r3, r3, #2
	str	r3, [r4, #8]
	ldr	r3, [r4, #28]
	bic	r3, r3, #1
	str	r3, [r4, #28]
	ldr	r3, [r4, #8]
	bic	r3, r3, #1
	str	r3, [r4, #8]
	ldr	r3, [r2]
	bic	r3, r3, #1
	str	r3, [r2]
	bl	furi_semaphore_release
	cmp	r0, #0
	bne	.L179
	movs	r3, #5
	strb	r3, [r5]
.L129:
	ldr	r3, [r6, #12]
	cmp	r3, #0
	beq	.L115
	add	r7, r6, r7, lsl #4
	ldrb	r2, [r7, #36]	@ zero_extendqisi2
	cmp	r2, #0
	beq	.L115
	ldrb	r2, [r5]	@ zero_extendqisi2
	cmp	r2, #5
	beq	.L115
	ldr	r0, [r6, #20]
	pop	{r4, r5, r6, r7, r8, lr}
	bx	r3	@ indirect register sibling call
.L126:
	adds	r3, r7, #2
	add	r3, r6, r3, lsl #4
	ldrb	r2, [r3, #5]	@ zero_extendqisi2
	cbnz	r2, .L130
	ldrb	r3, [r3, #4]	@ zero_extendqisi2
	cbz	r3, .L131
	ldrb	r3, [r5]	@ zero_extendqisi2
	cmp	r3, #3
	bne	.L131
.L130:
	movs	r3, #4
	strb	r3, [r5]
	ldrb	r3, [r5]	@ zero_extendqisi2
	cmp	r3, #1
	beq	.L179
	ldrb	r3, [r5]	@ zero_extendqisi2
	cmp	r3, #5
	bhi	.L179
	ldr	r3, [r6, #8]
	cmp	r3, #0
	beq	.L179
	add	r3, r6, r0, lsl #4
	ldr	r2, [r3, #28]
	cmp	r2, #0
	beq	.L179
	ldr	r3, [r3, #24]
	cmp	r3, #0
	beq	.L179
	movs	r1, #72
	movs	r4, #0
	strh	r4, [r2]	@ movhi
	strb	r1, [r3]
	strh	r4, [r2, #2]	@ movhi
	strb	r1, [r3, #1]
	adds	r3, r0, #2
	lsls	r2, r3, #4
	movs	r1, #2
	add	r3, r6, r3, lsl #4
	str	r1, [r6, r2]
	movw	r2, #257
	strh	r2, [r3, #4]	@ movhi
.L131:
	bl	furi_hal_infrared_tx_dma_set_buffer
	b	.L129
.L115:
	pop	{r4, r5, r6, r7, r8, pc}
.L181:
	.align	2
.L180:
	.word	1073873920
	.word	infrared_tim_tx
	.word	furi_hal_infrared_state
	.word	1073818624
	.size	furi_hal_infrared_tx_dma_isr, .-furi_hal_infrared_tx_dma_isr
	.section	.text.furi_hal_infrared_async_rx_start,"ax",%progbits
	.align	1
	.global	furi_hal_infrared_async_rx_start
	.syntax unified
	.thumb
	.thumb_func
	.type	furi_hal_infrared_async_rx_start, %function
furi_hal_infrared_async_rx_start:
	@ args = 0, pretend = 0, frame = 24
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, lr}
	ldr	r6, .L184
	ldrb	r3, [r6]	@ zero_extendqisi2
	sub	sp, sp, #36
	and	r5, r3, #255
	cbz	r3, .L183
	mov	ip, #2
	.syntax unified
	sukima906:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L183:
	movs	r7, #1
	mov	r3, r5
	mov	r2, r5
	movs	r1, #3
	ldr	r0, .L184+4
	str	r7, [sp]
	bl	furi_hal_gpio_init_ex
	movs	r0, #24
	bl	furi_hal_bus_enable
	movs	r2, #18
	mov	r1, r5
	add	r0, sp, #14
	mov	r4, #1073741824
	bl	memset
	movs	r3, #63
	strh	r3, [sp, #12]	@ movhi
	add	r1, sp, #12
	ldr	r3, .L184+8
	str	r3, [sp, #20]
	mov	r0, #1073741824
	bl	LL_TIM_Init
	ldr	r3, [r4, #8]
	ldr	r1, .L184+12
	bic	r3, r3, #81920
	bic	r3, r3, #7
	str	r3, [r4, #8]
	ldr	r3, [r4]
	bic	r3, r3, #128
	str	r3, [r4]
	ldr	r3, [r4, #8]
	bic	r3, r3, #3145728
	bic	r3, r3, #112
	orr	r3, r3, #80
	str	r3, [r4, #8]
	ldr	r3, [r4, #8]
	bic	r3, r3, #65536
	bic	r3, r3, #7
	orr	r3, r3, #4
	str	r3, [r4, #8]
	ldr	r3, [r4, #32]
	bic	r3, r3, #16
	str	r3, [r4, #32]
	ldr	r3, [r4, #24]
	bic	r3, r3, #61440
	str	r3, [r4, #24]
	ldr	r3, [r4, #32]
	bic	r3, r3, #160
	orr	r3, r3, #32
	str	r3, [r4, #32]
	ldr	r3, [r4, #12]
	bic	r3, r3, #64
	str	r3, [r4, #12]
	ldr	r3, [r4, #12]
	bic	r3, r3, #16384
	str	r3, [r4, #12]
	ldr	r3, [r4, #4]
	bic	r3, r3, #112
	str	r3, [r4, #4]
	ldr	r3, [r4, #8]
	orr	r3, r3, #128
	str	r3, [r4, #8]
	ldr	r3, [r4, #24]
	bic	r3, r3, #3
	orrs	r3, r3, r7
	str	r3, [r4, #24]
	ldr	r3, [r4, #24]
	bic	r3, r3, #12
	str	r3, [r4, #24]
	ldr	r3, [r4, #24]
	bic	r3, r3, #240
	str	r3, [r4, #24]
	ldr	r3, [r4, #32]
	bic	r3, r3, #10
	str	r3, [r4, #32]
	ldr	r3, [r4, #24]
	bic	r3, r3, #768
	orr	r3, r3, #512
	str	r3, [r4, #24]
	ldr	r3, [r4, #24]
	bic	r3, r3, #3072
	str	r3, [r4, #24]
	mov	r2, r5
	movs	r0, #3
	bl	furi_hal_interrupt_set_isr
	strb	r7, [r6]
	ldr	r3, [r4, #12]
	orr	r3, r3, #2
	str	r3, [r4, #12]
	ldr	r3, [r4, #12]
	orr	r3, r3, #4
	str	r3, [r4, #12]
	ldr	r3, [r4, #32]
	orrs	r3, r3, r7
	str	r3, [r4, #32]
	ldr	r3, [r4, #32]
	orr	r3, r3, #16
	str	r3, [r4, #32]
	str	r5, [r4, #36]
	ldr	r3, [r4]
	orrs	r3, r3, r7
	str	r3, [r4]
	add	sp, sp, #36
	@ sp needed
	pop	{r4, r5, r6, r7, pc}
.L185:
	.align	2
.L184:
	.word	furi_hal_infrared_state
	.word	gpio_infrared_rx
	.word	2147483646
	.word	furi_hal_infrared_tim_rx_isr
	.size	furi_hal_infrared_async_rx_start, .-furi_hal_infrared_async_rx_start
	.section	.text.furi_hal_infrared_async_rx_stop,"ax",%progbits
	.align	1
	.global	furi_hal_infrared_async_rx_stop
	.syntax unified
	.thumb
	.thumb_func
	.type	furi_hal_infrared_async_rx_stop, %function
furi_hal_infrared_async_rx_stop:
	@ args = 0, pretend = 0, frame = 8
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r2, r4, r5, lr}
	ldr	r5, .L188
	ldrb	r3, [r5]	@ zero_extendqisi2
	cmp	r3, #1
	beq	.L187
	mov	ip, #2
	.syntax unified
	sukima1045:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L187:
	mov	r4, sp
	mov	r0, r4
	bl	__furi_critical_enter
	movs	r0, #24
	bl	furi_hal_bus_disable
	movs	r2, #0
	mov	r1, r2
	movs	r0, #3
	bl	furi_hal_interrupt_set_isr
	ldm	r4, {r0, r1}
	movs	r3, #0
	strb	r3, [r5]
	add	sp, sp, #12
	@ sp needed
	pop	{r4, r5, lr}
	b	__furi_critical_exit
.L189:
	.align	2
.L188:
	.word	furi_hal_infrared_state
	.size	furi_hal_infrared_async_rx_stop, .-furi_hal_infrared_async_rx_stop
	.section	.text.furi_hal_infrared_async_rx_set_timeout,"ax",%progbits
	.align	1
	.global	furi_hal_infrared_async_rx_set_timeout
	.syntax unified
	.thumb
	.thumb_func
	.type	furi_hal_infrared_async_rx_set_timeout, %function
furi_hal_infrared_async_rx_set_timeout:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	mov	r3, #1073741824
	str	r0, [r3, #60]
	ldr	r2, [r3, #28]
	bic	r2, r2, #65536
	bic	r2, r2, #115
	orr	r2, r2, #16
	str	r2, [r3, #28]
	ldr	r2, [r3, #32]
	orr	r2, r2, #256
	str	r2, [r3, #32]
	ldr	r2, [r3, #12]
	orr	r2, r2, #8
	str	r2, [r3, #12]
	bx	lr
	.size	furi_hal_infrared_async_rx_set_timeout, .-furi_hal_infrared_async_rx_set_timeout
	.section	.text.furi_hal_infrared_is_busy,"ax",%progbits
	.align	1
	.global	furi_hal_infrared_is_busy
	.syntax unified
	.thumb
	.thumb_func
	.type	furi_hal_infrared_is_busy, %function
furi_hal_infrared_is_busy:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	ldr	r3, .L192
	ldrb	r0, [r3]	@ zero_extendqisi2
	subs	r0, r0, #0
	it	ne
	movne	r0, #1
	bx	lr
.L193:
	.align	2
.L192:
	.word	furi_hal_infrared_state
	.size	furi_hal_infrared_is_busy, .-furi_hal_infrared_is_busy
	.section	.text.furi_hal_infrared_async_rx_set_capture_isr_callback,"ax",%progbits
	.align	1
	.global	furi_hal_infrared_async_rx_set_capture_isr_callback
	.syntax unified
	.thumb
	.thumb_func
	.type	furi_hal_infrared_async_rx_set_capture_isr_callback, %function
furi_hal_infrared_async_rx_set_capture_isr_callback:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	ldr	r3, .L195
	strd	r0, r1, [r3]
	bx	lr
.L196:
	.align	2
.L195:
	.word	infrared_tim_rx
	.size	furi_hal_infrared_async_rx_set_capture_isr_callback, .-furi_hal_infrared_async_rx_set_capture_isr_callback
	.section	.text.furi_hal_infrared_async_rx_set_timeout_isr_callback,"ax",%progbits
	.align	1
	.global	furi_hal_infrared_async_rx_set_timeout_isr_callback
	.syntax unified
	.thumb
	.thumb_func
	.type	furi_hal_infrared_async_rx_set_timeout_isr_callback, %function
furi_hal_infrared_async_rx_set_timeout_isr_callback:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	ldr	r3, .L198
	strd	r0, r1, [r3, #8]
	bx	lr
.L199:
	.align	2
.L198:
	.word	infrared_tim_rx
	.size	furi_hal_infrared_async_rx_set_timeout_isr_callback, .-furi_hal_infrared_async_rx_set_timeout_isr_callback
	.section	.text.furi_hal_infrared_async_tx_start,"ax",%progbits
	.align	1
	.global	furi_hal_infrared_async_tx_start
	.syntax unified
	.thumb
	.thumb_func
	.type	furi_hal_infrared_async_tx_start, %function
furi_hal_infrared_async_tx_start:
	@ args = 0, pretend = 0, frame = 48
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, r8, r9, r10, fp, lr}
	vpush.64	{d8}
	vmov.f32	s16, #1.0e+0
	vcmpe.f32	s0, s16
	vmrs	APSR_nzcv, FPSCR
	sub	sp, sp, #60
	mov	r6, r0
	vmov.f32	s17, s0
	bgt	.L201
	vcmpe.f32	s0, #0
	vmrs	APSR_nzcv, FPSCR
	bls	.L201
	ldr	r2, .L218
	sub	r3, r0, #9984
	subs	r3, r3, #16
	cmp	r3, r2
	bhi	.L201
	ldr	r4, .L218+4
	ldr	r3, [r4, #8]
	cbnz	r3, .L202
.L201:
	mov	ip, #0
.L216:
	.syntax unified
	sukima1191:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L202:
	ldr	r5, .L218+8
	ldrb	r3, [r5]	@ zero_extendqisi2
	cbz	r3, .L203
.L217:
	mov	ip, #2
	b	.L216
.L203:
	ldr	r3, [r4, #28]
	cmp	r3, #0
	bne	.L217
	ldr	r3, [r4, #44]
	cmp	r3, #0
	bne	.L217
	ldr	r3, [r4, #24]
	cmp	r3, #0
	bne	.L217
	ldr	r7, [r4, #40]
	cmp	r7, #0
	bne	.L217
	mov	r0, #400
	bl	malloc
	str	r0, [r4, #28]
	mov	r0, #400
	bl	malloc
	str	r0, [r4, #44]
	movs	r0, #201
	bl	malloc
	str	r0, [r4, #24]
	movs	r0, #201
	bl	malloc
	mov	r1, r7
	str	r0, [r4, #40]
	movs	r0, #1
	bl	furi_semaphore_alloc
	vmov	s15, r6	@ int
	vldr.32	s13, .L218+12
	str	r0, [r4, #56]
	vcvt.f32.s32	s14, s15
	movs	r3, #0
	vdiv.f32	s15, s13, s14
	movs	r1, #1
	mov	r0, r7
	str	r3, [r4, #4]	@ float
	str	r7, [r4, #60]
	vstr.32	s15, [r4]
	bl	furi_hal_infrared_tx_fill_buffer
	movs	r0, #36
	bl	furi_hal_bus_enable
	ldr	r3, .L218+16
	ldr	r2, [r3]
	bic	r2, r2, #1
	str	r2, [r3]
	str	r7, [r3, #48]
	str	r7, [r3, #36]
	str	r7, [r3, #40]
	ldr	r2, [r3]
	bic	r2, r2, #112
	str	r2, [r3]
	ldr	r2, [r3]
	orr	r2, r2, #128
	str	r2, [r3]
	ldr	r1, [r3, #40]
	ldr	r2, .L218+20
	adds	r1, r1, #1
	ldr	r2, [r2]
	udiv	r1, r2, r1
	cmp	r6, r1
	ittet	ls
	ldrls	r1, [r3, #40]
	mlals	r6, r1, r6, r6
	movhi	r6, #0
	udivls	r6, r2, r6
	it	ls
	addls	r6, r6, #-1
	str	r6, [r3, #44]
	ldr	r6, .L218+24
	ldrb	r4, [r6]	@ zero_extendqisi2
	cmp	r4, #0
	bne	.L209
	ldr	r2, [r3, #44]
	ldr	r1, .L218+28
	adds	r2, r2, #1
	vmov	s15, r2	@ int
	vsub.f32	s16, s16, s17
	vcvt.f32.u32	s15, s15
	vmul.f32	s15, s15, s16
	vcvt.u32.f32	s15, s15
	vstr.32	s15, [r3, #60]	@ int
	ldr	r2, [r1, #3100]
	orr	r2, r2, #8
	str	r2, [r1, #3100]
	ldr	r2, [r1, #3100]
	bic	r2, r2, #65536
	bic	r2, r2, #115
	orr	r2, r2, #64
	str	r2, [r1, #3100]
	ldr	r2, [r3, #32]
	bic	r2, r2, #2048
	str	r2, [r3, #32]
	ldr	r2, [r1, #3100]
	bic	r2, r2, #4
	str	r2, [r1, #3100]
	ldr	r2, [r3, #32]
	orr	r2, r2, #1024
	str	r2, [r3, #32]
	ldr	r2, [r3, #12]
	bic	r2, r2, #8
.L214:
	str	r2, [r3, #12]
.L210:
	ldr	r3, .L218+16
	ldr	r2, [r3, #8]
	bic	r2, r2, #128
	str	r2, [r3, #8]
	ldr	r2, [r3, #68]
	orr	r2, r2, #32768
	str	r2, [r3, #68]
	ldr	r2, [r3, #12]
	bic	r2, r2, #1
	str	r2, [r3, #12]
	ldr	r2, [r3, #12]
	add	r7, sp, #12
	orr	r2, r2, #256
	str	r2, [r3, #12]
	movs	r1, #0
	movs	r2, #36
	mov	r0, r7
	bl	memset
	cmp	r4, #0
	bne	.L211
	ldr	r3, .L218+32
.L215:
	str	r3, [sp, #12]
.L212:
	ldr	r4, .L218+36
	mov	r9, #128
	mov	r3, #512
	mov	fp, #16
	strd	r9, r3, [sp, #32]
	mov	r10, #25
	mov	r3, #12288
	mov	r2, r7
	movs	r1, #1
	mov	r0, r4
	mov	r8, #2
	strd	r10, r3, [sp, #48]
	str	fp, [sp, #20]
	bl	LL_DMA_Init
	movs	r3, #8
	str	r3, [r4, #4]
	str	r8, [r4, #4]
	ldr	r3, [r4, #8]
	ldr	r2, .L218+40
	orr	r3, r3, #8
	str	r3, [r4, #8]
	ldr	r3, [r4, #8]
	orr	r3, r3, r8
	str	r3, [r4, #8]
	movs	r1, #6
	movs	r3, #0
	movs	r0, #11
	bl	furi_hal_interrupt_set_isr_ex
	movs	r3, #32
	mov	r2, r3
	movs	r1, #0
	add	r0, sp, fp
	bl	memset
	ldr	r2, .L218+44
	str	r2, [sp, #12]
	mov	r3, #256
	mov	r2, #1024
	strd	r3, r2, [sp, #36]
	mov	r2, #4096
	str	r2, [sp, #52]
	mov	r1, r8
	mov	r2, r7
	mov	r0, r4
	str	fp, [sp, #20]
	str	r9, [sp, #32]
	str	r10, [sp, #48]
	bl	LL_DMA_Init
	movs	r3, #32
	str	r3, [r4, #4]
	movs	r3, #64
	str	r3, [r4, #4]
	str	r9, [r4, #4]
	ldr	r3, [r4, #28]
	ldr	r1, .L218+48
	orr	r3, r3, r8
	str	r3, [r4, #28]
	ldr	r3, [r4, #28]
	orr	r3, r3, #4
	str	r3, [r4, #28]
	ldr	r3, [r4, #28]
	orr	r3, r3, #8
	movs	r2, #0
	str	r3, [r4, #28]
	movs	r0, #12
	bl	furi_hal_interrupt_set_isr
	movs	r1, #1
	movs	r0, #0
	bl	furi_hal_infrared_tx_dma_set_polarity
	movs	r0, #0
	bl	furi_hal_infrared_tx_dma_set_buffer
	strb	r8, [r5]
	ldr	r5, .L218+16
	mvn	r3, #1
	str	r3, [r5, #16]
	ldr	r3, [r4, #8]
	orr	r3, r3, #1
	str	r3, [r4, #8]
	ldr	r3, [r4, #28]
	orr	r3, r3, #1
	str	r3, [r4, #28]
	movs	r0, #5
	bl	furi_delay_us
	ldr	r3, [r5, #20]
	orr	r3, r3, #1
	str	r3, [r5, #20]
	movs	r0, #5
	bl	furi_delay_us
	ldrb	r2, [r6]	@ zero_extendqisi2
	ldr	r3, .L218+52
	ldr	r0, [r3, r2, lsl #2]
	ldr	r3, [r0]
	ldrh	r2, [r0, #4]
	str	r2, [r3, #40]
	movs	r3, #1
	str	r3, [sp]
	movs	r2, #0
	mov	r3, r8
	movs	r1, #3
	bl	furi_hal_gpio_init_ex
	mov	r0, r7
	bl	__furi_critical_enter
	ldr	r3, [r5, #20]
	orr	r3, r3, #1
	str	r3, [r5, #20]
	ldr	r3, [r5]
	orr	r3, r3, #1
	str	r3, [r5]
	ldm	r7, {r0, r1}
	add	sp, sp, #60
	@ sp needed
	vldm	sp!, {d8}
	pop	{r4, r5, r6, r7, r8, r9, r10, fp, lr}
	b	__furi_critical_exit
.L219:
	.align	2
.L218:
	.word	990000
	.word	infrared_tim_tx
	.word	furi_hal_infrared_state
	.word	1232348160
	.word	1073818624
	.word	SystemCoreClock
	.word	infrared_tx_output
	.word	1073815552
	.word	1073818652
	.word	1073873920
	.word	furi_hal_infrared_tx_dma_polarity_isr
	.word	1073818672
	.word	furi_hal_infrared_tx_dma_isr
	.word	infrared_tx_pins
.L209:
	cmp	r4, #1
	bne	.L210
	ldr	r2, [r3, #44]
	ldr	r1, .L220
	adds	r2, r2, #1
	vmov	s15, r2	@ int
	vsub.f32	s16, s16, s17
	vcvt.f32.u32	s15, s15
	vmul.f32	s15, s15, s16
	vcvt.u32.f32	s15, s15
	vstr.32	s15, [r3, #52]	@ int
	ldr	r2, [r1, #3096]
	orr	r2, r2, #8
	str	r2, [r1, #3096]
	ldr	r2, [r1, #3096]
	bic	r2, r2, #65536
	bic	r2, r2, #115
	orr	r2, r2, #64
	str	r2, [r1, #3096]
	ldr	r2, [r3, #32]
	bic	r2, r2, #8
	str	r2, [r3, #32]
	ldr	r2, [r1, #3096]
	bic	r2, r2, #4
	str	r2, [r1, #3096]
	ldr	r2, [r3, #32]
	orr	r2, r2, #4
	str	r2, [r3, #32]
	ldr	r2, [r3, #12]
	bic	r2, r2, #2
	b	.L214
.L211:
	cmp	r4, #1
	bne	.L212
	ldr	r3, .L220+4
	b	.L215
.L221:
	.align	2
.L220:
	.word	1073815552
	.word	1073818648
	.size	furi_hal_infrared_async_tx_start, .-furi_hal_infrared_async_tx_start
	.section	.text.furi_hal_infrared_async_tx_wait_termination,"ax",%progbits
	.align	1
	.global	furi_hal_infrared_async_tx_wait_termination
	.syntax unified
	.thumb
	.thumb_func
	.type	furi_hal_infrared_async_tx_wait_termination, %function
furi_hal_infrared_async_tx_wait_termination:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, lr}
	ldr	r5, .L235
	ldrb	r3, [r5]	@ zero_extendqisi2
	cmp	r3, #1
	bhi	.L223
.L234:
	mov	ip, #2
	.syntax unified
	sukima1552:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L223:
	ldrb	r3, [r5]	@ zero_extendqisi2
	cmp	r3, #5
	bhi	.L234
	ldr	r4, .L235+4
	mov	r1, #-1
	ldr	r0, [r4, #56]
	bl	furi_semaphore_acquire
	cmp	r0, #0
	bne	.L234
	ldrb	r3, [r5]	@ zero_extendqisi2
	cbz	r3, .L226
	ldrb	r3, [r5]	@ zero_extendqisi2
	cmp	r3, #5
	bne	.L234
.L226:
	ldr	r3, .L235+8
	ldr	r0, .L235+12
	ldrb	r6, [r3]	@ zero_extendqisi2
	movs	r2, #2
	movs	r3, #0
	ldr	r0, [r0, r6, lsl #2]
	movs	r1, #5
	bl	furi_hal_gpio_init
	movs	r2, #0
	mov	r1, r2
	movs	r0, #11
	bl	furi_hal_interrupt_set_isr
	movs	r2, #0
	mov	r1, r2
	movs	r0, #12
	bl	furi_hal_interrupt_set_isr
	movs	r0, #36
	bl	furi_hal_bus_disable
	ldr	r0, [r4, #56]
	bl	furi_semaphore_free
	ldr	r0, [r4, #28]
	bl	free
	ldr	r0, [r4, #44]
	bl	free
	ldr	r0, [r4, #24]
	bl	free
	ldr	r0, [r4, #40]
	bl	free
	movs	r3, #0
	strb	r3, [r5]
	str	r3, [r4, #28]
	str	r3, [r4, #44]
	str	r3, [r4, #24]
	str	r3, [r4, #40]
	pop	{r4, r5, r6, pc}
.L236:
	.align	2
.L235:
	.word	furi_hal_infrared_state
	.word	infrared_tim_tx
	.word	infrared_tx_output
	.word	infrared_tx_pins
	.size	furi_hal_infrared_async_tx_wait_termination, .-furi_hal_infrared_async_tx_wait_termination
	.section	.text.furi_hal_infrared_async_tx_stop,"ax",%progbits
	.align	1
	.global	furi_hal_infrared_async_tx_stop
	.syntax unified
	.thumb
	.thumb_func
	.type	furi_hal_infrared_async_tx_stop, %function
furi_hal_infrared_async_tx_stop:
	@ args = 0, pretend = 0, frame = 8
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r2, r4, r5, lr}
	ldr	r4, .L242
	ldrb	r3, [r4]	@ zero_extendqisi2
	cmp	r3, #1
	bhi	.L238
.L241:
	mov	ip, #2
	.syntax unified
	sukima1641:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L238:
	ldrb	r3, [r4]	@ zero_extendqisi2
	cmp	r3, #5
	bhi	.L241
	mov	r5, sp
	mov	r0, r5
	bl	__furi_critical_enter
	ldrb	r3, [r4]	@ zero_extendqisi2
	cmp	r3, #2
	it	eq
	moveq	r3, #3
	ldm	r5, {r0, r1}
	it	eq
	strbeq	r3, [r4]
	bl	__furi_critical_exit
	add	sp, sp, #12
	@ sp needed
	pop	{r4, r5, lr}
	b	furi_hal_infrared_async_tx_wait_termination
.L243:
	.align	2
.L242:
	.word	furi_hal_infrared_state
	.size	furi_hal_infrared_async_tx_stop, .-furi_hal_infrared_async_tx_stop
	.section	.text.furi_hal_infrared_async_tx_set_data_isr_callback,"ax",%progbits
	.align	1
	.global	furi_hal_infrared_async_tx_set_data_isr_callback
	.syntax unified
	.thumb
	.thumb_func
	.type	furi_hal_infrared_async_tx_set_data_isr_callback, %function
furi_hal_infrared_async_tx_set_data_isr_callback:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, lr}
	ldr	r3, .L246
	ldrb	r3, [r3]	@ zero_extendqisi2
	cbz	r3, .L245
	mov	ip, #2
	.syntax unified
	sukima1687:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L245:
	ldr	r3, .L246+4
	str	r0, [r3, #8]
	str	r1, [r3, #16]
	pop	{r3, pc}
.L247:
	.align	2
.L246:
	.word	furi_hal_infrared_state
	.word	infrared_tim_tx
	.size	furi_hal_infrared_async_tx_set_data_isr_callback, .-furi_hal_infrared_async_tx_set_data_isr_callback
	.section	.text.furi_hal_infrared_async_tx_set_signal_sent_isr_callback,"ax",%progbits
	.align	1
	.global	furi_hal_infrared_async_tx_set_signal_sent_isr_callback
	.syntax unified
	.thumb
	.thumb_func
	.type	furi_hal_infrared_async_tx_set_signal_sent_isr_callback, %function
furi_hal_infrared_async_tx_set_signal_sent_isr_callback:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	ldr	r3, .L249
	str	r0, [r3, #12]
	str	r1, [r3, #20]
	bx	lr
.L250:
	.align	2
.L249:
	.word	infrared_tim_tx
	.size	furi_hal_infrared_async_tx_set_signal_sent_isr_callback, .-furi_hal_infrared_async_tx_set_signal_sent_isr_callback
	.section	.text.furi_hal_infrared_detect_tx_output,"ax",%progbits
	.align	1
	.global	furi_hal_infrared_detect_tx_output
	.syntax unified
	.thumb
	.thumb_func
	.type	furi_hal_infrared_detect_tx_output, %function
furi_hal_infrared_detect_tx_output:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	ldr	r4, .L254
	movs	r3, #0
	movs	r2, #1
	mov	r1, r3
	mov	r0, r4
	bl	furi_hal_gpio_init
	mov	r0, #1000
	bl	furi_hal_cortex_delay_us
	ldr	r3, [r4]
	ldr	r2, [r3, #16]
	ldrh	r3, [r4, #4]
	ands	r3, r3, r2
	bne	.L252
	mov	r0, r4
	mov	r2, r3
	movs	r1, #5
	bl	furi_hal_gpio_init
	movs	r0, #1
.L253:
	pop	{r4, pc}
.L252:
	movs	r3, #0
	mov	r0, r4
	mov	r2, r3
	movs	r1, #5
	bl	furi_hal_gpio_init
	movs	r0, #0
	b	.L253
.L255:
	.align	2
.L254:
	.word	gpio_ext_pa7
	.size	furi_hal_infrared_detect_tx_output, .-furi_hal_infrared_detect_tx_output
	.section	.text.furi_hal_infrared_set_tx_output,"ax",%progbits
	.align	1
	.global	furi_hal_infrared_set_tx_output
	.syntax unified
	.thumb
	.thumb_func
	.type	furi_hal_infrared_set_tx_output, %function
furi_hal_infrared_set_tx_output:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	cmp	r0, #1
	push	{r3, lr}
	bls	.L257
	mov	ip, #2
	.syntax unified
	sukima1782:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L257:
	ldr	r3, .L258
	strb	r0, [r3]
	pop	{r3, pc}
.L259:
	.align	2
.L258:
	.word	infrared_tx_output
	.size	furi_hal_infrared_set_tx_output, .-furi_hal_infrared_set_tx_output
	.section	.bss.previous_captured_ch2.0,"aw",%nobits
	.align	2
	.type	previous_captured_ch2.0, %object
	.size	previous_captured_ch2.0, 4
previous_captured_ch2.0:
	.space	4
	.section	.rodata.infrared_tx_pins,"a"
	.align	2
	.type	infrared_tx_pins, %object
	.size	infrared_tx_pins, 8
infrared_tx_pins:
	.word	gpio_infrared_tx
	.word	gpio_ext_pa7
	.section	.bss.infrared_tim_rx,"aw",%nobits
	.align	2
	.type	infrared_tim_rx, %object
	.size	infrared_tim_rx, 16
infrared_tim_rx:
	.space	16
	.section	.bss.infrared_tim_tx,"aw",%nobits
	.align	2
	.type	infrared_tim_tx, %object
	.size	infrared_tim_tx, 68
infrared_tim_tx:
	.space	68
	.section	.bss.furi_hal_infrared_state,"aw",%nobits
	.type	furi_hal_infrared_state, %object
	.size	furi_hal_infrared_state, 1
furi_hal_infrared_state:
	.space	1
	.section	.bss.infrared_tx_output,"aw",%nobits
	.type	infrared_tx_output, %object
	.size	infrared_tx_output, 1
infrared_tx_output:
	.space	1
