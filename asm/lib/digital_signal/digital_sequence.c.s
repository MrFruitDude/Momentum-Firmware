@ Main firmware build of lib/digital_signal/digital_sequence.c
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
	.file	"digital_sequence.c"
	.text
	.section	.text.digital_sequence_alloc,"ax",%progbits
	.align	1
	.p2align 2,,3
	.global	digital_sequence_alloc
	.syntax unified
	.thumb
	.thumb_func
	.type	digital_sequence_alloc, %function
digital_sequence_alloc:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, lr}
	mov	r5, r1
	mov	r4, r0
	add	r0, r0, #760
	bl	malloc
	ldr	r2, [r5]
	str	r5, [r0]
	add	r1, r2, #24
	add	r5, r0, #100
	movs	r2, #32
	strd	r1, r5, [r0, #12]
	str	r4, [r0, #8]
	mov	r1, #8192
	movs	r4, #16
	strd	r2, r1, [r0, #92]
	mov	r5, #2048
	movs	r1, #0
	str	r4, [r0, #20]
	str	r4, [r0, #64]
	str	r2, [r0, #24]
	mov	r4, #512
	str	r2, [r0, #48]
	str	r2, [r0, #68]
	movs	r2, #128
	strd	r2, r4, [r0, #32]
	strd	r5, r2, [r0, #84]
	str	r4, [r0, #80]
	str	r5, [r0, #40]
	ldr	r4, .L4
	str	r2, [r0, #76]
	str	r1, [r0, #28]
	str	r1, [r0, #72]
	add	r2, r0, #108
	movs	r5, #2
	mov	r1, #12288
	str	r4, [r0, #56]	@ unaligned
	str	r2, [r0, #60]
	str	r5, [r0, #44]
	str	r1, [r0, #52]	@ unaligned
	pop	{r3, r4, r5, pc}
.L5:
	.align	2
.L4:
	.word	1073741868
	.size	digital_sequence_alloc, .-digital_sequence_alloc
	.section	.text.digital_sequence_free,"ax",%progbits
	.align	1
	.p2align 2,,3
	.global	digital_sequence_free
	.syntax unified
	.thumb
	.thumb_func
	.type	digital_sequence_free, %function
digital_sequence_free:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	b	free
	.size	digital_sequence_free, .-digital_sequence_free
	.section	.text.digital_sequence_register_signal,"ax",%progbits
	.align	1
	.p2align 2,,3
	.global	digital_sequence_register_signal
	.syntax unified
	.thumb
	.thumb_func
	.type	digital_sequence_register_signal, %function
digital_sequence_register_signal:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, lr}
	cbz	r0, .L13
	cbz	r2, .L13
	cmp	r1, #31
	bhi	.L13
	add	r0, r0, r1, lsl #2
	str	r2, [r0, #628]
	pop	{r3, pc}
.L13:
	mov	ip, #2
	.syntax unified
	sukima88:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
	.size	digital_sequence_register_signal, .-digital_sequence_register_signal
	.section	.text.digital_sequence_add_signal,"ax",%progbits
	.align	1
	.p2align 2,,3
	.global	digital_sequence_add_signal
	.syntax unified
	.thumb
	.thumb_func
	.type	digital_sequence_add_signal, %function
digital_sequence_add_signal:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, lr}
	cbz	r0, .L20
	cmp	r1, #31
	bhi	.L20
	ldrd	r3, r2, [r0, #4]
	cmp	r3, r2
	bcs	.L20
	adds	r2, r0, r3
	adds	r3, r3, #1
	str	r3, [r0, #4]
	strb	r1, [r2, #757]
	pop	{r3, pc}
.L20:
	mov	ip, #2
	.syntax unified
	sukima118:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
	.size	digital_sequence_add_signal, .-digital_sequence_add_signal
	.section	.rodata.digital_sequence_transmit.str1.4,"aMS",%progbits,1
	.align	2
@ Furi log format
.LC0:
	.ascii	"[SEQ] hung %lu ms in queue (ARR 0x%08lx"
	.ascii	", read %lu, write %lu)\000"
	.align	2
.LC1:
	.ascii	"DigitalSequence\000"
	.align	2
@ Furi log format
.LC2:
	.ascii	"[SEQ] buffer underrun in queue (ARR 0x%"
	.ascii	"08lx, read %lu, write %lu)\000"
	.align	2
@ Furi log format
.LC3:
	.ascii	"[SEQ] hung %lu ms in finish (ARR 0x%08l"
	.ascii	"x, read %lu, write %lu)\000"
	.section	.text.digital_sequence_transmit,"ax",%progbits
	.align	1
	.p2align 2,,3
	.global	digital_sequence_transmit
	.syntax unified
	.thumb
	.thumb_func
	.type	digital_sequence_transmit, %function
digital_sequence_transmit:
	@ args = 0, pretend = 0, frame = 32
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, r8, r9, r10, fp, lr}
	sub	sp, sp, #52
	cmp	r0, #0
	beq	.L73
	ldr	r3, [r0, #4]
	mov	r4, r0
	cmp	r3, #0
	beq	.L73
	ldrb	r5, [r0, #756]	@ zero_extendqisi2
	cmp	r5, #0
	bne	.L73
	add	r0, sp, #40
	bl	__furi_critical_enter
	mov	r2, r5
	ldr	r0, [r4]
	ldr	r9, .L83+16
	ldr	fp, .L83+20
	movs	r3, #3
	movs	r1, #1
	bl	furi_hal_gpio_init
	ldrb	r2, [r4, #757]	@ zero_extendqisi2
	ldr	r0, [r4]
	add	r1, r4, r2, lsl #2
	ldrh	r6, [r0, #4]
	ldr	r1, [r1, #628]
	str	r1, [sp, #16]
	ldrb	r3, [r1]	@ zero_extendqisi2
	ldr	r0, [sp, #16]
	cmp	r3, #0
	lsl	r7, r6, #16
	ite	eq
	moveq	r3, r7
	movne	r3, r6
	mov	r10, r5
	it	ne
	movne	r6, r7
	mov	r7, r5
	ldr	r5, [r4, #4]
	ldr	ip, [r0, #4]
	movs	r2, #1
	cmp	r5, r2
	strd	r3, r6, [r4, #100]
	ldrb	r3, [r4, #756]	@ zero_extendqisi2
	bls	.L74
.L27:
	adds	r6, r4, r2
	adds	r2, r2, #1
	ldrb	r8, [r6, #757]	@ zero_extendqisi2
	add	lr, r4, r8, lsl #2
	ldr	r1, [lr, #628]
	str	r1, [sp, #20]
	cmp	ip, #0
	beq	.L30
.L28:
	ldr	r5, [sp, #16]
	ldr	r6, .L83
	str	r10, [sp, #36]
	add	r0, r4, #12
	add	r8, r5, #12
	strd	r0, r2, [sp, #28]
	movs	r5, #0
	b	.L43
.L42:
	ldr	r7, [sp, #20]
	cmp	r7, #0
	beq	.L75
	mov	r7, r3
.L36:
	cmp	r2, #125
	bhi	.L33
	ldr	r2, [sp, #16]
	ldr	ip, [r2, #4]
	movs	r3, #0
.L35:
	adds	r5, r5, #1
	cmp	r5, ip
	bcs	.L76
.L43:
	add	r1, ip, #-1
	ldr	r2, [r8, #4]!
	str	r1, [sp, #24]
	cmp	r1, r5
	add	r7, r7, r2
	bne	.L31
	ldr	r0, [sp, #20]
	cmp	r0, #0
	beq	.L77
	ldr	r2, [sp, #16]
	ldrb	r0, [r2]	@ zero_extendqisi2
	ldr	r2, [sp, #20]
	mvn	r10, ip
	ldrb	lr, [r2]	@ zero_extendqisi2
	and	r1, r10, #1
	eors	r0, r0, r1
	cmp	lr, r0
	beq	.L78
.L31:
	cmp	r3, #1
	ldr	r0, [r4, #620]
	beq	.L79
.L37:
	adds	r2, r0, #1
	add	lr, r4, r0, lsl #2
	and	r2, r2, #127
	str	r7, [lr, #108]
	add	r7, r4, r2, lsl #2
	mov	r1, #-1
	str	r2, [r4, #620]
	str	r1, [r7, #108]
	cmp	r3, #0
	beq	.L42
	ldr	r0, [sp, #16]
	ldr	ip, [r0, #4]
.L39:
	adds	r5, r5, #1
	cmp	r5, ip
	mov	r7, #0
	bcc	.L43
.L76:
	ldrd	r2, r10, [sp, #32]
.L30:
	ldr	r5, [sp, #20]
	cmp	r5, #0
	beq	.L29
	ldr	r6, [sp, #16]
	ldr	r1, [r6, #12]
	add	r10, r10, r1
	cmp	r10, #780
	ble	.L44
	subw	r10, r10, #1562
	adds	r7, r7, #1
.L44:
	ldr	r5, [r4, #4]
	ldr	r0, [sp, #20]
	str	r0, [sp, #16]
	cmp	r5, r2
	ldr	ip, [r0, #4]
	bhi	.L27
.L74:
	cmp	ip, #0
	beq	.L29
	movs	r0, #0
	str	r0, [sp, #20]
	b	.L28
.L49:
	movs	r7, #1
.L33:
	ldr	r2, [sp, #28]
	ldr	r0, .L83
	movs	r1, #1
	bl	LL_DMA_Init
	add	r2, r4, #56
	movs	r1, #2
	ldr	r0, .L83
	bl	LL_DMA_Init
	ldr	r1, [r6, #8]
	orr	r0, r1, #1
	str	r0, [r6, #8]
	ldr	r3, [r6, #28]
	mov	r10, #1073741824
	orr	r2, r3, #1
	str	r2, [r6, #28]
	movs	r0, #24
	bl	furi_hal_bus_enable
	ldr	r0, [r10]
	bic	r3, r0, #112
	str	r3, [r10]
	ldr	r2, [r10]
	movs	r1, #0
	bic	r0, r2, #768
	mov	r3, #-1
	str	r0, [r10]
	str	r1, [r10, #40]
	str	r3, [r10, #44]
	str	r1, [r10, #36]
	ldr	r1, [r10]
	orr	r2, r1, #1
	str	r2, [r10]
	ldr	r0, [r10]
	bic	r3, r0, #2
	str	r3, [r10]
	ldr	r1, [r10, #12]
	orr	r2, r1, #256
	str	r2, [r10, #12]
	ldr	r0, [r10, #20]
	ldr	r1, [sp, #16]
	orr	r3, r0, #1
	str	r3, [r10, #20]
	movs	r3, #1
	strb	r3, [r4, #756]
	ldr	ip, [r1, #4]
	b	.L35
.L79:
	ldr	lr, [r9, #4]
	mov	r10, #1073741824
	b	.L41
.L38:
	ldr	r1, [r9, #4]
	sub	r1, r1, lr
	cmp	r1, fp
	bhi	.L80
	ldr	r1, [r10, #44]
	adds	r1, r1, #1
	beq	.L81
.L41:
	ldr	r1, [r6, #32]
	uxth	r2, r1
	rsb	r2, r2, #128
	subs	r1, r2, r0
	and	r1, r1, #127
	cmp	r1, #2
	bls	.L38
	str	r2, [r4, #624]
	add	lr, r4, r0, lsl #2
	adds	r2, r0, #1
	and	r1, r2, #127
	str	r7, [lr, #108]
	add	r7, r4, r1, lsl #2
	mov	r0, #-1
	str	r1, [r4, #620]
	str	r0, [r7, #108]
	b	.L39
.L77:
	cmp	r3, #0
	beq	.L49
.L29:
	cmp	r3, #1
	beq	.L82
.L45:
	mov	ip, #1073741824
	movs	r0, #24
	ldr	r1, [ip]
	bic	r7, r1, #1
	str	r7, [ip]
	ldr	r2, [ip]
	orr	r5, r2, #2
	str	r5, [ip]
	ldr	r3, [ip, #12]
	bic	r6, r3, #256
	str	r6, [ip, #12]
	bl	furi_hal_bus_disable
	ldr	r0, .L83
	ldr	r7, [r0, #8]
	bic	r2, r7, #1
	str	r2, [r0, #8]
	ldr	r5, [r0, #28]
	movs	r1, #2
	bic	r3, r5, #1
	movs	r6, #32
	str	r3, [r0, #28]
	movs	r7, #0
	str	r1, [r0, #4]
	mov	r5, #-1
	str	r6, [r0, #4]
	add	r10, sp, #40
	ldrd	r0, r1, [r10]
	str	r5, [r4, #108]
	str	r7, [r4, #620]	@ unaligned
	str	r7, [r4, #624]	@ unaligned
	bl	__furi_critical_exit
	strb	r7, [r4, #756]
	add	sp, sp, #52
	@ sp needed
	pop	{r4, r5, r6, r7, r8, r9, r10, fp, pc}
.L78:
	cmp	r7, #0
	beq	.L31
	cmp	r3, #0
	bne	.L35
	ldr	r2, [r4, #620]
	b	.L36
.L75:
	ldr	r3, [sp, #24]
	cmp	r3, r5
	bne	.L36
	ldr	r7, [sp, #20]
	b	.L33
.L80:
	mov	ip, #1073741824
	str	r2, [r4, #624]
	ldr	r3, [ip, #44]
	str	r3, [sp]
	strd	r2, r0, [sp, #4]
	movs	r3, #10
	movs	r0, #5
	ldr	r2, .L83+4
	ldr	r1, .L83+8
	bl	furi_log_print_format
	ldrb	r3, [r4, #756]	@ zero_extendqisi2
	ldr	r0, [r4, #620]
	b	.L37
.L81:
	str	r2, [r4, #624]
	ldr	r3, [r10, #44]
	ldr	r1, .L83+8
	strd	r2, r0, [sp]
	movs	r0, #5
	ldr	r2, .L83+12
	bl	furi_log_print_format
	ldrb	r3, [r4, #756]	@ zero_extendqisi2
	ldr	r0, [r4, #620]
	b	.L37
.L82:
	ldr	r7, .L83+16
	ldr	r5, .L83+20
	ldr	r2, [r7, #4]
	mov	r8, #1073741824
.L46:
	ldr	r3, [r8, #44]
	adds	r3, r3, #1
	beq	.L45
	ldr	r6, [r7, #4]
	subs	r1, r6, r2
	cmp	r1, r5
	bls	.L46
	ldr	r0, .L83
	ldr	r7, [r4, #620]
	ldr	r2, [r0, #32]
	ldr	r1, .L83+8
	uxth	r5, r2
	rsb	r3, r5, #128
	str	r3, [r4, #624]
	ldr	r6, [r8, #44]
	ldr	r2, .L83+24
	str	r3, [sp, #4]
	str	r6, [sp]
	str	r7, [sp, #8]
	movs	r3, #10
	movs	r0, #5
	bl	furi_log_print_format
	b	.L45
.L73:
	mov	ip, #2
	.syntax unified
	sukima529:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L84:
	.align	2
.L83:
	.word	1073872896
	.word	.LC0
	.word	.LC1
	.word	.LC2
	.word	-536866816
	.word	640000
	.word	.LC3
	.size	digital_sequence_transmit, .-digital_sequence_transmit
	.section	.text.digital_sequence_clear,"ax",%progbits
	.align	1
	.p2align 2,,3
	.global	digital_sequence_clear
	.syntax unified
	.thumb
	.thumb_func
	.type	digital_sequence_clear, %function
digital_sequence_clear:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	movs	r3, #0
	str	r3, [r0, #4]
	bx	lr
	.size	digital_sequence_clear, .-digital_sequence_clear
