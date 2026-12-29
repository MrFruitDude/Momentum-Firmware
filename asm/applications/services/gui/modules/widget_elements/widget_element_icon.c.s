@ Main firmware build of applications/services/gui/modules/widget_elements/widget_element_icon.c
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
	.file	"widget_element_icon.c"
	.text
	.section	.text.gui_icon_free,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	gui_icon_free, %function
gui_icon_free:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	mov	r4, r0
	ldr	r0, [r0, #12]
	bl	free
	mov	r0, r4
	pop	{r4, lr}
	b	free
	.size	gui_icon_free, .-gui_icon_free
	.section	.text.gui_icon_draw,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	gui_icon_draw, %function
gui_icon_draw:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	ldr	r1, [r1, #12]
	ldr	r3, [r1, #4]
	cbz	r3, .L2
	ldrb	r2, [r1, #1]	@ zero_extendqisi2
	ldrb	r1, [r1]	@ zero_extendqisi2
	b	canvas_draw_icon
.L2:
	bx	lr
	.size	gui_icon_draw, .-gui_icon_draw
	.section	.text.widget_element_icon_create,"ax",%progbits
	.align	1
	.global	widget_element_icon_create
	.syntax unified
	.thumb
	.thumb_func
	.type	widget_element_icon_create, %function
widget_element_icon_create:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, r6, r7, lr}
	mov	r7, r0
	movs	r0, #8
	mov	r5, r2
	mov	r6, r1
	bl	malloc
	mov	r4, r0
	strb	r7, [r0]
	strb	r6, [r0, #1]
	str	r5, [r0, #4]
	movs	r0, #24
	bl	malloc
	movs	r2, #0
	str	r2, [r0, #20]
	str	r2, [r0, #4]
	ldr	r2, .L5
	str	r2, [r0]
	ldr	r2, .L5+4
	strd	r2, r4, [r0, #8]
	pop	{r3, r4, r5, r6, r7, pc}
.L6:
	.align	2
.L5:
	.word	gui_icon_draw
	.word	gui_icon_free
	.size	widget_element_icon_create, .-widget_element_icon_create
