@ Main firmware build of applications/services/gui/modules/widget_elements/widget_element_button.c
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
	.file	"widget_element_button.c"
	.text
	.section	.text.gui_button_input,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	gui_button_input, %function
gui_button_input:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	ldr	r2, [r1, #12]
	push	{r4, lr}
	ldr	r4, [r2, #8]
	mov	r3, r0
	cbz	r4, .L10
	ldrb	r0, [r2]	@ zero_extendqisi2
	cbnz	r0, .L3
	ldrb	r1, [r3, #4]	@ zero_extendqisi2
	cmp	r1, #3
	bne	.L2
.L11:
	ldr	r2, [r2, #12]
	ldrb	r1, [r3, #5]	@ zero_extendqisi2
	blx	r4
	movs	r0, #1
.L2:
	pop	{r4, pc}
.L3:
	cmp	r0, #2
	bne	.L5
	ldrb	r0, [r3, #4]	@ zero_extendqisi2
	cmp	r0, #2
.L13:
	beq	.L11
.L10:
	movs	r0, #0
	b	.L2
.L5:
	cmp	r0, #1
	bne	.L10
	ldrb	r1, [r3, #4]	@ zero_extendqisi2
	cmp	r1, #4
	b	.L13
	.size	gui_button_input, .-gui_button_input
	.section	.text.gui_button_free,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	gui_button_free, %function
gui_button_free:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	ldr	r3, [r0, #12]
	mov	r4, r0
	ldr	r0, [r3, #4]
	bl	furi_string_free
	ldr	r0, [r4, #12]
	bl	free
	mov	r0, r4
	pop	{r4, lr}
	b	free
	.size	gui_button_free, .-gui_button_free
	.section	.text.gui_button_draw,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	gui_button_draw, %function
gui_button_draw:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, lr}
	ldr	r5, [r1, #12]
	mov	r4, r0
	movs	r1, #1
	bl	canvas_set_color
	movs	r1, #1
	mov	r0, r4
	bl	canvas_set_font
	ldrb	r3, [r5]	@ zero_extendqisi2
	cbnz	r3, .L16
	ldr	r0, [r5, #4]
	bl	furi_string_get_cstr
	mov	r1, r0
	mov	r0, r4
	pop	{r3, r4, r5, lr}
	b	elements_button_left
.L16:
	cmp	r3, #2
	bne	.L17
	ldr	r0, [r5, #4]
	bl	furi_string_get_cstr
	mov	r1, r0
	mov	r0, r4
	pop	{r3, r4, r5, lr}
	b	elements_button_right
.L17:
	cmp	r3, #1
	bne	.L15
	ldr	r0, [r5, #4]
	bl	furi_string_get_cstr
	mov	r1, r0
	mov	r0, r4
	pop	{r3, r4, r5, lr}
	b	elements_button_center
.L15:
	pop	{r3, r4, r5, pc}
	.size	gui_button_draw, .-gui_button_draw
	.section	.text.widget_element_button_create,"ax",%progbits
	.align	1
	.global	widget_element_button_create
	.syntax unified
	.thumb
	.thumb_func
	.type	widget_element_button_create, %function
widget_element_button_create:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, r8, lr}
	mov	r8, r0
	movs	r0, #16
	mov	r7, r2
	mov	r5, r1
	mov	r6, r3
	bl	malloc
	mov	r4, r0
	strd	r7, r6, [r0, #8]
	strb	r8, [r0]
	mov	r0, r5
	bl	furi_string_alloc_set_str
	str	r0, [r4, #4]
	movs	r0, #24
	bl	malloc
	movs	r2, #0
	str	r2, [r0, #20]
	ldr	r2, .L20
	str	r2, [r0, #4]
	ldr	r2, .L20+4
	str	r2, [r0]
	ldr	r2, .L20+8
	strd	r2, r4, [r0, #8]
	pop	{r4, r5, r6, r7, r8, pc}
.L21:
	.align	2
.L20:
	.word	gui_button_input
	.word	gui_button_draw
	.word	gui_button_free
	.size	widget_element_button_create, .-widget_element_button_create
