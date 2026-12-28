@ Main firmware build of lib/mjs/mjs_ffi.c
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
	.file	"mjs_ffi.c"
	.text
	.section	.text.find_closing_paren,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	find_closing_paren, %function
find_closing_paren:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	mov	r3, r0
	movs	r2, #1
.L2:
	cmp	r3, r1
	mov	r0, r3
	bcc	.L6
	movs	r0, #0
	b	.L1
.L6:
	ldrb	r4, [r3], #1	@ zero_extendqisi2
	cmp	r4, #40
	bne	.L3
	adds	r2, r2, #1
	b	.L2
.L3:
	cmp	r4, #41
	bne	.L2
	subs	r2, r2, #1
	bne	.L2
.L1:
	pop	{r4, pc}
	.size	find_closing_paren, .-find_closing_paren
	.section	.rodata.parse_cval_type.str1.1,"aMS",%progbits,1
.LC0:
	.ascii	"void\000"
.LC1:
	.ascii	"userdata\000"
.LC2:
	.ascii	"int\000"
.LC3:
	.ascii	"bool\000"
.LC4:
	.ascii	"double\000"
.LC5:
	.ascii	"float\000"
.LC6:
	.ascii	"char*\000"
.LC7:
	.ascii	"char *\000"
.LC8:
	.ascii	"void*\000"
.LC9:
	.ascii	"void *\000"
.LC10:
	.ascii	"struct mg_str\000"
.LC11:
	.ascii	"struct mg_str *\000"
.LC12:
	.ascii	"struct mg_str*\000"
.LC13:
	.ascii	"failed to parse val type \"%.*s\"\000"
	.section	.text.parse_cval_type,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	parse_cval_type, %function
parse_cval_type:
	@ args = 0, pretend = 0, frame = 8
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, lr}
	ldr	r5, .L44
	sub	sp, sp, #20
	mov	r4, r0
.L13:
	cmp	r1, r2
	mov	r3, r1
	bcc	.L11
.L14:
	ldr	r5, .L44
.L12:
	cmp	r3, r2
	mov	r1, r2
	bcc	.L15
.L18:
	subs	r1, r1, r3
	str	r1, [sp, #12]
	add	r0, sp, #8
	ldr	r1, .L44+4
	str	r3, [sp, #8]
	bl	mg_vcmp
	cbz	r0, .L16
	ldr	r1, .L44+8
	add	r0, sp, #8
	bl	mg_vcmp
	cmp	r0, #0
	beq	.L26
	ldr	r1, .L44+12
	add	r0, sp, #8
	bl	mg_vcmp
	cmp	r0, #0
	beq	.L27
	ldr	r1, .L44+16
	add	r0, sp, #8
	bl	mg_vcmp
	cmp	r0, #0
	beq	.L28
	ldr	r1, .L44+20
	add	r0, sp, #8
	bl	mg_vcmp
	cmp	r0, #0
	beq	.L29
	ldr	r1, .L44+24
	add	r0, sp, #8
	bl	mg_vcmp
	cmp	r0, #0
	beq	.L30
	ldr	r1, .L44+28
	add	r0, sp, #8
	bl	mg_vcmp
	cbnz	r0, .L19
.L20:
	movs	r0, #7
.L16:
	add	sp, sp, #20
	@ sp needed
	pop	{r4, r5, pc}
.L11:
	ldrb	r0, [r3]	@ zero_extendqisi2
	ldrb	r0, [r5, r0]	@ zero_extendqisi2
	lsls	r0, r0, #28
	add	r1, r1, #1
	bmi	.L13
	b	.L14
.L15:
	ldrb	r0, [r2, #-1]!	@ zero_extendqisi2
	ldrb	r0, [r5, r0]	@ zero_extendqisi2
	lsls	r0, r0, #28
	bmi	.L12
	b	.L18
.L19:
	ldr	r1, .L44+32
	add	r0, sp, #8
	bl	mg_vcmp
	cmp	r0, #0
	beq	.L20
	ldr	r1, .L44+36
	add	r0, sp, #8
	bl	mg_vcmp
	cbnz	r0, .L21
.L22:
	movs	r0, #8
	b	.L16
.L21:
	ldr	r1, .L44+40
	add	r0, sp, #8
	bl	mg_vcmp
	cmp	r0, #0
	beq	.L22
	ldr	r1, .L44+44
	add	r0, sp, #8
	bl	mg_vcmp
	cbz	r0, .L31
	ldr	r1, .L44+48
	add	r0, sp, #8
	bl	mg_vcmp
	cbnz	r0, .L23
.L24:
	movs	r0, #9
	b	.L16
.L23:
	ldr	r1, .L44+52
	add	r0, sp, #8
	bl	mg_vcmp
	cmp	r0, #0
	beq	.L24
	ldr	r3, [sp, #8]
	str	r3, [sp]
	ldr	r2, .L44+56
	ldr	r3, [sp, #12]
	movs	r1, #3
	mov	r0, r4
	bl	mjs_prepend_errorf
	movs	r0, #11
	b	.L16
.L26:
	movs	r0, #1
	b	.L16
.L27:
	movs	r0, #3
	b	.L16
.L28:
	movs	r0, #4
	b	.L16
.L29:
	movs	r0, #5
	b	.L16
.L30:
	movs	r0, #6
	b	.L16
.L31:
	movs	r0, #10
	b	.L16
.L45:
	.align	2
.L44:
	.word	_ctype_+1
	.word	.LC0
	.word	.LC1
	.word	.LC2
	.word	.LC3
	.word	.LC4
	.word	.LC5
	.word	.LC6
	.word	.LC7
	.word	.LC8
	.word	.LC9
	.word	.LC10
	.word	.LC11
	.word	.LC12
	.word	.LC13
	.size	parse_cval_type, .-parse_cval_type
	.section	.rodata.ffi_cb_impl_generic.str1.1,"aMS",%progbits,1
.LC14:
	.ascii	"\000"
	.global	__aeabi_ui2d
	.global	__aeabi_f2d
.LC15:
	.ascii	"MJS callback error\000"
	.global	__aeabi_d2f
	.section	.text.ffi_cb_impl_generic,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	ffi_cb_impl_generic, %function
ffi_cb_impl_generic:
	@ args = 0, pretend = 0, frame = 16
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, r8, r9, r10, fp, lr}
	vpush.64	{d8}
	ldr	r4, [r1, #4]
	vldr.64	d8, .L78	@ int
	sub	sp, sp, #36
	mov	r7, r1
	mov	r10, r0
	add	r1, sp, #16
	mov	r0, r4
	movs	r5, #0
	mov	r8, r2
	vstr.64	d8, [sp, #16]	@ int
	strd	r5, r5, [sp, #24]
	bl	mjs_own
	ldrsb	r1, [r7, #24]
	movs	r0, #1
	lsls	r1, r1, #3
	bl	calloc
	add	fp, r7, #12
	mov	r9, r0
	mov	r6, r0
.L47:
	ldrsb	r3, [r7, #24]
	cmp	r3, r5
	bgt	.L60
	ldrb	r5, [r7, #12]	@ zero_extendqisi2
	strd	r3, r9, [sp, #8]
	vstr.64	d8, [sp]	@ int
	ldrd	r2, [r7, #32]
	add	r1, sp, #16
	mov	r0, r4
	bl	mjs_apply
	cmp	r0, #0
	beq	.L61
	ldr	r3, .L78+8
	ldr	r2, .L78+12
	ldr	r1, [r3]
	mov	r0, r4
	ldr	r1, [r1, #12]
	movs	r3, #1
	bl	mjs_print_error
.L62:
	mov	r0, r9
	bl	free
	add	r1, sp, #16
	mov	r0, r4
	bl	mjs_disown
	ldrd	r2, [sp, #24]
	mov	r0, r10
	strd	r2, [r10]
	add	sp, sp, #36
	@ sp needed
	vldm	sp!, {d8}
	pop	{r4, r5, r6, r7, r8, r9, r10, fp, pc}
.L60:
	ldrb	r3, [fp, #1]!	@ zero_extendqisi2
	subs	r3, r3, #1
	cmp	r3, #8
	bhi	.L48
	tbb	[pc, r3]
.L50:
	.byte	(.L57-.L50)/2
	.byte	(.L48-.L50)/2
	.byte	(.L56-.L50)/2
	.byte	(.L55-.L50)/2
	.byte	(.L54-.L50)/2
	.byte	(.L53-.L50)/2
	.byte	(.L52-.L50)/2
	.byte	(.L51-.L50)/2
	.byte	(.L49-.L50)/2
	.p2align 1
.L57:
	ldrd	r2, [r7, #40]
	strd	r2, [r6]
.L58:
	adds	r5, r5, #1
	adds	r6, r6, #8
	b	.L47
.L56:
	ldr	r0, [r8, r5, lsl #3]
	bl	__aeabi_ui2d
.L75:
	vmov	d0, r0, r1
	b	.L74
.L55:
	ldr	r1, [r8, r5, lsl #3]
	subs	r1, r1, #0
	it	ne
	movne	r1, #1
	mov	r0, r4
	bl	mjs_mk_boolean
.L73:
	strd	r0, [r6]
	b	.L58
.L52:
	ldr	r1, [r8, r5, lsl #3]
	ldr	r0, .L78+16
	movs	r3, #1
	mov	r2, #-1
	cmp	r1, #0
	it	eq
	moveq	r1, r0
.L77:
	mov	r0, r4
	bl	mjs_mk_string
	b	.L73
.L51:
	ldr	r1, [r8, r5, lsl #3]
	mov	r0, r4
	bl	mjs_mk_foreign
	b	.L73
.L54:
	add	r3, r8, r5, lsl #3
	vldr.64	d0, [r3]
.L74:
	mov	r0, r4
	bl	mjs_mk_number
	b	.L73
.L53:
	add	r3, r8, r5, lsl #3
	ldr	r0, [r3]	@ float
	bl	__aeabi_f2d
	b	.L75
.L49:
	ldr	r1, [r8, r5, lsl #3]
	movs	r3, #1
	ldrd	r1, r2, [r1]
	b	.L77
.L48:
	bl	abort
.L61:
	cmp	r5, #8
	bhi	.L48
	adr	r3, .L64
	ldr	pc, [r3, r5, lsl #2]
	.p2align 2
.L64:
	.word	.L62+1
	.word	.L48+1
	.word	.L48+1
	.word	.L68+1
	.word	.L67+1
	.word	.L66+1
	.word	.L65+1
	.word	.L48+1
	.word	.L63+1
	.p2align 1
.L68:
	ldrd	r2, [sp, #16]
	mov	r0, r4
	bl	mjs_get_int
.L76:
	str	r0, [sp, #24]
	b	.L62
.L67:
	ldrd	r2, [sp, #16]
	mov	r0, r4
	bl	mjs_get_bool
	b	.L76
.L63:
	ldrd	r2, [sp, #16]
	mov	r0, r4
	bl	mjs_get_ptr
	b	.L76
.L66:
	ldrd	r2, [sp, #16]
	mov	r0, r4
	bl	mjs_get_double
	vstr.64	d0, [sp, #24]
	b	.L62
.L65:
	ldrd	r2, [sp, #16]
	mov	r0, r4
	bl	mjs_get_double
	vmov	r0, r1, d0
	bl	__aeabi_d2f
	str	r0, [sp, #24]	@ float
	b	.L62
.L79:
	.align	3
.L78:
	.word	0
	.word	-851968
	.word	_impure_ptr
	.word	.LC15
	.word	.LC14
	.size	ffi_cb_impl_generic, .-ffi_cb_impl_generic
	.section	.text.ffi_cb_impl_wdp,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	ffi_cb_impl_wdp, %function
ffi_cb_impl_wdp:
	@ args = 0, pretend = 0, frame = 56
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	vpush.64	{d8}
	vmov.f32	s16, s0
	vmov.f32	s17, s1
	sub	sp, sp, #56
	mov	r4, r0
	movs	r2, #36
	movs	r1, #0
	add	r0, sp, #20
	bl	memset
	mov	r0, sp
	add	r2, sp, #8
	mov	r1, r4
	vstr.64	d8, [sp, #8]
	str	r4, [sp, #16]
	bl	ffi_cb_impl_generic
	ldr	r0, [sp]
	add	sp, sp, #56
	@ sp needed
	vldm	sp!, {d8}
	pop	{r4, pc}
	.size	ffi_cb_impl_wdp, .-ffi_cb_impl_wdp
	.section	.text.ffi_cb_impl_wpd,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	ffi_cb_impl_wpd, %function
ffi_cb_impl_wpd:
	@ args = 0, pretend = 0, frame = 56
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	vpush.64	{d8}
	vmov.f32	s16, s0
	vmov.f32	s17, s1
	sub	sp, sp, #56
	mov	r4, r0
	movs	r2, #44
	movs	r1, #0
	add	r0, sp, #12
	bl	memset
	mov	r0, sp
	add	r2, sp, #8
	mov	r1, r4
	vstr.64	d8, [sp, #16]
	str	r4, [sp, #8]
	bl	ffi_cb_impl_generic
	ldr	r0, [sp]
	add	sp, sp, #56
	@ sp needed
	vldm	sp!, {d8}
	pop	{r4, pc}
	.size	ffi_cb_impl_wpd, .-ffi_cb_impl_wpd
	.section	.text.ffi_cb_impl_wwwwwwp,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	ffi_cb_impl_wwwwwwp, %function
ffi_cb_impl_wwwwwwp:
	@ args = 8, pretend = 0, frame = 56
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, r8, lr}
	sub	sp, sp, #56
	mov	r7, r0
	ldr	r8, [sp, #84]
	mov	r6, r1
	mov	r5, r2
	movs	r1, #0
	movs	r2, #44
	add	r0, sp, #12
	mov	r4, r3
	bl	memset
	ldr	r3, [sp, #80]
	str	r7, [sp, #8]
	mov	r0, sp
	add	r2, sp, #8
	mov	r1, r8
	str	r6, [sp, #16]
	str	r5, [sp, #24]
	str	r4, [sp, #32]
	str	r3, [sp, #40]
	str	r8, [sp, #48]
	bl	ffi_cb_impl_generic
	ldr	r0, [sp]
	add	sp, sp, #56
	@ sp needed
	pop	{r4, r5, r6, r7, r8, pc}
	.size	ffi_cb_impl_wwwwwwp, .-ffi_cb_impl_wwwwwwp
	.section	.text.ffi_cb_impl_wwwwwpw,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	ffi_cb_impl_wwwwwpw, %function
ffi_cb_impl_wwwwwpw:
	@ args = 8, pretend = 0, frame = 56
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, r8, lr}
	sub	sp, sp, #56
	mov	r7, r0
	ldr	r8, [sp, #80]
	mov	r6, r1
	mov	r5, r2
	movs	r1, #0
	movs	r2, #44
	add	r0, sp, #12
	mov	r4, r3
	bl	memset
	ldr	r3, [sp, #84]
	str	r7, [sp, #8]
	mov	r0, sp
	add	r2, sp, #8
	mov	r1, r8
	str	r6, [sp, #16]
	str	r5, [sp, #24]
	str	r4, [sp, #32]
	str	r8, [sp, #40]
	str	r3, [sp, #48]
	bl	ffi_cb_impl_generic
	ldr	r0, [sp]
	add	sp, sp, #56
	@ sp needed
	pop	{r4, r5, r6, r7, r8, pc}
	.size	ffi_cb_impl_wwwwwpw, .-ffi_cb_impl_wwwwwpw
	.section	.text.ffi_cb_impl_wwwwpww,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	ffi_cb_impl_wwwwpww, %function
ffi_cb_impl_wwwwpww:
	@ args = 8, pretend = 0, frame = 56
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, lr}
	sub	sp, sp, #60
	mov	r7, r0
	mov	r6, r1
	mov	r5, r2
	movs	r1, #0
	movs	r2, #44
	add	r0, sp, #12
	mov	r4, r3
	bl	memset
	ldr	r3, [sp, #80]
	str	r3, [sp, #40]
	mov	r0, sp
	ldr	r3, [sp, #84]
	str	r7, [sp, #8]
	add	r2, sp, #8
	mov	r1, r4
	str	r6, [sp, #16]
	str	r5, [sp, #24]
	str	r4, [sp, #32]
	str	r3, [sp, #48]
	bl	ffi_cb_impl_generic
	ldr	r0, [sp]
	add	sp, sp, #60
	@ sp needed
	pop	{r4, r5, r6, r7, pc}
	.size	ffi_cb_impl_wwwwpww, .-ffi_cb_impl_wwwwpww
	.section	.text.ffi_cb_impl_wwwpwww,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	ffi_cb_impl_wwwpwww, %function
ffi_cb_impl_wwwpwww:
	@ args = 8, pretend = 0, frame = 56
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, lr}
	sub	sp, sp, #60
	mov	r4, r2
	mov	r7, r0
	mov	r6, r1
	movs	r2, #44
	movs	r1, #0
	add	r0, sp, #12
	mov	r5, r3
	bl	memset
	ldr	r3, [sp, #80]
	str	r3, [sp, #40]
	mov	r0, sp
	ldr	r3, [sp, #84]
	str	r7, [sp, #8]
	add	r2, sp, #8
	mov	r1, r4
	str	r6, [sp, #16]
	str	r4, [sp, #24]
	str	r5, [sp, #32]
	str	r3, [sp, #48]
	bl	ffi_cb_impl_generic
	ldr	r0, [sp]
	add	sp, sp, #60
	@ sp needed
	pop	{r4, r5, r6, r7, pc}
	.size	ffi_cb_impl_wwwpwww, .-ffi_cb_impl_wwwpwww
	.section	.text.ffi_cb_impl_wwpwwww,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	ffi_cb_impl_wwpwwww, %function
ffi_cb_impl_wwpwwww:
	@ args = 8, pretend = 0, frame = 56
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, lr}
	sub	sp, sp, #60
	mov	r4, r1
	mov	r7, r0
	mov	r6, r2
	movs	r1, #0
	movs	r2, #44
	add	r0, sp, #12
	mov	r5, r3
	bl	memset
	ldr	r3, [sp, #80]
	str	r3, [sp, #40]
	mov	r0, sp
	ldr	r3, [sp, #84]
	str	r7, [sp, #8]
	add	r2, sp, #8
	mov	r1, r4
	str	r4, [sp, #16]
	str	r6, [sp, #24]
	str	r5, [sp, #32]
	str	r3, [sp, #48]
	bl	ffi_cb_impl_generic
	ldr	r0, [sp]
	add	sp, sp, #60
	@ sp needed
	pop	{r4, r5, r6, r7, pc}
	.size	ffi_cb_impl_wwpwwww, .-ffi_cb_impl_wwpwwww
	.section	.text.ffi_cb_impl_wpwwwww,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	ffi_cb_impl_wpwwwww, %function
ffi_cb_impl_wpwwwww:
	@ args = 8, pretend = 0, frame = 56
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, lr}
	sub	sp, sp, #60
	mov	r4, r0
	mov	r7, r1
	mov	r6, r2
	movs	r1, #0
	movs	r2, #44
	add	r0, sp, #12
	mov	r5, r3
	bl	memset
	ldr	r3, [sp, #80]
	str	r3, [sp, #40]
	mov	r0, sp
	ldr	r3, [sp, #84]
	str	r4, [sp, #8]
	add	r2, sp, #8
	mov	r1, r4
	str	r7, [sp, #16]
	str	r6, [sp, #24]
	str	r5, [sp, #32]
	str	r3, [sp, #48]
	bl	ffi_cb_impl_generic
	ldr	r0, [sp]
	add	sp, sp, #60
	@ sp needed
	pop	{r4, r5, r6, r7, pc}
	.size	ffi_cb_impl_wpwwwww, .-ffi_cb_impl_wpwwwww
	.section	.text.mjs_set_ffi_resolver,"ax",%progbits
	.align	1
	.global	mjs_set_ffi_resolver
	.syntax unified
	.thumb
	.thumb_func
	.type	mjs_set_ffi_resolver, %function
mjs_set_ffi_resolver:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	strd	r1, r2, [r0, #188]
	bx	lr
	.size	mjs_set_ffi_resolver, .-mjs_set_ffi_resolver
	.section	.text.mjs_ffi_resolve,"ax",%progbits
	.align	1
	.global	mjs_ffi_resolve
	.syntax unified
	.thumb
	.thumb_func
	.type	mjs_ffi_resolve, %function
mjs_ffi_resolve:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	ldr	r3, [r0, #188]
	cbz	r3, .L90
	ldr	r0, [r0, #192]
	bx	r3
.L90:
	mov	r0, r3
	bx	lr
	.size	mjs_ffi_resolve, .-mjs_ffi_resolve
	.section	.text.mjs_ffi_sig_to_value,"ax",%progbits
	.align	1
	.global	mjs_ffi_sig_to_value
	.syntax unified
	.thumb
	.thumb_func
	.type	mjs_ffi_sig_to_value, %function
mjs_ffi_sig_to_value:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, lr}
	cbz	r0, .L93
	bl	mjs_legit_pointer_to_value
	mvn	r1, r1, lsl #15
	mvn	r1, r1, lsr #15
.L91:
	pop	{r3, pc}
.L93:
	ldr	r1, .L94
	b	.L91
.L95:
	.align	2
.L94:
	.word	-65536
	.size	mjs_ffi_sig_to_value, .-mjs_ffi_sig_to_value
	.section	.text.mjs_is_ffi_sig,"ax",%progbits
	.align	1
	.global	mjs_is_ffi_sig
	.syntax unified
	.thumb
	.thumb_func
	.type	mjs_is_ffi_sig, %function
mjs_is_ffi_sig:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	lsrs	r0, r1, #16
	lsls	r0, r0, #16
	cmn	r0, #131072
	ite	ne
	movne	r0, #0
	moveq	r0, #1
	bx	lr
	.size	mjs_is_ffi_sig, .-mjs_is_ffi_sig
	.section	.text.mjs_get_ffi_sig_struct,"ax",%progbits
	.align	1
	.global	mjs_get_ffi_sig_struct
	.syntax unified
	.thumb
	.thumb_func
	.type	mjs_get_ffi_sig_struct, %function
mjs_get_ffi_sig_struct:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	b	get_ptr
	.size	mjs_get_ffi_sig_struct, .-mjs_get_ffi_sig_struct
	.section	.text.mjs_ffi_args_free_list,"ax",%progbits
	.align	1
	.global	mjs_ffi_args_free_list
	.syntax unified
	.thumb
	.thumb_func
	.type	mjs_ffi_args_free_list, %function
mjs_ffi_args_free_list:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	ldr	r0, [r0, #196]
.L99:
	cbnz	r0, .L100
	pop	{r4, pc}
.L100:
	ldr	r4, [r0]
	bl	free
	mov	r0, r4
	b	.L99
	.size	mjs_ffi_args_free_list, .-mjs_ffi_args_free_list
	.section	.text.mjs_ffi_sig_init,"ax",%progbits
	.align	1
	.global	mjs_ffi_sig_init
	.syntax unified
	.thumb
	.thumb_func
	.type	mjs_ffi_sig_init, %function
mjs_ffi_sig_init:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	movs	r2, #20
	movs	r1, #0
	b	memset
	.size	mjs_ffi_sig_init, .-mjs_ffi_sig_init
	.section	.text.mjs_mk_ffi_sig,"ax",%progbits
	.align	1
	.global	mjs_mk_ffi_sig
	.syntax unified
	.thumb
	.thumb_func
	.type	mjs_mk_ffi_sig, %function
mjs_mk_ffi_sig:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	bl	new_ffi_sig
	mov	r4, r0
	bl	mjs_ffi_sig_init
	mov	r0, r4
	pop	{r4, lr}
	b	mjs_ffi_sig_to_value
	.size	mjs_mk_ffi_sig, .-mjs_mk_ffi_sig
	.section	.text.mjs_ffi_sig_copy,"ax",%progbits
	.align	1
	.global	mjs_ffi_sig_copy
	.syntax unified
	.thumb
	.thumb_func
	.type	mjs_ffi_sig_copy, %function
mjs_ffi_sig_copy:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, lr}
	mov	r5, r0
	mov	r4, r1
.L106:
	mov	r3, r4
	mov	r2, r5
	add	r1, r4, #20
.L104:
	ldr	r0, [r3], #4	@ unaligned
	str	r0, [r2], #4	@ unaligned
	cmp	r3, r1
	bne	.L104
	ldr	r3, [r4]
	cbz	r3, .L103
	movs	r1, #1
	movs	r0, #20
	bl	calloc
	str	r0, [r5]
	ldr	r4, [r4]
	mov	r5, r0
	b	.L106
.L103:
	pop	{r3, r4, r5, pc}
	.size	mjs_ffi_sig_copy, .-mjs_ffi_sig_copy
	.section	.rodata.mjs_ffi_call2.str1.1,"aMS",%progbits,1
.LC16:
	.ascii	"non-ffi-callable value\000"
.LC17:
	.ascii	"wrong ffi return type\000"
.LC18:
	.ascii	"got %d actuals, but function takes %d args\000"
.LC19:
	.ascii	"ffi-ed function takes no arguments\000"
.LC20:
	.ascii	"bad ffi arg #%d type: \"void\"\000"
.LC21:
	.ascii	"two or more userdata args: #%d and %d\000"
.LC22:
	.ascii	"actual arg #%d is not an int (the type idx is: %s)\000"
.LC23:
	.ascii	"actual arg #%d is not a string (the type idx is: %s"
	.ascii	")\000"
.LC24:
	.ascii	"actual arg #%d is not a bool (the type idx is: %s)\000"
.LC25:
	.ascii	"actual arg #%d is not a ptr\000"
.LC26:
	.ascii	"actual arg #%d is not a function, but %s\000"
.LC27:
	.ascii	"wrong arg type\000"
	.global	__aeabi_i2d
.LC28:
	.ascii	"failed to call FFIed function\000"
	.section	.text.mjs_ffi_call2,"ax",%progbits
	.align	1
	.global	mjs_ffi_call2
	.syntax unified
	.thumb
	.thumb_func
	.type	mjs_ffi_call2, %function
mjs_ffi_call2:
	@ args = 0, pretend = 0, frame = 272
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, r8, r9, r10, fp, lr}
	sub	sp, sp, #284
	add	r7, r0, #28
	mov	r4, r0
	bl	mjs_getretvalpos
	mov	r1, r0
	mov	r0, r7
	bl	vptr
	ldrd	r9, r5, [r0]
	bl	mjs_mk_undefined
	lsrs	r3, r5, #16
	lsls	r3, r3, #16
	cmn	r3, #131072
	mov	r6, r0
	str	r1, [sp, #8]
	bne	.L109
	mov	r1, r5
	mov	r0, r9
	bl	get_ptr
	movs	r2, #24
	str	r0, [sp, #12]
	movs	r1, #0
	add	r0, sp, #64
	bl	memset
	movw	r3, #65535
	strh	r3, [sp, #80]	@ movhi
	ldr	r3, [sp, #12]
	ldrb	r3, [r3, #4]	@ zero_extendqisi2
	str	r3, [sp, #32]
	mov	r2, r3
	cmp	r2, #11
	bhi	.L110
	tbb	[pc, r2]
.L112:
	.byte	(.L113-.L112)/2
	.byte	(.L113-.L112)/2
	.byte	(.L110-.L112)/2
	.byte	(.L113-.L112)/2
	.byte	(.L116-.L112)/2
	.byte	(.L115-.L112)/2
	.byte	(.L114-.L112)/2
	.byte	(.L113-.L112)/2
	.byte	(.L113-.L112)/2
	.byte	(.L110-.L112)/2
	.byte	(.L110-.L112)/2
	.byte	(.L111-.L112)/2
	.p2align 1
.L109:
	ldr	r2, .L194
.L182:
	movs	r1, #3
	mov	r0, r4
	bl	mjs_prepend_errorf
	b	.L117
.L115:
	movs	r3, #3
.L179:
	strb	r3, [sp, #48]
.L110:
	movs	r2, #0
	movs	r3, #0
	mov	r0, r7
	strd	r2, [sp, #56]
	bl	mjs_stack_size
	mov	r7, r0
	add	r0, r4, #40
	bl	vtop
	mov	r2, r0
	mov	r3, r1
	mov	r0, r4
	bl	mjs_get_int
	subs	r3, r7, r0
	str	r3, [sp, #24]
	ldr	r3, [sp, #12]
	ldr	r2, [sp, #24]
	ldrsb	r3, [r3, #16]
	cmp	r3, r2
	bne	.L118
	ldr	r3, [sp, #12]
	adds	r3, r3, #4
	str	r3, [sp, #36]
	movs	r7, #0
	add	r3, sp, #136
	add	r8, sp, #184
	add	r9, sp, #88
	str	r3, [sp, #20]
	str	r7, [sp, #16]
.L119:
	ldr	r3, [sp, #24]
	cmp	r7, r3
	blt	.L153
	ldrsb	r7, [sp, #81]
	cmp	r7, #0
	blt	.L154
	ldrsb	r8, [sp, #80]
	cmp	r8, #0
	blt	.L154
	ldrd	r3, fp, [sp, #64]
	ldrd	r10, r9, [sp, #72]
	ldr	r0, [r4, #196]
	add	r6, r4, #196
.L155:
	cmp	r0, #0
	bne	.L158
.L157:
	ldr	r5, [r6]
	cbnz	r5, .L159
	movs	r1, #48
	movs	r0, #1
	str	r3, [sp, #8]
	bl	calloc
	ldr	r3, [sp, #8]
	str	r4, [r0, #4]
	strd	r3, fp, [r0, #32]
	ldr	r3, [sp, #12]
	strd	r10, r9, [r0, #40]
	mov	r5, r0
	ldr	r1, [r3]
	adds	r0, r0, #8
	bl	mjs_ffi_sig_copy
	str	r5, [r6]
.L159:
	ldr	r3, [sp, #12]
	ldr	r3, [r3]
	ldr	r1, [r3, #12]
	add	r3, sp, #184
	add	r0, r3, r8, lsl #4
	bl	ffi_set_ptr
	add	r3, sp, #184
	mov	r1, r5
	add	r0, r3, r7, lsl #4
	bl	ffi_set_ptr
.L160:
	ldr	r0, [sp, #12]
	ldr	r1, [sp, #24]
	ldr	r0, [r0, #12]
	add	r3, sp, #184
	add	r2, sp, #48
	bl	ffi_call_mjs
	ldr	r3, [sp, #32]
	subs	r3, r3, #3
	cmp	r3, #5
	bhi	.L161
	tbh	[pc, r3, lsl #1]
.L163:
	.2byte	(.L168-.L163)/2
	.2byte	(.L167-.L163)/2
	.2byte	(.L166-.L163)/2
	.2byte	(.L165-.L163)/2
	.2byte	(.L164-.L163)/2
	.2byte	(.L162-.L163)/2
	.p2align 1
.L114:
	movs	r3, #2
	b	.L179
.L116:
	movs	r3, #1
	b	.L179
.L113:
	movs	r3, #0
	b	.L179
.L111:
	ldr	r2, .L194+4
	b	.L182
.L118:
	str	r3, [sp]
	ldr	r2, .L194+8
	ldr	r3, [sp, #24]
.L181:
	movs	r1, #3
	mov	r0, r4
	bl	mjs_prepend_errorf
.L117:
	movs	r3, #3
	str	r3, [sp, #16]
.L152:
	ldr	r2, .L194+12
	ldr	r1, [sp, #16]
	mov	r0, r4
	bl	mjs_prepend_errorf
	b	.L170
.L153:
	mov	r1, r7
	mov	r0, r4
	bl	mjs_arg
	ldr	r3, [sp, #36]
	ldrb	r2, [r3, #1]!	@ zero_extendqisi2
	str	r2, [sp, #28]
	mov	fp, r0
	mov	r5, r1
	str	r3, [sp, #36]
	cmp	r2, #11
	bhi	.L187
	tbh	[pc, r2, lsl #1]
.L122:
	.2byte	(.L132-.L122)/2
	.2byte	(.L131-.L122)/2
	.2byte	(.L130-.L122)/2
	.2byte	(.L129-.L122)/2
	.2byte	(.L128-.L122)/2
	.2byte	(.L127-.L122)/2
	.2byte	(.L126-.L122)/2
	.2byte	(.L125-.L122)/2
	.2byte	(.L124-.L122)/2
	.2byte	(.L123-.L122)/2
	.2byte	(.L187-.L122)/2
	.2byte	(.L121-.L122)/2
	.p2align 1
.L132:
	cbnz	r7, .L133
	ldr	r2, .L194+16
	b	.L182
.L133:
	ldr	r2, .L194+20
	mov	r3, r7
.L183:
	movs	r1, #3
	mov	r0, r4
	bl	mjs_prepend_errorf
	b	.L117
.L131:
	ldrsb	r3, [sp, #81]
	adds	r2, r3, #1
	beq	.L134
	ldr	r2, .L194+24
	str	r7, [sp]
	b	.L181
.L134:
	strd	r0, r1, [sp, #72]
	strb	r7, [sp, #81]
.L139:
	ldr	r3, [sp, #20]
	adds	r3, r3, #8
	adds	r7, r7, #1
	add	r8, r8, #16
	add	r9, r9, #8
	str	r3, [sp, #20]
	b	.L119
.L129:
	bl	mjs_is_number
	cbz	r0, .L136
	mov	r2, fp
	mov	r3, r5
	mov	r0, r4
	bl	mjs_get_int
.L180:
	mov	r10, r0
.L142:
	mov	r1, r10
	mov	r0, r8
	bl	ffi_set_word
	b	.L139
.L136:
	mov	r0, fp
	mov	r1, r5
	bl	mjs_is_boolean
	mov	r10, r0
	cbz	r0, .L138
.L189:
	mov	r2, fp
	mov	r3, r5
	mov	r0, r4
	bl	mjs_get_bool
	b	.L180
.L138:
	mov	r1, r5
	mov	r0, fp
	bl	mjs_typeof
	mov	r3, r7
	str	r0, [sp]
	ldr	r2, .L194+28
	movs	r1, #3
	mov	r0, r4
	bl	mjs_prepend_errorf
	ldr	r3, [sp, #28]
.L188:
	str	r3, [sp, #16]
	b	.L142
.L123:
	bl	mjs_is_string
	cbnz	r0, .L140
.L146:
	mov	r0, fp
	mov	r1, r5
	bl	mjs_typeof
	ldr	r2, .L194+32
	str	r0, [sp]
	mov	r3, r7
	b	.L181
.L140:
	ldr	r3, [sp, #20]
	mov	r1, r9
	adds	r2, r3, #4
	strd	fp, r5, [r9]
	mov	r0, r4
	bl	mjs_get_string
	ldr	r3, [sp, #20]
	str	r0, [r3]
	mov	r1, r3
.L184:
	mov	r0, r8
	bl	ffi_set_ptr
	b	.L139
.L128:
	bl	mjs_is_number
	cbz	r0, .L141
	mov	r2, fp
	mov	r3, r5
	mov	r0, r4
	bl	mjs_get_int
	subs	r10, r0, #0
	it	ne
	movne	r10, #1
	b	.L142
.L141:
	mov	r0, fp
	mov	r1, r5
	bl	mjs_is_boolean
	mov	r10, r0
	cmp	r0, #0
	bne	.L189
	mov	r1, r5
	mov	r0, fp
	bl	mjs_typeof
	mov	r3, r7
	str	r0, [sp]
	ldr	r2, .L194+36
	movs	r1, #3
	mov	r0, r4
	bl	mjs_prepend_errorf
	movs	r3, #3
	b	.L188
.L127:
	mov	r2, r0
	mov	r3, r1
	mov	r0, r4
	bl	mjs_get_double
	mov	r0, r8
	bl	ffi_set_double
	b	.L139
.L126:
	mov	r2, r0
	mov	r3, r1
	mov	r0, r4
	bl	mjs_get_double
	vmov	r0, r1, d0
	bl	__aeabi_d2f
	vmov	s0, r0
	mov	r0, r8
	bl	ffi_set_float
	b	.L139
.L125:
	bl	mjs_is_string
	mov	r10, r0
	cbz	r0, .L144
.L193:
	strd	fp, r5, [r9]
	add	r2, sp, #44
	mov	r1, r9
	mov	r0, r4
	bl	mjs_get_string
.L190:
	mov	r1, r0
	b	.L184
.L144:
	mov	r0, fp
	mov	r1, r5
	bl	mjs_is_null
	cmp	r0, #0
	beq	.L146
.L185:
	mov	r1, r10
	b	.L184
.L195:
	.align	2
.L194:
	.word	.LC16
	.word	.LC17
	.word	.LC18
	.word	.LC28
	.word	.LC19
	.word	.LC20
	.word	.LC21
	.word	.LC22
	.word	.LC23
	.word	.LC24
.L124:
	bl	mjs_is_string
	cmp	r0, #0
	bne	.L193
	mov	r0, fp
	mov	r1, r5
	bl	mjs_is_foreign
	mov	r10, r0
	cbz	r0, .L148
	mov	r2, fp
	mov	r3, r5
	mov	r0, r4
	bl	mjs_get_ptr
	b	.L190
.L148:
	mov	r0, fp
	mov	r1, r5
	bl	mjs_is_null
	cmp	r0, #0
	bne	.L185
	ldr	r2, .L196
	mov	r3, r7
	b	.L183
.L130:
	bl	mjs_is_function
	cbz	r0, .L150
.L151:
	strd	fp, r5, [sp, #64]
	strb	r7, [sp, #80]
	b	.L139
.L150:
	mov	r0, fp
	mov	r1, r5
	bl	mjs_is_foreign
	cmp	r0, #0
	bne	.L151
	lsrs	r3, r5, #16
	lsls	r3, r3, #16
	cmn	r3, #131072
	beq	.L151
	uxtb	r0, fp
	bl	mjs_stringify_type
	ldr	r2, .L196+4
	str	r0, [sp]
	mov	r3, r7
	b	.L181
.L121:
	ldr	r2, .L196+8
	b	.L182
.L158:
	ldrd	r1, r5, [r0, #32]
	cmp	fp, r5
	it	eq
	cmpeq	r3, r1
	bne	.L156
	ldrd	r1, r5, [r0, #40]
	cmp	r9, r5
	it	eq
	cmpeq	r10, r1
	beq	.L157
.L156:
	mov	r6, r0
	ldr	r0, [r0]
	b	.L155
.L154:
	ldrsh	r3, [sp, #80]
	adds	r3, r3, #1
	beq	.L160
.L187:
	bl	abort
.L164:
	ldr	r1, [sp, #56]
	cmp	r1, #0
	beq	.L171
	movs	r3, #1
	mov	r2, #-1
	mov	r0, r4
	bl	mjs_mk_string
.L186:
	mov	r6, r0
	str	r1, [sp, #8]
.L169:
	ldr	r3, [sp, #16]
	cmp	r3, #0
	bne	.L152
.L170:
	mov	r0, r4
	ldr	r3, [sp, #8]
	mov	r2, r6
	bl	mjs_return
	ldr	r0, [sp, #16]
	add	sp, sp, #284
	@ sp needed
	pop	{r4, r5, r6, r7, r8, r9, r10, fp, pc}
.L162:
	ldr	r1, [sp, #56]
	mov	r0, r4
	bl	mjs_mk_foreign
	b	.L186
.L168:
	ldr	r0, [sp, #56]
	bl	__aeabi_i2d
.L192:
	vmov	d0, r0, r1
	b	.L191
.L167:
	ldrd	r3, r2, [sp, #56]
	orrs	r3, r3, r2
	ite	ne
	movne	r1, #1
	moveq	r1, #0
	mov	r0, r4
	bl	mjs_mk_boolean
	b	.L186
.L166:
	vldr.64	d0, [sp, #56]
.L191:
	mov	r0, r4
	bl	mjs_mk_number
	b	.L186
.L165:
	ldr	r0, [sp, #56]	@ float
	bl	__aeabi_f2d
	b	.L192
.L161:
	bl	mjs_mk_undefined
	b	.L186
.L171:
	ldr	r3, .L196+12
	str	r3, [sp, #8]
	movs	r6, #0
	b	.L169
.L197:
	.align	2
.L196:
	.word	.LC25
	.word	.LC26
	.word	.LC27
	.word	-65536
	.size	mjs_ffi_call2, .-mjs_ffi_call2
	.section	.text.mjs_ffi_sig_free,"ax",%progbits
	.align	1
	.global	mjs_ffi_sig_free
	.syntax unified
	.thumb
	.thumb_func
	.type	mjs_ffi_sig_free, %function
mjs_ffi_sig_free:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	mov	r4, r0
	ldr	r0, [r0]
	cbz	r0, .L198
	bl	free
	movs	r3, #0
	str	r3, [r4]
.L198:
	pop	{r4, pc}
	.size	mjs_ffi_sig_free, .-mjs_ffi_sig_free
	.section	.text.mjs_ffi_sig_destructor,"ax",%progbits
	.align	1
	.global	mjs_ffi_sig_destructor
	.syntax unified
	.thumb
	.thumb_func
	.type	mjs_ffi_sig_destructor, %function
mjs_ffi_sig_destructor:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	mov	r0, r1
	b	mjs_ffi_sig_free
	.size	mjs_ffi_sig_destructor, .-mjs_ffi_sig_destructor
	.section	.rodata.mjs_ffi_cb_free.str1.1,"aMS",%progbits,1
.LC29:
	.ascii	"missing argument 'func'\000"
	.section	.text.mjs_ffi_cb_free,"ax",%progbits
	.align	1
	.global	mjs_ffi_cb_free
	.syntax unified
	.thumb
	.thumb_func
	.type	mjs_ffi_cb_free, %function
mjs_ffi_cb_free:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, r8, r9, r10, lr}
	vldr.64	d0, .L213
	mov	r4, r0
	bl	mjs_mk_number
	mov	r6, r0
	mov	r5, r1
	mov	r0, r4
	movs	r1, #0
	bl	mjs_arg
	mov	r7, r0
	mov	r8, r1
	mov	r0, r4
	movs	r1, #1
	bl	mjs_arg
	mov	r9, r0
	mov	r10, r1
	mov	r0, r7
	mov	r1, r8
	bl	mjs_is_function
	cbz	r0, .L205
	ldr	r1, [r4, #196]
	add	ip, r4, #196
.L206:
	cbz	r1, .L211
	ldrd	r2, r3, [r1, #32]
	cmp	r8, r3
	it	eq
	cmpeq	r7, r2
	bne	.L207
	ldrd	r2, r3, [r1, #40]
	cmp	r10, r3
	it	eq
	cmpeq	r9, r2
	bne	.L207
.L211:
	ldr	r7, [ip]
	cbnz	r7, .L208
.L212:
	mov	r2, r6
	mov	r3, r5
	mov	r0, r4
	pop	{r4, r5, r6, r7, r8, r9, r10, lr}
	b	mjs_return
.L207:
	mov	ip, r1
	ldr	r1, [r1]
	b	.L206
.L208:
	mov	r0, r7
	ldr	r3, [r0], #8
	str	r3, [ip]
	bl	mjs_ffi_sig_free
	mov	r0, r7
	bl	free
	vldr.64	d0, .L213+8
	mov	r0, r4
	bl	mjs_mk_number
	mov	r6, r0
	mov	r5, r1
	b	.L212
.L205:
	ldr	r2, .L213+16
	movs	r1, #3
	mov	r0, r4
	bl	mjs_prepend_errorf
	b	.L212
.L214:
	.align	3
.L213:
	.word	0
	.word	0
	.word	0
	.word	1072693248
	.word	.LC29
	.size	mjs_ffi_cb_free, .-mjs_ffi_cb_free
	.section	.text.mjs_ffi_sig_set_val_type,"ax",%progbits
	.align	1
	.global	mjs_ffi_sig_set_val_type
	.syntax unified
	.thumb
	.thumb_func
	.type	mjs_ffi_sig_set_val_type, %function
mjs_ffi_sig_set_val_type:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	cmp	r1, #6
	ittte	le
	addle	r0, r0, r1
	strble	r2, [r0, #4]
	movle	r0, #1
	movgt	r0, #0
	bx	lr
	.size	mjs_ffi_sig_set_val_type, .-mjs_ffi_sig_set_val_type
	.section	.rodata.mjs_ffi_sig_validate.str1.1,"aMS",%progbits,1
.LC30:
	.ascii	"invalid return value type\000"
.LC31:
	.ascii	"more than one userdata arg: #%d and #%d\000"
.LC32:
	.ascii	"callback can't take another callback\000"
.LC33:
	.ascii	"invalid ffi_ctype: %d\000"
.LC34:
	.ascii	"callback and userdata should be either both present"
	.ascii	" or both absent\000"
.LC35:
	.ascii	"no userdata arg\000"
	.section	.text.mjs_ffi_sig_validate,"ax",%progbits
	.align	1
	.global	mjs_ffi_sig_validate
	.syntax unified
	.thumb
	.thumb_func
	.type	mjs_ffi_sig_validate, %function
mjs_ffi_sig_validate:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	ldrb	r3, [r1, #17]	@ zero_extendqisi2
	bfc	r3, #1, #1
	push	{r0, r1, r2, r4, r5, r6, r7, lr}
	strb	r3, [r1, #17]
	cbz	r2, .L219
	cmp	r2, #1
	beq	.L220
.L221:
	movs	r5, #0
	adds	r7, r1, #4
	mov	r6, r5
	movs	r4, #1
.L232:
	ldrb	r3, [r7, #1]!	@ zero_extendqisi2
	cmp	r3, #9
	bhi	.L225
	tbb	[pc, r3]
.L227:
	.byte	(.L230-.L227)/2
	.byte	(.L229-.L227)/2
	.byte	(.L228-.L227)/2
	.byte	(.L226-.L227)/2
	.byte	(.L226-.L227)/2
	.byte	(.L226-.L227)/2
	.byte	(.L226-.L227)/2
	.byte	(.L226-.L227)/2
	.byte	(.L226-.L227)/2
	.byte	(.L226-.L227)/2
	.p2align 1
.L219:
	ldrb	r3, [r1, #4]	@ zero_extendqisi2
	cmp	r3, #0
	beq	.L221
	subs	r3, r3, #3
	cmp	r3, #5
	bls	.L221
.L224:
	ldr	r2, .L256
.L255:
	movs	r1, #3
	bl	mjs_prepend_errorf
.L231:
	movs	r0, #0
.L218:
	add	sp, sp, #12
	@ sp needed
	pop	{r4, r5, r6, r7, pc}
.L220:
	ldrb	r3, [r1, #4]	@ zero_extendqisi2
	cmp	r3, #0
	beq	.L221
	cmp	r3, #6
	bhi	.L223
	cmp	r3, #2
	bls	.L224
	b	.L221
.L223:
	cmp	r3, #8
	beq	.L221
	b	.L224
.L229:
	cbz	r5, .L238
	subs	r4, r4, #1
	ldr	r2, .L256+4
	str	r4, [sp]
	subs	r3, r5, #1
	movs	r1, #3
	bl	mjs_prepend_errorf
	b	.L231
.L228:
	cmp	r2, #1
	bne	.L239
	ldr	r2, .L256+8
	b	.L255
.L225:
	ldr	r2, .L256+12
	movs	r1, #5
	bl	mjs_prepend_errorf
	b	.L231
.L238:
	mov	r5, r4
.L226:
	ldrb	r3, [r1, #16]	@ zero_extendqisi2
	adds	r4, r4, #1
	adds	r3, r3, #1
	cmp	r4, #7
	strb	r3, [r1, #16]
	bne	.L232
.L230:
	cbz	r2, .L233
	cmp	r2, #1
	beq	.L234
.L235:
	ldrb	r3, [r1, #17]	@ zero_extendqisi2
	orr	r3, r3, #2
	strb	r3, [r1, #17]
	movs	r0, #1
	b	.L218
.L239:
	mov	r6, r4
	b	.L226
.L233:
	cbz	r6, .L236
	cmp	r5, #0
	bne	.L235
.L237:
	ldr	r2, .L256+16
	b	.L255
.L236:
	cmp	r5, #0
	beq	.L235
	b	.L237
.L234:
	cmp	r5, #0
	bne	.L235
	ldr	r2, .L256+20
	b	.L255
.L257:
	.align	2
.L256:
	.word	.LC30
	.word	.LC31
	.word	.LC32
	.word	.LC33
	.word	.LC34
	.word	.LC35
	.size	mjs_ffi_sig_validate, .-mjs_ffi_sig_validate
	.section	.text.mjs_ffi_is_regular_word,"ax",%progbits
	.align	1
	.global	mjs_ffi_is_regular_word
	.syntax unified
	.thumb
	.thumb_func
	.type	mjs_ffi_is_regular_word, %function
mjs_ffi_is_regular_word:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	subs	r0, r0, #3
	cmp	r0, #1
	ite	hi
	movhi	r0, #0
	movls	r0, #1
	bx	lr
	.size	mjs_ffi_is_regular_word, .-mjs_ffi_is_regular_word
	.section	.text.mjs_ffi_is_regular_word_or_void,"ax",%progbits
	.align	1
	.global	mjs_ffi_is_regular_word_or_void
	.syntax unified
	.thumb
	.thumb_func
	.type	mjs_ffi_is_regular_word_or_void, %function
mjs_ffi_is_regular_word_or_void:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	cbz	r0, .L261
	subs	r0, r0, #3
	cmp	r0, #1
	ite	hi
	movhi	r0, #0
	movls	r0, #1
	bx	lr
.L261:
	movs	r0, #1
	bx	lr
	.size	mjs_ffi_is_regular_word_or_void, .-mjs_ffi_is_regular_word_or_void
	.section	.rodata.mjs_parse_ffi_signature.str1.1,"aMS",%progbits,1
.LC36:
	.ascii	"1\000"
.LC37:
	.ascii	"2\000"
.LC38:
	.ascii	"3\000"
.LC39:
	.ascii	"resolver is not set, call mjs_set_ffi_resolver\000"
.LC40:
	.ascii	"%.*s\000"
.LC41:
	.ascii	"dlsym('%s') failed\000"
.LC42:
	.ascii	"only one callback is allowed\000"
.LC43:
	.ascii	"too many callback args\000"
.LC44:
	.ascii	"the callback signature is valid, but there's no exi"
	.ascii	"sting callback implementation for it\000"
.LC45:
	.ascii	"bad ffi signature: \"%.*s\"\000"
	.section	.text.mjs_parse_ffi_signature,"ax",%progbits
	.align	1
	.global	mjs_parse_ffi_signature
	.syntax unified
	.thumb
	.thumb_func
	.type	mjs_parse_ffi_signature, %function
mjs_parse_ffi_signature:
	@ args = 4, pretend = 0, frame = 120
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, r8, r9, r10, fp, lr}
	mov	r4, r3
	sub	sp, sp, #132
	mov	r3, r2
	adds	r3, r3, #1
	mov	r5, r0
	mov	r7, r1
	str	r2, [sp, #8]
	bne	.L263
	mov	r0, r1
	bl	strlen
	str	r0, [sp, #8]
.L263:
	ldr	r3, [sp, #8]
	mov	r0, r4
	adds	r1, r7, r3
	str	r1, [sp, #12]
	bl	mjs_ffi_sig_init
	ldr	r0, .L370
	ldr	r1, [sp, #12]
	mov	fp, r7
.L265:
	cmp	fp, r1
	mov	r10, fp
	bcs	.L267
	mov	r3, fp
	ldrb	r2, [r3], #1	@ zero_extendqisi2
	ldrb	r2, [r0, r2]	@ zero_extendqisi2
	lsls	r2, r2, #28
	bmi	.L321
.L267:
	cmp	r1, fp
	mov	r9, fp
	bhi	.L268
.L319:
	ldr	r2, .L370+4
.L369:
	movs	r1, #3
	mov	r0, r5
	bl	mjs_prepend_errorf
	b	.L269
.L321:
	mov	fp, r3
	b	.L265
.L268:
	ldrb	r3, [r9]	@ zero_extendqisi2
	cmp	r3, #40
	add	fp, fp, #1
	bne	.L267
	sub	r3, r9, r7
	cmp	r3, #1
	ble	.L319
	mov	r0, fp
	mov	r8, fp
	bl	find_closing_paren
	cbnz	r0, .L270
	ldr	r2, .L370+8
	b	.L369
.L270:
	adds	r3, r0, #1
	mov	r2, r3
.L271:
	cmp	r1, r2
	mov	ip, r2
	bhi	.L273
	ldr	r1, .L370
	add	r3, r9, #-1
	b	.L276
.L273:
	ldrb	r6, [ip]	@ zero_extendqisi2
	cmp	r6, #40
	add	r2, r2, #1
	bne	.L271
	add	r8, ip, #1
	sub	r2, r9, r10
	sub	r6, ip, r0
	mov	r0, r8
	str	r3, [sp, #16]
	str	r2, [sp, #12]
	bl	find_closing_paren
	ldrd	r2, r3, [sp, #12]
	cbnz	r0, .L366
	ldr	r2, .L370+12
	b	.L369
.L323:
	mov	r3, r2
.L276:
	cmp	r3, r10
	mov	r2, r3
	bls	.L275
	ldrb	r6, [r2], #-1	@ zero_extendqisi2
	ldrb	r6, [r1, r6]	@ zero_extendqisi2
	lsls	r6, r6, #28
	bmi	.L323
	mov	r2, r3
.L275:
	ldr	ip, .L370
.L364:
	cmp	r10, r2
	bcs	.L277
	mov	r1, r2
	ldrb	r6, [r1], #-1	@ zero_extendqisi2
	ldrb	lr, [ip, r6]	@ zero_extendqisi2
	tst	lr, #7
	bne	.L325
	cmp	r6, #95
	beq	.L325
.L277:
	subs	r6, r3, r2
	sub	r1, r0, fp
	adds	r3, r2, #1
	sub	r2, r3, r10
	str	r1, [sp, #12]
.L279:
	add	r2, r2, r10
	mov	r1, r10
	mov	r0, r5
	str	r3, [sp, #16]
	bl	parse_cval_type
	cmp	r0, #11
	ldr	r3, [sp, #16]
	bne	.L280
	ldrb	r9, [r5, #184]	@ zero_extendqisi2
	cmp	r9, #0
	bne	.L281
.L316:
	mov	r9, #0
.L365:
	mov	r0, r9
	add	sp, sp, #132
	@ sp needed
	pop	{r4, r5, r6, r7, r8, r9, r10, fp, pc}
.L325:
	mov	r2, r1
	b	.L364
.L366:
	sub	r1, r0, r8
	str	r1, [sp, #12]
	ldrb	r1, [r4, #17]	@ zero_extendqisi2
	orr	r1, r1, #1
	strb	r1, [r4, #17]
	b	.L279
.L280:
	ldrb	r2, [r4, #17]	@ zero_extendqisi2
	strb	r0, [r4, #4]
	lsls	r1, r2, #31
	bmi	.L283
	ldr	r2, [r5, #188]
	cbnz	r2, .L284
	ldr	r2, .L370+16
	b	.L369
.L284:
	ldr	r2, .L370+20
	str	r3, [sp]
	movs	r1, #100
	mov	r3, r6
	add	r0, sp, #28
	bl	snprintf
	ldr	r3, [r5, #188]
	ldr	r0, [r5, #192]
	add	r1, sp, #28
	blx	r3
	str	r0, [r4, #12]
	cbnz	r0, .L287
	ldr	r2, .L370+24
	add	r3, sp, #28
	movs	r1, #3
	mov	r0, r5
	bl	mjs_prepend_errorf
.L269:
	mov	r9, #3
	b	.L281
.L283:
	movs	r1, #41
	mov	r0, r9
	bl	strchr
	cmp	r0, #0
	beq	.L269
.L287:
	add	r10, r4, #4
	add	r3, r4, #10
	str	r3, [sp, #20]
	mov	fp, r10
	mov	r6, r8
	mov	r9, r8
	b	.L302
.L292:
	cmp	r3, #40
	beq	.L288
	cmp	r3, #41
	beq	.L291
	mov	r6, r2
	ldrb	r3, [r2], #1	@ zero_extendqisi2
	cmp	r3, #0
	bne	.L292
	b	.L290
.L288:
	adds	r1, r1, #1
	movs	r0, #1
.L303:
	mov	r6, r2
	ldrb	r3, [r2], #1	@ zero_extendqisi2
	cbz	r3, .L290
	cmp	r1, #0
	bgt	.L292
.L289:
	cmp	r3, #44
	beq	.L290
	cmp	r3, #41
	beq	.L290
	cmp	r3, #40
	beq	.L288
	mov	r6, r2
	ldrb	r3, [r2], #1	@ zero_extendqisi2
	cmp	r3, #0
	bne	.L289
.L290:
	cmp	r9, r6
	beq	.L295
	cbz	r0, .L296
	ldr	r3, [r4]
	str	r3, [sp, #16]
	cbz	r3, .L297
	ldr	r2, .L370+28
	b	.L369
.L291:
	subs	r1, r1, #1
	b	.L303
.L297:
	movs	r1, #1
	movs	r0, #20
	bl	calloc
	movs	r2, #1
	str	r0, [r4]
	mov	r3, r0
	str	r2, [sp]
	mov	r1, r9
	sub	r2, r6, r9
	mov	r0, r5
	bl	mjs_parse_ffi_signature
	mov	r9, r0
	cbz	r0, .L326
	ldr	r0, [r4]
	bl	mjs_ffi_sig_free
	ldr	r0, [r4]
	bl	free
	ldr	r3, [sp, #16]
	str	r3, [r4]
.L281:
	ldr	r3, [sp, #8]
	ldr	r2, .L370+32
	str	r7, [sp]
	mov	r1, r9
	mov	r0, r5
	bl	mjs_prepend_errorf
	ldrb	r3, [r4, #17]	@ zero_extendqisi2
	bfc	r3, #1, #1
	strb	r3, [r4, #17]
	b	.L365
.L296:
	mov	r2, r6
	mov	r1, r9
	mov	r0, r5
	bl	parse_cval_type
	cmp	r0, #11
	beq	.L269
.L298:
	ldr	r3, [sp, #20]
	cmp	fp, r3
	bne	.L300
	ldr	r2, .L370+36
	b	.L369
.L326:
	movs	r0, #2
	b	.L298
.L300:
	strb	r0, [fp, #1]!
	ldrb	r3, [r6]	@ zero_extendqisi2
	cmp	r3, #44
	bne	.L295
	adds	r3, r6, #1
.L301:
	mov	r9, r3
	adds	r3, r3, #1
	ldrb	r2, [r9]	@ zero_extendqisi2
	cmp	r2, #32
	beq	.L301
.L302:
	ldr	r3, [sp, #12]
	sub	r6, r6, r8
	cmp	r6, r3
	bge	.L295
	movs	r0, #0
	mov	r2, r9
	mov	r1, r0
	b	.L303
.L371:
	.align	2
.L370:
	.word	_ctype_+1
	.word	.LC36
	.word	.LC37
	.word	.LC38
	.word	.LC39
	.word	.LC40
	.word	.LC41
	.word	.LC42
	.word	.LC45
	.word	.LC43
.L295:
	ldrb	r2, [sp, #168]	@ zero_extendqisi2
	mov	r1, r4
	mov	r0, r5
	bl	mjs_ffi_sig_validate
	ldrb	r3, [r4, #17]	@ zero_extendqisi2
	lsls	r2, r3, #30
	bpl	.L269
	lsls	r3, r3, #31
	bpl	.L316
	movs	r3, #0
	mov	r1, r3
	mov	r6, r3
	movs	r2, #1
.L308:
	ldrb	r0, [r10, #1]!	@ zero_extendqisi2
	cmp	r0, #5
	beq	.L305
	cmp	r0, #6
	beq	.L306
	cmp	r0, #1
	it	eq
	moveq	r3, r2
.L307:
	adds	r2, r2, #1
	cmp	r2, #7
	bne	.L308
	cbnz	r1, .L309
	ldrsb	r2, [r4, #16]
	cmp	r2, #6
	bgt	.L309
	ldrb	r0, [r4, #4]	@ zero_extendqisi2
	bl	mjs_ffi_is_regular_word_or_void
	cbz	r0, .L309
	cbz	r6, .L310
	cmp	r6, #1
	beq	.L311
.L309:
	movs	r3, #0
	str	r3, [r4, #12]
	b	.L314
.L305:
	adds	r6, r6, #1
	b	.L307
.L306:
	adds	r1, r1, #1
	b	.L307
.L310:
	subs	r3, r3, #1
	cmp	r3, #5
	bhi	.L313
	ldr	r2, .L372
	ldr	r3, [r2, r3, lsl #2]
	str	r3, [r4, #12]
	cmp	r3, #0
	bne	.L316
.L314:
	ldr	r2, .L372+4
	b	.L369
.L313:
	bl	abort
.L311:
	cmp	r3, #1
	beq	.L315
	cmp	r3, #2
	bne	.L309
	ldr	r3, .L372+8
.L368:
	str	r3, [r4, #12]
	b	.L316
.L315:
	ldr	r3, .L372+12
	b	.L368
.L373:
	.align	2
.L372:
	.word	CSWTCH.62
	.word	.LC44
	.word	ffi_cb_impl_wdp
	.word	ffi_cb_impl_wpd
	.size	mjs_parse_ffi_signature, .-mjs_parse_ffi_signature
	.section	.text.mjs_ffi_call,"ax",%progbits
	.align	1
	.global	mjs_ffi_call
	.syntax unified
	.thumb
	.thumb_func
	.type	mjs_ffi_call, %function
mjs_ffi_call:
	@ args = 0, pretend = 0, frame = 16
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, lr}
	movs	r1, #0
	sub	sp, sp, #24
	mov	r4, r0
	bl	mjs_arg
	strd	r0, [sp, #16]
	mov	r0, r4
	bl	mjs_mk_ffi_sig
	bl	get_ptr
	add	r2, sp, #12
	mov	r6, r0
	add	r1, sp, #16
	mov	r0, r4
	bl	mjs_get_string
	movs	r3, #0
	mov	r1, r0
	str	r3, [sp]
	ldr	r2, [sp, #12]
	mov	r3, r6
	mov	r0, r4
	bl	mjs_parse_ffi_signature
	mov	r5, r0
	cbnz	r0, .L376
	mov	r0, r6
	bl	mjs_ffi_sig_to_value
	mov	r2, r0
	mov	r3, r1
.L375:
	mov	r0, r4
	bl	mjs_return
	mov	r0, r5
	add	sp, sp, #24
	@ sp needed
	pop	{r4, r5, r6, pc}
.L376:
	ldr	r3, .L377
	movs	r2, #0
	b	.L375
.L378:
	.align	2
.L377:
	.word	-851968
	.size	mjs_ffi_call, .-mjs_ffi_call
	.section	.text.dlsym,"ax",%progbits
	.align	1
	.global	dlsym
	.syntax unified
	.thumb
	.thumb_func
	.type	dlsym, %function
dlsym:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	movs	r0, #0
	bx	lr
	.size	dlsym, .-dlsym
	.section	.rodata.CSWTCH.62,"a"
	.align	2
	.type	CSWTCH.62, %object
	.size	CSWTCH.62, 24
CSWTCH.62:
	.word	ffi_cb_impl_wpwwwww
	.word	ffi_cb_impl_wwpwwww
	.word	ffi_cb_impl_wwwpwww
	.word	ffi_cb_impl_wwwwpww
	.word	ffi_cb_impl_wwwwwpw
	.word	ffi_cb_impl_wwwwwwp
