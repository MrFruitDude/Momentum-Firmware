@ Main firmware build of applications/services/gui/modules/byte_input.c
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
	.file	"byte_input.c"
	.text
	.section	.text.byte_input_get_nibble_text,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	byte_input_get_nibble_text, %function
byte_input_get_nibble_text:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	cbz	r1, .L2
	lsrs	r0, r0, #4
.L2:
	and	r0, r0, #15
	cmp	r0, #9
	ite	ls
	addls	r0, r0, #48
	addhi	r0, r0, #55
	bx	lr
	.size	byte_input_get_nibble_text, .-byte_input_get_nibble_text
	.section	.text.byte_input_inc_selected_byte,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	byte_input_inc_selected_byte, %function
byte_input_inc_selected_byte:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	ldrb	r1, [r0, #8]	@ zero_extendqisi2
	ldrb	r3, [r0, #25]	@ zero_extendqisi2
	subs	r2, r1, #1
	cmp	r3, r2
	bge	.L8
	adds	r3, r3, #1
	uxtb	r3, r3
	cmp	r1, #8
	strb	r3, [r0, #25]
	bls	.L8
	ldrb	r2, [r0, #28]	@ zero_extendqisi2
	subs	r3, r3, r2
	cmp	r3, #6
	ble	.L8
	subs	r1, r1, #8
	cmp	r2, r1
	itt	lt
	addlt	r2, r2, #1
	strblt	r2, [r0, #28]
.L8:
	bx	lr
	.size	byte_input_inc_selected_byte, .-byte_input_inc_selected_byte
	.section	.text.byte_input_dec_selected_byte,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	byte_input_dec_selected_byte, %function
byte_input_dec_selected_byte:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	ldrb	r3, [r0, #25]	@ zero_extendqisi2
	cbz	r3, .L12
	ldrb	r2, [r0, #28]	@ zero_extendqisi2
	subs	r3, r3, #1
	uxtb	r3, r3
	cmp	r3, r2
	strb	r3, [r0, #25]
	bgt	.L12
	cbz	r2, .L12
	subs	r2, r2, #1
	strb	r2, [r0, #28]
.L12:
	bx	lr
	.size	byte_input_dec_selected_byte, .-byte_input_dec_selected_byte
	.section	.text.byte_input_call_changed_callback,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	byte_input_call_changed_callback, %function
byte_input_call_changed_callback:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	ldr	r3, [r0, #16]
	cbz	r3, .L19
	ldr	r0, [r0, #20]
	bx	r3	@ indirect register sibling call
.L19:
	bx	lr
	.size	byte_input_call_changed_callback, .-byte_input_call_changed_callback
	.section	.text.byte_input_inc_selected_byte_mini,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	byte_input_inc_selected_byte_mini, %function
byte_input_inc_selected_byte_mini:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	ldrb	r2, [r0, #8]	@ zero_extendqisi2
	ldrb	r1, [r0, #24]	@ zero_extendqisi2
	push	{r4}
	ldrb	r4, [r0, #25]	@ zero_extendqisi2
	subs	r2, r2, #1
	cmp	r4, r2
	mov	r3, r0
	blt	.L22
	cbnz	r1, .L23
.L21:
	ldr	r4, [sp], #4
	bx	lr
.L22:
	cbnz	r1, .L23
	movs	r2, #1
	ldr	r4, [sp], #4
	strb	r2, [r0, #24]
	b	byte_input_inc_selected_byte
.L23:
	movs	r2, #0
	strb	r2, [r3, #24]
	b	.L21
	.size	byte_input_inc_selected_byte_mini, .-byte_input_inc_selected_byte_mini
	.section	.text.byte_input_dec_selected_byte_mini,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	byte_input_dec_selected_byte_mini, %function
byte_input_dec_selected_byte_mini:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	ldrb	r1, [r0, #25]	@ zero_extendqisi2
	ldrb	r2, [r0, #24]	@ zero_extendqisi2
	mov	r3, r0
	cbnz	r1, .L26
	cbnz	r2, .L25
.L28:
	movs	r2, #1
	strb	r2, [r3, #24]
.L25:
	bx	lr
.L26:
	cmp	r2, #0
	beq	.L28
	movs	r2, #0
	strb	r2, [r0, #24]
	b	byte_input_dec_selected_byte
	.size	byte_input_dec_selected_byte_mini, .-byte_input_dec_selected_byte_mini
	.section	.text.byte_input_get_row.part.0,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	byte_input_get_row.part.0, %function
byte_input_get_row.part.0:
	@ Volatile: function does not return.
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, lr}
	mov	ip, #0
	.syntax unified
	sukima176:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
	.size	byte_input_get_row.part.0, .-byte_input_get_row.part.0
	.thumb_set byte_input_get_row_size.part.0,byte_input_get_row.part.0
	.section	.text.byte_input_get_row,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	byte_input_get_row, %function
byte_input_get_row:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	adds	r0, r0, #1
	uxtb	r0, r0
	cmp	r0, #1
	push	{r3, lr}
	beq	.L35
	cmp	r0, #2
	beq	.L36
	bl	byte_input_get_row.part.0
.L35:
	ldr	r0, .L37
.L33:
	pop	{r3, pc}
.L36:
	ldr	r0, .L37+4
	b	.L33
.L38:
	.align	2
.L37:
	.word	keyboard_keys_row_1
	.word	keyboard_keys_row_2
	.size	byte_input_get_row, .-byte_input_get_row
	.section	.rodata.byte_input_view_draw_callback.str1.1,"aMS",%progbits,1
.LC0:
	.ascii	"back to keyboard\000"
.LC1:
	.ascii	"Save\000"
.LC2:
	.ascii	"Selected index\000"
.LC3:
	.ascii	"%u\000"
.LC4:
	.ascii	"Move up for alternate input\000"
	.section	.text.byte_input_view_draw_callback,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	byte_input_view_draw_callback, %function
byte_input_view_draw_callback:
	@ args = 0, pretend = 0, frame = 32
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, r8, r9, r10, fp, lr}
	mov	r4, r0
	sub	sp, sp, #44
	mov	r5, r1
	bl	canvas_clear
	movs	r1, #1
	mov	r0, r4
	bl	canvas_set_color
	movs	r1, #2
	mov	r0, r4
	bl	canvas_set_font
	ldrsb	r3, [r5, #26]
	adds	r2, r3, #1
	bne	.L40
	movs	r6, #19
	movs	r3, #127
	movs	r2, #12
	movs	r1, #0
	str	r6, [sp]
	mov	r0, r4
	bl	canvas_draw_box
	mov	r0, r4
	bl	canvas_invert_color
	movs	r3, #15
	str	r3, [sp]
	movs	r2, #14
	movs	r3, #115
	movs	r1, #6
	mov	r0, r4
	bl	elements_slightly_rounded_frame
	mov	r2, r6
	ldr	r3, .L97
	movs	r1, #2
	mov	r0, r4
	bl	canvas_draw_icon
	mov	r2, r6
	ldr	r3, .L97+4
	movs	r1, #122
	mov	r0, r4
	bl	canvas_draw_icon
	ldrb	r6, [r5, #28]	@ zero_extendqisi2
.L41:
	ldrb	r3, [r5, #28]	@ zero_extendqisi2
	ldrb	r1, [r5, #8]	@ zero_extendqisi2
	cmp	r1, #8
	ite	ls
	addls	r2, r3, r1
	addhi	r2, r3, #8
	cmp	r6, r2
	blt	.L47
	mov	r0, r4
	bl	canvas_invert_color
.L48:
	ldrsb	r3, [r5, #26]
	adds	r3, r3, #2
	beq	.L62
.L60:
	movs	r1, #1
	mov	r0, r4
	bl	canvas_set_font
	ldrsb	r3, [r5, #26]
	adds	r3, r3, #1
	bne	.L63
	ldr	r3, .L97+8
	movs	r2, #9
	movs	r1, #10
	mov	r0, r4
	bl	canvas_draw_str
	ldr	r3, .L97+12
	movs	r2, #4
	movs	r1, #3
	mov	r0, r4
	bl	canvas_draw_icon
.L64:
	movs	r1, #2
	mov	r0, r4
	bl	canvas_set_font
	ldr	r9, .L97+36
	ldr	r10, .L97+40
	ldr	fp, .L97+44
	movs	r7, #0
.L77:
	mov	r0, r7
	bl	byte_input_get_row
	mov	r8, #0
	mov	r6, r0
.L76:
	ldrsb	r2, [r5, #26]
	ldrb	r3, [r6]	@ zero_extendqisi2
	cmp	r2, r7
	bne	.L65
	ldrb	r1, [r5, #27]	@ zero_extendqisi2
	uxtb	r2, r8
	cmp	r1, r2
	bne	.L65
	cmp	r3, #13
	bne	.L93
	movs	r1, #1
	mov	r0, r4
	bl	canvas_set_color
	ldr	r3, .L97+16
	b	.L72
.L47:
	subs	r7, r6, r3
	ldrb	r2, [r5, #25]	@ zero_extendqisi2
	uxtb	r7, r7
	rsb	r7, r7, r7, lsl #3
	lsls	r7, r7, #1
	cmp	r2, r6
	add	r8, r7, #15
	bne	.L42
	movs	r3, #11
	movs	r2, #16
	add	r1, r7, #8
	str	r3, [sp]
	mov	r0, r4
	movs	r3, #13
	bl	canvas_draw_box
	mov	r0, r4
	bl	canvas_invert_color
	ldr	r3, [r5, #4]
	movs	r1, #1
	ldrb	r0, [r3, r6]	@ zero_extendqisi2
	bl	byte_input_get_nibble_text
	movs	r2, #25
	mov	r3, r0
	add	r1, r7, #9
	mov	r0, r4
	bl	canvas_draw_glyph
	ldr	r3, [r5, #4]
	movs	r1, #0
	ldrb	r0, [r3, r6]	@ zero_extendqisi2
	bl	byte_input_get_nibble_text
	movs	r2, #25
	mov	r3, r0
	mov	r1, r8
	mov	r0, r4
	bl	canvas_draw_glyph
	mov	r0, r4
	bl	canvas_invert_color
.L43:
	adds	r6, r6, #1
	uxtb	r6, r6
	b	.L41
.L42:
	cbz	r3, .L44
	cmp	r6, r3
	bne	.L44
	ldr	r3, .L97+20
	movs	r2, #18
	movs	r1, #9
	mov	r0, r4
	bl	canvas_draw_icon
.L45:
	ldrb	r3, [r5, #28]	@ zero_extendqisi2
	ldrb	r2, [r5, #8]	@ zero_extendqisi2
	subs	r2, r2, r3
	cmp	r2, #8
	ble	.L46
	adds	r3, r3, #7
	cmp	r3, r6
	bne	.L46
	ldr	r3, .L97+20
	movs	r2, #18
	mov	r1, r8
	mov	r0, r4
	bl	canvas_draw_icon
	b	.L43
.L44:
	ldr	r3, [r5, #4]
	movs	r1, #1
	ldrb	r0, [r3, r6]	@ zero_extendqisi2
	bl	byte_input_get_nibble_text
	movs	r2, #25
	mov	r3, r0
	add	r1, r7, #9
	mov	r0, r4
	bl	canvas_draw_glyph
	b	.L45
.L46:
	ldr	r3, [r5, #4]
	movs	r1, #0
	ldrb	r0, [r3, r6]	@ zero_extendqisi2
	bl	byte_input_get_nibble_text
	movs	r2, #25
	mov	r3, r0
	mov	r1, r8
	mov	r0, r4
	bl	canvas_draw_glyph
	b	.L43
.L40:
	adds	r3, r3, #2
	bne	.L78
	ldrb	r2, [r5, #8]	@ zero_extendqisi2
	ldrb	r3, [r5, #28]	@ zero_extendqisi2
	cmp	r2, #9
	ite	le
	addle	r3, r3, r2
	addgt	r3, r3, #9
	cmp	r3, #100
	ite	gt
	movgt	r3, #0
	movle	r3, #1
.L95:
	str	r3, [sp, #12]
	movs	r3, #15
	str	r3, [sp]
	movs	r2, #14
	movs	r3, #116
	movs	r1, #6
	mov	r0, r4
	bl	elements_slightly_rounded_frame
	ldr	r3, .L97
	movs	r2, #19
	movs	r1, #2
	mov	r0, r4
	bl	canvas_draw_icon
	ldr	r3, .L97+4
	movs	r2, #19
	movs	r1, #123
	mov	r0, r4
	bl	canvas_draw_icon
	ldrb	r6, [r5, #28]	@ zero_extendqisi2
.L50:
	ldrb	r3, [r5, #28]	@ zero_extendqisi2
	ldrb	r2, [r5, #8]	@ zero_extendqisi2
	cmp	r2, #8
	ite	ls
	addls	r1, r3, r2
	addhi	r1, r3, #8
	cmp	r6, r1
	blt	.L59
	ldrsb	r1, [r5, #26]
	adds	r1, r1, #2
	bne	.L60
	cmp	r2, #9
	ite	le
	addle	r3, r3, r2
	addgt	r3, r3, #9
	cmp	r3, #100
	bgt	.L61
.L62:
	mov	r0, r4
	movs	r1, #1
	bl	canvas_set_font
	mov	r0, r4
	ldr	r3, .L97+24
	movs	r2, #1
	movs	r1, #3
	bl	canvas_draw_icon
	ldr	r3, .L97+28
	str	r3, [sp, #4]
	movs	r3, #3
	str	r3, [sp]
	mov	r0, r4
	movs	r3, #0
	movs	r2, #9
	movs	r1, #16
	bl	canvas_draw_str_aligned
	ldr	r1, .L97+32
	mov	r0, r4
	add	sp, sp, #44
	@ sp needed
	pop	{r4, r5, r6, r7, r8, r9, r10, fp, lr}
	b	elements_button_center
.L78:
	movs	r3, #0
	b	.L95
.L98:
	.align	2
.L97:
	.word	I_ButtonLeftSmall_3x5
	.word	I_ButtonRightSmall_3x5
	.word	.LC4
	.word	I_SmallArrowUp_3x5
	.word	I_KeySaveSelected_22x11
	.word	I_More_data_placeholder_5x7
	.word	I_Pin_back_arrow_10x8
	.word	.LC0
	.word	.LC1
	.word	I_KeySave_22x11
	.word	I_KeyBackspace_17x11
	.word	I_KeyBackspaceSelected_17x11
.L59:
	subs	r7, r6, r3
	ldrb	r2, [r5, #25]	@ zero_extendqisi2
	uxtb	r7, r7
	rsb	r7, r7, r7, lsl #3
	lsls	r7, r7, #1
	cmp	r2, r6
	add	r8, r7, #16
	bne	.L51
	add	r10, r7, #8
	mov	r9, #11
	movs	r3, #15
	str	r9, [sp]
	movs	r2, #16
	mov	r1, r10
	mov	r0, r4
	bl	canvas_draw_frame
	ldrsb	r3, [r5, #26]
	adds	r3, r3, #2
	bne	.L52
	add	r1, r7, #14
	mov	r2, r9
	ldr	r3, .L99
	mov	r9, r1
	mov	r0, r4
	bl	canvas_draw_icon
	ldr	r3, .L99+4
	movs	r2, #30
	mov	r1, r9
	mov	r0, r4
	bl	canvas_draw_icon
.L52:
	ldrb	r9, [r5, #24]	@ zero_extendqisi2
	add	fp, r7, #10
	cmp	r9, #0
	beq	.L53
	ldr	r3, [r5, #4]
	movs	r1, #0
	ldrb	r0, [r3, r6]	@ zero_extendqisi2
	bl	byte_input_get_nibble_text
	movs	r2, #25
	mov	r3, r0
	mov	r1, r8
	mov	r0, r4
	bl	canvas_draw_glyph
	movs	r3, #9
	movs	r2, #17
	add	r1, r7, #9
	str	r3, [sp]
	mov	r0, r4
	movs	r3, #7
	bl	canvas_draw_box
	mov	r0, r4
	bl	canvas_invert_color
	add	r3, r7, #22
	movs	r2, #23
	mov	r1, r3
	str	r2, [sp]
	mov	r0, r4
	movs	r2, #19
	bl	canvas_draw_line
	ldr	r3, [r5, #4]
	movs	r1, #1
	ldrb	r0, [r3, r6]	@ zero_extendqisi2
	bl	byte_input_get_nibble_text
	movs	r2, #25
	mov	r3, r0
	mov	r1, fp
.L96:
	mov	r0, r4
	bl	canvas_draw_glyph
	mov	r0, r4
	bl	canvas_invert_color
.L54:
	ldr	r3, [sp, #12]
	cbz	r3, .L58
	ldr	r3, .L99+8
	movs	r2, #33
	movs	r1, #1
	mov	r0, r4
	bl	canvas_draw_icon
	ldr	r3, .L99+12
	mov	fp, #10
	add	r9, r6, #1
	movs	r2, #40
	add	r1, r7, fp
	mov	r0, r4
	udiv	r10, r9, fp
	ldrb	r3, [r3, r10]	@ zero_extendqisi2
	bl	canvas_draw_glyph
	mls	r9, fp, r10, r9
	ldr	r3, .L99+12
	movs	r2, #40
	ldrb	r3, [r3, r9]	@ zero_extendqisi2
	mov	r1, r8
	mov	r0, r4
	bl	canvas_draw_glyph
.L58:
	adds	r6, r6, #1
	uxtb	r6, r6
	b	.L50
.L53:
	movs	r3, #9
	str	r3, [sp]
	movs	r2, #17
	movs	r3, #7
	add	r1, r7, #15
	mov	r0, r4
	bl	canvas_draw_box
	ldr	r3, [r5, #4]
	movs	r1, #1
	ldrb	r0, [r3, r6]	@ zero_extendqisi2
	bl	byte_input_get_nibble_text
	movs	r2, #25
	mov	r3, r0
	mov	r1, fp
	mov	r0, r4
	bl	canvas_draw_glyph
	mov	r0, r4
	bl	canvas_invert_color
	movs	r3, #23
	str	r3, [sp]
	movs	r2, #19
	mov	r3, r10
	mov	r1, r10
	mov	r0, r4
	bl	canvas_draw_line
	ldr	r3, [r5, #4]
	mov	r1, r9
	ldrb	r0, [r3, r6]	@ zero_extendqisi2
	bl	byte_input_get_nibble_text
	movs	r2, #25
	mov	r3, r0
	mov	r1, r8
	b	.L96
.L51:
	cbz	r3, .L55
	cmp	r6, r3
	bne	.L55
	ldr	r3, .L99+16
	movs	r2, #18
	movs	r1, #10
	mov	r0, r4
	bl	canvas_draw_icon
.L56:
	ldrb	r3, [r5, #28]	@ zero_extendqisi2
	ldrb	r2, [r5, #8]	@ zero_extendqisi2
	subs	r2, r2, r3
	cmp	r2, #8
	ble	.L57
	adds	r3, r3, #7
	cmp	r3, r6
	bne	.L57
	ldr	r3, .L99+16
	movs	r2, #18
	mov	r1, r8
	mov	r0, r4
	bl	canvas_draw_icon
	b	.L54
.L55:
	ldr	r3, [r5, #4]
	movs	r1, #1
	ldrb	r0, [r3, r6]	@ zero_extendqisi2
	bl	byte_input_get_nibble_text
	movs	r2, #25
	mov	r3, r0
	add	r1, r7, #10
	mov	r0, r4
	bl	canvas_draw_glyph
	b	.L56
.L57:
	ldr	r3, [r5, #4]
	movs	r1, #0
	ldrb	r0, [r3, r6]	@ zero_extendqisi2
	bl	byte_input_get_nibble_text
	movs	r2, #25
	mov	r3, r0
	mov	r1, r8
	mov	r0, r4
	bl	canvas_draw_glyph
	b	.L54
.L61:
	mov	r0, r4
	movs	r1, #1
	bl	canvas_set_font
	ldr	r1, .L99+20
	add	r0, sp, #20
	bl	strcpy
	add	r3, sp, #20
	movs	r2, #40
	mov	r0, r4
	movs	r1, #8
	bl	canvas_draw_str
	mov	r0, r4
	movs	r1, #0
	bl	canvas_set_font
	ldrb	r3, [r5, #25]	@ zero_extendqisi2
	ldr	r2, .L99+24
	movs	r1, #20
	add	r0, sp, r1
	adds	r3, r3, #1
	bl	snprintf
	add	r3, sp, #20
	movs	r2, #40
	movs	r1, #83
	mov	r0, r4
	bl	canvas_draw_str
	b	.L48
.L63:
	ldr	r3, [r5]
	movs	r2, #9
	movs	r1, #2
	mov	r0, r4
	bl	canvas_draw_str
	b	.L64
.L79:
	movs	r7, #1
	b	.L77
.L65:
	cmp	r3, #13
	beq	.L68
	cmp	r3, #8
	bne	.L94
	movs	r1, #1
	mov	r0, r4
	bl	canvas_set_color
	mov	r3, r10
	b	.L72
.L93:
	cmp	r3, #8
	mov	r1, #1
	mov	r0, r4
	bne	.L71
	bl	canvas_set_color
	mov	r3, fp
.L72:
	ldrb	r2, [r6, #2]	@ zero_extendqisi2
	ldrb	r1, [r6, #1]	@ zero_extendqisi2
	adds	r2, r2, #31
	adds	r1, r1, #7
	mov	r0, r4
	bl	canvas_draw_icon
.L75:
	add	r8, r8, #1
	cmp	r8, #9
	add	r6, r6, #3
	bne	.L76
	cmp	r7, #0
	beq	.L79
	add	sp, sp, #44
	@ sp needed
	pop	{r4, r5, r6, r7, r8, r9, r10, fp, pc}
.L68:
	movs	r1, #1
	mov	r0, r4
	bl	canvas_set_color
	mov	r3, r9
	b	.L72
.L71:
	bl	canvas_set_color
	ldrb	r2, [r6, #2]	@ zero_extendqisi2
	ldrb	r1, [r6, #1]	@ zero_extendqisi2
	movs	r3, #13
	str	r3, [sp]
	adds	r1, r1, #4
	mov	r0, r4
	movs	r3, #11
	adds	r2, r2, #21
	bl	elements_slightly_rounded_box
	movs	r1, #0
	mov	r0, r4
	bl	canvas_set_color
.L73:
	ldrb	r2, [r6, #2]	@ zero_extendqisi2
	ldrb	r1, [r6, #1]	@ zero_extendqisi2
	ldrb	r3, [r6]	@ zero_extendqisi2
	adds	r2, r2, #31
	adds	r1, r1, #7
	mov	r0, r4
	bl	canvas_draw_glyph
	b	.L75
.L94:
	movs	r1, #1
	mov	r0, r4
	bl	canvas_set_color
	ldrsb	r3, [r5, #26]
	adds	r3, r3, #1
	bne	.L73
	cmp	r7, #0
	bne	.L73
	ldrb	r2, [r5, #27]	@ zero_extendqisi2
	uxtb	r3, r8
	cmp	r2, r3
	bne	.L73
	ldrb	r2, [r6, #2]	@ zero_extendqisi2
	ldrb	r1, [r6, #1]	@ zero_extendqisi2
	movs	r3, #13
	str	r3, [sp]
	adds	r2, r2, #21
	movs	r3, #11
	adds	r1, r1, #4
	mov	r0, r4
	bl	elements_slightly_rounded_frame
	b	.L73
.L100:
	.align	2
.L99:
	.word	I_arrow_nano_up
	.word	I_arrow_nano_down
	.word	I_Hashmark_7x7
	.word	num_to_char
	.word	I_More_data_placeholder_5x7
	.word	.LC2
	.word	.LC3
	.size	byte_input_view_draw_callback, .-byte_input_view_draw_callback
	.section	.text.byte_input_handle_ok,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	byte_input_handle_ok, %function
byte_input_handle_ok:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, lr}
	mov	r4, r0
	ldrsb	r0, [r0, #26]
	cmp	r0, #0
	blt	.L102
	uxtb	r0, r0
	bl	byte_input_get_row
	ldrb	r3, [r4, #27]	@ zero_extendqisi2
	add	r3, r3, r3, lsl #1
	ldrb	r2, [r0, r3]	@ zero_extendqisi2
	cmp	r2, #13
	bne	.L103
.L122:
	ldr	r3, [r4, #12]
	cmp	r3, #0
	beq	.L101
	ldr	r0, [r4, #20]
	pop	{r4, r5, r6, lr}
	bx	r3	@ indirect register sibling call
.L103:
	cmp	r2, #8
	ldrb	r1, [r4, #25]	@ zero_extendqisi2
	ldr	r0, [r4, #4]
	bne	.L105
	movs	r3, #0
	strb	r3, [r0, r1]
	movs	r3, #1
	strb	r3, [r4, #24]
	mov	r0, r4
	bl	byte_input_dec_selected_byte
.L120:
	pop	{r4, r5, r6, lr}
	b	byte_input_call_changed_callback
.L105:
	sub	r3, r2, #48
	uxtb	r3, r3
	cmp	r3, #9
	ldrb	r5, [r4, #24]	@ zero_extendqisi2
	bls	.L106
	sub	r3, r2, #65
	cmp	r3, #5
	itte	ls
	subls	r2, r2, #55
	uxtbls	r3, r2
	movhi	r3, #0
.L106:
	ldrb	r2, [r0, r1]	@ zero_extendqisi2
	cbz	r5, .L107
	and	r2, r2, #15
	orr	r2, r2, r3, lsl #4
	uxtb	r3, r2
.L108:
	strb	r3, [r0, r1]
	ldrb	r3, [r4, #24]	@ zero_extendqisi2
	cbnz	r3, .L112
	mov	r0, r4
	bl	byte_input_inc_selected_byte
	movs	r3, #1
.L109:
	strb	r3, [r4, #24]
	mov	r0, r4
	b	.L120
.L107:
	bic	r2, r2, #15
	orrs	r3, r3, r2
	b	.L108
.L112:
	movs	r3, #0
	b	.L109
.L102:
	adds	r3, r0, #2
	beq	.L122
	adds	r0, r0, #1
	movs	r3, #1
	strb	r0, [r4, #26]
	strb	r3, [r4, #24]
.L101:
	pop	{r4, r5, r6, pc}
	.size	byte_input_handle_ok, .-byte_input_handle_ok
	.section	.text.byte_input_view_ascii_callback,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	byte_input_view_ascii_callback, %function
byte_input_view_ascii_callback:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, lr}
	ldrb	r6, [r0]	@ zero_extendqisi2
	sub	r3, r6, #19
	cmp	r3, #1
	mov	r4, r0
	mov	r5, r1
	bls	.L124
	movs	r0, #0
	bl	byte_input_get_row
	movs	r4, #0
.L126:
	add	r3, r4, r4, lsl #1
	ldrb	r3, [r0, r3]	@ zero_extendqisi2
	cmp	r3, r6
	beq	.L132
	adds	r4, r4, #1
	cmp	r4, #9
	bne	.L126
	movs	r0, #1
	bl	byte_input_get_row
	movs	r4, #0
.L127:
	add	r3, r4, r4, lsl #1
	ldrb	r3, [r0, r3]	@ zero_extendqisi2
	cmp	r3, r6
	beq	.L133
	adds	r4, r4, #1
	cmp	r4, #9
	bne	.L127
	movs	r0, #0
.L128:
	pop	{r4, r5, r6, pc}
.L124:
	ldr	r0, [r1]
	bl	view_get_model
	ldrb	r3, [r4]	@ zero_extendqisi2
	cmp	r3, #19
	bne	.L129
	bl	byte_input_inc_selected_byte_mini
.L136:
	ldr	r0, [r5]
	movs	r1, #1
	bl	view_commit_model
	movs	r0, #1
	b	.L128
.L129:
	bl	byte_input_dec_selected_byte_mini
	b	.L136
.L132:
	movs	r6, #0
.L125:
	ldr	r0, [r5]
	bl	view_get_model
	strb	r6, [r0, #26]
	strb	r4, [r0, #27]
	bl	byte_input_handle_ok
	b	.L136
.L133:
	movs	r6, #1
	b	.L125
	.size	byte_input_view_ascii_callback, .-byte_input_view_ascii_callback
	.section	.text.byte_input_view_input_callback,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	byte_input_view_input_callback, %function
byte_input_view_input_callback:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, r6, r7, lr}
	mov	r5, r0
	ldr	r0, [r1]
	mov	r6, r1
	bl	view_get_model
	ldrb	r3, [r5, #5]	@ zero_extendqisi2
	cmp	r3, #2
	mov	r4, r0
	beq	.L138
	cmp	r3, #4
	bne	.L165
.L138:
	ldrb	r3, [r5, #4]	@ zero_extendqisi2
	cmp	r3, #4
	bhi	.L165
	tbb	[pc, r3]
.L141:
	.byte	(.L145-.L141)/2
	.byte	(.L144-.L141)/2
	.byte	(.L143-.L141)/2
	.byte	(.L142-.L141)/2
	.byte	(.L140-.L141)/2
	.p2align 1
.L142:
	ldrsb	r2, [r4, #26]
	cmp	r2, #0
	blt	.L146
	ldrb	r3, [r4, #27]	@ zero_extendqisi2
	cbz	r3, .L147
	subs	r3, r3, #1
.L169:
	strb	r3, [r4, #27]
	b	.L148
.L147:
	cmp	r2, #1
	ble	.L149
.L152:
	bl	byte_input_get_row_size.part.0
.L149:
	movs	r3, #8
	b	.L169
.L146:
	adds	r2, r2, #2
	mov	r0, r4
	beq	.L150
	bl	byte_input_dec_selected_byte
.L148:
	movs	r7, #1
.L139:
	ldrh	r2, [r5, #4]
	movw	r3, #517
	cmp	r2, r3
	bne	.L162
	ldrsb	r3, [r4, #26]
	adds	r3, r3, #2
	ittt	eq
	moveq	r3, #255
	strbeq	r3, [r4, #26]
	moveq	r7, #1
.L162:
	ldrb	r3, [r5, #5]	@ zero_extendqisi2
	subs	r3, r3, #3
	cmp	r3, #1
	bhi	.L163
	ldrb	r3, [r5, #4]	@ zero_extendqisi2
	cmp	r3, #5
	bne	.L163
	ldrb	r3, [r4, #25]	@ zero_extendqisi2
	ldr	r2, [r4, #4]
	movs	r1, #0
	movs	r7, #1
	strb	r1, [r2, r3]
	mov	r0, r4
	strb	r7, [r4, #24]
	bl	byte_input_dec_selected_byte
	bl	byte_input_call_changed_callback
.L163:
	ldr	r0, [r6]
	movs	r1, #1
	bl	view_commit_model
	mov	r0, r7
	pop	{r3, r4, r5, r6, r7, pc}
.L150:
	bl	byte_input_dec_selected_byte_mini
	b	.L148
.L143:
	ldrsb	r2, [r4, #26]
	cmp	r2, #0
	blt	.L151
	cmp	r2, #1
	ldrb	r3, [r4, #27]	@ zero_extendqisi2
	bgt	.L152
	cmp	r3, #7
	ite	ls
	addls	r3, r3, #1
	movhi	r3, #0
	b	.L169
.L151:
	adds	r2, r2, #2
	mov	r0, r4
	beq	.L154
	bl	byte_input_inc_selected_byte
	b	.L148
.L154:
	bl	byte_input_inc_selected_byte_mini
	b	.L148
.L145:
	ldrsb	r3, [r4, #26]
	adds	r1, r3, #1
	blt	.L155
	subs	r3, r3, #1
	strb	r3, [r4, #26]
	b	.L148
.L155:
	adds	r3, r3, #2
	bne	.L148
	ldrb	r1, [r4, #25]	@ zero_extendqisi2
	ldr	r0, [r4, #4]
	ldrb	r3, [r4, #24]	@ zero_extendqisi2
	ldrb	r2, [r0, r1]	@ zero_extendqisi2
	cbnz	r3, .L156
	adds	r3, r2, #1
.L172:
	and	r3, r3, #15
	bic	r2, r2, #15
.L170:
	orrs	r3, r3, r2
	strb	r3, [r0, r1]
	mov	r0, r4
	bl	byte_input_call_changed_callback
	b	.L148
.L156:
	add	r3, r2, #16
.L171:
	and	r2, r2, #15
	and	r3, r3, #240
	b	.L170
.L144:
	ldrsb	r3, [r4, #26]
	adds	r2, r3, #2
	beq	.L158
	cmp	r3, #0
	mov	r2, #1
	blt	.L159
	bne	.L148
	strb	r2, [r4, #26]
	b	.L148
.L159:
	adds	r3, r3, #1
	strb	r3, [r4, #26]
	strb	r2, [r4, #24]
	b	.L148
.L158:
	ldrb	r1, [r4, #25]	@ zero_extendqisi2
	ldr	r0, [r4, #4]
	ldrb	r3, [r4, #24]	@ zero_extendqisi2
	ldrb	r2, [r0, r1]	@ zero_extendqisi2
	cbnz	r3, .L160
	subs	r3, r2, #1
	b	.L172
.L160:
	sub	r3, r2, #16
	b	.L171
.L140:
	mov	r0, r4
	bl	byte_input_handle_ok
	b	.L148
.L165:
	movs	r7, #0
	b	.L139
	.size	byte_input_view_input_callback, .-byte_input_view_input_callback
	.section	.rodata.byte_input_alloc.str1.1,"aMS",%progbits,1
.LC5:
	.ascii	"\000"
	.section	.text.byte_input_alloc,"ax",%progbits
	.align	1
	.global	byte_input_alloc
	.syntax unified
	.thumb
	.thumb_func
	.type	byte_input_alloc, %function
byte_input_alloc:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	movs	r0, #4
	bl	malloc
	mov	r4, r0
	bl	view_alloc
	mov	r1, r4
	str	r0, [r4]
	bl	view_set_context
	movs	r2, #32
	ldr	r0, [r4]
	movs	r1, #2
	bl	view_allocate_model
	ldr	r0, [r4]
	ldr	r1, .L174
	bl	view_set_draw_callback
	ldr	r0, [r4]
	ldr	r1, .L174+4
	bl	view_set_input_callback
	ldr	r1, .L174+8
	ldr	r0, [r4]
	bl	view_set_ascii_callback
	ldr	r0, [r4]
	bl	view_get_model
	ldr	r3, .L174+12
	str	r3, [r0]
	movs	r1, #1
	movs	r3, #0
	strb	r3, [r0, #8]
	str	r1, [r0, #24]
	strb	r3, [r0, #28]
	strd	r3, r3, [r0, #12]
	str	r3, [r0, #4]
	str	r3, [r0, #20]
	ldr	r0, [r4]
	bl	view_commit_model
	mov	r0, r4
	pop	{r4, pc}
.L175:
	.align	2
.L174:
	.word	byte_input_view_draw_callback
	.word	byte_input_view_input_callback
	.word	byte_input_view_ascii_callback
	.word	.LC5
	.size	byte_input_alloc, .-byte_input_alloc
	.section	.text.byte_input_free,"ax",%progbits
	.align	1
	.global	byte_input_free
	.syntax unified
	.thumb
	.thumb_func
	.type	byte_input_free, %function
byte_input_free:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	mov	r4, r0
	cbnz	r0, .L177
	mov	ip, #2
	.syntax unified
	sukima1478:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L177:
	ldr	r0, [r0]
	bl	view_free
	mov	r0, r4
	pop	{r4, lr}
	b	free
	.size	byte_input_free, .-byte_input_free
	.section	.text.byte_input_get_view,"ax",%progbits
	.align	1
	.global	byte_input_get_view
	.syntax unified
	.thumb
	.thumb_func
	.type	byte_input_get_view, %function
byte_input_get_view:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, lr}
	cbnz	r0, .L179
	mov	ip, #2
	.syntax unified
	sukima1500:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L179:
	ldr	r0, [r0]
	pop	{r3, pc}
	.size	byte_input_get_view, .-byte_input_get_view
	.section	.text.byte_input_set_result_callback,"ax",%progbits
	.align	1
	.global	byte_input_set_result_callback
	.syntax unified
	.thumb
	.thumb_func
	.type	byte_input_set_result_callback, %function
byte_input_set_result_callback:
	@ args = 8, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, r6, r7, r8, r9, lr}
	ldr	r9, [sp, #32]
	ldrb	r8, [sp, #36]	@ zero_extendqisi2
	mov	r7, r1
	mov	r6, r2
	mov	r5, r3
	mov	r4, r0
	cbnz	r0, .L181
	mov	ip, #2
	.syntax unified
	sukima1527:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L181:
	ldr	r0, [r0]
	bl	view_get_model
	movs	r3, #0
	movs	r1, #1
	str	r1, [r0, #24]
	strb	r3, [r0, #28]
	strb	r8, [r0, #8]
	strd	r7, r6, [r0, #12]
	str	r5, [r0, #20]
	str	r9, [r0, #4]
	ldr	r0, [r4]
	pop	{r3, r4, r5, r6, r7, r8, r9, lr}
	b	view_commit_model
	.size	byte_input_set_result_callback, .-byte_input_set_result_callback
	.section	.text.byte_input_set_header_text,"ax",%progbits
	.align	1
	.global	byte_input_set_header_text
	.syntax unified
	.thumb
	.thumb_func
	.type	byte_input_set_header_text, %function
byte_input_set_header_text:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, lr}
	mov	r5, r1
	mov	r4, r0
	cbnz	r0, .L183
	mov	ip, #2
	.syntax unified
	sukima1559:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L183:
	ldr	r0, [r0]
	bl	view_get_model
	movs	r1, #1
	str	r5, [r0]
	ldr	r0, [r4]
	pop	{r3, r4, r5, lr}
	b	view_commit_model
	.size	byte_input_set_header_text, .-byte_input_set_header_text
	.global	num_to_char
	.section	.rodata.num_to_char,"a"
	.type	num_to_char, %object
	.size	num_to_char, 10
num_to_char:
	.ascii	"0123456789"
	.section	.rodata.keyboard_keys_row_2,"a"
	.type	keyboard_keys_row_2, %object
	.size	keyboard_keys_row_2, 27
keyboard_keys_row_2:
	.byte	56
	.byte	0
	.byte	26
	.byte	57
	.byte	11
	.byte	26
	.byte	65
	.byte	22
	.byte	26
	.byte	66
	.byte	33
	.byte	26
	.byte	67
	.byte	44
	.byte	26
	.byte	68
	.byte	55
	.byte	26
	.byte	69
	.byte	66
	.byte	26
	.byte	70
	.byte	77
	.byte	26
	.byte	13
	.byte	95
	.byte	17
	.section	.rodata.keyboard_keys_row_1,"a"
	.type	keyboard_keys_row_1, %object
	.size	keyboard_keys_row_1, 27
keyboard_keys_row_1:
	.byte	48
	.byte	0
	.byte	12
	.byte	49
	.byte	11
	.byte	12
	.byte	50
	.byte	22
	.byte	12
	.byte	51
	.byte	33
	.byte	12
	.byte	52
	.byte	44
	.byte	12
	.byte	53
	.byte	55
	.byte	12
	.byte	54
	.byte	66
	.byte	12
	.byte	55
	.byte	77
	.byte	12
	.byte	8
	.byte	100
	.byte	3
