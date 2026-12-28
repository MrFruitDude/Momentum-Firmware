@ Main firmware build of targets/f7/furi_hal/furi_hal_power.c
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
	.file	"furi_hal_power.c"
	.text
	.section	.rodata.furi_hal_power_init.str1.1,"aMS",%progbits,1
.LC0:
	.ascii	"Init OK\000"
.LC1:
	.ascii	"FuriHalPower\000"
	.section	.text.furi_hal_power_init,"ax",%progbits
	.align	1
	.global	furi_hal_power_init
	.syntax unified
	.thumb
	.thumb_func
	.type	furi_hal_power_init, %function
furi_hal_power_init:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	ldr	r3, .L8
	ldr	r0, .L8+4
	ldr	r2, [r3]
	bic	r2, r2, #1536
	orr	r2, r2, #512
	push	{r4, lr}
	str	r2, [r3]
	ldr	r2, [r3, #28]
	ldr	r4, .L8+8
	orr	r2, r2, #32768
	str	r2, [r3, #28]
	ldr	r2, [r3]
	bic	r2, r2, #7
	orr	r2, r2, #2
	str	r2, [r3]
	ldr	r2, [r3, #128]
	bic	r2, r2, #7
	orr	r2, r2, #2
	str	r2, [r3, #128]
	bl	furi_hal_i2c_acquire
	ldr	r1, .L8+12
	ldr	r0, .L8+4
	bl	bq27220_init
	strb	r0, [r4, #2]
	ldrb	r3, [r4, #2]	@ zero_extendqisi2
	cbnz	r3, .L3
	ldr	r0, .L8+16
	bl	furi_delay_us
	ldr	r1, .L8+12
	ldr	r0, .L8+4
	bl	bq27220_init
	strb	r0, [r4, #2]
	ldrb	r3, [r4, #2]	@ zero_extendqisi2
	cbnz	r3, .L3
	ldr	r0, .L8+16
	bl	furi_delay_us
.L3:
	ldr	r0, .L8+4
	bl	bq25896_init
	strb	r0, [r4, #3]
	ldrb	r3, [r4, #3]	@ zero_extendqisi2
	cbnz	r3, .L6
	ldr	r0, .L8+20
	bl	furi_delay_us
	ldr	r0, .L8+4
	bl	bq25896_init
	strb	r0, [r4, #3]
	ldrb	r3, [r4, #3]	@ zero_extendqisi2
	cbnz	r3, .L6
	ldr	r0, .L8+20
	bl	furi_delay_us
.L6:
	ldr	r0, .L8+4
	bl	furi_hal_i2c_release
	pop	{r4, lr}
	ldr	r2, .L8+24
	ldr	r1, .L8+28
	movs	r0, #4
	b	furi_log_print_format
.L9:
	.align	2
.L8:
	.word	1476396032
	.word	furi_hal_i2c_handle_power
	.word	furi_hal_power
	.word	furi_hal_power_gauge_data_memory
	.word	4000000
	.word	2020202
	.word	.LC0
	.word	.LC1
	.size	furi_hal_power_init, .-furi_hal_power_init
	.section	.text.furi_hal_power_gauge_is_ok,"ax",%progbits
	.align	1
	.global	furi_hal_power_gauge_is_ok
	.syntax unified
	.thumb
	.thumb_func
	.type	furi_hal_power_gauge_is_ok, %function
furi_hal_power_gauge_is_ok:
	@ args = 0, pretend = 0, frame = 8
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r4, lr}
	ldr	r0, .L17
	bl	furi_hal_i2c_acquire
	ldr	r0, .L17
	mov	r1, sp
	bl	bq27220_get_battery_status
	cbnz	r0, .L11
.L13:
	movs	r4, #0
.L12:
	ldr	r0, .L17
	bl	furi_hal_i2c_release
	mov	r0, r4
	add	sp, sp, #8
	@ sp needed
	pop	{r4, pc}
.L11:
	ldr	r0, .L17
	add	r1, sp, #4
	bl	bq27220_get_operation_status
	cmp	r0, #0
	beq	.L13
	ldr	r3, .L17+4
	ldrb	r2, [sp, #4]	@ zero_extendqisi2
	ldrb	r4, [r3, #2]	@ zero_extendqisi2
	ldrb	r3, [sp]	@ zero_extendqisi2
	ubfx	r2, r2, #5, #1
	ubfx	r3, r3, #3, #1
	ands	r3, r3, r2
	ands	r4, r4, r3
	b	.L12
.L18:
	.align	2
.L17:
	.word	furi_hal_i2c_handle_power
	.word	furi_hal_power
	.size	furi_hal_power_gauge_is_ok, .-furi_hal_power_gauge_is_ok
	.section	.text.furi_hal_power_is_shutdown_requested,"ax",%progbits
	.align	1
	.global	furi_hal_power_is_shutdown_requested
	.syntax unified
	.thumb
	.thumb_func
	.type	furi_hal_power_is_shutdown_requested, %function
furi_hal_power_is_shutdown_requested:
	@ args = 0, pretend = 0, frame = 8
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r4, lr}
	ldr	r0, .L24
	bl	furi_hal_i2c_acquire
	ldr	r0, .L24
	add	r1, sp, #4
	bl	bq27220_get_battery_status
	mov	r4, r0
	cbz	r0, .L20
	ldrb	r4, [sp, #4]	@ zero_extendqisi2
	ubfx	r4, r4, #1, #1
.L20:
	ldr	r0, .L24
	bl	furi_hal_i2c_release
	mov	r0, r4
	add	sp, sp, #8
	@ sp needed
	pop	{r4, pc}
.L25:
	.align	2
.L24:
	.word	furi_hal_i2c_handle_power
	.size	furi_hal_power_is_shutdown_requested, .-furi_hal_power_is_shutdown_requested
	.section	.text.furi_hal_power_insomnia_level,"ax",%progbits
	.align	1
	.global	furi_hal_power_insomnia_level
	.syntax unified
	.thumb
	.thumb_func
	.type	furi_hal_power_insomnia_level, %function
furi_hal_power_insomnia_level:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	ldr	r3, .L27
	ldrb	r0, [r3]	@ zero_extendqisi2
	bx	lr
.L28:
	.align	2
.L27:
	.word	furi_hal_power
	.size	furi_hal_power_insomnia_level, .-furi_hal_power_insomnia_level
	.section	.text.furi_hal_power_insomnia_enter,"ax",%progbits
	.align	1
	.global	furi_hal_power_insomnia_enter
	.syntax unified
	.thumb
	.thumb_func
	.type	furi_hal_power_insomnia_enter, %function
furi_hal_power_insomnia_enter:
	@ args = 0, pretend = 0, frame = 8
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r4, lr}
	mov	r4, sp
	mov	r0, r4
	bl	__furi_critical_enter
	ldr	r2, .L31
	ldrb	r3, [r2]	@ zero_extendqisi2
	cmp	r3, #255
	bne	.L30
	mov	ip, #2
	.syntax unified
	sukima224:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L30:
	ldrb	r3, [r2]	@ zero_extendqisi2
	ldm	r4, {r0, r1}
	adds	r3, r3, #1
	uxtb	r3, r3
	strb	r3, [r2]
	add	sp, sp, #8
	@ sp needed
	pop	{r4, lr}
	b	__furi_critical_exit
.L32:
	.align	2
.L31:
	.word	furi_hal_power
	.size	furi_hal_power_insomnia_enter, .-furi_hal_power_insomnia_enter
	.section	.text.furi_hal_power_insomnia_exit,"ax",%progbits
	.align	1
	.global	furi_hal_power_insomnia_exit
	.syntax unified
	.thumb
	.thumb_func
	.type	furi_hal_power_insomnia_exit, %function
furi_hal_power_insomnia_exit:
	@ args = 0, pretend = 0, frame = 8
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r4, lr}
	mov	r4, sp
	mov	r0, r4
	bl	__furi_critical_enter
	ldr	r2, .L35
	ldrb	r3, [r2]	@ zero_extendqisi2
	cbnz	r3, .L34
	mov	ip, #2
	.syntax unified
	sukima264:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L34:
	ldrb	r3, [r2]	@ zero_extendqisi2
	ldm	r4, {r0, r1}
	subs	r3, r3, #1
	uxtb	r3, r3
	strb	r3, [r2]
	add	sp, sp, #8
	@ sp needed
	pop	{r4, lr}
	b	__furi_critical_exit
.L36:
	.align	2
.L35:
	.word	furi_hal_power
	.size	furi_hal_power_insomnia_exit, .-furi_hal_power_insomnia_exit
	.section	.text.furi_hal_power_sleep_available,"ax",%progbits
	.align	1
	.global	furi_hal_power_sleep_available
	.syntax unified
	.thumb
	.thumb_func
	.type	furi_hal_power_sleep_available, %function
furi_hal_power_sleep_available:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	ldr	r3, .L38
	ldrb	r0, [r3]	@ zero_extendqisi2
	clz	r0, r0
	lsrs	r0, r0, #5
	bx	lr
.L39:
	.align	2
.L38:
	.word	furi_hal_power
	.size	furi_hal_power_sleep_available, .-furi_hal_power_sleep_available
	.section	.text.furi_hal_power_sleep,"ax",%progbits
	.align	1
	.global	furi_hal_power_sleep
	.syntax unified
	.thumb
	.thumb_func
	.type	furi_hal_power_sleep, %function
furi_hal_power_sleep:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, lr}
	bl	furi_hal_bt_is_alive
	cmp	r0, #0
	beq	.L41
	movs	r0, #32
	bl	furi_hal_rtc_is_flag_set
	cmp	r0, #0
	bne	.L41
	bl	furi_hal_debug_is_gdb_session_active
	cmp	r0, #0
	bne	.L41
	bl	furi_hal_serial_control_suspend
	bl	furi_hal_clock_switch_pll2hse
	cmp	r0, #0
	beq	.L40
	ldr	r2, .L67
	ldr	r3, .L67+4
.L43:
	ldr	r1, [r2, #140]
	cmp	r1, r3
	bne	.L43
	ldr	r2, [r2, #144]
	cmp	r2, r3
	beq	.L44
.L65:
	bl	furi_hal_clock_switch_hse2hsi
.L45:
	ldr	r2, .L67
	ldr	r3, .L67+8
	mov	r0, #1024
	str	r0, [r2, #12]
	ldr	r1, [r3, #16]
	orr	r1, r1, #4
	str	r1, [r3, #16]
	.syntax unified
	wfi
	.thumb
	.syntax unified
	ldr	r1, [r3, #16]
	bic	r1, r1, #4
	str	r1, [r3, #16]
	ldr	r3, .L67+4
	str	r0, [r2, #16]
.L47:
	ldr	r1, [r2, #140]
	cmp	r1, r3
	bne	.L47
	mov	r2, #1476395008
	ldr	r3, [r2, #8]
	and	r3, r3, #12
	cmp	r3, #4
	bne	.L48
	bl	furi_hal_clock_switch_hsi2hse
.L49:
	ldr	r3, .L67
	mov	r2, #1024
	str	r2, [r3, #12]
	bl	furi_hal_clock_switch_hse2pll
	cbz	r0, .L66
	bl	furi_hal_serial_control_resume
	pop	{r3, lr}
	b	furi_hal_rtc_sync_shadow
.L44:
	ldr	r3, .L67+12
	ldr	r2, [r3, #136]
	lsls	r2, r2, #16
	bmi	.L46
	ldr	r3, [r3, #136]
	lsls	r3, r3, #21
	bpl	.L45
.L46:
	ldr	r3, .L67
	mov	r2, #1024
	str	r2, [r3, #16]
	b	.L65
.L48:
	ldr	r3, [r2, #8]
	and	r3, r3, #12
	cmp	r3, #8
	beq	.L49
.L66:
	mov	ip, #2
	.syntax unified
	sukima424:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L41:
	.syntax unified
	wfi
	.thumb
	.syntax unified
.L40:
	pop	{r3, pc}
.L68:
	.align	2
.L67:
	.word	1476400128
	.word	-2147482624
	.word	-536810240
	.word	1476396032
	.size	furi_hal_power_sleep, .-furi_hal_power_sleep
	.section	.text.furi_hal_power_get_pct,"ax",%progbits
	.align	1
	.global	furi_hal_power_get_pct
	.syntax unified
	.thumb
	.thumb_func
	.type	furi_hal_power_get_pct, %function
furi_hal_power_get_pct:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, lr}
	ldr	r5, .L70
	mov	r0, r5
	bl	furi_hal_i2c_acquire
	mov	r0, r5
	bl	bq27220_get_state_of_charge
	mov	r4, r0
	mov	r0, r5
	bl	furi_hal_i2c_release
	uxtb	r0, r4
	pop	{r3, r4, r5, pc}
.L71:
	.align	2
.L70:
	.word	furi_hal_i2c_handle_power
	.size	furi_hal_power_get_pct, .-furi_hal_power_get_pct
	.section	.text.furi_hal_power_get_bat_health_pct,"ax",%progbits
	.align	1
	.global	furi_hal_power_get_bat_health_pct
	.syntax unified
	.thumb
	.thumb_func
	.type	furi_hal_power_get_bat_health_pct, %function
furi_hal_power_get_bat_health_pct:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, lr}
	ldr	r5, .L73
	mov	r0, r5
	bl	furi_hal_i2c_acquire
	mov	r0, r5
	bl	bq27220_get_state_of_health
	mov	r4, r0
	mov	r0, r5
	bl	furi_hal_i2c_release
	uxtb	r0, r4
	pop	{r3, r4, r5, pc}
.L74:
	.align	2
.L73:
	.word	furi_hal_i2c_handle_power
	.size	furi_hal_power_get_bat_health_pct, .-furi_hal_power_get_bat_health_pct
	.section	.text.furi_hal_power_is_charging,"ax",%progbits
	.align	1
	.global	furi_hal_power_is_charging
	.syntax unified
	.thumb
	.thumb_func
	.type	furi_hal_power_is_charging, %function
furi_hal_power_is_charging:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, lr}
	ldr	r5, .L76
	mov	r0, r5
	bl	furi_hal_i2c_acquire
	mov	r0, r5
	bl	bq25896_is_charging
	mov	r4, r0
	mov	r0, r5
	bl	furi_hal_i2c_release
	mov	r0, r4
	pop	{r3, r4, r5, pc}
.L77:
	.align	2
.L76:
	.word	furi_hal_i2c_handle_power
	.size	furi_hal_power_is_charging, .-furi_hal_power_is_charging
	.section	.text.furi_hal_power_is_charging_done,"ax",%progbits
	.align	1
	.global	furi_hal_power_is_charging_done
	.syntax unified
	.thumb
	.thumb_func
	.type	furi_hal_power_is_charging_done, %function
furi_hal_power_is_charging_done:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, lr}
	ldr	r5, .L79
	mov	r0, r5
	bl	furi_hal_i2c_acquire
	mov	r0, r5
	bl	bq25896_is_charging_done
	mov	r4, r0
	mov	r0, r5
	bl	furi_hal_i2c_release
	mov	r0, r4
	pop	{r3, r4, r5, pc}
.L80:
	.align	2
.L79:
	.word	furi_hal_i2c_handle_power
	.size	furi_hal_power_is_charging_done, .-furi_hal_power_is_charging_done
	.section	.rodata.furi_hal_power_shutdown.str1.1,"aMS",%progbits,1
.LC2:
	.ascii	"Insomniac core2\000"
	.section	.text.furi_hal_power_shutdown,"ax",%progbits
	.align	1
	.global	furi_hal_power_shutdown
	.syntax unified
	.thumb
	.thumb_func
	.type	furi_hal_power_shutdown, %function
furi_hal_power_shutdown:
	@ Volatile: function does not return.
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, lr}
	bl	furi_hal_power_insomnia_enter
	bl	furi_hal_bt_reinit
	ldr	r2, .L89
	ldr	r3, .L89+4
.L82:
	ldr	r1, [r2, #140]
	cmp	r1, r3
	bne	.L82
	ldr	r2, [r2, #144]
	cmp	r2, r3
	bne	.L83
	ldr	r3, .L89+8
	ldr	r2, [r3, #136]
	lsls	r2, r2, #16
	bmi	.L84
	ldr	r3, [r3, #136]
	lsls	r3, r3, #21
	bpl	.L83
.L84:
	ldr	r3, .L89
	mov	r2, #1024
	str	r2, [r3, #16]
.L83:
	ldr	r3, .L89+8
	ldr	r2, [r3, #12]
	orr	r2, r2, #2
	str	r2, [r3, #12]
	ldr	r2, [r3, #8]
	orr	r2, r2, #2
	str	r2, [r3, #8]
	ldr	r2, [r3, #132]
	orr	r2, r2, #2
	str	r2, [r3, #132]
	ldr	r2, .L89
	mov	r1, #1024
	str	r1, [r2, #12]
	ldr	r2, [r3, #12]
	bic	r2, r2, #32768
	str	r2, [r3, #12]
	ldr	r2, [r3]
	bic	r2, r2, #7
	orr	r2, r2, #4
	str	r2, [r3]
	ldr	r2, [r3, #128]
	bic	r2, r2, #7
	orr	r2, r2, #4
	str	r2, [r3, #128]
	ldr	r2, .L89+12
	ldr	r3, [r2, #16]
	orr	r3, r3, #4
	str	r3, [r2, #16]
	.syntax unified
	wfi
	.thumb
	.syntax unified
	ldr	ip, .L89+16
	.syntax unified
	sukima613:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L90:
	.align	2
.L89:
	.word	1476400128
	.word	-2147482624
	.word	1476396032
	.word	-536810240
	.word	.LC2
	.size	furi_hal_power_shutdown, .-furi_hal_power_shutdown
	.section	.text.furi_hal_power_reset,"ax",%progbits
	.align	1
	.global	furi_hal_power_reset
	.syntax unified
	.thumb
	.thumb_func
	.type	furi_hal_power_reset, %function
furi_hal_power_reset:
	@ Volatile: function does not return.
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	.syntax unified
	dsb 0xF
	.thumb
	.syntax unified
	ldr	r1, .L93
	ldr	r3, .L93+4
	ldr	r2, [r1, #12]
	and	r2, r2, #1792
	orrs	r3, r3, r2
	str	r3, [r1, #12]
	.syntax unified
	dsb 0xF
	.thumb
	.syntax unified
.L92:
	.syntax unified
	nop
	.thumb
	.syntax unified
	b	.L92
.L94:
	.align	2
.L93:
	.word	-536810240
	.word	100270084
	.size	furi_hal_power_reset, .-furi_hal_power_reset
	.section	.text.furi_hal_power_enable_otg,"ax",%progbits
	.align	1
	.global	furi_hal_power_enable_otg
	.syntax unified
	.thumb
	.thumb_func
	.type	furi_hal_power_enable_otg, %function
furi_hal_power_enable_otg:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, lr}
	ldr	r4, .L96
	mov	r0, r4
	bl	furi_hal_i2c_acquire
	movs	r1, #6
	mov	r0, r4
	bl	bq25896_set_boost_lim
	mov	r0, r4
	bl	bq25896_enable_otg
	movs	r0, #30
	bl	furi_delay_ms
	mov	r0, r4
	bl	bq25896_is_otg_enabled
	movs	r1, #3
	mov	r5, r0
	mov	r0, r4
	bl	bq25896_set_boost_lim
	mov	r0, r4
	bl	furi_hal_i2c_release
	mov	r0, r5
	pop	{r3, r4, r5, pc}
.L97:
	.align	2
.L96:
	.word	furi_hal_i2c_handle_power
	.size	furi_hal_power_enable_otg, .-furi_hal_power_enable_otg
	.section	.text.furi_hal_power_disable_otg,"ax",%progbits
	.align	1
	.global	furi_hal_power_disable_otg
	.syntax unified
	.thumb
	.thumb_func
	.type	furi_hal_power_disable_otg, %function
furi_hal_power_disable_otg:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	ldr	r4, .L99
	mov	r0, r4
	bl	furi_hal_i2c_acquire
	mov	r0, r4
	bl	bq25896_disable_otg
	mov	r0, r4
	pop	{r4, lr}
	b	furi_hal_i2c_release
.L100:
	.align	2
.L99:
	.word	furi_hal_i2c_handle_power
	.size	furi_hal_power_disable_otg, .-furi_hal_power_disable_otg
	.section	.text.furi_hal_power_is_otg_enabled,"ax",%progbits
	.align	1
	.global	furi_hal_power_is_otg_enabled
	.syntax unified
	.thumb
	.thumb_func
	.type	furi_hal_power_is_otg_enabled, %function
furi_hal_power_is_otg_enabled:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, lr}
	ldr	r5, .L102
	mov	r0, r5
	bl	furi_hal_i2c_acquire
	mov	r0, r5
	bl	bq25896_is_otg_enabled
	mov	r4, r0
	mov	r0, r5
	bl	furi_hal_i2c_release
	mov	r0, r4
	pop	{r3, r4, r5, pc}
.L103:
	.align	2
.L102:
	.word	furi_hal_i2c_handle_power
	.size	furi_hal_power_is_otg_enabled, .-furi_hal_power_is_otg_enabled
	.section	.text.furi_hal_power_get_battery_charge_voltage_limit,"ax",%progbits
	.align	1
	.global	furi_hal_power_get_battery_charge_voltage_limit
	.syntax unified
	.thumb
	.thumb_func
	.type	furi_hal_power_get_battery_charge_voltage_limit, %function
furi_hal_power_get_battery_charge_voltage_limit:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	ldr	r4, .L105
	vpush.64	{d8}
	mov	r0, r4
	bl	furi_hal_i2c_acquire
	mov	r0, r4
	bl	bq25896_get_vreg_voltage
	vmov	s15, r0	@ int
	vldr.32	s14, .L105+4
	vcvt.f32.u32	s15, s15
	mov	r0, r4
	vdiv.f32	s16, s15, s14
	bl	furi_hal_i2c_release
	vmov.f32	s0, s16
	vldm	sp!, {d8}
	pop	{r4, pc}
.L106:
	.align	2
.L105:
	.word	furi_hal_i2c_handle_power
	.word	1148846080
	.size	furi_hal_power_get_battery_charge_voltage_limit, .-furi_hal_power_get_battery_charge_voltage_limit
	.section	.text.furi_hal_power_set_battery_charge_voltage_limit,"ax",%progbits
	.align	1
	.global	furi_hal_power_set_battery_charge_voltage_limit
	.syntax unified
	.thumb
	.thumb_func
	.type	furi_hal_power_set_battery_charge_voltage_limit, %function
furi_hal_power_set_battery_charge_voltage_limit:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	ldr	r4, .L108
	vpush.64	{d8}
	mov	r0, r4
	vmov.f32	s16, s0
	bl	furi_hal_i2c_acquire
	vldr.32	s14, .L108+4
	vldr.32	s15, .L108+8
	vfma.f32	s15, s16, s14
	mov	r0, r4
	vcvt.u32.f32	s15, s15
	vmov	r3, s15	@ int
	uxth	r1, r3
	bl	bq25896_set_vreg_voltage
	vldm	sp!, {d8}
	mov	r0, r4
	pop	{r4, lr}
	b	furi_hal_i2c_release
.L109:
	.align	2
.L108:
	.word	furi_hal_i2c_handle_power
	.word	1148846080
	.word	973279855
	.size	furi_hal_power_set_battery_charge_voltage_limit, .-furi_hal_power_set_battery_charge_voltage_limit
	.section	.text.furi_hal_power_check_otg_fault,"ax",%progbits
	.align	1
	.global	furi_hal_power_check_otg_fault
	.syntax unified
	.thumb
	.thumb_func
	.type	furi_hal_power_check_otg_fault, %function
furi_hal_power_check_otg_fault:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, lr}
	ldr	r5, .L111
	mov	r0, r5
	bl	furi_hal_i2c_acquire
	mov	r0, r5
	bl	bq25896_check_otg_fault
	mov	r4, r0
	mov	r0, r5
	bl	furi_hal_i2c_release
	mov	r0, r4
	pop	{r3, r4, r5, pc}
.L112:
	.align	2
.L111:
	.word	furi_hal_i2c_handle_power
	.size	furi_hal_power_check_otg_fault, .-furi_hal_power_check_otg_fault
	.section	.text.furi_hal_power_check_otg_status,"ax",%progbits
	.align	1
	.global	furi_hal_power_check_otg_status
	.syntax unified
	.thumb
	.thumb_func
	.type	furi_hal_power_check_otg_status, %function
furi_hal_power_check_otg_status:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, lr}
	ldr	r0, .L118
	bl	furi_hal_i2c_acquire
	ldr	r0, .L118
	bl	bq25896_check_otg_fault
	cbz	r0, .L114
	ldr	r0, .L118
	bl	bq25896_disable_otg
.L114:
	pop	{r3, lr}
	ldr	r0, .L118
	b	furi_hal_i2c_release
.L119:
	.align	2
.L118:
	.word	furi_hal_i2c_handle_power
	.size	furi_hal_power_check_otg_status, .-furi_hal_power_check_otg_status
	.section	.text.furi_hal_power_get_battery_remaining_capacity,"ax",%progbits
	.align	1
	.global	furi_hal_power_get_battery_remaining_capacity
	.syntax unified
	.thumb
	.thumb_func
	.type	furi_hal_power_get_battery_remaining_capacity, %function
furi_hal_power_get_battery_remaining_capacity:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, lr}
	ldr	r5, .L121
	mov	r0, r5
	bl	furi_hal_i2c_acquire
	mov	r0, r5
	bl	bq27220_get_remaining_capacity
	mov	r4, r0
	mov	r0, r5
	bl	furi_hal_i2c_release
	mov	r0, r4
	pop	{r3, r4, r5, pc}
.L122:
	.align	2
.L121:
	.word	furi_hal_i2c_handle_power
	.size	furi_hal_power_get_battery_remaining_capacity, .-furi_hal_power_get_battery_remaining_capacity
	.section	.text.furi_hal_power_get_battery_full_capacity,"ax",%progbits
	.align	1
	.global	furi_hal_power_get_battery_full_capacity
	.syntax unified
	.thumb
	.thumb_func
	.type	furi_hal_power_get_battery_full_capacity, %function
furi_hal_power_get_battery_full_capacity:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, lr}
	ldr	r5, .L124
	mov	r0, r5
	bl	furi_hal_i2c_acquire
	mov	r0, r5
	bl	bq27220_get_full_charge_capacity
	mov	r4, r0
	mov	r0, r5
	bl	furi_hal_i2c_release
	mov	r0, r4
	pop	{r3, r4, r5, pc}
.L125:
	.align	2
.L124:
	.word	furi_hal_i2c_handle_power
	.size	furi_hal_power_get_battery_full_capacity, .-furi_hal_power_get_battery_full_capacity
	.section	.text.furi_hal_power_get_battery_design_capacity,"ax",%progbits
	.align	1
	.global	furi_hal_power_get_battery_design_capacity
	.syntax unified
	.thumb
	.thumb_func
	.type	furi_hal_power_get_battery_design_capacity, %function
furi_hal_power_get_battery_design_capacity:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, lr}
	ldr	r5, .L127
	mov	r0, r5
	bl	furi_hal_i2c_acquire
	mov	r0, r5
	bl	bq27220_get_design_capacity
	mov	r4, r0
	mov	r0, r5
	bl	furi_hal_i2c_release
	mov	r0, r4
	pop	{r3, r4, r5, pc}
.L128:
	.align	2
.L127:
	.word	furi_hal_i2c_handle_power
	.size	furi_hal_power_get_battery_design_capacity, .-furi_hal_power_get_battery_design_capacity
	.section	.text.furi_hal_power_get_battery_voltage,"ax",%progbits
	.align	1
	.global	furi_hal_power_get_battery_voltage
	.syntax unified
	.thumb
	.thumb_func
	.type	furi_hal_power_get_battery_voltage, %function
furi_hal_power_get_battery_voltage:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	mov	r4, r0
	vpush.64	{d8}
	ldr	r0, .L134
	vldr.32	s17, .L134+4
	bl	furi_hal_i2c_acquire
	cbnz	r4, .L130
	ldr	r0, .L134
	bl	bq25896_get_vbat_voltage
.L133:
	vmov	s15, r0	@ int
	vcvt.f32.u32	s15, s15
	ldr	r0, .L134
	vdiv.f32	s16, s15, s17
	bl	furi_hal_i2c_release
	vmov.f32	s0, s16
	vldm	sp!, {d8}
	pop	{r4, pc}
.L130:
	cmp	r4, #1
	bne	.L132
	ldr	r0, .L134
	bl	bq27220_get_voltage
	b	.L133
.L132:
	mov	ip, #0
	.syntax unified
	sukima971:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L135:
	.align	2
.L134:
	.word	furi_hal_i2c_handle_power
	.word	1148846080
	.size	furi_hal_power_get_battery_voltage, .-furi_hal_power_get_battery_voltage
	.section	.text.furi_hal_power_get_battery_current,"ax",%progbits
	.align	1
	.global	furi_hal_power_get_battery_current
	.syntax unified
	.thumb
	.thumb_func
	.type	furi_hal_power_get_battery_current, %function
furi_hal_power_get_battery_current:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	mov	r4, r0
	vpush.64	{d8}
	ldr	r0, .L141
	vldr.32	s17, .L141+4
	bl	furi_hal_i2c_acquire
	cbnz	r4, .L137
	ldr	r0, .L141
	bl	bq25896_get_vbat_current
	vmov	s15, r0	@ int
	vcvt.f32.u32	s15, s15
.L140:
	vdiv.f32	s16, s15, s17
	ldr	r0, .L141
	bl	furi_hal_i2c_release
	vmov.f32	s0, s16
	vldm	sp!, {d8}
	pop	{r4, pc}
.L137:
	cmp	r4, #1
	bne	.L139
	ldr	r0, .L141
	bl	bq27220_get_current
	vmov	s15, r0	@ int
	vcvt.f32.s32	s15, s15
	b	.L140
.L139:
	mov	ip, #0
	.syntax unified
	sukima1026:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L142:
	.align	2
.L141:
	.word	furi_hal_i2c_handle_power
	.word	1148846080
	.size	furi_hal_power_get_battery_current, .-furi_hal_power_get_battery_current
	.section	.text.furi_hal_power_get_battery_temperature,"ax",%progbits
	.align	1
	.global	furi_hal_power_get_battery_temperature
	.syntax unified
	.thumb
	.thumb_func
	.type	furi_hal_power_get_battery_temperature, %function
furi_hal_power_get_battery_temperature:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	mov	r4, r0
	vpush.64	{d8}
	ldr	r0, .L148
	bl	furi_hal_i2c_acquire
	cbnz	r4, .L144
	ldr	r0, .L148
	bl	bq25896_get_ntc_mpct
	vmov	s15, r0	@ int
	vldr.32	s13, .L148+4
	vcvt.f32.u32	s15, s15
	vdiv.f32	s14, s15, s13
	vldr.32	s15, .L148+8
	vsub.f32	s15, s15, s14
	vldr.32	s14, .L148+12
.L147:
	vdiv.f32	s16, s15, s14
.L145:
	ldr	r0, .L148
	bl	furi_hal_i2c_release
	vmov.f32	s0, s16
	vldm	sp!, {d8}
	pop	{r4, pc}
.L144:
	cmp	r4, #1
	bne	.L146
	ldr	r0, .L148
	bl	bq27220_get_temperature
	vmov	s15, r0	@ int
	vldr.32	s14, .L148+16
	vcvt.f32.u32	s15, s15
	vsub.f32	s15, s15, s14
	vmov.f32	s14, #1.0e+1
	b	.L147
.L146:
	vldr.32	s16, .L148+20
	b	.L145
.L149:
	.align	2
.L148:
	.word	furi_hal_i2c_handle_power
	.word	1148846080
	.word	1116602368
	.word	1058642330
	.word	1160425472
	.word	0
	.size	furi_hal_power_get_battery_temperature, .-furi_hal_power_get_battery_temperature
	.section	.text.furi_hal_power_get_usb_voltage,"ax",%progbits
	.align	1
	.global	furi_hal_power_get_usb_voltage
	.syntax unified
	.thumb
	.thumb_func
	.type	furi_hal_power_get_usb_voltage, %function
furi_hal_power_get_usb_voltage:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	ldr	r4, .L151
	vpush.64	{d8}
	mov	r0, r4
	bl	furi_hal_i2c_acquire
	mov	r0, r4
	bl	bq25896_get_vbus_voltage
	vmov	s15, r0	@ int
	vldr.32	s14, .L151+4
	vcvt.f32.u32	s15, s15
	mov	r0, r4
	vdiv.f32	s16, s15, s14
	bl	furi_hal_i2c_release
	vmov.f32	s0, s16
	vldm	sp!, {d8}
	pop	{r4, pc}
.L152:
	.align	2
.L151:
	.word	furi_hal_i2c_handle_power
	.word	1148846080
	.size	furi_hal_power_get_usb_voltage, .-furi_hal_power_get_usb_voltage
	.section	.text.furi_hal_power_enable_external_3_3v,"ax",%progbits
	.align	1
	.global	furi_hal_power_enable_external_3_3v
	.syntax unified
	.thumb
	.thumb_func
	.type	furi_hal_power_enable_external_3_3v, %function
furi_hal_power_enable_external_3_3v:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	ldr	r3, .L154
	ldr	r2, [r3]
	ldrh	r3, [r3, #4]
	str	r3, [r2, #24]
	bx	lr
.L155:
	.align	2
.L154:
	.word	gpio_periph_power
	.size	furi_hal_power_enable_external_3_3v, .-furi_hal_power_enable_external_3_3v
	.section	.text.furi_hal_power_off,"ax",%progbits
	.align	1
	.global	furi_hal_power_off
	.syntax unified
	.thumb
	.thumb_func
	.type	furi_hal_power_off, %function
furi_hal_power_off:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	bl	furi_hal_rtc_prepare_for_shutdown
	ldr	r4, .L157
	movs	r0, #1
	bl	furi_hal_power_enable_external_3_3v
	bl	furi_hal_vibro_on
	movw	r0, #50000
	bl	furi_delay_us
	mov	r0, r4
	bl	furi_hal_i2c_acquire
	mov	r0, r4
	bl	bq25896_poweroff
	mov	r0, r4
	bl	furi_hal_i2c_release
	pop	{r4, lr}
	movs	r0, #0
	b	furi_hal_vibro_on
.L158:
	.align	2
.L157:
	.word	furi_hal_i2c_handle_power
	.size	furi_hal_power_off, .-furi_hal_power_off
	.section	.text.furi_hal_power_disable_external_3_3v,"ax",%progbits
	.align	1
	.global	furi_hal_power_disable_external_3_3v
	.syntax unified
	.thumb
	.thumb_func
	.type	furi_hal_power_disable_external_3_3v, %function
furi_hal_power_disable_external_3_3v:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	ldr	r3, .L160
	ldr	r2, [r3]
	ldrh	r3, [r3, #4]
	lsls	r3, r3, #16
	str	r3, [r2, #24]
	bx	lr
.L161:
	.align	2
.L160:
	.word	gpio_periph_power
	.size	furi_hal_power_disable_external_3_3v, .-furi_hal_power_disable_external_3_3v
	.section	.text.furi_hal_power_suppress_charge_enter,"ax",%progbits
	.align	1
	.global	furi_hal_power_suppress_charge_enter
	.syntax unified
	.thumb
	.thumb_func
	.type	furi_hal_power_suppress_charge_enter, %function
furi_hal_power_suppress_charge_enter:
	@ args = 0, pretend = 0, frame = 8
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r2, r4, r5, lr}
	mov	r5, sp
	mov	r0, r5
	bl	__furi_critical_enter
	ldr	r2, .L164
	ldrb	r4, [r2, #1]	@ zero_extendqisi2
	ldrb	r3, [r2, #1]	@ zero_extendqisi2
	adds	r3, r3, #1
	uxtb	r4, r4
	uxtb	r3, r3
	ldm	r5, {r0, r1}
	strb	r3, [r2, #1]
	bl	__furi_critical_exit
	cbnz	r4, .L162
	ldr	r0, .L164+4
	bl	furi_hal_i2c_acquire
	ldr	r0, .L164+4
	bl	bq25896_disable_charging
	ldr	r0, .L164+4
	add	sp, sp, #12
	@ sp needed
	pop	{r4, r5, lr}
	b	furi_hal_i2c_release
.L162:
	add	sp, sp, #12
	@ sp needed
	pop	{r4, r5, pc}
.L165:
	.align	2
.L164:
	.word	furi_hal_power
	.word	furi_hal_i2c_handle_power
	.size	furi_hal_power_suppress_charge_enter, .-furi_hal_power_suppress_charge_enter
	.section	.text.furi_hal_power_suppress_charge_exit,"ax",%progbits
	.align	1
	.global	furi_hal_power_suppress_charge_exit
	.syntax unified
	.thumb
	.thumb_func
	.type	furi_hal_power_suppress_charge_exit, %function
furi_hal_power_suppress_charge_exit:
	@ args = 0, pretend = 0, frame = 8
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r2, r4, r5, lr}
	mov	r5, sp
	mov	r0, r5
	bl	__furi_critical_enter
	ldr	r2, .L168
	ldrb	r3, [r2, #1]	@ zero_extendqisi2
	subs	r3, r3, #1
	uxtb	r3, r3
	strb	r3, [r2, #1]
	ldrb	r4, [r2, #1]	@ zero_extendqisi2
	ldm	r5, {r0, r1}
	uxtb	r4, r4
	bl	__furi_critical_exit
	cbnz	r4, .L166
	ldr	r0, .L168+4
	bl	furi_hal_i2c_acquire
	ldr	r0, .L168+4
	bl	bq25896_enable_charging
	ldr	r0, .L168+4
	add	sp, sp, #12
	@ sp needed
	pop	{r4, r5, lr}
	b	furi_hal_i2c_release
.L166:
	add	sp, sp, #12
	@ sp needed
	pop	{r4, r5, pc}
.L169:
	.align	2
.L168:
	.word	furi_hal_power
	.word	furi_hal_i2c_handle_power
	.size	furi_hal_power_suppress_charge_exit, .-furi_hal_power_suppress_charge_exit
	.section	.rodata.furi_hal_power_info_get.str1.1,"aMS",%progbits,1
.LC3:
	.ascii	"charged\000"
.LC4:
	.ascii	"discharging\000"
.LC5:
	.ascii	"charging\000"
.LC6:
	.ascii	"format\000"
.LC7:
	.ascii	"2\000"
.LC8:
	.ascii	"major\000"
.LC9:
	.ascii	"1\000"
.LC10:
	.ascii	"minor\000"
.LC11:
	.ascii	"power\000"
.LC12:
	.ascii	"info\000"
.LC13:
	.ascii	"charge\000"
.LC14:
	.ascii	"%u\000"
.LC15:
	.ascii	"level\000"
.LC16:
	.ascii	"state\000"
.LC17:
	.ascii	"limit\000"
.LC18:
	.ascii	"voltage\000"
.LC19:
	.ascii	"battery\000"
.LC20:
	.ascii	"%d\000"
.LC21:
	.ascii	"current\000"
.LC22:
	.ascii	"temp\000"
.LC23:
	.ascii	"health\000"
.LC24:
	.ascii	"capacity\000"
.LC25:
	.ascii	"%lu\000"
.LC26:
	.ascii	"remain\000"
.LC27:
	.ascii	"full\000"
.LC28:
	.ascii	"design\000"
	.section	.text.furi_hal_power_info_get,"ax",%progbits
	.align	1
	.global	furi_hal_power_info_get
	.syntax unified
	.thumb
	.thumb_func
	.type	furi_hal_power_info_get, %function
furi_hal_power_info_get:
	@ args = 0, pretend = 0, frame = 24
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, r8, r9, lr}
	vpush.64	{d8}
	mov	r7, r1
	sub	sp, sp, #44
	mov	r8, r2
	mov	r4, r0
	cbnz	r0, .L171
	mov	ip, #2
	.syntax unified
	sukima1315:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L171:
	bl	furi_string_alloc
	mov	r5, r0
	bl	furi_string_alloc
	str	r4, [sp, #28]
	cmp	r7, #46
	mov	r4, #0
	str	r8, [sp, #36]
	strd	r0, r5, [sp, #20]
	ldr	r2, .L178
	ldr	r3, .L178+4
	ldr	r9, .L178+100
	ldr	r8, .L178+104
	strb	r7, [sp, #32]
	mov	r6, r0
	strb	r4, [sp, #33]
	bne	.L172
	strd	r3, r2, [sp]
	mov	r1, r4
	ldr	r3, .L178+8
	movs	r2, #2
	add	r0, sp, #20
	bl	property_value_out
	strd	r8, r9, [sp]
	ldr	r3, .L178+8
	movs	r2, #2
	mov	r1, r4
	add	r0, sp, #20
	bl	property_value_out
.L173:
	bl	furi_hal_power_get_pct
	ldr	r3, .L178+12
	ldr	r1, .L178+16
	str	r0, [sp, #4]
	mov	r4, r0
	str	r3, [sp]
	movs	r2, #2
	ldr	r3, .L178+20
	add	r0, sp, #20
	bl	property_value_out
	bl	furi_hal_power_is_charging
	cmp	r0, #0
	beq	.L176
	cmp	r4, #99
	bhi	.L175
	bl	furi_hal_power_is_charging_done
	cmp	r0, #0
	beq	.L177
.L175:
	ldr	r3, .L178+24
.L174:
	str	r3, [sp, #4]
	ldr	r3, .L178+28
	str	r3, [sp]
	add	r0, sp, #20
	ldr	r3, .L178+20
	vldr.32	s16, .L178+32
	ldr	r4, .L178+36
	movs	r2, #2
	movs	r1, #0
	bl	property_value_out
	bl	furi_hal_power_get_battery_charge_voltage_limit
	vmul.f32	s0, s0, s16
	ldr	r1, .L178+16
	str	r4, [sp]
	vcvt.u32.f32	s0, s0
	movs	r2, #3
	vmov	r3, s0	@ int
	uxth	r3, r3
	str	r3, [sp, #8]
	ldr	r3, .L178+40
	str	r3, [sp, #4]
	add	r0, sp, #20
	ldr	r3, .L178+20
	bl	property_value_out
	movs	r0, #1
	bl	furi_hal_power_get_battery_voltage
	vmul.f32	s0, s0, s16
	ldr	r1, .L178+16
	vcvt.u32.f32	s0, s0
	movs	r2, #2
	vmov	r3, s0	@ int
	uxth	r3, r3
	strd	r4, r3, [sp]
	add	r0, sp, #20
	ldr	r3, .L178+44
	bl	property_value_out
	movs	r0, #1
	bl	furi_hal_power_get_battery_current
	vmul.f32	s0, s0, s16
	ldr	r1, .L178+48
	vcvt.s32.f32	s0, s0
	movs	r2, #2
	vmov	r3, s0	@ int
	sxth	r3, r3
	str	r3, [sp, #4]
	ldr	r3, .L178+52
	str	r3, [sp]
	add	r0, sp, #20
	ldr	r3, .L178+44
	bl	property_value_out
	movs	r0, #1
	bl	furi_hal_power_get_battery_temperature
	vcvt.s32.f32	s0, s0
	ldr	r1, .L178+48
	vmov	r3, s0	@ int
	sxth	r3, r3
	str	r3, [sp, #4]
	ldr	r3, .L178+56
	str	r3, [sp]
	movs	r2, #2
	ldr	r3, .L178+44
	add	r0, sp, #20
	bl	property_value_out
	bl	furi_hal_power_get_bat_health_pct
	ldr	r3, .L178+60
	ldr	r1, .L178+16
	str	r0, [sp, #4]
	str	r3, [sp]
	movs	r2, #2
	ldr	r3, .L178+44
	add	r0, sp, #20
	bl	property_value_out
	bl	furi_hal_power_get_battery_remaining_capacity
	ldr	r3, .L178+64
	ldr	r1, .L178+68
	str	r0, [sp, #4]
	str	r3, [sp]
	movs	r2, #2
	ldr	r3, .L178+72
	add	r0, sp, #20
	bl	property_value_out
	bl	furi_hal_power_get_battery_full_capacity
	ldr	r3, .L178+76
	ldr	r1, .L178+68
	str	r0, [sp, #4]
	str	r3, [sp]
	movs	r2, #2
	add	r0, sp, #20
	ldr	r3, .L178+72
	bl	property_value_out
	movs	r3, #1
	strb	r3, [sp, #33]
	bl	furi_hal_power_get_battery_design_capacity
	ldr	r3, .L178+80
	ldr	r1, .L178+68
	str	r0, [sp, #4]
	movs	r2, #2
	str	r3, [sp]
	add	r0, sp, #20
	ldr	r3, .L178+72
	bl	property_value_out
	mov	r0, r6
	bl	furi_string_free
	mov	r0, r5
	bl	furi_string_free
	add	sp, sp, #44
	@ sp needed
	vldm	sp!, {d8}
	pop	{r4, r5, r6, r7, r8, r9, pc}
.L172:
	ldr	r7, .L178+84
	str	r7, [sp]
	strd	r3, r2, [sp, #4]
	mov	r1, r4
	add	r0, sp, #20
	ldr	r3, .L178+88
	movs	r2, #3
	bl	property_value_out
	strd	r8, r9, [sp, #4]
	ldr	r3, .L178+88
	str	r7, [sp]
	movs	r2, #3
	mov	r1, r4
	add	r0, sp, #20
	bl	property_value_out
	b	.L173
.L176:
	ldr	r3, .L178+92
	b	.L174
.L177:
	ldr	r3, .L178+96
	b	.L174
.L179:
	.align	2
.L178:
	.word	.LC7
	.word	.LC8
	.word	.LC6
	.word	.LC15
	.word	.LC14
	.word	.LC13
	.word	.LC3
	.word	.LC16
	.word	1148846080
	.word	.LC18
	.word	.LC17
	.word	.LC19
	.word	.LC20
	.word	.LC21
	.word	.LC22
	.word	.LC23
	.word	.LC26
	.word	.LC25
	.word	.LC24
	.word	.LC27
	.word	.LC28
	.word	.LC12
	.word	.LC11
	.word	.LC4
	.word	.LC5
	.word	.LC9
	.word	.LC10
	.size	furi_hal_power_info_get, .-furi_hal_power_info_get
	.section	.rodata.furi_hal_power_debug_get.str1.1,"aMS",%progbits,1
.LC29:
	.ascii	"0\000"
.LC30:
	.ascii	"charger\000"
.LC31:
	.ascii	"vbus\000"
.LC32:
	.ascii	"vsys\000"
.LC33:
	.ascii	"vbat\000"
.LC34:
	.ascii	"vreg\000"
.LC35:
	.ascii	"ntc\000"
.LC36:
	.ascii	"gauge\000"
.LC37:
	.ascii	"calmd\000"
.LC38:
	.ascii	"sec\000"
.LC39:
	.ascii	"edv2\000"
.LC40:
	.ascii	"vdq\000"
.LC41:
	.ascii	"initcomp\000"
.LC42:
	.ascii	"smth\000"
.LC43:
	.ascii	"btpint\000"
.LC44:
	.ascii	"cfgupdate\000"
.LC45:
	.ascii	"chginh\000"
.LC46:
	.ascii	"fc\000"
.LC47:
	.ascii	"otd\000"
.LC48:
	.ascii	"otc\000"
.LC49:
	.ascii	"sleep\000"
.LC50:
	.ascii	"ocvfail\000"
.LC51:
	.ascii	"ocvcomp\000"
.LC52:
	.ascii	"fd\000"
.LC53:
	.ascii	"dsg\000"
.LC54:
	.ascii	"sysdwn\000"
.LC55:
	.ascii	"tda\000"
.LC56:
	.ascii	"battpres\000"
.LC57:
	.ascii	"authgd\000"
.LC58:
	.ascii	"ocvgd\000"
.LC59:
	.ascii	"tca\000"
.LC60:
	.ascii	"rsvd\000"
.LC61:
	.ascii	"temperature\000"
	.section	.text.furi_hal_power_debug_get,"ax",%progbits
	.align	1
	.global	furi_hal_power_debug_get
	.syntax unified
	.thumb
	.thumb_func
	.type	furi_hal_power_debug_get, %function
furi_hal_power_debug_get:
	@ args = 0, pretend = 0, frame = 32
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, r8, lr}
	mov	r7, r1
	sub	sp, sp, #48
	mov	r6, r0
	cbnz	r0, .L181
	mov	ip, #2
	.syntax unified
	sukima1573:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L181:
	bl	furi_string_alloc
	mov	r4, r0
	bl	furi_string_alloc
	movs	r3, #46
	strd	r0, r4, [sp, #28]
	mov	r5, r0
	ldr	r0, .L191
	str	r6, [sp, #36]
	strh	r3, [sp, #40]	@ movhi
	str	r7, [sp, #44]
	bl	furi_hal_i2c_acquire
	ldr	r3, .L191+4
	str	r3, [sp, #4]
	ldr	r3, .L191+8
	str	r3, [sp]
	movs	r2, #2
	ldr	r3, .L191+12
	ldr	r7, .L191+16
	ldr	r8, .L191+132
	movs	r1, #0
	add	r0, sp, #28
	bl	property_value_out
	ldr	r3, .L191+20
	str	r3, [sp, #4]
	ldr	r3, .L191+24
	str	r3, [sp]
	movs	r2, #2
	ldr	r3, .L191+12
	movs	r1, #0
	add	r0, sp, #28
	bl	property_value_out
	ldr	r0, .L191
	bl	bq25896_get_vbus_voltage
	ldr	r3, .L191+28
	ldr	r1, .L191+32
	str	r0, [sp, #4]
	movs	r2, #2
	str	r3, [sp]
	add	r0, sp, #28
	ldr	r3, .L191+36
	bl	property_value_out
	ldr	r0, .L191
	bl	bq25896_get_vsys_voltage
	ldr	r3, .L191+40
	ldr	r1, .L191+32
	str	r0, [sp, #4]
	movs	r2, #2
	str	r3, [sp]
	add	r0, sp, #28
	ldr	r3, .L191+36
	bl	property_value_out
	ldr	r0, .L191
	bl	bq25896_get_vbat_voltage
	ldr	r3, .L191+44
	ldr	r1, .L191+32
	str	r0, [sp, #4]
	movs	r2, #2
	str	r3, [sp]
	add	r0, sp, #28
	ldr	r3, .L191+36
	bl	property_value_out
	ldr	r0, .L191
	bl	bq25896_get_vreg_voltage
	ldr	r3, .L191+48
	ldr	r1, .L191+32
	str	r0, [sp, #4]
	movs	r2, #2
	str	r3, [sp]
	add	r0, sp, #28
	ldr	r3, .L191+36
	bl	property_value_out
	ldr	r0, .L191
	bl	bq25896_get_vbat_current
	ldr	r3, .L191+36
	ldr	r1, .L191+32
	str	r0, [sp, #4]
	movs	r2, #2
	add	r0, sp, #28
	str	r7, [sp]
	bl	property_value_out
	ldr	r0, .L191
	bl	bq25896_get_ntc_mpct
	add	r1, sp, #20
	mov	r6, r0
	ldr	r0, .L191
	bl	bq27220_get_battery_status
	cmp	r0, #0
	beq	.L182
	ldr	r0, .L191
	add	r1, sp, #24
	bl	bq27220_get_operation_status
	cmp	r0, #0
	beq	.L182
	strd	r8, r6, [sp]
	ldr	r3, .L191+36
	ldr	r1, .L191+52
	ldr	r6, .L191+56
	movs	r2, #2
	add	r0, sp, #28
	bl	property_value_out
	ldrb	r3, [sp, #24]	@ zero_extendqisi2
	ldr	r1, .L191+32
	and	r3, r3, #1
	str	r3, [sp, #4]
	ldr	r3, .L191+60
	str	r3, [sp]
	movs	r2, #2
	ldr	r3, .L191+64
	add	r0, sp, #28
	bl	property_value_out
	ldrb	r3, [sp, #24]	@ zero_extendqisi2
	ldr	r1, .L191+32
	ubfx	r3, r3, #1, #2
	str	r3, [sp, #4]
	ldr	r3, .L191+68
	str	r3, [sp]
	movs	r2, #2
	ldr	r3, .L191+64
	add	r0, sp, #28
	bl	property_value_out
	ldrb	r3, [sp, #24]	@ zero_extendqisi2
	ldr	r1, .L191+32
	ubfx	r3, r3, #3, #1
	str	r3, [sp, #4]
	ldr	r3, .L191+72
	str	r3, [sp]
	movs	r2, #2
	ldr	r3, .L191+64
	add	r0, sp, #28
	bl	property_value_out
	ldrb	r3, [sp, #24]	@ zero_extendqisi2
	ldr	r1, .L191+32
	ubfx	r3, r3, #4, #1
	str	r3, [sp, #4]
	ldr	r3, .L191+76
	str	r3, [sp]
	movs	r2, #2
	ldr	r3, .L191+64
	add	r0, sp, #28
	bl	property_value_out
	ldrb	r3, [sp, #24]	@ zero_extendqisi2
	ldr	r1, .L191+32
	ubfx	r3, r3, #5, #1
	str	r3, [sp, #4]
	ldr	r3, .L191+80
	str	r3, [sp]
	movs	r2, #2
	ldr	r3, .L191+64
	add	r0, sp, #28
	bl	property_value_out
	ldrb	r3, [sp, #24]	@ zero_extendqisi2
	ldr	r1, .L191+32
	ubfx	r3, r3, #6, #1
	str	r3, [sp, #4]
	ldr	r3, .L191+84
	str	r3, [sp]
	movs	r2, #2
	ldr	r3, .L191+64
	add	r0, sp, #28
	bl	property_value_out
	ldrb	r3, [sp, #24]	@ zero_extendqisi2
	ldr	r1, .L191+32
	lsrs	r3, r3, #7
	str	r3, [sp, #4]
	ldr	r3, .L191+88
	str	r3, [sp]
	movs	r2, #2
	ldr	r3, .L191+64
	add	r0, sp, #28
	bl	property_value_out
	ldrb	r3, [sp, #25]	@ zero_extendqisi2
	ldr	r1, .L191+32
	ubfx	r3, r3, #2, #1
	str	r3, [sp, #4]
	ldr	r3, .L191+92
	str	r3, [sp]
	movs	r2, #2
	ldr	r3, .L191+64
	add	r0, sp, #28
	bl	property_value_out
	ldrb	r3, [sp, #21]	@ zero_extendqisi2
	ldr	r1, .L191+32
	and	r3, r3, #1
	str	r3, [sp, #4]
	ldr	r3, .L191+96
	str	r3, [sp]
	movs	r2, #2
	ldr	r3, .L191+64
	add	r0, sp, #28
	bl	property_value_out
	ldrb	r3, [sp, #21]	@ zero_extendqisi2
	ldr	r1, .L191+32
	ubfx	r3, r3, #1, #1
	str	r3, [sp, #4]
	ldr	r3, .L191+100
	str	r3, [sp]
	movs	r2, #2
	ldr	r3, .L191+64
	add	r0, sp, #28
	bl	property_value_out
	ldrb	r3, [sp, #21]	@ zero_extendqisi2
	ldr	r1, .L191+32
	ubfx	r3, r3, #2, #1
	str	r3, [sp, #4]
	ldr	r3, .L191+104
	str	r3, [sp]
	movs	r2, #2
	ldr	r3, .L191+64
	add	r0, sp, #28
	bl	property_value_out
	ldrb	r3, [sp, #21]	@ zero_extendqisi2
	ldr	r1, .L191+32
	ubfx	r3, r3, #3, #1
	str	r3, [sp, #4]
	ldr	r3, .L191+108
	str	r3, [sp]
	movs	r2, #2
	ldr	r3, .L191+64
	add	r0, sp, #28
	bl	property_value_out
	ldrb	r3, [sp, #21]	@ zero_extendqisi2
	ldr	r1, .L191+32
	ubfx	r3, r3, #4, #1
	str	r3, [sp, #4]
	ldr	r3, .L191+112
	str	r3, [sp]
	movs	r2, #2
	ldr	r3, .L191+64
	add	r0, sp, #28
	bl	property_value_out
	ldrb	r3, [sp, #21]	@ zero_extendqisi2
	ldr	r1, .L191+32
	ubfx	r3, r3, #5, #1
	str	r3, [sp, #4]
	ldr	r3, .L191+116
	str	r3, [sp]
	movs	r2, #2
	ldr	r3, .L191+64
	add	r0, sp, #28
	bl	property_value_out
	ldrb	r3, [sp, #21]	@ zero_extendqisi2
	ldr	r1, .L191+32
	ubfx	r3, r3, #6, #1
	str	r3, [sp, #4]
	ldr	r3, .L191+120
	str	r3, [sp]
	movs	r2, #2
	ldr	r3, .L191+64
	add	r0, sp, #28
	bl	property_value_out
	ldrb	r3, [sp, #21]	@ zero_extendqisi2
	ldr	r1, .L191+32
	lsrs	r3, r3, #7
	str	r3, [sp, #4]
	ldr	r3, .L191+124
	str	r3, [sp]
	movs	r2, #2
	ldr	r3, .L191+64
	add	r0, sp, #28
	bl	property_value_out
	ldrb	r3, [sp, #20]	@ zero_extendqisi2
	ldr	r1, .L191+32
	and	r3, r3, #1
	str	r3, [sp, #4]
	ldr	r3, .L191+128
	str	r3, [sp]
	movs	r2, #2
	ldr	r3, .L191+64
	add	r0, sp, #28
	bl	property_value_out
	ldrb	r3, [sp, #20]	@ zero_extendqisi2
	ldr	r1, .L191+32
	ubfx	r3, r3, #1, #1
	str	r3, [sp, #4]
	b	.L192
.L193:
	.align	2
.L191:
	.word	furi_hal_i2c_handle_power
	.word	.LC9
	.word	.LC8
	.word	.LC6
	.word	.LC21
	.word	.LC29
	.word	.LC10
	.word	.LC31
	.word	.LC20
	.word	.LC30
	.word	.LC32
	.word	.LC33
	.word	.LC34
	.word	.LC25
	.word	.LC24
	.word	.LC37
	.word	.LC36
	.word	.LC38
	.word	.LC39
	.word	.LC40
	.word	.LC41
	.word	.LC42
	.word	.LC43
	.word	.LC44
	.word	.LC45
	.word	.LC46
	.word	.LC47
	.word	.LC48
	.word	.LC49
	.word	.LC50
	.word	.LC51
	.word	.LC52
	.word	.LC53
	.word	.LC35
.L192:
	ldr	r3, .L194
	str	r3, [sp]
	movs	r2, #2
	ldr	r3, .L194+4
	add	r0, sp, #28
	bl	property_value_out
	ldrb	r3, [sp, #20]	@ zero_extendqisi2
	ldr	r1, .L194+8
	ubfx	r3, r3, #2, #1
	str	r3, [sp, #4]
	ldr	r3, .L194+12
	str	r3, [sp]
	movs	r2, #2
	ldr	r3, .L194+4
	add	r0, sp, #28
	bl	property_value_out
	ldrb	r3, [sp, #20]	@ zero_extendqisi2
	ldr	r1, .L194+8
	ubfx	r3, r3, #3, #1
	str	r3, [sp, #4]
	ldr	r3, .L194+16
	str	r3, [sp]
	movs	r2, #2
	ldr	r3, .L194+4
	add	r0, sp, #28
	bl	property_value_out
	ldrb	r3, [sp, #20]	@ zero_extendqisi2
	ldr	r1, .L194+8
	ubfx	r3, r3, #4, #1
	str	r3, [sp, #4]
	ldr	r3, .L194+20
	str	r3, [sp]
	movs	r2, #2
	ldr	r3, .L194+4
	add	r0, sp, #28
	bl	property_value_out
	ldrb	r3, [sp, #20]	@ zero_extendqisi2
	ldr	r1, .L194+8
	ubfx	r3, r3, #5, #1
	str	r3, [sp, #4]
	ldr	r3, .L194+24
	str	r3, [sp]
	movs	r2, #2
	ldr	r3, .L194+4
	add	r0, sp, #28
	bl	property_value_out
	ldrb	r3, [sp, #20]	@ zero_extendqisi2
	ldr	r1, .L194+8
	ubfx	r3, r3, #6, #1
	str	r3, [sp, #4]
	ldr	r3, .L194+28
	str	r3, [sp]
	movs	r2, #2
	ldr	r3, .L194+4
	add	r0, sp, #28
	bl	property_value_out
	ldrb	r3, [sp, #20]	@ zero_extendqisi2
	ldr	r1, .L194+8
	lsrs	r3, r3, #7
	str	r3, [sp, #4]
	ldr	r3, .L194+32
	str	r3, [sp]
	movs	r2, #2
	ldr	r3, .L194+4
	add	r0, sp, #28
	bl	property_value_out
	ldr	r0, .L194+36
	bl	bq27220_get_full_charge_capacity
	ldr	r3, .L194+40
	ldr	r1, .L194+8
	str	r0, [sp, #8]
	movs	r2, #3
	str	r3, [sp, #4]
	str	r6, [sp]
	ldr	r3, .L194+4
	add	r0, sp, #28
	bl	property_value_out
	ldr	r0, .L194+36
	bl	bq27220_get_design_capacity
	ldr	r3, .L194+44
	ldr	r1, .L194+8
	str	r0, [sp, #8]
	strd	r6, r3, [sp]
	movs	r2, #3
	ldr	r3, .L194+4
	add	r0, sp, #28
	bl	property_value_out
	ldr	r0, .L194+36
	bl	bq27220_get_remaining_capacity
	ldr	r3, .L194+48
	ldr	r1, .L194+8
	str	r0, [sp, #8]
	strd	r6, r3, [sp]
	movs	r2, #3
	ldr	r3, .L194+4
	ldr	r6, .L194+52
	add	r0, sp, #28
	bl	property_value_out
	ldr	r0, .L194+36
	bl	bq27220_get_state_of_charge
	ldr	r3, .L194+56
	ldr	r1, .L194+8
	str	r0, [sp, #8]
	movs	r2, #3
	str	r3, [sp, #4]
	add	r0, sp, #28
	ldr	r3, .L194+4
	str	r6, [sp]
	bl	property_value_out
	ldr	r0, .L194+36
	bl	bq27220_get_state_of_health
	ldr	r3, .L194+60
	ldr	r1, .L194+8
	str	r0, [sp, #8]
	movs	r2, #3
	strd	r6, r3, [sp]
	add	r0, sp, #28
	ldr	r3, .L194+4
	bl	property_value_out
	ldr	r0, .L194+36
	bl	bq27220_get_voltage
	ldr	r3, .L194+64
	ldr	r1, .L194+8
	str	r0, [sp, #4]
	movs	r2, #2
	str	r3, [sp]
	add	r0, sp, #28
	ldr	r3, .L194+4
	bl	property_value_out
	ldr	r0, .L194+36
	bl	bq27220_get_current
	ldr	r1, .L194+8
	ldr	r3, .L194+4
	movs	r2, #2
	strd	r7, r0, [sp]
	add	r0, sp, #28
	bl	property_value_out
	movs	r3, #1
	ldr	r0, .L194+36
	strb	r3, [sp, #41]
	bl	bq27220_get_temperature
	vmov	s15, r0	@ int
	vldr.32	s14, .L194+68
	ldr	r3, .L194+72
	str	r3, [sp]
	vcvt.f32.u32	s15, s15
	vmov.f32	s13, #1.0e+1
	vsub.f32	s15, s15, s14
	ldr	r3, .L194+4
	ldr	r1, .L194+8
	vdiv.f32	s14, s15, s13
	movs	r2, #2
	vcvt.s32.f32	s14, s14
	vstr.32	s14, [sp, #4]	@ int
.L190:
	add	r0, sp, #28
	bl	property_value_out
	mov	r0, r5
	bl	furi_string_free
	mov	r0, r4
	bl	furi_string_free
	ldr	r0, .L194+36
	bl	furi_hal_i2c_release
	add	sp, sp, #48
	@ sp needed
	pop	{r4, r5, r6, r7, r8, pc}
.L182:
	movs	r3, #1
	strb	r3, [sp, #41]
	strd	r8, r6, [sp]
	ldr	r3, .L194+76
	ldr	r1, .L194+80
	movs	r2, #2
	b	.L190
.L195:
	.align	2
.L194:
	.word	.LC54
	.word	.LC36
	.word	.LC20
	.word	.LC55
	.word	.LC56
	.word	.LC57
	.word	.LC58
	.word	.LC59
	.word	.LC60
	.word	furi_hal_i2c_handle_power
	.word	.LC27
	.word	.LC28
	.word	.LC26
	.word	.LC16
	.word	.LC13
	.word	.LC23
	.word	.LC18
	.word	1160425472
	.word	.LC61
	.word	.LC30
	.word	.LC25
	.size	furi_hal_power_debug_get, .-furi_hal_power_debug_get
	.section	.bss.furi_hal_power,"aw",%nobits
	.type	furi_hal_power, %object
	.size	furi_hal_power, 4
furi_hal_power:
	.space	4
