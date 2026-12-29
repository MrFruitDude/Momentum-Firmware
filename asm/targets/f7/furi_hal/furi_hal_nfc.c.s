@ Main firmware build of targets/f7/furi_hal/furi_hal_nfc.c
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
	.file	"furi_hal_nfc.c"
	.text
	.section	.text.furi_hal_nfc_turn_on_osc.constprop.0,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	furi_hal_nfc_turn_on_osc.constprop.0, %function
furi_hal_nfc_turn_on_osc.constprop.0:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, lr}
	bl	furi_hal_nfc_event_start
	movs	r3, #128
	ldr	r0, .L5
	mov	r2, r3
	movs	r1, #2
	bl	st25r3916_check_reg
	cbnz	r0, .L2
	ldr	r0, .L5
	mvn	r1, #128
	bl	st25r3916_mask_irq
	ldr	r0, .L5
	movs	r2, #128
	movs	r1, #2
	bl	st25r3916_set_reg_bits
	ldr	r0, .L5
	movs	r2, #10
	movs	r1, #128
	bl	furi_hal_nfc_event_wait_for_specific_irq
.L2:
	ldr	r0, .L5
	mov	r1, #-1
	bl	st25r3916_mask_irq
	movs	r3, #16
	mov	r2, r3
	movs	r1, #49
	ldr	r0, .L5
	bl	st25r3916_check_reg
	cmp	r0, #0
	ite	eq
	moveq	r0, #3
	movne	r0, #0
	pop	{r3, pc}
.L6:
	.align	2
.L5:
	.word	furi_hal_spi_bus_handle_nfc
	.size	furi_hal_nfc_turn_on_osc.constprop.0, .-furi_hal_nfc_turn_on_osc.constprop.0
	.section	.text.furi_hal_nfc_acquire,"ax",%progbits
	.align	1
	.global	furi_hal_nfc_acquire
	.syntax unified
	.thumb
	.thumb_func
	.type	furi_hal_nfc_acquire, %function
furi_hal_nfc_acquire:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	ldr	r4, .L11
	ldr	r3, [r4]
	cbnz	r3, .L8
	mov	ip, #2
	.syntax unified
	sukima64:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L8:
	ldr	r0, .L11+4
	bl	furi_hal_spi_acquire
	ldr	r0, [r4]
	movs	r1, #100
	bl	furi_mutex_acquire
	cbz	r0, .L9
	ldr	r0, .L11+4
	bl	furi_hal_spi_release
	movs	r0, #1
.L9:
	pop	{r4, pc}
.L12:
	.align	2
.L11:
	.word	furi_hal_nfc
	.word	furi_hal_spi_bus_handle_nfc
	.size	furi_hal_nfc_acquire, .-furi_hal_nfc_acquire
	.section	.text.furi_hal_nfc_release,"ax",%progbits
	.align	1
	.global	furi_hal_nfc_release
	.syntax unified
	.thumb
	.thumb_func
	.type	furi_hal_nfc_release, %function
furi_hal_nfc_release:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, lr}
	ldr	r5, .L19
	ldr	r0, [r5]
	cbnz	r0, .L14
.L18:
	mov	ip, #2
	.syntax unified
	sukima106:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L14:
	bl	furi_mutex_get_owner
	mov	r4, r0
	bl	furi_thread_get_current_id
	cmp	r4, r0
	bne	.L18
	ldr	r0, [r5]
	bl	furi_mutex_release
	mov	r4, r0
	cmp	r0, #0
	bne	.L18
	ldr	r0, .L19+4
	bl	furi_hal_spi_release
	mov	r0, r4
	pop	{r3, r4, r5, pc}
.L20:
	.align	2
.L19:
	.word	furi_hal_nfc
	.word	furi_hal_spi_bus_handle_nfc
	.size	furi_hal_nfc_release, .-furi_hal_nfc_release
	.section	.rodata.furi_hal_nfc_is_hal_ready.str1.1,"aMS",%progbits,1
@ Furi log format
.LC0:
	.ascii	"Wrong chip id\000"
.LC1:
	.ascii	"FuriHalNfc\000"
	.section	.text.furi_hal_nfc_is_hal_ready,"ax",%progbits
	.align	1
	.global	furi_hal_nfc_is_hal_ready
	.syntax unified
	.thumb
	.thumb_func
	.type	furi_hal_nfc_is_hal_ready, %function
furi_hal_nfc_is_hal_ready:
	@ args = 0, pretend = 0, frame = 8
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r4, lr}
	bl	furi_hal_nfc_acquire
	mov	r4, r0
	cbnz	r0, .L22
	strb	r0, [sp, #7]
	add	r2, sp, #7
	ldr	r0, .L27
	movs	r1, #63
	bl	st25r3916_read_reg
	ldrb	r3, [sp, #7]	@ zero_extendqisi2
	and	r3, r3, #248
	cmp	r3, #40
	beq	.L23
	ldr	r2, .L27+4
	ldr	r1, .L27+8
	movs	r0, #2
	bl	furi_log_print_format
	movs	r4, #2
.L23:
	bl	furi_hal_nfc_release
.L22:
	mov	r0, r4
	add	sp, sp, #8
	@ sp needed
	pop	{r4, pc}
.L28:
	.align	2
.L27:
	.word	furi_hal_spi_bus_handle_nfc
	.word	.LC0
	.word	.LC1
	.size	furi_hal_nfc_is_hal_ready, .-furi_hal_nfc_is_hal_ready
	.section	.text.furi_hal_nfc_low_power_mode_start,"ax",%progbits
	.align	1
	.global	furi_hal_nfc_low_power_mode_start
	.syntax unified
	.thumb
	.thumb_func
	.type	furi_hal_nfc_low_power_mode_start, %function
furi_hal_nfc_low_power_mode_start:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	ldr	r4, .L30
	movs	r1, #194
	mov	r0, r4
	bl	st25r3916_direct_cmd
	movs	r2, #207
	movs	r1, #2
	mov	r0, r4
	bl	st25r3916_clear_reg_bits
	bl	furi_hal_nfc_deinit_gpio_isr
	bl	furi_hal_nfc_timers_deinit
	bl	furi_hal_nfc_event_stop
	movs	r0, #0
	pop	{r4, pc}
.L31:
	.align	2
.L30:
	.word	furi_hal_spi_bus_handle_nfc
	.size	furi_hal_nfc_low_power_mode_start, .-furi_hal_nfc_low_power_mode_start
	.section	.rodata.furi_hal_nfc_init.str1.1,"aMS",%progbits,1
@ Furi log format
.LC2:
	.ascii	"Adjusting regulators\000"
	.section	.text.furi_hal_nfc_init,"ax",%progbits
	.align	1
	.global	furi_hal_nfc_init
	.syntax unified
	.thumb
	.thumb_func
	.type	furi_hal_nfc_init, %function
furi_hal_nfc_init:
	@ args = 0, pretend = 0, frame = 8
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r4, lr}
	ldr	r4, .L49
	ldr	r0, [r4]
	cbz	r0, .L33
	mov	ip, #2
	.syntax unified
	sukima228:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L33:
	bl	furi_mutex_alloc
	str	r0, [r4]
	bl	furi_hal_nfc_event_init
	bl	furi_hal_nfc_event_start
	bl	furi_hal_nfc_acquire
	cbz	r0, .L34
	bl	furi_hal_nfc_low_power_mode_start
.L34:
	ldr	r0, .L49+4
	movs	r1, #193
	bl	st25r3916_direct_cmd
	ldr	r0, .L49+4
	movs	r2, #4
	movs	r1, #1
	bl	st25r3916_write_reg
	movs	r3, #0
	ldr	r0, .L49+4
	strb	r3, [sp, #6]
	add	r2, sp, #6
	movs	r1, #63
	bl	st25r3916_read_reg
	ldrb	r3, [sp, #6]	@ zero_extendqisi2
	and	r3, r3, #248
	cmp	r3, #40
	beq	.L35
	ldr	r2, .L49+8
	ldr	r1, .L49+12
	movs	r0, #2
	bl	furi_log_print_format
	bl	furi_hal_nfc_low_power_mode_start
	bl	furi_hal_nfc_release
	movs	r4, #2
.L41:
	mov	r0, r4
	add	sp, sp, #8
	@ sp needed
	pop	{r4, pc}
.L35:
	ldr	r0, .L49+4
	bl	st25r3916_get_irq
	ldr	r0, .L49+4
	mov	r1, #-1
	bl	st25r3916_mask_irq
	bl	furi_hal_nfc_init_gpio_isr
	movs	r3, #16
	ldr	r0, .L49+4
	mov	r2, r3
	movs	r1, #4
	bl	st25r3916_change_test_reg_bits
	bl	furi_hal_nfc_turn_on_osc.constprop.0
	mov	r4, r0
	cbz	r0, .L37
.L40:
	bl	furi_hal_nfc_low_power_mode_start
	bl	furi_hal_nfc_release
	b	.L41
.L37:
	mov	r3, r0
	movs	r2, #7
	ldr	r0, .L49+4
	movs	r1, #44
	bl	st25r3916_change_reg_bits
	ldr	r0, .L49+4
	mvn	r1, #32768
	bl	st25r3916_mask_irq
	ldr	r0, .L49+4
	movs	r1, #223
	bl	st25r3916_direct_cmd
	movs	r2, #100
	mov	r1, #32768
	ldr	r0, .L49+4
	bl	furi_hal_nfc_event_wait_for_specific_irq
	ldr	r0, .L49+4
	mov	r1, #-1
	bl	st25r3916_mask_irq
	ldr	r0, .L49+4
	strb	r4, [sp, #7]
	add	r2, sp, #7
	movs	r1, #37
	bl	st25r3916_read_reg
	ldrb	r1, [sp, #7]	@ zero_extendqisi2
	ldr	r0, .L49+4
	add	r3, r1, r1, lsl #1
	rsb	r3, r1, r3, lsl #3
	movs	r2, #5
	add	r2, r2, r1, lsl #2
	movs	r1, #10
	udiv	r2, r2, r1
	uxtah	r3, r2, r3
	uxth	r3, r3
	cmp	r3, #3600
	ite	cc
	movcc	r3, #128
	movcs	r3, r4
	movs	r2, #128
	movs	r1, #1
	bl	st25r3916_change_reg_bits
	movs	r3, #7
	mov	r2, r3
	ldr	r0, .L49+4
	movs	r1, #0
	bl	st25r3916_change_reg_bits
	ldr	r0, .L49+4
	movs	r3, #0
	movs	r2, #24
	movs	r1, #1
	bl	st25r3916_change_reg_bits
	ldr	r0, .L49+4
	movs	r3, #0
	movs	r2, #15
	movs	r1, #40
	bl	st25r3916_change_reg_bits
	movs	r3, #128
	mov	r2, r3
	ldr	r0, .L49+4
	movs	r1, #106
	bl	st25r3916_change_reg_bits
	ldr	r0, .L49+4
	movs	r3, #16
	movs	r2, #112
	movs	r1, #42
	bl	st25r3916_change_reg_bits
	ldr	r0, .L49+4
	movs	r3, #1
	movs	r2, #15
	movs	r1, #42
	bl	st25r3916_change_reg_bits
	ldr	r0, .L49+4
	movs	r3, #0
	movs	r2, #112
	movs	r1, #43
	bl	st25r3916_change_reg_bits
	ldr	r0, .L49+4
	movs	r3, #0
	movs	r2, #15
	movs	r1, #43
	bl	st25r3916_change_reg_bits
	movs	r3, #32
	mov	r2, r3
	ldr	r0, .L49+4
	movs	r1, #104
	bl	st25r3916_change_reg_bits
	movs	r3, #16
	mov	r2, r3
	ldr	r0, .L49+4
	movs	r1, #104
	bl	st25r3916_change_reg_bits
	ldr	r0, .L49+4
	movs	r3, #80
	movs	r2, #240
	movs	r1, #8
	bl	st25r3916_change_reg_bits
	ldr	r0, .L49+4
	movs	r3, #15
	movs	r2, #255
	movs	r1, #41
	bl	st25r3916_change_reg_bits
	movs	r3, #64
	mov	r2, r3
	ldr	r0, .L49+4
	movs	r1, #69
	bl	st25r3916_change_reg_bits
	ldr	r0, .L49+4
	movs	r3, #130
	movs	r2, #255
	movs	r1, #38
	bl	st25r3916_change_reg_bits
	ldr	r0, .L49+4
	movs	r3, #130
	movs	r2, #255
	movs	r1, #39
	bl	st25r3916_change_reg_bits
	movs	r3, #3
	mov	r2, r3
	ldr	r0, .L49+4
	movs	r1, #2
	bl	st25r3916_change_reg_bits
	ldr	r0, .L49+4
	movs	r3, #0
	movs	r2, #128
	movs	r1, #44
	bl	st25r3916_check_reg
	cmp	r0, #0
	beq	.L40
	ldr	r2, .L49+16
	ldr	r1, .L49+12
	movs	r0, #4
	bl	furi_log_print_format
	ldr	r0, .L49+4
	movs	r2, #128
	movs	r1, #44
	bl	st25r3916_set_reg_bits
	movs	r2, #128
	ldr	r0, .L49+4
	movs	r1, #44
	bl	st25r3916_clear_reg_bits
	ldr	r0, .L49+4
	movs	r1, #214
	bl	st25r3916_direct_cmd
	movs	r0, #6
	bl	furi_delay_ms
	b	.L40
.L50:
	.align	2
.L49:
	.word	furi_hal_nfc
	.word	furi_hal_spi_bus_handle_nfc
	.word	.LC0
	.word	.LC1
	.word	.LC2
	.size	furi_hal_nfc_init, .-furi_hal_nfc_init
	.section	.text.furi_hal_nfc_low_power_mode_stop,"ax",%progbits
	.align	1
	.global	furi_hal_nfc_low_power_mode_stop
	.syntax unified
	.thumb
	.thumb_func
	.type	furi_hal_nfc_low_power_mode_stop, %function
furi_hal_nfc_low_power_mode_stop:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	bl	furi_hal_nfc_init_gpio_isr
	bl	furi_hal_nfc_timers_init
	bl	furi_hal_nfc_turn_on_osc.constprop.0
	mov	r4, r0
	cbnz	r0, .L52
	movs	r3, #3
	ldr	r0, .L53
	mov	r2, r3
	movs	r1, #2
	bl	st25r3916_change_reg_bits
.L52:
	mov	r0, r4
	pop	{r4, pc}
.L54:
	.align	2
.L53:
	.word	furi_hal_spi_bus_handle_nfc
	.size	furi_hal_nfc_low_power_mode_stop, .-furi_hal_nfc_low_power_mode_stop
	.section	.text.furi_hal_nfc_set_mode,"ax",%progbits
	.align	1
	.global	furi_hal_nfc_set_mode
	.syntax unified
	.thumb
	.thumb_func
	.type	furi_hal_nfc_set_mode, %function
furi_hal_nfc_set_mode:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	cmp	r0, #1
	push	{r4, r5, r6, lr}
	mov	r4, r0
	mov	r5, r1
	bls	.L56
.L61:
	mov	ip, #2
	.syntax unified
	sukima514:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L56:
	cmp	r1, #3
	bhi	.L61
	ldr	r6, .L62
	cbnz	r0, .L58
	ldr	r0, .L62+4
	movs	r2, #4
	movs	r1, #2
	bl	st25r3916_clear_reg_bits
	ldr	r0, .L62+4
	mov	r3, r4
	movs	r2, #4
	movs	r1, #10
	bl	st25r3916_change_reg_bits
	ldr	r0, .L62+4
	movs	r3, #130
	movs	r2, #255
	movs	r1, #38
	bl	st25r3916_change_reg_bits
	movs	r3, #130
	ldr	r0, .L62+4
	movs	r2, #255
	movs	r1, #39
	bl	st25r3916_change_reg_bits
	ldr	r0, .L62+4
	mov	r2, r4
	movs	r1, #112
	bl	st25r3916_write_reg
	ldr	r0, .L62+4
	mov	r2, r4
	movs	r1, #113
	bl	st25r3916_write_reg
	ldr	r0, .L62+4
	mov	r2, r4
	movs	r1, #114
	bl	st25r3916_write_reg
	ldr	r0, .L62+4
	mov	r2, r4
	movs	r1, #115
	bl	st25r3916_write_reg
	ldr	r3, [r6, r5, lsl #2]
	ldr	r3, [r3, #8]
.L60:
	ldr	r0, .L62+4
	blx	r3
	ldr	r3, .L62+8
	strb	r4, [r3, #4]
	strb	r5, [r3, #5]
	pop	{r4, r5, r6, pc}
.L58:
	ldr	r3, [r6, r1, lsl #2]
	ldr	r3, [r3, #32]
	b	.L60
.L63:
	.align	2
.L62:
	.word	furi_hal_nfc_tech
	.word	furi_hal_spi_bus_handle_nfc
	.word	furi_hal_nfc
	.size	furi_hal_nfc_set_mode, .-furi_hal_nfc_set_mode
	.section	.text.furi_hal_nfc_reset_mode,"ax",%progbits
	.align	1
	.global	furi_hal_nfc_reset_mode
	.syntax unified
	.thumb
	.thumb_func
	.type	furi_hal_nfc_reset_mode, %function
furi_hal_nfc_reset_mode:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	ldr	r0, .L69
	movs	r1, #194
	bl	st25r3916_direct_cmd
	ldr	r3, .L69+4
	ldrb	r2, [r3, #4]	@ zero_extendqisi2
	ldrb	r3, [r3, #5]	@ zero_extendqisi2
	cbnz	r2, .L65
	ldr	r2, .L69+8
	ldr	r3, [r2, r3, lsl #2]
	ldr	r3, [r3, #12]
.L68:
	ldr	r0, .L69
	blx	r3
	mov	r4, r0
.L66:
	ldr	r0, .L69
	movs	r2, #8
	movs	r1, #3
	bl	st25r3916_write_reg
	ldr	r0, .L69
	movs	r2, #0
	movs	r1, #9
	bl	st25r3916_write_reg
	ldr	r0, .L69
	movs	r2, #128
	movs	r1, #10
	bl	st25r3916_clear_reg_bits
	ldr	r0, .L69
	movs	r2, #51
	movs	r1, #4
	bl	st25r3916_clear_reg_bits
	ldr	r0, .L69
	movs	r2, #0
	movs	r1, #11
	bl	st25r3916_write_reg
	ldr	r0, .L69
	movs	r2, #44
	movs	r1, #12
	bl	st25r3916_write_reg
	ldr	r0, .L69
	movs	r2, #147
	movs	r1, #76
	bl	st25r3916_write_reg
	ldr	r0, .L69
	movs	r2, #0
	movs	r1, #77
	bl	st25r3916_write_reg
	mov	r0, r4
	pop	{r4, pc}
.L65:
	cmp	r2, #1
	bne	.L67
	ldr	r2, .L69+8
	ldr	r3, [r2, r3, lsl #2]
	ldr	r3, [r3, #36]
	b	.L68
.L67:
	movs	r4, #0
	b	.L66
.L70:
	.align	2
.L69:
	.word	furi_hal_spi_bus_handle_nfc
	.word	furi_hal_nfc
	.word	furi_hal_nfc_tech
	.size	furi_hal_nfc_reset_mode, .-furi_hal_nfc_reset_mode
	.section	.text.furi_hal_nfc_field_detect_start,"ax",%progbits
	.align	1
	.global	furi_hal_nfc_field_detect_start
	.syntax unified
	.thumb
	.thumb_func
	.type	furi_hal_nfc_field_detect_start, %function
furi_hal_nfc_field_detect_start:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	ldr	r4, .L72
	movs	r2, #131
	mov	r0, r4
	movs	r1, #2
	bl	st25r3916_write_reg
	mov	r0, r4
	movs	r2, #136
	movs	r1, #3
	bl	st25r3916_write_reg
	movs	r0, #0
	pop	{r4, pc}
.L73:
	.align	2
.L72:
	.word	furi_hal_spi_bus_handle_nfc
	.size	furi_hal_nfc_field_detect_start, .-furi_hal_nfc_field_detect_start
	.section	.text.furi_hal_nfc_field_detect_stop,"ax",%progbits
	.align	1
	.global	furi_hal_nfc_field_detect_stop
	.syntax unified
	.thumb
	.thumb_func
	.type	furi_hal_nfc_field_detect_stop, %function
furi_hal_nfc_field_detect_stop:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, lr}
	ldr	r0, .L75
	movs	r2, #131
	movs	r1, #2
	bl	st25r3916_clear_reg_bits
	movs	r0, #0
	pop	{r3, pc}
.L76:
	.align	2
.L75:
	.word	furi_hal_spi_bus_handle_nfc
	.size	furi_hal_nfc_field_detect_stop, .-furi_hal_nfc_field_detect_stop
	.section	.text.furi_hal_nfc_field_is_present,"ax",%progbits
	.align	1
	.global	furi_hal_nfc_field_is_present
	.syntax unified
	.thumb
	.thumb_func
	.type	furi_hal_nfc_field_is_present, %function
furi_hal_nfc_field_is_present:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	movs	r3, #64
	ldr	r0, .L78
	mov	r2, r3
	movs	r1, #49
	b	st25r3916_check_reg
.L79:
	.align	2
.L78:
	.word	furi_hal_spi_bus_handle_nfc
	.size	furi_hal_nfc_field_is_present, .-furi_hal_nfc_field_is_present
	.section	.text.furi_hal_nfc_poller_field_on,"ax",%progbits
	.align	1
	.global	furi_hal_nfc_poller_field_on
	.syntax unified
	.thumb
	.thumb_func
	.type	furi_hal_nfc_poller_field_on, %function
furi_hal_nfc_poller_field_on:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, lr}
	movs	r3, #8
	mov	r2, r3
	ldr	r0, .L82
	movs	r1, #2
	bl	st25r3916_check_reg
	mov	r2, r0
	cbnz	r0, .L81
	ldr	r0, .L82
	movs	r1, #85
	bl	st25r3916_write_reg
	ldr	r0, .L82
	movs	r2, #72
	movs	r1, #2
	bl	st25r3916_set_reg_bits
.L81:
	movs	r0, #0
	pop	{r3, pc}
.L83:
	.align	2
.L82:
	.word	furi_hal_spi_bus_handle_nfc
	.size	furi_hal_nfc_poller_field_on, .-furi_hal_nfc_poller_field_on
	.section	.text.furi_hal_nfc_poller_tx_common,"ax",%progbits
	.align	1
	.global	furi_hal_nfc_poller_tx_common
	.syntax unified
	.thumb
	.thumb_func
	.type	furi_hal_nfc_poller_tx_common, %function
furi_hal_nfc_poller_tx_common:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, lr}
	mov	r4, r0
	mov	r6, r2
	mov	r5, r1
	cbnz	r1, .L85
	mov	ip, #2
	.syntax unified
	sukima789:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L85:
	movs	r1, #219
	bl	st25r3916_direct_cmd
	mov	r0, r4
	movs	r2, #2
	movs	r1, #18
	bl	st25r3916_clear_reg_bits
	movs	r3, #0
	movs	r2, #192
	movs	r1, #5
	mov	r0, r4
	bl	st25r3916_change_reg_bits
	mov	r0, r4
	bl	st25r3916_get_irq
	mov	r0, r4
	ldr	r1, .L86
	bl	st25r3916_mask_irq
	mov	r2, r6
	mov	r1, r5
	mov	r0, r4
	bl	st25r3916_write_fifo
	mov	r0, r4
	movs	r1, #197
	bl	st25r3916_direct_cmd
	movs	r0, #0
	pop	{r4, r5, r6, pc}
.L87:
	.align	2
.L86:
	.word	-15745145
	.size	furi_hal_nfc_poller_tx_common, .-furi_hal_nfc_poller_tx_common
	.section	.text.furi_hal_nfc_common_fifo_tx,"ax",%progbits
	.align	1
	.global	furi_hal_nfc_common_fifo_tx
	.syntax unified
	.thumb
	.thumb_func
	.type	furi_hal_nfc_common_fifo_tx, %function
furi_hal_nfc_common_fifo_tx:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, lr}
	mov	r4, r0
	mov	r5, r1
	mov	r6, r2
	movs	r1, #219
	bl	st25r3916_direct_cmd
	mov	r2, r6
	mov	r1, r5
	mov	r0, r4
	bl	st25r3916_write_fifo
	mov	r0, r4
	movs	r1, #197
	bl	st25r3916_direct_cmd
	movs	r0, #0
	pop	{r4, r5, r6, pc}
	.size	furi_hal_nfc_common_fifo_tx, .-furi_hal_nfc_common_fifo_tx
	.section	.text.furi_hal_nfc_poller_tx,"ax",%progbits
	.align	1
	.global	furi_hal_nfc_poller_tx
	.syntax unified
	.thumb
	.thumb_func
	.type	furi_hal_nfc_poller_tx, %function
furi_hal_nfc_poller_tx:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	ldr	r3, .L93
	mov	r2, r1
	ldrb	r1, [r3, #4]	@ zero_extendqisi2
	cbz	r1, .L90
.L92:
	mov	ip, #2
	.syntax unified
	sukima866:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L90:
	ldrb	r3, [r3, #5]	@ zero_extendqisi2
	cmp	r3, #3
	bhi	.L92
	ldr	r1, .L93+4
	ldr	r3, [r1, r3, lsl #2]
	pop	{r4, lr}
	mov	r1, r0
	ldr	r3, [r3, #20]
	ldr	r0, .L93+8
	bx	r3
.L94:
	.align	2
.L93:
	.word	furi_hal_nfc
	.word	furi_hal_nfc_tech
	.word	furi_hal_spi_bus_handle_nfc
	.size	furi_hal_nfc_poller_tx, .-furi_hal_nfc_poller_tx
	.section	.text.furi_hal_nfc_poller_rx,"ax",%progbits
	.align	1
	.global	furi_hal_nfc_poller_rx
	.syntax unified
	.thumb
	.thumb_func
	.type	furi_hal_nfc_poller_rx, %function
furi_hal_nfc_poller_rx:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	mov	r3, r2
	ldr	r2, .L99
	ldrb	r4, [r2, #4]	@ zero_extendqisi2
	cbz	r4, .L96
.L98:
	mov	ip, #2
	.syntax unified
	sukima906:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L96:
	ldrb	r2, [r2, #5]	@ zero_extendqisi2
	cmp	r2, #3
	bhi	.L98
	ldr	r4, .L99+4
	ldr	r2, [r4, r2, lsl #2]
	ldr	r4, [r2, #24]
	mov	r2, r1
	mov	ip, r4
	mov	r1, r0
	pop	{r4, lr}
	ldr	r0, .L99+8
	bx	ip
.L100:
	.align	2
.L99:
	.word	furi_hal_nfc
	.word	furi_hal_nfc_tech
	.word	furi_hal_spi_bus_handle_nfc
	.size	furi_hal_nfc_poller_rx, .-furi_hal_nfc_poller_rx
	.section	.text.furi_hal_nfc_poller_wait_event,"ax",%progbits
	.align	1
	.global	furi_hal_nfc_poller_wait_event
	.syntax unified
	.thumb
	.thumb_func
	.type	furi_hal_nfc_poller_wait_event, %function
furi_hal_nfc_poller_wait_event:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	ldr	r3, .L105
	ldrb	r2, [r3, #4]	@ zero_extendqisi2
	cbz	r2, .L102
.L104:
	mov	ip, #2
	.syntax unified
	sukima947:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L102:
	ldrb	r3, [r3, #5]	@ zero_extendqisi2
	cmp	r3, #3
	bhi	.L104
	ldr	r2, .L105+4
	ldr	r3, [r2, r3, lsl #2]
	pop	{r4, lr}
	ldr	r3, [r3, #16]
	bx	r3
.L106:
	.align	2
.L105:
	.word	furi_hal_nfc
	.word	furi_hal_nfc_tech
	.size	furi_hal_nfc_poller_wait_event, .-furi_hal_nfc_poller_wait_event
	.section	.text.furi_hal_nfc_listener_wait_event,"ax",%progbits
	.align	1
	.global	furi_hal_nfc_listener_wait_event
	.syntax unified
	.thumb
	.thumb_func
	.type	furi_hal_nfc_listener_wait_event, %function
furi_hal_nfc_listener_wait_event:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	ldr	r3, .L111
	ldrb	r2, [r3, #4]	@ zero_extendqisi2
	cmp	r2, #1
	beq	.L108
.L110:
	mov	ip, #2
	.syntax unified
	sukima983:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L108:
	ldrb	r3, [r3, #5]	@ zero_extendqisi2
	cmp	r3, #3
	bhi	.L110
	ldr	r2, .L111+4
	ldr	r3, [r2, r3, lsl #2]
	pop	{r4, lr}
	ldr	r3, [r3, #40]
	bx	r3
.L112:
	.align	2
.L111:
	.word	furi_hal_nfc
	.word	furi_hal_nfc_tech
	.size	furi_hal_nfc_listener_wait_event, .-furi_hal_nfc_listener_wait_event
	.section	.text.furi_hal_nfc_listener_tx,"ax",%progbits
	.align	1
	.global	furi_hal_nfc_listener_tx
	.syntax unified
	.thumb
	.thumb_func
	.type	furi_hal_nfc_listener_tx, %function
furi_hal_nfc_listener_tx:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	mov	r2, r1
	push	{r4, lr}
	mov	r1, r0
	cbnz	r0, .L114
.L118:
	mov	ip, #2
	.syntax unified
	sukima1019:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L114:
	ldr	r3, .L119
	ldrb	r0, [r3, #4]	@ zero_extendqisi2
	cmp	r0, #1
	bne	.L118
	ldrb	r3, [r3, #5]	@ zero_extendqisi2
	cmp	r3, #3
	bhi	.L118
	ldr	r0, .L119+4
	ldr	r3, [r0, r3, lsl #2]
	ldr	r0, .L119+8
	ldr	r3, [r3, #44]
	pop	{r4, lr}
	bx	r3
.L120:
	.align	2
.L119:
	.word	furi_hal_nfc
	.word	furi_hal_nfc_tech
	.word	furi_hal_spi_bus_handle_nfc
	.size	furi_hal_nfc_listener_tx, .-furi_hal_nfc_listener_tx
	.section	.text.furi_hal_nfc_common_fifo_rx,"ax",%progbits
	.align	1
	.global	furi_hal_nfc_common_fifo_rx
	.syntax unified
	.thumb
	.thumb_func
	.type	furi_hal_nfc_common_fifo_rx, %function
furi_hal_nfc_common_fifo_rx:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, lr}
	bl	st25r3916_read_fifo
	cmp	r0, #0
	ite	eq
	moveq	r0, #5
	movne	r0, #0
	pop	{r3, pc}
	.size	furi_hal_nfc_common_fifo_rx, .-furi_hal_nfc_common_fifo_rx
	.section	.text.furi_hal_nfc_listener_rx,"ax",%progbits
	.align	1
	.global	furi_hal_nfc_listener_rx
	.syntax unified
	.thumb
	.thumb_func
	.type	furi_hal_nfc_listener_rx, %function
furi_hal_nfc_listener_rx:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, lr}
	mov	r3, r2
	mov	r4, r1
	mov	r1, r0
	cbnz	r0, .L125
.L130:
	mov	ip, #2
	.syntax unified
	sukima1079:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L125:
	cmp	r2, #0
	beq	.L130
	ldr	r2, .L131
	ldrb	r0, [r2, #4]	@ zero_extendqisi2
	cmp	r0, #1
	bne	.L130
	ldrb	r2, [r2, #5]	@ zero_extendqisi2
	cmp	r2, #3
	bhi	.L130
	ldr	r0, .L131+4
	ldr	r2, [r0, r2, lsl #2]
	ldr	r0, .L131+8
	ldr	r5, [r2, #48]
	mov	r2, r4
	mov	ip, r5
	pop	{r4, r5, r6, lr}
	bx	ip
.L132:
	.align	2
.L131:
	.word	furi_hal_nfc
	.word	furi_hal_nfc_tech
	.word	furi_hal_spi_bus_handle_nfc
	.size	furi_hal_nfc_listener_rx, .-furi_hal_nfc_listener_rx
	.section	.text.furi_hal_nfc_trx_reset,"ax",%progbits
	.align	1
	.global	furi_hal_nfc_trx_reset
	.syntax unified
	.thumb
	.thumb_func
	.type	furi_hal_nfc_trx_reset, %function
furi_hal_nfc_trx_reset:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, lr}
	ldr	r0, .L134
	movs	r1, #194
	bl	st25r3916_direct_cmd
	movs	r0, #0
	pop	{r3, pc}
.L135:
	.align	2
.L134:
	.word	furi_hal_spi_bus_handle_nfc
	.size	furi_hal_nfc_trx_reset, .-furi_hal_nfc_trx_reset
	.section	.text.furi_hal_nfc_listener_sleep,"ax",%progbits
	.align	1
	.global	furi_hal_nfc_listener_sleep
	.syntax unified
	.thumb
	.thumb_func
	.type	furi_hal_nfc_listener_sleep, %function
furi_hal_nfc_listener_sleep:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	ldr	r3, .L140
	ldrb	r2, [r3, #4]	@ zero_extendqisi2
	cmp	r2, #1
	beq	.L137
.L139:
	mov	ip, #2
	.syntax unified
	sukima1149:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L137:
	ldrb	r3, [r3, #5]	@ zero_extendqisi2
	cmp	r3, #3
	bhi	.L139
	ldr	r2, .L140+4
	ldr	r0, .L140+8
	ldr	r3, [r2, r3, lsl #2]
	pop	{r4, lr}
	ldr	r3, [r3, #52]
	bx	r3
.L141:
	.align	2
.L140:
	.word	furi_hal_nfc
	.word	furi_hal_nfc_tech
	.word	furi_hal_spi_bus_handle_nfc
	.size	furi_hal_nfc_listener_sleep, .-furi_hal_nfc_listener_sleep
	.section	.text.furi_hal_nfc_listener_idle,"ax",%progbits
	.align	1
	.global	furi_hal_nfc_listener_idle
	.syntax unified
	.thumb
	.thumb_func
	.type	furi_hal_nfc_listener_idle, %function
furi_hal_nfc_listener_idle:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	ldr	r3, .L146
	ldrb	r2, [r3, #4]	@ zero_extendqisi2
	cmp	r2, #1
	beq	.L143
.L145:
	mov	ip, #2
	.syntax unified
	sukima1187:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L143:
	ldrb	r3, [r3, #5]	@ zero_extendqisi2
	cmp	r3, #3
	bhi	.L145
	ldr	r2, .L146+4
	ldr	r0, .L146+8
	ldr	r3, [r2, r3, lsl #2]
	pop	{r4, lr}
	ldr	r3, [r3, #56]
	bx	r3
.L147:
	.align	2
.L146:
	.word	furi_hal_nfc
	.word	furi_hal_nfc_tech
	.word	furi_hal_spi_bus_handle_nfc
	.size	furi_hal_nfc_listener_idle, .-furi_hal_nfc_listener_idle
	.section	.text.furi_hal_nfc_listener_enable_rx,"ax",%progbits
	.align	1
	.global	furi_hal_nfc_listener_enable_rx
	.syntax unified
	.thumb
	.thumb_func
	.type	furi_hal_nfc_listener_enable_rx, %function
furi_hal_nfc_listener_enable_rx:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, lr}
	ldr	r0, .L149
	movs	r1, #209
	bl	st25r3916_direct_cmd
	movs	r0, #0
	pop	{r3, pc}
.L150:
	.align	2
.L149:
	.word	furi_hal_spi_bus_handle_nfc
	.size	furi_hal_nfc_listener_enable_rx, .-furi_hal_nfc_listener_enable_rx
	.global	furi_hal_nfc
	.section	.bss.furi_hal_nfc,"aw",%nobits
	.align	2
	.type	furi_hal_nfc, %object
	.size	furi_hal_nfc, 8
furi_hal_nfc:
	.space	8
	.global	furi_hal_nfc_tech
	.section	.rodata.furi_hal_nfc_tech,"a"
	.align	2
	.type	furi_hal_nfc_tech, %object
	.size	furi_hal_nfc_tech, 16
furi_hal_nfc_tech:
	.word	furi_hal_nfc_iso14443a
	.word	furi_hal_nfc_iso14443b
	.word	furi_hal_nfc_iso15693
	.word	furi_hal_nfc_felica
