@ Main firmware build of applications/services/desktop/views/desktop_view_pin_input.c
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
	.file	"desktop_view_pin_input.c"
	.text
	.section	.text.desktop_view_pin_input_timer_callback,"ax",%progbits
	.align	1
	.global	desktop_view_pin_input_timer_callback
	.syntax unified
	.thumb
	.thumb_func
	.type	desktop_view_pin_input_timer_callback, %function
desktop_view_pin_input_timer_callback:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	ldr	r3, [r0, #8]
	cbz	r3, .L1
	ldr	r0, [r0, #16]
	bx	r3	@ indirect register sibling call
.L1:
	bx	lr
	.size	desktop_view_pin_input_timer_callback, .-desktop_view_pin_input_timer_callback
	.section	.text.desktop_view_pin_input_exit,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	desktop_view_pin_input_exit, %function
desktop_view_pin_input_exit:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	ldr	r0, [r0, #20]
	b	furi_timer_stop
	.size	desktop_view_pin_input_exit, .-desktop_view_pin_input_exit
	.section	.text.desktop_view_pin_input_enter,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	desktop_view_pin_input_enter, %function
desktop_view_pin_input_enter:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	ldr	r0, [r0, #20]
	movw	r1, #15000
	b	furi_timer_start
	.size	desktop_view_pin_input_enter, .-desktop_view_pin_input_enter
	.section	.text.desktop_view_pin_input_input,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	desktop_view_pin_input_input, %function
desktop_view_pin_input_input:
	@ args = 0, pretend = 0, frame = 16
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r2, r3, r4, r5, r6, lr}
	mov	r5, r0
	ldr	r0, [r1]
	mov	r4, r1
	bl	view_get_model
	ldrb	r1, [r5, #5]	@ zero_extendqisi2
	movs	r2, #0
	cmp	r1, #2
	strd	r2, r2, [sp, #4]
	mov	r3, r0
	str	r2, [sp, #11]	@ unaligned
	bne	.L6
	ldrb	r1, [r5, #4]	@ zero_extendqisi2
	cmp	r1, #4
	beq	.L7
	bls	.L8
	cmp	r1, #5
	beq	.L9
	mov	ip, r2
	.syntax unified
	sukima65:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L8:
	ldrb	r2, [r3, #12]	@ zero_extendqisi2
	ldr	r0, [r4]
	cbnz	r2, .L22
	ldrb	r2, [r3, #10]	@ zero_extendqisi2
	cmp	r2, #9
	bhi	.L22
	adds	r5, r2, #1
	strb	r5, [r3, #10]
	strb	r1, [r3, r2]
.L22:
	movs	r1, #1
.L21:
	bl	view_commit_model
	b	.L13
.L7:
	ldrb	r2, [r0, #10]	@ zero_extendqisi2
	ldr	r6, [r4]
	cmp	r2, #3
	bls	.L14
	ldm	r0, {r0, r1, r2}
	add	r5, sp, #4
	stmia	r5!, {r0, r1}
	strh	r2, [r5], #2	@ movhi
	movs	r1, #1
	lsrs	r2, r2, #16
	mov	r0, r6
	strb	r2, [r5]
	bl	view_commit_model
	ldr	r3, [r4, #12]
	cbnz	r3, .L15
.L13:
	ldr	r0, [r4, #20]
	movw	r1, #15000
	bl	furi_timer_start
	movs	r0, #1
	add	sp, sp, #16
	@ sp needed
	pop	{r4, r5, r6, pc}
.L9:
	ldrb	r2, [r3, #12]	@ zero_extendqisi2
	ldr	r0, [r4]
	cmp	r2, #0
	bne	.L22
	ldrb	r1, [r3, #10]	@ zero_extendqisi2
	cbz	r1, .L17
	strb	r2, [r3, #10]
	b	.L22
.L14:
	movs	r1, #1
	mov	r0, r6
	b	.L21
.L17:
	movs	r1, #1
	bl	view_commit_model
	ldr	r3, [r4, #4]
	cmp	r3, #0
	beq	.L13
	ldr	r0, [r4, #16]
	blx	r3
	b	.L13
.L6:
	ldr	r0, [r4]
	movs	r1, #1
	b	.L21
.L15:
	ldr	r1, [r4, #16]
	add	r0, sp, #4
	blx	r3
	b	.L13
	.size	desktop_view_pin_input_input, .-desktop_view_pin_input_input
	.section	.rodata.desktop_view_pin_input_draw.str1.1,"aMS",%progbits,1
.LC0:
	.ascii	"= clear\000"
	.section	.text.desktop_view_pin_input_draw,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	desktop_view_pin_input_draw, %function
desktop_view_pin_input_draw:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r2, r4, r5, r6, r7, r8, r9, r10, fp, lr}
	mov	r4, r1
	movs	r1, #1
	mov	r5, r0
	bl	canvas_set_font
	ldrb	r3, [r4, #12]	@ zero_extendqisi2
	ldrb	r8, [r4, #10]	@ zero_extendqisi2
	cbnz	r3, .L24
	cmp	r8, #10
	beq	.L24
	add	r8, r8, #1
	cmp	r8, #4
	it	lt
	movlt	r8, #4
	uxtb	r8, r8
.L24:
	ldrb	r6, [r4, #13]	@ zero_extendqisi2
	ldrb	r7, [r4, #14]	@ zero_extendqisi2
	ldr	r10, .L67+12
	ldr	fp, .L67+16
	sub	r3, r8, r8, lsl #2
	add	r6, r6, r3, lsl #1
	subs	r7, r7, #6
	uxtb	r6, r6
	uxtb	r7, r7
	mov	r9, #0
.L25:
	cmp	r9, r8
	blt	.L35
	ldrb	r3, [r4, #10]	@ zero_extendqisi2
	cbz	r3, .L36
	ldrb	r3, [r4, #12]	@ zero_extendqisi2
	cbnz	r3, .L36
	ldr	r3, .L67
	movs	r2, #53
	movs	r1, #4
	mov	r0, r5
	bl	canvas_draw_icon
	ldr	r3, .L67+4
	movs	r2, #60
	movs	r1, #16
	mov	r0, r5
	bl	canvas_draw_str
.L36:
	ldr	r1, [r4, #40]
	cbz	r1, .L37
	ldrb	r3, [r4, #10]	@ zero_extendqisi2
	cmp	r3, #3
	bhi	.L38
	ldrb	r3, [r4, #12]	@ zero_extendqisi2
	cbz	r3, .L37
.L38:
	mov	r0, r5
	bl	elements_button_center
.L37:
	ldr	r3, [r4, #16]
	cbz	r3, .L39
	movs	r1, #0
	mov	r0, r5
	bl	canvas_set_font
	ldrb	r1, [r4, #20]	@ zero_extendqisi2
	ldr	r3, [r4, #16]
	ldrb	r2, [r4, #21]	@ zero_extendqisi2
	mov	r0, r5
	bl	canvas_draw_str
	movs	r1, #1
	mov	r0, r5
	bl	canvas_set_font
.L39:
	ldr	r3, [r4, #24]
	cbz	r3, .L40
	movs	r1, #1
	mov	r0, r5
	bl	canvas_set_font
	ldr	r3, [r4, #24]
	ldrb	r2, [r4, #29]	@ zero_extendqisi2
	ldrb	r1, [r4, #28]	@ zero_extendqisi2
	mov	r0, r5
	bl	canvas_draw_str
.L40:
	ldr	r3, [r4, #32]
	cbz	r3, .L23
	ldrb	r3, [r4, #10]	@ zero_extendqisi2
	cbnz	r3, .L23
	movs	r1, #1
	mov	r0, r5
	bl	canvas_set_font
	ldr	r3, [r4, #32]
	str	r3, [sp, #4]
	movs	r3, #3
	str	r3, [sp]
	ldrb	r2, [r4, #37]	@ zero_extendqisi2
	ldrb	r1, [r4, #36]	@ zero_extendqisi2
	movs	r3, #4
	mov	r0, r5
	bl	canvas_draw_str_aligned
.L23:
	add	sp, sp, #12
	@ sp needed
	pop	{r4, r5, r6, r7, r8, r9, r10, fp, pc}
.L35:
	movs	r3, #13
	str	r3, [sp]
	mov	r2, r7
	mov	r1, r6
	mov	r0, r5
	bl	canvas_draw_frame
	ldrb	r3, [r4, #10]	@ zero_extendqisi2
	cmp	r3, r9
	ble	.L26
	ldrb	r3, [r4, #11]	@ zero_extendqisi2
	cbz	r3, .L27
	mov	r3, fp
	adds	r2, r7, #3
	adds	r1, r6, #3
.L63:
	mov	r0, r5
	bl	canvas_draw_icon
	b	.L28
.L27:
	ldrb	r3, [r4, r9]	@ zero_extendqisi2
	cmp	r3, #3
	bhi	.L29
	tbb	[pc, r3]
.L31:
	.byte	(.L34-.L31)/2
	.byte	(.L33-.L31)/2
	.byte	(.L32-.L31)/2
	.byte	(.L30-.L31)/2
	.p2align 1
.L33:
	movs	r3, #2
.L66:
	str	r3, [sp]
	adds	r2, r7, #2
	mov	r3, r10
	adds	r1, r6, #3
.L64:
	mov	r0, r5
	bl	canvas_draw_icon_ex
.L28:
	adds	r6, r6, #12
	uxtb	r6, r6
	add	r9, r9, #1
	b	.L25
.L34:
	movs	r3, #0
	b	.L66
.L30:
	movs	r3, #3
.L65:
	str	r3, [sp]
	adds	r2, r7, #3
	mov	r3, r10
	adds	r1, r6, #2
	b	.L64
.L32:
	movs	r3, #1
	b	.L65
.L29:
	mov	ip, #0
	.syntax unified
	sukima397:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L26:
	bne	.L28
	ldr	r3, .L67+8
	add	r2, r7, #14
	adds	r1, r6, #4
	b	.L63
.L68:
	.align	2
.L67:
	.word	I_Pin_back_arrow_10x8
	.word	.LC0
	.word	I_Pin_pointer_5x3
	.word	I_Pin_arrow_up_7x9
	.word	I_Pin_star_7x7
	.size	desktop_view_pin_input_draw, .-desktop_view_pin_input_draw
	.section	.text.desktop_view_pin_input_alloc,"ax",%progbits
	.align	1
	.global	desktop_view_pin_input_alloc
	.syntax unified
	.thumb
	.thumb_func
	.type	desktop_view_pin_input_alloc, %function
desktop_view_pin_input_alloc:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	movs	r0, #24
	bl	malloc
	mov	r4, r0
	bl	view_alloc
	movs	r2, #44
	str	r0, [r4]
	movs	r1, #2
	bl	view_allocate_model
	ldr	r0, [r4]
	mov	r1, r4
	bl	view_set_context
	ldr	r0, [r4]
	ldr	r1, .L70
	bl	view_set_draw_callback
	ldr	r0, [r4]
	ldr	r1, .L70+4
	bl	view_set_input_callback
	mov	r2, r4
	movs	r1, #0
	ldr	r0, .L70+8
	bl	furi_timer_alloc
	ldr	r1, .L70+12
	str	r0, [r4, #20]
	ldr	r0, [r4]
	bl	view_set_enter_callback
	ldr	r1, .L70+16
	ldr	r0, [r4]
	bl	view_set_exit_callback
	ldr	r0, [r4]
	bl	view_get_model
	movs	r3, #64
	strb	r3, [r0, #13]
	movs	r1, #0
	movs	r3, #32
	strb	r3, [r0, #14]
	strb	r1, [r0, #10]
	ldr	r0, [r4]
	bl	view_commit_model
	mov	r0, r4
	pop	{r4, pc}
.L71:
	.align	2
.L70:
	.word	desktop_view_pin_input_draw
	.word	desktop_view_pin_input_input
	.word	desktop_view_pin_input_timer_callback
	.word	desktop_view_pin_input_enter
	.word	desktop_view_pin_input_exit
	.size	desktop_view_pin_input_alloc, .-desktop_view_pin_input_alloc
	.section	.text.desktop_view_pin_input_free,"ax",%progbits
	.align	1
	.global	desktop_view_pin_input_free
	.syntax unified
	.thumb
	.thumb_func
	.type	desktop_view_pin_input_free, %function
desktop_view_pin_input_free:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	mov	r4, r0
	ldr	r0, [r0, #20]
	bl	furi_timer_free
	ldr	r0, [r4]
	bl	view_free
	mov	r0, r4
	pop	{r4, lr}
	b	free
	.size	desktop_view_pin_input_free, .-desktop_view_pin_input_free
	.section	.text.desktop_view_pin_input_lock_input,"ax",%progbits
	.align	1
	.global	desktop_view_pin_input_lock_input
	.syntax unified
	.thumb
	.thumb_func
	.type	desktop_view_pin_input_lock_input, %function
desktop_view_pin_input_lock_input:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	mov	r4, r0
	ldr	r0, [r0]
	bl	view_get_model
	movs	r1, #1
	strb	r1, [r0, #12]
	ldr	r0, [r4]
	pop	{r4, lr}
	b	view_commit_model
	.size	desktop_view_pin_input_lock_input, .-desktop_view_pin_input_lock_input
	.section	.text.desktop_view_pin_input_unlock_input,"ax",%progbits
	.align	1
	.global	desktop_view_pin_input_unlock_input
	.syntax unified
	.thumb
	.thumb_func
	.type	desktop_view_pin_input_unlock_input, %function
desktop_view_pin_input_unlock_input:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	mov	r4, r0
	ldr	r0, [r0]
	bl	view_get_model
	movs	r3, #0
	strb	r3, [r0, #12]
	movs	r1, #1
	ldr	r0, [r4]
	pop	{r4, lr}
	b	view_commit_model
	.size	desktop_view_pin_input_unlock_input, .-desktop_view_pin_input_unlock_input
	.section	.text.desktop_view_pin_input_set_pin,"ax",%progbits
	.align	1
	.global	desktop_view_pin_input_set_pin
	.syntax unified
	.thumb
	.thumb_func
	.type	desktop_view_pin_input_set_pin, %function
desktop_view_pin_input_set_pin:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, lr}
	mov	r5, r0
	ldr	r0, [r0]
	mov	r4, r1
	bl	view_get_model
	ldr	r1, [r4, #4]	@ unaligned
	mov	r3, r0
	ldr	r0, [r4]	@ unaligned
	stmia	r3!, {r0, r1}
	ldrh	r1, [r4, #8]	@ unaligned
	ldrb	r2, [r4, #10]	@ zero_extendqisi2
	ldr	r0, [r5]
	strh	r1, [r3]	@ unaligned
	strb	r2, [r3, #2]
	movs	r1, #1
	pop	{r3, r4, r5, lr}
	b	view_commit_model
	.size	desktop_view_pin_input_set_pin, .-desktop_view_pin_input_set_pin
	.section	.text.desktop_view_pin_input_reset_pin,"ax",%progbits
	.align	1
	.global	desktop_view_pin_input_reset_pin
	.syntax unified
	.thumb
	.thumb_func
	.type	desktop_view_pin_input_reset_pin, %function
desktop_view_pin_input_reset_pin:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	mov	r4, r0
	ldr	r0, [r0]
	bl	view_get_model
	movs	r3, #0
	strb	r3, [r0, #10]
	ldr	r0, [r4]
	movs	r1, #1
	pop	{r4, lr}
	b	view_commit_model
	.size	desktop_view_pin_input_reset_pin, .-desktop_view_pin_input_reset_pin
	.section	.text.desktop_view_pin_input_hide_pin,"ax",%progbits
	.align	1
	.global	desktop_view_pin_input_hide_pin
	.syntax unified
	.thumb
	.thumb_func
	.type	desktop_view_pin_input_hide_pin, %function
desktop_view_pin_input_hide_pin:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, lr}
	mov	r4, r0
	ldr	r0, [r0]
	mov	r5, r1
	bl	view_get_model
	movs	r1, #1
	strb	r5, [r0, #11]
	ldr	r0, [r4]
	pop	{r3, r4, r5, lr}
	b	view_commit_model
	.size	desktop_view_pin_input_hide_pin, .-desktop_view_pin_input_hide_pin
	.section	.text.desktop_view_pin_input_set_label_button,"ax",%progbits
	.align	1
	.global	desktop_view_pin_input_set_label_button
	.syntax unified
	.thumb
	.thumb_func
	.type	desktop_view_pin_input_set_label_button, %function
desktop_view_pin_input_set_label_button:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, lr}
	mov	r4, r0
	ldr	r0, [r0]
	mov	r5, r1
	bl	view_get_model
	movs	r1, #1
	str	r5, [r0, #40]
	ldr	r0, [r4]
	pop	{r3, r4, r5, lr}
	b	view_commit_model
	.size	desktop_view_pin_input_set_label_button, .-desktop_view_pin_input_set_label_button
	.section	.text.desktop_view_pin_input_set_label_primary,"ax",%progbits
	.align	1
	.global	desktop_view_pin_input_set_label_primary
	.syntax unified
	.thumb
	.thumb_func
	.type	desktop_view_pin_input_set_label_primary, %function
desktop_view_pin_input_set_label_primary:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, r6, r7, lr}
	mov	r4, r0
	ldr	r0, [r0]
	mov	r6, r1
	mov	r5, r2
	mov	r7, r3
	bl	view_get_model
	strb	r6, [r0, #20]
	strb	r5, [r0, #21]
	str	r7, [r0, #16]
	movs	r1, #1
	ldr	r0, [r4]
	pop	{r3, r4, r5, r6, r7, lr}
	b	view_commit_model
	.size	desktop_view_pin_input_set_label_primary, .-desktop_view_pin_input_set_label_primary
	.section	.text.desktop_view_pin_input_set_label_secondary,"ax",%progbits
	.align	1
	.global	desktop_view_pin_input_set_label_secondary
	.syntax unified
	.thumb
	.thumb_func
	.type	desktop_view_pin_input_set_label_secondary, %function
desktop_view_pin_input_set_label_secondary:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, r6, r7, lr}
	mov	r4, r0
	ldr	r0, [r0]
	mov	r6, r1
	mov	r5, r2
	mov	r7, r3
	bl	view_get_model
	strb	r6, [r0, #28]
	strb	r5, [r0, #29]
	str	r7, [r0, #24]
	movs	r1, #1
	ldr	r0, [r4]
	pop	{r3, r4, r5, r6, r7, lr}
	b	view_commit_model
	.size	desktop_view_pin_input_set_label_secondary, .-desktop_view_pin_input_set_label_secondary
	.section	.text.desktop_view_pin_input_set_label_tertiary,"ax",%progbits
	.align	1
	.global	desktop_view_pin_input_set_label_tertiary
	.syntax unified
	.thumb
	.thumb_func
	.type	desktop_view_pin_input_set_label_tertiary, %function
desktop_view_pin_input_set_label_tertiary:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, r6, r7, lr}
	mov	r4, r0
	ldr	r0, [r0]
	mov	r6, r1
	mov	r5, r2
	mov	r7, r3
	bl	view_get_model
	strb	r6, [r0, #36]
	strb	r5, [r0, #37]
	str	r7, [r0, #32]
	movs	r1, #1
	ldr	r0, [r4]
	pop	{r3, r4, r5, r6, r7, lr}
	b	view_commit_model
	.size	desktop_view_pin_input_set_label_tertiary, .-desktop_view_pin_input_set_label_tertiary
	.section	.text.desktop_view_pin_input_set_pin_position,"ax",%progbits
	.align	1
	.global	desktop_view_pin_input_set_pin_position
	.syntax unified
	.thumb
	.thumb_func
	.type	desktop_view_pin_input_set_pin_position, %function
desktop_view_pin_input_set_pin_position:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, lr}
	mov	r4, r0
	ldr	r0, [r0]
	mov	r6, r1
	mov	r5, r2
	bl	view_get_model
	strb	r6, [r0, #13]
	strb	r5, [r0, #14]
	ldr	r0, [r4]
	movs	r1, #1
	pop	{r4, r5, r6, lr}
	b	view_commit_model
	.size	desktop_view_pin_input_set_pin_position, .-desktop_view_pin_input_set_pin_position
	.section	.text.desktop_view_pin_input_set_context,"ax",%progbits
	.align	1
	.global	desktop_view_pin_input_set_context
	.syntax unified
	.thumb
	.thumb_func
	.type	desktop_view_pin_input_set_context, %function
desktop_view_pin_input_set_context:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	str	r1, [r0, #16]
	bx	lr
	.size	desktop_view_pin_input_set_context, .-desktop_view_pin_input_set_context
	.section	.text.desktop_view_pin_input_set_timeout_callback,"ax",%progbits
	.align	1
	.global	desktop_view_pin_input_set_timeout_callback
	.syntax unified
	.thumb
	.thumb_func
	.type	desktop_view_pin_input_set_timeout_callback, %function
desktop_view_pin_input_set_timeout_callback:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	str	r1, [r0, #8]
	bx	lr
	.size	desktop_view_pin_input_set_timeout_callback, .-desktop_view_pin_input_set_timeout_callback
	.section	.text.desktop_view_pin_input_set_back_callback,"ax",%progbits
	.align	1
	.global	desktop_view_pin_input_set_back_callback
	.syntax unified
	.thumb
	.thumb_func
	.type	desktop_view_pin_input_set_back_callback, %function
desktop_view_pin_input_set_back_callback:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	str	r1, [r0, #4]
	bx	lr
	.size	desktop_view_pin_input_set_back_callback, .-desktop_view_pin_input_set_back_callback
	.section	.text.desktop_view_pin_input_set_done_callback,"ax",%progbits
	.align	1
	.global	desktop_view_pin_input_set_done_callback
	.syntax unified
	.thumb
	.thumb_func
	.type	desktop_view_pin_input_set_done_callback, %function
desktop_view_pin_input_set_done_callback:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	str	r1, [r0, #12]
	bx	lr
	.size	desktop_view_pin_input_set_done_callback, .-desktop_view_pin_input_set_done_callback
	.section	.text.desktop_view_pin_input_get_view,"ax",%progbits
	.align	1
	.global	desktop_view_pin_input_get_view
	.syntax unified
	.thumb
	.thumb_func
	.type	desktop_view_pin_input_get_view, %function
desktop_view_pin_input_get_view:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	ldr	r0, [r0]
	bx	lr
	.size	desktop_view_pin_input_get_view, .-desktop_view_pin_input_get_view
