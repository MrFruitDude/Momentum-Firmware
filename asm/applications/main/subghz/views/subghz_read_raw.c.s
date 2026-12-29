@ Main firmware build of applications/main/subghz/views/subghz_read_raw.c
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
	.file	"subghz_read_raw.c"
	.text
	.section	.text.subghz_read_raw_tab_sin,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_read_raw_tab_sin, %function
subghz_read_raw_tab_sin:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	lsls	r1, r0, #25
	ite	mi
	mvnmi	r3, r0
	andpl	r3, r0, #63
	ldr	r2, .L5
	it	mi
	andmi	r3, r3, #63
	ldrb	r3, [r2, r3]	@ zero_extendqisi2
	lsls	r2, r0, #24
	itt	mi
	rsbmi	r3, r3, #0
	uxtbmi	r3, r3
	sxtb	r0, r3
	bx	lr
.L6:
	.align	2
.L5:
	.word	tab_sin.0
	.size	subghz_read_raw_tab_sin, .-subghz_read_raw_tab_sin
	.section	.text.subghz_read_raw_enter,"ax",%progbits
	.align	1
	.global	subghz_read_raw_enter
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_read_raw_enter, %function
subghz_read_raw_enter:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	bx	lr
	.size	subghz_read_raw_enter, .-subghz_read_raw_enter
	.section	.text.subghz_read_raw_exit,"ax",%progbits
	.align	1
	.global	subghz_read_raw_exit
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_read_raw_exit, %function
subghz_read_raw_exit:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, lr}
	mov	r4, r0
	ldr	r0, [r0]
	bl	view_get_model
	ldrb	r3, [r0, #24]	@ zero_extendqisi2
	cmp	r3, #1
	mov	r5, r0
	bls	.L9
	cmp	r3, #5
	beq	.L9
	ldrd	r3, r1, [r4, #4]
	movs	r0, #138
	blx	r3
	movs	r3, #0
	strb	r3, [r5, #24]
.L9:
	ldr	r0, [r4]
	movs	r1, #1
	pop	{r3, r4, r5, lr}
	b	view_commit_model
	.size	subghz_read_raw_exit, .-subghz_read_raw_exit
	.section	.rodata.subghz_read_raw_input.str1.1,"aMS",%progbits,1
.LC0:
	.ascii	"0 spl.\000"
	.section	.text.subghz_read_raw_input,"ax",%progbits
	.align	1
	.global	subghz_read_raw_input
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_read_raw_input, %function
subghz_read_raw_input:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, lr}
	ldrb	r3, [r0, #4]	@ zero_extendqisi2
	cmp	r3, #4
	mov	r4, r1
	bne	.L14
	ldrb	r3, [r0, #5]	@ zero_extendqisi2
	subs	r3, r3, #3
	cmp	r3, #1
	bls	.L47
.L14:
	ldrh	r3, [r0, #4]
	cmp	r3, #4
	bne	.L16
	ldr	r0, [r4]
	bl	view_get_model
	ldrb	r3, [r0, #24]	@ zero_extendqisi2
	subs	r3, r3, #1
	mov	r5, r0
	cmp	r3, #5
	bhi	.L17
	tbb	[pc, r3]
.L19:
	.byte	(.L22-.L19)/2
	.byte	(.L17-.L19)/2
	.byte	(.L21-.L19)/2
	.byte	(.L17-.L19)/2
	.byte	(.L20-.L19)/2
	.byte	(.L18-.L19)/2
	.p2align 1
.L22:
	ldrd	r3, r1, [r4, #4]
	movs	r0, #142
	blx	r3
	movs	r3, #4
.L55:
	strb	r3, [r5, #24]
	b	.L46
.L21:
	movs	r3, #4
.L49:
	strb	r3, [r5, #24]
.L17:
	movs	r1, #0
.L24:
	ldr	r0, [r4]
	bl	view_commit_model
.L26:
	movs	r0, #1
.L15:
	pop	{r4, r5, r6, pc}
.L20:
	ldrd	r3, r1, [r4, #4]
	movs	r0, #142
	blx	r3
	movs	r3, #7
	b	.L55
.L18:
	movs	r3, #7
	b	.L49
.L16:
	cmp	r3, #260
	beq	.L25
	subw	r2, r3, #514
	cmp	r2, #3
	bhi	.L26
	subw	r3, r3, #515
	ldr	r0, [r4]
	cmp	r3, #2
	bhi	.L27
	tbb	[pc, r3]
.L29:
	.byte	(.L31-.L29)/2
	.byte	(.L30-.L29)/2
	.byte	(.L28-.L29)/2
	.p2align 1
.L25:
	ldr	r0, [r4]
	bl	view_get_model
	ldrb	r3, [r0, #24]	@ zero_extendqisi2
	cmp	r3, #4
	bne	.L32
	movs	r3, #3
.L53:
	strb	r3, [r0, #24]
	b	.L17
.L32:
	cmp	r3, #7
	bne	.L17
	movs	r3, #6
	b	.L53
.L28:
	bl	view_get_model
	ldrb	r2, [r0, #24]	@ zero_extendqisi2
	ldr	r3, [r4, #4]
	subs	r2, r2, #2
	mov	r5, r0
	cmp	r2, #4
	bhi	.L34
	tbb	[pc, r2]
.L36:
	.byte	(.L57-.L36)/2
	.byte	(.L38-.L36)/2
	.byte	(.L34-.L36)/2
	.byte	(.L34-.L36)/2
	.byte	(.L35-.L36)/2
	.p2align 1
.L35:
	ldr	r1, [r4, #8]
	movs	r0, #145
	blx	r3
	movs	r3, #5
	b	.L55
.L38:
	ldr	r1, [r4, #8]
	movs	r0, #145
.L56:
	blx	r3
	movs	r3, #1
	b	.L55
.L34:
	ldr	r1, [r4, #8]
	movs	r0, #137
.L52:
	blx	r3
.L46:
	movs	r1, #1
	b	.L24
.L31:
	bl	view_get_model
	ldrb	r2, [r0, #25]	@ zero_extendqisi2
	mov	r5, r0
	cmp	r2, #0
	bne	.L46
	ldrb	r3, [r0, #24]	@ zero_extendqisi2
	cbnz	r3, .L42
	ldrd	r3, r1, [r4, #4]
	movs	r0, #140
	b	.L52
.L42:
	and	r3, r3, #251
	cmp	r3, #1
	bne	.L46
	strb	r3, [r0, #32]
	ldr	r1, .L58
	strb	r2, [r0, #24]
	strb	r2, [r0, #21]
	strb	r2, [r0, #22]
	ldr	r0, [r0, #8]
	bl	furi_string_set_str
	ldr	r0, [r5, #12]
	bl	furi_string_reset
	ldrd	r3, r1, [r4, #4]
	movs	r0, #141
	b	.L52
.L27:
	bl	view_get_model
	ldrb	r3, [r0, #25]	@ zero_extendqisi2
	cmp	r3, #0
	bne	.L46
	ldrb	r3, [r0, #24]	@ zero_extendqisi2
	cmp	r3, #1
	bne	.L44
	ldrd	r3, r1, [r4, #4]
	movs	r0, #144
	b	.L52
.L44:
	cmp	r3, #5
	bne	.L46
	ldrd	r3, r1, [r4, #4]
	movs	r0, #146
	b	.L52
.L30:
	bl	view_get_model
	ldrb	r6, [r0, #24]	@ zero_extendqisi2
	mov	r5, r0
	cbnz	r6, .L45
	ldrd	r3, r1, [r4, #4]
	movs	r0, #139
	blx	r3
	movs	r3, #2
	strb	r3, [r5, #24]
	strb	r6, [r5, #22]
	strb	r6, [r5, #21]
	b	.L46
.L45:
	cmp	r6, #2
	bne	.L46
	ldr	r3, [r4, #4]
.L57:
	ldr	r1, [r4, #8]
	movs	r0, #138
	b	.L56
.L47:
	movs	r0, #0
	b	.L15
.L59:
	.align	2
.L58:
	.word	.LC0
	.size	subghz_read_raw_input, .-subghz_read_raw_input
	.section	.text.subghz_read_raw_set_callback,"ax",%progbits
	.align	1
	.global	subghz_read_raw_set_callback
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_read_raw_set_callback, %function
subghz_read_raw_set_callback:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	strd	r1, r2, [r0, #4]
	bx	lr
	.size	subghz_read_raw_set_callback, .-subghz_read_raw_set_callback
	.section	.text.subghz_read_raw_add_data_statusbar,"ax",%progbits
	.align	1
	.global	subghz_read_raw_add_data_statusbar
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_read_raw_add_data_statusbar, %function
subghz_read_raw_add_data_statusbar:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, r6, r7, lr}
	mov	r4, r0
	ldr	r0, [r0]
	mov	r6, r2
	mov	r7, r1
	bl	view_get_model
	mov	r5, r0
	mov	r1, r7
	ldr	r0, [r0]
	bl	furi_string_set_str
	ldr	r0, [r5, #4]
	mov	r1, r6
	bl	furi_string_set_str
	ldr	r0, [r4]
	movs	r1, #1
	pop	{r3, r4, r5, r6, r7, lr}
	b	view_commit_model
	.size	subghz_read_raw_add_data_statusbar, .-subghz_read_raw_add_data_statusbar
	.section	.text.subghz_read_raw_set_radio_device_type,"ax",%progbits
	.align	1
	.global	subghz_read_raw_set_radio_device_type
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_read_raw_set_radio_device_type, %function
subghz_read_raw_set_radio_device_type:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, lr}
	mov	r4, r0
	ldr	r0, [r0]
	mov	r5, r1
	bl	view_get_model
	strb	r5, [r0, #33]
	ldr	r0, [r4]
	movs	r1, #1
	pop	{r3, r4, r5, lr}
	b	view_commit_model
	.size	subghz_read_raw_set_radio_device_type, .-subghz_read_raw_set_radio_device_type
	.section	.text.subghz_read_raw_add_data_rssi,"ax",%progbits
	.align	1
	.global	subghz_read_raw_add_data_rssi
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_read_raw_add_data_rssi, %function
subghz_read_raw_add_data_rssi:
	@ args = 0, pretend = 0, frame = 8
	@ frame_needed = 0, uses_anonymous_args = 0
	vldr.32	s15, .L69
	vcmpe.f32	s0, s15
	vmrs	APSR_nzcv, FPSCR
	ittt	pl
	vldrpl.32	s15, .L69+4
	vldrpl.32	s14, .L69+8
	vaddpl.f32	s0, s0, s15
	push	{r0, r1, r4, r5, r6, lr}
	it	pl
	vdivpl.f32	s15, s0, s14
	mov	r5, r0
	ldr	r0, [r0]
	it	mi
	movmi	r4, #0
	mov	r6, r1
	ittt	pl
	vcvtpl.u32.f32	s15, s15
	vstrpl.32	s15, [sp, #4]	@ int
	ldrbpl	r4, [sp, #4]	@ zero_extendqisi2
	bl	view_get_model
	ldr	r2, [r0, #16]
	ldrb	r3, [r0, #22]	@ zero_extendqisi2
	strb	r4, [r0, #20]
	cbz	r6, .L65
	adds	r1, r3, #1
	strb	r1, [r0, #22]
.L65:
	strb	r4, [r2, r3]
	ldrb	r3, [r0, #22]	@ zero_extendqisi2
	cmp	r3, #99
	itttt	hi
	movhi	r3, #1
	strbhi	r3, [r0, #21]
	movhi	r3, #0
	strbhi	r3, [r0, #22]
	ldr	r0, [r5]
	movs	r1, #1
	add	sp, sp, #8
	@ sp needed
	pop	{r4, r5, r6, lr}
	b	view_commit_model
.L70:
	.align	2
.L69:
	.word	-1028390912
	.word	1119092736
	.word	1076677837
	.size	subghz_read_raw_add_data_rssi, .-subghz_read_raw_add_data_rssi
	.section	.rodata.subghz_read_raw_update_sample_write.str1.1,"aMS",%progbits,1
.LC1:
	.ascii	"%zu spl.\000"
	.section	.text.subghz_read_raw_update_sample_write,"ax",%progbits
	.align	1
	.global	subghz_read_raw_update_sample_write
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_read_raw_update_sample_write, %function
subghz_read_raw_update_sample_write:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, lr}
	mov	r4, r0
	ldr	r0, [r0]
	mov	r5, r1
	bl	view_get_model
	movs	r6, #0
	strb	r6, [r0, #32]
	ldr	r1, .L72
	ldr	r0, [r0, #8]
	mov	r2, r5
	bl	furi_string_printf
	ldr	r0, [r4]
	mov	r1, r6
	pop	{r4, r5, r6, lr}
	b	view_commit_model
.L73:
	.align	2
.L72:
	.word	.LC1
	.size	subghz_read_raw_update_sample_write, .-subghz_read_raw_update_sample_write
	.section	.rodata.subghz_read_raw_stop_send.str1.1,"aMS",%progbits,1
@ Furi log format
.LC2:
	.ascii	"unknown status\000"
.LC3:
	.ascii	"SubGhzReadRaw\000"
	.section	.text.subghz_read_raw_stop_send,"ax",%progbits
	.align	1
	.global	subghz_read_raw_stop_send
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_read_raw_stop_send, %function
subghz_read_raw_stop_send:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, lr}
	mov	r4, r0
	ldr	r0, [r0]
	bl	view_get_model
	ldrb	r3, [r0, #24]	@ zero_extendqisi2
	subs	r3, r3, #3
	mov	r5, r0
	cmp	r3, #4
	bhi	.L75
	tbb	[pc, r3]
.L77:
	.byte	(.L81-.L77)/2
	.byte	(.L76-.L77)/2
	.byte	(.L75-.L77)/2
	.byte	(.L78-.L77)/2
	.byte	(.L76-.L77)/2
	.p2align 1
.L76:
	ldrd	r3, r1, [r4, #4]
	movs	r0, #142
	blx	r3
.L80:
	ldr	r0, [r4]
	movs	r1, #1
	pop	{r3, r4, r5, lr}
	b	view_commit_model
.L78:
	movs	r3, #5
.L82:
	strb	r3, [r5, #24]
	b	.L80
.L75:
	ldr	r2, .L83
	ldr	r1, .L83+4
	movs	r0, #3
	bl	furi_log_print_format
.L81:
	movs	r3, #1
	b	.L82
.L84:
	.align	2
.L83:
	.word	.LC2
	.word	.LC3
	.size	subghz_read_raw_stop_send, .-subghz_read_raw_stop_send
	.section	.text.subghz_read_raw_update_sin,"ax",%progbits
	.align	1
	.global	subghz_read_raw_update_sin
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_read_raw_update_sin, %function
subghz_read_raw_update_sin:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	mov	r4, r0
	ldr	r0, [r0]
	bl	view_get_model
	ldrb	r3, [r0, #23]	@ zero_extendqisi2
	cmp	r3, #62
	itte	ls
	addls	r3, r3, #1
	uxtbls	r3, r3
	movhi	r3, #0
	strb	r3, [r0, #23]
	ldr	r0, [r4]
	movs	r1, #1
	pop	{r4, lr}
	b	view_commit_model
	.size	subghz_read_raw_update_sin, .-subghz_read_raw_update_sin
	.section	.text.subghz_read_raw_draw_sin,"ax",%progbits
	.align	1
	.global	subghz_read_raw_draw_sin
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_read_raw_draw_sin, %function
subghz_read_raw_draw_sin:
	@ args = 0, pretend = 0, frame = 8
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, r8, r9, r10, fp, lr}
	mov	r6, r0
	sub	sp, sp, #20
	mov	r8, r1
	movs	r4, #113
	mov	r10, #16
	movs	r7, #11
.L89:
	ldrb	r5, [r8, #23]	@ zero_extendqisi2
	add	r0, r4, r5, lsl #4
	uxtb	r0, r0
	bl	subghz_read_raw_tab_sin
	smlabb	r5, r10, r5, r4
	adds	r5, r5, #1
	lsls	r5, r5, #1
	str	r0, [sp, #12]
	and	r0, r5, #254
	bl	subghz_read_raw_tab_sin
	sdiv	r0, r0, r7
	adds	r0, r0, #32
	add	r9, r4, #1
	ldr	r2, [sp, #12]
	sdiv	r2, r2, r7
	sxtb	r0, r0
	sxtb	r2, r2
	mov	r1, r4
	mov	r3, r9
	rsb	r2, r2, #32
	str	r0, [sp]
	mov	r0, r6
	bl	canvas_draw_line
	ldrb	r5, [r8, #23]	@ zero_extendqisi2
	uxtb	fp, r4
	add	r0, fp, r5, lsl #4
	uxtb	r0, r0
	bl	subghz_read_raw_tab_sin
	smlabb	r5, r10, r5, r4
	adds	r5, r5, #1
	lsls	r5, r5, #1
	mov	fp, r0
	and	r0, r5, #254
	bl	subghz_read_raw_tab_sin
	sdiv	r2, fp, r7
	sdiv	r0, r0, r7
	adds	r0, r0, #32
	sxtb	r0, r0
	sxtb	r2, r2
	str	r0, [sp]
	adds	r3, r4, #2
	rsb	r2, r2, #32
	mov	r1, r9
	mov	r0, r6
	bl	canvas_draw_line
	subs	r4, r4, #1
	bne	.L89
	add	sp, sp, #20
	@ sp needed
	pop	{r4, r5, r6, r7, r8, r9, r10, fp, pc}
	.size	subghz_read_raw_draw_sin, .-subghz_read_raw_draw_sin
	.section	.text.subghz_read_raw_draw_scale,"ax",%progbits
	.align	1
	.global	subghz_read_raw_draw_scale
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_read_raw_draw_scale, %function
subghz_read_raw_draw_scale:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	ldrb	r3, [r1, #21]	@ zero_extendqisi2
	push	{r0, r1, r4, r5, r6, r7, r8, lr}
	mov	r5, r0
	cbnz	r3, .L92
	movs	r4, #115
	movs	r7, #18
	movs	r6, #16
.L93:
	mov	r3, r4
	mov	r1, r4
	movs	r2, #14
	mov	r0, r5
	str	r7, [sp]
	bl	canvas_draw_line
	subs	r3, r4, #5
	mov	r1, r3
	movs	r2, #14
	mov	r0, r5
	str	r6, [sp]
	bl	canvas_draw_line
	sub	r3, r4, #10
	mov	r1, r3
	str	r6, [sp]
	movs	r2, #14
	mov	r0, r5
	subs	r4, r4, #15
	bl	canvas_draw_line
	adds	r3, r4, #5
	bne	.L93
.L91:
	add	sp, sp, #8
	@ sp needed
	pop	{r4, r5, r6, r7, r8, pc}
.L92:
	ldrb	r4, [r1, #22]	@ zero_extendqisi2
	movs	r3, #15
	udiv	r3, r4, r3
	rsb	r3, r3, r3, lsl #4
	subs	r4, r4, r3
	uxtb	r4, r4
	rsb	r4, r4, #115
	mov	r8, #18
	movs	r7, #16
.L98:
	str	r8, [sp]
	mov	r3, r4
	movs	r2, #14
	mov	r1, r4
	mov	r0, r5
	bl	canvas_draw_line
	cmp	r4, #109
	sub	r6, r4, #15
	ble	.L95
.L97:
	mov	r4, r6
	b	.L98
.L95:
	adds	r3, r4, #5
	str	r7, [sp]
	movs	r2, #14
	mov	r1, r3
	mov	r0, r5
	bl	canvas_draw_line
	cmp	r4, #104
	bgt	.L97
	add	r3, r4, #10
	str	r7, [sp]
	movs	r2, #14
	mov	r1, r3
	mov	r0, r5
	bl	canvas_draw_line
	cmn	r6, #14
	mov	r4, r6
	blt	.L91
	b	.L98
	.size	subghz_read_raw_draw_scale, .-subghz_read_raw_draw_scale
	.section	.text.subghz_read_raw_draw_rssi,"ax",%progbits
	.align	1
	.global	subghz_read_raw_draw_rssi
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_read_raw_draw_rssi, %function
subghz_read_raw_draw_rssi:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r4, r5, r6, r7, r8, lr}
	ldrb	r3, [r1, #21]	@ zero_extendqisi2
	ldrb	r7, [r1, #22]	@ zero_extendqisi2
	mov	r5, r0
	mov	r4, r1
	mov	r6, r7
	cmp	r3, #0
	bne	.L101
.L102:
	ldr	r3, [r4, #16]
	ldrb	r3, [r3, r7]	@ zero_extendqisi2
	rsb	r3, r3, #47
	str	r3, [sp]
	mov	r1, r7
	mov	r3, r7
	movs	r2, #47
	mov	r0, r5
	bl	canvas_draw_line
	subs	r7, r7, #1
	bcs	.L102
	ldrb	r3, [r4, #22]	@ zero_extendqisi2
	ldrb	r2, [r4, #20]	@ zero_extendqisi2
	adds	r3, r3, #1
	rsb	r2, r2, #47
	str	r2, [sp]
	mov	r1, r3
	movs	r2, #47
	mov	r0, r5
	bl	canvas_draw_line
	ldrb	r3, [r4, #22]	@ zero_extendqisi2
	cmp	r3, #3
	bls	.L100
	ldrb	r2, [r4, #20]	@ zero_extendqisi2
	subs	r3, r3, #1
	rsb	r2, r2, #47
	str	r2, [sp]
	mov	r1, r3
	movs	r2, #47
	mov	r0, r5
	bl	canvas_draw_line
	movs	r6, #13
.L104:
	ldrb	r3, [r4, #22]	@ zero_extendqisi2
	adds	r2, r6, #2
	str	r2, [sp]
	mov	r1, r3
	mov	r2, r6
	mov	r0, r5
	adds	r6, r6, #4
	bl	canvas_draw_line
	cmp	r6, #49
	bne	.L104
	ldrb	r1, [r4, #22]	@ zero_extendqisi2
	movs	r2, #12
	adds	r3, r1, #2
	str	r2, [sp]
	subs	r1, r1, #2
	mov	r0, r5
	bl	canvas_draw_line
	ldrb	r1, [r4, #22]	@ zero_extendqisi2
	movs	r2, #13
	adds	r3, r1, #1
	str	r2, [sp]
	subs	r1, r1, #1
.L112:
	mov	r0, r5
	bl	canvas_draw_line
.L100:
	add	sp, sp, #8
	@ sp needed
	pop	{r4, r5, r6, r7, r8, pc}
.L101:
	rsb	r8, r7, #100
	subs	r7, r7, #100
.L106:
	cmp	r6, #0
	ldr	r1, [r4, #16]
	mov	r2, r6
	it	lt
	addlt	r2, r6, #100
	add	r3, r8, r6
	ldrb	r2, [r1, r2]	@ zero_extendqisi2
	rsb	r2, r2, #47
	str	r2, [sp]
	mov	r1, r3
	movs	r2, #47
	mov	r0, r5
	subs	r6, r6, #1
	bl	canvas_draw_line
	cmp	r7, r6
	bne	.L106
	ldrb	r3, [r4, #20]	@ zero_extendqisi2
	rsb	r3, r3, #47
	str	r3, [sp]
	movs	r3, #99
	mov	r1, r3
	movs	r2, #47
	mov	r0, r5
	bl	canvas_draw_line
	ldrb	r3, [r4, #20]	@ zero_extendqisi2
	rsb	r3, r3, #47
	str	r3, [sp]
	movs	r3, #101
	movs	r2, #47
	mov	r1, r3
	mov	r0, r5
	bl	canvas_draw_line
	movs	r4, #13
.L107:
	adds	r3, r4, #2
	str	r3, [sp]
	movs	r3, #100
	mov	r2, r4
	mov	r1, r3
	mov	r0, r5
	adds	r4, r4, #4
	bl	canvas_draw_line
	cmp	r4, #49
	bne	.L107
	movs	r2, #12
	str	r2, [sp]
	movs	r3, #102
	movs	r1, #98
	mov	r0, r5
	bl	canvas_draw_line
	movs	r2, #13
	str	r2, [sp]
	movs	r3, #101
	movs	r1, #99
	b	.L112
	.size	subghz_read_raw_draw_rssi, .-subghz_read_raw_draw_rssi
	.section	.text.subghz_read_raw_draw_threshold_rssi,"ax",%progbits
	.align	1
	.global	subghz_read_raw_draw_threshold_rssi
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_read_raw_draw_threshold_rssi, %function
subghz_read_raw_draw_threshold_rssi:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	vldr.32	s15, [r1, #28]
	vldr.32	s14, .L121
	vcmpe.f32	s15, s14
	vmrs	APSR_nzcv, FPSCR
	push	{r0, r1, r4, r5, r6, lr}
	mov	r5, r0
	ble	.L120
	vldr.32	s14, .L121+4
	vldr.32	s13, .L121+8
	vadd.f32	s14, s15, s14
	movs	r6, #0
	vdiv.f32	s15, s14, s13
	vcvt.u32.f32	s15, s15
	vmov	r4, s15	@ int
	rsb	r4, r4, #48
	uxtb	r4, r4
.L116:
	adds	r3, r6, #3
	mov	r1, r6
	str	r4, [sp]
	mov	r2, r4
	mov	r0, r5
	adds	r6, r6, #6
	bl	canvas_draw_line
	cmp	r6, #120
	bne	.L116
.L114:
	adds	r3, r4, #2
	str	r3, [sp]
	movs	r3, #118
	subs	r2, r4, #2
	mov	r1, r3
	mov	r0, r5
	bl	canvas_draw_line
	adds	r3, r4, #1
	str	r3, [sp]
	movs	r3, #117
	subs	r2, r4, #1
	mov	r1, r3
	mov	r0, r5
	bl	canvas_draw_line
	mov	r2, r4
	movs	r1, #116
	mov	r0, r5
	add	sp, sp, #8
	@ sp needed
	pop	{r4, r5, r6, lr}
	b	canvas_draw_dot
.L120:
	movs	r4, #48
	b	.L114
.L122:
	.align	2
.L121:
	.word	-1028390912
	.word	1119092736
	.word	1076677837
	.size	subghz_read_raw_draw_threshold_rssi, .-subghz_read_raw_draw_threshold_rssi
	.section	.rodata.subghz_read_raw_draw.str1.1,"aMS",%progbits,1
.LC4:
	.ascii	"R: Int\000"
.LC5:
	.ascii	"R: Ext\000"
.LC6:
	.ascii	"I\000"
.LC7:
	.ascii	"E\000"
.LC8:
	.ascii	"Erase\000"
.LC9:
	.ascii	"Send\000"
.LC10:
	.ascii	"Save\000"
.LC11:
	.ascii	"New\000"
.LC12:
	.ascii	"More\000"
.LC13:
	.ascii	"Hold to repeat\000"
.LC14:
	.ascii	"Config\000"
.LC15:
	.ascii	"REC\000"
.LC16:
	.ascii	"Stop\000"
.LC17:
	.ascii	"RSSI\000"
	.section	.text.subghz_read_raw_draw,"ax",%progbits
	.align	1
	.global	subghz_read_raw_draw
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_read_raw_draw, %function
subghz_read_raw_draw:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, lr}
	mov	r5, r1
	sub	sp, sp, #28
	mov	r4, r0
	movs	r1, #1
	bl	canvas_set_color
	movs	r1, #1
	mov	r0, r4
	bl	canvas_set_font
	ldr	r0, [r5]
	bl	furi_string_get_cstr
	movs	r2, #7
	mov	r3, r0
	movs	r1, #0
	mov	r0, r4
	bl	canvas_draw_str
	ldr	r0, [r5, #4]
	bl	furi_string_get_cstr
	movs	r2, #7
	mov	r3, r0
	movs	r1, #35
	mov	r0, r4
	bl	canvas_draw_str
	ldrb	r3, [r5, #32]	@ zero_extendqisi2
	ldrb	r2, [r5, #33]	@ zero_extendqisi2
	cmp	r3, #0
	beq	.L124
	ldr	r1, .L140
	ldr	r3, .L140+4
	cmp	r2, #1
	it	ne
	movne	r3, r1
	movs	r2, #7
	movs	r1, #77
.L138:
	mov	r0, r4
	bl	canvas_draw_str
	ldr	r0, [r5, #8]
	bl	furi_string_get_cstr
	movs	r3, #2
	movs	r6, #14
	str	r0, [sp, #4]
	str	r3, [sp]
	movs	r2, #0
	movs	r3, #1
	movs	r1, #126
	mov	r0, r4
	bl	canvas_draw_str_aligned
	movs	r7, #48
	movs	r3, #115
	mov	r2, r6
	movs	r1, #0
	mov	r0, r4
	str	r6, [sp]
	bl	canvas_draw_line
	movs	r3, #115
	mov	r2, r7
	movs	r1, #0
	mov	r0, r4
	str	r7, [sp]
	bl	canvas_draw_line
	movs	r3, #115
	mov	r1, r3
	str	r7, [sp]
	mov	r2, r6
	mov	r0, r4
	bl	canvas_draw_line
	ldrb	r3, [r5, #24]	@ zero_extendqisi2
	cmp	r3, #7
	bhi	.L128
	tbb	[pc, r3]
.L130:
	.byte	(.L133-.L130)/2
	.byte	(.L132-.L130)/2
	.byte	(.L128-.L130)/2
	.byte	(.L129-.L130)/2
	.byte	(.L129-.L130)/2
	.byte	(.L131-.L130)/2
	.byte	(.L129-.L130)/2
	.byte	(.L129-.L130)/2
	.p2align 1
.L124:
	ldr	r1, .L140+8
	ldr	r3, .L140+12
	cmp	r2, #1
	it	ne
	movne	r3, r1
	movs	r2, #7
	movs	r1, #70
	b	.L138
.L132:
	ldr	r1, .L140+16
	mov	r0, r4
	bl	elements_button_left
	ldr	r1, .L140+20
	mov	r0, r4
	bl	elements_button_center
	ldr	r1, .L140+24
	mov	r0, r4
	bl	elements_button_right
.L134:
	mov	r1, r5
	mov	r0, r4
	bl	subghz_read_raw_draw_rssi
	mov	r1, r5
	mov	r0, r4
	bl	subghz_read_raw_draw_scale
	mov	r1, r5
	mov	r0, r4
	bl	subghz_read_raw_draw_threshold_rssi
	mov	r0, r4
	movs	r1, #3
	bl	canvas_set_font_direction
	mov	r0, r4
	ldr	r3, .L140+28
	movs	r2, #40
	movs	r1, #128
	bl	canvas_draw_str
	movs	r1, #0
	mov	r0, r4
	add	sp, sp, #28
	@ sp needed
	pop	{r4, r5, r6, r7, lr}
	b	canvas_set_font_direction
.L131:
	ldrb	r3, [r5, #25]	@ zero_extendqisi2
	cbnz	r3, .L135
	ldr	r1, .L140+32
	mov	r0, r4
	bl	elements_button_left
	ldr	r1, .L140+36
	mov	r0, r4
	bl	elements_button_right
.L135:
	ldr	r1, .L140+20
	mov	r0, r4
	bl	elements_button_center
	ldr	r0, [r5, #12]
	bl	furi_string_get_cstr
	movs	r3, #1
	strd	r0, r3, [sp, #12]
	movs	r1, #4
	movs	r3, #30
	str	r3, [sp]
	strd	r1, r1, [sp, #4]
	movs	r3, #110
	movs	r2, #20
	mov	r0, r4
	bl	elements_text_box
	b	.L134
.L129:
	mov	r0, r4
	ldr	r1, .L140+40
	bl	elements_button_center
	mov	r1, r5
	mov	r0, r4
	add	sp, sp, #28
	@ sp needed
	pop	{r4, r5, r6, r7, lr}
	b	subghz_read_raw_draw_sin
.L133:
	ldr	r1, .L140+44
	mov	r0, r4
	bl	elements_button_left
	ldr	r1, .L140+48
.L139:
	mov	r0, r4
	bl	elements_button_center
	b	.L134
.L128:
	ldr	r1, .L140+52
	b	.L139
.L141:
	.align	2
.L140:
	.word	.LC5
	.word	.LC4
	.word	.LC7
	.word	.LC6
	.word	.LC8
	.word	.LC9
	.word	.LC10
	.word	.LC17
	.word	.LC11
	.word	.LC12
	.word	.LC13
	.word	.LC14
	.word	.LC15
	.word	.LC16
	.size	subghz_read_raw_draw, .-subghz_read_raw_draw
	.section	.rodata.subghz_read_raw_set_status.str1.1,"aMS",%progbits,1
.LC18:
	.ascii	"RAW\000"
	.section	.text.subghz_read_raw_set_status,"ax",%progbits
	.align	1
	.global	subghz_read_raw_set_status
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_read_raw_set_status, %function
subghz_read_raw_set_status:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, r6, r7, lr}
	mov	r4, r0
	vpush.64	{d8}
	mov	r6, r2
	vmov.f32	s16, s0
	cmp	r1, #8
	bhi	.L143
	tbb	[pc, r1]
.L145:
	.byte	(.L148-.L145)/2
	.byte	(.L147-.L145)/2
	.byte	(.L143-.L145)/2
	.byte	(.L143-.L145)/2
	.byte	(.L143-.L145)/2
	.byte	(.L143-.L145)/2
	.byte	(.L146-.L145)/2
	.byte	(.L143-.L145)/2
	.byte	(.L144-.L145)/2
	.p2align 1
.L148:
	ldr	r0, [r0]
	bl	view_get_model
	movs	r6, #1
	movs	r3, #0
	mov	r5, r0
	strb	r3, [r0, #24]
	strb	r3, [r0, #21]
	strb	r3, [r0, #22]
	strb	r6, [r0, #32]
	ldr	r0, [r0, #12]
	bl	furi_string_reset
	ldr	r1, .L153
	ldr	r0, [r5, #8]
	bl	furi_string_set_str
	vstr.32	s16, [r5, #28]
.L150:
	movs	r1, #1
	b	.L151
.L147:
	ldr	r0, [r0]
	bl	view_get_model
	movs	r1, #1
	strb	r1, [r0, #24]
.L151:
	vldm	sp!, {d8}
	ldr	r0, [r4]
	pop	{r3, r4, r5, r6, r7, lr}
	b	view_commit_model
.L146:
	ldr	r0, [r0]
	bl	view_get_model
	movs	r3, #5
	strb	r3, [r0, #24]
	movs	r7, #1
	movs	r3, #0
	mov	r5, r0
	strb	r3, [r0, #21]
	strb	r3, [r0, #22]
	strb	r7, [r0, #32]
.L152:
	ldr	r0, [r5, #12]
	mov	r1, r6
	bl	furi_string_set_str
	ldr	r1, .L153+4
	ldr	r0, [r5, #8]
	bl	furi_string_set_str
	b	.L150
.L144:
	ldr	r0, [r0]
	bl	view_get_model
	movs	r3, #5
	strb	r3, [r0, #24]
	ldrb	r3, [r0, #22]	@ zero_extendqisi2
	mov	r5, r0
	cbnz	r3, .L149
	movs	r3, #1
	strb	r3, [r0, #32]
	b	.L152
.L149:
	ldr	r0, [r0, #12]
	bl	furi_string_reset
	b	.L150
.L143:
	vldm	sp!, {d8}
	ldr	r2, .L153+8
	ldr	r1, .L153+12
	pop	{r3, r4, r5, r6, r7, lr}
	movs	r0, #3
	b	furi_log_print_format
.L154:
	.align	2
.L153:
	.word	.LC0
	.word	.LC18
	.word	.LC2
	.word	.LC3
	.size	subghz_read_raw_set_status, .-subghz_read_raw_set_status
	.section	.text.subghz_read_raw_alloc,"ax",%progbits
	.align	1
	.global	subghz_read_raw_alloc
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_read_raw_alloc, %function
subghz_read_raw_alloc:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, lr}
	mov	r6, r0
	movs	r0, #12
	bl	malloc
	mov	r4, r0
	bl	view_alloc
	movs	r2, #36
	str	r0, [r4]
	movs	r1, #2
	bl	view_allocate_model
	ldr	r0, [r4]
	mov	r1, r4
	bl	view_set_context
	ldr	r0, [r4]
	ldr	r1, .L156
	bl	view_set_draw_callback
	ldr	r0, [r4]
	ldr	r1, .L156+4
	bl	view_set_input_callback
	ldr	r0, [r4]
	ldr	r1, .L156+8
	bl	view_set_enter_callback
	ldr	r1, .L156+12
	ldr	r0, [r4]
	bl	view_set_exit_callback
	ldr	r0, [r4]
	bl	view_get_model
	mov	r5, r0
	bl	furi_string_alloc
	str	r0, [r5]
	bl	furi_string_alloc
	str	r0, [r5, #4]
	bl	furi_string_alloc
	str	r0, [r5, #8]
	bl	furi_string_alloc
	strb	r6, [r5, #25]
	str	r0, [r5, #12]
	movs	r0, #100
	bl	malloc
	ldr	r3, .L156+16
	str	r0, [r5, #16]
	str	r3, [r5, #28]	@ float
	ldr	r0, [r4]
	movs	r1, #1
	bl	view_commit_model
	mov	r0, r4
	pop	{r4, r5, r6, pc}
.L157:
	.align	2
.L156:
	.word	subghz_read_raw_draw
	.word	subghz_read_raw_input
	.word	subghz_read_raw_enter
	.word	subghz_read_raw_exit
	.word	-1023541248
	.size	subghz_read_raw_alloc, .-subghz_read_raw_alloc
	.section	.text.subghz_read_raw_free,"ax",%progbits
	.align	1
	.global	subghz_read_raw_free
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_read_raw_free, %function
subghz_read_raw_free:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, lr}
	mov	r5, r0
	ldr	r0, [r0]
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
	ldr	r0, [r4, #16]
	bl	free
	ldr	r0, [r5]
	movs	r1, #1
	bl	view_commit_model
	ldr	r0, [r5]
	bl	view_free
	mov	r0, r5
	pop	{r3, r4, r5, lr}
	b	free
	.size	subghz_read_raw_free, .-subghz_read_raw_free
	.section	.rodata.tab_sin.0,"a"
	.type	tab_sin.0, %object
	.size	tab_sin.0, 64
tab_sin.0:
	.ascii	"\000\003\006\011\014\020\023\026\031\034\037\"%(+.1"
	.ascii	"369<?ADGILNQSUXZ\\^`bdfhjkmopqstuvxyzz{|}}~~~\177\177"
	.ascii	"\177"
@ The same code is also used as:
	.global	subghz_view_transmitter_set_callback
	.thumb_set	subghz_view_transmitter_set_callback, subghz_read_raw_set_callback
	.global	desktop_lock_menu_set_callback
	.thumb_set	desktop_lock_menu_set_callback, subghz_read_raw_set_callback
	.global	desktop_view_locked_set_callback
	.thumb_set	desktop_view_locked_set_callback, subghz_read_raw_set_callback
	.global	desktop_main_set_callback
	.thumb_set	desktop_main_set_callback, subghz_read_raw_set_callback
	.global	desktop_view_slideshow_set_callback
	.thumb_set	desktop_view_slideshow_set_callback, subghz_read_raw_set_callback
