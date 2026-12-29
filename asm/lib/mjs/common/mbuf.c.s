@ Main firmware build of lib/mjs/common/mbuf.c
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
	.file	"mbuf.c"
	.text
	.section	.text.mbuf_resize,"ax",%progbits
	.align	1
	.weak	mbuf_resize
	.syntax unified
	.thumb
	.thumb_func
	.type	mbuf_resize, %function
mbuf_resize:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, lr}
	ldr	r3, [r0, #8]
	cmp	r3, r1
	mov	r4, r0
	mov	r5, r1
	bcs	.L2
	ldr	r0, [r0]
	bl	realloc
	cbnz	r0, .L3
.L1:
	pop	{r3, r4, r5, pc}
.L2:
	bls	.L1
	ldr	r3, [r0, #4]
	cmp	r3, r1
	bhi	.L1
	ldr	r0, [r0]
	bl	realloc
	cbnz	r0, .L3
	cmp	r5, #0
	bne	.L1
.L3:
	str	r0, [r4]
	str	r5, [r4, #8]
	b	.L1
	.size	mbuf_resize, .-mbuf_resize
	.section	.text.mbuf_init,"ax",%progbits
	.align	1
	.weak	mbuf_init
	.syntax unified
	.thumb
	.thumb_func
	.type	mbuf_init, %function
mbuf_init:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, lr}
	movs	r2, #0
	strd	r2, r2, [r0, #4]
	str	r2, [r0]
	bl	mbuf_resize
	pop	{r3, pc}
	.size	mbuf_init, .-mbuf_init
	.section	.text.mbuf_free,"ax",%progbits
	.align	1
	.weak	mbuf_free
	.syntax unified
	.thumb
	.thumb_func
	.type	mbuf_free, %function
mbuf_free:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	mov	r4, r0
	ldr	r0, [r0]
	cbz	r0, .L7
	bl	free
	movs	r1, #0
	mov	r0, r4
	bl	mbuf_init
.L7:
	pop	{r4, pc}
	.size	mbuf_free, .-mbuf_free
	.section	.text.mbuf_trim,"ax",%progbits
	.align	1
	.weak	mbuf_trim
	.syntax unified
	.thumb
	.thumb_func
	.type	mbuf_trim, %function
mbuf_trim:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, lr}
	ldr	r1, [r0, #4]
	bl	mbuf_resize
	pop	{r3, pc}
	.size	mbuf_trim, .-mbuf_trim
	.section	.text.mbuf_insert,"ax",%progbits
	.align	1
	.weak	mbuf_insert
	.syntax unified
	.thumb
	.thumb_func
	.type	mbuf_insert, %function
mbuf_insert:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, r6, r7, r8, r9, lr}
	mov	r4, r0
	ldr	r0, [r0]
	mov	r5, r3
	adds	r3, r0, r5
	mov	r6, r1
	mov	r7, r2
	bcs	.L22
	ldr	r2, [r4, #4]
	ldr	r3, [r4, #8]
	add	r9, r2, r5
	cmp	r9, r3
	bhi	.L18
	adds	r3, r5, r1
	subs	r2, r2, r1
	adds	r1, r0, r1
	add	r0, r0, r3
	bl	memmove
	cbz	r7, .L19
	ldr	r0, [r4]
	mov	r2, r5
	mov	r1, r7
	add	r0, r0, r6
	bl	memcpy
.L19:
	ldr	r3, [r4, #4]
	add	r3, r3, r5
	str	r3, [r4, #4]
	b	.L17
.L18:
	vmov	s15, r9	@ int
	vcvt.f32.u32	s15, s15
	vmov.f32	s14, #1.5e+0
	vmul.f32	s15, s15, s14
	vcvt.u32.f32	s15, s15
	vmov	r8, s15	@ int
	sub	r3, r8, r9
	cmp	r3, #1024
	bls	.L20
	add	r8, r9, #1024
	mov	r1, r8
	bl	realloc
	cbnz	r0, .L21
.L23:
	ldr	r0, [r4]
	mov	r1, r9
	bl	realloc
	cbnz	r0, .L27
.L22:
	movs	r5, #0
.L17:
	mov	r0, r5
	pop	{r3, r4, r5, r6, r7, r8, r9, pc}
.L20:
	mov	r1, r8
	bl	realloc
	cbnz	r0, .L21
	cmp	r9, r8
	beq	.L22
	b	.L23
.L27:
	mov	r8, r9
.L21:
	ldr	r2, [r4, #4]
	str	r0, [r4]
	cmp	r2, r6
	beq	.L24
	adds	r3, r5, r6
	adds	r1, r0, r6
	subs	r2, r2, r6
	add	r0, r0, r3
	bl	memmove
.L24:
	cbz	r7, .L25
	ldr	r0, [r4]
	mov	r2, r5
	mov	r1, r7
	add	r0, r0, r6
	bl	memcpy
.L25:
	ldr	r3, [r4, #4]
	add	r3, r3, r5
	strd	r3, r8, [r4, #4]
	b	.L17
	.size	mbuf_insert, .-mbuf_insert
	.section	.text.mbuf_append,"ax",%progbits
	.align	1
	.weak	mbuf_append
	.syntax unified
	.thumb
	.thumb_func
	.type	mbuf_append, %function
mbuf_append:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, lr}
	mov	r3, r2
	mov	r2, r1
	ldr	r1, [r0, #4]
	bl	mbuf_insert
	pop	{r3, pc}
	.size	mbuf_append, .-mbuf_append
	.section	.text.mbuf_append_and_free,"ax",%progbits
	.align	1
	.weak	mbuf_append_and_free
	.syntax unified
	.thumb
	.thumb_func
	.type	mbuf_append_and_free, %function
mbuf_append_and_free:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, lr}
	mov	r6, r1
	ldr	r1, [r0, #4]
	mov	r5, r0
	mov	r4, r2
	cbnz	r1, .L37
	ldr	r0, [r0]
	cbz	r0, .L38
	bl	free
.L38:
	strd	r4, r4, [r5, #4]
	str	r6, [r5]
.L39:
	mov	r0, r4
	pop	{r4, r5, r6, pc}
.L37:
	mov	r3, r2
	mov	r2, r6
	bl	mbuf_insert
	mov	r4, r0
	mov	r0, r6
	bl	free
	b	.L39
	.size	mbuf_append_and_free, .-mbuf_append_and_free
	.section	.text.mbuf_remove,"ax",%progbits
	.align	1
	.weak	mbuf_remove
	.syntax unified
	.thumb
	.thumb_func
	.type	mbuf_remove, %function
mbuf_remove:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, lr}
	mov	r5, r0
	mov	r4, r1
	cbz	r1, .L43
	ldr	r2, [r0, #4]
	cmp	r2, r1
	bcc	.L43
	ldr	r0, [r0]
	subs	r2, r2, r1
	adds	r1, r0, r1
	bl	memmove
	ldr	r3, [r5, #4]
	subs	r3, r3, r4
	str	r3, [r5, #4]
.L43:
	pop	{r3, r4, r5, pc}
	.size	mbuf_remove, .-mbuf_remove
	.section	.text.mbuf_clear,"ax",%progbits
	.align	1
	.weak	mbuf_clear
	.syntax unified
	.thumb
	.thumb_func
	.type	mbuf_clear, %function
mbuf_clear:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	movs	r3, #0
	str	r3, [r0, #4]
	bx	lr
	.size	mbuf_clear, .-mbuf_clear
	.section	.text.mbuf_move,"ax",%progbits
	.align	1
	.weak	mbuf_move
	.syntax unified
	.thumb
	.thumb_func
	.type	mbuf_move, %function
mbuf_move:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	ldr	r3, [r0]	@ unaligned
	str	r3, [r1]	@ unaligned
	ldr	r3, [r0, #4]	@ unaligned
	str	r3, [r1, #4]	@ unaligned
	ldr	r3, [r0, #8]	@ unaligned
	str	r3, [r1, #8]	@ unaligned
	movs	r3, #0
	str	r3, [r0]	@ unaligned
	str	r3, [r0, #4]	@ unaligned
	str	r3, [r0, #8]	@ unaligned
	bx	lr
	.size	mbuf_move, .-mbuf_move
