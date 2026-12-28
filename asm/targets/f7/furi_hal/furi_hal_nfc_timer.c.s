@ Main firmware build of targets/f7/furi_hal/furi_hal_nfc_timer.c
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
	.file	"furi_hal_nfc_timer.c"
	.text
	.section	.text.furi_hal_nfc_timer_stop,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	furi_hal_nfc_timer_stop, %function
furi_hal_nfc_timer_stop:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	movs	r3, #20
	muls	r0, r3, r0
	ldr	r3, .L6
	ldr	r3, [r3, r0]
	ldr	r2, [r3, #12]
	bic	r2, r2, #1
	str	r2, [r3, #12]
	ldr	r2, [r3]
	bic	r2, r2, #1
	str	r2, [r3]
	movs	r2, #0
	str	r2, [r3, #36]
	str	r2, [r3, #44]
	ldr	r2, [r3, #16]
	lsls	r2, r2, #31
	itt	mi
	mvnmi	r2, #1
	strmi	r2, [r3, #16]
	bx	lr
.L7:
	.align	2
.L6:
	.word	furi_hal_nfc_timers
	.size	furi_hal_nfc_timer_stop, .-furi_hal_nfc_timer_stop
	.global	__aeabi_uldivmod
	.global	__aeabi_ldivmod
	.section	.text.furi_hal_nfc_timer_start_core_ticks,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	furi_hal_nfc_timer_start_core_ticks, %function
furi_hal_nfc_timer_start_core_ticks:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, r8, lr}
	mov	r5, r2
	movs	r2, #20
	muls	r0, r2, r0
	mov	r7, r3
	ldr	r3, .L18
	ldr	r4, [r3, r0]
	adds	r2, r3, r0
	ldr	r3, [r4]
	ands	r8, r3, #1
	beq	.L9
.L17:
	mov	ip, #2
	.syntax unified
	sukima54:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L9:
	ldrb	r0, [r2, #4]	@ zero_extendqisi2
	bl	furi_hal_bus_is_enabled
	cmp	r0, #0
	beq	.L17
	subs	r0, r5, #1
	sbc	r1, r7, #0
	movw	r2, #65535
	movs	r3, #0
	bl	__aeabi_uldivmod
	cmp	r0, #65536
	mov	r6, r0
	bcs	.L17
	adds	r2, r0, #1
	mov	r3, r8
	mov	r0, r5
	mov	r1, r7
	bl	__aeabi_uldivmod
	cmp	r0, #65536
	bcs	.L17
	ldr	r3, [r4, #12]
	bic	r3, r3, #1
	str	r3, [r4, #12]
	str	r6, [r4, #40]
	str	r0, [r4, #44]
	ldr	r3, [r4, #20]
	orr	r3, r3, #1
	str	r3, [r4, #20]
.L13:
	ldr	r3, [r4, #16]
	lsls	r3, r3, #31
	bpl	.L13
	mvn	r3, #1
	str	r3, [r4, #16]
	ldr	r3, [r4, #12]
	orr	r3, r3, #1
	str	r3, [r4, #12]
	ldr	r3, [r4]
	orr	r3, r3, #1
	str	r3, [r4]
	pop	{r4, r5, r6, r7, r8, pc}
.L19:
	.align	2
.L18:
	.word	furi_hal_nfc_timers
	.size	furi_hal_nfc_timer_start_core_ticks, .-furi_hal_nfc_timer_start_core_ticks
	.section	.text.furi_hal_nfc_timer_start_fc,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	furi_hal_nfc_timer_start_fc, %function
furi_hal_nfc_timer_start_fc:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	ldr	r2, .L27
	ldr	r3, .L27+4
	mov	r4, r0
	ldrb	r0, [r2, #5]	@ zero_extendqisi2
	ldrb	r2, [r2, #4]	@ zero_extendqisi2
	ldr	r3, [r3, r0, lsl #2]
	cbnz	r2, .L21
	cbnz	r4, .L22
	ldr	r3, [r3, #4]
.L23:
	cmp	r1, r3
	ble	.L20
	subs	r1, r1, r3
	ldr	r3, .L27+8
	ldr	r2, .L27+12
	ldr	r0, [r3]
	movs	r3, #0
	umull	r0, r1, r1, r0
	bl	__aeabi_uldivmod
	mov	r2, r0
	mov	r3, r1
	mov	r0, r4
	pop	{r4, lr}
	b	furi_hal_nfc_timer_start_core_ticks
.L22:
	ldr	r3, [r3]
	b	.L23
.L21:
	cmp	r2, #1
	bne	.L26
	cmp	r4, #1
	bne	.L26
	ldr	r3, [r3, #28]
	b	.L23
.L26:
	movs	r3, #0
	b	.L23
.L20:
	pop	{r4, pc}
.L28:
	.align	2
.L27:
	.word	furi_hal_nfc
	.word	furi_hal_nfc_tech
	.word	SystemCoreClock
	.word	13560000
	.size	furi_hal_nfc_timer_start_fc, .-furi_hal_nfc_timer_start_fc
	.section	.text.furi_hal_nfc_timer_irq_callback,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	furi_hal_nfc_timer_irq_callback, %function
furi_hal_nfc_timer_irq_callback:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	ldr	r3, [r0]
	ldr	r2, [r3, #16]
	lsls	r2, r2, #31
	bpl	.L29
	mvn	r2, #1
	str	r2, [r3, #16]
	ldrb	r0, [r0, #16]	@ zero_extendqisi2
	b	furi_hal_nfc_event_set
.L29:
	bx	lr
	.size	furi_hal_nfc_timer_irq_callback, .-furi_hal_nfc_timer_irq_callback
	.section	.text.furi_hal_nfc_timers_init,"ax",%progbits
	.align	1
	.global	furi_hal_nfc_timers_init
	.syntax unified
	.thumb
	.thumb_func
	.type	furi_hal_nfc_timers_init, %function
furi_hal_nfc_timers_init:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, r8, lr}
	ldr	r8, .L38+20
	ldr	r5, .L38
	ldr	r6, .L38+4
	ldr	r7, .L38+8
	movs	r4, #2
.L35:
	ldrb	r0, [r8, #4]	@ zero_extendqisi2
	bl	furi_hal_bus_enable
	ldr	r3, [r8]
	ldrb	r0, [r8, #17]	@ zero_extendqisi2
	ldr	r2, [r3]
	orr	r2, r2, #8
	str	r2, [r3]
	ldr	r2, [r3]
	bic	r2, r2, #2
	str	r2, [r3]
	ldr	r2, [r3]
	bic	r2, r2, #112
	str	r2, [r3]
	ldr	r2, [r3, #8]
	ands	r2, r2, r5
	str	r2, [r3, #8]
	mov	r1, r6
	mov	r2, r8
	bl	furi_hal_interrupt_set_isr
	ldr	r3, [r7, #12]
	ldrsb	r2, [r8, #18]
	ubfx	r3, r3, #8, #3
	rsb	r0, r3, #7
	adds	r1, r3, #4
	cmp	r0, #4
	it	cs
	movcs	r0, #4
	cmp	r1, #6
	it	hi
	subhi	r1, r3, #3
	mov	r3, #-1
	lsl	r3, r3, r0
	mvn	r3, r3
	it	ls
	movls	r1, #0
	and	r3, r3, #5
	lsls	r3, r3, r1
	cmp	r2, #0
	lsl	r3, r3, #4
	blt	.L33
	ldr	r1, .L38+12
	adds	r0, r1, r2
	uxtb	r3, r3
	strb	r3, [r0, #768]
	movs	r3, #1
	lsrs	r0, r2, #5
	and	r2, r2, #31
	lsl	r2, r3, r2
	str	r2, [r1, r0, lsl #2]
.L34:
	cmp	r4, #1
	add	r8, r8, #20
	bne	.L37
	pop	{r4, r5, r6, r7, r8, pc}
.L37:
	movs	r4, #1
	b	.L35
.L33:
	ldr	r1, .L38+16
	and	r2, r2, #15
	uxtb	r3, r3
	strb	r3, [r1, r2]
	b	.L34
.L39:
	.align	2
.L38:
	.word	-81928
	.word	furi_hal_nfc_timer_irq_callback
	.word	-536810240
	.word	-536813312
	.word	-536810220
	.word	furi_hal_nfc_timers
	.size	furi_hal_nfc_timers_init, .-furi_hal_nfc_timers_init
	.section	.text.furi_hal_nfc_timers_deinit,"ax",%progbits
	.align	1
	.global	furi_hal_nfc_timers_deinit
	.syntax unified
	.thumb
	.thumb_func
	.type	furi_hal_nfc_timers_deinit, %function
furi_hal_nfc_timers_deinit:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, r8, lr}
	ldr	r4, .L48
	ldr	r7, .L48+4
	movs	r5, #0
	mvn	r6, #1
.L43:
	ldr	r3, [r4]
	ldrb	r0, [r4, #17]	@ zero_extendqisi2
	str	r6, [r3, #16]
	movs	r2, #0
	mov	r1, r2
	bl	furi_hal_interrupt_set_isr
	ldrsb	r3, [r4, #18]
	cmp	r3, #0
	blt	.L41
	lsrs	r2, r3, #5
	movs	r1, #1
	and	r3, r3, #31
	lsls	r1, r1, r3
	add	r3, r2, #32
	str	r1, [r7, r3, lsl #2]
	.syntax unified
	dsb 0xF
	isb 0xF
	.thumb
	.syntax unified
.L41:
	ldrb	r8, [r4, #4]	@ zero_extendqisi2
	mov	r0, r8
	bl	furi_hal_bus_is_enabled
	cbz	r0, .L42
	mov	r0, r8
	bl	furi_hal_bus_disable
.L42:
	adds	r4, r4, #20
	cbz	r5, .L44
	pop	{r4, r5, r6, r7, r8, pc}
.L44:
	movs	r5, #1
	b	.L43
.L49:
	.align	2
.L48:
	.word	furi_hal_nfc_timers
	.word	-536813312
	.size	furi_hal_nfc_timers_deinit, .-furi_hal_nfc_timers_deinit
	.section	.text.furi_hal_nfc_timer_fwt_start,"ax",%progbits
	.align	1
	.global	furi_hal_nfc_timer_fwt_start
	.syntax unified
	.thumb
	.thumb_func
	.type	furi_hal_nfc_timer_fwt_start, %function
furi_hal_nfc_timer_fwt_start:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	mov	r1, r0
	movs	r0, #0
	b	furi_hal_nfc_timer_start_fc
	.size	furi_hal_nfc_timer_fwt_start, .-furi_hal_nfc_timer_fwt_start
	.section	.text.furi_hal_nfc_timer_fwt_stop,"ax",%progbits
	.align	1
	.global	furi_hal_nfc_timer_fwt_stop
	.syntax unified
	.thumb
	.thumb_func
	.type	furi_hal_nfc_timer_fwt_stop, %function
furi_hal_nfc_timer_fwt_stop:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	movs	r0, #0
	b	furi_hal_nfc_timer_stop
	.size	furi_hal_nfc_timer_fwt_stop, .-furi_hal_nfc_timer_fwt_stop
	.section	.text.furi_hal_nfc_timer_block_tx_start,"ax",%progbits
	.align	1
	.global	furi_hal_nfc_timer_block_tx_start
	.syntax unified
	.thumb
	.thumb_func
	.type	furi_hal_nfc_timer_block_tx_start, %function
furi_hal_nfc_timer_block_tx_start:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	mov	r1, r0
	movs	r0, #1
	b	furi_hal_nfc_timer_start_fc
	.size	furi_hal_nfc_timer_block_tx_start, .-furi_hal_nfc_timer_block_tx_start
	.section	.text.furi_hal_nfc_timer_block_tx_start_us,"ax",%progbits
	.align	1
	.global	furi_hal_nfc_timer_block_tx_start_us
	.syntax unified
	.thumb
	.thumb_func
	.type	furi_hal_nfc_timer_block_tx_start_us, %function
furi_hal_nfc_timer_block_tx_start_us:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	ldr	r3, .L54
	ldr	r2, .L54+4
	ldr	r3, [r3]
	udiv	r2, r3, r2
	movs	r3, #0
	muls	r2, r0, r2
	movs	r0, #1
	b	furi_hal_nfc_timer_start_core_ticks
.L55:
	.align	2
.L54:
	.word	SystemCoreClock
	.word	1000000
	.size	furi_hal_nfc_timer_block_tx_start_us, .-furi_hal_nfc_timer_block_tx_start_us
	.section	.text.furi_hal_nfc_timer_block_tx_stop,"ax",%progbits
	.align	1
	.global	furi_hal_nfc_timer_block_tx_stop
	.syntax unified
	.thumb
	.thumb_func
	.type	furi_hal_nfc_timer_block_tx_stop, %function
furi_hal_nfc_timer_block_tx_stop:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	movs	r0, #1
	b	furi_hal_nfc_timer_stop
	.size	furi_hal_nfc_timer_block_tx_stop, .-furi_hal_nfc_timer_block_tx_stop
	.section	.text.furi_hal_nfc_timer_block_tx_is_running,"ax",%progbits
	.align	1
	.global	furi_hal_nfc_timer_block_tx_is_running
	.syntax unified
	.thumb
	.thumb_func
	.type	furi_hal_nfc_timer_block_tx_is_running, %function
furi_hal_nfc_timer_block_tx_is_running:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	ldr	r3, .L58
	ldr	r0, [r3]
	and	r0, r0, #1
	bx	lr
.L59:
	.align	2
.L58:
	.word	1073825792
	.size	furi_hal_nfc_timer_block_tx_is_running, .-furi_hal_nfc_timer_block_tx_is_running
	.section	.rodata.furi_hal_nfc_timers,"a"
	.align	2
	.type	furi_hal_nfc_timers, %object
	.size	furi_hal_nfc_timers, 40
furi_hal_nfc_timers:
	.word	1073818624
	.byte	36
	.space	11
	.byte	4
	.byte	2
	.byte	25
	.space	1
	.word	1073825792
	.byte	40
	.space	11
	.byte	8
	.byte	0
	.byte	26
	.space	1
