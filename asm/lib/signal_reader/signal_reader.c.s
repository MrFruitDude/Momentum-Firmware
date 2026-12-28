@ Main firmware build of lib/signal_reader/signal_reader.c
@ hand-written: -
@ Made by scripts/asm_firmware.py. Edit asm/hand/ or the C source instead.
	.cpu cortex-m4
	.arch armv7e-m
	.fpu fpv4-sp-d16
	.eabi_attribute 27, 1
	.eabi_attribute 28, 1
	.eabi_attribute 23, 1
	.eabi_attribute 24, 1
	.eabi_attribute 25, 1
	.eabi_attribute 26, 1
	.eabi_attribute 30, 2
	.eabi_attribute 34, 1
	.eabi_attribute 18, 4
	.file	"signal_reader.c"
	.text
	.section	.text.furi_hal_sw_digital_pin_dma_rx_isr,"ax",%progbits
	.align	1
	.p2align 2,,3
	.syntax unified
	.thumb
	.thumb_func
	.type	furi_hal_sw_digital_pin_dma_rx_isr, %function
furi_hal_sw_digital_pin_dma_rx_isr:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	ldr	r3, .L36
	ldr	r2, [r3]
	lsls	r1, r2, #25
	push	{r4, r5, r6, r7, r8, lr}
	mov	r4, r0
	bpl	.L3
	ldr	r5, [r0, #48]
	movs	r1, #64
	movs	r2, #0
	str	r1, [r3, #4]
	ldrd	r6, r7, [r0, #12]
	strb	r2, [r0, #32]
	cmp	r5, #0
	beq	.L3
	ldr	r3, [r0]
	lsls	r1, r3, #2
	beq	.L5
	subs	r6, r6, #2
.L11:
	lsrs	r5, r2, #3
	ands	lr, r2, #7
	it	eq
	strbeq	lr, [r7, r5]
	ldr	r1, [r4, #4]
	ldrh	r3, [r6, #2]!
	ldrh	r8, [r1, #4]
	it	ne
	ldrbne	r0, [r7, r5]	@ zero_extendqisi2
	ldrb	ip, [r4, #9]	@ zero_extendqisi2
	and	r3, r8, r3
	sub	r8, r3, r8
	clz	r1, r3
	clz	r3, r8
	lsr	r3, r3, #5
	lsr	r1, r1, #5
	it	eq
	moveq	r0, lr
	lsl	r3, r3, lr
	lsl	r1, r1, lr
	orrs	r3, r3, r0
	orrs	r0, r0, r1
	cmp	ip, #0
	bne	.L8
	strb	r3, [r7, r5]
	ldr	r3, [r4]
	adds	r2, r2, #1
	cmp	r2, r3, lsl #2
	bcc	.L11
.L10:
	ldr	r5, [r4, #48]
.L5:
	ldr	r2, [r4, #52]
	lsrs	r0, r3, #1
	add	r3, r4, #32
	strd	r7, r0, [r4, #40]
	ldm	r3, {r0, r1}
	blx	r5
.L3:
	ldr	r7, .L36
	ldr	r2, [r7]
	lsls	r2, r2, #26
	bpl	.L1
	ldr	r6, [r4, #48]
	ldr	r2, [r4]
	ldr	r5, [r4, #16]
	movs	r1, #32
	mov	ip, #1
	str	r1, [r7, #4]
	ldr	r7, [r4, #12]
	strb	ip, [r4, #32]
	cmp	r6, #0
	beq	.L1
	lsls	r0, r2, #2
	add	r5, r5, r2, lsr #1
	lsr	r3, r2, ip
	beq	.L15
	add	r6, r7, r2, lsl #3
	sub	lr, r6, #2
	movs	r2, #0
.L21:
	lsr	ip, r2, #3
	ands	r7, r2, #7
	it	eq
	strbeq	r7, [r5, ip]
	ldr	r1, [r4, #4]
	ldrh	r3, [lr, #2]!
	ldrh	r8, [r1, #4]
	it	ne
	ldrbne	r0, [r5, ip]	@ zero_extendqisi2
	ldrb	r6, [r4, #9]	@ zero_extendqisi2
	and	r3, r8, r3
	sub	r8, r3, r8
	clz	r1, r3
	clz	r3, r8
	lsr	r3, r3, #5
	lsr	r1, r1, #5
	it	eq
	moveq	r0, r7
	lsls	r3, r3, r7
	lsls	r1, r1, r7
	orrs	r3, r3, r0
	orrs	r0, r0, r1
	cbnz	r6, .L18
	strb	r3, [r5, ip]
	ldr	r7, [r4]
	adds	r2, r2, #1
	cmp	r2, r7, lsl #2
	bcc	.L21
.L20:
	ldr	r6, [r4, #48]
	lsrs	r3, r7, #1
.L15:
	add	r0, r4, #32
	strd	r5, r3, [r4, #40]
	ldr	r2, [r4, #52]
	mov	r3, r6
	ldrd	r0, r1, [r0]
	pop	{r4, r5, r6, r7, r8, lr}
	bx	r3	@ indirect register sibling call
.L1:
	pop	{r4, r5, r6, r7, r8, pc}
.L18:
	strb	r0, [r5, ip]
	ldr	r7, [r4]
	adds	r2, r2, #1
	cmp	r2, r7, lsl #2
	bcc	.L21
	b	.L20
.L8:
	strb	r0, [r7, r5]
	ldr	r3, [r4]
	adds	r2, r2, #1
	cmp	r2, r3, lsl #2
	bcc	.L11
	b	.L10
.L37:
	.align	2
.L36:
	.word	1073873920
	.size	furi_hal_sw_digital_pin_dma_rx_isr, .-furi_hal_sw_digital_pin_dma_rx_isr
	.section	.text.signal_reader_alloc,"ax",%progbits
	.align	1
	.p2align 2,,3
	.global	signal_reader_alloc
	.syntax unified
	.thumb
	.thumb_func
	.type	signal_reader_alloc, %function
signal_reader_alloc:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, lr}
	mov	r6, r0
	movs	r0, #56
	mov	r5, r1
	bl	malloc
	mov	r4, r0
	movs	r3, #0
	strb	r3, [r4, #8]
	lsls	r0, r5, #4
	str	r6, [r4, #4]
	str	r5, [r4]
	bl	malloc
	mov	r1, r0
	str	r1, [r4, #12]
	mov	r0, r5
	bl	malloc
	add	r2, r4, #40
	str	r0, [r4, #16]
	str	r2, [r4, #36]
	mov	r0, r4
	pop	{r4, r5, r6, pc}
	.size	signal_reader_alloc, .-signal_reader_alloc
	.section	.text.signal_reader_free,"ax",%progbits
	.align	1
	.p2align 2,,3
	.global	signal_reader_free
	.syntax unified
	.thumb
	.thumb_func
	.type	signal_reader_free, %function
signal_reader_free:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	cbz	r0, .L46
	mov	r4, r0
	ldr	r0, [r0, #12]
	cbz	r0, .L46
	ldr	r3, [r4, #16]
	cbz	r3, .L46
	bl	free
	ldr	r0, [r4, #16]
	bl	free
	mov	r0, r4
	pop	{r4, lr}
	b	free
.L46:
	mov	ip, #2
	.syntax unified
	sukima250:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
	.size	signal_reader_free, .-signal_reader_free
	.section	.text.signal_reader_set_pull,"ax",%progbits
	.align	1
	.p2align 2,,3
	.global	signal_reader_set_pull
	.syntax unified
	.thumb
	.thumb_func
	.type	signal_reader_set_pull, %function
signal_reader_set_pull:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	cbz	r0, .L52
	strb	r1, [r0, #8]
	bx	lr
.L52:
	push	{r3, lr}
	mov	ip, #2
	.syntax unified
	sukima268:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
	.size	signal_reader_set_pull, .-signal_reader_set_pull
	.section	.text.signal_reader_set_polarity,"ax",%progbits
	.align	1
	.p2align 2,,3
	.global	signal_reader_set_polarity
	.syntax unified
	.thumb
	.thumb_func
	.type	signal_reader_set_polarity, %function
signal_reader_set_polarity:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	cbz	r0, .L58
	strb	r1, [r0, #9]
	bx	lr
.L58:
	push	{r3, lr}
	mov	ip, #2
	.syntax unified
	sukima287:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
	.size	signal_reader_set_polarity, .-signal_reader_set_polarity
	.section	.text.signal_reader_set_sample_rate,"ax",%progbits
	.align	1
	.p2align 2,,3
	.global	signal_reader_set_sample_rate
	.syntax unified
	.thumb
	.thumb_func
	.type	signal_reader_set_sample_rate, %function
signal_reader_set_sample_rate:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	cbz	r0, .L64
	str	r2, [r0, #28]
	bx	lr
.L64:
	push	{r3, lr}
	mov	ip, #2
	.syntax unified
	sukima306:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
	.size	signal_reader_set_sample_rate, .-signal_reader_set_sample_rate
	.section	.text.signal_reader_set_trigger,"ax",%progbits
	.align	1
	.p2align 2,,3
	.global	signal_reader_set_trigger
	.syntax unified
	.thumb
	.thumb_func
	.type	signal_reader_set_trigger, %function
signal_reader_set_trigger:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	cbz	r0, .L70
	strb	r1, [r0, #10]
	bx	lr
.L70:
	push	{r3, lr}
	mov	ip, #2
	.syntax unified
	sukima325:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
	.size	signal_reader_set_trigger, .-signal_reader_set_trigger
	.section	.text.signal_reader_start,"ax",%progbits
	.align	1
	.p2align 2,,3
	.global	signal_reader_start
	.syntax unified
	.thumb
	.thumb_func
	.type	signal_reader_start, %function
signal_reader_start:
	@ args = 0, pretend = 0, frame = 32
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, lr}
	sub	sp, sp, #36
	cmp	r0, #0
	beq	.L107
	cmp	r1, #0
	beq	.L107
	ldr	r4, .L110
	movs	r3, #9
	str	r3, [r0, #24]
	mov	r5, r0
	ldr	r0, [r4]
	str	r1, [r5, #48]
	orr	r1, r0, #1
	str	r2, [r5, #52]
	str	r1, [r5, #20]
	movs	r0, #39
	movs	r6, #0
	bl	furi_hal_bus_enable
	str	r6, [r4, #40]
	ldr	r2, [r4]
	bic	r7, r2, #112
	str	r7, [r4]
	ldr	r7, [r5, #28]
	str	r7, [r4, #44]
	ldr	r3, [r4]
	bic	r0, r3, #768
	str	r0, [r4]
	ldr	r1, [r4]
	bic	r2, r1, #128
	str	r2, [r4]
	ldr	r3, [r4, #8]
	bic	r0, r3, #81920
	bic	r1, r0, #7
	str	r1, [r4, #8]
	movs	r2, #32
	mov	r1, r6
	mov	r0, sp
	bl	memset
	lsrs	r7, r7, #1
	mov	r2, sp
	movs	r1, #1
	mov	r0, r4
	str	r7, [sp, #12]
	bl	LL_TIM_OC_Init
	ldr	r2, .L110+4
	ldr	r3, [r2, #1048]
	bic	r0, r3, #4
	str	r0, [r2, #1048]
	ldr	r1, [r4, #4]
	bic	r7, r1, #112
	str	r7, [r4, #4]
	ldr	r2, [r4, #8]
	bic	r0, r2, #128
	str	r0, [r4, #8]
	ldr	r1, [r4, #20]
	ldr	r0, [r5, #4]
	orr	r7, r1, #1
	str	r7, [r4, #20]
	movs	r3, #3
	ldrb	r2, [r5, #8]	@ zero_extendqisi2
	movs	r1, #8
	bl	furi_hal_gpio_init
	ldr	r0, [r5, #4]
	bl	furi_hal_gpio_enable_int_callback
	ldr	r4, [r5, #4]
	ldrh	r3, [r4, #4]
	cmp	r3, #1
	beq	.L88
	cmp	r3, #256
	beq	.L89
	bhi	.L75
	cmp	r3, #32
	bhi	.L76
	cmp	r3, #1
	bls	.L90
	subs	r6, r3, #2
	cmp	r6, #30
	bhi	.L90
	tbh	[pc, r6, lsl #1]
.L79:
	.2byte	(.L91-.L79)/2
	.2byte	(.L90-.L79)/2
	.2byte	(.L82-.L79)/2
	.2byte	(.L90-.L79)/2
	.2byte	(.L90-.L79)/2
	.2byte	(.L90-.L79)/2
	.2byte	(.L81-.L79)/2
	.2byte	(.L90-.L79)/2
	.2byte	(.L90-.L79)/2
	.2byte	(.L90-.L79)/2
	.2byte	(.L90-.L79)/2
	.2byte	(.L90-.L79)/2
	.2byte	(.L90-.L79)/2
	.2byte	(.L90-.L79)/2
	.2byte	(.L80-.L79)/2
	.2byte	(.L90-.L79)/2
	.2byte	(.L90-.L79)/2
	.2byte	(.L90-.L79)/2
	.2byte	(.L90-.L79)/2
	.2byte	(.L90-.L79)/2
	.2byte	(.L90-.L79)/2
	.2byte	(.L90-.L79)/2
	.2byte	(.L90-.L79)/2
	.2byte	(.L90-.L79)/2
	.2byte	(.L90-.L79)/2
	.2byte	(.L90-.L79)/2
	.2byte	(.L90-.L79)/2
	.2byte	(.L90-.L79)/2
	.2byte	(.L90-.L79)/2
	.2byte	(.L90-.L79)/2
	.2byte	(.L78-.L79)/2
	.p2align 1
.L90:
	movs	r1, #15
.L74:
	ldr	r3, .L110+8
	ldr	r7, [r4]
	ldr	r2, [r3, #2304]
	ldr	r4, .L110+12
	bic	r0, r2, #31
	orrs	r0, r0, r1
	str	r0, [r3, #2304]
	ldr	r1, [r3, #2304]
	bic	r6, r1, #393216
	orr	r2, r6, #131072
	str	r2, [r3, #2304]
	ldr	r0, [r3, #2304]
	ldr	r2, .L110+16
	bic	r1, r0, #16252928
	add	r6, r5, #24
	str	r1, [r3, #2304]
	str	r6, [r4, #100]
	str	r2, [r4, #96]
	ldr	r1, [r4, #88]
	ldr	r0, .L110+20
	ands	r1, r1, r0
	orr	r6, r1, #13568
	orr	r2, r6, #48
	str	r2, [r4, #88]
	ldr	r6, [r4, #92]
	ldr	r1, .L110+24
	ands	r6, r6, r1
	orr	r2, r6, #1
	str	r2, [r4, #92]
	ldr	r6, [r3, #2092]
	bic	ip, r6, #63
	orr	r2, ip, #1
	str	r2, [r3, #2092]
	ldr	r6, .L110
	add	r2, r5, #20
	str	r2, [r4, #60]
	str	r6, [r4, #56]
	ldr	r2, [r4, #48]
	ands	r2, r2, r0
	orr	lr, r2, #13568
	orr	r2, lr, #16
	str	r2, [r4, #48]
	ldr	r2, [r4, #52]
	ands	r2, r2, r1
	orr	r2, r2, #1
	str	r2, [r4, #52]
	ldr	r2, [r3, #2084]
	bic	ip, r2, #63
	orr	r2, ip, #1
	str	r2, [r3, #2084]
	adds	r7, r7, #16
	ldr	r2, [r5, #12]
	str	r2, [r4, #40]
	str	r7, [r4, #36]
	ldr	r7, [r4, #28]
	ands	r7, r7, r0
	orr	r0, r7, #9600
	orr	r2, r0, #32
	str	r2, [r4, #28]
	ldr	r7, [r4, #32]
	ands	r7, r7, r1
	ldr	r1, [r5]
	orr	r0, r7, r1, lsl #3
	str	r0, [r4, #32]
	ldr	r2, [r3, #2080]
	bic	r7, r2, #63
	orr	r1, r7, #33
	str	r1, [r3, #2080]
	ldr	r3, [r6, #12]
	ldr	r2, .L110+28
	orr	r0, r3, #512
	str	r0, [r6, #12]
	ldr	r7, [r6, #32]
	orr	r1, r7, #1
	mov	r3, r5
	str	r1, [r6, #32]
	movs	r0, #12
	movs	r1, #3
	bl	furi_hal_interrupt_set_isr_ex
	ldr	r3, [r4, #88]
	orr	r0, r3, #1
	str	r0, [r4, #88]
	ldr	r7, [r4, #28]
	movs	r2, #0
	orr	r1, r7, #1
	str	r1, [r4, #28]
	str	r2, [r6, #36]
	ldrb	r5, [r5, #10]	@ zero_extendqisi2
	cmp	r5, #0
	beq	.L108
	ldr	r6, [r4, #48]
	orr	r3, r6, #1
	str	r3, [r4, #48]
.L85:
	ldr	r0, .L110+8
	ldr	r7, .L110+12
	ldr	r1, [r0, #2304]
	ldr	r3, .L110+12
	orr	r5, r1, #65536
	str	r5, [r0, #2304]
	ldr	r6, [r7]
	lsls	r0, r6, #26
	itt	mi
	movmi	r6, #2
	strmi	r6, [r7, #4]
	ldr	r4, [r3]
	ldr	r0, .L110+12
	lsls	r2, r4, #24
	itt	mi
	movmi	r2, #8
	strmi	r2, [r3, #4]
	ldr	r7, [r0, #28]
	orr	r1, r7, #2
	str	r1, [r0, #28]
	ldr	r5, [r0, #28]
	orr	r6, r5, #4
	str	r6, [r0, #28]
	add	sp, sp, #36
	@ sp needed
	pop	{r4, r5, r6, r7, pc}
.L75:
	cmp	r3, #4096
	beq	.L94
	bls	.L109
	cmp	r3, #8192
	beq	.L98
	cmp	r3, #16384
	ite	eq
	moveq	r1, #14
	movne	r1, #15
	b	.L74
.L109:
	cmp	r3, #1024
	beq	.L95
	cmp	r3, #2048
	it	eq
	moveq	r1, #11
	beq	.L74
	cmp	r3, #512
	ite	eq
	moveq	r1, #9
	movne	r1, #15
	b	.L74
.L76:
	cmp	r3, #64
	beq	.L92
	cmp	r3, #128
	ite	eq
	moveq	r1, #7
	movne	r1, #15
	b	.L74
.L108:
	ldr	r4, [r6]
	orr	r2, r4, #1
	str	r2, [r6]
	b	.L85
.L92:
	movs	r1, #6
	b	.L74
.L98:
	movs	r1, #13
	b	.L74
.L95:
	movs	r1, #10
	b	.L74
.L88:
	mov	r1, r6
	b	.L74
.L94:
	movs	r1, #12
	b	.L74
.L78:
	movs	r1, #5
	b	.L74
.L111:
	.align	2
.L110:
	.word	1073824768
	.word	1073823744
	.word	1073872896
	.word	1073873920
	.word	1073824804
	.word	-32753
	.word	-65536
	.word	furi_hal_sw_digital_pin_dma_rx_isr
.L80:
	movs	r1, #4
	b	.L74
.L81:
	movs	r1, #3
	b	.L74
.L91:
	movs	r1, #1
	b	.L74
.L82:
	movs	r1, #2
	b	.L74
.L89:
	movs	r1, #8
	b	.L74
.L107:
	mov	ip, #2
	.syntax unified
	sukima677:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
	.size	signal_reader_start, .-signal_reader_start
	.section	.text.signal_reader_stop,"ax",%progbits
	.align	1
	.p2align 2,,3
	.global	signal_reader_stop
	.syntax unified
	.thumb
	.thumb_func
	.type	signal_reader_stop, %function
signal_reader_stop:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	cbz	r0, .L115
	movs	r2, #0
	mov	r4, r0
	mov	r1, r2
	movs	r0, #12
	bl	furi_hal_interrupt_set_isr
	ldr	r0, [r4, #4]
	bl	furi_hal_gpio_disable_int_callback
	movs	r1, #2
	ldr	r0, .L116
	bl	LL_DMA_DeInit
	movs	r1, #5
	ldr	r0, .L116
	bl	LL_DMA_DeInit
	ldr	r0, .L116
	movs	r1, #3
	bl	LL_DMA_DeInit
	pop	{r4, lr}
	movs	r0, #39
	b	furi_hal_bus_disable
.L115:
	mov	ip, #2
	.syntax unified
	sukima715:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L117:
	.align	2
.L116:
	.word	1073873920
	.size	signal_reader_stop, .-signal_reader_stop
