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
	@ args = 0, pretend = 0, frame = 8
	@ frame_needed = 0, uses_anonymous_args = 0
	cmp	r0, #43
	push	{r0, r1, r2, r4, r5, r6, r7, lr}
	mov	r5, r0
	bls	.L8
.L15:
	mov	ip, #2
	.syntax unified
	sukima132:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L8:
	ldr	r3, .L16
	ldr	r6, [r3, r0, lsl #2]
	cbz	r6, .L7
	ldr	r3, .L16+4
	mov	r7, sp
	ldrb	r4, [r3, r0]	@ zero_extendqisi2
	mov	r0, r7
	bl	__furi_critical_enter
	cmp	r5, #41
	add	r4, r4, #1476395008
	bhi	.L10
	cmp	r5, #22
	bls	.L11
	ldr	r3, [r4, #32]
	tst	r3, r6
	bne	.L15
	ldr	r3, [r4]
	bics	r3, r6, r3
	bne	.L15
.L11:
	ldr	r3, [r4, #32]
	orrs	r3, r3, r6
	str	r3, [r4, #32]
	ldr	r3, [r4, #32]
.L13:
	ldr	r3, [r4]
	ldm	r7, {r0, r1}
	bic	r3, r3, r6
	str	r3, [r4]
	add	sp, sp, #12
	@ sp needed
	pop	{r4, r5, r6, r7, lr}
	b	__furi_critical_exit
.L10:
	ldr	r3, [r4]
	bics	r3, r6, r3
	beq	.L13
	b	.L15
.L7:
	add	sp, sp, #12
	@ sp needed
	pop	{r4, r5, r6, r7, pc}
.L17:
	.align	2
.L16:
	.word	furi_hal_bus
	.word	furi_hal_bus_reset_offset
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
	push	{r0, r1, r2, r4, r5, r6, r7, lr}
	mov	r5, r0
	bls	.L19
.L23:
	mov	ip, #2
	.syntax unified
	sukima219:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L19:
	ldr	r3, .L24
	ldr	r6, [r3, r0, lsl #2]
	cbz	r6, .L18
	ldr	r3, .L24+4
	mov	r7, sp
	ldrb	r4, [r3, r0]	@ zero_extendqisi2
	mov	r0, r7
	bl	__furi_critical_enter
	cmp	r5, #22
	add	r4, r4, #1476395008
	bls	.L21
	ldr	r3, [r4]
	tst	r6, r3
	bne	.L23
	cmp	r5, #41
	bhi	.L21
	ldr	r3, [r4, #32]
	bics	r3, r6, r3
	bne	.L23
.L21:
	ldr	r3, [r4]
	orrs	r3, r3, r6
	str	r3, [r4]
	ldr	r3, [r4]
	ldm	r7, {r0, r1}
	bic	r3, r3, r6
	str	r3, [r4]
	add	sp, sp, #12
	@ sp needed
	pop	{r4, r5, r6, r7, lr}
	b	__furi_critical_exit
.L18:
	add	sp, sp, #12
	@ sp needed
	pop	{r4, r5, r6, r7, pc}
.L25:
	.align	2
.L24:
	.word	furi_hal_bus
	.word	furi_hal_bus_reset_offset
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
	push	{r0, r1, r2, r4, r5, r6, r7, lr}
	mov	r6, r0
	bls	.L27
.L30:
	mov	ip, #2
	.syntax unified
	sukima294:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L27:
	ldr	r3, .L34
	ldr	r5, [r3, r0, lsl #2]
	cbz	r5, .L26
	ldr	r3, .L34+4
	ldrb	r4, [r3, r0]	@ zero_extendqisi2
	mov	r7, sp
	add	r4, r4, #1476395008
	mov	r0, r7
	bl	__furi_critical_enter
	cmp	r6, #22
	ldr	r3, [r4]
	bls	.L29
	tst	r5, r3
	bne	.L30
	cmp	r6, #41
	bls	.L31
	ldr	r3, [r4]
	orrs	r3, r3, r5
	str	r3, [r4]
.L32:
	ldm	r7, {r0, r1}
	add	sp, sp, #12
	@ sp needed
	pop	{r4, r5, r6, r7, lr}
	b	__furi_critical_exit
.L31:
	ldr	r3, [r4, #32]
	bics	r3, r5, r3
	bne	.L30
	ldr	r3, [r4]
.L29:
	orrs	r3, r3, r5
	str	r3, [r4]
	ldr	r3, [r4, #32]
	bic	r3, r3, r5
	str	r3, [r4, #32]
	b	.L32
.L26:
	add	sp, sp, #12
	@ sp needed
	pop	{r4, r5, r6, r7, pc}
.L35:
	.align	2
.L34:
	.word	furi_hal_bus
	.word	furi_hal_bus_reset_offset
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
	mov	r4, r0
	bls	.L37
	mov	ip, #2
	.syntax unified
	sukima378:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L37:
	ldr	r3, .L43
	ldr	r5, [r3, r0, lsl #2]
	cbz	r5, .L40
	mov	r6, sp
	mov	r0, r6
	bl	__furi_critical_enter
	ldr	r3, .L43+4
	ldrb	r3, [r3, r4]	@ zero_extendqisi2
	add	r3, r3, #1476395008
	ldr	r2, [r3]
	tst	r5, r2
	bne	.L41
	cmp	r4, #41
	bhi	.L42
	ldr	r3, [r3, #32]
	bics	r5, r5, r3
	ite	eq
	moveq	r3, #1
	movne	r3, #0
.L39:
	ldm	r6, {r0, r1}
	mov	r4, r3
	bl	__furi_critical_exit
.L38:
	mov	r0, r4
	add	sp, sp, #8
	@ sp needed
	pop	{r4, r5, r6, pc}
.L41:
	movs	r3, #0
	b	.L39
.L42:
	movs	r3, #1
	b	.L39
.L40:
	movs	r4, #1
	b	.L38
.L44:
	.align	2
.L43:
	.word	furi_hal_bus
	.word	furi_hal_bus_reset_offset
	.size	furi_hal_bus_is_enabled, .-furi_hal_bus_is_enabled
	.section	.rodata.furi_hal_bus_reset_offset,"a"
	.type	furi_hal_bus_reset_offset, %object
	.size	furi_hal_bus_reset_offset, 44
furi_hal_bus_reset_offset:
	.ascii	"((((((,,,,,,,,,00000000888888888<<<@@@@@@@DD"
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
