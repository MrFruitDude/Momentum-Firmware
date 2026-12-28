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
	.section	.text.furi_hal_random_read_rng,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	furi_hal_random_read_rng, %function
furi_hal_random_read_rng:
	@ args = 0, pretend = 0, frame = 8
	@ frame_needed = 0, uses_anonymous_args = 0
	ldr	r3, .L16
	push	{r0, r1, r4, lr}
	mvn	r1, #32
	mvn	r0, #64
.L4:
	ldr	r2, [r3, #4]
	lsls	r2, r2, #30
	bmi	.L6
	ldr	r2, [r3, #4]
	lsls	r4, r2, #29
	bmi	.L6
	ldr	r2, [r3, #4]
	lsls	r2, r2, #31
	bpl	.L6
	ldr	r0, [r3, #8]
	add	sp, sp, #8
	@ sp needed
	pop	{r4, pc}
.L6:
	ldr	r2, [r3, #4]
	lsls	r2, r2, #30
	it	mi
	strmi	r1, [r3, #4]
	ldr	r2, [r3, #4]
	lsls	r4, r2, #29
	bpl	.L4
	str	r0, [r3, #4]
	movs	r2, #12
.L5:
	ldr	r4, [r3, #8]
	str	r4, [sp, #4]
	subs	r2, r2, #1
	ldr	r4, [sp, #4]
	bne	.L5
	b	.L4
.L17:
	.align	2
.L16:
	.word	1476399104
	.size	furi_hal_random_read_rng, .-furi_hal_random_read_rng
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
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, lr}
	ldr	r5, .L22
	ldr	r3, .L22+4
.L20:
	ldr	r2, [r5, #128]
	cmp	r2, r3
	bne	.L20
	ldr	r4, .L22+8
	ldr	r3, [r4]
	orr	r3, r3, #4
	str	r3, [r4]
	bl	furi_hal_random_read_rng
	ldr	r3, [r4]
	bic	r3, r3, #4
	str	r3, [r4]
	mov	r3, #1024
	str	r3, [r5]
	pop	{r3, r4, r5, pc}
.L23:
	.align	2
.L22:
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
	cbnz	r0, .L25
.L31:
	mov	ip, #2
	.syntax unified
	sukima128:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L25:
	cmp	r1, #0
	beq	.L31
	ldr	r1, .L32
	ldr	r3, .L32+4
.L26:
	ldr	r2, [r1, #128]
	cmp	r2, r3
	bne	.L26
	ldr	r2, .L32+8
	ldr	r3, [r2]
	orr	r3, r3, #4
	str	r3, [r2]
	movs	r5, #0
.L28:
	bl	furi_hal_random_read_rng
	adds	r3, r5, #4
	cmp	r3, r4
	str	r0, [sp, #4]
	bcs	.L27
	str	r0, [r6, r5]	@ unaligned
	mov	r5, r3
	b	.L28
.L27:
	subs	r2, r4, r5
	uxtb	r2, r2
	add	r1, sp, #4
	adds	r0, r6, r5
	bl	memcpy
	ldr	r2, .L32+8
	ldr	r3, [r2]
	bic	r3, r3, #4
	str	r3, [r2]
	ldr	r3, .L32
	mov	r2, #1024
	str	r2, [r3]
	add	sp, sp, #8
	@ sp needed
	pop	{r4, r5, r6, pc}
.L33:
	.align	2
.L32:
	.word	1476400128
	.word	-2147482624
	.word	1476399104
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
