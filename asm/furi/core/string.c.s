@ Main firmware build of furi/core/string.c
@ hand-written: furi_string_push_back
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
	.file	"string.c"
	.text
	.section	.text.m_str1ng_set_size,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	m_str1ng_set_size, %function
m_str1ng_set_size:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	ldr	r3, [r0, #8]
	cbnz	r3, .L2
	strb	r1, [r0, #7]
	bx	lr
.L2:
	str	r1, [r0]
	bx	lr
	.size	m_str1ng_set_size, .-m_str1ng_set_size
	.section	.text.string_size,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	string_size, %function
string_size:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	ldr	r3, [r0, #8]
	cbz	r3, .L5
	ldr	r0, [r0]
	bx	lr
.L5:
	ldrb	r0, [r0, #7]	@ zero_extendqisi2
	bx	lr
	.size	string_size, .-string_size
	.section	.text.string_cmpi_str,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	string_cmpi_str, %function
string_cmpi_str:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	ldr	r2, [r0, #8]
	push	{r4, r5, lr}
	ldr	r4, .L16
	cmp	r2, #0
	it	eq
	moveq	r2, r0
.L9:
	ldrb	r3, [r2], #1	@ zero_extendqisi2
	ldrb	r0, [r4, r3]	@ zero_extendqisi2
	and	r0, r0, #3
	cmp	r0, #2
	ldrb	r0, [r1], #1	@ zero_extendqisi2
	ldrb	r5, [r4, r0]	@ zero_extendqisi2
	it	eq
	subeq	r3, r3, #32
	and	r5, r5, #3
	uxtb	r3, r3
	cmp	r5, #2
	it	eq
	subeq	r0, r0, #32
	ldrb	r5, [r4, r3]	@ zero_extendqisi2
	uxtb	r0, r0
	and	r5, r5, #3
	cmp	r5, #1
	ldrb	r5, [r4, r0]	@ zero_extendqisi2
	and	r5, r5, #3
	it	eq
	addeq	r3, r3, #32
	cmp	r5, #1
	bne	.L13
	adds	r0, r0, #32
	cmp	r3, r0
	beq	.L9
.L15:
	subs	r0, r3, r0
	pop	{r4, r5, pc}
.L13:
	cmp	r3, r0
	bne	.L15
	cmp	r3, #0
	bne	.L9
	b	.L15
.L17:
	.align	2
.L16:
	.word	_ctype_+1
	.size	string_cmpi_str, .-string_cmpi_str
	.section	.text.m_str1ng_fit2size,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	m_str1ng_fit2size, %function
m_str1ng_fit2size:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, lr}
	ldrd	r3, r6, [r0, #4]
	mov	r4, r0
	cbz	r6, .L19
	cmp	r1, r3
	bls	.L18
.L20:
	add	r5, r1, r1, lsr #1
	cmp	r5, r3
	bhi	.L22
.L23:
	bl	abort
.L19:
	cmp	r1, #7
	bhi	.L25
	mov	r6, r0
.L18:
	mov	r0, r6
	pop	{r4, r5, r6, pc}
.L25:
	movs	r3, #7
	b	.L20
.L22:
	mov	r0, r6
	mov	r1, r5
	bl	realloc
	mov	r6, r0
	cmp	r0, #0
	beq	.L23
	ldr	r3, [r4, #8]
	cbnz	r3, .L24
	ldrb	r2, [r4, #7]	@ zero_extendqisi2
	mov	r1, r4
	adds	r2, r2, #1
	bl	memcpy
.L24:
	strd	r5, r6, [r4, #4]
	b	.L18
	.size	m_str1ng_fit2size, .-m_str1ng_fit2size
	.section	.text.string_set,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	string_set, %function
string_set:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	cmp	r0, r1
	push	{r3, r4, r5, r6, r7, lr}
	mov	r5, r0
	mov	r4, r1
	beq	.L29
	mov	r0, r1
	bl	string_size
	adds	r7, r0, #1
	mov	r6, r0
	mov	r1, r7
	mov	r0, r5
	bl	m_str1ng_fit2size
	ldr	r3, [r4, #8]
	mov	r2, r7
	cmp	r3, #0
	ite	ne
	movne	r1, r3
	moveq	r1, r4
	bl	memcpy
	mov	r1, r6
	mov	r0, r5
	pop	{r3, r4, r5, r6, r7, lr}
	b	m_str1ng_set_size
.L29:
	pop	{r3, r4, r5, r6, r7, pc}
	.size	string_set, .-string_set
	.section	.text.string_cat,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	string_cat, %function
string_cat:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, r6, r7, r8, r9, lr}
	mov	r4, r0
	mov	r0, r1
	mov	r5, r1
	bl	string_size
	mov	r6, r0
	cbz	r0, .L32
	mov	r0, r4
	bl	string_size
	add	r9, r6, r0
	mov	r8, r0
	add	r1, r9, #1
	mov	r0, r4
	bl	m_str1ng_fit2size
	ldr	r3, [r5, #8]
	mov	r7, r0
	cmp	r3, #0
	ite	ne
	movne	r1, r3
	moveq	r1, r5
	mov	r2, r6
	add	r0, r0, r8
	bl	memcpy
	movs	r3, #0
	strb	r3, [r7, r9]
	mov	r1, r9
	mov	r0, r4
	pop	{r3, r4, r5, r6, r7, r8, r9, lr}
	b	m_str1ng_set_size
.L32:
	pop	{r3, r4, r5, r6, r7, r8, r9, pc}
	.size	string_cat, .-string_cat
	.section	.text.string_set_str,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	string_set_str, %function
string_set_str:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, r6, r7, lr}
	mov	r4, r0
	mov	r0, r1
	mov	r6, r1
	bl	strlen
	adds	r7, r0, #1
	mov	r5, r0
	mov	r1, r7
	mov	r0, r4
	bl	m_str1ng_fit2size
	mov	r1, r6
	mov	r2, r7
	bl	memcpy
	mov	r1, r5
	mov	r0, r4
	pop	{r3, r4, r5, r6, r7, lr}
	b	m_str1ng_set_size
	.size	string_set_str, .-string_set_str
	.section	.text.string_cat_str,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	string_cat_str, %function
string_cat_str:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, r8, lr}
	mov	r6, r1
	mov	r4, r0
	bl	string_size
	mov	r5, r0
	mov	r0, r6
	bl	strlen
	add	r8, r5, r0
	mov	r7, r0
	add	r1, r8, #1
	mov	r0, r4
	bl	m_str1ng_fit2size
	mov	r1, r6
	adds	r2, r7, #1
	add	r0, r0, r5
	bl	memcpy
	mov	r1, r8
	mov	r0, r4
	pop	{r4, r5, r6, r7, r8, lr}
	b	m_str1ng_set_size
	.size	string_cat_str, .-string_cat_str
	.section	.text.string_vprintf,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	string_vprintf, %function
string_vprintf:
	@ args = 0, pretend = 0, frame = 16
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r2, r3, r4, r5, r6, r7, r8, lr}
	ldr	r6, [r0, #8]
	str	r2, [sp, #4]
	mov	r5, r0
	mov	r7, r1
	str	r2, [sp, #12]
	cbnz	r6, .L38
	mov	r6, r0
	mov	r8, #7
.L39:
	ldr	r3, [sp, #4]
	mov	r2, r7
	mov	r1, r8
	mov	r0, r6
	bl	vsnprintf
	subs	r4, r0, #0
	ble	.L40
	adds	r1, r4, #1
	cmp	r1, r8
	bcc	.L41
	mov	r0, r5
	bl	m_str1ng_fit2size
	ldrd	r1, r3, [r5, #4]
	cmp	r3, #0
	mov	r2, r7
	ldr	r3, [sp, #12]
	str	r3, [sp, #4]
	it	eq
	moveq	r1, #7
	mov	r6, r0
	bl	vsnprintf
	mov	r4, r0
.L40:
	cmp	r4, #0
	blt	.L43
.L41:
	mov	r1, r4
	mov	r0, r5
	bl	m_str1ng_set_size
.L37:
	mov	r0, r4
	add	sp, sp, #16
	@ sp needed
	pop	{r4, r5, r6, r7, r8, pc}
.L38:
	ldr	r8, [r0, #4]
	b	.L39
.L43:
	movs	r1, #0
	mov	r0, r5
	bl	m_str1ng_set_size
	movs	r3, #0
	strb	r3, [r6]
	b	.L37
	.size	string_vprintf, .-string_vprintf
	.section	.text.string_clear,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	string_clear, %function
string_clear:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	mov	r4, r0
	ldr	r0, [r0, #8]
	cbz	r0, .L47
	bl	free
	movs	r3, #0
	str	r3, [r4, #8]
.L47:
	movs	r3, #255
	strb	r3, [r4, #7]
	pop	{r4, pc}
	.size	string_clear, .-string_clear
	.section	.text.string_search_str,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	string_search_str, %function
string_search_str:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	ldr	r4, [r0, #8]
	cmp	r4, #0
	it	eq
	moveq	r4, r0
	adds	r0, r4, r2
	bl	strstr
	cbz	r0, .L54
	subs	r0, r0, r4
.L51:
	pop	{r4, pc}
.L54:
	mov	r0, #-1
	b	.L51
	.size	string_search_str, .-string_search_str
	.section	.text.string_replace_str,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	string_replace_str, %function
string_replace_str:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, r6, r7, r8, r9, r10, fp, lr}
	mov	r9, r2
	mov	r2, r3
	mov	r8, r0
	mov	r5, r1
	bl	string_search_str
	adds	r3, r0, #1
	mov	r4, r0
	beq	.L55
	mov	r0, r5
	bl	strlen
	mov	r6, r0
	mov	r0, r9
	bl	strlen
	mov	r5, r0
	mov	r0, r8
	bl	string_size
	add	r10, r5, r0
	sub	r10, r10, r6
	mov	fp, r0
	add	r1, r10, #1
	mov	r0, r8
	bl	m_str1ng_fit2size
	cmp	r6, r5
	mov	r7, r0
	beq	.L57
	rsb	r2, r4, #1
	add	r2, r2, fp
	adds	r1, r4, r6
	adds	r0, r4, r5
	add	r1, r1, r7
	subs	r2, r2, r6
	add	r0, r0, r7
	bl	memmove
	mov	r1, r10
	mov	r0, r8
	bl	m_str1ng_set_size
.L57:
	mov	r2, r5
	mov	r1, r9
	adds	r0, r7, r4
	bl	memcpy
.L55:
	mov	r0, r4
	pop	{r3, r4, r5, r6, r7, r8, r9, r10, fp, pc}
	.size	string_replace_str, .-string_replace_str
	.section	.text.m_str1ng_replace_all_str_1ge2,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	m_str1ng_replace_all_str_1ge2, %function
m_str1ng_replace_all_str_1ge2:
	@ args = 4, pretend = 0, frame = 16
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, r8, r9, r10, fp, lr}
	mov	r7, r0
	sub	sp, sp, #20
	mov	r9, r2
	str	r1, [sp, #4]
	str	r3, [sp, #8]
	bl	string_size
	ldr	r6, [r7, #8]
	ldr	fp, [sp, #56]
	cmp	r6, #0
	it	eq
	moveq	r6, r7
	mov	r8, r0
	mov	r5, r6
	mov	r4, r6
.L63:
	ldrb	r3, [r4]	@ zero_extendqisi2
	cbnz	r3, .L66
.L64:
	cmp	r4, r5
	beq	.L67
	add	r3, r8, #1
	adds	r2, r6, r3
	subs	r2, r2, r4
	mov	r1, r4
	mov	r0, r5
	bl	memmove
.L67:
	add	r1, r5, r8
	subs	r1, r1, r4
	mov	r0, r7
	add	sp, sp, #20
	@ sp needed
	pop	{r4, r5, r6, r7, r8, r9, r10, fp, lr}
	b	m_str1ng_set_size
.L66:
	ldr	r1, [sp, #4]
	mov	r0, r4
	bl	strstr
	mov	r10, r0
	cmp	r0, #0
	beq	.L64
	cmp	r4, r5
	sub	r2, r0, r4
	beq	.L65
	mov	r1, r4
	mov	r0, r5
	str	r2, [sp, #12]
	bl	memmove
	ldr	r2, [sp, #12]
.L65:
	ldr	r1, [sp, #8]
	add	r5, r5, r2
	mov	r0, r5
	mov	r2, fp
	bl	memcpy
	add	r5, r5, fp
	add	r4, r10, r9
	b	.L63
	.size	m_str1ng_replace_all_str_1ge2, .-m_str1ng_replace_all_str_1ge2
	.section	.text.string_right,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	string_right, %function
string_right:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, r6, r7, lr}
	ldr	r6, [r0, #8]
	mov	r7, r1
	cmp	r6, #0
	it	eq
	moveq	r6, r0
	mov	r5, r0
	bl	string_size
	cmp	r0, r7
	bhi	.L73
	movs	r1, #0
	strb	r1, [r6]
.L74:
	mov	r0, r5
	pop	{r3, r4, r5, r6, r7, lr}
	b	m_str1ng_set_size
.L73:
	subs	r4, r0, r7
	adds	r1, r6, r7
	adds	r2, r4, #1
	mov	r0, r6
	bl	memmove
	mov	r1, r4
	b	.L74
	.size	string_right, .-string_right
	.section	.text.m_str1ng_replace_all_str_1lo2,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	m_str1ng_replace_all_str_1lo2, %function
m_str1ng_replace_all_str_1lo2:
	@ args = 4, pretend = 0, frame = 24
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, r8, r9, r10, fp, lr}
	sub	sp, sp, #28
	mov	r10, r0
	str	r3, [sp, #12]
	ldr	r3, [sp, #64]
	str	r1, [sp, #4]
	mov	r7, r2
	str	r3, [sp, #8]
	bl	string_size
	ldr	r3, [sp, #8]
	udiv	r1, r0, r7
	muls	r1, r3, r1
	mov	r4, r0
	adds	r1, r1, #1
	mov	r0, r10
	bl	m_str1ng_fit2size
	ldr	r3, [r10, #8]
	subs	r4, r4, #1
	mov	r8, r0
	add	r4, r4, r0
	cbz	r3, .L82
	ldr	r3, [r10, #4]
.L76:
	add	r9, r8, r3
	rsb	r3, r7, #1
	str	r3, [sp, #16]
	ldr	r3, [sp, #4]
	add	r3, r3, r7
	mov	r6, r9
	str	r3, [sp, #20]
.L77:
	cmp	r4, r8
	bcc	.L81
	ldr	r3, [sp, #16]
	adds	r5, r4, r3
.L83:
	cmp	r8, r5
	mov	fp, r5
	bls	.L79
.L81:
	mov	r1, r6
	sub	r2, r9, r6
	adds	r0, r4, #1
	bl	memmove
	sub	r1, r4, r8
	add	r1, r1, r9
	subs	r1, r1, r6
	adds	r1, r1, #1
	movs	r3, #0
	mov	r0, r10
	strb	r3, [r8, r1]
	add	sp, sp, #28
	@ sp needed
	pop	{r4, r5, r6, r7, r8, r9, r10, fp, lr}
	b	m_str1ng_set_size
.L82:
	movs	r3, #7
	b	.L76
.L79:
	ldr	r3, [sp, #4]
	ldrb	r1, [fp]	@ zero_extendqisi2
	ldrb	r2, [r3]	@ zero_extendqisi2
	cmp	r1, r2
	add	r5, r5, #-1
	bne	.L83
	ldr	r3, [sp, #20]
	ldrb	r1, [r5, r7]	@ zero_extendqisi2
	ldrb	r2, [r3, #-1]	@ zero_extendqisi2
	cmp	r1, r2
	bne	.L83
	ldr	r1, [sp, #4]
	mov	r2, r7
	mov	r0, fp
	bl	memcmp
	cmp	r0, #0
	bne	.L83
	adds	r2, r7, r5
	subs	r2, r4, r2
	subs	r6, r6, r2
	add	r1, fp, r7
	mov	r0, r6
	bl	memmove
	ldr	r3, [sp, #8]
	ldr	r1, [sp, #12]
	subs	r6, r6, r3
	mov	r2, r3
	mov	r0, r6
	bl	memcpy
	add	r4, fp, #-1
	b	.L77
	.size	m_str1ng_replace_all_str_1lo2, .-m_str1ng_replace_all_str_1lo2
	.section	.text.string_end_with_str_p,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	string_end_with_str_p, %function
string_end_with_str_p:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, lr}
	ldr	r6, [r0, #8]
	mov	r5, r1
	cmp	r6, #0
	it	eq
	moveq	r6, r0
	bl	string_size
	mov	r4, r0
	mov	r0, r5
	bl	strlen
	cmp	r4, r0
	mov	r2, r0
	bcc	.L87
	subs	r4, r4, r0
	adds	r1, r6, r4
	mov	r0, r5
	bl	memcmp
	clz	r0, r0
	lsrs	r0, r0, #5
.L86:
	pop	{r4, r5, r6, pc}
.L87:
	movs	r0, #0
	b	.L86
	.size	string_end_with_str_p, .-string_end_with_str_p
	.section	.text.m_str1ng_utf8_decode,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	m_str1ng_utf8_decode, %function
m_str1ng_utf8_decode:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	ldrb	r3, [r1]	@ zero_extendqisi2
	push	{r4, r5, lr}
	subs	r3, r3, #0
	mvn	r4, r0
	ldr	r5, [r2]
	uxtb	r4, r4
	it	ne
	movne	r3, #1
	clz	r4, r4
	rsbs	r3, r3, #0
	and	r3, r3, r5, lsl #6
	subs	r4, r4, #24
	movs	r5, #255
	lsrs	r5, r5, r4
	ands	r0, r0, r5
	orrs	r0, r0, r3
	ldr	r3, .L91
	str	r0, [r2]
	ldrb	r2, [r1]	@ zero_extendqisi2
	add	r3, r3, r4
	ldrb	r3, [r3, r2]	@ zero_extendqisi2
	strb	r3, [r1]
	pop	{r4, r5, pc}
.L92:
	.align	2
.L91:
	.word	.LANCHOR0
	.size	m_str1ng_utf8_decode, .-m_str1ng_utf8_decode
	.section	.text.string_left,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	string_left, %function
string_left:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, lr}
	mov	r5, r1
	mov	r4, r0
	bl	string_size
	cmp	r0, r5
	bls	.L93
	ldr	r3, [r4, #8]
	cmp	r3, #0
	it	eq
	moveq	r3, r4
	movs	r2, #0
	strb	r2, [r3, r5]
	mov	r1, r5
	mov	r0, r4
	pop	{r3, r4, r5, lr}
	b	m_str1ng_set_size
.L93:
	pop	{r3, r4, r5, pc}
	.size	string_left, .-string_left
	.section	.text.furi_string_alloc,"ax",%progbits
	.align	1
	.global	furi_string_alloc
	.syntax unified
	.thumb
	.thumb_func
	.type	furi_string_alloc, %function
furi_string_alloc:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, lr}
	movs	r0, #12
	bl	malloc
	movs	r2, #0
	str	r2, [r0, #8]
	strb	r2, [r0]
	strb	r2, [r0, #7]
	pop	{r3, pc}
	.size	furi_string_alloc, .-furi_string_alloc
	.section	.text.furi_string_alloc_set,"ax",%progbits
	.align	1
	.global	furi_string_alloc_set
	.syntax unified
	.thumb
	.thumb_func
	.type	furi_string_alloc_set, %function
furi_string_alloc_set:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, lr}
	mov	r5, r0
	movs	r0, #12
	bl	malloc
	movs	r3, #0
	mov	r4, r0
	str	r3, [r0, #8]
	strb	r3, [r0]
	strb	r3, [r0, #7]
	mov	r1, r5
	bl	string_set
	mov	r0, r4
	pop	{r3, r4, r5, pc}
	.size	furi_string_alloc_set, .-furi_string_alloc_set
	.section	.text.furi_string_alloc_set_str,"ax",%progbits
	.align	1
	.global	furi_string_alloc_set_str
	.syntax unified
	.thumb
	.thumb_func
	.type	furi_string_alloc_set_str, %function
furi_string_alloc_set_str:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, lr}
	mov	r5, r0
	movs	r0, #12
	bl	malloc
	movs	r3, #0
	mov	r4, r0
	str	r3, [r0, #8]
	strb	r3, [r0]
	strb	r3, [r0, #7]
	mov	r1, r5
	bl	string_set_str
	mov	r0, r4
	pop	{r3, r4, r5, pc}
	.size	furi_string_alloc_set_str, .-furi_string_alloc_set_str
	.section	.text.furi_string_alloc_vprintf,"ax",%progbits
	.align	1
	.global	furi_string_alloc_vprintf
	.syntax unified
	.thumb
	.thumb_func
	.type	furi_string_alloc_vprintf, %function
furi_string_alloc_vprintf:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, lr}
	mov	r5, r0
	movs	r0, #12
	mov	r6, r1
	bl	malloc
	movs	r3, #0
	mov	r4, r0
	str	r3, [r0, #8]
	strb	r3, [r0]
	strb	r3, [r0, #7]
	mov	r2, r6
	mov	r1, r5
	bl	string_vprintf
	mov	r0, r4
	pop	{r4, r5, r6, pc}
	.size	furi_string_alloc_vprintf, .-furi_string_alloc_vprintf
	.section	.text.furi_string_alloc_printf,"ax",%progbits
	.align	1
	.global	furi_string_alloc_printf
	.syntax unified
	.thumb
	.thumb_func
	.type	furi_string_alloc_printf, %function
furi_string_alloc_printf:
	@ args = 4, pretend = 16, frame = 8
	@ frame_needed = 0, uses_anonymous_args = 1
	push	{r0, r1, r2, r3}
	push	{r0, r1, r2, lr}
	add	r1, sp, #16
	ldr	r0, [r1], #4
	str	r1, [sp, #4]
	bl	furi_string_alloc_vprintf
	add	sp, sp, #12
	@ sp needed
	ldr	lr, [sp], #4
	add	sp, sp, #16
	bx	lr
	.size	furi_string_alloc_printf, .-furi_string_alloc_printf
	.section	.text.furi_string_alloc_move,"ax",%progbits
	.align	1
	.global	furi_string_alloc_move
	.syntax unified
	.thumb
	.thumb_func
	.type	furi_string_alloc_move, %function
furi_string_alloc_move:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, lr}
	mov	r4, r0
	movs	r0, #12
	bl	malloc
	ldr	r1, [r4, #4]	@ unaligned
	mov	r5, r0
	mov	r3, r0
	ldr	r0, [r4]	@ unaligned
	stmia	r3!, {r0, r1}
	ldr	r0, [r4, #8]	@ unaligned
	str	r0, [r3]
	mov	r0, r4
	bl	free
	mov	r0, r5
	pop	{r3, r4, r5, pc}
	.size	furi_string_alloc_move, .-furi_string_alloc_move
	.section	.text.furi_string_free,"ax",%progbits
	.align	1
	.global	furi_string_free
	.syntax unified
	.thumb
	.thumb_func
	.type	furi_string_free, %function
furi_string_free:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	mov	r4, r0
	bl	string_clear
	mov	r0, r4
	pop	{r4, lr}
	b	free
	.size	furi_string_free, .-furi_string_free
	.section	.text.furi_string_reserve,"ax",%progbits
	.align	1
	.global	furi_string_reserve
	.syntax unified
	.thumb
	.thumb_func
	.type	furi_string_reserve, %function
furi_string_reserve:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, r8, lr}
	mov	r5, r1
	mov	r4, r0
	bl	string_size
	add	r8, r0, #1
	cmp	r5, r8
	it	cc
	movcc	r5, r8
	cmp	r5, #7
	mov	r6, r0
	ldr	r0, [r4, #8]
	bhi	.L104
	cbz	r0, .L103
	mov	r1, r0
	mov	r2, r8
	mov	r0, r4
	bl	memcpy
	ldr	r0, [r4, #8]
	bl	free
	movs	r3, #0
	str	r3, [r4, #8]
	strb	r6, [r4, #7]
.L103:
	pop	{r4, r5, r6, r7, r8, pc}
.L104:
	mov	r1, r5
	bl	realloc
	mov	r7, r0
	cbnz	r0, .L106
	bl	abort
.L106:
	ldr	r3, [r4, #8]
	cbnz	r3, .L107
	mov	r2, r8
	mov	r1, r4
	bl	memcpy
	str	r6, [r4]
.L107:
	strd	r5, r7, [r4, #4]
	b	.L103
	.size	furi_string_reserve, .-furi_string_reserve
	.section	.text.furi_string_reset,"ax",%progbits
	.align	1
	.global	furi_string_reset
	.syntax unified
	.thumb
	.thumb_func
	.type	furi_string_reset, %function
furi_string_reset:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	mov	r4, r0
	bl	string_clear
	movs	r3, #0
	str	r3, [r4, #8]
	strb	r3, [r4]
	strb	r3, [r4, #7]
	pop	{r4, pc}
	.size	furi_string_reset, .-furi_string_reset
	.section	.text.furi_string_swap,"ax",%progbits
	.align	1
	.global	furi_string_swap
	.syntax unified
	.thumb
	.thumb_func
	.type	furi_string_swap, %function
furi_string_swap:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	ldr	r3, [r0]
	ldr	r2, [r1]
	str	r2, [r0]
	ldr	r2, [r1, #4]
	str	r3, [r1]
	ldr	r3, [r0, #4]
	str	r2, [r0, #4]
	ldr	r2, [r1, #8]
	str	r3, [r1, #4]
	ldr	r3, [r0, #8]
	str	r2, [r0, #8]
	str	r3, [r1, #8]
	bx	lr
	.size	furi_string_swap, .-furi_string_swap
	.section	.text.furi_string_move,"ax",%progbits
	.align	1
	.global	furi_string_move
	.syntax unified
	.thumb
	.thumb_func
	.type	furi_string_move, %function
furi_string_move:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, lr}
	mov	r4, r1
	mov	r5, r0
	bl	string_clear
	ldr	r3, [r4]	@ unaligned
	str	r3, [r5]	@ unaligned
	ldr	r3, [r4, #4]	@ unaligned
	str	r3, [r5, #4]	@ unaligned
	ldr	r3, [r4, #8]	@ unaligned
	str	r3, [r5, #8]	@ unaligned
	mov	r0, r4
	pop	{r3, r4, r5, lr}
	b	free
	.size	furi_string_move, .-furi_string_move
	.section	.text.furi_string_hash,"ax",%progbits
	.align	1
	.global	furi_string_hash
	.syntax unified
	.thumb
	.thumb_func
	.type	furi_string_hash, %function
furi_string_hash:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, r6, r7, lr}
	ldr	r5, [r0, #8]
	ldr	r6, .L131
	cmp	r5, #0
	it	eq
	moveq	r5, r0
	bl	string_size
	ldr	r3, .L131+4
	mov	r1, r5
	mov	r4, r0
.L116:
	cmp	r4, #7
	add	r1, r1, #8
	bhi	.L117
	bic	r2, r0, #7
	lsls	r6, r0, #29
	lsr	r1, r0, #3
	add	r2, r2, r5
	bpl	.L118
	ldr	r1, [r5, r1, lsl #3]
	eors	r1, r1, r3
	ldr	r3, .L131
	adds	r2, r2, #4
	muls	r3, r1, r3
.L118:
	lsls	r4, r0, #30
	itttt	mi
	ldrhmi	r1, [r2], #2
	eormi	r1, r1, r3
	ldrmi	r3, .L131
	mulmi	r3, r1, r3
	lsls	r1, r0, #31
	itttt	mi
	ldrbmi	r2, [r2]	@ zero_extendqisi2
	eormi	r2, r2, r3
	ldrmi	r3, .L131
	mulmi	r3, r2, r3
	eor	r0, r3, r3, lsr #16
	pop	{r3, r4, r5, r6, r7, pc}
.L117:
	ldrd	r7, r2, [r1, #-8]
	eor	r2, r2, r7, ror #27
	eors	r2, r2, r3
	mul	r3, r6, r2
	subs	r4, r4, #8
	b	.L116
.L132:
	.align	2
.L131:
	.word	709607
	.word	-2128831035
	.size	furi_string_hash, .-furi_string_hash
	.section	.text.furi_string_get_char,"ax",%progbits
	.align	1
	.global	furi_string_get_char
	.syntax unified
	.thumb
	.thumb_func
	.type	furi_string_get_char, %function
furi_string_get_char:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	ldr	r3, [r0, #8]
	cmp	r3, #0
	it	eq
	moveq	r3, r0
	ldrb	r0, [r3, r1]	@ zero_extendqisi2
	bx	lr
	.size	furi_string_get_char, .-furi_string_get_char
	.section	.text.furi_string_get_cstr,"ax",%progbits
	.align	1
	.global	furi_string_get_cstr
	.syntax unified
	.thumb
	.thumb_func
	.type	furi_string_get_cstr, %function
furi_string_get_cstr:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	ldr	r3, [r0, #8]
	cmp	r3, #0
	it	ne
	movne	r0, r3
	bx	lr
	.size	furi_string_get_cstr, .-furi_string_get_cstr
	.section	.text.furi_string_set,"ax",%progbits
	.align	1
	.global	furi_string_set
	.syntax unified
	.thumb
	.thumb_func
	.type	furi_string_set, %function
furi_string_set:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	b	string_set
	.size	furi_string_set, .-furi_string_set
	.section	.text.furi_string_set_str,"ax",%progbits
	.align	1
	.global	furi_string_set_str
	.syntax unified
	.thumb
	.thumb_func
	.type	furi_string_set_str, %function
furi_string_set_str:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	b	string_set_str
	.size	furi_string_set_str, .-furi_string_set_str
	.section	.text.furi_string_set_strn,"ax",%progbits
	.align	1
	.global	furi_string_set_strn
	.syntax unified
	.thumb
	.thumb_func
	.type	furi_string_set_strn, %function
furi_string_set_strn:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, r6, r7, lr}
	mov	r5, r0
	mov	r0, r1
	mov	r4, r2
	mov	r6, r1
	bl	strlen
	cmp	r4, r0
	it	cs
	movcs	r4, r0
	adds	r1, r4, #1
	mov	r0, r5
	bl	m_str1ng_fit2size
	mov	r1, r6
	mov	r7, r0
	mov	r2, r4
	bl	memcpy
	movs	r3, #0
	strb	r3, [r7, r4]
	mov	r1, r4
	mov	r0, r5
	pop	{r3, r4, r5, r6, r7, lr}
	b	m_str1ng_set_size
	.size	furi_string_set_strn, .-furi_string_set_strn
	.section	.text.furi_string_set_char,"ax",%progbits
	.align	1
	.global	furi_string_set_char
	.syntax unified
	.thumb
	.thumb_func
	.type	furi_string_set_char, %function
furi_string_set_char:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	ldr	r3, [r0, #8]
	cmp	r3, #0
	it	eq
	moveq	r3, r0
	strb	r2, [r3, r1]
	bx	lr
	.size	furi_string_set_char, .-furi_string_set_char
	.section	.text.furi_string_cmp,"ax",%progbits
	.align	1
	.global	furi_string_cmp
	.syntax unified
	.thumb
	.thumb_func
	.type	furi_string_cmp, %function
furi_string_cmp:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	ldr	r3, [r0, #8]
	ldr	r2, [r1, #8]
	cmp	r3, #0
	it	ne
	movne	r0, r3
	cmp	r2, #0
	it	ne
	movne	r1, r2
	b	strcmp
	.size	furi_string_cmp, .-furi_string_cmp
	.section	.text.furi_string_cmp_str,"ax",%progbits
	.align	1
	.global	furi_string_cmp_str
	.syntax unified
	.thumb
	.thumb_func
	.type	furi_string_cmp_str, %function
furi_string_cmp_str:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	ldr	r3, [r0, #8]
	cmp	r3, #0
	it	ne
	movne	r0, r3
	b	strcmp
	.size	furi_string_cmp_str, .-furi_string_cmp_str
	.section	.text.furi_string_cmpi,"ax",%progbits
	.align	1
	.global	furi_string_cmpi
	.syntax unified
	.thumb
	.thumb_func
	.type	furi_string_cmpi, %function
furi_string_cmpi:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	ldr	r3, [r1, #8]
	cmp	r3, #0
	it	ne
	movne	r1, r3
	b	string_cmpi_str
	.size	furi_string_cmpi, .-furi_string_cmpi
	.section	.text.furi_string_cmpi_str,"ax",%progbits
	.align	1
	.global	furi_string_cmpi_str
	.syntax unified
	.thumb
	.thumb_func
	.type	furi_string_cmpi_str, %function
furi_string_cmpi_str:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	b	string_cmpi_str
	.size	furi_string_cmpi_str, .-furi_string_cmpi_str
	.section	.text.furi_string_search,"ax",%progbits
	.align	1
	.global	furi_string_search
	.syntax unified
	.thumb
	.thumb_func
	.type	furi_string_search, %function
furi_string_search:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	ldr	r3, [r1, #8]
	cmp	r3, #0
	it	ne
	movne	r1, r3
	b	string_search_str
	.size	furi_string_search, .-furi_string_search
	.section	.text.furi_string_search_str,"ax",%progbits
	.align	1
	.global	furi_string_search_str
	.syntax unified
	.thumb
	.thumb_func
	.type	furi_string_search_str, %function
furi_string_search_str:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	b	string_search_str
	.size	furi_string_search_str, .-furi_string_search_str
	.section	.text.furi_string_equal,"ax",%progbits
	.align	1
	.global	furi_string_equal
	.syntax unified
	.thumb
	.thumb_func
	.type	furi_string_equal, %function
furi_string_equal:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, lr}
	mov	r4, r1
	mov	r5, r0
	bl	string_size
	mov	r6, r0
	mov	r0, r4
	bl	string_size
	cmp	r6, r0
	bne	.L157
	ldr	r3, [r5, #8]
	ldr	r2, [r4, #8]
	cmp	r3, #0
	ite	ne
	movne	r0, r3
	moveq	r0, r5
	cmp	r2, #0
	ite	ne
	movne	r1, r2
	moveq	r1, r4
	bl	strcmp
	clz	r0, r0
	lsrs	r0, r0, #5
.L154:
	pop	{r4, r5, r6, pc}
.L157:
	movs	r0, #0
	b	.L154
	.size	furi_string_equal, .-furi_string_equal
	.section	.text.furi_string_equal_str,"ax",%progbits
	.align	1
	.global	furi_string_equal_str
	.syntax unified
	.thumb
	.thumb_func
	.type	furi_string_equal_str, %function
furi_string_equal_str:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, lr}
	ldr	r3, [r0, #8]
	cmp	r3, #0
	it	ne
	movne	r0, r3
	bl	strcmp
	clz	r0, r0
	lsrs	r0, r0, #5
	pop	{r3, pc}
	.size	furi_string_equal_str, .-furi_string_equal_str
@ void furi_string_push_back(FuriString* v, char c)
@
@ There is nearly always room for one more character. That case is done here without a call.
@
@ string_t: size at 0, capacity at 4, pointer at 8. With pointer = NULL the text itself is in
@ the first 7 bytes and its size in byte 7.
@
@ r0 v   r1 c   r2 text, later its end   r3 size + 2   r12 capacity
	.section	.text.furi_string_push_back,"ax",%progbits
	.p2align	3
	.global	furi_string_push_back
	.syntax unified
	.thumb
	.thumb_func
	.type	furi_string_push_back, %function
furi_string_push_back:
	ldr	r2, [r0, #8]
	cbz	r2, .Lpush_back_short
	ldrd	r3, ip, [r0]
	adds	r3, r3, #2
	cmp	r3, ip
	bhi	.Lpush_back_grow
	add	r2, r2, r3
	strb	r1, [r2, #-2]
	movs	r1, #0
	strb	r1, [r2, #-1]
	subs	r3, r3, #1
	str	r3, [r0]
	bx	lr

.Lpush_back_short:
	ldrb	r3, [r0, #7]
	adds	r3, r3, #2
	cmp	r3, #7
	bhi	.Lpush_back_grow
	adds	r2, r0, r3
	strb	r1, [r2, #-2]
	movs	r1, #0
	strb	r1, [r2, #-1]
	subs	r3, r3, #1
	strb	r3, [r0, #7]
	bx	lr

.Lpush_back_grow:
	push	{r0, r1, r3, lr}	@ as much stack as the compiled version
	mov	r1, r3
	bl	m_str1ng_fit2size
	pop	{r1, r2, r3, lr}	@ v, c, size + 2
	add	r0, r0, r3
	strb	r2, [r0, #-2]
	movs	r2, #0
	strb	r2, [r0, #-1]
	subs	r3, r3, #1
	str	r3, [r1]		@ after growing, the text is never inside of v
	bx	lr
	.size	furi_string_push_back, .-furi_string_push_back
	.section	.text.furi_string_size,"ax",%progbits
	.align	1
	.global	furi_string_size
	.syntax unified
	.thumb
	.thumb_func
	.type	furi_string_size, %function
furi_string_size:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	b	string_size
	.size	furi_string_size, .-furi_string_size
	.section	.text.furi_string_printf,"ax",%progbits
	.align	1
	.global	furi_string_printf
	.syntax unified
	.thumb
	.thumb_func
	.type	furi_string_printf, %function
furi_string_printf:
	@ args = 4, pretend = 12, frame = 8
	@ frame_needed = 0, uses_anonymous_args = 1
	push	{r1, r2, r3}
	push	{r0, r1, lr}
	add	r2, sp, #12
	ldr	r1, [r2], #4
	str	r2, [sp, #4]
	bl	string_vprintf
	add	sp, sp, #8
	@ sp needed
	ldr	lr, [sp], #4
	add	sp, sp, #12
	bx	lr
	.size	furi_string_printf, .-furi_string_printf
	.section	.text.furi_string_vprintf,"ax",%progbits
	.align	1
	.global	furi_string_vprintf
	.syntax unified
	.thumb
	.thumb_func
	.type	furi_string_vprintf, %function
furi_string_vprintf:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	b	string_vprintf
	.size	furi_string_vprintf, .-furi_string_vprintf
	.section	.text.furi_string_cat_vprintf,"ax",%progbits
	.align	1
	.global	furi_string_cat_vprintf
	.syntax unified
	.thumb
	.thumb_func
	.type	furi_string_cat_vprintf, %function
furi_string_cat_vprintf:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, r6, r7, lr}
	mov	r6, r0
	mov	r5, r1
	mov	r7, r2
	bl	furi_string_alloc
	mov	r2, r7
	mov	r1, r5
	mov	r4, r0
	bl	string_vprintf
	mov	r1, r4
	mov	r5, r0
	mov	r0, r6
	bl	string_cat
	mov	r0, r4
	bl	furi_string_free
	mov	r0, r5
	pop	{r3, r4, r5, r6, r7, pc}
	.size	furi_string_cat_vprintf, .-furi_string_cat_vprintf
	.section	.text.furi_string_cat_printf,"ax",%progbits
	.align	1
	.global	furi_string_cat_printf
	.syntax unified
	.thumb
	.thumb_func
	.type	furi_string_cat_printf, %function
furi_string_cat_printf:
	@ args = 4, pretend = 12, frame = 8
	@ frame_needed = 0, uses_anonymous_args = 1
	push	{r1, r2, r3}
	push	{r0, r1, lr}
	add	r2, sp, #12
	ldr	r1, [r2], #4
	str	r2, [sp, #4]
	bl	furi_string_cat_vprintf
	add	sp, sp, #8
	@ sp needed
	ldr	lr, [sp], #4
	add	sp, sp, #12
	bx	lr
	.size	furi_string_cat_printf, .-furi_string_cat_printf
	.section	.text.furi_string_empty,"ax",%progbits
	.align	1
	.global	furi_string_empty
	.syntax unified
	.thumb
	.thumb_func
	.type	furi_string_empty, %function
furi_string_empty:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, lr}
	bl	string_size
	clz	r0, r0
	lsrs	r0, r0, #5
	pop	{r3, pc}
	.size	furi_string_empty, .-furi_string_empty
	.section	.text.furi_string_replace_at,"ax",%progbits
	.align	1
	.global	furi_string_replace_at
	.syntax unified
	.thumb
	.thumb_func
	.type	furi_string_replace_at, %function
furi_string_replace_at:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, r6, r7, r8, r9, r10, fp, lr}
	mov	r4, r0
	mov	r0, r3
	mov	r5, r2
	mov	r6, r1
	mov	r9, r3
	bl	strlen
	mov	r7, r0
	mov	r0, r4
	bl	string_size
	cmp	r5, r7
	mov	fp, r0
	beq	.L172
	add	r10, r7, r0
	sub	r10, r10, r5
	add	r1, r10, #1
	mov	r0, r4
	bl	m_str1ng_fit2size
	rsb	r2, r5, #1
	mov	r8, r0
	subs	r2, r2, r6
	add	r5, r5, r6
	adds	r0, r6, r7
	add	r2, r2, fp
	add	r1, r8, r5
	add	r0, r0, r8
	bl	memmove
	mov	r0, r4
	mov	r1, r10
	bl	m_str1ng_set_size
	mov	r4, r8
.L173:
	mov	r2, r7
	mov	r1, r9
	adds	r0, r4, r6
	pop	{r3, r4, r5, r6, r7, r8, r9, r10, fp, lr}
	b	memcpy
.L172:
	ldr	r3, [r4, #8]
	cmp	r3, #0
	it	ne
	movne	r4, r3
	b	.L173
	.size	furi_string_replace_at, .-furi_string_replace_at
	.section	.text.furi_string_replace,"ax",%progbits
	.align	1
	.global	furi_string_replace
	.syntax unified
	.thumb
	.thumb_func
	.type	furi_string_replace, %function
furi_string_replace:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	push	{r4, r5}
	ldr	r4, [r1, #8]
	ldr	r5, [r2, #8]
	cmp	r4, #0
	it	ne
	movne	r1, r4
	cmp	r5, #0
	it	ne
	movne	r2, r5
	pop	{r4, r5}
	b	string_replace_str
	.size	furi_string_replace, .-furi_string_replace
	.section	.text.furi_string_replace_str,"ax",%progbits
	.align	1
	.global	furi_string_replace_str
	.syntax unified
	.thumb
	.thumb_func
	.type	furi_string_replace_str, %function
furi_string_replace_str:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	b	string_replace_str
	.size	furi_string_replace_str, .-furi_string_replace_str
	.section	.text.furi_string_replace_all_str,"ax",%progbits
	.align	1
	.global	furi_string_replace_all_str
	.syntax unified
	.thumb
	.thumb_func
	.type	furi_string_replace_all_str, %function
furi_string_replace_all_str:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r2, r4, r5, r6, r7, lr}
	mov	r7, r0
	mov	r0, r1
	mov	r6, r2
	mov	r4, r1
	bl	strlen
	mov	r5, r0
	mov	r0, r6
	bl	strlen
	cmp	r5, r0
	str	r0, [sp]
	mov	r3, r6
	mov	r2, r5
	mov	r1, r4
	mov	r0, r7
	bcc	.L181
	bl	m_str1ng_replace_all_str_1ge2
.L180:
	add	sp, sp, #12
	@ sp needed
	pop	{r4, r5, r6, r7, pc}
.L181:
	bl	m_str1ng_replace_all_str_1lo2
	b	.L180
	.size	furi_string_replace_all_str, .-furi_string_replace_all_str
	.section	.text.furi_string_replace_all,"ax",%progbits
	.align	1
	.global	furi_string_replace_all
	.syntax unified
	.thumb
	.thumb_func
	.type	furi_string_replace_all, %function
furi_string_replace_all:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r2, r4, r5, r6, r7, lr}
	mov	r7, r0
	mov	r0, r1
	mov	r5, r2
	mov	r4, r1
	bl	string_size
	mov	r6, r0
	mov	r0, r5
	bl	string_size
	cmp	r6, r0
	ldr	r1, [r4, #8]
	ldr	r3, [r5, #8]
	str	r0, [sp]
	bcc	.L184
	cmp	r3, #0
	it	eq
	moveq	r3, r5
	mov	r2, r6
	cmp	r1, #0
	it	eq
	moveq	r1, r4
	mov	r0, r7
	bl	m_str1ng_replace_all_str_1ge2
.L183:
	add	sp, sp, #12
	@ sp needed
	pop	{r4, r5, r6, r7, pc}
.L184:
	cmp	r3, #0
	it	eq
	moveq	r3, r5
	mov	r2, r6
	cmp	r1, #0
	it	eq
	moveq	r1, r4
	mov	r0, r7
	bl	m_str1ng_replace_all_str_1lo2
	b	.L183
	.size	furi_string_replace_all, .-furi_string_replace_all
	.section	.text.furi_string_start_with,"ax",%progbits
	.align	1
	.global	furi_string_start_with
	.syntax unified
	.thumb
	.thumb_func
	.type	furi_string_start_with, %function
furi_string_start_with:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	ldr	r3, [r1, #8]
	ldr	r2, [r0, #8]
	cmp	r3, #0
	it	eq
	moveq	r3, r1
	cmp	r2, #0
	it	eq
	moveq	r2, r0
	subs	r3, r3, #1
	subs	r2, r2, #1
.L201:
	ldrb	r1, [r3, #1]!	@ zero_extendqisi2
	cbnz	r1, .L203
	movs	r0, #1
	bx	lr
.L203:
	ldrb	r0, [r2, #1]!	@ zero_extendqisi2
	cmp	r0, r1
	beq	.L201
	movs	r0, #0
	bx	lr
	.size	furi_string_start_with, .-furi_string_start_with
	.section	.text.furi_string_start_with_str,"ax",%progbits
	.align	1
	.global	furi_string_start_with_str
	.syntax unified
	.thumb
	.thumb_func
	.type	furi_string_start_with_str, %function
furi_string_start_with_str:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	ldr	r3, [r0, #8]
	cmp	r3, #0
	it	eq
	moveq	r3, r0
	subs	r1, r1, #1
	subs	r3, r3, #1
.L207:
	ldrb	r2, [r1, #1]!	@ zero_extendqisi2
	cbnz	r2, .L209
	movs	r0, #1
	bx	lr
.L209:
	ldrb	r0, [r3, #1]!	@ zero_extendqisi2
	cmp	r0, r2
	beq	.L207
	movs	r0, #0
	bx	lr
	.size	furi_string_start_with_str, .-furi_string_start_with_str
	.section	.text.furi_string_end_with,"ax",%progbits
	.align	1
	.global	furi_string_end_with
	.syntax unified
	.thumb
	.thumb_func
	.type	furi_string_end_with, %function
furi_string_end_with:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	ldr	r3, [r1, #8]
	cmp	r3, #0
	it	ne
	movne	r1, r3
	b	string_end_with_str_p
	.size	furi_string_end_with, .-furi_string_end_with
	.section	.text.furi_string_end_with_str,"ax",%progbits
	.align	1
	.global	furi_string_end_with_str
	.syntax unified
	.thumb
	.thumb_func
	.type	furi_string_end_with_str, %function
furi_string_end_with_str:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	b	string_end_with_str_p
	.size	furi_string_end_with_str, .-furi_string_end_with_str
	.section	.text.furi_string_end_withi_str,"ax",%progbits
	.align	1
	.global	furi_string_end_withi_str
	.syntax unified
	.thumb
	.thumb_func
	.type	furi_string_end_withi_str, %function
furi_string_end_withi_str:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, lr}
	mov	r4, r0
	mov	r0, r1
	mov	r5, r1
	bl	strlen
	mov	r6, r0
	mov	r0, r4
	bl	string_size
	cmp	r6, r0
	bhi	.L217
	ldr	r3, [r4, #8]
	subs	r0, r0, r6
	cmp	r3, #0
	it	ne
	movne	r4, r3
	mov	r1, r5
	add	r0, r0, r4
	bl	strcasecmp
	clz	r0, r0
	lsrs	r0, r0, #5
.L215:
	pop	{r4, r5, r6, pc}
.L217:
	movs	r0, #0
	b	.L215
	.size	furi_string_end_withi_str, .-furi_string_end_withi_str
	.section	.text.furi_string_end_withi,"ax",%progbits
	.align	1
	.global	furi_string_end_withi
	.syntax unified
	.thumb
	.thumb_func
	.type	furi_string_end_withi, %function
furi_string_end_withi:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	ldr	r3, [r1, #8]
	cmp	r3, #0
	it	ne
	movne	r1, r3
	b	furi_string_end_withi_str
	.size	furi_string_end_withi, .-furi_string_end_withi
	.section	.text.furi_string_search_char,"ax",%progbits
	.align	1
	.global	furi_string_search_char
	.syntax unified
	.thumb
	.thumb_func
	.type	furi_string_search_char, %function
furi_string_search_char:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	ldr	r4, [r0, #8]
	cmp	r4, #0
	it	eq
	moveq	r4, r0
	adds	r0, r4, r2
	bl	strchr
	cbz	r0, .L225
	subs	r0, r0, r4
.L222:
	pop	{r4, pc}
.L225:
	mov	r0, #-1
	b	.L222
	.size	furi_string_search_char, .-furi_string_search_char
	.section	.text.furi_string_search_rchar,"ax",%progbits
	.align	1
	.global	furi_string_search_rchar
	.syntax unified
	.thumb
	.thumb_func
	.type	furi_string_search_rchar, %function
furi_string_search_rchar:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	ldr	r4, [r0, #8]
	cmp	r4, #0
	it	eq
	moveq	r4, r0
	adds	r0, r4, r2
	bl	strrchr
	cbz	r0, .L229
	subs	r0, r0, r4
.L226:
	pop	{r4, pc}
.L229:
	mov	r0, #-1
	b	.L226
	.size	furi_string_search_rchar, .-furi_string_search_rchar
	.section	.text.furi_string_left,"ax",%progbits
	.align	1
	.global	furi_string_left
	.syntax unified
	.thumb
	.thumb_func
	.type	furi_string_left, %function
furi_string_left:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	b	string_left
	.size	furi_string_left, .-furi_string_left
	.section	.text.furi_string_right,"ax",%progbits
	.align	1
	.global	furi_string_right
	.syntax unified
	.thumb
	.thumb_func
	.type	furi_string_right, %function
furi_string_right:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	b	string_right
	.size	furi_string_right, .-furi_string_right
	.section	.text.furi_string_mid,"ax",%progbits
	.align	1
	.global	furi_string_mid
	.syntax unified
	.thumb
	.thumb_func
	.type	furi_string_mid, %function
furi_string_mid:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, lr}
	mov	r4, r0
	mov	r5, r2
	bl	string_right
	mov	r1, r5
	mov	r0, r4
	pop	{r3, r4, r5, lr}
	b	string_left
	.size	furi_string_mid, .-furi_string_mid
	.section	.text.furi_string_trim,"ax",%progbits
	.align	1
	.global	furi_string_trim
	.syntax unified
	.thumb
	.thumb_func
	.type	furi_string_trim, %function
furi_string_trim:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, r6, r7, lr}
	ldr	r5, [r0, #8]
	mov	r6, r0
	mov	r7, r1
	cmp	r5, #0
	it	eq
	moveq	r5, r0
	bl	string_size
	mov	r4, r0
.L237:
	cbz	r4, .L235
	subs	r1, r4, #1
	subs	r3, r7, #1
	ldrb	r0, [r5, r1]	@ zero_extendqisi2
	mov	ip, r3
.L236:
	ldrb	r2, [r3, #1]!	@ zero_extendqisi2
	cbnz	r2, .L238
	mov	r3, r5
	b	.L241
.L238:
	cmp	r0, r2
	bne	.L236
	mov	r4, r1
	b	.L237
.L242:
	cmp	r7, r2
	bne	.L240
.L241:
	mov	r1, r3
	ldrb	r7, [r3], #1	@ zero_extendqisi2
	mov	r0, ip
.L240:
	ldrb	r2, [r0, #1]!	@ zero_extendqisi2
	cmp	r2, #0
	bne	.L242
	subs	r3, r1, r5
	subs	r4, r4, r3
	mov	r2, r4
	mov	r0, r5
	bl	memmove
.L235:
	movs	r3, #0
	strb	r3, [r5, r4]
	mov	r1, r4
	mov	r0, r6
	pop	{r3, r4, r5, r6, r7, lr}
	b	m_str1ng_set_size
	.size	furi_string_trim, .-furi_string_trim
	.section	.text.furi_string_cat,"ax",%progbits
	.align	1
	.global	furi_string_cat
	.syntax unified
	.thumb
	.thumb_func
	.type	furi_string_cat, %function
furi_string_cat:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	b	string_cat
	.size	furi_string_cat, .-furi_string_cat
	.section	.text.furi_string_cat_str,"ax",%progbits
	.align	1
	.global	furi_string_cat_str
	.syntax unified
	.thumb
	.thumb_func
	.type	furi_string_cat_str, %function
furi_string_cat_str:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	b	string_cat_str
	.size	furi_string_cat_str, .-furi_string_cat_str
	.section	.text.furi_string_set_n,"ax",%progbits
	.align	1
	.global	furi_string_set_n
	.syntax unified
	.thumb
	.thumb_func
	.type	furi_string_set_n, %function
furi_string_set_n:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, r8, lr}
	mov	r6, r0
	mov	r0, r1
	mov	r7, r2
	mov	r8, r3
	mov	r5, r1
	bl	string_size
	subs	r4, r0, r7
	cmp	r4, r8
	it	cs
	movcs	r4, r8
	adds	r1, r4, #1
	mov	r0, r6
	bl	m_str1ng_fit2size
	ldr	r3, [r5, #8]
	cmp	r3, #0
	it	ne
	movne	r5, r3
	mov	r8, r0
	adds	r1, r5, r7
	mov	r2, r4
	bl	memmove
	movs	r3, #0
	strb	r3, [r8, r4]
	mov	r1, r4
	mov	r0, r6
	pop	{r4, r5, r6, r7, r8, lr}
	b	m_str1ng_set_size
	.size	furi_string_set_n, .-furi_string_set_n
	.section	.text.furi_string_utf8_length,"ax",%progbits
	.align	1
	.global	furi_string_utf8_length
	.syntax unified
	.thumb
	.thumb_func
	.type	furi_string_utf8_length, %function
furi_string_utf8_length:
	@ args = 0, pretend = 0, frame = 8
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r2, r4, r5, lr}
	ldr	r5, [r0, #8]
	movs	r4, #0
	cmp	r5, #0
	it	eq
	moveq	r5, r0
	strb	r4, [sp, #3]
	str	r4, [sp, #4]
	subs	r5, r5, #1
.L258:
	ldrb	r0, [r5, #1]!	@ zero_extendqisi2
	cbnz	r0, .L260
.L256:
	mov	r0, r4
	add	sp, sp, #12
	@ sp needed
	pop	{r4, r5, pc}
.L260:
	add	r2, sp, #4
	add	r1, sp, #3
	bl	m_str1ng_utf8_decode
	ldrb	r3, [sp, #3]	@ zero_extendqisi2
	cmp	r3, #32
	beq	.L261
	cmp	r3, #0
	it	eq
	addeq	r4, r4, #1
	b	.L258
.L261:
	mov	r4, #-1
	b	.L256
	.size	furi_string_utf8_length, .-furi_string_utf8_length
	.section	.text.furi_string_utf8_push,"ax",%progbits
	.align	1
	.global	furi_string_utf8_push
	.syntax unified
	.thumb
	.thumb_func
	.type	furi_string_utf8_push, %function
furi_string_utf8_push:
	@ args = 0, pretend = 0, frame = 8
	@ frame_needed = 0, uses_anonymous_args = 0
	cmp	r1, #127
	push	{r0, r1, r4, lr}
	uxtb	r2, r1
	bhi	.L263
	movs	r3, #0
	strb	r2, [sp]
	strb	r3, [sp, #1]
.L264:
	mov	r1, sp
	bl	string_cat_str
	add	sp, sp, #8
	@ sp needed
	pop	{r4, pc}
.L263:
	and	r2, r2, #63
	cmp	r1, #2048
	ubfx	r3, r1, #6, #8
	orr	r2, r2, #128
	bcs	.L265
	orn	r3, r3, #63
	strb	r3, [sp]
	movs	r3, #0
	strb	r2, [sp, #1]
	strb	r3, [sp, #2]
	b	.L264
.L265:
	and	r3, r3, #63
	cmp	r1, #65536
	ubfx	r4, r1, #12, #8
	orr	r3, r3, #128
	bcs	.L266
	orn	r4, r4, #31
	strb	r3, [sp, #1]
	movs	r3, #0
	strb	r4, [sp]
	strb	r2, [sp, #2]
	strb	r3, [sp, #3]
	b	.L264
.L266:
	lsrs	r1, r1, #18
	and	r4, r4, #63
	orn	r1, r1, #15
	orn	r4, r4, #127
	strb	r3, [sp, #2]
	movs	r3, #0
	strb	r1, [sp]
	strb	r4, [sp, #1]
	strb	r2, [sp, #3]
	strb	r3, [sp, #4]
	b	.L264
	.size	furi_string_utf8_push, .-furi_string_utf8_push
	.section	.text.furi_string_utf8_decode,"ax",%progbits
	.align	1
	.global	furi_string_utf8_decode
	.syntax unified
	.thumb
	.thumb_func
	.type	furi_string_utf8_decode, %function
furi_string_utf8_decode:
	@ args = 0, pretend = 0, frame = 8
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r2, r4, r5, lr}
	ldr	r3, [r2]
	str	r3, [sp, #4]
	ldrb	r3, [r1]	@ zero_extendqisi2
	cmp	r3, #3
	itte	ls
	lslls	r3, r3, #3
	uxtbls	r3, r3
	movhi	r3, #32
	mov	r5, r1
	mov	r4, r2
	add	r1, sp, #3
	add	r2, sp, #4
	strb	r3, [sp, #3]
	bl	m_str1ng_utf8_decode
	ldrb	r3, [sp, #3]	@ zero_extendqisi2
	cmp	r3, #24
	itet	ls
	ldrls	r2, .L272
	movhi	r3, #4
	ldrbls	r3, [r2, r3]	@ zero_extendqisi2
	strb	r3, [r5]
	ldr	r3, [sp, #4]
	str	r3, [r4]
	add	sp, sp, #12
	@ sp needed
	pop	{r4, r5, pc}
.L273:
	.align	2
.L272:
	.word	CSWTCH.47
	.size	furi_string_utf8_decode, .-furi_string_utf8_decode
	.section	.rodata.CSWTCH.47,"a"
	.type	CSWTCH.47, %object
	.size	CSWTCH.47, 25
CSWTCH.47:
	.byte	0
	.byte	4
	.byte	4
	.byte	4
	.byte	4
	.byte	4
	.byte	4
	.byte	4
	.byte	1
	.byte	4
	.byte	4
	.byte	4
	.byte	4
	.byte	4
	.byte	4
	.byte	4
	.byte	2
	.byte	4
	.byte	4
	.byte	4
	.byte	4
	.byte	4
	.byte	4
	.byte	4
	.byte	3
	.section	.rodata
	.set	.LANCHOR0,. + 0
.LC0:
	.ascii	"\000 \010\020\030    \000       \010       \020    "
	.ascii	"          \000"
