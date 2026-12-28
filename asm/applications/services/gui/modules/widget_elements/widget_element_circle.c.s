@ Main firmware build of applications/services/gui/modules/widget_elements/widget_element_circle.c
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
	.file	"widget_element_circle.c"
	.text
	.section	.text.gui_circle_free,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	gui_circle_free, %function
gui_circle_free:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	mov	r4, r0
	ldr	r0, [r0, #12]
	bl	free
	mov	r0, r4
	pop	{r4, lr}
	b	free
	.size	gui_circle_free, .-gui_circle_free
	.section	.text.gui_circle_draw,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	gui_circle_draw, %function
gui_circle_draw:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	push	{r4}
	ldr	r4, [r1, #12]
	ldrb	r1, [r4]	@ zero_extendqisi2
	ldrb	r2, [r4, #1]	@ zero_extendqisi2
	ldrb	r3, [r4, #2]	@ zero_extendqisi2
	ldrb	r4, [r4, #3]	@ zero_extendqisi2
	cbz	r4, .L3
	ldr	r4, [sp], #4
	b	canvas_draw_disc
.L3:
	ldr	r4, [sp], #4
	b	canvas_draw_circle
	.size	gui_circle_draw, .-gui_circle_draw
	.section	.text.widget_element_circle_create,"ax",%progbits
	.align	1
	.global	widget_element_circle_create
	.syntax unified
	.thumb
	.thumb_func
	.type	widget_element_circle_create, %function
widget_element_circle_create:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, r8, lr}
	mov	r8, r0
	movs	r0, #4
	mov	r6, r2
	mov	r7, r1
	mov	r5, r3
	bl	malloc
	mov	r4, r0
	strb	r8, [r0]
	strb	r7, [r0, #1]
	strb	r6, [r0, #2]
	strb	r5, [r0, #3]
	movs	r0, #24
	bl	malloc
	movs	r2, #0
	str	r2, [r0, #20]
	str	r2, [r0, #4]
	ldr	r2, .L5
	str	r2, [r0]
	ldr	r2, .L5+4
	strd	r2, r4, [r0, #8]
	pop	{r4, r5, r6, r7, r8, pc}
.L6:
	.align	2
.L5:
	.word	gui_circle_draw
	.word	gui_circle_free
	.size	widget_element_circle_create, .-widget_element_circle_create
