@ Main firmware build of applications/services/power/power_service/power.c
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
	.file	"power.c"
	.text
	.section	.text.power_start_auto_poweroff_timer,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	power_start_auto_poweroff_timer, %function
power_start_auto_poweroff_timer:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, lr}
	mov	r4, r0
	ldr	r0, [r0, #96]
	bl	furi_timer_is_running
	cbz	r0, .L2
	ldr	r0, [r4, #96]
	bl	furi_timer_stop
.L2:
	ldr	r0, [r4, #88]
	ldr	r5, [r4, #96]
	bl	furi_ms_to_ticks
	mov	r1, r0
	mov	r0, r5
	pop	{r3, r4, r5, lr}
	b	furi_timer_start
	.size	power_start_auto_poweroff_timer, .-power_start_auto_poweroff_timer
	.section	.text.power_auto_poweroff_callback,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	power_auto_poweroff_callback, %function
power_auto_poweroff_callback:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	mov	r0, r1
	b	power_start_auto_poweroff_timer
	.size	power_auto_poweroff_callback, .-power_auto_poweroff_callback
	.section	.text.power_auto_poweroff_disarm,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	power_auto_poweroff_disarm, %function
power_auto_poweroff_disarm:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	mov	r4, r0
	ldr	r0, [r0, #96]
	bl	furi_timer_is_running
	cbz	r0, .L8
	ldr	r0, [r4, #96]
	bl	furi_timer_stop
.L8:
	ldr	r1, [r4, #112]
	cbz	r1, .L9
	ldr	r0, [r4, #104]
	bl	furi_pubsub_unsubscribe
	movs	r3, #0
	str	r3, [r4, #112]
.L9:
	ldr	r1, [r4, #116]
	cbz	r1, .L7
	ldr	r0, [r4, #108]
	bl	furi_pubsub_unsubscribe
	movs	r3, #0
	str	r3, [r4, #116]
.L7:
	pop	{r4, pc}
	.size	power_auto_poweroff_disarm, .-power_auto_poweroff_disarm
	.section	.rodata.power_draw_battery_callback.str1.1,"aMS",%progbits,1
.LC0:
	.ascii	"%d\000"
.LC1:
	.ascii	"%c\000"
	.section	.text.power_draw_battery_callback,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	power_draw_battery_callback, %function
power_draw_battery_callback:
	@ args = 0, pretend = 0, frame = 16
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, r8, r9, r10, lr}
	vpush.64	{d8}
	ldr	r3, .L84
	ldrb	r6, [r3, #54]	@ zero_extendqisi2
	sub	sp, sp, #24
	mov	r4, r0
	mov	r5, r1
	cmp	r6, #0
	beq	.L20
	movs	r2, #0
	mov	r1, r2
	ldr	r3, .L84+4
	bl	canvas_draw_icon
	mov	r8, #8
	movs	r1, #0
	mov	r0, r4
	bl	canvas_set_color
	mov	r9, #1
	movs	r3, #1
	movs	r2, #0
	mov	r1, #-1
	mov	r0, r4
	str	r8, [sp]
	bl	canvas_draw_box
	movs	r3, #24
	mov	r2, #-1
	movs	r1, #0
	mov	r0, r4
	str	r9, [sp]
	bl	canvas_draw_box
	mov	r10, #6
	movs	r3, #24
	mov	r2, r8
	movs	r1, #0
	mov	r0, r4
	str	r9, [sp]
	bl	canvas_draw_box
	movs	r3, #2
	mov	r2, r9
	movs	r1, #25
	mov	r0, r4
	str	r10, [sp]
	bl	canvas_draw_box
	movs	r7, #4
	mov	r1, r9
	mov	r0, r4
	bl	canvas_set_color
	mov	r3, r9
	str	r7, [sp]
	movs	r2, #2
	movs	r1, #25
	mov	r0, r4
	bl	canvas_draw_box
	ldrb	r3, [r5, #32]	@ zero_extendqisi2
	cmp	r3, #0
	beq	.L22
	add	r8, sp, #20
	ldrb	r3, [r5, #76]	@ zero_extendqisi2
	ldr	r2, .L84+8
	vldr.32	s16, .L84+12
	mov	r1, r7
	mov	r0, r8
	bl	snprintf
	cmp	r6, #2
	bne	.L23
	ldrb	r3, [r5, #30]	@ zero_extendqisi2
	cmp	r3, r9
	beq	.L24
	mov	r1, r7
	mov	r0, r4
	bl	canvas_set_font
	mov	r1, r9
	mov	r0, r4
	bl	canvas_set_color
	mov	r1, r9
	str	r10, [sp]
	movs	r3, #22
	mov	r2, r9
	mov	r0, r4
	bl	canvas_draw_box
	movs	r1, #0
.L77:
	mov	r0, r4
	bl	canvas_set_color
	strd	r7, r8, [sp]
	mov	r3, r7
.L78:
	mov	r2, r3
	movs	r1, #11
.L80:
	mov	r0, r4
	bl	canvas_draw_str_aligned
.L25:
	vldr.32	s15, [r5, #44]
	vcmpe.f32	s15, s16
	vmrs	APSR_nzcv, FPSCR
	bpl	.L41
	mov	r0, r4
	bl	canvas_invert_color
	ldrb	r7, [r5, #76]	@ zero_extendqisi2
	movs	r3, #5
	adds	r7, r7, #4
	mov	r9, #3
	udiv	r7, r7, r3
	mov	r10, #0
	uxtb	r7, r7
.L43:
	uxtb	r3, r9
	cmp	r7, r3
	bcs	.L44
	mov	r0, r4
	bl	canvas_invert_color
.L41:
	ldrb	r7, [r5, #30]	@ zero_extendqisi2
	cmp	r7, #1
	bne	.L20
	mov	r1, r7
	mov	r0, r4
	bl	canvas_set_bitmap_mode
	cmp	r6, #2
	bne	.L46
	mov	r1, r7
	mov	r0, r4
	bl	canvas_set_color
	movs	r3, #6
	str	r3, [sp]
	mov	r2, r7
	movs	r3, #22
	mov	r1, r7
	mov	r0, r4
	bl	canvas_draw_box
	mov	r1, r6
	ldr	r3, .L84+16
	mov	r2, #-1
	mov	r0, r4
	bl	canvas_draw_icon
	movs	r1, #0
.L83:
	mov	r0, r4
	bl	canvas_set_color
	movs	r1, #2
	mov	r0, r4
	ldr	r3, .L84+20
	mov	r2, #-1
	bl	canvas_draw_icon
	movs	r1, #4
	mov	r0, r4
	bl	canvas_set_font
.L82:
	movs	r3, #4
	str	r8, [sp, #4]
	str	r3, [sp]
	mov	r2, r3
	movs	r1, #16
	b	.L81
.L23:
	cmp	r6, #3
	bne	.L26
	ldrb	r3, [r5, #30]	@ zero_extendqisi2
	cmp	r3, #1
	beq	.L24
	mov	r1, r7
	mov	r0, r4
	bl	canvas_set_font
	mov	r1, r9
	b	.L77
.L26:
	cmp	r6, #4
	bne	.L27
	ldrb	r3, [r5, #30]	@ zero_extendqisi2
	cmp	r3, #1
	beq	.L24
	ldrb	r3, [r5, #76]	@ zero_extendqisi2
	cmp	r3, #25
	bls	.L28
	movs	r2, #2
	str	r6, [sp]
	mov	r3, r10
	mov	r1, r2
	mov	r0, r4
	bl	canvas_draw_box
.L28:
	ldrb	r3, [r5, #76]	@ zero_extendqisi2
	cmp	r3, #50
	bls	.L29
	movs	r3, #4
	str	r3, [sp]
	movs	r2, #2
	movs	r3, #6
	movs	r1, #9
	mov	r0, r4
	bl	canvas_draw_box
.L29:
	ldrb	r3, [r5, #76]	@ zero_extendqisi2
	cmp	r3, #75
	bls	.L25
	movs	r3, #4
	str	r3, [sp]
	movs	r2, #2
	movs	r3, #6
	movs	r1, #16
.L79:
	mov	r0, r4
	bl	canvas_draw_box
	b	.L25
.L27:
	cmp	r6, #5
	bne	.L31
	ldrb	r3, [r5, #30]	@ zero_extendqisi2
	cmp	r3, #1
	beq	.L24
	ldrb	r3, [r5, #76]	@ zero_extendqisi2
	cmp	r3, #10
	bls	.L32
	movs	r2, #2
	str	r7, [sp]
	movs	r3, #3
	mov	r1, r2
	mov	r0, r4
	bl	canvas_draw_box
.L32:
	ldrb	r3, [r5, #76]	@ zero_extendqisi2
	cmp	r3, #30
	bls	.L33
	movs	r3, #4
	str	r3, [sp]
	movs	r2, #2
	movs	r3, #3
	movs	r1, #6
	mov	r0, r4
	bl	canvas_draw_box
.L33:
	ldrb	r3, [r5, #76]	@ zero_extendqisi2
	cmp	r3, #50
	bls	.L34
	movs	r3, #4
	str	r3, [sp]
	movs	r2, #2
	movs	r3, #3
	movs	r1, #10
	mov	r0, r4
	bl	canvas_draw_box
.L34:
	ldrb	r3, [r5, #76]	@ zero_extendqisi2
	cmp	r3, #70
	bls	.L35
	movs	r3, #4
	str	r3, [sp]
	movs	r2, #2
	movs	r3, #3
	movs	r1, #14
	mov	r0, r4
	bl	canvas_draw_box
.L35:
	ldrb	r3, [r5, #76]	@ zero_extendqisi2
	cmp	r3, #90
	bls	.L25
	movs	r3, #4
	str	r3, [sp]
	movs	r2, #2
	movs	r3, #3
	movs	r1, #18
	b	.L79
.L31:
	cmp	r6, #6
	bne	.L24
	ldrb	r3, [r5, #30]	@ zero_extendqisi2
	cmp	r3, #1
	beq	.L24
	vldr.32	s15, [r5, #44]
	vcmpe.f32	s15, s16
	vmrs	APSR_nzcv, FPSCR
	blt	.L24
	mov	r1, r7
	mov	r0, r4
	bl	canvas_set_font
	ldrb	r7, [r5, #76]	@ zero_extendqisi2
	sub	r3, r7, #24
	cmp	r3, #13
	bls	.L53
	sub	r3, r7, #38
	cmp	r3, #23
	bls	.L54
	sub	r3, r7, #62
	cmp	r3, #11
	it	ls
	movls	r7, #74
.L38:
	movs	r1, #1
	mov	r0, r4
	bl	canvas_set_color
	movs	r2, #6
	movs	r3, #22
	str	r2, [sp]
	smulbb	r3, r7, r3
	movs	r2, #100
	udiv	r3, r3, r2
	movs	r2, #1
	mov	r1, r2
	mov	r0, r4
	bl	canvas_draw_box
	cmp	r7, #37
	bhi	.L39
	movs	r1, #1
	mov	r0, r4
.L40:
	bl	canvas_set_color
	movs	r3, #4
	str	r8, [sp, #4]
	str	r3, [sp]
	b	.L78
.L53:
	movs	r7, #23
	b	.L38
.L54:
	movs	r7, #50
	b	.L38
.L85:
	.align	2
.L84:
	.word	momentum_settings
	.word	I_Battery_25x8
	.word	.LC0
	.word	1082549862
	.word	I_Charging_lightning_9x10
	.word	I_Charging_lightning_mask_9x10
.L39:
	subs	r7, r7, #38
	cmp	r7, #35
	mov	r1, #0
	mov	r0, r4
	bhi	.L40
	add	r7, sp, #12
	bl	canvas_set_color
	ldrb	r3, [sp, #20]	@ zero_extendqisi2
	ldr	r2, .L86
	movs	r1, #2
	mov	r0, r7
	bl	snprintf
	str	r7, [sp, #4]
	movs	r7, #4
	mov	r3, r7
	mov	r2, r7
	movs	r1, #9
	mov	r0, r4
	add	r9, sp, #16
	str	r7, [sp]
	bl	canvas_draw_str_aligned
	ldrb	r3, [sp, #21]	@ zero_extendqisi2
	ldr	r2, .L86
	movs	r1, #2
	mov	r0, r9
	bl	snprintf
	movs	r1, #1
	mov	r0, r4
	bl	canvas_set_color
	strd	r7, r9, [sp]
	mov	r3, r7
	mov	r2, r7
	movs	r1, #15
	b	.L80
.L24:
	ldrb	r3, [r5, #76]	@ zero_extendqisi2
	movs	r2, #4
	adds	r3, r3, #4
	str	r2, [sp]
	movs	r2, #5
	udiv	r3, r3, r2
	movs	r2, #2
	mov	r1, r2
	b	.L79
.L44:
	add	r2, r10, #3
	mov	r1, r9
	mov	r0, r4
	bl	canvas_draw_dot
	eor	r10, r10, #1
	add	r9, r9, #1
	b	.L43
.L46:
	cmp	r6, #3
	mov	r1, #0
	mov	r0, r4
	bne	.L48
	bl	canvas_set_color
	movs	r3, #6
	str	r3, [sp]
	mov	r2, r7
	movs	r3, #22
	mov	r1, r7
	mov	r0, r4
	bl	canvas_draw_box
	movs	r1, #2
	ldr	r3, .L86+4
	mov	r2, #-1
	mov	r0, r4
	bl	canvas_draw_icon
	mov	r1, r7
	b	.L83
.L48:
	cmp	r6, #6
	bne	.L49
	bl	canvas_set_color
	movs	r3, #22
	str	r6, [sp]
	mov	r2, r7
	mov	r1, r7
	mov	r0, r4
	bl	canvas_draw_box
	ldrb	r5, [r5, #76]	@ zero_extendqisi2
	sub	r3, r5, #49
	cmp	r3, #13
	bls	.L55
	sub	r3, r5, #63
	cmp	r3, #20
	bls	.L56
	sub	r3, r5, #84
	cmp	r3, #11
	it	ls
	movls	r5, #96
.L50:
	movs	r1, #1
	mov	r0, r4
	bl	canvas_set_color
	movs	r2, #6
	movs	r3, #22
	str	r2, [sp]
	smulbb	r3, r5, r3
	movs	r2, #100
	udiv	r3, r3, r2
	movs	r2, #1
	mov	r1, r2
	mov	r0, r4
	bl	canvas_draw_box
	ldr	r3, .L86+4
	mov	r2, #-1
	movs	r1, #2
	mov	r0, r4
	bl	canvas_draw_icon
	movs	r1, #0
	mov	r0, r4
	bl	canvas_set_color
	ldr	r3, .L86+8
	mov	r2, #-1
	movs	r1, #2
	mov	r0, r4
	bl	canvas_draw_icon
	movs	r1, #4
	mov	r0, r4
	bl	canvas_set_font
	cmp	r5, #63
	bhi	.L51
	movs	r1, #1
	mov	r0, r4
.L52:
	bl	canvas_set_color
	b	.L82
.L55:
	movs	r5, #48
	b	.L50
.L56:
	movs	r5, #75
	b	.L50
.L51:
	subs	r5, r5, #64
	cmp	r5, #19
	mov	r1, #0
	mov	r0, r4
	bhi	.L52
	add	r5, sp, #12
	bl	canvas_set_color
	ldrb	r3, [sp, #20]	@ zero_extendqisi2
	ldr	r2, .L86
	movs	r1, #2
	mov	r0, r5
	bl	snprintf
	str	r5, [sp, #4]
	movs	r5, #4
	mov	r3, r5
	mov	r2, r5
	movs	r1, #14
	mov	r0, r4
	add	r6, sp, #16
	str	r5, [sp]
	bl	canvas_draw_str_aligned
	ldrb	r3, [sp, #21]	@ zero_extendqisi2
	ldr	r2, .L86
	movs	r1, #2
	mov	r0, r6
	bl	snprintf
	movs	r1, #1
	mov	r0, r4
	bl	canvas_set_color
	strd	r5, r6, [sp]
	mov	r3, r5
	mov	r2, r5
	movs	r1, #20
.L81:
	mov	r0, r4
	bl	canvas_draw_str_aligned
.L47:
	movs	r1, #0
	mov	r0, r4
	bl	canvas_set_bitmap_mode
.L20:
	add	sp, sp, #24
	@ sp needed
	vldm	sp!, {d8}
	pop	{r4, r5, r6, r7, r8, r9, r10, pc}
.L49:
	bl	canvas_set_color
	ldr	r3, .L86+8
	mov	r2, #-1
	mov	r0, r4
	movs	r1, #8
	bl	canvas_draw_icon
	mov	r1, r7
	mov	r0, r4
	bl	canvas_set_color
	ldr	r3, .L86+4
	mov	r2, #-1
	movs	r1, #8
	mov	r0, r4
	bl	canvas_draw_icon
	b	.L47
.L22:
	movs	r3, #2
	str	r3, [sp]
	movs	r2, #3
	mov	r3, r8
	mov	r1, r8
	mov	r0, r4
	bl	canvas_draw_box
	b	.L20
.L87:
	.align	2
.L86:
	.word	.LC1
	.word	I_Charging_lightning_9x10
	.word	I_Charging_lightning_mask_9x10
	.size	power_draw_battery_callback, .-power_draw_battery_callback
	.section	.text.power_update_info,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	power_update_info, %function
power_update_info:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, r6, r7, r8, r9, r10, fp, lr}
	vpush.64	{d8, d9, d10, d11}
	mov	r4, r0
	bl	furi_hal_power_gauge_is_ok
	mov	fp, r0
	bl	furi_hal_power_is_charging
	mov	r6, r0
	bl	furi_hal_power_is_shutdown_requested
	mov	r10, r0
	bl	furi_hal_power_is_otg_enabled
	mov	r9, r0
	movs	r0, #0
	bl	furi_hal_power_get_battery_current
	movs	r0, #1
	vmov.f32	s23, s0
	bl	furi_hal_power_get_battery_current
	vmov.f32	s22, s0
	bl	furi_hal_power_get_battery_charge_voltage_limit
	movs	r0, #0
	vmov.f32	s21, s0
	bl	furi_hal_power_get_battery_voltage
	movs	r0, #1
	vmov.f32	s20, s0
	bl	furi_hal_power_get_battery_voltage
	vmov.f32	s19, s0
	bl	furi_hal_power_get_usb_voltage
	vmov.f32	s18, s0
	bl	furi_hal_power_get_battery_remaining_capacity
	mov	r8, r0
	bl	furi_hal_power_get_battery_full_capacity
	mov	r7, r0
	movs	r0, #0
	bl	furi_hal_power_get_battery_temperature
	movs	r0, #1
	vmov.f32	s17, s0
	bl	furi_hal_power_get_battery_temperature
	vmov.f32	s16, s0
	bl	furi_hal_power_get_pct
	mov	r5, r0
	bl	furi_hal_power_get_bat_health_pct
	ldrb	r3, [r4, #76]	@ zero_extendqisi2
	strb	r0, [r4, #77]
	strb	r5, [r4, #76]
	cmp	r3, r5
	vstr.32	s23, [r4, #36]
	vstr.32	s22, [r4, #40]
	vstr.32	s21, [r4, #44]
	vstr.32	s20, [r4, #48]
	vstr.32	s19, [r4, #52]
	vstr.32	s18, [r4, #56]
	vstr.32	s17, [r4, #68]
	vstr.32	s16, [r4, #72]
	vldm	sp!, {d8-d11}
	it	eq
	ldrbeq	r3, [r4, #33]	@ zero_extendqisi2
	strb	fp, [r4, #32]
	itte	eq
	eoreq	r3, r3, r6
	uxtbeq	r3, r3
	movne	r3, #1
	and	r0, r3, #1
	strd	r8, r7, [r4, #60]
	strb	r6, [r4, #33]
	strb	r10, [r4, #34]
	strb	r9, [r4, #35]
	pop	{r3, r4, r5, r6, r7, r8, r9, r10, fp, pc}
	.size	power_update_info, .-power_update_info
	.section	.rodata.power_tick_callback.str1.1,"aMS",%progbits,1
.LC2:
	.ascii	"notification\000"
@ Furi log format
.LC3:
	.ascii	"OTG fault detected, disabling OTG\000"
.LC4:
	.ascii	"Power\000"
@ Furi log format
.LC5:
	.ascii	"OTG requested but not enabled, enabling"
	.ascii	" OTG\000"
	.section	.text.power_tick_callback,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	power_tick_callback, %function
power_tick_callback:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, r6, r7, lr}
	mov	r4, r0
	bl	power_update_info
	ldrb	r3, [r4, #32]	@ zero_extendqisi2
	mov	r7, r0
	cmp	r3, #0
	beq	.L93
	ldrb	r2, [r4, #34]	@ zero_extendqisi2
	ldrb	r3, [r4, #80]	@ zero_extendqisi2
	cbz	r2, .L94
	vldr.32	s14, [r4, #56]
	vmov.f32	s15, #4.0e+0
	vcmpe.f32	s14, s15
	vmrs	APSR_nzcv, FPSCR
	bpl	.L94
	ldrb	r2, [r4, #81]	@ zero_extendqisi2
	cbz	r2, .L94
	cbnz	r3, .L96
	ldr	r0, [r4]
	bl	view_holder_send_to_front
	ldr	r0, [r4, #20]
	ldr	r5, [r4]
	bl	power_off_get_view
	mov	r1, r0
	mov	r0, r5
	bl	view_holder_set_view
.L96:
	movs	r3, #1
	ldr	r0, [r4, #20]
	strb	r3, [r4, #80]
	bl	power_off_get_response
	cbz	r0, .L160
	cmp	r0, #1
	beq	.L100
	cmp	r0, #3
	bne	.L101
	ldr	r0, [r4]
	movs	r1, #0
	bl	view_holder_set_view
.L160:
	ldrb	r1, [r4, #84]	@ zero_extendqisi2
	cmp	r1, #0
	beq	.L100
	subs	r3, r1, #1
	ldr	r0, [r4, #20]
	strb	r3, [r4, #84]
	bl	power_off_set_time_left
	b	.L93
.L94:
	cbz	r3, .L99
	ldr	r0, [r4]
	movs	r1, #0
	bl	view_holder_set_view
	movs	r3, #90
	strb	r3, [r4, #84]
.L99:
	movs	r3, #0
	strb	r3, [r4, #80]
.L93:
	ldr	r0, .L162
	bl	furi_record_open
	mov	r6, r0
	bl	furi_hal_power_is_charging
	mov	r5, r0
	cmp	r0, #0
	beq	.L103
	ldrb	r3, [r4, #76]	@ zero_extendqisi2
	cmp	r3, #100
	bne	.L104
.L107:
	ldrb	r3, [r4, #30]	@ zero_extendqisi2
	cmp	r3, #2
	beq	.L109
	ldr	r1, .L162+4
	mov	r0, r6
	bl	notification_internal_message
	movs	r3, #2
.L161:
	mov	r1, r4
	strb	r3, [r4, #30]
	strb	r3, [r1, #28]!
.L158:
	ldr	r0, [r4, #4]
	bl	furi_pubsub_publish
.L109:
	ldr	r0, .L162
	bl	furi_record_close
	ldrb	r3, [r4, #76]	@ zero_extendqisi2
	ldrb	r2, [r4, #83]	@ zero_extendqisi2
	cmp	r2, r3
	beq	.L110
	movs	r2, #3
	ldr	r0, [r4, #4]
	strb	r3, [r4, #83]
	strb	r2, [r4, #28]
	strb	r3, [r4, #29]
	add	r1, r4, #28
	bl	furi_pubsub_publish
.L110:
	ldrb	r2, [r4, #92]	@ zero_extendqisi2
	ldrb	r3, [r4, #101]	@ zero_extendqisi2
	cmp	r2, #0
	beq	.L111
	ldrb	r1, [r4, #76]	@ zero_extendqisi2
	cmp	r1, r2
	bcc	.L111
	cbnz	r3, .L112
	movs	r3, #1
	strb	r3, [r4, #101]
	bl	furi_hal_power_suppress_charge_enter
.L112:
	ldr	r3, .L162+8
	ldr	r0, [r4, #16]
	ldrb	r1, [r3, #54]	@ zero_extendqisi2
	subs	r1, r1, #0
	it	ne
	movne	r1, #1
	bl	view_port_enabled_set
	cbz	r7, .L113
	ldr	r0, [r4, #16]
	bl	view_port_update
.L113:
	bl	furi_hal_power_check_otg_fault
	cmp	r0, #0
	beq	.L114
	ldr	r2, .L162+12
	ldr	r1, .L162+16
	movs	r0, #2
	bl	furi_log_print_format
	bl	furi_hal_power_disable_otg
	movs	r3, #0
	strb	r3, [r4, #82]
.L91:
	pop	{r3, r4, r5, r6, r7, pc}
.L100:
	mov	r0, r4
	bl	power_off
	b	.L93
.L101:
	cmp	r0, #2
	bne	.L93
	ldr	r0, [r4]
	movs	r1, #0
	bl	view_holder_set_view
	b	.L93
.L104:
	bl	furi_hal_power_is_charging_done
	cmp	r0, #0
	bne	.L107
	ldrb	r3, [r4, #30]	@ zero_extendqisi2
	cmp	r3, #1
	beq	.L109
	ldr	r1, .L162+20
	mov	r0, r6
	bl	notification_internal_message
	movs	r3, #1
	b	.L161
.L103:
	ldrb	r3, [r4, #30]	@ zero_extendqisi2
	cmp	r3, #0
	beq	.L109
	ldr	r1, .L162+24
	mov	r0, r6
	bl	notification_internal_message
	mov	r1, r4
	strb	r5, [r4, #30]
	strb	r5, [r1, #28]!
	b	.L158
.L111:
	cmp	r3, #0
	beq	.L112
	movs	r3, #0
	strb	r3, [r4, #101]
	bl	furi_hal_power_suppress_charge_exit
	b	.L112
.L114:
	ldrb	r3, [r4, #82]	@ zero_extendqisi2
	cmp	r3, #0
	beq	.L91
	ldrb	r3, [r4, #35]	@ zero_extendqisi2
	cmp	r3, #0
	bne	.L91
	vldr.32	s14, [r4, #56]
	vmov.f32	s15, #4.5e+0
	vcmpe.f32	s14, s15
	vmrs	APSR_nzcv, FPSCR
	bpl	.L91
	ldr	r2, .L162+28
	ldr	r1, .L162+16
	movs	r0, #5
	bl	furi_log_print_format
	pop	{r3, r4, r5, r6, r7, lr}
	b	furi_hal_power_enable_otg
.L163:
	.align	2
.L162:
	.word	.LC2
	.word	sequence_charged
	.word	momentum_settings
	.word	.LC3
	.word	.LC4
	.word	sequence_charging
	.word	sequence_not_charging
	.word	.LC5
	.size	power_tick_callback, .-power_tick_callback
	.section	.text.power_auto_poweroff_arm.part.0,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	power_auto_poweroff_arm.part.0, %function
power_auto_poweroff_arm.part.0:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	ldr	r3, [r0, #112]
	push	{r4, lr}
	mov	r4, r0
	cbnz	r3, .L165
	mov	r2, r0
	ldr	r1, .L167
	ldr	r0, [r0, #104]
	bl	furi_pubsub_subscribe
	str	r0, [r4, #112]
.L165:
	ldr	r3, [r4, #116]
	cbnz	r3, .L166
	ldr	r1, .L167
	ldr	r0, [r4, #108]
	mov	r2, r4
	bl	furi_pubsub_subscribe
	str	r0, [r4, #116]
.L166:
	mov	r0, r4
	pop	{r4, lr}
	b	power_start_auto_poweroff_timer
.L168:
	.align	2
.L167:
	.word	power_auto_poweroff_callback
	.size	power_auto_poweroff_arm.part.0, .-power_auto_poweroff_arm.part.0
	.section	.rodata.power_auto_poweroff_timer_callback.str1.1,"aMS",%progbits,1
@ Furi log format
.LC6:
	.ascii	"We dont auto_power_off until battery is"
	.ascii	" charging\000"
	.section	.text.power_auto_poweroff_timer_callback,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	power_auto_poweroff_timer_callback, %function
power_auto_poweroff_timer_callback:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	ldrb	r3, [r0, #30]	@ zero_extendqisi2
	mov	r4, r0
	cbz	r3, .L170
	movs	r0, #5
	ldr	r2, .L171
	ldr	r1, .L171+4
	bl	furi_log_print_format
	mov	r0, r4
	pop	{r4, lr}
	b	power_start_auto_poweroff_timer
.L170:
	pop	{r4, lr}
	b	power_off
.L172:
	.align	2
.L171:
	.word	.LC6
	.word	.LC4
	.size	power_auto_poweroff_timer_callback, .-power_auto_poweroff_timer_callback
	.section	.text.power_storage_callback,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	power_storage_callback, %function
power_storage_callback:
	@ args = 0, pretend = 0, frame = 16
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r2, r3, r4, lr}
	ldrb	r3, [r0]	@ zero_extendqisi2
	mov	r4, r1
	cbnz	r3, .L173
	strd	r3, r3, [sp, #4]
	str	r3, [sp, #12]
	ldr	r0, [r4, #12]
	movs	r3, #8
	mov	r2, #-1
	add	r1, sp, #4
	strb	r3, [sp, #4]
	bl	furi_message_queue_put
	cbz	r0, .L173
	mov	ip, #2
	.syntax unified
	sukima1188:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L173:
	add	sp, sp, #16
	@ sp needed
	pop	{r4, pc}
	.size	power_storage_callback, .-power_storage_callback
	.section	.text.power_settings_apply,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	power_settings_apply, %function
power_settings_apply:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	ldr	r3, [r0, #88]
	push	{r4, lr}
	mov	r4, r0
	cbz	r3, .L180
	ldrb	r3, [r0, #100]	@ zero_extendqisi2
	cbnz	r3, .L180
	pop	{r4, lr}
	b	power_auto_poweroff_arm.part.0
.L180:
	ldr	r0, [r4, #96]
	bl	furi_timer_is_running
	cbz	r0, .L179
	mov	r0, r4
	pop	{r4, lr}
	b	power_auto_poweroff_disarm
.L179:
	pop	{r4, pc}
	.size	power_settings_apply, .-power_settings_apply
	.section	.rodata.power_message_callback.str1.1,"aMS",%progbits,1
.LC7:
	.ascii	"Disconnect USB for safe shutdown\000"
@ Furi log format
.LC8:
	.ascii	"Failed to enable OTG, will try later\000"
@ Furi log format
.LC9:
	.ascii	"Postponing OTG enable: VBUS(%0.1f) >= 4"
	.ascii	".5v\000"
	.global	__aeabi_f2d
	.section	.text.power_message_callback,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	power_message_callback, %function
power_message_callback:
	@ args = 0, pretend = 0, frame = 16
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, lr}
	mov	r5, r1
	sub	sp, sp, #28
	ldr	r0, [r5, #12]
	movs	r2, #0
	add	r1, sp, #12
	bl	furi_message_queue_get
	cbz	r0, .L186
	mov	ip, #2
.L215:
	.syntax unified
	sukima1256:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L186:
	ldrb	r3, [sp, #12]	@ zero_extendqisi2
	cmp	r3, #8
	bhi	.L201
	tbb	[pc, r3]
.L189:
	.byte	(.L197-.L189)/2
	.byte	(.L196-.L189)/2
	.byte	(.L195-.L189)/2
	.byte	(.L194-.L189)/2
	.byte	(.L193-.L189)/2
	.byte	(.L192-.L189)/2
	.byte	(.L191-.L189)/2
	.byte	(.L190-.L189)/2
	.byte	(.L188-.L189)/2
	.p2align 1
.L197:
	bl	furi_hal_power_off
	ldr	r0, [r5]
	bl	view_holder_send_to_front
	ldr	r0, [r5, #24]
	ldr	r4, [r5]
	bl	power_unplug_usb_get_view
	mov	r1, r0
	mov	r0, r4
	bl	view_holder_set_view
	movs	r0, #100
	bl	furi_delay_ms
	ldr	ip, .L216+12
	.syntax unified
	sukima1281:
	.thumb
	.syntax unified
	bl	__furi_halt_implementation
.L196:
	ldrb	r0, [sp, #16]	@ zero_extendqisi2
	cbnz	r0, .L198
	bl	update_operation_disarm
.L199:
	bl	furi_hal_power_reset
.L198:
	cmp	r0, #1
	bne	.L200
.L214:
	bl	furi_hal_rtc_set_boot_mode
	b	.L199
.L200:
	cmp	r0, #2
	beq	.L214
.L201:
	mov	ip, #0
	b	.L215
.L195:
	adds	r5, r5, #32
	ldmia	r5!, {r0, r1, r2, r3}
	ldr	r4, [sp, #16]
	stmia	r4!, {r0, r1, r2, r3}
	ldmia	r5!, {r0, r1, r2, r3}
	stmia	r4!, {r0, r1, r2, r3}
	ldm	r5, {r0, r1, r2, r3}
	stm	r4, {r0, r1, r2, r3}
.L202:
	ldr	r0, [sp, #20]
	cbz	r0, .L185
	movs	r1, #1
	bl	furi_event_flag_set
.L185:
	add	sp, sp, #28
	@ sp needed
	pop	{r4, r5, pc}
.L194:
	ldrb	r3, [r5, #77]	@ zero_extendqisi2
	ldr	r2, [sp, #16]
	cmp	r3, #70
	ite	ls
	movls	r3, #0
	movhi	r3, #1
	strb	r3, [r2]
	b	.L202
.L193:
	ldr	r3, [sp, #16]
	ldrb	r3, [r3]	@ zero_extendqisi2
	strb	r3, [r5, #81]
	b	.L202
.L192:
	ldr	r3, [sp, #16]
	ldrb	r3, [r3]	@ zero_extendqisi2
	strb	r3, [r5, #82]
	cbz	r3, .L203
	vldr.32	s15, [r5, #56]
	vmov.f32	s14, #4.5e+0
	vcmpe.f32	s15, s14
	vmrs	APSR_nzcv, FPSCR
	bmi	.L209
	vmov	r0, s15
	bl	__aeabi_f2d
	ldr	r2, .L216
	strd	r0, [sp]
	ldr	r1, .L216+4
	movs	r0, #3
	bl	furi_log_print_format
	b	.L202
.L209:
	movs	r4, #5
.L204:
	subs	r4, r4, #1
	bcc	.L202
	bl	furi_hal_power_enable_otg
	cmp	r0, #0
	beq	.L204
	cmp	r4, #0
	bne	.L202
	ldr	r2, .L216+8
	ldr	r1, .L216+4
	movs	r0, #3
	bl	furi_log_print_format
	b	.L202
.L203:
	bl	furi_hal_power_disable_otg
	b	.L202
.L191:
	ldrd	r0, r1, [r5, #88]
	ldr	r3, [sp, #16]
	stm	r3, {r0, r1}
	b	.L202
.L190:
	ldr	r3, [sp, #16]
	ldm	r3, {r0, r1}
	add	r4, r5, #88
	stm	r4, {r0, r1}
	mov	r0, r5
	bl	power_settings_apply
	mov	r0, r4
	bl	power_settings_save
	b	.L202
.L188:
	add	r0, r5, #88
	bl	power_settings_load
	mov	r0, r5
	bl	power_settings_apply
	b	.L202
.L217:
	.align	2
.L216:
	.word	.LC9
	.word	.LC4
	.word	.LC8
	.word	.LC7
	.size	power_message_callback, .-power_message_callback
	.section	.text.power_loader_callback,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	power_loader_callback, %function
power_loader_callback:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	mov	r3, r0
	mov	r0, r1
	ldrb	r3, [r3]	@ zero_extendqisi2
	cbnz	r3, .L219
	movs	r3, #1
	strb	r3, [r1, #100]
	b	power_auto_poweroff_disarm
.L219:
	cmp	r3, #3
	bne	.L218
	movs	r3, #0
	strb	r3, [r1, #100]
	ldr	r3, [r1, #88]
	cbz	r3, .L218
	b	power_auto_poweroff_arm.part.0
.L218:
	bx	lr
	.size	power_loader_callback, .-power_loader_callback
	.section	.rodata.power_srv.str1.1,"aMS",%progbits,1
@ Furi log format
.LC10:
	.ascii	"Skipping start in special boot mode\000"
.LC11:
	.ascii	"gui\000"
.LC12:
	.ascii	"loader\000"
.LC13:
	.ascii	"input_events\000"
.LC14:
	.ascii	"ascii_events\000"
.LC15:
	.ascii	"storage\000"
@ Furi log format
.LC16:
	.ascii	"SD Card not ready, skipping settings\000"
.LC17:
	.ascii	"power\000"
	.section	.text.power_srv,"ax",%progbits
	.align	1
	.global	power_srv
	.syntax unified
	.thumb
	.thumb_func
	.type	power_srv, %function
power_srv:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r2, r4, r5, r6, r7, lr}
	bl	furi_hal_is_normal_boot
	cbnz	r0, .L227
	ldr	r2, .L231
	ldr	r1, .L231+4
	movs	r0, #3
	bl	furi_log_print_format
	bl	furi_thread_get_current_id
	bl	furi_thread_suspend
.L228:
	movs	r0, #0
	add	sp, sp, #12
	@ sp needed
	pop	{r4, r5, r6, r7, pc}
.L227:
	movs	r0, #120
	bl	malloc
	mov	r4, r0
	bl	furi_pubsub_alloc
	movs	r7, #1
	movs	r3, #90
	strb	r3, [r4, #84]
	str	r0, [r4, #4]
	strb	r7, [r4, #81]
	ldr	r0, .L231+8
	bl	furi_record_open
	mov	r6, r0
	ldr	r0, .L231+12
	bl	furi_record_open
	bl	loader_get_pubsub
	ldr	r1, .L231+16
	mov	r2, r4
	bl	furi_pubsub_subscribe
	ldr	r0, .L231+20
	bl	furi_record_open
	str	r0, [r4, #104]
	ldr	r0, .L231+24
	bl	furi_record_open
	mov	r2, r4
	movs	r1, #0
	str	r0, [r4, #108]
	ldr	r0, .L231+28
	bl	furi_timer_alloc
	str	r0, [r4, #96]
	bl	view_holder_alloc
	str	r0, [r4]
	bl	power_off_alloc
	str	r0, [r4, #20]
	bl	power_unplug_usb_alloc
	mov	r1, r6
	str	r0, [r4, #24]
	ldr	r0, [r4]
	bl	view_holder_attach_to_gui
	bl	view_port_alloc
	mov	r5, r0
	ldr	r0, .L231+32
	bl	icon_get_width
	uxtb	r1, r0
	mov	r0, r5
	bl	view_port_set_width
	mov	r0, r5
	ldr	r1, .L231+36
	mov	r2, r4
	bl	view_port_draw_callback_set
	movs	r2, #3
	mov	r1, r5
	str	r5, [r4, #16]
	mov	r0, r6
	bl	gui_add_view_port
	bl	furi_event_loop_alloc
	movs	r1, #12
	str	r0, [r4, #8]
	movs	r0, #4
	bl	furi_message_queue_alloc
	str	r0, [r4, #12]
	str	r4, [sp]
	mov	r1, r0
	ldr	r3, .L231+40
	ldr	r0, [r4, #8]
	mov	r2, r7
	bl	furi_event_loop_subscribe_message_queue
	mov	r3, r4
	ldr	r2, .L231+44
	ldr	r0, [r4, #8]
	mov	r1, #1000
	bl	furi_event_loop_tick_set
	ldr	r0, .L231+48
	bl	furi_record_open
	mov	r5, r0
	bl	storage_get_pubsub
	ldr	r1, .L231+52
	mov	r2, r4
	bl	furi_pubsub_subscribe
	mov	r0, r5
	bl	storage_sd_status
	mov	r5, r0
	cbz	r0, .L229
	ldr	r2, .L231+56
	ldr	r1, .L231+4
	movs	r0, #5
	bl	furi_log_print_format
.L230:
	mov	r0, r4
	bl	power_update_info
	mov	r1, r4
	ldr	r0, .L231+60
	bl	furi_record_create
	ldr	r0, .L231+12
	bl	furi_record_open
	bl	loader_is_locked
	strb	r0, [r4, #100]
	ldr	r0, .L231+12
	bl	furi_record_close
	ldr	r0, [r4, #8]
	bl	furi_event_loop_run
	b	.L228
.L229:
	add	r0, r4, #88
	bl	power_settings_load
	mov	r0, r4
	bl	power_settings_apply
	ldr	r0, .L231+48
	bl	furi_record_close
	strb	r5, [r4, #101]
	b	.L230
.L232:
	.align	2
.L231:
	.word	.LC10
	.word	.LC4
	.word	.LC11
	.word	.LC12
	.word	power_loader_callback
	.word	.LC13
	.word	.LC14
	.word	power_auto_poweroff_timer_callback
	.word	I_Battery_25x8
	.word	power_draw_battery_callback
	.word	power_message_callback
	.word	power_tick_callback
	.word	.LC15
	.word	power_storage_callback
	.word	.LC16
	.word	.LC17
	.size	power_srv, .-power_srv
