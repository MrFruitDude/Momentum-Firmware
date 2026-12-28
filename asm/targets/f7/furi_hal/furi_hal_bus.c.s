@ Main firmware build of targets/f7/furi_hal/furi_hal_bus.c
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
	.file	"furi_hal_bus.c"
	.text
	.section	.text.furi_hal_bus_init_early,"ax",%progbits
	.align	1
	.global	furi_hal_bus_init_early
	.syntax unified
	.thumb
	.thumb_func
	.type	furi_hal_bus_init_early, %function
furi_hal_bus_init_early:
	@ args = 0, pretend = 0, frame = 8
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r4, lr}
	mov	r4, sp
	mov	r0, r4
	bl	__furi_critical_enter
	mov	r3, #1476395008
	ldr	r2, .L2
	ldr	r1, [r3, #56]
	orrs	r2, r2, r1
	str	r2, [r3, #56]
	ldr	r1, [r3, #88]
	ldr	r2, .L2+4
	ands	r2, r2, r1
	str	r2, [r3, #88]
	ldr	r2, [r3, #60]
	orr	r2, r2, #33
	str	r2, [r3, #60]
	ldr	r2, [r3, #92]
	bic	r2, r2, #33
	str	r2, [r3, #92]
	ldr	r2, [r3, #64]
	orr	r2, r2, #2506752
	orr	r2, r2, #6144
	str	r2, [r3, #64]
	ldr	r2, [r3, #96]
	bic	r2, r2, #2506752
	bic	r2, r2, #6144
	str	r2, [r3, #96]
	ldr	r2, [r3, #68]
	orr	r2, r2, #1
	str	r2, [r3, #68]
	ldm	r4, {r0, r1}
	add	sp, sp, #8
	@ sp needed
	pop	{r4, lr}
	b	__furi_critical_exit
.L3:
	.align	2
.L2:
	.word	-2053094911
	.word	2053094910
	.size	furi_hal_bus_init_early, .-furi_hal_bus_init_early
	.section	.text.furi_hal_bus_deinit_early,"ax",%progbits
	.align	1
	.global	furi_hal_bus_deinit_early
	.syntax unified
	.thumb
	.thumb_func
	.type	furi_hal_bus_deinit_early, %function
furi_hal_bus_deinit_early:
	@ args = 0, pretend = 0, frame = 24
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	sub	sp, sp, #24
	add	r4, sp, #16
	mov	r0, r4
	bl	__furi_critical_enter
	mov	r3, #1476395008
	ldr	r1, .L5
	ldr	r2, [r3, #88]
	orrs	r2, r2, r1
	str	r2, [r3, #88]
	ldr	r2, [r3, #88]
	ands	r2, r2, r1
	str	r2, [sp, #12]
	ldr	r2, [sp, #12]
	ldr	r1, [r3, #56]
	ldr	r2, .L5+4
	ands	r2, r2, r1
	str	r2, [r3, #56]
	ldr	r2, [r3, #92]
	ldr	r1, .L5+8
	orr	r2, r2, #33
	str	r2, [r3, #92]
	ldr	r2, [r3, #92]
	and	r2, r2, #33
	str	r2, [sp, #8]
	ldr	r2, [sp, #8]
	ldr	r2, [r3, #60]
	bic	r2, r2, #33
	str	r2, [r3, #60]
	ldr	r2, [r3, #96]
	orrs	r2, r2, r1
	str	r2, [r3, #96]
	ldr	r2, [r3, #96]
	ands	r2, r2, r1
	str	r2, [sp, #4]
	ldr	r2, [sp, #4]
	ldr	r2, [r3, #64]
	bic	r2, r2, #2506752
	bic	r2, r2, #6144
	str	r2, [r3, #64]
	ldr	r2, [r3, #68]
	bic	r2, r2, #1
	str	r2, [r3, #68]
	ldm	r4, {r0, r1}
	add	sp, sp, #24
	@ sp needed
	pop	{r4, lr}
	b	__furi_critical_exit
.L6:
	.align	2
.L5:
	.word	-2053094911
	.word	2053094910
	.word	2512896
	.size	furi_hal_bus_deinit_early, .-furi_hal_bus_deinit_early
	.section	.text.furi_hal_bus_enable,"ax",%progbits
	.align	1
	.global	furi_hal_bus_enable
	.syntax unified
	.thumb
	.thumb_func
	.type	furi_hal_bus_enable, %function
furi_hal_bus_enable:
	@ args = 0, pretend = 0, frame = 32
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, lr}
	cmp	r0, #43
	sub	sp, sp, #32
	mov	r5, r0
	bls	.L8
.L24:
	mov	ip, #2
	.syntax unified
	sukima133:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L8:
	ldr	r3, .L25
	ldr	r4, [r3, r0, lsl #2]
	cmp	r4, #0
	beq	.L7
	add	r6, sp, #24
	mov	r0, r6
	bl	__furi_critical_enter
	cmp	r5, #5
	mov	r3, #1476395008
	bhi	.L10
	ldr	r2, [r3, #72]
	orrs	r2, r2, r4
	str	r2, [r3, #72]
	ldr	r2, [r3, #72]
	ands	r2, r2, r4
	str	r2, [sp]
	ldr	r2, [sp]
	ldr	r2, [r3, #40]
	bic	r2, r2, r4
	str	r2, [r3, #40]
.L11:
	ldm	r6, {r0, r1}
	add	sp, sp, #32
	@ sp needed
	pop	{r4, r5, r6, lr}
	b	__furi_critical_exit
.L10:
	cmp	r5, #14
	bhi	.L12
	ldr	r2, [r3, #76]
	orrs	r2, r2, r4
	str	r2, [r3, #76]
	ldr	r2, [r3, #76]
	ands	r2, r2, r4
	str	r2, [sp, #4]
	ldr	r2, [sp, #4]
	ldr	r2, [r3, #44]
	bic	r2, r2, r4
	str	r2, [r3, #44]
	b	.L11
.L12:
	cmp	r5, #22
	bhi	.L13
	ldr	r2, [r3, #80]
	orrs	r2, r2, r4
	str	r2, [r3, #80]
	ldr	r2, [r3, #80]
	ands	r2, r2, r4
	str	r2, [sp, #8]
	ldr	r2, [sp, #8]
	ldr	r2, [r3, #48]
	bic	r2, r2, r4
	str	r2, [r3, #48]
	b	.L11
.L13:
	cmp	r5, #31
	bhi	.L14
	ldr	r2, [r3, #88]
	tst	r2, r4
	bne	.L24
	ldr	r2, [r3, #56]
	and	r1, r2, r4
	bics	r2, r4, r2
	bne	.L24
	ldr	r2, [r3, #88]
	orrs	r2, r2, r1
	str	r2, [r3, #88]
	ldr	r2, [r3, #88]
	ands	r2, r2, r1
	str	r2, [sp, #12]
	ldr	r2, [sp, #12]
	ldr	r2, [r3, #56]
	bic	r2, r2, r1
	str	r2, [r3, #56]
	b	.L11
.L14:
	cmp	r5, #34
	bhi	.L17
	ldr	r2, [r3, #92]
	tst	r2, r4
	bne	.L24
	ldr	r2, [r3, #60]
	and	r1, r2, r4
	bics	r2, r4, r2
	bne	.L24
	ldr	r2, [r3, #92]
	orrs	r2, r2, r1
	str	r2, [r3, #92]
	ldr	r2, [r3, #92]
	ands	r2, r2, r1
	str	r2, [sp, #16]
	ldr	r2, [sp, #16]
	ldr	r2, [r3, #60]
	bic	r2, r2, r1
	str	r2, [r3, #60]
	b	.L11
.L17:
	cmp	r5, #41
	bhi	.L20
	ldr	r2, [r3, #96]
	tst	r2, r4
	bne	.L24
	ldr	r3, [r3, #64]
	bics	r3, r4, r3
	bne	.L24
	mov	r3, #1476395008
	ldr	r2, [r3, #96]
	orrs	r2, r2, r4
	str	r2, [r3, #96]
	ldr	r2, [r3, #96]
	ands	r2, r2, r4
	str	r2, [sp, #20]
	ldr	r2, [sp, #20]
	ldr	r2, [r3, #64]
	bic	r2, r2, r4
	str	r2, [r3, #64]
	b	.L11
.L20:
	ldr	r2, [r3, #68]
	bics	r2, r4, r2
	bne	.L24
	ldr	r2, [r3, #68]
	bic	r2, r2, #1
	str	r2, [r3, #68]
	b	.L11
.L7:
	add	sp, sp, #32
	@ sp needed
	pop	{r4, r5, r6, pc}
.L26:
	.align	2
.L25:
	.word	furi_hal_bus
	.size	furi_hal_bus_enable, .-furi_hal_bus_enable
	.section	.text.furi_hal_bus_reset,"ax",%progbits
	.align	1
	.global	furi_hal_bus_reset
	.syntax unified
	.thumb
	.thumb_func
	.type	furi_hal_bus_reset, %function
furi_hal_bus_reset:
	@ args = 0, pretend = 0, frame = 8
	@ frame_needed = 0, uses_anonymous_args = 0
	cmp	r0, #43
	push	{r0, r1, r4, r5, r6, lr}
	mov	r5, r0
	bls	.L28
.L44:
	mov	ip, #2
	.syntax unified
	sukima330:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L28:
	ldr	r3, .L45
	ldr	r4, [r3, r0, lsl #2]
	cmp	r4, #0
	beq	.L27
	mov	r6, sp
	mov	r0, r6
	bl	__furi_critical_enter
	cmp	r5, #5
	mov	r3, #1476395008
	bhi	.L30
	ldr	r2, [r3, #40]
	orrs	r2, r2, r4
	str	r2, [r3, #40]
	ldr	r2, [r3, #40]
	bic	r2, r2, r4
	str	r2, [r3, #40]
.L31:
	ldm	r6, {r0, r1}
	add	sp, sp, #8
	@ sp needed
	pop	{r4, r5, r6, lr}
	b	__furi_critical_exit
.L30:
	cmp	r5, #14
	bhi	.L32
	ldr	r2, [r3, #44]
	orrs	r2, r2, r4
	str	r2, [r3, #44]
	ldr	r2, [r3, #44]
	bic	r2, r2, r4
	str	r2, [r3, #44]
	b	.L31
.L32:
	cmp	r5, #22
	bhi	.L33
	ldr	r2, [r3, #48]
	orrs	r2, r2, r4
	str	r2, [r3, #48]
	ldr	r2, [r3, #48]
	bic	r2, r2, r4
	str	r2, [r3, #48]
	b	.L31
.L33:
	cmp	r5, #31
	bhi	.L34
	ldr	r2, [r3, #56]
	tst	r2, r4
	bne	.L44
	ldr	r2, [r3, #88]
	and	r1, r2, r4
	bics	r2, r4, r2
	bne	.L44
	ldr	r2, [r3, #56]
	orrs	r2, r2, r1
	str	r2, [r3, #56]
	ldr	r2, [r3, #56]
	bic	r2, r2, r1
	str	r2, [r3, #56]
	b	.L31
.L34:
	cmp	r5, #34
	bhi	.L37
	ldr	r2, [r3, #60]
	tst	r2, r4
	bne	.L44
	ldr	r2, [r3, #92]
	and	r1, r2, r4
	bics	r2, r4, r2
	bne	.L44
	ldr	r2, [r3, #60]
	orrs	r2, r2, r1
	str	r2, [r3, #60]
	ldr	r2, [r3, #60]
	bic	r2, r2, r1
	str	r2, [r3, #60]
	b	.L31
.L37:
	cmp	r5, #41
	mvn	r2, r4
	bhi	.L40
	ldr	r1, [r3, #64]
	tst	r1, r4
	bne	.L44
	ldr	r3, [r3, #96]
	bics	r3, r4, r3
	bne	.L44
	mov	r3, #1476395008
	ldr	r1, [r3, #64]
	orrs	r1, r1, r4
	str	r1, [r3, #64]
	ldr	r1, [r3, #64]
	ands	r2, r2, r1
	str	r2, [r3, #64]
	b	.L31
.L40:
	ldr	r1, [r3, #68]
	tst	r1, r4
	bne	.L44
	ldr	r1, [r3, #68]
	orrs	r4, r4, r1
	str	r4, [r3, #68]
	ldr	r1, [r3, #68]
	ands	r2, r2, r1
	str	r2, [r3, #68]
	b	.L31
.L27:
	add	sp, sp, #8
	@ sp needed
	pop	{r4, r5, r6, pc}
.L46:
	.align	2
.L45:
	.word	furi_hal_bus
	.size	furi_hal_bus_reset, .-furi_hal_bus_reset
	.section	.text.furi_hal_bus_disable,"ax",%progbits
	.align	1
	.global	furi_hal_bus_disable
	.syntax unified
	.thumb
	.thumb_func
	.type	furi_hal_bus_disable, %function
furi_hal_bus_disable:
	@ args = 0, pretend = 0, frame = 8
	@ frame_needed = 0, uses_anonymous_args = 0
	cmp	r0, #43
	push	{r0, r1, r4, r5, r6, lr}
	mov	r5, r0
	bls	.L48
.L64:
	mov	ip, #2
	.syntax unified
	sukima506:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L48:
	ldr	r3, .L65
	ldr	r4, [r3, r0, lsl #2]
	cmp	r4, #0
	beq	.L47
	mov	r6, sp
	mov	r0, r6
	bl	__furi_critical_enter
	cmp	r5, #5
	mov	r3, #1476395008
	bhi	.L50
	ldr	r2, [r3, #40]
	orrs	r2, r2, r4
	str	r2, [r3, #40]
	ldr	r2, [r3, #72]
	bic	r2, r2, r4
	str	r2, [r3, #72]
.L51:
	ldm	r6, {r0, r1}
	add	sp, sp, #8
	@ sp needed
	pop	{r4, r5, r6, lr}
	b	__furi_critical_exit
.L50:
	cmp	r5, #14
	bhi	.L52
	ldr	r2, [r3, #44]
	orrs	r2, r2, r4
	str	r2, [r3, #44]
	ldr	r2, [r3, #76]
	bic	r2, r2, r4
	str	r2, [r3, #76]
	b	.L51
.L52:
	cmp	r5, #22
	bhi	.L53
	ldr	r2, [r3, #48]
	orrs	r2, r2, r4
	str	r2, [r3, #48]
	ldr	r2, [r3, #80]
	bic	r2, r2, r4
	str	r2, [r3, #80]
	b	.L51
.L53:
	cmp	r5, #31
	bhi	.L54
	ldr	r2, [r3, #56]
	tst	r2, r4
	bne	.L64
	ldr	r2, [r3, #88]
	and	r1, r2, r4
	bics	r2, r4, r2
	bne	.L64
	ldr	r2, [r3, #56]
	orrs	r2, r2, r1
	str	r2, [r3, #56]
	ldr	r2, [r3, #88]
	bic	r2, r2, r1
	str	r2, [r3, #88]
	b	.L51
.L54:
	cmp	r5, #34
	bhi	.L57
	ldr	r2, [r3, #60]
	tst	r2, r4
	bne	.L64
	ldr	r2, [r3, #92]
	and	r1, r2, r4
	bics	r2, r4, r2
	bne	.L64
	ldr	r2, [r3, #60]
	orrs	r2, r2, r1
	str	r2, [r3, #60]
	ldr	r2, [r3, #92]
	bic	r2, r2, r1
	str	r2, [r3, #92]
	b	.L51
.L57:
	cmp	r5, #41
	bhi	.L60
	ldr	r2, [r3, #64]
	tst	r2, r4
	bne	.L64
	ldr	r3, [r3, #96]
	bics	r3, r4, r3
	bne	.L64
	mov	r3, #1476395008
	ldr	r2, [r3, #64]
	orrs	r2, r2, r4
	str	r2, [r3, #64]
	ldr	r2, [r3, #96]
	bic	r2, r2, r4
	str	r2, [r3, #96]
	b	.L51
.L60:
	ldr	r2, [r3, #68]
	tst	r2, r4
	bne	.L64
	ldr	r2, [r3, #68]
	orr	r2, r2, #1
	str	r2, [r3, #68]
	b	.L51
.L47:
	add	sp, sp, #8
	@ sp needed
	pop	{r4, r5, r6, pc}
.L66:
	.align	2
.L65:
	.word	furi_hal_bus
	.size	furi_hal_bus_disable, .-furi_hal_bus_disable
	.section	.text.furi_hal_bus_is_enabled,"ax",%progbits
	.align	1
	.global	furi_hal_bus_is_enabled
	.syntax unified
	.thumb
	.thumb_func
	.type	furi_hal_bus_is_enabled, %function
furi_hal_bus_is_enabled:
	@ args = 0, pretend = 0, frame = 8
	@ frame_needed = 0, uses_anonymous_args = 0
	cmp	r0, #43
	push	{r0, r1, r4, r5, r6, lr}
	mov	r5, r0
	bls	.L68
	mov	ip, #2
	.syntax unified
	sukima678:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L68:
	ldr	r3, .L92
	ldr	r4, [r3, r0, lsl #2]
	cmp	r4, #0
	beq	.L83
	mov	r6, sp
	mov	r0, r6
	bl	__furi_critical_enter
	cmp	r5, #5
	mov	r3, #1476395008
	bhi	.L70
	ldr	r2, [r3, #40]
	tst	r2, r4
	bne	.L89
	ldr	r3, [r3, #72]
.L91:
	bics	r3, r4, r3
.L90:
	ite	eq
	moveq	r4, #1
	movne	r4, #0
	b	.L72
.L70:
	cmp	r5, #14
	bhi	.L73
	ldr	r2, [r3, #44]
	tst	r2, r4
	bne	.L89
	ldr	r3, [r3, #76]
	b	.L91
.L73:
	cmp	r5, #22
	bhi	.L75
	ldr	r2, [r3, #48]
	tst	r2, r4
	bne	.L89
	ldr	r3, [r3, #80]
	b	.L91
.L75:
	cmp	r5, #31
	bhi	.L77
	ldr	r2, [r3, #56]
	tst	r2, r4
	bne	.L89
	ldr	r3, [r3, #88]
	b	.L91
.L77:
	cmp	r5, #34
	bhi	.L79
	ldr	r2, [r3, #60]
	tst	r2, r4
	bne	.L89
	ldr	r3, [r3, #92]
	b	.L91
.L79:
	cmp	r5, #41
	bhi	.L81
	ldr	r2, [r3, #64]
	tst	r2, r4
	bne	.L89
	ldr	r3, [r3, #96]
	b	.L91
.L89:
	movs	r4, #0
.L72:
	ldm	r6, {r0, r1}
	bl	__furi_critical_exit
.L69:
	mov	r0, r4
	add	sp, sp, #8
	@ sp needed
	pop	{r4, r5, r6, pc}
.L81:
	ldr	r3, [r3, #68]
	tst	r3, r4
	b	.L90
.L83:
	movs	r4, #1
	b	.L69
.L93:
	.align	2
.L92:
	.word	furi_hal_bus
	.size	furi_hal_bus_is_enabled, .-furi_hal_bus_is_enabled
	.section	.rodata.furi_hal_bus,"a"
	.align	2
	.type	furi_hal_bus, %object
	.size	furi_hal_bus, 176
furi_hal_bus:
	.word	0
	.word	1
	.word	2
	.word	4
	.word	4096
	.word	65536
	.word	0
	.word	1
	.word	2
	.word	4
	.word	8
	.word	16
	.word	128
	.word	8192
	.word	65536
	.word	0
	.word	256
	.word	65536
	.word	131072
	.word	262144
	.word	524288
	.word	1048576
	.word	33554432
	.word	-2053094911
	.word	1
	.word	512
	.word	16384
	.word	2097152
	.word	8388608
	.word	16777216
	.word	67108864
	.word	-2147483648
	.word	33
	.word	1
	.word	32
	.word	2512896
	.word	2048
	.word	4096
	.word	16384
	.word	131072
	.word	262144
	.word	2097152
	.word	0
	.word	1
