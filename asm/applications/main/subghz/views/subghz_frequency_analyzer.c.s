@ Main firmware build of applications/main/subghz/views/subghz_frequency_analyzer.c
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
	.file	"subghz_frequency_analyzer.c"
	.text
	.section	.rodata.subghz_frequency_analyzer_input.str1.1,"aMS",%progbits,1
@ Furi log format
.LC0:
	.ascii	"trigger = %.1f\000"
.LC1:
	.ascii	"frequency_analyzer\000"
	.global	__aeabi_f2d
	.section	.text.subghz_frequency_analyzer_input,"ax",%progbits
	.align	1
	.global	subghz_frequency_analyzer_input
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_frequency_analyzer_input, %function
subghz_frequency_analyzer_input:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, r8, lr}
	vpush.64	{d8}
	ldrb	r3, [r0, #4]	@ zero_extendqisi2
	cmp	r3, #5
	sub	sp, sp, #8
	mov	r5, r0
	mov	r4, r1
	beq	.L25
	ldrb	r2, [r0, #5]	@ zero_extendqisi2
	tst	r2, #251
	bne	.L3
	subs	r1, r3, #2
	cmp	r1, #1
	bhi	.L4
	ldr	r0, [r4, #4]
	bl	subghz_frequency_analyzer_worker_get_trigger_level
	ldrb	r3, [r5, #4]	@ zero_extendqisi2
	cmp	r3, #3
	vmov.f32	s15, #1.0e+0
	bne	.L5
	vsub.f32	s16, s0, s15
	vldr.32	s15, .L45
	vcmp.f32	s16, s15
	vmrs	APSR_nzcv, FPSCR
	it	mi
	vmovmi.f32	s16, s15
.L6:
	ldr	r0, [r4, #4]
	vmov.f32	s0, s16
	bl	subghz_frequency_analyzer_worker_set_trigger_level
	vmov	r0, s16
	bl	__aeabi_f2d
	ldr	r2, .L45+4
	strd	r0, [sp]
	ldr	r1, .L45+8
	movs	r0, #5
	bl	furi_log_print_format
.L7:
	ldr	r0, [r4]
	bl	view_get_model
	ldr	r3, [r4, #24]	@ float
	str	r3, [r0, #36]	@ float
	mov	r5, r0
	ldr	r0, [r4, #4]
	bl	subghz_frequency_analyzer_worker_get_trigger_level
	vstr.32	s0, [r5, #40]
	ldrb	r3, [r4, #21]	@ zero_extendqisi2
	strb	r3, [r5, #44]
	ldrb	r3, [r4, #29]	@ zero_extendqisi2
	strb	r3, [r5, #46]
	ldrb	r3, [r4, #30]	@ zero_extendqisi2
	strb	r3, [r5, #47]
	ldrb	r3, [r4, #28]	@ zero_extendqisi2
	strb	r3, [r5, #45]
	ldr	r0, [r4]
	movs	r1, #1
	bl	view_commit_model
	b	.L13
.L5:
	vadd.f32	s16, s0, s15
	vldr.32	s15, .L45+12
	vcmp.f32	s16, s15
	vmrs	APSR_nzcv, FPSCR
	it	gt
	vmovgt.f32	s16, s15
	b	.L6
.L3:
	ldrh	r1, [r0, #4]
	cbz	r1, .L8
.L9:
	subs	r2, r2, #2
	cmp	r2, #1
	bhi	.L13
	cmp	r3, #4
	bne	.L13
	ldr	r0, [r4]
	bl	view_get_model
	ldrb	r3, [r0, #47]	@ zero_extendqisi2
	ldr	r8, [r0, #4]
	ldrb	r1, [r0, #32]	@ zero_extendqisi2
	mov	r6, r0
	cmp	r3, #0
	beq	.L15
	cmp	r1, #0
	bne	.L16
	ldrb	r3, [r0, #45]	@ zero_extendqisi2
	add	r3, r0, r3, lsl #2
	ldr	r7, [r3, #12]
.L17:
	mov	r1, r7
	cbz	r7, .L44
	ldr	r0, [r4, #16]
	bl	subghz_txrx_radio_device_is_frequency_valid
	mov	r1, r0
	cbz	r0, .L44
	cmp	r7, r8
	bne	.L21
	ldr	r0, [r4]
	movs	r1, #0
	bl	view_commit_model
.L42:
	ldrb	r3, [r5, #5]	@ zero_extendqisi2
	cmp	r3, #3
	bne	.L13
.L22:
	ldrd	r3, r1, [r4, #8]
	movs	r0, #152
	blx	r3
	b	.L13
.L4:
	ldrh	r1, [r0, #4]
	cbnz	r1, .L10
.L8:
	ldrb	r3, [r4, #21]	@ zero_extendqisi2
	cbnz	r3, .L11
	movs	r3, #2
.L43:
	strb	r3, [r4, #21]
	b	.L7
.L11:
	subs	r3, r3, #1
	b	.L43
.L10:
	cmp	r3, #1
	bne	.L9
	ldrb	r2, [r4, #29]	@ zero_extendqisi2
	cmp	r2, #0
	ite	ne
	movne	r3, #1
	moveq	r3, #0
	strb	r3, [r4, #30]
	beq	.L13
	ldrb	r3, [r4, #28]	@ zero_extendqisi2
	adds	r3, r3, #1
	udiv	r1, r3, r2
	mls	r3, r2, r1, r3
	strb	r3, [r4, #28]
	b	.L7
.L15:
	cbnz	r1, .L16
.L44:
	ldr	r0, [r4]
.L40:
	bl	view_commit_model
	ldrb	r3, [r5, #5]	@ zero_extendqisi2
	cmp	r3, #3
	bne	.L13
	cmp	r8, #0
	bne	.L22
.L13:
	movs	r0, #1
.L2:
	add	sp, sp, #8
	@ sp needed
	vldm	sp!, {d8}
	pop	{r4, r5, r6, r7, r8, pc}
.L16:
	ldr	r1, [r6]
	ldr	r0, [r4, #4]
	bl	subghz_frequency_analyzer_get_nearest_frequency
	mov	r7, r0
	b	.L17
.L21:
	mov	r1, r7
	ldr	r0, [r4, #4]
	bl	subghz_frequency_analyzer_get_nearest_frequency
	mov	r1, r0
	ldr	r0, [r4]
	cmp	r1, #0
	beq	.L40
	ldr	r3, [r6, #4]
	cmp	r3, r1
	beq	.L24
	str	r1, [r6, #4]
	movs	r1, #0
	bl	view_commit_model
	ldrd	r3, r1, [r4, #8]
	movs	r0, #151
	blx	r3
	b	.L42
.L24:
	movs	r1, #0
	b	.L40
.L25:
	movs	r0, #0
	b	.L2
.L46:
	.align	2
.L45:
	.word	-1027473408
	.word	.LC0
	.word	.LC1
	.word	-1032847360
	.size	subghz_frequency_analyzer_input, .-subghz_frequency_analyzer_input
	.section	.text.subghz_frequency_analyzer_enter,"ax",%progbits
	.align	1
	.global	subghz_frequency_analyzer_enter
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_frequency_analyzer_enter, %function
subghz_frequency_analyzer_enter:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, r6, r7, lr}
	mov	r5, r0
	ldr	r0, [r0, #12]
	bl	subghz_frequency_analyzer_worker_alloc
	ldr	r1, .L48
	str	r0, [r5, #4]
	mov	r2, r5
	movs	r6, #0
	bl	subghz_frequency_analyzer_worker_set_pair_callback
	movs	r7, #0
	ldr	r0, [r5, #4]
	bl	subghz_frequency_analyzer_worker_start
	ldr	r0, [r5]
	str	r7, [r5, #24]	@ float
	strh	r6, [r5, #28]	@ movhi
	strb	r6, [r5, #30]
	bl	view_get_model
	ldr	r3, .L48+4
	strb	r6, [r0, #45]
	strh	r6, [r0, #46]	@ movhi
	str	r6, [r0, #28]
	strd	r6, r6, [r0]
	strd	r6, r6, [r0, #12]
	strd	r6, r6, [r0, #20]
	mov	r4, r0
	str	r7, [r0, #36]	@ float
	str	r7, [r0, #8]	@ float
	str	r3, [r0, #40]	@ float
	ldr	r0, [r5, #16]
	bl	subghz_txrx_radio_device_get
	subs	r0, r0, #1
	it	ne
	movne	r0, #1
	strb	r0, [r4, #48]
	movs	r1, #1
	ldr	r0, [r5]
	pop	{r3, r4, r5, r6, r7, lr}
	b	view_commit_model
.L49:
	.align	2
.L48:
	.word	subghz_frequency_analyzer_pair_callback
	.word	-1027473408
	.size	subghz_frequency_analyzer_enter, .-subghz_frequency_analyzer_enter
	.section	.rodata.subghz_frequency_analyzer_exit.str1.1,"aMS",%progbits,1
.LC2:
	.ascii	"notification\000"
	.section	.text.subghz_frequency_analyzer_exit,"ax",%progbits
	.align	1
	.global	subghz_frequency_analyzer_exit
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_frequency_analyzer_exit, %function
subghz_frequency_analyzer_exit:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	mov	r4, r0
	ldr	r0, [r0, #4]
	bl	subghz_frequency_analyzer_worker_is_running
	cbz	r0, .L51
	ldr	r0, [r4, #4]
	bl	subghz_frequency_analyzer_worker_stop
.L51:
	ldr	r0, [r4, #4]
	bl	subghz_frequency_analyzer_worker_free
	pop	{r4, lr}
	ldr	r0, .L55
	b	furi_record_close
.L56:
	.align	2
.L55:
	.word	.LC2
	.size	subghz_frequency_analyzer_exit, .-subghz_frequency_analyzer_exit
	.section	.text.subghz_frequency_analyzer_set_callback,"ax",%progbits
	.align	1
	.global	subghz_frequency_analyzer_set_callback
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_frequency_analyzer_set_callback, %function
subghz_frequency_analyzer_set_callback:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	strd	r1, r2, [r0, #8]
	bx	lr
	.size	subghz_frequency_analyzer_set_callback, .-subghz_frequency_analyzer_set_callback
	.section	.text.subghz_frequency_analyzer_draw_rssi,"ax",%progbits
	.align	1
	.global	subghz_frequency_analyzer_draw_rssi
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_frequency_analyzer_draw_rssi, %function
subghz_frequency_analyzer_draw_rssi:
	@ args = 0, pretend = 0, frame = 8
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, r8, r9, r10, lr}
	vpush.64	{d8, d9, d10}
	vmov.f32	s16, s1
	sub	sp, sp, #16
	vldr.32	s1, .L75
	vldr.32	s20, .L75+4
	vldr.32	s19, .L75+8
	mov	r6, r0
	vmov.f32	s17, s0
	vmov.f32	s18, s2
	mov	r8, r1
	mov	r5, r2
	bl	float_is_equal
	mov	r4, r0
	cmp	r0, #0
	beq	.L59
.L65:
	vldr.32	s1, .L75
	vmov.f32	s0, s16
	bl	float_is_equal
	adds	r4, r5, #3
	cbnz	r0, .L60
	vldr.32	s15, .L75+12
	str	r4, [sp]
	vcmp.f32	s16, s15
	vmrs	APSR_nzcv, FPSCR
	it	gt
	vmovgt.f32	s16, s15
	vadd.f32	s16, s16, s20
	vdiv.f32	s15, s16, s19
	vcvt.s32.f32	s15, s15
	vmov	r3, s15	@ int
	adds	r2, r3, #1
	cmp	r2, #0
	mov	r0, r2
	it	lt
	addlt	r0, r3, #4
	asrs	r0, r0, #2
	adds	r0, r0, #3
	add	r3, r8, r3, lsl #1
	subs	r2, r2, r0
	adds	r3, r3, #1
	subs	r2, r5, r2
	mov	r1, r3
	mov	r0, r6
	bl	canvas_draw_line
.L60:
	vadd.f32	s18, s18, s20
	vmov	s15, r8	@ int
	vdiv.f32	s13, s18, s19
	adds	r2, r5, #4
	mov	r0, r6
	vcvt.f32.u32	s15, s15
	vmov.f32	s14, #2.0e+0
	vfma.f32	s15, s13, s14
	vcvt.u32.f32	s15, s15
	vstr.32	s15, [sp, #12]	@ int
	ldrb	r7, [sp, #12]	@ zero_extendqisi2
	mov	r1, r7
	bl	canvas_draw_dot
	adds	r2, r5, #5
	str	r2, [sp]
	adds	r3, r7, #1
	subs	r1, r7, #1
	mov	r0, r6
	bl	canvas_draw_line
	vmov	s15, r8	@ int
	vldr.32	s14, .L75+16
	str	r4, [sp]
	vcvt.f32.s32	s15, s15
	mov	r2, r4
	vadd.f32	s15, s15, s14
	mov	r1, r8
	vcvt.s32.f32	s15, s15
	mov	r0, r6
	vmov	r3, s15	@ int
	bl	canvas_draw_line
	add	sp, sp, #16
	@ sp needed
	vldm	sp!, {d8-d10}
	pop	{r4, r5, r6, r7, r8, r9, r10, pc}
.L59:
	vldr.32	s15, .L75+12
	vcmp.f32	s17, s15
	vmrs	APSR_nzcv, FPSCR
	it	gt
	vmovgt.f32	s17, s15
	vadd.f32	s17, s17, s20
	mov	r7, r0
	vdiv.f32	s15, s17, s19
	add	r10, r5, #4
	vcvt.u32.f32	s15, s15
	vstr.32	s15, [sp, #12]	@ int
	ldrb	r9, [sp, #12]	@ zero_extendqisi2
.L64:
	mov	r1, r4
	adds	r4, r4, #1
	lsls	r3, r4, #30
	beq	.L63
	adds	r7, r7, #1
	uxtb	r7, r7
	str	r7, [sp]
	movs	r3, #2
	sub	r2, r10, r7
	add	r1, r8, r1, lsl #1
	mov	r0, r6
	bl	canvas_draw_box
.L63:
	cmp	r4, r9
	bls	.L64
	b	.L65
.L76:
	.align	2
.L75:
	.word	0
	.word	1120010240
	.word	1075000115
	.word	-1032847360
	.word	1107341846
	.size	subghz_frequency_analyzer_draw_rssi, .-subghz_frequency_analyzer_draw_rssi
	.section	.rodata.subghz_frequency_analyzer_draw.str1.1,"aMS",%progbits,1
.LC3:
	.ascii	"Frequency Analyzer\000"
.LC4:
	.ascii	"RSSI\000"
.LC5:
	.ascii	"%03ld.%03ld\000"
.LC6:
	.ascii	"---.---\000"
.LC7:
	.ascii	"x%d\000"
.LC8:
	.ascii	"MHz\000"
.LC9:
	.ascii	"T-\000"
.LC10:
	.ascii	"+T\000"
	.section	.text.subghz_frequency_analyzer_draw,"ax",%progbits
	.align	1
	.global	subghz_frequency_analyzer_draw
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_frequency_analyzer_draw, %function
subghz_frequency_analyzer_draw:
	@ args = 0, pretend = 0, frame = 144
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, r8, r9, r10, fp, lr}
	movs	r6, #0
	sub	sp, sp, #156
	mov	r4, r0
	mov	r5, r1
	movs	r2, #60
	mov	r1, r6
	add	r0, sp, #28
	str	r6, [sp, #24]
	bl	memset
	movs	r1, #1
	mov	r0, r4
	bl	canvas_set_color
	movs	r1, #1
	mov	r0, r4
	bl	canvas_set_font
	ldr	r3, .L101
	movs	r2, #7
	movs	r1, #20
	mov	r0, r4
	bl	canvas_draw_str
	ldr	r3, .L101+4
	movs	r2, #62
	movs	r1, #33
	mov	r0, r4
	bl	canvas_draw_str
	vldr.32	s2, [r5, #40]
	vldr.32	s1, [r5, #36]
	vldr.32	s0, [r5, #8]
	movs	r2, #57
	movs	r1, #56
	mov	r0, r4
	bl	subghz_frequency_analyzer_draw_rssi
	movs	r2, #60
	mov	r1, r6
	add	r0, sp, #92
	str	r6, [sp, #88]
	bl	memset
	movs	r1, #1
	mov	r0, r4
	bl	canvas_set_font
	ldrb	r3, [r5, #47]	@ zero_extendqisi2
	cbz	r3, .L91
	ldrb	r8, [r5, #46]	@ zero_extendqisi2
	subs	r3, r8, r6
	it	ne
	movne	r3, #1
.L91:
	movs	r7, #0
	str	r3, [sp, #12]
	add	r8, r5, #27
	add	fp, r5, #8
	mov	r9, r7
.L85:
	add	r6, r9, r9, lsl #2
	uxtb	r3, r7
	add	r6, r9, r6, lsl #1
	str	r3, [sp, #20]
	ldr	r2, [fp, #4]!
	lsls	r3, r7, #31
	add	r6, r6, #37
	it	mi
	addmi	r9, r9, #1
	uxtb	r6, r6
	itte	mi
	uxtbmi	r9, r9
	movmi	r10, #66
	movpl	r10, #2
	cmp	r2, #0
	beq	.L80
	mov	r1, #1000
	ldr	r3, .L101+8
	udiv	r3, r2, r3
	udiv	r2, r2, r1
	udiv	ip, r2, r1
	mls	r2, r1, ip, r2
	udiv	r0, r3, r1
	str	r2, [sp]
	mls	r3, r1, r0, r3
	ldr	r2, .L101+12
	movs	r1, #64
	add	r0, sp, #88
	bl	snprintf
	add	r3, sp, #88
.L97:
	mov	r2, r6
	mov	r1, r10
	mov	r0, r4
	bl	canvas_draw_str
	ldrb	r3, [r8, #1]!	@ zero_extendqisi2
	add	r2, r10, #41
	str	r2, [sp, #16]
	cmp	r3, #0
	beq	.L82
	ldr	r2, .L101+16
	movs	r1, #64
	add	r0, sp, #88
	bl	snprintf
	add	r3, sp, #88
.L98:
	ldr	r1, [sp, #16]
	mov	r2, r6
	mov	r0, r4
	bl	canvas_draw_str
	ldr	r3, [sp, #12]
	cbz	r3, .L84
	ldrb	r3, [r5, #45]	@ zero_extendqisi2
	ldr	r2, [sp, #20]
	cmp	r3, r2
	bne	.L84
	movs	r3, #11
	str	r3, [sp]
	sub	r2, r6, #9
	movs	r3, #63
	sub	r1, r10, #2
	mov	r0, r4
	bl	elements_frame
.L84:
	adds	r7, r7, #1
	cmp	r7, #4
	bne	.L85
	movs	r1, #3
	mov	r0, r4
	bl	canvas_set_font
	mov	r1, #1000
	ldr	r2, [r5]
	ldr	r3, .L101+8
	udiv	r3, r2, r3
	udiv	r2, r2, r1
	udiv	r6, r2, r1
	mls	r2, r1, r6, r2
	udiv	r0, r3, r1
	str	r2, [sp]
	mls	r3, r1, r0, r3
	ldr	r2, .L101+12
	movs	r1, #64
	add	r0, sp, #24
	bl	snprintf
	ldrb	r3, [r5, #32]	@ zero_extendqisi2
	cmp	r3, #0
	beq	.L86
	movs	r3, #19
	str	r3, [sp]
	mov	r1, r7
	movs	r3, #121
	movs	r2, #10
	mov	r0, r4
	bl	canvas_draw_box
	movs	r1, #0
.L99:
	mov	r0, r4
	bl	canvas_set_color
	add	r3, sp, #24
	movs	r2, #26
	movs	r1, #8
	mov	r0, r4
	bl	canvas_draw_str
	ldr	r3, .L101+20
	movs	r2, #15
	movs	r1, #96
	mov	r0, r4
	bl	canvas_draw_icon
	movs	r1, #1
	mov	r0, r4
	bl	canvas_set_color
	movs	r1, #1
	mov	r0, r4
	bl	canvas_set_font
	ldrb	r5, [r5, #44]	@ zero_extendqisi2
	cmp	r5, #1
	beq	.L88
	cmp	r5, #2
	beq	.L89
	cbnz	r5, .L90
	ldr	r3, .L101+24
.L100:
	movs	r2, #1
	movs	r1, #119
	mov	r0, r4
	bl	canvas_draw_icon
.L90:
	mov	r0, r4
	movs	r1, #1
	bl	canvas_set_font
	mov	r0, r4
	ldr	r1, .L101+28
	bl	elements_button_left
	ldr	r1, .L101+32
	mov	r0, r4
	bl	elements_button_right
	add	sp, sp, #156
	@ sp needed
	pop	{r4, r5, r6, r7, r8, r9, r10, fp, pc}
.L80:
	ldr	r3, .L101+36
	b	.L97
.L82:
	ldr	r3, .L101+40
	b	.L98
.L86:
	movs	r1, #1
	b	.L99
.L88:
	ldr	r3, .L101+44
	b	.L100
.L89:
	ldr	r3, .L101+44
	movs	r2, #1
	mov	r0, r4
	movs	r1, #119
	bl	canvas_draw_icon
	mov	r0, r4
	movs	r1, #0
	bl	canvas_set_color
	movs	r3, #6
	str	r3, [sp]
	mov	r0, r4
	mov	r3, r5
	movs	r2, #1
	movs	r1, #123
	bl	canvas_draw_box
	movs	r1, #1
	mov	r0, r4
	bl	canvas_set_color
	b	.L90
.L102:
	.align	2
.L101:
	.word	.LC3
	.word	.LC4
	.word	1000000
	.word	.LC5
	.word	.LC7
	.word	I_MHz_25x11
	.word	I_Volup_8x6
	.word	.LC9
	.word	.LC10
	.word	.LC6
	.word	.LC8
	.word	I_Voldwn_6x6
	.size	subghz_frequency_analyzer_draw, .-subghz_frequency_analyzer_draw
	.section	.text.round_int,"ax",%progbits
	.align	1
	.global	round_int
	.syntax unified
	.thumb
	.thumb_func
	.type	round_int, %function
round_int:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, lr}
	mov	r3, r1
	movs	r2, #10
.L104:
	subs	r3, r3, #1
	uxtb	r3, r3
	cmp	r3, #255
	bne	.L106
	movs	r3, #10
.L107:
	subs	r1, r1, #1
	uxtb	r1, r1
	cmp	r1, #255
	bne	.L108
	pop	{r4, r5, pc}
.L106:
	udiv	r4, r0, r2
	mls	r5, r2, r4, r0
	cmp	r5, #4
	mov	r0, r4
	it	hi
	addhi	r0, r0, #1
	b	.L104
.L108:
	muls	r0, r3, r0
	b	.L107
	.size	round_int, .-round_int
	.section	.rodata.subghz_frequency_analyzer_pair_callback.str1.1,"aMS",%progbits,1
@ Furi log format
.LC11:
	.ascii	"rssi = %.2f, frequency = %ld Hz\000"
	.section	.text.subghz_frequency_analyzer_pair_callback,"ax",%progbits
	.align	1
	.global	subghz_frequency_analyzer_pair_callback
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_frequency_analyzer_pair_callback, %function
subghz_frequency_analyzer_pair_callback:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, r8, r9, r10, fp, lr}
	vpush.64	{d8}
	vldr.32	s1, .L162
	sub	sp, sp, #20
	mov	r5, r0
	mov	r7, r1
	vmov.f32	s16, s0
	mov	r8, r2
	bl	float_is_equal
	cmp	r0, #0
	beq	.L110
	ldrb	r3, [r5, #20]	@ zero_extendqisi2
	cmp	r3, #0
	beq	.L110
	ldr	r3, [r5, #8]
	cbz	r3, .L111
	ldr	r1, [r5, #12]
	movs	r0, #117
	blx	r3
.L111:
	movs	r3, #1
	strb	r3, [r5, #30]
	ldr	r0, [r5]
	ldrb	r6, [r5, #29]	@ zero_extendqisi2
	bl	view_get_model
	mov	r9, r0
	mov	r4, r0
	ldr	r1, [r9], #8
	ldr	r0, [r5, #4]
	bl	subghz_frequency_analyzer_get_nearest_frequency
	movs	r3, #0
.L118:
	ldr	r2, [r9, #4]!
	cmp	r2, r0
	bne	.L112
	cbz	r0, .L113
	adds	r2, r4, r3
	ldrb	r1, [r2, #28]	@ zero_extendqisi2
	cbnz	r1, .L114
	movs	r1, #1
	strb	r1, [r2, #28]
.L114:
	ldrb	r1, [r2, #28]	@ zero_extendqisi2
	adds	r1, r1, #1
	strb	r1, [r2, #28]
.L113:
	cbz	r3, .L115
	adds	r2, r4, r3
	add	r9, r4, #28
	ldrb	r10, [r2, #28]	@ zero_extendqisi2
	add	lr, r4, #32
	movs	r2, #3
	mov	ip, #0
.L117:
	cmp	r3, r2
	it	eq
	addeq	ip, ip, #1
	sub	r1, r2, ip
	add	fp, r4, r1, lsl #2
	add	r1, r1, r4
	ldr	fp, [fp, #12]
	str	fp, [r9, #-4]!
	subs	r2, r2, #1
	ldrb	r1, [r1, #28]	@ zero_extendqisi2
	strb	r1, [lr, #-1]!
	bne	.L117
	str	r0, [r4, #12]
	strb	r10, [r4, #28]
.L115:
	cmp	r6, #3
	bhi	.L119
	ldr	r3, [r4, #12]
	cmp	r3, #0
	ldr	r3, [r4, #16]
	it	ne
	movne	r6, #1
	cmp	r3, #0
	ldr	r3, [r4, #20]
	it	ne
	movne	r6, #2
	cmp	r3, #0
	ldr	r3, [r4, #24]
	it	ne
	movne	r6, #3
	cmp	r3, #0
	it	ne
	movne	r6, #4
.L119:
	ldr	r0, [r5]
	movs	r1, #0
	bl	view_commit_model
	strb	r6, [r5, #29]
.L126:
	vldr.32	s15, [r5, #24]
	vcmpe.f32	s15, s16
	vmrs	APSR_nzcv, FPSCR
	bhi	.L128
	cbz	r7, .L128
	vstr.32	s16, [r5, #24]
.L128:
	vldr.32	s1, .L162
	vmov.f32	s0, s16
	bl	float_is_equal
	eor	r0, r0, #1
	strb	r0, [r5, #20]
	ldr	r0, [r5]
	bl	view_get_model
	ldr	r3, [r5, #24]	@ float
	vstr.32	s16, [r0, #8]
	mov	r4, r0
	str	r3, [r0, #36]	@ float
	str	r7, [r0]
	strb	r8, [r0, #32]
	ldr	r0, [r5, #4]
	bl	subghz_frequency_analyzer_worker_get_trigger_level
	vstr.32	s0, [r4, #40]
	ldrb	r3, [r5, #21]	@ zero_extendqisi2
	strb	r3, [r4, #44]
	ldrb	r3, [r5, #29]	@ zero_extendqisi2
	strb	r3, [r4, #46]
	ldrb	r3, [r5, #30]	@ zero_extendqisi2
	strb	r3, [r4, #47]
	ldrb	r3, [r5, #28]	@ zero_extendqisi2
	strb	r3, [r4, #45]
	ldr	r0, [r5]
	movs	r1, #1
	add	sp, sp, #20
	@ sp needed
	vldm	sp!, {d8}
	pop	{r4, r5, r6, r7, r8, r9, r10, fp, lr}
	b	view_commit_model
.L112:
	adds	r3, r3, #1
	cmp	r3, #4
	bne	.L118
	ldr	r3, [r4, #20]
	str	r3, [r4, #24]
	ldr	r3, [r4, #16]
	str	r3, [r4, #20]
	ldr	r3, [r4, #12]
	strd	r0, r3, [r4, #12]
	ldrb	r3, [r4, #30]	@ zero_extendqisi2
	strb	r3, [r4, #31]
	ldrb	r3, [r4, #29]	@ zero_extendqisi2
	strb	r3, [r4, #30]
	ldrb	r3, [r4, #28]	@ zero_extendqisi2
	strb	r3, [r4, #29]
	movs	r3, #0
	strb	r3, [r4, #28]
	b	.L115
.L110:
	vldr.32	s1, .L162
	vmov.f32	s0, s16
	bl	float_is_equal
	cmp	r0, #0
	bne	.L126
	ldrb	r3, [r5, #20]	@ zero_extendqisi2
	cmp	r3, #0
	bne	.L126
	vmov	r0, s16
	str	r7, [sp, #8]
	bl	__aeabi_f2d
	ldr	r2, .L162+4
	strd	r0, [sp]
	ldr	r1, .L162+8
	movs	r0, #4
	bl	furi_log_print_format
	ldr	r3, [r5, #8]
	vstr.32	s16, [r5, #24]
	cbz	r3, .L127
	ldr	r1, [r5, #12]
	movs	r0, #116
	blx	r3
.L127:
	mov	r0, r7
	movs	r1, #3
	bl	round_int
	mov	r7, r0
	b	.L126
.L163:
	.align	2
.L162:
	.word	0
	.word	.LC11
	.word	.LC1
	.size	subghz_frequency_analyzer_pair_callback, .-subghz_frequency_analyzer_pair_callback
	.section	.text.subghz_frequency_analyzer_alloc,"ax",%progbits
	.align	1
	.global	subghz_frequency_analyzer_alloc
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_frequency_analyzer_alloc, %function
subghz_frequency_analyzer_alloc:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, lr}
	mov	r5, r0
	movs	r0, #32
	bl	malloc
	movs	r6, #2
	strb	r6, [r0, #21]
	mov	r4, r0
	bl	view_alloc
	movs	r2, #52
	str	r0, [r4]
	mov	r1, r6
	bl	view_allocate_model
	ldr	r0, [r4]
	mov	r1, r4
	bl	view_set_context
	ldr	r0, [r4]
	ldr	r1, .L165
	bl	view_set_draw_callback
	ldr	r0, [r4]
	ldr	r1, .L165+4
	bl	view_set_input_callback
	ldr	r0, [r4]
	ldr	r1, .L165+8
	bl	view_set_enter_callback
	ldr	r0, [r4]
	ldr	r1, .L165+12
	bl	view_set_exit_callback
	str	r5, [r4, #16]
	mov	r0, r4
	pop	{r4, r5, r6, pc}
.L166:
	.align	2
.L165:
	.word	subghz_frequency_analyzer_draw
	.word	subghz_frequency_analyzer_input
	.word	subghz_frequency_analyzer_enter
	.word	subghz_frequency_analyzer_exit
	.size	subghz_frequency_analyzer_alloc, .-subghz_frequency_analyzer_alloc
	.section	.text.subghz_frequency_analyzer_free,"ax",%progbits
	.align	1
	.global	subghz_frequency_analyzer_free
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_frequency_analyzer_free, %function
subghz_frequency_analyzer_free:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	mov	r4, r0
	ldr	r0, [r0]
	bl	view_free
	mov	r0, r4
	pop	{r4, lr}
	b	free
	.size	subghz_frequency_analyzer_free, .-subghz_frequency_analyzer_free
	.section	.text.subghz_frequency_analyzer_get_frequency_to_save,"ax",%progbits
	.align	1
	.global	subghz_frequency_analyzer_get_frequency_to_save
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_frequency_analyzer_get_frequency_to_save, %function
subghz_frequency_analyzer_get_frequency_to_save:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, lr}
	mov	r4, r0
	ldr	r0, [r0]
	bl	view_get_model
	ldr	r5, [r0, #4]
	ldr	r0, [r4]
	movs	r1, #0
	bl	view_commit_model
	mov	r0, r5
	pop	{r3, r4, r5, pc}
	.size	subghz_frequency_analyzer_get_frequency_to_save, .-subghz_frequency_analyzer_get_frequency_to_save
	.section	.text.subghz_frequency_analyzer_feedback_level,"ax",%progbits
	.align	1
	.global	subghz_frequency_analyzer_feedback_level
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_frequency_analyzer_feedback_level, %function
subghz_frequency_analyzer_feedback_level:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	mov	r4, r0
	cbz	r2, .L171
	strb	r1, [r0, #21]
	ldr	r0, [r0]
	bl	view_get_model
	ldrb	r3, [r4, #21]	@ zero_extendqisi2
	strb	r3, [r0, #44]
	ldr	r0, [r4]
	movs	r1, #1
	bl	view_commit_model
.L171:
	ldrb	r0, [r4, #21]	@ zero_extendqisi2
	pop	{r4, pc}
	.size	subghz_frequency_analyzer_feedback_level, .-subghz_frequency_analyzer_feedback_level
	.section	.text.subghz_frequency_analyzer_get_trigger_level,"ax",%progbits
	.align	1
	.global	subghz_frequency_analyzer_get_trigger_level
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_frequency_analyzer_get_trigger_level, %function
subghz_frequency_analyzer_get_trigger_level:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	ldr	r0, [r0, #4]
	b	subghz_frequency_analyzer_worker_get_trigger_level
	.size	subghz_frequency_analyzer_get_trigger_level, .-subghz_frequency_analyzer_get_trigger_level
@ The same code is also used as:
	.global	bubble_animation_view_set_interact_callback
	.thumb_set	bubble_animation_view_set_interact_callback, subghz_frequency_analyzer_set_callback
	.global	one_shot_view_set_interact_callback
	.thumb_set	one_shot_view_set_interact_callback, subghz_frequency_analyzer_set_callback
	.global	desktop_view_pin_timeout_set_callback
	.thumb_set	desktop_view_pin_timeout_set_callback, subghz_frequency_analyzer_set_callback
	.global	desktop_main_free
	.thumb_set	desktop_main_free, subghz_frequency_analyzer_free
	.global	desktop_view_slideshow_free
	.thumb_set	desktop_view_slideshow_free, subghz_frequency_analyzer_free
	.global	power_off_free
	.thumb_set	power_off_free, subghz_frequency_analyzer_free
	.global	power_unplug_usb_free
	.thumb_set	power_unplug_usb_free, subghz_frequency_analyzer_free
