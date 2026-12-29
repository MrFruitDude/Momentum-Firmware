@ Main firmware build of targets/f7/furi_hal/furi_hal_i2c.c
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
	.file	"furi_hal_i2c.c"
	.text
	.section	.text.furi_hal_i2c_transaction,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	furi_hal_i2c_transaction, %function
furi_hal_i2c_transaction:
	@ args = 24, pretend = 0, frame = 32
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, r8, r9, r10, fp, lr}
	sub	sp, sp, #36
	mov	r8, r3
	ldrb	r3, [sp, #76]	@ zero_extendqisi2
	ldr	r9, [sp, #72]
	ldrb	r10, [sp, #80]	@ zero_extendqisi2
	ldrb	fp, [sp, #84]	@ zero_extendqisi2
	str	r1, [sp, #4]
	cmp	r3, #1
	mov	r4, r0
	mov	r7, r2
	beq	.L2
	cmp	r3, #2
	beq	.L25
	ldr	r6, .L57
	ldr	r2, .L57+4
	cmp	fp, #0
	it	ne
	movne	r6, r2
	b	.L3
.L2:
	cmp	fp, #0
	beq	.L26
	ldr	r6, .L57+4
	ldr	r2, .L57+8
	cmp	r7, #0
	it	ne
	movne	r6, r2
.L3:
	ldrd	r0, r1, [sp, #88]
	add	r5, sp, #24
	stm	r5, {r0, r1}
.L7:
	ldm	r5, {r0, r1}
	str	r3, [sp]
	bl	furi_hal_cortex_timer_is_expired
	cmp	r0, #0
	bne	.L24
	ldr	r3, [sp]
	cbnz	r3, .L6
	ldr	r2, [r4, #24]
	lsls	r0, r2, #16
	bmi	.L7
.L6:
	lsls	r3, r7, #11
	str	r3, [sp]
.L23:
	cmp	r9, #255
	uxtb	r5, r9
	bhi	.L29
	cmp	r10, #1
	beq	.L30
	cmp	r10, #2
	mov	r2, r10
	ite	eq
	moveq	r1, #16777216
	movne	r1, #33554432
.L8:
	ldr	r0, .L57+12
	ldr	r3, [r4, #4]
	orr	r0, r0, r6, lsr #21
	bic	r3, r3, r0
	ldrd	r7, r0, [sp]
	orrs	r0, r0, r7
	orrs	r0, r0, r6
	orrs	r3, r3, r0
	orrs	r3, r3, r1
	ldrd	r0, r1, [sp, #88]
	add	r7, sp, #16
	stm	r7, {r0, r1}
	orr	r3, r3, r5, lsl #16
	str	r3, [r4, #4]
	mov	r6, r5
	mov	r3, r8
.L9:
	cmp	r6, #0
	bne	.L16
.L14:
	ldm	r7, {r0, r1}
	add	r6, sp, #24
	stm	r6, {r0, r1}
	cmp	r2, #0
	ite	ne
	movne	r3, #192
	moveq	r3, #32
.L19:
	ldr	r7, [r4, #24]
	ands	r7, r7, r3
	beq	.L21
	movs	r0, #1
.L20:
	ldr	r3, [r4, #28]
	orr	r3, r3, #32
	str	r3, [r4, #28]
	cmp	r0, #0
	beq	.L24
	subs	r9, r9, r5
	add	r8, r8, r5
	mov	r6, #0
	bne	.L23
	b	.L55
.L25:
	movs	r6, #0
	b	.L3
.L26:
	ldr	r6, .L57
	b	.L3
.L29:
	movs	r2, #2
	movs	r5, #255
	mov	r1, #16777216
	b	.L8
.L30:
	mov	r2, r10
	movs	r1, #0
	b	.L8
.L32:
	movs	r0, #1
	b	.L10
.L33:
	mov	r0, r1
	b	.L10
.L11:
	lsls	r1, r1, #30
	bpl	.L12
	ldrb	r1, [r3], #1	@ zero_extendqisi2
	str	r1, [r4, #40]
	b	.L56
.L21:
	ldm	r6, {r0, r1}
	str	r3, [sp, #8]
	bl	furi_hal_cortex_timer_is_expired
	ldr	r3, [sp, #8]
	cmp	r0, #0
	beq	.L19
	mov	r0, r7
	b	.L20
.L12:
	cbnz	r0, .L15
.L16:
	ldm	r7, {r0, r1}
	strd	r3, r2, [sp, #8]
	bl	furi_hal_cortex_timer_is_expired
	ldrd	r3, r2, [sp, #8]
	cmp	r0, #0
	bne	.L32
	ldr	r1, [r4, #24]
	ands	r1, r1, #32
	beq	.L33
	ldr	r1, [r4, #24]
	lsls	r1, r1, #25
	bmi	.L10
	ldr	r0, [r4, #24]
	eor	r0, r0, #128
	ubfx	r0, r0, #7, #1
.L10:
	ldr	r1, [r4, #24]
	cmp	fp, #0
	beq	.L11
	lsls	r1, r1, #29
	bpl	.L12
	ldr	r1, [r4, #36]
	strb	r1, [r3], #1
.L56:
	subs	r6, r6, #1
	cmp	r0, #0
	beq	.L9
	cmp	r6, #0
	beq	.L14
.L15:
	ldr	r3, [r4, #28]
	orr	r3, r3, #32
	str	r3, [r4, #28]
.L24:
	movs	r0, #0
.L55:
	add	sp, sp, #36
	@ sp needed
	pop	{r4, r5, r6, r7, r8, r9, r10, fp, pc}
.L58:
	.align	2
.L57:
	.word	-2147475456
	.word	-2147474432
	.word	-2147470336
	.word	67075071
	.size	furi_hal_i2c_transaction, .-furi_hal_i2c_transaction
	.section	.text.furi_hal_i2c_init_early,"ax",%progbits
	.align	1
	.global	furi_hal_i2c_init_early
	.syntax unified
	.thumb
	.thumb_func
	.type	furi_hal_i2c_init_early, %function
furi_hal_i2c_init_early:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	ldr	r0, .L60
	movs	r1, #0
	ldr	r3, [r0, #8]
	bx	r3	@ indirect register sibling call
.L61:
	.align	2
.L60:
	.word	furi_hal_i2c_bus_power
	.size	furi_hal_i2c_init_early, .-furi_hal_i2c_init_early
	.section	.text.furi_hal_i2c_deinit_early,"ax",%progbits
	.align	1
	.global	furi_hal_i2c_deinit_early
	.syntax unified
	.thumb
	.thumb_func
	.type	furi_hal_i2c_deinit_early, %function
furi_hal_i2c_deinit_early:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	ldr	r0, .L63
	movs	r1, #1
	ldr	r3, [r0, #8]
	bx	r3	@ indirect register sibling call
.L64:
	.align	2
.L63:
	.word	furi_hal_i2c_bus_power
	.size	furi_hal_i2c_deinit_early, .-furi_hal_i2c_deinit_early
	.section	.rodata.furi_hal_i2c_init.str1.1,"aMS",%progbits,1
@ Furi log format
.LC0:
	.ascii	"Init OK\000"
.LC1:
	.ascii	"FuriHalI2c\000"
	.section	.text.furi_hal_i2c_init,"ax",%progbits
	.align	1
	.global	furi_hal_i2c_init
	.syntax unified
	.thumb
	.thumb_func
	.type	furi_hal_i2c_init, %function
furi_hal_i2c_init:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, lr}
	ldr	r0, .L66
	movs	r1, #0
	ldr	r3, [r0, #8]
	blx	r3
	pop	{r3, lr}
	ldr	r2, .L66+4
	ldr	r1, .L66+8
	movs	r0, #4
	b	furi_log_print_format
.L67:
	.align	2
.L66:
	.word	furi_hal_i2c_bus_external
	.word	.LC0
	.word	.LC1
	.size	furi_hal_i2c_init, .-furi_hal_i2c_init
	.section	.text.furi_hal_i2c_acquire,"ax",%progbits
	.align	1
	.global	furi_hal_i2c_acquire
	.syntax unified
	.thumb
	.thumb_func
	.type	furi_hal_i2c_acquire, %function
furi_hal_i2c_acquire:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, lr}
	mov	r4, r0
	bl	furi_hal_power_insomnia_enter
	ldr	r0, [r4]
	movs	r1, #2
	ldr	r3, [r0, #8]
	blx	r3
	ldr	r0, [r4]
	ldr	r5, [r0, #4]
	cbz	r5, .L69
	mov	ip, #2
	.syntax unified
	sukima338:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L69:
	ldr	r3, [r0, #8]
	str	r4, [r0, #4]
	movs	r1, #4
	blx	r3
	ldr	r3, [r4, #4]
	mov	r1, r5
	mov	r0, r4
	pop	{r4, r5, r6, lr}
	bx	r3	@ indirect register sibling call
	.size	furi_hal_i2c_acquire, .-furi_hal_i2c_acquire
	.section	.text.furi_hal_i2c_release,"ax",%progbits
	.align	1
	.global	furi_hal_i2c_release
	.syntax unified
	.thumb
	.thumb_func
	.type	furi_hal_i2c_release, %function
furi_hal_i2c_release:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	ldr	r2, [r0]
	push	{r4, lr}
	ldr	r4, [r2, #4]
	cmp	r4, r0
	beq	.L71
	mov	ip, #2
	.syntax unified
	sukima366:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L71:
	ldr	r3, [r4, #4]
	movs	r1, #1
	blx	r3
	ldr	r0, [r4]
	movs	r1, #5
	ldr	r3, [r0, #8]
	blx	r3
	ldr	r0, [r4]
	movs	r3, #0
	str	r3, [r0, #4]
	movs	r1, #3
	ldr	r3, [r0, #8]
	blx	r3
	pop	{r4, lr}
	b	furi_hal_power_insomnia_exit
	.size	furi_hal_i2c_release, .-furi_hal_i2c_release
	.section	.text.furi_hal_i2c_rx_ext,"ax",%progbits
	.align	1
	.global	furi_hal_i2c_rx_ext
	.syntax unified
	.thumb
	.thumb_func
	.type	furi_hal_i2c_rx_ext, %function
furi_hal_i2c_rx_ext:
	@ args = 16, pretend = 0, frame = 8
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, r8, lr}
	mov	r6, r3
	ldr	r3, [r0]
	ldr	r8, [r3, #4]
	cmp	r8, r0
	sub	sp, sp, #32
	mov	r4, r1
	mov	r5, r2
	beq	.L73
	mov	ip, #2
	.syntax unified
	sukima404:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L73:
	ldr	r3, [sp, #68]
	add	r7, sp, #24
	mov	r1, #1000
	muls	r1, r3, r1
	mov	r0, r7
	bl	furi_hal_cortex_timer_get
	ldm	r7, {r0, r1}
	add	r3, sp, #16
	ldr	ip, [r8]
	stm	r3, {r0, r1}
	movs	r3, #1
	str	r3, [sp, #12]
	ldrb	r3, [sp, #64]	@ zero_extendqisi2
	str	r3, [sp, #8]
	ldrb	r3, [sp, #60]	@ zero_extendqisi2
	str	r3, [sp, #4]
	ldr	r3, [sp, #56]
	str	r3, [sp]
	ldr	r0, [ip]
	mov	r3, r6
	mov	r2, r5
	mov	r1, r4
	bl	furi_hal_i2c_transaction
	add	sp, sp, #32
	@ sp needed
	pop	{r4, r5, r6, r7, r8, pc}
	.size	furi_hal_i2c_rx_ext, .-furi_hal_i2c_rx_ext
	.section	.text.furi_hal_i2c_tx_ext,"ax",%progbits
	.align	1
	.global	furi_hal_i2c_tx_ext
	.syntax unified
	.thumb
	.thumb_func
	.type	furi_hal_i2c_tx_ext, %function
furi_hal_i2c_tx_ext:
	@ args = 16, pretend = 0, frame = 8
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, r8, lr}
	mov	r6, r3
	ldr	r3, [r0]
	ldr	r8, [r3, #4]
	cmp	r8, r0
	sub	sp, sp, #32
	mov	r4, r1
	mov	r5, r2
	beq	.L75
	mov	ip, #2
	.syntax unified
	sukima456:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L75:
	ldr	r3, [sp, #68]
	add	r7, sp, #24
	mov	r1, #1000
	muls	r1, r3, r1
	mov	r0, r7
	bl	furi_hal_cortex_timer_get
	ldm	r7, {r0, r1}
	add	r3, sp, #16
	ldr	ip, [r8]
	stm	r3, {r0, r1}
	movs	r3, #0
	str	r3, [sp, #12]
	ldrb	r3, [sp, #64]	@ zero_extendqisi2
	str	r3, [sp, #8]
	ldrb	r3, [sp, #60]	@ zero_extendqisi2
	str	r3, [sp, #4]
	ldr	r3, [sp, #56]
	str	r3, [sp]
	ldr	r0, [ip]
	mov	r3, r6
	mov	r2, r5
	mov	r1, r4
	bl	furi_hal_i2c_transaction
	add	sp, sp, #32
	@ sp needed
	pop	{r4, r5, r6, r7, r8, pc}
	.size	furi_hal_i2c_tx_ext, .-furi_hal_i2c_tx_ext
	.section	.text.furi_hal_i2c_tx,"ax",%progbits
	.align	1
	.global	furi_hal_i2c_tx
	.syntax unified
	.thumb
	.thumb_func
	.type	furi_hal_i2c_tx, %function
furi_hal_i2c_tx:
	@ args = 4, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r2, r3, r4, lr}
	mov	r4, r2
	ldr	r2, [sp, #24]
	cbnz	r2, .L77
	mov	ip, #2
	.syntax unified
	sukima504:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L77:
	str	r2, [sp, #12]
	movs	r2, #0
	str	r3, [sp]
	strd	r2, r2, [sp, #4]
	mov	r3, r4
	bl	furi_hal_i2c_tx_ext
	add	sp, sp, #16
	@ sp needed
	pop	{r4, pc}
	.size	furi_hal_i2c_tx, .-furi_hal_i2c_tx
	.section	.text.furi_hal_i2c_rx,"ax",%progbits
	.align	1
	.global	furi_hal_i2c_rx
	.syntax unified
	.thumb
	.thumb_func
	.type	furi_hal_i2c_rx, %function
furi_hal_i2c_rx:
	@ args = 4, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r2, r3, r4, lr}
	mov	r4, r2
	ldr	r2, [sp, #24]
	cbnz	r2, .L79
	mov	ip, #2
	.syntax unified
	sukima534:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L79:
	str	r2, [sp, #12]
	movs	r2, #0
	str	r3, [sp]
	strd	r2, r2, [sp, #4]
	mov	r3, r4
	bl	furi_hal_i2c_rx_ext
	add	sp, sp, #16
	@ sp needed
	pop	{r4, pc}
	.size	furi_hal_i2c_rx, .-furi_hal_i2c_rx
	.section	.text.furi_hal_i2c_trx,"ax",%progbits
	.align	1
	.global	furi_hal_i2c_trx
	.syntax unified
	.thumb
	.thumb_func
	.type	furi_hal_i2c_trx, %function
furi_hal_i2c_trx:
	@ args = 12, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, lr}
	sub	sp, sp, #20
	movs	r4, #0
	ldr	r7, [sp, #48]
	str	r3, [sp]
	strd	r4, r4, [sp, #4]
	mov	r3, r2
	str	r7, [sp, #12]
	mov	r2, r4
	mov	r5, r0
	mov	r6, r1
	bl	furi_hal_i2c_tx_ext
	cbz	r0, .L81
	ldr	r3, [sp, #44]
	str	r3, [sp]
	strd	r4, r7, [sp, #8]
	ldr	r3, [sp, #40]
	str	r4, [sp, #4]
	mov	r2, r4
	mov	r1, r6
	mov	r0, r5
	bl	furi_hal_i2c_rx_ext
.L81:
	and	r0, r0, #1
	add	sp, sp, #20
	@ sp needed
	pop	{r4, r5, r6, r7, pc}
	.size	furi_hal_i2c_trx, .-furi_hal_i2c_trx
	.section	.text.furi_hal_i2c_is_device_ready,"ax",%progbits
	.align	1
	.global	furi_hal_i2c_is_device_ready
	.syntax unified
	.thumb
	.thumb_func
	.type	furi_hal_i2c_is_device_ready, %function
furi_hal_i2c_is_device_ready:
	@ args = 0, pretend = 0, frame = 16
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r2, r3, r4, r5, r6, r7, r8, lr}
	mov	r7, r1
	mov	r5, r0
	cbnz	r0, .L84
.L100:
	mov	ip, #2
	.syntax unified
	sukima608:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L84:
	ldr	r3, [r0]
	ldr	r3, [r3, #4]
	cmp	r3, r0
	bne	.L100
	cmp	r2, #0
	beq	.L100
	mov	r6, sp
	mov	r1, #1000
	muls	r1, r2, r1
	mov	r0, r6
	bl	furi_hal_cortex_timer_get
	ldm	r6, {r0, r1}
	ldr	r3, [r5]
	add	r4, sp, #8
	stm	r4, {r0, r1}
	ldr	r8, [r3]
.L88:
	ldm	r4, {r0, r1}
	bl	furi_hal_cortex_timer_is_expired
	cbnz	r0, .L94
	ldr	r3, [r8, #24]
	lsls	r2, r3, #16
	bmi	.L88
	ldr	r3, [r5]
	ldr	r8, [r3]
	ldr	r1, [r8, #4]
	bic	r1, r1, #66846720
	bic	r1, r1, #228352
	bic	r1, r1, #1020
	bic	r1, r1, #3
	orrs	r1, r1, r7
	orr	r1, r1, #-2113929216
	orr	r1, r1, #8192
	str	r1, [r8, #4]
	ldm	r6, {r0, r1}
	stm	r4, {r0, r1}
	b	.L95
.L94:
	movs	r0, #0
.L98:
	add	sp, sp, #16
	@ sp needed
	pop	{r4, r5, r6, r7, r8, pc}
.L92:
	ldm	r4, {r0, r1}
	bl	furi_hal_cortex_timer_is_expired
	cmp	r0, #0
	bne	.L94
.L95:
	ldr	r3, [r8, #24]
	lsls	r3, r3, #26
	bpl	.L92
	ldr	r3, [r5]
	ldr	r3, [r3]
	ldr	r0, [r3, #24]
	ldr	r2, [r3, #28]
	orr	r2, r2, #16
	str	r2, [r3, #28]
	ldr	r2, [r3, #28]
	eor	r0, r0, #16
	orr	r2, r2, #32
	ubfx	r0, r0, #4, #1
	str	r2, [r3, #28]
	b	.L98
	.size	furi_hal_i2c_is_device_ready, .-furi_hal_i2c_is_device_ready
	.section	.text.furi_hal_i2c_read_reg_8,"ax",%progbits
	.align	1
	.global	furi_hal_i2c_read_reg_8
	.syntax unified
	.thumb
	.thumb_func
	.type	furi_hal_i2c_read_reg_8, %function
furi_hal_i2c_read_reg_8:
	@ args = 4, pretend = 0, frame = 8
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	sub	sp, sp, #24
	mov	r4, r3
	strb	r2, [sp, #23]
	cbnz	r0, .L102
	mov	ip, #2
	.syntax unified
	sukima717:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L102:
	ldr	r3, [sp, #32]
	str	r3, [sp, #8]
	movs	r3, #1
	strd	r4, r3, [sp]
	add	r2, sp, #23
	bl	furi_hal_i2c_trx
	add	sp, sp, #24
	@ sp needed
	pop	{r4, pc}
	.size	furi_hal_i2c_read_reg_8, .-furi_hal_i2c_read_reg_8
	.section	.text.furi_hal_i2c_read_reg_16,"ax",%progbits
	.align	1
	.global	furi_hal_i2c_read_reg_16
	.syntax unified
	.thumb
	.thumb_func
	.type	furi_hal_i2c_read_reg_16, %function
furi_hal_i2c_read_reg_16:
	@ args = 4, pretend = 0, frame = 16
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	sub	sp, sp, #32
	mov	r4, r3
	strb	r2, [sp, #23]
	cbnz	r0, .L104
	mov	ip, #2
	.syntax unified
	sukima751:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L104:
	ldr	r3, [sp, #40]
	str	r3, [sp, #8]
	movs	r3, #2
	str	r3, [sp, #4]
	add	r3, sp, #28
	str	r3, [sp]
	add	r2, sp, #23
	movs	r3, #1
	bl	furi_hal_i2c_trx
	ldrh	r3, [sp, #28]
	rev16	r3, r3
	strh	r3, [r4]	@ movhi
	add	sp, sp, #32
	@ sp needed
	pop	{r4, pc}
	.size	furi_hal_i2c_read_reg_16, .-furi_hal_i2c_read_reg_16
	.section	.text.furi_hal_i2c_read_mem,"ax",%progbits
	.align	1
	.global	furi_hal_i2c_read_mem
	.syntax unified
	.thumb
	.thumb_func
	.type	furi_hal_i2c_read_mem, %function
furi_hal_i2c_read_mem:
	@ args = 8, pretend = 0, frame = 8
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r2, r3, r4, r5, r6, lr}
	strb	r2, [sp, #23]
	cbnz	r0, .L106
	mov	ip, #2
	.syntax unified
	sukima789:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L106:
	ldr	r2, [sp, #36]
	str	r2, [sp, #8]
	ldr	r2, [sp, #32]
	strd	r3, r2, [sp]
	movs	r3, #1
	add	r2, sp, #23
	bl	furi_hal_i2c_trx
	add	sp, sp, #28
	@ sp needed
	ldr	pc, [sp], #4
	.size	furi_hal_i2c_read_mem, .-furi_hal_i2c_read_mem
	.section	.text.furi_hal_i2c_write_reg_8,"ax",%progbits
	.align	1
	.global	furi_hal_i2c_write_reg_8
	.syntax unified
	.thumb
	.thumb_func
	.type	furi_hal_i2c_write_reg_8, %function
furi_hal_i2c_write_reg_8:
	@ args = 4, pretend = 0, frame = 8
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r2, r3, r4, lr}
	cbnz	r0, .L108
	mov	ip, #2
	.syntax unified
	sukima820:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L108:
	strb	r3, [sp, #13]
	ldr	r3, [sp, #24]
	strb	r2, [sp, #12]
	str	r3, [sp]
	add	r2, sp, #12
	movs	r3, #2
	bl	furi_hal_i2c_tx
	add	sp, sp, #20
	@ sp needed
	ldr	pc, [sp], #4
	.size	furi_hal_i2c_write_reg_8, .-furi_hal_i2c_write_reg_8
	.section	.text.furi_hal_i2c_write_reg_16,"ax",%progbits
	.align	1
	.global	furi_hal_i2c_write_reg_16
	.syntax unified
	.thumb
	.thumb_func
	.type	furi_hal_i2c_write_reg_16, %function
furi_hal_i2c_write_reg_16:
	@ args = 4, pretend = 0, frame = 8
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r2, r3, r4, lr}
	cbnz	r0, .L110
	mov	ip, #2
	.syntax unified
	sukima851:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L110:
	strb	r2, [sp, #12]
	strb	r3, [sp, #14]
	lsrs	r2, r3, #8
	ldr	r3, [sp, #24]
	strb	r2, [sp, #13]
	str	r3, [sp]
	add	r2, sp, #12
	movs	r3, #3
	bl	furi_hal_i2c_tx
	add	sp, sp, #20
	@ sp needed
	ldr	pc, [sp], #4
	.size	furi_hal_i2c_write_reg_16, .-furi_hal_i2c_write_reg_16
	.section	.text.furi_hal_i2c_write_mem,"ax",%progbits
	.align	1
	.global	furi_hal_i2c_write_mem
	.syntax unified
	.thumb
	.thumb_func
	.type	furi_hal_i2c_write_mem, %function
furi_hal_i2c_write_mem:
	@ args = 8, pretend = 0, frame = 8
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, r8, r9, lr}
	sub	sp, sp, #28
	mov	r5, r1
	ldr	r7, [sp, #60]
	strb	r2, [sp, #23]
	mov	r6, r3
	cbnz	r0, .L112
.L118:
	mov	ip, #2
	.syntax unified
	sukima890:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L112:
	ldr	r3, [r0]
	ldr	r8, [r3, #4]
	cmp	r8, r0
	bne	.L118
	cmp	r7, #0
	beq	.L118
	movs	r4, #0
	movs	r3, #1
	mov	r9, #2
	str	r3, [sp]
	strd	r4, r9, [sp, #4]
	str	r7, [sp, #12]
	add	r3, sp, #23
	mov	r2, r4
	bl	furi_hal_i2c_tx_ext
	cbz	r0, .L115
	ldr	r3, [sp, #56]
	str	r3, [sp]
	strd	r4, r7, [sp, #8]
	str	r9, [sp, #4]
	mov	r3, r6
	mov	r2, r4
	mov	r1, r5
	mov	r0, r8
	bl	furi_hal_i2c_tx_ext
.L115:
	and	r0, r0, #1
	add	sp, sp, #28
	@ sp needed
	pop	{r4, r5, r6, r7, r8, r9, pc}
	.size	furi_hal_i2c_write_mem, .-furi_hal_i2c_write_mem
