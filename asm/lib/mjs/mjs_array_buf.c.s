@ Main firmware build of lib/mjs/mjs_array_buf.c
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
	.file	"mjs_array_buf.c"
	.text
	.section	.text.mjs_dataview_get_element_len,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	mjs_dataview_get_element_len, %function
mjs_dataview_get_element_len:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	cmp	r0, #3
	bhi	.L2
	cmp	r0, #1
	ite	hi
	movhi	r0, #2
	movls	r0, #1
	bx	lr
.L2:
	subs	r0, r0, #4
	cmp	r0, #1
	ite	hi
	movhi	r0, #1
	movls	r0, #4
	bx	lr
	.size	mjs_dataview_get_element_len, .-mjs_dataview_get_element_len
	.section	.text.set_value,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	set_value, %function
set_value:
	@ args = 4, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	ldrb	r3, [sp]	@ zero_extendqisi2
	cmp	r3, #5
	bhi	.L6
	tbb	[pc, r3]
.L9:
	.byte	(.L13-.L9)/2
	.byte	(.L13-.L9)/2
	.byte	(.L11-.L9)/2
	.byte	(.L11-.L9)/2
	.byte	(.L8-.L9)/2
	.byte	(.L8-.L9)/2
	.p2align 1
.L13:
	strb	r2, [r0]
	bx	lr
.L11:
	strh	r2, [r0]	@ movhi
	bx	lr
.L8:
	str	r2, [r0]
.L6:
	bx	lr
	.size	set_value, .-set_value
	.section	.text.mjs_is_array_buf,"ax",%progbits
	.align	1
	.global	mjs_is_array_buf
	.syntax unified
	.thumb
	.thumb_func
	.type	mjs_is_array_buf, %function
mjs_is_array_buf:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	lsrs	r0, r1, #16
	lsls	r0, r0, #16
	add	r0, r0, #-2147483648
	add	r0, r0, #983040
	clz	r0, r0
	lsrs	r0, r0, #5
	bx	lr
	.size	mjs_is_array_buf, .-mjs_is_array_buf
	.section	.text.mjs_is_data_view,"ax",%progbits
	.align	1
	.global	mjs_is_data_view
	.syntax unified
	.thumb
	.thumb_func
	.type	mjs_is_data_view, %function
mjs_is_data_view:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	lsrs	r0, r1, #16
	lsls	r0, r0, #16
	add	r0, r0, #-2147483648
	add	r0, r0, #917504
	clz	r0, r0
	lsrs	r0, r0, #5
	bx	lr
	.size	mjs_is_data_view, .-mjs_is_data_view
	.section	.text.mjs_is_typed_array,"ax",%progbits
	.align	1
	.global	mjs_is_typed_array
	.syntax unified
	.thumb
	.thumb_func
	.type	mjs_is_typed_array, %function
mjs_is_typed_array:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	ldr	r3, .L21
	lsrs	r1, r1, #16
	lsls	r1, r1, #16
	cmp	r1, r3
	itttt	ne
	addne	r0, r1, #-2147483648
	addne	r0, r0, #917504
	clzne	r0, r0
	lsrne	r0, r0, #5
	it	eq
	moveq	r0, #1
	bx	lr
.L22:
	.align	2
.L21:
	.word	2146500608
	.size	mjs_is_typed_array, .-mjs_is_typed_array
	.section	.text.mjs_array_buf_get_ptr,"ax",%progbits
	.align	1
	.global	mjs_array_buf_get_ptr
	.syntax unified
	.thumb
	.thumb_func
	.type	mjs_array_buf_get_ptr, %function
mjs_array_buf_get_ptr:
	@ args = 4, pretend = 0, frame = 16
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, lr}
	ldr	r4, [r0, #136]
	ldr	r0, [r0, #140]
	sub	sp, sp, #20
	mov	r1, r2
	movs	r3, #0
	movs	r2, #0
	strd	r2, [sp, #8]
	cmp	r0, r1
	mov	r3, #0
	ldr	r5, [sp, #32]
	str	r3, [sp, #4]
	bhi	.L24
.L26:
	movs	r0, #0
.L23:
	add	sp, sp, #20
	@ sp needed
	pop	{r4, r5, pc}
.L24:
	add	r4, r4, r1
	add	r3, sp, #4
	subs	r1, r0, r1
	add	r2, sp, #8
	mov	r0, r4
	bl	cs_varint_decode
	cmp	r0, #0
	beq	.L26
	cbz	r5, .L27
	ldr	r3, [sp, #8]
	str	r3, [r5]
.L27:
	ldr	r3, [sp, #4]
	adds	r0, r4, r3
	b	.L23
	.size	mjs_array_buf_get_ptr, .-mjs_array_buf_get_ptr
	.section	.rodata.mjs_dataview_get.str1.1,"aMS",%progbits,1
.LC0:
	.ascii	"buffer\000"
.LC1:
	.ascii	"_t\000"
	.global	__aeabi_l2d
	.section	.text.mjs_dataview_get,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	mjs_dataview_get, %function
mjs_dataview_get:
	@ args = 4, pretend = 0, frame = 8
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, r8, r9, lr}
	sub	sp, sp, #20
	ldr	r1, .L47
	str	r1, [sp]
	mov	r9, #-1
	str	r9, [sp, #4]
	mov	r5, r0
	mov	r8, r2
	mov	r7, r3
	ldr	r4, [sp, #48]
	bl	mjs_get
	mov	r3, r1
	movs	r1, #0
	str	r1, [sp, #12]
	add	r1, sp, #12
	mov	r2, r0
	str	r1, [sp]
	mov	r0, r5
	bl	mjs_array_buf_get_ptr
	ldr	r3, .L47+4
	str	r3, [sp]
	mov	r2, r8
	mov	r3, r7
	mov	r6, r0
	str	r9, [sp, #4]
	mov	r0, r5
	bl	mjs_get
	mov	r2, r0
	mov	r3, r1
	mov	r0, r5
	bl	mjs_get_int
	uxtb	r2, r0
	mov	r0, r2
	bl	mjs_dataview_get_element_len
	ldr	r1, [sp, #12]
	mla	r3, r4, r0, r0
	cmp	r3, r1
	bhi	.L35
	subs	r3, r3, r0
	cmp	r2, #5
	bhi	.L44
	tbb	[pc, r2]
.L38:
	.byte	(.L43-.L38)/2
	.byte	(.L42-.L38)/2
	.byte	(.L41-.L38)/2
	.byte	(.L40-.L38)/2
	.byte	(.L39-.L38)/2
	.byte	(.L37-.L38)/2
	.p2align 1
.L43:
	ldrb	r0, [r6, r3]	@ zero_extendqisi2
.L45:
	movs	r1, #0
.L36:
	bl	__aeabi_l2d
	vmov	d0, r0, r1
	mov	r0, r5
	add	sp, sp, #20
	@ sp needed
	pop	{r4, r5, r6, r7, r8, r9, lr}
	b	mjs_mk_number
.L42:
	ldrsb	r0, [r6, r3]
.L46:
	asrs	r1, r0, #31
	b	.L36
.L41:
	ldrh	r0, [r6, r3]
	b	.L45
.L40:
	ldrsh	r0, [r6, r3]
	b	.L46
.L39:
	ldr	r0, [r6, r3]
	b	.L45
.L37:
	ldr	r0, [r6, r3]
	b	.L46
.L44:
	movs	r0, #0
	mov	r1, r0
	b	.L36
.L35:
	ldr	r1, .L47+8
	movs	r0, #0
	add	sp, sp, #20
	@ sp needed
	pop	{r4, r5, r6, r7, r8, r9, pc}
.L48:
	.align	2
.L47:
	.word	.LC0
	.word	.LC1
	.word	-851968
	.size	mjs_dataview_get, .-mjs_dataview_get
	.section	.rodata.mjs_mk_dataview_from_buf.str1.1,"aMS",%progbits,1
.LC2:
	.ascii	"Buffer len is not a multiple of element size\000"
	.global	__aeabi_ui2d
	.section	.text.mjs_mk_dataview_from_buf,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	mjs_mk_dataview_from_buf, %function
mjs_mk_dataview_from_buf:
	@ args = 4, pretend = 0, frame = 8
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, r8, r9, r10, lr}
	sub	sp, sp, #24
	add	r1, sp, #20
	ldrb	r10, [sp, #56]	@ zero_extendqisi2
	str	r1, [sp]
	movs	r5, #0
	mov	r8, r3
	mov	r6, r0
	mov	r9, r2
	str	r5, [sp, #20]
	bl	mjs_array_buf_get_ptr
	mov	r0, r10
	bl	mjs_dataview_get_element_len
	ldr	r7, [sp, #20]
	udiv	r3, r7, r0
	mls	r7, r3, r0, r7
	cbz	r7, .L50
	ldr	r2, .L52
	ldr	r4, .L52+4
	movs	r1, #8
	mov	r0, r6
	bl	mjs_prepend_errorf
.L49:
	mov	r0, r5
	mov	r1, r4
	add	sp, sp, #24
	@ sp needed
	pop	{r4, r5, r6, r7, r8, r9, r10, pc}
.L50:
	mov	r0, r6
	bl	mjs_mk_object
	mov	r5, r0
	mov	r0, r10
	mov	r4, r1
	bl	__aeabi_ui2d
	vmov	d0, r0, r1
	mov	r0, r6
	bl	mjs_mk_number
	mov	r10, #-1
	ldr	r3, .L52+8
	str	r3, [sp]
	strd	r0, [sp, #8]
	mov	r2, r5
	mov	r3, r4
	str	r10, [sp, #4]
	mov	r0, r6
	bl	mjs_set
	ldr	r3, .L52+12
	str	r3, [sp]
	mov	r3, r4
	uxth	r4, r4
	orr	r4, r4, #2139095040
	mov	r2, r5
	strd	r9, r8, [sp, #8]
	str	r10, [sp, #4]
	mov	r0, r6
	orr	r4, r4, #7471104
	bl	mjs_set
	str	r7, [sp]
	mov	r2, r5
	mov	r3, r4
	mov	r0, r6
	bl	mjs_dataview_get
	b	.L49
.L53:
	.align	2
.L52:
	.word	.LC2
	.word	-851968
	.word	.LC1
	.word	.LC0
	.size	mjs_mk_dataview_from_buf, .-mjs_mk_dataview_from_buf
	.section	.text.mjs_dataview_get_prop,"ax",%progbits
	.align	1
	.global	mjs_dataview_get_prop
	.syntax unified
	.thumb
	.thumb_func
	.type	mjs_dataview_get_prop, %function
mjs_dataview_get_prop:
	@ args = 8, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r8, r9, lr}
	ldrd	r8, [sp, #24]
	mov	r4, r0
	mov	r1, r9
	mov	r0, r8
	mov	r6, r2
	mov	r5, r3
	bl	mjs_is_number
	cbz	r0, .L55
	mov	r2, r8
	mov	r3, r9
	mov	r0, r4
	bl	mjs_get_int
	mov	r2, r6
	str	r0, [sp, #24]
	mov	r3, r5
	mov	r0, r4
	pop	{r4, r5, r6, r8, r9, lr}
	b	mjs_dataview_get
.L55:
	ldr	r1, .L56
	movs	r0, #0
	pop	{r4, r5, r6, r8, r9, pc}
.L57:
	.align	2
.L56:
	.word	-851968
	.size	mjs_dataview_get_prop, .-mjs_dataview_get_prop
	.global	__aeabi_d2lz
	.section	.text.mjs_dataview_set_prop,"ax",%progbits
	.align	1
	.global	mjs_dataview_set_prop
	.syntax unified
	.thumb
	.thumb_func
	.type	mjs_dataview_set_prop, %function
mjs_dataview_set_prop:
	@ args = 16, pretend = 0, frame = 16
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, r8, r9, r10, fp, lr}
	sub	sp, sp, #28
	ldrd	r4, [sp, #64]
	mov	r6, r0
	mov	r1, r5
	mov	r0, r4
	ldrd	r10, [sp, #72]
	mov	r9, r2
	mov	r8, r3
	bl	mjs_is_number
	cmp	r0, #0
	beq	.L63
	mov	r3, r5
	mov	r2, r4
	mov	r0, r6
	bl	mjs_get_int
	mov	r1, fp
	str	r0, [sp, #12]
	mov	r0, r10
	bl	mjs_is_number
	mov	r5, r0
	cmp	r0, #0
	beq	.L60
	mov	r2, r10
	mov	r3, fp
	mov	r0, r6
	bl	mjs_get_double
	vmov	r0, r1, d0
	bl	__aeabi_d2lz
	mov	r4, r0
	mov	r5, r1
.L61:
	ldr	r3, .L66
	str	r3, [sp]
	mov	fp, #-1
	mov	r2, r9
	mov	r3, r8
	str	fp, [sp, #4]
	mov	r0, r6
	bl	mjs_get
	mov	r3, r1
	add	r1, sp, #20
	mov	r2, r0
	str	r1, [sp]
	movs	r7, #0
	mov	r0, r6
	str	r7, [sp, #20]
	bl	mjs_array_buf_get_ptr
	ldr	r3, .L66+4
	str	r3, [sp]
	mov	r2, r9
	mov	r3, r8
	mov	r10, r0
	str	fp, [sp, #4]
	mov	r0, r6
	bl	mjs_get
	mov	r2, r0
	mov	r3, r1
	mov	r0, r6
	bl	mjs_get_int
	uxtb	r2, r0
	mov	r0, r2
	bl	mjs_dataview_get_element_len
	ldr	r3, [sp, #12]
	ldr	r1, [sp, #20]
	mla	r3, r3, r0, r0
	cmp	r3, r1
	bhi	.L63
	subs	r0, r3, r0
	str	r2, [sp]
	add	r0, r0, r10
	mov	r2, r4
	mov	r3, r5
	bl	set_value
	mov	r0, r7
.L59:
	add	sp, sp, #28
	@ sp needed
	pop	{r4, r5, r6, r7, r8, r9, r10, fp, pc}
.L60:
	mov	r0, r10
	mov	r1, fp
	bl	mjs_is_boolean
	mov	r4, r0
	cbz	r0, .L64
	mov	r2, r10
	mov	r3, fp
	mov	r0, r6
	bl	mjs_get_bool
	subs	r4, r0, #0
	it	ne
	movne	r4, #1
	b	.L61
.L64:
	mov	r5, r0
	b	.L61
.L63:
	movs	r0, #3
	b	.L59
.L67:
	.align	2
.L66:
	.word	.LC0
	.word	.LC1
	.size	mjs_dataview_set_prop, .-mjs_dataview_set_prop
	.section	.text.mjs_dataview_get_buf,"ax",%progbits
	.align	1
	.global	mjs_dataview_get_buf
	.syntax unified
	.thumb
	.thumb_func
	.type	mjs_dataview_get_buf, %function
mjs_dataview_get_buf:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r2, lr}
	mov	r1, #-1
	str	r1, [sp, #4]
	ldr	r1, .L69
	str	r1, [sp]
	bl	mjs_get
	add	sp, sp, #12
	@ sp needed
	ldr	pc, [sp], #4
.L70:
	.align	2
.L69:
	.word	.LC0
	.size	mjs_dataview_get_buf, .-mjs_dataview_get_buf
	.section	.text.mjs_dataview_get_len,"ax",%progbits
	.align	1
	.global	mjs_dataview_get_len
	.syntax unified
	.thumb
	.thumb_func
	.type	mjs_dataview_get_len, %function
mjs_dataview_get_len:
	@ args = 0, pretend = 0, frame = 8
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r2, r3, r4, r5, r6, lr}
	movs	r1, #0
	mov	r4, r0
	mov	r6, r2
	mov	r5, r3
	str	r1, [sp, #12]
	bl	mjs_dataview_get_buf
	mov	r3, r1
	add	r1, sp, #12
	mov	r2, r0
	str	r1, [sp]
	mov	r0, r4
	bl	mjs_array_buf_get_ptr
	mov	r3, #-1
	str	r3, [sp, #4]
	ldr	r3, .L72
	str	r3, [sp]
	mov	r2, r6
	mov	r3, r5
	mov	r0, r4
	bl	mjs_get
	mov	r2, r0
	mov	r3, r1
	mov	r0, r4
	bl	mjs_get_int
	uxtb	r0, r0
	bl	mjs_dataview_get_element_len
	ldr	r3, [sp, #12]
	udiv	r0, r3, r0
	bl	__aeabi_ui2d
	vmov	d0, r0, r1
	mov	r0, r4
	add	sp, sp, #16
	@ sp needed
	pop	{r4, r5, r6, lr}
	b	mjs_mk_number
.L73:
	.align	2
.L72:
	.word	.LC1
	.size	mjs_dataview_get_len, .-mjs_dataview_get_len
	.section	.text.mjs_mk_array_buf,"ax",%progbits
	.align	1
	.global	mjs_mk_array_buf
	.syntax unified
	.thumb
	.thumb_func
	.type	mjs_mk_array_buf, %function
mjs_mk_array_buf:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, r8, r9, r10, lr}
	mov	r4, r1
	ldr	r1, [r0, #140]
	ldr	r3, [r0, #144]
	ldr	r6, [r0, #136]
	add	r1, r1, r2
	cmp	r1, r3
	mov	r5, r0
	mov	r7, r2
	add	r10, r0, #136
	bls	.L76
	adds	r1, r1, #100
	mov	r0, r10
	bl	mbuf_resize
	cmp	r4, r6
	bcc	.L76
	ldrd	r3, r2, [r5, #136]
	add	r2, r2, r6
	cmp	r4, r2
	itt	cc
	subcc	r3, r3, r6
	addcc	r4, r4, r3
.L76:
	movs	r1, #0
	mov	r0, r7
	ldrd	r8, r9, [r5, #136]
	bl	cs_varint_llen
	movs	r2, #0
	adds	r3, r7, r0
	mov	r6, r0
	mov	r1, r9
	mov	r0, r10
	bl	mbuf_insert
	cmp	r4, r8
	ldr	r2, [r5, #136]
	bcc	.L78
	ldr	r3, [r5, #140]
	add	r3, r3, r8
	cmp	r4, r3
	itt	cc
	subcc	r8, r2, r8
	addcc	r4, r4, r8
.L78:
	mov	r3, r6
	add	r2, r2, r9
	movs	r1, #0
	mov	r0, r7
	bl	cs_varint_encode
	ldr	r0, [r5, #136]
	add	r6, r6, r9
	mov	r2, r7
	mov	r1, r4
	add	r0, r0, r6
	cbz	r4, .L79
	bl	memcpy
.L80:
	ldr	r1, .L81
	mov	r0, r9
	pop	{r4, r5, r6, r7, r8, r9, r10, pc}
.L79:
	bl	memset
	b	.L80
.L82:
	.align	2
.L81:
	.word	2146500608
	.size	mjs_mk_array_buf, .-mjs_mk_array_buf
	.section	.text.mjs_mk_dataview,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	mjs_mk_dataview, %function
mjs_mk_dataview:
	@ args = 4, pretend = 0, frame = 8
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, r8, r9, r10, fp, lr}
	sub	sp, sp, #20
	mov	r4, r0
	mov	r5, r1
	mov	r0, r2
	mov	r1, r3
	ldrb	fp, [sp, #56]	@ zero_extendqisi2
	mov	r6, r2
	mov	r7, r3
	bl	mjs_is_array
	cbz	r0, .L84
	movs	r3, #0
	str	r3, [sp]
	mov	r2, r6
	mov	r3, r7
	mov	r0, r4
	bl	mjs_array_get
	bl	mjs_is_number
	cmp	r0, #0
	beq	.L85
	mov	r2, r6
	mov	r3, r7
	mov	r0, r4
	bl	mjs_array_length
	mov	r5, r0
.L84:
	mov	r0, fp
	bl	mjs_dataview_get_element_len
	movs	r1, #0
	mul	r2, r0, r5
	mov	r10, r0
	mov	r0, r4
	bl	mjs_mk_array_buf
	strd	r0, r1, [sp, #8]
	mov	r0, r6
	mov	r1, r7
	bl	mjs_is_array
	cbnz	r0, .L86
.L89:
	ldrd	r2, r3, [sp, #8]
	mov	r0, r4
	str	fp, [sp, #56]
	add	sp, sp, #20
	@ sp needed
	pop	{r4, r5, r6, r7, r8, r9, r10, fp, lr}
	b	mjs_mk_dataview_from_buf
.L86:
	mov	r8, #0
	ldrd	r2, r3, [sp, #8]
	str	r8, [sp]
	mov	r0, r4
	bl	mjs_array_buf_get_ptr
	mov	r9, r0
.L87:
	uxtb	r3, r8
	cmp	r5, r3
	add	r8, r8, #1
	bls	.L89
	str	r3, [sp]
	mov	r2, r6
	mov	r3, r7
	mov	r0, r4
	bl	mjs_array_get
	mov	r2, r0
	mov	r3, r1
	mov	r0, r4
	bl	mjs_get_double
	vmov	r0, r1, d0
	bl	__aeabi_d2lz
	str	fp, [sp]
	mov	r2, r0
	mov	r3, r1
	mov	r0, r9
	bl	set_value
	add	r9, r9, r10
	b	.L87
.L85:
	ldr	r1, .L93
	movs	r0, #0
	add	sp, sp, #20
	@ sp needed
	pop	{r4, r5, r6, r7, r8, r9, r10, fp, pc}
.L94:
	.align	2
.L93:
	.word	-851968
	.size	mjs_mk_dataview, .-mjs_mk_dataview
	.section	.rodata.mjs_dataview_new.str1.1,"aMS",%progbits,1
.LC3:
	.ascii	"\000"
	.section	.text.mjs_dataview_new,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	mjs_dataview_new, %function
mjs_dataview_new:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r4, r5, r6, r7, r8, lr}
	mov	r7, r1
	movs	r1, #0
	mov	r4, r0
	bl	mjs_arg
	ldr	r2, .L101
	lsrs	r3, r1, #16
	lsls	r3, r3, #16
	cmp	r3, r2
	mov	r6, r0
	mov	r5, r1
	bne	.L96
	mov	r2, r0
	str	r7, [sp]
	mov	r3, r1
	mov	r0, r4
	bl	mjs_mk_dataview_from_buf
.L97:
	mov	r2, r0
	mov	r3, r1
	mov	r0, r4
	add	sp, sp, #8
	@ sp needed
	pop	{r4, r5, r6, r7, r8, lr}
	b	mjs_return
.L96:
	bl	mjs_is_number
	mov	r8, r0
	cbz	r0, .L98
	mov	r2, r6
	mov	r3, r5
	mov	r0, r4
	bl	mjs_get_int
	ldr	r3, .L101+4
	str	r7, [sp]
	mov	r1, r0
	movs	r2, #0
.L100:
	mov	r0, r4
	bl	mjs_mk_dataview
	b	.L97
.L98:
	mov	r0, r6
	mov	r1, r5
	bl	mjs_is_array
	cbz	r0, .L99
	str	r7, [sp]
	mov	r2, r6
	mov	r3, r5
	mov	r1, r8
	b	.L100
.L99:
	movs	r1, #8
	ldr	r2, .L101+8
	mov	r0, r4
	bl	mjs_prepend_errorf
	ldr	r1, .L101+4
	movs	r0, #0
	b	.L97
.L102:
	.align	2
.L101:
	.word	2146500608
	.word	-851968
	.word	.LC3
	.size	mjs_dataview_new, .-mjs_dataview_new
	.section	.text.mjs_new_i32_array,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	mjs_new_i32_array, %function
mjs_new_i32_array:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	movs	r1, #5
	b	mjs_dataview_new
	.size	mjs_new_i32_array, .-mjs_new_i32_array
	.section	.text.mjs_new_u32_array,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	mjs_new_u32_array, %function
mjs_new_u32_array:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	movs	r1, #4
	b	mjs_dataview_new
	.size	mjs_new_u32_array, .-mjs_new_u32_array
	.section	.text.mjs_new_i16_array,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	mjs_new_i16_array, %function
mjs_new_i16_array:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	movs	r1, #3
	b	mjs_dataview_new
	.size	mjs_new_i16_array, .-mjs_new_i16_array
	.section	.text.mjs_new_u16_array,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	mjs_new_u16_array, %function
mjs_new_u16_array:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	movs	r1, #2
	b	mjs_dataview_new
	.size	mjs_new_u16_array, .-mjs_new_u16_array
	.section	.text.mjs_new_i8_array,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	mjs_new_i8_array, %function
mjs_new_i8_array:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	movs	r1, #1
	b	mjs_dataview_new
	.size	mjs_new_i8_array, .-mjs_new_i8_array
	.section	.text.mjs_new_u8_array,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	mjs_new_u8_array, %function
mjs_new_u8_array:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	movs	r1, #0
	b	mjs_dataview_new
	.size	mjs_new_u8_array, .-mjs_new_u8_array
	.section	.text.mjs_array_buf_new,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	mjs_array_buf_new, %function
mjs_array_buf_new:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, lr}
	movs	r1, #0
	mov	r4, r0
	bl	mjs_arg
	mov	r6, r0
	mov	r5, r1
	bl	mjs_is_number
	cbnz	r0, .L110
	ldr	r2, .L112
	movs	r1, #8
	mov	r0, r4
	bl	mjs_prepend_errorf
	ldr	r3, .L112+4
	movs	r2, #0
.L111:
	mov	r0, r4
	pop	{r4, r5, r6, lr}
	b	mjs_return
.L110:
	mov	r3, r5
	mov	r2, r6
	mov	r0, r4
	bl	mjs_get_int
	movs	r1, #0
	mov	r2, r0
	mov	r0, r4
	bl	mjs_mk_array_buf
	mov	r2, r0
	mov	r3, r1
	b	.L111
.L113:
	.align	2
.L112:
	.word	.LC3
	.word	-851968
	.size	mjs_array_buf_new, .-mjs_array_buf_new
	.section	.text.mjs_array_buf_slice,"ax",%progbits
	.align	1
	.global	mjs_array_buf_slice
	.syntax unified
	.thumb
	.thumb_func
	.type	mjs_array_buf_slice, %function
mjs_array_buf_slice:
	@ args = 0, pretend = 0, frame = 8
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r2, r3, r4, r5, r6, r7, r8, lr}
	mov	r4, r0
	bl	mjs_nargs
	mov	r6, r0
	mov	r0, r4
	bl	mjs_get_this
	mov	r2, r0
	mov	r3, r1
	ldr	r0, .L125
	lsrs	r1, r1, #16
	movs	r5, #0
	lsls	r1, r1, #16
	cmp	r1, r0
	it	eq
	cmpeq	r5, r5
	str	r5, [sp, #12]
	bne	.L115
	add	r1, sp, #12
	str	r1, [sp]
	mov	r0, r4
	bl	mjs_array_buf_get_ptr
	subs	r3, r6, #1
	cmp	r3, #1
	mov	r7, r0
	bhi	.L115
	mov	r1, r5
	mov	r0, r4
	bl	mjs_arg
	mov	r8, r0
	mov	r5, r1
	bl	mjs_is_number
	cbz	r0, .L115
	mov	r3, r5
	mov	r2, r8
	mov	r0, r4
	bl	mjs_get_int32
	cmp	r6, #2
	mov	r5, r0
	bne	.L116
	movs	r1, #1
	mov	r0, r4
	bl	mjs_arg
	mov	r8, r0
	mov	r6, r1
	bl	mjs_is_number
	cbz	r0, .L115
	mov	r2, r8
	mov	r3, r6
	mov	r0, r4
	bl	mjs_get_int32
.L117:
	ldr	r3, [sp, #12]
	cmp	r3, r5
	bls	.L115
	cmp	r3, r0
	bls	.L115
	cmp	r0, r5
	bls	.L115
	subs	r2, r0, r5
	adds	r1, r7, r5
	mov	r0, r4
	bl	mjs_mk_array_buf
	mov	r2, r0
	mov	r3, r1
.L124:
	mov	r0, r4
	add	sp, sp, #16
	@ sp needed
	pop	{r4, r5, r6, r7, r8, lr}
	b	mjs_return
.L116:
	ldr	r2, [sp, #12]
	subs	r0, r2, #1
	b	.L117
.L115:
	ldr	r2, .L125+4
	movs	r1, #8
	mov	r0, r4
	bl	mjs_prepend_errorf
	ldr	r3, .L125+8
	movs	r2, #0
	b	.L124
.L126:
	.align	2
.L125:
	.word	2146500608
	.word	.LC3
	.word	-851968
	.size	mjs_array_buf_slice, .-mjs_array_buf_slice
	.section	.rodata.mjs_init_builtin_array_buf.str1.1,"aMS",%progbits,1
.LC4:
	.ascii	"ArrayBuffer\000"
.LC5:
	.ascii	"Uint8Array\000"
.LC6:
	.ascii	"Int8Array\000"
.LC7:
	.ascii	"Uint16Array\000"
.LC8:
	.ascii	"Int16Array\000"
.LC9:
	.ascii	"Uint32Array\000"
.LC10:
	.ascii	"Int32Array\000"
	.section	.text.mjs_init_builtin_array_buf,"ax",%progbits
	.align	1
	.global	mjs_init_builtin_array_buf
	.syntax unified
	.thumb
	.thumb_func
	.type	mjs_init_builtin_array_buf, %function
mjs_init_builtin_array_buf:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, lr}
	ldr	r1, .L128
	sub	sp, sp, #20
	mov	r4, r0
	mov	r5, r3
	mov	r6, r2
	bl	mjs_mk_foreign_func
	mov	r7, #-1
	ldr	r3, .L128+4
	str	r3, [sp]
	strd	r0, [sp, #8]
	mov	r2, r6
	mov	r3, r5
	str	r7, [sp, #4]
	mov	r0, r4
	bl	mjs_set
	mov	r0, r4
	ldr	r1, .L128+8
	bl	mjs_mk_foreign_func
	ldr	r3, .L128+12
	str	r3, [sp]
	strd	r0, [sp, #8]
	mov	r2, r6
	mov	r3, r5
	str	r7, [sp, #4]
	mov	r0, r4
	bl	mjs_set
	mov	r0, r4
	ldr	r1, .L128+16
	bl	mjs_mk_foreign_func
	ldr	r3, .L128+20
	str	r3, [sp]
	strd	r0, [sp, #8]
	mov	r2, r6
	mov	r3, r5
	str	r7, [sp, #4]
	mov	r0, r4
	bl	mjs_set
	mov	r0, r4
	ldr	r1, .L128+24
	bl	mjs_mk_foreign_func
	ldr	r3, .L128+28
	str	r3, [sp]
	strd	r0, [sp, #8]
	mov	r2, r6
	mov	r3, r5
	str	r7, [sp, #4]
	mov	r0, r4
	bl	mjs_set
	mov	r0, r4
	ldr	r1, .L128+32
	bl	mjs_mk_foreign_func
	ldr	r3, .L128+36
	str	r3, [sp]
	strd	r0, [sp, #8]
	mov	r2, r6
	mov	r3, r5
	str	r7, [sp, #4]
	mov	r0, r4
	bl	mjs_set
	mov	r0, r4
	ldr	r1, .L128+40
	bl	mjs_mk_foreign_func
	ldr	r3, .L128+44
	str	r3, [sp]
	strd	r0, [sp, #8]
	mov	r2, r6
	mov	r3, r5
	str	r7, [sp, #4]
	mov	r0, r4
	bl	mjs_set
	mov	r0, r4
	ldr	r1, .L128+48
	bl	mjs_mk_foreign_func
	ldr	r3, .L128+52
	str	r3, [sp]
	strd	r0, [sp, #8]
	str	r7, [sp, #4]
	mov	r2, r6
	mov	r3, r5
	mov	r0, r4
	bl	mjs_set
	add	sp, sp, #20
	@ sp needed
	pop	{r4, r5, r6, r7, pc}
.L129:
	.align	2
.L128:
	.word	mjs_array_buf_new
	.word	.LC4
	.word	mjs_new_u8_array
	.word	.LC5
	.word	mjs_new_i8_array
	.word	.LC6
	.word	mjs_new_u16_array
	.word	.LC7
	.word	mjs_new_i16_array
	.word	.LC8
	.word	mjs_new_u32_array
	.word	.LC9
	.word	mjs_new_i32_array
	.word	.LC10
	.size	mjs_init_builtin_array_buf, .-mjs_init_builtin_array_buf
