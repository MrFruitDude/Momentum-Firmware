@ Main firmware build of targets/f7/furi_hal/furi_hal_gpio.c
@ hand-written: furi_hal_gpio_init_ex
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
	.file	"furi_hal_gpio.c"
	.text
	.section	.text.LL_EXTI_IsActiveFlag_0_31,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	LL_EXTI_IsActiveFlag_0_31, %function
LL_EXTI_IsActiveFlag_0_31:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	ldr	r3, .L2
	ldr	r3, [r3, #12]
	bics	r0, r0, r3
	ite	eq
	moveq	r0, #1
	movne	r0, #0
	bx	lr
.L3:
	.align	2
.L2:
	.word	1476397056
	.size	LL_EXTI_IsActiveFlag_0_31, .-LL_EXTI_IsActiveFlag_0_31
	.section	.rodata.furi_hal_gpio_get_pin_bit.str1.1,"aMS",%progbits,1
.LC0:
	.ascii	"Invalid argument\000"
	.section	.text.furi_hal_gpio_get_pin_bit,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	furi_hal_gpio_get_pin_bit, %function
furi_hal_gpio_get_pin_bit:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, lr}
	cbz	r0, .L5
	subs	r2, r0, #1
	tst	r2, r0
	beq	.L6
.L5:
	ldr	ip, .L10
	.syntax unified
	sukima39:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L6:
	pop	{r3, pc}
.L11:
	.align	2
.L10:
	.word	.LC0
	.size	furi_hal_gpio_get_pin_bit, .-furi_hal_gpio_get_pin_bit
	.section	.rodata.furi_hal_gpio_init_ex.str1.1,"aMS",%progbits,1
.LC1:
	.ascii	"Incorrect GpioPull\000"
@ void furi_hal_gpio_init_ex(const GpioPin* gpio, GpioMode mode, GpioPull pull, GpioSpeed speed,
@                            GpioAltFn alt_fn)
@
@ Same registers in the same order as the C version. Port, masks and shifts stay in
@ registers, and the mode for the register is calculated: (mode + 1) / 2.
@
@ r4 port, r5 bit of the pin, r6 mode, r7 pull, later 4 * (pin % 4), r8 speed, later the
@ interrupt source register, r9 pin number, r10 port number
@ after the critical section starts: r0 = 3 << r1, r1 = 2 * pin number
	.section	.rodata.str1.1,"aMS",%progbits,1
.Lgi_argument:
	.asciz	"Invalid argument"
.Lgi_pull:
	.asciz	"Incorrect GpioPull"

	.section	.text.furi_hal_gpio_init_ex,"ax",%progbits
	.align	3
	.global	furi_hal_gpio_init_ex
	.syntax unified
	.thumb
	.thumb_func
	.type	furi_hal_gpio_init_ex, %function
furi_hal_gpio_init_ex:
	push	{r4, r5, r6, r7, r8, r9, r10, lr}
	sub	sp, sp, #8
	mov	r6, r1
	mov	r7, r2
	mov	r8, r3
	ldr	r4, [r0]
	sub	r10, r4, #0x48000000	@ GPIOA, the ports are 0x400 apart
	ror	r10, r10, #10		@ low bits of a wrong address end up at the top
	cmp	r10, #7
	bhi	.Lgi_bad_argument
	sub	r3, r10, #5		@ there is no port F and G
	cmp	r3, #1
	bls	.Lgi_bad_argument
	ldrh	r5, [r0, #4]
	subs	r3, r5, #1
	blo	.Lgi_bad_argument	@ no pin
	tst	r5, r3			@ only one pin is allowed
	bne	.Lgi_bad_argument
	rbit	r9, r5
	clz	r9, r9
	mov	r0, sp
	bl	__furi_critical_enter

	movs	r0, #3
	lsl	r1, r9, #1
	lsls	r0, r0, r1
	cmp	r8, #3
	bhi	1f
	ldr	r2, [r4, #8]		@ OSPEEDR
	lsl	r3, r8, r1
	bics	r2, r2, r0
	orrs	r2, r2, r3
	str	r2, [r4, #8]
1:	cmp	r7, #2
	bhi	.Lgi_bad_pull
	ldr	r2, [r4, #12]		@ PUPDR
	lsl	r3, r7, r1
	bics	r2, r2, r0
	orrs	r2, r2, r3
	str	r2, [r4, #12]

	movw	r3, #0x0420		@ PWR_PUCRA, PWR_PDCRA comes after it
	movt	r3, #0x5800
	add	r3, r3, r10, lsl #3
	cmp	r7, #1
	beq	.Lgi_pull_up
	ldr	r2, [r3]
	bics	r2, r2, r5
	str	r2, [r3]
	ldr	r2, [r3, #4]
	bics	r2, r2, r5
	cmp	r7, #2
	it	eq
	orreq	r2, r2, r5
	str	r2, [r3, #4]

2:	movw	r3, #0x0008		@ SYSCFG_EXTICR
	movt	r3, #0x4001
	and	r7, r9, #3
	sub	r8, r9, r7
	add	r8, r8, r3
	lsls	r7, r7, #2
	cmp	r6, #5
	bhi	.Lgi_interrupt

	@ Switch the interrupt of the pin off if it is on and belongs to this port
	ldr	r2, [r8]
	lsrs	r2, r2, r7
	and	r2, r2, #15
	cmp	r2, r10
	bne	3f
	movw	r3, #0x0800		@ EXTI
	movt	r3, #0x5800
	ldr	r2, [r3, #0x80]		@ IMR1
	tst	r2, r5
	beq	3f
	ldr	r2, [r3, #0x80]
	bics	r2, r2, r5
	str	r2, [r3, #0x80]
	str	r5, [r3, #12]		@ PR1
	ldr	r2, [r3]		@ RTSR1
	bics	r2, r2, r5
	str	r2, [r3]
	ldr	r2, [r3, #4]		@ FTSR1
	bics	r2, r2, r5
	str	r2, [r3, #4]

3:	subs	r3, r6, #1
	cmp	r3, #3			@ input and analog have no output type
	bhi	5f
	cmp	r3, #2
	blo	4f
	lsrs	r3, r5, #8		@ AFR has 8 pins in each register
	it	ne
	movne	r3, #4
	add	r3, r3, r4
	and	r7, r9, #7
	lsls	r7, r7, #2
	movs	r2, #15
	lsl	r8, r2, r7
	ldr	r2, [r3, #0x20]
	bic	r2, r2, r8
	ldrb	r8, [sp, #40]		@ alt_fn
	lsl	r8, r8, r7
	orr	r2, r2, r8
	str	r2, [r3, #0x20]
4:	ldr	r2, [r4, #4]		@ OTYPER
	bics	r2, r2, r5
	lsls	r3, r6, #31		@ even modes are open drain
	it	pl
	orrpl	r2, r2, r5
	str	r2, [r4, #4]
5:	adds	r6, r6, #1
	lsrs	r6, r6, #1
	ldr	r2, [r4]		@ MODER
	lsls	r6, r6, r1
	bics	r2, r2, r0
	orrs	r2, r2, r6
	str	r2, [r4]
.Lgi_exit:
	pop	{r0, r1}
	pop	{r4, r5, r6, r7, r8, r9, r10, lr}
	b	__furi_critical_exit

.Lgi_pull_up:
	ldr	r2, [r3, #4]
	bics	r2, r2, r5
	str	r2, [r3, #4]
	ldr	r2, [r3]
	orrs	r2, r2, r5
	str	r2, [r3]
	b	2b

	@ Modes 6, 7, 8 are interrupts and 9, 10, 11 events: rising, falling, both
.Lgi_interrupt:
	ldr	r2, [r4]		@ MODER, 0 is input
	bics	r2, r2, r0
	str	r2, [r4]
	ldr	r2, [r8]
	movs	r3, #15
	lsls	r3, r3, r7
	bics	r2, r2, r3
	lsl	r3, r10, r7
	orrs	r2, r2, r3
	str	r2, [r8]
	cmp	r6, #11
	bhi	.Lgi_exit
	movw	r3, #0x0800		@ EXTI
	movt	r3, #0x5800
	cmp	r6, #7
	beq	7f
	cmp	r6, #10
	beq	7f
	cmp	r6, #9
	blo	6f
	ldr	r2, [r3, #0x84]		@ EMR1
	orrs	r2, r2, r5
	str	r2, [r3, #0x84]
6:	ldr	r2, [r3]		@ RTSR1
	orrs	r2, r2, r5
	str	r2, [r3]
	cmp	r6, #6
	beq	.Lgi_exit
	cmp	r6, #9
	beq	.Lgi_exit
7:	cmp	r6, #9
	blo	8f
	ldr	r2, [r3, #0x84]
	orrs	r2, r2, r5
	str	r2, [r3, #0x84]
8:	ldr	r2, [r3, #4]		@ FTSR1
	orrs	r2, r2, r5
	str	r2, [r3, #4]
	b	.Lgi_exit

.Lgi_bad_argument:
	movw	ip, #:lower16:.Lgi_argument
	movt	ip, #:upper16:.Lgi_argument
	bl	__furi_crash_implementation
.Lgi_bad_pull:
	movw	ip, #:lower16:.Lgi_pull
	movt	ip, #:upper16:.Lgi_pull
	bl	__furi_crash_implementation
	.size	furi_hal_gpio_init_ex, . - furi_hal_gpio_init_ex
	.section	.text.furi_hal_gpio_init,"ax",%progbits
	.align	1
	.global	furi_hal_gpio_init
	.syntax unified
	.thumb
	.thumb_func
	.type	furi_hal_gpio_init, %function
furi_hal_gpio_init:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	cmp	r1, #3
	push	{r0, r1, r4, lr}
	bne	.L49
.L51:
	mov	ip, #2
	.syntax unified
	sukima385:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L49:
	cmp	r1, #4
	beq	.L51
	movs	r4, #16
	str	r4, [sp]
	bl	furi_hal_gpio_init_ex
	add	sp, sp, #8
	@ sp needed
	pop	{r4, pc}
	.size	furi_hal_gpio_init, .-furi_hal_gpio_init
	.section	.text.furi_hal_gpio_init_simple,"ax",%progbits
	.align	1
	.global	furi_hal_gpio_init_simple
	.syntax unified
	.thumb
	.thumb_func
	.type	furi_hal_gpio_init_simple, %function
furi_hal_gpio_init_simple:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	movs	r3, #0
	mov	r2, r3
	b	furi_hal_gpio_init
	.size	furi_hal_gpio_init_simple, .-furi_hal_gpio_init_simple
	.section	.text.furi_hal_gpio_add_int_callback,"ax",%progbits
	.align	1
	.global	furi_hal_gpio_add_int_callback
	.syntax unified
	.thumb
	.thumb_func
	.type	furi_hal_gpio_add_int_callback, %function
furi_hal_gpio_add_int_callback:
	@ args = 0, pretend = 0, frame = 8
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r2, r4, r5, r6, r7, lr}
	mov	r5, r1
	mov	r7, r2
	mov	r4, r0
	cbnz	r0, .L54
.L63:
	mov	ip, #2
	.syntax unified
	sukima425:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L54:
	cmp	r1, #0
	beq	.L63
	mov	r6, sp
	mov	r0, r6
	bl	__furi_critical_enter
	ldrh	r0, [r4, #4]
	lsls	r4, r0, #31
	bmi	.L60
	movs	r3, #1
.L57:
	cmp	r3, #16
	beq	.L56
	asr	r1, r0, r3
	lsls	r1, r1, #31
	add	r2, r3, #1
	bpl	.L61
	uxtb	r3, r3
.L56:
	ldr	r4, .L64
	ldr	r2, [r4, r3, lsl #3]
	cmp	r2, #0
	bne	.L63
	str	r5, [r4, r3, lsl #3]
	add	r4, r4, r3, lsl #3
	str	r7, [r4, #4]
	bl	furi_hal_gpio_get_pin_bit
	ldr	r3, .L64+4
	ldr	r2, [r3, #128]
	orrs	r0, r0, r2
	str	r0, [r3, #128]
	ldm	r6, {r0, r1}
	add	sp, sp, #12
	@ sp needed
	pop	{r4, r5, r6, r7, lr}
	b	__furi_critical_exit
.L61:
	mov	r3, r2
	b	.L57
.L60:
	movs	r3, #0
	b	.L56
.L65:
	.align	2
.L64:
	.word	gpio_interrupt
	.word	1476397056
	.size	furi_hal_gpio_add_int_callback, .-furi_hal_gpio_add_int_callback
	.section	.text.furi_hal_gpio_enable_int_callback,"ax",%progbits
	.align	1
	.global	furi_hal_gpio_enable_int_callback
	.syntax unified
	.thumb
	.thumb_func
	.type	furi_hal_gpio_enable_int_callback, %function
furi_hal_gpio_enable_int_callback:
	@ args = 0, pretend = 0, frame = 8
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r2, r4, r5, lr}
	mov	r4, r0
	cbnz	r0, .L67
	mov	ip, #2
	.syntax unified
	sukima508:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L67:
	mov	r5, sp
	mov	r0, r5
	bl	__furi_critical_enter
	ldrh	r0, [r4, #4]
	bl	furi_hal_gpio_get_pin_bit
	ldr	r3, .L68
	ldr	r2, [r3, #128]
	orrs	r0, r0, r2
	str	r0, [r3, #128]
	ldm	r5, {r0, r1}
	add	sp, sp, #12
	@ sp needed
	pop	{r4, r5, lr}
	b	__furi_critical_exit
.L69:
	.align	2
.L68:
	.word	1476397056
	.size	furi_hal_gpio_enable_int_callback, .-furi_hal_gpio_enable_int_callback
	.section	.text.furi_hal_gpio_disable_int_callback,"ax",%progbits
	.align	1
	.global	furi_hal_gpio_disable_int_callback
	.syntax unified
	.thumb
	.thumb_func
	.type	furi_hal_gpio_disable_int_callback, %function
furi_hal_gpio_disable_int_callback:
	@ args = 0, pretend = 0, frame = 8
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r2, r4, r5, lr}
	mov	r4, r0
	cbnz	r0, .L71
	mov	ip, #2
	.syntax unified
	sukima549:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L71:
	mov	r5, sp
	mov	r0, r5
	bl	__furi_critical_enter
	ldrh	r0, [r4, #4]
	bl	furi_hal_gpio_get_pin_bit
	ldr	r3, .L72
	ldr	r2, [r3, #128]
	bic	r2, r2, r0
	str	r2, [r3, #128]
	str	r0, [r3, #12]
	ldm	r5, {r0, r1}
	add	sp, sp, #12
	@ sp needed
	pop	{r4, r5, lr}
	b	__furi_critical_exit
.L73:
	.align	2
.L72:
	.word	1476397056
	.size	furi_hal_gpio_disable_int_callback, .-furi_hal_gpio_disable_int_callback
	.section	.text.furi_hal_gpio_remove_int_callback,"ax",%progbits
	.align	1
	.global	furi_hal_gpio_remove_int_callback
	.syntax unified
	.thumb
	.thumb_func
	.type	furi_hal_gpio_remove_int_callback, %function
furi_hal_gpio_remove_int_callback:
	@ args = 0, pretend = 0, frame = 8
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r2, r4, r5, lr}
	mov	r4, r0
	cbnz	r0, .L75
	mov	ip, #2
	.syntax unified
	sukima591:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L75:
	mov	r5, sp
	mov	r0, r5
	bl	__furi_critical_enter
	ldrh	r4, [r4, #4]
	mov	r0, r4
	bl	furi_hal_gpio_get_pin_bit
	ldr	r3, .L81
	ldr	r2, [r3, #128]
	bic	r2, r2, r0
	str	r2, [r3, #128]
	str	r0, [r3, #12]
	lsls	r0, r4, #31
	bmi	.L79
	movs	r3, #1
.L77:
	cmp	r3, #16
	beq	.L76
	asr	r1, r4, r3
	lsls	r1, r1, #31
	add	r2, r3, #1
	bpl	.L80
	uxtb	r3, r3
.L76:
	ldr	r2, .L81+4
	movs	r1, #0
	str	r1, [r2, r3, lsl #3]
	add	r2, r2, r3, lsl #3
	str	r1, [r2, #4]
	ldm	r5, {r0, r1}
	add	sp, sp, #12
	@ sp needed
	pop	{r4, r5, lr}
	b	__furi_critical_exit
.L80:
	mov	r3, r2
	b	.L77
.L79:
	movs	r3, #0
	b	.L76
.L82:
	.align	2
.L81:
	.word	1476397056
	.word	gpio_interrupt
	.size	furi_hal_gpio_remove_int_callback, .-furi_hal_gpio_remove_int_callback
	.section	.text.EXTI0_IRQHandler,"ax",%progbits
	.align	1
	.global	EXTI0_IRQHandler
	.syntax unified
	.thumb
	.thumb_func
	.type	EXTI0_IRQHandler, %function
EXTI0_IRQHandler:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	movs	r0, #1
	bl	LL_EXTI_IsActiveFlag_0_31
	cbz	r0, .L83
	ldr	r3, .L90
	movs	r2, #1
	str	r2, [r3, #12]
	ldr	r3, .L90+4
	ldr	r2, [r3]
	cbz	r2, .L83
	ldr	r2, [r3]
	ldr	r0, [r3, #4]
	pop	{r4, lr}
	bx	r2	@ indirect register sibling call
.L83:
	pop	{r4, pc}
.L91:
	.align	2
.L90:
	.word	1476397056
	.word	gpio_interrupt
	.size	EXTI0_IRQHandler, .-EXTI0_IRQHandler
	.section	.text.EXTI1_IRQHandler,"ax",%progbits
	.align	1
	.global	EXTI1_IRQHandler
	.syntax unified
	.thumb
	.thumb_func
	.type	EXTI1_IRQHandler, %function
EXTI1_IRQHandler:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	movs	r0, #2
	bl	LL_EXTI_IsActiveFlag_0_31
	cbz	r0, .L92
	ldr	r3, .L99
	movs	r2, #2
	str	r2, [r3, #12]
	ldr	r3, .L99+4
	ldr	r2, [r3, #8]
	cbz	r2, .L92
	ldr	r2, [r3, #8]
	ldr	r0, [r3, #12]
	pop	{r4, lr}
	bx	r2	@ indirect register sibling call
.L92:
	pop	{r4, pc}
.L100:
	.align	2
.L99:
	.word	1476397056
	.word	gpio_interrupt
	.size	EXTI1_IRQHandler, .-EXTI1_IRQHandler
	.section	.text.EXTI2_IRQHandler,"ax",%progbits
	.align	1
	.global	EXTI2_IRQHandler
	.syntax unified
	.thumb
	.thumb_func
	.type	EXTI2_IRQHandler, %function
EXTI2_IRQHandler:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	movs	r0, #4
	bl	LL_EXTI_IsActiveFlag_0_31
	cbz	r0, .L101
	ldr	r3, .L108
	movs	r2, #4
	str	r2, [r3, #12]
	ldr	r3, .L108+4
	ldr	r2, [r3, #16]
	cbz	r2, .L101
	ldr	r2, [r3, #16]
	ldr	r0, [r3, #20]
	pop	{r4, lr}
	bx	r2	@ indirect register sibling call
.L101:
	pop	{r4, pc}
.L109:
	.align	2
.L108:
	.word	1476397056
	.word	gpio_interrupt
	.size	EXTI2_IRQHandler, .-EXTI2_IRQHandler
	.section	.text.EXTI3_IRQHandler,"ax",%progbits
	.align	1
	.global	EXTI3_IRQHandler
	.syntax unified
	.thumb
	.thumb_func
	.type	EXTI3_IRQHandler, %function
EXTI3_IRQHandler:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	movs	r0, #8
	bl	LL_EXTI_IsActiveFlag_0_31
	cbz	r0, .L110
	ldr	r3, .L117
	movs	r2, #8
	str	r2, [r3, #12]
	ldr	r3, .L117+4
	ldr	r2, [r3, #24]
	cbz	r2, .L110
	ldr	r2, [r3, #24]
	ldr	r0, [r3, #28]
	pop	{r4, lr}
	bx	r2	@ indirect register sibling call
.L110:
	pop	{r4, pc}
.L118:
	.align	2
.L117:
	.word	1476397056
	.word	gpio_interrupt
	.size	EXTI3_IRQHandler, .-EXTI3_IRQHandler
	.section	.text.EXTI4_IRQHandler,"ax",%progbits
	.align	1
	.global	EXTI4_IRQHandler
	.syntax unified
	.thumb
	.thumb_func
	.type	EXTI4_IRQHandler, %function
EXTI4_IRQHandler:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	movs	r0, #16
	bl	LL_EXTI_IsActiveFlag_0_31
	cbz	r0, .L119
	ldr	r3, .L126
	movs	r2, #16
	str	r2, [r3, #12]
	ldr	r3, .L126+4
	ldr	r2, [r3, #32]
	cbz	r2, .L119
	ldr	r2, [r3, #32]
	ldr	r0, [r3, #36]
	pop	{r4, lr}
	bx	r2	@ indirect register sibling call
.L119:
	pop	{r4, pc}
.L127:
	.align	2
.L126:
	.word	1476397056
	.word	gpio_interrupt
	.size	EXTI4_IRQHandler, .-EXTI4_IRQHandler
	.section	.text.EXTI9_5_IRQHandler,"ax",%progbits
	.align	1
	.global	EXTI9_5_IRQHandler
	.syntax unified
	.thumb
	.thumb_func
	.type	EXTI9_5_IRQHandler, %function
EXTI9_5_IRQHandler:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	movs	r0, #32
	bl	LL_EXTI_IsActiveFlag_0_31
	cbz	r0, .L130
	ldr	r3, .L159
	movs	r2, #32
	str	r2, [r3, #12]
	ldr	r3, .L159+4
	ldr	r2, [r3, #40]
	cbz	r2, .L130
	ldr	r2, [r3, #40]
	ldr	r0, [r3, #44]
	blx	r2
.L130:
	movs	r0, #64
	bl	LL_EXTI_IsActiveFlag_0_31
	cbz	r0, .L133
	ldr	r3, .L159
	movs	r2, #64
	str	r2, [r3, #12]
	ldr	r3, .L159+4
	ldr	r2, [r3, #48]
	cbz	r2, .L133
	ldr	r2, [r3, #48]
	ldr	r0, [r3, #52]
	blx	r2
.L133:
	movs	r0, #128
	bl	LL_EXTI_IsActiveFlag_0_31
	cbz	r0, .L136
	ldr	r3, .L159
	movs	r2, #128
	str	r2, [r3, #12]
	ldr	r3, .L159+4
	ldr	r2, [r3, #56]
	cbz	r2, .L136
	ldr	r2, [r3, #56]
	ldr	r0, [r3, #60]
	blx	r2
.L136:
	mov	r0, #256
	bl	LL_EXTI_IsActiveFlag_0_31
	cbz	r0, .L139
	ldr	r3, .L159
	mov	r2, #256
	str	r2, [r3, #12]
	ldr	r3, .L159+4
	ldr	r2, [r3, #64]
	cbz	r2, .L139
	ldr	r2, [r3, #64]
	ldr	r0, [r3, #68]
	blx	r2
.L139:
	mov	r0, #512
	bl	LL_EXTI_IsActiveFlag_0_31
	cbz	r0, .L128
	ldr	r3, .L159
	mov	r2, #512
	str	r2, [r3, #12]
	ldr	r3, .L159+4
	ldr	r2, [r3, #72]
	cbz	r2, .L128
	ldr	r2, [r3, #72]
	ldr	r0, [r3, #76]
	pop	{r4, lr}
	bx	r2	@ indirect register sibling call
.L128:
	pop	{r4, pc}
.L160:
	.align	2
.L159:
	.word	1476397056
	.word	gpio_interrupt
	.size	EXTI9_5_IRQHandler, .-EXTI9_5_IRQHandler
	.section	.text.EXTI15_10_IRQHandler,"ax",%progbits
	.align	1
	.global	EXTI15_10_IRQHandler
	.syntax unified
	.thumb
	.thumb_func
	.type	EXTI15_10_IRQHandler, %function
EXTI15_10_IRQHandler:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	mov	r0, #1024
	bl	LL_EXTI_IsActiveFlag_0_31
	cbz	r0, .L163
	ldr	r3, .L198
	mov	r2, #1024
	str	r2, [r3, #12]
	ldr	r3, .L198+4
	ldr	r2, [r3, #80]
	cbz	r2, .L163
	ldr	r2, [r3, #80]
	ldr	r0, [r3, #84]
	blx	r2
.L163:
	mov	r0, #2048
	bl	LL_EXTI_IsActiveFlag_0_31
	cbz	r0, .L166
	ldr	r3, .L198
	mov	r2, #2048
	str	r2, [r3, #12]
	ldr	r3, .L198+4
	ldr	r2, [r3, #88]
	cbz	r2, .L166
	ldr	r2, [r3, #88]
	ldr	r0, [r3, #92]
	blx	r2
.L166:
	mov	r0, #4096
	bl	LL_EXTI_IsActiveFlag_0_31
	cbz	r0, .L169
	ldr	r3, .L198
	mov	r2, #4096
	str	r2, [r3, #12]
	ldr	r3, .L198+4
	ldr	r2, [r3, #96]
	cbz	r2, .L169
	ldr	r2, [r3, #96]
	ldr	r0, [r3, #100]
	blx	r2
.L169:
	mov	r0, #8192
	bl	LL_EXTI_IsActiveFlag_0_31
	cbz	r0, .L172
	ldr	r3, .L198
	mov	r2, #8192
	str	r2, [r3, #12]
	ldr	r3, .L198+4
	ldr	r2, [r3, #104]
	cbz	r2, .L172
	ldr	r2, [r3, #104]
	ldr	r0, [r3, #108]
	blx	r2
.L172:
	mov	r0, #16384
	bl	LL_EXTI_IsActiveFlag_0_31
	cbz	r0, .L175
	ldr	r3, .L198
	mov	r2, #16384
	str	r2, [r3, #12]
	ldr	r3, .L198+4
	ldr	r2, [r3, #112]
	cbz	r2, .L175
	ldr	r2, [r3, #112]
	ldr	r0, [r3, #116]
	blx	r2
.L175:
	mov	r0, #32768
	bl	LL_EXTI_IsActiveFlag_0_31
	cbz	r0, .L161
	ldr	r3, .L198
	mov	r2, #32768
	str	r2, [r3, #12]
	ldr	r3, .L198+4
	ldr	r2, [r3, #120]
	cbz	r2, .L161
	ldr	r2, [r3, #120]
	ldr	r0, [r3, #124]
	pop	{r4, lr}
	bx	r2	@ indirect register sibling call
.L161:
	pop	{r4, pc}
.L199:
	.align	2
.L198:
	.word	1476397056
	.word	gpio_interrupt
	.size	EXTI15_10_IRQHandler, .-EXTI15_10_IRQHandler
	.section	.bss.gpio_interrupt,"aw",%nobits
	.align	2
	.type	gpio_interrupt, %object
	.size	gpio_interrupt, 128
gpio_interrupt:
	.space	128
