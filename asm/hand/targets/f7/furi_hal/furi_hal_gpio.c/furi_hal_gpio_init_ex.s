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
