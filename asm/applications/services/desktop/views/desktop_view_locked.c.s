@ Main firmware build of applications/services/desktop/views/desktop_view_locked.c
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
	.file	"desktop_view_locked.c"
	.text
	.section	.text.locked_view_timer_callback,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	locked_view_timer_callback, %function
locked_view_timer_callback:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	ldrd	r3, r1, [r0, #4]
	movs	r0, #14
	bx	r3	@ indirect register sibling call
	.size	locked_view_timer_callback, .-locked_view_timer_callback
	.section	.text.desktop_view_locked_input,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	desktop_view_locked_input, %function
desktop_view_locked_input:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, r8, lr}
	mov	r4, r1
	mov	r5, r0
	bl	furi_get_tick
	mov	r7, r0
	ldr	r0, [r4]
	bl	view_get_model
	ldrb	r3, [r0, #2]	@ zero_extendqisi2
	cmp	r3, #5
	bne	.L19
	ldrb	r3, [r5, #5]	@ zero_extendqisi2
	cbnz	r3, .L19
	strb	r3, [r0, #2]
	movs	r1, #1
.L3:
	ldrb	r6, [r0, #2]	@ zero_extendqisi2
	ldrb	r8, [r0]	@ zero_extendqisi2
	ldr	r0, [r4]
	bl	view_commit_model
	cmp	r6, #0
	beq	.L20
	cmp	r6, #1
	beq	.L5
	cmp	r6, #4
	beq	.L5
.L15:
	movs	r0, #1
.L27:
	pop	{r4, r5, r6, r7, r8, pc}
.L19:
	movs	r1, #0
	b	.L3
.L5:
	ldr	r3, [r4, #20]
	ldr	r0, [r4]
	subs	r3, r7, r3
	cmp	r3, #600
	ittt	hi
	movhi	r3, #0
	strbhi	r3, [r4, #16]
	strhi	r7, [r4, #20]
	bl	view_get_model
	ldrb	r3, [r0, #2]	@ zero_extendqisi2
	cmp	r3, #1
	ittte	eq
	moveq	r3, #4
	strbeq	r3, [r0, #2]
	moveq	r1, #1
	movne	r1, #0
	ldr	r0, [r4]
	bl	view_commit_model
	ldr	r0, [r4, #12]
	movw	r1, #3000
	bl	furi_timer_start
	ldrb	r3, [r5, #4]	@ zero_extendqisi2
	cmp	r3, #5
	bne	.L8
	ldrb	r3, [r5, #5]	@ zero_extendqisi2
	cmp	r3, #3
	bne	.L9
	ldrd	r3, r1, [r4, #4]
	movs	r0, #45
	blx	r3
	cmp	r8, #0
	beq	.L10
.L16:
	ldrb	r3, [r5, #4]	@ zero_extendqisi2
	cbnz	r3, .L11
	ldrd	r3, r1, [r4, #4]
	movs	r0, #15
.L28:
	blx	r3
	b	.L12
.L10:
	ldrb	r3, [r5, #4]	@ zero_extendqisi2
	cmp	r3, #5
	bne	.L11
.L17:
	ldrb	r3, [r5, #5]	@ zero_extendqisi2
	cmp	r3, #2
	bne	.L12
	ldrb	r3, [r4, #16]	@ zero_extendqisi2
	str	r7, [r4, #20]
	adds	r3, r3, #1
	uxtb	r3, r3
	cmp	r3, #3
	strb	r3, [r4, #16]
	bne	.L12
	ldrd	r3, r1, [r4, #4]
	movs	r0, #13
	b	.L28
.L20:
	mov	r0, r6
	b	.L27
.L8:
	cmp	r8, #0
	bne	.L16
.L11:
	movs	r3, #0
	strb	r3, [r4, #16]
.L12:
	str	r7, [r4, #20]
	b	.L15
.L9:
	cmp	r8, #0
	bne	.L11
	b	.L17
	.size	desktop_view_locked_input, .-desktop_view_locked_input
	.section	.text.desktop_view_locked_set_callback,"ax",%progbits
	.align	1
	.global	desktop_view_locked_set_callback
	.syntax unified
	.thumb
	.thumb_func
	.type	desktop_view_locked_set_callback, %function
desktop_view_locked_set_callback:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	strd	r1, r2, [r0, #4]
	bx	lr
	.size	desktop_view_locked_set_callback, .-desktop_view_locked_set_callback
	.section	.rodata.desktop_view_locked_draw_lockscreen.str1.1,"aMS",%progbits,1
.LC0:
	.ascii	"PM\000"
.LC1:
	.ascii	"AM\000"
.LC2:
	.ascii	"%.2d:%.2d\000"
.LC3:
	.ascii	":%.2d\000"
.LC4:
	.ascii	"%.4d-%.2d-%.2d\000"
.LC5:
	.ascii	"%.2d-%.2d-%.4d\000"
.LC6:
	.ascii	":00\000"
.LC7:
	.ascii	"  Press   \012to unlock!\000"
.LC8:
	.ascii	"Press 3x      \012  to unlock!\000"
	.section	.text.desktop_view_locked_draw_lockscreen,"ax",%progbits
	.align	1
	.global	desktop_view_locked_draw_lockscreen
	.syntax unified
	.thumb
	.thumb_func
	.type	desktop_view_locked_draw_lockscreen, %function
desktop_view_locked_draw_lockscreen:
	@ args = 0, pretend = 0, frame = 56
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, r8, r9, r10, lr}
	sub	sp, sp, #64
	mov	r4, r0
	add	r0, sp, #36
	ldrsb	r6, [r1, #1]
	ldr	r5, .L64
	mov	r8, r1
	bl	furi_hal_rtc_get_datetime
	bl	locale_get_time_format
	mov	r9, r0
	bl	locale_get_date_format
	mov	r7, r0
	cmp	r9, #0
	beq	.L31
	ldr	r3, .L64+4
	ldrb	r10, [sp, #36]	@ zero_extendqisi2
	ldr	r2, .L64+8
	movs	r1, #3
	cmp	r10, #11
	it	ls
	movls	r2, r3
	add	r0, sp, #12
	bl	snprintf
	ldrb	r3, [sp, #36]	@ zero_extendqisi2
	cbnz	r3, .L33
	ldrb	r2, [r5, #76]	@ zero_extendqisi2
	cmp	r2, #0
	it	eq
	moveq	r3, #12
	strb	r3, [sp, #36]
.L33:
	cmp	r10, #12
	ldrb	r3, [sp, #36]	@ zero_extendqisi2
	bls	.L31
	subs	r3, r3, #12
.L35:
	ldrb	r2, [sp, #37]	@ zero_extendqisi2
	str	r2, [sp]
	movs	r1, #9
	ldr	r2, .L64+12
	add	r0, sp, #24
	bl	snprintf
	ldrb	r3, [sp, #38]	@ zero_extendqisi2
	ldr	r2, .L64+16
	movs	r1, #5
	add	r0, sp, #16
	bl	snprintf
	cmp	r7, #2
	ldrh	r3, [sp, #42]
	ldrb	r2, [sp, #39]	@ zero_extendqisi2
	bne	.L36
	str	r2, [sp, #4]
	ldrb	r2, [sp, #40]	@ zero_extendqisi2
	str	r2, [sp]
	ldr	r2, .L64+20
.L61:
	movs	r1, #14
	add	r0, sp, #48
	bl	snprintf
	ldrb	r1, [r5, #52]	@ zero_extendqisi2
	cbnz	r1, .L39
	ldr	r3, .L64+24
	mov	r2, r6
	mov	r0, r4
	bl	canvas_draw_icon
.L39:
	ldrb	r3, [r5, #47]	@ zero_extendqisi2
	cbz	r3, .L41
	movs	r1, #3
	mov	r0, r4
	add	r10, r6, #64
	bl	canvas_set_font
	add	r3, sp, #24
	mov	r2, r10
	movs	r1, #0
	mov	r0, r4
	bl	canvas_draw_str
	add	r1, sp, #24
	mov	r0, r4
	bl	canvas_string_width
	ldrb	r3, [r5, #48]	@ zero_extendqisi2
	adds	r7, r0, #2
	cbz	r3, .L42
	movs	r1, #1
	mov	r0, r4
	bl	canvas_set_font
	mov	r1, r7
	add	r3, sp, #16
	mov	r2, r10
	mov	r0, r4
	bl	canvas_draw_str
	ldr	r1, .L64+28
	mov	r0, r4
	bl	canvas_string_width
	adds	r0, r0, #2
	add	r7, r7, r0
.L42:
	cmp	r9, #1
	bne	.L41
	movs	r1, #2
	mov	r0, r4
	bl	canvas_set_font
	add	r3, sp, #12
	mov	r2, r10
	mov	r1, r7
	mov	r0, r4
	bl	canvas_draw_str
.L41:
	ldrb	r3, [r5, #49]	@ zero_extendqisi2
	cbz	r3, .L44
	movs	r1, #1
	mov	r0, r4
	bl	canvas_set_font
	ldrb	r1, [r5, #47]	@ zero_extendqisi2
	add	r2, r6, #48
	eor	r1, r1, #1
	add	r2, r2, r1, lsl #4
	add	r3, sp, #48
	movs	r1, #0
	mov	r0, r4
	bl	canvas_draw_str
.L44:
	ldrb	r3, [r8, #2]	@ zero_extendqisi2
	cmp	r3, #4
	bne	.L30
	ldrb	r3, [r5, #51]	@ zero_extendqisi2
	cbz	r3, .L30
	movs	r1, #1
	mov	r0, r4
	bl	canvas_set_font
	ldrb	r0, [r8]	@ zero_extendqisi2
	movs	r3, #1
	movs	r1, #3
	strd	r3, r1, [sp]
	add	r2, r6, #14
	cbz	r0, .L46
	ldr	r3, .L64+32
	movs	r1, #12
	mov	r0, r4
	bl	elements_bubble_str
	ldr	r3, .L64+36
	add	r2, r6, #16
	movs	r1, #45
.L63:
	mov	r0, r4
	bl	canvas_draw_icon
.L30:
	add	sp, sp, #64
	@ sp needed
	pop	{r4, r5, r6, r7, r8, r9, r10, pc}
.L31:
	ldrb	r3, [sp, #36]	@ zero_extendqisi2
	b	.L35
.L36:
	ldrb	r1, [sp, #40]	@ zero_extendqisi2
	str	r3, [sp, #4]
	cmp	r7, #1
	itet	eq
	streq	r2, [sp]
	movne	r3, r2
	moveq	r3, r1
	ldr	r2, .L64+40
	it	ne
	strne	r1, [sp]
	b	.L61
.L46:
	ldr	r3, .L64+44
	movs	r1, #2
	mov	r0, r4
	bl	elements_bubble_str
	ldr	r3, .L64+48
	add	r2, r6, #17
	movs	r1, #43
	b	.L63
.L65:
	.align	2
.L64:
	.word	momentum_settings
	.word	.LC1
	.word	.LC0
	.word	.LC2
	.word	.LC3
	.word	.LC4
	.word	I_Lockscreen
	.word	.LC6
	.word	.LC7
	.word	I_Pin_arrow_up_7x9
	.word	.LC5
	.word	.LC8
	.word	I_Pin_back_arrow_10x8
	.size	desktop_view_locked_draw_lockscreen, .-desktop_view_locked_draw_lockscreen
	.section	.text.desktop_view_locked_draw,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	desktop_view_locked_draw, %function
desktop_view_locked_draw:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, lr}
	ldrb	r6, [r1, #2]	@ zero_extendqisi2
	mov	r4, r1
	subs	r6, r6, #1
	movs	r1, #1
	mov	r5, r0
	bl	canvas_set_color
	cmp	r6, #3
	bhi	.L66
	mov	r1, r4
	mov	r0, r5
	pop	{r4, r5, r6, lr}
	b	desktop_view_locked_draw_lockscreen
.L66:
	pop	{r4, r5, r6, pc}
	.size	desktop_view_locked_draw, .-desktop_view_locked_draw
	.section	.text.desktop_view_locked_update,"ax",%progbits
	.align	1
	.global	desktop_view_locked_update
	.syntax unified
	.thumb
	.thumb_func
	.type	desktop_view_locked_update, %function
desktop_view_locked_update:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, lr}
	mov	r4, r0
	ldr	r0, [r0]
	bl	view_get_model
	ldrb	r3, [r0, #2]	@ zero_extendqisi2
	cmp	r3, #2
	mov	r5, r0
	bne	.L69
	ldrsb	r3, [r0, #1]
	cmp	r3, #0
	blt	.L70
	ldrd	r3, r1, [r4, #4]
	movs	r0, #16
	blx	r3
	movs	r1, #1
	strb	r1, [r5, #2]
.L77:
	ldr	r0, [r4]
	pop	{r3, r4, r5, lr}
	b	view_commit_model
.L70:
	adds	r3, r3, #8
.L78:
	sxtb	r3, r3
	mvn	r2, #63
	cmp	r3, r2
	it	lt
	movlt	r3, r2
	and	r3, r3, r3, asr #31
	strb	r3, [r5, #1]
.L79:
	movs	r1, #1
	b	.L77
.L69:
	cmp	r3, #3
	bne	.L71
	ldrsb	r3, [r0, #1]
	cmn	r3, #63
	bge	.L72
	movs	r3, #0
	strb	r3, [r0, #2]
	ldr	r0, [r4, #12]
	movw	r1, #3000
	bl	furi_timer_start
	b	.L79
.L72:
	subs	r3, r3, #8
	b	.L78
.L71:
	cmp	r3, #4
	ldr	r0, [r4]
	bne	.L73
	movs	r1, #1
	strb	r1, [r5, #2]
.L76:
	bl	view_commit_model
	ldr	r0, [r4, #12]
	pop	{r3, r4, r5, lr}
	b	furi_timer_stop
.L73:
	cmp	r3, #5
	itt	eq
	moveq	r3, #0
	strbeq	r3, [r5, #2]
	movs	r1, #1
	b	.L76
	.size	desktop_view_locked_update, .-desktop_view_locked_update
	.section	.text.desktop_view_locked_get_view,"ax",%progbits
	.align	1
	.global	desktop_view_locked_get_view
	.syntax unified
	.thumb
	.thumb_func
	.type	desktop_view_locked_get_view, %function
desktop_view_locked_get_view:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	ldr	r0, [r0]
	bx	lr
	.size	desktop_view_locked_get_view, .-desktop_view_locked_get_view
	.section	.text.desktop_view_locked_alloc,"ax",%progbits
	.align	1
	.global	desktop_view_locked_alloc
	.syntax unified
	.thumb
	.thumb_func
	.type	desktop_view_locked_alloc, %function
desktop_view_locked_alloc:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	movs	r0, #24
	bl	malloc
	mov	r4, r0
	bl	view_alloc
	mov	r2, r4
	str	r0, [r4]
	movs	r1, #1
	ldr	r0, .L82
	bl	furi_timer_alloc
	movs	r2, #3
	str	r0, [r4, #12]
	movs	r1, #2
	ldr	r0, [r4]
	bl	view_allocate_model
	ldr	r0, [r4]
	mov	r1, r4
	bl	view_set_context
	ldr	r0, [r4]
	ldr	r1, .L82+4
	bl	view_set_draw_callback
	ldr	r0, [r4]
	ldr	r1, .L82+8
	bl	view_set_input_callback
	mov	r0, r4
	pop	{r4, pc}
.L83:
	.align	2
.L82:
	.word	locked_view_timer_callback
	.word	desktop_view_locked_draw
	.word	desktop_view_locked_input
	.size	desktop_view_locked_alloc, .-desktop_view_locked_alloc
	.section	.text.desktop_view_locked_free,"ax",%progbits
	.align	1
	.global	desktop_view_locked_free
	.syntax unified
	.thumb
	.thumb_func
	.type	desktop_view_locked_free, %function
desktop_view_locked_free:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	mov	r4, r0
	ldr	r0, [r0, #12]
	bl	furi_timer_free
	ldr	r0, [r4]
	bl	view_free
	mov	r0, r4
	pop	{r4, lr}
	b	free
	.size	desktop_view_locked_free, .-desktop_view_locked_free
	.section	.text.desktop_view_locked_close_cover,"ax",%progbits
	.align	1
	.global	desktop_view_locked_close_cover
	.syntax unified
	.thumb
	.thumb_func
	.type	desktop_view_locked_close_cover, %function
desktop_view_locked_close_cover:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, lr}
	mov	r4, r0
	ldr	r0, [r0]
	bl	view_get_model
	ldr	r3, .L87
	ldrb	r3, [r3, #53]	@ zero_extendqisi2
	mov	r5, r0
	cbz	r3, .L86
	ldrd	r3, r1, [r4, #4]
	movs	r0, #16
	blx	r3
	movs	r3, #0
	strb	r3, [r5, #1]
	ldr	r0, [r4]
	movs	r1, #1
	pop	{r3, r4, r5, lr}
	b	view_commit_model
.L86:
	movs	r3, #2
	strb	r3, [r0, #2]
	movs	r3, #192
	strb	r3, [r0, #1]
	ldr	r0, [r4]
	movs	r1, #1
	bl	view_commit_model
	ldr	r0, [r4, #12]
	movs	r1, #50
	pop	{r3, r4, r5, lr}
	b	furi_timer_start
.L88:
	.align	2
.L87:
	.word	momentum_settings
	.size	desktop_view_locked_close_cover, .-desktop_view_locked_close_cover
	.section	.text.desktop_view_locked_lock,"ax",%progbits
	.align	1
	.global	desktop_view_locked_lock
	.syntax unified
	.thumb
	.thumb_func
	.type	desktop_view_locked_lock, %function
desktop_view_locked_lock:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, lr}
	mov	r4, r0
	ldr	r0, [r0]
	mov	r5, r1
	bl	view_get_model
	movs	r1, #1
	strb	r1, [r0, #2]
	strb	r5, [r0]
	ldr	r0, [r4]
	pop	{r3, r4, r5, lr}
	b	view_commit_model
	.size	desktop_view_locked_lock, .-desktop_view_locked_lock
	.section	.text.desktop_view_locked_unlock,"ax",%progbits
	.align	1
	.global	desktop_view_locked_unlock
	.syntax unified
	.thumb
	.thumb_func
	.type	desktop_view_locked_unlock, %function
desktop_view_locked_unlock:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, lr}
	movs	r5, #0
	strb	r5, [r0, #16]
	mov	r4, r0
	ldr	r0, [r0]
	bl	view_get_model
	ldr	r3, .L92
	ldrb	r3, [r3, #53]	@ zero_extendqisi2
	cbz	r3, .L91
	movs	r3, #192
	strb	r5, [r0, #2]
	strb	r3, [r0, #1]
	strb	r5, [r0]
	movs	r1, #1
	ldr	r0, [r4]
	pop	{r3, r4, r5, lr}
	b	view_commit_model
.L91:
	movs	r2, #3
	strb	r3, [r0, #1]
	strb	r2, [r0, #2]
	strb	r3, [r0]
	movs	r1, #1
	ldr	r0, [r4]
	bl	view_commit_model
	ldr	r0, [r4, #12]
	movs	r1, #50
	pop	{r3, r4, r5, lr}
	b	furi_timer_start
.L93:
	.align	2
.L92:
	.word	momentum_settings
	.size	desktop_view_locked_unlock, .-desktop_view_locked_unlock
	.section	.text.desktop_view_locked_is_locked_hint_visible,"ax",%progbits
	.align	1
	.global	desktop_view_locked_is_locked_hint_visible
	.syntax unified
	.thumb
	.thumb_func
	.type	desktop_view_locked_is_locked_hint_visible, %function
desktop_view_locked_is_locked_hint_visible:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, lr}
	mov	r5, r0
	ldr	r0, [r0]
	bl	view_get_model
	ldrb	r4, [r0, #2]	@ zero_extendqisi2
	ldr	r0, [r5]
	movs	r1, #0
	bl	view_commit_model
	cmp	r4, #4
	beq	.L96
	subs	r3, r4, #1
	rsbs	r0, r3, #0
	adcs	r0, r0, r3
.L95:
	pop	{r3, r4, r5, pc}
.L96:
	movs	r0, #1
	b	.L95
	.size	desktop_view_locked_is_locked_hint_visible, .-desktop_view_locked_is_locked_hint_visible
