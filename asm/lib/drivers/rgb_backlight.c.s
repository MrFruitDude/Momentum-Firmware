@ Main firmware build of lib/drivers/rgb_backlight.c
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
	.file	"rgb_backlight.c"
	.text
	.section	.text.rainbow_timer,"ax",%progbits
	.align	1
	.global	rainbow_timer
	.syntax unified
	.thumb
	.thumb_func
	.type	rainbow_timer, %function
rainbow_timer:
	@ args = 0, pretend = 0, frame = 8
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r4, r5, r6, lr}
	ldr	r6, .L37
	ldrb	r3, [r6]	@ zero_extendqisi2
	cbz	r3, .L1
	ldr	r0, [r6, #4]
	mov	r1, #-1
	bl	furi_mutex_acquire
	mov	r4, r0
	cbz	r0, .L3
.L34:
	mov	ip, #2
	.syntax unified
	sukima20:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L3:
	ldrb	r3, [r6, #8]	@ zero_extendqisi2
	cbz	r3, .L36
	ldr	r5, .L37+4
	ldrb	r3, [r5, #9]	@ zero_extendqisi2
	cbz	r3, .L36
	ldrb	r3, [r6, #9]	@ zero_extendqisi2
	cbnz	r3, .L5
.L36:
	ldr	r0, [r6, #4]
	bl	furi_mutex_release
	cmp	r0, #0
	bne	.L34
.L1:
	add	sp, sp, #8
	@ sp needed
	pop	{r4, r5, r6, pc}
.L5:
	ldrb	r3, [r6, #16]	@ zero_extendqisi2
	ldrb	r2, [r5, #10]	@ zero_extendqisi2
	mov	r0, r6
	add	r3, r3, r2
	strb	r3, [r0, #16]!
	mov	r1, sp
	bl	hsv2rgb
	ldrb	r3, [r5, #9]	@ zero_extendqisi2
	cmp	r3, #1
	beq	.L6
	cmp	r3, #2
	beq	.L7
.L8:
	bl	SK6805_update
	b	.L36
.L6:
	ldr	r3, [r6, #16]
	strh	r3, [sp, #4]	@ movhi
	lsrs	r3, r3, #16
	strb	r3, [sp, #6]
.L9:
	bl	SK6805_get_led_count
	uxtb	r5, r4
	cmp	r0, r5
	bls	.L8
	cbz	r5, .L10
	ldrb	r2, [sp, #4]	@ zero_extendqisi2
	add	r3, r5, r5, lsl #2
	add	r3, r3, r3, lsl #2
	add	r3, r2, r3, lsl #1
	mov	r1, sp
	add	r0, sp, #4
	strb	r3, [sp, #4]
	bl	hsv2rgb
.L10:
	ldrb	r3, [sp, #2]	@ zero_extendqisi2
	ldrb	r2, [sp, #1]	@ zero_extendqisi2
	ldrb	r1, [sp]	@ zero_extendqisi2
	mov	r0, r5
	bl	SK6805_set_led_color
	adds	r4, r4, #1
	b	.L9
.L12:
	ldrb	r3, [sp, #2]	@ zero_extendqisi2
	ldrb	r2, [sp, #1]	@ zero_extendqisi2
	ldrb	r1, [sp]	@ zero_extendqisi2
	mov	r0, r5
	bl	SK6805_set_led_color
	adds	r4, r4, #1
.L7:
	bl	SK6805_get_led_count
	uxtb	r5, r4
	cmp	r0, r5
	bhi	.L12
	b	.L8
.L38:
	.align	2
.L37:
	.word	rgb_state
	.word	rgb_settings
	.size	rainbow_timer, .-rainbow_timer
	.section	.rodata.rgb_backlight_save_settings.str1.1,"aMS",%progbits,1
.LC0:
	.ascii	"/int/.rgb_backlight.settings\000"
	.section	.text.rgb_backlight_save_settings,"ax",%progbits
	.align	1
	.global	rgb_backlight_save_settings
	.syntax unified
	.thumb
	.thumb_func
	.type	rgb_backlight_save_settings, %function
rgb_backlight_save_settings:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r4, lr}
	ldr	r4, .L49
	ldrb	r3, [r4]	@ zero_extendqisi2
	cbz	r3, .L39
	ldr	r0, [r4, #4]
	mov	r1, #-1
	bl	furi_mutex_acquire
	cbz	r0, .L41
.L48:
	mov	ip, #2
	.syntax unified
	sukima163:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L41:
	movs	r3, #6
	str	r3, [sp]
	ldr	r1, .L49+4
	ldr	r0, .L49+8
	movs	r3, #21
	movs	r2, #20
	bl	saved_struct_save
	ldr	r0, [r4, #4]
	bl	furi_mutex_release
	cmp	r0, #0
	bne	.L48
.L39:
	add	sp, sp, #8
	@ sp needed
	pop	{r4, pc}
.L50:
	.align	2
.L49:
	.word	rgb_state
	.word	rgb_settings
	.word	.LC0
	.size	rgb_backlight_save_settings, .-rgb_backlight_save_settings
	.section	.text.rgb_backlight_get_color,"ax",%progbits
	.align	1
	.global	rgb_backlight_get_color
	.syntax unified
	.thumb
	.thumb_func
	.type	rgb_backlight_get_color, %function
rgb_backlight_get_color:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	cmp	r0, #2
	push	{r4, r5, r6, lr}
	mov	r4, r0
	mov	r5, r1
	bhi	.L51
	ldr	r6, .L61
	ldrb	r3, [r6]	@ zero_extendqisi2
	cbz	r3, .L51
	ldr	r0, [r6, #4]
	mov	r1, #-1
	bl	furi_mutex_acquire
	cbz	r0, .L53
.L60:
	mov	ip, #2
	.syntax unified
	sukima221:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L53:
	ldr	r3, .L61+4
	add	r4, r4, r4, lsl #1
	adds	r2, r4, r3
	ldrh	r3, [r3, r4]	@ unaligned
	strh	r3, [r5]	@ unaligned
	ldrb	r3, [r2, #2]	@ zero_extendqisi2
	strb	r3, [r5, #2]
	ldr	r0, [r6, #4]
	bl	furi_mutex_release
	cmp	r0, #0
	bne	.L60
.L51:
	pop	{r4, r5, r6, pc}
.L62:
	.align	2
.L61:
	.word	rgb_state
	.word	rgb_settings
	.size	rgb_backlight_get_color, .-rgb_backlight_get_color
	.section	.text.rgb_backlight_get_rainbow_mode,"ax",%progbits
	.align	1
	.global	rgb_backlight_get_rainbow_mode
	.syntax unified
	.thumb
	.thumb_func
	.type	rgb_backlight_get_rainbow_mode, %function
rgb_backlight_get_rainbow_mode:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, lr}
	ldr	r5, .L71
	ldrb	r4, [r5]	@ zero_extendqisi2
	cbz	r4, .L64
	ldr	r0, [r5, #4]
	mov	r1, #-1
	bl	furi_mutex_acquire
	cbz	r0, .L65
.L70:
	mov	ip, #2
	.syntax unified
	sukima272:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L65:
	ldr	r3, .L71+4
	ldr	r0, [r5, #4]
	ldrb	r4, [r3, #9]	@ zero_extendqisi2
	bl	furi_mutex_release
	cmp	r0, #0
	bne	.L70
.L64:
	mov	r0, r4
	pop	{r3, r4, r5, pc}
.L72:
	.align	2
.L71:
	.word	rgb_state
	.word	rgb_settings
	.size	rgb_backlight_get_rainbow_mode, .-rgb_backlight_get_rainbow_mode
	.section	.text.rgb_backlight_set_rainbow_speed,"ax",%progbits
	.align	1
	.global	rgb_backlight_set_rainbow_speed
	.syntax unified
	.thumb
	.thumb_func
	.type	rgb_backlight_set_rainbow_speed, %function
rgb_backlight_set_rainbow_speed:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, lr}
	ldr	r4, .L83
	ldrb	r3, [r4]	@ zero_extendqisi2
	mov	r5, r0
	cbz	r3, .L73
	ldr	r0, [r4, #4]
	mov	r1, #-1
	bl	furi_mutex_acquire
	cbz	r0, .L75
.L82:
	mov	ip, #2
	.syntax unified
	sukima319:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L75:
	ldr	r3, .L83+4
	ldr	r0, [r4, #4]
	strb	r5, [r3, #10]
	bl	furi_mutex_release
	cmp	r0, #0
	bne	.L82
.L73:
	pop	{r3, r4, r5, pc}
.L84:
	.align	2
.L83:
	.word	rgb_state
	.word	rgb_settings
	.size	rgb_backlight_set_rainbow_speed, .-rgb_backlight_set_rainbow_speed
	.section	.text.rgb_backlight_get_rainbow_speed,"ax",%progbits
	.align	1
	.global	rgb_backlight_get_rainbow_speed
	.syntax unified
	.thumb
	.thumb_func
	.type	rgb_backlight_get_rainbow_speed, %function
rgb_backlight_get_rainbow_speed:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, lr}
	ldr	r5, .L93
	ldrb	r4, [r5]	@ zero_extendqisi2
	cbz	r4, .L86
	ldr	r0, [r5, #4]
	mov	r1, #-1
	bl	furi_mutex_acquire
	cbz	r0, .L87
.L92:
	mov	ip, #2
	.syntax unified
	sukima363:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L87:
	ldr	r3, .L93+4
	ldr	r0, [r5, #4]
	ldrb	r4, [r3, #10]	@ zero_extendqisi2
	bl	furi_mutex_release
	cmp	r0, #0
	bne	.L92
.L86:
	mov	r0, r4
	pop	{r3, r4, r5, pc}
.L94:
	.align	2
.L93:
	.word	rgb_state
	.word	rgb_settings
	.size	rgb_backlight_get_rainbow_speed, .-rgb_backlight_get_rainbow_speed
	.section	.text.rgb_backlight_get_rainbow_interval,"ax",%progbits
	.align	1
	.global	rgb_backlight_get_rainbow_interval
	.syntax unified
	.thumb
	.thumb_func
	.type	rgb_backlight_get_rainbow_interval, %function
rgb_backlight_get_rainbow_interval:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, lr}
	ldr	r5, .L103
	ldrb	r4, [r5]	@ zero_extendqisi2
	cbz	r4, .L95
	ldr	r0, [r5, #4]
	mov	r1, #-1
	bl	furi_mutex_acquire
	cbz	r0, .L97
.L102:
	mov	ip, #2
	.syntax unified
	sukima409:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L97:
	ldr	r3, .L103+4
	ldr	r0, [r5, #4]
	ldr	r4, [r3, #12]
	bl	furi_mutex_release
	cmp	r0, #0
	bne	.L102
.L95:
	mov	r0, r4
	pop	{r3, r4, r5, pc}
.L104:
	.align	2
.L103:
	.word	rgb_state
	.word	rgb_settings
	.size	rgb_backlight_get_rainbow_interval, .-rgb_backlight_get_rainbow_interval
	.section	.text.rgb_backlight_get_rainbow_saturation,"ax",%progbits
	.align	1
	.global	rgb_backlight_get_rainbow_saturation
	.syntax unified
	.thumb
	.thumb_func
	.type	rgb_backlight_get_rainbow_saturation, %function
rgb_backlight_get_rainbow_saturation:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, lr}
	ldr	r5, .L113
	ldrb	r4, [r5]	@ zero_extendqisi2
	cbz	r4, .L106
	ldr	r0, [r5, #4]
	mov	r1, #-1
	bl	furi_mutex_acquire
	cbz	r0, .L107
.L112:
	mov	ip, #2
	.syntax unified
	sukima455:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L107:
	ldr	r3, .L113+4
	ldr	r0, [r5, #4]
	ldrb	r4, [r3, #16]	@ zero_extendqisi2
	bl	furi_mutex_release
	cmp	r0, #0
	bne	.L112
.L106:
	mov	r0, r4
	pop	{r3, r4, r5, pc}
.L114:
	.align	2
.L113:
	.word	rgb_state
	.word	rgb_settings
	.size	rgb_backlight_get_rainbow_saturation, .-rgb_backlight_get_rainbow_saturation
	.section	.text.rgb_backlight_update,"ax",%progbits
	.align	1
	.global	rgb_backlight_update
	.syntax unified
	.thumb
	.thumb_func
	.type	rgb_backlight_update, %function
rgb_backlight_update:
	@ args = 0, pretend = 0, frame = 16
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, r8, lr}
	ldr	r4, .L152
	vpush.64	{d8}
	ldrb	r3, [r4]	@ zero_extendqisi2
	sub	sp, sp, #16
	mov	r6, r0
	mov	r5, r1
	cbz	r3, .L115
	ldr	r0, [r4, #4]
	mov	r1, #-1
	bl	furi_mutex_acquire
	cbz	r0, .L117
.L148:
	mov	ip, #2
	.syntax unified
	sukima505:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L117:
	ldrb	r3, [r4, #8]	@ zero_extendqisi2
	cbz	r3, .L150
	ldrb	r3, [r4, #9]	@ zero_extendqisi2
	cmp	r6, r3
	bne	.L119
	cbnz	r5, .L119
.L150:
	ldr	r0, [r4, #4]
	bl	furi_mutex_release
	cmp	r0, #0
	bne	.L148
.L115:
	add	sp, sp, #16
	@ sp needed
	vldm	sp!, {d8}
	pop	{r4, r5, r6, r7, r8, pc}
.L119:
	ldr	r7, .L152+4
	ldrb	r5, [r7, #9]	@ zero_extendqisi2
	cbz	r5, .L120
	subs	r5, r5, #1
	cmp	r5, #1
	bhi	.L150
	cmp	r6, #0
	bne	.L126
	ldr	r0, [r4, #12]
	bl	furi_timer_stop
	mov	r5, r6
.L127:
	bl	SK6805_get_led_count
	uxtb	r7, r5
	cmp	r0, r7
	bhi	.L128
.L129:
	strb	r6, [r4, #18]
	b	.L125
.L120:
	vmov	s15, r6	@ int
	vcvt.f32.s32	s14, s15
	vldr.32	s15, .L152+8
	vdiv.f32	s16, s14, s15
.L123:
	bl	SK6805_get_led_count
	uxtb	r8, r5
	cmp	r0, r8
	bhi	.L124
.L125:
	strb	r6, [r4, #9]
	bl	SK6805_update
	b	.L150
.L124:
	add	r3, r8, r8, lsl #1
	adds	r2, r7, r3
	ldrb	r3, [r7, r3]	@ zero_extendqisi2
	ldrb	r1, [r2, #2]	@ zero_extendqisi2
	ldrb	r2, [r2, #1]	@ zero_extendqisi2
	vmov	s15, r1	@ int
	vcvt.f32.s32	s15, s15
	mov	r0, r8
	vmul.f32	s15, s15, s16
	adds	r5, r5, #1
	vcvt.u32.f32	s15, s15
	vstr.32	s15, [sp, #4]	@ int
	vmov	s15, r2	@ int
	vcvt.f32.s32	s15, s15
	vmul.f32	s15, s15, s16
	vcvt.u32.f32	s15, s15
	vstr.32	s15, [sp, #8]	@ int
	vmov	s15, r3	@ int
	vcvt.f32.s32	s15, s15
	ldrb	r3, [sp, #4]	@ zero_extendqisi2
	ldrb	r2, [sp, #8]	@ zero_extendqisi2
	vmul.f32	s15, s15, s16
	vcvt.u32.f32	s15, s15
	vstr.32	s15, [sp, #12]	@ int
	ldrb	r1, [sp, #12]	@ zero_extendqisi2
	bl	SK6805_set_led_color
	b	.L123
.L128:
	movs	r3, #0
	mov	r2, r3
	mov	r1, r3
	mov	r0, r7
	bl	SK6805_set_led_color
	adds	r5, r5, #1
	b	.L127
.L126:
	cmp	r3, #0
	bne	.L129
	ldr	r1, [r7, #12]
	ldr	r0, [r4, #12]
	bl	furi_timer_start
	b	.L129
.L153:
	.align	2
.L152:
	.word	rgb_state
	.word	rgb_settings
	.word	1132396544
	.size	rgb_backlight_update, .-rgb_backlight_update
	.section	.text.rgb_backlight_reconfigure,"ax",%progbits
	.align	1
	.global	rgb_backlight_reconfigure
	.syntax unified
	.thumb
	.thumb_func
	.type	rgb_backlight_reconfigure, %function
rgb_backlight_reconfigure:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, lr}
	ldr	r4, .L177
	ldrb	r3, [r4]	@ zero_extendqisi2
	mov	r5, r0
	cbz	r3, .L154
	ldr	r0, [r4, #4]
	mov	r1, #-1
	bl	furi_mutex_acquire
	cbz	r0, .L156
.L176:
	mov	ip, #2
	.syntax unified
	sukima668:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L156:
	ldr	r0, [r4, #12]
	ldr	r6, .L177+4
	strb	r5, [r4, #8]
	cbz	r5, .L157
	ldrb	r3, [r6, #9]	@ zero_extendqisi2
	cbz	r3, .L157
	cbnz	r0, .L158
	mov	r2, r0
	movs	r1, #1
	ldr	r0, .L177+8
	bl	furi_timer_alloc
	str	r0, [r4, #12]
.L159:
	ldr	r1, [r6, #12]
	ldr	r0, [r4, #12]
	bl	furi_timer_start
.L160:
	ldr	r3, [r6, #16]
	ldrb	r0, [r4, #9]	@ zero_extendqisi2
	strb	r3, [r4, #17]
	movs	r1, #1
	bl	rgb_backlight_update
	ldr	r0, [r4, #4]
	bl	furi_mutex_release
	cmp	r0, #0
	bne	.L176
.L154:
	pop	{r4, r5, r6, pc}
.L158:
	bl	furi_timer_stop
	b	.L159
.L157:
	cmp	r0, #0
	beq	.L160
	bl	furi_timer_stop
	ldr	r0, [r4, #12]
	bl	furi_timer_free
	movs	r3, #0
	str	r3, [r4, #12]
	b	.L160
.L178:
	.align	2
.L177:
	.word	rgb_state
	.word	rgb_settings
	.word	rainbow_timer
	.size	rgb_backlight_reconfigure, .-rgb_backlight_reconfigure
	.section	.text.rgb_backlight_load_settings,"ax",%progbits
	.align	1
	.global	rgb_backlight_load_settings
	.syntax unified
	.thumb
	.thumb_func
	.type	rgb_backlight_load_settings, %function
rgb_backlight_load_settings:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r4, lr}
	ldr	r4, .L184
	movs	r3, #0
	strb	r3, [r4]
	ldr	r3, [r4, #4]
	strb	r0, [r4, #8]
	cbnz	r3, .L180
	movs	r0, #1
	bl	furi_mutex_alloc
	str	r0, [r4, #4]
.L180:
	bl	furi_hal_is_normal_boot
	cbnz	r0, .L181
	movs	r3, #1
	strb	r3, [r4]
	add	sp, sp, #8
	@ sp needed
	pop	{r4, pc}
.L181:
	movs	r3, #6
	str	r3, [sp]
	ldr	r1, .L184+4
	ldr	r0, .L184+8
	movs	r3, #21
	movs	r2, #20
	bl	saved_struct_load
	ldrb	r0, [r4, #8]	@ zero_extendqisi2
	movs	r3, #1
	strb	r3, [r4]
	add	sp, sp, #8
	@ sp needed
	pop	{r4, lr}
	b	rgb_backlight_reconfigure
.L185:
	.align	2
.L184:
	.word	rgb_state
	.word	rgb_settings
	.word	.LC0
	.size	rgb_backlight_load_settings, .-rgb_backlight_load_settings
	.section	.text.rgb_backlight_set_color,"ax",%progbits
	.align	1
	.global	rgb_backlight_set_color
	.syntax unified
	.thumb
	.thumb_func
	.type	rgb_backlight_set_color, %function
rgb_backlight_set_color:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	cmp	r0, #2
	push	{r4, r5, r6, lr}
	mov	r4, r0
	mov	r6, r1
	bhi	.L186
	ldr	r5, .L196
	ldrb	r3, [r5]	@ zero_extendqisi2
	cbz	r3, .L186
	ldr	r0, [r5, #4]
	mov	r1, #-1
	bl	furi_mutex_acquire
	cbz	r0, .L188
.L195:
	mov	ip, #2
	.syntax unified
	sukima827:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L188:
	ldr	r3, .L196+4
	ldrh	r1, [r6]	@ unaligned
	ldrb	r0, [r5, #8]	@ zero_extendqisi2
	add	r4, r4, r4, lsl #1
	adds	r2, r4, r3
	strh	r1, [r3, r4]	@ unaligned
	ldrb	r3, [r6, #2]	@ zero_extendqisi2
	strb	r3, [r2, #2]
	bl	rgb_backlight_reconfigure
	ldr	r0, [r5, #4]
	bl	furi_mutex_release
	cmp	r0, #0
	bne	.L195
.L186:
	pop	{r4, r5, r6, pc}
.L197:
	.align	2
.L196:
	.word	rgb_state
	.word	rgb_settings
	.size	rgb_backlight_set_color, .-rgb_backlight_set_color
	.section	.text.rgb_backlight_set_rainbow_mode,"ax",%progbits
	.align	1
	.global	rgb_backlight_set_rainbow_mode
	.syntax unified
	.thumb
	.thumb_func
	.type	rgb_backlight_set_rainbow_mode, %function
rgb_backlight_set_rainbow_mode:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	cmp	r0, #2
	push	{r3, r4, r5, lr}
	mov	r5, r0
	bhi	.L198
	ldr	r4, .L208
	ldrb	r3, [r4]	@ zero_extendqisi2
	cbz	r3, .L198
	ldr	r0, [r4, #4]
	mov	r1, #-1
	bl	furi_mutex_acquire
	cbz	r0, .L200
.L207:
	mov	ip, #2
	.syntax unified
	sukima885:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L200:
	ldr	r3, .L208+4
	ldrb	r0, [r4, #8]	@ zero_extendqisi2
	strb	r5, [r3, #9]
	bl	rgb_backlight_reconfigure
	ldr	r0, [r4, #4]
	bl	furi_mutex_release
	cmp	r0, #0
	bne	.L207
.L198:
	pop	{r3, r4, r5, pc}
.L209:
	.align	2
.L208:
	.word	rgb_state
	.word	rgb_settings
	.size	rgb_backlight_set_rainbow_mode, .-rgb_backlight_set_rainbow_mode
	.section	.text.rgb_backlight_set_rainbow_interval,"ax",%progbits
	.align	1
	.global	rgb_backlight_set_rainbow_interval
	.syntax unified
	.thumb
	.thumb_func
	.type	rgb_backlight_set_rainbow_interval, %function
rgb_backlight_set_rainbow_interval:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	cmp	r0, #99
	push	{r3, r4, r5, lr}
	mov	r5, r0
	bls	.L210
	ldr	r4, .L220
	ldrb	r3, [r4]	@ zero_extendqisi2
	cbz	r3, .L210
	ldr	r0, [r4, #4]
	mov	r1, #-1
	bl	furi_mutex_acquire
	cbz	r0, .L212
.L219:
	mov	ip, #2
	.syntax unified
	sukima936:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L212:
	ldr	r3, .L220+4
	ldrb	r0, [r4, #8]	@ zero_extendqisi2
	str	r5, [r3, #12]
	bl	rgb_backlight_reconfigure
	ldr	r0, [r4, #4]
	bl	furi_mutex_release
	cmp	r0, #0
	bne	.L219
.L210:
	pop	{r3, r4, r5, pc}
.L221:
	.align	2
.L220:
	.word	rgb_state
	.word	rgb_settings
	.size	rgb_backlight_set_rainbow_interval, .-rgb_backlight_set_rainbow_interval
	.section	.text.rgb_backlight_set_rainbow_saturation,"ax",%progbits
	.align	1
	.global	rgb_backlight_set_rainbow_saturation
	.syntax unified
	.thumb
	.thumb_func
	.type	rgb_backlight_set_rainbow_saturation, %function
rgb_backlight_set_rainbow_saturation:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, lr}
	ldr	r4, .L232
	ldrb	r3, [r4]	@ zero_extendqisi2
	mov	r5, r0
	cbz	r3, .L222
	ldr	r0, [r4, #4]
	mov	r1, #-1
	bl	furi_mutex_acquire
	cbz	r0, .L224
.L231:
	mov	ip, #2
	.syntax unified
	sukima984:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L224:
	ldr	r3, .L232+4
	ldrb	r0, [r4, #8]	@ zero_extendqisi2
	str	r5, [r3, #16]
	bl	rgb_backlight_reconfigure
	ldr	r0, [r4, #4]
	bl	furi_mutex_release
	cmp	r0, #0
	bne	.L231
.L222:
	pop	{r3, r4, r5, pc}
.L233:
	.align	2
.L232:
	.word	rgb_state
	.word	rgb_settings
	.size	rgb_backlight_set_rainbow_saturation, .-rgb_backlight_set_rainbow_saturation
	.section	.data.rgb_state,"aw"
	.align	2
	.type	rgb_state, %object
	.size	rgb_state, 20
rgb_state:
	.byte	0
	.space	3
	.word	0
	.byte	0
	.byte	0
	.space	2
	.word	0
	.byte	0
	.byte	-1
	.byte	-1
	.space	1
	.section	.data.rgb_settings,"aw"
	.align	2
	.type	rgb_settings, %object
	.size	rgb_settings, 20
rgb_settings:
	.byte	-1
	.byte	69
	.byte	0
	.byte	-1
	.byte	69
	.byte	0
	.byte	-1
	.byte	69
	.byte	0
	.byte	0
	.byte	5
	.space	1
	.word	250
	.word	255
