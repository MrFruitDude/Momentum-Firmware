@ Main firmware build of targets/f7/furi_hal/furi_hal_serial.c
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
	.file	"furi_hal_serial.c"
	.text
	.section	.text.LL_LPUART_IsEnabled,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	LL_LPUART_IsEnabled, %function
LL_LPUART_IsEnabled:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	ldr	r0, [r0]
	and	r0, r0, #1
	bx	lr
	.size	LL_LPUART_IsEnabled, .-LL_LPUART_IsEnabled
	.thumb_set LL_USART_IsEnabled,LL_LPUART_IsEnabled
	.section	.text.LL_LPUART_EnableDirectionRx,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	LL_LPUART_EnableDirectionRx, %function
LL_LPUART_EnableDirectionRx:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
.L3:
	.syntax unified
	ldrex r3, [r0]
	.thumb
	.syntax unified
	orr	r3, r3, #4
	.syntax unified
	strex r2, r3, [r0]
	.thumb
	.syntax unified
	cmp	r2, #0
	bne	.L3
	bx	lr
	.size	LL_LPUART_EnableDirectionRx, .-LL_LPUART_EnableDirectionRx
	.section	.text.LL_LPUART_DisableDirectionRx,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	LL_LPUART_DisableDirectionRx, %function
LL_LPUART_DisableDirectionRx:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
.L6:
	.syntax unified
	ldrex r3, [r0]
	.thumb
	.syntax unified
	bic	r3, r3, #4
	.syntax unified
	strex r2, r3, [r0]
	.thumb
	.syntax unified
	cmp	r2, #0
	bne	.L6
	bx	lr
	.size	LL_LPUART_DisableDirectionRx, .-LL_LPUART_DisableDirectionRx
	.section	.text.LL_LPUART_EnableDirectionTx,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	LL_LPUART_EnableDirectionTx, %function
LL_LPUART_EnableDirectionTx:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
.L9:
	.syntax unified
	ldrex r3, [r0]
	.thumb
	.syntax unified
	orr	r3, r3, #8
	.syntax unified
	strex r2, r3, [r0]
	.thumb
	.syntax unified
	cmp	r2, #0
	bne	.L9
	bx	lr
	.size	LL_LPUART_EnableDirectionTx, .-LL_LPUART_EnableDirectionTx
	.section	.text.LL_LPUART_DisableDirectionTx,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	LL_LPUART_DisableDirectionTx, %function
LL_LPUART_DisableDirectionTx:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
.L12:
	.syntax unified
	ldrex r3, [r0]
	.thumb
	.syntax unified
	bic	r3, r3, #8
	.syntax unified
	strex r2, r3, [r0]
	.thumb
	.syntax unified
	cmp	r2, #0
	bne	.L12
	bx	lr
	.size	LL_LPUART_DisableDirectionTx, .-LL_LPUART_DisableDirectionTx
	.section	.text.LL_LPUART_EnableIT_IDLE,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	LL_LPUART_EnableIT_IDLE, %function
LL_LPUART_EnableIT_IDLE:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
.L15:
	.syntax unified
	ldrex r3, [r0]
	.thumb
	.syntax unified
	orr	r3, r3, #16
	.syntax unified
	strex r2, r3, [r0]
	.thumb
	.syntax unified
	cmp	r2, #0
	bne	.L15
	bx	lr
	.size	LL_LPUART_EnableIT_IDLE, .-LL_LPUART_EnableIT_IDLE
	.thumb_set LL_USART_EnableIT_IDLE,LL_LPUART_EnableIT_IDLE
	.section	.text.LL_LPUART_DisableIT_IDLE,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	LL_LPUART_DisableIT_IDLE, %function
LL_LPUART_DisableIT_IDLE:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
.L18:
	.syntax unified
	ldrex r3, [r0]
	.thumb
	.syntax unified
	bic	r3, r3, #16
	.syntax unified
	strex r2, r3, [r0]
	.thumb
	.syntax unified
	cmp	r2, #0
	bne	.L18
	bx	lr
	.size	LL_LPUART_DisableIT_IDLE, .-LL_LPUART_DisableIT_IDLE
	.thumb_set LL_USART_DisableIT_IDLE,LL_LPUART_DisableIT_IDLE
	.section	.text.LL_LPUART_DisableIT_RXNE_RXFNE,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	LL_LPUART_DisableIT_RXNE_RXFNE, %function
LL_LPUART_DisableIT_RXNE_RXFNE:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
.L21:
	.syntax unified
	ldrex r3, [r0]
	.thumb
	.syntax unified
	bic	r3, r3, #32
	.syntax unified
	strex r2, r3, [r0]
	.thumb
	.syntax unified
	cmp	r2, #0
	bne	.L21
	bx	lr
	.size	LL_LPUART_DisableIT_RXNE_RXFNE, .-LL_LPUART_DisableIT_RXNE_RXFNE
	.thumb_set LL_USART_DisableIT_RXNE_RXFNE,LL_LPUART_DisableIT_RXNE_RXFNE
	.section	.text.LL_LPUART_DisableIT_ERROR,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	LL_LPUART_DisableIT_ERROR, %function
LL_LPUART_DisableIT_ERROR:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
.L24:
	add	r3, r0, #8
	.syntax unified
	ldrex r3, [r3]
	.thumb
	.syntax unified
	bic	r3, r3, #1
	add	r1, r0, #8
	.syntax unified
	strex r2, r3, [r1]
	.thumb
	.syntax unified
	cmp	r2, #0
	bne	.L24
	bx	lr
	.size	LL_LPUART_DisableIT_ERROR, .-LL_LPUART_DisableIT_ERROR
	.thumb_set LL_USART_DisableIT_ERROR,LL_LPUART_DisableIT_ERROR
	.section	.text.LL_USART_EnableDirectionRx,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	LL_USART_EnableDirectionRx, %function
LL_USART_EnableDirectionRx:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	b	LL_LPUART_EnableDirectionRx
	.size	LL_USART_EnableDirectionRx, .-LL_USART_EnableDirectionRx
	.section	.text.LL_USART_DisableDirectionRx,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	LL_USART_DisableDirectionRx, %function
LL_USART_DisableDirectionRx:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	b	LL_LPUART_DisableDirectionRx
	.size	LL_USART_DisableDirectionRx, .-LL_USART_DisableDirectionRx
	.section	.text.LL_USART_EnableDirectionTx,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	LL_USART_EnableDirectionTx, %function
LL_USART_EnableDirectionTx:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	b	LL_LPUART_EnableDirectionTx
	.size	LL_USART_EnableDirectionTx, .-LL_USART_EnableDirectionTx
	.section	.text.LL_USART_DisableDirectionTx,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	LL_USART_DisableDirectionTx, %function
LL_USART_DisableDirectionTx:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	b	LL_LPUART_DisableDirectionTx
	.size	LL_USART_DisableDirectionTx, .-LL_USART_DisableDirectionTx
	.section	.text.furi_hal_serial_dma_bytes_available,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	furi_hal_serial_dma_bytes_available, %function
furi_hal_serial_dma_bytes_available:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, lr}
	ldr	r3, .L37
	cbnz	r0, .L31
	ldr	r3, [r3, #112]
.L36:
	ldr	r2, .L37+4
	uxth	r3, r3
	add	r2, r2, r0, lsl #5
	rsb	r3, r3, #256
	str	r3, [r2, #4]
	ldr	r2, [r2, #8]
	cmp	r3, r2
	itet	cc
	rsbcc	r2, r2, #256
	subcs	r0, r3, r2
	addcc	r0, r2, r3
	pop	{r3, pc}
.L31:
	cmp	r0, #1
	bne	.L33
	ldr	r3, [r3, #132]
	b	.L36
.L33:
	mov	ip, #0
	.syntax unified
	sukima201:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L38:
	.align	2
.L37:
	.word	1073872896
	.word	furi_hal_serial
	.size	furi_hal_serial_dma_bytes_available, .-furi_hal_serial_dma_bytes_available
	.section	.text.furi_hal_serial_lpuart_irq_callback,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	furi_hal_serial_lpuart_irq_callback, %function
furi_hal_serial_lpuart_irq_callback:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	ldr	r3, .L68
	push	{r4, r5, r6, r7, r8, lr}
	ldr	r4, [r3, #28]
	ldr	r2, [r3, #28]
	lsls	r6, r2, #27
	itt	mi
	movmi	r2, #16
	strmi	r2, [r3, #32]
	ldr	r2, [r3, #28]
	ubfx	r4, r4, #5, #1
	it	mi
	orrmi	r4, r4, #2
	lsls	r5, r2, #28
	itt	mi
	movmi	r2, #8
	strmi	r2, [r3, #32]
	ldr	r3, .L68
	ldr	r5, .L68+4
	ldr	r2, [r3, #28]
	it	mi
	orrmi	r4, r4, #16
	lsls	r0, r2, #29
	itt	mi
	movmi	r2, #4
	strmi	r2, [r3, #32]
	ldr	r2, [r3, #28]
	it	mi
	orrmi	r4, r4, #8
	lsls	r1, r2, #30
	itt	mi
	movmi	r2, #2
	strmi	r2, [r3, #32]
	ldr	r3, .L68
	ldr	r2, [r3, #28]
	it	mi
	orrmi	r4, r4, #4
	lsls	r2, r2, #31
	itt	mi
	movmi	r2, #1
	strmi	r2, [r3, #32]
	ldr	r3, [r5, #32]
	it	mi
	orrmi	r4, r4, #32
	cbnz	r3, .L45
	ldr	r3, [r5, #52]
	cbz	r3, .L39
	ldr	r2, [r5, #60]
	ldr	r0, [r5, #48]
	mov	r1, r4
	pop	{r4, r5, r6, r7, r8, lr}
	bx	r3	@ indirect register sibling call
.L45:
	ldr	r6, [r5, #56]
	cbz	r6, .L39
	movs	r0, #1
	ldr	r7, [r5, #48]
	bl	furi_hal_serial_dma_bytes_available
	ldr	r3, [r5, #60]
	mov	r2, r0
	mov	r1, r4
	mov	r0, r7
	mov	ip, r6
	pop	{r4, r5, r6, r7, r8, lr}
	bx	ip	@ indirect register sibling call
.L39:
	pop	{r4, r5, r6, r7, r8, pc}
.L69:
	.align	2
.L68:
	.word	1073774592
	.word	furi_hal_serial
	.size	furi_hal_serial_lpuart_irq_callback, .-furi_hal_serial_lpuart_irq_callback
	.section	.text.furi_hal_serial_usart_irq_callback,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	furi_hal_serial_usart_irq_callback, %function
furi_hal_serial_usart_irq_callback:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	ldr	r3, .L99
	push	{r4, r5, r6, r7, r8, lr}
	ldr	r4, [r3, #28]
	ldr	r2, [r3, #28]
	lsls	r6, r2, #27
	itt	mi
	movmi	r2, #16
	strmi	r2, [r3, #32]
	ldr	r2, [r3, #28]
	ubfx	r4, r4, #5, #1
	it	mi
	orrmi	r4, r4, #2
	lsls	r5, r2, #28
	itt	mi
	movmi	r2, #8
	strmi	r2, [r3, #32]
	ldr	r3, .L99
	ldr	r5, .L99+4
	ldr	r2, [r3, #28]
	it	mi
	orrmi	r4, r4, #16
	lsls	r0, r2, #29
	itt	mi
	movmi	r2, #4
	strmi	r2, [r3, #32]
	ldr	r2, [r3, #28]
	it	mi
	orrmi	r4, r4, #8
	lsls	r1, r2, #30
	itt	mi
	movmi	r2, #2
	strmi	r2, [r3, #32]
	ldr	r3, .L99
	ldr	r2, [r3, #28]
	it	mi
	orrmi	r4, r4, #4
	lsls	r2, r2, #31
	itt	mi
	movmi	r2, #1
	strmi	r2, [r3, #32]
	ldr	r3, [r5]
	it	mi
	orrmi	r4, r4, #32
	cbnz	r3, .L76
	ldr	r3, [r5, #20]
	cbz	r3, .L70
	ldr	r2, [r5, #28]
	ldr	r0, [r5, #16]
	mov	r1, r4
	pop	{r4, r5, r6, r7, r8, lr}
	bx	r3	@ indirect register sibling call
.L76:
	ldr	r6, [r5, #24]
	cbz	r6, .L70
	movs	r0, #0
	ldr	r7, [r5, #16]
	bl	furi_hal_serial_dma_bytes_available
	ldr	r3, [r5, #28]
	mov	r2, r0
	mov	r1, r4
	mov	r0, r7
	mov	ip, r6
	pop	{r4, r5, r6, r7, r8, lr}
	bx	ip	@ indirect register sibling call
.L70:
	pop	{r4, r5, r6, r7, r8, pc}
.L100:
	.align	2
.L99:
	.word	1073821696
	.word	furi_hal_serial
	.size	furi_hal_serial_usart_irq_callback, .-furi_hal_serial_usart_irq_callback
	.section	.text.furi_hal_serial_lpuart_deinit_dma_rx,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	furi_hal_serial_lpuart_deinit_dma_rx, %function
furi_hal_serial_lpuart_deinit_dma_rx:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, lr}
	ldr	r5, .L108
	ldr	r3, [r5, #32]
	cbz	r3, .L101
	ldr	r2, .L108+4
	ldr	r3, [r2, #128]
	bic	r3, r3, #1
	str	r3, [r2, #128]
	sub	r2, r2, #98304
.L103:
	add	r3, r2, #8
	.syntax unified
	ldrex r3, [r3]
	.thumb
	.syntax unified
	bic	r3, r3, #64
	add	r1, r2, #8
	.syntax unified
	strex r4, r3, [r1]
	.thumb
	.syntax unified
	cmp	r4, #0
	bne	.L103
	ldr	r0, .L108+8
	bl	LL_USART_DisableIT_IDLE
	add	r0, r0, #98304
	movs	r1, #7
	ldr	r3, [r0, #128]
	bic	r3, r3, #2
	str	r3, [r0, #128]
	ldr	r3, [r0, #128]
	bic	r3, r3, #4
	str	r3, [r0, #128]
	mov	r3, #33554432
	str	r3, [r0, #4]
	mov	r3, #67108864
	str	r3, [r0, #4]
	bl	LL_DMA_DeInit
	mov	r2, r4
	mov	r1, r4
	movs	r0, #10
	bl	furi_hal_interrupt_set_isr
	ldr	r0, [r5, #32]
	bl	free
	str	r4, [r5, #32]
.L101:
	pop	{r3, r4, r5, pc}
.L109:
	.align	2
.L108:
	.word	furi_hal_serial
	.word	1073872896
	.word	1073774592
	.size	furi_hal_serial_lpuart_deinit_dma_rx, .-furi_hal_serial_lpuart_deinit_dma_rx
	.section	.text.furi_hal_serial_event_deinit.isra.0,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	furi_hal_serial_event_deinit.isra.0, %function
furi_hal_serial_event_deinit.isra.0:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, lr}
	cbnz	r0, .L111
	ldr	r0, .L126
	ldr	r3, [r0]
	lsls	r3, r3, #27
	bpl	.L112
	bl	LL_USART_DisableIT_IDLE
.L112:
	ldr	r3, [r0, #8]
	lsls	r1, r3, #31
	bpl	.L110
	pop	{r3, lr}
	ldr	r0, .L126
	b	LL_USART_DisableIT_ERROR
.L111:
	cmp	r0, #1
	bne	.L110
	ldr	r0, .L126+4
	ldr	r3, [r0]
	lsls	r2, r3, #27
	bpl	.L116
	bl	LL_LPUART_DisableIT_IDLE
.L116:
	ldr	r3, [r0, #8]
	lsls	r3, r3, #31
	bpl	.L110
	pop	{r3, lr}
	ldr	r0, .L126+4
	b	LL_LPUART_DisableIT_ERROR
.L110:
	pop	{r3, pc}
.L127:
	.align	2
.L126:
	.word	1073821696
	.word	1073774592
	.size	furi_hal_serial_event_deinit.isra.0, .-furi_hal_serial_event_deinit.isra.0
	.section	.text.furi_hal_serial_event_init.isra.0,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	furi_hal_serial_event_init.isra.0, %function
furi_hal_serial_event_init.isra.0:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, lr}
	cbnz	r0, .L129
	ldr	r0, .L137
	bl	LL_USART_EnableIT_IDLE
	cbz	r1, .L128
	ldr	r2, .L137+4
.L130:
	addw	r3, r2, #2056
	.syntax unified
	ldrex r3, [r3]
	.thumb
	.syntax unified
	orr	r3, r3, #1
	addw	r0, r2, #2056
	.syntax unified
	strex r1, r3, [r0]
	.thumb
	.syntax unified
	cmp	r1, #0
	bne	.L130
.L128:
	pop	{r3, pc}
.L129:
	cmp	r0, #1
	bne	.L128
	ldr	r0, .L137+8
	bl	LL_LPUART_EnableIT_IDLE
	cmp	r1, #0
	beq	.L128
.L132:
	add	r3, r0, #8
	.syntax unified
	ldrex r3, [r3]
	.thumb
	.syntax unified
	orr	r3, r3, #1
	add	r1, r0, #8
	.syntax unified
	strex r2, r3, [r1]
	.thumb
	.syntax unified
	cmp	r2, #0
	bne	.L132
	b	.L128
.L138:
	.align	2
.L137:
	.word	1073821696
	.word	1073819648
	.word	1073774592
	.size	furi_hal_serial_event_init.isra.0, .-furi_hal_serial_event_init.isra.0
	.section	.text.furi_hal_serial_lpuart_dma_rx_isr,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	furi_hal_serial_lpuart_dma_rx_isr, %function
furi_hal_serial_lpuart_dma_rx_isr:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	ldr	r3, .L158
	ldr	r2, [r3]
	lsls	r1, r2, #5
	push	{r4, r5, r6, lr}
	bpl	.L140
	mov	r2, #67108864
	str	r2, [r3, #4]
	ldr	r3, [r3, #132]
	ldr	r4, .L158+4
	uxth	r3, r3
	ldr	r2, [r4, #40]
	rsb	r3, r3, #256
	cmp	r3, r2
	str	r3, [r4, #36]
	bcc	.L155
	cmp	r2, #63
.L157:
	bhi	.L139
.L155:
	ldr	r5, [r4, #56]
	cbz	r5, .L139
	movs	r0, #1
	ldr	r6, [r4, #48]
	bl	furi_hal_serial_dma_bytes_available
	ldr	r3, [r4, #60]
	mov	r2, r0
	mov	ip, r5
	mov	r0, r6
	movs	r1, #1
	pop	{r4, r5, r6, lr}
	bx	ip	@ indirect register sibling call
.L140:
	ldr	r2, [r3]
	lsls	r2, r2, #6
	bmi	.L143
.L139:
	pop	{r4, r5, r6, pc}
.L143:
	ldr	r4, .L158+4
	mov	r2, #33554432
	str	r2, [r3, #4]
	ldr	r3, [r4, #40]
	cmp	r3, #191
	b	.L157
.L159:
	.align	2
.L158:
	.word	1073872896
	.word	furi_hal_serial
	.size	furi_hal_serial_lpuart_dma_rx_isr, .-furi_hal_serial_lpuart_dma_rx_isr
	.section	.text.furi_hal_serial_usart_dma_rx_isr,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	furi_hal_serial_usart_dma_rx_isr, %function
furi_hal_serial_usart_dma_rx_isr:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	ldr	r3, .L175
	ldr	r0, [r3]
	ands	r0, r0, #4194304
	push	{r4, r5, r6, lr}
	beq	.L161
	mov	r2, #4194304
	str	r2, [r3, #4]
	ldr	r3, [r3, #112]
	ldr	r4, .L175+4
	uxth	r3, r3
	ldr	r2, [r4, #8]
	rsb	r3, r3, #256
	cmp	r3, r2
	str	r3, [r4, #4]
	bcc	.L162
	cmp	r2, #63
	bhi	.L160
.L162:
	ldr	r5, [r4, #24]
	cbz	r5, .L160
	ldr	r6, [r4, #16]
	movs	r0, #0
.L174:
	bl	furi_hal_serial_dma_bytes_available
	ldr	r3, [r4, #28]
	mov	r2, r0
	mov	ip, r5
	mov	r0, r6
	movs	r1, #1
	pop	{r4, r5, r6, lr}
	bx	ip	@ indirect register sibling call
.L161:
	ldr	r2, [r3]
	lsls	r2, r2, #10
	bmi	.L164
.L160:
	pop	{r4, r5, r6, pc}
.L164:
	ldr	r4, .L175+4
	mov	r2, #2097152
	str	r2, [r3, #4]
	ldr	r3, [r4, #8]
	cmp	r3, #191
	bhi	.L160
	ldr	r5, [r4, #24]
	cmp	r5, #0
	beq	.L160
	ldr	r6, [r4, #16]
	b	.L174
.L176:
	.align	2
.L175:
	.word	1073872896
	.word	furi_hal_serial
	.size	furi_hal_serial_usart_dma_rx_isr, .-furi_hal_serial_usart_dma_rx_isr
	.section	.text.furi_hal_serial_usart_deinit_dma_rx,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	furi_hal_serial_usart_deinit_dma_rx, %function
furi_hal_serial_usart_deinit_dma_rx:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, lr}
	ldr	r5, .L184
	ldr	r3, [r5]
	cbz	r3, .L177
	ldr	r2, .L184+4
	ldr	r3, [r2, #108]
	bic	r3, r3, #1
	str	r3, [r2, #108]
	sub	r2, r2, #53248
.L179:
	addw	r3, r2, #2056
	.syntax unified
	ldrex r3, [r3]
	.thumb
	.syntax unified
	bic	r3, r3, #64
	addw	r1, r2, #2056
	.syntax unified
	strex r4, r3, [r1]
	.thumb
	.syntax unified
	cmp	r4, #0
	bne	.L179
	ldr	r0, .L184+8
	bl	LL_USART_DisableIT_IDLE
	add	r0, r0, #51200
	movs	r1, #6
	ldr	r3, [r0, #108]
	bic	r3, r3, #2
	str	r3, [r0, #108]
	ldr	r3, [r0, #108]
	bic	r3, r3, #4
	str	r3, [r0, #108]
	mov	r3, #2097152
	str	r3, [r0, #4]
	mov	r3, #4194304
	str	r3, [r0, #4]
	bl	LL_DMA_DeInit
	mov	r2, r4
	mov	r1, r4
	movs	r0, #9
	bl	furi_hal_interrupt_set_isr
	ldr	r0, [r5]
	bl	free
	str	r4, [r5]
.L177:
	pop	{r3, r4, r5, pc}
.L185:
	.align	2
.L184:
	.word	furi_hal_serial
	.word	1073872896
	.word	1073821696
	.size	furi_hal_serial_usart_deinit_dma_rx, .-furi_hal_serial_usart_deinit_dma_rx
	.section	.text.furi_hal_serial_dma_configure,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	furi_hal_serial_dma_configure, %function
furi_hal_serial_dma_configure:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, r8, lr}
	ldr	r5, .L227
	ldrb	r4, [r0]	@ zero_extendqisi2
	mov	r6, r0
	mov	r7, r2
	mov	r8, r1
	cbz	r1, .L187
	add	r3, r5, r4, lsl #5
	movs	r2, #0
	strd	r0, r2, [r3, #16]
	strd	r1, r7, [r3, #24]
	cmp	r4, #0
	bne	.L223
	ldr	r6, [r5]
	cbz	r6, .L193
.L226:
	mov	ip, #2
	.syntax unified
	sukima826:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L187:
	cbnz	r4, .L190
	ldr	r0, .L227+4
	bl	LL_USART_DisableIT_RXNE_RXFNE
	mov	r2, r4
	movs	r0, #24
	bl	furi_hal_interrupt_set_isr
	bl	furi_hal_serial_usart_deinit_dma_rx
	ldrb	r3, [r6]	@ zero_extendqisi2
	add	r3, r5, r3, lsl #5
	strd	r6, r4, [r3, #16]
	str	r4, [r3, #24]
.L224:
	str	r7, [r3, #28]
.L186:
	pop	{r4, r5, r6, r7, r8, pc}
.L190:
	cmp	r4, #1
	bne	.L192
	ldr	r0, .L227+8
	bl	LL_LPUART_DisableIT_RXNE_RXFNE
	mov	r2, r1
	movs	r0, #25
	bl	furi_hal_interrupt_set_isr
	bl	furi_hal_serial_lpuart_deinit_dma_rx
	ldrb	r3, [r6]	@ zero_extendqisi2
	add	r3, r5, r3, lsl #5
	strd	r6, r8, [r3, #16]
	str	r8, [r3, #24]
	b	.L224
.L192:
	add	r4, r5, r4, lsl #5
	strd	r0, r1, [r4, #16]
	strd	r1, r2, [r4, #24]
	b	.L186
.L193:
	mov	r0, #256
	strd	r6, r6, [r5, #4]
	bl	malloc
	ldr	r4, .L227+12
	ldr	r3, .L227+16
	str	r0, [r5]
	str	r0, [r4, #120]
	str	r3, [r4, #116]
	ldr	r3, [r4, #108]
	ldr	r1, .L227+20
	bic	r3, r3, #32640
	bic	r3, r3, #112
	orr	r3, r3, #8320
	orr	r3, r3, #32
	str	r3, [r4, #108]
	ldr	r3, [r4, #112]
	lsrs	r3, r3, #16
	lsls	r3, r3, #16
	orr	r3, r3, #256
	str	r3, [r4, #112]
	ldr	r3, [r4, #2068]
	bic	r3, r3, #63
	orr	r3, r3, #14
	mov	r2, r6
	str	r3, [r4, #2068]
	movs	r0, #9
	bl	furi_hal_interrupt_set_isr
	ldr	r3, [r4]
	lsls	r6, r3, #9
	itt	mi
	movmi	r3, #4194304
	strmi	r3, [r4, #4]
	ldr	r3, [r4]
	lsls	r5, r3, #10
	itt	mi
	movmi	r3, #2097152
	strmi	r3, [r4, #4]
	ldr	r3, [r4]
	lsls	r0, r3, #8
	itt	mi
	movmi	r3, #8388608
	strmi	r3, [r4, #4]
	ldr	r3, .L227+12
	ldr	r2, [r3, #108]
	orr	r2, r2, #2
	str	r2, [r3, #108]
	ldr	r2, [r3, #108]
	orr	r2, r2, #4
	str	r2, [r3, #108]
	ldr	r2, [r3, #108]
	orr	r2, r2, #1
	str	r2, [r3, #108]
	ldr	r2, .L227+24
.L197:
	addw	r3, r2, #2056
	.syntax unified
	ldrex r3, [r3]
	.thumb
	.syntax unified
	orr	r3, r3, #64
	addw	r0, r2, #2056
	.syntax unified
	strex r1, r3, [r0]
	.thumb
	.syntax unified
	cmp	r1, #0
	bne	.L197
	ldr	r0, .L227+4
	bl	LL_USART_EnableIT_IDLE
	mov	r2, r1
	ldr	r1, .L227+28
	movs	r0, #24
.L225:
	pop	{r4, r5, r6, r7, r8, lr}
	b	furi_hal_interrupt_set_isr
.L223:
	cmp	r4, #1
	bne	.L186
	ldr	r6, [r5, #32]
	cmp	r6, #0
	bne	.L226
	mov	r0, #256
	strd	r6, r6, [r5, #36]
	bl	malloc
	ldr	r4, .L227+12
	ldr	r3, .L227+32
	str	r0, [r5, #32]
	str	r0, [r4, #140]
	str	r3, [r4, #136]
	ldr	r3, [r4, #128]
	ldr	r1, .L227+36
	bic	r3, r3, #32640
	bic	r3, r3, #112
	orr	r3, r3, #8320
	orr	r3, r3, #32
	str	r3, [r4, #128]
	ldr	r3, [r4, #132]
	lsrs	r3, r3, #16
	lsls	r3, r3, #16
	orr	r3, r3, #256
	str	r3, [r4, #132]
	ldr	r3, [r4, #2072]
	bic	r3, r3, #63
	orr	r3, r3, #16
	mov	r2, r6
	str	r3, [r4, #2072]
	movs	r0, #10
	bl	furi_hal_interrupt_set_isr
	ldr	r3, [r4]
	lsls	r1, r3, #5
	itt	mi
	movmi	r3, #67108864
	strmi	r3, [r4, #4]
	ldr	r3, [r4]
	lsls	r2, r3, #6
	itt	mi
	movmi	r3, #33554432
	strmi	r3, [r4, #4]
	ldr	r3, [r4]
	lsls	r3, r3, #4
	itt	mi
	movmi	r3, #134217728
	strmi	r3, [r4, #4]
	ldr	r3, .L227+12
	ldr	r2, [r3, #128]
	orr	r2, r2, #2
	str	r2, [r3, #128]
	ldr	r2, [r3, #128]
	orr	r2, r2, #4
	str	r2, [r3, #128]
	ldr	r2, [r3, #128]
	orr	r2, r2, #1
	str	r2, [r3, #128]
	ldr	r2, .L227+8
.L202:
	add	r3, r2, #8
	.syntax unified
	ldrex r3, [r3]
	.thumb
	.syntax unified
	orr	r3, r3, #64
	add	r0, r2, #8
	.syntax unified
	strex r1, r3, [r0]
	.thumb
	.syntax unified
	cmp	r1, #0
	bne	.L202
	ldr	r0, .L227+8
	bl	LL_USART_EnableIT_IDLE
	mov	r2, r1
	movs	r0, #25
	ldr	r1, .L227+40
	b	.L225
.L228:
	.align	2
.L227:
	.word	furi_hal_serial
	.word	1073821696
	.word	1073774592
	.word	1073872896
	.word	1073821732
	.word	furi_hal_serial_usart_dma_rx_isr
	.word	1073819648
	.word	furi_hal_serial_usart_irq_callback
	.word	1073774628
	.word	furi_hal_serial_lpuart_dma_rx_isr
	.word	furi_hal_serial_lpuart_irq_callback
	.size	furi_hal_serial_dma_configure, .-furi_hal_serial_dma_configure
	.section	.text.furi_hal_serial_async_rx_configure,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	furi_hal_serial_async_rx_configure, %function
furi_hal_serial_async_rx_configure:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, r8, lr}
	ldr	r4, .L244
	ldrb	r5, [r0]	@ zero_extendqisi2
	mov	r7, r0
	mov	r8, r2
	mov	r6, r1
	cbz	r1, .L230
	add	r4, r4, r5, lsl #5
	movs	r6, #0
	strd	r0, r1, [r4, #16]
	strd	r6, r2, [r4, #24]
	cmp	r5, #0
	bne	.L241
	bl	furi_hal_serial_usart_deinit_dma_rx
	mov	r2, r5
	ldr	r1, .L244+4
	movs	r0, #24
	bl	furi_hal_interrupt_set_isr
	ldr	r2, .L244+8
.L236:
	add	r3, r2, #2048
	.syntax unified
	ldrex r3, [r3]
	.thumb
	.syntax unified
	orr	r3, r3, #32
	add	r0, r2, #2048
	.syntax unified
	strex r1, r3, [r0]
	.thumb
	.syntax unified
	cmp	r1, #0
	bne	.L236
	b	.L229
.L230:
	cbnz	r5, .L233
	ldr	r0, .L244+12
	bl	LL_USART_DisableIT_RXNE_RXFNE
	mov	r2, r5
	movs	r0, #24
	bl	furi_hal_interrupt_set_isr
	bl	furi_hal_serial_usart_deinit_dma_rx
	ldrb	r3, [r7]	@ zero_extendqisi2
	add	r4, r4, r3, lsl #5
	strd	r7, r5, [r4, #16]
	str	r5, [r4, #24]
.L242:
	str	r8, [r4, #28]
.L229:
	pop	{r4, r5, r6, r7, r8, pc}
.L233:
	cmp	r5, #1
	bne	.L235
	ldr	r0, .L244+16
	bl	LL_LPUART_DisableIT_RXNE_RXFNE
	mov	r2, r1
	movs	r0, #25
	bl	furi_hal_interrupt_set_isr
	bl	furi_hal_serial_lpuart_deinit_dma_rx
	ldrb	r3, [r7]	@ zero_extendqisi2
	add	r4, r4, r3, lsl #5
.L243:
	strd	r7, r6, [r4, #16]
	str	r6, [r4, #24]
	b	.L242
.L235:
	add	r4, r4, r5, lsl #5
	b	.L243
.L241:
	cmp	r5, #1
	bne	.L229
	bl	furi_hal_serial_lpuart_deinit_dma_rx
	mov	r2, r6
	ldr	r1, .L244+20
	movs	r0, #25
	bl	furi_hal_interrupt_set_isr
	ldr	r2, .L244+16
.L238:
	.syntax unified
	ldrex r3, [r2]
	.thumb
	.syntax unified
	orr	r3, r3, #32
	.syntax unified
	strex r1, r3, [r2]
	.thumb
	.syntax unified
	cmp	r1, #0
	bne	.L238
	b	.L229
.L245:
	.align	2
.L244:
	.word	furi_hal_serial
	.word	furi_hal_serial_usart_irq_callback
	.word	1073819648
	.word	1073821696
	.word	1073774592
	.word	furi_hal_serial_lpuart_irq_callback
	.size	furi_hal_serial_async_rx_configure, .-furi_hal_serial_async_rx_configure
	.section	.text.furi_hal_serial_is_baud_rate_supported,"ax",%progbits
	.align	1
	.global	furi_hal_serial_is_baud_rate_supported
	.syntax unified
	.thumb
	.thumb_func
	.type	furi_hal_serial_is_baud_rate_supported, %function
furi_hal_serial_is_baud_rate_supported:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, lr}
	cbnz	r0, .L247
	mov	ip, #2
	.syntax unified
	sukima1189:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L247:
	ldr	r0, .L248
	sub	r1, r1, #9600
	cmp	r1, r0
	ite	hi
	movhi	r0, #0
	movls	r0, #1
	pop	{r3, pc}
.L249:
	.align	2
.L248:
	.word	3990400
	.size	furi_hal_serial_is_baud_rate_supported, .-furi_hal_serial_is_baud_rate_supported
	.global	__aeabi_uldivmod
	.global	__aeabi_ldivmod
	.section	.text.furi_hal_serial_set_br,"ax",%progbits
	.align	1
	.global	furi_hal_serial_set_br
	.syntax unified
	.thumb
	.thumb_func
	.type	furi_hal_serial_set_br, %function
furi_hal_serial_set_br:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, lr}
	mov	r5, r1
	mov	r6, r0
	cbnz	r0, .L251
	mov	ip, #2
	.syntax unified
	sukima1224:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L251:
	movs	r0, #3
	bl	LL_RCC_GetUSARTClockFreq
	ldrb	r3, [r6]	@ zero_extendqisi2
	udiv	r4, r0, r5
	cmp	r3, #0
	bne	.L252
	lsrs	r4, r4, #16
	beq	.L253
	cmp	r4, #1
	beq	.L253
	cmp	r4, #3
	bls	.L262
	cmp	r4, #5
	bls	.L263
	cmp	r4, #7
	bls	.L264
	cmp	r4, #9
	bls	.L265
	cmp	r4, #11
	bls	.L266
	cmp	r4, #15
	bls	.L267
	cmp	r4, #31
	bls	.L268
	cmp	r4, #63
	bls	.L269
	cmp	r4, #128
	ite	cc
	movcc	r4, #10
	movcs	r4, #11
.L253:
	ldr	r0, .L309
	bl	LL_USART_IsEnabled
	cbz	r0, .L250
	ldr	r6, .L309
.L258:
	ldr	r3, [r6, #28]
	lsls	r2, r3, #25
	bpl	.L258
	ldr	r3, [r6]
	bic	r3, r3, #1
	str	r3, [r6]
	movs	r0, #3
	bl	LL_RCC_GetUSARTClockFreq
	ldr	r3, [r6, #44]
	bic	r3, r3, #15
	orrs	r3, r3, r4
	str	r3, [r6, #44]
	cbz	r5, .L259
	ldr	r3, .L309+4
	ldr	r1, [r3, r4, lsl #2]
	udiv	r1, r0, r1
	add	r1, r1, r5, lsr #1
	udiv	r1, r1, r5
	uxth	r1, r1
	str	r1, [r6, #12]
.L259:
	ldr	r2, .L309
.L308:
	ldr	r3, [r2]
	orr	r3, r3, #1
	str	r3, [r2]
.L250:
	pop	{r4, r5, r6, pc}
.L252:
	cmp	r3, #1
	bne	.L250
	lsrs	r4, r4, #12
	beq	.L256
	cmp	r4, #1
	beq	.L256
	cmp	r4, #3
	bls	.L271
	cmp	r4, #5
	bls	.L272
	cmp	r4, #7
	bls	.L273
	cmp	r4, #9
	bls	.L274
	cmp	r4, #11
	bls	.L275
	cmp	r4, #15
	bls	.L276
	cmp	r4, #31
	bls	.L277
	cmp	r4, #63
	bls	.L278
	cmp	r4, #128
	ite	cc
	movcc	r4, #10
	movcs	r4, #11
.L256:
	ldr	r0, .L309+8
	bl	LL_LPUART_IsEnabled
	cmp	r0, #0
	beq	.L250
	ldr	r6, .L309+8
.L260:
	ldr	r3, [r6, #28]
	lsls	r3, r3, #25
	bpl	.L260
	ldr	r3, [r6]
	bic	r3, r3, #1
	str	r3, [r6]
	mov	r0, #3072
	bl	LL_RCC_GetLPUARTClockFreq
	ldr	r3, [r6, #44]
	bic	r3, r3, #15
	orrs	r3, r3, r4
	str	r3, [r6, #44]
	cbz	r5, .L261
	ldr	r3, .L309+12
	ldrh	r2, [r3, r4, lsl #1]
	movs	r3, #0
	mov	r1, r3
	bl	__aeabi_uldivmod
	lsls	r1, r1, #8
	orr	r1, r1, r0, lsr #24
	lsrs	r3, r5, #1
	lsls	r0, r0, #8
	adds	r0, r0, r3
	mov	r2, r5
	mov	r3, #0
	adc	r1, r1, #0
	bl	__aeabi_uldivmod
	ubfx	r0, r0, #0, #20
	str	r0, [r6, #12]
.L261:
	ldr	r2, .L309+8
	b	.L308
.L262:
	movs	r4, #2
	b	.L253
.L263:
	movs	r4, #3
	b	.L253
.L264:
	movs	r4, #4
	b	.L253
.L265:
	movs	r4, #5
	b	.L253
.L266:
	movs	r4, #6
	b	.L253
.L267:
	movs	r4, #7
	b	.L253
.L268:
	movs	r4, #8
	b	.L253
.L269:
	movs	r4, #9
	b	.L253
.L271:
	movs	r4, #2
	b	.L256
.L272:
	movs	r4, #3
	b	.L256
.L273:
	movs	r4, #4
	b	.L256
.L274:
	movs	r4, #5
	b	.L256
.L275:
	movs	r4, #6
	b	.L256
.L276:
	movs	r4, #7
	b	.L256
.L277:
	movs	r4, #8
	b	.L256
.L278:
	movs	r4, #9
	b	.L256
.L310:
	.align	2
.L309:
	.word	1073821696
	.word	USART_PRESCALER_TAB
	.word	1073774592
	.word	LPUART_PRESCALER_TAB
	.size	furi_hal_serial_set_br, .-furi_hal_serial_set_br
	.section	.text.furi_hal_serial_init,"ax",%progbits
	.align	1
	.global	furi_hal_serial_init
	.syntax unified
	.thumb
	.thumb_func
	.type	furi_hal_serial_init, %function
furi_hal_serial_init:
	@ args = 0, pretend = 0, frame = 32
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, lr}
	mov	r6, r1
	sub	sp, sp, #44
	mov	r5, r0
	cbnz	r0, .L312
	mov	ip, #2
	.syntax unified
	sukima1514:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L312:
	ldrb	r4, [r0]	@ zero_extendqisi2
	cmp	r4, #1
	bne	.L313
	movs	r0, #33
	bl	furi_hal_bus_enable
	mov	r2, #1476395008
	movs	r7, #8
	ldr	r3, [r2, #136]
	ldr	r0, .L328
	bic	r3, r3, #3072
	str	r3, [r2, #136]
	movs	r3, #3
	mov	r2, r4
	mov	r1, r3
	str	r7, [sp]
	bl	furi_hal_gpio_init_ex
	movs	r3, #3
	mov	r2, r4
	ldr	r4, .L328+4
	ldr	r0, .L328+8
	str	r7, [sp]
	mov	r1, r3
	bl	furi_hal_gpio_init_ex
	movs	r3, #0
	movs	r2, #12
	add	r1, sp, r7
	mov	r0, r4
	strd	r3, r6, [sp, #8]
	strd	r3, r3, [sp, #16]
	strd	r2, r3, [sp, #28]
	str	r3, [sp, #24]
	bl	LL_LPUART_Init
	ldr	r3, [r4]
	orr	r3, r3, #536870912
	str	r3, [r4]
	ldr	r3, [r4]
	orr	r3, r3, #1
	str	r3, [r4]
.L314:
	ldr	r3, [r4, #28]
	lsls	r0, r3, #10
	bpl	.L314
	ldr	r3, [r4, #28]
	lsls	r1, r3, #9
	bpl	.L314
	mov	r0, r5
	mov	r1, r6
	bl	furi_hal_serial_set_br
	ldr	r0, .L328+4
	bl	LL_LPUART_DisableIT_ERROR
.L327:
	ldrb	r2, [r5]	@ zero_extendqisi2
	ldr	r3, .L328+12
	add	r3, r3, r2, lsl #5
	movs	r2, #1
	strb	r2, [r3, #12]
.L311:
	add	sp, sp, #44
	@ sp needed
	pop	{r4, r5, r6, r7, pc}
.L313:
	cmp	r4, #0
	bne	.L311
	movs	r0, #38
	bl	furi_hal_bus_enable
	mov	r2, #1476395008
	movs	r7, #7
	ldr	r3, [r2, #136]
	ldr	r0, .L328+16
	bic	r3, r3, #3
	str	r3, [r2, #136]
	movs	r3, #3
	mov	r1, r3
	movs	r2, #1
	str	r7, [sp]
	bl	furi_hal_gpio_init_ex
	movs	r3, #3
	mov	r1, r3
	ldr	r0, .L328+20
	str	r7, [sp]
	movs	r2, #1
	bl	furi_hal_gpio_init_ex
	movs	r3, #12
	strd	r3, r4, [sp, #28]
	strd	r4, r6, [sp, #8]
	strd	r4, r4, [sp, #16]
	str	r4, [sp, #24]
	str	r4, [sp, #36]
	ldr	r4, .L328+24
	add	r1, sp, #8
	mov	r0, r4
	bl	LL_USART_Init
	ldr	r3, [r4]
	orr	r3, r3, #536870912
	str	r3, [r4]
	ldr	r3, [r4, #4]
	bic	r3, r3, #18432
	str	r3, [r4, #4]
	ldr	r3, [r4, #8]
	bic	r3, r3, #42
	str	r3, [r4, #8]
	ldr	r3, [r4]
	orr	r3, r3, #1
	str	r3, [r4]
.L317:
	ldr	r3, [r4, #28]
	lsls	r2, r3, #10
	bpl	.L317
	ldr	r3, [r4, #28]
	lsls	r3, r3, #9
	bpl	.L317
	mov	r0, r5
	mov	r1, r6
	bl	furi_hal_serial_set_br
	ldr	r0, .L328+24
	bl	LL_USART_DisableIT_ERROR
	b	.L327
.L329:
	.align	2
.L328:
	.word	gpio_ext_pc0
	.word	1073774592
	.word	gpio_ext_pc1
	.word	furi_hal_serial
	.word	gpio_usart_tx
	.word	gpio_usart_rx
	.word	1073821696
	.size	furi_hal_serial_init, .-furi_hal_serial_init
	.section	.text.furi_hal_serial_configure_framing,"ax",%progbits
	.align	1
	.global	furi_hal_serial_configure_framing
	.syntax unified
	.thumb
	.thumb_func
	.type	furi_hal_serial_configure_framing, %function
furi_hal_serial_configure_framing:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, lr}
	cbnz	r0, .L331
.L358:
	mov	ip, #2
	.syntax unified
	sukima1681:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L331:
	cmp	r1, #3
	bne	.L332
	cmp	r2, #0
	bne	.L358
.L333:
	ldrb	r0, [r0]	@ zero_extendqisi2
	cmp	r0, #0
	bne	.L336
	ldr	r0, .L359
	bl	LL_USART_IsEnabled
	cbz	r0, .L330
	ldr	r0, .L359
.L337:
	ldr	r4, [r0, #28]
	lsls	r5, r4, #25
	bpl	.L337
.L356:
	ldr	r4, [r0]
	ldr	r5, .L359+4
	bic	r4, r4, #1
	str	r4, [r0]
	ldr	r4, [r0]
	ldr	r1, [r5, r1, lsl #2]
	bic	r4, r4, #268439552
	orrs	r1, r1, r4
	str	r1, [r0]
	ldr	r4, .L359+8
	ldr	r1, [r0]
	ldr	r2, [r4, r2, lsl #2]
	bic	r1, r1, #1536
	orrs	r2, r2, r1
	str	r2, [r0]
	ldr	r1, .L359+12
	ldr	r2, [r0, #4]
	ldr	r3, [r1, r3, lsl #2]
	bic	r2, r2, #12288
	orrs	r3, r3, r2
	str	r3, [r0, #4]
	ldr	r3, [r0]
	orr	r3, r3, #1
	str	r3, [r0]
.L330:
	pop	{r3, r4, r5, pc}
.L332:
	cbnz	r1, .L334
	cmp	r2, #0
	beq	.L358
.L335:
	adds	r1, r1, #1
	uxtb	r1, r1
	b	.L333
.L334:
	cmp	r2, #0
	bne	.L335
	b	.L333
.L336:
	cmp	r0, #1
	bne	.L330
	and	r0, r3, #253
	cmp	r0, #1
	bne	.L358
	ldr	r0, .L359+16
	bl	LL_LPUART_IsEnabled
	cmp	r0, #0
	beq	.L330
	ldr	r0, .L359+16
.L341:
	ldr	r4, [r0, #28]
	lsls	r4, r4, #25
	bpl	.L341
	b	.L356
.L360:
	.align	2
.L359:
	.word	1073821696
	.word	serial_data_bits_lut
	.word	serial_parity_lut
	.word	serial_stop_bits_lut
	.word	1073774592
	.size	furi_hal_serial_configure_framing, .-furi_hal_serial_configure_framing
	.section	.text.furi_hal_serial_deinit,"ax",%progbits
	.align	1
	.global	furi_hal_serial_deinit
	.syntax unified
	.thumb
	.thumb_func
	.type	furi_hal_serial_deinit, %function
furi_hal_serial_deinit:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	mov	r4, r0
	cbnz	r0, .L362
	mov	ip, #2
.L383:
	.syntax unified
	sukima1810:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L362:
	movs	r2, #0
	mov	r1, r2
	bl	furi_hal_serial_async_rx_configure
	ldrb	r3, [r4]	@ zero_extendqisi2
	cbnz	r3, .L363
	movs	r0, #38
	bl	furi_hal_bus_is_enabled
	cbz	r0, .L364
	movs	r0, #38
	bl	furi_hal_bus_disable
.L364:
	ldr	r3, .L384
	mov	r0, r3
	bl	LL_USART_IsEnabled
	cbz	r0, .L365
	ldr	r2, [r3]
	bic	r2, r2, #1
	str	r2, [r3]
.L365:
	bl	furi_hal_serial_usart_deinit_dma_rx
	movs	r3, #0
	mov	r2, r3
	ldr	r0, .L384+4
	movs	r1, #5
	bl	furi_hal_gpio_init
	movs	r3, #0
	ldr	r0, .L384+8
	mov	r2, r3
	movs	r1, #5
.L382:
	bl	furi_hal_gpio_init
	ldrb	r2, [r4]	@ zero_extendqisi2
	ldr	r3, .L384+12
	add	r3, r3, r2, lsl #5
	movs	r2, #0
	strb	r2, [r3, #12]
	pop	{r4, pc}
.L363:
	cmp	r3, #1
	bne	.L367
	movs	r0, #33
	bl	furi_hal_bus_is_enabled
	cbz	r0, .L368
	movs	r0, #33
	bl	furi_hal_bus_disable
.L368:
	ldr	r3, .L384+16
	mov	r0, r3
	bl	LL_LPUART_IsEnabled
	cbz	r0, .L369
	ldr	r2, [r3]
	bic	r2, r2, #1
	str	r2, [r3]
.L369:
	bl	furi_hal_serial_lpuart_deinit_dma_rx
	movs	r3, #0
	mov	r2, r3
	ldr	r0, .L384+20
	movs	r1, #5
	bl	furi_hal_gpio_init
	movs	r3, #0
	ldr	r0, .L384+24
	mov	r2, r3
	movs	r1, #5
	b	.L382
.L367:
	mov	ip, #0
	b	.L383
.L385:
	.align	2
.L384:
	.word	1073821696
	.word	gpio_usart_tx
	.word	gpio_usart_rx
	.word	furi_hal_serial
	.word	1073774592
	.word	gpio_ext_pc0
	.word	gpio_ext_pc1
	.size	furi_hal_serial_deinit, .-furi_hal_serial_deinit
	.section	.text.furi_hal_serial_suspend,"ax",%progbits
	.align	1
	.global	furi_hal_serial_suspend
	.syntax unified
	.thumb
	.thumb_func
	.type	furi_hal_serial_suspend, %function
furi_hal_serial_suspend:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, lr}
	cbnz	r0, .L387
	mov	ip, #2
	.syntax unified
	sukima1932:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L387:
	ldrb	r2, [r0]	@ zero_extendqisi2
	cmp	r2, #1
	bne	.L388
	ldr	r3, .L398
	mov	r0, r3
	bl	LL_LPUART_IsEnabled
.L397:
	cbz	r0, .L390
	ldr	r1, [r3]
	bic	r1, r1, #1
	str	r1, [r3]
.L390:
	ldr	r3, .L398+4
	add	r3, r3, r2, lsl #5
	movs	r2, #0
	strb	r2, [r3, #12]
	pop	{r3, pc}
.L388:
	cmp	r2, #0
	bne	.L390
	ldr	r3, .L398+8
	mov	r0, r3
	bl	LL_USART_IsEnabled
	b	.L397
.L399:
	.align	2
.L398:
	.word	1073774592
	.word	furi_hal_serial
	.word	1073821696
	.size	furi_hal_serial_suspend, .-furi_hal_serial_suspend
	.section	.text.furi_hal_serial_resume,"ax",%progbits
	.align	1
	.global	furi_hal_serial_resume
	.syntax unified
	.thumb
	.thumb_func
	.type	furi_hal_serial_resume, %function
furi_hal_serial_resume:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, lr}
	cbnz	r0, .L401
	mov	ip, #2
	.syntax unified
	sukima1991:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L401:
	ldrb	r2, [r0]	@ zero_extendqisi2
	ldr	r3, .L406
	add	r1, r3, r2, lsl #5
	lsls	r0, r2, #5
	ldrb	r1, [r1, #12]	@ zero_extendqisi2
	cbnz	r1, .L400
	cmp	r2, #1
	bne	.L403
	ldr	r1, .L406+4
.L405:
	ldr	r2, [r1]
	orr	r2, r2, #1
	str	r2, [r1]
.L404:
	add	r3, r3, r0
	movs	r2, #1
	strb	r2, [r3, #12]
.L400:
	pop	{r3, pc}
.L403:
	cmp	r2, #0
	bne	.L404
	ldr	r1, .L406+8
	b	.L405
.L407:
	.align	2
.L406:
	.word	furi_hal_serial
	.word	1073774592
	.word	1073821696
	.size	furi_hal_serial_resume, .-furi_hal_serial_resume
	.section	.text.furi_hal_serial_tx,"ax",%progbits
	.align	1
	.global	furi_hal_serial_tx
	.syntax unified
	.thumb
	.thumb_func
	.type	furi_hal_serial_tx, %function
furi_hal_serial_tx:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, lr}
	cbnz	r0, .L409
	mov	ip, #2
	.syntax unified
	sukima2049:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L409:
	ldrb	r3, [r0]	@ zero_extendqisi2
	cbnz	r3, .L410
	ldr	r0, .L428
	bl	LL_USART_IsEnabled
	cbz	r0, .L408
	ldr	r3, .L428
	add	r2, r2, r1
.L412:
	cmp	r1, r2
	bne	.L413
.L408:
	pop	{r3, pc}
.L413:
	ldr	r0, [r3, #28]
	lsls	r0, r0, #24
	bpl	.L413
	ldrb	r0, [r1], #1	@ zero_extendqisi2
	str	r0, [r3, #40]
	b	.L412
.L410:
	cmp	r3, #1
	bne	.L408
	ldr	r0, .L428+4
	bl	LL_LPUART_IsEnabled
	cmp	r0, #0
	beq	.L408
	ldr	r3, .L428+4
	add	r2, r2, r1
.L414:
	cmp	r1, r2
	beq	.L408
.L415:
	ldr	r0, [r3, #28]
	lsls	r0, r0, #24
	bpl	.L415
	ldrb	r0, [r1], #1	@ zero_extendqisi2
	str	r0, [r3, #40]
	b	.L414
.L429:
	.align	2
.L428:
	.word	1073821696
	.word	1073774592
	.size	furi_hal_serial_tx, .-furi_hal_serial_tx
	.section	.text.furi_hal_serial_tx_wait_complete,"ax",%progbits
	.align	1
	.global	furi_hal_serial_tx_wait_complete
	.syntax unified
	.thumb
	.thumb_func
	.type	furi_hal_serial_tx_wait_complete, %function
furi_hal_serial_tx_wait_complete:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, lr}
	cbnz	r0, .L431
	mov	ip, #2
	.syntax unified
	sukima2131:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L431:
	ldrb	r3, [r0]	@ zero_extendqisi2
	cbnz	r3, .L432
	ldr	r0, .L444
	bl	LL_USART_IsEnabled
	cbz	r0, .L430
	ldr	r3, .L444
.L434:
	ldr	r2, [r3, #28]
	lsls	r2, r2, #25
	bpl	.L434
.L430:
	pop	{r3, pc}
.L432:
	cmp	r3, #1
	bne	.L430
	ldr	r0, .L444+4
	bl	LL_LPUART_IsEnabled
	cmp	r0, #0
	beq	.L430
	ldr	r2, .L444+4
.L435:
	ldr	r3, [r2, #28]
	lsls	r3, r3, #25
	bpl	.L435
	b	.L430
.L445:
	.align	2
.L444:
	.word	1073821696
	.word	1073774592
	.size	furi_hal_serial_tx_wait_complete, .-furi_hal_serial_tx_wait_complete
	.section	.text.furi_hal_serial_async_rx_start,"ax",%progbits
	.align	1
	.global	furi_hal_serial_async_rx_start
	.syntax unified
	.thumb
	.thumb_func
	.type	furi_hal_serial_async_rx_start, %function
furi_hal_serial_async_rx_start:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, lr}
	mov	r5, r1
	mov	r6, r2
	mov	r1, r3
	mov	r4, r0
	cbnz	r0, .L447
.L451:
	mov	ip, #2
	.syntax unified
	sukima2201:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L447:
	cmp	r5, #0
	beq	.L451
	ldrb	r0, [r0]	@ zero_extendqisi2
	bl	furi_hal_serial_event_init.isra.0
	mov	r2, r6
	mov	r1, r5
	mov	r0, r4
	bl	furi_hal_serial_async_rx_configure
	ldr	r3, .L452
	ldr	r2, [r3, #20]
	ldr	r3, [r3, #52]
	cmp	r2, r3
	beq	.L451
	pop	{r4, r5, r6, pc}
.L453:
	.align	2
.L452:
	.word	furi_hal_serial
	.size	furi_hal_serial_async_rx_start, .-furi_hal_serial_async_rx_start
	.section	.text.furi_hal_serial_async_rx_stop,"ax",%progbits
	.align	1
	.global	furi_hal_serial_async_rx_stop
	.syntax unified
	.thumb
	.thumb_func
	.type	furi_hal_serial_async_rx_stop, %function
furi_hal_serial_async_rx_stop:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	mov	r4, r0
	cbnz	r0, .L455
	mov	ip, #2
	.syntax unified
	sukima2242:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L455:
	ldrb	r0, [r0]	@ zero_extendqisi2
	bl	furi_hal_serial_event_deinit.isra.0
	movs	r2, #0
	mov	r0, r4
	mov	r1, r2
	pop	{r4, lr}
	b	furi_hal_serial_async_rx_configure
	.size	furi_hal_serial_async_rx_stop, .-furi_hal_serial_async_rx_stop
	.section	.text.furi_hal_serial_async_rx_available,"ax",%progbits
	.align	1
	.global	furi_hal_serial_async_rx_available
	.syntax unified
	.thumb
	.thumb_func
	.type	furi_hal_serial_async_rx_available, %function
furi_hal_serial_async_rx_available:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, lr}
	.syntax unified
	MRS r3, ipsr
	.thumb
	.syntax unified
	cbnz	r3, .L457
.L462:
	mov	ip, #2
	.syntax unified
	sukima2269:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L457:
	ldrb	r3, [r0]	@ zero_extendqisi2
	cmp	r3, #1
	bhi	.L462
	cbnz	r3, .L459
	ldr	r3, .L463
.L461:
	ldr	r0, [r3, #28]
	ubfx	r0, r0, #5, #1
	pop	{r3, pc}
.L459:
	ldr	r3, .L463+4
	b	.L461
.L464:
	.align	2
.L463:
	.word	1073821696
	.word	1073774592
	.size	furi_hal_serial_async_rx_available, .-furi_hal_serial_async_rx_available
	.section	.text.furi_hal_serial_async_rx,"ax",%progbits
	.align	1
	.global	furi_hal_serial_async_rx
	.syntax unified
	.thumb
	.thumb_func
	.type	furi_hal_serial_async_rx, %function
furi_hal_serial_async_rx:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, lr}
	.syntax unified
	MRS r3, ipsr
	.thumb
	.syntax unified
	cbnz	r3, .L466
.L471:
	mov	ip, #2
	.syntax unified
	sukima2316:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L466:
	ldrb	r3, [r0]	@ zero_extendqisi2
	cmp	r3, #1
	bhi	.L471
	cbnz	r3, .L468
	ldr	r3, .L472
.L470:
	ldr	r0, [r3, #36]
	uxtb	r0, r0
	pop	{r3, pc}
.L468:
	ldr	r3, .L472+4
	b	.L470
.L473:
	.align	2
.L472:
	.word	1073821696
	.word	1073774592
	.size	furi_hal_serial_async_rx, .-furi_hal_serial_async_rx
	.section	.text.furi_hal_serial_dma_rx,"ax",%progbits
	.align	1
	.global	furi_hal_serial_dma_rx
	.syntax unified
	.thumb
	.thumb_func
	.type	furi_hal_serial_dma_rx, %function
furi_hal_serial_dma_rx:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, r6, r7, lr}
	mov	r5, r0
	mov	r4, r1
	mov	r7, r2
	.syntax unified
	MRS r3, ipsr
	.thumb
	.syntax unified
	cbnz	r3, .L475
.L480:
	mov	ip, #2
	.syntax unified
	sukima2364:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L475:
	ldrb	r0, [r0]	@ zero_extendqisi2
	ldr	r6, .L481
	lsls	r3, r0, #5
	ldr	r3, [r6, r3]
	cmp	r3, #0
	beq	.L480
	bl	furi_hal_serial_dma_bytes_available
	cmp	r0, r7
	it	cs
	movcs	r0, r7
	mov	r1, r4
	adds	r2, r4, r0
.L477:
	cmp	r1, r2
	bne	.L479
	pop	{r3, r4, r5, r6, r7, pc}
.L479:
	ldrb	r4, [r5]	@ zero_extendqisi2
	lsls	r7, r4, #5
	add	r4, r6, r4, lsl #5
	ldr	r7, [r6, r7]
	ldr	r3, [r4, #8]
	ldrb	r7, [r7, r3]	@ zero_extendqisi2
	strb	r7, [r1], #1
	adds	r3, r3, #1
	cmp	r3, #256
	it	cs
	movcs	r3, #0
	str	r3, [r4, #8]
	b	.L477
.L482:
	.align	2
.L481:
	.word	furi_hal_serial
	.size	furi_hal_serial_dma_rx, .-furi_hal_serial_dma_rx
	.section	.text.furi_hal_serial_dma_rx_start,"ax",%progbits
	.align	1
	.global	furi_hal_serial_dma_rx_start
	.syntax unified
	.thumb
	.thumb_func
	.type	furi_hal_serial_dma_rx_start, %function
furi_hal_serial_dma_rx_start:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, lr}
	mov	r5, r1
	mov	r6, r2
	mov	r1, r3
	mov	r4, r0
	cbnz	r0, .L484
.L488:
	mov	ip, #2
	.syntax unified
	sukima2427:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L484:
	cmp	r5, #0
	beq	.L488
	ldrb	r0, [r0]	@ zero_extendqisi2
	bl	furi_hal_serial_event_init.isra.0
	mov	r2, r6
	mov	r1, r5
	mov	r0, r4
	bl	furi_hal_serial_dma_configure
	ldr	r3, .L489
	ldr	r2, [r3, #24]
	ldr	r3, [r3, #56]
	cmp	r2, r3
	beq	.L488
	pop	{r4, r5, r6, pc}
.L490:
	.align	2
.L489:
	.word	furi_hal_serial
	.size	furi_hal_serial_dma_rx_start, .-furi_hal_serial_dma_rx_start
	.section	.text.furi_hal_serial_dma_rx_stop,"ax",%progbits
	.align	1
	.global	furi_hal_serial_dma_rx_stop
	.syntax unified
	.thumb
	.thumb_func
	.type	furi_hal_serial_dma_rx_stop, %function
furi_hal_serial_dma_rx_stop:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	mov	r4, r0
	cbnz	r0, .L492
	mov	ip, #2
	.syntax unified
	sukima2468:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L492:
	ldrb	r0, [r0]	@ zero_extendqisi2
	bl	furi_hal_serial_event_deinit.isra.0
	movs	r2, #0
	mov	r0, r4
	mov	r1, r2
	pop	{r4, lr}
	b	furi_hal_serial_dma_configure
	.size	furi_hal_serial_dma_rx_stop, .-furi_hal_serial_dma_rx_stop
	.section	.text.furi_hal_serial_enable_direction,"ax",%progbits
	.align	1
	.global	furi_hal_serial_enable_direction
	.syntax unified
	.thumb
	.thumb_func
	.type	furi_hal_serial_enable_direction, %function
furi_hal_serial_enable_direction:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r4, r5, r6, lr}
	mov	r4, r1
	mov	r5, r0
	cbnz	r0, .L494
.L498:
	mov	ip, #2
	.syntax unified
	sukima2496:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L494:
	ldrb	r3, [r0]	@ zero_extendqisi2
	cmp	r3, #1
	bhi	.L498
	cmp	r1, #1
	bhi	.L498
	lsls	r2, r3, #5
	add	r3, r1, r3, lsl #3
	ldr	r6, .L499
	adds	r3, r3, #4
	ldr	r0, [r6, r2]
	ldr	r3, [r6, r3, lsl #2]
	blx	r3
	ldrb	r3, [r5]	@ zero_extendqisi2
	add	r4, r4, r3, lsl #3
	add	r3, r6, r3, lsl #5
	adds	r4, r4, #2
	ldrb	r3, [r3, #4]	@ zero_extendqisi2
	str	r3, [sp]
	movs	r3, #3
	ldr	r0, [r6, r4, lsl #2]
	movs	r2, #1
	mov	r1, r3
	bl	furi_hal_gpio_init_ex
	add	sp, sp, #8
	@ sp needed
	pop	{r4, r5, r6, pc}
.L500:
	.align	2
.L499:
	.word	furi_hal_serial_config
	.size	furi_hal_serial_enable_direction, .-furi_hal_serial_enable_direction
	.section	.text.furi_hal_serial_disable_direction,"ax",%progbits
	.align	1
	.global	furi_hal_serial_disable_direction
	.syntax unified
	.thumb
	.thumb_func
	.type	furi_hal_serial_disable_direction, %function
furi_hal_serial_disable_direction:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, lr}
	mov	r4, r1
	mov	r5, r0
	cbnz	r0, .L502
.L506:
	mov	ip, #2
	.syntax unified
	sukima2554:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L502:
	ldrb	r3, [r0]	@ zero_extendqisi2
	cmp	r3, #1
	bhi	.L506
	cmp	r1, #1
	bhi	.L506
	lsls	r2, r3, #5
	add	r3, r1, r3, lsl #3
	ldr	r6, .L507
	adds	r3, r3, #6
	ldr	r0, [r6, r2]
	ldr	r3, [r6, r3, lsl #2]
	blx	r3
	ldrb	r3, [r5]	@ zero_extendqisi2
	add	r4, r4, r3, lsl #3
	adds	r4, r4, #2
	movs	r3, #0
	ldr	r0, [r6, r4, lsl #2]
	mov	r2, r3
	pop	{r4, r5, r6, lr}
	movs	r1, #5
	b	furi_hal_gpio_init
.L508:
	.align	2
.L507:
	.word	furi_hal_serial_config
	.size	furi_hal_serial_disable_direction, .-furi_hal_serial_disable_direction
	.section	.text.furi_hal_serial_get_gpio_pin,"ax",%progbits
	.align	1
	.global	furi_hal_serial_get_gpio_pin
	.syntax unified
	.thumb
	.thumb_func
	.type	furi_hal_serial_get_gpio_pin, %function
furi_hal_serial_get_gpio_pin:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, lr}
	cbnz	r0, .L510
.L514:
	mov	ip, #2
	.syntax unified
	sukima2603:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L510:
	ldrb	r3, [r0]	@ zero_extendqisi2
	cmp	r3, #1
	bhi	.L514
	cmp	r1, #1
	bhi	.L514
	add	r1, r1, r3, lsl #3
	adds	r1, r1, #2
	ldr	r3, .L515
	ldr	r0, [r3, r1, lsl #2]
	pop	{r3, pc}
.L516:
	.align	2
.L515:
	.word	furi_hal_serial_config
	.size	furi_hal_serial_get_gpio_pin, .-furi_hal_serial_get_gpio_pin
	.section	.rodata.serial_stop_bits_lut,"a"
	.align	2
	.type	serial_stop_bits_lut, %object
	.size	serial_stop_bits_lut, 16
serial_stop_bits_lut:
	.word	4096
	.word	0
	.word	12288
	.word	8192
	.section	.rodata.serial_parity_lut,"a"
	.align	2
	.type	serial_parity_lut, %object
	.size	serial_parity_lut, 12
serial_parity_lut:
	.word	0
	.word	1024
	.word	1536
	.section	.rodata.serial_data_bits_lut,"a"
	.align	2
	.type	serial_data_bits_lut, %object
	.size	serial_data_bits_lut, 16
serial_data_bits_lut:
	.space	4
	.word	268435456
	.word	0
	.word	4096
	.section	.bss.furi_hal_serial,"aw",%nobits
	.align	2
	.type	furi_hal_serial, %object
	.size	furi_hal_serial, 64
furi_hal_serial:
	.space	64
	.section	.rodata.furi_hal_serial_config,"a"
	.align	2
	.type	furi_hal_serial_config, %object
	.size	furi_hal_serial_config, 64
furi_hal_serial_config:
	.word	1073821696
	.byte	7
	.space	3
	.word	gpio_usart_tx
	.word	gpio_usart_rx
	.word	LL_USART_EnableDirectionTx
	.word	LL_USART_EnableDirectionRx
	.word	LL_USART_DisableDirectionTx
	.word	LL_USART_DisableDirectionRx
	.word	1073774592
	.byte	8
	.space	3
	.word	gpio_ext_pc1
	.word	gpio_ext_pc0
	.word	LL_LPUART_EnableDirectionTx
	.word	LL_LPUART_EnableDirectionRx
	.word	LL_LPUART_DisableDirectionTx
	.word	LL_LPUART_DisableDirectionRx
	.section	.rodata.USART_PRESCALER_TAB,"a"
	.align	2
	.type	USART_PRESCALER_TAB, %object
	.size	USART_PRESCALER_TAB, 48
USART_PRESCALER_TAB:
	.word	1
	.word	2
	.word	4
	.word	6
	.word	8
	.word	10
	.word	12
	.word	16
	.word	32
	.word	64
	.word	128
	.word	256
	.section	.rodata.LPUART_PRESCALER_TAB,"a"
	.align	1
	.type	LPUART_PRESCALER_TAB, %object
	.size	LPUART_PRESCALER_TAB, 24
LPUART_PRESCALER_TAB:
	.short	1
	.short	2
	.short	4
	.short	6
	.short	8
	.short	10
	.short	12
	.short	16
	.short	32
	.short	64
	.short	128
	.short	256
