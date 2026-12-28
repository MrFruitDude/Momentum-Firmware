@ Main firmware build of lib/nanopb/pb_common.c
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
	.file	"pb_common.c"
	.text
	.section	.text.load_descriptor_values,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	load_descriptor_values, %function
load_descriptor_values:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, lr}
	ldr	r5, [r0]
	ldrh	r2, [r0, #8]
	ldrh	r3, [r5, #16]
	cmp	r2, r3
	bcs	.L16
	ldr	r2, [r5]
	ldrh	r1, [r0, #10]
	lsls	r3, r1, #2
	ldr	r1, [r2, r1, lsl #2]
	and	r7, r1, #3
	ubfx	r4, r1, #8, #8
	cmp	r7, #1
	strb	r4, [r0, #22]
	ubfx	r6, r1, #2, #6
	beq	.L3
	cmp	r7, #2
	beq	.L4
	cmp	r7, #0
	bne	.L5
	ubfx	r3, r1, #24, #4
	ubfx	r7, r1, #16, #8
	lsrs	r2, r1, #28
	mov	ip, #1
.L6:
	strh	r2, [r0, #18]	@ movhi
	ldr	r2, [r0, #4]
	strh	ip, [r0, #20]	@ movhi
	strh	r6, [r0, #16]	@ movhi
	cbnz	r2, .L7
	str	r2, [r0, #24]
	str	r2, [r0, #32]
.L8:
	and	r4, r4, #14
	cmp	r4, #8
	ittet	eq
	ldrheq	r2, [r0, #14]
	ldreq	r3, [r5, #4]
	movne	r3, #0
	ldreq	r3, [r3, r2, lsl #2]
	str	r3, [r0, #36]
	movs	r0, #1
.L2:
	pop	{r4, r5, r6, r7, pc}
.L3:
	add	r2, r2, r3
	ubfx	ip, r1, #16, #12
	ldr	r2, [r2, #4]
	lsrs	r3, r2, #28
	orr	r6, r6, r3, lsl #6
	uxth	r7, r2
	lsrs	r3, r1, #28
	ubfx	r2, r2, #16, #12
	b	.L6
.L4:
	add	r2, r2, r3
	ldrd	r3, r7, [r2, #4]
	lsr	ip, r1, #16
.L19:
	lsrs	r1, r3, #8
	orr	r1, r6, r1, lsl #6
	ldrh	r2, [r2, #12]
	uxth	r6, r1
	sxtb	r3, r3
	b	.L6
.L5:
	add	r2, r2, r3
	ldrd	r3, r7, [r2, #4]
	ldrh	ip, [r2, #16]
	b	.L19
.L7:
	add	r2, r2, r7
	str	r2, [r0, #24]
	and	r1, r4, #192
	cbz	r3, .L9
	subs	r3, r2, r3
.L10:
	cmp	r1, #128
	str	r3, [r0, #32]
	bne	.L12
	b	.L14
.L9:
	and	r6, r4, #48
	cmp	r6, #32
	bne	.L10
	cmp	r4, #63
	bhi	.L11
	add	r3, r0, #20
.L13:
	str	r3, [r0, #32]
.L12:
	str	r2, [r0, #28]
	b	.L8
.L11:
	cmp	r1, #128
	bne	.L13
	add	r3, r0, #20
	str	r3, [r0, #32]
.L14:
	ldr	r3, [r2]
	str	r3, [r0, #28]
	b	.L8
.L16:
	movs	r0, #0
	b	.L2
	.size	load_descriptor_values, .-load_descriptor_values
	.section	.text.advance_iterator,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	advance_iterator, %function
advance_iterator:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	ldrh	r3, [r0, #8]
	ldr	r1, [r0]
	adds	r3, r3, #1
	ldrh	r2, [r1, #16]
	uxth	r3, r3
	cmp	r2, r3
	push	{r4, lr}
	strh	r3, [r0, #8]	@ movhi
	bhi	.L21
	movs	r3, #0
	strd	r3, r3, [r0, #8]
.L20:
	pop	{r4, pc}
.L21:
	ldr	r3, [r1]
	ldrh	r2, [r0, #10]
	ldr	r1, [r3, r2, lsl #2]
	movs	r4, #1
	lsrs	r3, r1, #8
	and	r1, r1, #3
	lsl	r1, r4, r1
	add	r2, r2, r1
	strh	r2, [r0, #10]	@ movhi
	ldrh	r2, [r0, #12]
	and	r1, r3, #48
	cmp	r1, #0
	it	eq
	addeq	r2, r2, #1
	strh	r2, [r0, #12]	@ movhi
	ldrh	r2, [r0, #14]
	and	r3, r3, #14
	cmp	r3, #8
	it	eq
	addeq	r2, r2, #1
	strh	r2, [r0, #14]	@ movhi
	b	.L20
	.size	advance_iterator, .-advance_iterator
	.section	.text.pb_field_iter_begin,"ax",%progbits
	.align	1
	.global	pb_field_iter_begin
	.syntax unified
	.thumb
	.thumb_func
	.type	pb_field_iter_begin, %function
pb_field_iter_begin:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, lr}
	mov	r4, r0
	mov	r6, r1
	mov	r5, r2
	movs	r1, #0
	movs	r2, #32
	adds	r0, r0, #8
	bl	memset
	strd	r6, r5, [r4]
	mov	r0, r4
	pop	{r4, r5, r6, lr}
	b	load_descriptor_values
	.size	pb_field_iter_begin, .-pb_field_iter_begin
	.section	.text.pb_field_iter_begin_extension,"ax",%progbits
	.align	1
	.global	pb_field_iter_begin_extension
	.syntax unified
	.thumb
	.thumb_func
	.type	pb_field_iter_begin_extension, %function
pb_field_iter_begin_extension:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, lr}
	ldr	r3, [r1]
	mov	r4, r1
	ldr	r1, [r3, #8]
	ldr	r3, [r1]
	ldr	r3, [r3]
	lsrs	r3, r3, #8
	and	r3, r3, #192
	cmp	r3, #128
	mov	r5, r0
	ite	ne
	ldrne	r2, [r4, #4]
	addeq	r2, r4, #4
	adds	r4, r4, #12
	bl	pb_field_iter_begin
	str	r4, [r5, #32]
	pop	{r3, r4, r5, pc}
	.size	pb_field_iter_begin_extension, .-pb_field_iter_begin_extension
	.section	.text.pb_field_iter_next,"ax",%progbits
	.align	1
	.global	pb_field_iter_next
	.syntax unified
	.thumb
	.thumb_func
	.type	pb_field_iter_next, %function
pb_field_iter_next:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	mov	r4, r0
	bl	advance_iterator
	bl	load_descriptor_values
	ldrh	r0, [r4, #8]
	subs	r0, r0, #0
	it	ne
	movne	r0, #1
	pop	{r4, pc}
	.size	pb_field_iter_next, .-pb_field_iter_next
	.section	.text.pb_field_iter_find,"ax",%progbits
	.align	1
	.global	pb_field_iter_find
	.syntax unified
	.thumb
	.thumb_func
	.type	pb_field_iter_find, %function
pb_field_iter_find:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, r6, r7, lr}
	ldrh	r3, [r0, #16]
	cmp	r3, r1
	mov	r4, r0
	mov	r5, r1
	bne	.L30
.L38:
	movs	r0, #1
.L31:
	pop	{r3, r4, r5, r6, r7, pc}
.L30:
	ldr	r6, [r0]
	ldrh	r2, [r6, #20]
	cmp	r2, r1
	bcs	.L32
.L39:
	movs	r0, #0
	b	.L31
.L32:
	cmp	r3, r1
	it	hi
	ldrhhi	r3, [r6, #16]
	ldrh	r7, [r0, #8]
	it	hi
	strhhi	r3, [r0, #8]	@ movhi
.L35:
	mov	r0, r4
	bl	advance_iterator
	ldrh	r2, [r4, #10]
	ldr	r3, [r6]
	ldr	r3, [r3, r2, lsl #2]
	eor	r3, r5, r3, lsr #2
	lsls	r3, r3, #26
	beq	.L34
.L37:
	ldrh	r3, [r4, #8]
	cmp	r3, r7
	bne	.L35
	mov	r0, r4
	bl	load_descriptor_values
	b	.L39
.L34:
	bl	load_descriptor_values
	ldrh	r3, [r4, #16]
	cmp	r3, r5
	bne	.L37
	ldrb	r3, [r4, #22]	@ zero_extendqisi2
	and	r3, r3, #15
	cmp	r3, #10
	beq	.L37
	b	.L38
	.size	pb_field_iter_find, .-pb_field_iter_find
	.section	.text.pb_field_iter_find_extension,"ax",%progbits
	.align	1
	.global	pb_field_iter_find_extension
	.syntax unified
	.thumb
	.thumb_func
	.type	pb_field_iter_find_extension, %function
pb_field_iter_find_extension:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, lr}
	ldrb	r3, [r0, #22]	@ zero_extendqisi2
	and	r3, r3, #15
	cmp	r3, #10
	mov	r4, r0
	beq	.L46
	ldrh	r5, [r0, #8]
.L45:
	mov	r0, r4
	bl	advance_iterator
	ldr	r3, [r4]
	ldrh	r2, [r4, #10]
	ldr	r3, [r3]
	ldr	r3, [r3, r2, lsl #2]
	ubfx	r3, r3, #8, #4
	cmp	r3, #10
	bne	.L44
	pop	{r3, r4, r5, lr}
	b	load_descriptor_values
.L44:
	ldrh	r3, [r4, #8]
	cmp	r3, r5
	bne	.L45
	bl	load_descriptor_values
	movs	r0, #0
.L43:
	pop	{r3, r4, r5, pc}
.L46:
	movs	r0, #1
	b	.L43
	.size	pb_field_iter_find_extension, .-pb_field_iter_find_extension
	.section	.text.pb_field_iter_begin_const,"ax",%progbits
	.align	1
	.global	pb_field_iter_begin_const
	.syntax unified
	.thumb
	.thumb_func
	.type	pb_field_iter_begin_const, %function
pb_field_iter_begin_const:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	b	pb_field_iter_begin
	.size	pb_field_iter_begin_const, .-pb_field_iter_begin_const
	.section	.text.pb_field_iter_begin_extension_const,"ax",%progbits
	.align	1
	.global	pb_field_iter_begin_extension_const
	.syntax unified
	.thumb
	.thumb_func
	.type	pb_field_iter_begin_extension_const, %function
pb_field_iter_begin_extension_const:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	b	pb_field_iter_begin_extension
	.size	pb_field_iter_begin_extension_const, .-pb_field_iter_begin_extension_const
	.section	.text.pb_default_field_callback,"ax",%progbits
	.align	1
	.global	pb_default_field_callback
	.syntax unified
	.thumb
	.thumb_func
	.type	pb_default_field_callback, %function
pb_default_field_callback:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	mov	r3, r1
	mov	r1, r2
	ldrh	r2, [r2, #18]
	cmp	r2, #8
	push	{r4}
	bne	.L51
	ldr	r2, [r1, #28]
	cbz	r2, .L51
	cbz	r0, .L52
	ldr	r4, [r2]
	cbz	r4, .L52
	adds	r2, r2, #4
.L66:
	mov	r3, r4
	ldr	r4, [sp], #4
	bx	r3
.L52:
	cbz	r3, .L51
	ldr	r4, [r2]
	cbz	r4, .L51
	adds	r2, r2, #4
	mov	r0, r3
	b	.L66
.L51:
	movs	r0, #1
	ldr	r4, [sp], #4
	bx	lr
	.size	pb_default_field_callback, .-pb_default_field_callback
