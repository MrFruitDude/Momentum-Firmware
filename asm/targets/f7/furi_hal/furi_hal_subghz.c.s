@ Main firmware build of targets/f7/furi_hal/furi_hal_subghz.c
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
	.file	"furi_hal_subghz.c"
	.text
	.section	.text.furi_hal_subghz_stop_debug,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	furi_hal_subghz_stop_debug, %function
furi_hal_subghz_stop_debug:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, lr}
	ldr	r3, .L4
	ldr	r0, [r3, #4]
	cbz	r0, .L2
	ldr	r0, [r3, #4]
	movs	r3, #0
	mov	r2, r3
	movs	r1, #5
	bl	furi_hal_gpio_init
	movs	r0, #1
.L2:
	pop	{r3, pc}
.L5:
	.align	2
.L4:
	.word	furi_hal_subghz
	.size	furi_hal_subghz_stop_debug, .-furi_hal_subghz_stop_debug
	.section	.text.furi_hal_subghz_load_patable.part.0,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	furi_hal_subghz_load_patable.part.0, %function
furi_hal_subghz_load_patable.part.0:
	@ Volatile: function does not return.
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, lr}
	mov	ip, #2
	.syntax unified
	sukima36:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
	.size	furi_hal_subghz_load_patable.part.0, .-furi_hal_subghz_load_patable.part.0
	.thumb_set furi_hal_subghz_tx.part.0,furi_hal_subghz_load_patable.part.0
	.thumb_set furi_hal_subghz_rx.part.0,furi_hal_subghz_load_patable.part.0
	.thumb_set furi_hal_subghz_idle.part.0,furi_hal_subghz_load_patable.part.0
	.section	.text.furi_hal_subghz_async_tx_refill,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	furi_hal_subghz_async_tx_refill, %function
furi_hal_subghz_async_tx_refill:
	@ args = 0, pretend = 0, frame = 8
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r4, r5, r6, r7, r8, lr}
	ldr	r3, .L37
	ldrb	r3, [r3]	@ zero_extendqisi2
	cmp	r3, #4
	mov	r5, r0
	mov	r6, r1
	bne	.L36
	ldr	r4, .L37+4
.L8:
	ldrb	r3, [r4, #32]	@ zero_extendqisi2
	cmp	r3, #1
	beq	.L26
	ldr	r7, [r4, #4]
	mov	r8, #2
.L17:
	ldr	r0, [r4, #8]
	blx	r7
	cmp	r0, #1073741824
	ubfx	r1, r0, #0, #30
	bcs	.L10
	ldrb	r2, [r4, #33]	@ zero_extendqisi2
	movs	r3, #1
	strb	r3, [r4, #32]
	cbz	r2, .L9
	ldr	r2, [r4, #36]
.L9:
	str	r2, [sp, #4]
	ldr	r3, [sp, #4]
	cmp	r3, #0
	bne	.L18
	str	r3, [r5]
	add	r3, r3, #1073741824
	add	r3, r3, #132096
	ldr	r2, [r3, #8]
	bic	r2, r2, #4
	str	r2, [r3, #8]
	ldr	r2, [r3, #8]
	bic	r2, r2, #2
	str	r2, [r3, #8]
	ldr	r2, [r3]
	lsls	r1, r2, #29
	itt	mi
	movmi	r2, #4
	strmi	r2, [r3, #4]
	ldr	r2, [r3]
	lsls	r2, r2, #30
	bpl	.L7
	movs	r2, #2
	str	r2, [r3, #4]
.L7:
	add	sp, sp, #8
	@ sp needed
	pop	{r4, r5, r6, r7, r8, pc}
.L36:
	mov	ip, #2
	.syntax unified
	sukima118:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L10:
	ubfx	r3, r0, #24, #8
	and	r3, r3, #192
	cmp	r3, #192
	bne	.L12
	ldrb	r3, [r4, #33]	@ zero_extendqisi2
	ldr	r2, [r4, #36]
	eor	r3, r3, #1
	strb	r3, [r4, #33]
	movs	r3, #0
	addw	r2, r2, #999
	str	r3, [r4, #36]
	b	.L9
.L12:
	ubfx	r3, r0, #24, #8
	and	r3, r3, #192
	sub	r0, r3, #128
	ldrb	r2, [r4, #32]	@ zero_extendqisi2
	rsbs	r3, r0, #0
	adcs	r3, r3, r0
	cbnz	r2, .L13
	ldrb	r0, [r4, #33]	@ zero_extendqisi2
	cmp	r0, r3
	beq	.L17
	strb	r8, [r4, #32]
	strb	r3, [r4, #33]
	str	r2, [r4, #36]
.L15:
	ldrb	r0, [r4, #33]	@ zero_extendqisi2
	ldr	r2, [r4, #36]
	cmp	r0, r3
	bne	.L16
	add	r2, r2, r1
	str	r2, [r4, #36]
	b	.L17
.L13:
	cmp	r2, #2
	bne	.L17
	b	.L15
.L16:
	strb	r3, [r4, #33]
	str	r1, [r4, #36]
	b	.L9
.L26:
	movs	r2, #0
	b	.L9
.L18:
	ldr	r3, [sp, #4]
	cmp	r3, #2
	it	hi
	ldrhi	r3, [sp, #4]
	ldr	r1, [sp, #4]
	ite	hi
	addhi	r3, r3, #-1
	movls	r3, #1
	subs	r6, r6, #1
	str	r3, [r5], #4
	lsls	r3, r6, #31
	bpl	.L23
	ldrd	r3, r2, [r4, #16]
	adds	r3, r3, r1
	adc	r2, r2, #0
	strd	r3, r2, [r4, #16]
	b	.L8
.L23:
	ldrd	r3, r2, [r4, #24]
	adds	r3, r3, r1
	adc	r2, r2, #0
	strd	r3, r2, [r4, #24]
	cmp	r6, #0
	bne	.L8
	b	.L7
.L38:
	.align	2
.L37:
	.word	furi_hal_subghz
	.word	furi_hal_subghz_async_tx
	.size	furi_hal_subghz_async_tx_refill, .-furi_hal_subghz_async_tx_refill
	.section	.text.furi_hal_subghz_capture_ISR,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	furi_hal_subghz_capture_ISR, %function
furi_hal_subghz_capture_ISR:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	mov	r3, #1073741824
	push	{r4, lr}
	ldr	r2, [r3, #16]
	lsls	r1, r2, #30
	bpl	.L41
	mvn	r2, #2
	str	r2, [r3, #16]
	ldr	r2, .L60
	ldr	r3, [r3, #52]
	ldr	r1, .L60+4
	str	r3, [r2]
	ldr	r3, [r1]
	cbz	r3, .L41
	ldr	r3, .L60+8
	ldr	r0, [r3, #4]
	cbz	r0, .L43
	ldr	r3, [r3, #4]
	ldr	r0, [r3]
	ldrh	r3, [r3, #4]
	lsls	r3, r3, #16
	str	r3, [r0, #24]
.L43:
	ldr	r3, [r1]
	ldr	r1, [r2]
	ldr	r2, .L60+12
	movs	r0, #1
	ldr	r2, [r2]
	blx	r3
.L41:
	mov	r3, #1073741824
	ldr	r2, [r3, #16]
	lsls	r2, r2, #29
	bpl	.L39
	mvn	r2, #4
	str	r2, [r3, #16]
	ldr	r3, .L60+4
	ldr	r2, [r3]
	cbz	r2, .L39
	ldr	r2, .L60+8
	ldr	r1, [r2, #4]
	cbz	r1, .L47
	ldr	r2, [r2, #4]
	ldr	r1, [r2]
	ldrh	r2, [r2, #4]
	str	r2, [r1, #24]
.L47:
	mov	r2, #1073741824
	ldr	r3, [r3]
	ldr	r0, [r2, #56]
	ldr	r2, .L60
	ldr	r1, [r2]
	ldr	r2, .L60+12
	subs	r1, r0, r1
	pop	{r4, lr}
	ldr	r2, [r2]
	movs	r0, #0
	bx	r3	@ indirect register sibling call
.L39:
	pop	{r4, pc}
.L61:
	.align	2
.L60:
	.word	furi_hal_subghz_capture_delta_duration
	.word	furi_hal_subghz_capture_callback
	.word	furi_hal_subghz
	.word	furi_hal_subghz_capture_callback_context
	.size	furi_hal_subghz_capture_ISR, .-furi_hal_subghz_capture_ISR
	.section	.text.furi_hal_subghz_async_tx_dma_isr,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	furi_hal_subghz_async_tx_dma_isr, %function
furi_hal_subghz_async_tx_dma_isr:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	ldr	r3, .L69
	ldrb	r3, [r3]	@ zero_extendqisi2
	cmp	r3, #4
	uxtb	r2, r3
	beq	.L63
	mov	ip, #2
	.syntax unified
	sukima333:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L63:
	ldr	r4, .L69+4
	ldr	r3, [r4]
	lsls	r1, r3, #29
	bpl	.L64
	ldr	r3, .L69+8
	str	r2, [r4, #4]
	ldr	r0, [r3]
	movs	r1, #128
	bl	furi_hal_subghz_async_tx_refill
.L64:
	ldr	r3, [r4]
	lsls	r3, r3, #30
	bpl	.L62
	movs	r3, #2
	str	r3, [r4, #4]
	ldr	r3, .L69+8
	ldr	r0, [r3]
	pop	{r4, lr}
	movs	r1, #128
	add	r0, r0, #512
	b	furi_hal_subghz_async_tx_refill
.L62:
	pop	{r4, pc}
.L70:
	.align	2
.L69:
	.word	furi_hal_subghz
	.word	1073873920
	.word	furi_hal_subghz_async_tx
	.size	furi_hal_subghz_async_tx_dma_isr, .-furi_hal_subghz_async_tx_dma_isr
	.section	.text.furi_hal_subghz_start_debug,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	furi_hal_subghz_start_debug, %function
furi_hal_subghz_start_debug:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, lr}
	ldr	r3, .L74
	ldr	r0, [r3, #4]
	cbz	r0, .L72
	ldr	r2, [r3, #4]
	ldr	r1, [r2]
	ldrh	r2, [r2, #4]
	lsls	r2, r2, #16
	str	r2, [r1, #24]
	ldr	r0, [r3, #4]
	movs	r2, #0
	movs	r3, #3
	movs	r1, #1
	bl	furi_hal_gpio_init
	movs	r0, #1
.L72:
	pop	{r3, pc}
.L75:
	.align	2
.L74:
	.word	furi_hal_subghz
	.size	furi_hal_subghz_start_debug, .-furi_hal_subghz_start_debug
	.section	.text.furi_hal_subghz_get_rolling_counter_mult,"ax",%progbits
	.align	1
	.global	furi_hal_subghz_get_rolling_counter_mult
	.syntax unified
	.thumb
	.thumb_func
	.type	furi_hal_subghz_get_rolling_counter_mult, %function
furi_hal_subghz_get_rolling_counter_mult:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	ldr	r3, .L77
	ldr	r0, [r3, #8]
	bx	lr
.L78:
	.align	2
.L77:
	.word	furi_hal_subghz
	.size	furi_hal_subghz_get_rolling_counter_mult, .-furi_hal_subghz_get_rolling_counter_mult
	.section	.text.furi_hal_subghz_set_rolling_counter_mult,"ax",%progbits
	.align	1
	.global	furi_hal_subghz_set_rolling_counter_mult
	.syntax unified
	.thumb
	.thumb_func
	.type	furi_hal_subghz_set_rolling_counter_mult, %function
furi_hal_subghz_set_rolling_counter_mult:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	ldr	r3, .L80
	str	r0, [r3, #8]
	bx	lr
.L81:
	.align	2
.L80:
	.word	furi_hal_subghz
	.size	furi_hal_subghz_set_rolling_counter_mult, .-furi_hal_subghz_set_rolling_counter_mult
	.section	.text.furi_hal_subghz_set_extended_range,"ax",%progbits
	.align	1
	.global	furi_hal_subghz_set_extended_range
	.syntax unified
	.thumb
	.thumb_func
	.type	furi_hal_subghz_set_extended_range, %function
furi_hal_subghz_set_extended_range:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	ldr	r2, .L83
	ldrb	r3, [r2, #12]	@ zero_extendqisi2
	bfi	r3, r0, #0, #1
	strb	r3, [r2, #12]
	bx	lr
.L84:
	.align	2
.L83:
	.word	furi_hal_subghz
	.size	furi_hal_subghz_set_extended_range, .-furi_hal_subghz_set_extended_range
	.section	.text.furi_hal_subghz_get_extended_range,"ax",%progbits
	.align	1
	.global	furi_hal_subghz_get_extended_range
	.syntax unified
	.thumb
	.thumb_func
	.type	furi_hal_subghz_get_extended_range, %function
furi_hal_subghz_get_extended_range:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	ldr	r3, .L86
	ldrb	r0, [r3, #12]	@ zero_extendqisi2
	and	r0, r0, #1
	bx	lr
.L87:
	.align	2
.L86:
	.word	furi_hal_subghz
	.size	furi_hal_subghz_get_extended_range, .-furi_hal_subghz_get_extended_range
	.section	.text.furi_hal_subghz_set_bypass_region,"ax",%progbits
	.align	1
	.global	furi_hal_subghz_set_bypass_region
	.syntax unified
	.thumb
	.thumb_func
	.type	furi_hal_subghz_set_bypass_region, %function
furi_hal_subghz_set_bypass_region:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	ldr	r2, .L89
	ldrb	r3, [r2, #12]	@ zero_extendqisi2
	bfi	r3, r0, #1, #1
	strb	r3, [r2, #12]
	bx	lr
.L90:
	.align	2
.L89:
	.word	furi_hal_subghz
	.size	furi_hal_subghz_set_bypass_region, .-furi_hal_subghz_set_bypass_region
	.section	.text.furi_hal_subghz_get_bypass_region,"ax",%progbits
	.align	1
	.global	furi_hal_subghz_get_bypass_region
	.syntax unified
	.thumb
	.thumb_func
	.type	furi_hal_subghz_get_bypass_region, %function
furi_hal_subghz_get_bypass_region:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	ldr	r3, .L92
	ldrb	r0, [r3, #12]	@ zero_extendqisi2
	ubfx	r0, r0, #1, #1
	bx	lr
.L93:
	.align	2
.L92:
	.word	furi_hal_subghz
	.size	furi_hal_subghz_get_bypass_region, .-furi_hal_subghz_get_bypass_region
	.section	.text.furi_hal_subghz_set_async_mirror_pin,"ax",%progbits
	.align	1
	.global	furi_hal_subghz_set_async_mirror_pin
	.syntax unified
	.thumb
	.thumb_func
	.type	furi_hal_subghz_set_async_mirror_pin, %function
furi_hal_subghz_set_async_mirror_pin:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	ldr	r3, .L95
	str	r0, [r3, #4]
	bx	lr
.L96:
	.align	2
.L95:
	.word	furi_hal_subghz
	.size	furi_hal_subghz_set_async_mirror_pin, .-furi_hal_subghz_set_async_mirror_pin
	.section	.text.furi_hal_subghz_get_data_gpio,"ax",%progbits
	.align	1
	.global	furi_hal_subghz_get_data_gpio
	.syntax unified
	.thumb
	.thumb_func
	.type	furi_hal_subghz_get_data_gpio, %function
furi_hal_subghz_get_data_gpio:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	ldr	r0, .L98
	bx	lr
.L99:
	.align	2
.L98:
	.word	gpio_cc1101_g0
	.size	furi_hal_subghz_get_data_gpio, .-furi_hal_subghz_get_data_gpio
	.section	.rodata.furi_hal_subghz_init.str1.1,"aMS",%progbits,1
@ Furi log format
.LC0:
	.ascii	"Init OK\000"
.LC1:
	.ascii	"FuriHalSubGhz\000"
@ Furi log format
.LC2:
	.ascii	"Init Fail\000"
	.section	.text.furi_hal_subghz_init,"ax",%progbits
	.align	1
	.global	furi_hal_subghz_init
	.syntax unified
	.thumb
	.thumb_func
	.type	furi_hal_subghz_init, %function
furi_hal_subghz_init:
	@ args = 0, pretend = 0, frame = 8
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r2, r4, r5, r6, r7, lr}
	ldr	r5, .L120
	ldrb	r3, [r5]	@ zero_extendqisi2
	and	r4, r3, #255
	cbz	r3, .L101
	mov	ip, #2
	.syntax unified
	sukima571:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L101:
	movs	r3, #1
	ldr	r0, .L120+4
	strb	r3, [r5]
	bl	furi_hal_spi_acquire
	mov	r3, r4
	mov	r2, r4
	movs	r1, #5
	ldr	r0, .L120+8
	bl	furi_hal_gpio_init
	ldr	r0, .L120+4
	bl	cc1101_reset
	movs	r2, #46
	movs	r1, #2
	ldr	r0, .L120+4
	bl	cc1101_write_reg
	mov	r3, r4
	mov	r2, r4
	mov	r1, r4
	ldr	r0, .L120+8
	mov	r4, sp
	bl	furi_hal_gpio_init
	movw	r1, #10000
	mov	r0, r4
	bl	furi_hal_cortex_timer_get
	ldr	r0, .L120+4
	movs	r2, #47
	movs	r1, #2
	bl	cc1101_write_reg
	ldr	r3, .L120+8
	ldr	r7, [r3]
	ldrh	r6, [r3, #4]
.L103:
	ldr	r3, [r7, #16]
	tst	r3, r6
	beq	.L102
	ldm	r4, {r0, r1}
	bl	furi_hal_cortex_timer_is_expired
	cmp	r0, #0
	beq	.L103
.L102:
	ldr	r3, [r7, #16]
	tst	r6, r3
	bne	.L107
	movw	r1, #10000
	mov	r0, r4
	bl	furi_hal_cortex_timer_get
	ldr	r0, .L120+4
	movs	r2, #111
	movs	r1, #2
	bl	cc1101_write_reg
.L106:
	ldr	r3, [r7, #16]
	tst	r6, r3
	bne	.L105
	ldm	r4, {r0, r1}
	bl	furi_hal_cortex_timer_is_expired
	cmp	r0, #0
	beq	.L106
.L105:
	ldr	r3, [r7, #16]
	tst	r6, r3
	beq	.L107
	movs	r2, #46
	movs	r1, #2
	ldr	r0, .L120+4
	bl	cc1101_write_reg
	movs	r3, #0
	mov	r2, r3
	ldr	r0, .L120+8
	movs	r1, #5
	bl	furi_hal_gpio_init
	movs	r3, #0
	mov	r2, r3
	ldr	r0, .L120+12
	movs	r1, #1
	bl	furi_hal_gpio_init
	movs	r2, #47
	movs	r1, #0
	ldr	r0, .L120+4
	bl	cc1101_write_reg
	ldr	r0, .L120+4
	bl	cc1101_shutdown
	movs	r3, #2
	strb	r3, [r5]
.L107:
	ldr	r0, .L120+4
	bl	furi_hal_spi_release
	ldrb	r3, [r5]	@ zero_extendqisi2
	cmp	r3, #2
	ittee	eq
	ldreq	r2, .L120+16
	ldreq	r1, .L120+20
	ldrne	r2, .L120+24
	ldrne	r1, .L120+20
	ite	eq
	moveq	r0, #4
	movne	r0, #2
	add	sp, sp, #12
	@ sp needed
	pop	{r4, r5, r6, r7, lr}
	b	furi_log_print_format
.L121:
	.align	2
.L120:
	.word	furi_hal_subghz
	.word	furi_hal_spi_bus_handle_subghz
	.word	gpio_cc1101_g0
	.word	gpio_rf_sw_0
	.word	.LC0
	.word	.LC1
	.word	.LC2
	.size	furi_hal_subghz_init, .-furi_hal_subghz_init
	.section	.text.furi_hal_subghz_sleep,"ax",%progbits
	.align	1
	.global	furi_hal_subghz_sleep
	.syntax unified
	.thumb
	.thumb_func
	.type	furi_hal_subghz_sleep, %function
furi_hal_subghz_sleep:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	ldr	r3, .L124
	ldrb	r3, [r3]	@ zero_extendqisi2
	cmp	r3, #2
	uxtb	r4, r3
	beq	.L123
	mov	ip, #2
	.syntax unified
	sukima719:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L123:
	ldr	r0, .L124+4
	bl	furi_hal_spi_acquire
	ldr	r0, .L124+4
	bl	cc1101_switch_to_idle
	mov	r1, r4
	movs	r2, #46
	ldr	r0, .L124+4
	bl	cc1101_write_reg
	movs	r3, #0
	ldr	r0, .L124+8
	mov	r2, r3
	movs	r1, #5
	bl	furi_hal_gpio_init
	ldr	r0, .L124+4
	bl	cc1101_shutdown
	pop	{r4, lr}
	ldr	r0, .L124+4
	b	furi_hal_spi_release
.L125:
	.align	2
.L124:
	.word	furi_hal_subghz
	.word	furi_hal_spi_bus_handle_subghz
	.word	gpio_cc1101_g0
	.size	furi_hal_subghz_sleep, .-furi_hal_subghz_sleep
	.section	.rodata.furi_hal_subghz_dump_state.str1.1,"aMS",%progbits,1
.LC3:
	.ascii	"[furi_hal_subghz] cc1101 chip %d, version %d\015\012"
	.ascii	"\000"
	.section	.text.furi_hal_subghz_dump_state,"ax",%progbits
	.align	1
	.global	furi_hal_subghz_dump_state
	.syntax unified
	.thumb
	.thumb_func
	.type	furi_hal_subghz_dump_state, %function
furi_hal_subghz_dump_state:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, lr}
	ldr	r4, .L127
	mov	r0, r4
	bl	furi_hal_spi_acquire
	mov	r0, r4
	bl	cc1101_get_partnumber
	mov	r5, r0
	mov	r0, r4
	bl	cc1101_get_version
	mov	r1, r5
	mov	r2, r0
	ldr	r0, .L127+4
	bl	printf
	mov	r0, r4
	pop	{r3, r4, r5, lr}
	b	furi_hal_spi_release
.L128:
	.align	2
.L127:
	.word	furi_hal_spi_bus_handle_subghz
	.word	.LC3
	.size	furi_hal_subghz_dump_state, .-furi_hal_subghz_dump_state
	.section	.text.furi_hal_subghz_load_patable,"ax",%progbits
	.align	1
	.global	furi_hal_subghz_load_patable
	.syntax unified
	.thumb
	.thumb_func
	.type	furi_hal_subghz_load_patable, %function
furi_hal_subghz_load_patable:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	mov	r4, r0
	cbnz	r0, .L130
	bl	furi_hal_subghz_load_patable.part.0
.L130:
	ldr	r0, .L131
	bl	furi_hal_spi_acquire
	ldr	r0, .L131
	mov	r1, r4
	bl	cc1101_set_pa_table
	pop	{r4, lr}
	ldr	r0, .L131
	b	furi_hal_spi_release
.L132:
	.align	2
.L131:
	.word	furi_hal_spi_bus_handle_subghz
	.size	furi_hal_subghz_load_patable, .-furi_hal_subghz_load_patable
	.section	.text.furi_hal_subghz_write_packet,"ax",%progbits
	.align	1
	.global	furi_hal_subghz_write_packet
	.syntax unified
	.thumb
	.thumb_func
	.type	furi_hal_subghz_write_packet, %function
furi_hal_subghz_write_packet:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, lr}
	mov	r4, r1
	mov	r5, r0
	cbnz	r0, .L134
.L136:
	mov	ip, #2
	.syntax unified
	sukima827:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L134:
	cmp	r1, #0
	beq	.L136
	ldr	r0, .L137
	bl	furi_hal_spi_acquire
	ldr	r0, .L137
	bl	cc1101_flush_tx
	mov	r2, r4
	movs	r1, #63
	ldr	r0, .L137
	bl	cc1101_write_reg
	mov	r2, r4
	mov	r1, r5
	ldr	r0, .L137
	bl	cc1101_write_fifo
	pop	{r3, r4, r5, lr}
	ldr	r0, .L137
	b	furi_hal_spi_release
.L138:
	.align	2
.L137:
	.word	furi_hal_spi_bus_handle_subghz
	.size	furi_hal_subghz_write_packet, .-furi_hal_subghz_write_packet
	.section	.text.furi_hal_subghz_flush_rx,"ax",%progbits
	.align	1
	.global	furi_hal_subghz_flush_rx
	.syntax unified
	.thumb
	.thumb_func
	.type	furi_hal_subghz_flush_rx, %function
furi_hal_subghz_flush_rx:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	ldr	r4, .L140
	mov	r0, r4
	bl	furi_hal_spi_acquire
	mov	r0, r4
	bl	cc1101_flush_rx
	mov	r0, r4
	pop	{r4, lr}
	b	furi_hal_spi_release
.L141:
	.align	2
.L140:
	.word	furi_hal_spi_bus_handle_subghz
	.size	furi_hal_subghz_flush_rx, .-furi_hal_subghz_flush_rx
	.section	.text.furi_hal_subghz_flush_tx,"ax",%progbits
	.align	1
	.global	furi_hal_subghz_flush_tx
	.syntax unified
	.thumb
	.thumb_func
	.type	furi_hal_subghz_flush_tx, %function
furi_hal_subghz_flush_tx:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	ldr	r4, .L143
	mov	r0, r4
	bl	furi_hal_spi_acquire
	mov	r0, r4
	bl	cc1101_flush_tx
	mov	r0, r4
	pop	{r4, lr}
	b	furi_hal_spi_release
.L144:
	.align	2
.L143:
	.word	furi_hal_spi_bus_handle_subghz
	.size	furi_hal_subghz_flush_tx, .-furi_hal_subghz_flush_tx
	.section	.text.furi_hal_subghz_rx_pipe_not_empty,"ax",%progbits
	.align	1
	.global	furi_hal_subghz_rx_pipe_not_empty
	.syntax unified
	.thumb
	.thumb_func
	.type	furi_hal_subghz_rx_pipe_not_empty, %function
furi_hal_subghz_rx_pipe_not_empty:
	@ args = 0, pretend = 0, frame = 8
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r4, lr}
	ldr	r4, .L146
	mov	r0, r4
	bl	furi_hal_spi_acquire
	add	r2, sp, #4
	movs	r1, #123
	mov	r0, r4
	bl	cc1101_read_reg
	mov	r0, r4
	bl	furi_hal_spi_release
	ldrb	r0, [sp, #4]	@ zero_extendqisi2
	ands	r0, r0, #127
	it	ne
	movne	r0, #1
	add	sp, sp, #8
	@ sp needed
	pop	{r4, pc}
.L147:
	.align	2
.L146:
	.word	furi_hal_spi_bus_handle_subghz
	.size	furi_hal_subghz_rx_pipe_not_empty, .-furi_hal_subghz_rx_pipe_not_empty
	.section	.text.furi_hal_subghz_is_rx_data_crc_valid,"ax",%progbits
	.align	1
	.global	furi_hal_subghz_is_rx_data_crc_valid
	.syntax unified
	.thumb
	.thumb_func
	.type	furi_hal_subghz_is_rx_data_crc_valid, %function
furi_hal_subghz_is_rx_data_crc_valid:
	@ args = 0, pretend = 0, frame = 8
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r4, lr}
	ldr	r4, .L149
	mov	r0, r4
	bl	furi_hal_spi_acquire
	add	r2, sp, #4
	movs	r1, #115
	mov	r0, r4
	bl	cc1101_read_reg
	mov	r0, r4
	bl	furi_hal_spi_release
	ldrb	r0, [sp, #4]	@ zero_extendqisi2
	lsrs	r0, r0, #7
	add	sp, sp, #8
	@ sp needed
	pop	{r4, pc}
.L150:
	.align	2
.L149:
	.word	furi_hal_spi_bus_handle_subghz
	.size	furi_hal_subghz_is_rx_data_crc_valid, .-furi_hal_subghz_is_rx_data_crc_valid
	.section	.text.furi_hal_subghz_read_packet,"ax",%progbits
	.align	1
	.global	furi_hal_subghz_read_packet
	.syntax unified
	.thumb
	.thumb_func
	.type	furi_hal_subghz_read_packet, %function
furi_hal_subghz_read_packet:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, lr}
	mov	r5, r1
	mov	r4, r0
	cbnz	r0, .L152
.L154:
	mov	ip, #2
	.syntax unified
	sukima986:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L152:
	cmp	r1, #0
	beq	.L154
	ldr	r0, .L155
	bl	furi_hal_spi_acquire
	mov	r2, r5
	mov	r1, r4
	ldr	r0, .L155
	bl	cc1101_read_fifo
	pop	{r3, r4, r5, lr}
	ldr	r0, .L155
	b	furi_hal_spi_release
.L156:
	.align	2
.L155:
	.word	furi_hal_spi_bus_handle_subghz
	.size	furi_hal_subghz_read_packet, .-furi_hal_subghz_read_packet
	.section	.text.furi_hal_subghz_shutdown,"ax",%progbits
	.align	1
	.global	furi_hal_subghz_shutdown
	.syntax unified
	.thumb
	.thumb_func
	.type	furi_hal_subghz_shutdown, %function
furi_hal_subghz_shutdown:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	ldr	r4, .L158
	mov	r0, r4
	bl	furi_hal_spi_acquire
	mov	r0, r4
	bl	cc1101_shutdown
	mov	r0, r4
	pop	{r4, lr}
	b	furi_hal_spi_release
.L159:
	.align	2
.L158:
	.word	furi_hal_spi_bus_handle_subghz
	.size	furi_hal_subghz_shutdown, .-furi_hal_subghz_shutdown
	.section	.text.furi_hal_subghz_reset,"ax",%progbits
	.align	1
	.global	furi_hal_subghz_reset
	.syntax unified
	.thumb
	.thumb_func
	.type	furi_hal_subghz_reset, %function
furi_hal_subghz_reset:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	ldr	r4, .L161
	mov	r0, r4
	bl	furi_hal_spi_acquire
	movs	r3, #0
	mov	r2, r3
	movs	r1, #5
	ldr	r0, .L161+4
	bl	furi_hal_gpio_init
	mov	r0, r4
	bl	cc1101_switch_to_idle
	mov	r0, r4
	bl	cc1101_reset
	mov	r0, r4
	movs	r2, #46
	movs	r1, #2
	bl	cc1101_write_reg
	mov	r0, r4
	pop	{r4, lr}
	b	furi_hal_spi_release
.L162:
	.align	2
.L161:
	.word	furi_hal_spi_bus_handle_subghz
	.word	gpio_cc1101_g0
	.size	furi_hal_subghz_reset, .-furi_hal_subghz_reset
	.section	.rodata.furi_hal_subghz_load_custom_preset.str1.1,"aMS",%progbits,1
@ Furi log format
.LC4:
	.ascii	"Loading custom preset\000"
@ Furi log format
.LC5:
	.ascii	"Reg[%lu]: %02X=%02X\000"
@ Furi log format
.LC6:
	.ascii	"PA[%u]:  %02X\000"
	.section	.text.furi_hal_subghz_load_custom_preset,"ax",%progbits
	.align	1
	.global	furi_hal_subghz_load_custom_preset
	.syntax unified
	.thumb
	.thumb_func
	.type	furi_hal_subghz_load_custom_preset, %function
furi_hal_subghz_load_custom_preset:
	@ args = 0, pretend = 0, frame = 8
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r2, r3, r4, r5, r6, r7, r8, lr}
	mov	r5, r0
	cbnz	r0, .L164
	mov	ip, #2
	.syntax unified
	sukima1079:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L164:
	bl	furi_hal_subghz_reset
	movs	r6, #0
	ldr	r0, .L173
	ldr	r8, .L173
	bl	furi_hal_spi_acquire
	strd	r6, r6, [sp, #8]
	subs	r7, r5, #1
.L165:
	ldrb	r4, [r5, r6]	@ zero_extendqisi2
	adds	r6, r6, #2
	cbnz	r4, .L166
	ldr	r0, .L173
	bl	furi_hal_spi_release
	adds	r2, r5, r6
	ldr	r0, [r5, r6]	@ unaligned
	ldr	r1, [r2, #4]	@ unaligned
	add	r3, sp, #8
	stmia	r3!, {r0, r1}
	add	r0, sp, #8
	bl	furi_hal_subghz_load_patable
	movs	r0, #1
	bl	furi_hal_rtc_is_flag_set
	cbz	r0, .L163
	ldr	r2, .L173+4
	ldr	r1, .L173+8
	ldr	r7, .L173+12
	ldr	r8, .L173+8
	movs	r0, #5
	bl	furi_log_print_format
	adds	r6, r5, #1
.L168:
	ldrb	r3, [r5, r4]	@ zero_extendqisi2
	cbnz	r3, .L169
	ldr	r7, .L173+16
	ldr	r8, .L173+8
	uxtb	r6, r4
	adds	r4, r4, #10
.L170:
	cmp	r6, r4
	bcc	.L171
.L163:
	add	sp, sp, #16
	@ sp needed
	pop	{r4, r5, r6, r7, r8, pc}
.L166:
	ldrb	r2, [r7, r6]	@ zero_extendqisi2
	mov	r1, r4
	mov	r0, r8
	bl	cc1101_write_reg
	b	.L165
.L169:
	ldrb	r2, [r6, r4]	@ zero_extendqisi2
	mov	r1, r8
	strd	r3, r2, [sp]
	movs	r0, #5
	mov	r3, r4
	mov	r2, r7
	bl	furi_log_print_format
	adds	r4, r4, #2
	b	.L168
.L171:
	ldrb	r3, [r5, r6]	@ zero_extendqisi2
	str	r3, [sp]
	mov	r2, r7
	mov	r3, r6
	mov	r1, r8
	movs	r0, #5
	adds	r6, r6, #1
	bl	furi_log_print_format
	uxtb	r6, r6
	b	.L170
.L174:
	.align	2
.L173:
	.word	furi_hal_spi_bus_handle_subghz
	.word	.LC4
	.word	.LC1
	.word	.LC5
	.word	.LC6
	.size	furi_hal_subghz_load_custom_preset, .-furi_hal_subghz_load_custom_preset
	.section	.text.furi_hal_subghz_load_registers,"ax",%progbits
	.align	1
	.global	furi_hal_subghz_load_registers
	.syntax unified
	.thumb
	.thumb_func
	.type	furi_hal_subghz_load_registers, %function
furi_hal_subghz_load_registers:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, lr}
	mov	r4, r0
	cbnz	r0, .L176
	mov	ip, #2
	.syntax unified
	sukima1198:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L176:
	bl	furi_hal_subghz_reset
	ldr	r0, .L179
	ldr	r5, .L179
	bl	furi_hal_spi_acquire
	adds	r4, r4, #1
.L177:
	ldrb	r1, [r4, #-1]	@ zero_extendqisi2
	adds	r4, r4, #2
	cbnz	r1, .L178
	pop	{r3, r4, r5, lr}
	ldr	r0, .L179
	b	furi_hal_spi_release
.L178:
	ldrb	r2, [r4, #-2]	@ zero_extendqisi2
	mov	r0, r5
	bl	cc1101_write_reg
	b	.L177
.L180:
	.align	2
.L179:
	.word	furi_hal_spi_bus_handle_subghz
	.size	furi_hal_subghz_load_registers, .-furi_hal_subghz_load_registers
	.section	.text.furi_hal_subghz_idle,"ax",%progbits
	.align	1
	.global	furi_hal_subghz_idle
	.syntax unified
	.thumb
	.thumb_func
	.type	furi_hal_subghz_idle, %function
furi_hal_subghz_idle:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, lr}
	ldr	r0, .L183
	bl	furi_hal_spi_acquire
	ldr	r0, .L183
	bl	cc1101_switch_to_idle
	ldr	r0, .L183
	movw	r2, #10000
	movs	r1, #0
	bl	cc1101_wait_status_state
	cbnz	r0, .L182
	bl	furi_hal_subghz_idle.part.0
.L182:
	pop	{r3, lr}
	ldr	r0, .L183
	b	furi_hal_spi_release
.L184:
	.align	2
.L183:
	.word	furi_hal_spi_bus_handle_subghz
	.size	furi_hal_subghz_idle, .-furi_hal_subghz_idle
	.section	.text.furi_hal_subghz_rx,"ax",%progbits
	.align	1
	.global	furi_hal_subghz_rx
	.syntax unified
	.thumb
	.thumb_func
	.type	furi_hal_subghz_rx, %function
furi_hal_subghz_rx:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, lr}
	ldr	r0, .L187
	bl	furi_hal_spi_acquire
	ldr	r0, .L187
	bl	cc1101_switch_to_rx
	ldr	r0, .L187
	movw	r2, #10000
	movs	r1, #1
	bl	cc1101_wait_status_state
	cbnz	r0, .L186
	bl	furi_hal_subghz_rx.part.0
.L186:
	pop	{r3, lr}
	ldr	r0, .L187
	b	furi_hal_spi_release
.L188:
	.align	2
.L187:
	.word	furi_hal_spi_bus_handle_subghz
	.size	furi_hal_subghz_rx, .-furi_hal_subghz_rx
	.section	.text.furi_hal_subghz_tx,"ax",%progbits
	.align	1
	.global	furi_hal_subghz_tx
	.syntax unified
	.thumb
	.thumb_func
	.type	furi_hal_subghz_tx, %function
furi_hal_subghz_tx:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	ldr	r3, .L193
	ldrb	r3, [r3, #1]	@ zero_extendqisi2
	cmp	r3, #1
	bne	.L192
	ldr	r0, .L193+4
	bl	furi_hal_spi_acquire
	ldr	r0, .L193+4
	bl	cc1101_switch_to_tx
	ldr	r0, .L193+4
	movw	r2, #10000
	movs	r1, #2
	bl	cc1101_wait_status_state
	mov	r4, r0
	cbnz	r0, .L191
	bl	furi_hal_subghz_tx.part.0
.L191:
	ldr	r0, .L193+4
	bl	furi_hal_spi_release
.L190:
	mov	r0, r4
	pop	{r4, pc}
.L192:
	movs	r4, #0
	b	.L190
.L194:
	.align	2
.L193:
	.word	furi_hal_subghz
	.word	furi_hal_spi_bus_handle_subghz
	.size	furi_hal_subghz_tx, .-furi_hal_subghz_tx
	.section	.text.furi_hal_subghz_get_rssi,"ax",%progbits
	.align	1
	.global	furi_hal_subghz_get_rssi
	.syntax unified
	.thumb
	.thumb_func
	.type	furi_hal_subghz_get_rssi, %function
furi_hal_subghz_get_rssi:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	ldr	r0, .L198
	bl	furi_hal_spi_acquire
	ldr	r0, .L198
	bl	cc1101_get_rssi
	mov	r4, r0
	ldr	r0, .L198
	bl	furi_hal_spi_release
	vmov	s15, r4	@ int
	cmp	r4, #127
	vcvt.f32.s32	s15, s15
	it	gt
	vldrgt.32	s13, .L198+4
	vldr.32	s0, .L198+8
	it	gt
	vsubgt.f32	s15, s15, s13
	vmov.f32	s14, #5.0e-1
	vfma.f32	s0, s15, s14
	pop	{r4, pc}
.L199:
	.align	2
.L198:
	.word	furi_hal_spi_bus_handle_subghz
	.word	1132462080
	.word	-1030488064
	.size	furi_hal_subghz_get_rssi, .-furi_hal_subghz_get_rssi
	.section	.text.furi_hal_subghz_get_lqi,"ax",%progbits
	.align	1
	.global	furi_hal_subghz_get_lqi
	.syntax unified
	.thumb
	.thumb_func
	.type	furi_hal_subghz_get_lqi, %function
furi_hal_subghz_get_lqi:
	@ args = 0, pretend = 0, frame = 8
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r4, lr}
	ldr	r4, .L201
	mov	r0, r4
	bl	furi_hal_spi_acquire
	add	r2, sp, #4
	movs	r1, #115
	mov	r0, r4
	bl	cc1101_read_reg
	mov	r0, r4
	bl	furi_hal_spi_release
	ldrb	r0, [sp, #4]	@ zero_extendqisi2
	and	r0, r0, #127
	add	sp, sp, #8
	@ sp needed
	pop	{r4, pc}
.L202:
	.align	2
.L201:
	.word	furi_hal_spi_bus_handle_subghz
	.size	furi_hal_subghz_get_lqi, .-furi_hal_subghz_get_lqi
	.section	.text.furi_hal_subghz_is_frequency_valid,"ax",%progbits
	.align	1
	.global	furi_hal_subghz_is_frequency_valid
	.syntax unified
	.thumb
	.thumb_func
	.type	furi_hal_subghz_is_frequency_valid, %function
furi_hal_subghz_is_frequency_valid:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	ldr	r3, .L207
	ldr	r2, .L207+4
	add	r3, r3, r0
	cmp	r3, r2
	bls	.L206
	ldr	r3, .L207+8
	ldr	r2, .L207+12
	add	r3, r3, r0
	cmp	r3, r2
	bls	.L206
	ldr	r3, .L207+16
	add	r3, r3, r0
	ldr	r0, .L207+20
	cmp	r3, r0
	ite	hi
	movhi	r0, #0
	movls	r0, #1
	bx	lr
.L206:
	movs	r0, #1
	bx	lr
.L208:
	.align	2
.L207:
	.word	-281000000
	.word	80000000
	.word	-378000000
	.word	103000000
	.word	-749000000
	.word	213000000
	.size	furi_hal_subghz_is_frequency_valid, .-furi_hal_subghz_is_frequency_valid
	.section	.rodata.furi_hal_subghz_check_tx.str1.1,"aMS",%progbits,1
@ Furi log format
.LC7:
	.ascii	"Frequency blocked - outside supported r"
	.ascii	"ange\000"
@ Furi log format
.LC8:
	.ascii	"Frequency blocked - outside default ran"
	.ascii	"ge\000"
@ Furi log format
.LC9:
	.ascii	"Frequency blocked - region not provisio"
	.ascii	"ned\000"
@ Furi log format
.LC10:
	.ascii	"Frequency blocked - outside region rang"
	.ascii	"e\000"
	.section	.text.furi_hal_subghz_check_tx,"ax",%progbits
	.align	1
	.global	furi_hal_subghz_check_tx
	.syntax unified
	.thumb
	.thumb_func
	.type	furi_hal_subghz_check_tx, %function
furi_hal_subghz_check_tx:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	mov	r4, r0
	bl	furi_hal_subghz_is_frequency_valid
	cbnz	r0, .L210
	movs	r0, #4
	ldr	r2, .L216
	ldr	r1, .L216+4
	bl	furi_log_print_format
	movs	r0, #4
.L211:
	pop	{r4, pc}
.L210:
	ldr	r2, .L216+8
	ldrb	r3, [r2, #12]	@ zero_extendqisi2
	lsls	r1, r3, #31
	bmi	.L212
	ldr	r3, .L216+12
	ldr	r1, .L216+16
	add	r3, r3, r4
	cmp	r3, r1
	bls	.L212
	ldr	r3, .L216+20
	ldr	r1, .L216+24
	add	r3, r3, r4
	cmp	r3, r1
	bls	.L212
	ldr	r3, .L216+28
	ldr	r1, .L216+32
	add	r3, r3, r4
	cmp	r3, r1
	bls	.L212
	movs	r0, #4
	ldr	r2, .L216+36
	ldr	r1, .L216+4
	bl	furi_log_print_format
	movs	r0, #3
	b	.L211
.L212:
	ldrb	r3, [r2, #12]	@ zero_extendqisi2
	lsls	r3, r3, #30
	bpl	.L213
.L215:
	movs	r0, #0
	b	.L211
.L213:
	bl	furi_hal_region_is_provisioned
	cbnz	r0, .L214
	movs	r0, #4
	ldr	r2, .L216+40
	ldr	r1, .L216+4
	bl	furi_log_print_format
	movs	r0, #1
	b	.L211
.L214:
	mov	r0, r4
	bl	_furi_hal_region_is_frequency_allowed
	cmp	r0, #0
	bne	.L215
	movs	r0, #4
	ldr	r2, .L216+44
	ldr	r1, .L216+4
	bl	furi_log_print_format
	movs	r0, #2
	b	.L211
.L217:
	.align	2
.L216:
	.word	.LC7
	.word	.LC1
	.word	furi_hal_subghz
	.word	-299999755
	.word	50000580
	.word	-386999938
	.word	80750062
	.word	-778999847
	.word	149000153
	.word	.LC8
	.word	.LC9
	.word	.LC10
	.size	furi_hal_subghz_check_tx, .-furi_hal_subghz_check_tx
	.section	.text.furi_hal_subghz_is_tx_allowed,"ax",%progbits
	.align	1
	.global	furi_hal_subghz_is_tx_allowed
	.syntax unified
	.thumb
	.thumb_func
	.type	furi_hal_subghz_is_tx_allowed, %function
furi_hal_subghz_is_tx_allowed:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, lr}
	bl	furi_hal_subghz_check_tx
	clz	r0, r0
	lsrs	r0, r0, #5
	pop	{r3, pc}
	.size	furi_hal_subghz_is_tx_allowed, .-furi_hal_subghz_is_tx_allowed
	.section	.text.furi_hal_subghz_set_frequency,"ax",%progbits
	.align	1
	.global	furi_hal_subghz_set_frequency
	.syntax unified
	.thumb
	.thumb_func
	.type	furi_hal_subghz_set_frequency, %function
furi_hal_subghz_set_frequency:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	mov	r4, r0
	bl	furi_hal_subghz_is_tx_allowed
	ldr	r3, .L223
	cbz	r0, .L220
	movs	r2, #1
	strb	r2, [r3, #1]
.L221:
	ldr	r0, .L223+4
	bl	furi_hal_spi_acquire
	mov	r1, r4
	ldr	r0, .L223+4
	bl	cc1101_set_frequency
	mov	r4, r0
	ldr	r0, .L223+4
	bl	cc1101_calibrate
	ldr	r0, .L223+4
	movw	r2, #10000
	movs	r1, #0
	bl	cc1101_wait_status_state
	cbnz	r0, .L222
	mov	ip, #2
	.syntax unified
	sukima1632:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L220:
	strb	r0, [r3, #1]
	b	.L221
.L222:
	ldr	r0, .L223+4
	bl	furi_hal_spi_release
	mov	r0, r4
	pop	{r4, pc}
.L224:
	.align	2
.L223:
	.word	furi_hal_subghz
	.word	furi_hal_spi_bus_handle_subghz
	.size	furi_hal_subghz_set_frequency, .-furi_hal_subghz_set_frequency
	.section	.rodata.furi_hal_subghz_set_path.str1.1,"aMS",%progbits,1
.LC11:
	.ascii	"SubGhz: Incorrect path during set.\000"
	.section	.text.furi_hal_subghz_set_path,"ax",%progbits
	.align	1
	.global	furi_hal_subghz_set_path
	.syntax unified
	.thumb
	.thumb_func
	.type	furi_hal_subghz_set_path, %function
furi_hal_subghz_set_path:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	mov	r4, r0
	ldr	r0, .L234
	bl	furi_hal_spi_acquire
	cmp	r4, #1
	ldr	r3, .L234+4
	bne	.L226
	ldr	r2, [r3]
	ldrh	r3, [r3, #4]
	lsls	r3, r3, #16
.L232:
	str	r3, [r2, #24]
	movs	r2, #111
.L231:
	ldr	r0, .L234
	movs	r1, #0
	bl	cc1101_write_reg
	pop	{r4, lr}
	ldr	r0, .L234
	b	furi_hal_spi_release
.L226:
	cmp	r4, #2
	bne	.L228
	ldr	r2, [r3]
	ldrh	r3, [r3, #4]
.L233:
	str	r3, [r2, #24]
	movs	r2, #47
	b	.L231
.L228:
	cmp	r4, #3
	bne	.L229
	ldr	r2, [r3]
	ldrh	r3, [r3, #4]
	b	.L232
.L229:
	cbnz	r4, .L230
	ldr	r2, [r3]
	ldrh	r3, [r3, #4]
	lsls	r3, r3, #16
	b	.L233
.L230:
	ldr	ip, .L234+8
	.syntax unified
	sukima1721:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L235:
	.align	2
.L234:
	.word	furi_hal_spi_bus_handle_subghz
	.word	gpio_rf_sw_0
	.word	.LC11
	.size	furi_hal_subghz_set_path, .-furi_hal_subghz_set_path
	.section	.rodata.furi_hal_subghz_set_frequency_and_path.str1.1,"aMS",%progbits,1
.LC12:
	.ascii	"SubGhz: Incorrect frequency during set.\000"
	.section	.text.furi_hal_subghz_set_frequency_and_path,"ax",%progbits
	.align	1
	.global	furi_hal_subghz_set_frequency_and_path
	.syntax unified
	.thumb
	.thumb_func
	.type	furi_hal_subghz_set_frequency_and_path, %function
furi_hal_subghz_set_frequency_and_path:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	bl	furi_hal_subghz_set_frequency
	ldr	r3, .L242
	ldr	r2, .L242+4
	add	r3, r3, r0
	cmp	r3, r2
	mov	r4, r0
	bhi	.L237
	movs	r0, #2
.L241:
	bl	furi_hal_subghz_set_path
	mov	r0, r4
	pop	{r4, pc}
.L237:
	ldr	r3, .L242+8
	ldr	r2, .L242+12
	add	r3, r3, r0
	cmp	r3, r2
	bhi	.L239
	movs	r0, #1
	b	.L241
.L239:
	ldr	r3, .L242+16
	ldr	r2, .L242+20
	add	r3, r3, r0
	cmp	r3, r2
	bhi	.L240
	movs	r0, #3
	b	.L241
.L240:
	ldr	ip, .L242+24
	.syntax unified
	sukima1783:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L243:
	.align	2
.L242:
	.word	-280999633
	.word	80000305
	.word	-377999755
	.word	103000245
	.word	-748999633
	.word	213000367
	.word	.LC12
	.size	furi_hal_subghz_set_frequency_and_path, .-furi_hal_subghz_set_frequency_and_path
	.section	.text.furi_hal_subghz_start_async_rx,"ax",%progbits
	.align	1
	.global	furi_hal_subghz_start_async_rx
	.syntax unified
	.thumb
	.thumb_func
	.type	furi_hal_subghz_start_async_rx, %function
furi_hal_subghz_start_async_rx:
	@ args = 0, pretend = 0, frame = 24
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, lr}
	ldr	r3, .L248
	ldrb	r2, [r3]	@ zero_extendqisi2
	cmp	r2, #2
	sub	sp, sp, #36
	uxtb	ip, r2
	beq	.L245
	mov	ip, #2
.L247:
	.syntax unified
	sukima1814:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L245:
	cmp	r0, #0
	beq	.L247
	movs	r5, #3
	strb	r5, [r3]
	ldr	r3, .L248+4
	str	r0, [r3]
	ldr	r3, .L248+8
	ldr	r0, .L248+12
	str	r1, [r3]
	movs	r3, #1
	str	r3, [sp]
	movs	r3, #0
	mov	r2, r3
	mov	r1, r5
	bl	furi_hal_gpio_init_ex
	movs	r0, #24
	bl	furi_hal_bus_enable
	movs	r2, #18
	movs	r1, #0
	add	r0, sp, #14
	mov	r4, #1073741824
	bl	memset
	ldr	r2, .L248+16
	movs	r3, #63
	strh	r3, [sp, #12]	@ movhi
	add	r1, sp, #12
	mov	r3, #512
	mov	r0, #1073741824
	strd	r2, r3, [sp, #20]
	bl	LL_TIM_Init
	ldr	r3, [r4, #8]
	ldr	r1, .L248+20
	bic	r3, r3, #81920
	bic	r3, r3, #7
	str	r3, [r4, #8]
	ldr	r3, [r4]
	bic	r3, r3, #128
	str	r3, [r4]
	ldr	r3, [r4, #8]
	bic	r3, r3, #3145728
	bic	r3, r3, #112
	orr	r3, r3, #96
	str	r3, [r4, #8]
	ldr	r3, [r4, #8]
	bic	r3, r3, #65536
	bic	r3, r3, #7
	orr	r3, r3, #4
	str	r3, [r4, #8]
	ldr	r3, [r4, #4]
	bic	r3, r3, #112
	str	r3, [r4, #4]
	ldr	r3, [r4, #8]
	orr	r3, r3, #128
	str	r3, [r4, #8]
	ldr	r3, [r4, #12]
	bic	r3, r3, #16384
	str	r3, [r4, #12]
	ldr	r3, [r4, #12]
	bic	r3, r3, #64
	str	r3, [r4, #12]
	ldr	r3, [r4, #24]
	bic	r3, r3, #3
	orr	r3, r3, #2
	str	r3, [r4, #24]
	ldr	r3, [r4, #24]
	bic	r3, r3, #12
	str	r3, [r4, #24]
	ldr	r3, [r4, #32]
	bic	r3, r3, #10
	orr	r3, r3, #2
	str	r3, [r4, #32]
	ldr	r3, [r4, #24]
	bic	r3, r3, #768
	orr	r3, r3, #256
	str	r3, [r4, #24]
	ldr	r3, [r4, #24]
	bic	r3, r3, #3072
	str	r3, [r4, #24]
	ldr	r3, [r4, #32]
	bic	r3, r3, #160
	str	r3, [r4, #32]
	ldr	r3, [r4, #24]
	orr	r3, r3, #61440
	movs	r2, #0
	str	r3, [r4, #24]
	mov	r0, r5
	bl	furi_hal_interrupt_set_isr
	ldr	r3, [r4, #12]
	orr	r3, r3, #2
	str	r3, [r4, #12]
	ldr	r3, [r4, #12]
	orr	r3, r3, #4
	str	r3, [r4, #12]
	ldr	r3, [r4, #32]
	orr	r3, r3, #1
	str	r3, [r4, #32]
	ldr	r3, [r4, #32]
	movs	r5, #0
	orr	r3, r3, #16
	str	r3, [r4, #32]
	str	r5, [r4, #36]
	ldr	r3, [r4]
	orr	r3, r3, #1
	str	r3, [r4]
	bl	furi_hal_subghz_start_debug
	bl	furi_hal_subghz_rx
	ldr	r3, .L248+24
	str	r5, [r3]
	add	sp, sp, #36
	@ sp needed
	pop	{r4, r5, pc}
.L249:
	.align	2
.L248:
	.word	furi_hal_subghz
	.word	furi_hal_subghz_capture_callback
	.word	furi_hal_subghz_capture_callback_context
	.word	gpio_cc1101_g0
	.word	2147483646
	.word	furi_hal_subghz_capture_ISR
	.word	furi_hal_subghz_capture_delta_duration
	.size	furi_hal_subghz_start_async_rx, .-furi_hal_subghz_start_async_rx
	.section	.text.furi_hal_subghz_stop_async_rx,"ax",%progbits
	.align	1
	.global	furi_hal_subghz_stop_async_rx
	.syntax unified
	.thumb
	.thumb_func
	.type	furi_hal_subghz_stop_async_rx, %function
furi_hal_subghz_stop_async_rx:
	@ args = 0, pretend = 0, frame = 8
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r2, r4, r5, lr}
	ldr	r3, .L252
	ldrb	r2, [r3]	@ zero_extendqisi2
	cmp	r2, #3
	uxtb	r5, r2
	beq	.L251
	mov	ip, #2
	.syntax unified
	sukima1965:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L251:
	movs	r2, #2
	mov	r4, sp
	strb	r2, [r3]
	bl	furi_hal_subghz_idle
	mov	r0, r4
	bl	__furi_critical_enter
	movs	r0, #24
	bl	furi_hal_bus_disable
	bl	furi_hal_subghz_stop_debug
	ldm	r4, {r0, r1}
	bl	__furi_critical_exit
	movs	r2, #0
	mov	r1, r2
	mov	r0, r5
	bl	furi_hal_interrupt_set_isr
	movs	r3, #0
	ldr	r0, .L252+4
	mov	r2, r3
	movs	r1, #5
	add	sp, sp, #12
	@ sp needed
	pop	{r4, r5, lr}
	b	furi_hal_gpio_init
.L253:
	.align	2
.L252:
	.word	furi_hal_subghz
	.word	gpio_cc1101_g0
	.size	furi_hal_subghz_stop_async_rx, .-furi_hal_subghz_stop_async_rx
	.section	.text.furi_hal_subghz_async_tx_middleware_idle,"ax",%progbits
	.align	1
	.global	furi_hal_subghz_async_tx_middleware_idle
	.syntax unified
	.thumb
	.thumb_func
	.type	furi_hal_subghz_async_tx_middleware_idle, %function
furi_hal_subghz_async_tx_middleware_idle:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	movs	r3, #0
	strh	r3, [r0]	@ movhi
	str	r3, [r0, #4]
	bx	lr
	.size	furi_hal_subghz_async_tx_middleware_idle, .-furi_hal_subghz_async_tx_middleware_idle
	.section	.text.furi_hal_subghz_start_async_tx,"ax",%progbits
	.align	1
	.global	furi_hal_subghz_start_async_tx
	.syntax unified
	.thumb
	.thumb_func
	.type	furi_hal_subghz_start_async_tx, %function
furi_hal_subghz_start_async_tx:
	@ args = 0, pretend = 0, frame = 80
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, r8, r9, r10, fp, lr}
	ldr	r8, .L265+24
	ldrb	r3, [r8]	@ zero_extendqisi2
	cmp	r3, #2
	sub	sp, sp, #92
	uxtb	r9, r3
	beq	.L256
.L264:
	mov	ip, #2
	.syntax unified
	sukima2029:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L256:
	cmp	r0, #0
	beq	.L264
	ldrb	r3, [r8, #1]	@ zero_extendqisi2
	cmp	r3, #1
	uxtb	fp, r3
	bne	.L260
	ldr	r5, .L265
	ldr	r4, .L265+4
	movs	r3, #4
	movs	r2, #0
	strd	r0, r1, [r5, #4]
	strb	r3, [r8]
	mov	r0, #1024
	movs	r3, #0
	strd	r2, [r5, #24]
	strd	r2, [r5, #16]
	bl	malloc
	movs	r3, #0
	str	r0, [r5]
	mov	r2, r3
	ldr	r0, .L265+8
	str	fp, [sp]
	movs	r1, #3
	bl	furi_hal_gpio_init_ex
	ldr	r3, .L265+12
	str	r3, [sp, #44]
	ldr	r3, [r5]
	str	r3, [sp, #48]
	movs	r1, #128
	mov	r3, #512
	strd	r1, r3, [sp, #64]
	mov	r0, #2048
	mov	r3, #256
	mov	r2, #12288
	strd	r0, r3, [sp, #72]
	movs	r6, #0
	mov	r10, #16
	mov	r1, fp
	movs	r7, #32
	str	r2, [sp, #84]
	mov	r0, r4
	add	r2, sp, #44
	strd	r10, r7, [sp, #52]
	str	r6, [sp, #60]
	str	r7, [sp, #80]
	bl	LL_DMA_Init
	ldr	r1, .L265+16
	mov	r2, r6
	movs	r0, #11
	bl	furi_hal_interrupt_set_isr
	ldr	r2, [r4, #8]
	orr	r2, r2, #2
	str	r2, [r4, #8]
	ldr	r2, [r4, #8]
	orr	r2, r2, #4
	str	r2, [r4, #8]
	ldr	r2, [r4, #8]
	mov	fp, #1073741824
	orr	r2, r2, #1
	str	r2, [r4, #8]
	movs	r0, #24
	bl	furi_hal_bus_enable
	ldr	r2, [fp]
	bic	r2, r2, #112
	str	r2, [fp]
	ldr	r2, [fp]
	bic	r2, r2, #768
	str	r2, [fp]
	movs	r2, #63
	str	r2, [fp, #40]
	mov	r2, #1000
	str	r2, [fp, #44]
	ldr	r2, [fp, #8]
	bic	r2, r2, #81920
	bic	r2, r2, #7
	str	r2, [fp, #8]
	ldr	r2, [fp]
	bic	r2, r2, #128
	str	r2, [fp]
	mov	r1, r6
	movs	r2, #28
	add	r0, sp, r10
	bl	memset
	movs	r2, #48
	str	r2, [sp, #12]
	mov	r1, r10
	add	r2, sp, #12
	mov	r0, fp
	bl	LL_TIM_OC_Init
	ldr	r2, [fp, #24]
	ldr	r0, [r5]
	bic	r2, r2, #1024
	str	r2, [fp, #24]
	ldr	r2, [fp, #8]
	mov	r3, #256
	bic	r2, r2, #128
	str	r2, [fp, #8]
	mov	r1, r3
	strh	r6, [r5, #32]	@ movhi
	str	r6, [r5, #36]
	bl	furi_hal_subghz_async_tx_refill
	ldr	r3, [fp, #12]
	orr	r3, r3, #256
	str	r3, [fp, #12]
	ldr	r3, [fp, #32]
	orr	r3, r3, r10
	str	r3, [fp, #32]
	bl	furi_hal_subghz_start_debug
	cbz	r0, .L259
	ldr	r1, [r8, #4]
	ldr	r2, .L265+20
	ldrh	r3, [r1, #4]
	str	r3, [r2]
	lsl	r3, r3, r10
	str	r3, [r2, #4]
	ldr	r3, [r1]
	str	r2, [sp, #48]
	adds	r3, r3, #24
	str	r3, [sp, #44]
	movs	r2, #128
	mov	r3, #512
	strd	r2, r3, [sp, #64]
	mov	r3, #2048
	strd	r3, r9, [sp, #72]
	add	r2, sp, #44
	mov	r3, #8192
	mov	r1, r9
	mov	r0, r4
	str	r3, [sp, #84]
	strd	r10, r7, [sp, #52]
	str	r6, [sp, #60]
	str	r7, [sp, #80]
	bl	LL_DMA_Init
	ldr	r3, [r4, #32]
	lsr	r3, r3, r10
	lsl	r3, r3, r10
	orr	r3, r3, #2
	str	r3, [r4, #32]
	ldr	r3, [r4, #28]
	orr	r3, r3, #1
	str	r3, [r4, #28]
.L259:
	bl	furi_hal_subghz_tx
	mov	r3, #1073741824
	movs	r2, #0
	str	r2, [r3, #36]
	ldr	r2, [r3]
	orr	r2, r2, #1
	str	r2, [r3]
	movs	r0, #1
.L258:
	add	sp, sp, #92
	@ sp needed
	pop	{r4, r5, r6, r7, r8, r9, r10, fp, pc}
.L260:
	movs	r0, #0
	b	.L258
.L266:
	.align	2
.L265:
	.word	furi_hal_subghz_async_tx
	.word	1073873920
	.word	gpio_cc1101_g0
	.word	1073741868
	.word	furi_hal_subghz_async_tx_dma_isr
	.word	furi_hal_subghz_debug_gpio_buff
	.word	furi_hal_subghz
	.size	furi_hal_subghz_start_async_tx, .-furi_hal_subghz_start_async_tx
	.section	.text.furi_hal_subghz_is_async_tx_complete,"ax",%progbits
	.align	1
	.global	furi_hal_subghz_is_async_tx_complete
	.syntax unified
	.thumb
	.thumb_func
	.type	furi_hal_subghz_is_async_tx_complete, %function
furi_hal_subghz_is_async_tx_complete:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	ldr	r3, .L270
	ldrb	r3, [r3]	@ zero_extendqisi2
	cmp	r3, #4
	itttt	eq
	moveq	r3, #1073741824
	ldreq	r0, [r3, #44]
	clzeq	r0, r0
	lsreq	r0, r0, #5
	it	ne
	movne	r0, #0
	bx	lr
.L271:
	.align	2
.L270:
	.word	furi_hal_subghz
	.size	furi_hal_subghz_is_async_tx_complete, .-furi_hal_subghz_is_async_tx_complete
	.global	__aeabi_ul2f
	.section	.rodata.furi_hal_subghz_stop_async_tx.str1.1,"aMS",%progbits,1
@ Furi log format
.LC13:
	.ascii	"Async TX Radio stats: on %0.0fus, off %"
	.ascii	"0.0fus, DutyCycle: %0.0f%%\000"
	.global	__aeabi_f2d
	.global	__aeabi_ul2d
	.section	.text.furi_hal_subghz_stop_async_tx,"ax",%progbits
	.align	1
	.global	furi_hal_subghz_stop_async_tx
	.syntax unified
	.thumb
	.thumb_func
	.type	furi_hal_subghz_stop_async_tx, %function
furi_hal_subghz_stop_async_tx:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, r8, r9, lr}
	vpush.64	{d8}
	ldr	r5, .L278
	ldrb	r3, [r5]	@ zero_extendqisi2
	cmp	r3, #4
	sub	sp, sp, #28
	beq	.L273
	mov	ip, #2
	.syntax unified
	sukima2268:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L273:
	bl	furi_hal_subghz_idle
	movs	r3, #0
	mov	r2, r3
	movs	r1, #5
	ldr	r0, .L278+4
	ldr	r4, .L278+8
	bl	furi_hal_gpio_init
	movs	r0, #24
	bl	furi_hal_bus_disable
	movs	r2, #0
	mov	r1, r2
	movs	r0, #3
	bl	furi_hal_interrupt_set_isr
	movs	r1, #1
	mov	r0, r4
	bl	LL_DMA_DeInit
	movs	r2, #0
	mov	r1, r2
	movs	r0, #11
	bl	furi_hal_interrupt_set_isr
	bl	furi_hal_subghz_stop_debug
	cbz	r0, .L274
	ldr	r3, [r4, #28]
	bic	r3, r3, #1
	str	r3, [r4, #28]
.L274:
	ldr	r4, .L278+12
	vldr.32	s17, .L278+16
	ldr	r0, [r4]
	bl	free
	ldrd	r6, [r4, #16]
	mov	r1, r7
	mov	r0, r6
	bl	__aeabi_ul2f
	ldrd	r8, [r4, #24]
	vmov	s16, r0
	mov	r1, r9
	mov	r0, r8
	bl	__aeabi_ul2f
	vmov	s15, r0
	vmul.f32	s17, s16, s17
	vadd.f32	s15, s15, s16
	vdiv.f32	s15, s17, s15
	vmov	r0, s15
	bl	__aeabi_f2d
	strd	r0, [sp, #16]
	mov	r0, r8
	mov	r1, r9
	bl	__aeabi_ul2d
	strd	r0, [sp, #8]
	mov	r0, r6
	mov	r1, r7
	bl	__aeabi_ul2d
	ldr	r2, .L278+20
	strd	r0, [sp]
	ldr	r1, .L278+24
	movs	r0, #5
	bl	furi_log_print_format
	movs	r3, #2
	strb	r3, [r5]
	add	sp, sp, #28
	@ sp needed
	vldm	sp!, {d8}
	pop	{r4, r5, r6, r7, r8, r9, pc}
.L279:
	.align	2
.L278:
	.word	furi_hal_subghz
	.word	gpio_cc1101_g0
	.word	1073873920
	.word	furi_hal_subghz_async_tx
	.word	1120403456
	.word	.LC13
	.word	.LC1
	.size	furi_hal_subghz_stop_async_tx, .-furi_hal_subghz_stop_async_tx
	.section	.bss.furi_hal_subghz_async_tx,"aw",%nobits
	.align	3
	.type	furi_hal_subghz_async_tx, %object
	.size	furi_hal_subghz_async_tx, 40
furi_hal_subghz_async_tx:
	.space	40
	.global	furi_hal_subghz_capture_callback_context
	.section	.bss.furi_hal_subghz_capture_callback_context,"aw",%nobits
	.align	2
	.type	furi_hal_subghz_capture_callback_context, %object
	.size	furi_hal_subghz_capture_callback_context, 4
furi_hal_subghz_capture_callback_context:
	.space	4
	.global	furi_hal_subghz_capture_callback
	.section	.bss.furi_hal_subghz_capture_callback,"aw",%nobits
	.align	2
	.type	furi_hal_subghz_capture_callback, %object
	.size	furi_hal_subghz_capture_callback, 4
furi_hal_subghz_capture_callback:
	.space	4
	.global	furi_hal_subghz_capture_delta_duration
	.section	.bss.furi_hal_subghz_capture_delta_duration,"aw",%nobits
	.align	2
	.type	furi_hal_subghz_capture_delta_duration, %object
	.size	furi_hal_subghz_capture_delta_duration, 4
furi_hal_subghz_capture_delta_duration:
	.space	4
	.global	furi_hal_subghz
	.section	.data.furi_hal_subghz,"aw"
	.align	2
	.type	furi_hal_subghz, %object
	.size	furi_hal_subghz, 16
furi_hal_subghz:
	.byte	0
	.byte	1
	.space	2
	.word	0
	.word	1
	.byte	0
	.space	3
	.section	.bss.furi_hal_subghz_debug_gpio_buff,"aw",%nobits
	.align	2
	.type	furi_hal_subghz_debug_gpio_buff, %object
	.size	furi_hal_subghz_debug_gpio_buff, 8
furi_hal_subghz_debug_gpio_buff:
	.space	8
