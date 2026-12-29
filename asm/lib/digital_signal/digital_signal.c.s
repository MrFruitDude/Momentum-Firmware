@ Main firmware build of lib/digital_signal/digital_signal.c
@ hand-written: -
@ Made by scripts/asm_firmware.py. Edit asm/hand/ or the C source instead.
	.cpu cortex-m4
	.arch armv7e-m
	.fpu fpv4-sp-d16
	.eabi_attribute 27, 1
	.eabi_attribute 28, 1
	.eabi_attribute 23, 1
	.eabi_attribute 24, 1
	.eabi_attribute 25, 1
	.eabi_attribute 26, 1
	.eabi_attribute 30, 2
	.eabi_attribute 34, 1
	.eabi_attribute 18, 4
	.file	"digital_signal.c"
	.text
	.section	.text.digital_signal_alloc,"ax",%progbits
	.align	1
	.p2align 2,,3
	.global	digital_signal_alloc
	.syntax unified
	.thumb
	.thumb_func
	.type	digital_signal_alloc, %function
digital_signal_alloc:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	mov	r4, r0
	adds	r0, r0, #4
	lsls	r0, r0, #2
	bl	malloc
	str	r4, [r0, #8]
	pop	{r4, pc}
	.size	digital_signal_alloc, .-digital_signal_alloc
	.section	.text.digital_signal_free,"ax",%progbits
	.align	1
	.p2align 2,,3
	.global	digital_signal_free
	.syntax unified
	.thumb
	.thumb_func
	.type	digital_signal_free, %function
digital_signal_free:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	cbz	r0, .L9
	b	free
.L9:
	push	{r3, lr}
	mov	ip, #2
	.syntax unified
	sukima33:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
	.size	digital_signal_free, .-digital_signal_free
	.section	.text.digital_signal_get_start_level,"ax",%progbits
	.align	1
	.p2align 2,,3
	.global	digital_signal_get_start_level
	.syntax unified
	.thumb
	.thumb_func
	.type	digital_signal_get_start_level, %function
digital_signal_get_start_level:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	cbz	r0, .L15
	ldrb	r0, [r0]	@ zero_extendqisi2
	bx	lr
.L15:
	push	{r3, lr}
	mov	ip, #2
	.syntax unified
	sukima54:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
	.size	digital_signal_get_start_level, .-digital_signal_get_start_level
	.section	.text.digital_signal_set_start_level,"ax",%progbits
	.align	1
	.p2align 2,,3
	.global	digital_signal_set_start_level
	.syntax unified
	.thumb
	.thumb_func
	.type	digital_signal_set_start_level, %function
digital_signal_set_start_level:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	cbz	r0, .L21
	strb	r1, [r0]
	bx	lr
.L21:
	push	{r3, lr}
	mov	ip, #2
	.syntax unified
	sukima73:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
	.size	digital_signal_set_start_level, .-digital_signal_set_start_level
	.section	.text.digital_signal_get_size,"ax",%progbits
	.align	1
	.p2align 2,,3
	.global	digital_signal_get_size
	.syntax unified
	.thumb
	.thumb_func
	.type	digital_signal_get_size, %function
digital_signal_get_size:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	cbz	r0, .L27
	ldr	r0, [r0, #4]
	bx	lr
.L27:
	push	{r3, lr}
	mov	ip, #2
	.syntax unified
	sukima94:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
	.size	digital_signal_get_size, .-digital_signal_get_size
	.section	.text.digital_signal_add_period,"ax",%progbits
	.align	1
	.p2align 2,,3
	.global	digital_signal_add_period
	.syntax unified
	.thumb
	.thumb_func
	.type	digital_signal_add_period, %function
digital_signal_add_period:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	cbz	r0, .L35
	ldrd	r2, r3, [r0, #4]
	cmp	r2, r3
	bcs	.L35
	ldr	r4, [r0, #12]
	ldr	r3, .L36
	add	r1, r1, r4
	umull	r4, r3, r3, r1
	lsrs	r3, r3, #7
	movw	r4, #1562
	mls	r1, r4, r3, r1
	cmp	r1, #780
	itt	hi
	addhi	r3, r3, #1
	subwhi	r1, r1, #1562
	cmp	r3, #1
	bls	.L35
	adds	r4, r2, #1
	adds	r2, r2, #4
	subs	r3, r3, #1
	str	r4, [r0, #4]
	str	r3, [r0, r2, lsl #2]
	str	r1, [r0, #12]
	pop	{r4, pc}
.L35:
	mov	ip, #2
	.syntax unified
	sukima138:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L37:
	.align	2
.L36:
	.word	351956347
	.size	digital_signal_add_period, .-digital_signal_add_period
	.section	.text.digital_signal_add_period_with_level,"ax",%progbits
	.align	1
	.p2align 2,,3
	.global	digital_signal_add_period_with_level
	.syntax unified
	.thumb
	.thumb_func
	.type	digital_signal_add_period_with_level, %function
digital_signal_add_period_with_level:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, lr}
	cmp	r0, #0
	beq	.L53
	ldr	r4, [r0, #4]
	cmp	r4, #0
	beq	.L54
	mvns	r3, r4
	ldrb	ip, [r0]	@ zero_extendqisi2
	and	r5, r3, #1
	eor	r3, ip, r5
	cmp	r3, r2
	beq	.L45
	ldr	r3, [r0, #8]
	cmp	r4, r3
	bcs	.L53
	ldr	r5, [r0, #12]
	ldr	r2, .L55
	add	r1, r1, r5
	umull	r2, r3, r2, r1
	lsrs	r5, r3, #7
	movw	ip, #1562
	mls	r1, ip, r5, r1
	cmp	r1, #780
	itt	hi
	addhi	r5, r5, #1
	subwhi	r1, r1, #1562
	cmp	r5, #1
	bls	.L53
	adds	r2, r4, #1
	adds	r4, r4, #4
	subs	r3, r5, #1
	str	r2, [r0, #4]
	str	r3, [r0, r4, lsl #2]
	str	r1, [r0, #12]
	pop	{r3, r4, r5, pc}
.L45:
	add	r4, r0, r4, lsl #2
	ldr	r3, [r0, #12]
	ldr	r5, [r4, #12]
	movw	r2, #1562
	mla	ip, r5, r2, r2
	add	r1, r1, r3
	ldr	r5, .L55
	add	r1, r1, ip
	umull	ip, r3, r5, r1
	lsrs	r5, r3, #7
	mls	r1, r2, r5, r1
	cmp	r1, #780
	itt	hi
	addhi	r5, r5, #1
	subwhi	r1, r1, #1562
	cmp	r5, #1
	bls	.L53
	subs	r2, r5, #1
	str	r2, [r4, #12]
	str	r1, [r0, #12]
	pop	{r3, r4, r5, pc}
.L54:
	ldr	r4, [r0, #8]
	strb	r2, [r0]
	cbz	r4, .L53
	ldr	r5, [r0, #12]
	ldr	r2, .L55
	add	r1, r1, r5
	umull	r2, r3, r2, r1
	lsrs	r4, r3, #7
	movw	r5, #1562
	mls	r1, r5, r4, r1
	cmp	r1, #780
	itt	hi
	addhi	r4, r4, #1
	subwhi	r1, r1, #1562
	cmp	r4, #1
	bls	.L53
	movs	r2, #1
	subs	r3, r4, #1
	str	r2, [r0, #4]
	str	r3, [r0, #16]
	str	r1, [r0, #12]
	pop	{r3, r4, r5, pc}
.L53:
	mov	ip, #2
	.syntax unified
	sukima257:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L56:
	.align	2
.L55:
	.word	351956347
	.size	digital_signal_add_period_with_level, .-digital_signal_add_period_with_level
