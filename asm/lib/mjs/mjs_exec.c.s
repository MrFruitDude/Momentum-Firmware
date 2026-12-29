@ Main firmware build of lib/mjs/mjs_exec.c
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
	.file	"mjs_exec.c"
	.text
	.global	__aeabi_ui2d
	.section	.text.call_stack_push_frame,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	call_stack_push_frame, %function
call_stack_push_frame:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, r8, r9, r10, lr}
	mov	r4, r0
	adds	r0, r0, #52
	mov	r7, r2
	mov	r6, r3
	mov	r8, r1
	bl	mjs_pop_val
	add	r5, r4, #40
	ldrd	r2, [r4, #152]
	mov	r9, r1
	mov	r10, r0
	mov	r0, r5
	bl	push_mjs_val
	strd	r10, r9, [r4, #152]
	mov	r0, r8
	bl	__aeabi_ui2d
	vmov	d0, r0, r1
	mov	r0, r4
	bl	mjs_mk_number
	mov	r2, r0
	mov	r3, r1
	mov	r0, r5
	bl	push_mjs_val
	add	r0, r4, #64
	bl	mjs_stack_size
	bl	__aeabi_ui2d
	vmov	d0, r0, r1
	mov	r0, r4
	bl	mjs_mk_number
	mov	r2, r0
	mov	r3, r1
	mov	r0, r5
	bl	push_mjs_val
	add	r0, r4, #76
	bl	mjs_stack_size
	bl	__aeabi_ui2d
	vmov	d0, r0, r1
	mov	r0, r4
	bl	mjs_mk_number
	mov	r2, r0
	mov	r3, r1
	mov	r0, r5
	bl	push_mjs_val
	mov	r2, r7
	mov	r3, r6
	mov	r0, r5
	pop	{r4, r5, r6, r7, r8, r9, r10, lr}
	b	push_mjs_val
	.size	call_stack_push_frame, .-call_stack_push_frame
	.section	.text.call_stack_restore_frame,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	call_stack_restore_frame, %function
call_stack_restore_frame:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, r6, r7, r8, r9, lr}
	add	r6, r0, #40
	mov	r4, r0
	mov	r0, r6
	bl	mjs_pop_val
	mov	r2, r0
	mov	r3, r1
	mov	r0, r4
	bl	mjs_get_int
	mov	r5, r0
	mov	r0, r6
	bl	mjs_pop_val
	mov	r2, r0
	mov	r3, r1
	mov	r0, r4
	bl	mjs_get_int
	mov	r8, r0
	mov	r0, r6
	bl	mjs_pop_val
	mov	r2, r0
	mov	r3, r1
	mov	r0, r4
	bl	mjs_get_int
	mov	r9, r0
	mov	r0, r6
	bl	mjs_pop_val
	mov	r2, r0
	mov	r3, r1
	mov	r0, r4
	bl	mjs_get_int
	mov	r7, r0
	mov	r0, r6
	bl	mjs_pop_val
	strd	r0, [r4, #152]
	add	r6, r4, #64
.L3:
	mov	r0, r6
	bl	mjs_stack_size
	cmp	r0, r9
	bhi	.L4
	add	r6, r4, #76
.L5:
	mov	r0, r6
	bl	mjs_stack_size
	cmp	r0, r8
	bhi	.L6
	lsls	r5, r5, #3
	str	r5, [r4, #32]
	mov	r0, r7
	pop	{r3, r4, r5, r6, r7, r8, r9, pc}
.L4:
	mov	r0, r6
	bl	mjs_pop_val
	b	.L3
.L6:
	mov	r0, r6
	bl	mjs_pop_val
	b	.L5
	.size	call_stack_restore_frame, .-call_stack_restore_frame
	.section	.rodata.mjs_find_scope.str1.1,"aMS",%progbits,1
.LC0:
	.ascii	"[%s] is not defined\000"
	.section	.text.mjs_find_scope,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	mjs_find_scope, %function
mjs_find_scope:
	@ args = 0, pretend = 0, frame = 8
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r2, r3, r4, r5, r6, r7, r8, lr}
	add	r8, r0, #64
	mov	r4, r0
	mov	r0, r8
	strd	r2, [sp, #8]
	bl	mjs_stack_size
	mov	r5, r0
.L8:
	cbnz	r5, .L10
	add	r1, sp, #8
	mov	r0, r4
	bl	mjs_get_cstring
	ldr	r2, .L11
	ldr	r7, .L11+4
	mov	r3, r0
	movs	r1, #2
	mov	r0, r4
	bl	mjs_set_errorf
	movs	r6, #0
	b	.L7
.L10:
	subs	r5, r5, #1
	mov	r1, r5
	mov	r0, r8
	bl	vptr
	ldrd	r2, [sp, #8]
	ldrd	r6, [r0]
	strd	r2, [sp]
	mov	r0, r4
	mov	r2, r6
	mov	r3, r7
	bl	mjs_get_own_property_v
	cmp	r0, #0
	beq	.L8
.L7:
	mov	r0, r6
	mov	r1, r7
	add	sp, sp, #16
	@ sp needed
	pop	{r4, r5, r6, r7, r8, pc}
.L12:
	.align	2
.L11:
	.word	.LC0
	.word	-851968
	.size	mjs_find_scope, .-mjs_find_scope
	.section	.text.check_equal,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	check_equal, %function
check_equal:
	@ args = 8, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r4, r5, r6, r7, r8, lr}
	mov	r4, r3
	ldr	r3, .L35
	mov	r5, r2
	movs	r2, #0
	cmp	r4, r3
	it	eq
	cmpeq	r5, r2
	ldrd	r7, r6, [sp, #32]
	mov	r8, r0
	bne	.L14
	cmp	r6, r3
	it	eq
	cmpeq	r7, r2
	bne	.L15
.L20:
	movs	r0, #0
.L13:
	add	sp, sp, #8
	@ sp needed
	pop	{r4, r5, r6, r7, r8, pc}
.L14:
	cmp	r4, r6
	it	eq
	cmpeq	r5, r7
	beq	.L23
.L15:
	mov	r0, r5
	mov	r1, r4
	bl	mjs_is_number
	cbnz	r0, .L17
.L21:
	mov	r0, r5
	mov	r1, r4
	bl	mjs_is_string
	cbnz	r0, .L18
.L19:
	mov	r0, r5
	mov	r1, r4
	bl	mjs_is_foreign
	ldr	r3, .L35+4
	cbz	r0, .L22
	cmp	r6, r3
	it	eq
	cmpeq	r7, #0
	bne	.L22
	mov	r2, r5
	mov	r3, r4
.L33:
	mov	r0, r8
	bl	mjs_get_ptr
	b	.L34
.L17:
	mov	r0, r7
	mov	r1, r6
	bl	mjs_is_number
	cmp	r0, #0
	bne	.L20
	b	.L21
.L18:
	mov	r0, r7
	mov	r1, r6
	bl	mjs_is_string
	cmp	r0, #0
	beq	.L19
	strd	r7, r6, [sp]
	mov	r2, r5
	mov	r3, r4
	mov	r0, r8
	bl	s_cmp
.L34:
	clz	r0, r0
	lsrs	r0, r0, #5
	b	.L13
.L22:
	cmp	r4, r3
	it	eq
	cmpeq	r5, #0
	bne	.L20
	mov	r0, r7
	mov	r1, r6
	bl	mjs_is_foreign
	cmp	r0, #0
	beq	.L20
	mov	r2, r7
	mov	r3, r6
	b	.L33
.L23:
	movs	r0, #1
	b	.L13
.L36:
	.align	2
.L35:
	.word	-720896
	.word	-65536
	.size	check_equal, .-check_equal
	.section	.rodata.do_op.str1.1,"aMS",%progbits,1
.LC1:
	.ascii	"invalid operands\000"
	.global	__aeabi_dcmpun
	.global	__aeabi_dsub
	.global	__aeabi_dadd
	.global	__aeabi_dmul
	.global	__aeabi_dcmpeq
	.global	__aeabi_ddiv
	.global	__aeabi_d2iz
	.global	__aeabi_dcmplt
	.global	__aeabi_i2d
	.global	__aeabi_d2lz
	.global	__aeabi_ldivmod
	.global	__aeabi_l2d
	.global	__aeabi_d2uiz
.LC2:
	.ascii	"implicit type conversion is prohibited\000"
	.section	.text.do_op,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	do_op, %function
do_op:
	@ args = 12, pretend = 0, frame = 8
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r4, r5, r6, r7, r8, r9, r10, lr}
	mov	r8, r0
	mov	r1, r3
	mov	r0, r2
	ldrd	r6, [sp, #40]
	ldr	r9, [sp, #48]
	mov	r5, r2
	mov	r4, r3
	bl	mjs_is_foreign
	cbz	r0, .L38
.L41:
	mov	r0, r6
	mov	r1, r7
	bl	mjs_is_foreign
	cbnz	r0, .L39
	mov	r0, r6
	mov	r1, r7
	bl	mjs_is_number
	cbz	r0, .L42
.L39:
	mov	r0, r5
	mov	r1, r4
	bl	mjs_is_foreign
	cbnz	r0, .L43
.L44:
	mov	r0, r5
	mov	r1, r4
	bl	mjs_is_foreign
	cmp	r0, #0
	beq	.L48
.L50:
	sub	r3, r9, #13
	cmp	r3, #1
	bhi	.L49
.L52:
	mov	r10, #1
	b	.L46
.L38:
	mov	r0, r5
	mov	r1, r4
	bl	mjs_is_number
	cmp	r0, #0
	bne	.L41
.L42:
	mov	r0, r5
	mov	r1, r4
	bl	mjs_is_string
	cmp	r0, #0
	beq	.L78
	mov	r0, r6
	mov	r1, r7
	bl	mjs_is_string
	cmp	r0, #0
	beq	.L78
	cmp	r9, #13
	bne	.L78
	mov	r2, r5
	mov	r3, r4
	mov	r0, r8
	strd	r6, [sp, #40]
	add	sp, sp, #8
	@ sp needed
	pop	{r4, r5, r6, r7, r8, r9, r10, lr}
	b	s_concat
.L43:
	mov	r0, r6
	mov	r1, r7
	bl	mjs_is_foreign
	cmp	r0, #0
	beq	.L44
	cmp	r9, #14
	bne	.L45
.L47:
	mov	r10, #0
.L46:
	mov	r0, r5
	mov	r1, r4
	bl	mjs_is_number
	mov	r2, r5
	mov	r3, r4
	cmp	r0, #0
	beq	.L53
	mov	r0, r8
	bl	mjs_get_double
	vmov	r4, r5, d0
.L54:
	mov	r0, r6
	mov	r1, r7
	bl	mjs_is_number
	mov	r2, r6
	mov	r3, r7
	cmp	r0, #0
	beq	.L55
	mov	r0, r8
	bl	mjs_get_double
	vmov	r6, r7, d0
.L56:
	mov	r2, r6
	mov	r3, r7
	mov	r0, r4
	mov	r1, r5
	bl	__aeabi_dcmpun
	cmp	r0, #0
	bne	.L83
	cmp	r9, #27
	bgt	.L58
	cmp	r9, #11
	ble	.L83
	sub	r9, r9, #12
	cmp	r9, #15
	bhi	.L83
	tbb	[pc, r9]
.L60:
	.byte	(.L69-.L60)/2
	.byte	(.L68-.L60)/2
	.byte	(.L67-.L60)/2
	.byte	(.L66-.L60)/2
	.byte	(.L65-.L60)/2
	.byte	(.L64-.L60)/2
	.byte	(.L63-.L60)/2
	.byte	(.L62-.L60)/2
	.byte	(.L83-.L60)/2
	.byte	(.L83-.L60)/2
	.byte	(.L83-.L60)/2
	.byte	(.L83-.L60)/2
	.byte	(.L83-.L60)/2
	.byte	(.L83-.L60)/2
	.byte	(.L61-.L60)/2
	.byte	(.L59-.L60)/2
	.p2align 1
.L45:
	ldr	r2, .L103
	movs	r1, #3
	mov	r0, r8
	bl	mjs_prepend_errorf
	b	.L47
.L48:
	mov	r0, r6
	mov	r1, r7
	bl	mjs_is_foreign
	cmp	r0, #0
	bne	.L50
	b	.L47
.L49:
	ldr	r2, .L103
	movs	r1, #3
	mov	r0, r8
	bl	mjs_prepend_errorf
	b	.L52
.L53:
	mov	r0, r8
	bl	mjs_get_ptr
	bl	__aeabi_ui2d
	mov	r4, r0
	mov	r5, r1
	b	.L54
.L55:
	mov	r0, r8
	bl	mjs_get_ptr
	bl	__aeabi_ui2d
	mov	r6, r0
	mov	r7, r1
	b	.L56
.L58:
	cmp	r9, #48
	beq	.L70
.L83:
	ldr	r1, .L103+4
	movs	r0, #0
	b	.L37
.L67:
	mov	r2, r6
	mov	r3, r7
	mov	r0, r4
	mov	r1, r5
	bl	__aeabi_dsub
.L71:
	cmp	r10, #0
	beq	.L77
	bl	__aeabi_d2uiz
	mov	r1, r0
	mov	r0, r8
	add	sp, sp, #8
	@ sp needed
	pop	{r4, r5, r6, r7, r8, r9, r10, lr}
	b	mjs_mk_foreign
.L68:
	mov	r2, r6
	mov	r3, r7
	mov	r0, r4
	mov	r1, r5
	bl	__aeabi_dadd
	b	.L71
.L69:
	mov	r2, r6
	mov	r3, r7
	mov	r0, r4
	mov	r1, r5
	bl	__aeabi_dmul
	b	.L71
.L66:
	movs	r2, #0
	movs	r3, #0
	mov	r0, r6
	mov	r1, r7
	bl	__aeabi_dcmpeq
	cmp	r0, #0
	bne	.L83
	mov	r2, r6
	mov	r3, r7
	mov	r0, r4
	mov	r1, r5
	bl	__aeabi_ddiv
	b	.L71
.L65:
	mov	r1, r7
	mov	r0, r6
	bl	__aeabi_d2iz
	mov	r7, r0
	cmp	r0, #0
	beq	.L83
	movs	r2, #0
	movs	r3, #0
	mov	r0, r4
	mov	r1, r5
	bl	__aeabi_dcmplt
	mov	r6, r0
	cbz	r0, .L73
	add	r3, r5, #-2147483648
	mov	r5, r3
	movs	r6, #1
.L73:
	mov	r0, r7
	bl	__aeabi_i2d
	cmp	r7, #0
	mov	r3, r1
	itt	lt
	addlt	r1, r1, #-2147483648
	movlt	r3, r1
	mov	r2, r0
	mov	r1, r5
	it	lt
	movlt	r2, r0
	mov	r0, r4
	strd	r2, [sp]
	bl	__aeabi_d2lz
	ldrd	r2, [sp]
	mov	r5, r0
	mov	r4, r1
	mov	r0, r2
	mov	r1, r3
	bl	__aeabi_d2lz
	mov	r2, r0
	mov	r3, r1
	mov	r0, r5
	mov	r1, r4
	bl	__aeabi_ldivmod
	mov	r0, r2
	mov	r1, r3
	bl	__aeabi_l2d
	cmp	r6, #0
	beq	.L71
	add	r3, r1, #-2147483648
	mov	r1, r3
	b	.L71
.L64:
	mov	r0, r4
	mov	r1, r5
	bl	__aeabi_d2lz
	mov	r5, r0
	mov	r4, r1
	mov	r0, r6
	mov	r1, r7
	bl	__aeabi_d2lz
	ands	r0, r0, r5
	ands	r1, r1, r4
.L102:
	bl	__aeabi_l2d
	b	.L71
.L63:
	mov	r0, r4
	mov	r1, r5
	bl	__aeabi_d2lz
	mov	r5, r0
	mov	r4, r1
	mov	r0, r6
	mov	r1, r7
	bl	__aeabi_d2lz
	orrs	r0, r0, r5
	orrs	r1, r1, r4
	b	.L102
.L62:
	mov	r0, r4
	mov	r1, r5
	bl	__aeabi_d2lz
	mov	r5, r0
	mov	r4, r1
	mov	r0, r6
	mov	r1, r7
	bl	__aeabi_d2lz
	eors	r0, r0, r5
	eors	r1, r1, r4
	b	.L102
.L61:
	mov	r0, r4
	mov	r1, r5
	bl	__aeabi_d2lz
	mov	r5, r0
	mov	r4, r1
	mov	r0, r6
	mov	r1, r7
	bl	__aeabi_d2lz
	sub	r2, r0, #32
	rsb	r3, r0, #32
	lsl	r1, r4, r0
	lsl	r2, r5, r2
	orrs	r1, r1, r2
	lsr	r3, r5, r3
	lsl	r0, r5, r0
	orrs	r1, r1, r3
	b	.L102
.L59:
	mov	r0, r4
	mov	r1, r5
	bl	__aeabi_d2lz
	mov	r5, r1
	mov	r4, r0
	mov	r1, r7
	mov	r0, r6
	bl	__aeabi_d2lz
	mov	r3, r0
	rsb	r1, r0, #32
	subs	r2, r3, #32
	lsl	r1, r5, r1
	lsr	r0, r4, r3
	orr	r0, r0, r1
	itt	pl
	asrpl	r2, r5, r2
	orrpl	r0, r0, r2
	asr	r1, r5, r3
	b	.L102
.L70:
	mov	r1, r5
	mov	r0, r4
	bl	__aeabi_d2uiz
	mov	r1, r7
	mov	r4, r0
	mov	r0, r6
	bl	__aeabi_d2uiz
	lsr	r0, r4, r0
	bl	__aeabi_ui2d
	b	.L71
.L77:
	vmov	d0, r0, r1
	mov	r0, r8
	add	sp, sp, #8
	@ sp needed
	pop	{r4, r5, r6, r7, r8, r9, r10, lr}
	b	mjs_mk_number
.L78:
	movs	r1, #3
	ldr	r2, .L103+8
	mov	r0, r8
	bl	mjs_prepend_errorf
	ldr	r1, .L103+12
	movs	r0, #0
.L37:
	add	sp, sp, #8
	@ sp needed
	pop	{r4, r5, r6, r7, r8, r9, r10, pc}
.L104:
	.align	2
.L103:
	.word	.LC1
	.word	-720896
	.word	.LC2
	.word	-851968
	.size	do_op, .-do_op
	.section	.rodata.op_assign.str1.1,"aMS",%progbits,1
.LC3:
	.ascii	"invalid operand\000"
	.section	.text.op_assign,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	op_assign, %function
op_assign:
	@ args = 0, pretend = 0, frame = 8
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, r8, r9, r10, fp, lr}
	sub	sp, sp, #28
	mov	r4, r0
	mov	fp, r1
	bl	mjs_pop
	strd	r0, r1, [sp, #16]
	mov	r0, r4
	bl	mjs_pop
	mov	r6, r0
	mov	r0, r4
	mov	r5, r1
	bl	mjs_pop
	mov	r8, r0
	mov	r7, r1
	mov	r0, r6
	mov	r1, r5
	bl	mjs_is_object
	cbz	r0, .L106
	mov	r0, r8
	mov	r1, r7
	bl	mjs_is_string
	cbz	r0, .L106
	mov	r2, r6
	mov	r3, r5
	strd	r8, r7, [sp]
	mov	r0, r4
	bl	mjs_get_v
	ldr	r3, [sp, #16]
	str	r3, [sp]
	ldr	r3, [sp, #20]
	str	r3, [sp, #4]
	mov	r10, r0
	mov	r2, r0
	str	fp, [sp, #8]
	mov	r3, r1
	mov	r0, r4
	mov	r9, r1
	bl	do_op
	mov	r2, r6
	strd	r0, [sp, #8]
	mov	r3, r5
	strd	r8, r7, [sp]
	mov	r0, r4
	bl	mjs_set_v
	mov	r2, r10
	mov	r3, r9
	mov	r0, r4
	add	sp, sp, #28
	@ sp needed
	pop	{r4, r5, r6, r7, r8, r9, r10, fp, lr}
	b	mjs_push
.L106:
	ldr	r2, .L113
	movs	r1, #3
	mov	r0, r4
	add	sp, sp, #28
	@ sp needed
	pop	{r4, r5, r6, r7, r8, r9, r10, fp, lr}
	b	mjs_set_errorf
.L114:
	.align	2
.L113:
	.word	.LC3
	.size	op_assign, .-op_assign
	.section	.text.mjs_get_this,"ax",%progbits
	.align	1
	.global	mjs_get_this
	.syntax unified
	.thumb
	.thumb_func
	.type	mjs_get_this, %function
mjs_get_this:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	ldrd	r0, [r0, #152]
	bx	lr
	.size	mjs_get_this, .-mjs_get_this
	.section	.rodata.mjs_execute.str1.1,"aMS",%progbits,1
.LC4:
	.ascii	"append to non-array\000"
.LC5:
	.ascii	"length\000"
.LC6:
	.ascii	"at\000"
.LC7:
	.ascii	"charCodeAt\000"
.LC8:
	.ascii	"indexOf\000"
.LC9:
	.ascii	"slice\000"
.LC10:
	.ascii	"toUpperCase\000"
.LC11:
	.ascii	"toLowerCase\000"
.LC12:
	.ascii	"apply\000"
.LC13:
	.ascii	"toString\000"
.LC14:
	.ascii	"splice\000"
.LC15:
	.ascii	"push\000"
.LC16:
	.ascii	"index must be a number\000"
.LC17:
	.ascii	"byteLength\000"
.LC18:
	.ascii	"getPtr\000"
.LC19:
	.ascii	"buffer\000"
.LC20:
	.ascii	"type error\000"
.LC21:
	.ascii	"scopes underflow\000"
.LC22:
	.ascii	"can't iterate over non-object value\000"
.LC23:
	.ascii	"calling non-callable\000"
.LC24:
	.ascii	"cannot return\000"
.LC25:
	.ascii	"Use ===, not ==\000"
.LC26:
	.ascii	"Use !==, not !=\000"
	.global	__aeabi_dcmpgt
	.global	__aeabi_dcmpge
	.global	__aeabi_dcmple
.LC27:
	.ascii	"\000"
.LC28:
	.ascii	"only number 0 .. 255 can be assigned\000"
.LC29:
	.ascii	"unsupported object type\000"
.LC30:
	.ascii	"invalid operand for ++\000"
.LC31:
	.ascii	"invalid operand for --\000"
.LC32:
	.ascii	"misplaced 'continue'\000"
.LC33:
	.ascii	"misplaced 'break'\000"
.LC34:
	.ascii	"Unknown opcode: %d, off %d+%d\000"
	.section	.text.mjs_execute,"ax",%progbits
	.align	1
	.global	mjs_execute
	.syntax unified
	.thumb
	.thumb_func
	.type	mjs_execute, %function
mjs_execute:
	@ args = 0, pretend = 0, frame = 104
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, r8, r9, r10, fp, lr}
	sub	sp, sp, #124
	ldr	r3, [r0, #32]
	str	r3, [sp, #52]
	ldr	r3, [r0, #44]
	str	r3, [sp, #56]
	ldr	r3, [r0, #56]
	str	r3, [sp, #60]
	ldr	r3, [r0, #68]
	str	r3, [sp, #64]
	ldr	r3, [r0, #80]
	str	r1, [sp, #48]
	mov	r4, r0
	str	r2, [sp, #76]
	str	r3, [sp, #68]
	bl	mjs_bcode_part_get_by_offset
	ldr	r3, [r0]
	str	r3, [sp, #24]
	movs	r2, #0
	ldr	r3, [r0, #4]
	str	r3, [sp, #20]
	mov	r1, r2
	ldr	r3, [r0, #8]
	str	r3, [sp, #28]
	mov	r0, r4
	bl	mjs_set_errorf
	ldr	r0, [r4, #180]
	bl	free
	movs	r3, #0
	ldr	r2, [sp, #24]
	str	r3, [r4, #180]
	ldr	r3, [sp, #48]
	sub	fp, r3, r2
	movs	r3, #39
.L423:
	str	r3, [sp, #32]
	ldr	r3, [sp, #28]
	cmp	fp, r3
	bcs	.L230
	ldrb	r3, [r4, #272]	@ zero_extendqisi2
	str	fp, [r4, #200]
	lsls	r3, r3, #30
	bpl	.L119
	mov	r0, r4
	bl	maybe_gc
	cbz	r0, .L119
	ldrb	r3, [r4, #272]	@ zero_extendqisi2
	bfc	r3, #1, #1
	strb	r3, [r4, #272]
.L119:
	ldr	r3, [sp, #20]
	ldrb	r3, [r3, fp]	@ zero_extendqisi2
	str	r3, [sp, #36]
	mov	r2, r3
	cmp	r2, #38
	bhi	.L121
	tbh	[pc, r2, lsl #1]
.L123:
	.2byte	(.L161-.L123)/2
	.2byte	(.L159-.L123)/2
	.2byte	(.L158-.L123)/2
	.2byte	(.L157-.L123)/2
	.2byte	(.L156-.L123)/2
	.2byte	(.L121-.L123)/2
	.2byte	(.L155-.L123)/2
	.2byte	(.L154-.L123)/2
	.2byte	(.L153-.L123)/2
	.2byte	(.L152-.L123)/2
	.2byte	(.L151-.L123)/2
	.2byte	(.L150-.L123)/2
	.2byte	(.L149-.L123)/2
	.2byte	(.L148-.L123)/2
	.2byte	(.L147-.L123)/2
	.2byte	(.L146-.L123)/2
	.2byte	(.L145-.L123)/2
	.2byte	(.L144-.L123)/2
	.2byte	(.L143-.L123)/2
	.2byte	(.L142-.L123)/2
	.2byte	(.L141-.L123)/2
	.2byte	(.L140-.L123)/2
	.2byte	(.L139-.L123)/2
	.2byte	(.L138-.L123)/2
	.2byte	(.L137-.L123)/2
	.2byte	(.L136-.L123)/2
	.2byte	(.L135-.L123)/2
	.2byte	(.L134-.L123)/2
	.2byte	(.L133-.L123)/2
	.2byte	(.L132-.L123)/2
	.2byte	(.L131-.L123)/2
	.2byte	(.L130-.L123)/2
	.2byte	(.L129-.L123)/2
	.2byte	(.L128-.L123)/2
	.2byte	(.L127-.L123)/2
	.2byte	(.L126-.L123)/2
	.2byte	(.L125-.L123)/2
	.2byte	(.L124-.L123)/2
	.2byte	(.L122-.L123)/2
	.p2align 1
.L125:
	ldr	r3, [sp, #20]
	add	r3, r3, fp
	ldr	r3, [r3, #5]	@ unaligned
.L413:
	add	fp, fp, r3
	b	.L161
.L145:
	bl	mjs_mk_null
.L456:
	mov	r2, r0
	mov	r3, r1
	b	.L412
.L144:
	bl	mjs_mk_undefined
	b	.L456
.L148:
	movs	r1, #0
.L468:
	mov	r0, r4
	bl	mjs_mk_boolean
	b	.L456
.L149:
	movs	r1, #1
	b	.L468
.L143:
	mov	r0, r4
	bl	mjs_mk_object
	b	.L456
.L142:
	mov	r0, r4
	bl	mjs_mk_array
	b	.L456
.L141:
	ldr	r3, [sp, #20]
	add	r0, fp, #1
	add	r0, r0, r3
	add	r1, sp, #112
	bl	cs_varint_decode_unsafe
	ldr	r3, [sp, #24]
	add	r1, fp, r3
	subs	r1, r1, r0
	mov	r0, r4
	bl	mjs_mk_function
.L461:
	mov	r2, r0
	mov	r3, r1
	mov	r0, r4
	bl	mjs_push
	ldr	r3, [sp, #112]
	b	.L413
.L140:
	ldrd	r2, [r4, #152]
.L412:
	mov	r0, r4
	bl	mjs_push
	b	.L161
.L156:
	ldr	r3, [sp, #20]
	add	r0, fp, #1
	add	r0, r0, r3
	add	r1, sp, #112
	bl	cs_varint_decode_unsafe
	ldr	r3, [sp, #112]
	add	r3, r3, r0
	b	.L413
.L154:
	ldr	r3, [sp, #20]
	add	r0, fp, #1
	add	r0, r0, r3
	add	r1, sp, #112
	bl	cs_varint_decode_unsafe
	ldr	r3, [sp, #112]
	mov	r5, r0
	mov	r0, r4
	add	fp, fp, r3
	bl	mjs_pop
	mov	r2, r0
	mov	r3, r1
	mov	r0, r4
	bl	mjs_is_truthy
	cbnz	r0, .L161
	ldr	r3, .L475
	movs	r2, #0
	mov	r0, r4
	bl	mjs_push
.L418:
	add	fp, fp, r5
	b	.L161
.L155:
	ldr	r3, [sp, #20]
	add	r0, fp, #1
	add	r0, r0, r3
	add	r1, sp, #112
	bl	cs_varint_decode_unsafe
	ldr	r3, [sp, #112]
	mov	r5, r0
	add	r0, r4, #28
	add	fp, fp, r3
	bl	vtop
	mov	r2, r0
	mov	r3, r1
	mov	r0, r4
	bl	mjs_is_truthy
	cmp	r0, #0
	bne	.L418
.L161:
	ldr	r3, [r4, #204]
	cbz	r3, .L289
	mov	r0, r4
	blx	r3
.L289:
	ldrb	r3, [r4, #184]	@ zero_extendqisi2
	cmp	r3, #0
	beq	.L290
	cmp	r3, #9
	bne	.L291
	movs	r3, #0
	strb	r3, [r4, #184]
.L230:
	ldr	r1, [sp, #48]
	ldrb	r5, [r4, #184]	@ zero_extendqisi2
	mov	r0, r4
	bl	mjs_bcode_part_get_by_offset
	ldrb	r3, [r0, #12]	@ zero_extendqisi2
	bfi	r3, r5, #0, #4
	strb	r3, [r0, #12]
	mov	r0, r4
	bl	mjs_pop
	ldr	r3, [sp, #76]
	strd	r0, [r3]
	ldrb	r0, [r4, #184]	@ zero_extendqisi2
	add	sp, sp, #124
	@ sp needed
	pop	{r4, r5, r6, r7, r8, r9, r10, fp, pc}
.L153:
	ldr	r3, [sp, #20]
	add	r0, fp, #1
	add	r0, r0, r3
	add	r1, sp, #112
	bl	cs_varint_decode_unsafe
	ldr	r3, [sp, #112]
	mov	r5, r0
	add	r0, r4, #28
	add	fp, fp, r3
	bl	vtop
	mov	r2, r0
	mov	r3, r1
	mov	r0, r4
	bl	mjs_is_truthy
	cmp	r0, #0
	bne	.L161
	b	.L418
.L152:
	add	r0, r4, #28
	bl	vtop
	mov	r2, r0
	mov	r3, r1
	mov	r0, r4
	bl	mjs_find_scope
	b	.L456
.L138:
	mov	r0, r4
	bl	mjs_pop
	mov	r6, r0
	mov	r0, r4
	mov	r5, r1
	bl	mjs_pop
	mov	r2, r6
	strd	r0, r1, [sp]
	mov	r8, r0
	mov	r3, r5
	mov	r0, r4
	mov	r7, r1
	bl	mjs_get_own_property_v
	cmp	r0, #0
	bne	.L161
	ldr	r3, .L475
	strd	r8, r7, [sp]
	movs	r2, #0
	strd	r2, [sp, #8]
	mov	r2, r6
	mov	r3, r5
.L422:
	mov	r0, r4
	bl	mjs_set_v
	b	.L161
.L136:
	mov	r0, r4
	bl	mjs_pop
	mov	r6, r0
	mov	r0, r4
	mov	r5, r1
	bl	mjs_pop
	strd	r6, r5, [sp]
	mov	r2, r0
	mov	r3, r1
	mov	r0, r4
	bl	mjs_array_push
	cmp	r0, #0
	beq	.L161
	ldr	r2, .L475+4
.L462:
	movs	r1, #3
	b	.L415
.L139:
	mov	r0, r4
	bl	mjs_pop
	mov	r6, r0
	mov	r0, r4
	mov	r5, r1
	bl	mjs_pop
	movs	r3, #0
	strd	r3, r3, [sp, #88]
	add	r3, sp, #92
	strd	r0, r1, [sp, #104]
	str	r3, [sp]
	mov	r9, r0
	mov	r8, r1
	add	r3, sp, #84
	add	r2, sp, #88
	add	r1, sp, #104
	mov	r0, r4
	bl	mjs_to_string
	mov	r10, r0
	cbz	r0, .L165
.L425:
	ldr	r3, [sp, #92]
	cbz	r3, .L167
	ldr	r0, [sp, #88]
.L407:
	bl	free
.L167:
	mov	r0, r6
	mov	r1, r5
	bl	mjs_is_object
	cmp	r0, #0
	beq	.L224
	strd	r9, r8, [sp]
	mov	r2, r6
	mov	r3, r5
	mov	r0, r4
	bl	mjs_get_v_proto
.L409:
	mov	r8, r0
	mov	r7, r1
	b	.L178
.L165:
	mov	r0, r6
	mov	r1, r5
	bl	mjs_is_string
	ldr	r7, [sp, #88]
	cmp	r0, #0
	beq	.L168
	ldr	r1, [sp, #84]
	str	r10, [sp, #96]
	add	r2, sp, #96
	mov	r0, r7
	strd	r6, r5, [sp, #112]
	bl	cstr_to_ulong
	ldr	r1, .L475+8
	mov	r10, r0
	mov	r0, r7
	bl	strcmp
	cbnz	r0, .L169
	add	r2, sp, #100
	add	r1, sp, #112
	mov	r0, r4
	bl	mjs_get_string
	ldr	r0, [sp, #100]
.L466:
	bl	__aeabi_ui2d
	vmov	d0, r0, r1
	mov	r0, r4
	bl	mjs_mk_number
	b	.L448
.L169:
	ldr	r1, .L475+12
	mov	r0, r7
	bl	strcmp
	cbz	r0, .L172
	ldr	r1, .L475+16
	mov	r0, r7
	bl	strcmp
	cbnz	r0, .L173
.L172:
	ldr	r1, .L475+20
.L465:
	mov	r0, r4
	bl	mjs_mk_foreign_func
	b	.L448
.L173:
	ldr	r1, .L475+24
	mov	r0, r7
	bl	strcmp
	cbnz	r0, .L176
	ldr	r1, .L475+28
	b	.L465
.L176:
	ldr	r1, .L475+32
	mov	r0, r7
	bl	strcmp
	cbnz	r0, .L179
	ldr	r1, .L475+36
	b	.L465
.L179:
	ldr	r1, .L475+40
	mov	r0, r7
	bl	strcmp
	cbnz	r0, .L181
	ldr	r1, .L475+44
	b	.L465
.L181:
	ldr	r1, .L475+48
	mov	r0, r7
	bl	strcmp
	cbnz	r0, .L183
	ldr	r1, .L475+52
	b	.L465
.L183:
	ldr	r3, [sp, #96]
	cmp	r3, #0
	beq	.L425
	add	r2, sp, #100
	add	r1, sp, #112
	mov	r0, r4
	bl	mjs_get_string
	cmp	r10, #0
	blt	.L467
	ldr	r3, [sp, #100]
	cmp	r10, r3
	bge	.L467
	movs	r3, #1
	add	r1, r0, r10
	mov	r2, r3
	mov	r0, r4
	bl	mjs_mk_string
.L448:
	mov	r8, r0
	mov	r7, r1
	b	.L205
.L168:
	cbz	r7, .L189
	ldr	r2, [sp, #84]
	cmp	r2, #5
	bne	.L189
	ldr	r1, .L475+56
	mov	r0, r7
	bl	strncmp
	cbnz	r0, .L189
	ldr	r1, .L475+60
	b	.L465
.L189:
	mov	r0, r6
	mov	r1, r5
	bl	mjs_is_number
	cbz	r0, .L192
	ldr	r7, [sp, #88]
	ldr	r1, .L475+64
	mov	r0, r7
	bl	strcmp
	cbz	r0, .L193
.L201:
	ldr	r3, [sp, #92]
	cmp	r3, #0
	beq	.L167
	mov	r0, r7
	b	.L407
.L193:
	ldr	r1, .L475+68
	b	.L465
.L192:
	mov	r0, r6
	mov	r1, r5
	bl	mjs_is_array
	mov	r7, r0
	cmp	r0, #0
	beq	.L196
	ldr	r7, [sp, #88]
	ldr	r1, .L475+72
	mov	r0, r7
	bl	strcmp
	cbnz	r0, .L197
	ldr	r1, .L475+76
	b	.L465
.L197:
	ldr	r1, .L475+80
	mov	r0, r7
	bl	strcmp
	cbnz	r0, .L199
	ldr	r1, .L475+84
	b	.L465
.L476:
	.align	2
.L475:
	.word	-851968
	.word	.LC4
	.word	.LC5
	.word	.LC6
	.word	.LC7
	.word	mjs_string_char_code_at
	.word	.LC8
	.word	mjs_string_index_of
	.word	.LC9
	.word	mjs_string_slice
	.word	.LC10
	.word	mjs_string_to_upper_case
	.word	.LC11
	.word	mjs_string_to_lower_case
	.word	.LC12
	.word	mjs_apply_
	.word	.LC13
	.word	mjs_number_to_string
	.word	.LC14
	.word	mjs_array_splice
	.word	.LC15
	.word	mjs_array_push_internal
.L199:
	ldr	r1, .L477
	mov	r0, r7
	bl	strcmp
	cmp	r0, #0
	bne	.L201
	mov	r2, r6
	mov	r3, r5
	mov	r0, r4
	bl	mjs_array_length
	b	.L466
.L196:
	mov	r0, r6
	mov	r1, r5
	bl	mjs_is_foreign
	cbz	r0, .L203
	ldrd	r1, r0, [sp, #84]
	add	r2, sp, #112
	str	r7, [sp, #112]
	bl	cstr_to_ulong
	ldr	r3, [sp, #112]
	mov	r7, r0
	cbnz	r3, .L204
	ldr	r2, .L477+4
	movs	r1, #3
	mov	r0, r4
	bl	mjs_prepend_errorf
.L467:
	ldr	r7, .L477+8
	mov	r8, #0
.L205:
	ldr	r3, [sp, #92]
	cbz	r3, .L178
	ldr	r0, [sp, #88]
	bl	free
.L178:
	mov	r2, r8
	mov	r3, r7
	mov	r0, r4
	bl	mjs_push
	ldr	r3, [sp, #32]
	cmp	r3, #9
	ittet	eq
	ldreq	r3, .L477+8
	moveq	r2, #0
	strdne	r6, r5, [r4, #168]
	strdeq	r2, [r4, #168]
	b	.L161
.L204:
	mov	r2, r6
	mov	r3, r5
	mov	r0, r4
	bl	mjs_get_ptr
	ldrb	r0, [r0, r7]	@ zero_extendqisi2
	b	.L466
.L203:
	mov	r0, r6
	mov	r1, r5
	bl	mjs_is_array_buf
	cbz	r0, .L208
	ldr	r7, [sp, #88]
	ldr	r1, .L477+12
	mov	r0, r7
	bl	strcmp
	cbnz	r0, .L209
	add	r3, sp, #112
	str	r3, [sp]
	str	r0, [sp, #112]
	mov	r2, r6
	mov	r3, r5
.L474:
	mov	r0, r4
	bl	mjs_array_buf_get_ptr
	ldr	r0, [sp, #112]
	b	.L466
.L209:
	ldr	r1, .L477+16
	mov	r0, r7
	bl	strcmp
	cbnz	r0, .L211
	str	r0, [sp]
	mov	r2, r6
	mov	r3, r5
	mov	r0, r4
	bl	mjs_array_buf_get_ptr
	mov	r1, r0
	mov	r0, r4
	bl	mjs_mk_foreign
	b	.L448
.L211:
	ldr	r1, .L477+20
	mov	r0, r7
	bl	strcmp
	cmp	r0, #0
	bne	.L201
	ldr	r1, .L477+24
	b	.L465
.L208:
	mov	r0, r6
	mov	r1, r5
	bl	mjs_is_data_view
	cmp	r0, #0
	beq	.L425
	ldr	r7, [sp, #88]
	ldr	r1, .L477+12
	mov	r0, r7
	bl	strcmp
	cbnz	r0, .L216
	str	r0, [sp, #112]
	mov	r2, r6
	mov	r3, r5
	mov	r0, r4
	bl	mjs_dataview_get_buf
	mov	r3, r1
	add	r1, sp, #112
	mov	r2, r0
	str	r1, [sp]
	b	.L474
.L216:
	ldr	r1, .L477
	mov	r0, r7
	bl	strcmp
	cbnz	r0, .L219
	mov	r2, r6
	mov	r3, r5
	mov	r0, r4
	bl	mjs_dataview_get_len
	b	.L448
.L219:
	ldr	r1, .L477+28
	mov	r0, r7
	bl	strcmp
	cmp	r0, #0
	bne	.L201
	mov	r2, r6
	mov	r3, r5
	mov	r0, r4
	bl	mjs_dataview_get_buf
	b	.L448
.L224:
	mov	r0, r6
	mov	r1, r5
	bl	mjs_is_data_view
	cbz	r0, .L225
	mov	r0, r9
	mov	r1, r8
	bl	mjs_is_number
	cbz	r0, .L225
	strd	r9, r8, [sp]
	mov	r2, r6
	mov	r3, r5
	mov	r0, r4
	bl	mjs_dataview_get_prop
	b	.L409
.L225:
	ldr	r2, .L477+32
	ldr	r7, .L477+8
	movs	r1, #3
	mov	r0, r4
	bl	mjs_prepend_errorf
	mov	r8, #0
	b	.L178
.L133:
	ldr	r3, [r4, #68]
	cmp	r3, #1
	bhi	.L227
	ldr	r2, .L477+36
.L463:
	movs	r1, #5
.L415:
	mov	r0, r4
	bl	mjs_set_errorf
	b	.L161
.L227:
	add	r0, r4, #64
	bl	mjs_pop_val
	b	.L161
.L134:
	mov	r0, r4
	bl	mjs_mk_object
	mov	r2, r0
	mov	r3, r1
	add	r0, r4, #64
.L421:
	bl	push_mjs_val
	b	.L161
.L151:
	add	r0, r4, #64
.L459:
	bl	vtop
	b	.L456
.L150:
	ldr	r3, [sp, #20]
	add	r0, fp, #1
	add	r0, r0, r3
	add	r1, sp, #112
	bl	cs_varint_decode_unsafe
	ldr	r1, [sp, #112]
	mov	r5, r0
	adds	r1, r1, #1
	ldr	r0, [sp, #20]
	add	r1, r1, fp
	add	r1, r1, r0
	movs	r3, #1
	mov	r2, r5
	mov	r0, r4
	bl	mjs_mk_string
.L471:
	mov	r2, r0
	mov	r3, r1
	mov	r0, r4
	bl	mjs_push
	ldr	r3, [sp, #112]
.L460:
	add	r3, r3, r5
	b	.L413
.L147:
	ldr	r3, [sp, #20]
	add	r0, fp, #1
	add	r0, r0, r3
	add	r1, sp, #112
	bl	cs_varint_decode_unsafe
	bl	__aeabi_l2d
	vmov	d0, r0, r1
	mov	r0, r4
	bl	mjs_mk_number
	b	.L461
.L146:
	ldr	r3, [sp, #20]
	add	r0, fp, #1
	add	r1, sp, #112
	add	r0, r0, r3
	bl	cs_varint_decode_unsafe
	mov	r5, r0
	ldr	r0, [sp, #112]
	ldr	r3, [sp, #20]
	adds	r0, r0, #1
	add	r0, r0, fp
	add	r0, r0, r3
	movs	r1, #0
	bl	strtod
	mov	r0, r4
	bl	mjs_mk_number
	b	.L471
.L122:
	add	r6, r4, #28
	mov	r1, #-1
	mov	r0, r6
	bl	vptr
	mvn	r1, #1
	mov	r5, r0
	mov	r0, r6
	bl	vptr
	ldrd	r8, [r0]
	mov	r0, r8
	mov	r1, r9
	bl	mjs_is_object
	cbz	r0, .L228
	mvn	r1, #2
	mov	r0, r6
	bl	vptr
	mov	r2, r8
	ldrd	r6, [r0]
	mov	r3, r9
	str	r5, [sp]
	mov	r0, r4
	bl	mjs_next
	cmn	r1, #851968
	it	eq
	cmpeq	r0, #0
	mov	r8, r0
	mov	r5, r1
	beq	.L161
	mov	r2, r6
	mov	r3, r7
	mov	r0, r4
	bl	mjs_find_scope
	strd	r8, r5, [sp, #8]
	strd	r6, [sp]
	mov	r2, r0
	mov	r3, r1
	b	.L422
.L228:
	ldr	r2, .L477+40
	b	.L462
.L131:
	mov	r0, r4
	bl	call_stack_restore_frame
	mvn	r3, #-2147483648
	cmp	r0, r3
	mov	fp, r0
	beq	.L230
	mov	r1, r0
	mov	r0, r4
	bl	mjs_bcode_part_get_by_offset
	ldr	r3, [r0]
	str	r3, [sp, #24]
	ldr	r3, [r0, #4]
	str	r3, [sp, #20]
	ldr	r3, [r0, #8]
	str	r3, [sp, #28]
	ldr	r3, [sp, #24]
	sub	fp, fp, r3
	b	.L161
.L124:
	ldr	r3, [sp, #32]
	cmp	r3, #22
	ittt	ne
	ldrne	r3, .L477+8
	movne	r2, #0
	strdne	r2, [r4, #168]
	add	r5, r4, #52
	ldrd	r2, [r4, #168]
	mov	r0, r5
	bl	push_mjs_val
	add	r0, r4, #28
	bl	mjs_stack_size
	bl	__aeabi_ui2d
	vmov	d0, r0, r1
	mov	r0, r4
	bl	mjs_mk_number
	mov	r2, r0
	mov	r3, r1
	mov	r0, r5
	b	.L421
.L478:
	.align	2
.L477:
	.word	.LC5
	.word	.LC16
	.word	-851968
	.word	.LC17
	.word	.LC18
	.word	.LC9
	.word	mjs_array_buf_slice
	.word	.LC19
	.word	.LC20
	.word	.LC21
	.word	.LC22
.L132:
	add	r8, r4, #52
	mov	r0, r8
	bl	vtop
	mov	r2, r0
	mov	r3, r1
	mov	r7, r0
	mov	r0, r4
	mov	r6, r1
	bl	mjs_get_int
	subs	r1, r0, #1
	add	r0, r4, #28
	bl	vptr
	mov	r5, r0
	mov	r0, r8
	bl	mjs_pop_val
	ldrd	r0, [r5]
	bl	mjs_is_function
	cbz	r0, .L232
	ldr	r1, [sp, #24]
	mov	r2, r7
	mov	r3, r6
	add	r1, r1, fp
	mov	r0, r4
	bl	call_stack_push_frame
	ldrd	r0, [r5]
	bl	mjs_get_func_addr
	add	fp, r0, #-1
	mov	r1, fp
	mov	r0, r4
	bl	mjs_bcode_part_get_by_offset
	ldr	r3, [r0]
	str	r3, [sp, #24]
	ldr	r3, [r0, #4]
	str	r3, [sp, #20]
	ldr	r3, [r0, #8]
	str	r3, [sp, #28]
	ldr	r3, [sp, #24]
	sub	fp, fp, r3
	ldr	r3, .L479
	movs	r2, #0
	strd	r2, [r5]
	b	.L161
.L232:
	ldrd	r0, [r5]
	bl	mjs_is_string
	cbz	r0, .L233
.L234:
	ldr	r1, [sp, #24]
	mov	r0, r4
	mov	r2, r7
	mov	r3, r6
	add	r1, fp, r1
	bl	call_stack_push_frame
	mov	r0, r4
	bl	mjs_ffi_call2
.L419:
	mov	r0, r4
	bl	call_stack_restore_frame
	b	.L161
.L233:
	ldrd	r0, [r5]
	bl	mjs_is_ffi_sig
	cmp	r0, #0
	bne	.L234
	ldrd	r0, [r5]
	bl	mjs_is_foreign
	cbz	r0, .L235
	ldr	r1, [sp, #24]
	mov	r2, r7
	mov	r3, r6
	add	r1, fp, r1
	mov	r0, r4
	bl	call_stack_push_frame
	ldrd	r2, [r5]
	mov	r0, r4
	bl	mjs_get_ptr
	mov	r3, r0
	mov	r0, r4
	blx	r3
	b	.L419
.L235:
	ldr	r2, .L479+4
	b	.L462
.L135:
	ldr	r3, [sp, #20]
	add	r0, fp, #1
	add	r0, r0, r3
	add	r1, sp, #104
	bl	cs_varint_decode_unsafe
	mov	r8, r0
	ldr	r0, [sp, #104]
	ldr	r3, [sp, #20]
	adds	r0, r0, #1
	add	r0, r0, fp
	add	r0, r0, r3
	add	r1, sp, #112
	bl	cs_varint_decode_unsafe
	ldr	r3, [sp, #112]
	ldr	r1, [sp, #104]
	add	r1, r1, r3
	mov	r5, r0
	adds	r1, r1, #1
	ldr	r0, [sp, #20]
	add	r1, r1, fp
	movs	r3, #1
	mov	r2, r5
	add	r1, r1, r0
	mov	r0, r4
	bl	mjs_mk_string
	mov	r10, r0
	add	r0, r4, #64
	mov	r9, r1
	bl	vtop
	mov	r7, r0
	mov	r6, r1
	mov	r0, r4
	mov	r1, r8
	bl	mjs_arg
	mov	r2, r7
	strd	r0, [sp, #8]
	mov	r3, r6
	strd	r10, r9, [sp]
	mov	r0, r4
	bl	mjs_set_v
	ldr	r3, [sp, #104]
	ldr	r2, [sp, #112]
	add	r3, r3, r2
	b	.L460
.L127:
	add	r5, r4, #40
	mov	r0, r5
	bl	mjs_stack_size
	cmp	r0, #4
	bhi	.L236
	ldr	r2, .L479+8
	b	.L463
.L236:
	mov	r1, #-1
	mov	r0, r5
	bl	vptr
	ldrd	r2, [r0]
	mov	r0, r4
	bl	mjs_get_int
	subs	r1, r0, #1
	add	r0, r4, #28
	bl	vptr
	mov	r5, r0
	mov	r0, r4
	bl	mjs_pop
	strd	r0, [r5]
	b	.L161
.L137:
	ldr	r3, [sp, #20]
	add	fp, fp, #1
	ldrb	r5, [r3, fp]	@ zero_extendqisi2
	cmp	r5, #53
	bhi	.L237
	cmp	r5, #4
	bls	.L161
	subs	r3, r5, #5
	cmp	r3, #48
	bhi	.L161
	adr	r2, .L240
	ldr	pc, [r2, r3, lsl #2]
	.p2align 2
.L240:
	.word	.L267+1
	.word	.L161+1
	.word	.L161+1
	.word	.L161+1
	.word	.L161+1
	.word	.L161+1
	.word	.L161+1
	.word	.L244+1
	.word	.L244+1
	.word	.L244+1
	.word	.L244+1
	.word	.L244+1
	.word	.L244+1
	.word	.L244+1
	.word	.L244+1
	.word	.L161+1
	.word	.L161+1
	.word	.L266+1
	.word	.L265+1
	.word	.L264+1
	.word	.L263+1
	.word	.L244+1
	.word	.L244+1
	.word	.L262+1
	.word	.L261+1
	.word	.L260+1
	.word	.L259+1
	.word	.L258+1
	.word	.L257+1
	.word	.L256+1
	.word	.L255+1
	.word	.L254+1
	.word	.L253+1
	.word	.L252+1
	.word	.L251+1
	.word	.L250+1
	.word	.L249+1
	.word	.L161+1
	.word	.L161+1
	.word	.L248+1
	.word	.L247+1
	.word	.L246+1
	.word	.L245+1
	.word	.L244+1
	.word	.L243+1
	.word	.L161+1
	.word	.L242+1
	.word	.L241+1
	.word	.L239+1
	.p2align 1
.L237:
	cmp	r5, #227
	bne	.L161
	mov	r0, r4
	bl	mjs_pop
	bl	mjs_typeof
	movs	r3, #1
	mov	r1, r0
	mov	r2, #-1
	mov	r0, r4
	bl	mjs_mk_string
	b	.L456
.L244:
	mov	r0, r4
	bl	mjs_pop
	mov	r7, r0
	mov	r0, r4
	mov	r6, r1
	bl	mjs_pop
	strd	r7, r6, [sp]
	mov	r2, r0
	mov	r3, r1
	str	r5, [sp, #8]
	mov	r0, r4
	bl	do_op
	b	.L456
.L242:
	mov	r0, r4
	bl	mjs_pop
	mov	r2, r0
	mov	r3, r1
	mov	r0, r4
	bl	mjs_get_double
	vmov	r2, r3, d0
	add	r3, r3, #-2147483648
	vstr.32	s0, [sp, #40]	@ int
	str	r3, [sp, #44]
	vldr.64	d0, [sp, #40]
.L469:
	mov	r0, r4
	bl	mjs_mk_number
	b	.L456
.L266:
	mov	r0, r4
	bl	mjs_pop
	mov	r2, r0
	mov	r3, r1
	mov	r0, r4
	bl	mjs_is_truthy
.L470:
	clz	r1, r0
	lsrs	r1, r1, #5
	b	.L468
.L265:
	mov	r0, r4
	bl	mjs_pop
	mov	r2, r0
	mov	r3, r1
	mov	r0, r4
	bl	mjs_get_double
	vmov	r0, r1, d0
	bl	__aeabi_d2lz
	mvns	r0, r0
	mvns	r1, r1
	bl	__aeabi_l2d
	vmov	d0, r0, r1
	b	.L469
.L252:
	ldr	r2, .L479+12
.L464:
	movs	r1, #6
	b	.L415
.L251:
	ldr	r2, .L479+16
	b	.L464
.L248:
	mov	r0, r4
	bl	mjs_pop
	mov	r6, r0
	mov	r0, r4
	mov	r5, r1
	bl	mjs_pop
	mov	r2, r6
	strd	r0, [sp]
	mov	r3, r5
	mov	r0, r4
	bl	check_equal
	mov	r1, r0
	b	.L468
.L247:
	mov	r0, r4
	bl	mjs_pop
	mov	r6, r0
	mov	r0, r4
	mov	r5, r1
	bl	mjs_pop
	mov	r2, r6
	strd	r0, [sp]
	mov	r3, r5
	mov	r0, r4
	bl	check_equal
	b	.L470
.L264:
	mov	r0, r4
	bl	mjs_pop
	mov	r2, r0
	mov	r3, r1
	mov	r0, r4
	bl	mjs_get_double
	mov	r0, r4
	vmov	r6, r7, d0
	bl	mjs_pop
	mov	r2, r0
	mov	r3, r1
	mov	r0, r4
	bl	mjs_get_double
	mov	r0, r6
	vmov	r2, r3, d0
	mov	r1, r7
	bl	__aeabi_dcmpgt
.L472:
	subs	r1, r0, #0
	it	ne
	movne	r1, #1
	b	.L468
.L263:
	mov	r0, r4
	bl	mjs_pop
	mov	r2, r0
	mov	r3, r1
	mov	r0, r4
	bl	mjs_get_double
	mov	r0, r4
	vmov	r6, r7, d0
	bl	mjs_pop
	mov	r2, r0
	mov	r3, r1
	mov	r0, r4
	bl	mjs_get_double
	mov	r0, r6
	vmov	r2, r3, d0
	mov	r1, r7
	bl	__aeabi_dcmplt
	b	.L472
.L480:
	.align	2
.L479:
	.word	-851968
	.word	.LC23
	.word	.LC24
	.word	.LC25
	.word	.LC26
.L250:
	mov	r0, r4
	bl	mjs_pop
	mov	r2, r0
	mov	r3, r1
	mov	r0, r4
	bl	mjs_get_double
	mov	r0, r4
	vmov	r6, r7, d0
	bl	mjs_pop
	mov	r2, r0
	mov	r3, r1
	mov	r0, r4
	bl	mjs_get_double
	mov	r0, r6
	vmov	r2, r3, d0
	mov	r1, r7
	bl	__aeabi_dcmpge
	b	.L472
.L249:
	mov	r0, r4
	bl	mjs_pop
	mov	r2, r0
	mov	r3, r1
	mov	r0, r4
	bl	mjs_get_double
	mov	r0, r4
	vmov	r6, r7, d0
	bl	mjs_pop
	mov	r2, r0
	mov	r3, r1
	mov	r0, r4
	bl	mjs_get_double
	mov	r0, r6
	vmov	r2, r3, d0
	mov	r1, r7
	bl	__aeabi_dcmple
	b	.L472
.L267:
	mov	r0, r4
	bl	mjs_pop
	mov	r10, r0
	mov	r0, r4
	mov	r5, r1
	bl	mjs_pop
	mov	r7, r0
	mov	r0, r4
	mov	r6, r1
	bl	mjs_pop
	mov	r9, r0
	mov	r8, r1
	mov	r0, r7
	mov	r1, r6
	bl	mjs_is_object
	cbz	r0, .L273
	strd	r10, r5, [sp, #8]
	strd	r9, r8, [sp]
	mov	r2, r7
	mov	r3, r6
	mov	r0, r4
	bl	mjs_set_v
.L277:
	mov	r2, r10
.L416:
	mov	r3, r5
	b	.L412
.L273:
	mov	r0, r7
	mov	r1, r6
	bl	mjs_is_data_view
	cbz	r0, .L275
	strd	r10, r5, [sp, #8]
	strd	r9, r8, [sp]
	mov	r2, r7
	mov	r3, r6
	mov	r0, r4
	bl	mjs_dataview_set_prop
	mov	r1, r0
	cmp	r0, #0
	beq	.L277
	ldr	r2, .L481+8
.L411:
	mov	r0, r4
	bl	mjs_prepend_errorf
	b	.L277
.L275:
	mov	r0, r7
	mov	r1, r6
	bl	mjs_is_foreign
	cbz	r0, .L278
	mov	r2, r9
	mov	r3, r8
	mov	r0, r4
	bl	mjs_get_int
	mov	r2, r10
	str	r0, [sp, #72]
	mov	r3, r5
	mov	r0, r4
	bl	mjs_get_int
	mov	r1, r8
	str	r0, [sp, #32]
	mov	r0, r9
	bl	mjs_is_number
	cbnz	r0, .L279
	ldr	r2, .L481+12
.L410:
	ldr	r5, .L481+16
	movs	r1, #3
	mov	r0, r4
	bl	mjs_prepend_errorf
	mov	r10, #0
	b	.L277
.L279:
	mov	r0, r10
	mov	r1, r5
	bl	mjs_is_number
	cbz	r0, .L281
	ldr	r3, [sp, #32]
	cmp	r3, #255
	bls	.L282
.L281:
	ldr	r2, .L481+20
	b	.L410
.L282:
	mov	r2, r7
	mov	r3, r6
	mov	r0, r4
	bl	mjs_get_ptr
	ldr	r3, [sp, #72]
	ldr	r2, [sp, #32]
	strb	r2, [r0, r3]
	b	.L277
.L278:
	ldr	r2, .L481+24
	movs	r1, #3
	b	.L411
.L241:
	mov	r0, r4
	bl	mjs_pop
	mov	r6, r0
	mov	r0, r4
	mov	r5, r1
	bl	mjs_pop
	mov	r8, r0
	mov	r7, r1
	mov	r0, r6
	mov	r1, r5
	bl	mjs_is_object
	cmp	r0, #0
	beq	.L286
	mov	r0, r8
	mov	r1, r7
	bl	mjs_is_string
	cmp	r0, #0
	beq	.L286
	mov	r3, r5
	mov	r2, r6
	strd	r8, r7, [sp]
	mov	r0, r4
	bl	mjs_get_v
	vldr.64	d0, .L481
	mov	r10, r0
	mov	r0, r4
	mov	r9, r1
	bl	mjs_mk_number
	movs	r3, #13
.L473:
	strd	r0, [sp]
	str	r3, [sp, #8]
	mov	r2, r10
	mov	r3, r9
	mov	r0, r4
	bl	do_op
	strd	r0, [sp, #8]
.L457:
	mov	r2, r6
	mov	r3, r5
	strd	r8, r7, [sp]
	mov	r0, r4
	bl	mjs_set_v
	mov	r2, r10
	mov	r3, r9
	b	.L412
.L239:
	mov	r0, r4
	bl	mjs_pop
	mov	r6, r0
	mov	r0, r4
	mov	r5, r1
	bl	mjs_pop
	mov	r8, r0
	mov	r7, r1
	mov	r0, r6
	mov	r1, r5
	bl	mjs_is_object
	cmp	r0, #0
	beq	.L285
	mov	r0, r8
	mov	r1, r7
	bl	mjs_is_string
	cmp	r0, #0
	beq	.L285
	mov	r3, r5
	mov	r2, r6
	strd	r8, r7, [sp]
	mov	r0, r4
	bl	mjs_get_v
	vldr.64	d0, .L481
	mov	r10, r0
	mov	r0, r4
	mov	r9, r1
	bl	mjs_mk_number
	movs	r3, #14
	b	.L473
.L262:
	mov	r0, r4
	bl	mjs_pop
	mov	r6, r0
	mov	r0, r4
	mov	r5, r1
	bl	mjs_pop
	mov	r8, r0
	mov	r7, r1
	mov	r0, r6
	mov	r1, r5
	bl	mjs_is_object
	cbz	r0, .L285
	mov	r0, r8
	mov	r1, r7
	bl	mjs_is_string
	cbz	r0, .L285
	mov	r3, r5
	mov	r2, r6
	strd	r8, r7, [sp]
	mov	r0, r4
	bl	mjs_get_v
	vldr.64	d0, .L481
	mov	r10, r0
	mov	r0, r4
	mov	r9, r1
	bl	mjs_mk_number
	movs	r3, #14
.L458:
	strd	r0, [sp]
	str	r3, [sp, #8]
	mov	r2, r10
	mov	r3, r9
	mov	r0, r4
	bl	do_op
	strd	r0, r1, [sp, #8]
	mov	r10, r0
	mov	r9, r1
	b	.L457
.L285:
	ldr	r2, .L481+28
	b	.L462
.L261:
	mov	r0, r4
	bl	mjs_pop
	mov	r6, r0
	mov	r0, r4
	mov	r5, r1
	bl	mjs_pop
	mov	r8, r0
	mov	r7, r1
	mov	r0, r6
	mov	r1, r5
	bl	mjs_is_object
	cbz	r0, .L286
	mov	r0, r8
	mov	r1, r7
	bl	mjs_is_string
	cbz	r0, .L286
	mov	r3, r5
	mov	r2, r6
	strd	r8, r7, [sp]
	mov	r0, r4
	bl	mjs_get_v
	vldr.64	d0, .L481
	mov	r10, r0
	mov	r0, r4
	mov	r9, r1
	bl	mjs_mk_number
	movs	r3, #13
	b	.L458
.L286:
	ldr	r2, .L481+32
	b	.L462
.L259:
	movs	r1, #14
.L414:
	mov	r0, r4
	bl	op_assign
	b	.L161
.L260:
	movs	r1, #13
	b	.L414
.L258:
	movs	r1, #12
	b	.L414
.L257:
	movs	r1, #15
	b	.L414
.L254:
	movs	r1, #16
	b	.L414
.L256:
	movs	r1, #17
	b	.L414
.L255:
	movs	r1, #18
	b	.L414
.L253:
	movs	r1, #19
	b	.L414
.L246:
	movs	r1, #26
	b	.L414
.L245:
	movs	r1, #27
	b	.L414
.L243:
	movs	r1, #48
	b	.L414
.L159:
	mov	r0, r4
	bl	mjs_pop
	b	.L161
.L158:
	add	r0, r4, #28
	b	.L459
.L157:
	mov	r0, r4
	bl	mjs_pop
	mov	r8, r0
	mov	r0, r4
	mov	r7, r1
	bl	mjs_pop
	mov	r2, r8
	mov	r6, r0
	mov	r3, r7
	mov	r0, r4
	mov	r5, r1
	bl	mjs_push
	mov	r2, r6
	b	.L416
.L130:
	ldr	r3, [sp, #20]
	add	r0, fp, #1
	add	r0, r0, r3
	add	r1, sp, #104
	bl	cs_varint_decode_unsafe
	mov	r6, r0
	add	r0, r4, #64
	bl	mjs_stack_size
	bl	__aeabi_ui2d
	vmov	d0, r0, r1
	mov	r0, r4
	bl	mjs_mk_number
	add	r5, r4, #76
	mov	r2, r0
	mov	r3, r1
	mov	r0, r5
	bl	push_mjs_val
	ldr	r0, [sp, #104]
	adds	r0, r0, #1
	add	r0, r0, fp
	add	r0, r0, r6
	bl	__aeabi_ui2d
	vmov	d0, r0, r1
	mov	r0, r4
	bl	mjs_mk_number
	mov	r2, r0
	mov	r3, r1
	mov	r0, r5
	bl	push_mjs_val
	ldr	r0, [sp, #104]
	ldr	r3, [sp, #20]
	adds	r0, r0, #1
	add	r0, r0, fp
	add	r0, r0, r3
	add	r1, sp, #112
	bl	cs_varint_decode_unsafe
	ldr	r2, [sp, #112]
	ldr	r3, [sp, #104]
	add	r3, r3, r2
	adds	r3, r3, #1
	add	r3, r3, fp
	add	r0, r0, r3
	bl	__aeabi_ui2d
	vmov	d0, r0, r1
	mov	r0, r4
	bl	mjs_mk_number
	mov	r2, r0
	mov	r3, r1
	mov	r0, r5
	bl	push_mjs_val
	ldr	r3, [sp, #104]
	ldr	r2, [sp, #112]
	add	r3, r3, r2
	b	.L413
.L128:
	add	r5, r4, #76
	mov	r0, r5
	bl	mjs_stack_size
	cmp	r0, #2
	bls	.L287
	mvn	r1, #2
	mov	r0, r5
	bl	vptr
	ldrd	r2, [r0]
	mov	r0, r4
	bl	mjs_get_int
	lsls	r0, r0, #3
	str	r0, [r4, #68]
	mov	r0, r5
	bl	vtop
	mov	r2, r0
	mov	r3, r1
	mov	r0, r4
	bl	mjs_get_int
	add	fp, r0, #-1
	b	.L161
.L287:
	ldr	r2, .L481+36
.L420:
	movs	r1, #1
	b	.L415
.L482:
	.align	3
.L481:
	.word	0
	.word	1072693248
	.word	.LC27
	.word	.LC16
	.word	-851968
	.word	.LC28
	.word	.LC29
	.word	.LC31
	.word	.LC30
	.word	.LC32
.L129:
	add	r5, r4, #76
	mov	r0, r5
	bl	mjs_stack_size
	cmp	r0, #2
	bls	.L288
	mov	r0, r5
	bl	mjs_pop_val
	mov	r0, r5
	bl	mjs_pop_val
	mov	r2, r0
	mov	r3, r1
	mov	r0, r4
	bl	mjs_get_int
	add	fp, r0, #-1
	mov	r0, r5
	bl	mjs_pop_val
	mov	r2, r0
	mov	r3, r1
	mov	r0, r4
	bl	mjs_get_int
	lsls	r0, r0, #3
	str	r0, [r4, #68]
	b	.L161
.L288:
	ldr	r2, .L483
	b	.L420
.L121:
	ldr	r3, [sp, #24]
	str	r3, [sp]
	ldr	r2, .L483+4
	ldr	r3, [sp, #36]
	str	fp, [sp, #4]
	movs	r1, #5
	mov	r0, r4
	bl	mjs_set_errorf
.L126:
	ldr	fp, [sp, #28]
	b	.L161
.L291:
	ldr	r1, [sp, #24]
	add	r1, r1, fp
	mov	r0, r4
	subs	r1, r1, #1
	bl	mjs_gen_stack_trace
	ldr	r3, [sp, #52]
	str	r3, [r4, #32]
	ldr	r3, [sp, #56]
	str	r3, [r4, #44]
	ldr	r3, [sp, #60]
	str	r3, [r4, #56]
	ldr	r3, [sp, #64]
	str	r3, [r4, #68]
	ldr	r3, [sp, #68]
	str	r3, [r4, #80]
	movs	r2, #0
	ldr	r3, .L483+8
	mov	r0, r4
	bl	mjs_push
	b	.L230
.L290:
	ldr	r3, [sp, #36]
	add	fp, fp, #1
	b	.L423
.L484:
	.align	2
.L483:
	.word	.LC33
	.word	.LC34
	.word	-851968
	.size	mjs_execute, .-mjs_execute
	.section	.text.mjs_exec_internal,"ax",%progbits
	.align	1
	.global	mjs_exec_internal
	.syntax unified
	.thumb
	.thumb_func
	.type	mjs_exec_internal, %function
mjs_exec_internal:
	@ args = 4, pretend = 0, frame = 8
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r4, r5, r6, lr}
	ldr	r3, .L491
	ldr	r5, [sp, #24]
	mov	r4, r0
	mov	r0, r1
	mov	r1, r2
	movs	r2, #0
	strd	r2, [sp]
	mov	r2, r4
	ldr	r6, [r4, #24]
	bl	mjs_parse
	strb	r0, [r4, #184]
	cbnz	r0, .L486
	mov	r2, sp
	mov	r1, r6
	mov	r0, r4
	bl	mjs_execute
.L486:
	cbz	r5, .L487
	ldrd	r2, [sp]
	strd	r2, [r5]
.L487:
	ldrb	r0, [r4, #184]	@ zero_extendqisi2
	add	sp, sp, #8
	@ sp needed
	pop	{r4, r5, r6, pc}
.L492:
	.align	2
.L491:
	.word	-851968
	.size	mjs_exec_internal, .-mjs_exec_internal
	.section	.rodata.mjs_exec.str1.1,"aMS",%progbits,1
.LC35:
	.ascii	"<stdin>\000"
	.section	.text.mjs_exec,"ax",%progbits
	.align	1
	.global	mjs_exec
	.syntax unified
	.thumb
	.thumb_func
	.type	mjs_exec, %function
mjs_exec:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r2, lr}
	movs	r3, #0
	str	r2, [sp]
	mov	r2, r1
	ldr	r1, .L494
	bl	mjs_exec_internal
	add	sp, sp, #12
	@ sp needed
	ldr	pc, [sp], #4
.L495:
	.align	2
.L494:
	.word	.LC35
	.size	mjs_exec, .-mjs_exec
	.section	.rodata.mjs_exec_file.str1.1,"aMS",%progbits,1
.LC36:
	.ascii	"failed to read file \"%s\"\000"
	.section	.text.mjs_exec_file,"ax",%progbits
	.align	1
	.global	mjs_exec_file
	.syntax unified
	.thumb
	.thumb_func
	.type	mjs_exec_file, %function
mjs_exec_file:
	@ args = 0, pretend = 0, frame = 16
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, lr}
	ldr	r3, .L503
	sub	sp, sp, #28
	mov	r5, r1
	mov	r7, r0
	mov	r6, r2
	add	r1, sp, #12
	movs	r2, #0
	mov	r0, r5
	strd	r2, [sp, #16]
	bl	cs_read_file
	mov	r4, r0
	cbnz	r0, .L497
	mov	r3, r5
	ldr	r2, .L503+4
	movs	r1, #7
	mov	r0, r7
	bl	mjs_prepend_errorf
	movs	r5, #7
.L498:
	cbz	r6, .L499
	ldrd	r2, [sp, #16]
	strd	r2, [r6]
.L499:
	mov	r0, r5
	add	sp, sp, #28
	@ sp needed
	pop	{r4, r5, r6, r7, pc}
.L497:
	add	r3, sp, #16
	str	r3, [sp]
	mov	r2, r0
	mov	r1, r5
	mov	r3, #-1
	mov	r0, r7
	bl	mjs_exec_internal
	mov	r5, r0
	mov	r0, r4
	bl	free
	b	.L498
.L504:
	.align	2
.L503:
	.word	-851968
	.word	.LC36
	.size	mjs_exec_file, .-mjs_exec_file
	.section	.text.mjs_apply,"ax",%progbits
	.align	1
	.global	mjs_apply
	.syntax unified
	.thumb
	.thumb_func
	.type	mjs_apply, %function
mjs_apply:
	@ args = 16, pretend = 0, frame = 24
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, r8, r9, r10, fp, lr}
	vpush.64	{d8}
	sub	sp, sp, #28
	mov	r6, r2
	mov	r5, r3
	ldrd	r2, [sp, #72]
	mov	r4, r0
	strd	r2, [sp]
	mov	r7, r1
	ldr	r3, [sp, #80]
	ldr	r9, [sp, #84]
	str	r3, [sp, #8]
	mov	r0, r6
	mov	r1, r5
	bl	mjs_is_function
	cbnz	r0, .L506
	mov	r0, r6
	mov	r1, r5
	bl	mjs_is_foreign
	cbnz	r0, .L506
	mov	r0, r6
	mov	r1, r5
	bl	mjs_is_ffi_sig
	cbnz	r0, .L506
	ldr	r2, .L528
	movs	r1, #3
	mov	r0, r4
	add	sp, sp, #28
	@ sp needed
	vldm	sp!, {d8}
	pop	{r4, r5, r6, r7, r8, r9, r10, fp, lr}
	b	mjs_set_errorf
.L506:
	mov	r2, r6
	mov	r3, r5
	add	r10, r4, #28
	mov	r0, r4
	vldr.64	d8, [r4, #152]	@ int
	bl	mjs_push
	mov	r1, #-1
	mov	r0, r10
	bl	vptr
	mov	r8, r0
	mov	r0, r10
	bl	mjs_stack_size
	bl	__aeabi_ui2d
	vmov	d0, r0, r1
	mov	r0, r4
	bl	mjs_mk_number
	sub	r9, r9, #8
	mov	fp, r0
	str	r1, [sp, #12]
	mov	r10, #0
.L507:
	ldr	r3, [sp, #8]
	cmp	r10, r3
	blt	.L508
	ldrd	r2, [sp]
	add	r0, r4, #52
	bl	push_mjs_val
	mvn	r1, #-2147483648
	mov	r0, r4
	ldr	r3, [sp, #12]
	mov	r2, fp
	bl	call_stack_push_frame
	mov	r0, r6
	mov	r1, r5
	bl	mjs_is_foreign
	cbz	r0, .L509
	mov	r3, r5
	mov	r2, r6
	mov	r0, r4
	bl	mjs_get_ptr
	mov	r3, r0
	mov	r0, r4
	blx	r3
.L527:
	cbz	r7, .L511
	ldrd	r2, [r8]
.L524:
	strd	r2, [r7]
.L511:
	ldrb	r3, [r4, #184]	@ zero_extendqisi2
	cbz	r3, .L514
	mov	r0, r4
	bl	call_stack_restore_frame
	mov	r0, r4
	bl	mjs_pop
.L514:
	ldrb	r0, [r4, #184]	@ zero_extendqisi2
	vstr.64	d8, [r4, #152]	@ int
	add	sp, sp, #28
	@ sp needed
	vldm	sp!, {d8}
	pop	{r4, r5, r6, r7, r8, r9, r10, fp, pc}
.L508:
	ldrd	r2, [r9, #8]!
	mov	r0, r4
	bl	mjs_push
	add	r10, r10, #1
	b	.L507
.L509:
	mov	r0, r6
	mov	r1, r5
	bl	mjs_is_ffi_sig
	cbz	r0, .L512
	mov	r0, r4
	bl	mjs_ffi_call2
	b	.L527
.L512:
	mov	r1, r5
	mov	r0, r6
	bl	mjs_get_func_addr
	add	r2, sp, #16
	mov	r1, r0
	mov	r0, r4
	bl	mjs_execute
	cmp	r7, #0
	beq	.L511
	ldrd	r2, [sp, #16]
	b	.L524
.L529:
	.align	2
.L528:
	.word	.LC23
	.size	mjs_apply, .-mjs_apply
	.section	.text.mjs_apply_,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	mjs_apply_, %function
mjs_apply_:
	@ args = 0, pretend = 0, frame = 16
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, r8, r9, r10, lr}
	ldr	r3, .L535
	sub	sp, sp, #32
	movs	r2, #0
	strd	r2, [sp, #24]
	ldrd	r3, [r0, #152]
	movs	r1, #1
	strd	r3, [sp, #16]
	mov	r5, r0
	bl	mjs_arg
	mov	r8, r0
	mov	r9, r1
	bl	mjs_is_array
	mov	r4, r0
	cbz	r0, .L534
	mov	r2, r8
	mov	r3, r9
	mov	r0, r5
	bl	mjs_array_length
	movs	r1, #8
	mov	r4, r0
	bl	calloc
	movs	r7, #0
	mov	r6, r0
	sub	r10, r0, #8
.L532:
	cmp	r7, r4
	blt	.L533
.L531:
	mov	r0, r5
	movs	r1, #0
	bl	mjs_arg
	ldrd	r2, [sp, #16]
	strd	r0, [sp]
	strd	r4, r6, [sp, #8]
	add	r1, sp, #24
	mov	r0, r5
	bl	mjs_apply
	mov	r0, r6
	bl	free
	ldrd	r2, [sp, #24]
	mov	r0, r5
	add	sp, sp, #32
	@ sp needed
	pop	{r4, r5, r6, r7, r8, r9, r10, lr}
	b	mjs_return
.L533:
	str	r7, [sp]
	mov	r2, r8
	mov	r3, r9
	mov	r0, r5
	bl	mjs_array_get
	adds	r7, r7, #1
	strd	r0, [r10, #8]!
	b	.L532
.L534:
	mov	r6, r0
	b	.L531
.L536:
	.align	2
.L535:
	.word	-851968
	.size	mjs_apply_, .-mjs_apply_
	.section	.text.mjs_call,"ax",%progbits
	.align	1
	.global	mjs_call
	.syntax unified
	.thumb
	.thumb_func
	.type	mjs_call, %function
mjs_call:
	@ args = 12, pretend = 0, frame = 8
	@ frame_needed = 0, uses_anonymous_args = 1
	push	{r4, r5, r6, r7, r8, r9, r10, lr}
	sub	sp, sp, #24
	mov	r6, r0
	ldr	r9, [sp, #64]
	mov	r7, r1
	mov	r0, r9
	movs	r1, #8
	mov	r10, r2
	mov	r8, r3
	bl	calloc
	add	r4, sp, #68
	mov	r5, r0
	str	r4, [sp, #20]
	sub	r2, r0, #8
	movs	r3, #0
.L538:
	cmp	r3, r9
	blt	.L539
	ldrd	r2, [sp, #56]
	mov	r1, r7
	strd	r2, [sp]
	strd	r9, r5, [sp, #8]
	mov	r2, r10
	mov	r3, r8
	mov	r0, r6
	bl	mjs_apply
	mov	r4, r0
	mov	r0, r5
	bl	free
	mov	r0, r4
	add	sp, sp, #24
	@ sp needed
	pop	{r4, r5, r6, r7, r8, r9, r10, pc}
.L539:
	adds	r4, r4, #7
	bic	r4, r4, #7
	ldrd	r0, [r4], #8
	adds	r3, r3, #1
	strd	r0, [r2, #8]!
	b	.L538
	.size	mjs_call, .-mjs_call
