@ Main firmware build of applications/services/gui/modules/menu.c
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
	.file	"menu.c"
	.text
	.section	.text.menu_wii_first_visible,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	menu_wii_first_visible, %function
menu_wii_first_visible:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	ldr	r3, [r0]
	cmp	r3, #6
	bls	.L5
	ldr	r2, [r0, #12]
	cmp	r2, #3
	bls	.L5
	adds	r3, r3, #1
	bic	r3, r3, #1
	subs	r3, r3, #2
	bic	r0, r2, #1
	cmp	r3, r2
	ite	ls
	subls	r0, r0, #4
	subhi	r0, r0, #2
	bx	lr
.L5:
	movs	r0, #0
	bx	lr
	.size	menu_wii_first_visible, .-menu_wii_first_visible
	.section	.text.menu_vertical_first_visible,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	menu_vertical_first_visible, %function
menu_vertical_first_visible:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	ldr	r2, [r0, #12]
	mov	r1, r0
	ldr	r0, [r0, #20]
	cmp	r2, r0
	bls	.L7
	adds	r3, r0, #7
	cmp	r3, r2
	bhi	.L6
.L7:
	ldr	r3, [r1]
	subs	r2, r2, #4
	sub	r0, r3, #8
	bic	r0, r0, r0, asr #31
	bic	r2, r2, r2, asr #31
	cmp	r0, r2
	it	ge
	movge	r0, r2
	str	r0, [r1, #20]
.L6:
	bx	lr
	.size	menu_vertical_first_visible, .-menu_vertical_first_visible
	.section	.text.menu_is_visible,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	menu_is_visible, %function
menu_is_visible:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, lr}
	ldr	r3, [r0]
	ldr	r2, [r0, #12]
	mov	r4, r1
	add	r1, r1, r3
	subs	r1, r1, r2
	udiv	r5, r1, r3
	mls	r1, r3, r5, r1
	subs	r3, r3, r1
	cmp	r3, r1
	it	cs
	movcs	r3, r1
	ldr	r1, .L33
	ldrb	r1, [r1, #41]	@ zero_extendqisi2
	cmp	r1, #8
	bhi	.L25
	tbb	[pc, r1]
.L12:
	.byte	(.L20-.L12)/2
	.byte	(.L19-.L12)/2
	.byte	(.L18-.L12)/2
	.byte	(.L17-.L12)/2
	.byte	(.L16-.L12)/2
	.byte	(.L15-.L12)/2
	.byte	(.L14-.L12)/2
	.byte	(.L13-.L12)/2
	.byte	(.L11-.L12)/2
	.p2align 1
.L20:
	cmp	r3, #1
.L30:
	ite	hi
	movhi	r0, #0
	movls	r0, #1
.L10:
	pop	{r3, r4, r5, pc}
.L19:
	bl	menu_wii_first_visible
	cmp	r4, r0
	bcc	.L29
	adds	r0, r0, #6
.L32:
	cmp	r0, r4
.L31:
	ite	ls
	movls	r0, #0
	movhi	r0, #1
	b	.L10
.L18:
	cmp	r3, #2
	b	.L30
.L17:
	adds	r3, r4, #1
	cmp	r3, r2
	bcc	.L29
	adds	r0, r2, #4
	cmp	r0, r4
	ite	cc
	movcc	r0, #0
	movcs	r0, #1
	b	.L10
.L16:
	bl	menu_vertical_first_visible
	cmp	r4, r0
	bcc	.L29
	adds	r0, r0, #8
	b	.L32
.L15:
	movs	r3, #10
	udiv	r0, r4, r3
	udiv	r3, r2, r3
	subs	r3, r0, r3
	rsbs	r0, r3, #0
	adcs	r0, r0, r3
	b	.L10
.L14:
	lsrs	r2, r2, #4
	cmp	r2, r4, lsr #4
	ite	eq
	moveq	r0, #1
	movne	r0, #0
	b	.L10
.L13:
	cmp	r2, r4
	bhi	.L29
	adds	r2, r2, #5
	cmp	r2, r4
	b	.L31
.L29:
	movs	r0, #0
	b	.L10
.L11:
	cmp	r3, #3
	b	.L30
.L25:
	movs	r0, #1
	b	.L10
.L34:
	.align	2
.L33:
	.word	momentum_settings
	.size	menu_is_visible, .-menu_is_visible
	.section	.text.menu_scroll_timer_callback,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	menu_scroll_timer_callback, %function
menu_scroll_timer_callback:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	mov	r4, r0
	ldr	r0, [r0]
	bl	view_get_model
	ldr	r3, [r0, #16]
	adds	r3, r3, #1
	str	r3, [r0, #16]
	movs	r1, #1
	ldr	r0, [r4]
	pop	{r4, lr}
	b	view_commit_model
	.size	menu_scroll_timer_callback, .-menu_scroll_timer_callback
	.section	.text.menu_exit,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	menu_exit, %function
menu_exit:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	mov	r4, r0
	ldr	r0, [r0]
	bl	view_get_model
	ldr	r3, [r0]
	cbz	r3, .L37
	ldrd	r3, r2, [r0, #8]
	movs	r1, #24
	mla	r3, r1, r2, r3
	ldr	r0, [r3, #4]
	bl	icon_animation_stop
.L37:
	ldr	r0, [r4]
	movs	r1, #0
	bl	view_commit_model
	ldr	r0, [r4, #4]
	pop	{r4, lr}
	b	furi_timer_stop
	.size	menu_exit, .-menu_exit
	.section	.text.menu_enter,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	menu_enter, %function
menu_enter:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, lr}
	mov	r5, r0
	ldr	r0, [r0]
	bl	view_get_model
	ldr	r3, [r0]
	mov	r4, r0
	cbz	r3, .L42
	ldrd	r3, r2, [r0, #8]
	movs	r1, #24
	mla	r3, r1, r2, r3
	ldr	r0, [r3, #4]
	bl	icon_animation_start
.L42:
	movs	r3, #0
	ldr	r0, [r5]
	str	r3, [r4, #16]
	movs	r1, #1
	bl	view_commit_model
	ldr	r0, [r5, #4]
	movw	r1, #333
	pop	{r3, r4, r5, lr}
	b	furi_timer_start
	.size	menu_enter, .-menu_enter
	.section	.text.menu_set_position,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	menu_set_position, %function
menu_set_position:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, r6, r7, lr}
	mov	r5, r1
	mov	r6, r0
	cbnz	r0, .L47
	mov	ip, #2
	.syntax unified
	sukima293:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L47:
	ldr	r0, [r0]
	bl	view_get_model
	ldr	r3, [r0]
	cmp	r5, r3
	mov	r4, r0
	bcs	.L48
	ldr	r2, [r0, #12]
	cmp	r2, r5
	beq	.L48
	movs	r3, #0
	str	r3, [r0, #16]
	ldr	r3, [r0, #8]
	movs	r7, #24
	mla	r3, r7, r2, r3
	ldr	r0, [r3, #4]
	bl	icon_animation_stop
	ldr	r3, [r4, #8]
	mla	r3, r7, r5, r3
	ldr	r0, [r3, #4]
	bl	icon_animation_start
	str	r5, [r4, #12]
.L48:
	ldr	r0, [r6]
	movs	r1, #1
	pop	{r3, r4, r5, r6, r7, lr}
	b	view_commit_model
	.size	menu_set_position, .-menu_set_position
	.section	.text.menu_input_callback,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	menu_input_callback, %function
menu_input_callback:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, lr}
	ldr	r6, .L145
	ldrb	r3, [r6, #41]	@ zero_extendqisi2
	cmp	r3, #4
	mov	r4, r0
	mov	r5, r1
	bne	.L51
	movs	r0, #16
	bl	furi_hal_rtc_is_flag_set
	cbz	r0, .L51
	ldrb	r3, [r4, #4]	@ zero_extendqisi2
	cmp	r3, #3
	bne	.L53
	movs	r3, #2
.L135:
	strb	r3, [r4, #4]
.L51:
	ldrb	r3, [r4, #5]	@ zero_extendqisi2
	cmp	r3, #2
	beq	.L54
	cmp	r3, #4
	bne	.L105
.L54:
	ldrb	r2, [r4, #4]	@ zero_extendqisi2
	cmp	r2, #4
	bhi	.L105
	tbb	[pc, r2]
.L57:
	.byte	(.L61-.L57)/2
	.byte	(.L60-.L57)/2
	.byte	(.L59-.L57)/2
	.byte	(.L58-.L57)/2
	.byte	(.L56-.L57)/2
	.p2align 1
.L53:
	cmp	r3, #2
	bne	.L51
	movs	r3, #3
	b	.L135
.L61:
	ldr	r0, [r5]
	bl	view_get_model
	ldrb	r2, [r6, #41]	@ zero_extendqisi2
	ldr	r4, [r0, #12]
	ldr	r3, [r0]
	cmp	r2, #7
	bhi	.L62
	tbb	[pc, r2]
.L64:
	.byte	(.L65-.L64)/2
	.byte	(.L75-.L64)/2
	.byte	(.L62-.L64)/2
	.byte	(.L62-.L64)/2
	.byte	(.L62-.L64)/2
	.byte	(.L65-.L64)/2
	.byte	(.L65-.L64)/2
	.byte	(.L65-.L64)/2
	.p2align 1
.L65:
	cmp	r4, #0
	beq	.L70
.L76:
	subs	r4, r4, #1
	b	.L62
.L60:
	ldr	r0, [r5]
	bl	view_get_model
	ldrb	r2, [r6, #41]	@ zero_extendqisi2
	ldr	r4, [r0, #12]
	ldr	r3, [r0]
	cmp	r2, #7
	bhi	.L62
	tbb	[pc, r2]
.L73:
	.byte	(.L74-.L73)/2
	.byte	(.L75-.L73)/2
	.byte	(.L62-.L73)/2
	.byte	(.L62-.L73)/2
	.byte	(.L62-.L73)/2
	.byte	(.L74-.L73)/2
	.byte	(.L74-.L73)/2
	.byte	(.L74-.L73)/2
	.p2align 1
.L75:
	lsls	r2, r4, #31
	bmi	.L76
	subs	r2, r3, #1
	cmp	r4, r2
	bne	.L139
	lsls	r3, r3, #31
	bmi	.L76
.L139:
	adds	r4, r4, #1
	b	.L62
.L74:
	subs	r3, r3, #1
	cmp	r4, r3
	bcc	.L139
.L109:
	movs	r4, #0
	b	.L62
.L58:
	ldr	r0, [r5]
	bl	view_get_model
	ldrb	r2, [r6, #41]	@ zero_extendqisi2
	ldr	r4, [r0, #12]
	ldr	r3, [r0]
	subs	r2, r2, #1
	cmp	r2, #7
	bhi	.L62
	tbb	[pc, r2]
.L81:
	.byte	(.L84-.L81)/2
	.byte	(.L80-.L81)/2
	.byte	(.L80-.L81)/2
	.byte	(.L80-.L81)/2
	.byte	(.L83-.L81)/2
	.byte	(.L82-.L81)/2
	.byte	(.L62-.L81)/2
	.byte	(.L80-.L81)/2
	.p2align 1
.L84:
	cmp	r4, #1
	bhi	.L85
	lsls	r6, r3, #31
	bpl	.L86
.L70:
	subs	r4, r3, #1
.L62:
	ldr	r0, [r5]
	movs	r1, #0
	bl	view_commit_model
	mov	r1, r4
	mov	r0, r5
	bl	menu_set_position
.L78:
	movs	r0, #1
.L55:
	pop	{r4, r5, r6, pc}
.L86:
	add	r3, r3, r4
	subs	r4, r3, #2
	b	.L62
.L85:
	subs	r4, r4, #2
	b	.L62
.L80:
	ldr	r2, [r0, #20]
	cbz	r4, .L87
	subs	r4, r4, #1
	cbz	r2, .L88
	cmp	r2, r4
	bne	.L88
	subs	r2, r4, #1
.L88:
	str	r2, [r0, #20]
	b	.L62
.L87:
	subs	r4, r3, #1
	sub	r2, r3, #8
	b	.L88
.L83:
	movs	r2, #10
	udiv	r3, r4, r2
	mls	r3, r2, r3, r4
	cmp	r3, #4
	ite	ls
	addls	r4, r4, #5
	subhi	r4, r4, #5
	b	.L62
.L82:
	lsls	r0, r4, #28
	ite	pl
	addpl	r4, r4, #8
	submi	r4, r4, #8
	b	.L62
.L59:
	ldr	r0, [r5]
	bl	view_get_model
	ldrb	r1, [r6, #41]	@ zero_extendqisi2
	ldr	r3, [r0, #12]
	ldr	r2, [r0]
	subs	r1, r1, #1
	cmp	r1, #7
	bhi	.L108
	tbb	[pc, r1]
.L93:
	.byte	(.L96-.L93)/2
	.byte	(.L92-.L93)/2
	.byte	(.L92-.L93)/2
	.byte	(.L92-.L93)/2
	.byte	(.L95-.L93)/2
	.byte	(.L94-.L93)/2
	.byte	(.L108-.L93)/2
	.byte	(.L92-.L93)/2
	.p2align 1
.L96:
	lsls	r1, r2, #31
	bpl	.L97
	subs	r4, r2, #1
	cmp	r3, r4
	beq	.L109
	subs	r2, r2, #2
	cmp	r3, r2
	beq	.L62
	adds	r4, r3, #2
	b	.L62
.L97:
	adds	r4, r3, #2
	cmp	r2, r4
	bhi	.L62
	and	r4, r4, #1
	b	.L62
.L92:
	subs	r4, r2, #1
	cmp	r3, r4
	ldr	r1, [r0, #20]
	bcs	.L110
	subs	r2, r2, #8
	cmp	r1, r2
	add	r4, r3, #1
	bcs	.L98
	subs	r2, r3, #6
	cmp	r1, r2
	bne	.L98
	subs	r1, r3, #5
.L98:
	str	r1, [r0, #20]
	b	.L62
.L110:
	movs	r1, #0
	mov	r4, r1
	b	.L98
.L95:
	movs	r1, #10
	udiv	r2, r3, r1
	mls	r2, r1, r2, r3
	cmp	r2, #4
	ite	ls
	addls	r4, r3, #5
	subhi	r4, r3, #5
	b	.L62
.L94:
	lsls	r2, r3, #28
	ite	pl
	addpl	r4, r3, #8
	submi	r4, r3, #8
	b	.L62
.L108:
	mov	r4, r3
	b	.L62
.L56:
	cmp	r3, #4
	beq	.L78
	ldr	r0, [r5]
	bl	view_get_model
	ldr	r3, [r0]
	cbnz	r3, .L102
	ldr	r0, [r5]
	movs	r1, #1
	bl	view_commit_model
	b	.L78
.L102:
	ldrd	r4, r3, [r0, #8]
	movs	r2, #24
	mla	r4, r2, r3, r4
	ldr	r0, [r5]
	movs	r1, #1
	bl	view_commit_model
	cmp	r4, #0
	beq	.L78
	ldr	r3, [r4, #12]
	cmp	r3, #0
	beq	.L78
	ldr	r1, [r4, #8]
	ldr	r0, [r4, #16]
	blx	r3
	b	.L78
.L105:
	movs	r0, #0
	b	.L55
.L146:
	.align	2
.L145:
	.word	momentum_settings
	.size	menu_input_callback, .-menu_input_callback
	.section	.text.menu_add,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	menu_add, %function
menu_add:
	@ args = 12, pretend = 0, frame = 16
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, r8, r9, r10, fp, lr}
	sub	sp, sp, #20
	mov	r8, r1
	str	r3, [sp, #4]
	ldr	r3, [sp, #56]
	str	r3, [sp, #8]
	ldr	r3, [sp, #60]
	ldrb	r10, [sp, #64]	@ zero_extendqisi2
	str	r3, [sp, #12]
	mov	r6, r2
	mov	r4, r0
	cbnz	r0, .L148
.L161:
	mov	ip, #2
	.syntax unified
	sukima693:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L148:
	cmp	r1, #0
	beq	.L161
	ldr	r0, [r0]
	bl	view_get_model
	ldrd	r3, r1, [r0]
	cmp	r3, r1
	mov	r9, r0
	bcc	.L150
	cmp	r1, #8
	mov	r3, r1
	it	cc
	movcc	r3, #8
	cmp	r1, r3, lsl #1
	lsl	r5, r3, #1
	bcc	.L151
.L153:
	bl	abort
.L151:
	ldr	r1, .L162
	cmp	r5, r1
	bhi	.L153
	movs	r1, #48
	ldr	r0, [r0, #8]
	muls	r1, r3, r1
	bl	realloc
	cmp	r0, #0
	beq	.L153
	strd	r5, r0, [r9, #4]
.L150:
	ldr	r1, [r9]
	ldr	fp, [r9, #8]
	movs	r7, #24
	muls	r7, r1, r7
	add	r5, fp, r7
	adds	r1, r1, #1
	str	r1, [r9]
	movs	r2, #20
	movs	r1, #0
	adds	r0, r5, #4
	bl	memset
	str	r8, [fp, r7]
	cbz	r6, .L155
	mov	r0, r6
.L160:
	bl	icon_animation_alloc
	mov	r1, r0
	str	r0, [r5, #4]
	ldr	r0, [r4]
	bl	view_tie_icon_animation
	ldr	r3, [sp, #4]
	str	r3, [r5, #8]
	ldr	r3, [sp, #8]
	str	r3, [r5, #12]
	ldr	r0, [r4]
	ldr	r3, [sp, #12]
	str	r3, [r5, #16]
	movs	r1, #1
	strb	r10, [r5, #20]
	add	sp, sp, #20
	@ sp needed
	pop	{r4, r5, r6, r7, r8, r9, r10, fp, lr}
	b	view_commit_model
.L155:
	ldr	r0, .L162+4
	b	.L160
.L163:
	.align	2
.L162:
	.word	178956970
	.word	A_Plugins_14
	.size	menu_add, .-menu_add
	.section	.text.menu_centered_icon.isra.0,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	menu_centered_icon.isra.0, %function
menu_centered_icon.isra.0:
	@ args = 8, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	push	{r4, r5, r6}
	ldr	r4, [r1]
	mov	r5, r2
	mov	r6, r3
	ldrh	r2, [r4, #2]
	ldr	r3, [sp, #16]
	ldrh	r4, [r4]
	subs	r2, r3, r2
	ldr	r3, [sp, #12]
	subs	r4, r3, r4
	add	r2, r6, r2, lsr #1
	mov	r3, r1
	add	r1, r5, r4, lsr #1
	pop	{r4, r5, r6}
	b	canvas_draw_icon_animation
	.size	menu_centered_icon.isra.0, .-menu_centered_icon.isra.0
	.section	.rodata.menu_get_name.isra.0.str1.1,"aMS",%progbits,1
.LC0:
	.ascii	"Momentum\000"
.LC1:
	.ascii	"MNTM\000"
.LC2:
	.ascii	"125 kHz RFID\000"
.LC3:
	.ascii	"RFID\000"
.LC4:
	.ascii	"Sub-GHz\000"
.LC5:
	.ascii	"SubGHz\000"
.LC6:
	.ascii	"[\000"
.LC7:
	.ascii	"] \000"
	.section	.text.menu_get_name.isra.0,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	menu_get_name.isra.0, %function
menu_get_name.isra.0:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, lr}
	mov	r4, r1
	mov	r5, r2
	mov	r1, r0
	mov	r0, r4
	bl	furi_string_set_str
	cbz	r5, .L166
	ldr	r1, .L179
	mov	r0, r4
	bl	furi_string_cmp_str
	cbnz	r0, .L167
	ldr	r1, .L179+4
.L178:
	mov	r0, r4
	pop	{r3, r4, r5, lr}
	b	furi_string_set_str
.L167:
	ldr	r1, .L179+8
	mov	r0, r4
	bl	furi_string_cmp_str
	cbnz	r0, .L168
	ldr	r1, .L179+12
	b	.L178
.L168:
	ldr	r1, .L179+16
	mov	r0, r4
	bl	furi_string_cmp_str
	cbnz	r0, .L166
	ldr	r1, .L179+20
	b	.L178
.L166:
	ldr	r1, .L179+24
	mov	r0, r4
	bl	furi_string_start_with_str
	cbz	r0, .L165
	ldr	r1, .L179+28
	movs	r2, #1
	mov	r0, r4
	bl	furi_string_search_str
	adds	r3, r0, #1
	beq	.L165
	adds	r1, r0, #2
	mov	r0, r4
	pop	{r3, r4, r5, lr}
	b	furi_string_right
.L165:
	pop	{r3, r4, r5, pc}
.L180:
	.align	2
.L179:
	.word	.LC0
	.word	.LC1
	.word	.LC2
	.word	.LC3
	.word	.LC4
	.word	.LC5
	.word	.LC6
	.word	.LC7
	.size	menu_get_name.isra.0, .-menu_get_name.isra.0
	.section	.text.menu_scroll_counter,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	menu_scroll_counter, %function
menu_scroll_counter:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	mov	r3, r0
	mov	r0, r1
	cbz	r1, .L181
	ldr	r0, [r3, #16]
	cbz	r0, .L181
	subs	r0, r0, #1
.L181:
	bx	lr
	.size	menu_scroll_counter, .-menu_scroll_counter
	.section	.rodata.menu_draw_callback.str1.1,"aMS",%progbits,1
.LC8:
	.ascii	"On\000"
.LC9:
	.ascii	"Off\000"
.LC10:
	.ascii	"S\000"
.LC11:
	.ascii	"TAR\000"
.LC12:
	.ascii	"T\000"
.LC13:
	.ascii	"dolphin\000"
.LC14:
	.ascii	"Level %i\000"
.LC15:
	.ascii	"Start\000"
.LC16:
	.ascii	"* FLIPPADORE 64 BASIC *\000"
.LC17:
	.ascii	"%d BASIC BYTES FREE\000"
.LC18:
	.ascii	"%d.\000"
.LC19:
	.ascii	"%s\000"
.LC20:
	.ascii	"%02u:%02u\000"
.LC21:
	.ascii	"%d%%\000"
.LC22:
	.ascii	"5v: %s\000"
.LC23:
	.ascii	"Empty\000"
	.section	.text.menu_draw_callback,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	menu_draw_callback, %function
menu_draw_callback:
	@ args = 0, pretend = 0, frame = 128
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, r8, r9, r10, fp, lr}
	mov	r10, r1
	sub	sp, sp, #148
	mov	r4, r0
	bl	canvas_clear
	ldr	r3, [r10]
	ldr	fp, [r10, #12]
	str	r3, [sp, #24]
	cmp	r3, #0
	beq	.L188
	ldr	r6, .L288
	bl	furi_string_alloc
	ldrb	r3, [r6, #41]	@ zero_extendqisi2
	str	r0, [sp, #20]
	cmp	r3, #8
	bhi	.L189
	tbh	[pc, r3, lsl #1]
.L191:
	.2byte	(.L245-.L191)/2
	.2byte	(.L198-.L191)/2
	.2byte	(.L197-.L191)/2
	.2byte	(.L196-.L191)/2
	.2byte	(.L195-.L191)/2
	.2byte	(.L194-.L191)/2
	.2byte	(.L193-.L191)/2
	.2byte	(.L192-.L191)/2
	.2byte	(.L190-.L191)/2
	.p2align 1
.L245:
	ldr	r3, [sp, #24]
	add	r7, fp, r3
	subs	r3, r7, #1
	movs	r5, #0
	str	r3, [sp, #32]
.L199:
	uxtb	r7, r5
	subs	r1, r7, #1
	it	ne
	movne	r1, #1
	mov	r0, r4
	bl	canvas_set_font
	ldr	r3, [sp, #32]
	ldr	r2, [sp, #24]
	adds	r6, r3, r5
	ldr	r3, [sp, #24]
	udiv	r3, r6, r3
	mls	r6, r2, r3, r6
	movs	r3, #24
	muls	r6, r3, r6
	ldr	r3, [r10, #8]
	str	r3, [sp, #28]
	adds	r1, r3, r6
	movs	r3, #14
	strd	r3, r3, [sp]
	mov	r8, #22
	mul	r9, r8, r5
	ldr	r1, [r1, #4]
	add	r3, r9, #3
	movs	r2, #4
	mov	r0, r4
	bl	menu_centered_icon.isra.0
	ldr	r3, [sp, #28]
	ldr	r1, [sp, #20]
	ldr	r0, [r3, r6]
	movs	r2, #0
	bl	menu_get_name.isra.0
	add	lr, r7, #-1
	rsbs	r1, lr, #0
	adc	r1, r1, lr
	mov	r0, r10
	bl	menu_scroll_counter
	movs	r3, #0
	strd	r0, r3, [sp, #4]
	ldr	r3, [sp, #20]
	str	r3, [sp]
	add	r2, r9, #14
	movs	r3, #98
	mov	r1, r8
	mov	r0, r4
	adds	r5, r5, #1
	bl	elements_scrollable_text_line
	cmp	r5, #3
	bne	.L199
	movs	r2, #21
	str	r2, [sp]
	movs	r1, #0
	mov	r0, r4
	movs	r3, #123
	bl	elements_frame
	ldr	r2, [sp, #24]
	mov	r1, fp
	mov	r0, r4
	bl	elements_scrollbar
.L189:
	ldr	r0, [sp, #20]
	add	sp, sp, #148
	@ sp needed
	pop	{r4, r5, r6, r7, r8, r9, r10, fp, lr}
	b	furi_string_free
.L198:
	mov	r0, r10
	bl	menu_wii_first_visible
	movs	r1, #1
	mov	r5, r0
	mov	r0, r4
	bl	canvas_set_font
	movs	r7, #0
.L203:
	ldr	r3, [sp, #24]
	cmp	r3, r5
	bls	.L200
	ubfx	r3, r7, #1, #7
	movs	r2, #43
	smulbb	r3, r3, r2
	cmp	fp, r5
	str	r3, [sp, #28]
	add	r9, r3, #1
	and	r6, r7, #1
	ite	eq
	moveq	r3, #1
	movne	r3, #0
	lsl	r6, r6, #5
	str	r3, [sp, #36]
	bne	.L201
	movs	r3, #30
	str	r3, [sp]
	mov	r1, r9
	mov	r0, r4
	movs	r3, #40
	mov	r2, r6
	bl	elements_slightly_rounded_box
	movs	r1, #0
	mov	r0, r4
	bl	canvas_set_color
.L201:
	movs	r3, #24
	mul	r8, r3, r5
	ldr	r3, [r10, #8]
	str	r3, [sp, #32]
	mov	ip, #20
	add	r1, r3, r8
	movs	r3, #40
	strd	r3, ip, [sp]
	mov	r2, r9
	ldr	r1, [r1, #4]
	mov	r3, r6
	mov	r0, r4
	bl	menu_centered_icon.isra.0
	ldr	r3, [sp, #32]
	ldr	r1, [sp, #20]
	ldr	r0, [r3, r8]
	movs	r2, #1
	bl	menu_get_name.isra.0
	ldr	r1, [sp, #36]
	mov	r0, r10
	bl	menu_scroll_counter
	mov	r8, #1
	ldr	r1, [sp, #28]
	str	r0, [sp, #4]
	movs	r3, #0
	strd	r3, r8, [sp, #8]
	ldr	r3, [sp, #20]
	str	r3, [sp]
	add	r2, r6, #26
	movs	r3, #36
	adds	r1, r1, #21
	mov	r0, r4
	bl	elements_scrollable_text_line_centered
	cmp	fp, r5
	bne	.L202
	mov	r1, r8
	mov	r0, r4
	bl	canvas_set_color
.L200:
	adds	r7, r7, #1
	cmp	r7, #6
	add	r5, r5, #1
	bne	.L203
	b	.L189
.L202:
	movs	r3, #30
	str	r3, [sp]
	mov	r2, r6
	movs	r3, #40
	mov	r1, r9
	mov	r0, r4
	bl	elements_frame
	b	.L200
.L197:
	ldr	r3, [sp, #24]
	add	r3, fp, r3
	sub	r8, r3, #2
	mvn	r9, #7
	mvn	r5, #1
.L207:
	ldr	r3, [sp, #24]
	udiv	r2, r8, r3
	mls	r2, r3, r2, r8
	movs	r3, #24
	mul	r7, r3, r2
	ldr	r2, [r10, #8]
	str	r2, [sp, #28]
	add	r2, r2, r7
	str	r2, [sp, #32]
	cmp	r5, #0
	bne	.L204
	movs	r3, #35
	movs	r2, #21
	str	r3, [sp]
	movs	r1, #49
	movs	r3, #30
	mov	r0, r4
	bl	elements_bold_rounded_frame
	movs	r1, #4
	mov	r0, r4
	bl	canvas_set_font
	movs	r6, #3
	ldr	r3, .L288+4
	str	r3, [sp, #4]
	str	r6, [sp]
	movs	r3, #4
	movs	r2, #52
	movs	r1, #55
	mov	r0, r4
	bl	canvas_draw_str_aligned
	ldr	r3, .L288+8
	movs	r2, #52
	strd	r6, r3, [sp]
	movs	r1, #64
	movs	r3, #4
	mov	r0, r4
	bl	canvas_draw_str_aligned
	ldr	r3, .L288+12
	movs	r2, #52
	strd	r6, r3, [sp]
	movs	r1, #73
	movs	r3, #4
	mov	r0, r4
	bl	canvas_draw_str_aligned
	str	r6, [sp, #4]
	movs	r6, #18
	movs	r3, #128
	mov	r2, r5
	mov	r1, r5
	mov	r0, r4
	str	r6, [sp]
	bl	canvas_draw_rframe
	movs	r3, #26
	str	r3, [sp]
	mov	r2, r6
	movs	r3, #64
	movs	r1, #60
	mov	r0, r4
	bl	canvas_draw_line
	movs	r3, #68
	movs	r2, #26
	movs	r1, #64
	mov	r0, r4
	str	r6, [sp]
	bl	canvas_draw_line
	mov	r1, r5
	mov	r0, r4
	bl	canvas_set_color
	movs	r2, #17
	str	r2, [sp]
	movs	r3, #68
	movs	r1, #60
	mov	r0, r4
	bl	canvas_draw_line
	movs	r3, #2
	movs	r2, #21
	str	r3, [sp]
	movs	r1, #62
	movs	r3, #5
	mov	r0, r4
	bl	canvas_draw_box
	movs	r1, #1
	mov	r0, r4
	bl	canvas_set_color
	mov	r1, r5
	mov	r0, r4
	bl	canvas_set_font
	ldr	r3, [sp, #28]
	ldr	r1, [sp, #20]
	ldr	r0, [r3, r7]
	mov	r2, r5
	bl	menu_get_name.isra.0
	ldr	r3, [r10, #16]
	cbz	r3, .L205
	subs	r3, r3, #1
.L205:
	movs	r2, #0
	movs	r0, #1
	str	r3, [sp, #4]
	ldr	r3, [sp, #20]
	str	r3, [sp]
	strd	r2, r0, [sp, #8]
	movs	r3, #124
	movs	r2, #13
	movs	r1, #64
	mov	r0, r4
	bl	elements_scrollable_text_line_centered
	movs	r6, #64
	movs	r3, #36
.L206:
	movs	r2, #14
	strd	r2, r2, [sp]
	ldr	r1, [sp, #32]
	adds	r5, r5, #1
	ldr	r1, [r1, #4]
	subs	r3, r3, #7
	subs	r2, r6, #7
	mov	r0, r4
	sxtb	r5, r5
	bl	menu_centered_icon.isra.0
	cmp	r5, #3
	add	r8, r8, #1
	add	r9, r9, #30
	bne	.L207
.L287:
	ldr	r3, [sp, #24]
	movs	r2, #64
	strd	fp, r3, [sp]
	movs	r3, #128
.L286:
	movs	r1, #0
	mov	r0, r4
	bl	elements_scrollbar_horizontal
	b	.L189
.L204:
	movs	r2, #26
	str	r2, [sp]
	mov	r1, r9
	movs	r2, #25
	mov	r0, r4
	bl	elements_slightly_rounded_frame
	add	r6, r9, #12
	movs	r3, #38
	b	.L206
.L289:
	.align	2
.L288:
	.word	momentum_settings
	.word	.LC10
	.word	.LC11
	.word	.LC12
.L196:
	movs	r1, #1
	mov	r0, r4
	bl	canvas_set_font
	bl	furi_hal_version_get_name_ptr
	movs	r5, #2
	movs	r2, #1
	mov	r1, r2
	movs	r3, #0
	str	r0, [sp, #4]
	str	r5, [sp]
	mov	r0, r4
	bl	canvas_draw_str_aligned
	ldr	r0, .L290
	bl	furi_record_open
	ldr	r3, [r0]
	ldr	r0, [r3, #12]
	bl	dolphin_get_level
	add	r6, sp, #112
	mov	r3, r0
	ldr	r2, .L290+4
	movs	r1, #10
	mov	r0, r6
	bl	snprintf
	ldr	r0, .L290
	bl	furi_record_close
	movs	r3, #1
	strd	r5, r6, [sp]
	mov	r2, r3
	movs	r1, #127
	mov	r0, r4
	bl	canvas_draw_str_aligned
	add	r7, fp, #-1
	mov	r8, #15
	mov	r5, #-1
.L213:
	ldr	r3, [sp, #24]
	cmp	r3, r7
	bls	.L208
	movs	r3, #24
	ldr	r9, [r10, #8]
	mul	r6, r3, r7
	add	r3, r9, r6
	str	r3, [sp, #28]
	cmp	r5, #0
	bne	.L209
	movs	r3, #9
	movs	r2, #44
	str	r3, [sp]
	movs	r1, #21
	movs	r3, #30
	mov	r0, r4
	bl	canvas_draw_box
	mov	r1, r5
	mov	r0, r4
	bl	canvas_set_color
	movs	r1, #4
	mov	r0, r4
	bl	canvas_set_font
	ldr	r3, .L290+8
	str	r3, [sp, #4]
	movs	r3, #2
	movs	r2, #45
	str	r3, [sp]
	movs	r1, #36
	movs	r3, #4
	mov	r0, r4
	bl	canvas_draw_str_aligned
	movs	r1, #1
	mov	r0, r4
	bl	canvas_set_color
	movs	r1, #1
	mov	r0, r4
	bl	canvas_set_font
	ldr	r1, [sp, #20]
	ldr	r0, [r9, r6]
	movs	r2, #1
	bl	menu_get_name.isra.0
	ldr	r3, [r10, #16]
	cbz	r3, .L210
	subs	r3, r3, #1
.L210:
	movs	r2, #0
	strd	r3, r2, [sp, #4]
	ldr	r3, [sp, #20]
	str	r3, [sp]
	movs	r2, #51
	movs	r3, #74
	movs	r1, #53
	mov	r0, r4
	bl	elements_scrollable_text_line
	mov	r9, #29
	movs	r6, #36
	movs	r3, #30
.L211:
	sub	r2, r9, r3, lsr #1
	sub	r1, r6, r3, lsr #1
	str	r3, [sp]
	mov	r0, r4
	bl	canvas_draw_frame
	movs	r3, #14
	strd	r3, r3, [sp]
	ldr	r1, [sp, #28]
	sub	r3, r9, #7
	ldr	r1, [r1, #4]
	subs	r2, r6, #7
	mov	r0, r4
	bl	menu_centered_icon.isra.0
.L208:
	adds	r5, r5, #1
	uxtb	r3, r5
	cmp	r3, #5
	sxtb	r5, r5
	add	r7, r7, #1
	add	r8, r8, #21
	bne	.L213
	b	.L287
.L209:
	adds	r1, r5, #1
	ite	eq
	mvneq	r6, #5
	movne	r6, #6
	add	r6, r6, r8
	mov	r9, #27
	movs	r3, #20
	b	.L211
.L195:
	movs	r1, #2
	mov	r0, r4
	bl	canvas_set_orientation
	mov	r0, r10
	bl	menu_vertical_first_visible
	movs	r1, #1
	mov	r5, r0
	mov	r0, r4
	bl	canvas_set_font
	movs	r6, #0
	mov	r8, #16
.L218:
	ldr	r3, [sp, #24]
	cmp	r3, r5
	bls	.L215
	cmp	fp, r5
	ite	eq
	moveq	r3, #1
	movne	r3, #0
	str	r3, [sp, #28]
	bne	.L216
	movs	r3, #16
	str	r3, [sp]
	movs	r1, #0
	mov	r0, r4
	movs	r3, #64
	mov	r2, r6
	bl	elements_slightly_rounded_box
	movs	r1, #0
	mov	r0, r4
	bl	canvas_set_color
.L216:
	ldr	r9, [r10, #8]
	movs	r3, #24
	mul	r7, r3, r5
	strd	r8, r8, [sp]
	add	r1, r9, r7
	mov	r3, r6
	ldr	r1, [r1, #4]
	movs	r2, #0
	mov	r0, r4
	bl	menu_centered_icon.isra.0
	ldr	r1, [sp, #20]
	ldr	r0, [r9, r7]
	movs	r2, #1
	bl	menu_get_name.isra.0
	ldr	r1, [sp, #28]
	mov	r0, r10
	bl	menu_scroll_counter
	movs	r3, #0
	strd	r0, r3, [sp, #4]
	ldr	r3, [sp, #20]
	str	r3, [sp]
	add	r2, r6, #12
	movs	r3, #46
	movs	r1, #17
	mov	r0, r4
	bl	elements_scrollable_text_line
	cmp	fp, r5
	bne	.L215
	movs	r1, #1
	mov	r0, r4
	bl	canvas_set_color
.L215:
	adds	r6, r6, #16
	cmp	r6, #128
	add	r5, r5, #1
	bne	.L218
	movs	r1, #0
	mov	r0, r4
	bl	canvas_set_orientation
	b	.L189
.L194:
	movs	r1, #1
	mov	r0, r4
	bl	canvas_set_font
	movs	r5, #2
	ldr	r3, .L290+12
	str	r3, [sp, #4]
	movs	r2, #0
	movs	r3, #4
	movs	r1, #64
	mov	r0, r4
	str	r5, [sp]
	bl	canvas_draw_str_aligned
	bl	memmgr_get_free_heap
	add	r6, sp, #112
	mov	r3, r0
	ldr	r2, .L290+16
	movs	r1, #29
	mov	r0, r6
	bl	snprintf
	movs	r3, #4
	movs	r2, #9
	movs	r1, #64
	mov	r0, r4
	strd	r5, r6, [sp]
	bl	canvas_draw_str_aligned
	mov	r1, r5
	mov	r0, r4
	bl	canvas_set_font
	movs	r3, #10
	udiv	r7, fp, r3
	mls	r7, r3, r7, fp
	sub	r7, fp, r7
	mov	r9, #24
.L219:
	mov	r6, r7
	mov	r8, #25
.L221:
	ldr	r3, [sp, #24]
	cmp	r6, r3
	bcc	.L220
.L224:
	add	r8, r8, #9
	cmp	r8, #70
	add	r6, r6, #1
	bne	.L221
	cmp	r5, #66
	add	r7, r7, #5
	beq	.L189
	movs	r5, #66
	b	.L219
.L220:
	sub	r2, r6, fp
	rsbs	r1, r2, #0
	adcs	r1, r1, r2
	mov	r0, r10
	bl	menu_scroll_counter
	cmp	r6, fp
	str	r0, [sp, #28]
	bne	.L223
	movs	r3, #9
	str	r3, [sp]
	subs	r1, r5, #2
	mov	r0, r4
	movs	r3, #64
	sub	r2, r8, #8
	bl	canvas_draw_box
	movs	r1, #0
	mov	r0, r4
	bl	canvas_set_color
.L223:
	mul	r3, r9, r6
	ldr	r0, [r10, #8]
	ldr	r1, [sp, #20]
	ldr	r0, [r0, r3]
	movs	r2, #1
	bl	menu_get_name.isra.0
	ldr	r2, .L290+20
	mov	r3, r6
	movs	r1, #5
	add	r0, sp, #92
	bl	snprintf
	movs	r2, #0
	mov	r1, r2
	ldr	r0, [sp, #20]
	add	r3, sp, #92
	bl	furi_string_replace_at
	movs	r3, #0
	str	r3, [sp, #8]
	ldr	r3, [sp, #28]
	str	r3, [sp, #4]
	ldr	r3, [sp, #20]
	str	r3, [sp]
	mov	r2, r8
	movs	r3, #60
	mov	r1, r5
	mov	r0, r4
	bl	elements_scrollable_text_line
	cmp	r6, fp
	bne	.L224
	movs	r1, #1
	mov	r0, r4
	bl	canvas_set_color
	b	.L224
.L291:
	.align	2
.L290:
	.word	.LC13
	.word	.LC14
	.word	.LC15
	.word	.LC16
	.word	.LC17
	.word	.LC18
.L193:
	movs	r1, #4
	mov	r0, r4
	bl	canvas_set_font
	movs	r7, #0
	bic	r8, fp, #15
.L226:
	lsl	r9, r7, #3
	add	r3, r9, #1
	add	r5, r8, r7
	str	r3, [sp, #28]
	movs	r6, #7
.L231:
	ldr	r3, [sp, #24]
	cmp	r5, r3
	bcs	.L228
	sub	r3, r5, fp
	rsbs	r1, r3, #0
	adcs	r1, r1, r3
	mov	r0, r10
	bl	menu_scroll_counter
	cmp	r5, fp
	str	r0, [sp, #32]
	bne	.L229
	movs	r3, #8
	str	r3, [sp]
	mov	r1, r9
	mov	r0, r4
	movs	r3, #64
	subs	r2, r6, #7
	bl	canvas_draw_box
	movs	r1, #0
	mov	r0, r4
	bl	canvas_set_color
.L229:
	movs	r3, #24
	muls	r3, r5, r3
	ldr	r0, [r10, #8]
	ldr	r1, [sp, #20]
	ldr	r0, [r0, r3]
	movs	r2, #1
	bl	menu_get_name.isra.0
	movs	r3, #0
	str	r3, [sp, #8]
	ldr	r3, [sp, #32]
	str	r3, [sp, #4]
	ldr	r3, [sp, #20]
	str	r3, [sp]
	ldr	r1, [sp, #28]
	movs	r3, #62
	mov	r2, r6
	mov	r0, r4
	bl	elements_scrollable_text_line
	cmp	r5, fp
	bne	.L228
	movs	r1, #1
	mov	r0, r4
	bl	canvas_set_color
.L228:
	adds	r6, r6, #8
	cmp	r6, #71
	add	r5, r5, #1
	bne	.L231
	cmp	r7, #0
	bne	.L189
	movs	r7, #8
	b	.L226
.L192:
	movs	r1, #0
	mov	r0, r4
	bl	canvas_set_font
	ldr	r3, .L292
	movs	r2, #4
	movs	r1, #62
	mov	r0, r4
	bl	canvas_draw_icon
	movs	r2, #15
	str	r2, [sp]
	movs	r3, #59
	movs	r1, #5
	mov	r0, r4
	bl	canvas_draw_line
	movs	r2, #17
	str	r2, [sp]
	movs	r3, #61
	movs	r1, #7
	mov	r0, r4
	bl	canvas_draw_line
	movs	r2, #19
	str	r2, [sp]
	movs	r3, #63
	movs	r1, #10
	mov	r0, r4
	bl	canvas_draw_line
	bl	furi_hal_version_get_name_ptr
	ldr	r2, .L292+4
	mov	r3, r0
	movs	r1, #20
	add	r0, sp, #52
	bl	snprintf
	add	r3, sp, #52
	movs	r2, #12
	movs	r1, #5
	mov	r0, r4
	bl	canvas_draw_str
	add	r0, sp, #40
	bl	furi_hal_rtc_get_datetime
	ldrb	r5, [sp, #40]	@ zero_extendqisi2
	ldrb	r7, [sp, #41]	@ zero_extendqisi2
	bl	locale_get_time_format
	cmp	r0, #1
	bne	.L233
	cmp	r5, #12
	bls	.L234
	subs	r5, r5, #12
	uxtb	r5, r5
.L233:
	movs	r1, #1
	mov	r0, r4
	bl	canvas_set_font
	mov	r3, r5
	ldr	r2, .L292+8
	str	r7, [sp]
	movs	r1, #20
	add	r0, sp, #72
	bl	snprintf
	add	r3, sp, #72
	movs	r2, #34
	movs	r1, #5
	mov	r0, r4
	bl	canvas_draw_str
	bl	furi_hal_power_is_otg_enabled
	mov	r7, r0
	bl	furi_hal_power_get_pct
	mov	r6, r0
	bl	furi_hal_power_is_charging
	mov	r5, r0
	cbz	r0, .L235
	cmp	r6, #99
	bhi	.L248
	bl	furi_hal_power_is_charging_done
	eor	r5, r0, #1
	uxtb	r5, r5
.L235:
	ldr	r2, .L292+12
	mov	r3, r6
	movs	r1, #20
	add	r0, sp, #92
	bl	snprintf
	add	r3, sp, #92
	movs	r2, #45
	movs	r1, #5
	mov	r0, r4
	bl	canvas_draw_str
	cbz	r5, .L236
	ldr	r3, .L292+16
	movs	r2, #33
	movs	r1, #28
	mov	r0, r4
	bl	canvas_draw_icon
.L236:
	ldr	r2, .L292+20
	ldr	r3, .L292+24
	movs	r1, #20
	cmp	r7, #0
	it	eq
	moveq	r3, r2
	add	r0, sp, #112
	ldr	r2, .L292+28
	bl	snprintf
	mov	r8, #24
	add	r3, sp, #112
	movs	r2, #56
	movs	r1, #5
	mov	r0, r4
	bl	canvas_draw_str
	mul	r3, r8, fp
	ldr	r0, [r10, #8]
	ldr	r1, [sp, #20]
	adds	r5, r0, r3
	movs	r2, #1
	ldr	r0, [r0, r3]
	bl	menu_get_name.isra.0
	movs	r3, #33
	str	r3, [sp]
	movs	r2, #23
	movs	r3, #35
	movs	r1, #42
	mov	r0, r4
	bl	elements_bold_rounded_frame
	mov	lr, #32
	movs	r3, #35
	strd	r3, lr, [sp]
	movs	r2, #43
	ldr	r1, [r5, #4]
	mov	r3, r8
	mov	r0, r4
	bl	menu_centered_icon.isra.0
	movs	r3, #64
	movs	r2, #0
	str	r3, [sp]
	mov	r1, r2
	movs	r3, #128
	mov	r0, r4
	bl	canvas_draw_frame
	ldr	r3, [r10]
	add	r5, fp, #5
	cmp	r5, r3
	it	cs
	movcs	r5, r3
	mov	r6, fp
	movs	r7, #15
	mov	r9, #0
.L238:
	cmp	r6, r5
	bcs	.L189
	mul	r3, r8, r6
	ldr	r0, [r10, #8]
	ldr	r1, [sp, #20]
	ldr	r0, [r0, r3]
	movs	r2, #1
	bl	menu_get_name.isra.0
	sub	ip, r6, fp
	rsbs	r1, ip, #0
	adc	r1, r1, ip
	mov	r0, r10
	bl	menu_scroll_counter
	ldr	r3, [sp, #20]
	str	r3, [sp]
	strd	r0, r9, [sp, #4]
	mov	r2, r7
	movs	r3, #43
	movs	r1, #83
	mov	r0, r4
	adds	r7, r7, #10
	bl	elements_scrollable_text_line
	adds	r6, r6, #1
	uxtb	r7, r7
	b	.L238
.L234:
	cmp	r5, #0
	bne	.L233
	ldrb	r3, [r6, #76]	@ zero_extendqisi2
	cmp	r3, #0
	it	eq
	moveq	r5, #12
	b	.L233
.L248:
	movs	r5, #0
	b	.L235
.L293:
	.align	2
.L292:
	.word	I_Release_arrow_18x15
	.word	.LC19
	.word	.LC20
	.word	.LC21
	.word	I_Voltage_16x16
	.word	.LC9
	.word	.LC8
	.word	.LC22
.L190:
	movs	r1, #0
	mov	r0, r4
	bl	canvas_set_font
	movs	r1, #1
	mov	r0, r4
	bl	canvas_set_bitmap_mode
	movs	r2, #0
	movs	r3, #64
	mov	r1, r2
	str	r3, [sp]
	mov	r0, r4
	movs	r3, #128
	bl	canvas_draw_frame
	movs	r3, #38
	movs	r0, #3
	strd	r3, r0, [sp]
	mov	r9, #37
	movs	r2, #4
	movs	r1, #45
	mov	r0, r4
	bl	canvas_draw_rframe
	str	r9, [sp]
	movs	r3, #1
	movs	r2, #36
	movs	r1, #5
	mov	r0, r4
	bl	canvas_draw_line
	movs	r3, #8
	movs	r5, #36
	str	r3, [sp]
	movs	r2, #9
	movs	r3, #1
	movs	r1, #4
	mov	r0, r4
	bl	canvas_draw_line
	str	r5, [sp]
	movs	r3, #17
	movs	r2, #41
	movs	r1, #6
	mov	r0, r4
	bl	canvas_draw_line
	str	r5, [sp]
	movs	r3, #30
	movs	r2, #41
	movs	r1, #19
	mov	r0, r4
	movs	r6, #9
	bl	canvas_draw_line
	str	r5, [sp]
	movs	r3, #43
	movs	r2, #41
	movs	r1, #32
	mov	r0, r4
	bl	canvas_draw_line
	str	r6, [sp]
	movs	r3, #17
	movs	r2, #4
	movs	r1, #6
	mov	r0, r4
	bl	canvas_draw_line
	str	r6, [sp]
	movs	r3, #30
	movs	r2, #4
	movs	r1, #19
	mov	r0, r4
	bl	canvas_draw_line
	str	r6, [sp]
	movs	r3, #43
	movs	r2, #4
	movs	r1, #32
	mov	r0, r4
	movs	r7, #40
	bl	canvas_draw_line
	movs	r3, #5
	mov	r2, r3
	mov	r1, r3
	str	r7, [sp]
	mov	r0, r4
	bl	canvas_draw_line
	movs	r3, #18
	mov	r1, r3
	str	r7, [sp]
	movs	r2, #5
	mov	r0, r4
	bl	canvas_draw_line
	movs	r3, #31
	mov	r1, r3
	str	r7, [sp]
	movs	r2, #5
	mov	r0, r4
	bl	canvas_draw_line
	str	r5, [sp]
	movs	r3, #84
	movs	r2, #41
	movs	r1, #95
	mov	r0, r4
	bl	canvas_draw_line
	str	r5, [sp]
	movs	r3, #97
	movs	r2, #41
	movs	r1, #108
	mov	r0, r4
	bl	canvas_draw_line
	mov	r8, #4
	str	r5, [sp]
	movs	r3, #110
	movs	r2, #41
	movs	r1, #121
	mov	r0, r4
	bl	canvas_draw_line
	mov	r2, r6
	str	r8, [sp]
	movs	r3, #95
	movs	r1, #84
	mov	r0, r4
	bl	canvas_draw_line
	mov	r2, r6
	str	r8, [sp]
	movs	r3, #108
	movs	r1, #97
	mov	r0, r4
	bl	canvas_draw_line
	mov	r2, r6
	str	r8, [sp]
	movs	r3, #121
	movs	r1, #110
	mov	r0, r4
	bl	canvas_draw_line
	movs	r3, #96
	mov	r1, r3
	str	r7, [sp]
	movs	r2, #5
	mov	r0, r4
	bl	canvas_draw_line
	movs	r3, #109
	mov	r1, r3
	str	r7, [sp]
	movs	r2, #5
	mov	r0, r4
	bl	canvas_draw_line
	movs	r3, #122
	mov	r1, r3
	str	r7, [sp]
	movs	r2, #5
	mov	r0, r4
	bl	canvas_draw_line
	movs	r3, #8
	mov	r2, r6
	str	r3, [sp]
	movs	r1, #123
	movs	r3, #126
	mov	r0, r4
	bl	canvas_draw_line
	str	r9, [sp]
	movs	r3, #126
	mov	r2, r5
	movs	r1, #123
	mov	r0, r4
	bl	canvas_draw_line
	ldr	r3, [sp, #24]
	add	r6, fp, r3
	subs	r6, r6, #3
	movs	r7, #29
	mvn	r5, #2
	mov	r8, #0
	mov	r9, #24
.L242:
	ldr	r2, [sp, #24]
	ldr	r3, [sp, #24]
	udiv	r3, r6, r3
	mls	r3, r2, r3, r6
	ldr	r2, [r10, #8]
	cmp	r5, #0
	mla	r2, r9, r3, r2
	bge	.L240
	sub	r0, r7, #20
.L285:
	movs	r3, #50
.L241:
	ldr	ip, [r2, #4]
	ldr	r1, [ip]
	ldrh	r2, [r1, #2]
	ldrh	r1, [r1]
	str	ip, [sp, #4]
	rsb	r2, r2, #20
	lsr	lr, r2, #1
	rsb	r1, r1, #20
	movs	r2, #100
	adds	r5, r5, #1
	str	r2, [sp]
	add	r1, r0, r1, lsr #1
	add	r2, lr, #13
	mov	r0, r4
	sxtb	r5, r5
	bl	canvas_draw_icon_animation_ex
	cmp	r5, #4
	add	r6, r6, #1
	add	r7, r7, #13
	bne	.L242
	cmp	r8, #0
	beq	.L243
	ldr	r1, [sp, #20]
	ldr	r0, [r8]
	movs	r2, #0
	bl	menu_get_name.isra.0
	ldr	r3, [r10, #16]
	cbz	r3, .L244
	subs	r3, r3, #1
.L244:
	movs	r2, #0
	movs	r1, #1
	str	r3, [sp, #4]
	ldr	r3, [sp, #20]
	str	r3, [sp]
	strd	r2, r1, [sp, #8]
	movs	r3, #124
	movs	r2, #54
	movs	r1, #64
	mov	r0, r4
	bl	elements_scrollable_text_line_centered
.L243:
	ldr	r3, [sp, #24]
	movs	r2, #60
	strd	fp, r3, [sp]
	movs	r3, #128
	b	.L286
.L240:
	beq	.L250
	mov	r0, r7
	b	.L285
.L250:
	mov	r8, r2
	movs	r3, #100
	movs	r0, #54
	b	.L241
.L188:
	mov	r0, r4
	ldr	r3, .L294
	movs	r2, #32
	movs	r1, #2
	bl	canvas_draw_str
	ldr	r2, [sp, #24]
	mov	r0, r4
	mov	r1, r2
	add	sp, sp, #148
	@ sp needed
	pop	{r4, r5, r6, r7, r8, r9, r10, fp, lr}
	b	elements_scrollbar
.L295:
	.align	2
.L294:
	.word	.LC23
	.size	menu_draw_callback, .-menu_draw_callback
	.section	.text.menu_alloc,"ax",%progbits
	.align	1
	.global	menu_alloc
	.syntax unified
	.thumb
	.thumb_func
	.type	menu_alloc, %function
menu_alloc:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	movs	r0, #8
	bl	malloc
	mov	r4, r0
	bl	view_alloc
	mov	r1, r4
	str	r0, [r4]
	bl	view_set_context
	movs	r2, #24
	ldr	r0, [r4]
	movs	r1, #2
	bl	view_allocate_model
	ldr	r0, [r4]
	ldr	r1, .L297
	bl	view_set_draw_callback
	ldr	r0, [r4]
	ldr	r1, .L297+4
	bl	view_set_input_callback
	ldr	r0, [r4]
	ldr	r1, .L297+8
	bl	view_set_enter_callback
	ldr	r0, [r4]
	ldr	r1, .L297+12
	bl	view_set_exit_callback
	mov	r2, r4
	movs	r1, #1
	ldr	r0, .L297+16
	bl	furi_timer_alloc
	str	r0, [r4, #4]
	ldr	r0, [r4]
	bl	view_get_model
	movs	r3, #0
	strd	r3, r3, [r0]
	strd	r3, r3, [r0, #8]
	movs	r1, #1
	ldr	r0, [r4]
	bl	view_commit_model
	mov	r0, r4
	pop	{r4, pc}
.L298:
	.align	2
.L297:
	.word	menu_draw_callback
	.word	menu_input_callback
	.word	menu_enter
	.word	menu_exit
	.word	menu_scroll_timer_callback
	.size	menu_alloc, .-menu_alloc
	.section	.text.menu_get_view,"ax",%progbits
	.align	1
	.global	menu_get_view
	.syntax unified
	.thumb
	.thumb_func
	.type	menu_get_view, %function
menu_get_view:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, lr}
	cbnz	r0, .L300
	mov	ip, #2
	.syntax unified
	sukima2371:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L300:
	ldr	r0, [r0]
	pop	{r3, pc}
	.size	menu_get_view, .-menu_get_view
	.section	.text.menu_add_item,"ax",%progbits
	.align	1
	.global	menu_add_item
	.syntax unified
	.thumb
	.thumb_func
	.type	menu_add_item, %function
menu_add_item:
	@ args = 8, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r2, r3, r4, lr}
	movs	r4, #0
	str	r4, [sp, #8]
	ldr	r4, [sp, #28]
	str	r4, [sp, #4]
	ldr	r4, [sp, #24]
	str	r4, [sp]
	bl	menu_add
	add	sp, sp, #16
	@ sp needed
	pop	{r4, pc}
	.size	menu_add_item, .-menu_add_item
	.section	.text.menu_add_placeholder,"ax",%progbits
	.align	1
	.global	menu_add_placeholder
	.syntax unified
	.thumb
	.thumb_func
	.type	menu_add_placeholder, %function
menu_add_placeholder:
	@ args = 8, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r2, r3, r4, lr}
	movs	r4, #1
	str	r4, [sp, #8]
	ldr	r4, [sp, #28]
	str	r4, [sp, #4]
	ldr	r4, [sp, #24]
	str	r4, [sp]
	bl	menu_add
	add	sp, sp, #16
	@ sp needed
	pop	{r4, pc}
	.size	menu_add_placeholder, .-menu_add_placeholder
	.section	.text.menu_find_placeholder,"ax",%progbits
	.align	1
	.global	menu_find_placeholder
	.syntax unified
	.thumb
	.thumb_func
	.type	menu_find_placeholder, %function
menu_find_placeholder:
	@ args = 0, pretend = 0, frame = 8
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r2, r4, r5, r6, r7, r8, r9, r10, fp, lr}
	mov	r7, r2
	str	r1, [sp]
	mov	r6, r0
	cbnz	r0, .L304
.L318:
	mov	ip, #2
	.syntax unified
	sukima2434:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L304:
	cmp	r2, #0
	beq	.L318
	ldr	r0, [r0]
	bl	view_get_model
	movs	r4, #0
	ldr	r10, [r0]
	mov	r5, r0
	mov	r9, r4
	mov	fp, #24
.L306:
	cmp	r4, r10
	beq	.L313
	lsls	r3, r4, #31
	it	mi
	addmi	r1, r4, #1
	ldr	r3, [r5, #12]
	ite	mi
	submi	r1, r10, r1, lsr #1
	lsrpl	r1, r4, #1
	add	r1, r1, r3
	udiv	r3, r1, r10
	mls	r1, r10, r3, r1
	ldr	r3, [r5, #8]
	mla	r8, fp, r1, r3
	ldrb	r3, [r8, #20]	@ zero_extendqisi2
	str	r3, [sp, #4]
	cbz	r3, .L312
	mov	r0, r5
	bl	menu_is_visible
	cbnz	r0, .L310
	ldr	r3, [sp]
	cbnz	r3, .L312
	ldr	r3, [sp, #4]
	cmp	r9, #0
	bne	.L311
	ldr	r1, [r8, #8]
	str	r1, [r7]
.L311:
	mov	r9, r3
.L312:
	adds	r4, r4, #1
	b	.L306
.L310:
	ldr	r3, [r8, #8]
	str	r3, [r7]
	mov	r9, r0
.L313:
	ldr	r0, [r6]
	movs	r1, #0
	bl	view_commit_model
	mov	r0, r9
	add	sp, sp, #12
	@ sp needed
	pop	{r4, r5, r6, r7, r8, r9, r10, fp, pc}
	.size	menu_find_placeholder, .-menu_find_placeholder
	.section	.text.menu_replace_placeholder,"ax",%progbits
	.align	1
	.global	menu_replace_placeholder
	.syntax unified
	.thumb
	.thumb_func
	.type	menu_replace_placeholder, %function
menu_replace_placeholder:
	@ args = 0, pretend = 0, frame = 8
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r2, r4, r5, r6, r7, r8, r9, r10, fp, lr}
	mov	r10, r1
	mov	r9, r2
	mov	r6, r0
	cbnz	r0, .L320
.L337:
	mov	ip, #2
	.syntax unified
	sukima2528:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L320:
	cmp	r2, #0
	beq	.L337
	cmp	r3, #0
	beq	.L337
	mov	r0, r3
	bl	icon_animation_alloc
	mov	r1, r0
	mov	r4, r0
	ldr	r0, [r6]
	bl	view_tie_icon_animation
	ldr	r0, [r6]
	bl	view_get_model
	movs	r7, #0
	ldr	r1, [r0]
	mov	r5, r0
	movs	r0, #24
.L323:
	cmp	r7, r1
	bne	.L329
	movs	r5, #0
	b	.L328
.L329:
	ldr	r3, [r5, #8]
	mul	fp, r0, r7
	add	r8, r3, fp
	ldrb	r2, [r8, #20]	@ zero_extendqisi2
	cbz	r2, .L324
	ldr	r2, [r8, #8]
	cmp	r2, r10
	beq	.L325
.L324:
	adds	r7, r7, #1
	b	.L323
.L325:
	ldr	r2, [r8, #4]
	ldrb	r2, [r2, #5]	@ zero_extendqisi2
	cbz	r2, .L326
	mov	r0, r4
	str	r3, [sp, #4]
	bl	icon_animation_start
	ldr	r3, [sp, #4]
.L326:
	ldr	r2, [r5, #12]
	ldr	r10, [r8, #4]
	str	r4, [r8, #4]
	cmp	r2, r7
	str	r9, [r3, fp]
	mov	r3, #0
	strb	r3, [r8, #20]
	mov	r0, r5
	it	eq
	streq	r3, [r5, #16]
	mov	r1, r7
	bl	menu_is_visible
	mov	r4, r10
	mov	r5, r0
.L328:
	ldr	r0, [r6]
	movs	r1, #0
	bl	view_commit_model
	mov	r0, r4
	bl	icon_animation_free
	mov	r0, r5
	add	sp, sp, #12
	@ sp needed
	pop	{r4, r5, r6, r7, r8, r9, r10, fp, pc}
	.size	menu_replace_placeholder, .-menu_replace_placeholder
	.section	.text.menu_reset,"ax",%progbits
	.align	1
	.global	menu_reset
	.syntax unified
	.thumb
	.thumb_func
	.type	menu_reset, %function
menu_reset:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, r8, lr}
	mov	r5, r0
	cbnz	r0, .L339
	mov	ip, #2
	.syntax unified
	sukima2628:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L339:
	ldr	r0, [r0]
	bl	view_get_model
	movs	r6, #0
	mov	r4, r0
	mov	r8, #24
.L341:
	ldr	r3, [r4]
	cmp	r6, r3
	bcs	.L340
	ldr	r7, [r4, #8]
	mla	r7, r8, r6, r7
	adds	r6, r6, #1
	ldr	r0, [r7, #4]
	bl	icon_animation_stop
	ldr	r0, [r7, #4]
	bl	icon_animation_free
	b	.L341
.L340:
	movs	r3, #0
	ldr	r0, [r5]
	str	r3, [r4]
	str	r3, [r4, #12]
	movs	r1, #1
	pop	{r4, r5, r6, r7, r8, lr}
	b	view_commit_model
	.size	menu_reset, .-menu_reset
	.section	.text.menu_free,"ax",%progbits
	.align	1
	.global	menu_free
	.syntax unified
	.thumb
	.thumb_func
	.type	menu_free, %function
menu_free:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, lr}
	mov	r4, r0
	cbnz	r0, .L343
	mov	ip, #2
	.syntax unified
	sukima2676:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L343:
	bl	menu_reset
	ldr	r0, [r4]
	bl	view_get_model
	movs	r6, #0
	mov	r5, r0
	str	r6, [r0]
	ldr	r0, [r0, #8]
	bl	free
	movs	r3, #1
	strd	r3, r6, [r5, #4]
	mov	r1, r6
	ldr	r0, [r4]
	bl	view_commit_model
	ldr	r0, [r4]
	bl	view_free
	ldr	r0, [r4, #4]
	bl	furi_timer_free
	mov	r0, r4
	pop	{r4, r5, r6, lr}
	b	free
	.size	menu_free, .-menu_free
	.section	.text.menu_get_selected_item,"ax",%progbits
	.align	1
	.global	menu_get_selected_item
	.syntax unified
	.thumb
	.thumb_func
	.type	menu_get_selected_item, %function
menu_get_selected_item:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, lr}
	mov	r4, r0
	cbnz	r0, .L345
	mov	ip, #2
	.syntax unified
	sukima2714:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L345:
	ldr	r0, [r0]
	bl	view_get_model
	ldr	r3, [r0]
	ldr	r2, [r0, #12]
	cmp	r2, r3
	it	cc
	ldrcc	r3, [r0, #8]
	ldr	r0, [r4]
	ittet	cc
	movcc	r1, #24
	mlacc	r3, r1, r2, r3
	movcs	r5, #0
	ldrcc	r5, [r3, #8]
	movs	r1, #0
	bl	view_commit_model
	mov	r0, r5
	pop	{r3, r4, r5, pc}
	.size	menu_get_selected_item, .-menu_get_selected_item
	.section	.text.menu_set_selected_item,"ax",%progbits
	.align	1
	.global	menu_set_selected_item
	.syntax unified
	.thumb
	.thumb_func
	.type	menu_set_selected_item, %function
menu_set_selected_item:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, lr}
	mov	r5, r1
	mov	r4, r0
	cbnz	r0, .L349
	mov	ip, #2
	.syntax unified
	sukima2750:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L349:
	ldr	r0, [r0]
	bl	view_get_model
	ldr	r1, [r0]
	movs	r3, #0
	movs	r6, #24
.L350:
	cmp	r3, r1
	bne	.L352
	movs	r3, #0
.L353:
	str	r3, [r0, #12]
	movs	r1, #1
	ldr	r0, [r4]
	pop	{r4, r5, r6, lr}
	b	view_commit_model
.L352:
	ldr	r2, [r0, #8]
	mla	r2, r6, r3, r2
	ldr	r2, [r2, #8]
	cmp	r2, r5
	beq	.L351
	adds	r3, r3, #1
	b	.L350
.L351:
	cmp	r3, r1
	it	cs
	movcs	r3, #0
	b	.L353
	.size	menu_set_selected_item, .-menu_set_selected_item
