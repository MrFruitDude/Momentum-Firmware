@ Main firmware build of applications/services/gui/elements.c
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
	.file	"elements.c"
	.text
	.section	.text.elements_get_max_chars_to_fit,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	elements_get_max_chars_to_fit, %function
elements_get_max_chars_to_fit:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, r6, r7, r8, r9, lr}
	mov	r7, r0
	mov	r8, r1
	mov	r0, r2
	movs	r1, #10
	mov	r6, r2
	mov	r4, r3
	bl	strchr
	cbnz	r0, .L2
	mov	r0, r6
	bl	strlen
	add	r0, r0, r6
.L2:
	subs	r5, r0, r6
	mov	r0, r6
	bl	furi_string_alloc_set_str
	mov	r1, r5
	mov	r9, r0
	bl	furi_string_left
	mov	r0, r9
	bl	furi_string_get_cstr
	mov	r1, r0
	mov	r0, r7
	bl	canvas_string_width
	cmp	r8, #4
	mov	r6, r0
	bne	.L3
	mov	r0, r7
	bl	canvas_width
	cmp	r4, r0, lsr #1
	ble	.L4
	mov	r0, r7
	bl	canvas_width
	subs	r0, r0, r4
	lsls	r4, r0, #1
.L5:
	cmp	r4, r6
	bcs	.L8
	subs	r4, r6, r4
	vmov	s15, r4	@ int
	vmov	s14, r5	@ int
	vcvt.f32.u32	s0, s15
	vmov	s15, r6	@ int
	vcvt.f32.u32	s13, s14
	vcvt.f32.u32	s15, s15
	vdiv.f32	s14, s15, s13
	vdiv.f32	s0, s0, s14
	bl	ceilf
	vcvt.u32.f32	s15, s0
	vmov	r3, s15	@ int
	cbz	r3, .L8
	subs	r5, r5, #1
	cmp	r3, #5
	ite	cs
	subcs	r5, r5, r3
	subcc	r5, r5, #5
.L8:
	mov	r0, r9
	bl	furi_string_free
	mov	r0, r5
	pop	{r3, r4, r5, r6, r7, r8, r9, pc}
.L4:
	lsls	r4, r4, #1
	b	.L5
.L3:
	cmp	r8, #0
	bne	.L6
	mov	r0, r7
	bl	canvas_width
	subs	r4, r0, r4
	b	.L5
.L6:
	cmp	r8, #1
	beq	.L5
	mov	ip, #0
	.syntax unified
	sukima108:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
	.size	elements_get_max_chars_to_fit, .-elements_get_max_chars_to_fit
	.section	.text.elements_string_fit_size,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	elements_string_fit_size, %function
elements_string_fit_size:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, r6, r7, r8, r9, r10, fp, lr}
	movs	r4, #0
	strb	r4, [r0, #106]
	mov	r7, r1
	mov	r6, r0
	mov	r8, r2
	mov	r9, r3
	bl	u8x8_utf8_init
	subs	r7, r7, #1
	mov	r10, #1
	mov	r5, r4
	mov	fp, r4
.L13:
	cmp	r10, r8
	bhi	.L12
	ldrb	r1, [r7, #1]!	@ zero_extendqisi2
	mov	r0, r6
	bl	u8x8_utf8_next
	movw	r3, #65535
	cmp	r0, r3
	mov	r1, r0
	bne	.L14
	cmp	r5, r9
	it	ls
	movls	r4, r8
.L12:
	mov	r0, r4
	pop	{r3, r4, r5, r6, r7, r8, r9, r10, fp, pc}
.L14:
	movw	r3, #65534
	cmp	r0, r3
	beq	.L16
	mov	r0, r6
	bl	u8g2_GetGlyphWidth
	ldrsb	r1, [r6, #106]
	uxtah	r0, fp, r0
	cbz	r1, .L17
	ldrsb	r5, [r6, #144]
	add	r5, r5, r1
	add	r5, r5, fp
	uxth	r5, r5
.L18:
	uxth	fp, r0
.L16:
	cmp	r5, r9
	it	ls
	movls	r4, r10
	add	r10, r10, #1
	b	.L13
.L17:
	uxth	r5, r0
	b	.L18
	.size	elements_string_fit_size, .-elements_string_fit_size
	.section	.text.elements_progress_bar,"ax",%progbits
	.align	1
	.global	elements_progress_bar
	.syntax unified
	.thumb
	.thumb_func
	.type	elements_progress_bar, %function
elements_progress_bar:
	@ args = 0, pretend = 0, frame = 8
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, r8, r9, r10, lr}
	vpush.64	{d8}
	mov	r5, r1
	sub	sp, sp, #16
	mov	r6, r2
	mov	r7, r3
	mov	r4, r0
	cbnz	r0, .L24
.L25:
	mov	ip, #2
	.syntax unified
	sukima204:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L24:
	vcmpe.f32	s0, #0
	vmrs	APSR_nzcv, FPSCR
	blt	.L25
	vmov.f32	s15, #1.0e+0
	vcmpe.f32	s0, s15
	vmrs	APSR_nzcv, FPSCR
	bhi	.L25
	subs	r3, r3, #2
	vmov	s15, r3	@ int
	vcvt.f32.u32	s15, s15
	str	r3, [sp, #12]
	vmul.f32	s0, s15, s0
	bl	roundf
	add	r8, r5, #1
	mov	r0, r4
	add	r9, r6, #1
	mov	r10, #7
	movs	r1, #0
	vmov.f32	s16, s0
	bl	canvas_set_color
	ldr	r3, [sp, #12]
	str	r10, [sp]
	mov	r2, r9
	mov	r1, r8
	mov	r0, r4
	bl	canvas_draw_box
	mov	r0, r4
	movs	r1, #1
	bl	canvas_set_color
	movs	r3, #9
	movs	r2, #3
	strd	r3, r2, [sp]
	mov	r1, r5
	mov	r3, r7
	mov	r2, r6
	mov	r0, r4
	bl	canvas_draw_rframe
	vcvt.u32.f32	s15, s16
	str	r10, [sp]
	vmov	r3, s15	@ int
	mov	r2, r9
	mov	r1, r8
	mov	r0, r4
	bl	canvas_draw_box
	add	sp, sp, #16
	@ sp needed
	vldm	sp!, {d8}
	pop	{r4, r5, r6, r7, r8, r9, r10, pc}
	.size	elements_progress_bar, .-elements_progress_bar
	.section	.text.elements_progress_bar_with_text,"ax",%progbits
	.align	1
	.global	elements_progress_bar_with_text
	.syntax unified
	.thumb
	.thumb_func
	.type	elements_progress_bar_with_text, %function
elements_progress_bar_with_text:
	@ args = 4, pretend = 0, frame = 8
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, r8, r9, r10, lr}
	vpush.64	{d8}
	mov	r5, r1
	sub	sp, sp, #16
	mov	r7, r2
	mov	r6, r3
	mov	r4, r0
	cbnz	r0, .L30
.L31:
	mov	ip, #2
	.syntax unified
	sukima281:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L30:
	vcmpe.f32	s0, #0
	vmrs	APSR_nzcv, FPSCR
	blt	.L31
	vmov.f32	s15, #1.0e+0
	vcmpe.f32	s0, s15
	vmrs	APSR_nzcv, FPSCR
	bhi	.L31
	subs	r3, r3, #2
	vmov	s15, r3	@ int
	vcvt.f32.u32	s15, s15
	str	r3, [sp, #12]
	vmul.f32	s0, s15, s0
	bl	roundf
	add	r8, r5, #1
	mov	r0, r4
	add	r9, r7, #1
	mov	r10, #9
	movs	r1, #0
	vmov.f32	s16, s0
	bl	canvas_set_color
	ldr	r3, [sp, #12]
	str	r10, [sp]
	mov	r2, r9
	mov	r1, r8
	mov	r0, r4
	bl	canvas_draw_box
	mov	r0, r4
	movs	r1, #1
	bl	canvas_set_color
	movs	r3, #11
	movs	r2, #3
	strd	r3, r2, [sp]
	mov	r1, r5
	mov	r3, r6
	mov	r2, r7
	mov	r0, r4
	bl	canvas_draw_rframe
	vcvt.u32.f32	s15, s16
	mov	r2, r9
	vmov	r3, s15	@ int
	mov	r1, r8
	mov	r0, r4
	str	r10, [sp]
	bl	canvas_draw_box
	mov	r0, r4
	movs	r1, #2
	bl	canvas_set_color
	mov	r0, r4
	movs	r1, #1
	bl	canvas_set_font
	ldr	r3, [sp, #56]
	str	r3, [sp, #4]
	movs	r3, #2
	str	r3, [sp]
	adds	r2, r7, #2
	movs	r3, #4
	add	r1, r5, r6, lsr #1
	mov	r0, r4
	bl	canvas_draw_str_aligned
	add	sp, sp, #16
	@ sp needed
	vldm	sp!, {d8}
	pop	{r4, r5, r6, r7, r8, r9, r10, pc}
	.size	elements_progress_bar_with_text, .-elements_progress_bar_with_text
	.section	.text.elements_scrollbar_pos,"ax",%progbits
	.align	1
	.global	elements_scrollbar_pos
	.syntax unified
	.thumb
	.thumb_func
	.type	elements_scrollbar_pos, %function
elements_scrollbar_pos:
	@ args = 8, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, r8, r9, lr}
	vpush.64	{d8}
	sub	sp, sp, #12
	vldr.32	s16, [sp, #48]	@ int
	ldr	r7, [sp, #52]
	mov	r8, r1
	mov	r4, r2
	mov	r6, r3
	mov	r5, r0
	cbnz	r0, .L36
	mov	ip, #2
	.syntax unified
	sukima377:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L36:
	movs	r1, #0
	sub	r9, r8, #3
	bl	canvas_set_color
	movs	r3, #3
	mov	r2, r4
	mov	r1, r9
	mov	r0, r5
	str	r6, [sp]
	bl	canvas_draw_box
	movs	r1, #1
	mov	r0, r5
	bl	canvas_set_color
	movs	r3, #1
	str	r3, [sp]
	mov	r2, r4
	bic	r3, r6, r6, asr #31
	sub	r1, r8, #2
	mov	r0, r5
	bl	canvas_draw_dots
	cbz	r7, .L35
	vmov	s14, r7	@ int
	vmov	s15, r6	@ int
	vcvt.f32.u32	s13, s14
	vcvt.f32.u32	s15, s15
	vcvt.f32.u32	s16, s16
	vdiv.f32	s14, s15, s13
	movs	r3, #3
	mov	r1, r9
	mov	r0, r5
	vmov	s15, r4	@ int
	vcvt.f32.s32	s15, s15
	vmov.f32	s13, #1.0e+0
	vfma.f32	s15, s16, s14
	vcmpe.f32	s14, s13
	vcvt.s32.f32	s15, s15
	vmrs	APSR_nzcv, FPSCR
	it	le
	vmovle.f32	s14, s13
	vcvt.u32.f32	s14, s14
	vmov	r2, s15	@ int
	vstr.32	s14, [sp, #48]	@ int
	add	sp, sp, #12
	@ sp needed
	vldm	sp!, {d8}
	pop	{r4, r5, r6, r7, r8, r9, lr}
	b	canvas_draw_box
.L35:
	add	sp, sp, #12
	@ sp needed
	vldm	sp!, {d8}
	pop	{r4, r5, r6, r7, r8, r9, pc}
	.size	elements_scrollbar_pos, .-elements_scrollbar_pos
	.section	.text.elements_scrollbar_horizontal,"ax",%progbits
	.align	1
	.global	elements_scrollbar_horizontal
	.syntax unified
	.thumb
	.thumb_func
	.type	elements_scrollbar_horizontal, %function
elements_scrollbar_horizontal:
	@ args = 8, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, r8, r9, lr}
	vpush.64	{d8}
	sub	sp, sp, #12
	vldr.32	s16, [sp, #48]	@ int
	ldr	r7, [sp, #52]
	mov	r4, r1
	mov	r8, r2
	mov	r5, r3
	mov	r6, r0
	cbnz	r0, .L42
	mov	ip, #2
	.syntax unified
	sukima462:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L42:
	movs	r1, #0
	bl	canvas_set_color
	sub	r9, r8, #3
	movs	r3, #3
	str	r3, [sp]
	mov	r2, r9
	mov	r3, r5
	mov	r1, r4
	mov	r0, r6
	bl	canvas_draw_box
	movs	r1, #1
	mov	r0, r6
	bl	canvas_set_color
	adds	r3, r4, r5
	cmp	r4, r3
	bcs	.L43
	movs	r3, #0
	str	r3, [sp]
	sub	r2, r8, #2
	mov	r3, r5
	mov	r1, r4
	mov	r0, r6
	bl	canvas_draw_dots
.L43:
	cbz	r7, .L41
	vmov	s14, r7	@ int
	vmov	s15, r5	@ int
	vcvt.f32.u32	s13, s14
	vcvt.f32.u32	s15, s15
	vcvt.f32.u32	s16, s16
	vdiv.f32	s14, s15, s13
	movs	r3, #3
	str	r3, [sp, #48]
	mov	r2, r9
	mov	r0, r6
	vmov	s15, r4	@ int
	vcvt.f32.s32	s15, s15
	vmov.f32	s13, #1.0e+0
	vfma.f32	s15, s16, s14
	vcmpe.f32	s14, s13
	vmrs	APSR_nzcv, FPSCR
	it	le
	vmovle.f32	s14, s13
	vcvt.u32.f32	s14, s14
	vcvt.s32.f32	s15, s15
	vmov	r3, s14	@ int
	vmov	r1, s15	@ int
	add	sp, sp, #12
	@ sp needed
	vldm	sp!, {d8}
	pop	{r4, r5, r6, r7, r8, r9, lr}
	b	canvas_draw_box
.L41:
	add	sp, sp, #12
	@ sp needed
	vldm	sp!, {d8}
	pop	{r4, r5, r6, r7, r8, r9, pc}
	.size	elements_scrollbar_horizontal, .-elements_scrollbar_horizontal
	.section	.text.elements_scrollbar,"ax",%progbits
	.align	1
	.global	elements_scrollbar
	.syntax unified
	.thumb
	.thumb_func
	.type	elements_scrollbar, %function
elements_scrollbar:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, r8, lr}
	vpush.64	{d8}
	mov	r6, r2
	vmov	s16, r1	@ int
	sub	sp, sp, #8
	mov	r4, r0
	cbnz	r0, .L49
	mov	ip, #2
	.syntax unified
	sukima552:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L49:
	bl	canvas_width
	mov	r7, r0
	mov	r0, r4
	bl	canvas_height
	sub	r8, r7, #3
	mov	r5, r0
	movs	r1, #0
	mov	r0, r4
	bl	canvas_set_color
	movs	r3, #3
	movs	r2, #0
	mov	r1, r8
	mov	r0, r4
	str	r5, [sp]
	bl	canvas_draw_box
	movs	r1, #1
	mov	r0, r4
	bl	canvas_set_color
	movs	r3, #1
	str	r3, [sp]
	movs	r2, #0
	mov	r3, r5
	subs	r1, r7, #2
	mov	r0, r4
	bl	canvas_draw_dots
	cbz	r6, .L48
	vmov	s15, r5	@ int
	vcvt.f32.u32	s14, s15
	vmov	s15, r6	@ int
	vcvt.f32.u32	s13, s15
	vcvt.f32.u32	s16, s16
	vdiv.f32	s15, s14, s13
	movs	r3, #3
	mov	r1, r8
	mov	r0, r4
	vmov.f32	s14, #1.0e+0
	vcmpe.f32	s15, s14
	vmrs	APSR_nzcv, FPSCR
	vmul.f32	s16, s16, s15
	it	le
	vmovle.f32	s15, s14
	vcvt.u32.f32	s15, s15
	vstr.32	s15, [sp]	@ int
	vcvt.s32.f32	s15, s16
	vmov	r2, s15	@ int
	bl	canvas_draw_box
.L48:
	add	sp, sp, #8
	@ sp needed
	vldm	sp!, {d8}
	pop	{r4, r5, r6, r7, r8, pc}
	.size	elements_scrollbar, .-elements_scrollbar
	.section	.text.elements_frame,"ax",%progbits
	.align	1
	.global	elements_frame
	.syntax unified
	.thumb
	.thumb_func
	.type	elements_frame, %function
elements_frame:
	@ args = 4, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r2, r4, r5, r6, r7, r8, r9, r10, fp, lr}
	ldr	r4, [sp, #48]
	mov	fp, r1
	mov	r6, r2
	mov	r5, r0
	cbnz	r0, .L58
	mov	ip, #2
	.syntax unified
	sukima629:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L58:
	adds	r7, r1, r3
	add	r9, r1, #2
	add	r4, r4, r6
	str	r2, [sp]
	subs	r3, r7, #2
	mov	r1, r9
	bl	canvas_draw_line
	add	r8, fp, #1
	subs	r2, r4, #1
	add	r10, r7, #-1
	str	r2, [sp]
	mov	r3, r7
	mov	r1, r8
	mov	r0, r5
	bl	canvas_draw_line
	str	r4, [sp]
	mov	r3, r10
	mov	r2, r4
	mov	r1, r9
	subs	r4, r4, #2
	add	r9, r6, #2
	mov	r0, r5
	bl	canvas_draw_line
	adds	r6, r6, #1
	mov	r3, fp
	mov	r2, r9
	mov	r1, fp
	mov	r0, r5
	str	r4, [sp]
	bl	canvas_draw_line
	mov	r3, r10
	mov	r2, r6
	mov	r1, r10
	mov	r0, r5
	str	r4, [sp]
	bl	canvas_draw_line
	mov	r2, r9
	mov	r1, r7
	mov	r0, r5
	str	r4, [sp]
	mov	r3, r7
	bl	canvas_draw_line
	mov	r2, r6
	mov	r1, r8
	mov	r0, r5
	add	sp, sp, #12
	@ sp needed
	pop	{r4, r5, r6, r7, r8, r9, r10, fp, lr}
	b	canvas_draw_dot
	.size	elements_frame, .-elements_frame
	.section	.text.elements_button_left,"ax",%progbits
	.align	1
	.global	elements_button_left
	.syntax unified
	.thumb
	.thumb_func
	.type	elements_button_left, %function
elements_button_left:
	@ args = 0, pretend = 0, frame = 8
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, r8, r9, r10, fp, lr}
	mov	r7, r1
	sub	sp, sp, #20
	mov	r4, r0
	cbnz	r0, .L60
	mov	ip, #2
	.syntax unified
	sukima700:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L60:
	ldr	r9, .L61
	bl	canvas_string_width
	ldrh	r10, [r9]
	ldrh	r8, [r9, #2]
	add	r6, r10, #3
	add	r6, r6, r0
	mov	r0, r4
	bl	canvas_height
	add	fp, r6, #6
	movs	r3, #12
	mov	r5, r0
	sub	r2, r0, #12
	str	r3, [sp]
	mov	r0, r4
	mov	r3, fp
	movs	r1, #0
	str	r2, [sp, #12]
	bl	canvas_draw_box
	ldr	r2, [sp, #12]
	str	r2, [sp]
	mov	r3, fp
	mov	r2, r5
	mov	r1, fp
	mov	r0, r4
	bl	canvas_draw_line
	adds	r3, r6, #7
	sub	r2, r5, #11
	str	r2, [sp]
	mov	r1, r3
	mov	r2, r5
	mov	r0, r4
	bl	canvas_draw_line
	add	r3, r6, #8
	sub	r2, r5, #10
	mov	r1, r3
	str	r2, [sp]
	mov	r0, r4
	mov	r2, r5
	bl	canvas_draw_line
	add	r8, r8, #3
	mov	r0, r4
	bl	canvas_invert_color
	mov	r3, r9
	sub	r2, r5, r8
	mov	r0, r4
	movs	r1, #3
	bl	canvas_draw_icon
	mov	r0, r4
	mov	r3, r7
	subs	r2, r5, #3
	add	r1, r10, #6
	bl	canvas_draw_str
	mov	r0, r4
	add	sp, sp, #20
	@ sp needed
	pop	{r4, r5, r6, r7, r8, r9, r10, fp, lr}
	b	canvas_invert_color
.L62:
	.align	2
.L61:
	.word	I_ButtonLeft_4x7
	.size	elements_button_left, .-elements_button_left
	.section	.text.elements_button_right,"ax",%progbits
	.align	1
	.global	elements_button_right
	.syntax unified
	.thumb
	.thumb_func
	.type	elements_button_right, %function
elements_button_right:
	@ args = 0, pretend = 0, frame = 8
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, r8, r9, r10, fp, lr}
	mov	r10, r1
	sub	sp, sp, #20
	mov	r4, r0
	cbnz	r0, .L64
	mov	ip, #2
	.syntax unified
	sukima788:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L64:
	ldr	r9, .L65
	bl	canvas_string_width
	ldrh	fp, [r9]
	ldrh	r8, [r9, #2]
	add	r3, fp, #9
	add	r3, r3, r0
	mov	r0, r4
	str	r3, [sp, #12]
	bl	canvas_width
	mov	r6, r0
	mov	r0, r4
	bl	canvas_height
	ldr	r3, [sp, #12]
	movs	r1, #12
	subs	r7, r6, r3
	mov	r5, r0
	sub	r2, r0, #12
	str	r1, [sp]
	mov	r0, r4
	mov	r1, r7
	str	r2, [sp, #12]
	bl	canvas_draw_box
	ldr	r2, [sp, #12]
	str	r2, [sp]
	subs	r3, r7, #1
	mov	r2, r5
	mov	r1, r3
	mov	r0, r4
	bl	canvas_draw_line
	subs	r3, r7, #2
	sub	r2, r5, #11
	str	r2, [sp]
	mov	r1, r3
	mov	r2, r5
	mov	r0, r4
	bl	canvas_draw_line
	subs	r3, r7, #3
	sub	r2, r5, #10
	mov	r1, r3
	str	r2, [sp]
	mov	r0, r4
	mov	r2, r5
	bl	canvas_draw_line
	mov	r0, r4
	bl	canvas_invert_color
	mov	r3, r10
	subs	r2, r5, #3
	adds	r1, r7, #3
	mov	r0, r4
	bl	canvas_draw_str
	add	r8, r8, #3
	sub	r1, r6, fp
	mov	r0, r4
	mov	r3, r9
	sub	r2, r5, r8
	subs	r1, r1, #3
	bl	canvas_draw_icon
	mov	r0, r4
	add	sp, sp, #20
	@ sp needed
	pop	{r4, r5, r6, r7, r8, r9, r10, fp, lr}
	b	canvas_invert_color
.L66:
	.align	2
.L65:
	.word	I_ButtonRight_4x7
	.size	elements_button_right, .-elements_button_right
	.section	.text.elements_button_up,"ax",%progbits
	.align	1
	.global	elements_button_up
	.syntax unified
	.thumb
	.thumb_func
	.type	elements_button_up, %function
elements_button_up:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r2, r4, r5, r6, r7, r8, r9, lr}
	mov	r7, r1
	mov	r4, r0
	cbnz	r0, .L68
	mov	ip, #2
	.syntax unified
	sukima882:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L68:
	bl	canvas_string_width
	mov	r9, r0
	ldr	r0, .L69
	bl	icon_get_width
	mov	r6, r0
	ldr	r0, .L69
	bl	icon_get_height
	adds	r5, r6, #3
	add	r5, r5, r9
	add	r9, r5, #6
	movs	r2, #0
	movs	r3, #12
	mov	r8, r0
	str	r3, [sp]
	mov	r1, r2
	mov	r3, r9
	mov	r0, r4
	bl	canvas_draw_box
	movs	r3, #11
	str	r3, [sp]
	mov	r1, r9
	mov	r3, r9
	mov	r0, r4
	movs	r2, #0
	bl	canvas_draw_line
	adds	r3, r5, #7
	movs	r2, #10
	str	r2, [sp]
	mov	r1, r3
	mov	r0, r4
	movs	r2, #0
	bl	canvas_draw_line
	add	r3, r5, #8
	movs	r5, #9
	mov	r1, r3
	movs	r2, #0
	mov	r0, r4
	str	r5, [sp]
	bl	canvas_draw_line
	mov	r0, r4
	bl	canvas_invert_color
	sub	r2, r5, r8
	mov	r0, r4
	ldr	r3, .L69
	movs	r1, #3
	bl	canvas_draw_icon
	mov	r0, r4
	mov	r3, r7
	mov	r2, r5
	adds	r1, r6, #6
	bl	canvas_draw_str
	mov	r0, r4
	add	sp, sp, #12
	@ sp needed
	pop	{r4, r5, r6, r7, r8, r9, lr}
	b	canvas_invert_color
.L70:
	.align	2
.L69:
	.word	I_ButtonUp_7x4
	.size	elements_button_up, .-elements_button_up
	.section	.text.elements_button_down,"ax",%progbits
	.align	1
	.global	elements_button_down
	.syntax unified
	.thumb
	.thumb_func
	.type	elements_button_down, %function
elements_button_down:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r2, r4, r5, r6, r7, r8, r9, lr}
	mov	r8, r1
	mov	r4, r0
	cbnz	r0, .L72
	mov	ip, #2
	.syntax unified
	sukima967:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L72:
	bl	canvas_string_width
	mov	r5, r0
	ldr	r0, .L73
	bl	icon_get_width
	mov	r6, r0
	ldr	r0, .L73
	bl	icon_get_height
	mov	r9, r0
	mov	r0, r4
	bl	canvas_width
	add	r5, r5, r6
	adds	r5, r5, #9
	subs	r7, r0, r5
	movs	r3, #12
	str	r3, [sp]
	mov	r1, r7
	mov	r3, r5
	mov	r6, r0
	movs	r2, #0
	mov	r0, r4
	bl	canvas_draw_box
	subs	r3, r7, #1
	movs	r2, #11
	str	r2, [sp]
	mov	r1, r3
	mov	r0, r4
	movs	r2, #0
	bl	canvas_draw_line
	subs	r3, r7, #2
	movs	r2, #10
	str	r2, [sp]
	mov	r1, r3
	mov	r0, r4
	movs	r2, #0
	bl	canvas_draw_line
	movs	r5, #9
	subs	r3, r7, #3
	mov	r1, r3
	movs	r2, #0
	mov	r0, r4
	str	r5, [sp]
	bl	canvas_draw_line
	mov	r0, r4
	bl	canvas_invert_color
	mov	r3, r8
	mov	r2, r5
	adds	r1, r7, #3
	mov	r0, r4
	bl	canvas_draw_str
	ldr	r0, .L73
	bl	icon_get_width
	subs	r6, r6, #3
	subs	r1, r6, r0
	ldr	r3, .L73
	mov	r0, r4
	rsb	r2, r9, #8
	bl	canvas_draw_icon
	mov	r0, r4
	add	sp, sp, #12
	@ sp needed
	pop	{r4, r5, r6, r7, r8, r9, lr}
	b	canvas_invert_color
.L74:
	.align	2
.L73:
	.word	I_ButtonDown_7x4
	.size	elements_button_down, .-elements_button_down
	.section	.text.elements_button_center,"ax",%progbits
	.align	1
	.global	elements_button_center
	.syntax unified
	.thumb
	.thumb_func
	.type	elements_button_center, %function
elements_button_center:
	@ args = 0, pretend = 0, frame = 16
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, r8, r9, r10, fp, lr}
	sub	sp, sp, #28
	mov	r4, r0
	str	r1, [sp, #20]
	cbnz	r0, .L76
	mov	ip, #2
	.syntax unified
	sukima1062:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L76:
	ldr	r8, .L77
	bl	canvas_string_width
	ldrh	r10, [r8]
	ldrh	r3, [r8, #2]
	add	r6, r10, #5
	adds	r3, r3, #3
	add	r6, r6, r0
	mov	r0, r4
	str	r3, [sp, #16]
	bl	canvas_width
	subs	r7, r0, r6
	mov	r0, r4
	bl	canvas_height
	lsrs	r7, r7, #1
	sub	r9, r0, #12
	movs	r3, #12
	mov	r5, r0
	str	r3, [sp]
	mov	r2, r9
	mov	r3, r6
	mov	r1, r7
	mov	r0, r4
	bl	canvas_draw_box
	subs	r3, r7, #1
	mov	r2, r5
	mov	r1, r3
	mov	r0, r4
	str	r9, [sp]
	bl	canvas_draw_line
	sub	fp, r5, #11
	subs	r3, r7, #2
	mov	r2, r5
	mov	r1, r3
	mov	r0, r4
	str	fp, [sp]
	bl	canvas_draw_line
	subs	r3, r7, #3
	sub	r2, r5, #10
	add	r6, r6, r7
	str	r2, [sp, #12]
	str	r2, [sp]
	mov	r1, r3
	mov	r2, r5
	mov	r0, r4
	bl	canvas_draw_line
	mov	r3, r6
	mov	r2, r5
	mov	r1, r6
	mov	r0, r4
	str	r9, [sp]
	bl	canvas_draw_line
	adds	r3, r6, #1
	mov	r2, r5
	mov	r1, r3
	mov	r0, r4
	str	fp, [sp]
	bl	canvas_draw_line
	adds	r3, r6, #2
	ldr	r2, [sp, #12]
	str	r2, [sp]
	mov	r1, r3
	mov	r2, r5
	mov	r0, r4
	bl	canvas_draw_line
	mov	r0, r4
	bl	canvas_invert_color
	ldr	r2, [sp, #16]
	mov	r3, r8
	subs	r2, r5, r2
	adds	r1, r7, #1
	mov	r0, r4
	bl	canvas_draw_icon
	add	r1, r10, #4
	mov	r0, r4
	ldr	r3, [sp, #20]
	subs	r2, r5, #3
	add	r1, r1, r7
	bl	canvas_draw_str
	mov	r0, r4
	add	sp, sp, #28
	@ sp needed
	pop	{r4, r5, r6, r7, r8, r9, r10, fp, lr}
	b	canvas_invert_color
.L78:
	.align	2
.L77:
	.word	I_ButtonCenter_7x7
	.size	elements_button_center, .-elements_button_center
	.section	.rodata.elements_multiline_text_aligned.str1.1,"aMS",%progbits,1
.LC0:
	.ascii	"%.*s\000"
.LC1:
	.ascii	"%.*s...\012\000"
.LC2:
	.ascii	"%.*s-\012\000"
	.section	.text.elements_multiline_text_aligned,"ax",%progbits
	.align	1
	.global	elements_multiline_text_aligned
	.syntax unified
	.thumb
	.thumb_func
	.type	elements_multiline_text_aligned, %function
elements_multiline_text_aligned:
	@ args = 8, pretend = 0, frame = 8
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, r8, r9, r10, fp, lr}
	sub	sp, sp, #20
	mov	r5, r2
	ldrb	fp, [sp, #56]	@ zero_extendqisi2
	ldr	r4, [sp, #60]
	str	r1, [sp, #8]
	mov	r10, r3
	mov	r8, r0
	cbnz	r0, .L80
.L98:
	mov	ip, #2
	.syntax unified
	sukima1183:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L80:
	cmp	r4, #0
	beq	.L98
	bl	canvas_current_font_height
	mov	r7, r4
	mov	r9, r0
	movs	r6, #0
.L82:
	ldrb	r3, [r7]	@ zero_extendqisi2
	cbnz	r3, .L83
	cmp	fp, #3
	bne	.L84
	subs	r6, r6, #1
	mls	r5, r9, r6, r5
.L91:
	ldrb	r3, [r4]	@ zero_extendqisi2
	cbnz	r3, .L92
.L79:
	add	sp, sp, #20
	@ sp needed
	pop	{r4, r5, r6, r7, r8, r9, r10, fp, pc}
.L83:
	mov	r2, r7
	ldr	r3, [sp, #8]
	mov	r1, r10
	mov	r0, r8
	bl	elements_get_max_chars_to_fit
	ldrb	r2, [r7, r0]	@ zero_extendqisi2
	adds	r3, r7, r0
	adds	r6, r6, #1
	cmp	r2, #10
	ite	ne
	movne	r7, r3
	addeq	r7, r3, #1
	b	.L82
.L84:
	cmp	fp, #4
	bne	.L91
	subs	r6, r6, #1
	mul	r6, r9, r6
	sub	r5, r5, r6, lsr #1
	b	.L91
.L92:
	ldr	r3, [sp, #8]
	mov	r2, r4
	mov	r1, r10
	mov	r0, r8
	bl	elements_get_max_chars_to_fit
	ldrb	r3, [r4, r0]	@ zero_extendqisi2
	add	r2, r5, r9
	cmp	r3, #10
	mov	r6, r0
	str	r2, [sp, #12]
	beq	.L86
	cbnz	r3, .L87
.L86:
	ldr	r0, .L99
	mov	r2, r4
	mov	r1, r6
.L97:
	bl	furi_string_alloc_printf
	mov	r7, r0
	bl	furi_string_get_cstr
	mov	r2, r5
	ldr	r1, [sp, #8]
	mov	r3, r10
	strd	fp, r0, [sp]
	mov	r0, r8
	bl	canvas_draw_str_aligned
	mov	r0, r7
	bl	furi_string_free
	mov	r0, r8
	ldr	r5, [sp, #12]
	bl	canvas_height
	cmp	r0, r5
	blt	.L79
	ldrb	r2, [r4, r6]	@ zero_extendqisi2
	adds	r3, r4, r6
	cmp	r2, #10
	ite	ne
	movne	r4, r3
	addeq	r4, r3, #1
	b	.L91
.L87:
	mov	r0, r8
	bl	canvas_height
	ldr	r3, [sp, #12]
	cmp	r0, r3
	itete	cs
	addcs	r6, r6, #-1
	ldrcc	r0, .L99+4
	ldrcs	r0, .L99+8
	movcc	r2, r4
	itee	cc
	movcc	r1, r6
	movcs	r2, r4
	movcs	r1, r6
	b	.L97
.L100:
	.align	2
.L99:
	.word	.LC0
	.word	.LC1
	.word	.LC2
	.size	elements_multiline_text_aligned, .-elements_multiline_text_aligned
	.section	.text.elements_multiline_text,"ax",%progbits
	.align	1
	.global	elements_multiline_text
	.syntax unified
	.thumb
	.thumb_func
	.type	elements_multiline_text, %function
elements_multiline_text:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, r8, r9, r10, lr}
	mov	r10, r1
	mov	r6, r2
	mov	r4, r3
	mov	r8, r0
	cbnz	r0, .L102
.L112:
	mov	ip, #2
	.syntax unified
	sukima1334:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L102:
	cmp	r3, #0
	beq	.L112
	bl	canvas_current_font_height
	mov	r9, r0
	bl	furi_string_alloc
	mov	r5, r0
.L107:
	movs	r1, #10
	mov	r0, r4
	bl	strchr
	mov	r7, r0
	cbz	r0, .L104
	subs	r2, r0, r4
	mov	r1, r4
	mov	r0, r5
	bl	furi_string_set_strn
	adds	r4, r7, #1
.L105:
	mov	r0, r5
	bl	furi_string_get_cstr
	mov	r2, r6
	mov	r3, r0
	mov	r1, r10
	mov	r0, r8
	bl	canvas_draw_str
	add	r6, r6, r9
	cbz	r7, .L106
	cmp	r6, #63
	ble	.L107
.L106:
	mov	r0, r5
	pop	{r4, r5, r6, r7, r8, r9, r10, lr}
	b	furi_string_free
.L104:
	mov	r1, r4
	mov	r0, r5
	bl	furi_string_set_str
	b	.L105
	.size	elements_multiline_text, .-elements_multiline_text
	.section	.text.elements_multiline_text_framed,"ax",%progbits
	.align	1
	.global	elements_multiline_text_framed
	.syntax unified
	.thumb
	.thumb_func
	.type	elements_multiline_text_framed, %function
elements_multiline_text_framed:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r2, r4, r5, r6, r7, r8, r9, r10, fp, lr}
	mov	r8, r1
	mov	r9, r2
	mov	r7, r3
	mov	r4, r0
	cbnz	r0, .L114
.L119:
	mov	ip, #2
	.syntax unified
	sukima1406:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L114:
	cmp	r3, #0
	beq	.L119
	bl	canvas_current_font_height
	mov	r1, r7
	mov	fp, r0
	mov	r0, r4
	bl	canvas_string_width
	mov	r10, r7
	mov	r5, r0
	movs	r6, #1
.L116:
	ldrb	r1, [r10], #1	@ zero_extendqisi2
	cbnz	r1, .L118
	mul	r6, fp, r6
	mov	r0, r4
	sub	r10, r9, fp
	adds	r5, r5, #8
	adds	r6, r6, #4
	bl	canvas_set_color
	mov	r3, r5
	mov	r2, r10
	mov	r1, r8
	mov	r0, r4
	str	r6, [sp]
	bl	canvas_draw_box
	mov	r0, r4
	movs	r1, #1
	bl	canvas_set_color
	mov	r3, r7
	add	r2, r9, #-1
	add	r1, r8, #4
	mov	r0, r4
	bl	elements_multiline_text
	str	r6, [sp]
	mov	r3, r5
	mov	r2, r10
	mov	r1, r8
	mov	r0, r4
	bl	elements_frame
	add	sp, sp, #12
	@ sp needed
	pop	{r4, r5, r6, r7, r8, r9, r10, fp, pc}
.L118:
	cmp	r1, #10
	bne	.L116
	mov	r1, r10
	mov	r0, r4
	bl	canvas_string_width
	cmp	r5, r0
	add	r6, r6, #1
	it	cc
	movcc	r5, r0
	b	.L116
	.size	elements_multiline_text_framed, .-elements_multiline_text_framed
	.section	.text.elements_slightly_rounded_frame,"ax",%progbits
	.align	1
	.global	elements_slightly_rounded_frame
	.syntax unified
	.thumb
	.thumb_func
	.type	elements_slightly_rounded_frame, %function
elements_slightly_rounded_frame:
	@ args = 4, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r4, lr}
	cbnz	r0, .L121
	mov	ip, #2
	.syntax unified
	sukima1487:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L121:
	movs	r4, #1
	str	r4, [sp, #4]
	ldr	r4, [sp, #16]
	str	r4, [sp]
	bl	canvas_draw_rframe
	add	sp, sp, #8
	@ sp needed
	pop	{r4, pc}
	.size	elements_slightly_rounded_frame, .-elements_slightly_rounded_frame
	.section	.text.elements_slightly_rounded_box,"ax",%progbits
	.align	1
	.global	elements_slightly_rounded_box
	.syntax unified
	.thumb
	.thumb_func
	.type	elements_slightly_rounded_box, %function
elements_slightly_rounded_box:
	@ args = 4, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r4, lr}
	cbnz	r0, .L123
	mov	ip, #2
	.syntax unified
	sukima1514:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L123:
	movs	r4, #1
	str	r4, [sp, #4]
	ldr	r4, [sp, #16]
	str	r4, [sp]
	bl	canvas_draw_rbox
	add	sp, sp, #8
	@ sp needed
	pop	{r4, pc}
	.size	elements_slightly_rounded_box, .-elements_slightly_rounded_box
	.section	.text.elements_bold_rounded_frame,"ax",%progbits
	.align	1
	.global	elements_bold_rounded_frame
	.syntax unified
	.thumb
	.thumb_func
	.type	elements_bold_rounded_frame, %function
elements_bold_rounded_frame:
	@ args = 4, pretend = 0, frame = 16
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, r8, r9, r10, fp, lr}
	sub	sp, sp, #28
	mov	r7, r1
	ldr	r6, [sp, #64]
	mov	r8, r2
	mov	r5, r3
	mov	r4, r0
	cbnz	r0, .L125
	mov	ip, #2
	.syntax unified
	sukima1546:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L125:
	movs	r1, #0
	add	r9, r7, #2
	add	r10, r8, #2
	bl	canvas_set_color
	subs	r3, r6, #3
	mov	r2, r10
	str	r3, [sp]
	mov	r1, r9
	subs	r3, r5, #3
	mov	r0, r4
	bl	canvas_draw_box
	mov	r0, r4
	movs	r1, #1
	bl	canvas_set_color
	add	r5, r5, r7
	adds	r3, r7, #3
	str	r3, [sp, #20]
	str	r8, [sp]
	subs	r3, r5, #3
	mov	r2, r8
	adds	r1, r7, #3
	mov	r0, r4
	sub	fp, r5, #2
	str	r3, [sp, #12]
	bl	canvas_draw_line
	add	r2, r8, #1
	str	r2, [sp]
	mov	r3, fp
	mov	r1, r9
	mov	r0, r4
	bl	canvas_draw_line
	add	r6, r6, r8
	add	r3, r8, #3
	str	r3, [sp, #16]
	sub	r8, r6, #3
	ldr	r2, [sp, #16]
	str	r8, [sp]
	mov	r3, r7
	mov	r1, r7
	mov	r0, r4
	bl	canvas_draw_line
	adds	r3, r7, #1
	subs	r7, r6, #2
	mov	r2, r10
	mov	r1, r3
	mov	r0, r4
	str	r7, [sp]
	bl	canvas_draw_line
	ldr	r2, [sp, #16]
	str	r8, [sp]
	mov	r3, r5
	mov	r1, r5
	mov	r0, r4
	bl	canvas_draw_line
	subs	r3, r5, #1
	mov	r2, r10
	mov	r1, r3
	mov	r0, r4
	str	r7, [sp]
	bl	canvas_draw_line
	ldr	r3, [sp, #12]
	ldr	r1, [sp, #20]
	str	r6, [sp]
	mov	r2, r6
	mov	r0, r4
	bl	canvas_draw_line
	subs	r2, r6, #1
	mov	r3, fp
	str	r2, [sp]
	mov	r1, r9
	mov	r0, r4
	bl	canvas_draw_line
	mov	r2, r10
	mov	r1, r9
	mov	r0, r4
	bl	canvas_draw_dot
	ldr	r1, [sp, #20]
	mov	r2, r10
	mov	r0, r4
	bl	canvas_draw_dot
	ldr	r2, [sp, #16]
	mov	r1, r9
	mov	r0, r4
	bl	canvas_draw_dot
	mov	r2, r10
	mov	r1, fp
	mov	r0, r4
	bl	canvas_draw_dot
	ldr	r1, [sp, #12]
	mov	r2, r10
	mov	r0, r4
	bl	canvas_draw_dot
	ldr	r2, [sp, #16]
	mov	r1, fp
	mov	r0, r4
	bl	canvas_draw_dot
	mov	r2, r7
	mov	r1, r9
	mov	r0, r4
	bl	canvas_draw_dot
	ldr	r1, [sp, #20]
	mov	r2, r7
	mov	r0, r4
	bl	canvas_draw_dot
	mov	r2, r8
	mov	r1, r9
	mov	r0, r4
	bl	canvas_draw_dot
	mov	r2, r7
	mov	r1, fp
	mov	r0, r4
	bl	canvas_draw_dot
	ldr	r1, [sp, #12]
	mov	r2, r7
	mov	r0, r4
	bl	canvas_draw_dot
	mov	r2, r8
	mov	r1, fp
	mov	r0, r4
	add	sp, sp, #28
	@ sp needed
	pop	{r4, r5, r6, r7, r8, r9, r10, fp, lr}
	b	canvas_draw_dot
	.size	elements_bold_rounded_frame, .-elements_bold_rounded_frame
	.section	.text.elements_bubble,"ax",%progbits
	.align	1
	.global	elements_bubble
	.syntax unified
	.thumb
	.thumb_func
	.type	elements_bubble, %function
elements_bubble:
	@ args = 4, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r2, r4, r5, r6, r7, r8, r9, lr}
	ldr	r4, [sp, #40]
	mov	r6, r1
	mov	r8, r2
	mov	r5, r0
	cbnz	r0, .L127
	mov	ip, #2
	.syntax unified
	sukima1693:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L127:
	adds	r7, r1, #4
	mov	r9, #3
	strd	r4, r9, [sp]
	mov	r1, r7
	bl	canvas_draw_rframe
	lsls	r4, r4, #1
	udiv	r4, r4, r9
	add	r4, r4, r8
	subs	r3, r4, #4
	str	r3, [sp]
	mov	r2, r4
	mov	r3, r7
	mov	r1, r6
	mov	r0, r5
	bl	canvas_draw_line
	adds	r3, r4, #4
	mov	r2, r4
	str	r3, [sp]
	mov	r1, r6
	mov	r3, r7
	mov	r0, r5
	bl	canvas_draw_line
	mov	r0, r5
	movs	r1, #0
	bl	canvas_set_color
	add	r3, r4, r9
	str	r3, [sp]
	mov	r1, r7
	mov	r0, r5
	mov	r3, r7
	subs	r2, r4, #3
	bl	canvas_draw_line
	movs	r1, #1
	mov	r0, r5
	add	sp, sp, #12
	@ sp needed
	pop	{r4, r5, r6, r7, r8, r9, lr}
	b	canvas_set_color
	.size	elements_bubble, .-elements_bubble
	.section	.text.elements_bubble_str,"ax",%progbits
	.align	1
	.global	elements_bubble_str
	.syntax unified
	.thumb
	.thumb_func
	.type	elements_bubble_str, %function
elements_bubble_str:
	@ args = 8, pretend = 0, frame = 24
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, r8, r9, r10, fp, lr}
	sub	sp, sp, #36
	mov	r8, r1
	str	r3, [sp, #20]
	ldrb	r3, [sp, #72]	@ zero_extendqisi2
	ldrb	fp, [sp, #76]	@ zero_extendqisi2
	str	r3, [sp, #16]
	mov	r5, r2
	mov	r4, r0
	cbnz	r0, .L129
.L150:
	mov	ip, #2
	.syntax unified
	sukima1759:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L129:
	ldr	r3, [sp, #20]
	cmp	r3, #0
	beq	.L150
	bl	canvas_current_font_height
	ldr	r1, [sp, #20]
	str	r0, [sp, #24]
	mov	r0, r4
	bl	canvas_string_width
	ldr	r10, [sp, #20]
	mov	r6, r0
	mov	r9, #1
.L131:
	ldrb	r3, [r10], #1	@ zero_extendqisi2
	str	r3, [sp, #12]
	cmp	r3, #0
	bne	.L133
	ldr	r3, [sp, #24]
	ldr	r1, [sp, #12]
	mov	r0, r4
	mul	r9, r3, r9
	bl	canvas_set_color
	adds	r3, r5, #1
	str	r3, [sp, #28]
	add	r3, r9, #2
	adds	r2, r5, #1
	str	r3, [sp]
	add	r1, r8, #1
	adds	r3, r6, #6
	mov	r0, r4
	bl	canvas_draw_box
	movs	r1, #1
	mov	r0, r4
	bl	canvas_set_color
	add	r7, r6, #8
	movs	r3, #1
	add	r10, r9, #4
	strd	r10, r3, [sp]
	mov	r2, r5
	mov	r3, r7
	mov	r1, r8
	mov	r0, r4
	bl	canvas_draw_rframe
	ldrd	r3, r1, [sp, #20]
	subs	r2, r5, #1
	add	r2, r2, r1
	mov	r0, r4
	add	r1, r8, #4
	bl	elements_multiline_text
	ldr	r3, [sp, #16]
	cmp	r3, #0
	bne	.L134
	cmp	fp, #2
	bne	.L135
	mov	r1, r3
	mov	r0, r4
	bl	canvas_set_color
	sub	r6, r8, #4
	add	r9, r5, #4
	str	fp, [sp]
	mov	r3, fp
	adds	r2, r5, #1
	sub	r1, r8, #2
.L151:
	mov	r0, r4
	bl	canvas_draw_box
	movs	r1, #1
	mov	r0, r4
	bl	canvas_set_color
	mov	r7, r5
.L147:
	mov	r10, r8
.L136:
	mov	r0, r4
	movs	r1, #0
	bl	canvas_set_color
	mov	r3, r8
	mov	r2, r9
	mov	r1, r10
	mov	r0, r4
	str	r5, [sp]
	bl	canvas_draw_line
	mov	r0, r4
	movs	r1, #1
	bl	canvas_set_color
	mov	r3, r6
	mov	r2, r5
	mov	r1, r8
	mov	r0, r4
	str	r7, [sp]
	bl	canvas_draw_line
	mov	r3, r10
	mov	r2, r7
	mov	r1, r6
	mov	r0, r4
	str	r9, [sp, #72]
	add	sp, sp, #36
	@ sp needed
	pop	{r4, r5, r6, r7, r8, r9, r10, fp, lr}
	b	canvas_draw_line
.L133:
	ldr	r3, [sp, #12]
	cmp	r3, #10
	bne	.L131
	mov	r1, r10
	mov	r0, r4
	bl	canvas_string_width
	cmp	r6, r0
	add	r9, r9, #1
	it	cc
	movcc	r6, r0
	b	.L131
.L135:
	cmp	fp, #4
	bne	.L137
	ldr	r1, [sp, #16]
	add	r7, r9, #3
	mov	r0, r4
	bl	canvas_set_color
	add	r7, r5, r7, lsr #1
	movs	r3, #5
	str	r3, [sp]
	subs	r2, r7, #2
	sub	r1, r8, #2
	movs	r3, #2
	mov	r0, r4
	bl	canvas_draw_box
	subs	r5, r7, #4
	sub	r6, r8, #4
	add	r9, r7, #4
	mov	r2, r7
	sub	r1, r8, #3
.L149:
	mov	r0, r4
	bl	canvas_draw_dot
	movs	r1, #1
	mov	r0, r4
	bl	canvas_set_color
	b	.L147
.L137:
	cmp	fp, #3
	bne	.L143
	ldr	r1, [sp, #16]
	mov	r0, r4
	bl	canvas_set_color
	add	r10, r10, r5
	movs	r3, #2
	sub	r5, r10, #5
	sub	r6, r8, #4
	add	r7, r10, #-1
	str	r3, [sp]
	sub	r2, r10, #3
	sub	r1, r8, #2
.L152:
	mov	r0, r4
	bl	canvas_draw_box
	movs	r1, #1
	mov	r0, r4
	bl	canvas_set_color
	mov	r9, r7
	b	.L147
.L134:
	ldr	r3, [sp, #16]
	cmp	r3, #1
	bne	.L138
	cmp	fp, #2
	beq	.L139
	cmp	fp, #4
	beq	.L140
	cmp	fp, #3
	beq	.L141
.L145:
	ldr	r9, [sp, #12]
	b	.L146
.L139:
	add	r7, r7, r8
	ldr	r1, [sp, #12]
	mov	r0, r4
	bl	canvas_set_color
	add	r8, r7, #-1
	adds	r6, r7, #3
	add	r9, r5, #4
	str	fp, [sp]
	mov	r3, fp
	adds	r2, r5, #1
	mov	r1, r7
	b	.L151
.L140:
	add	r10, r8, r7
	ldr	r1, [sp, #12]
	add	r7, r9, #3
	mov	r0, r4
	bl	canvas_set_color
	add	r7, r5, r7, lsr #1
	movs	r3, #5
	str	r3, [sp]
	subs	r2, r7, #2
	mov	r1, r10
	movs	r3, #2
	mov	r0, r4
	bl	canvas_draw_box
	add	r8, r10, #-1
	subs	r5, r7, #4
	add	r6, r10, #3
	add	r9, r7, #4
	mov	r2, r7
	add	r1, r10, #2
	b	.L149
.L141:
	ldr	r1, [sp, #12]
	mov	r0, r4
	bl	canvas_set_color
	add	r9, r8, r7
	add	r10, r10, r5
	movs	r3, #2
	add	r8, r9, #-1
	sub	r5, r10, #5
	add	r6, r9, #3
	add	r7, r10, #-1
	str	r3, [sp]
	sub	r2, r10, #3
	mov	r1, r9
	b	.L152
.L138:
	ldr	r3, [sp, #16]
	cmp	r3, #4
	bne	.L145
	cmp	fp, #2
	bne	.L142
	adds	r6, r6, #7
	add	r6, r8, r6, lsr #1
	ldr	r1, [sp, #12]
	mov	r0, r4
	bl	canvas_set_color
	subs	r2, r5, #2
	str	fp, [sp]
	movs	r3, #5
	subs	r1, r6, #2
	mov	r0, r4
	bl	canvas_draw_box
	sub	r8, r6, #4
	subs	r7, r5, #4
	add	r10, r6, #4
	subs	r2, r5, #3
.L148:
	mov	r1, r6
	mov	r0, r4
	bl	canvas_draw_dot
	movs	r1, #1
	mov	r0, r4
	bl	canvas_set_color
	mov	r9, r5
	b	.L136
.L142:
	cmp	fp, #3
	bne	.L145
	ldr	r1, [sp, #12]
	mov	r0, r4
	adds	r6, r6, #7
	bl	canvas_set_color
	add	r9, r5, r10
	add	r6, r8, r6, lsr #1
	movs	r3, #2
	str	r3, [sp]
	mov	r2, r9
	movs	r3, #5
	subs	r1, r6, #2
	mov	r0, r4
	bl	canvas_draw_box
	sub	r8, r6, #4
	add	r5, r9, #-1
	add	r7, r9, #3
	add	r10, r6, #4
	add	r2, r9, #2
	b	.L148
.L143:
	ldr	r9, [sp, #16]
.L146:
	mov	r7, r9
	mov	r5, r9
	mov	r10, r9
	mov	r6, r9
	mov	r8, r9
	b	.L136
	.size	elements_bubble_str, .-elements_bubble_str
	.section	.rodata.elements_string_fit_width.str1.1,"aMS",%progbits,1
.LC3:
	.ascii	"...\000"
	.section	.text.elements_string_fit_width,"ax",%progbits
	.align	1
	.global	elements_string_fit_width
	.syntax unified
	.thumb
	.thumb_func
	.type	elements_string_fit_width, %function
elements_string_fit_width:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, r6, r7, lr}
	mov	r4, r1
	mov	r6, r2
	mov	r5, r0
	cbnz	r0, .L154
.L157:
	mov	ip, #2
	.syntax unified
	sukima2132:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L154:
	cmp	r1, #0
	beq	.L157
	mov	r0, r1
	bl	furi_string_get_cstr
	mov	r1, r0
	mov	r0, r5
	bl	canvas_string_width
	cmp	r0, r6
	bls	.L153
	ldr	r1, .L158
	mov	r0, r5
	bl	canvas_string_width
	subs	r6, r6, r0
	mov	r0, r4
	bl	furi_string_get_cstr
	mov	r7, r0
	mov	r0, r4
	bl	furi_string_size
	mov	r3, r6
	subs	r2, r0, #1
	mov	r1, r7
	mov	r0, r5
	bl	elements_string_fit_size
	mov	r1, r0
	mov	r0, r4
	bl	furi_string_left
	mov	r0, r4
	ldr	r1, .L158
	pop	{r3, r4, r5, r6, r7, lr}
	b	furi_string_cat_str
.L153:
	pop	{r3, r4, r5, r6, r7, pc}
.L159:
	.align	2
.L158:
	.word	.LC3
	.size	elements_string_fit_width, .-elements_string_fit_width
	.section	.text.elements_scrollable_text_line_centered,"ax",%progbits
	.align	1
	.global	elements_scrollable_text_line_centered
	.syntax unified
	.thumb
	.thumb_func
	.type	elements_scrollable_text_line_centered, %function
elements_scrollable_text_line_centered:
	@ args = 16, pretend = 0, frame = 16
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, r8, r9, r10, fp, lr}
	sub	sp, sp, #28
	mov	r8, r2
	ldrb	r2, [sp, #72]	@ zero_extendqisi2
	ldrb	r9, [sp, #76]	@ zero_extendqisi2
	str	r2, [sp, #12]
	mov	r6, r3
	mov	r7, r1
	ldrd	r3, r10, [sp, #64]
	mov	r5, r0
	cbnz	r0, .L161
.L192:
	mov	ip, #2
	.syntax unified
	sukima2208:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L161:
	cmp	r3, #0
	beq	.L192
	mov	r0, r3
	bl	furi_string_alloc_set
	mov	r4, r0
	bl	furi_string_get_cstr
	mov	r1, r0
	mov	r0, r5
	bl	canvas_string_width
	cmp	r0, r6
	bls	.L163
	ldr	r3, .L193
	ldrb	fp, [r3, #68]	@ zero_extendqisi2
	cmp	r9, #0
	beq	.L164
	cmp	fp, #0
	bne	.L178
	sub	r7, r7, r6, lsr #1
.L178:
	mov	r9, fp
.L164:
	ldr	r3, [sp, #12]
	cbz	r3, .L165
	ldr	r1, .L193+4
	mov	r0, r5
	bl	canvas_string_width
	subs	r6, r6, r0
.L165:
	mov	r0, r4
	bl	furi_string_size
	movs	r2, #0
	subs	r3, r0, #1
.L166:
	cbnz	r3, .L168
	movs	r1, #1
.L169:
	adds	r3, r3, #4
	cmp	fp, #0
	beq	.L171
	lsls	r0, r3, #1
	udiv	r2, r10, r0
	mls	r2, r0, r2, r10
	cmp	r1, r2
	bls	.L172
	mov	r1, r2
.L191:
	mov	r0, r4
	bl	furi_string_right
	b	.L170
.L168:
	mov	r1, r3
	mov	r0, r4
	str	r2, [sp, #20]
	str	r3, [sp, #16]
	bl	furi_string_get_char
	mov	r1, r0
	mov	r0, r5
	bl	canvas_glyph_width
	ldr	r2, [sp, #20]
	ldr	r3, [sp, #16]
	add	r2, r2, r0
	cmp	r6, r2
	bcc	.L167
	subs	r3, r3, #1
	b	.L166
.L167:
	adds	r1, r3, #1
	bne	.L169
.L170:
	mov	r0, r4
	bl	furi_string_get_cstr
	mov	r10, r0
	mov	r0, r4
	bl	furi_string_size
	mov	r3, r6
	mov	r2, r0
	mov	r1, r10
	mov	r0, r5
	bl	elements_string_fit_size
	mov	r1, r0
	mov	r0, r4
	bl	furi_string_left
	ldr	r3, [sp, #12]
	cbz	r3, .L163
	ldr	r1, .L193+4
	mov	r0, r4
	bl	furi_string_cat_str
.L163:
	mov	r0, r4
	cmp	r9, #0
	beq	.L176
	bl	furi_string_get_cstr
	movs	r3, #3
	str	r0, [sp, #4]
	str	r3, [sp]
	mov	r2, r8
	movs	r3, #4
	mov	r1, r7
	mov	r0, r5
	bl	canvas_draw_str_aligned
.L177:
	mov	r0, r4
	add	sp, sp, #28
	@ sp needed
	pop	{r4, r5, r6, r7, r8, r9, r10, fp, lr}
	b	furi_string_free
.L172:
	cmp	r2, r3
	bcc	.L191
	subs	r1, r0, #3
	cmp	r1, r2
	ite	hi
	subhi	r1, r1, r2
	movls	r1, #0
	b	.L191
.L171:
	udiv	r1, r10, r3
	mls	r1, r3, r1, r10
	b	.L191
.L176:
	bl	furi_string_get_cstr
	mov	r2, r8
	mov	r3, r0
	mov	r1, r7
	mov	r0, r5
	bl	canvas_draw_str
	b	.L177
.L194:
	.align	2
.L193:
	.word	momentum_settings
	.word	.LC3
	.size	elements_scrollable_text_line_centered, .-elements_scrollable_text_line_centered
	.section	.text.elements_scrollable_text_line,"ax",%progbits
	.align	1
	.global	elements_scrollable_text_line
	.syntax unified
	.thumb
	.thumb_func
	.type	elements_scrollable_text_line, %function
elements_scrollable_text_line:
	@ args = 12, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r2, r3, r4, lr}
	movs	r4, #0
	str	r4, [sp, #12]
	ldrb	r4, [sp, #32]	@ zero_extendqisi2
	str	r4, [sp, #8]
	ldr	r4, [sp, #28]
	str	r4, [sp, #4]
	ldr	r4, [sp, #24]
	str	r4, [sp]
	bl	elements_scrollable_text_line_centered
	add	sp, sp, #16
	@ sp needed
	pop	{r4, pc}
	.size	elements_scrollable_text_line, .-elements_scrollable_text_line
	.section	.text.elements_text_box,"ax",%progbits
	.align	1
	.global	elements_text_box
	.syntax unified
	.thumb
	.thumb_func
	.type	elements_text_box, %function
elements_text_box:
	@ args = 20, pretend = 0, frame = 312
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, r8, r9, r10, fp, lr}
	sub	sp, sp, #324
	strd	r1, r2, [sp, #52]
	str	r3, [sp, #28]
	ldr	r3, [sp, #360]
	str	r3, [sp, #32]
	ldrb	r3, [sp, #364]	@ zero_extendqisi2
	str	r3, [sp, #76]
	ldrb	r3, [sp, #368]	@ zero_extendqisi2
	str	r3, [sp, #68]
	ldr	r3, [sp, #372]
	str	r3, [sp, #16]
	ldrb	r3, [sp, #376]	@ zero_extendqisi2
	str	r3, [sp, #84]
	mov	r4, r0
	cbnz	r0, .L197
	mov	ip, #2
	.syntax unified
	sukima2444:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L197:
	movs	r1, #1
	bl	canvas_get_font_params
	ldrb	r3, [r0]	@ zero_extendqisi2
	str	r3, [sp, #20]
	ldrb	r3, [r0, #2]	@ zero_extendqisi2
	ldrb	r9, [r0, #1]	@ zero_extendqisi2
	ldr	r1, .L262
	str	r3, [sp, #44]
	mov	r6, r0
	ldrb	r3, [r0, #3]	@ zero_extendqisi2
	str	r3, [sp, #48]
	mov	r0, r4
	bl	canvas_string_width
	movs	r1, #1
	str	r0, [sp, #80]
	mov	r0, r4
	bl	canvas_set_font
	ldr	r2, [sp, #52]
	ldr	r1, [sp, #28]
	ldr	r3, [sp, #16]
	str	r3, [sp, #124]
	movs	r5, #0
	movs	r3, #1
	add	r2, r2, r1
	str	r5, [sp, #24]
	str	r5, [sp, #64]
	mov	r8, r5
	mov	r7, r5
	mov	r10, r5
	str	r3, [sp, #12]
	str	r5, [sp, #40]
	str	r5, [sp, #60]
	str	r5, [sp, #36]
	str	r2, [sp, #88]
.L213:
	ldr	r2, [sp, #12]
	cmp	r3, r2
	add	fp, r8, #1
	beq	.L198
	mov	r1, r2
	mov	r0, r4
	bl	canvas_get_font_params
	ldrb	r3, [r0, #1]	@ zero_extendqisi2
	ldr	r2, [sp, #20]
	cmp	r9, r3
	it	cc
	movcc	r9, r3
	ldrb	r3, [r0]	@ zero_extendqisi2
	cmp	r2, r3
	it	cc
	movcc	r2, r3
	str	r2, [sp, #20]
	ldrb	r3, [r0, #2]	@ zero_extendqisi2
	ldr	r2, [sp, #44]
	cmp	r2, r3
	it	cc
	movcc	r2, r3
	str	r2, [sp, #44]
	ldrb	r3, [r0, #3]	@ zero_extendqisi2
	ldr	r2, [sp, #48]
	cmp	r2, r3
	it	cc
	movcc	r2, r3
	mov	r6, r0
	str	r2, [sp, #48]
.L198:
	ldr	r3, [sp, #16]
	ldrb	r1, [r3, r5]	@ zero_extendqisi2
	cmp	r1, #27
	add	r2, r3, r5
	bne	.L199
	ldr	r0, [sp, #16]
	adds	r3, r5, #1
	add	r0, r0, r3
	str	r0, [sp, #72]
	ldr	r0, [sp, #16]
	ldrb	r0, [r0, r3]	@ zero_extendqisi2
	cmp	r0, #0
	beq	.L200
	cmp	r0, #35
	add	r8, r8, #2
	bne	.L234
	ldr	fp, [sp, #36]
	str	r3, [sp, #92]
	mov	r1, fp
	mov	r0, r4
	bl	canvas_set_font
	ldr	r3, [sp, #36]
	eor	r3, r3, #1
	str	r3, [sp, #36]
	ldr	r3, [sp, #92]
.L201:
	ldr	r2, [sp, #72]
	ldrb	r2, [r2]	@ zero_extendqisi2
	cmp	r2, #42
	bne	.L202
	str	r3, [sp, #92]
	ldr	r3, [sp, #60]
	movs	r1, #2
	mov	r0, r4
	rsb	fp, r3, #2
	bl	canvas_set_font
	ldr	r3, [sp, #60]
	eor	r3, r3, #1
	str	r3, [sp, #60]
	ldr	r3, [sp, #92]
	uxtb	fp, fp
.L202:
	ldr	r2, [sp, #72]
	ldrb	r2, [r2]	@ zero_extendqisi2
	cmp	r2, #33
	ldr	r2, [sp, #40]
	it	eq
	moveq	r2, #1
	movs	r1, #0
	str	r2, [sp, #40]
.L203:
	adds	r5, r3, #1
	ldr	r3, [sp, #12]
	cbz	r1, .L237
.L209:
	ldr	r3, [sp, #32]
	ldr	r2, [sp, #24]
	cmp	r3, r2
	bls	.L214
	ldr	r3, [sp, #68]
	cmp	r3, #2
	bne	.L215
	ldr	r3, [sp, #112]
	ldr	r2, [sp, #56]
	add	r3, r3, r2
.L261:
	str	r3, [sp, #100]
.L216:
	cmp	r10, #1
	bhi	.L218
.L221:
	movs	r1, #1
	mov	r0, r4
	bl	canvas_set_font
	add	r3, r10, #-1
	ldr	r2, [sp, #52]
	str	r3, [sp, #32]
	ldr	r3, [sp, #28]
	movs	r7, #0
	add	r3, r3, r2
	add	r5, sp, #96
	str	r7, [sp, #12]
	mov	r9, r7
	mov	fp, r7
	str	r3, [sp, #28]
.L219:
	cmp	r7, r10
	bne	.L238
	movs	r1, #1
	mov	r0, r4
	add	sp, sp, #324
	@ sp needed
	pop	{r4, r5, r6, r7, r8, r9, r10, fp, lr}
	b	canvas_set_font
.L237:
	str	fp, [sp, #12]
	b	.L213
.L234:
	ldr	fp, [sp, #12]
	b	.L201
.L199:
	cmp	r1, #10
	beq	.L204
.L200:
	mov	r0, r4
	str	r2, [sp, #72]
	bl	canvas_glyph_width
	ldr	r2, [sp, #72]
	add	r7, r7, r0
.L204:
	ldrb	r1, [r2]	@ zero_extendqisi2
	ldr	r3, [sp, #28]
	cmp	r1, #10
	beq	.L205
	cbz	r1, .L205
	cmp	r7, r3
	bhi	.L206
	mov	r8, fp
	mov	r3, r5
	ldr	fp, [sp, #12]
	movs	r1, #0
	b	.L203
.L205:
	cmp	r7, r3
	bls	.L207
.L206:
	mov	r0, r4
	bl	canvas_glyph_width
	subs	r5, r5, #1
	subs	r7, r7, r0
	mov	fp, r8
.L207:
	ldr	r3, [sp, #16]
	ldr	r2, [sp, #40]
	ldrb	lr, [r3, r5]	@ zero_extendqisi2
	clz	r1, lr
	lsrs	r1, r1, #5
	cbz	r2, .L208
	ldr	r2, [sp, #20]
	adds	r2, r2, #1
	add	r9, r9, #1
	str	r2, [sp, #20]
.L208:
	add	r3, sp, #320
	add	r0, r3, r10, lsl #5
	ldr	r2, [sp, #20]
	str	r2, [r0, #-212]
	ldr	r2, [sp, #44]
	str	r2, [r0, #-208]
	ldr	r2, [sp, #48]
	str	r2, [r0, #-204]
	ldr	r2, [sp, #64]
	str	r9, [r0, #-216]
	add	r0, r9, r2
	ldr	r2, [sp, #32]
	cmp	r0, r2
	bhi	.L209
	ldrd	r3, r2, [sp, #20]
	add	r2, r2, r3
	ldr	r3, [sp, #76]
	str	r2, [sp, #24]
	cmp	r3, #4
	bne	.L210
	ldr	r3, [sp, #28]
	subs	r7, r3, r7
	ldr	r3, [sp, #52]
	add	r7, r3, r7, lsr #1
.L211:
	add	r3, sp, #320
	add	ip, r3, r10, lsl #5
	strd	r7, r0, [ip, #-224]
	str	fp, [ip, #-200]
	add	r10, r10, #1
	cmp	lr, #0
	beq	.L212
	ldr	r7, [sp, #16]
	add	r2, r3, r10, lsl #5
	adds	r3, r5, #1
	add	r3, r3, r7
	str	r3, [r2, #-196]
.L212:
	ldrb	r3, [r6, #2]	@ zero_extendqisi2
	str	r3, [sp, #44]
	mov	r8, #0
	ldrb	r3, [r6, #3]	@ zero_extendqisi2
	str	r3, [sp, #48]
	ldrb	r9, [r6, #1]	@ zero_extendqisi2
	ldr	fp, [sp, #12]
	str	r0, [sp, #64]
	mov	r3, r5
	mov	r7, r8
	str	r8, [sp, #40]
	b	.L203
.L210:
	ldr	r3, [sp, #76]
	cmp	r3, #1
	itet	eq
	ldreq	r3, [sp, #88]
	ldrne	r7, [sp, #52]
	subeq	r7, r3, r7
	b	.L211
.L215:
	ldr	r3, [sp, #68]
	cmp	r3, #4
	bne	.L217
	ldr	r3, [sp, #112]
	ldr	r2, [sp, #56]
	ldr	r1, [sp, #24]
	add	r2, r2, r3
	mov	r3, r2
	ldr	r2, [sp, #32]
	subs	r2, r2, r1
	add	r3, r3, r2, lsr #1
	b	.L261
.L217:
	ldr	r3, [sp, #68]
	cmp	r3, #3
	bne	.L216
	ldr	r3, [sp, #112]
	ldr	r2, [sp, #56]
	add	r2, r2, r3
	mov	r3, r2
	ldr	r2, [sp, #32]
	add	r3, r3, r2
	ldr	r2, [sp, #24]
	subs	r3, r3, r2
	b	.L261
.L218:
	add	r3, sp, #96
	movs	r2, #1
.L220:
	ldr	r1, [r3, #4]
	ldr	r0, [r3, #12]
	adds	r2, r2, #1
	add	r1, r1, r0
	cmp	r2, r10
	str	r1, [r3, #36]
	add	r3, r3, #32
	bne	.L220
	b	.L221
.L263:
	.align	2
.L262:
	.word	.LC3
.L214:
	cmp	r10, #1
	bls	.L221
	ldr	r3, [sp, #32]
	ldr	r2, [sp, #64]
	subs	r5, r3, r2
	ldr	r3, [sp, #112]
	ldr	r2, [sp, #56]
	add	r3, r3, r2
	str	r3, [sp, #100]
	movs	r1, #0
	movs	r3, #1
	add	r0, r10, #-1
.L222:
	cmp	r1, r5
	beq	.L221
	add	r2, sp, #320
	subs	r7, r3, #1
	add	r7, r2, r7, lsl #5
	add	r6, r2, r3, lsl #5
	ldrd	r2, r7, [r7, #-220]
	add	r2, r2, r7
	adds	r2, r2, #1
	str	r2, [r6, #-220]
	udiv	r2, r3, r0
	mls	r3, r0, r2, r3
	adds	r1, r1, #1
	adds	r3, r3, #1
	b	.L222
.L232:
	ldr	r8, [r5, #28]
	ldrb	r2, [r8, r6]	@ zero_extendqisi2
	cmp	r2, #27
	bne	.L224
	subs	r3, r3, #1
	cmp	r3, r6
	bls	.L224
	adds	r6, r6, #1
	ldrb	r3, [r8, r6]	@ zero_extendqisi2
	cmp	r3, #35
	bne	.L225
	mov	r1, fp
	mov	r0, r4
	bl	canvas_set_font
	eor	fp, fp, #1
.L226:
	adds	r6, r6, #1
.L233:
	ldr	r3, [r5, #24]
	cmp	r3, r6
	bhi	.L232
	b	.L231
.L225:
	cmp	r3, #42
	bne	.L227
	rsb	r1, r9, #2
	uxtb	r1, r1
	mov	r0, r4
	bl	canvas_set_font
	eor	r9, r9, #1
	b	.L226
.L227:
	cmp	r3, #33
	bne	.L224
	ldr	r3, [sp, #12]
	eor	r3, r3, #1
	str	r3, [sp, #12]
	b	.L226
.L224:
	add	r3, r8, r6
	str	r3, [sp, #24]
	ldr	r3, [sp, #12]
	ldrb	r1, [r8, r6]	@ zero_extendqisi2
	cbz	r3, .L228
	ldr	r3, [r5]
	str	r3, [sp, #16]
	ldr	r3, [r5, #4]
	str	r3, [sp, #20]
	mov	r0, r4
	ldr	r3, [r5, #16]
	str	r3, [sp, #36]
	bl	canvas_glyph_width
	ldr	r3, [sp, #36]
	ldr	r1, [r5, #20]
	ldr	r2, [sp, #20]
	add	r1, r1, r3
	adds	r1, r1, #2
	str	r1, [sp]
	ldr	r1, [sp, #16]
	subs	r2, r2, r3
	subs	r2, r2, #1
	adds	r3, r0, #1
	subs	r1, r1, #1
	mov	r0, r4
	bl	canvas_draw_box
	mov	r0, r4
	bl	canvas_invert_color
	mov	r0, r4
	ldrd	r1, r2, [sp, #16]
	ldrb	r3, [r8, r6]	@ zero_extendqisi2
	bl	canvas_draw_glyph
	mov	r0, r4
	bl	canvas_invert_color
.L229:
	ldr	r3, [sp, #24]
	mov	r0, r4
	ldrb	r1, [r3]	@ zero_extendqisi2
	bl	canvas_glyph_width
	ldr	r3, [r5]
	add	r3, r3, r0
	str	r3, [r5]
	b	.L226
.L228:
	ldr	r3, [sp, #32]
	cmp	r3, r7
	bne	.L230
	ldr	r3, [sp, #84]
	cbz	r3, .L230
	mov	r0, r4
	bl	canvas_glyph_width
	ldr	r1, [r5]
	ldr	r3, [sp, #80]
	add	r0, r0, r1
	add	r0, r0, r3
	ldr	r3, [sp, #28]
	cmp	r0, r3
	ble	.L230
	ldr	r3, .L264
	ldr	r2, [r5, #4]
	mov	r0, r4
	bl	canvas_draw_str
.L231:
	adds	r7, r7, #1
	adds	r5, r5, #32
	b	.L219
.L230:
	ldr	r3, [sp, #24]
	ldrd	r1, r2, [r5]
	ldrb	r3, [r3]	@ zero_extendqisi2
	mov	r0, r4
	bl	canvas_draw_glyph
	b	.L229
.L238:
	movs	r6, #0
	b	.L233
.L265:
	.align	2
.L264:
	.word	.LC3
	.size	elements_text_box, .-elements_text_box
