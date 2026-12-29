@ Main firmware build of applications/services/gui/modules/button_panel.c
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
	.file	"button_panel.c"
	.text
	.section	.text.ButtonMatrix_reset,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	ButtonMatrix_reset, %function
ButtonMatrix_reset:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, r6, r7, r8, r9, lr}
	movs	r5, #0
	mov	r4, r0
	mov	r8, #12
	mov	r7, r5
	mov	r9, #1
.L2:
	ldr	r3, [r4]
	cmp	r3, r5
	bhi	.L3
	movs	r3, #0
	str	r3, [r4]
	pop	{r3, r4, r5, r6, r7, r8, r9, pc}
.L3:
	ldr	r2, [r4, #8]
	mul	r3, r8, r5
	adds	r6, r2, r3
	str	r7, [r2, r3]
	ldr	r0, [r6, #8]
	bl	free
	adds	r5, r5, #1
	strd	r9, r7, [r6, #4]
	b	.L2
	.size	ButtonMatrix_reset, .-ButtonMatrix_reset
	.section	.text.button_panel_get_item,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	button_panel_get_item, %function
button_panel_get_item:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, r6, r7, r8, r9, lr}
	ldrh	r3, [r0, #20]
	cmp	r3, r1
	mov	r4, r0
	mov	r5, r1
	mov	r7, r2
	bhi	.L5
.L23:
	mov	ip, #2
	.syntax unified
	sukima49:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L5:
	ldrh	r3, [r0, #22]
	cmp	r3, r2
	bls	.L23
	ldr	r3, [r0]
	adds	r6, r1, #1
	cmp	r6, r3
	bcc	.L7
	ldr	r2, [r0, #4]
	cmp	r6, r2
	bls	.L8
	cmp	r6, #8
	mov	r3, r6
	it	cc
	movcc	r3, #8
	cmp	r2, r3, lsl #1
	lsl	r8, r3, #1
	bcc	.L9
.L10:
	bl	abort
.L9:
	movs	r1, #24
	ldr	r0, [r0, #8]
	muls	r1, r3, r1
	bl	realloc
	cmp	r0, #0
	beq	.L10
	strd	r8, r0, [r4, #4]
.L8:
	ldr	r3, [r4]
	ldr	r1, [r4, #8]
	mov	lr, #12
	movs	r2, #0
.L11:
	cmp	r6, r3
	bhi	.L12
	str	r6, [r4]
.L7:
	movs	r3, #12
	ldr	r8, [r4, #8]
	muls	r5, r3, r5
	adds	r6, r7, #1
	ldr	r3, [r8, r5]
	cmp	r6, r3
	add	r4, r8, r5
	bcc	.L13
	ldr	r3, [r4, #4]
	cmp	r6, r3
	bls	.L14
	cmp	r6, #8
	mov	r1, r6
	it	cc
	movcc	r1, #8
	cmp	r3, r1, lsl #1
	lsl	r9, r1, #1
	bcs	.L10
	ldr	r0, [r4, #8]
	lsls	r1, r1, #3
	bl	realloc
	cmp	r0, #0
	beq	.L10
	strd	r9, r0, [r4, #4]
.L14:
	ldr	r3, [r8, r5]
	ldr	r2, [r4, #8]
	movs	r1, #0
.L15:
	cmp	r6, r3
	bhi	.L16
	str	r6, [r8, r5]
.L13:
	ldr	r0, [r4, #8]
	add	r0, r0, r7, lsl #2
	pop	{r3, r4, r5, r6, r7, r8, r9, pc}
.L12:
	mul	ip, lr, r3
	add	r0, r1, ip
	str	r2, [r1, ip]
	adds	r3, r3, #1
	strd	r2, r2, [r0, #4]
	b	.L11
.L16:
	str	r1, [r2, r3, lsl #2]
	adds	r3, r3, #1
	b	.L15
	.size	button_panel_get_item, .-button_panel_get_item
	.section	.text.button_panel_view_input_callback,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	button_panel_view_input_callback, %function
button_panel_view_input_callback:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, r8, lr}
	ldrb	r3, [r0, #4]	@ zero_extendqisi2
	cmp	r3, #4
	mov	r5, r0
	mov	r4, r1
	bne	.L59
	ldrb	r7, [r0, #5]	@ zero_extendqisi2
	ldr	r0, [r1]
	cmp	r7, #1
	ittt	ls
	eorls	r3, r7, #1
	andls	r3, r3, #1
	strbls	r3, [r1, #4]
	bl	view_get_model
	ldrh	r1, [r0, #24]
	ldrh	r2, [r0, #26]
	bl	button_panel_get_item
	ldr	r6, [r0]
	ldr	r0, [r4]
	movs	r1, #1
	bl	view_commit_model
	cbz	r6, .L27
	ldr	r3, [r6, #4]
	cbz	r3, .L27
	ldr	r1, [r6]
	ldr	r0, [r6, #20]
	mov	r2, r7
	blx	r3
.L27:
	movs	r0, #1
.L25:
	ldrb	r3, [r4, #4]	@ zero_extendqisi2
	cbnz	r3, .L28
	ldrb	r3, [r5, #5]	@ zero_extendqisi2
	cmp	r3, #1
	bls	.L28
	ldrb	r3, [r5, #4]	@ zero_extendqisi2
	cmp	r3, #3
	bhi	.L28
	tbb	[pc, r3]
.L30:
	.byte	(.L33-.L30)/2
	.byte	(.L32-.L30)/2
	.byte	(.L31-.L30)/2
	.byte	(.L29-.L30)/2
	.p2align 1
.L59:
	movs	r0, #0
	b	.L25
.L33:
	ldr	r0, [r4]
	bl	view_get_model
	ldrh	r7, [r0, #26]
	ldrh	r6, [r0, #24]
	mov	r5, r0
	cbz	r7, .L42
	subs	r7, r7, #1
	mov	r8, #0
.L36:
	ldrh	r3, [r5, #20]
	cmp	r8, r3
	bcc	.L38
.L37:
	ldrh	r3, [r5, #20]
	cmp	r8, r3
	beq	.L42
	strh	r6, [r5, #24]	@ movhi
	strh	r7, [r5, #26]	@ movhi
.L42:
	ldr	r0, [r4]
	movs	r1, #1
	bl	view_commit_model
	movs	r0, #1
.L28:
	pop	{r4, r5, r6, r7, r8, pc}
.L38:
	ldrh	r6, [r5, #24]
	add	r6, r6, r8
	udiv	r2, r6, r3
	mls	r6, r3, r2, r6
	mov	r1, r6
	mov	r2, r7
	mov	r0, r5
	bl	button_panel_get_item
	ldr	r3, [r0]
	cmp	r3, #0
	bne	.L37
	add	r8, r8, #1
	b	.L36
.L32:
	ldr	r0, [r4]
	bl	view_get_model
	ldrh	r3, [r0, #22]
	ldrh	r6, [r0, #26]
	ldrh	r8, [r0, #24]
	subs	r3, r3, #1
	cmp	r6, r3
	mov	r5, r0
	bge	.L42
	adds	r6, r6, #1
	uxth	r6, r6
	movs	r7, #0
.L43:
	ldrh	r3, [r5, #20]
	cmp	r7, r3
	bcc	.L45
.L44:
	ldrh	r3, [r5, #20]
	cmp	r7, r3
	beq	.L42
	strh	r8, [r5, #24]	@ movhi
.L67:
	strh	r6, [r5, #26]	@ movhi
	b	.L42
.L45:
	ldrh	r1, [r5, #24]
	add	r1, r1, r7
	mov	r0, r5
	udiv	r2, r1, r3
	mls	r1, r3, r2, r1
	mov	r2, r6
	uxth	r8, r1
	bl	button_panel_get_item
	ldr	r3, [r0]
	cmp	r3, #0
	bne	.L44
	adds	r7, r7, #1
	b	.L43
.L29:
	ldr	r0, [r4]
	bl	view_get_model
	ldrh	r7, [r0, #24]
	ldrh	r6, [r0, #26]
	mov	r5, r0
	cmp	r7, #0
	beq	.L42
	subs	r7, r7, #1
	mov	r8, #0
.L49:
	ldrh	r3, [r5, #22]
	cmp	r8, r3
	bcc	.L51
.L50:
	ldrh	r3, [r5, #22]
	cmp	r8, r3
	beq	.L42
	strh	r7, [r5, #24]	@ movhi
	b	.L67
.L51:
	ldrh	r6, [r5, #26]
	add	r6, r6, r8
	udiv	r2, r6, r3
	mls	r6, r3, r2, r6
	mov	r2, r6
	mov	r1, r7
	mov	r0, r5
	bl	button_panel_get_item
	ldr	r3, [r0]
	cmp	r3, #0
	bne	.L50
	add	r8, r8, #1
	b	.L49
.L31:
	ldr	r0, [r4]
	bl	view_get_model
	ldrh	r3, [r0, #20]
	ldrh	r6, [r0, #24]
	ldrh	r8, [r0, #26]
	subs	r3, r3, #1
	cmp	r6, r3
	mov	r5, r0
	bge	.L42
	adds	r6, r6, #1
	uxth	r6, r6
	movs	r7, #0
.L55:
	ldrh	r3, [r5, #22]
	cmp	r7, r3
	bcc	.L57
.L56:
	ldrh	r3, [r5, #22]
	cmp	r7, r3
	beq	.L42
	strh	r6, [r5, #24]	@ movhi
	strh	r8, [r5, #26]	@ movhi
	b	.L42
.L57:
	ldrh	r2, [r5, #26]
	add	r2, r2, r7
	mov	r0, r5
	udiv	r1, r2, r3
	mls	r2, r3, r1, r2
	mov	r1, r6
	uxth	r8, r2
	bl	button_panel_get_item
	ldr	r3, [r0]
	cmp	r3, #0
	bne	.L56
	adds	r7, r7, #1
	b	.L55
	.size	button_panel_view_input_callback, .-button_panel_view_input_callback
	.section	.text.button_panel_view_draw_callback,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	button_panel_view_draw_callback, %function
button_panel_view_draw_callback:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, r6, r7, lr}
	mov	r5, r1
	mov	r6, r0
	bl	canvas_clear
	movs	r1, #1
	mov	r0, r6
	bl	canvas_set_color
	ldr	r4, [r5, #12]
.L70:
	cbz	r4, .L71
	ldr	r3, [r4, #8]
	ldrh	r2, [r4, #6]
	ldrh	r1, [r4, #4]
	mov	r0, r6
	bl	canvas_draw_icon
	ldr	r4, [r4]
	b	.L70
.L74:
	mov	r1, r4
	mov	r2, r7
	mov	r0, r5
	bl	button_panel_get_item
	ldr	r1, [r0]
	cbz	r1, .L72
	ldrh	r2, [r5, #24]
	ldr	r3, [r1, #12]
	cmp	r2, r4
	bne	.L73
	ldrh	r2, [r5, #26]
	cmp	r2, r7
	it	eq
	ldreq	r3, [r1, #16]
.L73:
	ldrh	r2, [r1, #10]
	ldrh	r1, [r1, #8]
	mov	r0, r6
	bl	canvas_draw_icon
.L72:
	adds	r7, r7, #1
.L75:
	ldrh	r3, [r5, #22]
	cmp	r3, r7
	bhi	.L74
	adds	r4, r4, #1
.L71:
	ldrh	r3, [r5, #20]
	cmp	r3, r4
	bhi	.L78
	ldr	r4, [r5, #16]
.L77:
	cbz	r4, .L68
	ldrb	r1, [r4, #8]	@ zero_extendqisi2
	mov	r0, r6
	bl	canvas_set_font
	ldr	r3, [r4, #12]
	ldrh	r2, [r4, #6]
	ldrh	r1, [r4, #4]
	mov	r0, r6
	bl	canvas_draw_str
	ldr	r4, [r4]
	b	.L77
.L78:
	movs	r7, #0
	b	.L75
.L68:
	pop	{r3, r4, r5, r6, r7, pc}
	.size	button_panel_view_draw_callback, .-button_panel_view_draw_callback
	.section	.text.button_panel_alloc,"ax",%progbits
	.align	1
	.global	button_panel_alloc
	.syntax unified
	.thumb
	.thumb_func
	.type	button_panel_alloc, %function
button_panel_alloc:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	movs	r0, #8
	bl	malloc
	mov	r4, r0
	bl	view_alloc
	movs	r1, #2
	str	r0, [r4]
	bl	view_set_orientation
	ldr	r0, [r4]
	mov	r1, r4
	bl	view_set_context
	movs	r2, #28
	ldr	r0, [r4]
	movs	r1, #2
	bl	view_allocate_model
	ldr	r0, [r4]
	ldr	r1, .L83
	bl	view_set_draw_callback
	ldr	r1, .L83+4
	ldr	r0, [r4]
	bl	view_set_input_callback
	ldr	r0, [r4]
	bl	view_get_model
	movs	r3, #0
	strd	r3, r3, [r0]
	strd	r3, r3, [r0, #16]
	str	r3, [r0, #8]
	str	r3, [r0, #24]
	movs	r1, #1
	ldr	r0, [r4]
	bl	view_commit_model
	mov	r0, r4
	pop	{r4, pc}
.L84:
	.align	2
.L83:
	.word	button_panel_view_draw_callback
	.word	button_panel_view_input_callback
	.size	button_panel_alloc, .-button_panel_alloc
	.section	.text.button_panel_reserve,"ax",%progbits
	.align	1
	.global	button_panel_reserve
	.syntax unified
	.thumb
	.thumb_func
	.type	button_panel_reserve, %function
button_panel_reserve:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, r6, r7, lr}
	mov	r6, r0
	mov	r4, r2
	mov	r7, r1
	cbnz	r1, .L86
.L95:
	mov	ip, #2
	.syntax unified
	sukima596:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L86:
	cmp	r2, #0
	beq	.L95
	ldr	r0, [r0]
	bl	view_get_model
	ldr	r3, [r0]
	strh	r4, [r0, #22]	@ movhi
	uxth	r4, r4
	cmp	r4, r3
	it	cc
	movcc	r4, r3
	mov	r5, r0
	strh	r7, [r0, #20]	@ movhi
	cbnz	r4, .L88
	ldr	r0, [r0, #8]
	bl	free
	strd	r4, r4, [r5]
	str	r4, [r5, #8]
.L89:
	movs	r3, #0
	ldr	r0, [r6]
	str	r3, [r5, #16]
	movs	r1, #1
	pop	{r3, r4, r5, r6, r7, lr}
	b	view_commit_model
.L88:
	ldr	r3, .L96
	cmp	r4, r3
	bls	.L90
.L91:
	bl	abort
.L90:
	movs	r1, #12
	ldr	r0, [r0, #8]
	muls	r1, r4, r1
	bl	realloc
	cmp	r0, #0
	beq	.L91
	strd	r4, r0, [r5, #4]
	b	.L89
.L97:
	.align	2
.L96:
	.word	357913941
	.size	button_panel_reserve, .-button_panel_reserve
	.section	.text.button_panel_reset,"ax",%progbits
	.align	1
	.global	button_panel_reset
	.syntax unified
	.thumb
	.thumb_func
	.type	button_panel_reset, %function
button_panel_reset:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, r6, r7, r8, r9, lr}
	mov	r5, r0
	cbnz	r0, .L99
	mov	ip, #2
	.syntax unified
	sukima669:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L99:
	ldr	r0, [r0]
	bl	view_get_model
	movs	r6, #0
	mov	r4, r0
	mov	r7, r6
.L100:
	ldrh	r3, [r4, #20]
	cmp	r3, r6
	bhi	.L107
	ldr	r3, [r4, #16]
	str	r7, [r4, #24]
	strd	r7, r7, [r4, #16]
.L103:
	cbnz	r3, .L104
	ldr	r0, [r4, #12]
	str	r3, [r4, #12]
.L105:
	cbnz	r0, .L106
	mov	r0, r4
	bl	ButtonMatrix_reset
	ldr	r0, [r5]
	movs	r1, #1
	pop	{r3, r4, r5, r6, r7, r8, r9, lr}
	b	view_commit_model
.L101:
	mov	r2, r8
	mov	r1, r6
	mov	r0, r4
	bl	button_panel_get_item
	mov	r9, r0
	ldr	r0, [r0]
	bl	free
	add	r8, r8, #1
	str	r7, [r9]
.L102:
	ldrh	r3, [r4, #22]
	cmp	r3, r8
	bhi	.L101
	adds	r6, r6, #1
	b	.L100
.L107:
	mov	r8, #0
	b	.L102
.L104:
	ldr	r6, [r3]
	mov	r0, r3
	bl	free
	mov	r3, r6
	b	.L103
.L106:
	ldr	r6, [r0]
	bl	free
	mov	r0, r6
	b	.L105
	.size	button_panel_reset, .-button_panel_reset
	.section	.text.button_panel_free,"ax",%progbits
	.align	1
	.global	button_panel_free
	.syntax unified
	.thumb
	.thumb_func
	.type	button_panel_free, %function
button_panel_free:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, r6, r7, lr}
	mov	r5, r0
	cbnz	r0, .L109
	mov	ip, #2
	.syntax unified
	sukima759:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L109:
	bl	button_panel_reset
	ldr	r0, [r5]
	bl	view_get_model
	movs	r3, #0
	ldr	r6, [r0, #16]
	str	r3, [r0, #16]
	mov	r4, r0
.L110:
	cbnz	r6, .L111
	mov	r0, r4
	bl	ButtonMatrix_reset
	ldr	r0, [r4, #8]
	bl	free
	movs	r1, #1
	strd	r1, r6, [r4, #4]
	ldr	r0, [r5]
	bl	view_commit_model
	ldr	r0, [r5]
	bl	view_free
	mov	r0, r5
	pop	{r3, r4, r5, r6, r7, lr}
	b	free
.L111:
	ldr	r7, [r6]
	mov	r0, r6
	bl	free
	mov	r6, r7
	b	.L110
	.size	button_panel_free, .-button_panel_free
	.section	.text.button_panel_add_item,"ax",%progbits
	.align	1
	.global	button_panel_add_item
	.syntax unified
	.thumb
	.thumb_func
	.type	button_panel_add_item, %function
button_panel_add_item:
	@ args = 24, pretend = 0, frame = 8
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r2, r4, r5, r6, r7, r8, r9, r10, fp, lr}
	mov	r10, r2
	mov	r2, r3
	ldrd	fp, r3, [sp, #64]
	ldrd	r7, r6, [sp, #56]
	ldrh	r9, [sp, #48]
	ldrh	r8, [sp, #52]
	str	r3, [sp]
	mov	r5, r1
	mov	r4, r0
	cbnz	r0, .L113
.L115:
	mov	ip, #2
	.syntax unified
	sukima819:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L113:
	ldr	r0, [r0]
	str	r2, [sp, #4]
	bl	view_get_model
	ldr	r2, [sp, #4]
	mov	r1, r10
	bl	button_panel_get_item
	ldr	r2, [r0]
	mov	r10, r0
	cmp	r2, #0
	bne	.L115
	movs	r0, #24
	bl	malloc
	ldr	r3, [sp]
	str	r0, [r10]
	strd	r7, r6, [r0, #12]
	str	fp, [r0, #4]
	str	r3, [r0, #20]
	strh	r9, [r0, #8]	@ movhi
	strh	r8, [r0, #10]	@ movhi
	str	r5, [r0]
	ldr	r0, [r4]
	movs	r1, #1
	add	sp, sp, #12
	@ sp needed
	pop	{r4, r5, r6, r7, r8, r9, r10, fp, lr}
	b	view_commit_model
	.size	button_panel_add_item, .-button_panel_add_item
	.section	.text.button_panel_get_view,"ax",%progbits
	.align	1
	.global	button_panel_get_view
	.syntax unified
	.thumb
	.thumb_func
	.type	button_panel_get_view, %function
button_panel_get_view:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, lr}
	cbnz	r0, .L117
	mov	ip, #2
	.syntax unified
	sukima864:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L117:
	ldr	r0, [r0]
	pop	{r3, pc}
	.size	button_panel_get_view, .-button_panel_get_view
	.section	.text.button_panel_add_label,"ax",%progbits
	.align	1
	.global	button_panel_add_label
	.syntax unified
	.thumb
	.thumb_func
	.type	button_panel_add_label, %function
button_panel_add_label:
	@ args = 4, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, r6, r7, r8, r9, lr}
	ldr	r4, [sp, #32]
	mov	r8, r1
	mov	r9, r2
	mov	r7, r3
	mov	r5, r0
	cbnz	r0, .L119
	mov	ip, #2
	.syntax unified
	sukima890:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L119:
	ldr	r0, [r0]
	bl	view_get_model
	mov	r6, r0
	movs	r0, #16
	bl	malloc
	cbnz	r0, .L120
	bl	abort
.L120:
	ldr	r3, [r6, #16]
	str	r3, [r0]
	str	r0, [r6, #16]
	strb	r7, [r0, #8]
	strh	r8, [r0, #4]	@ movhi
	strh	r9, [r0, #6]	@ movhi
	str	r4, [r0, #12]
	movs	r1, #1
	ldr	r0, [r5]
	pop	{r3, r4, r5, r6, r7, r8, r9, lr}
	b	view_commit_model
	.size	button_panel_add_label, .-button_panel_add_label
	.section	.text.button_panel_add_icon,"ax",%progbits
	.align	1
	.global	button_panel_add_icon
	.syntax unified
	.thumb
	.thumb_func
	.type	button_panel_add_icon, %function
button_panel_add_icon:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r5, r6, r7, r8, r9, lr}
	mov	r8, r1
	mov	r9, r2
	mov	r6, r3
	mov	r5, r0
	cbnz	r0, .L122
	mov	ip, #2
	.syntax unified
	sukima934:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L122:
	ldr	r0, [r0]
	bl	view_get_model
	mov	r7, r0
	movs	r0, #16
	bl	malloc
	cbnz	r0, .L123
	bl	abort
.L123:
	ldr	r3, [r7, #12]
	str	r3, [r0]
	movs	r1, #1
	str	r0, [r7, #12]
	strd	r6, r6, [r0, #8]
	strh	r8, [r0, #4]	@ movhi
	strh	r9, [r0, #6]	@ movhi
	ldr	r0, [r5]
	pop	{r5, r6, r7, r8, r9, lr}
	b	view_commit_model
	.size	button_panel_add_icon, .-button_panel_add_icon
