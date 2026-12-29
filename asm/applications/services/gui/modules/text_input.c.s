@ Main firmware build of applications/services/gui/modules/text_input.c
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
	.file	"text_input.c"
	.text
	.section	.text.text_input_timer_callback,"ax",%progbits
	.align	1
	.global	text_input_timer_callback
	.syntax unified
	.thumb
	.thumb_func
	.type	text_input_timer_callback, %function
text_input_timer_callback:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	mov	r4, r0
	ldr	r0, [r0]
	bl	view_get_model
	movs	r3, #0
	strb	r3, [r0, #44]
	movs	r1, #1
	ldr	r0, [r4]
	pop	{r4, lr}
	b	view_commit_model
	.size	text_input_timer_callback, .-text_input_timer_callback
	.section	.text.get_row_size,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	get_row_size, %function
get_row_size:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	ldr	r2, .L11
	cmp	r2, r0
	push	{r3, lr}
	add	r3, r1, #1
	bne	.L3
	cmp	r3, #2
	beq	.L5
	cmp	r3, #3
	beq	.L6
	cmp	r3, #1
	beq	.L9
.L10:
	mov	ip, #0
	.syntax unified
	sukima40:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L3:
	cmp	r3, #1
	beq	.L8
	subs	r1, r1, #1
	cmp	r1, #1
	bhi	.L10
.L9:
	movs	r0, #13
	b	.L4
.L5:
	movs	r0, #12
.L4:
	pop	{r3, pc}
.L6:
	movs	r0, #10
	b	.L4
.L8:
	movs	r0, #14
	b	.L4
.L12:
	.align	2
.L11:
	.word	symbol_keyboard
	.size	get_row_size, .-get_row_size
	.section	.text.text_input_backspace_cb,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	text_input_backspace_cb, %function
text_input_backspace_cb:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, lr}
	ldrb	r3, [r0, #16]	@ zero_extendqisi2
	mov	r4, r0
	cbz	r3, .L14
	ldr	r2, [r0, #4]
	movs	r3, #0
	strb	r3, [r2]
.L19:
	str	r3, [r4, #48]
.L13:
	pop	{r3, r4, r5, pc}
.L14:
	ldr	r3, [r0, #48]
	cmp	r3, #0
	beq	.L13
	ldr	r5, [r0, #4]
	add	r5, r5, r3
	mov	r0, r5
	bl	strlen
	mov	r1, r5
	adds	r2, r0, #1
	subs	r0, r5, #1
	bl	memmove
	ldr	r3, [r4, #48]
	subs	r3, r3, #1
	b	.L19
	.size	text_input_backspace_cb, .-text_input_backspace_cb
	.section	.text.text_input_handle_right.constprop.0,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	text_input_handle_right.constprop.0, %function
text_input_handle_right.constprop.0:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, lr}
	ldrb	r6, [r0, #46]	@ zero_extendqisi2
	mov	r4, r0
	cbz	r6, .L21
	movs	r3, #0
	strb	r3, [r0, #16]
	ldr	r0, [r0, #4]
	bl	strlen
	ldr	r3, [r4, #48]
	adds	r3, r3, #1
	cmp	r3, r0
	ite	ls
	strls	r3, [r4, #48]
	strhi	r0, [r4, #48]
.L20:
	pop	{r4, r5, r6, pc}
.L21:
	ldrb	r2, [r0, #47]	@ zero_extendqisi2
	ldr	r3, .L24
	ldrb	r5, [r0, #29]	@ zero_extendqisi2
	ldrb	r1, [r0, #28]	@ zero_extendqisi2
	ldr	r0, [r3, r2, lsl #2]
	bl	get_row_size
	subs	r0, r0, #1
	cmp	r5, r0
	itte	lt
	addlt	r5, r5, #1
	strblt	r5, [r4, #29]
	strbge	r6, [r4, #29]
	b	.L20
.L25:
	.align	2
.L24:
	.word	keyboards
	.size	text_input_handle_right.constprop.0, .-text_input_handle_right.constprop.0
	.section	.text.text_input_handle_left.constprop.0,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	text_input_handle_left.constprop.0, %function
text_input_handle_left.constprop.0:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, lr}
	ldrb	r3, [r0, #46]	@ zero_extendqisi2
	mov	r4, r0
	cbz	r3, .L27
	ldr	r5, [r0, #48]
	movs	r3, #0
	strb	r3, [r0, #16]
	cbz	r5, .L26
	ldr	r0, [r0, #4]
	bl	strlen
	subs	r5, r5, #1
	cmp	r5, r0
	ite	ls
	strls	r5, [r4, #48]
	strhi	r0, [r4, #48]
.L26:
	pop	{r3, r4, r5, pc}
.L27:
	ldrb	r3, [r0, #29]	@ zero_extendqisi2
	cbz	r3, .L29
	subs	r3, r3, #1
	strb	r3, [r0, #29]
	b	.L26
.L29:
	ldrb	r2, [r0, #47]	@ zero_extendqisi2
	ldr	r3, .L33
	ldrb	r1, [r0, #28]	@ zero_extendqisi2
	ldr	r0, [r3, r2, lsl #2]
	bl	get_row_size
	subs	r0, r0, #1
	strb	r0, [r4, #29]
	b	.L26
.L34:
	.align	2
.L33:
	.word	keyboards
	.size	text_input_handle_left.constprop.0, .-text_input_handle_left.constprop.0
	.section	.text.text_input_handle_down.constprop.0,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	text_input_handle_down.constprop.0, %function
text_input_handle_down.constprop.0:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	ldrb	r3, [r0, #46]	@ zero_extendqisi2
	cbz	r3, .L36
	movs	r3, #0
	strb	r3, [r0, #46]
	bx	lr
.L36:
	ldrb	r3, [r0, #28]	@ zero_extendqisi2
	cmp	r3, #1
	bhi	.L35
	adds	r3, r3, #1
	uxtb	r3, r3
	cmp	r3, #1
	ldrb	r2, [r0, #47]	@ zero_extendqisi2
	strb	r3, [r0, #28]
	beq	.L39
	cmp	r2, #1
	bne	.L35
	ldrb	r3, [r0, #29]	@ zero_extendqisi2
	cmp	r3, #6
	bls	.L43
	subs	r3, r3, #2
.L46:
	strb	r3, [r0, #29]
	b	.L35
.L39:
	ldr	r3, .L47
	ldr	r1, .L47+4
	ldr	r2, [r3, r2, lsl #2]
	ldrb	r3, [r0, #29]	@ zero_extendqisi2
	cmp	r2, r1
	ite	eq
	moveq	r2, #9
	movne	r2, #10
	cmp	r2, r3
	bgt	.L35
.L45:
	subs	r3, r3, #1
	b	.L46
.L43:
	cmp	r3, #1
	bhi	.L45
.L35:
	bx	lr
.L48:
	.align	2
.L47:
	.word	keyboards
	.word	symbol_keyboard
	.size	text_input_handle_down.constprop.0, .-text_input_handle_down.constprop.0
	.section	.text.text_input_handle_up.constprop.0,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	text_input_handle_up.constprop.0, %function
text_input_handle_up.constprop.0:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	ldrb	r3, [r0, #28]	@ zero_extendqisi2
	cbz	r3, .L50
	subs	r3, r3, #1
	uxtb	r3, r3
	strb	r3, [r0, #28]
	cbnz	r3, .L51
	ldr	r3, .L58
	ldrb	r2, [r0, #47]	@ zero_extendqisi2
	ldr	r1, .L58+4
	ldr	r2, [r3, r2, lsl #2]
	ldrb	r3, [r0, #29]	@ zero_extendqisi2
	cmp	r2, r1
	ite	eq
	moveq	r2, #8
	movne	r2, #9
	cmp	r2, r3
	bgt	.L49
.L57:
	adds	r3, r3, #1
	b	.L56
.L51:
	cmp	r3, #1
	bne	.L49
	ldrb	r3, [r0, #47]	@ zero_extendqisi2
	cmp	r3, #1
	bne	.L49
	ldrb	r3, [r0, #29]	@ zero_extendqisi2
	cmp	r3, #5
	bls	.L54
	adds	r3, r3, #2
.L56:
	strb	r3, [r0, #29]
	bx	lr
.L54:
	cmp	r3, #1
	bhi	.L57
.L49:
	bx	lr
.L50:
	movs	r2, #1
	strb	r2, [r0, #46]
	strb	r3, [r0, #16]
	b	.L49
.L59:
	.align	2
.L58:
	.word	keyboards
	.word	symbol_keyboard
	.size	text_input_handle_up.constprop.0, .-text_input_handle_up.constprop.0
	.section	.text.text_input_handle_ok.part.0,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	text_input_handle_ok.part.0, %function
text_input_handle_ok.part.0:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, r8, r9, r10, lr}
	mov	r9, r2
	ldrb	r2, [r1, #28]	@ zero_extendqisi2
	ldrb	r7, [r1, #47]	@ zero_extendqisi2
	ldrb	r3, [r1, #29]	@ zero_extendqisi2
	mov	r4, r1
	ldr	r1, .L94
	cmp	r2, #2
	ldr	r1, [r1, r7, lsl #2]
	mov	r10, r0
	bhi	.L61
	ldr	r8, [r4, #4]
	ldr	r2, [r1, r2, lsl #2]
	add	r3, r3, r3, lsl #1
	mov	r0, r8
	ldrb	r5, [r2, r3]	@ zero_extendqisi2
	bl	strlen
	cmp	r5, #13
	mov	r6, r0
	bne	.L92
	ldr	r3, [r4, #32]
	cbz	r3, .L64
	ldrd	r2, r1, [r4, #36]
	mov	r0, r8
	blx	r3
	cbnz	r0, .L64
	movs	r3, #1
	strb	r3, [r4, #44]
	ldr	r4, [r10, #4]
	bl	furi_kernel_get_tick_frequency
	lsls	r1, r0, #2
	mov	r0, r4
	pop	{r4, r5, r6, r7, r8, r9, r10, lr}
	b	furi_timer_start
.L61:
	mov	ip, #0
	.syntax unified
	sukima430:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L64:
	ldr	r3, [r4, #20]
	cbz	r3, .L60
	ldr	r2, [r4, #12]
	cmp	r6, r2
	bcc	.L60
	ldr	r0, [r4, #24]
	pop	{r4, r5, r6, r7, r8, r9, r10, lr}
	bx	r3	@ indirect register sibling call
.L92:
	cmp	r5, #9
	bne	.L66
	adds	r7, r7, #1
	and	r7, r7, #1
	strb	r7, [r4, #47]
.L60:
	pop	{r4, r5, r6, r7, r8, r9, r10, pc}
.L66:
	cmp	r5, #8
	bne	.L67
	mov	r0, r4
	bl	text_input_backspace_cb
.L68:
	movs	r3, #0
	strb	r3, [r4, #16]
	b	.L60
.L67:
	cmp	r9, #4
	beq	.L68
	ldrb	r2, [r4, #16]	@ zero_extendqisi2
	ldr	r3, [r4, #8]
	cmp	r2, #0
	it	ne
	movne	r6, #0
	subs	r3, r3, #1
	cmp	r3, r6
	bls	.L68
	sub	r3, r9, #3
	rsbs	r9, r3, #0
	clz	r6, r6
	adc	r9, r9, r3
	lsrs	r6, r6, #5
	cmp	r9, r6
	beq	.L70
	cmp	r7, #1
	beq	.L71
	cmp	r5, #95
	beq	.L74
	sub	r3, r5, #97
	cmp	r3, #25
	bhi	.L72
	subs	r5, r5, #32
	uxtb	r5, r5
.L72:
	cbz	r2, .L73
	strb	r5, [r8]
	ldr	r3, [r4, #4]
	movs	r2, #0
	strb	r2, [r3, #1]
	movs	r3, #1
.L93:
	str	r3, [r4, #48]
	b	.L68
.L70:
	cmp	r7, #1
	bne	.L72
.L71:
	ldrb	r3, [r4, #45]	@ zero_extendqisi2
	cmp	r3, #0
	beq	.L72
	sub	r3, r5, #48
	uxtb	r3, r3
	cmp	r3, #9
	bhi	.L72
	ldr	r1, .L94+4
	ldrb	r5, [r1, r3]	@ zero_extendqisi2
	b	.L72
.L74:
	movs	r5, #32
	b	.L72
.L73:
	ldr	r3, [r4, #48]
	add	r8, r8, r3
	mov	r0, r8
	bl	strlen
	mov	r1, r8
	adds	r2, r0, #1
	adds	r0, r1, #1
	bl	memmove
	ldr	r3, [r4, #48]
	ldr	r2, [r4, #4]
	strb	r5, [r2, r3]
	ldr	r3, [r4, #48]
	adds	r3, r3, #1
	b	.L93
.L95:
	.align	2
.L94:
	.word	keyboards
	.word	CSWTCH.21
	.size	text_input_handle_ok.part.0, .-text_input_handle_ok.part.0
	.section	.text.text_input_handle_ok,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	text_input_handle_ok, %function
text_input_handle_ok:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	push	{r4}
	ldrb	r4, [r1, #46]	@ zero_extendqisi2
	cbz	r4, .L97
	ldrb	r2, [r1, #16]	@ zero_extendqisi2
	ldr	r4, [sp], #4
	eor	r2, r2, #1
	strb	r2, [r1, #16]
	bx	lr
.L97:
	ldr	r4, [sp], #4
	b	text_input_handle_ok.part.0
	.size	text_input_handle_ok, .-text_input_handle_ok
	.section	.text.text_input_view_input_callback,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	text_input_view_input_callback, %function
text_input_view_input_callback:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, lr}
	mov	r5, r0
	ldr	r0, [r1]
	mov	r4, r1
	bl	view_get_model
	ldrb	r3, [r5, #5]	@ zero_extendqisi2
	cmp	r3, #1
	bls	.L126
	ldrb	r6, [r0, #44]	@ zero_extendqisi2
	cbz	r6, .L102
	movs	r3, #0
	strb	r3, [r0, #44]
.L103:
	movs	r6, #1
.L101:
	ldr	r0, [r4]
	mov	r1, r6
	bl	view_commit_model
	mov	r0, r6
	pop	{r4, r5, r6, pc}
.L102:
	cmp	r3, #2
	bne	.L104
	ldrb	r3, [r5, #4]	@ zero_extendqisi2
	cmp	r3, #4
	bhi	.L101
	tbb	[pc, r3]
.L106:
	.byte	(.L125-.L106)/2
	.byte	(.L109-.L106)/2
	.byte	(.L123-.L106)/2
	.byte	(.L122-.L106)/2
	.byte	(.L105-.L106)/2
	.p2align 1
.L109:
	bl	text_input_handle_down.constprop.0
	b	.L103
.L105:
	movs	r2, #2
.L130:
	mov	r1, r0
	mov	r0, r4
	bl	text_input_handle_ok
	b	.L103
.L104:
	cmp	r3, #3
	bne	.L111
	ldrb	r3, [r5, #4]	@ zero_extendqisi2
	cmp	r3, #5
	bhi	.L101
	adr	r2, .L113
	ldr	pc, [r2, r3, lsl #2]
	.p2align 2
.L113:
	.word	.L125+1
	.word	.L109+1
	.word	.L123+1
	.word	.L122+1
	.word	.L114+1
	.word	.L119+1
	.p2align 1
.L114:
	movs	r2, #3
	b	.L130
.L111:
	cmp	r3, #4
	bne	.L101
	ldrb	r3, [r5, #4]	@ zero_extendqisi2
	cmp	r3, #5
	bhi	.L101
	adr	r2, .L120
	ldr	pc, [r2, r3, lsl #2]
	.p2align 2
.L120:
	.word	.L125+1
	.word	.L109+1
	.word	.L123+1
	.word	.L122+1
	.word	.L121+1
	.word	.L119+1
	.p2align 1
.L125:
	bl	text_input_handle_up.constprop.0
	b	.L103
.L122:
	bl	text_input_handle_left.constprop.0
	b	.L103
.L123:
	bl	text_input_handle_right.constprop.0
	b	.L103
.L121:
	movs	r2, #4
	b	.L130
.L119:
	bl	text_input_backspace_cb
	b	.L103
.L126:
	movs	r6, #0
	b	.L101
	.size	text_input_view_input_callback, .-text_input_view_input_callback
	.section	.rodata.text_input_view_draw_callback.str1.1,"aMS",%progbits,1
.LC0:
	.ascii	"...\000"
	.section	.text.text_input_view_draw_callback,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	text_input_view_draw_callback, %function
text_input_view_draw_callback:
	@ args = 0, pretend = 0, frame = 16
	@ frame_needed = 1, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, r8, r9, r10, fp, lr}
	sub	sp, sp, #28
	mov	r4, r0
	ldr	r0, [r1, #4]
	add	r7, sp, #8
	mov	fp, r1
	cmp	r0, #0
	beq	.L176
	bl	strlen
	uxtb	r6, r0
.L132:
	mov	r0, r4
	bl	canvas_width
	ldr	r3, [fp, #48]
	cmp	r3, r6
	it	cs
	movcs	r3, r6
	str	r3, [fp, #48]
	uxtb	r10, r0
	mov	r0, r4
	mov	r5, r3
	bl	canvas_clear
	movs	r1, #1
	mov	r0, r4
	bl	canvas_set_color
	ldr	r3, [fp]
	movs	r2, #8
	movs	r1, #2
	mov	r0, r4
	bl	canvas_draw_str
	movs	r3, #15
	str	r3, [sp]
	movs	r1, #1
	movs	r3, #126
	movs	r2, #12
	mov	r0, r4
	bl	elements_slightly_rounded_frame
	adds	r3, r6, #1
	str	r3, [r7, #12]
	add	r3, r6, #8
	bic	r3, r3, #7
	ldr	r1, [fp, #4]
	sub	r9, r10, #8
	sub	sp, sp, r3
	uxtb	r9, r9
	add	r8, sp, #8
	cbz	r1, .L133
	adds	r2, r6, #1
	mov	r0, r8
	bl	strlcpy
.L133:
	ldrb	r3, [fp, #16]	@ zero_extendqisi2
	cmp	r3, #0
	beq	.L134
	mov	r1, r8
	mov	r0, r4
	bl	canvas_string_width
	movs	r3, #10
	str	r3, [sp]
	movs	r1, #3
	adds	r3, r0, #2
	movs	r2, #14
	mov	r0, r4
	bl	elements_slightly_rounded_box
	movs	r1, #0
	mov	r0, r4
	bl	canvas_set_color
.L135:
	cbz	r5, .L136
	mov	r1, r8
	mov	r0, r4
	bl	canvas_string_width
	cmp	r0, r9
	bhi	.L137
.L136:
	mov	r5, r8
	mov	r10, #4
.L138:
	mov	r1, r5
	mov	r0, r4
	bl	canvas_string_width
	cmp	r0, r9
	bls	.L143
	mov	r0, r5
	bl	strlen
	sub	r9, r9, #4
	uxtb	r9, r9
	adds	r3, r5, r0
.L144:
	cmp	r5, r3
	bne	.L145
.L147:
	ldr	r3, [r7, #12]
	ldr	r1, .L201
	sub	r2, r5, r8
	subs	r2, r3, r2
	mov	r0, r5
	bl	strlcat
.L143:
	mov	r3, r5
	movs	r2, #22
	mov	r1, r10
	mov	r0, r4
	bl	canvas_draw_str
	movs	r1, #2
	mov	r0, r4
	bl	canvas_set_font
	ldrb	r3, [fp, #16]	@ zero_extendqisi2
	cmp	r3, #0
	bne	.L177
	clz	r6, r6
	lsrs	r6, r6, #5
.L148:
	ldrb	r10, [fp, #47]	@ zero_extendqisi2
	mov	r8, #0
.L174:
	uxtb	r3, r8
	str	r3, [r7, #12]
	ldr	r2, .L201+4
	ldrb	r3, [fp, #47]	@ zero_extendqisi2
	ldr	r1, [r7, #12]
	ldr	r5, [r2, r3, lsl #2]
	mov	r0, r5
	bl	get_row_size
	ldr	r5, [r5, r8, lsl #2]
	str	r0, [r7, #4]
	mov	r9, #0
.L149:
	ldr	r3, [r7, #4]
	cmp	r3, r9
	bhi	.L173
	add	r8, r8, #1
	cmp	r8, #3
	bne	.L174
	ldrb	r3, [fp, #44]	@ zero_extendqisi2
	cbz	r3, .L131
	movs	r1, #1
	mov	r0, r4
	bl	canvas_set_font
	movs	r6, #48
	movs	r1, #0
	mov	r0, r4
	bl	canvas_set_color
	movs	r3, #110
	movs	r2, #10
	movs	r1, #8
	mov	r0, r4
	str	r6, [sp]
	bl	canvas_draw_box
	movs	r1, #1
	mov	r0, r4
	bl	canvas_set_color
	ldr	r3, .L201+8
	movs	r2, #14
	movs	r1, #10
	mov	r0, r4
	bl	canvas_draw_icon
	movs	r2, #8
	movs	r3, #50
	mov	r1, r2
	str	r3, [sp]
	mov	r0, r4
	movs	r3, #112
	str	r8, [sp, #4]
	bl	canvas_draw_rframe
	movs	r5, #2
	movs	r2, #9
	mov	r1, r2
	movs	r3, #110
	mov	r0, r4
	strd	r6, r5, [sp]
	bl	canvas_draw_rframe
	ldr	r0, [fp, #40]
	bl	furi_string_get_cstr
	movs	r1, #62
	mov	r3, r0
	movs	r2, #20
	mov	r0, r4
	bl	elements_multiline_text
	mov	r1, r5
	mov	r0, r4
	bl	canvas_set_font
.L131:
	adds	r7, r7, #20
	mov	sp, r7
	@ sp needed
	pop	{r4, r5, r6, r7, r8, r9, r10, fp, pc}
.L176:
	mov	r6, r0
	b	.L132
.L134:
	add	r1, r8, r5
	mov	r0, r1
	str	r1, [r7, #8]
	bl	strlen
	ldr	r1, [r7, #8]
	adds	r2, r0, #1
	adds	r0, r1, #1
	bl	memmove
	movs	r3, #124
	strb	r3, [r8, r5]
	b	.L135
.L137:
	ldr	r3, .L201
	movs	r2, #22
	movs	r1, #4
	mov	r0, r4
	bl	canvas_draw_str
	sub	r10, r10, #16
	uxtb	r9, r10
	add	r5, r5, r8
	mov	r10, r8
.L139:
	ldrb	r3, [r10]	@ zero_extendqisi2
	cbz	r3, .L140
	mov	r1, r10
	mov	r0, r4
	bl	canvas_string_width
	cmp	r0, r9
	bhi	.L141
.L140:
	mov	r5, r10
.L199:
	mov	r10, #10
	b	.L138
.L141:
	cmp	r10, r5
	beq	.L199
	add	r10, r10, #1
	b	.L139
.L145:
	mov	r1, r5
	mov	r0, r4
	str	r3, [r7, #8]
	bl	canvas_string_width
	cmp	r0, r9
	ldr	r3, [r7, #8]
	mov	r2, #0
	bls	.L147
	strb	r2, [r3], #-1
	b	.L144
.L177:
	movs	r6, #1
	b	.L148
.L173:
	ldrb	r2, [fp, #46]	@ zero_extendqisi2
	ldrb	r3, [r5]	@ zero_extendqisi2
	str	r2, [r7, #8]
	cbnz	r2, .L150
	ldrb	r2, [fp, #28]	@ zero_extendqisi2
	ldr	r1, [r7, #12]
	cmp	r2, r1
	bne	.L150
	ldrb	r2, [fp, #29]	@ zero_extendqisi2
	cmp	r2, r9
	beq	.L151
.L150:
	cmp	r3, #13
	beq	.L152
	cmp	r3, #9
	bne	.L196
	movs	r1, #1
	mov	r0, r4
	bl	canvas_set_color
	ldr	r3, .L201+12
	b	.L158
.L151:
	cmp	r3, #13
	beq	.L155
	cmp	r3, #9
	bne	.L197
	movs	r1, #1
	mov	r0, r4
	bl	canvas_set_color
	ldr	r3, .L201+16
	b	.L158
.L155:
	movs	r1, #1
	mov	r0, r4
	bl	canvas_set_color
	ldr	r3, .L201+20
.L158:
	ldrb	r2, [r5, #2]	@ zero_extendqisi2
	ldrb	r1, [r5, #1]	@ zero_extendqisi2
	adds	r2, r2, #29
	adds	r1, r1, #1
	mov	r0, r4
	bl	canvas_draw_icon
.L163:
	add	r9, r9, #1
	adds	r5, r5, #3
	b	.L149
.L197:
	cmp	r3, #8
	bne	.L198
	movs	r1, #1
	mov	r0, r4
	bl	canvas_set_color
	ldr	r3, .L201+24
	b	.L158
.L196:
	cmp	r3, #8
	mov	r1, #1
	mov	r0, r4
	beq	.L161
.L200:
	bl	canvas_set_color
	ldrb	r1, [r5, #1]	@ zero_extendqisi2
	ldrb	r0, [r5, #2]	@ zero_extendqisi2
	ldrb	r3, [r5]	@ zero_extendqisi2
	adds	r1, r1, #1
	add	r2, r0, #29
	cmp	r6, #0
	beq	.L164
	cmp	r10, #1
	beq	.L165
	cmp	r3, #95
	beq	.L178
	sub	r0, r3, #97
	cmp	r0, #25
	bhi	.L172
	subs	r3, r3, #32
	uxtb	r3, r3
.L172:
	mov	r0, r4
	bl	canvas_draw_glyph
	b	.L163
.L161:
	bl	canvas_set_color
	ldr	r3, .L201+28
	b	.L158
.L152:
	movs	r1, #1
	mov	r0, r4
	bl	canvas_set_color
	ldr	r3, .L201+32
	b	.L158
.L198:
	movs	r1, #1
	mov	r0, r4
	bl	canvas_set_color
	ldrb	r2, [r5, #2]	@ zero_extendqisi2
	ldrb	r1, [r5, #1]	@ zero_extendqisi2
	movs	r3, #11
	str	r3, [sp]
	subs	r1, r1, #1
	mov	r0, r4
	movs	r3, #9
	adds	r2, r2, #20
	bl	elements_slightly_rounded_box
	ldr	r1, [r7, #8]
	mov	r0, r4
	b	.L200
.L178:
	movs	r3, #32
	b	.L172
.L165:
	cmp	r3, #95
	beq	.L167
	sub	r0, r3, #97
	cmp	r0, #25
	it	ls
	subls	r2, r2, #1
.L168:
	ldrb	r0, [fp, #45]	@ zero_extendqisi2
	cmp	r0, #0
	beq	.L172
	sub	r0, r3, #48
	uxtb	r0, r0
	cmp	r0, #9
	itt	ls
	ldrls	r3, .L201+36
	ldrbls	r3, [r3, r0]	@ zero_extendqisi2
	b	.L172
.L167:
	add	r2, r0, #28
	b	.L172
.L164:
	cmp	r3, #95
	beq	.L179
	sub	r0, r3, #97
	cmp	r0, #25
	ite	hi
	movhi	r0, #0
	movls	r0, #1
.L171:
	cmp	r10, #1
	sub	r2, r2, r0
	bne	.L172
	b	.L168
.L179:
	movs	r0, #1
	b	.L171
.L202:
	.align	2
.L201:
	.word	.LC0
	.word	keyboards
	.word	I_WarningDolphin_45x42
	.word	I_KeyKeyboard_10x11
	.word	I_KeyKeyboardSelected_10x11
	.word	I_KeySaveSelected_22x11
	.word	I_KeyBackspaceSelected_17x11
	.word	I_KeyBackspace_17x11
	.word	I_KeySave_22x11
	.word	CSWTCH.21
	.size	text_input_view_draw_callback, .-text_input_view_draw_callback
	.section	.text.text_input_view_ascii_callback,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	text_input_view_ascii_callback, %function
text_input_view_ascii_callback:
	@ args = 0, pretend = 0, frame = 8
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r2, r4, r5, r6, r7, r8, r9, r10, fp, lr}
	ldrb	r4, [r0]	@ zero_extendqisi2
	cmp	r4, #1
	mov	r8, r0
	mov	r7, r1
	ldr	r0, [r1]
	beq	.L204
	subs	r4, r4, #19
	cmp	r4, #1
	bhi	.L205
	bl	view_get_model
	movs	r3, #1
	strb	r3, [r0, #46]
	movs	r3, #0
	strb	r3, [r0, #16]
	strb	r3, [r0, #28]
	ldrb	r3, [r8]	@ zero_extendqisi2
	ldr	r5, [r0, #48]
	cmp	r3, #19
	mov	r4, r0
	bne	.L206
	ldr	r0, [r0, #4]
	bl	strlen
	adds	r5, r5, #1
.L232:
	cmp	r5, r0
	ite	ls
	strls	r5, [r4, #48]
	strhi	r0, [r4, #48]
.L234:
	movs	r1, #1
	b	.L233
.L206:
	cmp	r5, #0
	beq	.L234
	ldr	r0, [r0, #4]
	bl	strlen
	subs	r5, r5, #1
	b	.L232
.L204:
	bl	view_get_model
	ldrb	r3, [r0, #16]	@ zero_extendqisi2
	eor	r3, r3, #1
	strb	r3, [r0, #16]
	mov	r1, r4
.L233:
	ldr	r0, [r7]
	bl	view_commit_model
	movs	r0, #1
.L209:
	add	sp, sp, #12
	@ sp needed
	pop	{r4, r5, r6, r7, r8, r9, r10, fp, pc}
.L205:
	bl	view_get_model
	mov	r5, r0
	ldr	r0, [r0, #4]
	cbz	r0, .L221
	ldrb	r3, [r5, #16]	@ zero_extendqisi2
	cbnz	r3, .L221
	bl	strlen
	uxtb	r6, r0
	clz	r6, r6
	lsrs	r6, r6, #5
.L210:
	ldr	r10, .L235+4
	movs	r4, #0
.L219:
	ldr	fp, [r10], #4
	mov	r9, #0
.L218:
	ldr	r3, [fp, r9, lsl #2]
	uxtb	r1, r9
	mov	r0, fp
	strd	r3, r1, [sp]
	bl	get_row_size
	ldr	r1, [sp, #4]
	mov	r2, r0
	mov	ip, #0
.L211:
	cmp	r2, ip
	bhi	.L217
	add	r9, r9, #1
	cmp	r9, #3
	bne	.L218
	cbz	r4, .L227
	ldr	r0, [r7]
	movs	r1, #0
	bl	view_commit_model
	movs	r0, #0
	b	.L209
.L221:
	movs	r6, #1
	b	.L210
.L227:
	movs	r4, #1
	b	.L219
.L217:
	ldr	r0, [sp]
	add	r3, ip, ip, lsl #1
	ldrb	r0, [r0, r3]	@ zero_extendqisi2
	cbnz	r4, .L212
	cmp	r0, #95
	beq	.L222
	sub	r3, r0, #97
	cmp	r3, #25
	bhi	.L225
	sub	r3, r0, #32
	uxtb	r3, r3
.L213:
	ldrb	lr, [r8]	@ zero_extendqisi2
	cmp	lr, r0
	beq	.L214
	cmp	lr, r3
	bne	.L215
.L214:
	sub	r3, lr, r3
	rsbs	lr, r3, #0
	adc	lr, lr, r3
	movs	r2, #0
	cmp	lr, r6
	strb	r2, [r5, #46]
	it	ne
	rsbne	r2, r4, #3
	strb	r1, [r5, #28]
	strb	r4, [r5, #47]
	strb	ip, [r5, #29]
	ite	ne
	uxtbne	r2, r2
	moveq	r2, #2
	mov	r1, r5
	mov	r0, r7
	bl	text_input_handle_ok.part.0
	b	.L234
.L212:
	ldrb	r3, [r5, #45]	@ zero_extendqisi2
	cbz	r3, .L225
	sub	r3, r0, #48
	uxtb	r3, r3
	cmp	r3, #9
	bhi	.L225
	ldr	r0, .L235
	ldrb	r3, [r0, r3]	@ zero_extendqisi2
	mov	r0, r3
	b	.L213
.L222:
	movs	r3, #32
	b	.L213
.L225:
	mov	r3, r0
	b	.L213
.L215:
	add	ip, ip, #1
	b	.L211
.L236:
	.align	2
.L235:
	.word	CSWTCH.21
	.word	keyboards
	.size	text_input_view_ascii_callback, .-text_input_view_ascii_callback
	.section	.text.text_input_free,"ax",%progbits
	.align	1
	.global	text_input_free
	.syntax unified
	.thumb
	.thumb_func
	.type	text_input_free, %function
text_input_free:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	mov	r4, r0
	cbnz	r0, .L238
	mov	ip, #2
	.syntax unified
	sukima1485:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L238:
	ldr	r0, [r0]
	bl	view_get_model
	ldr	r0, [r0, #40]
	bl	furi_string_free
	movs	r1, #0
	ldr	r0, [r4]
	bl	view_commit_model
	ldr	r0, [r4, #4]
	bl	furi_timer_stop
	ldr	r0, [r4, #4]
	bl	furi_timer_free
	ldr	r0, [r4]
	bl	view_free
	mov	r0, r4
	pop	{r4, lr}
	b	free
	.size	text_input_free, .-text_input_free
	.section	.rodata.text_input_reset.str1.1,"aMS",%progbits,1
.LC1:
	.ascii	"\000"
	.section	.text.text_input_reset,"ax",%progbits
	.align	1
	.global	text_input_reset
	.syntax unified
	.thumb
	.thumb_func
	.type	text_input_reset, %function
text_input_reset:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, r6, r7, lr}
	mov	r6, r0
	cbnz	r0, .L240
	mov	ip, #2
	.syntax unified
	sukima1520:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L240:
	ldr	r0, [r0]
	bl	view_get_model
	movs	r5, #0
	ldr	r3, .L241
	str	r3, [r0]
	mov	r4, r0
	movs	r7, #1
	strd	r5, r5, [r0, #4]
	strd	r5, r5, [r0, #20]
	strd	r5, r5, [r0, #32]
	str	r7, [r0, #12]
	strb	r5, [r0, #16]
	strb	r5, [r0, #45]
	strh	r5, [r0, #46]	@ movhi
	str	r5, [r0, #48]
	strh	r5, [r0, #28]	@ movhi
	ldr	r0, [r0, #40]
	bl	furi_string_reset
	ldr	r0, [r6]
	strb	r5, [r4, #44]
	mov	r1, r7
	pop	{r3, r4, r5, r6, r7, lr}
	b	view_commit_model
.L242:
	.align	2
.L241:
	.word	.LC1
	.size	text_input_reset, .-text_input_reset
	.section	.text.text_input_alloc,"ax",%progbits
	.align	1
	.global	text_input_alloc
	.syntax unified
	.thumb
	.thumb_func
	.type	text_input_alloc, %function
text_input_alloc:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, lr}
	movs	r0, #8
	bl	malloc
	mov	r4, r0
	bl	view_alloc
	mov	r1, r4
	str	r0, [r4]
	bl	view_set_context
	movs	r2, #52
	ldr	r0, [r4]
	movs	r1, #2
	bl	view_allocate_model
	ldr	r0, [r4]
	ldr	r1, .L244
	bl	view_set_draw_callback
	ldr	r0, [r4]
	ldr	r1, .L244+4
	bl	view_set_input_callback
	ldr	r0, [r4]
	ldr	r1, .L244+8
	bl	view_set_ascii_callback
	mov	r2, r4
	movs	r1, #0
	ldr	r0, .L244+12
	bl	furi_timer_alloc
	str	r0, [r4, #4]
	ldr	r0, [r4]
	bl	view_get_model
	mov	r5, r0
	bl	furi_string_alloc
	movs	r1, #0
	movs	r3, #1
	str	r0, [r5, #40]
	str	r3, [r5, #12]
	ldr	r0, [r4]
	strb	r1, [r5, #45]
	str	r1, [r5, #48]
	strb	r1, [r5, #46]
	bl	view_commit_model
	mov	r0, r4
	bl	text_input_reset
	mov	r0, r4
	pop	{r3, r4, r5, pc}
.L245:
	.align	2
.L244:
	.word	text_input_view_draw_callback
	.word	text_input_view_input_callback
	.word	text_input_view_ascii_callback
	.word	text_input_timer_callback
	.size	text_input_alloc, .-text_input_alloc
	.section	.text.text_input_get_view,"ax",%progbits
	.align	1
	.global	text_input_get_view
	.syntax unified
	.thumb
	.thumb_func
	.type	text_input_get_view, %function
text_input_get_view:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, lr}
	cbnz	r0, .L247
	mov	ip, #2
	.syntax unified
	sukima1633:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L247:
	ldr	r0, [r0]
	pop	{r3, pc}
	.size	text_input_get_view, .-text_input_get_view
	.section	.text.text_input_set_result_callback,"ax",%progbits
	.align	1
	.global	text_input_set_result_callback
	.syntax unified
	.thumb
	.thumb_func
	.type	text_input_set_result_callback, %function
text_input_set_result_callback:
	@ args = 8, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, r8, r9, r10, lr}
	ldr	r10, [sp, #32]
	ldrb	r9, [sp, #36]	@ zero_extendqisi2
	mov	r8, r1
	mov	r7, r2
	mov	r5, r3
	mov	r6, r0
	cbnz	r0, .L249
	mov	ip, #2
	.syntax unified
	sukima1660:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L249:
	ldr	r0, [r0]
	bl	view_get_model
	strd	r8, r7, [r0, #20]
	movs	r7, #0
	strd	r5, r10, [r0, #4]
	mov	r4, r0
	strb	r9, [r0, #16]
	strb	r7, [r0, #46]
	cbz	r5, .L250
	ldrb	r3, [r5]	@ zero_extendqisi2
	cbz	r3, .L250
	mov	r0, r5
	bl	strlen
	movw	r3, #2306
	str	r0, [r4, #48]
	strh	r3, [r4, #28]	@ movhi
	strb	r7, [r4, #47]
.L251:
	ldr	r0, [r6]
	movs	r1, #1
	pop	{r4, r5, r6, r7, r8, r9, r10, lr}
	b	view_commit_model
.L250:
	str	r7, [r4, #48]
	b	.L251
	.size	text_input_set_result_callback, .-text_input_set_result_callback
	.section	.text.text_input_set_minimum_length,"ax",%progbits
	.align	1
	.global	text_input_set_minimum_length
	.syntax unified
	.thumb
	.thumb_func
	.type	text_input_set_minimum_length, %function
text_input_set_minimum_length:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, lr}
	mov	r5, r1
	mov	r4, r0
	cbnz	r0, .L259
	mov	ip, #2
	.syntax unified
	sukima1712:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L259:
	ldr	r0, [r0]
	bl	view_get_model
	movs	r1, #1
	str	r5, [r0, #12]
	ldr	r0, [r4]
	pop	{r3, r4, r5, lr}
	b	view_commit_model
	.size	text_input_set_minimum_length, .-text_input_set_minimum_length
	.section	.text.text_input_show_illegal_symbols,"ax",%progbits
	.align	1
	.global	text_input_show_illegal_symbols
	.syntax unified
	.thumb
	.thumb_func
	.type	text_input_show_illegal_symbols, %function
text_input_show_illegal_symbols:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, lr}
	mov	r5, r1
	mov	r4, r0
	cbnz	r0, .L261
	mov	ip, #2
	.syntax unified
	sukima1739:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L261:
	ldr	r0, [r0]
	bl	view_get_model
	movs	r1, #1
	strb	r5, [r0, #45]
	ldr	r0, [r4]
	pop	{r3, r4, r5, lr}
	b	view_commit_model
	.size	text_input_show_illegal_symbols, .-text_input_show_illegal_symbols
	.section	.text.text_input_set_validator,"ax",%progbits
	.align	1
	.global	text_input_set_validator
	.syntax unified
	.thumb
	.thumb_func
	.type	text_input_set_validator, %function
text_input_set_validator:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, lr}
	mov	r6, r1
	mov	r5, r2
	mov	r4, r0
	cbnz	r0, .L263
	mov	ip, #2
	.syntax unified
	sukima1767:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L263:
	ldr	r0, [r0]
	bl	view_get_model
	movs	r1, #1
	strd	r6, r5, [r0, #32]
	ldr	r0, [r4]
	pop	{r4, r5, r6, lr}
	b	view_commit_model
	.size	text_input_set_validator, .-text_input_set_validator
	.section	.text.text_input_get_validator_callback,"ax",%progbits
	.align	1
	.global	text_input_get_validator_callback
	.syntax unified
	.thumb
	.thumb_func
	.type	text_input_get_validator_callback, %function
text_input_get_validator_callback:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, lr}
	mov	r4, r0
	cbnz	r0, .L265
	mov	ip, #2
	.syntax unified
	sukima1792:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L265:
	ldr	r0, [r0]
	bl	view_get_model
	ldr	r5, [r0, #32]
	ldr	r0, [r4]
	movs	r1, #0
	bl	view_commit_model
	mov	r0, r5
	pop	{r3, r4, r5, pc}
	.size	text_input_get_validator_callback, .-text_input_get_validator_callback
	.section	.text.text_input_get_validator_callback_context,"ax",%progbits
	.align	1
	.global	text_input_get_validator_callback_context
	.syntax unified
	.thumb
	.thumb_func
	.type	text_input_get_validator_callback_context, %function
text_input_get_validator_callback_context:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, lr}
	mov	r4, r0
	cbnz	r0, .L267
	mov	ip, #2
	.syntax unified
	sukima1820:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L267:
	ldr	r0, [r0]
	bl	view_get_model
	ldr	r5, [r0, #36]
	ldr	r0, [r4]
	movs	r1, #0
	bl	view_commit_model
	mov	r0, r5
	pop	{r3, r4, r5, pc}
	.size	text_input_get_validator_callback_context, .-text_input_get_validator_callback_context
	.section	.text.text_input_set_header_text,"ax",%progbits
	.align	1
	.global	text_input_set_header_text
	.syntax unified
	.thumb
	.thumb_func
	.type	text_input_set_header_text, %function
text_input_set_header_text:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, lr}
	mov	r5, r1
	mov	r4, r0
	cbnz	r0, .L269
	mov	ip, #2
	.syntax unified
	sukima1849:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L269:
	ldr	r0, [r0]
	bl	view_get_model
	movs	r1, #1
	str	r5, [r0]
	ldr	r0, [r4]
	pop	{r3, r4, r5, lr}
	b	view_commit_model
	.size	text_input_set_header_text, .-text_input_set_header_text
	.section	.rodata.CSWTCH.21,"a"
	.type	CSWTCH.21, %object
	.size	CSWTCH.21, 10
CSWTCH.21:
	.byte	95
	.byte	60
	.byte	62
	.byte	58
	.byte	34
	.byte	47
	.byte	92
	.byte	124
	.byte	63
	.byte	42
	.section	.rodata.keyboards,"a"
	.align	2
	.type	keyboards, %object
	.size	keyboards, 8
keyboards:
	.word	keyboard
	.word	symbol_keyboard
	.section	.rodata.symbol_keyboard,"a"
	.align	2
	.type	symbol_keyboard, %object
	.size	symbol_keyboard, 16
symbol_keyboard:
	.word	symbol_keyboard_keys_row_1
	.word	symbol_keyboard_keys_row_2
	.word	symbol_keyboard_keys_row_3
	.byte	1
	.space	3
	.section	.rodata.keyboard,"a"
	.align	2
	.type	keyboard, %object
	.size	keyboard, 16
keyboard:
	.word	keyboard_keys_row_1
	.word	keyboard_keys_row_2
	.word	keyboard_keys_row_3
	.byte	0
	.space	3
	.section	.rodata.symbol_keyboard_keys_row_3,"a"
	.type	symbol_keyboard_keys_row_3, %object
	.size	symbol_keyboard_keys_row_3, 30
symbol_keyboard_keys_row_3:
	.byte	9
	.byte	0
	.byte	23
	.byte	46
	.byte	15
	.byte	32
	.byte	44
	.byte	29
	.byte	32
	.byte	59
	.byte	41
	.byte	32
	.byte	96
	.byte	53
	.byte	32
	.byte	39
	.byte	65
	.byte	32
	.byte	13
	.byte	77
	.byte	23
	.byte	55
	.byte	102
	.byte	32
	.byte	56
	.byte	111
	.byte	32
	.byte	57
	.byte	120
	.byte	32
	.section	.rodata.symbol_keyboard_keys_row_2,"a"
	.type	symbol_keyboard_keys_row_2, %object
	.size	symbol_keyboard_keys_row_2, 36
symbol_keyboard_keys_row_2:
	.byte	126
	.byte	2
	.byte	20
	.byte	43
	.byte	12
	.byte	20
	.byte	45
	.byte	22
	.byte	20
	.byte	61
	.byte	32
	.byte	20
	.byte	91
	.byte	42
	.byte	20
	.byte	93
	.byte	52
	.byte	20
	.byte	123
	.byte	62
	.byte	20
	.byte	125
	.byte	72
	.byte	20
	.byte	8
	.byte	82
	.byte	11
	.byte	52
	.byte	102
	.byte	20
	.byte	53
	.byte	111
	.byte	20
	.byte	54
	.byte	120
	.byte	20
	.section	.rodata.symbol_keyboard_keys_row_1,"a"
	.type	symbol_keyboard_keys_row_1, %object
	.size	symbol_keyboard_keys_row_1, 39
symbol_keyboard_keys_row_1:
	.byte	33
	.byte	2
	.byte	8
	.byte	64
	.byte	12
	.byte	8
	.byte	35
	.byte	22
	.byte	8
	.byte	36
	.byte	32
	.byte	8
	.byte	37
	.byte	42
	.byte	8
	.byte	94
	.byte	52
	.byte	8
	.byte	38
	.byte	62
	.byte	8
	.byte	40
	.byte	71
	.byte	8
	.byte	41
	.byte	81
	.byte	8
	.byte	48
	.byte	92
	.byte	8
	.byte	49
	.byte	102
	.byte	8
	.byte	50
	.byte	111
	.byte	8
	.byte	51
	.byte	120
	.byte	8
	.section	.rodata.keyboard_keys_row_3,"a"
	.type	keyboard_keys_row_3, %object
	.size	keyboard_keys_row_3, 39
keyboard_keys_row_3:
	.byte	9
	.byte	0
	.byte	23
	.byte	122
	.byte	13
	.byte	32
	.byte	120
	.byte	21
	.byte	32
	.byte	99
	.byte	29
	.byte	32
	.byte	118
	.byte	37
	.byte	32
	.byte	98
	.byte	45
	.byte	32
	.byte	110
	.byte	53
	.byte	32
	.byte	109
	.byte	61
	.byte	32
	.byte	95
	.byte	69
	.byte	32
	.byte	13
	.byte	77
	.byte	23
	.byte	55
	.byte	102
	.byte	32
	.byte	56
	.byte	111
	.byte	32
	.byte	57
	.byte	120
	.byte	32
	.section	.rodata.keyboard_keys_row_2,"a"
	.type	keyboard_keys_row_2, %object
	.size	keyboard_keys_row_2, 39
keyboard_keys_row_2:
	.byte	97
	.byte	1
	.byte	20
	.byte	115
	.byte	10
	.byte	20
	.byte	100
	.byte	19
	.byte	20
	.byte	102
	.byte	28
	.byte	20
	.byte	103
	.byte	37
	.byte	20
	.byte	104
	.byte	46
	.byte	20
	.byte	106
	.byte	55
	.byte	20
	.byte	107
	.byte	64
	.byte	20
	.byte	108
	.byte	73
	.byte	20
	.byte	8
	.byte	82
	.byte	11
	.byte	52
	.byte	102
	.byte	20
	.byte	53
	.byte	111
	.byte	20
	.byte	54
	.byte	120
	.byte	20
	.section	.rodata.keyboard_keys_row_1,"a"
	.type	keyboard_keys_row_1, %object
	.size	keyboard_keys_row_1, 42
keyboard_keys_row_1:
	.byte	113
	.byte	1
	.byte	8
	.byte	119
	.byte	10
	.byte	8
	.byte	101
	.byte	19
	.byte	8
	.byte	114
	.byte	28
	.byte	8
	.byte	116
	.byte	37
	.byte	8
	.byte	121
	.byte	46
	.byte	8
	.byte	117
	.byte	55
	.byte	8
	.byte	105
	.byte	64
	.byte	8
	.byte	111
	.byte	73
	.byte	8
	.byte	112
	.byte	82
	.byte	8
	.byte	48
	.byte	92
	.byte	8
	.byte	49
	.byte	102
	.byte	8
	.byte	50
	.byte	111
	.byte	8
	.byte	51
	.byte	120
	.byte	8
