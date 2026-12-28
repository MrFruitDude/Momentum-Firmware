@ Main firmware build of targets/f7/furi_hal/furi_hal_random.c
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
	.file	"furi_hal_random.c"
	.text
	.section	.text.furi_hal_random_init,"ax",%progbits
	.align	1
	.global	furi_hal_random_init
	.syntax unified
	.thumb
	.thumb_func
	.type	furi_hal_random_init, %function
furi_hal_random_init:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, lr}
	movs	r0, #19
	bl	furi_hal_bus_enable
	mov	r2, #1476395008
	ldr	r3, [r2, #136]
	bic	r3, r3, #-1073741824
	str	r3, [r2, #136]
	pop	{r3, pc}
	.size	furi_hal_random_init, .-furi_hal_random_init
	.section	.text.furi_hal_random_get,"ax",%progbits
	.align	1
	.global	furi_hal_random_get
	.syntax unified
	.thumb
	.thumb_func
	.type	furi_hal_random_get, %function
furi_hal_random_get:
	@ args = 0, pretend = 0, frame = 16
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r2, r3, r4, r5, r6, lr}
	ldr	r5, .L21
	ldr	r6, .L21+4
	add	r4, sp, #8
.L9:
	mov	r0, r4
	bl	__furi_critical_enter
	ldr	r3, [r5, #128]
	cmp	r3, r6
	bne	.L3
	ldr	r3, .L21+8
	ldr	r2, [r3]
	orr	r2, r2, #4
	str	r2, [r3]
	mvn	r1, #32
	mvn	r0, #64
.L6:
	ldr	r2, [r3, #4]
	lsls	r6, r2, #30
	bmi	.L8
	ldr	r2, [r3, #4]
	lsls	r5, r2, #29
	bmi	.L8
	ldr	r2, [r3, #4]
	lsls	r2, r2, #31
	bpl	.L8
	ldr	r5, [r3, #8]
	ldr	r2, [r3]
	bic	r2, r2, #4
	str	r2, [r3]
	ldr	r3, .L21
	mov	r2, #1024
	str	r2, [r3]
	ldm	r4, {r0, r1}
	bl	__furi_critical_exit
	mov	r0, r5
	add	sp, sp, #16
	@ sp needed
	pop	{r4, r5, r6, pc}
.L8:
	ldr	r2, [r3, #4]
	lsls	r5, r2, #30
	it	mi
	strmi	r1, [r3, #4]
	ldr	r2, [r3, #4]
	lsls	r2, r2, #29
	bpl	.L6
	str	r0, [r3, #4]
	movs	r2, #12
.L7:
	ldr	r5, [r3, #8]
	str	r5, [sp, #4]
	subs	r2, r2, #1
	ldr	r5, [sp, #4]
	bne	.L7
	b	.L6
.L3:
	ldm	r4, {r0, r1}
	bl	__furi_critical_exit
	b	.L9
.L22:
	.align	2
.L21:
	.word	1476400128
	.word	-2147482624
	.word	1476399104
	.size	furi_hal_random_get, .-furi_hal_random_get
	.section	.text.furi_hal_random_fill_buf,"ax",%progbits
	.align	1
	.global	furi_hal_random_fill_buf
	.syntax unified
	.thumb
	.thumb_func
	.type	furi_hal_random_fill_buf, %function
furi_hal_random_fill_buf:
	@ args = 0, pretend = 0, frame = 8
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r4, r5, r6, lr}
	mov	r4, r1
	mov	r6, r0
	cbnz	r0, .L24
.L28:
	mov	ip, #2
	.syntax unified
	sukima123:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L24:
	cmp	r1, #0
	beq	.L28
	movs	r5, #0
.L25:
	bl	furi_hal_random_get
	adds	r3, r5, #4
	cmp	r4, r3
	str	r0, [sp, #4]
	bls	.L26
	str	r0, [r6, r5]	@ unaligned
	mov	r5, r3
	b	.L25
.L26:
	subs	r2, r4, r5
	uxtb	r2, r2
	add	r1, sp, #4
	adds	r0, r6, r5
	bl	memcpy
	add	sp, sp, #8
	@ sp needed
	pop	{r4, r5, r6, pc}
	.size	furi_hal_random_fill_buf, .-furi_hal_random_fill_buf
	.section	.text.srand,"ax",%progbits
	.align	1
	.global	srand
	.syntax unified
	.thumb
	.thumb_func
	.type	srand, %function
srand:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	bx	lr
	.size	srand, .-srand
	.section	.text.rand,"ax",%progbits
	.align	1
	.global	rand
	.syntax unified
	.thumb
	.thumb_func
	.type	rand, %function
rand:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, lr}
	bl	furi_hal_random_get
	bic	r0, r0, #-2147483648
	pop	{r3, pc}
	.size	rand, .-rand
	.section	.text.random,"ax",%progbits
	.align	1
	.global	random
	.syntax unified
	.thumb
	.thumb_func
	.type	random, %function
random:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	b	rand
	.size	random, .-random
