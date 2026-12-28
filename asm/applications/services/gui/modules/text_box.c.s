@ Main firmware build of applications/services/gui/modules/text_box.c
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
	.file	"text_box.c"
	.text
	.section	.text.text_box_seek_next_line,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	text_box_seek_next_line, %function
text_box_seek_next_line:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, r6, r7, lr}
	mov	r6, r0
	mov	r4, r1
	movs	r5, #0
.L2:
	ldr	r3, [r4, #24]
	ldr	r2, [r4, #4]
	ldrb	r1, [r2, r3]	@ zero_extendqisi2
	cbz	r1, .L1
	cmp	r1, #10
	bne	.L3
	adds	r3, r3, #1
	str	r3, [r4, #24]
.L1:
	pop	{r3, r4, r5, r6, r7, pc}
.L3:
	adds	r7, r4, r1
	ldrsb	r3, [r7, #36]
	adds	r3, r3, #128
	bne	.L5
	mov	r0, r6
	bl	canvas_glyph_width
	strb	r0, [r7, #36]
.L5:
	ldrsb	r3, [r7, #36]
	add	r5, r5, r3
	cmp	r5, #120
	bhi	.L1
	ldr	r3, [r4, #24]
	adds	r3, r3, #1
	str	r3, [r4, #24]
	b	.L2
	.size	text_box_seek_next_line, .-text_box_seek_next_line
	.section	.text.text_box_view_input_callback,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	text_box_view_input_callback, %function
text_box_view_input_callback:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, lr}
	ldrb	r3, [r0, #5]	@ zero_extendqisi2
	cmp	r3, #2
	mov	r4, r1
	beq	.L14
	cmp	r3, #4
	bne	.L15
.L14:
	ldrh	r3, [r4, #4]
	ldrb	r2, [r0, #4]	@ zero_extendqisi2
	cmp	r3, #5
	bls	.L23
	lsls	r1, r3, #31
	bmi	.L24
	cmp	r3, #10
	ite	cc
	movcc	r5, #3
	movcs	r5, #5
.L16:
	cmp	r2, #1
	bne	.L17
	ldr	r0, [r4]
	bl	view_get_model
	ldr	r3, [r0, #8]
	add	r5, r5, r3
	ldr	r3, [r0, #12]
	cmp	r5, r3
	bge	.L18
	str	r5, [r0, #8]
.L31:
	ldr	r0, [r4]
	movs	r1, #1
	bl	view_commit_model
	movs	r0, #1
.L21:
	ldrh	r3, [r4, #4]
	adds	r3, r3, #1
	strh	r3, [r4, #4]	@ movhi
.L22:
	pop	{r3, r4, r5, pc}
.L23:
	movs	r5, #1
	b	.L16
.L24:
	movs	r5, #0
	b	.L16
.L18:
	cmp	r3, #0
	ble	.L31
	subs	r3, r3, #1
.L32:
	str	r3, [r0, #8]
	b	.L31
.L17:
	cbnz	r2, .L26
	ldr	r0, [r4]
	bl	view_get_model
	ldr	r3, [r0, #8]
	subs	r3, r3, r5
	bic	r3, r3, r3, asr #31
	b	.L32
.L26:
	movs	r0, #0
	b	.L21
.L15:
	cmp	r3, #1
	mov	r0, #0
	itt	eq
	strheq	r0, [r1, #4]	@ movhi
	moveq	r0, r3
	b	.L22
	.size	text_box_view_input_callback, .-text_box_view_input_callback
	.section	.text.text_box_update_screen_text,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	text_box_update_screen_text, %function
text_box_update_screen_text:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, r8, lr}
	mov	r4, r1
	mov	r6, r0
	ldr	r0, [r1, #28]
	bl	furi_string_reset
	ldr	r0, [r4, #32]
	bl	furi_string_reset
	ldr	r8, [r4, #24]
	movs	r5, #0
.L34:
	ldr	r3, [r4, #16]
	cmp	r3, r5
	ble	.L38
	mov	r1, r4
	mov	r0, r6
	ldr	r7, [r4, #24]
	bl	text_box_seek_next_line
	ldr	r2, [r4, #24]
	ldr	r1, [r4, #4]
	ldr	r0, [r4, #32]
	subs	r2, r2, r7
	add	r1, r1, r7
	bl	furi_string_set_strn
	ldr	r0, [r4, #32]
	bl	furi_string_size
	subs	r1, r0, #1
	ldr	r0, [r4, #32]
	bl	furi_string_get_char
	cmp	r0, #10
	beq	.L35
	ldr	r0, [r4, #32]
	movs	r1, #10
	bl	furi_string_push_back
.L35:
	ldrd	r0, r1, [r4, #28]
	bl	furi_string_cat
	ldr	r2, [r4, #4]
	ldr	r3, [r4, #24]
	ldrb	r3, [r2, r3]	@ zero_extendqisi2
	cbnz	r3, .L36
.L38:
	str	r8, [r4, #24]
	pop	{r4, r5, r6, r7, r8, pc}
.L36:
	adds	r5, r5, #1
	b	.L34
	.size	text_box_update_screen_text, .-text_box_update_screen_text
	.section	.text.text_box_view_draw_callback,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	text_box_view_draw_callback, %function
text_box_view_draw_callback:
	@ args = 0, pretend = 0, frame = 40
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, r8, r9, lr}
	ldr	r3, [r1, #4]
	sub	sp, sp, #52
	mov	r5, r0
	mov	r4, r1
	cmp	r3, #0
	beq	.L43
	bl	canvas_clear
	ldrb	r3, [r4]	@ zero_extendqisi2
	cmp	r3, #0
	bne	.L45
	movs	r1, #1
.L72:
	mov	r0, r5
	bl	canvas_set_font
.L46:
	ldrb	r6, [r4, #292]	@ zero_extendqisi2
	cmp	r6, #0
	bne	.L47
	mov	r2, #256
	mvn	r1, #127
	add	r0, r4, #36
	bl	memset
	strd	r6, r6, [r4, #8]
	str	r6, [r4, #24]
	str	r6, [r4, #20]
	mov	r0, r5
	bl	canvas_current_font_height
	movs	r3, #56
	movs	r2, #40
	udiv	r3, r3, r0
	mov	r1, r6
	str	r3, [r4, #16]
	add	r0, sp, #8
	bl	memset
.L48:
	ldr	r2, [r4, #16]
	sdiv	r3, r6, r2
	mls	r3, r2, r3, r6
	add	r2, sp, #48
	add	r3, r2, r3, lsl #2
	mov	r1, r4
	ldr	r2, [r4, #24]
	str	r2, [r3, #-40]
	mov	r0, r5
	bl	text_box_seek_next_line
	ldr	r1, [r4, #4]
	ldr	r2, [r4, #24]
	ldrb	r2, [r1, r2]	@ zero_extendqisi2
	mov	r3, r6
	adds	r6, r6, #1
	cmp	r2, #0
	bne	.L48
	ldrb	r1, [r4, #1]	@ zero_extendqisi2
	ldr	r0, [r4, #16]
	str	r2, [r4, #24]
	cmp	r1, #1
	add	r3, r3, #2
	beq	.L49
	cmp	r3, r0
	ble	.L50
	subs	r3, r3, r0
.L51:
	strd	r2, r3, [r4, #8]
.L50:
	mov	r1, r4
	mov	r0, r5
	bl	text_box_update_screen_text
	ldr	r3, [r4, #8]
	str	r3, [r4, #20]
	movs	r3, #1
	strb	r3, [r4, #292]
.L47:
	movs	r2, #0
	movs	r3, #64
	str	r3, [sp]
	mov	r1, r2
	movs	r3, #124
	mov	r0, r5
	bl	elements_slightly_rounded_frame
	ldrd	r1, r2, [r4, #8]
	mov	r0, r5
	bl	elements_scrollbar
	ldr	r7, [r4, #20]
	ldr	r6, [r4, #8]
	cmp	r7, r6
	beq	.L52
	mov	r2, #256
	mvn	r1, #127
	add	r0, r4, #36
	bl	memset
	subs	r8, r6, r7
	bpl	.L64
	subs	r7, r7, r6
	mov	r8, #0
.L54:
	ldr	r6, [r4, #24]
	cbz	r6, .L58
	subs	r3, r6, #1
	str	r3, [r4, #24]
	cbz	r3, .L58
	ldr	r2, [r4, #4]
	ldrb	r3, [r2, r3]	@ zero_extendqisi2
	cmp	r3, #10
	bne	.L58
	subs	r3, r6, #2
.L73:
	str	r3, [r4, #24]
.L58:
	ldr	r3, [r4, #24]
	cbz	r3, .L60
	ldr	r2, [r4, #4]
	ldrb	r2, [r2, r3]	@ zero_extendqisi2
	cmp	r2, #10
	bne	.L59
	adds	r3, r3, #1
	str	r3, [r4, #24]
.L60:
	ldr	r9, [r4, #24]
.L62:
	mov	r1, r4
	mov	r0, r5
	bl	text_box_seek_next_line
	mov	r3, r9
	ldr	r9, [r4, #24]
	cmp	r6, r9
	bne	.L62
	add	r8, r8, #1
	cmp	r7, r8
	str	r3, [r4, #24]
	bne	.L54
	b	.L63
.L45:
	cmp	r3, #1
	bne	.L46
	movs	r1, #2
	b	.L72
.L49:
	cmp	r3, r0
	ble	.L50
	sdiv	r2, r6, r0
	mls	r1, r0, r2, r6
	add	r2, sp, #48
	add	r1, r2, r1, lsl #2
	subs	r3, r3, r0
	ldr	r2, [r1, #-40]
	str	r2, [r4, #24]
	subs	r2, r3, #1
	b	.L51
.L64:
	movs	r6, #0
.L53:
	mov	r1, r4
	mov	r0, r5
	adds	r6, r6, #1
	bl	text_box_seek_next_line
	cmp	r8, r6
	bne	.L53
.L63:
	mov	r1, r4
	mov	r0, r5
	bl	text_box_update_screen_text
	ldr	r3, [r4, #8]
	str	r3, [r4, #20]
.L52:
	ldr	r0, [r4, #28]
	bl	furi_string_get_cstr
	movs	r2, #11
	mov	r3, r0
	movs	r1, #3
	mov	r0, r5
	add	sp, sp, #52
	@ sp needed
	pop	{r4, r5, r6, r7, r8, r9, lr}
	b	elements_multiline_text
.L59:
	subs	r3, r3, #1
	b	.L73
.L43:
	add	sp, sp, #52
	@ sp needed
	pop	{r4, r5, r6, r7, r8, r9, pc}
	.size	text_box_view_draw_callback, .-text_box_view_draw_callback
	.section	.text.text_box_alloc,"ax",%progbits
	.align	1
	.global	text_box_alloc
	.syntax unified
	.thumb
	.thumb_func
	.type	text_box_alloc, %function
text_box_alloc:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, lr}
	movs	r0, #8
	bl	malloc
	mov	r4, r0
	bl	view_alloc
	mov	r1, r4
	str	r0, [r4]
	bl	view_set_context
	mov	r2, #296
	ldr	r0, [r4]
	movs	r1, #2
	bl	view_allocate_model
	ldr	r0, [r4]
	ldr	r1, .L75
	bl	view_set_draw_callback
	ldr	r1, .L75+4
	ldr	r0, [r4]
	bl	view_set_input_callback
	ldr	r0, [r4]
	bl	view_get_model
	movs	r6, #0
	str	r6, [r0, #4]
	mov	r5, r0
	bl	furi_string_alloc
	str	r0, [r5, #28]
	bl	furi_string_alloc
	strb	r6, [r5]
	str	r0, [r5, #32]
	strb	r6, [r5, #292]
	ldr	r0, [r4]
	movs	r1, #1
	bl	view_commit_model
	mov	r0, r4
	pop	{r4, r5, r6, pc}
.L76:
	.align	2
.L75:
	.word	text_box_view_draw_callback
	.word	text_box_view_input_callback
	.size	text_box_alloc, .-text_box_alloc
	.section	.text.text_box_free,"ax",%progbits
	.align	1
	.global	text_box_free
	.syntax unified
	.thumb
	.thumb_func
	.type	text_box_free, %function
text_box_free:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, lr}
	mov	r4, r0
	cbnz	r0, .L78
	mov	ip, #2
	.syntax unified
	sukima532:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L78:
	ldr	r0, [r0]
	bl	view_get_model
	mov	r5, r0
	ldr	r0, [r0, #28]
	bl	furi_string_free
	ldr	r0, [r5, #32]
	bl	furi_string_free
	ldr	r0, [r4]
	movs	r1, #1
	bl	view_commit_model
	ldr	r0, [r4]
	bl	view_free
	mov	r0, r4
	pop	{r3, r4, r5, lr}
	b	free
	.size	text_box_free, .-text_box_free
	.section	.text.text_box_get_view,"ax",%progbits
	.align	1
	.global	text_box_get_view
	.syntax unified
	.thumb
	.thumb_func
	.type	text_box_get_view, %function
text_box_get_view:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, lr}
	cbnz	r0, .L80
	mov	ip, #2
	.syntax unified
	sukima564:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L80:
	ldr	r0, [r0]
	pop	{r3, pc}
	.size	text_box_get_view, .-text_box_get_view
	.section	.text.text_box_reset,"ax",%progbits
	.align	1
	.global	text_box_reset
	.syntax unified
	.thumb
	.thumb_func
	.type	text_box_reset, %function
text_box_reset:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, lr}
	mov	r6, r0
	cbnz	r0, .L82
	mov	ip, #2
	.syntax unified
	sukima586:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L82:
	ldr	r0, [r0]
	bl	view_get_model
	movs	r5, #0
	mov	r4, r0
	str	r5, [r0, #4]
	strh	r5, [r0]	@ movhi
	ldr	r0, [r0, #32]
	bl	furi_string_reset
	ldr	r0, [r4, #28]
	bl	furi_string_reset
	strd	r5, r5, [r4, #20]
	strd	r5, r5, [r4, #12]
	ldr	r0, [r6]
	str	r5, [r4, #8]
	strb	r5, [r4, #292]
	movs	r1, #1
	pop	{r4, r5, r6, lr}
	b	view_commit_model
	.size	text_box_reset, .-text_box_reset
	.section	.text.text_box_set_text,"ax",%progbits
	.align	1
	.global	text_box_set_text
	.syntax unified
	.thumb
	.thumb_func
	.type	text_box_set_text, %function
text_box_set_text:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, lr}
	mov	r5, r1
	mov	r4, r0
	cbnz	r0, .L84
.L86:
	mov	ip, #2
	.syntax unified
	sukima624:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L84:
	cmp	r1, #0
	beq	.L86
	ldr	r0, [r0]
	bl	view_get_model
	movs	r3, #0
	str	r5, [r0, #4]
	strb	r3, [r0, #292]
	movs	r1, #1
	ldr	r0, [r4]
	pop	{r3, r4, r5, lr}
	b	view_commit_model
	.size	text_box_set_text, .-text_box_set_text
	.section	.text.text_box_set_font,"ax",%progbits
	.align	1
	.global	text_box_set_font
	.syntax unified
	.thumb
	.thumb_func
	.type	text_box_set_font, %function
text_box_set_font:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, lr}
	mov	r5, r1
	mov	r4, r0
	cbnz	r0, .L88
	mov	ip, #2
	.syntax unified
	sukima655:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L88:
	ldr	r0, [r0]
	bl	view_get_model
	strb	r5, [r0]
	ldr	r0, [r4]
	movs	r1, #1
	pop	{r3, r4, r5, lr}
	b	view_commit_model
	.size	text_box_set_font, .-text_box_set_font
	.section	.text.text_box_set_focus,"ax",%progbits
	.align	1
	.global	text_box_set_focus
	.syntax unified
	.thumb
	.thumb_func
	.type	text_box_set_focus, %function
text_box_set_focus:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, lr}
	mov	r5, r1
	mov	r4, r0
	cbnz	r0, .L90
	mov	ip, #2
	.syntax unified
	sukima682:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L90:
	ldr	r0, [r0]
	bl	view_get_model
	strb	r5, [r0, #1]
	ldr	r0, [r4]
	movs	r1, #1
	pop	{r3, r4, r5, lr}
	b	view_commit_model
	.size	text_box_set_focus, .-text_box_set_focus
