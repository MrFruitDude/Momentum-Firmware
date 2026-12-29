@ Main firmware build of applications/services/locale/locale.c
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
	.file	"locale.c"
	.text
	.section	.text.locale_get_measurement_unit,"ax",%progbits
	.align	1
	.global	locale_get_measurement_unit
	.syntax unified
	.thumb
	.thumb_func
	.type	locale_get_measurement_unit, %function
locale_get_measurement_unit:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	b	furi_hal_rtc_get_locale_units
	.size	locale_get_measurement_unit, .-locale_get_measurement_unit
	.section	.text.locale_set_measurement_unit,"ax",%progbits
	.align	1
	.global	locale_set_measurement_unit
	.syntax unified
	.thumb
	.thumb_func
	.type	locale_set_measurement_unit, %function
locale_set_measurement_unit:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	b	furi_hal_rtc_set_locale_units
	.size	locale_set_measurement_unit, .-locale_set_measurement_unit
	.section	.text.locale_get_time_format,"ax",%progbits
	.align	1
	.global	locale_get_time_format
	.syntax unified
	.thumb
	.thumb_func
	.type	locale_get_time_format, %function
locale_get_time_format:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	b	furi_hal_rtc_get_locale_timeformat
	.size	locale_get_time_format, .-locale_get_time_format
	.section	.text.locale_set_time_format,"ax",%progbits
	.align	1
	.global	locale_set_time_format
	.syntax unified
	.thumb
	.thumb_func
	.type	locale_set_time_format, %function
locale_set_time_format:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	b	furi_hal_rtc_set_locale_timeformat
	.size	locale_set_time_format, .-locale_set_time_format
	.section	.text.locale_get_date_format,"ax",%progbits
	.align	1
	.global	locale_get_date_format
	.syntax unified
	.thumb
	.thumb_func
	.type	locale_get_date_format, %function
locale_get_date_format:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	b	furi_hal_rtc_get_locale_dateformat
	.size	locale_get_date_format, .-locale_get_date_format
	.section	.text.locale_set_date_format,"ax",%progbits
	.align	1
	.global	locale_set_date_format
	.syntax unified
	.thumb
	.thumb_func
	.type	locale_set_date_format, %function
locale_set_date_format:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	b	furi_hal_rtc_set_locale_dateformat
	.size	locale_set_date_format, .-locale_set_date_format
	.section	.text.locale_fahrenheit_to_celsius,"ax",%progbits
	.align	1
	.global	locale_fahrenheit_to_celsius
	.syntax unified
	.thumb
	.thumb_func
	.type	locale_fahrenheit_to_celsius, %function
locale_fahrenheit_to_celsius:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	vldr.32	s15, .L8
	vsub.f32	s0, s0, s15
	vldr.32	s15, .L8+4
	vdiv.f32	s0, s0, s15
	bx	lr
.L9:
	.align	2
.L8:
	.word	1107296256
	.word	1072064102
	.size	locale_fahrenheit_to_celsius, .-locale_fahrenheit_to_celsius
	.section	.text.locale_celsius_to_fahrenheit,"ax",%progbits
	.align	1
	.global	locale_celsius_to_fahrenheit
	.syntax unified
	.thumb
	.thumb_func
	.type	locale_celsius_to_fahrenheit, %function
locale_celsius_to_fahrenheit:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	vldr.32	s14, .L11
	vldr.32	s15, .L11+4
	vfma.f32	s15, s0, s14
	vmov.f32	s0, s15
	bx	lr
.L12:
	.align	2
.L11:
	.word	1072064102
	.word	1107296256
	.size	locale_celsius_to_fahrenheit, .-locale_celsius_to_fahrenheit
	.section	.rodata.locale_format_time.str1.1,"aMS",%progbits,1
.LC0:
	.ascii	"AM\000"
.LC1:
	.ascii	"PM\000"
.LC2:
	.ascii	"%02u:%02u:%02u\000"
.LC3:
	.ascii	"%02u:%02u\000"
.LC4:
	.ascii	" %s\000"
	.section	.text.locale_format_time,"ax",%progbits
	.align	1
	.global	locale_format_time
	.syntax unified
	.thumb
	.thumb_func
	.type	locale_format_time, %function
locale_format_time:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r4, r5, r6, lr}
	mov	r4, r2
	mov	r6, r3
	mov	r5, r0
	cbnz	r0, .L14
.L24:
	mov	ip, #2
	.syntax unified
	sukima100:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L14:
	cmp	r1, #0
	beq	.L24
	cmp	r4, #1
	ldrb	r2, [r1]	@ zero_extendqisi2
	bne	.L22
	cmp	r2, #12
	bls	.L17
	subs	r2, r2, #12
	uxtb	r2, r2
	movs	r4, #2
.L16:
	ldrb	r3, [r1, #1]	@ zero_extendqisi2
	cbz	r6, .L18
	ldrb	r1, [r1, #2]	@ zero_extendqisi2
	str	r1, [sp]
	mov	r0, r5
	ldr	r1, .L25
	bl	furi_string_printf
.L19:
	cbz	r4, .L13
	ldr	r3, .L25+4
	ldr	r2, .L25+8
	ldr	r1, .L25+12
	cmp	r4, #1
	it	eq
	moveq	r2, r3
	mov	r0, r5
	add	sp, sp, #8
	@ sp needed
	pop	{r4, r5, r6, lr}
	b	furi_string_cat_printf
.L17:
	cmp	r2, #0
	it	eq
	moveq	r2, #12
	b	.L16
.L22:
	movs	r4, #0
	b	.L16
.L18:
	ldr	r1, .L25+16
	mov	r0, r5
	bl	furi_string_printf
	b	.L19
.L13:
	add	sp, sp, #8
	@ sp needed
	pop	{r4, r5, r6, pc}
.L26:
	.align	2
.L25:
	.word	.LC2
	.word	.LC0
	.word	.LC1
	.word	.LC4
	.word	.LC3
	.size	locale_format_time, .-locale_format_time
	.section	.rodata.locale_format_date.str1.1,"aMS",%progbits,1
.LC5:
	.ascii	"%02u%s%02u%s%04u\000"
.LC6:
	.ascii	"%04u%s%02u%s%02u\000"
	.section	.text.locale_format_date,"ax",%progbits
	.align	1
	.global	locale_format_date
	.syntax unified
	.thumb
	.thumb_func
	.type	locale_format_date, %function
locale_format_date:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r2, r3, r4, r5, r6, lr}
	mov	r5, r2
	cbnz	r0, .L28
.L36:
	mov	ip, #2
	.syntax unified
	sukima197:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L28:
	cmp	r1, #0
	beq	.L36
	cmp	r3, #0
	beq	.L36
	ldrh	r6, [r1, #6]
	ldrb	r2, [r1, #4]	@ zero_extendqisi2
	ldrb	r1, [r1, #3]	@ zero_extendqisi2
	cbnz	r5, .L31
	strd	r3, r6, [sp, #4]
	str	r2, [sp]
	mov	r2, r1
.L37:
	ldr	r1, .L38
.L34:
	bl	furi_string_printf
	add	sp, sp, #16
	@ sp needed
	pop	{r4, r5, r6, pc}
.L31:
	cmp	r5, #1
	bne	.L33
	strd	r3, r6, [sp, #4]
	str	r1, [sp]
	b	.L37
.L33:
	strd	r3, r1, [sp, #4]
	str	r2, [sp]
	ldr	r1, .L38+4
	mov	r2, r6
	b	.L34
.L39:
	.align	2
.L38:
	.word	.LC5
	.word	.LC6
	.size	locale_format_date, .-locale_format_date
	.section	.text.locale_on_system_start,"ax",%progbits
	.align	1
	.global	locale_on_system_start
	.syntax unified
	.thumb
	.thumb_func
	.type	locale_on_system_start, %function
locale_on_system_start:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	movs	r0, #0
	bx	lr
	.size	locale_on_system_start, .-locale_on_system_start
