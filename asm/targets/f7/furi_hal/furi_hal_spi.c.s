@ Main firmware build of targets/f7/furi_hal/furi_hal_spi.c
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
	.file	"furi_hal_spi.c"
	.text
	.section	.text.spi_dma_channel_init,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	spi_dma_channel_init, %function
spi_dma_channel_init:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	ldr	r4, [r0]
	bic	r4, r4, #32640
	bic	r4, r4, #112
	orrs	r4, r4, r1
	orr	r4, r4, #4096
	adds	r3, r3, #12
	str	r4, [r0]
	str	r2, [r0, #12]
	str	r3, [r0, #8]
	pop	{r4, pc}
	.size	spi_dma_channel_init, .-spi_dma_channel_init
	.section	.text.spi_dma_channel_deinit,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	spi_dma_channel_deinit, %function
spi_dma_channel_deinit:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	movs	r3, #0
	str	r3, [r0]
	str	r3, [r0, #4]
	str	r3, [r0, #8]
	str	r3, [r0, #12]
	ldr	r3, [r1]
	bic	r3, r3, #63
	str	r3, [r1]
	bx	lr
	.size	spi_dma_channel_deinit, .-spi_dma_channel_deinit
	.section	.text.spi_dma_isr,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	spi_dma_isr, %function
spi_dma_isr:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	ldr	r4, .L25
	ldr	r3, [r4]
	lsls	r0, r3, #10
	bpl	.L4
	ldr	r3, [r4, #108]
	lsls	r1, r3, #30
	bpl	.L4
	mov	r3, #2097152
	str	r3, [r4, #4]
	ldr	r3, .L25+4
	ldr	r0, [r3]
	bl	furi_semaphore_release
	cbz	r0, .L4
.L24:
	mov	ip, #2
	.syntax unified
	sukima65:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L4:
	ldr	r3, [r4]
	lsls	r2, r3, #6
	bpl	.L3
	ldr	r3, [r4, #128]
	lsls	r3, r3, #30
	bpl	.L3
	mov	r3, #33554432
	str	r3, [r4, #4]
	ldr	r3, .L25+4
	ldr	r0, [r3]
	bl	furi_semaphore_release
	cmp	r0, #0
	bne	.L24
.L3:
	pop	{r4, pc}
.L26:
	.align	2
.L25:
	.word	1073873920
	.word	spi_dma_completed
	.size	spi_dma_isr, .-spi_dma_isr
	.section	.text.furi_hal_spi_bus_end_txrx.constprop.0.isra.0,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	furi_hal_spi_bus_end_txrx.constprop.0.isra.0, %function
furi_hal_spi_bus_end_txrx.constprop.0.isra.0:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	ldr	r3, [r0]
.L28:
	ldr	r2, [r3, #8]
	tst	r2, #6144
	bne	.L28
.L29:
	ldr	r2, [r3, #8]
	lsls	r2, r2, #24
	bmi	.L29
.L30:
	ldr	r2, [r3, #8]
	tst	r2, #1536
	bne	.L31
	bx	lr
.L31:
	ldrb	r2, [r3, #12]	@ zero_extendqisi2
	b	.L30
	.size	furi_hal_spi_bus_end_txrx.constprop.0.isra.0, .-furi_hal_spi_bus_end_txrx.constprop.0.isra.0
	.section	.text.furi_hal_spi_dma_init,"ax",%progbits
	.align	1
	.global	furi_hal_spi_dma_init
	.syntax unified
	.thumb
	.thumb_func
	.type	furi_hal_spi_dma_init, %function
furi_hal_spi_dma_init:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	movs	r1, #1
	push	{r3, lr}
	mov	r0, r1
	bl	furi_semaphore_alloc
	ldr	r3, .L35
	movs	r1, #0
	str	r0, [r3]
	movs	r0, #1
	bl	furi_semaphore_alloc
	ldr	r3, .L35+4
	str	r0, [r3]
	pop	{r3, pc}
.L36:
	.align	2
.L35:
	.word	spi_dma_lock
	.word	spi_dma_completed
	.size	furi_hal_spi_dma_init, .-furi_hal_spi_dma_init
	.section	.text.furi_hal_spi_bus_init,"ax",%progbits
	.align	1
	.global	furi_hal_spi_bus_init
	.syntax unified
	.thumb
	.thumb_func
	.type	furi_hal_spi_bus_init, %function
furi_hal_spi_bus_init:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	cbnz	r0, .L38
	mov	ip, #2
	.syntax unified
	sukima172:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L38:
	pop	{r4, lr}
	ldr	r3, [r0, #4]
	movs	r1, #0
	bx	r3	@ indirect register sibling call
	.size	furi_hal_spi_bus_init, .-furi_hal_spi_bus_init
	.section	.text.furi_hal_spi_bus_deinit,"ax",%progbits
	.align	1
	.global	furi_hal_spi_bus_deinit
	.syntax unified
	.thumb
	.thumb_func
	.type	furi_hal_spi_bus_deinit, %function
furi_hal_spi_bus_deinit:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	cbnz	r0, .L40
	mov	ip, #2
	.syntax unified
	sukima193:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L40:
	pop	{r4, lr}
	ldr	r3, [r0, #4]
	movs	r1, #1
	bx	r3	@ indirect register sibling call
	.size	furi_hal_spi_bus_deinit, .-furi_hal_spi_bus_deinit
	.section	.text.furi_hal_spi_bus_handle_init,"ax",%progbits
	.align	1
	.global	furi_hal_spi_bus_handle_init
	.syntax unified
	.thumb
	.thumb_func
	.type	furi_hal_spi_bus_handle_init, %function
furi_hal_spi_bus_handle_init:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	cbnz	r0, .L42
	mov	ip, #2
	.syntax unified
	sukima214:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L42:
	pop	{r4, lr}
	ldr	r3, [r0, #4]
	movs	r1, #0
	bx	r3	@ indirect register sibling call
	.size	furi_hal_spi_bus_handle_init, .-furi_hal_spi_bus_handle_init
	.section	.text.furi_hal_spi_bus_handle_deinit,"ax",%progbits
	.align	1
	.global	furi_hal_spi_bus_handle_deinit
	.syntax unified
	.thumb
	.thumb_func
	.type	furi_hal_spi_bus_handle_deinit, %function
furi_hal_spi_bus_handle_deinit:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	cbnz	r0, .L44
	mov	ip, #2
	.syntax unified
	sukima235:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L44:
	pop	{r4, lr}
	ldr	r3, [r0, #4]
	movs	r1, #1
	bx	r3	@ indirect register sibling call
	.size	furi_hal_spi_bus_handle_deinit, .-furi_hal_spi_bus_handle_deinit
	.section	.text.furi_hal_spi_acquire,"ax",%progbits
	.align	1
	.global	furi_hal_spi_acquire
	.syntax unified
	.thumb
	.thumb_func
	.type	furi_hal_spi_acquire, %function
furi_hal_spi_acquire:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	mov	r4, r0
	cbnz	r0, .L46
.L48:
	mov	ip, #2
	.syntax unified
	sukima258:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L46:
	bl	furi_hal_power_insomnia_enter
	ldr	r0, [r4]
	movs	r1, #2
	ldr	r3, [r0, #4]
	blx	r3
	ldr	r0, [r4]
	movs	r1, #4
	ldr	r3, [r0, #4]
	blx	r3
	ldr	r3, [r4]
	ldr	r2, [r3, #8]
	cmp	r2, #0
	bne	.L48
	str	r4, [r3, #8]
	mov	r0, r4
	ldr	r3, [r4, #4]
	movs	r1, #2
	pop	{r4, lr}
	bx	r3	@ indirect register sibling call
	.size	furi_hal_spi_acquire, .-furi_hal_spi_acquire
	.section	.text.furi_hal_spi_release,"ax",%progbits
	.align	1
	.global	furi_hal_spi_release
	.syntax unified
	.thumb
	.thumb_func
	.type	furi_hal_spi_release, %function
furi_hal_spi_release:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	cbnz	r0, .L50
.L52:
	mov	ip, #2
	.syntax unified
	sukima296:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L50:
	ldr	r2, [r0]
	ldr	r4, [r2, #8]
	cmp	r4, r0
	bne	.L52
	ldr	r3, [r4, #4]
	movs	r1, #3
	blx	r3
	ldr	r0, [r4]
	movs	r3, #0
	str	r3, [r0, #8]
	movs	r1, #5
	ldr	r3, [r0, #4]
	blx	r3
	ldr	r0, [r4]
	movs	r1, #3
	ldr	r3, [r0, #4]
	blx	r3
	pop	{r4, lr}
	b	furi_hal_power_insomnia_exit
	.size	furi_hal_spi_release, .-furi_hal_spi_release
	.section	.text.furi_hal_spi_bus_tx,"ax",%progbits
	.align	1
	.global	furi_hal_spi_bus_tx
	.syntax unified
	.thumb
	.thumb_func
	.type	furi_hal_spi_bus_tx, %function
furi_hal_spi_bus_tx:
	@ args = 0, pretend = 0, frame = 8
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r2, r4, r5, lr}
	mov	r3, r0
	cbnz	r0, .L54
.L57:
	mov	ip, #2
	.syntax unified
	sukima335:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L54:
	ldr	r0, [r0]
	ldr	r0, [r0, #8]
	cmp	r0, r3
	bne	.L57
	cmp	r1, #0
	beq	.L57
	cmp	r2, #0
	beq	.L57
	add	r2, r2, r1
.L58:
	ldr	r0, [r3]
.L59:
	cmp	r1, r2
	bne	.L60
	bl	furi_hal_spi_bus_end_txrx.constprop.0.isra.0
	ldr	r3, [r0]
	ldr	r2, [r3, #12]
	str	r2, [sp, #4]
	ldr	r2, [sp, #4]
	ldr	r3, [r3, #8]
	str	r3, [sp, #4]
	ldr	r3, [sp, #4]
	movs	r0, #1
	add	sp, sp, #12
	@ sp needed
	pop	{r4, r5, pc}
.L60:
	ldr	r4, [r0]
	ldr	r5, [r4, #8]
	lsls	r5, r5, #30
	bpl	.L59
	ldrb	r0, [r1], #1	@ zero_extendqisi2
	strb	r0, [r4, #12]
	b	.L58
	.size	furi_hal_spi_bus_tx, .-furi_hal_spi_bus_tx
	.section	.text.furi_hal_spi_bus_trx,"ax",%progbits
	.align	1
	.global	furi_hal_spi_bus_trx
	.syntax unified
	.thumb
	.thumb_func
	.type	furi_hal_spi_bus_trx, %function
furi_hal_spi_bus_trx:
	@ args = 4, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, r6, r7, lr}
	cbnz	r0, .L65
.L91:
	mov	ip, #2
	.syntax unified
	sukima399:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L65:
	ldr	r4, [r0]
	ldr	r5, [r4, #8]
	cmp	r5, r0
	bne	.L91
	cmp	r3, #0
	beq	.L91
	ldr	r4, [r4]
	mov	r6, r3
.L88:
	movs	r5, #1
.L75:
	cbz	r3, .L68
	ldr	r7, [r4, #8]
	lsls	r7, r7, #30
	bpl	.L68
	cbz	r5, .L68
	cbz	r1, .L69
	ldrb	r5, [r1], #1	@ zero_extendqisi2
.L89:
	strb	r5, [r4, #12]
	subs	r3, r3, #1
	movs	r5, #0
.L68:
	ldr	r7, [r4, #8]
	lsls	r7, r7, #31
	bpl	.L75
	ldrb	r5, [r4, #12]	@ zero_extendqisi2
	cbz	r2, .L73
	strb	r5, [r2], #1
.L73:
	subs	r6, r6, #1
	bne	.L88
	ldr	r0, [r0]
	bl	furi_hal_spi_bus_end_txrx.constprop.0.isra.0
	movs	r0, #1
	pop	{r3, r4, r5, r6, r7, pc}
.L69:
	movs	r5, #255
	b	.L89
	.size	furi_hal_spi_bus_trx, .-furi_hal_spi_bus_trx
	.section	.text.furi_hal_spi_bus_rx,"ax",%progbits
	.align	1
	.global	furi_hal_spi_bus_rx
	.syntax unified
	.thumb
	.thumb_func
	.type	furi_hal_spi_bus_rx, %function
furi_hal_spi_bus_rx:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r4, r5, r6, lr}
	cbnz	r0, .L93
.L98:
	mov	ip, #2
	.syntax unified
	sukima481:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L93:
	ldr	r6, [r0]
	ldr	r6, [r6, #8]
	cmp	r6, r0
	bne	.L98
	cmp	r1, #0
	beq	.L98
	cmp	r2, #0
	beq	.L98
	str	r3, [sp]
	mov	r3, r2
	mov	r2, r1
	bl	furi_hal_spi_bus_trx
	add	sp, sp, #8
	@ sp needed
	pop	{r4, r5, r6, pc}
	.size	furi_hal_spi_bus_rx, .-furi_hal_spi_bus_rx
	.section	.rodata.furi_hal_spi_bus_trx_dma.str1.1,"aMS",%progbits,1
@ Furi log format
.LC0:
	.ascii	"DMA timeout\015\012\000"
.LC1:
	.ascii	"FuriHalSpi\000"
	.section	.text.furi_hal_spi_bus_trx_dma,"ax",%progbits
	.align	1
	.global	furi_hal_spi_bus_trx_dma
	.syntax unified
	.thumb
	.thumb_func
	.type	furi_hal_spi_bus_trx_dma, %function
furi_hal_spi_bus_trx_dma:
	@ args = 4, pretend = 0, frame = 16
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, r8, r9, r10, fp, lr}
	sub	sp, sp, #20
	mov	r5, r3
	ldr	r3, [sp, #56]
	str	r3, [sp, #4]
	mov	r6, r1
	mov	r7, r2
	mov	r9, r0
	cbnz	r0, .L100
.L143:
	mov	ip, #2
	b	.L144
.L100:
	ldr	r3, [r0]
	ldr	r4, [r3, #8]
	cmp	r4, r0
	bne	.L143
	cmp	r5, #0
	beq	.L143
	bl	furi_kernel_is_running
	str	r0, [sp]
	cbnz	r0, .L103
	ldr	r3, [sp, #4]
	str	r3, [sp, #56]
	mov	r2, r7
	mov	r3, r5
	mov	r1, r6
	mov	r0, r4
	add	sp, sp, #20
	@ sp needed
	pop	{r4, r5, r6, r7, r8, r9, r10, fp, lr}
	b	furi_hal_spi_bus_trx
.L103:
	ldr	r3, .L145
	mov	r1, #-1
	ldr	r0, [r3]
	bl	furi_semaphore_acquire
	mov	r8, r0
	cmp	r0, #0
	bne	.L143
	mov	r3, #-1
	str	r3, [sp, #12]
	ldr	r3, [r4]
	ldr	r4, [r3]
	ldr	r3, .L145+4
	cmp	r4, r3
	beq	.L126
	sub	r3, r3, #63488
	cmp	r4, r3
	beq	.L127
	mov	ip, r0
.L144:
	.syntax unified
	sukima581:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L126:
	mov	fp, #6
.L105:
	cmp	r7, #0
	beq	.L129
	cmp	r6, #0
	bne	.L129
	mov	r1, r6
	add	r6, sp, #12
.L106:
	mov	r2, r6
	ldr	r6, .L145+8
	ldr	r0, .L145+12
	ldr	r10, .L145+36
	mov	r3, r4
	orr	r1, r1, #16
	bl	spi_dma_channel_init
	ldr	r3, [r6, #132]
	lsrs	r3, r3, #16
	lsls	r3, r3, #16
	orrs	r3, r3, r5
	str	r3, [r6, #132]
	ldr	r3, [r10, #2100]
	add	r2, fp, #1
	bic	r3, r3, #63
	orrs	r3, r3, r2
	str	r3, [r10, #2100]
	cmp	r7, #0
	beq	.L107
	mov	r3, r4
	mov	r2, r7
	movs	r1, #128
	subs	r0, r0, #20
	bl	spi_dma_channel_init
	ldr	r3, [r6, #112]
	lsrs	r3, r3, #16
	lsls	r3, r3, #16
	orrs	r3, r3, r5
	str	r3, [r6, #112]
	ldr	r3, [r10, #2096]
	bic	r3, r3, #63
	orr	r3, r3, fp
	str	r3, [r10, #2096]
	mov	r3, #2097152
	str	r3, [r6, #4]
	mov	r10, #16
.L139:
	ldr	r1, .L145+16
	mov	r5, r0
	movs	r2, #0
	mov	r0, r10
	bl	furi_hal_interrupt_set_isr
	ldr	r3, [r4, #4]
	and	fp, r3, #2
	cmp	r7, #0
	beq	.L109
	ldr	r2, [r4, #4]
	lsls	r3, r2, #31
	bpl	.L110
	cmp	fp, #0
	beq	.L111
.L140:
	ldr	r2, [r5]
	orr	r2, r2, #2
	str	r2, [r5]
	mov	r8, #1
.L112:
	ldr	r2, [r6, #108]
	orr	r2, r2, #1
	str	r2, [r6, #108]
	b	.L118
.L127:
	mov	fp, #8
	b	.L105
.L129:
	movs	r1, #128
	b	.L106
.L107:
	mov	r3, #33554432
	str	r3, [r6, #4]
	mov	r10, #17
	b	.L139
.L110:
	cmp	fp, #0
	beq	.L113
.L114:
	ldr	r2, [r4, #4]
	orr	r2, r2, #1
	str	r2, [r4, #4]
	ldr	r2, [r5]
	orr	r2, r2, #2
	str	r2, [r5]
	b	.L112
.L111:
	ldr	r2, [r4, #4]
	orr	r2, r2, #2
	str	r2, [r4, #4]
	b	.L140
.L113:
	ldr	r2, [r4, #4]
	orr	r2, r2, #2
	str	r2, [r4, #4]
	b	.L114
.L109:
	cmp	fp, #0
	beq	.L116
.L141:
	ldr	r2, [r5]
	orr	r2, r2, #2
	str	r2, [r5]
	mov	r8, #1
.L118:
	ldr	r2, [r6, #128]
	ldr	r3, .L145+20
	ldr	r1, [sp, #4]
	ldr	r0, [r3]
	orr	r2, r2, #1
	str	r2, [r6, #128]
	bl	furi_semaphore_acquire
	cbz	r0, .L119
	ldr	r2, .L145+24
	ldr	r1, .L145+28
	movs	r0, #2
	bl	furi_log_print_format
	movs	r3, #0
	str	r3, [sp]
.L119:
	ldr	r2, [r5]
	bic	r2, r2, #2
	str	r2, [r5]
	ldr	r2, [r6, #128]
	bic	r2, r2, #1
	str	r2, [r6, #128]
	cbz	r7, .L120
	ldr	r2, [r6, #108]
	bic	r2, r2, #1
	str	r2, [r6, #108]
.L120:
	cmp	fp, #0
	bne	.L121
	ldr	r3, [r4, #4]
	bic	r3, r3, #2
	str	r3, [r4, #4]
.L121:
	cmp	r8, #0
	bne	.L122
	ldr	r3, [r4, #4]
	bic	r3, r3, #1
	str	r3, [r4, #4]
.L122:
	movs	r2, #0
	mov	r1, r2
	mov	r0, r10
	bl	furi_hal_interrupt_set_isr
	ldr	r1, .L145+32
	ldr	r0, .L145+12
	bl	spi_dma_channel_deinit
	mov	r3, #16777216
	str	r3, [r6, #4]
	cbz	r7, .L123
	subs	r1, r1, #4
	subs	r0, r0, #20
	bl	spi_dma_channel_deinit
	mov	r3, #1048576
	str	r3, [r6, #4]
.L123:
	ldr	r3, [sp]
	cbnz	r3, .L124
	mov	r1, r3
	ldr	r3, .L145+20
	ldr	r0, [r3]
	bl	furi_semaphore_acquire
.L124:
	ldr	r0, [r9]
	bl	furi_hal_spi_bus_end_txrx.constprop.0.isra.0
	ldr	r3, .L145
	ldr	r0, [r3]
	bl	furi_semaphore_release
	cmp	r0, #0
	bne	.L143
	ldr	r0, [sp]
	add	sp, sp, #20
	@ sp needed
	pop	{r4, r5, r6, r7, r8, r9, r10, fp, pc}
.L116:
	ldr	r2, [r4, #4]
	orr	r2, r2, #2
	str	r2, [r4, #4]
	b	.L141
.L146:
	.align	2
.L145:
	.word	spi_dma_lock
	.word	1073819648
	.word	1073873920
	.word	1073874048
	.word	spi_dma_isr
	.word	spi_dma_completed
	.word	.LC0
	.word	.LC1
	.word	1073874996
	.word	1073872896
	.size	furi_hal_spi_bus_trx_dma, .-furi_hal_spi_bus_trx_dma
	.section	.bss.spi_dma_completed,"aw",%nobits
	.align	2
	.type	spi_dma_completed, %object
	.size	spi_dma_completed, 4
spi_dma_completed:
	.space	4
	.section	.bss.spi_dma_lock,"aw",%nobits
	.align	2
	.type	spi_dma_lock, %object
	.size	spi_dma_lock, 4
spi_dma_lock:
	.space	4
