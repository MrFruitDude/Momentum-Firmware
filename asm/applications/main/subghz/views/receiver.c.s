@ Main firmware build of applications/main/subghz/views/receiver.c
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
	.file	"receiver.c"
	.text
	.section	.text.subghz_view_receiver_update_offset,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_view_receiver_update_offset, %function
subghz_view_receiver_update_offset:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, lr}
	mov	r4, r0
	ldr	r0, [r0, #8]
	bl	view_get_model
	ldrh	r3, [r0, #28]
	ldrh	r2, [r0, #24]
	cmp	r3, #3
	bls	.L5
	subs	r1, r3, #1
	sxth	r1, r1
	cmp	r2, r1
	blt	.L6
	subs	r2, r2, #3
.L7:
	strh	r2, [r0, #26]	@ movhi
	b	.L3
.L5:
	mov	r1, r3
.L2:
	ldrh	r5, [r0, #26]
	subs	r6, r2, r1
	cmp	r5, r6
	bge	.L4
	subs	r3, r3, r1
	sxth	r3, r3
	adds	r5, r5, #1
	cmp	r3, r5
	it	ge
	movge	r3, r5
	strh	r3, [r0, #26]	@ movhi
.L3:
	ldr	r0, [r4, #8]
	movs	r1, #1
	pop	{r4, r5, r6, lr}
	b	view_commit_model
.L6:
	movs	r1, #2
	b	.L2
.L4:
	ble	.L3
	subs	r2, r2, #1
	subs	r3, r3, r1
	bic	r2, r2, r2, asr #31
	sxth	r3, r3
	cmp	r2, r3
	it	ge
	movge	r2, r3
	b	.L7
	.size	subghz_view_receiver_update_offset, .-subghz_view_receiver_update_offset
	.section	.text.subghz_view_receiver_timer_callback,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_view_receiver_timer_callback, %function
subghz_view_receiver_timer_callback:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	mov	r4, r0
	ldr	r0, [r0, #8]
	bl	view_get_model
	movs	r3, #0
	strb	r3, [r0, #30]
	ldr	r0, [r4, #8]
	movs	r1, #1
	bl	view_commit_model
	ldrb	r3, [r4, #1]	@ zero_extendqisi2
	cmp	r3, #2
	bhi	.L9
	ldrd	r3, r1, [r4, #12]
	movs	r0, #134
	blx	r3
.L9:
	movs	r3, #0
	strb	r3, [r4, #1]
	pop	{r4, pc}
	.size	subghz_view_receiver_timer_callback, .-subghz_view_receiver_timer_callback
	.section	.text.subghz_view_receiver_flip_string_callback,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_view_receiver_flip_string_callback, %function
subghz_view_receiver_flip_string_callback:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	mov	r4, r0
	ldr	r0, [r0, #8]
	bl	view_get_model
	movs	r3, #0
	strb	r3, [r0, #34]
	movs	r1, #1
	ldr	r0, [r4, #8]
	pop	{r4, lr}
	b	view_commit_model
	.size	subghz_view_receiver_flip_string_callback, .-subghz_view_receiver_flip_string_callback
	.section	.text.subghz_view_receiver_show_time_moment,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_view_receiver_show_time_moment, %function
subghz_view_receiver_show_time_moment:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	mov	r4, r0
	ldr	r0, [r0, #8]
	bl	view_get_model
	movs	r1, #1
	strb	r1, [r0, #34]
	ldr	r0, [r4, #8]
	bl	view_commit_model
	ldr	r0, [r4, #20]
	mov	r1, #500
	pop	{r4, lr}
	b	furi_timer_start
	.size	subghz_view_receiver_show_time_moment, .-subghz_view_receiver_show_time_moment
	.section	.text.subghz_view_receiver_enter,"ax",%progbits
	.align	1
	.global	subghz_view_receiver_enter
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_view_receiver_enter, %function
subghz_view_receiver_enter:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	b	subghz_view_receiver_show_time_moment
	.size	subghz_view_receiver_enter, .-subghz_view_receiver_enter
	.section	.text.subghz_view_receiver_input,"ax",%progbits
	.align	1
	.global	subghz_view_receiver_input
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_view_receiver_input, %function
subghz_view_receiver_input:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, lr}
	mov	r5, r0
	ldrb	r0, [r1]	@ zero_extendqisi2
	mov	r4, r1
	cbz	r0, .L14
	ldr	r0, [r1, #8]
	bl	view_get_model
	movs	r3, #2
	strb	r3, [r0, #30]
	ldr	r0, [r4, #8]
	movs	r1, #1
	bl	view_commit_model
	ldrb	r3, [r4, #1]	@ zero_extendqisi2
	cbnz	r3, .L15
	ldr	r0, [r4, #4]
	mov	r1, #1000
	bl	furi_timer_start
.L15:
	ldrh	r2, [r5, #4]
	movw	r3, #517
	cmp	r2, r3
	ittt	eq
	ldrbeq	r3, [r4, #1]	@ zero_extendqisi2
	addeq	r3, r3, #1
	strbeq	r3, [r4, #1]
	ldrb	r3, [r4, #1]	@ zero_extendqisi2
	cmp	r3, #2
	bls	.L17
	ldrd	r3, r1, [r4, #12]
	movs	r0, #135
	blx	r3
	ldr	r0, [r4, #8]
	bl	view_get_model
	movs	r3, #3
	strb	r3, [r0, #30]
	ldr	r0, [r4, #8]
	movs	r1, #1
	bl	view_commit_model
	movs	r3, #0
	ldr	r0, [r4, #4]
	strb	r3, [r4]
	movw	r1, #650
	bl	furi_timer_start
.L17:
	movs	r0, #1
.L30:
	pop	{r3, r4, r5, pc}
.L14:
	ldrh	r3, [r5, #4]
	movw	r2, #517
	cmp	r3, r2
	bne	.L18
	ldrd	r3, r1, [r1, #12]
	movs	r0, #133
.L55:
	blx	r3
.L19:
	mov	r0, r4
	bl	subghz_view_receiver_update_offset
	b	.L17
.L18:
	ldrb	r2, [r5, #4]	@ zero_extendqisi2
	cbnz	r2, .L20
	ldrb	r2, [r5, #5]	@ zero_extendqisi2
	cmp	r2, #2
	beq	.L21
	cmp	r2, #4
	bne	.L22
.L21:
	ldr	r0, [r4, #8]
	bl	view_get_model
	ldrh	r3, [r0, #24]
	cbz	r3, .L59
	subs	r3, r3, #1
.L60:
	strh	r3, [r0, #24]	@ movhi
.L59:
	mov	r0, r4
	bl	subghz_view_receiver_show_time_moment
.L27:
	movs	r1, #1
.L56:
	ldr	r0, [r4, #8]
	bl	view_commit_model
	b	.L19
.L20:
	cmp	r2, #1
	bne	.L24
	ldrb	r2, [r5, #5]	@ zero_extendqisi2
	cmp	r2, #2
	beq	.L25
	cmp	r2, #4
	bne	.L22
.L25:
	ldr	r0, [r4, #8]
	bl	view_get_model
	ldrh	r2, [r0, #28]
	cmp	r2, #0
	beq	.L27
	ldrh	r3, [r0, #24]
	subs	r2, r2, #1
	cmp	r3, r2
	beq	.L27
	adds	r3, r3, #1
	b	.L60
.L22:
	movw	r2, #515
	cmp	r3, r2
	beq	.L28
	movw	r2, #770
	cmp	r3, r2
	bne	.L30
.L29:
	ldr	r0, [r4, #8]
	bl	view_get_model
	ldrh	r3, [r0, #28]
	cbz	r3, .L34
	ldrd	r3, r1, [r4, #12]
	movs	r0, #136
.L58:
	blx	r3
.L34:
	movs	r1, #0
	b	.L56
.L24:
	movw	r1, #515
	cmp	r3, r1
	bne	.L31
.L28:
	ldrd	r3, r1, [r4, #12]
	movs	r0, #132
	b	.L55
.L31:
	movw	r1, #770
	cmp	r3, r1
	beq	.L29
	cmp	r2, #4
	bne	.L30
	ldrb	r3, [r5, #5]	@ zero_extendqisi2
	subs	r3, r3, #1
	uxtb	r3, r3
	cmp	r3, #2
	bhi	.L30
	ldr	r2, .L61
	ldr	r0, [r4, #8]
	ldrb	r5, [r2, r3]	@ zero_extendqisi2
	bl	view_get_model
	ldrh	r3, [r0, #28]
	cmp	r3, #0
	beq	.L34
	ldrd	r3, r1, [r4, #12]
	mov	r0, r5
	b	.L58
.L62:
	.align	2
.L61:
	.word	CSWTCH.24
	.size	subghz_view_receiver_input, .-subghz_view_receiver_input
	.section	.rodata.subghz_view_receiver_draw.str1.1,"aMS",%progbits,1
.LC0:
	.ascii	"Config\000"
.LC1:
	.ascii	"x%u: %s\000"
.LC2:
	.ascii	"Repeater...\000"
.LC3:
	.ascii	"Hopper scan...\000"
.LC4:
	.ascii	"Fixed scan...\000"
.LC5:
	.ascii	"Decoding...\000"
.LC6:
	.ascii	"Locked\000"
.LC7:
	.ascii	"MHz\000"
.LC8:
	.ascii	"To unlock\012press:\000"
.LC9:
	.ascii	"Unlocked\000"
	.section	.text.subghz_view_receiver_draw,"ax",%progbits
	.align	1
	.global	subghz_view_receiver_draw
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_view_receiver_draw, %function
subghz_view_receiver_draw:
	@ args = 0, pretend = 0, frame = 24
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, r8, r9, r10, fp, lr}
	mov	r4, r0
	sub	sp, sp, #36
	mov	r5, r1
	bl	canvas_clear
	movs	r1, #1
	mov	r0, r4
	bl	canvas_set_color
	movs	r1, #1
	mov	r0, r4
	bl	canvas_set_font
	ldrb	r3, [r5, #31]	@ zero_extendqisi2
	cmp	r3, #0
	bne	.L64
	ldr	r1, .L130
	mov	r0, r4
	bl	elements_button_left
.L65:
	ldrh	r3, [r5, #28]
	str	r3, [sp, #12]
	bl	furi_string_alloc
	ldrb	r7, [r5, #35]	@ zero_extendqisi2
	mov	r6, r0
	cbnz	r7, .L67
	ldr	r3, [sp, #12]
	cmp	r3, #4
	ite	hi
	movhi	r3, #122
	movls	r3, #127
	str	r3, [sp, #24]
	ite	hi
	movhi	r3, #121
	movls	r3, #126
	str	r3, [sp, #16]
	ite	hi
	movhi	r3, #104
	movls	r3, #111
	str	r3, [sp, #20]
	mov	r9, #2
	mov	fp, #12
.L68:
	ldrh	r3, [r5, #28]
	cmp	r3, #4
	mov	r2, r3
	it	cs
	movcs	r2, #4
	cmp	r7, r2
	bcc	.L74
.L69:
	ldr	r2, [sp, #12]
	cmp	r2, #4
	bls	.L67
	str	r3, [sp, #4]
	ldrh	r3, [r5, #24]
	str	r3, [sp]
	movs	r2, #0
	movs	r3, #49
	movs	r1, #128
	mov	r0, r4
	bl	elements_scrollbar_pos
.L67:
	mov	r0, r6
	bl	furi_string_free
	movs	r1, #1
	mov	r0, r4
	bl	canvas_set_color
	ldrh	r6, [r5, #28]
	cbnz	r6, .L77
	ldrb	r2, [r5, #33]	@ zero_extendqisi2
	ldr	r1, .L130+4
	ldr	r3, .L130+8
	ldrb	r7, [r5, #31]	@ zero_extendqisi2
	cmp	r2, #1
	it	ne
	movne	r3, r1
	cmp	r7, #0
	bne	.L78
	mov	r2, r7
	mov	r1, r7
	mov	r0, r4
	bl	canvas_draw_icon
	mov	r1, r7
	mov	r0, r4
	bl	canvas_set_font
	ldrb	r3, [r5, #19]	@ zero_extendqisi2
	cmp	r3, #0
	beq	.L80
	ldr	r3, .L130+12
.L124:
	movs	r2, #46
	movs	r1, #59
	mov	r0, r4
	bl	canvas_draw_str
	movs	r1, #1
	mov	r0, r4
	bl	canvas_set_font
	ldrb	r3, [r5, #17]	@ zero_extendqisi2
	cbz	r3, .L77
	ldr	r3, .L130+16
	movs	r2, #17
	movs	r1, #118
	mov	r0, r4
	bl	canvas_draw_icon
.L77:
	ldrb	r3, [r5, #31]	@ zero_extendqisi2
	cmp	r3, #0
	beq	.L104
.L92:
	ldrb	r3, [r5, #30]	@ zero_extendqisi2
	cmp	r3, #2
	beq	.L86
	cmp	r3, #3
	beq	.L87
	cmp	r3, #1
	bne	.L123
	ldr	r3, .L130+20
	movs	r2, #55
	movs	r1, #64
	mov	r0, r4
	bl	canvas_draw_icon
	ldr	r3, .L130+24
.L128:
	movs	r2, #62
	movs	r1, #74
	mov	r0, r4
	add	sp, sp, #36
	@ sp needed
	pop	{r4, r5, r6, r7, r8, r9, r10, fp, lr}
	b	canvas_draw_str
.L64:
	movs	r2, #52
	str	r2, [sp]
	movs	r3, #125
	movs	r1, #2
	mov	r0, r4
	bl	canvas_draw_line
	ldr	r0, [r5, #12]
	bl	furi_string_get_cstr
	movs	r2, #62
	mov	r3, r0
	movs	r1, #3
	mov	r0, r4
	bl	canvas_draw_str
	b	.L65
.L74:
	ldrh	r8, [r5, #26]
	ldr	r2, [r5, #20]
	add	r8, r8, r7
	uxth	r8, r8
	cmp	r8, r3
	it	ge
	movge	r8, r3
	ldr	r0, [r2, #8]
	mul	r1, fp, r8
	adds	r10, r0, r1
	beq	.L69
	ldrb	r2, [r10, #8]	@ zero_extendqisi2
	cmp	r2, #0
	beq	.L69
	ldrh	r2, [r10, #10]
	ldr	r1, [r0, r1]
	str	r2, [sp, #28]
	cmp	r2, #0
	beq	.L70
	mov	r0, r1
	bl	furi_string_get_cstr
	ldr	r2, [sp, #28]
	ldr	r1, .L130+28
	mov	r3, r0
	adds	r2, r2, #1
	mov	r0, r6
	bl	furi_string_printf
.L71:
	ldrh	r3, [r5, #24]
	cmp	r3, r8
	mov	r1, #1
	mov	r0, r4
	bne	.L72
	mul	r8, fp, r7
	bl	canvas_set_color
	ldr	r3, [sp, #24]
	str	fp, [sp]
	mov	r2, r8
	movs	r1, #0
	mov	r0, r4
	bl	canvas_draw_box
	movs	r1, #0
	mov	r0, r4
	bl	canvas_set_color
	mov	r2, r8
	movs	r1, #0
	mov	r0, r4
	bl	canvas_draw_dot
	mov	r2, r8
	movs	r1, #1
	mov	r0, r4
	bl	canvas_draw_dot
	add	r2, r9, #-1
	movs	r1, #0
	mov	r0, r4
	bl	canvas_draw_dot
	add	r3, r9, #9
	mov	r2, r3
	movs	r1, #0
	mov	r0, r4
	str	r3, [sp, #28]
	bl	canvas_draw_dot
	ldr	r1, [sp, #16]
	mov	r2, r8
	mov	r0, r4
	bl	canvas_draw_dot
	ldr	r3, [sp, #28]
	ldr	r1, [sp, #16]
	mov	r2, r3
	mov	r0, r4
	bl	canvas_draw_dot
	ldrb	r3, [r5, #34]	@ zero_extendqisi2
	cbz	r3, .L73
	ldr	r1, [r10, #4]
	mov	r0, r6
	bl	furi_string_set
.L73:
	ldr	r2, [sp, #20]
	mov	r1, r6
	mov	r0, r4
	bl	elements_string_fit_width
	ldrb	r3, [r10, #8]	@ zero_extendqisi2
	ldr	r2, .L130+32
	movs	r1, #4
	ldr	r3, [r2, r3, lsl #2]
	mov	r0, r4
	mov	r2, r9
	bl	canvas_draw_icon
	mov	r0, r6
	bl	furi_string_get_cstr
	add	r2, r9, #7
	mov	r3, r0
	movs	r1, #15
	mov	r0, r4
	bl	canvas_draw_str
	mov	r0, r6
	bl	furi_string_reset
	adds	r7, r7, #1
	add	r9, r9, #12
	b	.L68
.L70:
	mov	r0, r6
	bl	furi_string_set
	b	.L71
.L72:
	bl	canvas_set_color
	b	.L73
.L80:
	ldrb	r3, [r5, #16]	@ zero_extendqisi2
	cbz	r3, .L82
	ldr	r3, .L130+36
	b	.L124
.L82:
	ldr	r3, .L130+40
	b	.L124
.L78:
	mov	r2, r6
	mov	r1, r6
	mov	r0, r4
	bl	canvas_draw_icon
	mov	r1, r6
	mov	r0, r4
	bl	canvas_set_font
	mov	r0, r4
	ldr	r3, .L130+44
	movs	r2, #46
	movs	r1, #63
	bl	canvas_draw_str
	movs	r1, #1
	mov	r0, r4
	bl	canvas_set_font
	b	.L77
.L91:
	udiv	r3, r6, r8
	add	r3, r3, r3, lsl #2
	subs	r3, r6, r3
	uxtb	r3, r3
	cbz	r3, .L90
	add	r7, r6, #46
	movs	r2, #50
	mov	r1, r7
	mov	r0, r4
	bl	canvas_draw_dot
	movs	r2, #51
	add	r1, r6, #47
	mov	r0, r4
	bl	canvas_draw_dot
	movs	r2, #52
	mov	r1, r7
	mov	r0, r4
	bl	canvas_draw_dot
.L90:
	adds	r6, r6, #1
	uxtb	r6, r6
.L85:
	ldrb	r3, [r5, #32]	@ zero_extendqisi2
	cmp	r3, r6
	bhi	.L91
	b	.L92
.L104:
	movs	r6, #1
	mov	r8, #5
	b	.L85
.L131:
	.align	2
.L130:
	.word	.LC0
	.word	I_Fishing_123x52
	.word	I_Scanning_123x52
	.word	.LC2
	.word	I_Cos_9x7
	.word	I_Lock_7x8
	.word	.LC6
	.word	.LC1
	.word	ReceiverItemIcons
	.word	.LC3
	.word	.LC4
	.word	.LC5
.L86:
	ldr	r0, [r5]
	bl	furi_string_get_cstr
	movs	r2, #62
	mov	r3, r0
	movs	r1, #44
	mov	r0, r4
	bl	canvas_draw_str
	ldr	r3, [r5, #28]
	bics	r3, r3, #16711680
	bne	.L93
	ldr	r0, [r5]
	bl	furi_string_get_cstr
	mov	r1, r0
	mov	r0, r4
	bl	canvas_string_width
	ldr	r3, .L132
	movs	r2, #62
	add	r1, r0, #45
	mov	r0, r4
	bl	canvas_draw_str
	ldr	r0, [r5, #4]
	bl	furi_string_get_cstr
	mov	r1, r0
	mov	r7, r0
	mov	r0, r4
	bl	canvas_string_width
	mov	r6, r0
	mov	r0, r4
	bl	canvas_width
	uxtb	r6, r6
	subs	r1, r0, #3
	mov	r3, r7
	movs	r2, #7
	subs	r1, r1, r6
.L125:
	mov	r0, r4
	bl	canvas_draw_str
	ldr	r0, [r5, #8]
	bl	furi_string_empty
	cbnz	r0, .L95
	ldr	r0, [r5, #8]
	bl	furi_string_get_cstr
	movs	r3, #3
	str	r0, [sp, #4]
	str	r3, [sp]
	movs	r2, #62
	movs	r3, #1
	movs	r1, #114
	mov	r0, r4
	bl	canvas_draw_str_aligned
	ldrb	r3, [r5, #18]	@ zero_extendqisi2
	cmp	r3, #0
	beq	.L96
	ldr	r3, .L132+4
	movs	r2, #54
	movs	r1, #118
.L126:
	mov	r0, r4
	bl	canvas_draw_icon
.L95:
	mov	r0, r4
	movs	r1, #1
	bl	canvas_set_font
	movs	r3, #48
	str	r3, [sp]
	mov	r0, r4
	movs	r3, #99
	movs	r2, #8
	movs	r1, #14
	bl	elements_bold_rounded_frame
	mov	r0, r4
	ldr	r3, .L132+8
	movs	r2, #26
	movs	r1, #65
	bl	elements_multiline_text
	mov	r0, r4
	ldr	r3, .L132+12
	movs	r2, #42
	movs	r1, #65
	bl	canvas_draw_icon
	mov	r0, r4
	ldr	r3, .L132+12
	movs	r2, #42
	movs	r1, #80
	bl	canvas_draw_icon
	mov	r0, r4
	ldr	r3, .L132+12
	movs	r2, #42
	movs	r1, #95
	bl	canvas_draw_icon
	mov	r0, r4
	ldr	r3, .L132+16
	movs	r2, #13
	movs	r1, #16
	bl	canvas_draw_icon
	movs	r2, #61
	movs	r1, #17
	mov	r0, r4
	add	sp, sp, #36
	@ sp needed
	pop	{r4, r5, r6, r7, r8, r9, r10, fp, lr}
	b	canvas_draw_dot
.L93:
	ldr	r0, [r5, #4]
	bl	furi_string_get_cstr
	movs	r2, #62
	mov	r3, r0
	movs	r1, #79
	b	.L125
.L96:
	ldr	r3, .L132+20
	movs	r2, #53
	movs	r1, #116
	b	.L126
.L87:
	ldr	r3, .L132+24
	movs	r2, #55
	movs	r1, #64
	mov	r0, r4
	bl	canvas_draw_icon
	ldr	r3, .L132+28
	b	.L128
.L123:
	ldr	r0, [r5]
	bl	furi_string_get_cstr
	movs	r2, #62
	mov	r3, r0
	mov	r6, r0
	movs	r1, #44
	mov	r0, r4
	bl	canvas_draw_str
	ldr	r3, [r5, #28]
	bics	r3, r3, #16711680
	bne	.L97
	ldrb	r3, [r6]	@ zero_extendqisi2
	cbz	r3, .L98
	mov	r1, r6
	mov	r0, r4
	bl	canvas_string_width
	ldr	r3, .L132
	add	r1, r0, #45
	movs	r2, #62
	mov	r0, r4
	bl	canvas_draw_str
.L98:
	ldr	r0, [r5, #4]
	bl	furi_string_get_cstr
	mov	r1, r0
	mov	r7, r0
	mov	r0, r4
	bl	canvas_string_width
	mov	r6, r0
	mov	r0, r4
	bl	canvas_width
	uxtb	r6, r6
	subs	r1, r0, #3
	mov	r3, r7
	movs	r2, #7
	subs	r1, r1, r6
.L127:
	mov	r0, r4
	bl	canvas_draw_str
	ldr	r0, [r5, #8]
	bl	furi_string_empty
	cbnz	r0, .L63
	ldr	r0, [r5, #8]
	bl	furi_string_get_cstr
	movs	r3, #3
	str	r0, [sp, #4]
	str	r3, [sp]
	movs	r2, #62
	movs	r3, #1
	movs	r1, #114
	mov	r0, r4
	bl	canvas_draw_str_aligned
	ldrb	r3, [r5, #18]	@ zero_extendqisi2
	cbz	r3, .L101
	ldr	r3, .L132+4
	movs	r2, #54
	movs	r1, #118
.L129:
	mov	r0, r4
	add	sp, sp, #36
	@ sp needed
	pop	{r4, r5, r6, r7, r8, r9, r10, fp, lr}
	b	canvas_draw_icon
.L97:
	ldr	r0, [r5, #4]
	bl	furi_string_get_cstr
	movs	r2, #62
	mov	r3, r0
	movs	r1, #79
	b	.L127
.L101:
	ldr	r3, .L132+20
	movs	r2, #53
	movs	r1, #116
	b	.L129
.L63:
	add	sp, sp, #36
	@ sp needed
	pop	{r4, r5, r6, r7, r8, r9, r10, fp, pc}
.L133:
	.align	2
.L132:
	.word	.LC7
	.word	I_Sats_6x9
	.word	.LC8
	.word	I_Pin_back_arrow_10x8
	.word	I_WarningDolphin_45x42
	.word	I_sub1_10px
	.word	I_Unlock_7x8
	.word	.LC9
	.size	subghz_view_receiver_draw, .-subghz_view_receiver_draw
	.section	.text.subghz_view_receiver_exit,"ax",%progbits
	.align	1
	.global	subghz_view_receiver_exit
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_view_receiver_exit, %function
subghz_view_receiver_exit:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, r8, r9, r10, lr}
	mov	r5, r0
	ldr	r0, [r0, #8]
	bl	view_get_model
	mov	r4, r0
	ldr	r0, [r0]
	bl	furi_string_reset
	ldr	r0, [r4, #4]
	bl	furi_string_reset
	ldr	r0, [r4, #8]
	bl	furi_string_reset
	movs	r6, #0
	ldr	r9, [r4, #20]
	mov	r10, #12
	mov	r8, r6
.L136:
	ldr	r3, [r9]
	cmp	r3, r6
	bls	.L135
	ldr	r2, [r9, #8]
	mul	r3, r10, r6
	adds	r7, r2, r3
	ldr	r0, [r2, r3]
	bl	furi_string_free
	ldr	r0, [r7, #4]
	bl	furi_string_free
	adds	r6, r6, #1
	strb	r8, [r7, #8]
	strh	r8, [r7, #10]	@ movhi
	b	.L136
.L135:
	ldr	r3, [r4, #20]
	movs	r1, #0
	str	r1, [r3]
	strb	r1, [r4, #19]
	ldr	r0, [r5, #8]
	str	r1, [r4, #24]
	strh	r1, [r4, #28]	@ movhi
	strb	r1, [r4, #35]
	strh	r1, [r4, #16]	@ movhi
	bl	view_commit_model
	ldr	r0, [r5, #4]
	bl	furi_timer_stop
	ldr	r0, [r5, #20]
	pop	{r4, r5, r6, r7, r8, r9, r10, lr}
	b	furi_timer_stop
	.size	subghz_view_receiver_exit, .-subghz_view_receiver_exit
	.section	.text.subghz_view_receiver_set_mode,"ax",%progbits
	.align	1
	.global	subghz_view_receiver_set_mode
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_view_receiver_set_mode, %function
subghz_view_receiver_set_mode:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, lr}
	mov	r4, r0
	ldr	r0, [r0, #8]
	mov	r5, r1
	bl	view_get_model
	strb	r5, [r0, #31]
	ldr	r0, [r4, #8]
	movs	r1, #1
	pop	{r3, r4, r5, lr}
	b	view_commit_model
	.size	subghz_view_receiver_set_mode, .-subghz_view_receiver_set_mode
	.section	.text.subghz_receiver_rssi,"ax",%progbits
	.align	1
	.global	subghz_receiver_rssi
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_receiver_rssi, %function
subghz_receiver_rssi:
	@ args = 0, pretend = 0, frame = 8
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	vpush.64	{d8}
	mov	r4, r0
	sub	sp, sp, #8
	ldr	r0, [r0, #8]
	vmov.f32	s16, s0
	bl	view_get_model
	vldr.32	s15, .L141
	vcmpe.f32	s16, s15
	vmrs	APSR_nzcv, FPSCR
	ittet	pl
	vldrpl.32	s15, .L141+4
	vaddpl.f32	s16, s16, s15
	movmi	r3, #0
	vcvtpl.u32.f32	s15, s16
	mov	r1, #1
	itt	pl
	vstrpl.32	s15, [sp, #4]	@ int
	ldrbpl	r3, [sp, #4]	@ zero_extendqisi2
	strb	r3, [r0, #32]
	ldr	r0, [r4, #8]
	add	sp, sp, #8
	@ sp needed
	vldm	sp!, {d8}
	pop	{r4, lr}
	b	view_commit_model
.L142:
	.align	2
.L141:
	.word	-1028390912
	.word	1119092736
	.size	subghz_receiver_rssi, .-subghz_receiver_rssi
	.section	.text.subghz_view_receiver_set_lock,"ax",%progbits
	.align	1
	.global	subghz_view_receiver_set_lock
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_view_receiver_set_lock, %function
subghz_view_receiver_set_lock:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, lr}
	movs	r3, #0
	mov	r4, r0
	strb	r3, [r0, #1]
	mov	r5, r1
	ldr	r0, [r0, #8]
	cbz	r1, .L144
	movs	r5, #1
	strb	r5, [r4]
	bl	view_get_model
	strb	r5, [r0, #30]
	ldr	r0, [r4, #8]
	mov	r1, r5
	bl	view_commit_model
	ldr	r0, [r4, #4]
	mov	r1, #1000
	pop	{r3, r4, r5, lr}
	b	furi_timer_start
.L144:
	bl	view_get_model
	strb	r5, [r0, #30]
	ldr	r0, [r4, #8]
	movs	r1, #1
	pop	{r3, r4, r5, lr}
	b	view_commit_model
	.size	subghz_view_receiver_set_lock, .-subghz_view_receiver_set_lock
	.section	.text.subghz_view_receiver_add_item_to_menu,"ax",%progbits
	.align	1
	.global	subghz_view_receiver_add_item_to_menu
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_view_receiver_add_item_to_menu, %function
subghz_view_receiver_add_item_to_menu:
	@ args = 4, pretend = 0, frame = 8
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r2, r4, r5, r6, r7, r8, r9, r10, fp, lr}
	mov	r6, r0
	ldr	r0, [r0, #8]
	ldrh	fp, [sp, #48]
	str	r1, [sp]
	mov	r10, r2
	mov	r8, r3
	bl	view_get_model
	ldr	r5, [r0, #20]
	ldrd	r3, r2, [r5]
	cmp	r3, r2
	mov	r4, r0
	bcc	.L147
	cmp	r2, #8
	mov	r3, r2
	it	cc
	movcc	r3, #8
	cmp	r2, r3, lsl #1
	lsl	r7, r3, #1
	bcc	.L148
.L150:
	bl	abort
.L148:
	ldr	r2, .L157
	cmp	r7, r2
	bhi	.L150
	movs	r1, #24
	ldr	r0, [r5, #8]
	muls	r1, r3, r1
	bl	realloc
	cmp	r0, #0
	beq	.L150
	strd	r7, r0, [r5, #4]
.L147:
	ldr	r3, [r5]
	ldr	r1, [r5, #8]
	str	r1, [sp, #4]
	movs	r7, #12
	muls	r7, r3, r7
	adds	r3, r3, #1
	str	r3, [r5]
	mov	r0, r10
	add	r9, r1, r7
	bl	furi_string_alloc_set_str
	str	r0, [r9, #4]
	ldr	r0, [sp]
	bl	furi_string_alloc_set_str
	ldr	r1, [sp, #4]
	str	r0, [r1, r7]
	strb	r8, [r9, #8]
	ldrh	r3, [r4, #28]
	ldrh	r1, [r4, #24]
	strh	fp, [r9, #10]	@ movhi
	subs	r2, r3, #1
	cmp	r1, r2
	add	r2, r3, #1
	strh	r2, [r4, #28]	@ movhi
	bne	.L153
	strh	r3, [r4, #24]	@ movhi
	mov	r0, r6
	bl	subghz_view_receiver_show_time_moment
.L153:
	ldr	r0, [r6, #8]
	movs	r1, #1
	bl	view_commit_model
	mov	r0, r6
	add	sp, sp, #12
	@ sp needed
	pop	{r4, r5, r6, r7, r8, r9, r10, fp, lr}
	b	subghz_view_receiver_update_offset
.L158:
	.align	2
.L157:
	.word	357913941
	.size	subghz_view_receiver_add_item_to_menu, .-subghz_view_receiver_add_item_to_menu
	.section	.text.subghz_view_receiver_add_data_statusbar,"ax",%progbits
	.align	1
	.global	subghz_view_receiver_add_data_statusbar
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_view_receiver_add_data_statusbar, %function
subghz_view_receiver_add_data_statusbar:
	@ args = 16, pretend = 0, frame = 8
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r2, r4, r5, r6, r7, r8, r9, r10, fp, lr}
	mov	r5, r0
	ldr	r0, [r0, #8]
	str	r3, [sp, #4]
	mov	r7, r2
	ldrb	r6, [sp, #48]	@ zero_extendqisi2
	ldrb	fp, [sp, #52]	@ zero_extendqisi2
	ldrb	r10, [sp, #56]	@ zero_extendqisi2
	ldrb	r9, [sp, #60]	@ zero_extendqisi2
	mov	r8, r1
	bl	view_get_model
	mov	r4, r0
	mov	r1, r8
	ldr	r0, [r0]
	bl	furi_string_set_str
	ldr	r0, [r4, #4]
	mov	r1, r7
	bl	furi_string_set_str
	ldr	r1, [sp, #4]
	ldr	r0, [r4, #8]
	bl	furi_string_set_str
	strb	r9, [r4, #19]
	ldr	r0, [r5, #8]
	strb	r6, [r4, #16]
	movs	r1, #1
	strb	fp, [r4, #17]
	strb	r10, [r4, #18]
	add	sp, sp, #12
	@ sp needed
	pop	{r4, r5, r6, r7, r8, r9, r10, fp, lr}
	b	view_commit_model
	.size	subghz_view_receiver_add_data_statusbar, .-subghz_view_receiver_add_data_statusbar
	.section	.text.subghz_view_receiver_add_data_progress,"ax",%progbits
	.align	1
	.global	subghz_view_receiver_add_data_progress
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_view_receiver_add_data_progress, %function
subghz_view_receiver_add_data_progress:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, lr}
	mov	r4, r0
	ldr	r0, [r0, #8]
	mov	r5, r1
	bl	view_get_model
	mov	r1, r5
	ldr	r0, [r0, #12]
	bl	furi_string_set_str
	ldr	r0, [r4, #8]
	movs	r1, #1
	pop	{r3, r4, r5, lr}
	b	view_commit_model
	.size	subghz_view_receiver_add_data_progress, .-subghz_view_receiver_add_data_progress
	.section	.text.subghz_view_receiver_set_radio_device_type,"ax",%progbits
	.align	1
	.global	subghz_view_receiver_set_radio_device_type
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_view_receiver_set_radio_device_type, %function
subghz_view_receiver_set_radio_device_type:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, lr}
	mov	r4, r0
	ldr	r0, [r0, #8]
	mov	r5, r1
	bl	view_get_model
	strb	r5, [r0, #33]
	ldr	r0, [r4, #8]
	movs	r1, #1
	pop	{r3, r4, r5, lr}
	b	view_commit_model
	.size	subghz_view_receiver_set_radio_device_type, .-subghz_view_receiver_set_radio_device_type
	.section	.text.subghz_view_receiver_alloc,"ax",%progbits
	.align	1
	.global	subghz_view_receiver_alloc
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_view_receiver_alloc, %function
subghz_view_receiver_alloc:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, lr}
	movs	r0, #24
	bl	malloc
	mov	r4, r0
	bl	view_alloc
	movs	r6, #0
	movs	r2, #36
	str	r0, [r4, #8]
	strh	r6, [r4]	@ movhi
	movs	r1, #2
	bl	view_allocate_model
	ldr	r0, [r4, #8]
	mov	r1, r4
	bl	view_set_context
	ldr	r0, [r4, #8]
	ldr	r1, .L163
	bl	view_set_draw_callback
	ldr	r0, [r4, #8]
	ldr	r1, .L163+4
	bl	view_set_input_callback
	ldr	r0, [r4, #8]
	ldr	r1, .L163+8
	bl	view_set_enter_callback
	ldr	r0, [r4, #8]
	ldr	r1, .L163+12
	bl	view_set_exit_callback
	mov	r2, r4
	mov	r1, r6
	ldr	r0, .L163+16
	bl	furi_timer_alloc
	str	r0, [r4, #20]
	ldr	r0, [r4, #8]
	bl	view_get_model
	mov	r5, r0
	bl	furi_string_alloc
	str	r0, [r5]
	bl	furi_string_alloc
	str	r0, [r5, #4]
	bl	furi_string_alloc
	str	r0, [r5, #8]
	bl	furi_string_alloc
	strb	r6, [r5, #30]
	str	r0, [r5, #12]
	strb	r6, [r5, #35]
	movs	r0, #12
	bl	malloc
	strh	r6, [r5, #16]	@ movhi
	str	r0, [r5, #20]
	movs	r1, #1
	strd	r6, r6, [r0]
	str	r6, [r0, #8]
	ldr	r0, [r4, #8]
	bl	view_commit_model
	mov	r2, r4
	mov	r1, r6
	ldr	r0, .L163+20
	bl	furi_timer_alloc
	str	r0, [r4, #4]
	mov	r0, r4
	pop	{r4, r5, r6, pc}
.L164:
	.align	2
.L163:
	.word	subghz_view_receiver_draw
	.word	subghz_view_receiver_input
	.word	subghz_view_receiver_enter
	.word	subghz_view_receiver_exit
	.word	subghz_view_receiver_flip_string_callback
	.word	subghz_view_receiver_timer_callback
	.size	subghz_view_receiver_alloc, .-subghz_view_receiver_alloc
	.section	.text.subghz_view_receiver_free,"ax",%progbits
	.align	1
	.global	subghz_view_receiver_free
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_view_receiver_free, %function
subghz_view_receiver_free:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, r8, r9, r10, lr}
	mov	r5, r0
	ldr	r0, [r0, #20]
	bl	furi_timer_free
	ldr	r0, [r5, #8]
	bl	view_get_model
	mov	r4, r0
	ldr	r0, [r0]
	bl	furi_string_free
	ldr	r0, [r4, #4]
	bl	furi_string_free
	ldr	r0, [r4, #8]
	bl	furi_string_free
	ldr	r0, [r4, #12]
	bl	furi_string_free
	movs	r6, #0
	ldr	r9, [r4, #20]
	mov	r10, #12
	mov	r8, r6
.L167:
	ldr	r3, [r9]
	cmp	r3, r6
	bls	.L166
	ldr	r2, [r9, #8]
	mul	r3, r10, r6
	adds	r7, r2, r3
	ldr	r0, [r2, r3]
	bl	furi_string_free
	ldr	r0, [r7, #4]
	bl	furi_string_free
	adds	r6, r6, #1
	strb	r8, [r7, #8]
	strh	r8, [r7, #10]	@ movhi
	b	.L167
.L166:
	ldr	r6, [r4, #20]
	movs	r7, #0
	ldr	r0, [r6, #8]
	str	r7, [r6]
	bl	free
	movs	r3, #1
	strd	r3, r7, [r6, #4]
	ldr	r0, [r4, #20]
	bl	free
	mov	r1, r7
	ldr	r0, [r5, #8]
	bl	view_commit_model
	ldr	r0, [r5, #4]
	bl	furi_timer_free
	ldr	r0, [r5, #8]
	bl	view_free
	mov	r0, r5
	pop	{r4, r5, r6, r7, r8, r9, r10, lr}
	b	free
	.size	subghz_view_receiver_free, .-subghz_view_receiver_free
	.section	.text.subghz_view_receiver_get_idx_menu,"ax",%progbits
	.align	1
	.global	subghz_view_receiver_get_idx_menu
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_view_receiver_get_idx_menu, %function
subghz_view_receiver_get_idx_menu:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, lr}
	mov	r4, r0
	ldr	r0, [r0, #8]
	bl	view_get_model
	ldrh	r5, [r0, #24]
	ldr	r0, [r4, #8]
	movs	r1, #0
	bl	view_commit_model
	mov	r0, r5
	pop	{r3, r4, r5, pc}
	.size	subghz_view_receiver_get_idx_menu, .-subghz_view_receiver_get_idx_menu
	.section	.text.subghz_view_receiver_delete_item,"ax",%progbits
	.align	1
	.global	subghz_view_receiver_delete_item
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_view_receiver_delete_item, %function
subghz_view_receiver_delete_item:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, r8, r9, r10, lr}
	mov	r7, r0
	ldr	r0, [r0, #8]
	mov	r5, r1
	bl	view_get_model
	ldr	r3, [r0, #20]
	ldr	r2, [r3]
	cmp	r5, r2
	mov	r4, r0
	bcs	.L172
	ldr	r3, [r3, #8]
	mov	r10, #12
	mul	r9, r10, r5
	add	r6, r3, r9
	ldr	r0, [r3, r9]
	bl	furi_string_free
	ldr	r0, [r6, #4]
	bl	furi_string_free
	movs	r3, #0
	strb	r3, [r6, #8]
	ldr	r8, [r4, #20]
	strh	r3, [r6, #10]	@ movhi
	ldr	r2, [r8]
	ldr	r0, [r8, #8]
	adds	r6, r5, #1
	subs	r2, r2, r6
	mla	r1, r10, r6, r0
	mul	r2, r10, r2
	add	r0, r0, r9
	bl	memmove
	ldr	r3, [r8]
	subs	r6, r5, r6
	add	r3, r3, r6
	str	r3, [r8]
	ldrh	r3, [r4, #28]
	cmp	r3, #5
	bne	.L173
	ldrh	r2, [r4, #24]
	cmp	r2, #1
	itt	hi
	movhi	r2, #4
	strhhi	r2, [r4, #24]	@ movhi
.L173:
	subs	r3, r3, #1
	ldrh	r2, [r4, #24]
	uxth	r3, r3
	strh	r3, [r4, #28]	@ movhi
	cbz	r2, .L172
	cmp	r2, r5
	bhi	.L175
	cmp	r3, r2
	bne	.L172
.L175:
	subs	r2, r2, #1
	strh	r2, [r4, #24]	@ movhi
.L172:
	ldr	r0, [r7, #8]
	movs	r1, #1
	bl	view_commit_model
	mov	r0, r7
	pop	{r4, r5, r6, r7, r8, r9, r10, lr}
	b	subghz_view_receiver_update_offset
	.size	subghz_view_receiver_delete_item, .-subghz_view_receiver_delete_item
	.section	.text.subghz_view_receiver_enable_draw_callback,"ax",%progbits
	.align	1
	.global	subghz_view_receiver_enable_draw_callback
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_view_receiver_enable_draw_callback, %function
subghz_view_receiver_enable_draw_callback:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	mov	r4, r0
	ldr	r0, [r0, #8]
	bl	view_get_model
	movs	r3, #0
	strb	r3, [r0, #35]
	movs	r1, #1
	ldr	r0, [r4, #8]
	pop	{r4, lr}
	b	view_commit_model
	.size	subghz_view_receiver_enable_draw_callback, .-subghz_view_receiver_enable_draw_callback
	.section	.text.subghz_view_receiver_disable_draw_callback,"ax",%progbits
	.align	1
	.global	subghz_view_receiver_disable_draw_callback
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_view_receiver_disable_draw_callback, %function
subghz_view_receiver_disable_draw_callback:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	mov	r4, r0
	ldr	r0, [r0, #8]
	bl	view_get_model
	movs	r1, #1
	strb	r1, [r0, #35]
	ldr	r0, [r4, #8]
	pop	{r4, lr}
	b	view_commit_model
	.size	subghz_view_receiver_disable_draw_callback, .-subghz_view_receiver_disable_draw_callback
	.section	.text.subghz_view_receiver_set_idx_menu,"ax",%progbits
	.align	1
	.global	subghz_view_receiver_set_idx_menu
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_view_receiver_set_idx_menu, %function
subghz_view_receiver_set_idx_menu:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, lr}
	mov	r5, r0
	ldr	r0, [r0, #8]
	mov	r4, r1
	bl	view_get_model
	ldrh	r3, [r0, #28]
	cbnz	r3, .L182
	strh	r3, [r0, #24]	@ movhi
.L183:
	ldr	r0, [r5, #8]
	movs	r1, #1
	bl	view_commit_model
	mov	r0, r5
	pop	{r3, r4, r5, lr}
	b	subghz_view_receiver_update_offset
.L182:
	subs	r3, r3, #1
	cmp	r3, r4
	it	ge
	movge	r3, r4
	cmp	r3, #2
	it	gt
	subgt	r4, r4, #2
	strh	r3, [r0, #24]	@ movhi
	it	gt
	strhgt	r4, [r0, #26]	@ movhi
	b	.L183
	.size	subghz_view_receiver_set_idx_menu, .-subghz_view_receiver_set_idx_menu
	.section	.rodata.CSWTCH.24,"a"
	.type	CSWTCH.24, %object
	.size	CSWTCH.24, 3
CSWTCH.24:
	.byte	-125
	.byte	-127
	.byte	-126
	.section	.rodata.ReceiverItemIcons,"a"
	.align	2
	.type	ReceiverItemIcons, %object
	.size	ReceiverItemIcons, 28
ReceiverItemIcons:
	.word	I_Quest_7x8
	.word	I_Static_9x7
	.word	I_Dynamic_9x7
	.space	12
	.word	I_Raw_9x7
