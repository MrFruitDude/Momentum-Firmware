@ Main firmware build of applications/services/desktop/views/desktop_view_lock_menu.c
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
	.file	"desktop_view_lock_menu.c"
	.text
	.section	.rodata.desktop_lock_menu_draw_callback.str1.1,"aMS",%progbits,1
.LC0:
	.ascii	"Keypad Lock\000"
.LC1:
	.ascii	"PIN Code Lock\000"
.LC2:
	.ascii	"PIN Lock + OFF\000"
	.section	.text.desktop_lock_menu_draw_callback,"ax",%progbits
	.align	1
	.global	desktop_lock_menu_draw_callback
	.syntax unified
	.thumb
	.thumb_func
	.type	desktop_lock_menu_draw_callback, %function
desktop_lock_menu_draw_callback:
	@ args = 0, pretend = 0, frame = 16
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, r8, r9, r10, fp, lr}
	mov	r4, r0
	sub	sp, sp, #28
	mov	r8, r1
	movs	r1, #1
	bl	canvas_set_color
	movs	r6, #0
	movs	r1, #4
	mov	r0, r4
	bl	canvas_set_font
	strd	r6, r6, [sp, #12]
.L23:
	ldrb	r3, [r8]	@ zero_extendqisi2
	str	r3, [sp, #20]
	cmp	r6, #5
	and	r5, r6, #1
	bhi	.L2
	lsrs	r3, r6, #1
	lsls	r3, r3, #5
	adds	r3, r3, #2
	sxtb	r3, r3
	str	r3, [sp, #8]
	lsls	r5, r5, #5
	movs	r3, #0
	movs	r7, #28
	adds	r5, r5, #2
	str	r3, [sp, #12]
	mov	r9, r7
.L3:
	subs	r3, r6, #1
	cmp	r3, #6
	bhi	.L4
	tbb	[pc, r3]
.L6:
	.byte	(.L26-.L6)/2
	.byte	(.L11-.L6)/2
	.byte	(.L10-.L6)/2
	.byte	(.L9-.L6)/2
	.byte	(.L8-.L6)/2
	.byte	(.L7-.L6)/2
	.byte	(.L5-.L6)/2
	.p2align 1
.L2:
	lsls	r5, r5, #4
	adds	r5, r5, #98
	sxtb	r3, r5
	str	r3, [sp, #8]
	movs	r3, #0
	str	r3, [sp, #16]
	movs	r7, #60
	mov	r9, #12
	movs	r5, #2
	b	.L3
.L10:
	ldr	r10, .L38+28
.L12:
	ldr	r3, [sp, #20]
	cmp	r3, r6
	bne	.L14
	ldr	r3, [sp, #8]
	subs	r1, r3, #1
	adds	r3, r7, #1
	str	r3, [sp]
	subs	r2, r5, #1
	add	r3, r9, #1
	sxtb	r1, r1
	mov	r0, r4
	bl	elements_bold_rounded_frame
.L15:
	cmp	r6, #5
	bhi	.L16
	ldr	r3, [sp, #12]
	cbz	r3, .L17
	movs	r3, #5
	strd	r7, r3, [sp]
	ldr	r1, [sp, #8]
	mov	r0, r4
	mov	r3, r9
	mov	r2, r5
	bl	canvas_draw_rbox
	movs	r1, #0
	mov	r0, r4
	bl	canvas_set_color
.L17:
	mov	r0, r10
	bl	icon_get_width
	ldr	r3, [sp, #8]
	sub	r9, r9, r0
	add	r9, r9, r9, lsr #31
	mov	r0, r10
	add	r9, r3, r9, asr #1
	bl	icon_get_height
	subs	r2, r7, r0
	add	r2, r2, r2, lsr #31
	mov	r3, r10
	add	r2, r5, r2, asr #1
	mov	r1, r9
	mov	r0, r4
	bl	canvas_draw_icon
	ldr	r3, [sp, #12]
	adds	r6, r6, #1
	cmp	r3, #0
	beq	.L23
	movs	r1, #1
	mov	r0, r4
	bl	canvas_set_color
	b	.L23
.L4:
	movs	r0, #16
	bl	furi_hal_rtc_is_flag_set
	ldr	r10, .L38+32
	str	r0, [sp, #12]
	b	.L12
.L11:
	ldr	r3, .L38
	ldr	r10, .L38+36
	ldrb	r3, [r3, #69]	@ zero_extendqisi2
	str	r3, [sp, #12]
	b	.L12
.L9:
	ldr	r3, [r8, #8]
	ldr	r10, .L38+40
	ldr	r3, [r3, #16]
	ldrb	r3, [r3, #8]	@ zero_extendqisi2
	str	r3, [sp, #12]
	b	.L12
.L8:
	ldr	r10, .L38+44
	b	.L12
.L7:
	ldr	r3, [r8, #8]
	vldr.32	s15, .L38+4
	ldr	r3, [r3, #12]
	ldr	r10, .L38+48
	vldr.32	s14, [r3, #44]
	vfms.f32	s15, s14, s15
	vcvt.u32.f32	s15, s15
	vstr.32	s15, [sp, #16]	@ int
	ldrb	r3, [sp, #16]	@ zero_extendqisi2
	str	r3, [sp, #16]
	b	.L12
.L5:
	ldr	r3, .L38+8
	ldrb	r1, [r8, #2]	@ zero_extendqisi2
	ldr	r2, .L38+12
	vldr.32	s15, .L38+4
	cmp	r1, #0
	ite	eq
	moveq	r10, r2
	movne	r10, r3
	ldr	r3, [r8, #8]
	ldr	r3, [r3, #12]
	vldr.32	s14, [r3, #52]
	vfms.f32	s15, s14, s15
	vcvt.u32.f32	s15, s15
	vstr.32	s15, [sp, #16]	@ int
	ldrb	r3, [sp, #16]	@ zero_extendqisi2
	str	r3, [sp, #16]
	b	.L12
.L26:
	ldr	r10, .L38+52
	b	.L12
.L14:
	movs	r3, #5
	strd	r7, r3, [sp]
	ldr	r1, [sp, #8]
	mov	r3, r9
	mov	r2, r5
	mov	r0, r4
	bl	canvas_draw_rframe
	b	.L15
.L16:
	mov	r0, r10
	bl	icon_get_width
	ldr	r3, [sp, #8]
	sub	fp, r9, r0
	add	fp, fp, fp, lsr #31
	mov	r0, r10
	add	fp, r3, fp, asr #1
	bl	icon_get_height
	subs	r2, r7, r0
	add	r2, r2, r2, lsr #31
	mov	r3, r10
	add	r2, r5, r2, asr #1
	mov	r1, fp
	mov	r0, r4
	bl	canvas_draw_icon
	movs	r1, #2
	mov	r0, r4
	bl	canvas_set_color
	ldr	r3, [sp, #8]
	ldr	r2, [sp, #16]
	add	fp, r3, #1
	subs	r3, r7, #2
	add	r10, r5, #1
	subs	r3, r3, r2
	mov	r1, fp
	add	r2, r10, r2
	str	r3, [sp]
	mov	r0, r4
	sub	r3, r9, #2
	bl	canvas_draw_box
	ldr	r3, [sp, #20]
	cmp	r3, r6
	ite	eq
	moveq	r1, #1
	movne	r1, #0
	mov	r0, r4
	bl	canvas_set_color
	mov	r1, fp
	mov	r2, r10
	mov	r0, r4
	bl	canvas_draw_dot
	adds	r3, r7, r5
	subs	r3, r3, #2
	mov	r2, r3
	mov	r1, fp
	mov	r0, r4
	str	r3, [sp, #20]
	bl	canvas_draw_dot
	ldr	r3, [sp, #8]
	add	fp, r9, r3
	sub	fp, fp, #2
	mov	r2, r10
	mov	r1, fp
	mov	r0, r4
	bl	canvas_draw_dot
	ldr	r3, [sp, #20]
	mov	r1, fp
	mov	r2, r3
	mov	r0, r4
	bl	canvas_draw_dot
	movs	r1, #1
	mov	r0, r4
	bl	canvas_set_color
	movs	r3, #5
	strd	r7, r3, [sp]
	ldr	r1, [sp, #8]
	mov	r3, r9
	mov	r2, r5
	mov	r0, r4
	bl	canvas_draw_rframe
	cmp	r6, #7
	beq	.L22
	movs	r6, #7
	b	.L23
.L22:
	ldrb	r3, [r8, #4]	@ zero_extendqisi2
	cmp	r3, #0
	beq	.L1
	ldr	r3, .L38
	ldrb	r3, [r3, #77]	@ zero_extendqisi2
	cbz	r3, .L25
	mov	r0, r4
	bl	canvas_draw_overlay
.L25:
	movs	r1, #1
	mov	r0, r4
	bl	canvas_set_font
	movs	r3, #56
	str	r3, [sp]
	movs	r2, #4
	movs	r3, #80
	movs	r1, #24
	mov	r0, r4
	bl	elements_bold_rounded_frame
	movs	r5, #4
	ldr	r3, .L38+16
	str	r3, [sp, #4]
	movs	r2, #16
	mov	r3, r5
	movs	r1, #64
	mov	r0, r4
	str	r5, [sp]
	bl	canvas_draw_str_aligned
	ldr	r3, .L38+20
	movs	r2, #32
	strd	r5, r3, [sp]
	movs	r1, #64
	mov	r3, r5
	mov	r0, r4
	bl	canvas_draw_str_aligned
	ldr	r3, .L38+24
	movs	r2, #48
	strd	r5, r3, [sp]
	movs	r1, #64
	mov	r3, r5
	mov	r0, r4
	bl	canvas_draw_str_aligned
	ldrb	r2, [r8, #5]	@ zero_extendqisi2
	movs	r3, #15
	lsls	r2, r2, r5
	str	r3, [sp]
	adds	r2, r2, #8
	movs	r3, #72
	movs	r1, #28
	mov	r0, r4
	bl	elements_frame
.L1:
	add	sp, sp, #28
	@ sp needed
	pop	{r4, r5, r6, r7, r8, r9, r10, fp, pc}
.L39:
	.align	2
.L38:
	.word	momentum_settings
	.word	1114112000
	.word	I_Muted_8x8
	.word	I_Volup_8x6
	.word	.LC0
	.word	.LC1
	.word	.LC2
	.word	I_CC_Lock_16x16
	.word	I_CC_LefthandedMode_16x16
	.word	I_CC_DarkMode_16x16
	.word	I_CC_Bluetooth_16x16
	.word	I_CC_Momentum_16x16
	.word	I_Pin_star_7x7
	.word	I_CC_Settings_16x16
	.size	desktop_lock_menu_draw_callback, .-desktop_lock_menu_draw_callback
	.section	.text.desktop_lock_menu_input_callback,"ax",%progbits
	.align	1
	.global	desktop_lock_menu_input_callback
	.syntax unified
	.thumb
	.thumb_func
	.type	desktop_lock_menu_input_callback, %function
desktop_lock_menu_input_callback:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, r6, r7, r8, r9, lr}
	mov	r5, r0
	ldr	r0, [r1]
	mov	r7, r1
	bl	view_get_model
	ldrb	r2, [r5, #5]	@ zero_extendqisi2
	ldrb	r9, [r0, #4]	@ zero_extendqisi2
	ldrb	r8, [r0, #2]	@ zero_extendqisi2
	cmp	r2, #2
	mov	r3, r0
	beq	.L41
	cmp	r2, #4
	bne	.L42
.L41:
	ldrb	r1, [r5, #4]	@ zero_extendqisi2
	ldr	r0, [r7]
	cmp	r9, #0
	beq	.L43
	ldrb	r6, [r3, #5]	@ zero_extendqisi2
	cbnz	r1, .L44
	cbnz	r6, .L45
	movs	r6, #2
	strb	r6, [r3, #5]
	movs	r1, #1
.L187:
	bl	view_commit_model
	ldrh	r3, [r5, #4]
	cmp	r3, #516
	bne	.L58
.L46:
	ldr	r3, .L198
	ldrb	r0, [r3, r6]	@ zero_extendqisi2
.L76:
	ldrd	r3, r1, [r7, #4]
	blx	r3
	b	.L58
.L45:
	subs	r6, r6, #1
	uxtb	r6, r6
	strb	r6, [r3, #5]
.L185:
	movs	r1, #1
	b	.L184
.L44:
	cmp	r1, #1
	bne	.L49
	cmp	r6, #2
	bne	.L50
	movs	r6, #0
	strb	r6, [r3, #5]
	b	.L187
.L50:
	adds	r6, r6, #1
	uxtb	r6, r6
	strb	r6, [r3, #5]
.L184:
	bl	view_commit_model
.L48:
	ldrh	r3, [r5, #4]
	cmp	r3, #516
	bne	.L58
	cmp	r6, #2
	bls	.L46
.L58:
	movs	r0, #1
	b	.L179
.L49:
	subs	r2, r1, #4
	cmp	r2, #1
	bhi	.L185
	movs	r2, #0
	strb	r2, [r3, #4]
	b	.L185
.L43:
	ldrb	r4, [r3]	@ zero_extendqisi2
	cmp	r4, #3
	bne	.L53
	cmp	r1, #4
	beq	.L54
	cmp	r1, #1
	bhi	.L173
.L190:
	subs	r4, r4, #1
	b	.L188
.L54:
	movs	r1, #1
	strb	r1, [r3, #4]
	bl	view_commit_model
	ldrb	r3, [r5, #4]	@ zero_extendqisi2
	cmp	r3, #5
	bne	.L58
.L57:
	movs	r0, #0
.L179:
	pop	{r3, r4, r5, r6, r7, r8, r9, pc}
.L53:
	cmp	r4, #5
	bhi	.L59
	cmp	r1, #1
	bhi	.L60
	lsls	r2, r4, #31
	bmi	.L190
	adds	r4, r4, #1
.L188:
	uxtb	r4, r4
	strb	r4, [r3]
.L189:
	movs	r1, #1
	bl	view_commit_model
.L62:
	ldrb	r3, [r5, #4]	@ zero_extendqisi2
	cmp	r3, #5
	beq	.L57
	ldrh	r2, [r5, #4]
	cmp	r2, #516
	beq	.L85
	cmp	r4, #5
	bls	.L58
.L86:
	ldrb	r2, [r5, #5]	@ zero_extendqisi2
	cmp	r2, #2
	bne	.L78
.L97:
	cmp	r3, #0
	bne	.L80
	movs	r3, #1
	b	.L98
.L60:
	cmp	r1, #3
	bne	.L63
	cmp	r4, #1
	bhi	.L64
.L71:
	movs	r4, #7
	strb	r4, [r3]
	movs	r1, #1
	bl	view_commit_model
	ldrb	r3, [r5, #4]	@ zero_extendqisi2
	cmp	r3, #5
	beq	.L57
	ldrh	r2, [r5, #4]
	cmp	r2, #516
	beq	.L82
	ldrb	r2, [r5, #5]	@ zero_extendqisi2
	cmp	r2, #2
	bne	.L78
	cmp	r3, #0
	bne	.L110
	movs	r3, #1
.L99:
	ldr	r0, [r7, #12]
	vldr.32	s13, .L198+4
	vldr.32	s14, [r0, #52]
	vmov	s15, r3	@ int
	vcvt.f32.s32	s15, s15
	vfma.f32	s14, s15, s13
	vcmpe.f32	s14, #0
	vmrs	APSR_nzcv, FPSCR
	bmi	.L114
	vmov.f32	s15, #1.0e+0
	vcmp.f32	s14, s15
	vmrs	APSR_nzcv, FPSCR
	it	gt
	vmovgt.f32	s14, s15
.L102:
	movs	r3, #1
	vstr.32	s14, [r0, #52]
	ldr	r1, .L198+8
	strb	r3, [r7, #20]
	b	.L191
.L64:
	subs	r4, r4, #2
	b	.L188
.L63:
	cmp	r1, #2
	bne	.L189
	cmp	r4, #3
	bls	.L67
	movs	r2, #6
	strb	r2, [r3]
	movs	r1, #1
	bl	view_commit_model
	ldrb	r3, [r5, #4]	@ zero_extendqisi2
	cmp	r3, #5
	beq	.L57
	ldrh	r2, [r5, #4]
	cmp	r2, #516
	beq	.L77
	ldrb	r2, [r5, #5]	@ zero_extendqisi2
	cmp	r2, #2
	bne	.L106
	cmp	r3, #0
	beq	.L107
	movs	r4, #6
.L80:
	cmp	r3, #1
	bne	.L58
	mov	r3, #-1
.L98:
	cmp	r4, #6
	beq	.L79
	cmp	r4, #7
	beq	.L99
	b	.L58
.L59:
	cmp	r1, #3
	beq	.L190
	cmp	r1, #2
	bne	.L70
	cmp	r4, #6
	beq	.L71
	movs	r1, #1
	strb	r1, [r3]
	bl	view_commit_model
	ldrb	r3, [r5, #4]	@ zero_extendqisi2
	cmp	r3, #5
	beq	.L57
	ldrh	r3, [r5, #4]
	cmp	r3, #516
	bne	.L58
.L81:
	movs	r0, #46
	b	.L76
.L70:
	movs	r1, #1
	bl	view_commit_model
	ldrb	r3, [r5, #4]	@ zero_extendqisi2
	cmp	r3, #5
	beq	.L57
	ldrh	r2, [r5, #4]
	cmp	r2, #516
	bne	.L86
.L85:
	cmp	r4, #7
	bhi	.L58
	adr	r3, .L90
	ldr	pc, [r3, r4, lsl #2]
	.p2align 2
.L90:
	.word	.L93+1
	.word	.L81+1
	.word	.L92+1
	.word	.L58+1
	.word	.L91+1
	.word	.L111+1
	.word	.L77+1
	.word	.L82+1
	.p2align 1
.L42:
	ldrb	r4, [r0]	@ zero_extendqisi2
	ldrb	r6, [r0, #5]	@ zero_extendqisi2
	ldr	r0, [r7]
	movs	r1, #1
	bl	view_commit_model
	cmp	r9, #0
	beq	.L62
	b	.L48
.L77:
	movs	r0, #50
	b	.L76
.L93:
	movs	r0, #16
	bl	furi_hal_rtc_is_flag_set
	cbz	r0, .L94
	movs	r0, #16
	bl	furi_hal_rtc_reset_flag
	b	.L58
.L94:
	movs	r0, #16
	bl	furi_hal_rtc_set_flag
	b	.L58
.L92:
	ldr	r2, .L198+12
	ldrb	r3, [r2, #69]	@ zero_extendqisi2
	eor	r3, r3, #1
	strb	r3, [r2, #69]
	movs	r3, #1
	strb	r3, [r7, #21]
	b	.L58
.L91:
	ldr	r2, [r7, #16]
	ldrb	r3, [r2, #8]	@ zero_extendqisi2
	eor	r3, r3, #1
	strb	r3, [r2, #8]
	cbz	r3, .L95
	bl	furi_hal_bt_start_advertising
.L96:
	movs	r3, #1
	strb	r3, [r7, #22]
	b	.L58
.L95:
	bl	furi_hal_bt_stop_advertising
	b	.L96
.L82:
	add	r0, r8, #29
	uxtb	r0, r0
	b	.L76
.L106:
	movs	r4, #6
.L78:
	cmp	r2, #4
	bne	.L58
	b	.L97
.L110:
	movs	r4, #7
	b	.L80
.L107:
	movs	r3, #1
.L79:
	ldr	r0, [r7, #12]
	vldr.32	s13, .L198+4
	vldr.32	s14, [r0, #44]
	vmov	s15, r3	@ int
	vcvt.f32.s32	s15, s15
	vfma.f32	s14, s15, s13
	vcmpe.f32	s14, #0
	vmrs	APSR_nzcv, FPSCR
	bmi	.L113
	vmov.f32	s15, #1.0e+0
	vcmp.f32	s14, s15
	vmrs	APSR_nzcv, FPSCR
	it	gt
	vmovgt.f32	s14, s15
.L100:
	movs	r3, #1
	ldr	r1, .L198+16
	vstr.32	s14, [r0, #44]
	strb	r3, [r7, #20]
.L191:
	bl	notification_message
	b	.L58
.L113:
	vldr.32	s14, .L198+20
	b	.L100
.L114:
	vldr.32	s14, .L198+20
	b	.L102
.L111:
	movs	r0, #49
	b	.L76
.L173:
	cmp	r1, #3
	beq	.L64
	cmp	r1, #2
	bne	.L189
.L67:
	adds	r4, r4, #2
	b	.L188
.L199:
	.align	2
.L198:
	.word	CSWTCH.8
	.word	1028443341
	.word	sequence_note_c
	.word	momentum_settings
	.word	sequence_display_backlight_on
	.word	0
	.size	desktop_lock_menu_input_callback, .-desktop_lock_menu_input_callback
	.section	.text.desktop_lock_menu_set_callback,"ax",%progbits
	.align	1
	.global	desktop_lock_menu_set_callback
	.syntax unified
	.thumb
	.thumb_func
	.type	desktop_lock_menu_set_callback, %function
desktop_lock_menu_set_callback:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	strd	r1, r2, [r0, #4]
	bx	lr
	.size	desktop_lock_menu_set_callback, .-desktop_lock_menu_set_callback
	.section	.text.desktop_lock_menu_set_pin_state,"ax",%progbits
	.align	1
	.global	desktop_lock_menu_set_pin_state
	.syntax unified
	.thumb
	.thumb_func
	.type	desktop_lock_menu_set_pin_state, %function
desktop_lock_menu_set_pin_state:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, lr}
	mov	r4, r0
	ldr	r0, [r0]
	mov	r5, r1
	bl	view_get_model
	strb	r5, [r0, #5]
	strb	r5, [r0, #3]
	movs	r1, #1
	ldr	r0, [r4]
	pop	{r3, r4, r5, lr}
	b	view_commit_model
	.size	desktop_lock_menu_set_pin_state, .-desktop_lock_menu_set_pin_state
	.section	.text.desktop_lock_menu_set_stealth_mode_state,"ax",%progbits
	.align	1
	.global	desktop_lock_menu_set_stealth_mode_state
	.syntax unified
	.thumb
	.thumb_func
	.type	desktop_lock_menu_set_stealth_mode_state, %function
desktop_lock_menu_set_stealth_mode_state:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, lr}
	mov	r4, r0
	ldr	r0, [r0]
	mov	r5, r1
	bl	view_get_model
	movs	r1, #1
	strb	r5, [r0, #2]
	ldr	r0, [r4]
	pop	{r3, r4, r5, lr}
	b	view_commit_model
	.size	desktop_lock_menu_set_stealth_mode_state, .-desktop_lock_menu_set_stealth_mode_state
	.section	.text.desktop_lock_menu_set_idx,"ax",%progbits
	.align	1
	.global	desktop_lock_menu_set_idx
	.syntax unified
	.thumb
	.thumb_func
	.type	desktop_lock_menu_set_idx, %function
desktop_lock_menu_set_idx:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, lr}
	mov	r4, r0
	ldr	r0, [r0]
	mov	r5, r1
	bl	view_get_model
	strb	r5, [r0]
	ldr	r0, [r4]
	movs	r1, #1
	pop	{r3, r4, r5, lr}
	b	view_commit_model
	.size	desktop_lock_menu_set_idx, .-desktop_lock_menu_set_idx
	.section	.text.desktop_lock_menu_get_view,"ax",%progbits
	.align	1
	.global	desktop_lock_menu_get_view
	.syntax unified
	.thumb
	.thumb_func
	.type	desktop_lock_menu_get_view, %function
desktop_lock_menu_get_view:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	ldr	r0, [r0]
	bx	lr
	.size	desktop_lock_menu_get_view, .-desktop_lock_menu_get_view
	.section	.rodata.desktop_lock_menu_alloc.str1.1,"aMS",%progbits,1
.LC3:
	.ascii	"bt\000"
.LC4:
	.ascii	"notification\000"
	.section	.text.desktop_lock_menu_alloc,"ax",%progbits
	.align	1
	.global	desktop_lock_menu_alloc
	.syntax unified
	.thumb
	.thumb_func
	.type	desktop_lock_menu_alloc, %function
desktop_lock_menu_alloc:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	movs	r0, #24
	bl	malloc
	mov	r4, r0
	ldr	r0, .L206
	bl	furi_record_open
	str	r0, [r4, #16]
	ldr	r0, .L206+4
	bl	furi_record_open
	str	r0, [r4, #12]
	bl	view_alloc
	movs	r2, #12
	str	r0, [r4]
	movs	r1, #2
	bl	view_allocate_model
	ldr	r0, [r4]
	bl	view_get_model
	movs	r1, #0
	str	r4, [r0, #8]
	ldr	r0, [r4]
	bl	view_commit_model
	ldr	r0, [r4]
	mov	r1, r4
	bl	view_set_context
	ldr	r0, [r4]
	ldr	r1, .L206+8
	bl	view_set_draw_callback
	ldr	r0, [r4]
	ldr	r1, .L206+12
	bl	view_set_input_callback
	mov	r0, r4
	pop	{r4, pc}
.L207:
	.align	2
.L206:
	.word	.LC3
	.word	.LC4
	.word	desktop_lock_menu_draw_callback
	.word	desktop_lock_menu_input_callback
	.size	desktop_lock_menu_alloc, .-desktop_lock_menu_alloc
	.section	.text.desktop_lock_menu_free,"ax",%progbits
	.align	1
	.global	desktop_lock_menu_free
	.syntax unified
	.thumb
	.thumb_func
	.type	desktop_lock_menu_free, %function
desktop_lock_menu_free:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	mov	r4, r0
	ldr	r0, [r0]
	bl	view_free
	ldr	r0, .L209
	bl	furi_record_close
	ldr	r0, .L209+4
	bl	furi_record_close
	mov	r0, r4
	pop	{r4, lr}
	b	free
.L210:
	.align	2
.L209:
	.word	.LC4
	.word	.LC3
	.size	desktop_lock_menu_free, .-desktop_lock_menu_free
	.section	.rodata.CSWTCH.8,"a"
	.type	CSWTCH.8, %object
	.size	CSWTCH.8, 3
CSWTCH.8:
	.byte	47
	.byte	26
	.byte	48
	.section	.rodata.sequence_note_c,"a"
	.align	2
	.type	sequence_note_c, %object
	.size	sequence_note_c, 16
sequence_note_c:
	.word	message_note_c5
	.word	message_delay_100
	.word	message_sound_off
	.word	0
