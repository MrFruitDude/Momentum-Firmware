@ Main firmware build of applications/services/gui/modules/widget_elements/widget_element_text_scroll.c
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
	.file	"widget_element_text_scroll.c"
	.text
	.section	.text.widget_element_text_scroll_free,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	widget_element_text_scroll_free, %function
widget_element_text_scroll_free:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, lr}
	ldr	r5, [r0, #12]
	movs	r6, #0
	mov	r4, r0
	str	r6, [r5]
	ldr	r0, [r5, #8]
	bl	free
	movs	r3, #1
	strd	r3, r6, [r5, #4]
	ldr	r0, [r5, #16]
	bl	free
	ldr	r0, [r4, #12]
	bl	free
	ldr	r0, [r4, #16]
	bl	furi_mutex_free
	mov	r0, r4
	pop	{r4, r5, r6, lr}
	b	free
	.size	widget_element_text_scroll_free, .-widget_element_text_scroll_free
	.section	.text.widget_element_text_scroll_input,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	widget_element_text_scroll_input, %function
widget_element_text_scroll_input:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, lr}
	mov	r4, r1
	mov	r5, r0
	mov	r1, #-1
	ldr	r0, [r4, #16]
	bl	furi_mutex_acquire
	ldrb	r3, [r5, #5]	@ zero_extendqisi2
	cmp	r3, #2
	beq	.L3
	cmp	r3, #4
	bne	.L8
.L3:
	ldrb	r2, [r5, #4]	@ zero_extendqisi2
	ldr	r3, [r4, #12]
	cbnz	r2, .L5
	ldrh	r2, [r3, #22]
	cbz	r2, .L6
	subs	r2, r2, #1
.L15:
	strh	r2, [r3, #22]	@ movhi
.L6:
	movs	r5, #1
.L4:
	ldr	r0, [r4, #16]
	bl	furi_mutex_release
	mov	r0, r5
	pop	{r3, r4, r5, pc}
.L5:
	cmp	r2, #1
	bne	.L8
	ldrh	r1, [r3, #20]
	cmp	r1, #1
	bls	.L6
	ldrh	r2, [r3, #22]
	subs	r1, r1, #1
	cmp	r2, r1
	bge	.L6
	adds	r2, r2, #1
	b	.L15
.L8:
	movs	r5, #0
	b	.L4
	.size	widget_element_text_scroll_input, .-widget_element_text_scroll_input
	.section	.text.widget_element_text_scroll_draw,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	widget_element_text_scroll_draw, %function
widget_element_text_scroll_draw:
	@ args = 0, pretend = 0, frame = 16
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, r8, r9, r10, fp, lr}
	sub	sp, sp, #28
	mov	r5, r0
	str	r1, [sp, #8]
	ldr	r3, [sp, #8]
	mov	r1, #-1
	ldr	r0, [r3, #16]
	bl	furi_mutex_acquire
	ldr	r3, [sp, #8]
	ldr	r4, [r3, #12]
	ldrb	r3, [r4, #24]	@ zero_extendqisi2
	movs	r7, #0
	cmp	r3, #0
	bne	.L17
	mov	r8, r7
	ldr	r10, [r4, #16]
	bfi	r8, r7, #24, #8
	mov	fp, r7
	mov	r6, r7
.L31:
	bfc	r8, #28, #4
	movs	r2, #0
	mov	r9, #1
.L18:
	ldrb	r3, [r10, r6]	@ zero_extendqisi2
	cmp	r3, #27
	beq	.L21
	cbz	r2, .L32
	bfi	r8, r7, #28, #4
.L32:
	ldrd	r3, r2, [r4]
	bfi	r8, r6, #0, #24
	cmp	r3, r2
	bfi	r8, r9, #24, #4
	bcc	.L23
	cmp	r2, #8
	mov	r1, r2
	it	cc
	movcc	r1, #8
	cmp	r2, r1, lsl #1
	lsl	r3, r1, #1
	bcc	.L24
.L26:
	bl	abort
.L21:
	adds	r1, r6, #1
	ldrb	r3, [r10, r1]	@ zero_extendqisi2
	cmp	r3, #99
	beq	.L47
	cmp	r3, #114
	beq	.L48
	cmp	r3, #35
	beq	.L49
	cmp	r3, #42
	beq	.L50
	cbz	r3, .L20
.L19:
	adds	r1, r6, #2
.L20:
	mov	r6, r1
	b	.L18
.L47:
	movs	r2, #1
	movs	r7, #4
	b	.L19
.L48:
	movs	r2, #1
	mov	r7, r2
	b	.L19
.L49:
	mov	r9, #0
	b	.L19
.L50:
	mov	r9, #2
	b	.L19
.L24:
	cmp	r3, #1073741824
	str	r3, [sp, #12]
	bcs	.L26
	ldr	r0, [r4, #8]
	lsls	r1, r1, #3
	bl	realloc
	cmp	r0, #0
	beq	.L26
	ldr	r3, [sp, #12]
	str	r0, [r4, #8]
	str	r3, [r4, #4]
.L23:
	ldr	r3, [r4]
	ldr	r2, [r4, #8]
	adds	r1, r3, #1
	str	r1, [r4]
	mov	r0, r5
	str	r8, [r2, r3, lsl #2]	@ unaligned
	mov	r1, r9
	bl	canvas_set_font
	mov	r1, r9
	mov	r0, r5
	bl	canvas_get_font_params
	ldrb	r3, [r0, #2]	@ zero_extendqisi2
	ldrb	r2, [r4, #15]	@ zero_extendqisi2
	add	r3, r3, fp
	uxth	r3, r3
	cmp	r2, r3
	ittt	cc
	ldrhcc	r3, [r4, #20]
	addcc	r3, r3, #1
	strhcc	r3, [r4, #20]	@ movhi
	ldrb	r3, [r0]	@ zero_extendqisi2
	add	r3, r3, fp
	uxth	fp, r3
	movs	r2, #0
	add	r3, r10, r6
.L33:
	sub	r6, r3, r10
	mov	r0, r3
	ldrb	r1, [r3], #1	@ zero_extendqisi2
	cmp	r1, #0
	beq	.L29
	cmp	r1, #10
	bne	.L30
	mov	r3, #0
	adds	r6, r6, #1
	strb	r3, [r0]
	b	.L31
.L30:
	mov	r0, r5
	strd	r2, r3, [sp, #12]
	bl	canvas_glyph_width
	ldr	r2, [sp, #12]
	ldrb	r1, [r4, #14]	@ zero_extendqisi2
	ldr	r3, [sp, #16]
	add	r0, r0, r2
	uxtb	r2, r0
	cmp	r1, r2
	bcs	.L33
	b	.L32
.L37:
	ldrb	r1, [fp, #3]	@ zero_extendqisi2
	mov	r0, r5
	and	r1, r1, #15
	bl	canvas_set_font
	ldrb	r2, [fp, #3]	@ zero_extendqisi2
	cmp	r2, #15
	bhi	.L40
	ldrb	r6, [r4, #12]	@ zero_extendqisi2
.L41:
	ldr	r1, [r4]
	adds	r2, r7, #1
	cmp	r1, r2
	bls	.L51
	ldr	r2, [fp, #4]
	ldr	r1, [r4, #16]
	ubfx	r2, r2, #0, #24
	mov	r3, #0
	ldrb	r10, [r1, r2]	@ zero_extendqisi2
	strb	r3, [r1, r2]
	add	r9, r1, r2
.L43:
	ldrd	r2, r1, [sp, #16]
	ldr	r1, [r2, r1]
	ldr	r2, [r4, #16]
	ldrb	r3, [fp, #3]	@ zero_extendqisi2
	ubfx	r1, r1, #0, #24
	add	r2, r2, r1
	str	r2, [sp, #4]
	movs	r2, #2
	str	r2, [sp]
	lsrs	r3, r3, #4
	mov	r2, r8
	mov	r1, r6
	mov	r0, r5
	bl	canvas_draw_str_aligned
	cmp	r9, #0
	beq	.L44
	strb	r10, [r9]
.L44:
	ldr	r3, [sp, #12]
	ldrb	r3, [r3]	@ zero_extendqisi2
	add	r3, r3, r8
	uxtb	r8, r3
.L36:
	adds	r7, r7, #1
	b	.L35
.L40:
	and	r2, r2, #240
	cmp	r2, #64
	bne	.L42
	ldrb	r6, [r4, #12]	@ zero_extendqisi2
	ldrb	r2, [r4, #14]	@ zero_extendqisi2
	add	r6, r6, r2
	lsrs	r6, r6, #1
	b	.L41
.L42:
	cmp	r2, #16
	itttt	eq
	ldrbeq	r6, [r4, #12]	@ zero_extendqisi2
	ldrbeq	r2, [r4, #14]	@ zero_extendqisi2
	addeq	r6, r6, r2
	uxtbeq	r6, r6
	b	.L41
.L51:
	mov	r10, #0
	mov	r9, r10
	b	.L43
.L29:
	movs	r3, #1
	strb	r3, [r4, #24]
.L17:
	ldr	r3, [r4]
	cmp	r3, #0
	beq	.L34
	ldrb	r8, [r4, #13]	@ zero_extendqisi2
	ldrb	r6, [r4, #12]	@ zero_extendqisi2
	movs	r7, #0
.L35:
	ldr	r3, [r4]
	cmp	r3, r7
	bls	.L46
	ldrh	r2, [r4, #22]
	uxth	r3, r7
	cmp	r2, r3
	bhi	.L36
	lsls	r3, r7, #2
	str	r3, [sp, #20]
	ldr	r3, [r4, #8]
	str	r3, [sp, #16]
	add	fp, r3, r7, lsl #2
	mov	r0, r5
	ldrb	r1, [fp, #3]	@ zero_extendqisi2
	and	r1, r1, #15
	bl	canvas_get_font_params
	ldrb	r2, [r4, #13]	@ zero_extendqisi2
	ldrb	r1, [r0, #3]	@ zero_extendqisi2
	str	r0, [sp, #12]
	ldrb	r0, [r4, #15]	@ zero_extendqisi2
	add	r1, r1, r8
	add	r2, r2, r0
	cmp	r1, r2
	ble	.L37
.L46:
	ldrh	r0, [r4, #20]
	cmp	r0, #1
	bls	.L34
	ldrb	r1, [r4, #12]	@ zero_extendqisi2
	ldrb	r6, [r4, #14]	@ zero_extendqisi2
	ldrb	r3, [r4, #15]	@ zero_extendqisi2
	ldrb	r2, [r4, #13]	@ zero_extendqisi2
	str	r0, [sp, #4]
	ldrh	r0, [r4, #22]
	str	r0, [sp]
	add	r1, r1, r6
	adds	r1, r1, #4
	mov	r0, r5
	bl	elements_scrollbar_pos
.L34:
	ldr	r3, [sp, #8]
	ldr	r0, [r3, #16]
	add	sp, sp, #28
	@ sp needed
	pop	{r4, r5, r6, r7, r8, r9, r10, fp, lr}
	b	furi_mutex_release
	.size	widget_element_text_scroll_draw, .-widget_element_text_scroll_draw
	.section	.text.widget_element_text_scroll_create,"ax",%progbits
	.align	1
	.global	widget_element_text_scroll_create
	.syntax unified
	.thumb
	.thumb_func
	.type	widget_element_text_scroll_create, %function
widget_element_text_scroll_create:
	@ args = 4, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, r8, lr}
	mov	r8, r0
	movs	r0, #28
	mov	r7, r1
	mov	r5, r2
	mov	r6, r3
	bl	malloc
	subs	r5, r5, #4
	movs	r3, #1
	strb	r6, [r0, #15]
	movs	r6, #0
	mov	r4, r0
	str	r3, [r0, #20]
	strd	r6, r6, [r0]
	strb	r8, [r0, #12]
	strb	r7, [r0, #13]
	strb	r5, [r0, #14]
	str	r6, [r0, #8]
	ldr	r0, [sp, #24]
	bl	strdup
	str	r0, [r4, #16]
	movs	r0, #24
	bl	malloc
	ldr	r3, .L69
	str	r3, [r0]
	ldr	r3, .L69+4
	str	r3, [r0, #4]
	ldr	r3, .L69+8
	str	r6, [r0, #20]
	mov	r5, r0
	strd	r3, r4, [r0, #8]
	mov	r0, r6
	bl	furi_mutex_alloc
	str	r0, [r5, #16]
	mov	r0, r5
	pop	{r4, r5, r6, r7, r8, pc}
.L70:
	.align	2
.L69:
	.word	widget_element_text_scroll_draw
	.word	widget_element_text_scroll_input
	.word	widget_element_text_scroll_free
	.size	widget_element_text_scroll_create, .-widget_element_text_scroll_create
