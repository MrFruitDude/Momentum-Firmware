@ Main firmware build of lib/mjs/mjs_object.c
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
	.file	"mjs_object.c"
	.text
	.section	.text.mjs_object_to_value,"ax",%progbits
	.align	1
	.global	mjs_object_to_value
	.syntax unified
	.thumb
	.thumb_func
	.type	mjs_object_to_value, %function
mjs_object_to_value:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, lr}
	cbz	r0, .L3
	bl	mjs_legit_pointer_to_value
	orr	r1, r1, #-16777216
	orr	r1, r1, #15794176
.L1:
	pop	{r3, pc}
.L3:
	ldr	r1, .L4
	b	.L1
.L5:
	.align	2
.L4:
	.word	-65536
	.size	mjs_object_to_value, .-mjs_object_to_value
	.section	.text.get_object_struct,"ax",%progbits
	.align	1
	.global	get_object_struct
	.syntax unified
	.thumb
	.thumb_func
	.type	get_object_struct, %function
get_object_struct:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, lr}
	mov	r5, r0
	mov	r4, r1
	bl	mjs_is_null
	cbnz	r0, .L7
	mov	r0, r5
	mov	r1, r4
	pop	{r3, r4, r5, lr}
	b	get_ptr
.L7:
	movs	r0, #0
	pop	{r3, r4, r5, pc}
	.size	get_object_struct, .-get_object_struct
	.section	.text.mjs_mk_object,"ax",%progbits
	.align	1
	.global	mjs_mk_object
	.syntax unified
	.thumb
	.thumb_func
	.type	mjs_mk_object, %function
mjs_mk_object:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, lr}
	bl	new_object
	cbz	r0, .L9
	movs	r2, #0
	pop	{r3, lr}
	str	r2, [r0]
	b	mjs_object_to_value
.L9:
	ldr	r1, .L10
	movs	r0, #0
	pop	{r3, pc}
.L11:
	.align	2
.L10:
	.word	-65536
	.size	mjs_mk_object, .-mjs_mk_object
	.section	.text.mjs_is_object,"ax",%progbits
	.align	1
	.global	mjs_is_object
	.syntax unified
	.thumb
	.thumb_func
	.type	mjs_is_object, %function
mjs_is_object:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	lsrs	r1, r1, #16
	lsls	r1, r1, #16
	cmn	r1, #983040
	beq	.L14
	cmn	r1, #262144
	ite	ne
	movne	r0, #0
	moveq	r0, #1
	bx	lr
.L14:
	movs	r0, #1
	bx	lr
	.size	mjs_is_object, .-mjs_is_object
	.section	.text.mjs_is_object_based,"ax",%progbits
	.align	1
	.global	mjs_is_object_based
	.syntax unified
	.thumb
	.thumb_func
	.type	mjs_is_object_based, %function
mjs_is_object_based:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	lsrs	r1, r1, #16
	lsls	r1, r1, #16
	cmn	r1, #983040
	beq	.L18
	cmn	r1, #262144
	beq	.L18
	add	r0, r1, #-2147483648
	add	r0, r0, #917504
	clz	r0, r0
	lsrs	r0, r0, #5
	bx	lr
.L18:
	movs	r0, #1
	bx	lr
	.size	mjs_is_object_based, .-mjs_is_object_based
	.section	.text.mjs_get_own_property,"ax",%progbits
	.align	1
	.global	mjs_get_own_property
	.syntax unified
	.thumb
	.thumb_func
	.type	mjs_get_own_property, %function
mjs_get_own_property:
	@ args = 8, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, r6, r7, lr}
	mov	r1, r3
	mov	r5, r0
	mov	r0, r2
	ldrd	r7, r6, [sp, #24]
	bl	mjs_is_object_based
	cbnz	r0, .L20
.L25:
	movs	r4, #0
.L19:
	mov	r0, r4
	pop	{r3, r4, r5, r6, r7, pc}
.L20:
	mov	r0, r2
	mov	r1, r3
	bl	get_object_struct
	cmp	r6, #5
	mov	r4, r0
	bhi	.L32
	movs	r3, #1
	mov	r2, r6
	mov	r1, r7
	mov	r0, r5
	bl	mjs_mk_string
.L31:
	ldr	r4, [r4]
	cmp	r4, #0
	beq	.L25
	ldrd	r2, r3, [r4, #8]
	cmp	r3, r1
	it	eq
	cmpeq	r2, r0
	bne	.L31
	b	.L19
.L27:
	mov	r3, r6
	mov	r2, r7
	add	r1, r4, #8
	mov	r0, r5
	bl	mjs_strcmp
	cmp	r0, #0
	beq	.L19
.L32:
	ldr	r4, [r4]
	cmp	r4, #0
	bne	.L27
	b	.L25
	.size	mjs_get_own_property, .-mjs_get_own_property
	.section	.rodata.mjs_obj_destructor.str1.1,"aMS",%progbits,1
.LC0:
	.ascii	"__d\000"
	.section	.text.mjs_obj_destructor,"ax",%progbits
	.align	1
	.global	mjs_obj_destructor
	.syntax unified
	.thumb
	.thumb_func
	.type	mjs_obj_destructor, %function
mjs_obj_destructor:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r2, r4, r5, r6, r7, lr}
	mov	r4, r0
	mov	r0, r1
	bl	mjs_object_to_value
	movs	r3, #3
	str	r3, [sp, #4]
	ldr	r3, .L43
	str	r3, [sp]
	mov	r2, r0
	mov	r7, r0
	mov	r3, r1
	mov	r0, r4
	mov	r6, r1
	bl	mjs_get_own_property
	mov	r5, r0
	cbz	r0, .L33
	ldrd	r0, [r0, #16]
	bl	mjs_is_foreign
	cbz	r0, .L33
	ldrd	r2, [r5, #16]
	mov	r0, r4
	bl	mjs_get_ptr
	mov	r5, r0
	cbz	r0, .L33
	mov	r2, r7
	mov	r3, r6
	mov	r0, r4
	mov	r1, r5
	add	sp, sp, #12
	@ sp needed
	pop	{r4, r5, r6, r7, lr}
	bx	r1	@ indirect register sibling call
.L33:
	add	sp, sp, #12
	@ sp needed
	pop	{r4, r5, r6, r7, pc}
.L44:
	.align	2
.L43:
	.word	.LC0
	.size	mjs_obj_destructor, .-mjs_obj_destructor
	.section	.text.mjs_get_own_property_v,"ax",%progbits
	.align	1
	.global	mjs_get_own_property_v
	.syntax unified
	.thumb
	.thumb_func
	.type	mjs_get_own_property_v, %function
mjs_get_own_property_v:
	@ args = 8, pretend = 0, frame = 16
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, lr}
	sub	sp, sp, #28
	mov	r6, r3
	add	r3, sp, #20
	mov	r7, r2
	movs	r4, #0
	str	r3, [sp]
	add	r2, sp, #16
	add	r3, sp, #12
	add	r1, sp, #48
	strd	r4, r4, [sp, #16]
	mov	r5, r0
	bl	mjs_to_string
	cbnz	r0, .L46
	ldr	r3, [sp, #12]
	str	r3, [sp, #4]
	ldr	r3, [sp, #16]
	str	r3, [sp]
	mov	r2, r7
	mov	r3, r6
	mov	r0, r5
	bl	mjs_get_own_property
	mov	r4, r0
.L46:
	ldr	r3, [sp, #20]
	cbz	r3, .L45
	ldr	r0, [sp, #16]
	bl	free
.L45:
	mov	r0, r4
	add	sp, sp, #28
	@ sp needed
	pop	{r4, r5, r6, r7, pc}
	.size	mjs_get_own_property_v, .-mjs_get_own_property_v
	.section	.text.mjs_mk_property,"ax",%progbits
	.align	1
	.global	mjs_mk_property
	.syntax unified
	.thumb
	.thumb_func
	.type	mjs_mk_property, %function
mjs_mk_property:
	@ args = 8, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, lr}
	mov	r5, r2
	mov	r4, r3
	bl	new_property
	movs	r3, #0
	str	r3, [r0]
	ldrd	r2, [sp, #16]
	strd	r5, r4, [r0, #8]
	strd	r2, [r0, #16]
	pop	{r3, r4, r5, pc}
	.size	mjs_mk_property, .-mjs_mk_property
	.section	.text.mjs_get,"ax",%progbits
	.align	1
	.global	mjs_get
	.syntax unified
	.thumb
	.thumb_func
	.type	mjs_get, %function
mjs_get:
	@ args = 8, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r2, r4, r5, r6, r7, lr}
	mov	r4, r0
	ldrd	r7, r0, [sp, #32]
	mov	r5, r3
	adds	r3, r0, #1
	mov	r6, r2
	bne	.L54
	mov	r0, r7
	bl	strlen
.L54:
	strd	r7, r0, [sp]
	mov	r2, r6
	mov	r3, r5
	mov	r0, r4
	bl	mjs_get_own_property
	cbz	r0, .L56
	ldrd	r0, [r0, #16]
.L53:
	add	sp, sp, #12
	@ sp needed
	pop	{r4, r5, r6, r7, pc}
.L56:
	ldr	r1, .L57
	movs	r0, #0
	b	.L53
.L58:
	.align	2
.L57:
	.word	-851968
	.size	mjs_get, .-mjs_get
	.section	.text.mjs_get_v,"ax",%progbits
	.align	1
	.global	mjs_get_v
	.syntax unified
	.thumb
	.thumb_func
	.type	mjs_get_v, %function
mjs_get_v:
	@ args = 8, pretend = 0, frame = 16
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, lr}
	mov	r5, r3
	sub	sp, sp, #24
	movs	r3, #0
	strd	r3, r3, [sp, #16]
	add	r3, sp, #20
	mov	r6, r2
	str	r3, [sp]
	add	r2, sp, #16
	add	r3, sp, #12
	add	r1, sp, #40
	mov	r4, r0
	bl	mjs_to_string
	cbnz	r0, .L62
	ldr	r3, [sp, #12]
	str	r3, [sp, #4]
	ldr	r3, [sp, #16]
	str	r3, [sp]
	mov	r0, r4
	mov	r3, r5
	mov	r2, r6
	bl	mjs_get
	mov	r5, r0
	mov	r4, r1
.L60:
	ldr	r3, [sp, #20]
	cbz	r3, .L59
	ldr	r0, [sp, #16]
	bl	free
.L59:
	mov	r0, r5
	mov	r1, r4
	add	sp, sp, #24
	@ sp needed
	pop	{r4, r5, r6, pc}
.L62:
	ldr	r4, .L66
	movs	r5, #0
	b	.L60
.L67:
	.align	2
.L66:
	.word	-851968
	.size	mjs_get_v, .-mjs_get_v
	.section	.rodata.mjs_get_v_proto.str1.1,"aMS",%progbits,1
.LC1:
	.ascii	"__p\000"
	.section	.text.mjs_get_v_proto,"ax",%progbits
	.align	1
	.global	mjs_get_v_proto
	.syntax unified
	.thumb
	.thumb_func
	.type	mjs_get_v_proto, %function
mjs_get_v_proto:
	@ args = 8, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r2, r4, r5, r6, r7, r8, r9, r10, fp, lr}
	ldrd	r10, [sp, #48]
	ldr	r7, .L73
	mov	r6, r0
	mov	r5, r2
	mov	r4, r3
.L71:
	movs	r3, #1
	mov	r2, #-1
	mov	r1, r7
	mov	r0, r6
	bl	mjs_mk_string
	strd	r10, [sp]
	mov	r9, r0
	mov	r2, r5
	mov	r3, r4
	mov	r0, r6
	mov	r8, r1
	bl	mjs_get_own_property_v
	cbz	r0, .L69
	ldrd	r0, [r0, #16]
.L68:
	add	sp, sp, #12
	@ sp needed
	pop	{r4, r5, r6, r7, r8, r9, r10, fp, pc}
.L69:
	strd	r9, r8, [sp]
	mov	r2, r5
	mov	r3, r4
	mov	r0, r6
	bl	mjs_get_own_property_v
	cbz	r0, .L72
	ldrd	r5, r4, [r0, #16]
	b	.L71
.L72:
	ldr	r1, .L73+4
	movs	r0, #0
	b	.L68
.L74:
	.align	2
.L73:
	.word	.LC1
	.word	-851968
	.size	mjs_get_v_proto, .-mjs_get_v_proto
	.section	.text.mjs_set_internal,"ax",%progbits
	.align	1
	.global	mjs_set_internal
	.syntax unified
	.thumb
	.thumb_func
	.type	mjs_set_internal, %function
mjs_set_internal:
	@ args = 24, pretend = 0, frame = 8
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, r8, r9, lr}
	sub	sp, sp, #20
	mov	r5, r3
	movs	r3, #0
	str	r3, [sp, #12]
	ldr	r3, [sp, #56]
	ldrd	r8, [sp, #64]
	mov	r7, r0
	mov	r6, r2
	cbnz	r3, .L76
	add	r3, sp, #12
	str	r3, [sp]
	add	r2, sp, #56
	add	r3, sp, #60
	add	r1, sp, #48
	bl	mjs_to_string
	mov	r4, r0
	cbz	r0, .L78
.L77:
	ldr	r3, [sp, #12]
	cbz	r3, .L80
	ldr	r0, [sp, #56]
	bl	free
.L80:
	mov	r0, r4
	add	sp, sp, #20
	@ sp needed
	pop	{r4, r5, r6, r7, r8, r9, pc}
.L76:
	ldr	r3, .L85
	movs	r2, #0
	strd	r2, [sp, #48]
.L78:
	ldr	r3, [sp, #60]
	str	r3, [sp, #4]
	ldr	r3, [sp, #56]
	str	r3, [sp]
	mov	r2, r6
	mov	r3, r5
	mov	r0, r7
	bl	mjs_get_own_property
	mov	r4, r0
	cbnz	r0, .L79
	mov	r0, r6
	mov	r1, r5
	bl	mjs_is_object_based
	cbz	r0, .L84
	ldrd	r0, [sp, #48]
	bl	mjs_is_string
	cbnz	r0, .L81
	ldrd	r1, r2, [sp, #56]
	movs	r3, #1
	mov	r0, r7
	bl	mjs_mk_string
	strd	r0, [sp, #48]
.L81:
	ldrd	r2, [sp, #48]
	strd	r8, [sp]
	mov	r0, r7
	bl	mjs_mk_property
	mov	r1, r5
	mov	r4, r0
	mov	r0, r6
	bl	get_object_struct
	ldr	r3, [r0]
	str	r3, [r4]
	str	r4, [r0]
.L79:
	strd	r8, [r4, #16]
	movs	r4, #0
	b	.L77
.L84:
	movs	r4, #2
	b	.L80
.L86:
	.align	2
.L85:
	.word	-851968
	.size	mjs_set_internal, .-mjs_set_internal
	.section	.text.mjs_set,"ax",%progbits
	.align	1
	.global	mjs_set
	.syntax unified
	.thumb
	.thumb_func
	.type	mjs_set, %function
mjs_set:
	@ args = 16, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, lr}
	sub	sp, sp, #28
	ldrd	r4, [sp, #48]
	ldr	r1, [sp, #44]
	str	r1, [sp, #12]
	strd	r4, [sp, #16]
	ldr	r5, .L88
	ldr	r1, [sp, #40]
	str	r1, [sp, #8]
	movs	r4, #0
	strd	r4, [sp]
	bl	mjs_set_internal
	add	sp, sp, #28
	@ sp needed
	pop	{r4, r5, pc}
.L89:
	.align	2
.L88:
	.word	-851968
	.size	mjs_set, .-mjs_set
	.section	.text.mjs_set_v,"ax",%progbits
	.align	1
	.global	mjs_set_v
	.syntax unified
	.thumb
	.thumb_func
	.type	mjs_set_v, %function
mjs_set_v:
	@ args = 16, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, lr}
	sub	sp, sp, #28
	ldrd	r4, [sp, #48]
	strd	r4, [sp, #16]
	ldrd	r4, [sp, #40]
	movs	r1, #0
	strd	r1, r1, [sp, #8]
	strd	r4, [sp]
	bl	mjs_set_internal
	add	sp, sp, #28
	@ sp needed
	pop	{r4, r5, pc}
	.size	mjs_set_v, .-mjs_set_v
	.section	.text.mjs_destroy_property,"ax",%progbits
	.align	1
	.global	mjs_destroy_property
	.syntax unified
	.thumb
	.thumb_func
	.type	mjs_destroy_property, %function
mjs_destroy_property:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	movs	r3, #0
	str	r3, [r0]
	bx	lr
	.size	mjs_destroy_property, .-mjs_destroy_property
	.section	.text.mjs_del,"ax",%progbits
	.align	1
	.global	mjs_del
	.syntax unified
	.thumb
	.thumb_func
	.type	mjs_del, %function
mjs_del:
	@ args = 8, pretend = 0, frame = 8
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r2, r4, r5, r6, r7, r8, r9, r10, fp, lr}
	mov	r10, r0
	mov	r1, r3
	mov	r0, r2
	ldrd	fp, r5, [sp, #48]
	mov	r7, r2
	mov	r8, r3
	bl	mjs_is_object_based
	cbnz	r0, .L93
.L101:
	mov	r6, #-1
.L92:
	mov	r0, r6
	add	sp, sp, #12
	@ sp needed
	pop	{r4, r5, r6, r7, r8, r9, r10, fp, pc}
.L93:
	adds	r3, r5, #1
	bne	.L95
	mov	r0, fp
	bl	strlen
	mov	r5, r0
.L95:
	mov	r0, r7
	mov	r1, r8
	bl	get_object_struct
	ldr	r4, [r0]
	mov	r9, #0
.L96:
	cmp	r4, #0
	beq	.L101
	add	r2, sp, #4
	add	r1, r4, #8
	mov	r0, r10
	bl	mjs_get_string
	ldr	r3, [sp, #4]
	cmp	r3, r5
	bne	.L97
	mov	r2, r5
	mov	r1, fp
	bl	strncmp
	mov	r6, r0
	cbnz	r0, .L97
	cmp	r9, #0
	beq	.L98
	ldr	r3, [r4]
	str	r3, [r9]
	b	.L92
.L98:
	mov	r0, r7
	mov	r1, r8
	bl	get_object_struct
	ldr	r3, [r4]
	str	r3, [r0]
	b	.L92
.L97:
	mov	r9, r4
	ldr	r4, [r4]
	b	.L96
	.size	mjs_del, .-mjs_del
	.section	.text.mjs_next,"ax",%progbits
	.align	1
	.global	mjs_next
	.syntax unified
	.thumb
	.thumb_func
	.type	mjs_next, %function
mjs_next:
	@ args = 4, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, r6, r7, lr}
	ldr	r4, [sp, #24]
	mov	r5, r0
	ldrd	r0, r1, [r4]
	cmn	r1, #851968
	it	eq
	cmpeq	r0, #0
	bne	.L103
	mov	r0, r2
	mov	r1, r3
	bl	get_object_struct
.L107:
	ldr	r1, [r0]
	cbz	r1, .L106
	mov	r0, r5
	ldrd	r7, r6, [r1, #8]
	bl	mjs_mk_foreign
.L105:
	strd	r0, r1, [r4]
	mov	r0, r7
	mov	r1, r6
	pop	{r3, r4, r5, r6, r7, pc}
.L103:
	bl	get_ptr
	b	.L107
.L106:
	ldr	r1, .L108
	movs	r0, #0
	mov	r7, r0
	mov	r6, r1
	b	.L105
.L109:
	.align	2
.L108:
	.word	-851968
	.size	mjs_next, .-mjs_next
	.section	.rodata.mjs_op_create_object.str1.1,"aMS",%progbits,1
.LC2:
	.ascii	"proto\000"
	.section	.text.mjs_op_create_object,"ax",%progbits
	.align	1
	.global	mjs_op_create_object
	.syntax unified
	.thumb
	.thumb_func
	.type	mjs_op_create_object, %function
mjs_op_create_object:
	@ args = 0, pretend = 0, frame = 8
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, lr}
	movs	r1, #0
	sub	sp, sp, #24
	mov	r4, r0
	bl	mjs_arg
	add	r3, sp, #16
	strd	r0, [sp, #16]
	str	r3, [sp]
	ldr	r2, .L113
	movs	r3, #8
	movs	r1, #0
	mov	r0, r4
	bl	mjs_check_arg
	cbz	r0, .L112
	mov	r0, r4
	bl	mjs_mk_object
	ldrd	r2, [sp, #16]
	strd	r2, [sp, #8]
	mov	r3, #-1
	str	r3, [sp, #4]
	ldr	r3, .L113+4
	str	r3, [sp]
	mov	r6, r0
	mov	r2, r0
	mov	r3, r1
	mov	r0, r4
	mov	r5, r1
	bl	mjs_set
.L111:
	mov	r2, r6
	mov	r3, r5
	mov	r0, r4
	bl	mjs_return
	add	sp, sp, #24
	@ sp needed
	pop	{r4, r5, r6, pc}
.L112:
	ldr	r5, .L113+8
	movs	r6, #0
	b	.L111
.L114:
	.align	2
.L113:
	.word	.LC2
	.word	.LC1
	.word	-851968
	.size	mjs_op_create_object, .-mjs_op_create_object
	.section	.text.mjs_op_object_define_property,"ax",%progbits
	.align	1
	.global	mjs_op_object_define_property
	.syntax unified
	.thumb
	.thumb_func
	.type	mjs_op_object_define_property, %function
mjs_op_object_define_property:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	ldr	r3, .L116
	movs	r2, #0
	b	mjs_return
.L117:
	.align	2
.L116:
	.word	-851968
	.size	mjs_op_object_define_property, .-mjs_op_object_define_property
	.global	__aeabi_i2d
	.global	__aeabi_f2d
	.global	__aeabi_ui2d
	.section	.text.mjs_struct_to_obj,"ax",%progbits
	.align	1
	.global	mjs_struct_to_obj
	.syntax unified
	.thumb
	.thumb_func
	.type	mjs_struct_to_obj, %function
mjs_struct_to_obj:
	@ args = 0, pretend = 0, frame = 8
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, r8, lr}
	mov	r4, r0
	sub	sp, sp, #24
	mov	r7, r2
	mov	r5, r1
	cmp	r1, #0
	beq	.L143
	cmp	r2, #0
	beq	.L143
	bl	mjs_mk_object
	strd	r0, [sp, #16]
	add	r1, sp, #16
	mov	r0, r4
	bl	mjs_own
	mov	r6, r7
.L120:
	ldr	r3, [r6]
	cbnz	r3, .L121
	subs	r6, r6, #16
	mov	r8, #-1
.L122:
	cmp	r6, r7
	bcs	.L141
	add	r1, sp, #16
	mov	r0, r4
	bl	mjs_disown
	ldrd	r0, [sp, #16]
.L118:
	add	sp, sp, #24
	@ sp needed
	pop	{r4, r5, r6, r7, r8, pc}
.L121:
	adds	r6, r6, #16
	b	.L120
.L141:
	ldrb	r3, [r6, #8]	@ zero_extendqisi2
	ldr	r0, [r6, #4]
	subs	r3, r3, #1
	adds	r1, r5, r0
	cmp	r3, #15
	bhi	.L144
	tbb	[pc, r3]
.L125:
	.byte	(.L148-.L125)/2
	.byte	(.L139-.L125)/2
	.byte	(.L138-.L125)/2
	.byte	(.L137-.L125)/2
	.byte	(.L136-.L125)/2
	.byte	(.L135-.L125)/2
	.byte	(.L134-.L125)/2
	.byte	(.L133-.L125)/2
	.byte	(.L132-.L125)/2
	.byte	(.L131-.L125)/2
	.byte	(.L130-.L125)/2
	.byte	(.L129-.L125)/2
	.byte	(.L128-.L125)/2
	.byte	(.L127-.L125)/2
	.byte	(.L126-.L125)/2
	.byte	(.L124-.L125)/2
	.p2align 1
.L139:
	ldr	r1, [r5, r0]
	cmp	r1, #0
	beq	.L146
.L148:
	ldr	r2, [r6, #12]
	mov	r0, r4
	bl	mjs_struct_to_obj
.L123:
	strd	r0, r1, [sp, #8]
	str	r8, [sp, #4]
	ldr	r3, [r6], #-16
	str	r3, [sp]
	mov	r0, r4
	ldrd	r2, [sp, #16]
	bl	mjs_set
	b	.L122
.L138:
	ldr	r0, [r5, r0]
.L151:
	bl	__aeabi_i2d
	b	.L150
.L137:
	ldrb	r1, [r5, r0]	@ zero_extendqisi2
	mov	r0, r4
	bl	mjs_mk_boolean
	b	.L123
.L136:
	vldr.64	d0, [r1]
.L147:
	mov	r0, r4
	bl	mjs_mk_number
	b	.L123
.L135:
	ldr	r0, [r1]	@ float
	bl	__aeabi_f2d
.L150:
	vmov	d0, r0, r1
	b	.L147
.L134:
	movs	r3, #1
	mov	r2, #-1
.L153:
	ldr	r1, [r5, r0]
	b	.L149
.L133:
	ldr	r1, [r5, r0]
	mov	r0, r4
	bl	mjs_mk_foreign
	b	.L123
.L132:
	ldr	r1, [r5, r0]
	cbz	r1, .L146
	ldrd	r1, r2, [r1]
	movs	r3, #1
.L149:
	mov	r0, r4
	bl	mjs_mk_string
	b	.L123
.L131:
	ldr	r2, [r1, #4]
	movs	r3, #1
	b	.L153
.L130:
	ldr	r2, [r6, #12]
	movs	r3, #1
	b	.L149
.L129:
	ldrsb	r0, [r5, r0]
	b	.L151
.L128:
	ldrsh	r0, [r5, r0]
	b	.L151
.L127:
	ldrb	r0, [r5, r0]	@ zero_extendqisi2
.L152:
	bl	__aeabi_ui2d
	b	.L150
.L126:
	ldrh	r0, [r5, r0]
	b	.L152
.L124:
	ldr	r3, [r6, #12]
	mov	r0, r4
	blx	r3
	b	.L123
.L144:
	ldr	r1, .L154
	movs	r0, #0
	b	.L123
.L146:
	ldr	r1, .L154+4
	movs	r0, #0
	b	.L123
.L143:
	ldr	r1, .L154
	movs	r0, #0
	b	.L118
.L155:
	.align	2
.L154:
	.word	-851968
	.word	-65536
	.size	mjs_struct_to_obj, .-mjs_struct_to_obj
