@ Main firmware build of lib/bit_lib/bit_lib.c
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
	.file	"bit_lib.c"
	.text
	.section	.text.bit_lib_push_bit,"ax",%progbits
	.align	1
	.global	bit_lib_push_bit
	.syntax unified
	.thumb
	.thumb_func
	.type	bit_lib_push_bit, %function
bit_lib_push_bit:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, lr}
	mov	r3, r0
	subs	r5, r1, #1
	add	r1, r1, r0
.L2:
	adds	r3, r3, #1
	cmp	r1, r3
	bne	.L3
	ldrb	r3, [r0, r5]	@ zero_extendqisi2
	orr	r2, r2, r3, lsl #1
	strb	r2, [r0, r5]
	pop	{r4, r5, r6, pc}
.L3:
	ldrb	r4, [r3, #-1]	@ zero_extendqisi2
	ldrb	r6, [r3]	@ zero_extendqisi2
	lsls	r4, r4, #1
	orr	r4, r4, r6, lsr #7
	strb	r4, [r3, #-1]
	b	.L2
	.size	bit_lib_push_bit, .-bit_lib_push_bit
	.section	.text.bit_lib_set_bit,"ax",%progbits
	.align	1
	.global	bit_lib_set_bit
	.syntax unified
	.thumb
	.thumb_func
	.type	bit_lib_set_bit, %function
bit_lib_set_bit:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, lr}
	lsrs	r5, r1, #3
	mvns	r1, r1
	and	r1, r1, #7
	movs	r3, #1
	lsls	r3, r3, r1
	ldrb	r4, [r0, r5]	@ zero_extendqisi2
	uxtb	r3, r3
	cbz	r2, .L5
	orrs	r4, r4, r3
.L6:
	strb	r4, [r0, r5]
	pop	{r4, r5, pc}
.L5:
	bic	r4, r4, r3
	b	.L6
	.size	bit_lib_set_bit, .-bit_lib_set_bit
	.section	.text.bit_lib_set_bits,"ax",%progbits
	.align	1
	.global	bit_lib_set_bits
	.syntax unified
	.thumb
	.thumb_func
	.type	bit_lib_set_bits, %function
bit_lib_set_bits:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	cmp	r3, #8
	push	{r4, r5, r6, lr}
	mov	r5, r1
	mov	r6, r2
	bls	.L8
.L12:
	mov	ip, #2
	.syntax unified
	sukima77:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L8:
	cmp	r3, #0
	beq	.L12
	subs	r3, r3, #1
	uxtb	r4, r3
.L10:
	asr	r2, r6, r4
	subs	r4, r4, #1
	mov	r1, r5
	and	r2, r2, #1
	uxtb	r4, r4
	bl	bit_lib_set_bit
	cmp	r4, #255
	add	r5, r5, #1
	bne	.L10
	pop	{r4, r5, r6, pc}
	.size	bit_lib_set_bits, .-bit_lib_set_bits
	.section	.text.bit_lib_get_bit,"ax",%progbits
	.align	1
	.global	bit_lib_get_bit
	.syntax unified
	.thumb
	.thumb_func
	.type	bit_lib_get_bit, %function
bit_lib_get_bit:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	lsrs	r3, r1, #3
	mvns	r1, r1
	ldrb	r0, [r0, r3]	@ zero_extendqisi2
	and	r1, r1, #7
	asrs	r0, r0, r1
	and	r0, r0, #1
	bx	lr
	.size	bit_lib_get_bit, .-bit_lib_get_bit
	.section	.text.bit_lib_get_bits,"ax",%progbits
	.align	1
	.global	bit_lib_get_bits
	.syntax unified
	.thumb
	.thumb_func
	.type	bit_lib_get_bits, %function
bit_lib_get_bits:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	lsrs	r4, r1, #3
	ands	r1, r1, #7
	ldrb	r3, [r0, r4]	@ zero_extendqisi2
	rsb	r2, r2, #8
	bne	.L15
	asrs	r3, r3, r2
	uxtb	r0, r3
.L16:
	pop	{r4, pc}
.L15:
	add	r0, r0, r4
	rsb	r4, r1, #8
	ldrb	r0, [r0, #1]	@ zero_extendqisi2
	lsls	r3, r3, r1
	asrs	r0, r0, r4
	orrs	r0, r0, r3
	uxtb	r0, r0
	asrs	r0, r0, r2
	uxtb	r0, r0
	b	.L16
	.size	bit_lib_get_bits, .-bit_lib_get_bits
	.section	.text.bit_lib_get_bits_16,"ax",%progbits
	.align	1
	.global	bit_lib_get_bits_16
	.syntax unified
	.thumb
	.thumb_func
	.type	bit_lib_get_bits_16, %function
bit_lib_get_bits_16:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	cmp	r2, #8
	push	{r4, r5, r6, lr}
	mov	r5, r0
	mov	r6, r1
	mov	r4, r2
	bhi	.L18
	bl	bit_lib_get_bits
.L19:
	pop	{r4, r5, r6, pc}
.L18:
	movs	r2, #8
	bl	bit_lib_get_bits
	sub	r2, r4, #8
	lsl	r4, r0, r2
	add	r1, r6, #8
	uxtb	r2, r2
	mov	r0, r5
	bl	bit_lib_get_bits
	uxth	r4, r4
	orrs	r0, r0, r4
	uxth	r0, r0
	b	.L19
	.size	bit_lib_get_bits_16, .-bit_lib_get_bits_16
	.section	.text.bit_lib_get_bits_32,"ax",%progbits
	.align	1
	.global	bit_lib_get_bits_32
	.syntax unified
	.thumb
	.thumb_func
	.type	bit_lib_get_bits_32, %function
bit_lib_get_bits_32:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	cmp	r2, #8
	push	{r3, r4, r5, r6, r7, lr}
	mov	r6, r0
	mov	r7, r1
	mov	r4, r2
	bhi	.L21
	bl	bit_lib_get_bits
.L20:
	pop	{r3, r4, r5, r6, r7, pc}
.L21:
	movs	r2, #8
	bl	bit_lib_get_bits
	sub	r2, r4, #8
	cmp	r4, #16
	add	r1, r7, #8
	lsl	r5, r0, r2
	bhi	.L23
.L25:
	uxtb	r2, r2
	mov	r0, r6
	bl	bit_lib_get_bits
	orrs	r0, r0, r5
	b	.L20
.L23:
	movs	r2, #8
	mov	r0, r6
	bl	bit_lib_get_bits
	sub	r2, r4, #16
	lsl	r3, r0, r2
	cmp	r4, #24
	add	r1, r7, #16
	orr	r5, r5, r3
	bls	.L25
	movs	r2, #8
	mov	r0, r6
	bl	bit_lib_get_bits
	sub	r2, r4, #24
	lsl	r4, r0, r2
	add	r1, r7, #24
	uxtb	r2, r2
	mov	r0, r6
	bl	bit_lib_get_bits
	orrs	r0, r0, r5
	orrs	r0, r0, r4
	b	.L20
	.size	bit_lib_get_bits_32, .-bit_lib_get_bits_32
	.section	.text.bit_lib_get_bits_64,"ax",%progbits
	.align	1
	.global	bit_lib_get_bits_64
	.syntax unified
	.thumb
	.thumb_func
	.type	bit_lib_get_bits_64, %function
bit_lib_get_bits_64:
	@ args = 0, pretend = 0, frame = 16
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, r8, r9, r10, fp, lr}
	sub	sp, sp, #20
	cmp	r2, #8
	mov	r6, r0
	str	r1, [sp]
	mov	r9, r2
	bhi	.L27
	bl	bit_lib_get_bits
	movs	r5, #0
.L26:
	mov	r1, r5
	add	sp, sp, #20
	@ sp needed
	pop	{r4, r5, r6, r7, r8, r9, r10, fp, pc}
.L27:
	movs	r2, #8
	bl	bit_lib_get_bits
	ldr	r3, [sp]
	sub	r8, r9, #8
	cmp	r9, #16
	mov	r4, r0
	add	r1, r3, #8
	lsl	r10, r0, r8
	bhi	.L29
	uxtb	r2, r8
	mov	r0, r6
	bl	bit_lib_get_bits
	asr	r5, r10, #31
	orr	r0, r0, r10
	b	.L26
.L29:
	movs	r2, #8
	mov	r0, r6
	bl	bit_lib_get_bits
	ldr	r3, [sp]
	sub	r7, r9, #16
	cmp	r9, #24
	mov	r5, r0
	add	r1, r3, #16
	lsl	fp, r0, r7
	bhi	.L30
	uxtb	r2, r7
	mov	r0, r6
	bl	bit_lib_get_bits
	orr	fp, r10, fp
	asr	r5, fp, #31
	orr	r0, r0, fp
	b	.L26
.L30:
	movs	r2, #8
	mov	r0, r6
	bl	bit_lib_get_bits
	rsb	r8, r8, #32
	sub	r2, r9, #40
	lsl	r2, r4, r2
	lsr	r8, r4, r8
	rsb	r7, r7, #32
	sub	r4, r9, #48
	lsr	r7, r5, r7
	lsl	r4, r5, r4
	orrs	r4, r4, r7
	orr	r2, r2, r8
	orr	r5, r2, r4
	rsb	r7, r9, #56
	sub	r4, r9, #56
	lsl	r4, r0, r4
	lsr	r7, r0, r7
	ldr	r3, [sp]
	sub	r2, r9, #24
	orrs	r7, r7, r4
	orr	r10, r10, fp
	lsls	r0, r0, r2
	cmp	r9, #32
	add	r1, r3, #24
	orr	r4, r10, r0
	orr	r5, r5, r7
	bhi	.L31
	uxtb	r2, r2
	mov	r0, r6
	bl	bit_lib_get_bits
	orrs	r0, r0, r4
	b	.L26
.L31:
	movs	r2, #8
	mov	r0, r6
	bl	bit_lib_get_bits
	sub	r10, r9, #64
	ldr	r3, [sp]
	rsb	r7, r9, #64
	lsr	r7, r0, r7
	sub	r2, r9, #32
	lsl	r10, r0, r10
	cmp	r9, #40
	orr	r10, r10, r7
	add	r1, r3, #32
	lsl	r7, r0, r2
	bhi	.L32
	uxtb	r2, r2
	mov	r0, r6
	bl	bit_lib_get_bits
	orrs	r4, r4, r7
	orrs	r0, r0, r4
	orr	r5, r5, r10
	b	.L26
.L32:
	movs	r2, #8
	mov	r0, r6
	bl	bit_lib_get_bits
	sub	fp, r9, #72
	ldr	r3, [sp]
	rsb	ip, r9, #72
	sub	r2, r9, #40
	lsl	fp, r0, fp
	lsr	ip, r0, ip
	cmp	r9, #48
	add	r1, r3, #40
	orr	fp, fp, ip
	lsl	r8, r0, r2
	bhi	.L33
	uxtb	r2, r2
	mov	r0, r6
	bl	bit_lib_get_bits
	orrs	r4, r4, r7
	orr	r5, r5, r10
	orr	r4, r4, r8
	orrs	r0, r0, r4
	orr	r5, r5, fp
	b	.L26
.L33:
	movs	r2, #8
	mov	r0, r6
	bl	bit_lib_get_bits
	ldr	r3, [sp]
	sub	lr, r9, #80
	rsb	ip, r9, #80
	lsl	lr, r0, lr
	lsr	ip, r0, ip
	add	r1, r3, #48
	sub	r2, r9, #48
	orr	r3, lr, ip
	str	r3, [sp, #8]
	cmp	r9, #56
	lsl	r3, r0, r2
	str	r3, [sp, #4]
	bhi	.L34
	uxtb	r2, r2
	mov	r0, r6
	bl	bit_lib_get_bits
	orrs	r4, r4, r7
	ldr	r3, [sp, #4]
	orr	r4, r4, r8
	orrs	r4, r4, r3
	orr	r5, r5, r10
	ldr	r3, [sp, #8]
	orr	r5, r5, fp
	orrs	r0, r0, r4
.L35:
	orrs	r5, r5, r3
	b	.L26
.L34:
	movs	r2, #8
	mov	r0, r6
	bl	bit_lib_get_bits
	sub	ip, r9, #88
	rsb	r1, r9, #88
	lsl	ip, r0, ip
	lsr	r1, r0, r1
	orr	r3, ip, r1
	ldr	r1, [sp]
	sub	r2, r9, #56
	adds	r1, r1, #56
	mov	r9, r3
	lsl	r3, r0, r2
	uxtb	r2, r2
	mov	r0, r6
	str	r3, [sp, #12]
	orrs	r4, r4, r7
	bl	bit_lib_get_bits
	ldr	r3, [sp, #4]
	orr	r4, r4, r8
	orrs	r4, r4, r3
	orr	r5, r5, r10
	ldr	r3, [sp, #8]
	orr	r5, r5, fp
	orrs	r5, r5, r3
	ldr	r3, [sp, #12]
	orrs	r0, r0, r4
	orrs	r0, r0, r3
	mov	r3, r9
	b	.L35
	.size	bit_lib_get_bits_64, .-bit_lib_get_bits_64
	.global	__paritysi2
	.section	.rodata.bit_lib_test_parity_32.str1.1,"aMS",%progbits,1
.LC0:
	.ascii	"Unknown parity\000"
	.section	.text.bit_lib_test_parity_32,"ax",%progbits
	.align	1
	.global	bit_lib_test_parity_32
	.syntax unified
	.thumb
	.thumb_func
	.type	bit_lib_test_parity_32, %function
bit_lib_test_parity_32:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, lr}
	cbz	r1, .L37
	cmp	r1, #1
	beq	.L38
	ldr	ip, .L43
	.syntax unified
	sukima518:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L37:
	bl	__paritysi2
.L42:
	and	r0, r0, #1
	pop	{r3, pc}
.L38:
	bl	__paritysi2
	eor	r0, r0, #1
	b	.L42
.L44:
	.align	2
.L43:
	.word	.LC0
	.size	bit_lib_test_parity_32, .-bit_lib_test_parity_32
	.section	.text.bit_lib_test_parity,"ax",%progbits
	.align	1
	.global	bit_lib_test_parity
	.syntax unified
	.thumb
	.thumb_func
	.type	bit_lib_test_parity, %function
bit_lib_test_parity:
	@ args = 4, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, r6, r7, r8, r9, lr}
	ldrb	r6, [sp, #32]	@ zero_extendqisi2
	udiv	r7, r2, r6
	mov	r8, r0
	mov	r9, r3
	adds	r4, r6, r1
	movs	r5, #0
.L46:
	cmp	r5, r7
	bcs	.L63
	cmp	r9, #2
	beq	.L47
.L48:
	cmp	r9, #2
	bls	.L49
	cmp	r9, #3
	beq	.L50
	adds	r5, r5, #1
	cmp	r7, r5
	add	r4, r4, r6
	bhi	.L48
.L63:
	movs	r0, #1
	b	.L52
.L49:
	subs	r1, r4, r6
	mov	r2, r6
	mov	r0, r8
	bl	bit_lib_get_bits_32
	mov	r1, r9
	bl	bit_lib_test_parity_32
	cbnz	r0, .L53
.L52:
	pop	{r3, r4, r5, r6, r7, r8, r9, pc}
.L47:
	subs	r1, r4, #1
	mov	r0, r8
	bl	bit_lib_get_bit
	cbz	r0, .L62
	movs	r0, #0
	b	.L52
.L50:
	subs	r1, r4, #1
	mov	r0, r8
	bl	bit_lib_get_bit
	cmp	r0, #0
	beq	.L52
	adds	r5, r5, #1
	cmp	r5, r7
	add	r4, r4, r6
	bcc	.L50
	b	.L52
.L53:
	adds	r5, r5, #1
	cmp	r7, r5
	add	r4, r4, r6
	bhi	.L48
	b	.L52
.L62:
	adds	r5, r5, #1
	add	r4, r4, r6
	b	.L46
	.size	bit_lib_test_parity, .-bit_lib_test_parity
	.section	.text.bit_lib_add_parity,"ax",%progbits
	.align	1
	.global	bit_lib_add_parity
	.syntax unified
	.thumb
	.thumb_func
	.type	bit_lib_add_parity, %function
bit_lib_add_parity:
	@ args = 12, pretend = 0, frame = 32
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, r8, r9, r10, fp, lr}
	sub	sp, sp, #36
	strd	r0, r1, [sp, #8]
	ldrb	fp, [sp, #76]	@ zero_extendqisi2
	str	r3, [sp]
	movs	r5, #0
	ldrb	r3, [sp, #72]	@ zero_extendqisi2
	ldrb	r9, [sp, #80]	@ zero_extendqisi2
	str	r3, [sp, #16]
	mov	r4, r2
	mov	r8, r5
	mov	r7, r5
	add	r10, fp, #-1
.L65:
	ldr	r3, [sp, #16]
	cmp	r3, r5
	bgt	.L72
	mov	r0, r8
	add	sp, sp, #36
	@ sp needed
	pop	{r4, r5, r6, r7, r8, r9, r10, fp, pc}
.L66:
	lsls	r2, r3, #1
	ldr	r3, [sp, #24]
	ldr	r0, [sp, #8]
	adds	r1, r3, r6
	bl	bit_lib_get_bit
	ldr	r1, [sp, #4]
	orr	r3, r0, r2
	mov	r2, r0
	mov	r0, r4
	str	r3, [sp, #28]
	bl	bit_lib_set_bit
	ldr	r3, [sp, #28]
	adds	r6, r6, #1
.L71:
	ldr	r2, [sp, #20]
	cmp	r10, r6
	add	r2, r2, r6
	str	r2, [sp, #4]
	bgt	.L66
	cmp	fp, #0
	ldr	r1, [sp]
	ite	ne
	movne	r2, r10
	moveq	r2, #0
	adds	r6, r2, r1
	cmp	r9, #2
	add	r2, r2, #1
	add	r6, r6, r7
	add	r7, r7, r2
	beq	.L67
	cmp	r9, #3
	beq	.L68
	mov	r0, r3
	bl	__paritysi2
	subs	r2, r9, r0
	it	ne
	movne	r2, #1
	b	.L74
.L72:
	ldr	r2, [sp]
	adds	r2, r7, r2
	str	r2, [sp, #20]
	ldr	r2, [sp, #12]
	movs	r6, #0
	adds	r2, r5, r2
	mov	r3, r6
	str	r2, [sp, #24]
	b	.L71
.L67:
	lsrs	r3, r6, #3
	mvns	r6, r6
	movs	r2, #1
	and	r6, r6, #7
	lsl	r6, r2, r6
	ldrb	r2, [r4, r3]	@ zero_extendqisi2
	bic	r2, r2, r6
	strb	r2, [r4, r3]
.L70:
	add	r8, r8, fp
	add	r5, r5, r10
	b	.L65
.L68:
	movs	r2, #1
.L74:
	mov	r1, r6
	mov	r0, r4
	bl	bit_lib_set_bit
	b	.L70
	.size	bit_lib_add_parity, .-bit_lib_add_parity
	.section	.text.bit_lib_remove_bit_every_nth,"ax",%progbits
	.align	1
	.global	bit_lib_remove_bit_every_nth
	.syntax unified
	.thumb
	.thumb_func
	.type	bit_lib_remove_bit_every_nth, %function
bit_lib_remove_bit_every_nth:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r7, r8, r9, r10, fp, lr}
	mov	r8, r1
	movs	r1, #0
	mov	r10, r2
	mov	r7, r0
	mov	r9, r3
	mov	r4, r1
	mov	r2, r1
	mov	r5, r1
.L76:
	cmp	r10, r1
	bhi	.L78
	cbz	r4, .L75
	add	r1, r5, r8
	mov	r3, r4
	mov	r0, r7
	bl	bit_lib_set_bits
	add	r5, r5, r4
.L75:
	mov	r0, r5
	pop	{r4, r5, r7, r8, r9, r10, fp, pc}
.L78:
	add	fp, r1, #1
	udiv	r3, fp, r9
	mls	r3, r9, r3, fp
	cbz	r3, .L77
	add	r1, r1, r8
	mov	r0, r7
	bl	bit_lib_get_bit
	adds	r4, r4, #1
	uxtb	r4, r4
	orr	r0, r0, r2, lsl #1
	cmp	r4, #8
	uxtb	r2, r0
	bne	.L77
	mov	r3, r4
	add	r1, r5, r8
	mov	r0, r7
	movs	r4, #0
	bl	bit_lib_set_bits
	adds	r5, r5, #8
	mov	r2, r4
.L77:
	mov	r1, fp
	b	.L76
	.size	bit_lib_remove_bit_every_nth, .-bit_lib_remove_bit_every_nth
	.section	.text.bit_lib_copy_bits,"ax",%progbits
	.align	1
	.global	bit_lib_copy_bits
	.syntax unified
	.thumb
	.thumb_func
	.type	bit_lib_copy_bits, %function
bit_lib_copy_bits:
	@ args = 4, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, r6, r7, r8, r9, lr}
	ldr	r4, [sp, #32]
	mov	r6, r0
	mov	r7, r3
	adds	r5, r2, r4
	sub	r8, r1, r4
.L87:
	cmp	r4, r5
	bne	.L88
	pop	{r3, r4, r5, r6, r7, r8, r9, pc}
.L88:
	mov	r1, r4
	mov	r0, r7
	bl	bit_lib_get_bit
	add	r9, r8, r4
	mov	r2, r0
	mov	r1, r9
	mov	r0, r6
	bl	bit_lib_set_bit
	adds	r4, r4, #1
	b	.L87
	.size	bit_lib_copy_bits, .-bit_lib_copy_bits
	.section	.text.bit_lib_reverse_bits,"ax",%progbits
	.align	1
	.global	bit_lib_reverse_bits
	.syntax unified
	.thumb
	.thumb_func
	.type	bit_lib_reverse_bits, %function
bit_lib_reverse_bits:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, r8, r9, r10, lr}
	mov	r5, r0
	mov	r7, r1
	subs	r4, r2, #1
	movs	r6, #0
.L90:
	cmp	r6, r4
	bcc	.L91
	pop	{r4, r5, r6, r7, r8, r9, r10, pc}
.L91:
	add	r10, r6, r7
	mov	r1, r10
	mov	r0, r5
	bl	bit_lib_get_bit
	add	r9, r4, r7
	mov	r8, r0
	mov	r1, r9
	mov	r0, r5
	bl	bit_lib_get_bit
	mov	r1, r10
	mov	r2, r0
	mov	r0, r5
	bl	bit_lib_set_bit
	mov	r2, r8
	mov	r1, r9
	bl	bit_lib_set_bit
	adds	r6, r6, #1
	subs	r4, r4, #1
	b	.L90
	.size	bit_lib_reverse_bits, .-bit_lib_reverse_bits
	.global	__popcountsi2
	.section	.text.bit_lib_get_bit_count,"ax",%progbits
	.align	1
	.global	bit_lib_get_bit_count
	.syntax unified
	.thumb
	.thumb_func
	.type	bit_lib_get_bit_count, %function
bit_lib_get_bit_count:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, lr}
	bl	__popcountsi2
	uxtb	r0, r0
	pop	{r3, pc}
	.size	bit_lib_get_bit_count, .-bit_lib_get_bit_count
	.section	.rodata.bit_lib_print_bits.str1.1,"aMS",%progbits,1
.LC1:
	.ascii	"%u\000"
	.section	.text.bit_lib_print_bits,"ax",%progbits
	.align	1
	.global	bit_lib_print_bits
	.syntax unified
	.thumb
	.thumb_func
	.type	bit_lib_print_bits, %function
bit_lib_print_bits:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, r6, r7, lr}
	ldr	r7, .L96
	mov	r6, r0
	mov	r5, r1
	movs	r4, #0
.L94:
	cmp	r4, r5
	bne	.L95
	pop	{r3, r4, r5, r6, r7, pc}
.L95:
	mov	r1, r4
	mov	r0, r6
	bl	bit_lib_get_bit
	mov	r1, r0
	mov	r0, r7
	bl	printf
	adds	r4, r4, #1
	b	.L94
.L97:
	.align	2
.L96:
	.word	.LC1
	.size	bit_lib_print_bits, .-bit_lib_print_bits
	.section	.rodata.bit_lib_print_regions.str1.1,"aMS",%progbits,1
.LC2:
	.ascii	"\015\000"
	.section	.text.bit_lib_print_regions,"ax",%progbits
	.align	1
	.global	bit_lib_print_regions
	.syntax unified
	.thumb
	.thumb_func
	.type	bit_lib_print_regions, %function
bit_lib_print_regions:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, r6, r7, r8, r9, lr}
	mov	r6, r0
	mov	r7, r1
	mov	r0, r2
	mov	r1, r3
	mov	r8, r2
	mov	r5, r3
	bl	bit_lib_print_bits
	ldr	r0, .L112
	bl	puts
	movs	r4, #0
.L99:
	cmp	r4, r5
	beq	.L103
	mov	r3, r6
	movs	r0, #0
	b	.L104
.L102:
	ldr	r2, [r3, #4]
	cmp	r2, r4
	bhi	.L100
	ldr	r1, [r3, #8]
	add	r2, r2, r1
	cmp	r2, r4
	bls	.L100
	ldrb	r0, [r3]	@ zero_extendqisi2
.L111:
	bl	putchar
	adds	r4, r4, #1
	b	.L99
.L100:
	adds	r0, r0, #1
	adds	r3, r3, #12
.L104:
	cmp	r0, r7
	bne	.L102
	movs	r0, #32
	b	.L111
.L103:
	ldr	r0, .L112
	ldr	r9, .L112+4
	bl	puts
	movs	r4, #0
.L105:
	cmp	r4, r5
	beq	.L109
	mov	r3, r6
	movs	r0, #0
	b	.L110
.L108:
	ldr	r2, [r3, #4]
	cmp	r2, r4
	bhi	.L106
	ldr	r1, [r3, #8]
	add	r2, r2, r1
	cmp	r2, r4
	bls	.L106
	mov	r1, r4
	mov	r0, r8
	bl	bit_lib_get_bit
	mov	r1, r0
	mov	r0, r9
	bl	printf
.L107:
	adds	r4, r4, #1
	b	.L105
.L106:
	adds	r0, r0, #1
	adds	r3, r3, #12
.L110:
	cmp	r0, r7
	bne	.L108
	movs	r0, #32
	bl	putchar
	b	.L107
.L109:
	pop	{r3, r4, r5, r6, r7, r8, r9, lr}
	ldr	r0, .L112
	b	puts
.L113:
	.align	2
.L112:
	.word	.LC2
	.word	.LC1
	.size	bit_lib_print_regions, .-bit_lib_print_regions
	.section	.text.bit_lib_reverse_16_fast,"ax",%progbits
	.align	1
	.global	bit_lib_reverse_16_fast
	.syntax unified
	.thumb
	.thumb_func
	.type	bit_lib_reverse_16_fast, %function
bit_lib_reverse_16_fast:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	lsls	r3, r0, #15
	asrs	r2, r0, #13
	orr	r3, r3, r0, lsr #15
	and	r2, r2, #2
	orrs	r3, r3, r2
	asrs	r2, r0, #11
	and	r2, r2, #4
	orrs	r3, r3, r2
	asrs	r2, r0, #9
	and	r2, r2, #8
	orrs	r3, r3, r2
	asrs	r2, r0, #7
	and	r2, r2, #16
	orrs	r3, r3, r2
	asrs	r2, r0, #5
	and	r2, r2, #32
	orrs	r3, r3, r2
	asrs	r2, r0, #3
	and	r2, r2, #64
	orrs	r3, r3, r2
	asrs	r2, r0, #1
	and	r2, r2, #128
	orrs	r3, r3, r2
	lsls	r2, r0, #1
	and	r2, r2, #256
	orrs	r3, r3, r2
	lsls	r2, r0, #3
	and	r2, r2, #512
	orrs	r3, r3, r2
	lsls	r2, r0, #5
	and	r2, r2, #1024
	orrs	r3, r3, r2
	lsls	r2, r0, #7
	and	r2, r2, #2048
	orrs	r3, r3, r2
	lsls	r2, r0, #9
	and	r2, r2, #4096
	orrs	r3, r3, r2
	lsls	r2, r0, #11
	and	r2, r2, #8192
	lsls	r0, r0, #13
	orrs	r3, r3, r2
	and	r0, r0, #16384
	orrs	r0, r0, r3
	uxth	r0, r0
	bx	lr
	.size	bit_lib_reverse_16_fast, .-bit_lib_reverse_16_fast
	.section	.text.bit_lib_reverse_8_fast,"ax",%progbits
	.align	1
	.global	bit_lib_reverse_8_fast
	.syntax unified
	.thumb
	.thumb_func
	.type	bit_lib_reverse_8_fast, %function
bit_lib_reverse_8_fast:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	lsls	r3, r0, #4
	uxtb	r3, r3
	orr	r0, r3, r0, lsr #4
	asrs	r2, r0, #2
	lsls	r3, r0, #2
	and	r2, r2, #51
	and	r3, r3, #204
	orrs	r3, r3, r2
	asrs	r0, r3, #1
	lsls	r3, r3, #1
	and	r3, r3, #170
	and	r0, r0, #85
	orrs	r0, r0, r3
	bx	lr
	.size	bit_lib_reverse_8_fast, .-bit_lib_reverse_8_fast
	.section	.text.bit_lib_crc8,"ax",%progbits
	.align	1
	.global	bit_lib_crc8
	.syntax unified
	.thumb
	.thumb_func
	.type	bit_lib_crc8, %function
bit_lib_crc8:
	@ args = 12, pretend = 0, frame = 8
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r4, r5, r6, r7, r8, lr}
	ldrb	r8, [sp, #32]	@ zero_extendqisi2
	ldrb	r7, [sp, #36]	@ zero_extendqisi2
	strb	r3, [sp, #6]
	mov	r6, r2
	mov	r4, r0
	adds	r5, r0, r1
.L117:
	cmp	r5, r4
	bne	.L122
	cbz	r7, .L123
	movs	r2, #8
	movs	r1, #0
	add	r0, sp, #6
	bl	bit_lib_reverse_bits
.L123:
	ldrb	r3, [sp, #6]	@ zero_extendqisi2
	ldrb	r0, [sp, #40]	@ zero_extendqisi2
	eors	r0, r0, r3
	add	sp, sp, #8
	@ sp needed
	pop	{r4, r5, r6, r7, r8, pc}
.L122:
	ldrb	r3, [r4], #1	@ zero_extendqisi2
	strb	r3, [sp, #7]
	cmp	r8, #0
	beq	.L118
	movs	r2, #8
	movs	r1, #0
	add	r0, sp, #7
	bl	bit_lib_reverse_bits
.L118:
	ldrb	r2, [sp, #7]	@ zero_extendqisi2
	ldrb	r3, [sp, #6]	@ zero_extendqisi2
	eors	r3, r3, r2
	movs	r2, #8
.L121:
	tst	r3, #128
	lsl	r3, r3, #1
	it	ne
	eorne	r3, r3, r6
	subs	r2, r2, #1
	uxtb	r3, r3
	bne	.L121
	strb	r3, [sp, #6]
	b	.L117
	.size	bit_lib_crc8, .-bit_lib_crc8
	.section	.text.bit_lib_crc16,"ax",%progbits
	.align	1
	.global	bit_lib_crc16
	.syntax unified
	.thumb
	.thumb_func
	.type	bit_lib_crc16, %function
bit_lib_crc16:
	@ args = 12, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, r6, r7, r8, r9, lr}
	ldrb	r9, [sp, #32]	@ zero_extendqisi2
	ldrb	r8, [sp, #36]	@ zero_extendqisi2
	mov	r7, r2
	mov	r4, r3
	mov	r5, r0
	add	r1, r1, r0
.L132:
	cmp	r5, r1
	bne	.L136
	cmp	r8, #0
	beq	.L137
	mov	r0, r4
	bl	bit_lib_reverse_16_fast
	mov	r4, r0
.L137:
	ldrh	r3, [sp, #40]
	eor	r0, r4, r3
	uxth	r0, r0
	pop	{r3, r4, r5, r6, r7, r8, r9, pc}
.L136:
	ldrb	r0, [r5], #1	@ zero_extendqisi2
	cmp	r9, #0
	beq	.L133
	bl	bit_lib_reverse_16_fast
	ubfx	r0, r0, #8, #8
.L133:
	movs	r3, #7
.L135:
	asr	r6, r0, r3
	ubfx	r2, r4, #15, #1
	and	r6, r6, #1
	lsls	r4, r4, #1
	cmp	r2, r6
	uxth	r4, r4
	it	ne
	eorne	r4, r4, r7
	subs	r3, r3, #1
	bcs	.L135
	b	.L132
	.size	bit_lib_crc16, .-bit_lib_crc16
	.section	.text.bit_lib_num_to_bytes_be,"ax",%progbits
	.align	1
	.global	bit_lib_num_to_bytes_be
	.syntax unified
	.thumb
	.thumb_func
	.type	bit_lib_num_to_bytes_be, %function
bit_lib_num_to_bytes_be:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, lr}
	cbnz	r3, .L146
.L150:
	mov	ip, #2
	.syntax unified
	sukima1321:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L146:
	cmp	r2, #8
	bhi	.L150
.L147:
	subs	r2, r2, #1
	uxtb	r2, r2
	cmp	r2, #255
	bne	.L148
	pop	{r3, pc}
.L148:
	strb	r0, [r3, r2]
	lsrs	r0, r0, #8
	orr	r0, r0, r1, lsl #24
	lsrs	r1, r1, #8
	b	.L147
	.size	bit_lib_num_to_bytes_be, .-bit_lib_num_to_bytes_be
	.section	.text.bit_lib_num_to_bytes_le,"ax",%progbits
	.align	1
	.global	bit_lib_num_to_bytes_le
	.syntax unified
	.thumb
	.thumb_func
	.type	bit_lib_num_to_bytes_le, %function
bit_lib_num_to_bytes_le:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, r6, r7, lr}
	cbnz	r3, .L152
.L156:
	mov	ip, #2
	.syntax unified
	sukima1359:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L152:
	cmp	r2, #8
	bhi	.L156
	movs	r5, #0
	b	.L153
.L154:
	lsls	r4, r5, #3
	rsb	r7, r4, #32
	sub	r6, r4, #32
	lsl	r7, r1, r7
	lsr	r4, r0, r4
	orrs	r4, r4, r7
	lsr	r6, r1, r6
	orrs	r4, r4, r6
	strb	r4, [r3, r5]
	adds	r5, r5, #1
.L153:
	cmp	r2, r5
	bgt	.L154
	pop	{r3, r4, r5, r6, r7, pc}
	.size	bit_lib_num_to_bytes_le, .-bit_lib_num_to_bytes_le
	.section	.text.bit_lib_bytes_to_num_be,"ax",%progbits
	.align	1
	.global	bit_lib_bytes_to_num_be
	.syntax unified
	.thumb
	.thumb_func
	.type	bit_lib_bytes_to_num_be, %function
bit_lib_bytes_to_num_be:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	mov	r3, r0
	cbnz	r0, .L158
.L159:
	mov	ip, #2
	.syntax unified
	sukima1402:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L158:
	cmp	r1, #8
	bhi	.L159
	adds	r2, r0, r1
	movs	r0, #0
	mov	r1, r0
.L160:
	cmp	r3, r2
	bne	.L161
	pop	{r4, pc}
.L161:
	ldrb	r4, [r3], #1	@ zero_extendqisi2
	lsls	r1, r1, #8
	orr	r1, r1, r0, lsr #24
	orr	r0, r4, r0, lsl #8
	b	.L160
	.size	bit_lib_bytes_to_num_be, .-bit_lib_bytes_to_num_be
	.section	.text.bit_lib_bytes_to_num_le,"ax",%progbits
	.align	1
	.global	bit_lib_bytes_to_num_le
	.syntax unified
	.thumb
	.thumb_func
	.type	bit_lib_bytes_to_num_le, %function
bit_lib_bytes_to_num_le:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, r6, r7, lr}
	mov	r5, r1
	mov	r6, r0
	cbnz	r0, .L163
.L164:
	mov	ip, #2
	.syntax unified
	sukima1444:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L163:
	cmp	r1, #8
	bhi	.L164
	movs	r3, #0
	mov	r0, r3
	mov	r1, r3
.L165:
	cmp	r3, r5
	bne	.L166
	pop	{r3, r4, r5, r6, r7, pc}
.L166:
	ldrb	r4, [r6, r3]	@ zero_extendqisi2
	lsls	r7, r3, #3
	sub	r2, r7, #32
	rsb	ip, r7, #32
	lsl	r2, r4, r2
	lsr	ip, r4, ip
	orr	r2, r2, ip
	lsls	r4, r4, r7
	orrs	r0, r0, r4
	orrs	r1, r1, r2
	adds	r3, r3, #1
	b	.L165
	.size	bit_lib_bytes_to_num_le, .-bit_lib_bytes_to_num_le
	.section	.text.bit_lib_bytes_to_num_bcd,"ax",%progbits
	.align	1
	.global	bit_lib_bytes_to_num_bcd
	.syntax unified
	.thumb
	.thumb_func
	.type	bit_lib_bytes_to_num_bcd, %function
bit_lib_bytes_to_num_bcd:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, r6, r7, lr}
	mov	r3, r0
	cbnz	r0, .L168
.L174:
	mov	ip, #2
	.syntax unified
	sukima1493:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L168:
	cmp	r1, #9
	bhi	.L174
	movs	r0, #1
	strb	r0, [r2]
	movs	r0, #0
	adds	r5, r3, r1
	mov	ip, r0
	mov	r1, r0
	movs	r6, #10
.L170:
	cmp	r5, r3
	bne	.L173
	pop	{r3, r4, r5, r6, r7, pc}
.L173:
	ldrb	lr, [r3], #1	@ zero_extendqisi2
	cmp	lr, #159
	lsr	r4, lr, #4
	and	r7, lr, #15
	bhi	.L171
	cmp	r7, #9
	bls	.L172
.L171:
	strb	ip, [r2]
.L172:
	umull	r0, lr, r0, r6
	adds	r4, r4, r0
	mla	lr, r6, r1, lr
	adc	lr, lr, #0
	umull	r4, r1, r4, r6
	mla	r1, r6, lr, r1
	adds	r0, r7, r4
	adc	r1, r1, #0
	b	.L170
	.size	bit_lib_bytes_to_num_bcd, .-bit_lib_bytes_to_num_bcd
