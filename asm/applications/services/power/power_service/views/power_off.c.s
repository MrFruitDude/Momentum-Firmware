@ Main firmware build of applications/services/power/power_service/views/power_off.c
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
	.file	"power_off.c"
	.text
	.section	.text.power_off_input_callback,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	power_off_input_callback, %function
power_off_input_callback:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, lr}
	mov	r5, r0
	ldr	r0, [r1]
	mov	r4, r1
	bl	view_get_model
	ldrb	r1, [r0]	@ zero_extendqisi2
	cbnz	r1, .L4
	ldrb	r3, [r5, #5]	@ zero_extendqisi2
	cmp	r3, #2
	bne	.L2
	ldrb	r2, [r5, #4]	@ zero_extendqisi2
	cmp	r2, #4
	beq	.L6
	cmp	r2, #3
	beq	.L3
	cmp	r2, #2
	bne	.L2
	movs	r3, #3
.L3:
	strb	r3, [r0]
	movs	r1, #1
.L2:
	ldr	r0, [r4]
	bl	view_commit_model
	movs	r0, #1
	pop	{r3, r4, r5, pc}
.L6:
	movs	r3, #1
	b	.L3
.L4:
	movs	r1, #0
	b	.L2
	.size	power_off_input_callback, .-power_off_input_callback
	.section	.rodata.power_off_draw_callback.str1.1,"aMS",%progbits,1
.LC0:
	.ascii	"Battery low!\000"
.LC1:
	.ascii	"Charge me!\012Off in %lus!\000"
.LC2:
	.ascii	"Cancel\000"
.LC3:
	.ascii	"OK\000"
.LC4:
	.ascii	"Hide\000"
.LC5:
	.ascii	"Charge me!\012Don't forget!\000"
.LC6:
	.ascii	"Hold a second...\000"
	.section	.text.power_off_draw_callback,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	power_off_draw_callback, %function
power_off_draw_callback:
	@ args = 0, pretend = 0, frame = 32
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, lr}
	mov	r4, r0
	sub	sp, sp, #44
	mov	r5, r1
	movs	r1, #1
	bl	canvas_set_color
	movs	r1, #0
	mov	r0, r4
	bl	canvas_set_font
	movs	r6, #2
	ldr	r3, .L14
	str	r3, [sp, #4]
	movs	r2, #1
	movs	r3, #4
	movs	r1, #64
	mov	r0, r4
	str	r6, [sp]
	bl	canvas_draw_str_aligned
	ldr	r3, .L14+4
	movs	r2, #18
	movs	r1, #0
	mov	r0, r4
	bl	canvas_draw_icon
	ldr	r3, .L14+8
	movs	r2, #25
	movs	r1, #16
	mov	r0, r4
	bl	canvas_draw_icon
	movs	r3, #30
	str	r3, [sp]
	movs	r2, #17
	movs	r3, #70
	movs	r1, #54
	mov	r0, r4
	bl	elements_bubble
	movs	r1, #1
	mov	r0, r4
	bl	canvas_set_font
	ldrb	r7, [r5]	@ zero_extendqisi2
	cbnz	r7, .L12
	ldr	r3, [r5, #4]
	ldr	r2, .L14+12
	movs	r1, #32
	add	r0, sp, #8
	bl	snprintf
	add	r3, sp, #8
	movs	r2, #23
	strd	r6, r3, [sp]
	movs	r1, #70
	mov	r3, r7
	mov	r0, r4
	bl	elements_multiline_text_aligned
	ldr	r1, .L14+16
	mov	r0, r4
	bl	elements_button_left
	ldr	r1, .L14+20
	mov	r0, r4
	bl	elements_button_center
	ldr	r1, .L14+24
	mov	r0, r4
	bl	elements_button_right
.L11:
	add	sp, sp, #44
	@ sp needed
	pop	{r4, r5, r6, r7, pc}
.L12:
	ldr	r1, .L14+28
	add	r0, sp, #8
	bl	strcpy
	add	r3, sp, #8
	strd	r6, r3, [sp]
	mov	r0, r4
	movs	r3, #0
	movs	r2, #23
	movs	r1, #70
	bl	elements_multiline_text_aligned
	ldr	r3, .L14+32
	str	r3, [sp, #4]
	movs	r3, #3
	str	r3, [sp]
	movs	r2, #60
	movs	r3, #4
	movs	r1, #64
	mov	r0, r4
	bl	canvas_draw_str_aligned
	b	.L11
.L15:
	.align	2
.L14:
	.word	.LC0
	.word	I_BatteryBody_52x28
	.word	I_FaceNopower_29x14
	.word	.LC1
	.word	.LC2
	.word	.LC3
	.word	.LC4
	.word	.LC5
	.word	.LC6
	.size	power_off_draw_callback, .-power_off_draw_callback
	.section	.text.power_off_alloc,"ax",%progbits
	.align	1
	.global	power_off_alloc
	.syntax unified
	.thumb
	.thumb_func
	.type	power_off_alloc, %function
power_off_alloc:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	movs	r0, #4
	bl	malloc
	mov	r4, r0
	bl	view_alloc
	movs	r2, #8
	str	r0, [r4]
	movs	r1, #2
	bl	view_allocate_model
	ldr	r0, [r4]
	mov	r1, r4
	bl	view_set_context
	ldr	r0, [r4]
	ldr	r1, .L17
	bl	view_set_draw_callback
	ldr	r0, [r4]
	ldr	r1, .L17+4
	bl	view_set_input_callback
	mov	r0, r4
	pop	{r4, pc}
.L18:
	.align	2
.L17:
	.word	power_off_draw_callback
	.word	power_off_input_callback
	.size	power_off_alloc, .-power_off_alloc
	.section	.text.power_off_free,"ax",%progbits
	.align	1
	.global	power_off_free
	.syntax unified
	.thumb
	.thumb_func
	.type	power_off_free, %function
power_off_free:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	mov	r4, r0
	ldr	r0, [r0]
	bl	view_free
	mov	r0, r4
	pop	{r4, lr}
	b	free
	.size	power_off_free, .-power_off_free
	.section	.text.power_off_get_view,"ax",%progbits
	.align	1
	.global	power_off_get_view
	.syntax unified
	.thumb
	.thumb_func
	.type	power_off_get_view, %function
power_off_get_view:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	ldr	r0, [r0]
	bx	lr
	.size	power_off_get_view, .-power_off_get_view
	.section	.text.power_off_set_time_left,"ax",%progbits
	.align	1
	.global	power_off_set_time_left
	.syntax unified
	.thumb
	.thumb_func
	.type	power_off_set_time_left, %function
power_off_set_time_left:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, lr}
	mov	r4, r0
	ldr	r0, [r0]
	mov	r5, r1
	bl	view_get_model
	movs	r1, #1
	str	r5, [r0, #4]
	ldr	r0, [r4]
	pop	{r3, r4, r5, lr}
	b	view_commit_model
	.size	power_off_set_time_left, .-power_off_set_time_left
	.section	.text.power_off_get_response,"ax",%progbits
	.align	1
	.global	power_off_get_response
	.syntax unified
	.thumb
	.thumb_func
	.type	power_off_get_response, %function
power_off_get_response:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, lr}
	mov	r4, r0
	ldr	r0, [r0]
	bl	view_get_model
	ldrb	r5, [r0]	@ zero_extendqisi2
	ldr	r0, [r4]
	movs	r1, #0
	bl	view_commit_model
	mov	r0, r5
	pop	{r3, r4, r5, pc}
	.size	power_off_get_response, .-power_off_get_response
