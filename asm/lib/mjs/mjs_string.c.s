@ Main firmware build of lib/mjs/mjs_string.c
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
	.file	"mjs_string.c"
	.text
	.section	.text.hex,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	hex, %function
hex:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	mov	r3, r0
	subs	r0, r0, #48
	cmp	r0, #9
	bls	.L1
	sub	r2, r3, #97
	cmp	r2, #5
	bhi	.L4
	sub	r0, r3, #87
	bx	lr
.L4:
	sub	r2, r3, #65
	cmp	r2, #5
	bhi	.L5
	sub	r0, r3, #55
	bx	lr
.L5:
	movs	r0, #0
.L1:
	bx	lr
	.size	hex, .-hex
	.section	.text.mjs_is_string,"ax",%progbits
	.align	1
	.global	mjs_is_string
	.syntax unified
	.thumb
	.thumb_func
	.type	mjs_is_string, %function
mjs_is_string:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	lsrs	r3, r1, #17
	lsls	r3, r3, #17
	cmn	r3, #655360
	beq	.L9
	cmn	r3, #524288
	beq	.L9
	lsrs	r0, r1, #16
	lsls	r0, r0, #16
	cmn	r0, #327680
	ite	ne
	movne	r0, #0
	moveq	r0, #1
	bx	lr
.L9:
	movs	r0, #1
	bx	lr
	.size	mjs_is_string, .-mjs_is_string
	.section	.text.mjs_get_string,"ax",%progbits
	.align	1
	.global	mjs_get_string
	.syntax unified
	.thumb
	.thumb_func
	.type	mjs_get_string, %function
mjs_get_string:
	@ args = 0, pretend = 0, frame = 16
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r2, r3, r4, r5, r6, r7, r8, lr}
	ldrd	r8, r5, [r1]
	mov	r7, r0
	mov	r4, r1
	mov	r6, r2
	mov	r0, r8
	lsrs	r2, r5, #16
	mov	r1, r5
	lsls	r2, r2, #16
	bl	mjs_is_string
	cbz	r0, .L11
	cmn	r2, #655360
	bne	.L12
	ldrb	r5, [r4], #1	@ zero_extendqisi2
.L13:
	cbz	r6, .L18
	str	r5, [r6]
.L18:
	mov	r0, r4
	add	sp, sp, #16
	@ sp needed
	pop	{r4, r5, r6, r7, r8, pc}
.L12:
	cmn	r2, #589824
	beq	.L19
	cmn	r2, #524288
	bne	.L14
	mov	r0, r8
	bl	gc_string_mjs_val_to_offset
	ldr	r1, [r7, #92]
	ldr	r4, [r7, #88]
	movs	r2, #0
	movs	r3, #0
	cmp	r1, r0
	strd	r2, [sp, #8]
	bls	.L11
	add	r4, r4, r0
	subs	r1, r1, r0
	add	r3, sp, #4
	add	r2, sp, #8
	mov	r0, r4
	bl	cs_varint_decode
	cbz	r0, .L11
	ldrd	r3, r5, [sp, #4]
	add	r4, r4, r3
	b	.L13
.L11:
	movs	r5, #0
	mov	r4, r5
	b	.L13
.L14:
	cmn	r2, #458752
	bne	.L11
	uxth	r5, r5
	cbz	r5, .L16
	mov	r4, r8
	b	.L13
.L16:
	mov	r0, r8
	bl	gc_string_mjs_val_to_offset
	ldr	r1, [r7, #104]
	ldr	r4, [r7, #100]
	movs	r2, #0
	movs	r3, #0
	cmp	r1, r0
	strd	r2, [sp, #8]
	bls	.L11
	add	r4, r4, r0
	subs	r1, r1, r0
	add	r3, sp, #4
	add	r2, sp, #8
	mov	r0, r4
	bl	cs_varint_decode
	cmp	r0, #0
	beq	.L11
	ldrd	r3, r5, [sp, #4]
	ldr	r4, [r4, r3]	@ unaligned
	b	.L13
.L19:
	movs	r5, #5
	b	.L13
	.size	mjs_get_string, .-mjs_get_string
	.section	.text.mjs_get_cstring,"ax",%progbits
	.align	1
	.global	mjs_get_cstring
	.syntax unified
	.thumb
	.thumb_func
	.type	mjs_get_cstring, %function
mjs_get_cstring:
	@ args = 0, pretend = 0, frame = 8
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r2, r4, r5, lr}
	add	r2, sp, #4
	bl	mjs_get_string
	mov	r4, r0
	cbz	r0, .L32
	ldr	r5, [sp, #4]
	ldrb	r3, [r0, r5]	@ zero_extendqisi2
	cbnz	r3, .L34
	bl	strlen
	cmp	r5, r0
	it	ne
	movne	r4, #0
.L32:
	mov	r0, r4
	add	sp, sp, #12
	@ sp needed
	pop	{r4, r5, pc}
.L34:
	movs	r4, #0
	b	.L32
	.size	mjs_get_cstring, .-mjs_get_cstring
	.section	.text.mjs_strcmp,"ax",%progbits
	.align	1
	.global	mjs_strcmp
	.syntax unified
	.thumb
	.thumb_func
	.type	mjs_strcmp, %function
mjs_strcmp:
	@ args = 0, pretend = 0, frame = 8
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r2, r4, r5, r6, r7, lr}
	mov	r4, r3
	adds	r3, r4, #1
	mov	r6, r0
	mov	r7, r1
	mov	r5, r2
	bne	.L39
	mov	r0, r2
	bl	strlen
	mov	r4, r0
.L39:
	add	r2, sp, #4
	mov	r1, r7
	mov	r0, r6
	bl	mjs_get_string
	ldr	r3, [sp, #4]
	cmp	r3, r4
	bne	.L43
	mov	r2, r4
	mov	r1, r5
	add	sp, sp, #12
	@ sp needed
	pop	{r4, r5, r6, r7, lr}
	b	strncmp
.L43:
	subs	r0, r3, r4
	add	sp, sp, #12
	@ sp needed
	pop	{r4, r5, r6, r7, pc}
	.size	mjs_strcmp, .-mjs_strcmp
	.section	.text.cstr_to_ulong,"ax",%progbits
	.align	1
	.global	cstr_to_ulong
	.syntax unified
	.thumb
	.thumb_func
	.type	cstr_to_ulong, %function
cstr_to_ulong:
	@ args = 0, pretend = 0, frame = 8
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r4, r5, r6, lr}
	mov	r4, r1
	mov	r6, r2
	add	r1, sp, #4
	movs	r2, #10
	mov	r5, r0
	bl	strtoul
	ldr	r3, [sp, #4]
	add	r5, r5, r4
	cmp	r3, r5
	bne	.L46
	subs	r4, r4, #0
	it	ne
	movne	r4, #1
.L45:
	str	r4, [r6]
	add	sp, sp, #8
	@ sp needed
	pop	{r4, r5, r6, pc}
.L46:
	movs	r4, #0
	b	.L45
	.size	cstr_to_ulong, .-cstr_to_ulong
	.section	.text.str_to_ulong,"ax",%progbits
	.align	1
	.global	str_to_ulong
	.syntax unified
	.thumb
	.thumb_func
	.type	str_to_ulong, %function
str_to_ulong:
	@ args = 8, pretend = 0, frame = 16
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r2, r3, r4, lr}
	movs	r4, #0
	strd	r2, [sp]
	mov	r1, sp
	add	r2, sp, #12
	str	r4, [sp, #12]
	bl	mjs_get_string
	ldr	r2, [sp, #24]
	ldr	r1, [sp, #12]
	bl	cstr_to_ulong
	ldr	r3, [sp, #28]
	str	r0, [r3]
	mov	r0, r4
	add	sp, sp, #16
	@ sp needed
	pop	{r4, pc}
	.size	str_to_ulong, .-str_to_ulong
	.section	.text.s_cmp,"ax",%progbits
	.align	1
	.global	s_cmp
	.syntax unified
	.thumb
	.thumb_func
	.type	s_cmp, %function
s_cmp:
	@ args = 8, pretend = 0, frame = 16
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, lr}
	sub	sp, sp, #20
	strd	r2, [sp]
	mov	r1, sp
	add	r2, sp, #8
	mov	r5, r0
	bl	mjs_get_string
	add	r2, sp, #12
	add	r1, sp, #32
	mov	r4, r0
	mov	r0, r5
	bl	mjs_get_string
	ldrd	r2, r3, [sp, #8]
	cmp	r2, r3
	mov	r1, r0
	bne	.L49
	mov	r0, r4
	bl	memcmp
.L48:
	add	sp, sp, #20
	@ sp needed
	pop	{r4, r5, pc}
.L49:
	ite	hi
	movhi	r0, #1
	movls	r0, #-1
	b	.L48
	.size	s_cmp, .-s_cmp
	.section	.rodata.mjs_string_index_of.str1.1,"aMS",%progbits,1
.LC0:
	.ascii	"this\000"
.LC1:
	.ascii	"searchValue\000"
.LC2:
	.ascii	"fromIndex\000"
	.global	__aeabi_i2d
	.section	.text.mjs_string_index_of,"ax",%progbits
	.align	1
	.global	mjs_string_index_of
	.syntax unified
	.thumb
	.thumb_func
	.type	mjs_string_index_of, %function
mjs_string_index_of:
	@ args = 0, pretend = 0, frame = 40
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, r8, r9, lr}
	vldr.64	d0, .L68
	sub	sp, sp, #52
	mov	r5, r0
	bl	mjs_mk_number
	ldr	r3, .L68+8
	movs	r2, #0
	movs	r4, #0
	strd	r2, [sp, #16]
	strd	r2, [sp, #24]
	mov	r7, r0
	mov	r6, r1
	ldr	r2, .L68+12
	str	r4, [sp]
	movs	r3, #4
	mov	r1, #-1
	mov	r0, r5
	strd	r4, r4, [sp, #8]
	bl	mjs_check_arg
	cmp	r0, #0
	beq	.L55
	add	r2, sp, #8
	add	r1, r5, #152
	mov	r0, r5
	bl	mjs_get_string
	add	r9, sp, #16
	mov	r8, r0
	ldr	r2, .L68+16
	str	r9, [sp]
	movs	r3, #4
	mov	r1, r4
	mov	r0, r5
	bl	mjs_check_arg
	cmp	r0, #0
	beq	.L55
	mov	r1, r9
	add	r2, sp, #12
	mov	r0, r5
	bl	mjs_get_string
	mov	r9, r0
	mov	r0, r5
	bl	mjs_nargs
	cmp	r0, #1
	ble	.L56
	add	r3, sp, #24
	str	r3, [sp]
	ldr	r2, .L68+20
	movs	r3, #3
	movs	r1, #1
	mov	r0, r5
	bl	mjs_check_arg
	cbz	r0, .L55
	ldrd	r2, [sp, #24]
	mov	r0, r5
	bl	mjs_get_int
	ldr	r3, [sp, #8]
	bic	r4, r0, r0, asr #31
	cmp	r4, r3
	it	cs
	movcs	r4, r3
.L56:
	add	r3, r8, r4
	str	r3, [sp, #32]
	ldr	r3, [sp, #8]
	subs	r3, r3, r4
	strd	r3, r9, [sp, #36]
	ldr	r3, [sp, #12]
	str	r3, [sp, #44]
	add	r3, sp, #48
	ldmdb	r3, {r2, r3}
	ldrd	r0, r1, [sp, #32]
	bl	mg_strstr
	cbz	r0, .L55
	sub	r0, r0, r8
	bl	__aeabi_i2d
	vmov	d0, r0, r1
	mov	r0, r5
	bl	mjs_mk_number
	mov	r7, r0
	mov	r6, r1
.L55:
	mov	r2, r7
	mov	r3, r6
	mov	r0, r5
	bl	mjs_return
	add	sp, sp, #52
	@ sp needed
	pop	{r4, r5, r6, r7, r8, r9, pc}
.L69:
	.align	3
.L68:
	.word	0
	.word	-1074790400
	.word	-851968
	.word	.LC0
	.word	.LC1
	.word	.LC2
	.size	mjs_string_index_of, .-mjs_string_index_of
	.section	.rodata.mjs_string_char_code_at.str1.1,"aMS",%progbits,1
.LC3:
	.ascii	"index\000"
	.global	__aeabi_ui2d
	.section	.text.mjs_string_char_code_at,"ax",%progbits
	.align	1
	.global	mjs_string_char_code_at
	.syntax unified
	.thumb
	.thumb_func
	.type	mjs_string_char_code_at, %function
mjs_string_char_code_at:
	@ args = 0, pretend = 0, frame = 16
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, lr}
	ldr	r3, .L77
	sub	sp, sp, #24
	movs	r2, #0
	movs	r6, #0
	strd	r2, [sp, #16]
	str	r6, [sp]
	ldr	r2, .L77+4
	movs	r3, #4
	mov	r1, #-1
	mov	r4, r0
	bl	mjs_check_arg
	cbnz	r0, .L71
.L73:
	ldr	r3, .L77
	movs	r2, #0
.L72:
	mov	r0, r4
	bl	mjs_return
	add	sp, sp, #24
	@ sp needed
	pop	{r4, r5, r6, pc}
.L71:
	add	r2, sp, #12
	add	r1, r4, #152
	mov	r0, r4
	bl	mjs_get_string
	add	r3, sp, #16
	mov	r5, r0
	str	r3, [sp]
	ldr	r2, .L77+8
	movs	r3, #3
	mov	r1, r6
	mov	r0, r4
	bl	mjs_check_arg
	cmp	r0, #0
	beq	.L73
	ldrd	r2, [sp, #16]
	mov	r0, r4
	bl	mjs_get_int
	ldr	r6, [sp, #12]
	mov	r1, r6
	bl	mjs_normalize_idx
	subs	r3, r0, #0
	blt	.L73
	cmp	r6, r3
	ble	.L73
	ldrb	r0, [r5, r3]	@ zero_extendqisi2
	bl	__aeabi_ui2d
	vmov	d0, r0, r1
	mov	r0, r4
	bl	mjs_mk_number
	mov	r2, r0
	mov	r3, r1
	b	.L72
.L78:
	.align	2
.L77:
	.word	-851968
	.word	.LC0
	.word	.LC3
	.size	mjs_string_char_code_at, .-mjs_string_char_code_at
	.section	.text.unescape,"ax",%progbits
	.align	1
	.global	unescape
	.syntax unified
	.thumb
	.thumb_func
	.type	unescape, %function
unescape:
	@ args = 0, pretend = 0, frame = 16
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, r8, r9, r10, fp, lr}
	add	r1, r1, r0
	sub	sp, sp, #20
	mov	r4, r0
	mov	r8, r2
	movs	r6, #0
.L80:
	cmp	r1, r4
	bhi	.L98
	mov	r0, r6
	add	sp, sp, #20
	@ sp needed
	pop	{r4, r5, r6, r7, r8, r9, r10, fp, pc}
.L98:
	mov	r7, r4
	ldrb	r5, [r7], #1	@ zero_extendqisi2
	cmp	r5, #92
	bne	.L81
	cmp	r7, r1
	bcs	.L81
	ldrb	r5, [r4, #1]	@ zero_extendqisi2
	cmp	r5, #34
	add	r7, r4, #2
	beq	.L81
	cmp	r5, #39
	beq	.L81
	cmp	r5, #10
	beq	.L81
	cmp	r5, #0
	beq	.L102
	sub	r3, r5, #92
	uxtb	r2, r3
	cmp	r2, #28
	bhi	.L83
	cmp	r3, #28
	bhi	.L83
	tbb	[pc, r3]
.L85:
	.byte	(.L103-.L85)/2
	.byte	(.L83-.L85)/2
	.byte	(.L83-.L85)/2
	.byte	(.L83-.L85)/2
	.byte	(.L83-.L85)/2
	.byte	(.L83-.L85)/2
	.byte	(.L93-.L85)/2
	.byte	(.L92-.L85)/2
	.byte	(.L83-.L85)/2
	.byte	(.L83-.L85)/2
	.byte	(.L91-.L85)/2
	.byte	(.L83-.L85)/2
	.byte	(.L83-.L85)/2
	.byte	(.L83-.L85)/2
	.byte	(.L83-.L85)/2
	.byte	(.L83-.L85)/2
	.byte	(.L83-.L85)/2
	.byte	(.L83-.L85)/2
	.byte	(.L90-.L85)/2
	.byte	(.L83-.L85)/2
	.byte	(.L83-.L85)/2
	.byte	(.L83-.L85)/2
	.byte	(.L89-.L85)/2
	.byte	(.L83-.L85)/2
	.byte	(.L88-.L85)/2
	.byte	(.L87-.L85)/2
	.byte	(.L86-.L85)/2
	.byte	(.L83-.L85)/2
	.byte	(.L84-.L85)/2
	.p2align 1
.L89:
	movs	r3, #13
.L82:
	uxth	r5, r3
.L81:
	cmp	r8, #0
	bne	.L96
	b	.L111
.L92:
	adds	r7, r4, #3
	movs	r3, #3
	b	.L82
.L87:
	ldrb	r0, [r4, #2]	@ zero_extendqisi2
	ldr	ip, .L113
	ldrb	r3, [ip, r0]	@ zero_extendqisi2
	ands	r3, r3, #68
	beq	.L82
	ldrb	r10, [r4, #3]	@ zero_extendqisi2
	ldrb	r3, [ip, r10]	@ zero_extendqisi2
	ands	r3, r3, #68
	beq	.L82
	ldrb	fp, [r4, #4]	@ zero_extendqisi2
	ldrb	r3, [ip, fp]	@ zero_extendqisi2
	ands	r3, r3, #68
	beq	.L82
	ldrb	r2, [r4, #5]	@ zero_extendqisi2
	ldrb	r3, [ip, r2]	@ zero_extendqisi2
	ands	r3, r3, #68
	beq	.L82
	str	r2, [sp, #4]
	bl	hex
	str	r0, [sp]
	mov	r0, r10
	bl	hex
	ldr	r3, [sp]
	lsl	r10, r0, #8
	mov	r0, fp
	orr	r10, r10, r3, lsl #12
	bl	hex
	ldr	r2, [sp, #4]
	mov	fp, r0
	mov	r0, r2
	bl	hex
	orr	r3, r10, r0
	add	r9, r4, #6
	orr	r3, r3, fp, lsl #4
.L94:
	adds	r2, r3, #1
	bne	.L110
.L83:
	adds	r3, r6, #1
	cmp	r8, #0
	beq	.L95
	movs	r2, #92
	strb	r2, [r8, r6]
	ldrb	r5, [r4, #1]	@ zero_extendqisi2
	mov	r6, r3
.L96:
	add	r3, r8, r6
.L97:
	strb	r5, [r3]
	adds	r6, r6, #1
	mov	r4, r7
	b	.L80
.L84:
	ldrb	r0, [r4, #2]	@ zero_extendqisi2
	ldr	r2, .L113
	ldrb	r3, [r2, r0]	@ zero_extendqisi2
	ands	r3, r3, #68
	beq	.L82
	ldrb	fp, [r4, #3]	@ zero_extendqisi2
	ldrb	r3, [r2, fp]	@ zero_extendqisi2
	ands	r3, r3, #68
	beq	.L82
	bl	hex
	mov	r10, r0
	mov	r0, fp
	bl	hex
	add	r9, r4, #4
	orr	r3, r0, r10, lsl #4
	b	.L94
.L91:
	movs	r3, #12
	b	.L82
.L86:
	movs	r3, #11
	b	.L82
.L90:
	movs	r3, #10
	b	.L82
.L88:
	movs	r3, #9
	b	.L82
.L93:
	movs	r3, #8
	b	.L82
.L95:
	mov	r6, r3
.L111:
	add	r3, sp, #12
	b	.L97
.L102:
	mvn	r3, #1
	b	.L82
.L103:
	movs	r3, #92
	b	.L82
.L110:
	mov	r7, r9
	b	.L82
.L114:
	.align	2
.L113:
	.word	_ctype_+1
	.size	unescape, .-unescape
	.section	.text.embed_string,"ax",%progbits
	.align	1
	.global	embed_string
	.syntax unified
	.thumb
	.thumb_func
	.type	embed_string, %function
embed_string:
	@ args = 4, pretend = 0, frame = 16
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, r8, r9, r10, fp, lr}
	ldr	r10, [r0]
	sub	sp, sp, #20
	cmp	r10, r2
	ldrb	fp, [sp, #56]	@ zero_extendqisi2
	mov	r5, r0
	mov	r7, r1
	mov	r4, r2
	mov	r8, r3
	bhi	.L122
	ldr	r3, [r0, #4]
	add	r3, r3, r10
	cmp	r2, r3
	ite	cs
	movcs	r3, #0
	movcc	r3, #1
.L133:
	str	r3, [sp, #4]
	ands	r3, fp, #2
	str	r3, [sp, #12]
	beq	.L123
	movs	r2, #0
	mov	r1, r8
	mov	r0, r4
	bl	unescape
	mov	r9, r0
.L117:
	movs	r1, #0
	mov	r0, r9
	bl	cs_varint_llen
	and	fp, fp, #1
	add	r3, r9, r0
	add	r3, r3, fp
	movs	r2, #0
	mov	r6, r0
	mov	r1, r7
	mov	r0, r5
	str	r3, [sp, #8]
	bl	mbuf_insert
	ldr	r3, [sp, #4]
	ldr	r2, [r5]
	cbz	r3, .L118
	sub	r10, r2, r10
	add	r4, r4, r10
.L118:
	mov	r3, r6
	add	r2, r2, r7
	mov	r0, r9
	movs	r1, #0
	bl	cs_varint_encode
	cbz	r4, .L119
	ldr	r0, [r5]
	ldr	r3, [sp, #12]
	add	r6, r6, r7
	add	r0, r0, r6
	cbz	r3, .L120
	mov	r2, r0
	mov	r1, r8
	mov	r0, r4
	bl	unescape
.L119:
	cmp	fp, #0
	beq	.L115
	ldr	r3, [r5]
	ldr	r2, [sp, #8]
	add	r3, r3, r2
	add	r3, r3, r7
	movs	r2, #0
	strb	r2, [r3, #-1]
.L115:
	add	sp, sp, #20
	@ sp needed
	pop	{r4, r5, r6, r7, r8, r9, r10, fp, pc}
.L122:
	movs	r3, #0
	b	.L133
.L123:
	mov	r9, r8
	b	.L117
.L120:
	mov	r2, r8
	mov	r1, r4
	bl	memcpy
	b	.L119
	.size	embed_string, .-embed_string
	.section	.text.mjs_mk_string,"ax",%progbits
	.align	1
	.global	mjs_mk_string
	.syntax unified
	.thumb
	.thumb_func
	.type	mjs_mk_string, %function
mjs_mk_string:
	@ args = 0, pretend = 0, frame = 24
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, r8, r9, r10, fp, lr}
	mov	r4, r0
	sub	sp, sp, #36
	mov	r6, r1
	mov	r5, r2
	cbz	r2, .L135
	cbz	r3, .L136
	ldr	r3, [r0, #92]
	str	r3, [sp, #24]
	adds	r2, r5, #1
	mov	r3, #0
	str	r3, [sp, #28]
	beq	.L137
	cmp	r5, #4
	bhi	.L142
.L135:
	movs	r2, #0
	movs	r3, #0
	strd	r2, [sp, #24]
	cbnz	r6, .L141
.L143:
	ldr	r3, .L179
	strb	r5, [sp, #24]
.L144:
	ldrh	r1, [sp, #28]
	ldr	r0, [sp, #24]
	orrs	r1, r1, r3
	add	sp, sp, #36
	@ sp needed
	pop	{r4, r5, r6, r7, r8, r9, r10, fp, pc}
.L136:
	ldr	r8, [r0, #104]
	strd	r8, r3, [sp, #24]
	adds	r3, r2, #1
	bne	.L139
	mov	r0, r1
	bl	strlen
	mov	r5, r0
.L139:
	cmp	r5, #32768
	bhi	.L162
	strd	r6, r5, [sp, #24]
.L163:
	ldr	r3, .L179+4
	b	.L144
.L137:
	mov	r0, r1
	bl	strlen
	cmp	r0, #4
	mov	r5, r0
	bhi	.L140
	movs	r2, #0
	movs	r3, #0
	strd	r2, [sp, #24]
.L141:
	mov	r2, r5
	mov	r1, r6
	add	r0, sp, #25
	bl	memcpy
	b	.L143
.L140:
	cmp	r0, #5
	bne	.L145
	movs	r2, #0
	movs	r3, #0
	strd	r2, [sp, #24]
.L146:
	ldr	r0, [r6]	@ unaligned
	ldrb	r3, [r6, #4]	@ zero_extendqisi2
	str	r0, [sp, #24]
	strb	r3, [sp, #28]
	b	.L147
.L142:
	cmp	r5, #5
	bne	.L145
	movs	r2, #0
	movs	r3, #0
	strd	r2, [sp, #24]
	cmp	r1, #0
	bne	.L146
.L147:
	ldr	r3, .L179+8
	b	.L144
.L145:
	mov	r0, r4
	bl	gc_strings_is_gc_needed
	cbz	r0, .L148
	ldrb	r3, [r4, #272]	@ zero_extendqisi2
	orr	r3, r3, #2
	strb	r3, [r4, #272]
.L148:
	ldr	r7, [r4, #92]
	add	r3, r4, #88
	mov	r0, r5
	movs	r1, #0
	str	r3, [sp, #8]
	bl	cs_varint_llen
	adds	r7, r7, #1
	ldr	r2, [r4, #96]
	add	r7, r7, r5
	add	r7, r7, r0
	cmp	r2, r7
	bcs	.L150
	ldrd	r10, r3, [r4, #88]
	add	r3, r3, r5
	cmp	r2, r3
	bcs	.L151
	add	r7, r3, #100
.L152:
	mov	r8, #0
	str	r8, [sp, #20]
	add	r9, r7, #7
	bl	memmgr_heap_get_max_free_block
	bic	r9, r9, #7
	add	r9, r9, #8
	cmp	r9, r0
	bhi	.L164
	ldr	r0, [sp, #8]
	mov	r1, r7
	bl	mbuf_resize
.L154:
	cmp	r6, r10
	ldr	r3, [r4, #92]
	bcc	.L150
	add	r3, r3, r10
	cmp	r6, r3
	ittt	cc
	ldrcc	r3, [r4, #88]
	subcc	r3, r3, r10
	addcc	r6, r6, r3
.L150:
	movs	r3, #1
	str	r3, [sp]
	ldr	r1, [r4, #92]
	ldr	r0, [sp, #8]
	mov	r3, r5
	mov	r2, r6
	bl	embed_string
	ldr	r3, .L179+12
	b	.L144
.L151:
	lsrs	r3, r7, #1
	cmp	r3, #1024
	ite	ls
	addls	r7, r7, r3
	addhi	r7, r7, #1024
	b	.L152
.L155:
	mov	r0, #512
	str	r2, [sp, #12]
	bl	malloc
	ldr	r2, [sp, #12]
	ldr	r1, [r4, #88]
	str	r0, [fp]
	sub	r2, r2, r8
	cmp	r2, #508
	add	r1, r1, r8
	it	cs
	movcs	r2, #508
	adds	r0, r0, #4
	bl	memcpy
	ldr	fp, [fp]
	add	r8, r8, #508
.L153:
	ldr	r2, [r4, #92]
	cmp	r8, r2
	bcc	.L155
	movs	r2, #0
	ldr	r0, [r4, #88]
	str	r2, [fp]
	bl	free
	bl	memmgr_heap_get_max_free_block
	cmp	r9, r0
	bhi	.L165
.L159:
	mov	r0, r7
	bl	malloc
	str	r7, [r4, #96]
	str	r0, [r4, #88]
	movs	r7, #0
.L157:
	ldr	r2, [r4, #92]
	cmp	r7, r2
	bcs	.L154
	subs	r2, r2, r7
	ldr	r8, [sp, #20]
	ldr	r0, [r4, #88]
	cmp	r2, #508
	it	cs
	movcs	r2, #508
	add	r1, r8, #4
	add	r0, r0, r7
	bl	memcpy
	ldr	r3, [r8]
	str	r3, [sp, #20]
	mov	r0, r8
	bl	free
	add	r7, r7, #508
	b	.L157
.L164:
	add	fp, sp, #20
	b	.L153
.L158:
	mov	r0, #512
	str	r1, [sp, #12]
	bl	malloc
	ldr	r1, [sp, #12]
	mov	r2, #512
	mov	r9, r0
	bl	memcpy
	ldr	r0, [r8]
	bl	free
	str	r9, [r8]
	mov	r8, r9
.L156:
	ldr	r1, [r8]
	cmp	r1, #0
	bne	.L158
	b	.L159
.L165:
	add	r8, sp, #20
	b	.L156
.L162:
	movs	r1, #0
	mov	r0, r5
	bl	cs_varint_llen
	movs	r2, #0
	mov	r7, r0
	adds	r3, r0, #4
	mov	r1, r8
	add	r0, r4, #100
	bl	mbuf_insert
	ldr	r2, [r4, #100]
	mov	r3, r7
	add	r2, r2, r8
	mov	r0, r5
	movs	r1, #0
	bl	cs_varint_encode
	ldr	r3, [r4, #100]
	add	r3, r3, r7
	str	r6, [r3, r8]	@ unaligned
	b	.L163
.L180:
	.align	2
.L179:
	.word	-655360
	.word	-458752
	.word	-589824
	.word	-524288
	.size	mjs_mk_string, .-mjs_mk_string
	.section	.text.s_concat,"ax",%progbits
	.align	1
	.global	s_concat
	.syntax unified
	.thumb
	.thumb_func
	.type	s_concat, %function
s_concat:
	@ args = 8, pretend = 0, frame = 32
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, lr}
	sub	sp, sp, #36
	mov	r4, r0
	strd	r2, [sp]
	mov	r1, sp
	add	r2, sp, #12
	bl	mjs_get_string
	add	r2, sp, #16
	add	r1, sp, #56
	mov	r0, r4
	bl	mjs_get_string
	ldrd	r1, r2, [sp, #12]
	movs	r3, #1
	add	r2, r2, r1
	mov	r0, r4
	movs	r1, #0
	bl	mjs_mk_string
	add	r2, sp, #12
	strd	r0, [sp, #24]
	mov	r1, sp
	mov	r0, r4
	bl	mjs_get_string
	add	r2, sp, #16
	mov	r6, r0
	add	r1, sp, #56
	mov	r0, r4
	bl	mjs_get_string
	add	r2, sp, #20
	mov	r5, r0
	add	r1, sp, #24
	mov	r0, r4
	bl	mjs_get_string
	ldr	r7, [sp, #12]
	mov	r4, r0
	mov	r2, r7
	mov	r1, r6
	bl	memcpy
	mov	r1, r5
	ldr	r2, [sp, #16]
	adds	r0, r4, r7
	bl	memcpy
	ldrd	r0, [sp, #24]
	add	sp, sp, #36
	@ sp needed
	pop	{r4, r5, r6, r7, pc}
	.size	s_concat, .-s_concat
	.section	.rodata.mjs_string_to_case.str1.1,"aMS",%progbits,1
.LC4:
	.ascii	"\000"
	.section	.text.mjs_string_to_case,"ax",%progbits
	.align	1
	.global	mjs_string_to_case
	.syntax unified
	.thumb
	.thumb_func
	.type	mjs_string_to_case, %function
mjs_string_to_case:
	@ args = 0, pretend = 0, frame = 8
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, r8, r9, lr}
	sub	sp, sp, #20
	movs	r4, #0
	mov	r7, r1
	ldr	r2, .L192
	str	r4, [sp]
	movs	r3, #4
	mov	r1, #-1
	mov	r5, r0
	bl	mjs_check_arg
	cmp	r0, #0
	beq	.L190
	add	r2, sp, #12
	add	r1, r5, #152
	mov	r0, r5
	bl	mjs_get_string
	ldr	r8, [sp, #12]
	mov	r9, r0
	cmp	r8, #0
	bne	.L184
	ldr	r1, .L192+4
	movs	r3, #1
	mov	r2, r8
	mov	r0, r5
	bl	mjs_mk_string
	mov	r7, r0
	mov	r4, r1
.L183:
	mov	r2, r7
	mov	r3, r4
	mov	r0, r5
	add	sp, sp, #20
	@ sp needed
	pop	{r4, r5, r6, r7, r8, r9, lr}
	b	mjs_return
.L184:
	mov	r0, r8
	bl	malloc
	ldr	r1, .L192+8
	mov	r6, r0
.L189:
	ldrb	r3, [r9, r4]	@ zero_extendqisi2
	ldrb	r2, [r1, r3]	@ zero_extendqisi2
	and	r2, r2, #3
	cbz	r7, .L185
	cmp	r2, #2
	bne	.L188
	subs	r3, r3, #32
.L188:
	uxtb	r3, r3
	strb	r3, [r6, r4]
	adds	r4, r4, #1
	cmp	r8, r4
	bne	.L189
	movs	r3, #1
	mov	r2, r8
	mov	r1, r6
	mov	r0, r5
	bl	mjs_mk_string
	mov	r7, r0
	mov	r0, r6
	mov	r4, r1
	bl	free
	b	.L183
.L185:
	cmp	r2, #1
	it	eq
	addeq	r3, r3, #32
	b	.L188
.L190:
	ldr	r4, .L192+12
	movs	r7, #0
	b	.L183
.L193:
	.align	2
.L192:
	.word	.LC0
	.word	.LC4
	.word	_ctype_+1
	.word	-851968
	.size	mjs_string_to_case, .-mjs_string_to_case
	.section	.text.mjs_string_to_lower_case,"ax",%progbits
	.align	1
	.global	mjs_string_to_lower_case
	.syntax unified
	.thumb
	.thumb_func
	.type	mjs_string_to_lower_case, %function
mjs_string_to_lower_case:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	movs	r1, #0
	b	mjs_string_to_case
	.size	mjs_string_to_lower_case, .-mjs_string_to_lower_case
	.section	.text.mjs_string_to_upper_case,"ax",%progbits
	.align	1
	.global	mjs_string_to_upper_case
	.syntax unified
	.thumb
	.thumb_func
	.type	mjs_string_to_upper_case, %function
mjs_string_to_upper_case:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	movs	r1, #1
	b	mjs_string_to_case
	.size	mjs_string_to_upper_case, .-mjs_string_to_upper_case
	.section	.rodata.mjs_string_slice.str1.1,"aMS",%progbits,1
.LC5:
	.ascii	"beginSlice\000"
.LC6:
	.ascii	"endSlice\000"
	.section	.text.mjs_string_slice,"ax",%progbits
	.align	1
	.global	mjs_string_slice
	.syntax unified
	.thumb
	.thumb_func
	.type	mjs_string_slice, %function
mjs_string_slice:
	@ args = 0, pretend = 0, frame = 24
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, r8, r9, r10, lr}
	sub	sp, sp, #32
	mov	r4, r0
	bl	mjs_nargs
	vldr.64	d0, .L207
	mov	r9, r0
	mov	r0, r4
	bl	mjs_mk_number
	ldr	r7, .L207+8
	ldr	r2, .L207+12
	movs	r6, #0
	strd	r6, [sp, #16]
	strd	r6, [sp, #24]
	movs	r6, #0
	mov	r8, r0
	mov	r5, r1
	str	r6, [sp]
	movs	r3, #4
	mov	r1, #-1
	mov	r0, r4
	bl	mjs_check_arg
	cmp	r0, #0
	beq	.L199
	add	r2, sp, #12
	add	r1, r4, #152
	mov	r0, r4
	bl	mjs_get_string
	add	r3, sp, #16
	mov	r7, r0
	str	r3, [sp]
	ldr	r2, .L207+16
	movs	r3, #3
	mov	r1, r6
	mov	r0, r4
	bl	mjs_check_arg
	cbz	r0, .L199
	ldrd	r2, [sp, #16]
	mov	r0, r4
	bl	mjs_get_int
	ldr	r6, [sp, #12]
	mov	r1, r6
	bl	mjs_normalize_idx
	cmp	r9, #1
	mov	r10, r0
	ble	.L200
	add	r3, sp, #24
	str	r3, [sp]
	ldr	r2, .L207+20
	movs	r3, #3
	movs	r1, #1
	mov	r0, r4
	bl	mjs_check_arg
	cbz	r0, .L199
	ldrd	r2, [sp, #24]
	mov	r0, r4
	bl	mjs_get_int
	mov	r1, r6
	bl	mjs_normalize_idx
	mov	r6, r0
.L200:
	movs	r3, #1
	cmp	r6, r10
	ite	ge
	rsbge	r2, r10, r6
	rsblt	r2, r10, r10
	add	r1, r7, r10
	mov	r0, r4
	bl	mjs_mk_string
	mov	r8, r0
	mov	r5, r1
.L199:
	mov	r2, r8
	mov	r3, r5
	mov	r0, r4
	bl	mjs_return
	add	sp, sp, #32
	@ sp needed
	pop	{r4, r5, r6, r7, r8, r9, r10, pc}
.L208:
	.align	3
.L207:
	.word	0
	.word	0
	.word	-851968
	.word	.LC0
	.word	.LC5
	.word	.LC6
	.size	mjs_string_slice, .-mjs_string_slice
	.section	.rodata.mjs_mkstr.str1.1,"aMS",%progbits,1
.LC7:
	.ascii	"mkstr takes 2, 3 or 4 arguments: (ptr, len), (ptr, "
	.ascii	"offset, len) or (ptr, offset, len, copy)\000"
.LC8:
	.ascii	"ptr should be a foreign pointer\000"
.LC9:
	.ascii	"offset should be a number\000"
.LC10:
	.ascii	"len should be a number\000"
	.section	.text.mjs_mkstr,"ax",%progbits
	.align	1
	.global	mjs_mkstr
	.syntax unified
	.thumb
	.thumb_func
	.type	mjs_mkstr, %function
mjs_mkstr:
	@ args = 0, pretend = 0, frame = 8
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r2, r4, r5, r6, r7, r8, r9, r10, fp, lr}
	mov	r4, r0
	bl	mjs_nargs
	cmp	r0, #2
	bne	.L210
	movs	r1, #0
	mov	r0, r4
	bl	mjs_arg
	mov	r10, r0
	mov	r9, r1
	mov	r0, r4
	movs	r1, #1
	bl	mjs_arg
	ldr	r3, .L222
	str	r3, [sp, #4]
	mov	fp, #0
	mov	r6, r0
	mov	r5, r1
	mov	r8, fp
	mov	r7, r3
.L211:
	mov	r0, r10
	mov	r1, r9
	bl	mjs_is_foreign
	cmp	r0, #0
	bne	.L215
	ldr	r2, .L222+4
	b	.L221
.L210:
	cmp	r0, #3
	bne	.L212
	movs	r1, #0
	mov	r0, r4
	bl	mjs_arg
	mov	r10, r0
	mov	r9, r1
	mov	r0, r4
	movs	r1, #1
	bl	mjs_arg
	mov	r8, r0
	mov	r7, r1
	mov	r0, r4
	movs	r1, #2
	bl	mjs_arg
	ldr	r3, .L222
	str	r3, [sp, #4]
	mov	r6, r0
	mov	r5, r1
	mov	fp, #0
	b	.L211
.L212:
	cmp	r0, #4
	bne	.L213
	movs	r1, #0
	mov	r0, r4
	bl	mjs_arg
	mov	r10, r0
	mov	r9, r1
	mov	r0, r4
	movs	r1, #1
	bl	mjs_arg
	mov	r8, r0
	mov	r7, r1
	mov	r0, r4
	movs	r1, #2
	bl	mjs_arg
	mov	r6, r0
	mov	r5, r1
	mov	r0, r4
	movs	r1, #3
	bl	mjs_arg
	mov	fp, r0
	str	r1, [sp, #4]
	b	.L211
.L213:
	ldr	r2, .L222+8
.L221:
	movs	r1, #3
	mov	r0, r4
	bl	mjs_prepend_errorf
	ldr	r3, .L222
	movs	r2, #0
.L216:
	mov	r0, r4
	add	sp, sp, #12
	@ sp needed
	pop	{r4, r5, r6, r7, r8, r9, r10, fp, lr}
	b	mjs_return
.L215:
	cmn	r7, #851968
	it	eq
	cmpeq	r8, #0
	beq	.L217
	mov	r0, r8
	mov	r1, r7
	bl	mjs_is_number
	cbnz	r0, .L217
	ldr	r2, .L222+12
	b	.L221
.L217:
	mov	r0, r6
	mov	r1, r5
	bl	mjs_is_number
	cbnz	r0, .L218
	ldr	r2, .L222+16
	b	.L221
.L218:
	mov	r2, fp
	ldr	r3, [sp, #4]
	mov	r0, r4
	bl	mjs_is_truthy
	mov	r3, r9
	mov	fp, r0
	mov	r2, r10
	mov	r0, r4
	bl	mjs_get_ptr
	mov	r9, r0
	movs	r0, #0
	cmn	r7, #851968
	it	eq
	cmpeq	r8, r0
	beq	.L220
	mov	r2, r8
	mov	r3, r7
	mov	r0, r4
	bl	mjs_get_int
.L220:
	mov	r7, r0
	mov	r2, r6
	mov	r3, r5
	mov	r0, r4
	bl	mjs_get_int
	mov	r3, fp
	mov	r2, r0
	add	r1, r9, r7
	mov	r0, r4
	bl	mjs_mk_string
	mov	r2, r0
	mov	r3, r1
	b	.L216
.L223:
	.align	2
.L222:
	.word	-851968
	.word	.LC8
	.word	.LC7
	.word	.LC9
	.word	.LC10
	.size	mjs_mkstr, .-mjs_mkstr
