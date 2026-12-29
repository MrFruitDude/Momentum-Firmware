@ Main firmware build of lib/mjs/common/str_util.c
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
	.file	"str_util.c"
	.text
	.section	.text.fourbit,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	fourbit, %function
fourbit:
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
	.size	fourbit, .-fourbit
	.section	.text.str_util_lowercase.isra.0,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	str_util_lowercase.isra.0, %function
str_util_lowercase.isra.0:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	ldr	r3, .L8
	ldrb	r3, [r3, r0]	@ zero_extendqisi2
	and	r3, r3, #3
	cmp	r3, #1
	it	eq
	addeq	r0, r0, #32
	bx	lr
.L9:
	.align	2
.L8:
	.word	_ctype_+1
	.size	str_util_lowercase.isra.0, .-str_util_lowercase.isra.0
	.section	.text.c_strnlen,"ax",%progbits
	.align	1
	.weak	c_strnlen
	.syntax unified
	.thumb
	.thumb_func
	.type	c_strnlen, %function
c_strnlen:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	mov	r3, r0
	movs	r0, #0
.L11:
	cmp	r0, r1
	beq	.L10
	ldrb	r2, [r3, r0]	@ zero_extendqisi2
	cbnz	r2, .L13
.L10:
	bx	lr
.L13:
	adds	r0, r0, #1
	b	.L11
	.size	c_strnlen, .-c_strnlen
	.section	.text.c_vsnprintf,"ax",%progbits
	.align	1
	.weak	c_vsnprintf
	.syntax unified
	.thumb
	.thumb_func
	.type	c_vsnprintf, %function
c_vsnprintf:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	b	vsnprintf
	.size	c_vsnprintf, .-c_vsnprintf
	.section	.text.c_snprintf,"ax",%progbits
	.align	1
	.weak	c_snprintf
	.syntax unified
	.thumb
	.thumb_func
	.type	c_snprintf, %function
c_snprintf:
	@ args = 4, pretend = 8, frame = 8
	@ frame_needed = 0, uses_anonymous_args = 1
	push	{r2, r3}
	push	{r0, r1, r2, lr}
	add	r3, sp, #16
	ldr	r2, [r3], #4
	str	r3, [sp, #4]
	bl	c_vsnprintf
	add	sp, sp, #12
	@ sp needed
	ldr	lr, [sp], #4
	add	sp, sp, #8
	bx	lr
	.size	c_snprintf, .-c_snprintf
	.section	.text.c_strnstr,"ax",%progbits
	.align	1
	.weak	c_strnstr
	.syntax unified
	.thumb
	.thumb_func
	.type	c_strnstr, %function
c_strnstr:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, r6, r7, r8, r9, lr}
	mov	r9, r0
	mov	r0, r1
	mov	r8, r1
	mov	r6, r2
	bl	strlen
	movs	r4, #0
	mov	r7, r0
.L18:
	cmp	r4, r6
	bne	.L20
.L21:
	movs	r5, #0
.L17:
	mov	r0, r5
	pop	{r3, r4, r5, r6, r7, r8, r9, pc}
.L20:
	adds	r3, r4, r7
	cmp	r6, r3
	bcc	.L21
	add	r5, r9, r4
	mov	r2, r7
	mov	r1, r8
	mov	r0, r5
	bl	strncmp
	cmp	r0, #0
	beq	.L17
	adds	r4, r4, #1
	b	.L18
	.size	c_strnstr, .-c_strnstr
	.section	.rodata.cs_to_hex.str1.1,"aMS",%progbits,1
.LC0:
	.ascii	"0123456789abcdef\000"
	.section	.text.cs_to_hex,"ax",%progbits
	.align	1
	.weak	cs_to_hex
	.syntax unified
	.thumb
	.thumb_func
	.type	cs_to_hex, %function
cs_to_hex:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, lr}
	ldr	r5, .L28
	mov	r3, r0
	adds	r6, r1, r2
.L26:
	cmp	r1, r6
	add	r3, r3, #2
	bne	.L27
	movs	r3, #0
	strb	r3, [r0, r2, lsl #1]
	pop	{r4, r5, r6, pc}
.L27:
	ldrb	r4, [r1]	@ zero_extendqisi2
	lsrs	r4, r4, #4
	ldrb	r4, [r5, r4]	@ zero_extendqisi2
	strb	r4, [r3, #-2]
	ldrb	r4, [r1], #1	@ zero_extendqisi2
	and	r4, r4, #15
	ldrb	r4, [r5, r4]	@ zero_extendqisi2
	strb	r4, [r3, #-1]
	b	.L26
.L29:
	.align	2
.L28:
	.word	.LC0
	.size	cs_to_hex, .-cs_to_hex
	.section	.text.cs_from_hex,"ax",%progbits
	.align	1
	.weak	cs_from_hex
	.syntax unified
	.thumb
	.thumb_func
	.type	cs_from_hex, %function
cs_from_hex:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, r6, r7, lr}
	mov	r4, r0
	mov	r5, r2
	mov	r3, r1
.L31:
	adds	r6, r3, #2
	subs	r3, r3, r1
	cmp	r5, r3
	bhi	.L32
	movs	r3, #0
	strb	r3, [r4]
	pop	{r3, r4, r5, r6, r7, pc}
.L32:
	ldrb	r0, [r6, #-2]	@ zero_extendqisi2
	bl	fourbit
	mov	r7, r0
	ldrb	r0, [r6, #-1]	@ zero_extendqisi2
	bl	fourbit
	add	r0, r0, r7, lsl #4
	strb	r0, [r4], #1
	mov	r3, r6
	b	.L31
	.size	cs_from_hex, .-cs_from_hex
	.section	.text.mg_ncasecmp,"ax",%progbits
	.align	1
	.weak	mg_ncasecmp
	.syntax unified
	.thumb
	.thumb_func
	.type	mg_ncasecmp, %function
mg_ncasecmp:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, lr}
	mov	r4, r0
	cbz	r2, .L36
	adds	r6, r0, r2
.L35:
	ldrb	r5, [r4], #1	@ zero_extendqisi2
	mov	r0, r5
	bl	str_util_lowercase.isra.0
	mov	r2, r0
	ldrb	r0, [r1], #1	@ zero_extendqisi2
	bl	str_util_lowercase.isra.0
	subs	r0, r2, r0
	bne	.L33
	cbz	r5, .L33
	cmp	r4, r6
	bne	.L35
.L33:
	pop	{r4, r5, r6, pc}
.L36:
	mov	r0, r2
	b	.L33
	.size	mg_ncasecmp, .-mg_ncasecmp
	.section	.text.mg_casecmp,"ax",%progbits
	.align	1
	.weak	mg_casecmp
	.syntax unified
	.thumb
	.thumb_func
	.type	mg_casecmp, %function
mg_casecmp:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, lr}
	mov	r2, #-1
	bl	mg_ncasecmp
	pop	{r3, pc}
	.size	mg_casecmp, .-mg_casecmp
	.section	.text.mg_avprintf,"ax",%progbits
	.align	1
	.weak	mg_avprintf
	.syntax unified
	.thumb
	.thumb_func
	.type	mg_avprintf, %function
mg_avprintf:
	@ args = 0, pretend = 0, frame = 8
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r2, r4, r5, r6, r7, lr}
	mov	r5, r0
	ldr	r0, [r0]
	str	r3, [sp, #4]
	mov	r4, r1
	mov	r7, r2
	mov	r6, r3
	bl	vsnprintf
	cmp	r0, #0
	bge	.L43
	movs	r3, #0
	str	r3, [r5]
.L46:
	ldr	r0, [r5]
	bl	free
	cmp	r4, #0
	it	eq
	moveq	r4, #5
	lsls	r4, r4, #1
	mov	r0, r4
	bl	malloc
	str	r0, [r5]
	cbz	r0, .L48
	mov	r3, r6
	mov	r2, r7
	subs	r1, r4, #1
	str	r6, [sp, #4]
	bl	vsnprintf
	cmp	r0, #0
	blt	.L46
.L45:
	ldr	r3, [r5]
	movs	r2, #0
	strb	r2, [r3, r0]
.L42:
	add	sp, sp, #12
	@ sp needed
	pop	{r4, r5, r6, r7, pc}
.L48:
	mov	r0, #-1
	b	.L45
.L43:
	cmp	r4, r0
	bgt	.L42
	adds	r4, r0, #1
	mov	r0, r4
	bl	malloc
	str	r0, [r5]
	cbz	r0, .L49
	mov	r3, r6
	mov	r2, r7
	mov	r1, r4
	str	r6, [sp, #4]
	bl	vsnprintf
	b	.L42
.L49:
	mov	r0, #-1
	b	.L42
	.size	mg_avprintf, .-mg_avprintf
	.section	.text.mg_asprintf,"ax",%progbits
	.align	1
	.weak	mg_asprintf
	.syntax unified
	.thumb
	.thumb_func
	.type	mg_asprintf, %function
mg_asprintf:
	@ args = 4, pretend = 8, frame = 8
	@ frame_needed = 0, uses_anonymous_args = 1
	push	{r2, r3}
	push	{r0, r1, r2, lr}
	add	r3, sp, #16
	ldr	r2, [r3], #4
	str	r3, [sp, #4]
	bl	mg_avprintf
	add	sp, sp, #12
	@ sp needed
	ldr	lr, [sp], #4
	add	sp, sp, #8
	bx	lr
	.size	mg_asprintf, .-mg_asprintf
	.section	.text.mg_next_comma_list_entry_n,"ax",%progbits
	.align	1
	.weak	mg_next_comma_list_entry_n
	.syntax unified
	.thumb
	.thumb_func
	.type	mg_next_comma_list_entry_n, %function
mg_next_comma_list_entry_n:
	@ args = 4, pretend = 0, frame = 8
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r4, r5, r6, r7, r8, r9, r10, lr}
	mov	r6, sp
	stm	r6, {r1, r2}
	ldr	r9, [sp, #40]
	mov	r7, r0
	mov	r5, r3
	mov	r8, r1
	mov	r4, r2
	cbnz	r2, .L53
	mov	r0, r6
	mov	r1, r2
	bl	mg_mk_str
	ldrd	r6, r8, [sp]
.L54:
	mov	r0, r7
	strd	r6, r8, [r7]
	add	sp, sp, #8
	@ sp needed
	pop	{r4, r5, r6, r7, r8, r9, r10, pc}
.L53:
	strd	r1, r2, [r3]
	movs	r2, #44
	ldrd	r0, r1, [r3]
	bl	mg_strchr
	mov	r2, r0
	cbz	r0, .L55
	ldr	r3, [r5]
	adds	r6, r0, #1
	subs	r3, r0, r3
	sub	r8, r6, r8
	str	r3, [r5, #4]
	sub	r8, r4, r8
.L56:
	cmp	r9, #0
	beq	.L54
	movs	r3, #0
	str	r3, [r9, #4]
	ldr	r10, [r5, #4]
	ldr	r0, [r5]
	mov	r2, r10
	movs	r1, #61
	bl	memchr
	cbnz	r0, .L58
	str	r0, [r9]
	b	.L54
.L55:
	add	r1, r8, r4
	mov	r0, r6
	bl	mg_mk_str_n
	ldrd	r6, r8, [sp]
	b	.L56
.L58:
	adds	r4, r0, #1
	str	r4, [r9]
	ldr	r3, [r5]
	add	r2, r3, r10
	subs	r2, r2, r4
	subs	r4, r4, r3
	subs	r4, r4, #1
	str	r2, [r9, #4]
	str	r4, [r5, #4]
	b	.L54
	.size	mg_next_comma_list_entry_n, .-mg_next_comma_list_entry_n
	.section	.text.mg_next_comma_list_entry,"ax",%progbits
	.align	1
	.weak	mg_next_comma_list_entry
	.syntax unified
	.thumb
	.thumb_func
	.type	mg_next_comma_list_entry, %function
mg_next_comma_list_entry:
	@ args = 0, pretend = 0, frame = 16
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, lr}
	sub	sp, sp, #24
	add	r4, sp, #16
	mov	r6, r2
	mov	r5, r1
	mov	r1, r0
	mov	r0, r4
	bl	mg_mk_str
	str	r6, [sp]
	add	r0, sp, #8
	ldm	r4, {r1, r2}
	mov	r3, r5
	bl	mg_next_comma_list_entry_n
	ldr	r0, [sp, #8]
	add	sp, sp, #24
	@ sp needed
	pop	{r4, r5, r6, pc}
	.size	mg_next_comma_list_entry, .-mg_next_comma_list_entry
	.section	.text.mg_match_prefix_n,"ax",%progbits
	.align	1
	.weak	mg_match_prefix_n
	.syntax unified
	.thumb
	.thumb_func
	.type	mg_match_prefix_n, %function
mg_match_prefix_n:
	@ args = 0, pretend = 0, frame = 32
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, r8, r9, r10, lr}
	sub	sp, sp, #32
	add	r4, sp, #8
	mov	r10, sp
	stm	r4, {r0, r1}
	stm	r10, {r2, r3}
	mov	r7, r1
	mov	r9, r2
	mov	r2, r1
	movs	r1, #124
	mov	r5, r0
	mov	r8, r3
	bl	memchr
	mov	r6, r0
	cbnz	r0, .L64
	mov	r2, r7
	movs	r1, #44
	mov	r0, r5
	bl	memchr
	mov	r6, r0
	cmp	r0, #0
	beq	.L84
.L64:
	subs	r3, r6, r5
	str	r3, [sp, #28]
	str	r5, [sp, #24]
	add	r8, sp, #24
	ldm	r10, {r2, r3}
	ldm	r8, {r0, r1}
	bl	mg_match_prefix_n.localalias
	mov	r4, r0
	cmp	r0, #0
	bne	.L63
	adds	r6, r6, #1
	add	r5, r5, r7
	subs	r5, r5, r6
	str	r6, [sp, #24]
	str	r5, [sp, #28]
	ldm	r10, {r2, r3}
	ldm	r8, {r0, r1}
	add	sp, sp, #32
	@ sp needed
	pop	{r4, r5, r6, r7, r8, r9, r10, lr}
	b	mg_match_prefix_n.localalias
.L81:
	ldrb	r0, [r5, r4]	@ zero_extendqisi2
	cmp	r0, #63
	beq	.L68
	cmp	r0, #42
	bne	.L69
	adds	r3, r4, #1
	cmp	r7, r3
	bls	.L70
	ldrb	r2, [r5, r3]	@ zero_extendqisi2
	cmp	r2, #42
	beq	.L71
.L70:
	add	r2, r9, r4
	movs	r6, #0
.L72:
	adds	r1, r6, r4
	cmp	r8, r1
	bls	.L73
	ldrb	r1, [r2], #1	@ zero_extendqisi2
	cmp	r1, #47
	beq	.L73
	adds	r6, r6, #1
	b	.L72
.L71:
	adds	r3, r4, #2
	sub	r6, r8, r4
.L73:
	cmp	r7, r3
	beq	.L93
	ldrb	r2, [r5, r3]	@ zero_extendqisi2
	cmp	r2, #36
	add	r10, r5, r3
	bne	.L76
	subs	r2, r7, #1
	cmp	r2, r3
	beq	.L93
.L76:
	subs	r7, r7, r3
	add	r9, r9, r4
	sub	r8, r8, r4
.L77:
	add	r3, r9, r6
	str	r3, [sp, #24]
	sub	r3, r8, r6
	str	r3, [sp, #28]
	add	r3, sp, #32
	ldmdb	r3, {r2, r3}
	mov	r1, r7
	mov	r0, r10
	strd	r10, r7, [sp, #16]
	bl	mg_match_prefix_n.localalias
	cbnz	r0, .L78
	cbz	r6, .L79
	subs	r6, r6, #1
	b	.L77
.L69:
	bl	str_util_lowercase.isra.0
	mov	r2, r0
	ldrb	r0, [r9, r4]	@ zero_extendqisi2
	bl	str_util_lowercase.isra.0
	cmp	r2, r0
	bne	.L80
.L68:
	adds	r4, r4, #1
.L65:
	cmp	r7, r4
	beq	.L63
	cmp	r4, r8
	bne	.L81
	cmp	r7, r4
	bls	.L82
.L83:
	ldrb	r3, [r5, r4]	@ zero_extendqisi2
	cmp	r3, #36
	bne	.L79
	cmp	r4, r8
.L82:
	beq	.L63
.L79:
	movs	r4, #0
.L63:
	mov	r0, r4
	add	sp, sp, #32
	@ sp needed
	pop	{r4, r5, r6, r7, r8, r9, r10, pc}
.L84:
	mov	r4, r0
	b	.L65
.L78:
	add	r6, r6, r0
.L93:
	add	r4, r4, r6
	b	.L63
.L80:
	cmp	r7, r4
	bhi	.L83
	b	.L79
	.size	mg_match_prefix_n, .-mg_match_prefix_n
	.thumb_set mg_match_prefix_n.localalias,mg_match_prefix_n
	.section	.text.mg_match_prefix,"ax",%progbits
	.align	1
	.weak	mg_match_prefix
	.syntax unified
	.thumb
	.thumb_func
	.type	mg_match_prefix, %function
mg_match_prefix:
	@ args = 0, pretend = 0, frame = 16
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r2, r3, r4, lr}
	movs	r3, #0
	strd	r0, r1, [sp]
	str	r2, [sp, #8]
	str	r3, [sp, #12]
	cbz	r2, .L96
	mov	r0, r2
	bl	strlen
	str	r0, [sp, #12]
.L96:
	add	r3, sp, #16
	ldmdb	r3, {r2, r3}
	ldrd	r0, r1, [sp]
	bl	mg_match_prefix_n
	add	sp, sp, #20
	@ sp needed
	ldr	pc, [sp], #4
	.size	mg_match_prefix, .-mg_match_prefix
@ The same code is also used as:
	.global	folded_lib_mjs_common_str_util_c_fourbit
	.thumb_set	folded_lib_mjs_common_str_util_c_fourbit, fourbit
