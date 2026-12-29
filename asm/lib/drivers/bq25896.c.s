@ Main firmware build of lib/drivers/bq25896.c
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
	.file	"bq25896.c"
	.text
	.section	.text.bit_reverse,"ax",%progbits
	.align	1
	.global	bit_reverse
	.syntax unified
	.thumb
	.thumb_func
	.type	bit_reverse, %function
bit_reverse:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	lsls	r3, r0, #4
	uxtb	r3, r3
	orr	r0, r3, r0, lsr #4
	asrs	r2, r0, #2
	lsls	r3, r0, #2
	and	r2, r2, #51
	and	r3, r3, #204
	orrs	r3, r3, r2
	asrs	r0, r3, #1
	lsls	r3, r3, #1
	and	r3, r3, #170
	and	r0, r0, #85
	orrs	r0, r0, r3
	bx	lr
	.size	bit_reverse, .-bit_reverse
	.section	.text.bq25896_init,"ax",%progbits
	.align	1
	.global	bq25896_init
	.syntax unified
	.thumb
	.thumb_func
	.type	bq25896_init, %function
bq25896_init:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r4, r5, r6, r7, r8, lr}
	ldr	r5, .L3
	ldrb	r3, [r5, #20]	@ zero_extendqisi2
	movs	r7, #50
	orr	r3, r3, #128
	strb	r3, [r5, #20]
	movs	r2, #20
	str	r7, [sp]
	movs	r1, #214
	mov	r6, r0
	bl	furi_hal_i2c_write_reg_8
	mov	r8, #21
	mov	r3, r5
	mov	r4, r0
	str	r7, [sp, #4]
	str	r8, [sp]
	movs	r2, #0
	movs	r1, #214
	mov	r0, r6
	bl	furi_hal_i2c_read_mem
	ldrb	r3, [r5, #2]	@ zero_extendqisi2
	orn	r3, r3, #63
	strb	r3, [r5, #2]
	ands	r4, r4, r0
	str	r7, [sp]
	uxtb	r3, r3
	movs	r2, #2
	movs	r1, #214
	mov	r0, r6
	bl	furi_hal_i2c_write_reg_8
	ldrb	r3, [r5, #7]	@ zero_extendqisi2
	uxtb	r4, r4
	bfc	r3, #4, #2
	strb	r3, [r5, #7]
	ands	r4, r4, r0
	str	r7, [sp]
	uxtb	r3, r3
	movs	r2, #7
	movs	r1, #214
	mov	r0, r6
	bl	furi_hal_i2c_write_reg_8
	ldrb	r3, [r5, #10]	@ zero_extendqisi2
	and	r3, r3, #8
	orn	r3, r3, #124
	strb	r3, [r5, #10]
	ands	r4, r4, r0
	str	r7, [sp]
	and	r3, r3, #139
	movs	r2, #10
	movs	r1, #214
	mov	r0, r6
	bl	furi_hal_i2c_write_reg_8
	strd	r8, r7, [sp]
	ands	r4, r4, r0
	mov	r3, r5
	movs	r2, #0
	movs	r1, #214
	mov	r0, r6
	bl	furi_hal_i2c_read_mem
	ands	r0, r0, r4
	add	sp, sp, #8
	@ sp needed
	pop	{r4, r5, r6, r7, r8, pc}
.L4:
	.align	2
.L3:
	.word	bq25896_regs
	.size	bq25896_init, .-bq25896_init
	.section	.text.bq25896_set_boost_lim,"ax",%progbits
	.align	1
	.global	bq25896_set_boost_lim
	.syntax unified
	.thumb
	.thumb_func
	.type	bq25896_set_boost_lim, %function
bq25896_set_boost_lim:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r2, lr}
	ldr	r2, .L6
	ldrb	r3, [r2, #10]	@ zero_extendqisi2
	bfi	r3, r1, #0, #3
	strb	r3, [r2, #10]
	movs	r2, #50
	str	r2, [sp]
	uxtb	r3, r3
	movs	r2, #10
	movs	r1, #214
	bl	furi_hal_i2c_write_reg_8
	add	sp, sp, #12
	@ sp needed
	ldr	pc, [sp], #4
.L7:
	.align	2
.L6:
	.word	bq25896_regs
	.size	bq25896_set_boost_lim, .-bq25896_set_boost_lim
	.section	.text.bq25896_poweroff,"ax",%progbits
	.align	1
	.global	bq25896_poweroff
	.syntax unified
	.thumb
	.thumb_func
	.type	bq25896_poweroff, %function
bq25896_poweroff:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r2, lr}
	ldr	r2, .L9
	ldrb	r3, [r2, #9]	@ zero_extendqisi2
	orr	r3, r3, #32
	strb	r3, [r2, #9]
	movs	r2, #50
	str	r2, [sp]
	movs	r1, #214
	movs	r2, #9
	bl	furi_hal_i2c_write_reg_8
	add	sp, sp, #12
	@ sp needed
	ldr	pc, [sp], #4
.L10:
	.align	2
.L9:
	.word	bq25896_regs
	.size	bq25896_poweroff, .-bq25896_poweroff
	.section	.text.bq25896_get_charge_status,"ax",%progbits
	.align	1
	.global	bq25896_get_charge_status
	.syntax unified
	.thumb
	.thumb_func
	.type	bq25896_get_charge_status, %function
bq25896_get_charge_status:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r4, r5, r6, lr}
	movs	r3, #21
	movs	r6, #50
	strd	r3, r6, [sp]
	movs	r2, #0
	ldr	r3, .L13
	ldr	r5, .L13
	movs	r1, #214
	mov	r4, r0
	bl	furi_hal_i2c_read_mem
	cbnz	r0, .L12
	str	r6, [sp]
	add	r3, r5, #11
	movs	r2, #11
	movs	r1, #214
	mov	r0, r4
	bl	furi_hal_i2c_read_reg_8
.L12:
	ldrb	r0, [r5, #11]	@ zero_extendqisi2
	ubfx	r0, r0, #3, #2
	add	sp, sp, #8
	@ sp needed
	pop	{r4, r5, r6, pc}
.L14:
	.align	2
.L13:
	.word	bq25896_regs
	.size	bq25896_get_charge_status, .-bq25896_get_charge_status
	.section	.text.bq25896_is_charging,"ax",%progbits
	.align	1
	.global	bq25896_is_charging
	.syntax unified
	.thumb
	.thumb_func
	.type	bq25896_is_charging, %function
bq25896_is_charging:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, lr}
	bl	bq25896_get_charge_status
	subs	r0, r0, #0
	it	ne
	movne	r0, #1
	pop	{r3, pc}
	.size	bq25896_is_charging, .-bq25896_is_charging
	.section	.text.bq25896_is_charging_done,"ax",%progbits
	.align	1
	.global	bq25896_is_charging_done
	.syntax unified
	.thumb
	.thumb_func
	.type	bq25896_is_charging_done, %function
bq25896_is_charging_done:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, lr}
	bl	bq25896_get_charge_status
	subs	r3, r0, #3
	rsbs	r0, r3, #0
	adcs	r0, r0, r3
	pop	{r3, pc}
	.size	bq25896_is_charging_done, .-bq25896_is_charging_done
	.section	.text.bq25896_enable_charging,"ax",%progbits
	.align	1
	.global	bq25896_enable_charging
	.syntax unified
	.thumb
	.thumb_func
	.type	bq25896_enable_charging, %function
bq25896_enable_charging:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r2, lr}
	ldr	r2, .L18
	ldrb	r3, [r2, #3]	@ zero_extendqisi2
	orr	r3, r3, #16
	strb	r3, [r2, #3]
	movs	r2, #50
	str	r2, [sp]
	movs	r1, #214
	movs	r2, #3
	bl	furi_hal_i2c_write_reg_8
	add	sp, sp, #12
	@ sp needed
	ldr	pc, [sp], #4
.L19:
	.align	2
.L18:
	.word	bq25896_regs
	.size	bq25896_enable_charging, .-bq25896_enable_charging
	.section	.text.bq25896_disable_charging,"ax",%progbits
	.align	1
	.global	bq25896_disable_charging
	.syntax unified
	.thumb
	.thumb_func
	.type	bq25896_disable_charging, %function
bq25896_disable_charging:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r2, lr}
	ldr	r2, .L21
	ldrb	r3, [r2, #3]	@ zero_extendqisi2
	bfc	r3, #4, #1
	strb	r3, [r2, #3]
	movs	r2, #50
	str	r2, [sp]
	uxtb	r3, r3
	movs	r2, #3
	movs	r1, #214
	bl	furi_hal_i2c_write_reg_8
	add	sp, sp, #12
	@ sp needed
	ldr	pc, [sp], #4
.L22:
	.align	2
.L21:
	.word	bq25896_regs
	.size	bq25896_disable_charging, .-bq25896_disable_charging
	.section	.text.bq25896_enable_otg,"ax",%progbits
	.align	1
	.global	bq25896_enable_otg
	.syntax unified
	.thumb
	.thumb_func
	.type	bq25896_enable_otg, %function
bq25896_enable_otg:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r2, lr}
	ldr	r2, .L24
	ldrb	r3, [r2, #3]	@ zero_extendqisi2
	orr	r3, r3, #32
	strb	r3, [r2, #3]
	movs	r2, #50
	str	r2, [sp]
	movs	r1, #214
	movs	r2, #3
	bl	furi_hal_i2c_write_reg_8
	add	sp, sp, #12
	@ sp needed
	ldr	pc, [sp], #4
.L25:
	.align	2
.L24:
	.word	bq25896_regs
	.size	bq25896_enable_otg, .-bq25896_enable_otg
	.section	.text.bq25896_disable_otg,"ax",%progbits
	.align	1
	.global	bq25896_disable_otg
	.syntax unified
	.thumb
	.thumb_func
	.type	bq25896_disable_otg, %function
bq25896_disable_otg:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r2, lr}
	ldr	r2, .L27
	ldrb	r3, [r2, #3]	@ zero_extendqisi2
	bfc	r3, #5, #1
	strb	r3, [r2, #3]
	movs	r2, #50
	str	r2, [sp]
	uxtb	r3, r3
	movs	r2, #3
	movs	r1, #214
	bl	furi_hal_i2c_write_reg_8
	add	sp, sp, #12
	@ sp needed
	ldr	pc, [sp], #4
.L28:
	.align	2
.L27:
	.word	bq25896_regs
	.size	bq25896_disable_otg, .-bq25896_disable_otg
	.section	.text.bq25896_is_otg_enabled,"ax",%progbits
	.align	1
	.global	bq25896_is_otg_enabled
	.syntax unified
	.thumb
	.thumb_func
	.type	bq25896_is_otg_enabled, %function
bq25896_is_otg_enabled:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r4, lr}
	ldr	r4, .L30
	movs	r3, #50
	str	r3, [sp]
	movs	r2, #3
	mov	r3, r4
	movs	r1, #214
	bl	furi_hal_i2c_read_reg_8
	ldrb	r0, [r4]	@ zero_extendqisi2
	ubfx	r0, r0, #5, #1
	add	sp, sp, #8
	@ sp needed
	pop	{r4, pc}
.L31:
	.align	2
.L30:
	.word	bq25896_regs+3
	.size	bq25896_is_otg_enabled, .-bq25896_is_otg_enabled
	.section	.text.bq25896_get_vreg_voltage,"ax",%progbits
	.align	1
	.global	bq25896_get_vreg_voltage
	.syntax unified
	.thumb
	.thumb_func
	.type	bq25896_get_vreg_voltage, %function
bq25896_get_vreg_voltage:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r4, lr}
	ldr	r4, .L33
	movs	r3, #50
	str	r3, [sp]
	movs	r2, #6
	mov	r3, r4
	movs	r1, #214
	bl	furi_hal_i2c_read_reg_8
	ldrb	r0, [r4]	@ zero_extendqisi2
	lsrs	r0, r0, #2
	adds	r0, r0, #240
	lsls	r0, r0, #4
	add	sp, sp, #8
	@ sp needed
	pop	{r4, pc}
.L34:
	.align	2
.L33:
	.word	bq25896_regs+6
	.size	bq25896_get_vreg_voltage, .-bq25896_get_vreg_voltage
	.section	.text.bq25896_set_vreg_voltage,"ax",%progbits
	.align	1
	.global	bq25896_set_vreg_voltage
	.syntax unified
	.thumb
	.thumb_func
	.type	bq25896_set_vreg_voltage, %function
bq25896_set_vreg_voltage:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r2, lr}
	movw	r3, #4208
	mov	r2, r1
	cmp	r2, r3
	it	cs
	movcs	r2, r3
	cmp	r2, #3840
	ldr	r1, .L36
	it	cc
	movcc	r2, #3840
	ldrb	r3, [r1, #6]	@ zero_extendqisi2
	sub	r2, r2, #3840
	asrs	r2, r2, #4
	bfi	r3, r2, #2, #6
	movs	r2, #50
	strb	r3, [r1, #6]
	str	r2, [sp]
	uxtb	r3, r3
	movs	r2, #6
	movs	r1, #214
	bl	furi_hal_i2c_write_reg_8
	add	sp, sp, #12
	@ sp needed
	ldr	pc, [sp], #4
.L37:
	.align	2
.L36:
	.word	bq25896_regs
	.size	bq25896_set_vreg_voltage, .-bq25896_set_vreg_voltage
	.section	.text.bq25896_check_otg_fault,"ax",%progbits
	.align	1
	.global	bq25896_check_otg_fault
	.syntax unified
	.thumb
	.thumb_func
	.type	bq25896_check_otg_fault, %function
bq25896_check_otg_fault:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r4, lr}
	ldr	r4, .L39
	movs	r3, #50
	str	r3, [sp]
	movs	r2, #12
	mov	r3, r4
	movs	r1, #214
	bl	furi_hal_i2c_read_reg_8
	ldrb	r0, [r4]	@ zero_extendqisi2
	ubfx	r0, r0, #6, #1
	add	sp, sp, #8
	@ sp needed
	pop	{r4, pc}
.L40:
	.align	2
.L39:
	.word	bq25896_regs+12
	.size	bq25896_check_otg_fault, .-bq25896_check_otg_fault
	.section	.text.bq25896_get_vbus_voltage,"ax",%progbits
	.align	1
	.global	bq25896_get_vbus_voltage
	.syntax unified
	.thumb
	.thumb_func
	.type	bq25896_get_vbus_voltage, %function
bq25896_get_vbus_voltage:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r2, lr}
	movs	r3, #50
	str	r3, [sp]
	movs	r2, #17
	ldr	r3, .L44
	movs	r1, #214
	bl	furi_hal_i2c_read_reg_8
	ldr	r3, .L44+4
	ldrsb	r2, [r3, #17]
	cmp	r2, #0
	itttt	lt
	ldrblt	r0, [r3, #17]	@ zero_extendqisi2
	andlt	r0, r0, #127
	addlt	r0, r0, r0, lsl #2
	addlt	r0, r0, r0, lsl #2
	itte	lt
	lsllt	r0, r0, #2
	addwlt	r0, r0, #2600
	movge	r0, #0
	add	sp, sp, #12
	@ sp needed
	ldr	pc, [sp], #4
.L45:
	.align	2
.L44:
	.word	bq25896_regs+17
	.word	bq25896_regs
	.size	bq25896_get_vbus_voltage, .-bq25896_get_vbus_voltage
	.section	.text.bq25896_get_vsys_voltage,"ax",%progbits
	.align	1
	.global	bq25896_get_vsys_voltage
	.syntax unified
	.thumb
	.thumb_func
	.type	bq25896_get_vsys_voltage, %function
bq25896_get_vsys_voltage:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r4, lr}
	ldr	r4, .L47
	movs	r3, #50
	str	r3, [sp]
	movs	r2, #15
	mov	r3, r4
	movs	r1, #214
	bl	furi_hal_i2c_read_reg_8
	ldrb	r0, [r4]	@ zero_extendqisi2
	and	r0, r0, #127
	add	r0, r0, r0, lsl #2
	lsls	r0, r0, #2
	add	r0, r0, #2304
	add	sp, sp, #8
	@ sp needed
	pop	{r4, pc}
.L48:
	.align	2
.L47:
	.word	bq25896_regs+15
	.size	bq25896_get_vsys_voltage, .-bq25896_get_vsys_voltage
	.section	.text.bq25896_get_vbat_voltage,"ax",%progbits
	.align	1
	.global	bq25896_get_vbat_voltage
	.syntax unified
	.thumb
	.thumb_func
	.type	bq25896_get_vbat_voltage, %function
bq25896_get_vbat_voltage:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r4, lr}
	ldr	r4, .L50
	movs	r3, #50
	str	r3, [sp]
	movs	r2, #14
	mov	r3, r4
	movs	r1, #214
	bl	furi_hal_i2c_read_reg_8
	ldrb	r0, [r4]	@ zero_extendqisi2
	and	r0, r0, #127
	add	r0, r0, r0, lsl #2
	lsls	r0, r0, #2
	add	r0, r0, #2304
	add	sp, sp, #8
	@ sp needed
	pop	{r4, pc}
.L51:
	.align	2
.L50:
	.word	bq25896_regs+14
	.size	bq25896_get_vbat_voltage, .-bq25896_get_vbat_voltage
	.section	.text.bq25896_get_vbat_current,"ax",%progbits
	.align	1
	.global	bq25896_get_vbat_current
	.syntax unified
	.thumb
	.thumb_func
	.type	bq25896_get_vbat_current, %function
bq25896_get_vbat_current:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r4, lr}
	ldr	r4, .L53
	movs	r3, #50
	str	r3, [sp]
	movs	r2, #18
	mov	r3, r4
	movs	r1, #214
	bl	furi_hal_i2c_read_reg_8
	ldrb	r0, [r4]	@ zero_extendqisi2
	and	r0, r0, #127
	add	r0, r0, r0, lsl #2
	add	r0, r0, r0, lsl #2
	lsls	r0, r0, #1
	add	sp, sp, #8
	@ sp needed
	pop	{r4, pc}
.L54:
	.align	2
.L53:
	.word	bq25896_regs+18
	.size	bq25896_get_vbat_current, .-bq25896_get_vbat_current
	.section	.text.bq25896_get_ntc_mpct,"ax",%progbits
	.align	1
	.global	bq25896_get_ntc_mpct
	.syntax unified
	.thumb
	.thumb_func
	.type	bq25896_get_ntc_mpct, %function
bq25896_get_ntc_mpct:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r4, lr}
	ldr	r4, .L56
	movs	r3, #50
	str	r3, [sp]
	movs	r2, #16
	mov	r3, r4
	movs	r1, #214
	bl	furi_hal_i2c_read_reg_8
	ldrb	r3, [r4]	@ zero_extendqisi2
	movw	r2, #21000
	and	r3, r3, #127
	movw	r0, #465
	mla	r0, r0, r3, r2
	add	sp, sp, #8
	@ sp needed
	pop	{r4, pc}
.L57:
	.align	2
.L56:
	.word	bq25896_regs+16
	.size	bq25896_get_ntc_mpct, .-bq25896_get_ntc_mpct
	.section	.bss.bq25896_regs,"aw",%nobits
	.type	bq25896_regs, %object
	.size	bq25896_regs, 21
bq25896_regs:
	.space	21
