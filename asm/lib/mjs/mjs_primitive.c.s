@ Main firmware build of lib/mjs/mjs_primitive.c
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
	.file	"mjs_primitive.c"
	.text
	.section	.text.mjs_mk_null,"ax",%progbits
	.align	1
	.global	mjs_mk_null
	.syntax unified
	.thumb
	.thumb_func
	.type	mjs_mk_null, %function
mjs_mk_null:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	ldr	r1, .L2
	movs	r0, #0
	bx	lr
.L3:
	.align	2
.L2:
	.word	-65536
	.size	mjs_mk_null, .-mjs_mk_null
	.section	.text.mjs_is_null,"ax",%progbits
	.align	1
	.global	mjs_is_null
	.syntax unified
	.thumb
	.thumb_func
	.type	mjs_is_null, %function
mjs_is_null:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	add	r1, r1, #65536
	orrs	r0, r0, r1
	ite	eq
	moveq	r0, #1
	movne	r0, #0
	bx	lr
	.size	mjs_is_null, .-mjs_is_null
	.section	.text.mjs_mk_undefined,"ax",%progbits
	.align	1
	.global	mjs_mk_undefined
	.syntax unified
	.thumb
	.thumb_func
	.type	mjs_mk_undefined, %function
mjs_mk_undefined:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	ldr	r1, .L6
	movs	r0, #0
	bx	lr
.L7:
	.align	2
.L6:
	.word	-851968
	.size	mjs_mk_undefined, .-mjs_mk_undefined
	.section	.text.mjs_is_undefined,"ax",%progbits
	.align	1
	.global	mjs_is_undefined
	.syntax unified
	.thumb
	.thumb_func
	.type	mjs_is_undefined, %function
mjs_is_undefined:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	add	r1, r1, #851968
	orrs	r0, r0, r1
	ite	eq
	moveq	r0, #1
	movne	r0, #0
	bx	lr
	.size	mjs_is_undefined, .-mjs_is_undefined
	.global	__aeabi_dcmpun
	.section	.text.mjs_mk_number,"ax",%progbits
	.align	1
	.global	mjs_mk_number
	.syntax unified
	.thumb
	.thumb_func
	.type	mjs_mk_number, %function
mjs_mk_number:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, lr}
	vmov	r4, r5, d0
	mov	r2, r4
	mov	r3, r5
	mov	r0, r4
	mov	r1, r5
	bl	__aeabi_dcmpun
	cbnz	r0, .L11
	mov	r0, r4
	mov	r1, r5
.L9:
	pop	{r3, r4, r5, pc}
.L11:
	ldr	r1, .L12
	movs	r0, #0
	b	.L9
.L13:
	.align	2
.L12:
	.word	-720896
	.size	mjs_mk_number, .-mjs_mk_number
	.section	.text.mjs_get_double,"ax",%progbits
	.align	1
	.global	mjs_get_double
	.syntax unified
	.thumb
	.thumb_func
	.type	mjs_get_double, %function
mjs_get_double:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	vmov	d0, r2, r3
	bx	lr
	.size	mjs_get_double, .-mjs_get_double
	.global	__aeabi_d2uiz
	.section	.text.mjs_get_int,"ax",%progbits
	.align	1
	.global	mjs_get_int
	.syntax unified
	.thumb
	.thumb_func
	.type	mjs_get_int, %function
mjs_get_int:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, lr}
	mov	r0, r2
	mov	r1, r3
	bl	__aeabi_d2uiz
	pop	{r3, pc}
	.size	mjs_get_int, .-mjs_get_int
	.global	__aeabi_d2iz
	.section	.text.mjs_get_int32,"ax",%progbits
	.align	1
	.global	mjs_get_int32
	.syntax unified
	.thumb
	.thumb_func
	.type	mjs_get_int32, %function
mjs_get_int32:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, lr}
	mov	r0, r2
	mov	r1, r3
	bl	__aeabi_d2iz
	pop	{r3, pc}
	.size	mjs_get_int32, .-mjs_get_int32
	.section	.text.mjs_is_number,"ax",%progbits
	.align	1
	.global	mjs_is_number
	.syntax unified
	.thumb
	.thumb_func
	.type	mjs_is_number, %function
mjs_is_number:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	cmn	r1, #720896
	it	eq
	cmpeq	r0, #0
	push	{r3, lr}
	mov	r2, r0
	mov	r3, r1
	beq	.L20
	bl	__aeabi_dcmpun
	clz	r0, r0
	lsrs	r0, r0, #5
.L17:
	pop	{r3, pc}
.L20:
	movs	r0, #1
	b	.L17
	.size	mjs_is_number, .-mjs_is_number
	.section	.text.mjs_mk_boolean,"ax",%progbits
	.align	1
	.global	mjs_mk_boolean
	.syntax unified
	.thumb
	.thumb_func
	.type	mjs_mk_boolean, %function
mjs_mk_boolean:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	cbz	r1, .L23
	movs	r0, #1
.L24:
	ldr	r1, .L25
	bx	lr
.L23:
	movs	r0, #0
	b	.L24
.L26:
	.align	2
.L25:
	.word	-786432
	.size	mjs_mk_boolean, .-mjs_mk_boolean
	.section	.text.mjs_get_bool,"ax",%progbits
	.align	1
	.global	mjs_get_bool
	.syntax unified
	.thumb
	.thumb_func
	.type	mjs_get_bool, %function
mjs_get_bool:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	lsrs	r3, r3, #16
	lsls	r3, r3, #16
	cmn	r3, #786432
	ite	eq
	andeq	r0, r2, #1
	movne	r0, #0
	bx	lr
	.size	mjs_get_bool, .-mjs_get_bool
	.section	.text.mjs_is_boolean,"ax",%progbits
	.align	1
	.global	mjs_is_boolean
	.syntax unified
	.thumb
	.thumb_func
	.type	mjs_is_boolean, %function
mjs_is_boolean:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	lsrs	r0, r1, #16
	lsls	r0, r0, #16
	cmn	r0, #786432
	ite	ne
	movne	r0, #0
	moveq	r0, #1
	bx	lr
	.size	mjs_is_boolean, .-mjs_is_boolean
	.section	.text.mjs_pointer_to_value,"ax",%progbits
	.align	1
	.global	mjs_pointer_to_value
	.syntax unified
	.thumb
	.thumb_func
	.type	mjs_pointer_to_value, %function
mjs_pointer_to_value:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	mov	r0, r1
	movs	r1, #0
	bx	lr
	.size	mjs_pointer_to_value, .-mjs_pointer_to_value
	.section	.text.mjs_legit_pointer_to_value,"ax",%progbits
	.align	1
	.global	mjs_legit_pointer_to_value
	.syntax unified
	.thumb
	.thumb_func
	.type	mjs_legit_pointer_to_value, %function
mjs_legit_pointer_to_value:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	movs	r1, #0
	bx	lr
	.size	mjs_legit_pointer_to_value, .-mjs_legit_pointer_to_value
	.section	.text.get_ptr,"ax",%progbits
	.align	1
	.global	get_ptr
	.syntax unified
	.thumb
	.thumb_func
	.type	get_ptr, %function
get_ptr:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	bx	lr
	.size	get_ptr, .-get_ptr
	.section	.text.mjs_get_ptr,"ax",%progbits
	.align	1
	.global	mjs_get_ptr
	.syntax unified
	.thumb
	.thumb_func
	.type	mjs_get_ptr, %function
mjs_get_ptr:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	lsrs	r3, r3, #16
	lsls	r3, r3, #16
	cmn	r3, #917504
	ite	ne
	movne	r0, #0
	moveq	r0, r2
	bx	lr
	.size	mjs_get_ptr, .-mjs_get_ptr
	.section	.text.mjs_mk_foreign,"ax",%progbits
	.align	1
	.global	mjs_mk_foreign
	.syntax unified
	.thumb
	.thumb_func
	.type	mjs_mk_foreign, %function
mjs_mk_foreign:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	mov	r0, r1
	ldr	r1, .L38
	bx	lr
.L39:
	.align	2
.L38:
	.word	-917504
	.size	mjs_mk_foreign, .-mjs_mk_foreign
	.section	.text.mjs_mk_foreign_func,"ax",%progbits
	.align	1
	.global	mjs_mk_foreign_func
	.syntax unified
	.thumb
	.thumb_func
	.type	mjs_mk_foreign_func, %function
mjs_mk_foreign_func:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	mov	r0, r1
	ldr	r1, .L41
	bx	lr
.L42:
	.align	2
.L41:
	.word	-917504
	.size	mjs_mk_foreign_func, .-mjs_mk_foreign_func
	.section	.text.mjs_is_foreign,"ax",%progbits
	.align	1
	.global	mjs_is_foreign
	.syntax unified
	.thumb
	.thumb_func
	.type	mjs_is_foreign, %function
mjs_is_foreign:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	lsrs	r0, r1, #16
	lsls	r0, r0, #16
	cmn	r0, #917504
	ite	ne
	movne	r0, #0
	moveq	r0, #1
	bx	lr
	.size	mjs_is_foreign, .-mjs_is_foreign
	.section	.text.mjs_mk_function,"ax",%progbits
	.align	1
	.global	mjs_mk_function
	.syntax unified
	.thumb
	.thumb_func
	.type	mjs_mk_function, %function
mjs_mk_function:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	mov	r0, r1
	ldr	r1, .L45
	bx	lr
.L46:
	.align	2
.L45:
	.word	-196608
	.size	mjs_mk_function, .-mjs_mk_function
	.section	.text.mjs_is_function,"ax",%progbits
	.align	1
	.global	mjs_is_function
	.syntax unified
	.thumb
	.thumb_func
	.type	mjs_is_function, %function
mjs_is_function:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	lsrs	r0, r1, #16
	lsls	r0, r0, #16
	cmn	r0, #196608
	ite	ne
	movne	r0, #0
	moveq	r0, #1
	bx	lr
	.size	mjs_is_function, .-mjs_is_function
	.section	.text.mjs_op_isnan,"ax",%progbits
	.align	1
	.global	mjs_op_isnan
	.syntax unified
	.thumb
	.thumb_func
	.type	mjs_op_isnan, %function
mjs_op_isnan:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	movs	r1, #0
	mov	r4, r0
	bl	mjs_arg
	cmn	r1, #720896
	it	eq
	cmpeq	r0, #0
	ldr	r3, .L52
	mov	r0, r4
	it	eq
	moveq	r2, #1
	pop	{r4, lr}
	it	ne
	movne	r2, #0
	b	mjs_return
.L53:
	.align	2
.L52:
	.word	-786432
	.size	mjs_op_isnan, .-mjs_op_isnan
	.section	.rodata.mjs_number_to_string.str1.1,"aMS",%progbits,1
.LC0:
	.ascii	"this\000"
	.global	__aeabi_dcmpeq
.LC1:
	.ascii	"base\000"
.LC4:
	.ascii	"%.*g\000"
.LC3:
	.ascii	"2.22514337200000e-308\000"
.LC2:
	.ascii	"-2147483648\000"
	.section	.text.mjs_number_to_string,"ax",%progbits
	.align	1
	.global	mjs_number_to_string
	.syntax unified
	.thumb
	.thumb_func
	.type	mjs_number_to_string, %function
mjs_number_to_string:
	@ args = 0, pretend = 0, frame = 32
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, lr}
	ldr	r3, .L80
	sub	sp, sp, #44
	movs	r2, #0
	movs	r5, #0
	strd	r2, [sp, #8]
	str	r5, [sp]
	ldr	r2, .L80+4
	movs	r3, #3
	mov	r1, #-1
	mov	r4, r0
	bl	mjs_check_arg
	cbnz	r0, .L55
.L60:
	ldr	r3, .L80
	movs	r2, #0
.L56:
	mov	r0, r4
	bl	mjs_return
	add	sp, sp, #44
	@ sp needed
	pop	{r4, r5, r6, r7, pc}
.L55:
	mov	r0, r4
	ldrd	r6, [r4, #152]
	bl	mjs_nargs
	cmp	r0, #0
	bgt	.L57
.L61:
	vmov	d0, r6, r7
	bl	floor
	mov	r2, r6
	vmov	r0, r1, d0
	mov	r3, r7
	bl	__aeabi_dcmpeq
	cmp	r0, #0
	bne	.L65
	ldr	r3, .L80+8
	add	r2, sp, #16
	add	ip, r3, #16
.L62:
	ldr	r0, [r3]	@ unaligned
	ldr	r1, [r3, #4]	@ unaligned
	mov	r5, r2
	stmia	r5!, {r0, r1}
	adds	r3, r3, #8
	cmp	r3, ip
	mov	r2, r5
	bne	.L62
	ldr	r0, [r3]	@ unaligned
	ldrh	r3, [r3, #4]	@ unaligned
	str	r0, [r5]
	strh	r3, [r5, #4]	@ unaligned
	ldr	r2, .L80+12
	strd	r6, [sp]
	movs	r3, #15
	movs	r1, #22
	add	r0, sp, #16
	bl	snprintf
	add	r0, sp, #16
	bl	strlen
.L64:
	cbz	r0, .L63
	subs	r3, r0, #1
	add	r2, sp, #16
	ldrb	r2, [r2, r3]	@ zero_extendqisi2
	cmp	r2, #48
	beq	.L66
.L63:
	add	r3, r0, #40
	add	r0, sp, r3
	movs	r3, #0
	strb	r3, [r0, #-24]
	b	.L79
.L57:
	add	r3, sp, #8
	str	r3, [sp]
	ldr	r2, .L80+16
	movs	r3, #3
	mov	r1, r5
	mov	r0, r4
	bl	mjs_check_arg
	cmp	r0, #0
	beq	.L60
	ldrd	r0, [sp, #8]
	bl	__aeabi_d2uiz
	cmp	r0, #10
	mov	r5, r0
	beq	.L61
.L58:
	ldr	r2, .L80+20
	ldr	r0, [r2]	@ unaligned
	ldr	r1, [r2, #4]	@ unaligned
	add	r3, sp, #16
	stmia	r3!, {r0, r1}
	ldr	r0, [r2, #8]	@ unaligned
	str	r0, [r3]
	mov	r1, r7
	mov	r0, r6
	bl	__aeabi_d2iz
	mov	r2, r5
	add	r1, sp, #16
	bl	itoa
.L79:
	movs	r3, #1
	mov	r2, #-1
	add	r1, sp, #16
	mov	r0, r4
	bl	mjs_mk_string
	mov	r2, r0
	mov	r3, r1
	b	.L56
.L65:
	movs	r5, #10
	b	.L58
.L66:
	mov	r0, r3
	b	.L64
.L81:
	.align	2
.L80:
	.word	-851968
	.word	.LC0
	.word	.LC3
	.word	.LC4
	.word	.LC1
	.word	.LC2
	.size	mjs_number_to_string, .-mjs_number_to_string
