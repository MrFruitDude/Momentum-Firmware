@ Main firmware build of applications/services/gui/modules/date_time_input.c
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
	.file	"date_time_input.c"
	.text
	.section	.text.is_allowed_to_edit,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	is_allowed_to_edit, %function
is_allowed_to_edit:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	mov	r3, r0
	ldrb	r0, [r0, #4]	@ zero_extendqisi2
	cbnz	r0, .L2
	ldrb	r2, [r3, #5]	@ zero_extendqisi2
	cbnz	r2, .L3
	ldrb	r0, [r3, #7]	@ zero_extendqisi2
.L6:
	and	r0, r0, #1
	bx	lr
.L3:
	cmp	r2, #1
	bne	.L5
	ldrb	r0, [r3, #8]	@ zero_extendqisi2
.L16:
	subs	r0, r0, #0
	it	ne
	movne	r0, #1
	b	.L6
.L5:
	cmp	r2, #2
	bne	.L6
	ldrb	r0, [r3, #9]	@ zero_extendqisi2
	b	.L16
.L2:
	cmp	r0, #1
	bne	.L13
	ldrb	r2, [r3, #5]	@ zero_extendqisi2
	cbnz	r2, .L7
	ldrb	r0, [r3, #10]	@ zero_extendqisi2
	b	.L6
.L7:
	cmp	r2, #1
	bne	.L9
	ldrb	r0, [r3, #11]	@ zero_extendqisi2
	b	.L6
.L9:
	cmp	r2, #2
	bne	.L13
	ldrb	r0, [r3, #12]	@ zero_extendqisi2
	b	.L16
.L13:
	movs	r0, #0
	b	.L6
	.size	is_allowed_to_edit, .-is_allowed_to_edit
	.section	.text.date_time_input_draw_block.constprop.0,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	date_time_input_draw_block.constprop.0, %function
date_time_input_draw_block.constprop.0:
	@ args = 8, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r2, r4, r5, r6, r7, r8, r9, r10, fp, lr}
	ldrb	r8, [sp, #48]	@ zero_extendqisi2
	ldr	fp, [sp, #52]
	mov	r6, r1
	movs	r1, #1
	mov	r7, r3
	mov	r4, r0
	mov	r5, r2
	bl	canvas_set_color
	cmp	r8, #3
	lsr	r10, r7, #1
	beq	.L18
	cmp	r8, #0
	beq	.L19
	cmp	r8, #2
	bne	.L20
	sub	r9, r6, #2
	add	r9, r9, r10
	ldr	r3, .L25
	subs	r2, r5, #4
	mov	r1, r9
	mov	r0, r4
	bl	canvas_draw_icon
	ldr	r3, .L25+4
	add	r2, r5, #21
	mov	r1, r9
	mov	r0, r4
	bl	canvas_draw_icon
.L20:
	movs	r3, #20
	movs	r1, #1
	strd	r3, r1, [sp]
	mov	r0, r4
	mov	r1, r6
	mov	r3, r7
	mov	r2, r5
	bl	canvas_draw_rbox
	movs	r1, #0
	mov	r0, r4
	bl	canvas_set_color
.L18:
	movs	r1, #3
	mov	r0, r4
	bl	canvas_set_font
	movs	r3, #4
	str	fp, [sp, #4]
	str	r3, [sp]
	add	r2, r5, #10
	add	r1, r10, r6
	mov	r0, r4
	bl	canvas_draw_str_aligned
	cmp	r8, #0
	beq	.L17
	movs	r1, #1
	mov	r0, r4
	add	sp, sp, #12
	@ sp needed
	pop	{r4, r5, r6, r7, r8, r9, r10, fp, lr}
	b	canvas_set_color
.L19:
	movs	r3, #20
	movs	r2, #1
	strd	r3, r2, [sp]
	mov	r1, r6
	mov	r3, r7
	mov	r2, r5
	mov	r0, r4
	bl	canvas_draw_rframe
	b	.L18
.L17:
	add	sp, sp, #12
	@ sp needed
	pop	{r4, r5, r6, r7, r8, r9, r10, fp, pc}
.L26:
	.align	2
.L25:
	.word	I_SmallArrowUp_3x5
	.word	I_SmallArrowDown_3x5
	.size	date_time_input_draw_block.constprop.0, .-date_time_input_draw_block.constprop.0
	.section	.text.date_time_input_navigation_callback.isra.0,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	date_time_input_navigation_callback.isra.0, %function
date_time_input_navigation_callback.isra.0:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	cbnz	r0, .L28
	ldrb	r3, [r1, #4]	@ zero_extendqisi2
	cbz	r3, .L29
	subs	r3, r3, #1
	strb	r3, [r1, #4]
.L29:
	mov	r0, r1
	bl	is_allowed_to_edit
	cbnz	r0, .L31
	ldrb	r3, [r1, #4]	@ zero_extendqisi2
	adds	r3, r3, #1
.L74:
	strb	r3, [r1, #4]
.L31:
	movs	r0, #1
.L32:
	pop	{r4, pc}
.L28:
	subs	r0, r0, #1
	cmp	r0, #4
	bhi	.L54
	tbb	[pc, r0]
.L34:
	.byte	(.L38-.L34)/2
	.byte	(.L37-.L34)/2
	.byte	(.L36-.L34)/2
	.byte	(.L35-.L34)/2
	.byte	(.L33-.L34)/2
	.p2align 1
.L38:
	ldrb	r3, [r1, #4]	@ zero_extendqisi2
	cbnz	r3, .L39
	movs	r3, #1
	strb	r3, [r1, #4]
.L39:
	mov	r0, r1
	bl	is_allowed_to_edit
	cmp	r0, #0
	bne	.L31
	ldrb	r3, [r1, #4]	@ zero_extendqisi2
	subs	r3, r3, #1
	b	.L74
.L35:
	ldrb	r3, [r1, #6]	@ zero_extendqisi2
	eor	r3, r3, #1
.L75:
	strb	r3, [r1, #6]
	b	.L31
.L37:
	ldrb	r3, [r1, #5]	@ zero_extendqisi2
	cmp	r3, #1
	bhi	.L42
	adds	r3, r3, #1
	strb	r3, [r1, #5]
.L42:
	ldrb	r4, [r1, #5]	@ zero_extendqisi2
	cmp	r4, #1
	bhi	.L45
	mov	r0, r1
	bl	is_allowed_to_edit
	cbz	r0, .L70
.L45:
	ldrb	r4, [r1, #5]	@ zero_extendqisi2
	cmp	r4, #0
	beq	.L31
	mov	r0, r1
	bl	is_allowed_to_edit
	cmp	r0, #0
	bne	.L31
	subs	r4, r4, #1
	strb	r4, [r1, #5]
	b	.L45
.L70:
	adds	r4, r4, #1
	strb	r4, [r1, #5]
	b	.L42
.L36:
	ldrb	r3, [r1, #5]	@ zero_extendqisi2
	cbz	r3, .L48
	subs	r3, r3, #1
	strb	r3, [r1, #5]
.L48:
	ldrb	r4, [r1, #5]	@ zero_extendqisi2
	cbz	r4, .L51
	mov	r0, r1
	bl	is_allowed_to_edit
	cbz	r0, .L72
.L51:
	ldrb	r4, [r1, #5]	@ zero_extendqisi2
	cmp	r4, #1
	bhi	.L31
	mov	r0, r1
	bl	is_allowed_to_edit
	cmp	r0, #0
	bne	.L31
	adds	r4, r4, #1
	strb	r4, [r1, #5]
	b	.L51
.L72:
	subs	r4, r4, #1
	strb	r4, [r1, #5]
	b	.L48
.L33:
	ldrb	r0, [r1, #6]	@ zero_extendqisi2
	cbz	r0, .L53
	movs	r3, #0
	b	.L75
.L53:
	ldr	r3, [r1, #20]
	cmp	r3, #0
	beq	.L32
	ldr	r0, [r1, #24]
	blx	r3
	b	.L31
.L54:
	movs	r0, #0
	b	.L32
	.size	date_time_input_navigation_callback.isra.0, .-date_time_input_navigation_callback.isra.0
	.section	.text.date_time_input_view_input_callback,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	date_time_input_view_input_callback, %function
date_time_input_view_input_callback:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, r8, lr}
	mov	r8, r0
	ldr	r0, [r1]
	mov	r7, r1
	bl	view_get_model
	ldrb	r3, [r8, #5]	@ zero_extendqisi2
	cmp	r3, #2
	mov	r5, r0
	beq	.L77
	cmp	r3, #4
	bne	.L108
.L77:
	ldrb	r6, [r5, #6]	@ zero_extendqisi2
	cmp	r6, #0
	beq	.L79
	ldrb	ip, [r5, #4]	@ zero_extendqisi2
	cmp	ip, #0
	bne	.L80
	ldr	r4, [r5]
	cbnz	r4, .L81
.L119:
	mov	ip, #2
	b	.L118
.L81:
	ldrb	r0, [r8, #4]	@ zero_extendqisi2
	cbnz	r0, .L82
	ldrb	r3, [r5, #5]	@ zero_extendqisi2
	cbnz	r3, .L83
	ldrh	r3, [r4, #6]
	movw	r2, #2098
	cmp	r3, r2
	bhi	.L84
	adds	r3, r3, #1
.L115:
	strh	r3, [r4, #6]	@ movhi
.L84:
	ldrh	r0, [r4, #6]
	bl	datetime_is_leap_year
	ldrb	r1, [r4, #4]	@ zero_extendqisi2
	bl	datetime_get_days_per_month
	ldrb	r3, [r4, #3]	@ zero_extendqisi2
	cmp	r3, r0
	bls	.L91
	strb	r0, [r4, #3]
.L91:
	ldr	r3, [r5, #16]
	cbz	r3, .L78
	ldr	r0, [r5, #24]
	blx	r3
.L78:
	ldr	r0, [r7]
	movs	r1, #1
	bl	view_commit_model
	mov	r0, r6
	pop	{r4, r5, r6, r7, r8, pc}
.L83:
	cmp	r3, #1
	bne	.L85
	ldrb	r3, [r4, #4]	@ zero_extendqisi2
	cmp	r3, #11
	bhi	.L84
	adds	r3, r3, #1
.L117:
	strb	r3, [r4, #4]
	b	.L84
.L85:
	cmp	r3, #2
	bne	.L86
	ldrb	r3, [r4, #3]	@ zero_extendqisi2
	cmp	r3, #30
	bhi	.L84
	adds	r3, r3, #1
.L116:
	strb	r3, [r4, #3]
	b	.L84
.L86:
	mov	ip, r0
.L118:
	.syntax unified
	sukima481:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L82:
	cmp	r0, #1
	bne	.L99
	ldrb	r3, [r5, #5]	@ zero_extendqisi2
	cbnz	r3, .L88
	ldrh	r3, [r4, #6]
	movw	r2, #1980
	cmp	r3, r2
	bls	.L84
	subs	r3, r3, #1
	b	.L115
.L88:
	cmp	r3, #1
	bne	.L89
	ldrb	r3, [r4, #4]	@ zero_extendqisi2
	cmp	r3, #1
	bls	.L84
	subs	r3, r3, #1
	b	.L117
.L89:
	cmp	r3, #2
	bne	.L118
	ldrb	r3, [r4, #3]	@ zero_extendqisi2
	cmp	r3, #1
	bls	.L84
	subs	r3, r3, #1
	b	.L116
.L80:
	cmp	ip, #1
	bne	.L93
	ldr	r3, [r5]
	cmp	r3, #0
	beq	.L119
	ldrb	r0, [r8, #4]	@ zero_extendqisi2
	cbnz	r0, .L95
	ldrb	r2, [r5, #5]	@ zero_extendqisi2
	cbnz	r2, .L96
	ldrb	r2, [r3]	@ zero_extendqisi2
	adds	r2, r2, #1
.L120:
	uxtb	r2, r2
.L101:
	movs	r1, #24
	udiv	r0, r2, r1
	mls	r2, r1, r0, r2
	strb	r2, [r3]
	b	.L91
.L96:
	cmp	r2, #1
	bne	.L97
	ldrb	r2, [r3, #1]	@ zero_extendqisi2
	adds	r2, r2, #1
.L121:
	uxtb	r2, r2
.L103:
	movs	r1, #60
	udiv	r0, r2, r1
	mls	r2, r1, r0, r2
	strb	r2, [r3, #1]
	b	.L91
.L97:
	cmp	r2, #2
	bne	.L86
	ldrb	r2, [r3, #2]	@ zero_extendqisi2
	adds	r2, r2, #1
.L122:
	uxtb	r2, r2
.L105:
	movs	r1, #60
	udiv	r0, r2, r1
	mls	r2, r1, r0, r2
	strb	r2, [r3, #2]
	b	.L91
.L95:
	cmp	r0, #1
	bne	.L99
	ldrb	r2, [r5, #5]	@ zero_extendqisi2
	cbnz	r2, .L100
	ldrb	r2, [r3]	@ zero_extendqisi2
	cbz	r2, .L109
	subs	r2, r2, #1
	b	.L120
.L109:
	movs	r2, #23
	b	.L101
.L100:
	cmp	r2, #1
	bne	.L102
	ldrb	r2, [r3, #1]	@ zero_extendqisi2
	cbz	r2, .L110
	subs	r2, r2, #1
	b	.L121
.L110:
	movs	r2, #59
	b	.L103
.L102:
	cmp	r2, #2
	bne	.L93
	ldrb	r2, [r3, #2]	@ zero_extendqisi2
	cbz	r2, .L111
	subs	r2, r2, #1
	b	.L122
.L111:
	movs	r2, #59
	b	.L105
.L99:
	mov	r1, r5
	bl	date_time_input_navigation_callback.isra.0
	mov	r6, r0
	b	.L91
.L93:
	mov	ip, #0
	b	.L118
.L79:
	ldrb	r0, [r8, #4]	@ zero_extendqisi2
	mov	r1, r5
	bl	date_time_input_navigation_callback.isra.0
	mov	r6, r0
	b	.L78
.L108:
	movs	r6, #0
	b	.L78
	.size	date_time_input_view_input_callback, .-date_time_input_view_input_callback
	.section	.text.date_time_input_draw_text.constprop.0,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	date_time_input_draw_text.constprop.0, %function
date_time_input_draw_text.constprop.0:
	@ args = 8, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r2, r4, r5, r6, r7, r8, r9, lr}
	mov	r5, r1
	ldrb	r8, [sp, #40]	@ zero_extendqisi2
	ldr	r9, [sp, #44]
	movs	r1, #1
	mov	r4, r0
	mov	r6, r2
	mov	r7, r3
	bl	canvas_set_color
	movs	r0, #9
	lsr	r0, r0, r8
	ands	r1, r0, #1
	bne	.L124
	mov	r0, r4
	bl	canvas_set_color
.L124:
	mov	r1, r7
	mov	r0, r4
	bl	canvas_set_font
	movs	r3, #4
	str	r9, [sp, #4]
	str	r3, [sp]
	add	r2, r6, #10
	add	r1, r5, #15
	mov	r0, r4
	bl	canvas_draw_str_aligned
	cmp	r8, #0
	beq	.L123
	movs	r1, #1
	mov	r0, r4
	add	sp, sp, #12
	@ sp needed
	pop	{r4, r5, r6, r7, r8, r9, lr}
	b	canvas_set_color
.L123:
	add	sp, sp, #12
	@ sp needed
	pop	{r4, r5, r6, r7, r8, r9, pc}
	.size	date_time_input_draw_text.constprop.0, .-date_time_input_draw_text.constprop.0
	.section	.rodata.date_time_input_view_draw_callback.str1.1,"aMS",%progbits,1
.LC0:
	.ascii	"                 H    H       M   M      S    S\000"
.LC1:
	.ascii	"%02u\000"
.LC2:
	.ascii	"       H   H                  M   M      S    S\000"
.LC3:
	.ascii	"AM\000"
.LC4:
	.ascii	"PM\000"
.LC5:
	.ascii	"     Y   Y   Y   Y        M   M      D    D\000"
.LC6:
	.ascii	"%04u\000"
	.section	.text.date_time_input_view_draw_callback,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	date_time_input_view_draw_callback, %function
date_time_input_view_draw_callback:
	@ args = 0, pretend = 0, frame = 8
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r2, r3, r4, r5, r6, r7, r8, lr}
	mov	r4, r1
	mov	r5, r0
	bl	canvas_clear
	ldr	r3, [r4]
	cbnz	r3, .L127
.L164:
	mov	ip, #2
	.syntax unified
	sukima746:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L127:
	bl	furi_hal_rtc_get_locale_timeformat
	mov	r7, r0
	add	r6, sp, #8
	movs	r1, #1
	mov	r0, r5
	cmp	r7, #0
	bne	.L128
	bl	canvas_set_font
	ldr	r3, .L165
	movs	r2, #38
	mov	r1, r7
	mov	r0, r5
	bl	canvas_draw_str
	mov	r1, r7
	mov	r0, r5
	bl	canvas_set_font
	ldr	r3, [r4]
	ldr	r2, .L165+4
	ldrb	r3, [r3]	@ zero_extendqisi2
	movs	r1, #4
	mov	r0, r6
	bl	snprintf
	ldrb	r3, [r4, #10]	@ zero_extendqisi2
	cmp	r3, #0
	beq	.L144
	ldrh	r3, [r4, #4]
	cmp	r3, #1
	bne	.L129
	ldrb	r7, [r4, #6]	@ zero_extendqisi2
	adds	r7, r7, #1
	uxtb	r7, r7
.L129:
	strd	r7, r6, [sp]
	movs	r3, #28
	movs	r7, #2
	movs	r2, #40
	movs	r1, #30
	mov	r0, r5
	bl	date_time_input_draw_block.constprop.0
	mov	r3, r7
	movs	r2, #53
	movs	r1, #60
	mov	r0, r5
	str	r7, [sp]
	bl	canvas_draw_box
	str	r7, [sp]
	mov	r3, r7
	movs	r2, #47
	movs	r1, #60
	mov	r0, r5
	bl	canvas_draw_box
.L130:
	ldr	r3, [r4]
	ldr	r2, .L165+4
	ldrb	r3, [r3, #1]	@ zero_extendqisi2
	movs	r1, #4
	mov	r0, r6
	bl	snprintf
	ldrb	r3, [r4, #11]	@ zero_extendqisi2
	cmp	r3, #0
	beq	.L153
	ldrh	r2, [r4, #4]
	movw	r3, #257
	cmp	r2, r3
	bne	.L154
	ldrb	r3, [r4, #6]	@ zero_extendqisi2
	adds	r3, r3, #1
	uxtb	r3, r3
.L138:
	movs	r7, #2
	strd	r3, r6, [sp]
	movs	r2, #40
	movs	r3, #28
	movs	r1, #64
	mov	r0, r5
	bl	date_time_input_draw_block.constprop.0
	mov	r3, r7
	movs	r2, #53
	movs	r1, #94
	mov	r0, r5
	str	r7, [sp]
	bl	canvas_draw_box
	mov	r3, r7
	movs	r2, #47
	movs	r1, #94
	mov	r0, r5
	str	r7, [sp]
	bl	canvas_draw_box
	ldr	r3, [r4]
	ldr	r2, .L165+4
	ldrb	r3, [r3, #2]	@ zero_extendqisi2
	movs	r1, #4
	mov	r0, r6
	bl	snprintf
	ldrb	r3, [r4, #12]	@ zero_extendqisi2
	cmp	r3, #0
	beq	.L155
	ldrh	r2, [r4, #4]
	movw	r3, #513
	cmp	r2, r3
	bne	.L156
	ldrb	r3, [r4, #6]	@ zero_extendqisi2
	adds	r3, r3, #1
	uxtb	r3, r3
.L139:
	strd	r3, r6, [sp]
	movs	r2, #40
	movs	r3, #28
	movs	r1, #98
	mov	r0, r5
	bl	date_time_input_draw_block.constprop.0
	ldr	r3, [r4]
	cmp	r3, #0
	beq	.L164
	movs	r1, #1
	mov	r0, r5
	bl	canvas_set_font
	ldr	r3, .L165+8
	movs	r2, #7
	movs	r1, #0
	mov	r0, r5
	bl	canvas_draw_str
	movs	r1, #0
	mov	r0, r5
	bl	canvas_set_font
	ldr	r3, [r4]
	ldr	r2, .L165+12
	ldrh	r3, [r3, #6]
	movs	r1, #6
	mov	r0, r6
	bl	snprintf
	ldrb	r3, [r4, #7]	@ zero_extendqisi2
	cmp	r3, #0
	beq	.L157
	ldrh	r3, [r4, #4]
	cmp	r3, #0
	bne	.L158
	ldrb	r3, [r4, #6]	@ zero_extendqisi2
	adds	r3, r3, #1
	uxtb	r3, r3
.L141:
	strd	r3, r6, [sp]
	movs	r2, #9
	movs	r3, #56
	movs	r1, #2
	mov	r0, r5
	bl	date_time_input_draw_block.constprop.0
	ldr	r3, [r4]
	ldr	r2, .L165+4
	ldrb	r3, [r3, #4]	@ zero_extendqisi2
	movs	r1, #6
	mov	r0, r6
	bl	snprintf
	ldrb	r3, [r4, #8]	@ zero_extendqisi2
	cmp	r3, #0
	beq	.L159
	ldrh	r3, [r4, #4]
	cmp	r3, #256
	bne	.L160
	ldrb	r3, [r4, #6]	@ zero_extendqisi2
	adds	r3, r3, #1
	uxtb	r3, r3
.L142:
	strd	r3, r6, [sp]
	movs	r2, #9
	movs	r3, #28
	movs	r1, #64
	mov	r0, r5
	bl	date_time_input_draw_block.constprop.0
	movs	r3, #2
	str	r3, [sp]
	movs	r2, #19
	movs	r3, #4
	movs	r1, #59
	mov	r0, r5
	bl	canvas_draw_box
	ldr	r3, [r4]
	ldr	r2, .L165+4
	ldrb	r3, [r3, #3]	@ zero_extendqisi2
	movs	r1, #6
	mov	r0, r6
	bl	snprintf
	ldrb	r3, [r4, #9]	@ zero_extendqisi2
	cmp	r3, #0
	beq	.L161
	ldrh	r3, [r4, #4]
	cmp	r3, #512
	bne	.L162
	ldrb	r3, [r4, #6]	@ zero_extendqisi2
	adds	r3, r3, #1
	uxtb	r3, r3
.L143:
	strd	r3, r6, [sp]
	mov	r0, r5
	movs	r3, #28
	movs	r2, #9
	movs	r1, #98
	bl	date_time_input_draw_block.constprop.0
	movs	r3, #2
	str	r3, [sp]
	movs	r2, #19
	movs	r3, #4
	movs	r1, #93
	mov	r0, r5
	bl	canvas_draw_box
	add	sp, sp, #16
	@ sp needed
	pop	{r4, r5, r6, r7, r8, pc}
.L144:
	movs	r7, #3
	b	.L129
.L128:
	bl	canvas_set_font
	ldr	r3, .L165+16
	movs	r2, #38
	movs	r1, #0
	mov	r0, r5
	bl	canvas_draw_str
	movs	r1, #0
	mov	r0, r5
	bl	canvas_set_font
	ldr	r3, [r4]
	ldrb	r7, [r3]	@ zero_extendqisi2
	movs	r3, #12
	udiv	r2, r7, r3
	mls	r7, r3, r2, r7
	ands	r7, r7, #255
	it	eq
	moveq	r7, r3
	ldrb	r3, [r4, #10]	@ zero_extendqisi2
	cmp	r3, #0
	beq	.L145
	ldrh	r3, [r4, #4]
	cmp	r3, #1
	bne	.L146
	ldrb	r3, [r4, #6]	@ zero_extendqisi2
	adds	r3, r3, #1
	uxtb	r3, r3
.L132:
	mov	r8, #2
	strd	r3, r6, [sp]
	movs	r2, #40
	movs	r3, #50
	movs	r1, #8
	mov	r0, r5
	bl	date_time_input_draw_block.constprop.0
	mov	r3, r8
	movs	r2, #53
	movs	r1, #60
	mov	r0, r5
	str	r8, [sp]
	bl	canvas_draw_box
	mov	r3, r8
	movs	r2, #47
	movs	r1, #60
	mov	r0, r5
	str	r8, [sp]
	bl	canvas_draw_box
	mov	r3, r7
	ldr	r2, .L165+4
	movs	r1, #4
	mov	r0, r6
	bl	snprintf
	ldrb	r3, [r4, #10]	@ zero_extendqisi2
	cbz	r3, .L147
	ldrh	r3, [r4, #4]
	cmp	r3, #1
	bne	.L148
	ldrb	r3, [r4, #6]	@ zero_extendqisi2
	adds	r3, r3, #1
	uxtb	r3, r3
.L133:
	strd	r3, r6, [sp]
	movs	r2, #40
	movs	r3, #3
	movs	r1, #8
	mov	r0, r5
	bl	date_time_input_draw_text.constprop.0
	ldr	r3, [r4]
	ldrb	r3, [r3]	@ zero_extendqisi2
	cmp	r3, #11
	ldrb	r3, [r4, #10]	@ zero_extendqisi2
	bhi	.L134
	cbz	r3, .L149
	ldrh	r3, [r4, #4]
	cmp	r3, #1
	bne	.L150
	ldrb	r3, [r4, #6]	@ zero_extendqisi2
	adds	r3, r3, #1
	uxtb	r3, r3
.L135:
	ldr	r2, .L165+20
	movs	r1, #30
	strd	r3, r2, [sp]
	movs	r3, #0
	movs	r2, #43
.L163:
	mov	r0, r5
	bl	date_time_input_draw_text.constprop.0
	b	.L130
.L145:
	movs	r3, #3
	b	.L132
.L146:
	movs	r3, #0
	b	.L132
.L147:
	movs	r3, #3
	b	.L133
.L148:
	movs	r3, #0
	b	.L133
.L149:
	movs	r3, #3
	b	.L135
.L150:
	movs	r3, #0
	b	.L135
.L134:
	cbz	r3, .L151
	ldrh	r3, [r4, #4]
	cmp	r3, #1
	bne	.L152
	ldrb	r3, [r4, #6]	@ zero_extendqisi2
	adds	r3, r3, #1
	uxtb	r3, r3
.L137:
	ldr	r2, .L165+24
	movs	r1, #31
	strd	r3, r2, [sp]
	movs	r3, #0
	movs	r2, #43
	b	.L163
.L151:
	movs	r3, #3
	b	.L137
.L152:
	movs	r3, #0
	b	.L137
.L153:
	movs	r3, #3
	b	.L138
.L154:
	movs	r3, #0
	b	.L138
.L155:
	movs	r3, #3
	b	.L139
.L156:
	movs	r3, #0
	b	.L139
.L157:
	movs	r3, #3
	b	.L141
.L166:
	.align	2
.L165:
	.word	.LC0
	.word	.LC1
	.word	.LC5
	.word	.LC6
	.word	.LC2
	.word	.LC3
	.word	.LC4
.L158:
	movs	r3, #0
	b	.L141
.L159:
	movs	r3, #3
	b	.L142
.L160:
	movs	r3, #0
	b	.L142
.L161:
	movs	r3, #3
	b	.L143
.L162:
	movs	r3, #0
	b	.L143
	.size	date_time_input_view_draw_callback, .-date_time_input_view_draw_callback
	.section	.text.date_time_input_alloc,"ax",%progbits
	.align	1
	.global	date_time_input_alloc
	.syntax unified
	.thumb
	.thumb_func
	.type	date_time_input_alloc, %function
date_time_input_alloc:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	movs	r0, #4
	bl	malloc
	mov	r4, r0
	bl	view_alloc
	movs	r2, #28
	str	r0, [r4]
	movs	r1, #2
	bl	view_allocate_model
	ldr	r0, [r4]
	mov	r1, r4
	bl	view_set_context
	ldr	r0, [r4]
	ldr	r1, .L168
	bl	view_set_draw_callback
	ldr	r1, .L168+4
	ldr	r0, [r4]
	bl	view_set_input_callback
	ldr	r0, [r4]
	bl	view_get_model
	movs	r3, #0
	movs	r1, #1
	str	r3, [r0, #16]
	str	r3, [r0, #24]
	str	r3, [r0]
	strh	r3, [r0, #4]	@ movhi
	mov	r3, #16843009
	strb	r1, [r0, #7]
	str	r3, [r0, #8]
	strb	r1, [r0, #12]
	ldr	r0, [r4]
	bl	view_commit_model
	mov	r0, r4
	pop	{r4, pc}
.L169:
	.align	2
.L168:
	.word	date_time_input_view_draw_callback
	.word	date_time_input_view_input_callback
	.size	date_time_input_alloc, .-date_time_input_alloc
	.section	.text.date_time_input_free,"ax",%progbits
	.align	1
	.global	date_time_input_free
	.syntax unified
	.thumb
	.thumb_func
	.type	date_time_input_free, %function
date_time_input_free:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	mov	r4, r0
	cbnz	r0, .L171
	mov	ip, #2
	.syntax unified
	sukima1285:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L171:
	ldr	r0, [r0]
	bl	view_free
	mov	r0, r4
	pop	{r4, lr}
	b	free
	.size	date_time_input_free, .-date_time_input_free
	.section	.text.date_time_input_get_view,"ax",%progbits
	.align	1
	.global	date_time_input_get_view
	.syntax unified
	.thumb
	.thumb_func
	.type	date_time_input_get_view, %function
date_time_input_get_view:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, lr}
	cbnz	r0, .L173
	mov	ip, #2
	.syntax unified
	sukima1307:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L173:
	ldr	r0, [r0]
	pop	{r3, pc}
	.size	date_time_input_get_view, .-date_time_input_get_view
	.section	.text.date_time_input_set_result_callback,"ax",%progbits
	.align	1
	.global	date_time_input_set_result_callback
	.syntax unified
	.thumb
	.thumb_func
	.type	date_time_input_set_result_callback, %function
date_time_input_set_result_callback:
	@ args = 4, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, r8, lr}
	ldr	r8, [sp, #24]
	mov	r7, r1
	mov	r6, r2
	mov	r5, r3
	mov	r4, r0
	cbnz	r0, .L175
	mov	ip, #2
	.syntax unified
	sukima1333:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L175:
	ldr	r0, [r0]
	bl	view_get_model
	movs	r3, #0
	strh	r3, [r0, #4]	@ movhi
	movs	r1, #1
	mov	r3, #16843009
	strd	r7, r6, [r0, #16]
	str	r5, [r0, #24]
	str	r8, [r0]
	strb	r1, [r0, #7]
	str	r3, [r0, #8]
	strb	r1, [r0, #12]
	ldr	r0, [r4]
	pop	{r4, r5, r6, r7, r8, lr}
	b	view_commit_model
	.size	date_time_input_set_result_callback, .-date_time_input_set_result_callback
	.section	.text.date_time_input_set_editable_fields,"ax",%progbits
	.align	1
	.global	date_time_input_set_editable_fields
	.syntax unified
	.thumb
	.thumb_func
	.type	date_time_input_set_editable_fields, %function
date_time_input_set_editable_fields:
	@ args = 12, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, r6, r7, r8, r9, r10, fp, lr}
	mov	r8, r1
	ldrb	fp, [sp, #40]	@ zero_extendqisi2
	ldrb	r10, [sp, #44]	@ zero_extendqisi2
	ldrb	r9, [sp, #48]	@ zero_extendqisi2
	mov	r7, r2
	mov	r6, r3
	mov	r5, r0
	cbnz	r0, .L177
	mov	ip, #2
	.syntax unified
	sukima1372:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L177:
	ldr	r0, [r0]
	bl	view_get_model
	movs	r3, #0
	mov	r4, r0
	strb	r8, [r0, #7]
	strb	r7, [r0, #8]
	strb	r6, [r0, #9]
	strb	fp, [r0, #10]
	strb	r10, [r0, #11]
	strb	r9, [r0, #12]
	strh	r3, [r0, #4]	@ movhi
	movs	r1, #3
.L178:
	mov	r0, r4
	bl	is_allowed_to_edit
	cbnz	r0, .L180
	ldrb	r3, [r4, #5]	@ zero_extendqisi2
	adds	r3, r3, #1
	udiv	r2, r3, r1
	add	r2, r2, r2, lsl #1
	subs	r3, r3, r2
	strb	r3, [r4, #5]
	cbnz	r3, .L179
	ldrb	r3, [r4, #4]	@ zero_extendqisi2
	adds	r3, r3, #1
	strb	r3, [r4, #4]
.L179:
	ldrb	r3, [r4, #4]	@ zero_extendqisi2
	cmp	r3, #1
	bls	.L178
.L180:
	ldr	r0, [r5]
	movs	r1, #1
	pop	{r3, r4, r5, r6, r7, r8, r9, r10, fp, lr}
	b	view_commit_model
	.size	date_time_input_set_editable_fields, .-date_time_input_set_editable_fields
