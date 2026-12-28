@ Main firmware build of applications/main/subghz/views/transmitter.c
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
	.file	"transmitter.c"
	.text
	.section	.text.subghz_view_transmitter_enter,"ax",%progbits
	.align	1
	.global	subghz_view_transmitter_enter
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_view_transmitter_enter, %function
subghz_view_transmitter_enter:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	bx	lr
	.size	subghz_view_transmitter_enter, .-subghz_view_transmitter_enter
	.section	.rodata.subghz_view_transmitter_input.str1.1,"aMS",%progbits,1
.LC0:
	.ascii	"%01X\000"
	.section	.text.subghz_view_transmitter_input,"ax",%progbits
	.align	1
	.global	subghz_view_transmitter_input
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_view_transmitter_input, %function
subghz_view_transmitter_input:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, lr}
	mov	r5, r0
	movw	r3, #517
	ldrh	r2, [r5, #4]
	ldr	r0, [r1]
	cmp	r2, r3
	mov	r4, r1
	bne	.L3
	bl	view_get_model
	mov	r5, r0
	ldr	r0, [r0]
	bl	furi_string_reset
	ldr	r0, [r5, #4]
	bl	furi_string_reset
	ldr	r0, [r5, #8]
	movs	r6, #0
	bl	furi_string_reset
	ldr	r0, [r5, #16]
	bl	furi_string_reset
	ldr	r0, [r4]
	strb	r6, [r5, #12]
	strb	r6, [r5, #20]
	mov	r1, r6
	bl	view_commit_model
	mov	r0, r6
.L4:
	pop	{r4, r5, r6, pc}
.L3:
	bl	view_get_model
	ldrb	r6, [r0, #12]	@ zero_extendqisi2
	ldr	r0, [r4]
	movs	r1, #1
	bl	view_commit_model
	cbz	r6, .L6
	ldrh	r3, [r5, #4]
	cmp	r3, #4
	bne	.L7
	movs	r0, #0
	bl	subghz_custom_btn_set
	ldr	r0, [r4]
	bl	view_get_model
	mov	r5, r0
	ldr	r0, [r0, #16]
	bl	furi_string_reset
	movs	r3, #0
.L24:
	strb	r3, [r5, #20]
.L13:
	ldr	r0, [r4]
	movs	r1, #1
	bl	view_commit_model
	ldrd	r3, r1, [r4, #4]
	movs	r0, #148
	b	.L22
.L7:
	cmp	r3, #260
	bne	.L8
.L23:
	ldrd	r3, r1, [r4, #4]
	movs	r0, #149
.L22:
	blx	r3
.L6:
	movs	r0, #1
	b	.L4
.L8:
	bl	subghz_custom_btn_is_allowed
	cmp	r0, #0
	beq	.L6
	ldrb	r3, [r5, #4]	@ zero_extendqisi2
	cbz	r3, .L15
	subs	r3, r3, #1
	uxtb	r3, r3
	cmp	r3, #2
	bhi	.L6
	ldr	r2, .L25
	ldrb	r6, [r2, r3]	@ zero_extendqisi2
.L10:
	ldrb	r3, [r5, #5]	@ zero_extendqisi2
	cbnz	r3, .L11
	ldr	r0, [r4]
	bl	view_get_model
	mov	r5, r0
	ldr	r0, [r0, #16]
	bl	furi_string_reset
	bl	subghz_custom_btn_get_original
	cmp	r0, #0
	beq	.L13
	mov	r0, r6
	bl	subghz_custom_btn_set
	cmp	r0, #0
	beq	.L13
	ldr	r6, [r5, #16]
	bl	subghz_custom_btn_get_original
	ldr	r1, .L25+4
	mov	r2, r0
	mov	r0, r6
	bl	furi_string_printf
	movs	r3, #1
	b	.L24
.L15:
	movs	r6, #1
	b	.L10
.L11:
	cmp	r3, #1
	bne	.L6
	b	.L23
.L26:
	.align	2
.L25:
	.word	CSWTCH.6
	.word	.LC0
	.size	subghz_view_transmitter_input, .-subghz_view_transmitter_input
	.section	.rodata.subghz_view_transmitter_draw.str1.1,"aMS",%progbits,1
.LC1:
	.ascii	"R: Int\000"
.LC2:
	.ascii	"R: Ext\000"
.LC3:
	.ascii	"Send\000"
	.section	.text.subghz_view_transmitter_draw,"ax",%progbits
	.align	1
	.global	subghz_view_transmitter_draw
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_view_transmitter_draw, %function
subghz_view_transmitter_draw:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r2, r4, r5, r6, r7, r8, r9, r10, fp, lr}
	mov	r4, r0
	mov	r5, r1
	bl	canvas_clear
	movs	r1, #1
	mov	r0, r4
	bl	canvas_set_color
	movs	r1, #1
	mov	r0, r4
	bl	canvas_set_font
	ldr	r0, [r5, #8]
	bl	furi_string_get_cstr
	movs	r3, #2
	str	r3, [sp]
	movs	r3, #0
	mov	r2, r3
	mov	r1, r3
	str	r0, [sp, #4]
	mov	r0, r4
	bl	elements_multiline_text_aligned
	ldr	r0, [r5]
	bl	furi_string_get_cstr
	movs	r2, #7
	mov	r3, r0
	movs	r1, #78
	mov	r0, r4
	bl	canvas_draw_str
	ldr	r0, [r5, #4]
	bl	furi_string_get_cstr
	movs	r2, #7
	mov	r3, r0
	movs	r1, #113
	mov	r0, r4
	bl	canvas_draw_str
	ldrb	r3, [r5, #20]	@ zero_extendqisi2
	cbz	r3, .L28
	movs	r1, #4
	mov	r0, r4
	bl	canvas_set_font
	ldr	r0, [r5, #16]
	bl	furi_string_get_cstr
	movs	r1, #117
	mov	r3, r0
	movs	r2, #40
	mov	r0, r4
	bl	canvas_draw_str
	movs	r1, #1
	mov	r0, r4
	bl	canvas_set_font
.L28:
	ldrb	r3, [r5, #12]	@ zero_extendqisi2
	cmp	r3, #0
	beq	.L27
	ldrb	r1, [r5, #13]	@ zero_extendqisi2
	ldr	r2, .L35
	ldr	r3, .L35+4
	mov	r0, r4
	cmp	r1, #1
	it	eq
	moveq	r3, r2
	movs	r2, #62
	movs	r1, #58
	bl	canvas_draw_str
	ldr	r1, .L35+8
	mov	r0, r4
	bl	canvas_string_width
	mov	r5, r0
	ldr	r0, .L35+12
	bl	icon_get_width
	adds	r7, r0, #3
	mov	r0, r4
	bl	canvas_width
	adds	r5, r5, #2
	uxtb	r6, r7
	uxtab	r7, r5, r7
	mov	r5, r0
	mov	r0, r4
	bl	canvas_height
	uxtb	r7, r7
	subs	r5, r5, r7
	lsrs	r5, r5, #1
	uxtb	r8, r0
	adds	r5, r5, #40
	uxtb	r5, r5
	sub	r10, r8, #12
	movs	r3, #12
	str	r3, [sp]
	mov	r2, r10
	mov	r3, r7
	mov	r1, r5
	mov	r0, r4
	bl	canvas_draw_box
	subs	r3, r5, #1
	mov	r2, r8
	mov	r1, r3
	mov	r0, r4
	str	r10, [sp]
	bl	canvas_draw_line
	sub	fp, r8, #11
	subs	r3, r5, #2
	mov	r2, r8
	mov	r1, r3
	mov	r0, r4
	str	fp, [sp]
	bl	canvas_draw_line
	sub	r9, r8, #10
	subs	r3, r5, #3
	add	r7, r7, r5
	mov	r2, r8
	mov	r1, r3
	mov	r0, r4
	str	r9, [sp]
	bl	canvas_draw_line
	mov	r3, r7
	mov	r2, r8
	mov	r1, r7
	mov	r0, r4
	str	r10, [sp]
	bl	canvas_draw_line
	adds	r3, r7, #1
	mov	r2, r8
	mov	r1, r3
	mov	r0, r4
	str	fp, [sp]
	bl	canvas_draw_line
	adds	r3, r7, #2
	mov	r2, r8
	mov	r1, r3
	mov	r0, r4
	str	r9, [sp]
	bl	canvas_draw_line
	adds	r5, r5, #1
	mov	r0, r4
	bl	canvas_invert_color
	mov	r2, r9
	mov	r1, r5
	mov	r0, r4
	ldr	r3, .L35+12
	bl	canvas_draw_icon
	mov	r0, r4
	ldr	r3, .L35+8
	sub	r2, r8, #3
	adds	r1, r6, r5
	bl	canvas_draw_str
	mov	r0, r4
	add	sp, sp, #12
	@ sp needed
	pop	{r4, r5, r6, r7, r8, r9, r10, fp, lr}
	b	canvas_invert_color
.L27:
	add	sp, sp, #12
	@ sp needed
	pop	{r4, r5, r6, r7, r8, r9, r10, fp, pc}
.L36:
	.align	2
.L35:
	.word	.LC1
	.word	.LC2
	.word	.LC3
	.word	I_ButtonCenter_7x7
	.size	subghz_view_transmitter_draw, .-subghz_view_transmitter_draw
	.section	.text.subghz_view_transmitter_exit,"ax",%progbits
	.align	1
	.global	subghz_view_transmitter_exit
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_view_transmitter_exit, %function
subghz_view_transmitter_exit:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	bx	lr
	.size	subghz_view_transmitter_exit, .-subghz_view_transmitter_exit
	.section	.text.subghz_view_transmitter_add_data_to_show,"ax",%progbits
	.align	1
	.global	subghz_view_transmitter_add_data_to_show
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_view_transmitter_add_data_to_show, %function
subghz_view_transmitter_add_data_to_show:
	@ args = 4, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, r6, r7, r8, r9, lr}
	mov	r5, r0
	ldr	r0, [r0]
	ldrb	r9, [sp, #32]	@ zero_extendqisi2
	mov	r7, r2
	mov	r6, r3
	mov	r8, r1
	bl	view_get_model
	mov	r4, r0
	mov	r1, r8
	ldr	r0, [r0, #8]
	bl	furi_string_set_str
	ldr	r0, [r4]
	mov	r1, r7
	bl	furi_string_set_str
	ldr	r0, [r4, #4]
	mov	r1, r6
	bl	furi_string_set_str
	ldr	r0, [r5]
	strb	r9, [r4, #12]
	movs	r1, #1
	pop	{r3, r4, r5, r6, r7, r8, r9, lr}
	b	view_commit_model
	.size	subghz_view_transmitter_add_data_to_show, .-subghz_view_transmitter_add_data_to_show
	.section	.text.subghz_view_transmitter_set_radio_device_type,"ax",%progbits
	.align	1
	.global	subghz_view_transmitter_set_radio_device_type
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_view_transmitter_set_radio_device_type, %function
subghz_view_transmitter_set_radio_device_type:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, lr}
	mov	r4, r0
	ldr	r0, [r0]
	mov	r5, r1
	bl	view_get_model
	strb	r5, [r0, #13]
	ldr	r0, [r4]
	movs	r1, #1
	pop	{r3, r4, r5, lr}
	b	view_commit_model
	.size	subghz_view_transmitter_set_radio_device_type, .-subghz_view_transmitter_set_radio_device_type
	.section	.text.subghz_view_transmitter_alloc,"ax",%progbits
	.align	1
	.global	subghz_view_transmitter_alloc
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_view_transmitter_alloc, %function
subghz_view_transmitter_alloc:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, lr}
	movs	r0, #12
	bl	malloc
	mov	r4, r0
	bl	view_alloc
	movs	r2, #24
	str	r0, [r4]
	movs	r1, #2
	bl	view_allocate_model
	ldr	r0, [r4]
	mov	r1, r4
	bl	view_set_context
	ldr	r0, [r4]
	ldr	r1, .L42
	bl	view_set_draw_callback
	ldr	r0, [r4]
	ldr	r1, .L42+4
	bl	view_set_input_callback
	ldr	r0, [r4]
	ldr	r1, .L42+8
	bl	view_set_enter_callback
	ldr	r1, .L42+12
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
	movs	r1, #1
	str	r0, [r5, #16]
	ldr	r0, [r4]
	bl	view_commit_model
	mov	r0, r4
	pop	{r3, r4, r5, pc}
.L43:
	.align	2
.L42:
	.word	subghz_view_transmitter_draw
	.word	subghz_view_transmitter_input
	.word	subghz_view_transmitter_enter
	.word	subghz_view_transmitter_exit
	.size	subghz_view_transmitter_alloc, .-subghz_view_transmitter_alloc
	.section	.text.subghz_view_transmitter_free,"ax",%progbits
	.align	1
	.global	subghz_view_transmitter_free
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_view_transmitter_free, %function
subghz_view_transmitter_free:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, lr}
	mov	r4, r0
	ldr	r0, [r0]
	bl	view_get_model
	mov	r5, r0
	ldr	r0, [r0]
	bl	furi_string_free
	ldr	r0, [r5, #4]
	bl	furi_string_free
	ldr	r0, [r5, #8]
	bl	furi_string_free
	ldr	r0, [r5, #16]
	bl	furi_string_free
	ldr	r0, [r4]
	movs	r1, #1
	bl	view_commit_model
	ldr	r0, [r4]
	bl	view_free
	mov	r0, r4
	pop	{r3, r4, r5, lr}
	b	free
	.size	subghz_view_transmitter_free, .-subghz_view_transmitter_free
	.section	.rodata.CSWTCH.6,"a"
	.type	CSWTCH.6, %object
	.size	CSWTCH.6, 3
CSWTCH.6:
	.byte	2
	.byte	4
	.byte	3
