@ Main firmware build of applications/services/gui/modules/number_input.c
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
	.file	"number_input.c"
	.text
	.section	.text.is_number_too_large,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	is_number_too_large, %function
is_number_too_large:
	@ args = 0, pretend = 0, frame = 8
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r4, lr}
	mov	r4, r0
	ldr	r0, [r0, #4]
	bl	furi_string_get_cstr
	movs	r3, #10
	mov	r2, sp
	movs	r1, #0
	bl	strint_to_int64
	cbnz	r0, .L3
	ldr	r2, [r4, #12]
	ldr	r1, [sp]
	asrs	r3, r2, #31
	cmp	r2, r1
	ldr	r2, [sp, #4]
	sbcs	r3, r3, r2
	ite	lt
	movlt	r0, #1
	movge	r0, #0
.L2:
	add	sp, sp, #8
	@ sp needed
	pop	{r4, pc}
.L3:
	movs	r0, #1
	b	.L2
	.size	is_number_too_large, .-is_number_too_large
	.section	.text.is_number_too_small,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	is_number_too_small, %function
is_number_too_small:
	@ args = 0, pretend = 0, frame = 8
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r4, lr}
	mov	r4, r0
	ldr	r0, [r0, #4]
	bl	furi_string_get_cstr
	movs	r3, #10
	mov	r2, sp
	movs	r1, #0
	bl	strint_to_int64
	cbnz	r0, .L6
	ldr	r3, [r4, #16]
	ldr	r1, [sp]
	asrs	r2, r3, #31
	cmp	r1, r3
	ldr	r3, [sp, #4]
	sbcs	r3, r3, r2
	ite	lt
	movlt	r0, #1
	movge	r0, #0
.L5:
	add	sp, sp, #8
	@ sp needed
	pop	{r4, pc}
.L6:
	movs	r0, #1
	b	.L5
	.size	is_number_too_small, .-is_number_too_small
	.section	.text.number_input_get_row_size,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	number_input_get_row_size, %function
number_input_get_row_size:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, lr}
	adds	r3, r0, #1
	cbz	r0, .L9
	cmp	r3, #2
	beq	.L10
	mov	ip, #0
	.syntax unified
	sukima97:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L9:
	movs	r0, #6
.L7:
	pop	{r3, pc}
.L10:
	movs	r0, #7
	b	.L7
	.size	number_input_get_row_size, .-number_input_get_row_size
	.section	.text.number_input_get_row,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	number_input_get_row, %function
number_input_get_row:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, lr}
	adds	r3, r0, #1
	cbz	r0, .L13
	cmp	r3, #2
	beq	.L14
	mov	ip, #0
	.syntax unified
	sukima129:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L13:
	ldr	r0, .L15
.L11:
	pop	{r3, pc}
.L14:
	ldr	r0, .L15+4
	b	.L11
.L16:
	.align	2
.L15:
	.word	keyboard_keys_row_1
	.word	keyboard_keys_row_2
	.size	number_input_get_row, .-number_input_get_row
	.section	.text.number_input_view_draw_callback,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	number_input_view_draw_callback, %function
number_input_view_draw_callback:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r2, r4, r5, r6, r7, r8, r9, r10, fp, lr}
	movs	r3, #15
	mov	r5, r1
	movs	r2, #14
	movs	r1, #4
	str	r3, [sp]
	movs	r3, #120
	mov	r4, r0
	bl	elements_slightly_rounded_frame
	ldr	r0, [r5, #4]
	bl	furi_string_get_cstr
	movs	r2, #25
	mov	r3, r0
	movs	r1, #8
	mov	r0, r4
	bl	canvas_draw_str
	ldr	r0, [r5]
	bl	furi_string_empty
	cbnz	r0, .L18
	movs	r1, #1
	mov	r0, r4
	bl	canvas_set_font
	ldr	r0, [r5]
	bl	furi_string_get_cstr
	movs	r2, #9
	mov	r3, r0
	movs	r1, #2
	mov	r0, r4
	bl	canvas_draw_str
.L18:
	movs	r1, #2
	mov	r0, r4
	bl	canvas_set_font
	ldr	r10, .L41+24
	ldr	fp, .L41+28
	movs	r7, #0
.L36:
	mov	r0, r7
	bl	number_input_get_row_size
	mov	r9, r0
	mov	r0, r7
	bl	number_input_get_row
	mov	r8, #0
	mov	r6, r0
.L19:
	cmp	r8, r9
	bne	.L35
	cbz	r7, .L37
	add	sp, sp, #12
	@ sp needed
	pop	{r4, r5, r6, r7, r8, r9, r10, fp, pc}
.L37:
	movs	r7, #1
	b	.L36
.L35:
	ldrb	r3, [r6]	@ zero_extendqisi2
	cmp	r3, #45
	bne	.L20
	ldr	r3, [r5, #16]
	cmp	r3, #0
	bge	.L21
	ldr	r3, [r5, #12]
	cmp	r3, #0
	blt	.L21
	ldr	r3, [r5, #28]
	ldr	r1, [r6, #4]
	ldr	r2, [r6, #8]
	cmp	r3, r7
	add	r1, r1, #7
	add	r2, r2, #31
	bne	.L33
	ldr	r3, [r5, #32]
	cmp	r3, r8
	bne	.L33
	ldr	r3, .L41
	b	.L40
.L20:
	cmp	r3, #13
	beq	.L23
	cmp	r3, #8
	ldrd	r1, r2, [r6, #4]
	ldr	r0, [r5, #28]
	bne	.L38
	cmp	r7, r0
	add	r1, r1, #7
	add	r2, r2, #31
	bne	.L32
	ldr	r3, [r5, #32]
	cmp	r3, r8
	bne	.L32
	ldr	r3, .L41+4
	b	.L40
.L23:
	mov	r0, r5
	bl	is_number_too_small
	cbz	r0, .L26
.L29:
	ldr	r3, [r5, #28]
	ldr	r1, [r6, #4]
	ldr	r2, [r6, #8]
	cmp	r3, r7
	add	r1, r1, #7
	add	r2, r2, #31
	beq	.L27
.L28:
	ldr	r3, .L41+8
	b	.L40
.L26:
	mov	r0, r5
	bl	is_number_too_large
	cmp	r0, #0
	bne	.L29
	ldr	r3, [r5, #28]
	ldr	r1, [r6, #4]
	ldr	r2, [r6, #8]
	cmp	r3, r7
	add	r1, r1, #7
	add	r2, r2, #31
	bne	.L31
	ldr	r3, [r5, #32]
	cmp	r3, r8
	bne	.L31
	ldr	r3, .L41+12
	b	.L40
.L27:
	ldr	r3, [r5, #32]
	cmp	r3, r8
	bne	.L28
	ldr	r3, .L41+16
.L40:
	mov	r0, r4
	bl	canvas_draw_icon
.L21:
	add	r8, r8, #1
	adds	r6, r6, #12
	b	.L19
.L31:
	ldr	r3, .L41+20
	b	.L40
.L32:
	mov	r3, r10
	b	.L40
.L33:
	mov	r3, fp
	b	.L40
.L38:
	cmp	r7, r0
	bne	.L34
	ldr	r3, [r5, #32]
	cmp	r3, r8
	bne	.L34
	movs	r3, #13
	str	r3, [sp]
	adds	r1, r1, #4
	mov	r0, r4
	movs	r3, #11
	adds	r2, r2, #21
	bl	elements_slightly_rounded_box
	movs	r1, #0
	mov	r0, r4
	bl	canvas_set_color
.L34:
	ldrd	r1, r2, [r6, #4]
	mov	r0, r4
	ldrb	r3, [r6]	@ zero_extendqisi2
	adds	r2, r2, #31
	adds	r1, r1, #7
	bl	canvas_draw_glyph
	movs	r1, #1
	mov	r0, r4
	bl	canvas_set_color
	b	.L21
.L42:
	.align	2
.L41:
	.word	I_KeySignSelected_21x11
	.word	I_KeyBackspaceSelected_17x11
	.word	I_KeySaveBlocked_22x11
	.word	I_KeySaveSelected_22x11
	.word	I_KeySaveBlockedSelected_22x11
	.word	I_KeySave_22x11
	.word	I_KeyBackspace_17x11
	.word	I_KeySign_21x11
	.size	number_input_view_draw_callback, .-number_input_view_draw_callback
	.section	.rodata.number_input_view_input_callback.str1.1,"aMS",%progbits,1
.LC0:
	.ascii	"-\000"
.LC1:
	.ascii	"%ld\000"
.LC2:
	.ascii	"\000"
.LC3:
	.ascii	"0\000"
	.section	.text.number_input_view_input_callback,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	number_input_view_input_callback, %function
number_input_view_input_callback:
	@ args = 0, pretend = 0, frame = 8
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r2, r4, r5, r6, r7, lr}
	mov	r5, r0
	ldr	r0, [r1]
	mov	r6, r1
	bl	view_get_model
	ldrb	r3, [r5, #5]	@ zero_extendqisi2
	subs	r3, r3, #2
	cmp	r3, #2
	mov	r4, r0
	bhi	.L79
	ldrb	r3, [r5, #4]	@ zero_extendqisi2
	cmp	r3, #4
	bhi	.L79
	tbb	[pc, r3]
.L46:
	.byte	(.L50-.L46)/2
	.byte	(.L49-.L46)/2
	.byte	(.L48-.L46)/2
	.byte	(.L47-.L46)/2
	.byte	(.L45-.L46)/2
	.p2align 1
.L47:
	ldrd	r7, r5, [r0, #28]
	cbz	r5, .L51
	subs	r5, r5, #1
.L52:
	str	r5, [r4, #32]
	mov	r0, r7
	bl	number_input_get_row
	movs	r3, #12
	muls	r3, r5, r3
	ldrb	r3, [r0, r3]	@ zero_extendqisi2
	cmp	r3, #45
	bne	.L54
	ldr	r3, [r4, #16]
	cmp	r3, #0
	bge	.L55
	ldr	r3, [r4, #12]
	cmp	r3, #0
	bge	.L54
.L55:
	subs	r5, r5, #1
.L93:
	str	r5, [r4, #32]
.L54:
	movs	r4, #1
.L44:
	ldr	r0, [r6]
	mov	r1, r4
	bl	view_commit_model
	mov	r0, r4
	add	sp, sp, #12
	@ sp needed
	pop	{r4, r5, r6, r7, pc}
.L51:
	mov	r0, r7
	bl	number_input_get_row_size
	subs	r5, r0, #1
	b	.L52
.L48:
	ldrd	r7, r5, [r0, #28]
	mov	r0, r7
	bl	number_input_get_row_size
	subs	r0, r0, #1
	cmp	r5, r0
	ite	cc
	addcc	r5, r5, #1
	movcs	r5, #0
	str	r5, [r4, #32]
	mov	r0, r7
	bl	number_input_get_row
	movs	r3, #12
	muls	r3, r5, r3
	ldrb	r3, [r0, r3]	@ zero_extendqisi2
	cmp	r3, #45
	bne	.L54
	ldr	r3, [r4, #16]
	cmp	r3, #0
	bge	.L58
	ldr	r3, [r4, #12]
	cmp	r3, #0
	bge	.L54
.L58:
	adds	r5, r5, #1
	b	.L93
.L50:
	ldr	r0, [r0, #28]
	cmp	r0, #0
	beq	.L54
	subs	r0, r0, #1
	str	r0, [r4, #28]
	bl	number_input_get_row_size
	ldr	r5, [r4, #32]
	subs	r0, r0, #1
	cmp	r5, r0
	bls	.L54
	str	r0, [r4, #32]
	b	.L54
.L49:
	ldr	r3, [r0, #28]
	cbnz	r3, .L59
	ldr	r3, [r0, #32]
	cmp	r3, #4
	itt	hi
	movhi	r3, #6
	strhi	r3, [r0, #32]
	movs	r3, #1
	str	r3, [r0, #28]
.L59:
	ldr	r0, [r4, #28]
	bl	number_input_get_row
	ldr	r3, [r4, #32]
	movs	r2, #12
	muls	r2, r3, r2
	ldrb	r2, [r0, r2]	@ zero_extendqisi2
	cmp	r2, #45
	bne	.L54
	ldr	r2, [r4, #16]
	cmp	r2, #0
	bge	.L61
	ldr	r2, [r4, #12]
	cmp	r2, #0
	bge	.L54
.L61:
	subs	r3, r3, #1
	str	r3, [r4, #32]
	b	.L54
.L45:
	ldr	r0, [r0, #28]
	bl	number_input_get_row
	ldr	r3, [r4, #32]
	movs	r2, #12
	muls	r3, r2, r3
	movs	r5, #0
	ldrb	r3, [r0, r3]	@ zero_extendqisi2
	strb	r3, [sp, #4]
	cmp	r3, #13
	strb	r5, [sp, #5]
	bne	.L62
	mov	r0, r4
	bl	is_number_too_large
	cmp	r0, #0
	bne	.L54
	mov	r0, r4
	bl	is_number_too_small
	mov	r5, r0
	cmp	r0, #0
	bne	.L54
	ldr	r0, [r4, #4]
	bl	furi_string_get_cstr
	mov	r1, r5
	movs	r2, #10
	bl	strtol
	mov	r1, r0
	str	r0, [r4, #8]
	ldrd	r3, r0, [r4, #20]
	blx	r3
	b	.L54
.L62:
	cmp	r3, #8
	ldr	r0, [r4, #4]
	bne	.L67
	bl	furi_string_utf8_length
	mov	r5, r0
	cmp	r0, #0
	beq	.L54
	cmp	r0, #1
	bne	.L68
	ldr	r3, [r4, #8]
	cmp	r3, #0
	ble	.L54
.L68:
	ldr	r7, [r4, #4]
	mov	r0, r7
	bl	furi_string_get_cstr
	subs	r2, r5, #1
	mov	r1, r0
	mov	r0, r7
	bl	furi_string_set_strn
	ldr	r0, [r4, #4]
	bl	furi_string_get_cstr
	movs	r2, #10
	movs	r1, #0
	bl	strtol
	str	r0, [r4, #8]
	b	.L54
.L67:
	cmp	r3, #45
	bne	.L69
	bl	furi_string_get_cstr
	mov	r1, r5
	movs	r2, #10
	bl	strtol
	mov	r5, r0
	cbnz	r0, .L70
	ldr	r1, .L95
	ldr	r0, [r4, #4]
	bl	furi_string_cmp_str
	cbz	r0, .L70
	ldr	r1, .L95
.L94:
	ldr	r0, [r4, #4]
	bl	furi_string_set_str
	b	.L54
.L70:
	ldr	r1, .L95+4
	ldr	r0, [r4, #4]
	rsbs	r2, r5, #0
	bl	furi_string_printf
	mov	r0, r4
	bl	is_number_too_large
	cbz	r0, .L71
.L77:
	ldr	r2, [r4, #8]
	ldr	r1, .L95+4
	ldr	r0, [r4, #4]
	bl	furi_string_printf
	b	.L54
.L71:
	mov	r0, r4
	bl	is_number_too_small
	mov	r5, r0
	cmp	r0, #0
	bne	.L77
	ldr	r0, [r4, #4]
	bl	furi_string_get_cstr
	movs	r2, #10
	mov	r1, r5
	bl	strtol
	str	r0, [r4, #8]
	cmp	r0, #0
	bne	.L54
	ldr	r1, .L95+8
	b	.L94
.L69:
	add	r1, sp, #4
	bl	furi_string_cat_str
	ldr	r3, [r4, #12]
	cmp	r3, #0
	bge	.L73
.L76:
	ldr	r3, [r4, #16]
	cmp	r3, #0
	bge	.L75
	mov	r0, r4
	bl	is_number_too_small
	cmp	r0, #0
	bne	.L77
.L75:
	ldr	r0, [r4, #4]
	bl	furi_string_get_cstr
	movs	r2, #10
	movs	r1, #0
	bl	strtol
	str	r0, [r4, #8]
	cmp	r0, #0
	bne	.L54
	ldr	r1, .L95+12
	b	.L94
.L73:
	mov	r0, r4
	bl	is_number_too_large
	cmp	r0, #0
	beq	.L76
	b	.L77
.L79:
	movs	r4, #0
	b	.L44
.L96:
	.align	2
.L95:
	.word	.LC0
	.word	.LC1
	.word	.LC2
	.word	.LC3
	.size	number_input_view_input_callback, .-number_input_view_input_callback
	.section	.text.number_input_alloc,"ax",%progbits
	.align	1
	.global	number_input_alloc
	.syntax unified
	.thumb
	.thumb_func
	.type	number_input_alloc, %function
number_input_alloc:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, lr}
	movs	r0, #4
	bl	malloc
	mov	r4, r0
	bl	view_alloc
	mov	r1, r4
	str	r0, [r4]
	bl	view_set_context
	movs	r2, #36
	ldr	r0, [r4]
	movs	r1, #2
	bl	view_allocate_model
	ldr	r0, [r4]
	ldr	r1, .L98
	bl	view_set_draw_callback
	ldr	r1, .L98+4
	ldr	r0, [r4]
	bl	view_set_input_callback
	ldr	r0, [r4]
	bl	view_get_model
	mov	r5, r0
	bl	furi_string_alloc
	str	r0, [r5]
	bl	furi_string_alloc
	movs	r1, #1
	str	r0, [r5, #4]
	ldr	r0, [r4]
	bl	view_commit_model
	mov	r0, r4
	pop	{r3, r4, r5, pc}
.L99:
	.align	2
.L98:
	.word	number_input_view_draw_callback
	.word	number_input_view_input_callback
	.size	number_input_alloc, .-number_input_alloc
	.section	.text.number_input_free,"ax",%progbits
	.align	1
	.global	number_input_free
	.syntax unified
	.thumb
	.thumb_func
	.type	number_input_free, %function
number_input_free:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, lr}
	mov	r4, r0
	cbnz	r0, .L101
	mov	ip, #2
	.syntax unified
	sukima831:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L101:
	ldr	r0, [r0]
	bl	view_get_model
	mov	r5, r0
	ldr	r0, [r0]
	bl	furi_string_free
	ldr	r0, [r5, #4]
	bl	furi_string_free
	ldr	r0, [r4]
	movs	r1, #1
	bl	view_commit_model
	ldr	r0, [r4]
	bl	view_free
	mov	r0, r4
	pop	{r3, r4, r5, lr}
	b	free
	.size	number_input_free, .-number_input_free
	.section	.text.number_input_get_view,"ax",%progbits
	.align	1
	.global	number_input_get_view
	.syntax unified
	.thumb
	.thumb_func
	.type	number_input_get_view, %function
number_input_get_view:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, lr}
	cbnz	r0, .L103
	mov	ip, #2
	.syntax unified
	sukima863:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L103:
	ldr	r0, [r0]
	pop	{r3, pc}
	.size	number_input_get_view, .-number_input_get_view
	.section	.text.number_input_set_result_callback,"ax",%progbits
	.align	1
	.global	number_input_set_result_callback
	.syntax unified
	.thumb
	.thumb_func
	.type	number_input_set_result_callback, %function
number_input_set_result_callback:
	@ args = 8, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, r8, r9, r10, lr}
	mov	r7, r1
	ldrd	r9, r8, [sp, #32]
	mov	r6, r2
	mov	r10, r3
	mov	r5, r0
	cbnz	r0, .L105
	mov	ip, #2
	.syntax unified
	sukima889:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L105:
	ldr	r0, [r0]
	cbnz	r3, .L106
	bl	view_get_model
	strd	r7, r6, [r0, #20]
	mov	r4, r0
	str	r10, [r0, #8]
.L107:
	ldr	r1, .L112
	ldr	r0, [r4, #4]
	bl	furi_string_set_str
	b	.L108
.L106:
	cmp	r3, r9
	it	lt
	movlt	r10, r9
	cmp	r10, r8
	it	ge
	movge	r10, r8
	bl	view_get_model
	strd	r7, r6, [r0, #20]
	mov	r4, r0
	str	r10, [r0, #8]
	cmp	r10, #0
	beq	.L107
	ldr	r1, .L112+4
	ldr	r0, [r0, #4]
	mov	r2, r10
	bl	furi_string_printf
.L108:
	strd	r8, r9, [r4, #12]
	ldr	r0, [r5]
	movs	r1, #1
	pop	{r4, r5, r6, r7, r8, r9, r10, lr}
	b	view_commit_model
.L113:
	.align	2
.L112:
	.word	.LC2
	.word	.LC1
	.size	number_input_set_result_callback, .-number_input_set_result_callback
	.section	.text.number_input_set_header_text,"ax",%progbits
	.align	1
	.global	number_input_set_header_text
	.syntax unified
	.thumb
	.thumb_func
	.type	number_input_set_header_text, %function
number_input_set_header_text:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, lr}
	mov	r5, r1
	mov	r4, r0
	cbnz	r0, .L115
	mov	ip, #2
	.syntax unified
	sukima954:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L115:
	ldr	r0, [r0]
	bl	view_get_model
	mov	r1, r5
	ldr	r0, [r0]
	bl	furi_string_set_str
	ldr	r0, [r4]
	movs	r1, #1
	pop	{r3, r4, r5, lr}
	b	view_commit_model
	.size	number_input_set_header_text, .-number_input_set_header_text
	.section	.rodata.keyboard_keys_row_2,"a"
	.align	2
	.type	keyboard_keys_row_2, %object
	.size	keyboard_keys_row_2, 84
keyboard_keys_row_2:
	.byte	53
	.space	3
	.word	0
	.word	26
	.byte	54
	.space	3
	.word	11
	.word	26
	.byte	55
	.space	3
	.word	22
	.word	26
	.byte	56
	.space	3
	.word	33
	.word	26
	.byte	57
	.space	3
	.word	44
	.word	26
	.byte	45
	.space	3
	.word	55
	.word	17
	.byte	13
	.space	3
	.word	95
	.word	17
	.section	.rodata.keyboard_keys_row_1,"a"
	.align	2
	.type	keyboard_keys_row_1, %object
	.size	keyboard_keys_row_1, 72
keyboard_keys_row_1:
	.byte	48
	.space	3
	.word	0
	.word	12
	.byte	49
	.space	3
	.word	11
	.word	12
	.byte	50
	.space	3
	.word	22
	.word	12
	.byte	51
	.space	3
	.word	33
	.word	12
	.byte	52
	.space	3
	.word	44
	.word	12
	.byte	8
	.space	3
	.word	100
	.word	3
