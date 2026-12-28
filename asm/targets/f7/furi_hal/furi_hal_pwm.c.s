@ Main firmware build of targets/f7/furi_hal/furi_hal_pwm.c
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
	.file	"furi_hal_pwm.c"
	.text
	.section	.text.furi_hal_pwm_stop,"ax",%progbits
	.align	1
	.global	furi_hal_pwm_stop
	.syntax unified
	.thumb
	.thumb_func
	.type	furi_hal_pwm_stop, %function
furi_hal_pwm_stop:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	cmp	r0, #1
	push	{r3, lr}
	bne	.L2
	ldr	r0, .L5
	movs	r1, #5
	bl	furi_hal_gpio_init_simple
	movs	r0, #36
.L4:
	pop	{r3, lr}
	b	furi_hal_bus_disable
.L2:
	cmp	r0, #2
	bne	.L3
	ldr	r0, .L5+4
	movs	r1, #5
	bl	furi_hal_gpio_init_simple
	movs	r0, #34
	b	.L4
.L3:
	mov	ip, #0
	.syntax unified
	sukima33:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L6:
	.align	2
.L5:
	.word	gpio_ext_pa7
	.word	gpio_ext_pa4
	.size	furi_hal_pwm_stop, .-furi_hal_pwm_stop
	.section	.text.furi_hal_pwm_is_running,"ax",%progbits
	.align	1
	.global	furi_hal_pwm_is_running
	.syntax unified
	.thumb
	.thumb_func
	.type	furi_hal_pwm_is_running, %function
furi_hal_pwm_is_running:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	cmp	r0, #1
	push	{r3, lr}
	bne	.L8
	movs	r0, #36
.L10:
	pop	{r3, lr}
	b	furi_hal_bus_is_enabled
.L8:
	cmp	r0, #2
	bne	.L9
	movs	r0, #34
	b	.L10
.L9:
	mov	ip, #0
	.syntax unified
	sukima70:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
	.size	furi_hal_pwm_is_running, .-furi_hal_pwm_is_running
	.section	.text.furi_hal_pwm_set_params,"ax",%progbits
	.align	1
	.global	furi_hal_pwm_set_params
	.syntax unified
	.thumb
	.thumb_func
	.type	furi_hal_pwm_set_params, %function
furi_hal_pwm_set_params:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	cmp	r0, #1
	ldr	r3, .L21
	udiv	r3, r3, r1
	push	{r4, r5, r6, lr}
	bne	.L12
	lsrs	r0, r3, #16
	adds	r1, r0, #1
	udiv	r3, r3, r1
	movs	r1, #100
	muls	r2, r3, r2
	udiv	r2, r2, r1
	ldr	r1, .L21+4
	subs	r3, r3, #1
	str	r0, [r1, #40]
	str	r3, [r1, #44]
	str	r2, [r1, #52]
.L11:
	pop	{r4, r5, r6, pc}
.L12:
	cmp	r0, #2
	bne	.L14
	movs	r4, #0
.L16:
	lsr	r0, r3, r4
	cmp	r0, #65536
	bcc	.L18
	adds	r4, r4, #1
	cmp	r4, #8
	bne	.L16
	movs	r5, #1
	movs	r4, #0
	mov	r0, #32768
	udiv	r0, r0, r1
.L15:
	ldr	r3, .L21+8
	ldr	r6, .L21+12
	ldr	r1, [r3, #12]
	ldr	r4, [r6, r4, lsl #2]
	bic	r1, r1, #3584
	orrs	r1, r1, r4
	str	r1, [r3, #12]
	ldr	r1, [r3, #24]
	ldr	r4, .L21+16
	ands	r1, r1, r4
	orrs	r1, r1, r0
	str	r1, [r3, #24]
	ldr	r1, [r3, #20]
	ands	r1, r1, r4
	muls	r2, r0, r2
	movs	r0, #100
	udiv	r2, r2, r0
	orrs	r2, r2, r1
	str	r2, [r3, #20]
	mov	r3, #1476395008
	ldr	r2, [r3, #136]
	cbz	r5, .L17
	orr	r2, r2, #3145728
.L20:
	str	r2, [r3, #136]
	b	.L11
.L18:
	movs	r5, #0
	b	.L15
.L17:
	bic	r2, r2, #3145728
	b	.L20
.L14:
	mov	ip, #0
	.syntax unified
	sukima166:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L22:
	.align	2
.L21:
	.word	64000000
	.word	1073818624
	.word	1073779712
	.word	lptim_psc_table
	.word	-65536
	.size	furi_hal_pwm_set_params, .-furi_hal_pwm_set_params
	.section	.text.furi_hal_pwm_start,"ax",%progbits
	.align	1
	.global	furi_hal_pwm_start
	.syntax unified
	.thumb
	.thumb_func
	.type	furi_hal_pwm_start, %function
furi_hal_pwm_start:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	cmp	r0, #1
	push	{r0, r1, r2, r4, r5, r6, r7, lr}
	mov	r5, r0
	mov	r6, r1
	mov	r7, r2
	bne	.L24
	movs	r3, #3
	ldr	r4, .L27
	str	r0, [sp]
	mov	r1, r3
	movs	r2, #0
	ldr	r0, .L27+4
	bl	furi_hal_gpio_init_ex
	movs	r0, #36
	bl	furi_hal_bus_enable
	ldr	r3, [r4]
	ldr	r2, .L27+8
	bic	r3, r3, #112
	str	r3, [r4]
	movs	r3, #0
	str	r3, [r4, #48]
	ldr	r3, [r4]
	bic	r3, r3, #768
	str	r3, [r4]
	ldr	r3, [r4, #8]
	bic	r3, r3, #81920
	bic	r3, r3, #7
	str	r3, [r4, #8]
	ldr	r3, [r4]
	orr	r3, r3, #128
	str	r3, [r4]
	ldr	r3, [r2, #3096]
	orr	r3, r3, #8
	str	r3, [r2, #3096]
	ldr	r3, [r2, #3096]
	bic	r3, r3, #65536
	bic	r3, r3, #115
	orr	r3, r3, #96
	str	r3, [r2, #3096]
	ldr	r3, [r4, #32]
	bic	r3, r3, #8
	str	r3, [r4, #32]
	ldr	r3, [r2, #3096]
	bic	r3, r3, #4
	str	r3, [r2, #3096]
	ldr	r3, [r4, #32]
	orr	r3, r3, #4
	str	r3, [r4, #32]
	ldr	r3, [r4, #68]
	orr	r3, r3, #32768
	str	r3, [r4, #68]
	mov	r2, r7
	mov	r1, r6
	mov	r0, r5
	bl	furi_hal_pwm_set_params
	ldr	r3, [r4]
	orr	r3, r3, #1
	str	r3, [r4]
.L23:
	add	sp, sp, #12
	@ sp needed
	pop	{r4, r5, r6, r7, pc}
.L24:
	cmp	r0, #2
	bne	.L26
	movs	r3, #14
	str	r3, [sp]
	movs	r3, #3
	ldr	r4, .L27+12
	ldr	r0, .L27+16
	mov	r1, r3
	movs	r2, #0
	bl	furi_hal_gpio_init_ex
	movs	r0, #34
	bl	furi_hal_bus_enable
	ldr	r3, [r4, #12]
	mov	r2, #1476395008
	orr	r3, r3, #4194304
	str	r3, [r4, #12]
	ldr	r3, [r2, #136]
	bic	r3, r3, #3145728
	str	r3, [r2, #136]
	ldr	r3, [r4, #12]
	bic	r3, r3, #1
	str	r3, [r4, #12]
	ldr	r3, [r4, #12]
	bic	r3, r3, #3145728
	orr	r3, r3, #2097152
	str	r3, [r4, #12]
	ldr	r3, [r4, #12]
	bic	r3, r3, #8388608
	str	r3, [r4, #12]
	ldr	r3, [r4, #16]
	orr	r3, r3, #1
	str	r3, [r4, #16]
	mov	r2, r7
	mov	r1, r6
	mov	r0, r5
	bl	furi_hal_pwm_set_params
	ldr	r3, [r4, #16]
	bic	r3, r3, #6
	orr	r3, r3, #4
	str	r3, [r4, #16]
	b	.L23
.L26:
	mov	ip, #0
	.syntax unified
	sukima302:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L28:
	.align	2
.L27:
	.word	1073818624
	.word	gpio_ext_pa7
	.word	1073815552
	.word	1073779712
	.word	gpio_ext_pa4
	.size	furi_hal_pwm_start, .-furi_hal_pwm_start
	.global	lptim_psc_table
	.section	.rodata.lptim_psc_table,"a"
	.align	2
	.type	lptim_psc_table, %object
	.size	lptim_psc_table, 32
lptim_psc_table:
	.word	0
	.word	512
	.word	1024
	.word	1536
	.word	2048
	.word	2560
	.word	3072
	.word	3584
