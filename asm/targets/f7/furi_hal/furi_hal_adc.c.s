@ Main firmware build of targets/f7/furi_hal/furi_hal_adc.c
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
	.file	"furi_hal_adc.c"
	.text
	.section	.text.furi_hal_adc_init,"ax",%progbits
	.align	1
	.global	furi_hal_adc_init
	.syntax unified
	.thumb
	.thumb_func
	.type	furi_hal_adc_init, %function
furi_hal_adc_init:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	movs	r0, #12
	bl	malloc
	ldr	r3, .L2
	str	r0, [r3]
	ldr	r3, .L2+4
	str	r3, [r0]
	mov	r4, r0
	movs	r0, #0
	bl	furi_mutex_alloc
	str	r0, [r4, #4]
	pop	{r4, pc}
.L3:
	.align	2
.L2:
	.word	furi_hal_adc_handle
	.word	1342439424
	.size	furi_hal_adc_init, .-furi_hal_adc_init
	.section	.text.furi_hal_adc_acquire,"ax",%progbits
	.align	1
	.global	furi_hal_adc_acquire
	.syntax unified
	.thumb
	.thumb_func
	.type	furi_hal_adc_acquire, %function
furi_hal_adc_acquire:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	ldr	r4, .L6
	ldr	r3, [r4]
	mov	r1, #-1
	ldr	r0, [r3, #4]
	bl	furi_mutex_acquire
	cbz	r0, .L5
	mov	ip, #2
	.syntax unified
	sukima43:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L5:
	bl	furi_hal_power_insomnia_enter
	movs	r0, #13
	bl	furi_hal_bus_enable
	ldr	r0, [r4]
	pop	{r4, pc}
.L7:
	.align	2
.L6:
	.word	furi_hal_adc_handle
	.size	furi_hal_adc_acquire, .-furi_hal_adc_acquire
	.section	.text.furi_hal_adc_release,"ax",%progbits
	.align	1
	.global	furi_hal_adc_release
	.syntax unified
	.thumb
	.thumb_func
	.type	furi_hal_adc_release, %function
furi_hal_adc_release:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, lr}
	cbnz	r0, .L9
.L15:
	mov	ip, #2
	.syntax unified
	sukima75:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L9:
	movs	r0, #13
	bl	furi_hal_bus_is_enabled
	cbz	r0, .L10
	movs	r0, #13
	bl	furi_hal_bus_disable
.L10:
	ldr	r3, .L16
	ldr	r2, [r3, #48]
	bic	r2, r2, #1
	str	r2, [r3, #48]
	ldr	r2, [r3, #48]
	orr	r2, r2, #2
	str	r2, [r3, #48]
	bl	furi_hal_power_insomnia_exit
	ldr	r3, .L16+4
	ldr	r3, [r3]
	ldr	r0, [r3, #4]
	bl	furi_mutex_release
	cmp	r0, #0
	bne	.L15
	pop	{r3, pc}
.L17:
	.align	2
.L16:
	.word	1073807360
	.word	furi_hal_adc_handle
	.size	furi_hal_adc_release, .-furi_hal_adc_release
	.section	.rodata.furi_hal_adc_configure_ex.str1.1,"aMS",%progbits,1
.LC0:
	.ascii	"VREF fail\000"
	.section	.text.furi_hal_adc_configure_ex,"ax",%progbits
	.align	1
	.global	furi_hal_adc_configure_ex
	.syntax unified
	.thumb
	.thumb_func
	.type	furi_hal_adc_configure_ex, %function
furi_hal_adc_configure_ex:
	@ args = 4, pretend = 0, frame = 48
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, r8, r9, r10, fp, lr}
	sub	sp, sp, #52
	mov	r6, r1
	ldrb	r8, [sp, #88]	@ zero_extendqisi2
	mov	r5, r2
	mov	r7, r3
	mov	r4, r0
	cbnz	r0, .L19
.L54:
	mov	ip, #2
	b	.L55
.L19:
	cmp	r1, #1
	bhi	.L54
	cmp	r2, #2
	bhi	.L54
	cmp	r3, #8
	bhi	.L54
	cmp	r8, #7
	bhi	.L54
	movs	r0, #13
	bl	furi_hal_bus_is_enabled
	cbz	r0, .L24
	movs	r0, #13
	bl	furi_hal_bus_disable
.L24:
	ldr	r3, .L56
	ldr	r1, .L56+4
	ldr	r2, [r3, #48]
	cmp	r6, #1
	beq	.L25
	bic	r2, r2, #4
	str	r2, [r3, #48]
	ldrb	r3, [r1, #240]	@ zero_extendqisi2
	mov	r2, #2048
	and	r3, r3, #63
.L26:
	ldr	r9, .L56
	str	r2, [r4, #8]
	str	r3, [r9, #52]
	ldr	r3, [r9, #48]
	ldr	r1, .L56+8
	orr	r3, r3, #1
	str	r3, [r9, #48]
	ldr	r3, [r9, #48]
	add	r6, sp, #4
	bic	r3, r3, #2
	str	r3, [r9, #48]
	mov	r0, r6
	bl	furi_hal_cortex_timer_get
.L27:
	ldr	r3, [r9, #48]
	lsls	r1, r3, #28
	bpl	.L28
	movs	r0, #13
	bl	furi_hal_bus_enable
	ldr	r9, .L56+40
	ldr	r3, .L56+12
	mov	r1, sp
	ldr	r3, [r3, r5, lsl #2]
	str	r3, [sp]
	mov	r0, r9
	bl	LL_ADC_CommonInit
	cmp	r0, #0
	bne	.L54
	ldr	r3, [r9, #8]
	orr	r3, r3, #29360128
	str	r3, [r9, #8]
	add	r1, sp, #12
	strd	r0, r0, [sp, #12]
	str	r0, [sp, #20]
	ldr	r0, [r4]
	bl	LL_ADC_Init
	mov	r1, r0
	cmp	r0, #0
	bne	.L54
	movs	r2, #20
	add	r0, sp, #24
	bl	memset
	mov	r3, #4096
	ldr	r0, [r4]
	str	r3, [sp, #44]
	add	r1, sp, #24
	bl	LL_ADC_REG_Init
	cmp	r0, #0
	bne	.L54
	ldr	r1, [r4]
	ldr	r2, .L56+16
	ldr	r3, [r1, #16]
	cmp	r7, #8
	and	r3, r3, r2
	bne	.L34
.L52:
	str	r3, [r1, #16]
	ldr	r3, .L56+20
	ldr	ip, .L56+44
	ldr	lr, [r3, r8, lsl #2]
	add	r7, r1, #20
	movs	r0, #22
	mov	r8, #7
.L36:
	ldr	r3, [ip], #4
	lsr	r9, r3, #23
	and	r9, r9, #4
	ubfx	r10, r3, #20, #5
	ldr	r2, [r7, r9]
	lsl	fp, r8, r10
	bic	r2, r2, fp
	lsl	r10, lr, r10
	orr	r2, r2, r10
	str	r2, [r7, r9]
	ldr	r2, [r1, #176]
	ubfx	r3, r3, #0, #19
	bic	r3, r2, r3
	subs	r0, r0, #1
	str	r3, [r1, #176]
	bne	.L36
	ldr	r3, [r1, #8]
	bic	r3, r3, #-1610612736
	bic	r3, r3, #63
	str	r3, [r1, #8]
	ldr	r3, [r1, #8]
	bic	r3, r3, #-1879048192
	bic	r3, r3, #63
	orr	r3, r3, #268435456
	str	r3, [r1, #8]
	mov	r0, r6
	movs	r1, #20
	bl	furi_hal_cortex_timer_get
.L37:
	ldm	r6, {r0, r1}
	bl	furi_hal_cortex_timer_is_expired
	cmp	r0, #0
	beq	.L37
	ldr	r3, [r4]
	ldr	r1, [r3, #8]
	bic	r1, r1, #-1073741824
	bic	r1, r1, #63
	orr	r1, r1, #-2147483648
	str	r1, [r3, #8]
.L38:
	ldr	r2, [r3, #8]
	cmp	r2, #0
	blt	.L38
	ldr	r1, .L56+24
	ldr	r0, .L56+28
	ldr	r2, [r1, #4]
	ldrb	r0, [r0, r5]	@ zero_extendqisi2
	add	r2, r2, r0, lsl #2
.L39:
	ldr	r0, [r1, #4]
	cmp	r0, r2
	bcc	.L39
	movs	r2, #1
	str	r2, [r3]
	ldr	r2, [r3, #8]
	bic	r2, r2, #-2147483648
	bic	r2, r2, #63
	orr	r2, r2, #1
	str	r2, [r3, #8]
.L40:
	ldr	r2, [r3]
	lsls	r2, r2, #31
	bpl	.L40
	add	sp, sp, #52
	@ sp needed
	pop	{r4, r5, r6, r7, r8, r9, r10, fp, pc}
.L25:
	orr	r2, r2, #4
	str	r2, [r3, #48]
	ldrb	r3, [r1, #48]	@ zero_extendqisi2
	movw	r2, #2500
	and	r3, r3, #63
	b	.L26
.L28:
	ldm	r6, {r0, r1}
	bl	furi_hal_cortex_timer_is_expired
	cmp	r0, #0
	beq	.L27
	ldr	ip, .L56+48
.L55:
	.syntax unified
	sukima362:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L34:
	orr	r3, r3, #1
	str	r3, [r1, #16]
	ldr	r0, .L56+32
	ldr	r3, .L56+36
	ldr	r2, [r1, #16]
	ldr	r3, [r3, r7, lsl #2]
	ldr	r0, [r0, r7, lsl #2]
	bic	r2, r2, #508
	orrs	r3, r3, r0
	orrs	r3, r3, r2
	b	.L52
.L57:
	.align	2
.L56:
	.word	1073807360
	.word	536835328
	.word	500000
	.word	furi_hal_adc_clock
	.word	-1028
	.word	furi_hal_adc_sampling_time
	.word	-536866816
	.word	furi_hal_adc_clock_div
	.word	furi_hal_adc_oversample_shift
	.word	furi_hal_adc_oversample_ratio
	.word	1342440192
	.word	furi_hal_adc_channel_map
	.word	.LC0
	.size	furi_hal_adc_configure_ex, .-furi_hal_adc_configure_ex
	.section	.text.furi_hal_adc_configure,"ax",%progbits
	.align	1
	.global	furi_hal_adc_configure
	.syntax unified
	.thumb
	.thumb_func
	.type	furi_hal_adc_configure, %function
furi_hal_adc_configure:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r2, lr}
	movs	r3, #6
	str	r3, [sp]
	movs	r2, #2
	movs	r3, #5
	movs	r1, #0
	bl	furi_hal_adc_configure_ex
	add	sp, sp, #12
	@ sp needed
	ldr	pc, [sp], #4
	.size	furi_hal_adc_configure, .-furi_hal_adc_configure
	.section	.text.furi_hal_adc_read,"ax",%progbits
	.align	1
	.global	furi_hal_adc_read
	.syntax unified
	.thumb
	.thumb_func
	.type	furi_hal_adc_read, %function
furi_hal_adc_read:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, lr}
	cbnz	r0, .L60
.L65:
	mov	ip, #2
	.syntax unified
	sukima426:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L60:
	cmp	r1, #21
	bhi	.L65
	ldr	r3, [r0]
	ldr	r2, [r3, #8]
	lsls	r0, r2, #31
	bpl	.L65
	ldr	r2, [r3, #8]
	lsls	r2, r2, #30
	bmi	.L65
	ldr	r2, [r3, #8]
	lsls	r0, r2, #29
	bmi	.L65
	ldr	r2, .L73
	ldr	r0, [r3, #48]
	ldr	r2, [r2, r1, lsl #2]
	lsrs	r2, r2, #20
	and	r2, r2, #1984
	bic	r1, r0, #1984
	orrs	r2, r2, r1
	str	r2, [r3, #48]
	ldr	r2, [r3, #8]
	bic	r2, r2, #-2147483648
	bic	r2, r2, #63
	orr	r2, r2, #4
	str	r2, [r3, #8]
.L67:
	ldr	r2, [r3]
	lsls	r2, r2, #29
	bpl	.L67
	ldr	r0, [r3, #64]
	uxth	r0, r0
	pop	{r3, pc}
.L74:
	.align	2
.L73:
	.word	furi_hal_adc_channel_map
	.size	furi_hal_adc_read, .-furi_hal_adc_read
	.section	.text.furi_hal_adc_convert_to_voltage,"ax",%progbits
	.align	1
	.global	furi_hal_adc_convert_to_voltage
	.syntax unified
	.thumb
	.thumb_func
	.type	furi_hal_adc_convert_to_voltage, %function
furi_hal_adc_convert_to_voltage:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	ldr	r3, [r0, #8]
	muls	r1, r3, r1
	movw	r3, #4095
	udiv	r3, r1, r3
	vmov	s0, r3	@ int
	vcvt.f32.s32	s0, s0
	bx	lr
	.size	furi_hal_adc_convert_to_voltage, .-furi_hal_adc_convert_to_voltage
	.section	.text.furi_hal_adc_convert_vref,"ax",%progbits
	.align	1
	.global	furi_hal_adc_convert_vref
	.syntax unified
	.thumb
	.thumb_func
	.type	furi_hal_adc_convert_vref, %function
furi_hal_adc_convert_vref:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	ldr	r3, .L77
	ldrh	r3, [r3, #170]
	mov	r2, #3600
	muls	r3, r2, r3
	udiv	r3, r3, r1
	vmov	s0, r3	@ int
	vcvt.f32.s32	s0, s0
	bx	lr
.L78:
	.align	2
.L77:
	.word	536835328
	.size	furi_hal_adc_convert_vref, .-furi_hal_adc_convert_vref
	.section	.text.furi_hal_adc_convert_temp,"ax",%progbits
	.align	1
	.global	furi_hal_adc_convert_temp
	.syntax unified
	.thumb
	.thumb_func
	.type	furi_hal_adc_convert_temp, %function
furi_hal_adc_convert_temp:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	ldr	r2, .L80
	ldr	r3, [r0, #8]
	push	{r4, lr}
	ldrh	r4, [r2, #168]
	ldrh	r2, [r2, #202]
	muls	r3, r1, r3
	movw	r1, #3000
	udiv	r3, r3, r1
	movs	r1, #100
	subs	r3, r3, r4
	muls	r3, r1, r3
	subs	r2, r2, r4
	sdiv	r3, r3, r2
	adds	r3, r3, #30
	vmov	s0, r3	@ int
	vcvt.f32.s32	s0, s0
	pop	{r4, pc}
.L81:
	.align	2
.L80:
	.word	536835328
	.size	furi_hal_adc_convert_temp, .-furi_hal_adc_convert_temp
	.section	.text.furi_hal_adc_convert_vbat,"ax",%progbits
	.align	1
	.global	furi_hal_adc_convert_vbat
	.syntax unified
	.thumb
	.thumb_func
	.type	furi_hal_adc_convert_vbat, %function
furi_hal_adc_convert_vbat:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	ldr	r3, [r0, #8]
	muls	r1, r3, r1
	movw	r3, #4095
	udiv	r1, r1, r3
	vmov	s15, r1	@ int
	vcvt.f32.s32	s0, s15
	vmov.f32	s15, #3.0e+0
	vmul.f32	s0, s0, s15
	bx	lr
	.size	furi_hal_adc_convert_vbat, .-furi_hal_adc_convert_vbat
	.section	.bss.furi_hal_adc_handle,"aw",%nobits
	.align	2
	.type	furi_hal_adc_handle, %object
	.size	furi_hal_adc_handle, 4
furi_hal_adc_handle:
	.space	4
	.section	.rodata.furi_hal_adc_channel_map,"a"
	.align	2
	.type	furi_hal_adc_channel_map, %object
	.size	furi_hal_adc_channel_map, 88
furi_hal_adc_channel_map:
	.word	1
	.word	70254594
	.word	140509188
	.word	210763784
	.word	281018384
	.word	351272992
	.word	421527616
	.word	491782272
	.word	562036992
	.word	632291840
	.word	704644096
	.word	774899712
	.word	845156352
	.word	915415040
	.word	985677824
	.word	1055948800
	.word	1126236160
	.word	1196556288
	.word	1266941952
	.word	-2147483647
	.word	-950927360
	.word	-880541696
	.section	.rodata.furi_hal_adc_sampling_time,"a"
	.align	2
	.type	furi_hal_adc_sampling_time, %object
	.size	furi_hal_adc_sampling_time, 32
furi_hal_adc_sampling_time:
	.word	0
	.word	1
	.word	2
	.word	3
	.word	4
	.word	5
	.word	6
	.word	7
	.section	.rodata.furi_hal_adc_oversample_shift,"a"
	.align	2
	.type	furi_hal_adc_oversample_shift, %object
	.size	furi_hal_adc_oversample_shift, 32
furi_hal_adc_oversample_shift:
	.word	32
	.word	64
	.word	96
	.word	128
	.word	160
	.word	192
	.word	224
	.word	256
	.section	.rodata.furi_hal_adc_oversample_ratio,"a"
	.align	2
	.type	furi_hal_adc_oversample_ratio, %object
	.size	furi_hal_adc_oversample_ratio, 32
furi_hal_adc_oversample_ratio:
	.word	0
	.word	4
	.word	8
	.word	12
	.word	16
	.word	20
	.word	24
	.word	28
	.section	.rodata.furi_hal_adc_clock_div,"a"
	.type	furi_hal_adc_clock_div, %object
	.size	furi_hal_adc_clock_div, 3
furi_hal_adc_clock_div:
	.ascii	"\004\002\001"
	.section	.rodata.furi_hal_adc_clock,"a"
	.align	2
	.type	furi_hal_adc_clock, %object
	.size	furi_hal_adc_clock, 12
furi_hal_adc_clock:
	.word	196608
	.word	131072
	.word	65536
