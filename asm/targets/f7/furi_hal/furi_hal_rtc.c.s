@ Main firmware build of targets/f7/furi_hal/furi_hal_rtc.c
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
	.file	"furi_hal_rtc.c"
	.text
	.section	.text.furi_hal_rtc_reset,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	furi_hal_rtc_reset, %function
furi_hal_rtc_reset:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	mov	r3, #1476395008
	ldr	r2, [r3, #144]
	orr	r2, r2, #65536
	str	r2, [r3, #144]
	ldr	r2, [r3, #144]
	bic	r2, r2, #65536
	str	r2, [r3, #144]
	bx	lr
	.size	furi_hal_rtc_reset, .-furi_hal_rtc_reset
	.section	.text.furi_hal_rtc_start_clock_and_switch,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	furi_hal_rtc_start_clock_and_switch, %function
furi_hal_rtc_start_clock_and_switch:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	ldr	r2, .L13
	push	{r3, r4, r5, lr}
	ldr	r3, [r2]
	mov	r4, #1476395008
	orr	r3, r3, #256
	str	r3, [r2]
	ldr	r3, [r4, #148]
	orr	r3, r3, #1
	str	r3, [r4, #148]
	ldr	r3, [r4, #144]
	orr	r3, r3, #24
	str	r3, [r4, #144]
	ldr	r3, [r4, #144]
	orr	r3, r3, #1
	str	r3, [r4, #144]
	movw	r5, #301
.L3:
	ldr	r3, [r4, #144]
	lsls	r1, r3, #30
	bpl	.L4
	ldr	r3, [r4, #148]
	lsls	r2, r3, #30
	bmi	.L5
.L4:
	subs	r5, r5, #1
	bne	.L6
.L5:
	mov	r3, #1476395008
	ldr	r0, [r3, #144]
	ands	r0, r0, #2
	beq	.L7
	ldr	r0, [r3, #148]
	ands	r0, r0, #2
	beq	.L7
	ldr	r2, [r3, #144]
	bic	r2, r2, #768
	orr	r2, r2, #256
	str	r2, [r3, #144]
	ldr	r2, [r3, #144]
	orr	r2, r2, #32768
	str	r2, [r3, #144]
	ldr	r0, [r3, #144]
	and	r0, r0, #768
	sub	r3, r0, #256
	rsbs	r0, r3, #0
	adcs	r0, r0, r3
.L7:
	pop	{r3, r4, r5, pc}
.L6:
	movs	r0, #1
	bl	LL_mDelay
	b	.L3
.L14:
	.align	2
.L13:
	.word	1476396032
	.size	furi_hal_rtc_start_clock_and_switch, .-furi_hal_rtc_start_clock_and_switch
	.section	.text.furi_hal_rtc_alarm_handler,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	furi_hal_rtc_alarm_handler, %function
furi_hal_rtc_alarm_handler:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	ldr	r2, .L21
	push	{r3, lr}
	ldr	r3, [r2, #12]
	lsls	r3, r3, #23
	bpl	.L16
	ldr	r3, [r2, #12]
	uxtb	r3, r3
	orn	r3, r3, #384
	str	r3, [r2, #12]
	ldr	r2, .L21+4
	ldr	r3, [r2]
	cbnz	r3, .L17
	mov	ip, #2
	.syntax unified
	sukima120:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L17:
	ldr	r0, [r2, #4]
	blx	r3
.L16:
	ldr	r3, .L21+8
	mov	r2, #131072
	str	r2, [r3, #12]
	pop	{r3, pc}
.L22:
	.align	2
.L21:
	.word	1073752064
	.word	furi_hal_rtc
	.word	1476397056
	.size	furi_hal_rtc_alarm_handler, .-furi_hal_rtc_alarm_handler
	.section	.text.furi_hal_rtc_deinit_early,"ax",%progbits
	.align	1
	.global	furi_hal_rtc_deinit_early
	.syntax unified
	.thumb
	.thumb_func
	.type	furi_hal_rtc_deinit_early, %function
furi_hal_rtc_deinit_early:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	bx	lr
	.size	furi_hal_rtc_deinit_early, .-furi_hal_rtc_deinit_early
	.section	.text.furi_hal_rtc_prepare_for_shutdown,"ax",%progbits
	.align	1
	.global	furi_hal_rtc_prepare_for_shutdown
	.syntax unified
	.thumb
	.thumb_func
	.type	furi_hal_rtc_prepare_for_shutdown, %function
furi_hal_rtc_prepare_for_shutdown:
	@ args = 0, pretend = 0, frame = 8
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r4, lr}
	mov	r4, sp
	mov	r0, r4
	bl	__furi_critical_enter
	ldr	r3, .L25
	movs	r2, #202
	str	r2, [r3, #36]
	movs	r2, #83
	str	r2, [r3, #36]
	ldr	r2, [r3, #8]
	bic	r2, r2, #6291456
	orr	r2, r2, #2097152
	str	r2, [r3, #8]
	ldr	r2, [r3, #8]
	orr	r2, r2, #1048576
	str	r2, [r3, #8]
	ldr	r2, [r3, #76]
	bic	r2, r2, #1
	str	r2, [r3, #76]
	movs	r2, #255
	str	r2, [r3, #36]
	ldm	r4, {r0, r1}
	add	sp, sp, #8
	@ sp needed
	pop	{r4, lr}
	b	__furi_critical_exit
.L26:
	.align	2
.L25:
	.word	1073752064
	.size	furi_hal_rtc_prepare_for_shutdown, .-furi_hal_rtc_prepare_for_shutdown
	.section	.text.furi_hal_rtc_sync_shadow,"ax",%progbits
	.align	1
	.global	furi_hal_rtc_sync_shadow
	.syntax unified
	.thumb
	.thumb_func
	.type	furi_hal_rtc_sync_shadow, %function
furi_hal_rtc_sync_shadow:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	ldr	r2, .L32
	ldr	r3, [r2, #8]
	lsls	r1, r3, #26
	bmi	.L27
	ldr	r3, [r2, #12]
	and	r3, r3, #128
	orn	r3, r3, #160
	str	r3, [r2, #12]
.L29:
	ldr	r3, [r2, #12]
	lsls	r3, r3, #26
	bpl	.L29
.L27:
	bx	lr
.L33:
	.align	2
.L32:
	.word	1073752064
	.size	furi_hal_rtc_sync_shadow, .-furi_hal_rtc_sync_shadow
	.section	.text.furi_hal_rtc_reset_registers,"ax",%progbits
	.align	1
	.global	furi_hal_rtc_reset_registers
	.syntax unified
	.thumb
	.thumb_func
	.type	furi_hal_rtc_reset_registers, %function
furi_hal_rtc_reset_registers:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	ldr	r3, .L37
	ldr	r2, .L37+4
	movs	r1, #0
.L35:
	str	r1, [r3], #4
	cmp	r3, r2
	bne	.L35
	ldr	r3, .L37+8
	movw	r2, #4337
	str	r2, [r3, #2128]
	bx	lr
.L38:
	.align	2
.L37:
	.word	1073752144
	.word	1073752224
	.word	1073750016
	.size	furi_hal_rtc_reset_registers, .-furi_hal_rtc_reset_registers
	.section	.text.furi_hal_rtc_get_register,"ax",%progbits
	.align	1
	.global	furi_hal_rtc_get_register
	.syntax unified
	.thumb
	.thumb_func
	.type	furi_hal_rtc_get_register, %function
furi_hal_rtc_get_register:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	ldr	r3, .L40
	ldr	r0, [r3, r0, lsl #2]
	bx	lr
.L41:
	.align	2
.L40:
	.word	1073752144
	.size	furi_hal_rtc_get_register, .-furi_hal_rtc_get_register
	.section	.text.furi_hal_rtc_set_register,"ax",%progbits
	.align	1
	.global	furi_hal_rtc_set_register
	.syntax unified
	.thumb
	.thumb_func
	.type	furi_hal_rtc_set_register, %function
furi_hal_rtc_set_register:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	ldr	r3, .L43
	str	r1, [r3, r0, lsl #2]
	bx	lr
.L44:
	.align	2
.L43:
	.word	1073752144
	.size	furi_hal_rtc_set_register, .-furi_hal_rtc_set_register
	.section	.text.furi_hal_rtc_set_log_level,"ax",%progbits
	.align	1
	.global	furi_hal_rtc_set_log_level
	.syntax unified
	.thumb
	.thumb_func
	.type	furi_hal_rtc_set_log_level, %function
furi_hal_rtc_set_log_level:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	ldr	r2, .L46
	ldr	r3, [r2, #2132]
	bfi	r3, r0, #0, #4
	str	r3, [r2, #2132]
	b	furi_log_set_level
.L47:
	.align	2
.L46:
	.word	1073750016
	.size	furi_hal_rtc_set_log_level, .-furi_hal_rtc_set_log_level
	.section	.text.furi_hal_rtc_get_log_level,"ax",%progbits
	.align	1
	.global	furi_hal_rtc_get_log_level
	.syntax unified
	.thumb
	.thumb_func
	.type	furi_hal_rtc_get_log_level, %function
furi_hal_rtc_get_log_level:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	ldr	r3, .L49
	ldr	r0, [r3, #2132]
	and	r0, r0, #15
	bx	lr
.L50:
	.align	2
.L49:
	.word	1073750016
	.size	furi_hal_rtc_get_log_level, .-furi_hal_rtc_get_log_level
	.section	.text.furi_hal_rtc_get_log_device,"ax",%progbits
	.align	1
	.global	furi_hal_rtc_get_log_device
	.syntax unified
	.thumb
	.thumb_func
	.type	furi_hal_rtc_get_log_device, %function
furi_hal_rtc_get_log_device:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	ldr	r3, .L52
	ldr	r0, [r3, #2132]
	ubfx	r0, r0, #26, #2
	bx	lr
.L53:
	.align	2
.L52:
	.word	1073750016
	.size	furi_hal_rtc_get_log_device, .-furi_hal_rtc_get_log_device
	.section	.text.furi_hal_rtc_get_log_baud_rate,"ax",%progbits
	.align	1
	.global	furi_hal_rtc_get_log_baud_rate
	.syntax unified
	.thumb
	.thumb_func
	.type	furi_hal_rtc_get_log_baud_rate, %function
furi_hal_rtc_get_log_baud_rate:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	ldr	r3, .L55
	ldr	r0, [r3, #2132]
	ubfx	r0, r0, #28, #3
	bx	lr
.L56:
	.align	2
.L55:
	.word	1073750016
	.size	furi_hal_rtc_get_log_baud_rate, .-furi_hal_rtc_get_log_baud_rate
	.section	.rodata.furi_hal_rtc_init.str1.1,"aMS",%progbits,1
.LC0:
	.ascii	"Init OK\000"
.LC1:
	.ascii	"FuriHalRtc\000"
	.section	.text.furi_hal_rtc_init,"ax",%progbits
	.align	1
	.global	furi_hal_rtc_init
	.syntax unified
	.thumb
	.thumb_func
	.type	furi_hal_rtc_init, %function
furi_hal_rtc_init:
	@ args = 0, pretend = 0, frame = 24
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, lr}
	ldr	r4, .L58
	sub	sp, sp, #24
	movs	r3, #127
	movs	r2, #0
	add	r1, sp, #12
	movs	r6, #255
	mov	r0, r4
	strd	r2, r3, [sp, #12]
	str	r6, [sp, #20]
	bl	LL_RTC_Init
	bl	furi_hal_rtc_get_log_level
	bl	furi_log_set_level
	bl	furi_hal_rtc_get_log_device
	ldr	r3, .L58+4
	ldrb	r2, [r3, r0]	@ zero_extendqisi2
	bl	furi_hal_rtc_get_log_baud_rate
	ldr	r3, .L58+8
	ldr	r1, [r3, r0, lsl #2]
	mov	r0, r2
	bl	furi_hal_serial_control_set_logging_config
	add	r5, sp, #4
	ldr	r2, .L58+12
	ldr	r1, .L58+16
	movs	r0, #4
	bl	furi_log_print_format
	mov	r0, r5
	bl	__furi_critical_enter
	movs	r3, #202
	str	r3, [r4, #36]
	movs	r3, #83
	str	r3, [r4, #36]
	ldr	r3, [r4, #8]
	bic	r3, r3, #6291456
	str	r3, [r4, #8]
	ldr	r3, [r4, #8]
	orr	r3, r3, #1048576
	str	r3, [r4, #8]
	ldr	r3, [r4, #76]
	bic	r3, r3, #1
	str	r3, [r4, #76]
	str	r6, [r4, #36]
	ldm	r5, {r0, r1}
	bl	__furi_critical_exit
	add	sp, sp, #24
	@ sp needed
	pop	{r4, r5, r6, pc}
.L59:
	.align	2
.L58:
	.word	1073752064
	.word	furi_hal_rtc_log_devices
	.word	furi_hal_rtc_log_baud_rates
	.word	.LC0
	.word	.LC1
	.size	furi_hal_rtc_init, .-furi_hal_rtc_init
	.section	.text.furi_hal_rtc_set_log_device,"ax",%progbits
	.align	1
	.global	furi_hal_rtc_set_log_device
	.syntax unified
	.thumb
	.thumb_func
	.type	furi_hal_rtc_set_log_device, %function
furi_hal_rtc_set_log_device:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	ldr	r2, .L61
	push	{r3, lr}
	ldr	r3, [r2, #2132]
	bfi	r3, r0, #26, #2
	str	r3, [r2, #2132]
	bl	furi_hal_rtc_get_log_device
	ldr	r3, .L61+4
	ldrb	r2, [r3, r0]	@ zero_extendqisi2
	bl	furi_hal_rtc_get_log_baud_rate
	ldr	r3, .L61+8
	ldr	r1, [r3, r0, lsl #2]
	pop	{r3, lr}
	mov	r0, r2
	b	furi_hal_serial_control_set_logging_config
.L62:
	.align	2
.L61:
	.word	1073750016
	.word	furi_hal_rtc_log_devices
	.word	furi_hal_rtc_log_baud_rates
	.size	furi_hal_rtc_set_log_device, .-furi_hal_rtc_set_log_device
	.section	.text.furi_hal_rtc_set_log_baud_rate,"ax",%progbits
	.align	1
	.global	furi_hal_rtc_set_log_baud_rate
	.syntax unified
	.thumb
	.thumb_func
	.type	furi_hal_rtc_set_log_baud_rate, %function
furi_hal_rtc_set_log_baud_rate:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	ldr	r2, .L64
	push	{r3, lr}
	ldr	r3, [r2, #2132]
	bfi	r3, r0, #28, #3
	str	r3, [r2, #2132]
	bl	furi_hal_rtc_get_log_device
	ldr	r3, .L64+4
	ldrb	r2, [r3, r0]	@ zero_extendqisi2
	bl	furi_hal_rtc_get_log_baud_rate
	ldr	r3, .L64+8
	ldr	r1, [r3, r0, lsl #2]
	pop	{r3, lr}
	mov	r0, r2
	b	furi_hal_serial_control_set_logging_config
.L65:
	.align	2
.L64:
	.word	1073750016
	.word	furi_hal_rtc_log_devices
	.word	furi_hal_rtc_log_baud_rates
	.size	furi_hal_rtc_set_log_baud_rate, .-furi_hal_rtc_set_log_baud_rate
	.section	.text.furi_hal_rtc_set_flag,"ax",%progbits
	.align	1
	.global	furi_hal_rtc_set_flag
	.syntax unified
	.thumb
	.thumb_func
	.type	furi_hal_rtc_set_flag, %function
furi_hal_rtc_set_flag:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	ldr	r1, .L68
	ldr	r3, [r1, #2132]
	ubfx	r2, r3, #8, #8
	orrs	r2, r2, r0
	bfi	r3, r2, #8, #8
	str	r3, [r1, #2132]
	lsls	r3, r0, #31
	bpl	.L66
	b	furi_hal_debug_enable
.L66:
	bx	lr
.L69:
	.align	2
.L68:
	.word	1073750016
	.size	furi_hal_rtc_set_flag, .-furi_hal_rtc_set_flag
	.section	.text.furi_hal_rtc_reset_flag,"ax",%progbits
	.align	1
	.global	furi_hal_rtc_reset_flag
	.syntax unified
	.thumb
	.thumb_func
	.type	furi_hal_rtc_reset_flag, %function
furi_hal_rtc_reset_flag:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	ldr	r1, .L72
	ldr	r3, [r1, #2132]
	ubfx	r2, r3, #8, #8
	bic	r2, r2, r0
	bfi	r3, r2, #8, #8
	str	r3, [r1, #2132]
	lsls	r3, r0, #31
	bpl	.L70
	b	furi_hal_debug_disable
.L70:
	bx	lr
.L73:
	.align	2
.L72:
	.word	1073750016
	.size	furi_hal_rtc_reset_flag, .-furi_hal_rtc_reset_flag
	.section	.text.furi_hal_rtc_is_flag_set,"ax",%progbits
	.align	1
	.global	furi_hal_rtc_is_flag_set
	.syntax unified
	.thumb
	.thumb_func
	.type	furi_hal_rtc_is_flag_set, %function
furi_hal_rtc_is_flag_set:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	ldr	r3, .L75
	ldr	r3, [r3, #2132]
	ands	r0, r0, r3, lsr #8
	ite	ne
	movne	r0, #1
	moveq	r0, #0
	bx	lr
.L76:
	.align	2
.L75:
	.word	1073750016
	.size	furi_hal_rtc_is_flag_set, .-furi_hal_rtc_is_flag_set
	.section	.text.furi_hal_rtc_set_boot_mode,"ax",%progbits
	.align	1
	.global	furi_hal_rtc_set_boot_mode
	.syntax unified
	.thumb
	.thumb_func
	.type	furi_hal_rtc_set_boot_mode, %function
furi_hal_rtc_set_boot_mode:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	ldr	r2, .L78
	ldr	r3, [r2, #2132]
	bfi	r3, r0, #16, #4
	str	r3, [r2, #2132]
	bx	lr
.L79:
	.align	2
.L78:
	.word	1073750016
	.size	furi_hal_rtc_set_boot_mode, .-furi_hal_rtc_set_boot_mode
	.section	.text.furi_hal_rtc_get_boot_mode,"ax",%progbits
	.align	1
	.global	furi_hal_rtc_get_boot_mode
	.syntax unified
	.thumb
	.thumb_func
	.type	furi_hal_rtc_get_boot_mode, %function
furi_hal_rtc_get_boot_mode:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	ldr	r3, .L81
	ldr	r0, [r3, #2132]
	ubfx	r0, r0, #16, #4
	bx	lr
.L82:
	.align	2
.L81:
	.word	1073750016
	.size	furi_hal_rtc_get_boot_mode, .-furi_hal_rtc_get_boot_mode
	.section	.text.furi_hal_rtc_set_heap_track_mode,"ax",%progbits
	.align	1
	.global	furi_hal_rtc_set_heap_track_mode
	.syntax unified
	.thumb
	.thumb_func
	.type	furi_hal_rtc_set_heap_track_mode, %function
furi_hal_rtc_set_heap_track_mode:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	ldr	r2, .L84
	ldr	r3, [r2, #2132]
	bfi	r3, r0, #20, #2
	str	r3, [r2, #2132]
	bx	lr
.L85:
	.align	2
.L84:
	.word	1073750016
	.size	furi_hal_rtc_set_heap_track_mode, .-furi_hal_rtc_set_heap_track_mode
	.section	.text.furi_hal_rtc_get_heap_track_mode,"ax",%progbits
	.align	1
	.global	furi_hal_rtc_get_heap_track_mode
	.syntax unified
	.thumb
	.thumb_func
	.type	furi_hal_rtc_get_heap_track_mode, %function
furi_hal_rtc_get_heap_track_mode:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	ldr	r3, .L87
	ldr	r0, [r3, #2132]
	ubfx	r0, r0, #20, #2
	bx	lr
.L88:
	.align	2
.L87:
	.word	1073750016
	.size	furi_hal_rtc_get_heap_track_mode, .-furi_hal_rtc_get_heap_track_mode
	.section	.text.furi_hal_rtc_set_locale_units,"ax",%progbits
	.align	1
	.global	furi_hal_rtc_set_locale_units
	.syntax unified
	.thumb
	.thumb_func
	.type	furi_hal_rtc_set_locale_units, %function
furi_hal_rtc_set_locale_units:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	ldr	r2, .L90
	ldr	r3, [r2, #2132]
	bfi	r3, r0, #22, #1
	str	r3, [r2, #2132]
	bx	lr
.L91:
	.align	2
.L90:
	.word	1073750016
	.size	furi_hal_rtc_set_locale_units, .-furi_hal_rtc_set_locale_units
	.section	.text.furi_hal_rtc_get_locale_units,"ax",%progbits
	.align	1
	.global	furi_hal_rtc_get_locale_units
	.syntax unified
	.thumb
	.thumb_func
	.type	furi_hal_rtc_get_locale_units, %function
furi_hal_rtc_get_locale_units:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	ldr	r3, .L93
	ldr	r0, [r3, #2132]
	ubfx	r0, r0, #22, #1
	bx	lr
.L94:
	.align	2
.L93:
	.word	1073750016
	.size	furi_hal_rtc_get_locale_units, .-furi_hal_rtc_get_locale_units
	.section	.text.furi_hal_rtc_set_locale_timeformat,"ax",%progbits
	.align	1
	.global	furi_hal_rtc_set_locale_timeformat
	.syntax unified
	.thumb
	.thumb_func
	.type	furi_hal_rtc_set_locale_timeformat, %function
furi_hal_rtc_set_locale_timeformat:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	ldr	r2, .L96
	ldr	r3, [r2, #2132]
	bfi	r3, r0, #23, #1
	str	r3, [r2, #2132]
	bx	lr
.L97:
	.align	2
.L96:
	.word	1073750016
	.size	furi_hal_rtc_set_locale_timeformat, .-furi_hal_rtc_set_locale_timeformat
	.section	.text.furi_hal_rtc_get_locale_timeformat,"ax",%progbits
	.align	1
	.global	furi_hal_rtc_get_locale_timeformat
	.syntax unified
	.thumb
	.thumb_func
	.type	furi_hal_rtc_get_locale_timeformat, %function
furi_hal_rtc_get_locale_timeformat:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	ldr	r3, .L99
	ldr	r0, [r3, #2132]
	ubfx	r0, r0, #23, #1
	bx	lr
.L100:
	.align	2
.L99:
	.word	1073750016
	.size	furi_hal_rtc_get_locale_timeformat, .-furi_hal_rtc_get_locale_timeformat
	.section	.text.furi_hal_rtc_set_locale_dateformat,"ax",%progbits
	.align	1
	.global	furi_hal_rtc_set_locale_dateformat
	.syntax unified
	.thumb
	.thumb_func
	.type	furi_hal_rtc_set_locale_dateformat, %function
furi_hal_rtc_set_locale_dateformat:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	ldr	r2, .L102
	ldr	r3, [r2, #2132]
	bfi	r3, r0, #24, #2
	str	r3, [r2, #2132]
	bx	lr
.L103:
	.align	2
.L102:
	.word	1073750016
	.size	furi_hal_rtc_set_locale_dateformat, .-furi_hal_rtc_set_locale_dateformat
	.section	.text.furi_hal_rtc_get_locale_dateformat,"ax",%progbits
	.align	1
	.global	furi_hal_rtc_get_locale_dateformat
	.syntax unified
	.thumb
	.thumb_func
	.type	furi_hal_rtc_get_locale_dateformat, %function
furi_hal_rtc_get_locale_dateformat:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	ldr	r3, .L105
	ldr	r0, [r3, #2132]
	ubfx	r0, r0, #24, #2
	bx	lr
.L106:
	.align	2
.L105:
	.word	1073750016
	.size	furi_hal_rtc_get_locale_dateformat, .-furi_hal_rtc_get_locale_dateformat
	.section	.text.furi_hal_rtc_set_datetime,"ax",%progbits
	.align	1
	.global	furi_hal_rtc_set_datetime
	.syntax unified
	.thumb
	.thumb_func
	.type	furi_hal_rtc_set_datetime, %function
furi_hal_rtc_set_datetime:
	@ args = 0, pretend = 0, frame = 8
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r2, r4, r5, r6, r7, lr}
	mov	r6, r0
	.syntax unified
	MRS r3, ipsr
	.thumb
	.syntax unified
	cbz	r3, .L108
.L113:
	mov	ip, #2
	.syntax unified
	sukima791:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L108:
	cmp	r0, #0
	beq	.L113
	mov	r4, sp
	ldr	r5, .L114
	mov	r0, r4
	bl	__furi_critical_enter
	movs	r3, #202
	str	r3, [r5, #36]
	movs	r3, #83
	str	r3, [r5, #36]
	mov	r3, #-1
	str	r3, [r5, #12]
.L110:
	ldr	r3, [r5, #12]
	lsls	r3, r3, #25
	bpl	.L110
	ldrb	r3, [r6, #2]	@ zero_extendqisi2
	ldr	r7, [r5]
	ldrb	r0, [r6]	@ zero_extendqisi2
	ldrb	r1, [r6, #1]	@ zero_extendqisi2
	movs	r2, #10
	udiv	ip, r3, r2
	mls	r3, r2, ip, r3
	orr	r3, r3, ip, lsl #4
	bic	r7, r7, #8323199
	bic	r7, r7, #32512
	uxtb	r3, r3
	orrs	r3, r3, r7
	udiv	r7, r0, r2
	mls	r0, r2, r7, r0
	orr	r0, r0, r7, lsl #4
	uxtb	r0, r0
	orr	r3, r3, r0, lsl #16
	udiv	r0, r1, r2
	mls	r1, r2, r0, r1
	orr	r1, r1, r0, lsl #4
	uxtb	r1, r1
	orr	r3, r3, r1, lsl #8
	str	r3, [r5]
	ldrb	r3, [r6, #3]	@ zero_extendqisi2
	udiv	r7, r3, r2
	mls	r3, r2, r7, r3
	ldrb	r0, [r6, #4]	@ zero_extendqisi2
	ldrh	r1, [r6, #6]
	ldr	ip, [r5, #4]
	orr	r3, r3, r7, lsl #4
	ldrb	r7, [r6, #8]	@ zero_extendqisi2
	ldr	r6, .L114+4
	and	r6, ip, r6
	orr	r6, r6, r7, lsl #13
	uxtb	r3, r3
	orrs	r3, r3, r6
	udiv	r6, r0, r2
	mls	r0, r2, r6, r0
	orr	r0, r0, r6, lsl #4
	sub	r1, r1, #2000
	uxtb	r0, r0
	orr	r3, r3, r0, lsl #8
	udiv	r0, r1, r2
	mls	r1, r2, r0, r1
	orr	r1, r1, r0, lsl #4
	uxtb	r1, r1
	orr	r3, r3, r1, lsl #16
	str	r3, [r5, #4]
	mvn	r3, #128
	str	r3, [r5, #12]
	bl	furi_hal_rtc_sync_shadow
	movs	r3, #255
	str	r3, [r5, #36]
	ldm	r4, {r0, r1}
	add	sp, sp, #12
	@ sp needed
	pop	{r4, r5, r6, r7, lr}
	b	__furi_critical_exit
.L115:
	.align	2
.L114:
	.word	1073752064
	.word	-16777024
	.size	furi_hal_rtc_set_datetime, .-furi_hal_rtc_set_datetime
	.section	.text.furi_hal_rtc_get_datetime,"ax",%progbits
	.align	1
	.global	furi_hal_rtc_get_datetime
	.syntax unified
	.thumb
	.thumb_func
	.type	furi_hal_rtc_get_datetime, %function
furi_hal_rtc_get_datetime:
	@ args = 0, pretend = 0, frame = 8
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r2, r4, r5, r6, r7, lr}
	mov	r5, r0
	.syntax unified
	MRS r3, ipsr
	.thumb
	.syntax unified
	cbz	r3, .L117
.L119:
	mov	ip, #2
	.syntax unified
	sukima916:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L117:
	cmp	r0, #0
	beq	.L119
	mov	r7, sp
	mov	r0, r7
	bl	__furi_critical_enter
	ldr	r0, .L120
	ldr	r2, .L120+4
	ldr	r1, [r0]
	ands	r2, r2, r1
	and	r3, r2, #4128768
	and	r1, r1, #127
	orrs	r3, r3, r1
	and	r2, r2, #32512
	orr	r6, r3, r2
	ldr	r3, [r0, #4]
	bic	r3, r3, #-16777216
	bic	r3, r3, #192
	lsls	r4, r3, #16
	lsrs	r2, r3, #20
	and	r4, r4, #4128768
	orr	r4, r4, r2, lsl #4
	ubfx	r2, r3, #16, #4
	orrs	r4, r4, r2
	lsls	r2, r3, #11
	and	r2, r2, #117440512
	orrs	r4, r4, r2
	and	r3, r3, #7936
	ldm	r7, {r0, r1}
	orrs	r4, r4, r3
	bl	__furi_critical_exit
	ubfx	r3, r6, #4, #3
	and	r2, r6, #15
	add	r3, r3, r3, lsl #2
	add	r3, r2, r3, lsl #1
	strb	r3, [r5, #2]
	ubfx	r3, r6, #12, #3
	ubfx	r2, r6, #8, #4
	add	r3, r3, r3, lsl #2
	add	r3, r2, r3, lsl #1
	strb	r3, [r5, #1]
	lsrs	r3, r6, #20
	add	r2, r3, r3, lsl #2
	ubfx	r3, r6, #16, #4
	add	r3, r3, r2, lsl #1
	strb	r3, [r5]
	ubfx	r3, r4, #4, #4
	add	r2, r3, r3, lsl #2
	and	r3, r4, #15
	add	r3, r3, r2, lsl #1
	uxtb	r3, r3
	add	r3, r3, #2000
	strh	r3, [r5, #6]	@ movhi
	ubfx	r3, r4, #12, #1
	ubfx	r2, r4, #8, #4
	add	r3, r3, r3, lsl #2
	add	r3, r2, r3, lsl #1
	strb	r3, [r5, #4]
	ubfx	r3, r4, #20, #2
	ubfx	r2, r4, #16, #4
	add	r3, r3, r3, lsl #2
	add	r3, r2, r3, lsl #1
	lsrs	r4, r4, #24
	strb	r3, [r5, #3]
	strb	r4, [r5, #8]
	add	sp, sp, #12
	@ sp needed
	pop	{r4, r5, r6, r7, pc}
.L121:
	.align	2
.L120:
	.word	1073752064
	.word	4161407
	.size	furi_hal_rtc_get_datetime, .-furi_hal_rtc_get_datetime
	.section	.rodata.furi_hal_rtc_init_early.str1.1,"aMS",%progbits,1
.LC2:
	.ascii	"rgb B\000"
.LC3:
	.ascii	"rgb R\000"
.LC4:
	.ascii	"rgb R.r.R.r.R.r\000"
	.section	.text.furi_hal_rtc_init_early,"ax",%progbits
	.align	1
	.global	furi_hal_rtc_init_early
	.syntax unified
	.thumb
	.thumb_func
	.type	furi_hal_rtc_init_early, %function
furi_hal_rtc_init_early:
	@ args = 0, pretend = 0, frame = 16
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r2, r3, r4, lr}
	mov	r4, #1476395008
	ldr	r3, [r4, #88]
	orr	r3, r3, #1024
	str	r3, [r4, #88]
	ldr	r3, [r4, #88]
	and	r3, r3, #1024
	str	r3, [sp]
	ldr	r3, [sp]
	bl	furi_hal_rtc_start_clock_and_switch
	cmp	r0, #0
	bne	.L123
	ldr	r3, [r4, #144]
	strh	r0, [sp, #12]	@ movhi
	lsls	r2, r3, #25
	strd	r0, r0, [sp, #4]
	bpl	.L124
	ldr	r0, .L139
	bl	furi_hal_light_sequence
	ldr	r3, [r4, #144]
	bic	r3, r3, #32
	str	r3, [r4, #144]
	ldr	r3, [r4, #144]
	bic	r3, r3, #1
	str	r3, [r4, #144]
.L125:
	mov	r2, #1476395008
	ldr	r3, [r2, #144]
	bic	r3, r3, #768
	orr	r3, r3, #512
	str	r3, [r2, #144]
	ldr	r3, [r2, #144]
	and	r3, r3, #768
	cmp	r3, #512
	bne	.L126
	add	r0, sp, #4
	bl	furi_hal_rtc_get_datetime
.L126:
	bl	furi_hal_rtc_reset
	bl	furi_hal_rtc_start_clock_and_switch
	cbnz	r0, .L127
	ldr	r0, .L139+4
	bl	furi_hal_light_sequence
	bl	furi_hal_rtc_reset
	.syntax unified
	dsb 0xF
	.thumb
	.syntax unified
	ldr	r1, .L139+8
	ldr	r3, .L139+12
	ldr	r2, [r1, #12]
	and	r2, r2, #1792
	orrs	r3, r3, r2
	str	r3, [r1, #12]
	.syntax unified
	dsb 0xF
	.thumb
	.syntax unified
.L128:
	.syntax unified
	nop
	.thumb
	.syntax unified
	b	.L128
.L124:
	ldr	r0, .L139+16
	bl	furi_hal_light_sequence
	b	.L125
.L127:
	ldrh	r3, [sp, #10]
	cbz	r3, .L123
	add	r0, sp, #4
	bl	furi_hal_rtc_set_datetime
.L123:
	ldr	r0, .L139+20
	ldr	r3, [r0, #2128]
	movw	r2, #4337
	uxth	r1, r3
	cmp	r1, r2
	bne	.L130
	tst	r3, #16711680
	beq	.L131
.L130:
	bl	furi_hal_rtc_reset_registers
.L131:
	ldr	r3, [r0, #2132]
	lsls	r3, r3, #23
	bpl	.L132
	add	sp, sp, #16
	@ sp needed
	pop	{r4, lr}
	b	furi_hal_debug_enable
.L132:
	add	sp, sp, #16
	@ sp needed
	pop	{r4, lr}
	b	furi_hal_debug_disable
.L140:
	.align	2
.L139:
	.word	.LC2
	.word	.LC4
	.word	-536810240
	.word	100270084
	.word	.LC3
	.word	1073750016
	.size	furi_hal_rtc_init_early, .-furi_hal_rtc_init_early
	.section	.text.furi_hal_rtc_set_alarm,"ax",%progbits
	.align	1
	.global	furi_hal_rtc_set_alarm
	.syntax unified
	.thumb
	.thumb_func
	.type	furi_hal_rtc_set_alarm, %function
furi_hal_rtc_set_alarm:
	@ args = 0, pretend = 0, frame = 8
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r2, r4, r5, r6, r7, lr}
	mov	r7, r0
	mov	r4, r1
	.syntax unified
	MRS r3, ipsr
	.thumb
	.syntax unified
	cbz	r3, .L142
	mov	ip, #2
	.syntax unified
	sukima1194:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L142:
	mov	r5, sp
	mov	r0, r5
	bl	__furi_critical_enter
	ldr	r1, .L149
	movs	r3, #202
	str	r3, [r1, #36]
	movs	r3, #83
	str	r3, [r1, #36]
	cbz	r7, .L143
	ldrb	r3, [r7, #2]	@ zero_extendqisi2
	ldrb	r6, [r7]	@ zero_extendqisi2
	ldrb	r2, [r7, #1]	@ zero_extendqisi2
	ldr	r7, [r1, #28]
	movs	r0, #10
	udiv	ip, r3, r0
	mls	r3, r0, ip, r3
	orr	r3, r3, ip, lsl #4
	bic	r7, r7, #8323199
	bic	r7, r7, #32512
	uxtb	r3, r3
	orrs	r3, r3, r7
	udiv	r7, r6, r0
	mls	r6, r0, r7, r6
	orr	r6, r6, r7, lsl #4
	uxtb	r6, r6
	orr	r3, r3, r6, lsl #16
	udiv	r6, r2, r0
	mls	r2, r0, r6, r2
	orr	r2, r2, r6, lsl #4
	uxtb	r2, r2
	orr	r3, r3, r2, lsl #8
	str	r3, [r1, #28]
	ldr	r3, [r1, #28]
	and	r3, r3, #2139062143
	orr	r3, r3, #-2147483648
	str	r3, [r1, #28]
.L143:
	ldr	r3, .L149
	cbz	r4, .L144
	ldr	r2, [r3, #12]
	uxtb	r2, r2
	orn	r2, r2, #384
	str	r2, [r3, #12]
	ldr	r2, [r3, #8]
	orr	r2, r2, #256
	str	r2, [r3, #8]
.L145:
	ldr	r3, .L149
	movs	r2, #255
	str	r2, [r3, #36]
	ldm	r5, {r0, r1}
	add	sp, sp, #12
	@ sp needed
	pop	{r4, r5, r6, r7, lr}
	b	__furi_critical_exit
.L144:
	ldr	r2, [r3, #8]
	bic	r2, r2, #256
	str	r2, [r3, #8]
	ldr	r2, [r3, #12]
	uxtb	r2, r2
	orn	r2, r2, #384
	str	r2, [r3, #12]
	b	.L145
.L150:
	.align	2
.L149:
	.word	1073752064
	.size	furi_hal_rtc_set_alarm, .-furi_hal_rtc_set_alarm
	.section	.text.furi_hal_rtc_get_alarm,"ax",%progbits
	.align	1
	.global	furi_hal_rtc_get_alarm
	.syntax unified
	.thumb
	.thumb_func
	.type	furi_hal_rtc_get_alarm, %function
furi_hal_rtc_get_alarm:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, lr}
	cbnz	r0, .L152
	mov	ip, #2
	.syntax unified
	sukima1299:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L152:
	movs	r3, #0
	str	r3, [r0]	@ unaligned
	str	r3, [r0, #4]	@ unaligned
	strh	r3, [r0, #8]	@ unaligned
	ldr	r3, .L153
	ldr	r2, [r3, #28]
	ldr	r1, [r3, #28]
	ubfx	r2, r2, #20, #2
	ubfx	r1, r1, #16, #4
	add	r2, r2, r2, lsl #2
	add	r2, r1, r2, lsl #1
	strb	r2, [r0]
	ldr	r2, [r3, #28]
	ldr	r1, [r3, #28]
	ubfx	r2, r2, #12, #3
	ubfx	r1, r1, #8, #4
	add	r2, r2, r2, lsl #2
	add	r2, r1, r2, lsl #1
	strb	r2, [r0, #1]
	ldr	r2, [r3, #28]
	ldr	r1, [r3, #28]
	ubfx	r2, r2, #4, #3
	and	r1, r1, #15
	add	r2, r2, r2, lsl #2
	add	r2, r1, r2, lsl #1
	strb	r2, [r0, #2]
	ldr	r0, [r3, #8]
	ubfx	r0, r0, #8, #1
	pop	{r3, pc}
.L154:
	.align	2
.L153:
	.word	1073752064
	.size	furi_hal_rtc_get_alarm, .-furi_hal_rtc_get_alarm
	.section	.text.furi_hal_rtc_set_alarm_callback,"ax",%progbits
	.align	1
	.global	furi_hal_rtc_set_alarm_callback
	.syntax unified
	.thumb
	.thumb_func
	.type	furi_hal_rtc_set_alarm_callback, %function
furi_hal_rtc_set_alarm_callback:
	@ args = 0, pretend = 0, frame = 8
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r2, r4, r5, r6, r7, r8, r9, lr}
	mov	r7, sp
	ldr	r6, .L161
	ldr	r5, .L161+4
	mov	r4, r0
	mov	r0, r7
	mov	r9, r1
	bl	__furi_critical_enter
	movs	r3, #202
	str	r3, [r6, #36]
	movs	r3, #83
	str	r3, [r6, #36]
	cbz	r4, .L156
	ldr	r8, [r5]
	cmp	r8, #0
	beq	.L157
.L160:
	mov	ip, #2
	.syntax unified
	sukima1402:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L157:
	mov	r2, r8
	movs	r0, #20
	ldr	r1, .L161+8
	strd	r4, r9, [r5]
	bl	furi_hal_interrupt_set_isr
	ldr	r3, .L161+12
	ldr	r2, [r3]
	orr	r2, r2, #131072
	str	r2, [r3]
	ldr	r2, [r3, #128]
	orr	r2, r2, #131072
	str	r2, [r3, #128]
	ldr	r3, [r6, #8]
	orr	r3, r3, #4096
	str	r3, [r6, #8]
	mov	r0, r8
	bl	furi_hal_rtc_alarm_handler
.L158:
	ldr	r3, .L161
	movs	r2, #255
	str	r2, [r3, #36]
	ldm	r7, {r0, r1}
	add	sp, sp, #12
	@ sp needed
	pop	{r4, r5, r6, r7, r8, r9, lr}
	b	__furi_critical_exit
.L156:
	ldr	r3, [r5]
	cmp	r3, #0
	beq	.L160
	ldr	r3, .L161+12
	ldr	r2, [r3, #128]
	bic	r2, r2, #131072
	str	r2, [r3, #128]
	mov	r2, #131072
	str	r2, [r3, #12]
	ldr	r2, [r3]
	bic	r2, r2, #131072
	str	r2, [r3]
	mov	r1, r4
	mov	r2, r4
	movs	r0, #20
	bl	furi_hal_interrupt_set_isr
	ldr	r3, [r6, #8]
	bic	r3, r3, #4096
	str	r3, [r6, #8]
	strd	r4, r4, [r5]
	b	.L158
.L162:
	.align	2
.L161:
	.word	1073752064
	.word	furi_hal_rtc
	.word	furi_hal_rtc_alarm_handler
	.word	1476397056
	.size	furi_hal_rtc_set_alarm_callback, .-furi_hal_rtc_set_alarm_callback
	.section	.text.furi_hal_rtc_set_fault_data,"ax",%progbits
	.align	1
	.global	furi_hal_rtc_set_fault_data
	.syntax unified
	.thumb
	.thumb_func
	.type	furi_hal_rtc_set_fault_data, %function
furi_hal_rtc_set_fault_data:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	ldr	r3, .L164
	str	r0, [r3, #2144]
	bx	lr
.L165:
	.align	2
.L164:
	.word	1073750016
	.size	furi_hal_rtc_set_fault_data, .-furi_hal_rtc_set_fault_data
	.section	.text.furi_hal_rtc_get_fault_data,"ax",%progbits
	.align	1
	.global	furi_hal_rtc_get_fault_data
	.syntax unified
	.thumb
	.thumb_func
	.type	furi_hal_rtc_get_fault_data, %function
furi_hal_rtc_get_fault_data:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	ldr	r3, .L167
	ldr	r0, [r3, #2144]
	bx	lr
.L168:
	.align	2
.L167:
	.word	1073750016
	.size	furi_hal_rtc_get_fault_data, .-furi_hal_rtc_get_fault_data
	.section	.text.furi_hal_rtc_set_pin_fails,"ax",%progbits
	.align	1
	.global	furi_hal_rtc_set_pin_fails
	.syntax unified
	.thumb
	.thumb_func
	.type	furi_hal_rtc_set_pin_fails, %function
furi_hal_rtc_set_pin_fails:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	ldr	r3, .L170
	str	r0, [r3, #2148]
	bx	lr
.L171:
	.align	2
.L170:
	.word	1073750016
	.size	furi_hal_rtc_set_pin_fails, .-furi_hal_rtc_set_pin_fails
	.section	.text.furi_hal_rtc_get_pin_fails,"ax",%progbits
	.align	1
	.global	furi_hal_rtc_get_pin_fails
	.syntax unified
	.thumb
	.thumb_func
	.type	furi_hal_rtc_get_pin_fails, %function
furi_hal_rtc_get_pin_fails:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	ldr	r3, .L173
	ldr	r0, [r3, #2148]
	bx	lr
.L174:
	.align	2
.L173:
	.word	1073750016
	.size	furi_hal_rtc_get_pin_fails, .-furi_hal_rtc_get_pin_fails
	.section	.text.furi_hal_rtc_set_pin_value,"ax",%progbits
	.align	1
	.global	furi_hal_rtc_set_pin_value
	.syntax unified
	.thumb
	.thumb_func
	.type	furi_hal_rtc_set_pin_value, %function
furi_hal_rtc_set_pin_value:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	ldr	r3, .L176
	str	r0, [r3, #2156]
	bx	lr
.L177:
	.align	2
.L176:
	.word	1073750016
	.size	furi_hal_rtc_set_pin_value, .-furi_hal_rtc_set_pin_value
	.section	.text.furi_hal_rtc_get_pin_value,"ax",%progbits
	.align	1
	.global	furi_hal_rtc_get_pin_value
	.syntax unified
	.thumb
	.thumb_func
	.type	furi_hal_rtc_get_pin_value, %function
furi_hal_rtc_get_pin_value:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	ldr	r3, .L179
	ldr	r0, [r3, #2156]
	bx	lr
.L180:
	.align	2
.L179:
	.word	1073750016
	.size	furi_hal_rtc_get_pin_value, .-furi_hal_rtc_get_pin_value
	.section	.text.furi_hal_rtc_get_timestamp,"ax",%progbits
	.align	1
	.global	furi_hal_rtc_get_timestamp
	.syntax unified
	.thumb
	.thumb_func
	.type	furi_hal_rtc_get_timestamp, %function
furi_hal_rtc_get_timestamp:
	@ args = 0, pretend = 0, frame = 16
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r2, r3, r4, lr}
	movs	r3, #0
	add	r0, sp, #4
	strd	r3, r3, [sp, #4]
	strh	r3, [sp, #12]	@ movhi
	bl	furi_hal_rtc_get_datetime
	add	r0, sp, #4
	bl	datetime_datetime_to_timestamp
	add	sp, sp, #20
	@ sp needed
	ldr	pc, [sp], #4
	.size	furi_hal_rtc_get_timestamp, .-furi_hal_rtc_get_timestamp
	.section	.rodata.furi_hal_rtc_log_baud_rates,"a"
	.align	2
	.type	furi_hal_rtc_log_baud_rates, %object
	.size	furi_hal_rtc_log_baud_rates, 32
furi_hal_rtc_log_baud_rates:
	.word	230400
	.word	9600
	.word	38400
	.word	57600
	.word	115200
	.word	460800
	.word	921600
	.word	1843200
	.section	.rodata.furi_hal_rtc_log_devices,"a"
	.type	furi_hal_rtc_log_devices, %object
	.size	furi_hal_rtc_log_devices, 4
furi_hal_rtc_log_devices:
	.byte	0
	.byte	1
	.byte	2
	.byte	2
	.section	.bss.furi_hal_rtc,"aw",%nobits
	.align	2
	.type	furi_hal_rtc, %object
	.size	furi_hal_rtc, 8
furi_hal_rtc:
	.space	8
