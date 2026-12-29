@ Main firmware build of lib/mjs/common/mg_str.c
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
	.file	"mg_str.c"
	.text
	.section	.text.mg_mk_str,"ax",%progbits
	.align	1
	.weak	mg_mk_str
	.syntax unified
	.thumb
	.thumb_func
	.type	mg_mk_str, %function
mg_mk_str:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, lr}
	mov	r5, r0
	mov	r4, r1
	mov	r0, r1
	cbz	r1, .L2
	bl	strlen
.L2:
	strd	r4, r0, [r5]
	mov	r0, r5
	pop	{r3, r4, r5, pc}
	.size	mg_mk_str, .-mg_mk_str
	.section	.text.mg_mk_str_n,"ax",%progbits
	.align	1
	.weak	mg_mk_str_n
	.syntax unified
	.thumb
	.thumb_func
	.type	mg_mk_str_n, %function
mg_mk_str_n:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	strd	r1, r2, [r0]
	bx	lr
	.size	mg_mk_str_n, .-mg_mk_str_n
	.section	.text.mg_vcmp,"ax",%progbits
	.align	1
	.weak	mg_vcmp
	.syntax unified
	.thumb
	.thumb_func
	.type	mg_vcmp, %function
mg_vcmp:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, r6, r7, lr}
	mov	r5, r0
	mov	r0, r1
	mov	r6, r1
	bl	strlen
	ldr	r7, [r5, #4]
	cmp	r0, r7
	mov	r2, r0
	mov	r4, r0
	it	cs
	movcs	r2, r7
	ldr	r0, [r5]
	mov	r1, r6
	bl	strncmp
	cbnz	r0, .L5
	subs	r0, r7, r4
.L5:
	pop	{r3, r4, r5, r6, r7, pc}
	.size	mg_vcmp, .-mg_vcmp
	.section	.text.mg_vcasecmp,"ax",%progbits
	.align	1
	.weak	mg_vcasecmp
	.syntax unified
	.thumb
	.thumb_func
	.type	mg_vcasecmp, %function
mg_vcasecmp:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, r6, r7, lr}
	mov	r5, r0
	mov	r0, r1
	mov	r6, r1
	bl	strlen
	ldr	r7, [r5, #4]
	cmp	r0, r7
	mov	r2, r0
	mov	r4, r0
	it	cs
	movcs	r2, r7
	ldr	r0, [r5]
	mov	r1, r6
	bl	mg_ncasecmp
	cbnz	r0, .L7
	subs	r0, r7, r4
.L7:
	pop	{r3, r4, r5, r6, r7, pc}
	.size	mg_vcasecmp, .-mg_vcasecmp
	.section	.text.mg_strdup,"ax",%progbits
	.align	1
	.weak	mg_strdup
	.syntax unified
	.thumb
	.thumb_func
	.type	mg_strdup, %function
mg_strdup:
	@ args = 0, pretend = 0, frame = 8
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r2, r4, r5, r6, r7, lr}
	add	r3, sp, #8
	stmdb	r3, {r1, r2}
	mov	r5, r0
	mov	r4, r2
	cbz	r2, .L10
	mov	r7, r1
	cbz	r1, .L10
	mov	r0, r2
	bl	malloc
	mov	r6, r0
	cbnz	r0, .L11
.L10:
	movs	r4, #0
	mov	r6, r4
.L12:
	mov	r0, r5
	strd	r6, r4, [r5]
	add	sp, sp, #12
	@ sp needed
	pop	{r4, r5, r6, r7, pc}
.L11:
	mov	r2, r4
	mov	r1, r7
	bl	memcpy
	b	.L12
	.size	mg_strdup, .-mg_strdup
	.section	.text.mg_strdup_nul,"ax",%progbits
	.align	1
	.weak	mg_strdup_nul
	.syntax unified
	.thumb
	.thumb_func
	.type	mg_strdup_nul, %function
mg_strdup_nul:
	@ args = 0, pretend = 0, frame = 8
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r2, r4, r5, r6, r7, lr}
	add	r3, sp, #8
	stmdb	r3, {r1, r2}
	mov	r6, r0
	mov	r4, r2
	cbz	r2, .L20
	mov	r7, r1
	cbz	r1, .L20
	adds	r0, r2, #1
	bl	malloc
	mov	r5, r0
	cbnz	r0, .L21
.L20:
	movs	r4, #0
	mov	r5, r4
.L22:
	mov	r0, r6
	strd	r5, r4, [r6]
	add	sp, sp, #12
	@ sp needed
	pop	{r4, r5, r6, r7, pc}
.L21:
	mov	r2, r4
	mov	r1, r7
	bl	memcpy
	movs	r3, #0
	strb	r3, [r5, r4]
	b	.L22
	.size	mg_strdup_nul, .-mg_strdup_nul
	.section	.text.mg_strchr,"ax",%progbits
	.align	1
	.weak	mg_strchr
	.syntax unified
	.thumb
	.thumb_func
	.type	mg_strchr, %function
mg_strchr:
	@ args = 0, pretend = 0, frame = 8
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r4, lr}
	add	r3, sp, #8
	stmdb	r3, {r0, r1}
	mov	r3, r0
	add	r1, r1, r0
.L30:
	cmp	r3, r1
	bne	.L32
	movs	r0, #0
	b	.L29
.L32:
	mov	r0, r3
	adds	r3, r3, #1
	ldrb	r4, [r0]	@ zero_extendqisi2
	cmp	r4, r2
	bne	.L30
.L29:
	add	sp, sp, #8
	@ sp needed
	pop	{r4, pc}
	.size	mg_strchr, .-mg_strchr
	.section	.text.mg_strcmp,"ax",%progbits
	.align	1
	.weak	mg_strcmp
	.syntax unified
	.thumb
	.thumb_func
	.type	mg_strcmp, %function
mg_strcmp:
	@ args = 0, pretend = 0, frame = 16
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r2, r3, r4, r5, r6, lr}
	add	r4, sp, #16
	stmdb	r4, {r0, r1}
	mov	r1, sp
	stm	r1, {r2, r3}
	ldr	r2, [sp, #12]
	ldr	r4, [sp]
	mov	r1, r0
	movs	r0, #0
.L34:
	cmp	r0, r2
	bne	.L36
.L37:
	cmp	r0, r3
	mov	r0, #-1
	it	cs
	movcs	r0, #0
.L33:
	add	sp, sp, #16
	@ sp needed
	pop	{r4, r5, r6, pc}
.L38:
	ldrb	r6, [r1, r0]	@ zero_extendqisi2
	ldrb	r5, [r4, r0]	@ zero_extendqisi2
	cmp	r6, r5
	blt	.L40
	bgt	.L42
	adds	r0, r0, #1
	b	.L34
.L36:
	cmp	r0, r3
	bne	.L38
	cmp	r0, r2
	bcs	.L37
.L42:
	movs	r0, #1
	b	.L33
.L40:
	mov	r0, #-1
	b	.L33
	.size	mg_strcmp, .-mg_strcmp
	.section	.text.mg_strncmp,"ax",%progbits
	.align	1
	.weak	mg_strncmp
	.syntax unified
	.thumb
	.thumb_func
	.type	mg_strncmp, %function
mg_strncmp:
	@ args = 4, pretend = 0, frame = 32
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, lr}
	sub	sp, sp, #32
	add	r5, sp, #8
	stm	r5, {r0, r1}
	mov	r1, sp
	stm	r1, {r2, r3}
	ldm	r5, {r0, r1}
	add	r4, sp, #16
	stm	r4, {r0, r1}
	add	r1, sp, #24
	stm	r1, {r2, r3}
	ldr	r6, [sp, #48]
	ldr	r3, [sp, #12]
	cmp	r6, r3
	ite	ls
	strls	r6, [sp, #20]
	strhi	r3, [sp, #20]
	ldr	r3, [sp, #4]
	cmp	r6, r3
	ite	ls
	strls	r6, [sp, #28]
	strhi	r3, [sp, #28]
	ldm	r1, {r2, r3}
	ldm	r4, {r0, r1}
	bl	mg_strcmp
	add	sp, sp, #32
	@ sp needed
	pop	{r4, r5, r6, pc}
	.size	mg_strncmp, .-mg_strncmp
	.section	.text.mg_strcasecmp,"ax",%progbits
	.align	1
	.weak	mg_strcasecmp
	.syntax unified
	.thumb
	.thumb_func
	.type	mg_strcasecmp, %function
mg_strcasecmp:
	@ args = 0, pretend = 0, frame = 16
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, lr}
	sub	sp, sp, #20
	add	r4, sp, #16
	stmdb	r4, {r0, r1}
	mov	r1, sp
	stm	r1, {r2, r3}
	ldr	r5, [sp, #12]
	ldr	r6, .L58
	mov	r7, r0
	mov	r4, r3
	mov	ip, r2
	movs	r0, #0
.L46:
	cmp	r0, r5
	bne	.L50
.L51:
	cmp	r0, r4
	mov	r0, #-1
	it	cs
	movcs	r0, #0
.L45:
	add	sp, sp, #20
	@ sp needed
	pop	{r4, r5, r6, r7, pc}
.L52:
	ldrb	r2, [r7, r0]	@ zero_extendqisi2
	ldrb	r3, [r6, r2]	@ zero_extendqisi2
	and	r3, r3, #3
	cmp	r3, #1
	ldrb	r3, [ip, r0]	@ zero_extendqisi2
	ldrb	r1, [r6, r3]	@ zero_extendqisi2
	and	r1, r1, #3
	it	eq
	addeq	r2, r2, #32
	cmp	r1, #1
	it	eq
	addeq	r3, r3, #32
	cmp	r2, r3
	blt	.L54
	bgt	.L56
	adds	r0, r0, #1
	b	.L46
.L50:
	cmp	r0, r4
	bne	.L52
	cmp	r0, r5
	bcs	.L51
.L56:
	movs	r0, #1
	b	.L45
.L54:
	mov	r0, #-1
	b	.L45
.L59:
	.align	2
.L58:
	.word	_ctype_+1
	.size	mg_strcasecmp, .-mg_strcasecmp
	.section	.text.mg_strfree,"ax",%progbits
	.align	1
	.weak	mg_strfree
	.syntax unified
	.thumb
	.thumb_func
	.type	mg_strfree, %function
mg_strfree:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	mov	r3, r0
	ldr	r0, [r0]
	movs	r2, #0
	strd	r2, r2, [r3]
	cbz	r0, .L60
	b	free
.L60:
	bx	lr
	.size	mg_strfree, .-mg_strfree
	.section	.text.mg_strstr,"ax",%progbits
	.align	1
	.weak	mg_strstr
	.syntax unified
	.thumb
	.thumb_func
	.type	mg_strstr, %function
mg_strstr:
	@ args = 0, pretend = 0, frame = 16
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, r8, r9, lr}
	sub	sp, sp, #20
	add	r4, sp, #16
	stmdb	r4, {r0, r1}
	ldr	r5, [sp, #12]
	mov	r1, sp
	cmp	r5, r3
	stm	r1, {r2, r3}
	mov	r9, r0
	mov	r7, r3
	bcc	.L65
	subs	r5, r5, r3
	mov	r8, r2
	movs	r6, #0
.L64:
	add	r4, r9, r6
	mov	r2, r7
	mov	r1, r8
	mov	r0, r4
	bl	memcmp
	cbz	r0, .L62
	adds	r6, r6, #1
	cmp	r6, r5
	bls	.L64
.L65:
	movs	r4, #0
.L62:
	mov	r0, r4
	add	sp, sp, #20
	@ sp needed
	pop	{r4, r5, r6, r7, r8, r9, pc}
	.size	mg_strstr, .-mg_strstr
	.section	.text.mg_strstrip,"ax",%progbits
	.align	1
	.weak	mg_strstrip
	.syntax unified
	.thumb
	.thumb_func
	.type	mg_strstrip, %function
mg_strstrip:
	@ args = 0, pretend = 0, frame = 8
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r2, r4, r5, lr}
	ldr	r4, .L84
	add	r3, sp, #8
	stmdb	r3, {r1, r2}
	mov	r3, r2
.L71:
	mov	r2, r1
	cbz	r3, .L72
	ldrb	r5, [r2]	@ zero_extendqisi2
	ldrb	r5, [r4, r5]	@ zero_extendqisi2
	lsls	r5, r5, #28
	add	r1, r1, #1
	bmi	.L73
.L74:
	cbz	r3, .L72
	subs	r1, r3, #1
	ldrb	r5, [r2, r1]	@ zero_extendqisi2
	ldrb	r5, [r4, r5]	@ zero_extendqisi2
	lsls	r5, r5, #28
	bmi	.L75
.L72:
	strd	r2, r3, [r0]
	add	sp, sp, #12
	@ sp needed
	pop	{r4, r5, pc}
.L73:
	subs	r3, r3, #1
	b	.L71
.L75:
	mov	r3, r1
	b	.L74
.L85:
	.align	2
.L84:
	.word	_ctype_+1
	.size	mg_strstrip, .-mg_strstrip
	.section	.text.mg_str_starts_with,"ax",%progbits
	.align	1
	.weak	mg_str_starts_with
	.syntax unified
	.thumb
	.thumb_func
	.type	mg_str_starts_with, %function
mg_str_starts_with:
	@ args = 0, pretend = 0, frame = 24
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	sub	sp, sp, #24
	add	r4, sp, #8
	stm	r4, {r0, r1}
	mov	r1, sp
	stm	r1, {r2, r3}
	ldr	r2, [sp, #12]
	cmp	r2, r3
	strd	r0, r3, [sp, #16]
	bcc	.L88
	ldm	r1, {r2, r3}
	add	r1, sp, #24
	ldmdb	r1, {r0, r1}
	bl	mg_strcmp
	clz	r0, r0
	lsrs	r0, r0, #5
.L86:
	add	sp, sp, #24
	@ sp needed
	pop	{r4, pc}
.L88:
	movs	r0, #0
	b	.L86
	.size	mg_str_starts_with, .-mg_str_starts_with
	.weak	mg_ncasecmp
