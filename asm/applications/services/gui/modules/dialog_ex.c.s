@ Main firmware build of applications/services/gui/modules/dialog_ex.c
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
	.file	"dialog_ex.c"
	.text
	.section	.text.dialog_ex_view_input_callback,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	dialog_ex_view_input_callback, %function
dialog_ex_view_input_callback:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, r6, r7, r8, r9, lr}
	mov	r5, r0
	ldr	r0, [r1]
	mov	r4, r1
	bl	view_get_model
	mov	r6, r0
	ldr	r0, [r0, #24]
	bl	furi_string_size
	mov	r8, r0
	ldr	r0, [r6, #28]
	bl	furi_string_size
	mov	r7, r0
	ldr	r0, [r6, #32]
	bl	furi_string_size
	movs	r1, #0
	mov	r6, r0
	ldr	r0, [r4]
	bl	view_commit_model
	ldr	r3, [r4, #8]
	cmp	r3, #0
	beq	.L2
	ldrb	r2, [r5, #5]	@ zero_extendqisi2
	cmp	r2, #2
	bne	.L18
	ldrb	r0, [r5, #4]	@ zero_extendqisi2
	cmp	r0, #3
	bne	.L4
	cmp	r8, #0
	beq	.L18
	ldr	r1, [r4, #4]
	movs	r0, #0
.L44:
	blx	r3
	movs	r3, #1
.L3:
	ldrb	r2, [r5, #5]	@ zero_extendqisi2
	cbnz	r2, .L7
	ldrb	r9, [r4, #12]	@ zero_extendqisi2
	cmp	r9, #0
	beq	.L7
	ldrb	r0, [r5, #4]	@ zero_extendqisi2
	cmp	r0, #3
	bne	.L8
	cmp	r8, #0
	beq	.L7
.L45:
	ldrd	r1, r3, [r4, #4]
.L46:
	blx	r3
	mov	r3, r9
	b	.L7
.L4:
	cmp	r0, #4
	bne	.L6
	cbz	r7, .L18
	ldr	r1, [r4, #4]
	movs	r0, #1
	b	.L44
.L6:
	cmp	r0, #2
	bne	.L18
	cbz	r6, .L19
	ldr	r1, [r4, #4]
	b	.L44
.L18:
	movs	r3, #0
	b	.L3
.L19:
	mov	r3, r6
	b	.L3
.L8:
	cmp	r0, #4
	bne	.L10
	cmp	r7, #0
	bne	.L45
.L7:
	ldrb	r2, [r5, #5]	@ zero_extendqisi2
	cmp	r2, #1
	bne	.L2
	ldrb	r9, [r4, #12]	@ zero_extendqisi2
	cmp	r9, #0
	beq	.L2
	ldrb	r2, [r5, #4]	@ zero_extendqisi2
	cmp	r2, #3
	bne	.L11
	cmp	r8, #0
	beq	.L2
	ldrd	r1, r3, [r4, #4]
	movs	r0, #6
.L47:
	blx	r3
	mov	r3, r9
.L2:
	mov	r0, r3
	pop	{r3, r4, r5, r6, r7, r8, r9, pc}
.L10:
	cmp	r0, #2
	bne	.L7
	cmp	r6, #0
	beq	.L7
	ldrd	r1, r3, [r4, #4]
	movs	r0, #5
	b	.L46
.L11:
	cmp	r2, #4
	bne	.L13
	cmp	r7, #0
	beq	.L2
	ldrd	r1, r3, [r4, #4]
	movs	r0, #7
	b	.L47
.L13:
	cmp	r2, #2
	bne	.L2
	cmp	r6, #0
	beq	.L2
	ldrd	r1, r3, [r4, #4]
	movs	r0, #8
	b	.L47
	.size	dialog_ex_view_input_callback, .-dialog_ex_view_input_callback
	.section	.text.dialog_ex_view_draw_callback,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	dialog_ex_view_draw_callback, %function
dialog_ex_view_draw_callback:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r2, r4, r5, r6, r7, r8, r9, lr}
	mov	r4, r1
	movs	r1, #1
	mov	r5, r0
	bl	canvas_set_color
	ldr	r3, [r4, #20]
	cbz	r3, .L49
	ldrsb	r2, [r4, #17]
	ldrsb	r1, [r4, #16]
	mov	r0, r5
	bl	canvas_draw_icon
.L49:
	mov	r0, r5
	movs	r1, #0
	bl	canvas_set_font
	ldr	r0, [r4]
	bl	furi_string_size
	cbz	r0, .L50
	ldr	r0, [r4]
	ldrb	r6, [r4, #4]	@ zero_extendqisi2
	ldrb	r7, [r4, #5]	@ zero_extendqisi2
	ldrb	r8, [r4, #6]	@ zero_extendqisi2
	ldrb	r9, [r4, #7]	@ zero_extendqisi2
	bl	furi_string_get_cstr
	mov	r3, r8
	strd	r9, r0, [sp]
	mov	r2, r7
	mov	r1, r6
	mov	r0, r5
	bl	elements_multiline_text_aligned
.L50:
	mov	r0, r5
	movs	r1, #1
	bl	canvas_set_font
	ldr	r0, [r4, #8]
	bl	furi_string_size
	cbz	r0, .L51
	ldr	r0, [r4, #8]
	ldrb	r6, [r4, #12]	@ zero_extendqisi2
	ldrb	r7, [r4, #13]	@ zero_extendqisi2
	ldrb	r8, [r4, #14]	@ zero_extendqisi2
	ldrb	r9, [r4, #15]	@ zero_extendqisi2
	bl	furi_string_get_cstr
	mov	r3, r8
	strd	r9, r0, [sp]
	mov	r2, r7
	mov	r1, r6
	mov	r0, r5
	bl	elements_multiline_text_aligned
.L51:
	ldr	r0, [r4, #24]
	bl	furi_string_size
	cbz	r0, .L52
	ldr	r0, [r4, #24]
	bl	furi_string_get_cstr
	mov	r1, r0
	mov	r0, r5
	bl	elements_button_left
.L52:
	ldr	r0, [r4, #28]
	bl	furi_string_size
	cbz	r0, .L53
	ldr	r0, [r4, #28]
	bl	furi_string_get_cstr
	mov	r1, r0
	mov	r0, r5
	bl	elements_button_center
.L53:
	ldr	r0, [r4, #32]
	bl	furi_string_size
	cbz	r0, .L48
	ldr	r0, [r4, #32]
	bl	furi_string_get_cstr
	mov	r1, r0
	mov	r0, r5
	add	sp, sp, #12
	@ sp needed
	pop	{r4, r5, r6, r7, r8, r9, lr}
	b	elements_button_right
.L48:
	add	sp, sp, #12
	@ sp needed
	pop	{r4, r5, r6, r7, r8, r9, pc}
	.size	dialog_ex_view_draw_callback, .-dialog_ex_view_draw_callback
	.section	.text.dialog_ex_alloc,"ax",%progbits
	.align	1
	.global	dialog_ex_alloc
	.syntax unified
	.thumb
	.thumb_func
	.type	dialog_ex_alloc, %function
dialog_ex_alloc:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, lr}
	movs	r0, #16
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
	ldr	r1, .L71
	bl	view_set_draw_callback
	ldr	r1, .L71+4
	ldr	r0, [r4]
	bl	view_set_input_callback
	ldr	r0, [r4]
	bl	view_get_model
	mov	r5, r0
	bl	furi_string_alloc
	mov	r6, #50331648
	str	r6, [r5, #4]
	str	r0, [r5]
	bl	furi_string_alloc
	strd	r0, r6, [r5, #8]
	movs	r6, #0
	strh	r6, [r5, #16]	@ movhi
	str	r6, [r5, #20]
	bl	furi_string_alloc
	str	r0, [r5, #24]
	bl	furi_string_alloc
	str	r0, [r5, #28]
	bl	furi_string_alloc
	mov	r1, r6
	str	r0, [r5, #32]
	ldr	r0, [r4]
	bl	view_commit_model
	strb	r6, [r4, #12]
	mov	r0, r4
	pop	{r4, r5, r6, pc}
.L72:
	.align	2
.L71:
	.word	dialog_ex_view_draw_callback
	.word	dialog_ex_view_input_callback
	.size	dialog_ex_alloc, .-dialog_ex_alloc
	.section	.text.dialog_ex_free,"ax",%progbits
	.align	1
	.global	dialog_ex_free
	.syntax unified
	.thumb
	.thumb_func
	.type	dialog_ex_free, %function
dialog_ex_free:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, lr}
	mov	r4, r0
	cbnz	r0, .L74
	mov	ip, #2
	.syntax unified
	sukima375:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L74:
	ldr	r0, [r0]
	bl	view_get_model
	mov	r5, r0
	ldr	r0, [r0]
	bl	furi_string_free
	ldr	r0, [r5, #8]
	bl	furi_string_free
	ldr	r0, [r5, #24]
	bl	furi_string_free
	ldr	r0, [r5, #28]
	bl	furi_string_free
	ldr	r0, [r5, #32]
	bl	furi_string_free
	ldr	r0, [r4]
	movs	r1, #0
	bl	view_commit_model
	ldr	r0, [r4]
	bl	view_free
	mov	r0, r4
	pop	{r3, r4, r5, lr}
	b	free
	.size	dialog_ex_free, .-dialog_ex_free
	.section	.text.dialog_ex_get_view,"ax",%progbits
	.align	1
	.global	dialog_ex_get_view
	.syntax unified
	.thumb
	.thumb_func
	.type	dialog_ex_get_view, %function
dialog_ex_get_view:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, lr}
	cbnz	r0, .L76
	mov	ip, #2
	.syntax unified
	sukima413:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L76:
	ldr	r0, [r0]
	pop	{r3, pc}
	.size	dialog_ex_get_view, .-dialog_ex_get_view
	.section	.text.dialog_ex_set_result_callback,"ax",%progbits
	.align	1
	.global	dialog_ex_set_result_callback
	.syntax unified
	.thumb
	.thumb_func
	.type	dialog_ex_set_result_callback, %function
dialog_ex_set_result_callback:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, lr}
	cbnz	r0, .L78
	mov	ip, #2
	.syntax unified
	sukima434:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L78:
	str	r1, [r0, #8]
	pop	{r3, pc}
	.size	dialog_ex_set_result_callback, .-dialog_ex_set_result_callback
	.section	.text.dialog_ex_set_context,"ax",%progbits
	.align	1
	.global	dialog_ex_set_context
	.syntax unified
	.thumb
	.thumb_func
	.type	dialog_ex_set_context, %function
dialog_ex_set_context:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, lr}
	cbnz	r0, .L80
	mov	ip, #2
	.syntax unified
	sukima453:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L80:
	str	r1, [r0, #4]
	pop	{r3, pc}
	.size	dialog_ex_set_context, .-dialog_ex_set_context
	.section	.rodata.dialog_ex_set_header.str1.1,"aMS",%progbits,1
.LC0:
	.ascii	"\000"
	.section	.text.dialog_ex_set_header,"ax",%progbits
	.align	1
	.global	dialog_ex_set_header
	.syntax unified
	.thumb
	.thumb_func
	.type	dialog_ex_set_header, %function
dialog_ex_set_header:
	@ args = 8, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, r8, r9, r10, lr}
	mov	r6, r1
	ldrb	r10, [sp, #32]	@ zero_extendqisi2
	ldrb	r9, [sp, #36]	@ zero_extendqisi2
	mov	r8, r2
	mov	r7, r3
	mov	r5, r0
	cbnz	r0, .L82
	mov	ip, #2
	.syntax unified
	sukima478:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L82:
	ldr	r0, [r0]
	bl	view_get_model
	ldr	r3, .L84
	mov	r4, r0
	cmp	r6, #0
	ite	ne
	movne	r1, r6
	moveq	r1, r3
	ldr	r0, [r0]
	bl	furi_string_set_str
	strb	r8, [r4, #4]
	strb	r7, [r4, #5]
	strb	r10, [r4, #6]
	strb	r9, [r4, #7]
	ldr	r0, [r5]
	movs	r1, #1
	pop	{r4, r5, r6, r7, r8, r9, r10, lr}
	b	view_commit_model
.L85:
	.align	2
.L84:
	.word	.LC0
	.size	dialog_ex_set_header, .-dialog_ex_set_header
	.section	.text.dialog_ex_set_text,"ax",%progbits
	.align	1
	.global	dialog_ex_set_text
	.syntax unified
	.thumb
	.thumb_func
	.type	dialog_ex_set_text, %function
dialog_ex_set_text:
	@ args = 8, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, r8, r9, r10, lr}
	mov	r6, r1
	ldrb	r10, [sp, #32]	@ zero_extendqisi2
	ldrb	r9, [sp, #36]	@ zero_extendqisi2
	mov	r8, r2
	mov	r7, r3
	mov	r5, r0
	cbnz	r0, .L87
	mov	ip, #2
	.syntax unified
	sukima525:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L87:
	ldr	r0, [r0]
	bl	view_get_model
	ldr	r3, .L89
	mov	r4, r0
	cmp	r6, #0
	ite	ne
	movne	r1, r6
	moveq	r1, r3
	ldr	r0, [r0, #8]
	bl	furi_string_set_str
	strb	r8, [r4, #12]
	strb	r7, [r4, #13]
	strb	r10, [r4, #14]
	strb	r9, [r4, #15]
	ldr	r0, [r5]
	movs	r1, #1
	pop	{r4, r5, r6, r7, r8, r9, r10, lr}
	b	view_commit_model
.L90:
	.align	2
.L89:
	.word	.LC0
	.size	dialog_ex_set_text, .-dialog_ex_set_text
	.section	.text.dialog_ex_set_icon,"ax",%progbits
	.align	1
	.global	dialog_ex_set_icon
	.syntax unified
	.thumb
	.thumb_func
	.type	dialog_ex_set_icon, %function
dialog_ex_set_icon:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, r6, r7, lr}
	mov	r7, r1
	mov	r6, r2
	mov	r5, r3
	mov	r4, r0
	cbnz	r0, .L92
	mov	ip, #2
	.syntax unified
	sukima570:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L92:
	ldr	r0, [r0]
	bl	view_get_model
	strb	r7, [r0, #16]
	strb	r6, [r0, #17]
	str	r5, [r0, #20]
	movs	r1, #1
	ldr	r0, [r4]
	pop	{r3, r4, r5, r6, r7, lr}
	b	view_commit_model
	.size	dialog_ex_set_icon, .-dialog_ex_set_icon
	.section	.text.dialog_ex_set_left_button_text,"ax",%progbits
	.align	1
	.global	dialog_ex_set_left_button_text
	.syntax unified
	.thumb
	.thumb_func
	.type	dialog_ex_set_left_button_text, %function
dialog_ex_set_left_button_text:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, lr}
	mov	r5, r1
	mov	r4, r0
	cbnz	r0, .L94
	mov	ip, #2
	.syntax unified
	sukima598:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L94:
	ldr	r0, [r0]
	bl	view_get_model
	ldr	r3, .L96
	ldr	r0, [r0, #24]
	cmp	r5, #0
	ite	ne
	movne	r1, r5
	moveq	r1, r3
	bl	furi_string_set_str
	ldr	r0, [r4]
	movs	r1, #1
	pop	{r3, r4, r5, lr}
	b	view_commit_model
.L97:
	.align	2
.L96:
	.word	.LC0
	.size	dialog_ex_set_left_button_text, .-dialog_ex_set_left_button_text
	.section	.text.dialog_ex_set_center_button_text,"ax",%progbits
	.align	1
	.global	dialog_ex_set_center_button_text
	.syntax unified
	.thumb
	.thumb_func
	.type	dialog_ex_set_center_button_text, %function
dialog_ex_set_center_button_text:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, lr}
	mov	r5, r1
	mov	r4, r0
	cbnz	r0, .L99
	mov	ip, #2
	.syntax unified
	sukima637:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L99:
	ldr	r0, [r0]
	bl	view_get_model
	ldr	r3, .L101
	ldr	r0, [r0, #28]
	cmp	r5, #0
	ite	ne
	movne	r1, r5
	moveq	r1, r3
	bl	furi_string_set_str
	ldr	r0, [r4]
	movs	r1, #1
	pop	{r3, r4, r5, lr}
	b	view_commit_model
.L102:
	.align	2
.L101:
	.word	.LC0
	.size	dialog_ex_set_center_button_text, .-dialog_ex_set_center_button_text
	.section	.text.dialog_ex_set_right_button_text,"ax",%progbits
	.align	1
	.global	dialog_ex_set_right_button_text
	.syntax unified
	.thumb
	.thumb_func
	.type	dialog_ex_set_right_button_text, %function
dialog_ex_set_right_button_text:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, lr}
	mov	r5, r1
	mov	r4, r0
	cbnz	r0, .L104
	mov	ip, #2
	.syntax unified
	sukima676:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L104:
	ldr	r0, [r0]
	bl	view_get_model
	ldr	r3, .L106
	ldr	r0, [r0, #32]
	cmp	r5, #0
	ite	ne
	movne	r1, r5
	moveq	r1, r3
	bl	furi_string_set_str
	ldr	r0, [r4]
	movs	r1, #1
	pop	{r3, r4, r5, lr}
	b	view_commit_model
.L107:
	.align	2
.L106:
	.word	.LC0
	.size	dialog_ex_set_right_button_text, .-dialog_ex_set_right_button_text
	.section	.text.dialog_ex_reset,"ax",%progbits
	.align	1
	.global	dialog_ex_reset
	.syntax unified
	.thumb
	.thumb_func
	.type	dialog_ex_reset, %function
dialog_ex_reset:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, lr}
	mov	r5, r0
	cbnz	r0, .L109
	mov	ip, #2
	.syntax unified
	sukima714:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L109:
	ldr	r0, [r0]
	bl	view_get_model
	movs	r6, #0
	mov	r4, r0
	str	r6, [r0, #20]
	ldr	r0, [r0]
	bl	furi_string_reset
	ldr	r0, [r4, #8]
	bl	furi_string_reset
	ldr	r0, [r4, #24]
	bl	furi_string_reset
	ldr	r0, [r4, #28]
	bl	furi_string_reset
	ldr	r0, [r4, #32]
	bl	furi_string_reset
	ldr	r0, [r5]
	movs	r1, #1
	bl	view_commit_model
	strd	r6, r6, [r5, #4]
	pop	{r4, r5, r6, pc}
	.size	dialog_ex_reset, .-dialog_ex_reset
	.section	.text.dialog_ex_enable_extended_events,"ax",%progbits
	.align	1
	.global	dialog_ex_enable_extended_events
	.syntax unified
	.thumb
	.thumb_func
	.type	dialog_ex_enable_extended_events, %function
dialog_ex_enable_extended_events:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, lr}
	cbnz	r0, .L111
	mov	ip, #2
	.syntax unified
	sukima751:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L111:
	movs	r3, #1
	strb	r3, [r0, #12]
	pop	{r3, pc}
	.size	dialog_ex_enable_extended_events, .-dialog_ex_enable_extended_events
	.section	.text.dialog_ex_disable_extended_events,"ax",%progbits
	.align	1
	.global	dialog_ex_disable_extended_events
	.syntax unified
	.thumb
	.thumb_func
	.type	dialog_ex_disable_extended_events, %function
dialog_ex_disable_extended_events:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, lr}
	cbnz	r0, .L113
	mov	ip, #2
	.syntax unified
	sukima771:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L113:
	movs	r3, #0
	strb	r3, [r0, #12]
	pop	{r3, pc}
	.size	dialog_ex_disable_extended_events, .-dialog_ex_disable_extended_events
