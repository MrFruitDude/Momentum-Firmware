@ Main firmware build of targets/f7/furi_hal/furi_hal_light.c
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
	.file	"furi_hal_light.c"
	.text
	.section	.text.furi_hal_light_init,"ax",%progbits
	.align	1
	.global	furi_hal_light_init
	.syntax unified
	.thumb
	.thumb_func
	.type	furi_hal_light_init, %function
furi_hal_light_init:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	ldr	r4, .L2
	mov	r0, r4
	bl	furi_hal_i2c_acquire
	mov	r0, r4
	bl	lp5562_reset
	mov	r0, r4
	movs	r2, #50
	movs	r1, #1
	bl	lp5562_set_channel_current
	mov	r0, r4
	movs	r2, #50
	movs	r1, #2
	bl	lp5562_set_channel_current
	mov	r0, r4
	movs	r2, #50
	movs	r1, #4
	bl	lp5562_set_channel_current
	mov	r0, r4
	movs	r2, #150
	movs	r1, #8
	bl	lp5562_set_channel_current
	mov	r0, r4
	movs	r2, #0
	movs	r1, #1
	bl	lp5562_set_channel_value
	mov	r0, r4
	movs	r2, #0
	movs	r1, #2
	bl	lp5562_set_channel_value
	mov	r0, r4
	movs	r2, #0
	movs	r1, #4
	bl	lp5562_set_channel_value
	movs	r2, #0
	movs	r1, #8
	mov	r0, r4
	bl	lp5562_set_channel_value
	mov	r0, r4
	bl	lp5562_enable
	mov	r0, r4
	bl	lp5562_configure
	mov	r0, r4
	pop	{r4, lr}
	b	furi_hal_i2c_release
.L3:
	.align	2
.L2:
	.word	furi_hal_i2c_handle_power
	.size	furi_hal_light_init, .-furi_hal_light_init
	.section	.text.furi_hal_light_set,"ax",%progbits
	.align	1
	.global	furi_hal_light_set
	.syntax unified
	.thumb
	.thumb_func
	.type	furi_hal_light_set, %function
furi_hal_light_set:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r2, r4, r5, lr}
	mov	r5, r0
	ldr	r0, .L22
	mov	r4, r1
	bl	furi_hal_i2c_acquire
	lsls	r0, r5, #31
	bpl	.L5
	ldr	r0, .L22
	mov	r2, r4
	movs	r1, #1
	bl	lp5562_set_channel_value
.L5:
	lsls	r1, r5, #30
	bpl	.L6
	ldr	r0, .L22
	mov	r2, r4
	movs	r1, #2
	bl	lp5562_set_channel_value
.L6:
	lsls	r2, r5, #29
	bpl	.L7
	ldr	r0, .L22
	mov	r2, r4
	movs	r1, #4
	bl	lp5562_set_channel_value
.L7:
	lsls	r3, r5, #28
	bpl	.L8
	ldr	r3, .L22+4
	ldrb	r3, [r3, #70]	@ zero_extendqisi2
	cbz	r3, .L9
	movs	r1, #0
	mov	r0, r4
	bl	rgb_backlight_update
.L8:
	ldr	r0, .L22
	add	sp, sp, #12
	@ sp needed
	pop	{r4, r5, lr}
	b	furi_hal_i2c_release
.L9:
	movs	r1, #8
	ldr	r0, .L22
	bl	lp5562_get_channel_value
	movs	r2, #100
	strd	r4, r2, [sp]
	mov	r3, r0
	movs	r2, #8
	ldr	r0, .L22
	movs	r1, #1
	bl	lp5562_execute_ramp
	b	.L8
.L23:
	.align	2
.L22:
	.word	furi_hal_i2c_handle_power
	.word	momentum_settings
	.size	furi_hal_light_set, .-furi_hal_light_set
	.section	.text.furi_hal_light_blink_start,"ax",%progbits
	.align	1
	.global	furi_hal_light_blink_start
	.syntax unified
	.thumb
	.thumb_func
	.type	furi_hal_light_blink_start, %function
furi_hal_light_blink_start:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r2, r4, r5, r6, r7, lr}
	mov	r4, r0
	ldr	r0, .L33
	mov	r6, r3
	mov	r7, r1
	mov	r5, r2
	bl	furi_hal_i2c_acquire
	movs	r1, #7
	ldr	r0, .L33
	movs	r2, #0
	bl	lp5562_set_channel_src
	and	r2, r4, #1
	lsls	r1, r4, #30
	it	mi
	orrmi	r2, r2, #2
	lsls	r3, r4, #29
	strd	r6, r7, [sp]
	ldr	r0, .L33
	it	mi
	orrmi	r2, r2, #4
	mov	r3, r5
	movs	r1, #2
	bl	lp5562_execute_blink
	ldr	r0, .L33
	add	sp, sp, #12
	@ sp needed
	pop	{r4, r5, r6, r7, lr}
	b	furi_hal_i2c_release
.L34:
	.align	2
.L33:
	.word	furi_hal_i2c_handle_power
	.size	furi_hal_light_blink_start, .-furi_hal_light_blink_start
	.section	.text.furi_hal_light_blink_stop,"ax",%progbits
	.align	1
	.global	furi_hal_light_blink_stop
	.syntax unified
	.thumb
	.thumb_func
	.type	furi_hal_light_blink_stop, %function
furi_hal_light_blink_stop:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	ldr	r4, .L36
	mov	r0, r4
	bl	furi_hal_i2c_acquire
	mov	r0, r4
	movs	r2, #0
	movs	r1, #7
	bl	lp5562_set_channel_src
	mov	r0, r4
	movs	r1, #2
	bl	lp5562_stop_program
	mov	r0, r4
	pop	{r4, lr}
	b	furi_hal_i2c_release
.L37:
	.align	2
.L36:
	.word	furi_hal_i2c_handle_power
	.size	furi_hal_light_blink_stop, .-furi_hal_light_blink_stop
	.section	.text.furi_hal_light_blink_set_color,"ax",%progbits
	.align	1
	.global	furi_hal_light_blink_set_color
	.syntax unified
	.thumb
	.thumb_func
	.type	furi_hal_light_blink_set_color, %function
furi_hal_light_blink_set_color:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	mov	r4, r0
	ldr	r0, .L47
	bl	furi_hal_i2c_acquire
	movs	r2, #0
	ldr	r0, .L47
	movs	r1, #7
	bl	lp5562_set_channel_src
	and	r1, r4, #1
	lsls	r2, r4, #30
	it	mi
	orrmi	r1, r1, #2
	lsls	r3, r4, #29
	ldr	r0, .L47
	it	mi
	orrmi	r1, r1, #4
	movs	r2, #2
	bl	lp5562_set_channel_src
	pop	{r4, lr}
	ldr	r0, .L47
	b	furi_hal_i2c_release
.L48:
	.align	2
.L47:
	.word	furi_hal_i2c_handle_power
	.size	furi_hal_light_blink_set_color, .-furi_hal_light_blink_set_color
	.section	.text.furi_hal_light_sequence,"ax",%progbits
	.align	1
	.global	furi_hal_light_sequence
	.syntax unified
	.thumb
	.thumb_func
	.type	furi_hal_light_sequence, %function
furi_hal_light_sequence:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	mov	r4, r0
.L64:
	ldrb	r3, [r4]	@ zero_extendqisi2
	cmp	r3, #87
	beq	.L50
	bhi	.L51
	cmp	r3, #66
	beq	.L52
	bhi	.L53
	cmp	r3, #45
	beq	.L54
	cmp	r3, #46
	beq	.L55
.L56:
	ldrb	r3, [r4, #1]!	@ zero_extendqisi2
	cmp	r3, #0
	bne	.L64
	pop	{r4, pc}
.L53:
	cmp	r3, #71
	beq	.L57
	cmp	r3, #82
	bne	.L56
	movs	r1, #255
.L66:
	movs	r0, #1
.L68:
	bl	furi_hal_light_set
	b	.L56
.L51:
	cmp	r3, #114
	beq	.L59
	bhi	.L60
	cmp	r3, #98
	beq	.L61
	cmp	r3, #103
	bne	.L56
	movs	r1, #0
	b	.L69
.L60:
	cmp	r3, #119
	bne	.L56
	movs	r1, #0
	b	.L70
.L59:
	movs	r1, #0
	b	.L66
.L57:
	movs	r1, #255
.L69:
	movs	r0, #2
	b	.L68
.L52:
	movs	r1, #255
.L71:
	movs	r0, #4
	b	.L68
.L61:
	movs	r1, #0
	b	.L71
.L50:
	movs	r1, #255
.L70:
	movs	r0, #8
	b	.L68
.L55:
	movs	r0, #250
.L67:
	bl	furi_delay_ms
	b	.L56
.L54:
	mov	r0, #500
	b	.L67
	.size	furi_hal_light_sequence, .-furi_hal_light_sequence
