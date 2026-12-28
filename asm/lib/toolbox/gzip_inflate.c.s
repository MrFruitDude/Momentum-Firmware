@ Main firmware build of lib/toolbox/gzip_inflate.c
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
	.file	"gzip_inflate.c"
	.text
	.section	.text.inflate_refill_slow,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	inflate_refill_slow, %function
inflate_refill_slow:
	@ args = 16, pretend = 8, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	sub	sp, sp, #8
	push	{r3, r4, r5, r6, r7, r8, r9, lr}
	mov	r5, r1
	add	r1, sp, #32
	stm	r1, {r2, r3}
	ldrd	r8, r7, [sp, #40]
	mov	r6, r0
	mov	r4, r2
	mov	r9, r3
.L2:
	cmp	r7, #15
	bhi	.L5
	cmp	r4, r9
	bne	.L3
	ldrb	r3, [r5, #33]	@ zero_extendqisi2
	cbz	r3, .L4
.L6:
	movs	r3, #1
	strb	r3, [r5, #33]
.L5:
	mov	r0, r6
	strd	r4, r9, [r6]
	strd	r8, r7, [r6, #8]
	pop	{r3, r4, r5, r6, r7, r8, r9, lr}
	add	sp, sp, #8
	bx	lr
.L4:
	ldrd	r1, r2, [r5, #24]
	ldr	r3, [r5, #16]
	ldr	r0, [r5, #20]
	blx	r3
	cmp	r0, #0
	ble	.L6
	ldr	r4, [r5, #24]
	add	r9, r4, r0
.L3:
	ldrb	r3, [r4], #1	@ zero_extendqisi2
	lsls	r3, r3, r7
	orr	r8, r8, r3
	adds	r7, r7, #8
	b	.L2
	.size	inflate_refill_slow, .-inflate_refill_slow
	.section	.text.inflate_read_bits,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	inflate_read_bits, %function
inflate_read_bits:
	@ args = 0, pretend = 0, frame = 16
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, lr}
	mov	r4, r0
	mov	r6, r1
	ldm	r0, {r0, r1, r2, r3}
	sub	sp, sp, #28
	add	r5, sp, #8
	cmp	r3, #15
	stm	r5, {r0, r1, r2, r3}
	bgt	.L9
	cmp	r3, #0
	blt	.L10
	subs	r7, r1, r0
	cmp	r7, #1
	ble	.L10
	ldrh	r5, [r0], #2	@ unaligned
	lsls	r5, r5, r3
	orrs	r2, r2, r5
	adds	r3, r3, #16
.L9:
	strd	r0, r1, [r4]
	mov	r0, #-1
	lsls	r0, r0, r6
	lsr	r1, r2, r6
	subs	r3, r3, r6
	bic	r0, r2, r0
	str	r1, [r4, #8]
	str	r3, [r4, #12]
	add	sp, sp, #28
	@ sp needed
	pop	{r4, r5, r6, r7, pc}
.L10:
	add	r3, sp, #24
	ldmdb	r3, {r0, r1}
	stm	sp, {r0, r1}
	mov	r1, r4
	ldm	r5, {r2, r3}
	mov	r0, r5
	bl	inflate_refill_slow
	ldrd	r0, r1, [sp, #8]
	ldrd	r2, r3, [sp, #16]
	b	.L9
	.size	inflate_read_bits, .-inflate_read_bits
	.section	.text.code_table_search,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	code_table_search, %function
code_table_search:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	.syntax unified
	rbit r1, r1
	.thumb
	.syntax unified
	ldr	r3, [r0, #8]
	lsrs	r1, r1, #17
	adds	r3, r3, #1
	add	r2, r0, #12
.L12:
	cmp	r3, #15
	bls	.L15
	ldr	r0, .L16
	b	.L11
.L15:
	ldrh	r4, [r2, r3, lsl #1]
	cmp	r4, r1
	bls	.L13
	rsb	r2, r3, #15
	lsrs	r1, r1, r2
	add	r2, r0, r3, lsl #1
	ldrsh	r2, [r2, #44]
	add	r1, r1, r2
	ldr	r2, [r0, #4]
	ldrh	r2, [r2, r1, lsl #1]
	orr	r0, r3, r2, lsl #4
.L11:
	pop	{r4, pc}
.L13:
	adds	r3, r3, #1
	b	.L12
.L17:
	.align	2
.L16:
	.word	1048560
	.size	code_table_search, .-code_table_search
	.section	.text.inflate_copy,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	inflate_copy, %function
inflate_copy:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	movs	r3, #0
.L19:
	subs	r4, r2, r3
	cmp	r4, #3
	bhi	.L20
	bic	r3, r2, #3
	add	r1, r1, r3
	and	r2, r2, #3
	subs	r3, r3, #1
	add	r0, r0, r3
	add	r2, r2, r1
.L21:
	cmp	r1, r2
	bne	.L22
	pop	{r4, pc}
.L20:
	ldr	r4, [r1, r3]	@ unaligned
	str	r4, [r0, r3]	@ unaligned
	adds	r3, r3, #4
	b	.L19
.L22:
	ldrb	r3, [r1], #1	@ zero_extendqisi2
	strb	r3, [r0, #1]!
	b	.L21
	.size	inflate_copy, .-inflate_copy
	.section	.text.code_table_build,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	code_table_build, %function
code_table_build:
	@ args = 0, pretend = 0, frame = 64
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, lr}
	sub	sp, sp, #68
	mov	r6, r1
	mov	r5, r2
	mov	r4, r0
	movs	r2, #32
	movs	r1, #0
	mov	r0, sp
	bl	memset
	mov	r2, r6
	adds	r0, r5, r6
.L24:
	cmp	r2, r0
	bne	.L25
	movs	r3, #0
	strh	r3, [sp, #34]	@ movhi
	strh	r3, [r4, #46]	@ movhi
	ldrh	r3, [sp, #2]
	cmp	r3, #2
	bhi	.L26
	movs	r2, #1
	add	r0, r4, #12
	mov	r7, r3
	add	ip, sp, #32
	mov	lr, r2
.L27:
	rsb	r1, r2, #15
	adds	r2, r2, #1
	lsl	r1, r3, r1
	cmp	r2, #16
	strh	r1, [r0, #2]!	@ movhi
	bne	.L29
	ldr	r3, [r4, #8]
	ldr	r0, [r4]
	movs	r2, #2
	movs	r1, #0
	lsls	r2, r2, r3
	bl	memset
	movs	r1, #0
	mov	ip, #1
.L30:
	cmp	r1, r5
	bne	.L35
	movs	r0, #1
	b	.L28
.L25:
	ldrb	r3, [r2], #1	@ zero_extendqisi2
	add	r1, sp, #64
	add	r3, r1, r3, lsl #1
	ldrh	r1, [r3, #-64]
	adds	r1, r1, #1
	strh	r1, [r3, #-64]	@ movhi
	b	.L24
.L29:
	lsls	r3, r3, #1
	uxth	r1, r3
	strh	r1, [ip, r2, lsl #1]	@ movhi
	subs	r1, r7, r1
	strh	r1, [r0, #34]	@ movhi
	ldrh	r1, [sp, r2, lsl #1]
	add	r3, r3, r1
	add	r7, r7, r1
	lsl	r1, lr, r2
	cmp	r1, r3
	bcs	.L27
.L26:
	movs	r0, #0
.L28:
	add	sp, sp, #68
	@ sp needed
	pop	{r4, r5, r6, r7, pc}
.L35:
	ldrb	r0, [r6, r1]	@ zero_extendqisi2
	cbnz	r0, .L31
.L32:
	adds	r1, r1, #1
	b	.L30
.L31:
	add	r3, sp, #64
	add	r2, r3, r0, lsl #1
	ldrh	r3, [r2, #-32]
	adds	r7, r3, #1
	strh	r7, [r2, #-32]	@ movhi
	add	r7, r4, r0, lsl #1
	uxth	r2, r1
	ldrsh	lr, [r7, #44]
	ldr	r7, [r4, #4]
	add	lr, lr, r3
	strh	r2, [r7, lr, lsl #1]	@ movhi
	ldr	r7, [r4, #8]
	cmp	r7, r0
	bcc	.L32
	.syntax unified
	rbit r3, r3
	.thumb
	.syntax unified
	rsb	lr, r0, #32
	orr	r2, r0, r2, lsl #4
	lsr	r3, r3, lr
	uxth	r2, r2
	lsl	lr, ip, r7
	lsl	r0, ip, r0
.L33:
	cmp	lr, r3
	bls	.L32
	ldr	r7, [r4]
	strh	r2, [r7, r3, lsl #1]	@ movhi
	add	r3, r3, r0
	b	.L33
	.size	code_table_build, .-code_table_build
	.section	.text.inflate_load_fixed_codes,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	inflate_load_fixed_codes, %function
inflate_load_fixed_codes:
	@ args = 0, pretend = 0, frame = 288
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	sub	sp, sp, #288
	mov	r4, r0
	movs	r2, #144
	movs	r1, #8
	mov	r0, sp
	bl	memset
	movs	r2, #112
	movs	r1, #9
	add	r0, sp, #144
	bl	memset
	movs	r2, #24
	movs	r1, #7
	add	r0, sp, #256
	bl	memset
	mov	r3, #134744072
	mov	r2, #288
	mov	r1, sp
	add	r0, r4, #44
	strd	r3, r3, [sp, #280]
	bl	code_table_build
	cbz	r0, .L37
	movs	r2, #32
	movs	r1, #5
	mov	r0, sp
	bl	memset
	movs	r2, #32
	mov	r1, sp
	add	r0, r4, #120
	bl	code_table_build
.L37:
	add	sp, sp, #288
	@ sp needed
	pop	{r4, pc}
	.size	inflate_load_fixed_codes, .-inflate_load_fixed_codes
	.section	.text.inflate_load_dynamic_codes,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	inflate_load_dynamic_codes, %function
inflate_load_dynamic_codes:
	@ args = 0, pretend = 0, frame = 344
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, r8, r9, r10, fp, lr}
	movs	r1, #5
	sub	sp, sp, #356
	mov	r4, r0
	bl	inflate_read_bits
	movs	r1, #5
	mov	r6, r0
	mov	r0, r4
	bl	inflate_read_bits
	movs	r1, #4
	mov	r9, r0
	mov	r0, r4
	bl	inflate_read_bits
	add	r7, sp, #32
	adds	r5, r0, #4
	movs	r2, #19
	movs	r1, #0
	mov	r0, r7
	bl	memset
	ldr	r10, .L66
	mov	r8, #0
.L42:
	cmp	r8, r5
	bcc	.L43
	add	r10, r4, #44
	movs	r2, #19
	mov	r1, r7
	mov	r0, r10
	bl	code_table_build
	cmp	r0, #0
	beq	.L44
	addw	r6, r6, #257
	add	r9, r9, #1
	add	fp, r6, r9
	mov	r8, #0
	add	r5, sp, #16
.L45:
	cmp	r8, fp
	bcc	.L56
	mov	r2, r6
	mov	r1, r7
	mov	r0, r10
	bl	code_table_build
	cbz	r0, .L57
	mov	r2, r9
	adds	r1, r7, r6
	add	r0, r4, #120
	bl	code_table_build
.L57:
	and	r0, r0, #1
	b	.L46
.L43:
	movs	r1, #3
	mov	r0, r4
	bl	inflate_read_bits
	ldrb	r3, [r10], #1	@ zero_extendqisi2
	add	r8, r8, #1
	strb	r0, [r7, r3]
	b	.L42
.L56:
	ldm	r4, {r0, r1, r2, r3}
	cmp	r3, #15
	stm	r5, {r0, r1, r2, r3}
	mov	ip, r1
	mov	r1, r2
	bgt	.L47
	cmp	r3, #0
	blt	.L48
	sub	r2, ip, r0
	cmp	r2, #1
	ble	.L48
	ldrh	r2, [r0], #2	@ unaligned
	lsls	r2, r2, r3
	orrs	r1, r1, r2
	adds	r3, r3, #16
.L47:
	strd	r0, ip, [r4]
	strd	r1, r3, [r4, #8]
	uxtb	r2, r1
	ldr	r0, [r4, #44]
	ldrh	r0, [r0, r2, lsl #1]
	lsls	r2, r0, #28
	bne	.L50
	mov	r0, r10
	strd	r1, r3, [sp, #8]
	bl	code_table_search
	ldrd	r1, r3, [sp, #8]
.L50:
	and	r2, r0, #15
	lsrs	r1, r1, r2
	cmp	r0, #255
	sub	r2, r3, r2
	str	r1, [r4, #8]
	str	r2, [r4, #12]
	lsr	r3, r0, #4
	bhi	.L51
	cmp	r2, #0
	uxtb	r3, r3
	blt	.L44
	movs	r2, #1
.L52:
	add	r0, r7, r8
	mov	r1, r3
	str	r2, [sp, #8]
	bl	memset
	ldr	r2, [sp, #8]
	add	r8, r8, r2
	b	.L45
.L48:
	add	r3, sp, #24
	ldm	r3, {r0, r1}
	stm	sp, {r0, r1}
	mov	r1, r4
	ldm	r5, {r2, r3}
	mov	r0, r5
	bl	inflate_refill_slow
	ldrd	r0, ip, [r5]
	ldrd	r1, r3, [r5, #8]
	b	.L47
.L51:
	cmp	r3, #16
	bne	.L53
	cmp	r8, #0
	beq	.L44
	add	r3, r7, r8
	movs	r1, #2
	ldrb	r3, [r3, #-1]	@ zero_extendqisi2
	str	r3, [sp, #8]
	mov	r0, r4
	bl	inflate_read_bits
	ldr	r3, [sp, #8]
	adds	r2, r0, #3
.L54:
	ldr	r1, [r4, #12]
	cmp	r1, #0
	blt	.L44
	sub	r1, fp, r8
	cmp	r1, r2
	bcs	.L52
.L44:
	movs	r0, #0
.L46:
	add	sp, sp, #356
	@ sp needed
	pop	{r4, r5, r6, r7, r8, r9, r10, fp, pc}
.L53:
	cmp	r3, #17
	bne	.L55
	movs	r1, #3
	mov	r0, r4
	bl	inflate_read_bits
	adds	r2, r0, #3
.L65:
	movs	r3, #0
	b	.L54
.L55:
	cmp	r3, #18
	bne	.L44
	movs	r1, #7
	mov	r0, r4
	bl	inflate_read_bits
	add	r2, r0, #11
	b	.L65
.L67:
	.align	2
.L66:
	.word	order.0
	.size	inflate_load_dynamic_codes, .-inflate_load_dynamic_codes
	.section	.text.gzip_inflate_alloc,"ax",%progbits
	.align	1
	.global	gzip_inflate_alloc
	.syntax unified
	.thumb
	.thumb_func
	.type	gzip_inflate_alloc, %function
gzip_inflate_alloc:
	@ args = 4, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, r8, lr}
	mov	r7, r1
	mov	r8, r2
	mov	r6, r3
	mov	r5, r0
	cbnz	r0, .L69
.L73:
	mov	ip, #2
	.syntax unified
	sukima657:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L69:
	cmp	r1, #0
	beq	.L73
	cmp	r3, #0
	beq	.L73
	addw	r0, r0, #1420
	bl	malloc
	ldr	r3, [sp, #24]
	str	r3, [r0, #20]
	add	r3, r0, #196
	str	r3, [r0, #44]
	movs	r3, #8
	str	r3, [r0, #52]
	add	r3, r0, #772
	str	r3, [r0, #48]
	add	r3, r0, #708
	str	r3, [r0, #120]
	movs	r3, #5
	str	r3, [r0, #128]
	addw	r3, r0, #1348
	str	r3, [r0, #124]
	movs	r3, #3
	strb	r3, [r0, #32]
	strd	r7, r8, [r0, #24]
	str	r5, [r0, #1412]
	str	r6, [r0, #16]
	pop	{r4, r5, r6, r7, r8, pc}
	.size	gzip_inflate_alloc, .-gzip_inflate_alloc
	.section	.text.gzip_inflate_free,"ax",%progbits
	.align	1
	.global	gzip_inflate_free
	.syntax unified
	.thumb
	.thumb_func
	.type	gzip_inflate_free, %function
gzip_inflate_free:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, lr}
	cbnz	r0, .L75
	mov	ip, #2
	.syntax unified
	sukima705:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L75:
	pop	{r3, lr}
	b	free
	.size	gzip_inflate_free, .-gzip_inflate_free
	.section	.text.gzip_inflate_start,"ax",%progbits
	.align	1
	.global	gzip_inflate_start
	.syntax unified
	.thumb
	.thumb_func
	.type	gzip_inflate_start, %function
gzip_inflate_start:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, lr}
	mov	r4, r0
	cbnz	r0, .L77
	mov	ip, #2
	.syntax unified
	sukima725:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L77:
	movs	r2, #16
	movs	r1, #0
	bl	memset
	movs	r3, #0
	str	r3, [r4, #1416]
	movs	r3, #3
	str	r3, [r4, #32]
	movs	r1, #8
	mov	r0, r4
	bl	inflate_read_bits
	cmp	r0, #31
	beq	.L78
.L80:
	movs	r0, #0
.L79:
	pop	{r4, r5, r6, pc}
.L78:
	movs	r1, #8
	mov	r0, r4
	bl	inflate_read_bits
	cmp	r0, #139
	bne	.L80
	movs	r1, #8
	mov	r0, r4
	bl	inflate_read_bits
	cmp	r0, #8
	mov	r1, r0
	bne	.L80
	mov	r0, r4
	bl	inflate_read_bits
	tst	r0, #224
	mov	r5, r0
	bne	.L80
	movs	r6, #6
.L81:
	movs	r1, #8
	mov	r0, r4
	bl	inflate_read_bits
	subs	r6, r6, #1
	bne	.L81
	lsls	r0, r5, #29
	bmi	.L82
.L86:
	lsls	r1, r5, #28
	bmi	.L83
.L84:
	lsls	r2, r5, #27
	bpl	.L88
.L89:
	movs	r1, #8
	mov	r0, r4
	bl	inflate_read_bits
	cmp	r0, #0
	bne	.L89
.L88:
	lsls	r3, r5, #30
	bpl	.L90
	movs	r1, #16
	mov	r0, r4
	bl	inflate_read_bits
.L90:
	ldr	r3, [r4, #12]
	cmp	r3, #0
	blt	.L80
	movs	r3, #0
	strb	r3, [r4, #32]
	movs	r0, #1
	b	.L79
.L82:
	movs	r1, #16
	mov	r0, r4
	bl	inflate_read_bits
	mov	r6, r0
.L85:
	cmp	r6, #0
	beq	.L86
	ldr	r3, [r4, #12]
	cmp	r3, #0
	blt	.L86
	movs	r1, #8
	mov	r0, r4
	bl	inflate_read_bits
	subs	r6, r6, #1
	b	.L85
.L83:
	movs	r1, #8
	mov	r0, r4
	bl	inflate_read_bits
	cmp	r0, #0
	bne	.L83
	b	.L84
	.size	gzip_inflate_start, .-gzip_inflate_start
	.section	.text.gzip_inflate_read,"ax",%progbits
	.align	1
	.global	gzip_inflate_read
	.syntax unified
	.thumb
	.thumb_func
	.type	gzip_inflate_read, %function
gzip_inflate_read:
	@ args = 0, pretend = 0, frame = 88
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, r8, r9, r10, fp, lr}
	sub	sp, sp, #100
	strd	r1, r2, [sp, #16]
	mov	r4, r0
	cbnz	r0, .L105
.L172:
	mov	ip, #2
	.syntax unified
	sukima872:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L105:
	ldr	r3, [sp, #16]
	cmp	r3, #0
	beq	.L172
.L106:
	ldr	r3, [sp, #20]
	cbnz	r3, .L152
	movs	r0, #1
	b	.L110
.L152:
	ldrb	r3, [r4, #32]	@ zero_extendqisi2
	cmp	r3, #3
	beq	.L107
	cmp	r3, #0
	bne	.L108
	ldrb	r3, [r4, #34]	@ zero_extendqisi2
	cbz	r3, .L109
.L112:
	movs	r3, #3
	strb	r3, [r4, #32]
.L107:
	movs	r0, #0
.L110:
	add	sp, sp, #100
	@ sp needed
	pop	{r4, r5, r6, r7, r8, r9, r10, fp, pc}
.L109:
	movs	r1, #1
	mov	r0, r4
	bl	inflate_read_bits
	subs	r0, r0, #0
	it	ne
	movne	r0, #1
	strb	r0, [r4, #34]
	movs	r1, #2
	mov	r0, r4
	bl	inflate_read_bits
	cmp	r0, #0
	bne	.L111
	ldr	r3, [r4, #12]
	ldr	r2, [r4, #8]
	and	r1, r3, #7
	lsrs	r2, r2, r1
	subs	r3, r3, r1
	str	r2, [r4, #8]
	str	r3, [r4, #12]
	movs	r1, #16
	mov	r0, r4
	bl	inflate_read_bits
	movs	r1, #16
	mov	r5, r0
	mov	r0, r4
	bl	inflate_read_bits
	eor	r0, r0, #65280
	eor	r0, r0, #255
	cmp	r5, r0
	bne	.L112
	movs	r2, #1
.L113:
	ldr	r3, [r4, #12]
	str	r0, [r4, #36]
	cmp	r3, #0
	strb	r2, [r4, #32]
	blt	.L112
.L108:
	ldr	r3, [r4, #1416]
	ldr	r5, [r4, #1412]
	ldr	r2, [sp, #20]
	str	r3, [sp, #8]
	subs	r5, r5, r3
	ldrb	r3, [r4, #32]	@ zero_extendqisi2
	ldr	r9, [r4, #36]
	cmp	r2, r5
	it	cs
	movcs	r2, r5
	cmp	r3, #1
	bne	.L116
	cmp	r2, r9
	it	cs
	movcs	r2, r9
	sub	r3, r9, r2
	mov	r5, r2
	str	r3, [r4, #36]
.L117:
	ldr	r7, [r4, #1416]
	cmp	r5, #0
	bne	.L122
	ldr	r3, [r4, #36]
	cbnz	r3, .L124
	strb	r5, [r4, #32]
.L124:
	ldr	r3, [sp, #8]
	ldr	r5, [r4, #1416]
	ldr	r0, [sp, #16]
	subs	r6, r5, r3
	addw	r1, r3, #1420
	mov	r2, r6
	add	r1, r1, r4
	bl	inflate_copy
	ldr	r3, [sp, #16]
	ldr	r2, [sp, #20]
	add	r3, r3, r6
	str	r3, [sp, #16]
	ldr	r3, [sp, #8]
	subs	r3, r3, r5
	add	r2, r2, r3
	str	r2, [sp, #20]
	ldr	r3, [r4, #1412]
	ldr	r2, [r4, #1416]
	cmp	r2, r3
	itttt	eq
	moveq	r3, #0
	streq	r3, [r4, #1416]
	moveq	r3, #1
	strbeq	r3, [r4, #35]
	b	.L106
.L111:
	subs	r3, r0, #1
	cmp	r3, #1
	bhi	.L112
	cmp	r0, #1
	mov	r0, r4
	bne	.L114
	bl	inflate_load_fixed_codes
.L115:
	cmp	r0, #0
	beq	.L112
	movs	r0, #0
	movs	r2, #2
	b	.L113
.L114:
	bl	inflate_load_dynamic_codes
	b	.L115
.L122:
	ldr	r3, [r4, #12]
	cmp	r3, #0
	ble	.L118
	ldr	r2, [r4, #8]
	add	r7, r7, r4
	subs	r3, r3, #8
	strb	r2, [r7, #1420]
	lsrs	r2, r2, #8
	str	r2, [r4, #8]
	str	r3, [r4, #12]
.L119:
	movs	r6, #1
	b	.L121
.L118:
	bne	.L120
	ldrd	r1, r6, [r4]
	cmp	r1, r6
	beq	.L120
	subs	r6, r6, r1
	cmp	r6, r5
	it	cs
	movcs	r6, r5
	addw	r0, r7, #1420
	mov	r2, r6
	add	r0, r0, r4
	bl	inflate_copy
	ldr	r3, [r4]
	add	r3, r3, r6
	str	r3, [r4]
.L121:
	ldr	r3, [r4, #1416]
	add	r3, r3, r6
	str	r3, [r4, #1416]
	subs	r5, r5, r6
	b	.L117
.L120:
	movs	r1, #8
	mov	r0, r4
	bl	inflate_read_bits
	add	r7, r7, r4
	strb	r0, [r7, #1420]
	ldr	r3, [r4, #12]
	cmp	r3, #0
	bge	.L119
	b	.L112
.L116:
	ldr	r0, [sp, #8]
	ldr	r10, [r4, #40]
	addw	r1, r4, #1420
	adds	r6, r1, r0
	ldrd	r7, fp, [r4]
	ldrd	r3, r5, [r4, #8]
	adds	r2, r6, r2
	str	r1, [sp, #12]
	str	r2, [sp, #24]
.L125:
	cmp	r9, #0
	beq	.L133
	ldr	r2, [sp, #24]
	cmp	r2, r6
	bne	.L134
.L154:
	movs	r2, #1
	b	.L135
.L134:
	ldr	r2, [sp, #12]
	sub	ip, r6, r2
	ldr	r2, [sp, #24]
	subs	r1, r2, r6
	cmp	r1, r9
	it	cs
	movcs	r1, r9
	cmp	r10, ip
	sub	r0, r6, r10
	bls	.L126
	sub	ip, r10, ip
	ldr	r2, [r4, #1412]
	cmp	r1, ip
	add	r0, r0, r2
	it	cs
	movcs	r1, ip
.L126:
	cmp	r10, #3
	sub	r9, r9, r1
	bls	.L128
	movs	r2, #0
	b	.L127
.L130:
	ldr	ip, [r0, r2]	@ unaligned
	str	ip, [r6, r2]	@ unaligned
	adds	r2, r2, #4
.L127:
	sub	ip, r1, r2
	cmp	ip, #3
	bhi	.L130
	bic	r2, r1, #3
	add	r6, r6, r2
	and	r1, r1, #3
	add	r0, r0, r2
.L128:
	subs	r2, r6, #1
	add	ip, r0, r1
.L129:
	cmp	r0, ip
	bne	.L132
	add	r6, r6, r1
	b	.L125
.L132:
	ldrb	lr, [r0], #1	@ zero_extendqisi2
	strb	lr, [r2, #1]!
	b	.L129
.L133:
	ldr	r2, [sp, #24]
	cmp	r2, r6
	beq	.L154
	cmp	r5, #15
	bgt	.L136
	cmp	r5, #0
	blt	.L137
	sub	r2, fp, r7
	cmp	r2, #1
	ble	.L137
	ldrh	r2, [r7], #2	@ unaligned
	lsls	r2, r2, r5
	orrs	r3, r3, r2
	adds	r5, r5, #16
.L136:
	ldr	r2, [r4, #44]
	uxtb	r1, r3
	ldrh	r8, [r2, r1, lsl #1]
	tst	r8, #15
	beq	.L138
	mov	r0, r8
.L139:
	and	r2, r0, #15
	subs	r5, r5, r2
	lsr	r3, r3, r2
	lsr	r8, r0, #4
	bmi	.L159
	cmp	r8, #255
	bhi	.L140
	strb	r8, [r6], #1
	b	.L133
.L137:
	strd	r3, r5, [sp, #88]
	add	r3, sp, #96
	ldmdb	r3, {r0, r1}
	strd	r7, fp, [sp, #80]
	stm	sp, {r0, r1}
	add	r5, sp, #80
	ldm	r5, {r2, r3}
	mov	r0, r5
	mov	r1, r4
	bl	inflate_refill_slow
	ldrd	r7, fp, [sp, #80]
	ldrd	r3, r5, [sp, #88]
	b	.L136
.L138:
	mov	r1, r3
	add	r0, r4, #44
	str	r3, [sp, #28]
	bl	code_table_search
	ldr	r3, [sp, #28]
	b	.L139
.L140:
	cmp	r8, #256
	bne	.L142
	movs	r2, #0
	strb	r2, [r4, #32]
	b	.L154
.L142:
	mvn	r2, #256
	add	r8, r8, r2
	cmp	r8, #28
	bhi	.L159
	cmp	r5, #15
	bgt	.L143
	sub	r2, fp, r7
	cmp	r2, #1
	ble	.L144
	ldrh	r2, [r7], #2	@ unaligned
	lsls	r2, r2, r5
	orrs	r3, r3, r2
	adds	r5, r5, #16
.L143:
	ldr	r2, .L173
	ldrb	r2, [r2, r8]	@ zero_extendqisi2
	mov	r9, #-1
	lsl	r9, r9, r2
	bic	r9, r3, r9
	lsr	r1, r3, r2
	ldr	r3, .L173+4
	subs	r5, r5, r2
	ldrh	r3, [r3, r8, lsl #1]
	cmp	r5, #15
	add	r9, r9, r3
	bgt	.L145
	cmp	r5, #0
	blt	.L146
	sub	r3, fp, r7
	cmp	r3, #1
	ble	.L146
	ldrh	r3, [r7], #2	@ unaligned
	lsls	r3, r3, r5
	orrs	r1, r1, r3
	adds	r5, r5, #16
.L145:
	ldr	r3, [r4, #120]
	and	r2, r1, #31
	ldrh	r0, [r3, r2, lsl #1]
	lsls	r3, r0, #28
	bne	.L148
	add	r0, r4, #120
	str	r1, [sp, #28]
	bl	code_table_search
	ldr	r1, [sp, #28]
.L148:
	and	r2, r0, #15
	cmp	r0, #480
	lsr	r3, r1, r2
	sub	r5, r5, r2
	lsr	r8, r0, #4
	bcs	.L159
	cmp	r5, #15
	bgt	.L149
	cmp	r5, #0
	blt	.L150
	sub	r2, fp, r7
	cmp	r2, #1
	ble	.L150
	ldrh	r2, [r7], #2	@ unaligned
	lsls	r2, r2, r5
	orrs	r3, r3, r2
	adds	r5, r5, #16
.L149:
	ldr	r2, .L173+8
	ldr	r0, .L173+12
	ldrb	r1, [r2, r8]	@ zero_extendqisi2
	ldrh	r10, [r0, r8, lsl #1]
	mov	r2, #-1
	lsls	r2, r2, r1
	bic	r2, r3, r2
	add	r10, r10, r2
	ldr	r2, [sp, #12]
	subs	r5, r5, r1
	lsr	r3, r3, r1
	sub	r0, r6, r2
	bmi	.L159
	ldr	r2, [r4, #1412]
	cmp	r10, r2
	bhi	.L159
	cmp	r10, r0
	bls	.L125
	ldrb	r2, [r4, #35]	@ zero_extendqisi2
	cmp	r2, #0
	bne	.L125
.L135:
	strd	r3, r5, [r4, #8]
	ldr	r3, [sp, #12]
	subs	r6, r6, r3
	strd	r7, fp, [r4]
	strd	r9, r10, [r4, #36]
	str	r6, [r4, #1416]
	cmp	r2, #0
	bne	.L124
	b	.L112
.L144:
	strd	r3, r5, [sp, #56]
	ldr	r1, [sp, #60]
	mov	r0, r3
	stm	sp, {r0, r1}
	strd	r7, fp, [sp, #48]
	add	r5, sp, #48
	ldm	r5, {r2, r3}
	mov	r0, r5
	mov	r1, r4
	bl	inflate_refill_slow
	ldrd	r7, fp, [sp, #48]
	ldrd	r3, r5, [sp, #56]
	b	.L143
.L146:
	strd	r1, r5, [sp, #72]
	ldrd	r0, r1, [sp, #72]
	strd	r7, fp, [sp, #64]
	stm	sp, {r0, r1}
	add	r5, sp, #64
	ldm	r5, {r2, r3}
	mov	r1, r4
	mov	r0, r5
	bl	inflate_refill_slow
	ldrd	r7, fp, [sp, #64]
	ldrd	r1, r5, [sp, #72]
	b	.L145
.L150:
	strd	r3, r5, [sp, #40]
	ldr	r1, [sp, #44]
	mov	r0, r3
	stm	sp, {r0, r1}
	strd	r7, fp, [sp, #32]
	add	r5, sp, #32
	ldm	r5, {r2, r3}
	mov	r0, r5
	mov	r1, r4
	bl	inflate_refill_slow
	ldrd	r7, fp, [sp, #32]
	ldrd	r3, r5, [sp, #40]
	b	.L149
.L159:
	movs	r2, #0
	b	.L135
.L174:
	.align	2
.L173:
	.word	length_extra_bits
	.word	length_base
	.word	distance_extra_bits
	.word	distance_base
	.size	gzip_inflate_read, .-gzip_inflate_read
	.section	.rodata.order.0,"a"
	.type	order.0, %object
	.size	order.0, 19
order.0:
	.ascii	"\020\021\022\000\010\007\011\006\012\005\013\004\014"
	.ascii	"\003\015\002\016\001\017"
	.section	.rodata.distance_base,"a"
	.align	1
	.type	distance_base, %object
	.size	distance_base, 60
distance_base:
	.short	1
	.short	2
	.short	3
	.short	4
	.short	5
	.short	7
	.short	9
	.short	13
	.short	17
	.short	25
	.short	33
	.short	49
	.short	65
	.short	97
	.short	129
	.short	193
	.short	257
	.short	385
	.short	513
	.short	769
	.short	1025
	.short	1537
	.short	2049
	.short	3073
	.short	4097
	.short	6145
	.short	8193
	.short	12289
	.short	16385
	.short	24577
	.section	.rodata.distance_extra_bits,"a"
	.type	distance_extra_bits, %object
	.size	distance_extra_bits, 30
distance_extra_bits:
	.ascii	"\000\000\000\000\001\001\002\002\003\003\004\004\005"
	.ascii	"\005\006\006\007\007\010\010\011\011\012\012\013\013"
	.ascii	"\014\014\015\015"
	.section	.rodata.length_base,"a"
	.align	1
	.type	length_base, %object
	.size	length_base, 58
length_base:
	.short	3
	.short	4
	.short	5
	.short	6
	.short	7
	.short	8
	.short	9
	.short	10
	.short	11
	.short	13
	.short	15
	.short	17
	.short	19
	.short	23
	.short	27
	.short	31
	.short	35
	.short	43
	.short	51
	.short	59
	.short	67
	.short	83
	.short	99
	.short	115
	.short	131
	.short	163
	.short	195
	.short	227
	.short	258
	.section	.rodata.length_extra_bits,"a"
	.type	length_extra_bits, %object
	.size	length_extra_bits, 29
length_extra_bits:
	.ascii	"\000\000\000\000\000\000\000\000\001\001\001\001\002"
	.ascii	"\002\002\002\003\003\003\003\004\004\004\004\005\005"
	.ascii	"\005\005\000"
