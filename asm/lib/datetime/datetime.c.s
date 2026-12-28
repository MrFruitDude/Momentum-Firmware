@ Main firmware build of lib/datetime/datetime.c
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
	.file	"datetime.c"
	.text
	.section	.text.datetime_validate_datetime,"ax",%progbits
	.align	1
	.global	datetime_validate_datetime
	.syntax unified
	.thumb
	.thumb_func
	.type	datetime_validate_datetime, %function
datetime_validate_datetime:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	mov	r3, r0
	ldrb	r0, [r0, #2]	@ zero_extendqisi2
	ldrb	r2, [r3, #1]	@ zero_extendqisi2
	cmp	r2, #59
	it	ls
	cmpls	r0, #59
	ldrb	r2, [r3]	@ zero_extendqisi2
	ite	hi
	movhi	r0, #1
	movls	r0, #0
	cmp	r2, #23
	it	hi
	orrhi	r0, r0, #1
	ldrh	r2, [r3, #6]
	sub	r2, r2, #2000
	uxth	r2, r2
	cmp	r2, #99
	it	hi
	orrhi	r0, r0, #1
	ldrb	r2, [r3, #4]	@ zero_extendqisi2
	subs	r2, r2, #1
	cmp	r2, #11
	it	hi
	orrhi	r0, r0, #1
	ldrb	r2, [r3, #3]	@ zero_extendqisi2
	ldrb	r3, [r3, #8]	@ zero_extendqisi2
	subs	r2, r2, #1
	cmp	r2, #30
	it	hi
	orrhi	r0, r0, #1
	subs	r3, r3, #1
	cmp	r3, #6
	it	hi
	orrhi	r0, r0, #1
	eor	r0, r0, #1
	bx	lr
	.size	datetime_validate_datetime, .-datetime_validate_datetime
	.section	.text.datetime_is_leap_year,"ax",%progbits
	.align	1
	.global	datetime_is_leap_year
	.syntax unified
	.thumb
	.thumb_func
	.type	datetime_is_leap_year, %function
datetime_is_leap_year:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	lsls	r3, r0, #30
	bne	.L3
	movs	r2, #100
	udiv	r3, r0, r2
	mls	r3, r2, r3, r0
	uxth	r3, r3
	cbnz	r3, .L5
.L3:
	mov	r3, #400
	udiv	r2, r0, r3
	mls	r0, r3, r2, r0
	uxth	r0, r0
	clz	r0, r0
	lsrs	r0, r0, #5
	bx	lr
.L5:
	movs	r0, #1
	bx	lr
	.size	datetime_is_leap_year, .-datetime_is_leap_year
	.section	.text.datetime_get_days_per_year,"ax",%progbits
	.align	1
	.global	datetime_get_days_per_year
	.syntax unified
	.thumb
	.thumb_func
	.type	datetime_get_days_per_year, %function
datetime_get_days_per_year:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, lr}
	bl	datetime_is_leap_year
	ldr	r3, .L7
	ldrh	r0, [r3, r0, lsl #1]
	pop	{r3, pc}
.L8:
	.align	2
.L7:
	.word	datetime_days_per_year
	.size	datetime_get_days_per_year, .-datetime_get_days_per_year
	.section	.text.datetime_datetime_to_timestamp,"ax",%progbits
	.align	1
	.global	datetime_datetime_to_timestamp
	.syntax unified
	.thumb
	.thumb_func
	.type	datetime_datetime_to_timestamp, %function
datetime_datetime_to_timestamp:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, r6, r7, lr}
	mov	r4, r0
	cbz	r0, .L10
	movs	r1, #0
	ldrh	r7, [r0, #6]
	movw	r5, #1970
	mov	r6, r1
.L11:
	cmp	r7, r5
	bhi	.L14
	mov	r3, #366
	muls	r1, r3, r1
	mov	r0, r7
	movw	r3, #365
	mla	r1, r3, r6, r1
	bl	datetime_is_leap_year
	ldr	r5, .L17
	ldr	r3, .L17+4
	ldrb	r6, [r4, #4]	@ zero_extendqisi2
	movs	r2, #12
	mla	r0, r2, r0, r3
	muls	r1, r5, r1
	movs	r3, #0
.L15:
	adds	r3, r3, #1
	uxtb	r2, r3
	cmp	r6, r2
	bhi	.L16
	ldrb	r3, [r4, #1]	@ zero_extendqisi2
	ldrb	r2, [r4]	@ zero_extendqisi2
	rsb	r3, r3, r3, lsl #4
	mov	r0, #3600
	lsls	r3, r3, #2
	mla	r3, r0, r2, r3
	ldrb	r2, [r4, #2]	@ zero_extendqisi2
	ldr	r0, .L17
	add	r3, r3, r2
	ldrb	r2, [r4, #3]	@ zero_extendqisi2
	subs	r2, r2, #1
	mla	r0, r0, r2, r3
	add	r0, r0, r1
	pop	{r3, r4, r5, r6, r7, pc}
.L10:
	mov	ip, #2
	.syntax unified
	sukima178:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L14:
	mov	r0, r5
	bl	datetime_is_leap_year
	cbz	r0, .L12
	adds	r1, r1, #1
	uxtb	r1, r1
.L13:
	adds	r5, r5, #1
	uxth	r5, r5
	b	.L11
.L12:
	adds	r6, r6, #1
	uxtb	r6, r6
	b	.L13
.L16:
	ldrb	r2, [r0], #1	@ zero_extendqisi2
	mla	r1, r5, r2, r1
	b	.L15
.L18:
	.align	2
.L17:
	.word	86400
	.word	datetime_days_per_month
	.size	datetime_datetime_to_timestamp, .-datetime_datetime_to_timestamp
	.section	.text.datetime_timestamp_to_datetime,"ax",%progbits
	.align	1
	.global	datetime_timestamp_to_datetime
	.syntax unified
	.thumb
	.thumb_func
	.type	datetime_timestamp_to_datetime, %function
datetime_timestamp_to_datetime:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, lr}
	cbnz	r1, .L20
	mov	ip, #2
	.syntax unified
	sukima227:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L20:
	movw	r3, #1970
	ldr	r4, .L25
	strh	r3, [r1, #6]	@ movhi
	udiv	r5, r0, r4
	movs	r2, #7
	adds	r3, r5, #3
	udiv	r2, r3, r2
	rsb	r2, r2, r2, lsl #3
	subs	r3, r3, r2
	adds	r3, r3, #1
	mls	r4, r4, r5, r0
	strb	r3, [r1, #8]
.L21:
	ldrh	r6, [r1, #6]
	mov	r0, r6
	bl	datetime_get_days_per_year
	cmp	r0, r5
	bls	.L22
	mov	r0, r6
	bl	datetime_is_leap_year
	ldr	r2, .L25+4
	movs	r6, #12
	movs	r3, #1
	mla	r2, r6, r0, r2
.L23:
	adds	r0, r2, r3
	ldrb	r0, [r0, #-1]	@ zero_extendqisi2
	cmp	r0, r5
	bls	.L24
	mov	r2, #3600
	strb	r3, [r1, #4]
	udiv	r3, r4, r2
	strb	r3, [r1]
	mls	r3, r2, r3, r4
	movs	r2, #60
	adds	r5, r5, #1
	udiv	r3, r3, r2
	strb	r3, [r1, #1]
	udiv	r3, r4, r2
	mls	r4, r2, r3, r4
	strb	r5, [r1, #3]
	strb	r4, [r1, #2]
	pop	{r4, r5, r6, pc}
.L22:
	adds	r6, r6, #1
	subs	r5, r5, r0
	strh	r6, [r1, #6]	@ movhi
	b	.L21
.L24:
	adds	r3, r3, #1
	subs	r5, r5, r0
	uxtb	r3, r3
	b	.L23
.L26:
	.align	2
.L25:
	.word	86400
	.word	datetime_days_per_month
	.size	datetime_timestamp_to_datetime, .-datetime_timestamp_to_datetime
	.section	.text.datetime_get_days_per_month,"ax",%progbits
	.align	1
	.global	datetime_get_days_per_month
	.syntax unified
	.thumb
	.thumb_func
	.type	datetime_get_days_per_month, %function
datetime_get_days_per_month:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	ldr	r3, .L28
	movs	r2, #12
	mla	r3, r2, r0, r3
	add	r3, r3, r1
	ldrb	r0, [r3, #-1]	@ zero_extendqisi2
	bx	lr
.L29:
	.align	2
.L28:
	.word	datetime_days_per_month
	.size	datetime_get_days_per_month, .-datetime_get_days_per_month
	.section	.rodata.datetime_days_per_year,"a"
	.align	1
	.type	datetime_days_per_year, %object
	.size	datetime_days_per_year, 4
datetime_days_per_year:
	.short	365
	.short	366
	.section	.rodata.datetime_days_per_month,"a"
	.type	datetime_days_per_month, %object
	.size	datetime_days_per_month, 24
datetime_days_per_month:
	.ascii	"\037\034\037\036\037\036\037\037\036\037\036\037"
	.ascii	"\037\035\037\036\037\036\037\037\036\037\036\037"
