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
	ldr	r4, .L23
	ldr	r3, [r4]
	lsls	r0, r3, #10
	bpl	.L2
	ldr	r3, [r4, #108]
	lsls	r1, r3, #30
	bpl	.L2
	mov	r3, #2097152
	str	r3, [r4, #4]
	ldr	r3, .L23+4
	ldr	r0, [r3]
	bl	furi_semaphore_release
	cbz	r0, .L2
.L22:
	mov	ip, #2
	.syntax unified
	sukima28:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L2:
	ldr	r3, [r4]
	lsls	r2, r3, #6
	bpl	.L1
	ldr	r3, [r4, #128]
	lsls	r3, r3, #30
	bpl	.L1
	mov	r3, #33554432
	str	r3, [r4, #4]
	ldr	r3, .L23+4
	ldr	r0, [r3]
	bl	furi_semaphore_release
	cmp	r0, #0
	bne	.L22
.L1:
	pop	{r4, pc}
.L24:
	.align	2
.L23:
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
.L26:
	ldr	r2, [r3, #8]
	tst	r2, #6144
	bne	.L26
.L27:
	ldr	r2, [r3, #8]
	lsls	r2, r2, #24
	bmi	.L27
.L28:
	ldr	r2, [r3, #8]
	tst	r2, #1536
	bne	.L29
	bx	lr
.L29:
	ldrb	r2, [r3, #12]	@ zero_extendqisi2
	b	.L28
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
	ldr	r3, .L33
	movs	r1, #1
	str	r0, [r3]
	mov	r0, r1
	bl	furi_semaphore_alloc
	ldr	r3, .L33+4
	str	r0, [r3]
	pop	{r3, pc}
.L34:
	.align	2
.L33:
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
	cbnz	r0, .L36
	mov	ip, #2
	.syntax unified
	sukima135:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L36:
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
	cbnz	r0, .L38
	mov	ip, #2
	.syntax unified
	sukima156:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L38:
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
	cbnz	r0, .L40
	mov	ip, #2
	.syntax unified
	sukima177:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L40:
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
	cbnz	r0, .L42
	mov	ip, #2
	.syntax unified
	sukima198:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L42:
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
	cbnz	r0, .L44
.L46:
	mov	ip, #2
	.syntax unified
	sukima221:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L44:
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
	bne	.L46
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
	cbnz	r0, .L48
.L50:
	mov	ip, #2
	.syntax unified
	sukima259:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L48:
	ldr	r2, [r0]
	ldr	r4, [r2, #8]
	cmp	r4, r0
	bne	.L50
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
	cbnz	r0, .L52
.L55:
	mov	ip, #2
	.syntax unified
	sukima298:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L52:
	ldr	r0, [r0]
	ldr	r0, [r0, #8]
	cmp	r0, r3
	bne	.L55
	cmp	r1, #0
	beq	.L55
	cmp	r2, #0
	beq	.L55
	add	r2, r2, r1
.L56:
	ldr	r0, [r3]
.L57:
	cmp	r1, r2
	bne	.L58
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
.L58:
	ldr	r4, [r0]
	ldr	r5, [r4, #8]
	lsls	r5, r5, #30
	bpl	.L57
	ldrb	r0, [r1], #1	@ zero_extendqisi2
	strb	r0, [r4, #12]
	b	.L56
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
	cbnz	r0, .L63
.L89:
	mov	ip, #2
	.syntax unified
	sukima362:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L63:
	ldr	r4, [r0]
	ldr	r4, [r4, #8]
	cmp	r4, r0
	bne	.L89
	cmp	r3, #0
	beq	.L89
	mov	r5, r3
.L86:
	movs	r4, #1
.L65:
	cbz	r3, .L66
	ldr	r6, [r0]
	ldr	r6, [r6]
	ldr	r7, [r6, #8]
	lsls	r7, r7, #30
	bpl	.L66
	cbz	r4, .L66
	cbz	r1, .L67
	ldrb	r4, [r1], #1	@ zero_extendqisi2
.L87:
	strb	r4, [r6, #12]
	subs	r3, r3, #1
	movs	r4, #0
.L66:
	ldr	r6, [r0]
	ldr	r6, [r6]
	ldr	r7, [r6, #8]
	lsls	r7, r7, #31
	bpl	.L65
	ldrb	r4, [r6, #12]	@ zero_extendqisi2
	cbz	r2, .L71
	strb	r4, [r2], #1
.L71:
	subs	r5, r5, #1
	bne	.L86
	ldr	r0, [r0]
	bl	furi_hal_spi_bus_end_txrx.constprop.0.isra.0
	movs	r0, #1
	pop	{r3, r4, r5, r6, r7, pc}
.L67:
	movs	r4, #255
	b	.L87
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
	cbnz	r0, .L91
.L96:
	mov	ip, #2
	.syntax unified
	sukima447:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L91:
	ldr	r6, [r0]
	ldr	r6, [r6, #8]
	cmp	r6, r0
	bne	.L96
	cmp	r1, #0
	beq	.L96
	cmp	r2, #0
	beq	.L96
	str	r3, [sp]
	mov	r3, r2
	mov	r2, r1
	bl	furi_hal_spi_bus_trx
	add	sp, sp, #8
	@ sp needed
	pop	{r4, r5, r6, pc}
	.size	furi_hal_spi_bus_rx, .-furi_hal_spi_bus_rx
	.section	.rodata.furi_hal_spi_bus_trx_dma.str1.1,"aMS",%progbits,1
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
	@ args = 4, pretend = 0, frame = 64
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, r8, r9, r10, fp, lr}
	sub	sp, sp, #68
	mov	r7, r1
	ldr	r8, [sp, #104]
	mov	r10, r2
	mov	r9, r3
	mov	r6, r0
	cbnz	r0, .L98
.L134:
	mov	ip, #2
	b	.L135
.L98:
	ldr	r3, [r0]
	ldr	r4, [r3, #8]
	cmp	r4, r0
	bne	.L134
	cmp	r9, #0
	beq	.L134
	bl	furi_kernel_is_running
	str	r0, [sp]
	cbnz	r0, .L101
	mov	r3, r9
	mov	r2, r10
	mov	r1, r7
	mov	r0, r4
	str	r8, [sp, #104]
	add	sp, sp, #68
	@ sp needed
	pop	{r4, r5, r6, r7, r8, r9, r10, fp, lr}
	b	furi_hal_spi_bus_trx
.L101:
	ldr	r3, .L136
	mov	r1, #-1
	ldr	r0, [r3]
	bl	furi_semaphore_acquire
	mov	ip, r0
	cmp	r0, #0
	bne	.L134
	mov	r3, #-1
	str	r3, [sp, #16]
	ldr	r3, [r4]
	ldr	r2, .L136+4
	ldr	r5, [r3]
	cmp	r5, r2
	beq	.L121
	sub	r2, r2, #63488
	cmp	r5, r2
	beq	.L122
.L135:
	.syntax unified
	sukima543:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L121:
	mov	fp, #7
	movs	r3, #6
.L103:
	add	r2, r5, #12
	ldr	r4, .L136+8
	str	r2, [sp, #4]
	cmp	r10, #0
	bne	.L104
	mov	r1, r10
	movs	r2, #20
	add	r0, sp, #32
	bl	memset
	movs	r2, #16
	str	r2, [sp, #28]
	movs	r2, #128
	ldr	r3, [sp, #4]
	str	r2, [sp, #40]
	mov	r2, #4096
	str	r2, [sp, #60]
	movs	r1, #7
	add	r2, sp, #20
	mov	r0, r4
	strd	r3, r7, [sp, #20]
	strd	r9, fp, [sp, #52]
	bl	LL_DMA_Init
	mov	r2, #33554432
	ldr	r1, .L136+12
	str	r2, [r4, #4]
	movs	r0, #17
	mov	r2, r10
	bl	furi_hal_interrupt_set_isr
	ldr	r7, [r5, #4]
	ldr	r10, .L136+24
	ands	r7, r7, #2
	it	eq
	ldreq	r2, [r5, #4]
	ldr	r0, [r10]
	itt	eq
	orreq	r2, r2, #2
	streq	r2, [r5, #4]
	mov	r1, r8
	it	ne
	movne	r7, #1
	bl	furi_semaphore_acquire
	mov	r9, r0
	cmp	r0, #0
	bne	.L134
	ldr	r2, [r4, #128]
	ldr	r0, [r10]
	orr	r2, r2, #2
	str	r2, [r4, #128]
	ldr	r2, [r4, #128]
	orr	r2, r2, #1
	str	r2, [r4, #128]
	mov	r1, r8
	bl	furi_semaphore_acquire
	cbz	r0, .L107
	ldr	r2, .L136+16
	ldr	r1, .L136+20
	movs	r0, #2
	bl	furi_log_print_format
	str	r9, [sp]
.L107:
	ldr	r0, [r10]
	bl	furi_semaphore_release
	ldr	r2, [r4, #128]
	bic	r2, r2, #2
	str	r2, [r4, #128]
	ldr	r2, [r4, #128]
	bic	r2, r2, #1
	str	r2, [r4, #128]
	cbnz	r7, .L108
	ldr	r2, [r5, #4]
	bic	r2, r2, #2
	str	r2, [r5, #4]
.L108:
	movs	r2, #0
	mov	r1, r2
	movs	r0, #17
	bl	furi_hal_interrupt_set_isr
	movs	r1, #7
.L132:
	ldr	r0, .L136+8
	bl	LL_DMA_DeInit
	ldr	r0, [r6]
	bl	furi_hal_spi_bus_end_txrx.constprop.0.isra.0
	ldr	r3, .L136
	ldr	r0, [r3]
	bl	furi_semaphore_release
	cmp	r0, #0
	bne	.L134
	ldr	r0, [sp]
	add	sp, sp, #68
	@ sp needed
	pop	{r4, r5, r6, r7, r8, r9, r10, fp, pc}
.L122:
	mov	fp, #9
	movs	r3, #8
	b	.L103
.L104:
	cmp	r7, #0
	beq	.L124
	movs	r2, #128
	str	r2, [sp, #8]
.L110:
	movs	r2, #20
	movs	r1, #0
	add	r0, sp, #32
	str	r3, [sp, #12]
	bl	memset
	ldr	r3, [sp, #4]
	ldr	r0, .L136+8
	strd	r3, r7, [sp, #20]
	strd	r9, fp, [sp, #52]
	ldr	r3, [sp, #8]
	str	r3, [sp, #40]
	movs	r7, #16
	mov	fp, #4096
	add	r2, sp, #20
	movs	r1, #7
	str	r7, [sp, #28]
	str	fp, [sp, #60]
	bl	LL_DMA_Init
	ldr	r3, [sp, #4]
	ldr	r0, .L136+8
	strd	r3, r10, [sp, #20]
	movs	r2, #128
	mov	r10, #0
	ldr	r3, [sp, #12]
	str	r10, [sp, #36]
	strd	r2, r10, [sp, #40]
	movs	r1, #6
	add	r2, sp, #20
	strd	r10, r9, [sp, #48]
	strd	r3, fp, [sp, #56]
	strd	r10, r10, [sp, #28]
	bl	LL_DMA_Init
	mov	r2, #2097152
	str	r2, [r4, #4]
	mov	r0, r7
	mov	r2, r10
	ldr	r1, .L136+12
	bl	furi_hal_interrupt_set_isr
	ldr	r7, [r5, #4]
	ldr	r2, [r5, #4]
	ands	r9, r2, #1
	and	r7, r7, #2
	bne	.L111
	cbnz	r7, .L112
	ldr	r2, [r5, #4]
	orr	r2, r2, #2
	str	r2, [r5, #4]
.L112:
	ldr	r2, [r5, #4]
	orr	r2, r2, #1
	b	.L131
.L124:
	str	r7, [sp, #8]
	add	r7, sp, #16
	b	.L110
.L111:
	cbnz	r7, .L114
	ldr	r2, [r5, #4]
	orr	r2, r2, #2
.L131:
	str	r2, [r5, #4]
.L114:
	ldr	fp, .L136+24
	mov	r1, r8
	ldr	r0, [fp]
	bl	furi_semaphore_acquire
	mov	r10, r0
	cmp	r0, #0
	bne	.L134
	ldr	r2, [r4, #108]
	ldr	r0, [fp]
	orr	r2, r2, #2
	str	r2, [r4, #108]
	ldr	r2, [r4, #108]
	orr	r2, r2, #1
	str	r2, [r4, #108]
	ldr	r2, [r4, #128]
	orr	r2, r2, #1
	str	r2, [r4, #128]
	mov	r1, r8
	bl	furi_semaphore_acquire
	cbz	r0, .L117
	ldr	r2, .L136+16
	ldr	r1, .L136+20
	movs	r0, #2
	bl	furi_log_print_format
	str	r10, [sp]
.L117:
	ldr	r0, [fp]
	bl	furi_semaphore_release
	ldr	r2, [r4, #108]
	bic	r2, r2, #2
	str	r2, [r4, #108]
	ldr	r2, [r4, #128]
	bic	r2, r2, #1
	str	r2, [r4, #128]
	ldr	r2, [r4, #108]
	bic	r2, r2, #1
	str	r2, [r4, #108]
	cbnz	r7, .L118
	ldr	r2, [r5, #4]
	bic	r2, r2, #2
	str	r2, [r5, #4]
.L118:
	cmp	r9, #0
	bne	.L119
	ldr	r2, [r5, #4]
	bic	r2, r2, #1
	str	r2, [r5, #4]
.L119:
	movs	r2, #0
	mov	r1, r2
	movs	r0, #16
	bl	furi_hal_interrupt_set_isr
	movs	r1, #7
	ldr	r0, .L136+8
	bl	LL_DMA_DeInit
	movs	r1, #6
	b	.L132
.L137:
	.align	2
.L136:
	.word	spi_dma_lock
	.word	1073819648
	.word	1073873920
	.word	spi_dma_isr
	.word	.LC0
	.word	.LC1
	.word	spi_dma_completed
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
