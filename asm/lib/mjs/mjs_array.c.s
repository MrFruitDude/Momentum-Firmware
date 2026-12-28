@ Main firmware build of lib/mjs/mjs_array.c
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
	.file	"mjs_array.c"
	.text
	.section	.rodata.v_sprintf_s.constprop.0.str1.1,"aMS",%progbits,1
.LC0:
	.ascii	"%lu\000"
	.section	.text.v_sprintf_s.constprop.0,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	v_sprintf_s.constprop.0, %function
v_sprintf_s.constprop.0:
	@ args = 4, pretend = 8, frame = 8
	@ frame_needed = 0, uses_anonymous_args = 1
	push	{r2, r3}
	push	{r0, r1, r2, lr}
	ldr	r2, .L3
	add	r3, sp, #20
	movs	r1, #20
	str	r3, [sp, #4]
	bl	c_vsnprintf
	cmp	r0, #21
	it	cs
	movcs	r0, #20
	add	sp, sp, #12
	@ sp needed
	ldr	lr, [sp], #4
	add	sp, sp, #8
	bx	lr
.L4:
	.align	2
.L3:
	.word	.LC0
	.size	v_sprintf_s.constprop.0, .-v_sprintf_s.constprop.0
	.section	.text.mjs_mk_array,"ax",%progbits
	.align	1
	.global	mjs_mk_array
	.syntax unified
	.thumb
	.thumb_func
	.type	mjs_mk_array, %function
mjs_mk_array:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, lr}
	bl	mjs_mk_object
	uxth	r1, r1
	mvn	r1, r1, lsl #14
	mvn	r1, r1, lsr #14
	pop	{r3, pc}
	.size	mjs_mk_array, .-mjs_mk_array
	.section	.text.mjs_is_array,"ax",%progbits
	.align	1
	.global	mjs_is_array
	.syntax unified
	.thumb
	.thumb_func
	.type	mjs_is_array, %function
mjs_is_array:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	lsrs	r0, r1, #16
	lsls	r0, r0, #16
	cmn	r0, #262144
	ite	ne
	movne	r0, #0
	moveq	r0, #1
	bx	lr
	.size	mjs_is_array, .-mjs_is_array
	.section	.text.mjs_array_get2,"ax",%progbits
	.align	1
	.global	mjs_array_get2
	.syntax unified
	.thumb
	.thumb_func
	.type	mjs_array_get2, %function
mjs_array_get2:
	@ args = 8, pretend = 0, frame = 24
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, r8, lr}
	sub	sp, sp, #32
	mov	r7, r0
	ldr	r4, [sp, #60]
	mov	r6, r2
	mov	r5, r3
	cbz	r4, .L8
	movs	r3, #0
	str	r3, [r4]
.L8:
	mov	r0, r6
	mov	r1, r5
	bl	mjs_is_object
	cbz	r0, .L12
	add	r8, sp, #12
	ldr	r3, [sp, #56]
	ldr	r2, .L20
	movs	r1, #20
	mov	r0, r8
	bl	v_sprintf_s.constprop.0
	mov	r2, r6
	strd	r8, r0, [sp]
	mov	r3, r5
	mov	r0, r7
	bl	mjs_get_own_property
	cbz	r0, .L12
	cbz	r4, .L11
	movs	r3, #1
	str	r3, [r4]
.L11:
	ldrd	r0, [r0, #16]
.L7:
	add	sp, sp, #32
	@ sp needed
	pop	{r4, r5, r6, r7, r8, pc}
.L12:
	ldr	r1, .L20+4
	movs	r0, #0
	b	.L7
.L21:
	.align	2
.L20:
	.word	.LC0
	.word	-851968
	.size	mjs_array_get2, .-mjs_array_get2
	.section	.text.mjs_array_get,"ax",%progbits
	.align	1
	.global	mjs_array_get
	.syntax unified
	.thumb
	.thumb_func
	.type	mjs_array_get, %function
mjs_array_get:
	@ args = 4, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r2, lr}
	movs	r1, #0
	str	r1, [sp, #4]
	ldr	r1, [sp, #16]
	str	r1, [sp]
	bl	mjs_array_get2
	add	sp, sp, #12
	@ sp needed
	ldr	pc, [sp], #4
	.size	mjs_array_get, .-mjs_array_get
	.section	.text.mjs_array_length,"ax",%progbits
	.align	1
	.global	mjs_array_length
	.syntax unified
	.thumb
	.thumb_func
	.type	mjs_array_length, %function
mjs_array_length:
	@ args = 0, pretend = 0, frame = 16
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, r8, r9, lr}
	mov	r1, r3
	sub	sp, sp, #28
	mov	r6, r0
	mov	r0, r2
	mov	r7, r2
	mov	r5, r3
	bl	mjs_is_object
	mov	r4, r0
	cbz	r0, .L23
	mov	r0, r7
	mov	r1, r5
	bl	get_object_struct
	ldr	r7, .L43
	ldr	r5, [r0]
	movs	r4, #0
	mov	r8, #10
.L25:
	cbnz	r5, .L33
.L24:
.L34:
.L23:
	mov	r0, r4
	add	sp, sp, #28
	@ sp needed
	pop	{r4, r5, r6, r7, r8, r9, pc}
.L33:
	ldrd	r2, r3, [r5, #8]
	lsrs	r1, r3, #16
	movs	r0, #0
	lsls	r1, r1, #16
	cmp	r1, r7
	it	eq
	cmpeq	r0, r0
	strd	r2, r3, [sp, #16]
	str	r0, [sp, #12]
	bne	.L26
	ands	r0, r2, #255
	beq	.L27
	add	r1, sp, #17
.L28:
	mov	lr, #0
	add	r0, r0, r1
.L29:
	ldrb	ip, [r1], #1	@ zero_extendqisi2
	sub	ip, ip, #48
	uxtb	r9, ip
	cmp	r9, #9
	bhi	.L27
	cmp	r0, r1
	mla	lr, r8, lr, ip
	bne	.L29
	str	lr, [sp, #12]
.L30:
	ldr	r3, [sp, #12]
	cmp	r3, r4
	bcc	.L31
	adds	r2, r3, #1
	it	ne
	addne	r4, r3, #1
	b	.L31
.L26:
	cmn	r1, #589824
	bne	.L27
	add	r1, sp, #16
	movs	r0, #5
	b	.L28
.L27:
	movs	r1, #0
	str	r1, [sp, #16]
	add	r1, sp, #12
	str	r1, [sp, #4]
	add	r1, sp, #16
	str	r1, [sp]
	mov	r0, r6
	bl	str_to_ulong
	ldr	r3, [sp, #16]
	cmp	r3, #0
	bne	.L30
.L31:
	ldr	r5, [r5]
	b	.L25
.L44:
	.align	2
.L43:
	.word	-655360
	.size	mjs_array_length, .-mjs_array_length
	.section	.text.mjs_array_set,"ax",%progbits
	.align	1
	.global	mjs_array_set
	.syntax unified
	.thumb
	.thumb_func
	.type	mjs_array_set, %function
mjs_array_set:
	@ args = 16, pretend = 0, frame = 24
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, lr}
	mov	r1, r3
	sub	sp, sp, #44
	mov	r6, r0
	mov	r0, r2
	mov	r5, r2
	mov	r4, r3
	bl	mjs_is_object
	cbz	r0, .L47
	add	r7, sp, #20
	ldr	r3, [sp, #64]
	ldr	r2, .L48
	movs	r1, #20
	mov	r0, r7
	bl	v_sprintf_s.constprop.0
	ldrd	r2, [sp, #72]
	strd	r7, r0, [sp]
	strd	r2, [sp, #8]
	mov	r0, r6
	mov	r2, r5
	mov	r3, r4
	bl	mjs_set
.L46:
	add	sp, sp, #44
	@ sp needed
	pop	{r4, r5, r6, r7, pc}
.L47:
	movs	r0, #3
	b	.L46
.L49:
	.align	2
.L48:
	.word	.LC0
	.size	mjs_array_set, .-mjs_array_set
	.section	.text.mjs_array_del,"ax",%progbits
	.align	1
	.global	mjs_array_del
	.syntax unified
	.thumb
	.thumb_func
	.type	mjs_array_del, %function
mjs_array_del:
	@ args = 4, pretend = 0, frame = 24
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, lr}
	sub	sp, sp, #36
	add	r7, sp, #12
	mov	r4, r0
	mov	r6, r2
	mov	r5, r3
	movs	r1, #20
	ldr	r3, [sp, #56]
	ldr	r2, .L51
	mov	r0, r7
	bl	v_sprintf_s.constprop.0
	mov	r2, r6
	strd	r7, r0, [sp]
	mov	r3, r5
	mov	r0, r4
	bl	mjs_del
	add	sp, sp, #36
	@ sp needed
	pop	{r4, r5, r6, r7, pc}
.L52:
	.align	2
.L51:
	.word	.LC0
	.size	mjs_array_del, .-mjs_array_del
	.section	.text.move_item,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	move_item, %function
move_item:
	@ args = 8, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r2, r3, r4, r5, r6, r7, r8, lr}
	ldrd	r7, r8, [sp, #40]
	str	r7, [sp]
	mov	r4, r0
	mov	r6, r2
	mov	r5, r3
	bl	mjs_array_get
	mov	r2, r6
	strd	r0, [sp, #8]
	mov	r3, r5
	str	r8, [sp]
	mov	r0, r4
	bl	mjs_array_set
	mov	r2, r6
	mov	r3, r5
	mov	r0, r4
	str	r7, [sp, #40]
	add	sp, sp, #16
	@ sp needed
	pop	{r4, r5, r6, r7, r8, lr}
	b	mjs_array_del
	.size	move_item, .-move_item
	.section	.text.mjs_array_push,"ax",%progbits
	.align	1
	.global	mjs_array_push
	.syntax unified
	.thumb
	.thumb_func
	.type	mjs_array_push, %function
mjs_array_push:
	@ args = 8, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r2, r3, r4, r5, r6, lr}
	mov	r6, r2
	mov	r5, r3
	mov	r4, r0
	bl	mjs_array_length
	ldrd	r2, [sp, #32]
	str	r0, [sp]
	strd	r2, [sp, #8]
	mov	r0, r4
	mov	r2, r6
	mov	r3, r5
	bl	mjs_array_set
	add	sp, sp, #16
	@ sp needed
	pop	{r4, r5, r6, pc}
	.size	mjs_array_push, .-mjs_array_push
	.section	.rodata.mjs_array_push_internal.str1.1,"aMS",%progbits,1
.LC1:
	.ascii	"this\000"
.LC2:
	.ascii	"\000"
	.global	__aeabi_ui2d
	.section	.text.mjs_array_push_internal,"ax",%progbits
	.align	1
	.global	mjs_array_push_internal
	.syntax unified
	.thumb
	.thumb_func
	.type	mjs_array_push_internal, %function
mjs_array_push_internal:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, r8, r9, lr}
	sub	sp, sp, #20
	mov	r4, r0
	bl	mjs_nargs
	movs	r6, #0
	mov	r7, r0
	ldr	r2, .L68
	str	r6, [sp]
	movs	r3, #9
	mov	r1, #-1
	mov	r0, r4
	bl	mjs_check_arg
	cbz	r0, .L56
	ldrd	r2, [r4, #152]
	mov	r0, r4
	bl	mjs_array_length
	mov	r5, r0
.L57:
	cmp	r6, r7
	blt	.L61
	mov	r0, r5
	bl	__aeabi_ui2d
	vmov	d0, r0, r1
	mov	r0, r4
	bl	mjs_mk_number
	mov	r2, r0
	mov	r3, r1
	b	.L59
.L61:
	mov	r1, r6
	mov	r0, r4
	ldrd	r8, [r4, #152]
	bl	mjs_arg
	str	r5, [sp]
	strd	r0, [sp, #8]
	mov	r2, r8
	mov	r3, r9
	mov	r0, r4
	bl	mjs_array_set
	mov	r1, r0
	cbz	r0, .L58
	ldr	r2, .L68+4
	mov	r0, r4
	bl	mjs_prepend_errorf
.L56:
	ldr	r3, .L68+8
	movs	r2, #0
.L59:
	mov	r0, r4
	add	sp, sp, #20
	@ sp needed
	pop	{r4, r5, r6, r7, r8, r9, lr}
	b	mjs_return
.L58:
	adds	r3, r5, #1
	it	ne
	addne	r5, r5, #1
	adds	r6, r6, #1
	b	.L57
.L69:
	.align	2
.L68:
	.word	.LC1
	.word	.LC2
	.word	-851968
	.size	mjs_array_push_internal, .-mjs_array_push_internal
	.section	.rodata.mjs_array_splice.str1.1,"aMS",%progbits,1
.LC3:
	.ascii	"start\000"
.LC4:
	.ascii	"deleteCount\000"
	.section	.text.mjs_array_splice,"ax",%progbits
	.align	1
	.global	mjs_array_splice
	.syntax unified
	.thumb
	.thumb_func
	.type	mjs_array_splice, %function
mjs_array_splice:
	@ args = 0, pretend = 0, frame = 32
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, r8, r9, r10, fp, lr}
	sub	sp, sp, #52
	mov	r4, r0
	bl	mjs_nargs
	mov	r8, r0
	mov	r0, r4
	bl	mjs_mk_array
	ldr	r3, .L99
	str	r1, [sp, #20]
	movs	r2, #0
	movs	r7, #0
	strd	r2, [sp, #32]
	strd	r2, [sp, #40]
	mov	r10, r0
	ldr	r2, .L99+4
	str	r7, [sp]
	movs	r3, #9
	mov	r1, #-1
	mov	r0, r4
	bl	mjs_check_arg
	cmp	r0, #0
	beq	.L72
	ldrd	r2, [r4, #152]
	mov	r0, r4
	bl	mjs_array_length
	add	r3, sp, #32
	mov	r5, r0
	str	r3, [sp]
	ldr	r2, .L99+8
	movs	r3, #3
	mov	r1, r7
	mov	r0, r4
	bl	mjs_check_arg
	cmp	r0, #0
	beq	.L72
	ldrd	r2, [sp, #32]
	mov	r0, r4
	bl	mjs_get_int
	mov	r1, r5
	bl	mjs_normalize_idx
	cmp	r8, #1
	mov	r6, r0
	ble	.L74
	add	r3, sp, #40
	str	r3, [sp]
	ldr	r2, .L99+12
	movs	r3, #3
	movs	r1, #1
	mov	r0, r4
	bl	mjs_check_arg
	cbz	r0, .L72
	ldrd	r2, [sp, #40]
	mov	r0, r4
	bl	mjs_get_int
	sub	r9, r8, #2
.L75:
	subs	r7, r5, r6
	cmp	r7, r0
	it	ge
	bicge	r7, r0, r0, asr #31
	mov	fp, #0
.L77:
	cmp	r7, fp
	bgt	.L79
	sub	r7, r9, r7
	cmp	r7, #0
	bge	.L97
	mov	fp, r6
	sub	r9, r6, r7
	b	.L80
.L74:
	subs	r0, r5, r0
	mov	r9, r7
	b	.L75
.L79:
	add	r3, r6, fp
	str	r3, [sp]
	ldrd	r2, [r4, #152]
	mov	r0, r4
	bl	mjs_array_get
	ldr	r3, [sp, #20]
	strd	r0, [sp]
	mov	r2, r10
	mov	r0, r4
	bl	mjs_array_push
	mov	r1, r0
	cbz	r0, .L78
	ldr	r2, .L99+16
	mov	r0, r4
	bl	mjs_prepend_errorf
.L72:
	ldr	r3, [sp, #20]
	mov	r2, r10
	mov	r0, r4
	bl	mjs_return
	add	sp, sp, #52
	@ sp needed
	pop	{r4, r5, r6, r7, r8, r9, r10, fp, pc}
.L78:
	add	fp, fp, #1
	b	.L77
.L84:
	cmp	r9, fp
	ldrd	r2, [r4, #152]
	bgt	.L82
	add	r0, r7, fp
	strd	fp, r0, [sp]
	mov	r0, r4
	bl	move_item
.L83:
	add	fp, fp, #1
.L80:
	cmp	fp, r5
	blt	.L84
.L86:
	movs	r5, #0
	sub	r8, r8, #2
.L85:
	cmp	r8, r5
	ble	.L72
	ldrd	r2, [r4, #152]
	adds	r1, r5, #2
	mov	r0, r4
	strd	r2, [sp, #24]
	bl	mjs_arg
	adds	r7, r6, r5
	strd	r0, [sp, #8]
	ldrd	r2, [sp, #24]
	str	r7, [sp]
	mov	r0, r4
	bl	mjs_array_set
	adds	r5, r5, #1
	b	.L85
.L82:
	str	fp, [sp]
	mov	r0, r4
	bl	mjs_array_del
	b	.L83
.L97:
	beq	.L86
.L98:
	subs	r5, r5, #1
	cmp	r5, r6
	blt	.L86
	adds	r3, r7, r5
	strd	r5, r3, [sp]
	mov	r0, r4
	ldrd	r2, [r4, #152]
	bl	move_item
	b	.L98
.L100:
	.align	2
.L99:
	.word	-851968
	.word	.LC1
	.word	.LC3
	.word	.LC4
	.word	.LC2
	.size	mjs_array_splice, .-mjs_array_splice
