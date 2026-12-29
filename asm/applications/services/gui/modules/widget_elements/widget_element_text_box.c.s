@ Main firmware build of applications/services/gui/modules/widget_elements/widget_element_text_box.c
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
	.file	"widget_element_text_box.c"
	.text
	.section	.text.gui_text_box_free,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	gui_text_box_free, %function
gui_text_box_free:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	ldr	r3, [r0, #12]
	mov	r4, r0
	ldr	r0, [r3, #8]
	bl	furi_string_free
	ldr	r0, [r4, #12]
	bl	free
	mov	r0, r4
	pop	{r4, lr}
	b	free
	.size	gui_text_box_free, .-gui_text_box_free
	.section	.text.gui_text_box_draw,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	gui_text_box_draw, %function
gui_text_box_draw:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, r8, r9, r10, fp, lr}
	ldr	r4, [r1, #12]
	sub	sp, sp, #28
	mov	r5, r0
	ldr	r0, [r4, #8]
	bl	furi_string_size
	cbz	r0, .L2
	ldr	r0, [r4, #8]
	ldrb	r6, [r4]	@ zero_extendqisi2
	ldrb	r7, [r4, #1]	@ zero_extendqisi2
	ldrb	r8, [r4, #2]	@ zero_extendqisi2
	ldrb	r9, [r4, #3]	@ zero_extendqisi2
	ldrb	r10, [r4, #4]	@ zero_extendqisi2
	ldrb	fp, [r4, #5]	@ zero_extendqisi2
	bl	furi_string_get_cstr
	ldrb	r3, [r4, #12]	@ zero_extendqisi2
	str	r9, [sp]
	strd	r0, r3, [sp, #12]
	strd	r10, fp, [sp, #4]
	mov	r3, r8
	mov	r2, r7
	mov	r1, r6
	mov	r0, r5
	bl	elements_text_box
.L2:
	add	sp, sp, #28
	@ sp needed
	pop	{r4, r5, r6, r7, r8, r9, r10, fp, pc}
	.size	gui_text_box_draw, .-gui_text_box_draw
	.section	.text.widget_element_text_box_create,"ax",%progbits
	.align	1
	.global	widget_element_text_box_create
	.syntax unified
	.thumb
	.thumb_func
	.type	widget_element_text_box_create, %function
widget_element_text_box_create:
	@ args = 16, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, r8, lr}
	mov	r8, r0
	movs	r0, #16
	mov	r6, r2
	mov	r7, r1
	mov	r5, r3
	bl	malloc
	ldrb	r3, [sp, #24]	@ zero_extendqisi2
	strb	r3, [r0, #4]
	ldrb	r3, [sp, #28]	@ zero_extendqisi2
	strb	r8, [r0]
	mov	r4, r0
	strb	r7, [r0, #1]
	strb	r6, [r0, #2]
	strb	r5, [r0, #3]
	strb	r3, [r0, #5]
	ldr	r0, [sp, #32]
	bl	furi_string_alloc_set_str
	ldrb	r3, [sp, #36]	@ zero_extendqisi2
	str	r0, [r4, #8]
	strb	r3, [r4, #12]
	movs	r0, #24
	bl	malloc
	movs	r2, #0
	str	r2, [r0, #20]
	str	r2, [r0, #4]
	ldr	r2, .L8
	str	r2, [r0]
	ldr	r2, .L8+4
	strd	r2, r4, [r0, #8]
	pop	{r4, r5, r6, r7, r8, pc}
.L9:
	.align	2
.L8:
	.word	gui_text_box_draw
	.word	gui_text_box_free
	.size	widget_element_text_box_create, .-widget_element_text_box_create
	.section	.text.widget_element_text_box_set_text,"ax",%progbits
	.align	1
	.global	widget_element_text_box_set_text
	.syntax unified
	.thumb
	.thumb_func
	.type	widget_element_text_box_set_text, %function
widget_element_text_box_set_text:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	ldr	r3, [r0, #12]
	ldr	r0, [r3, #8]
	b	furi_string_set_str
	.size	widget_element_text_box_set_text, .-widget_element_text_box_set_text
