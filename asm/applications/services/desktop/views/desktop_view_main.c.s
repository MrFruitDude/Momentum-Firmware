@ Main firmware build of applications/services/desktop/views/desktop_view_main.c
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
	.file	"desktop_view_main.c"
	.text
	.section	.text.desktop_main_input_callback,"ax",%progbits
	.align	1
	.global	desktop_main_input_callback
	.syntax unified
	.thumb
	.thumb_func
	.type	desktop_main_input_callback, %function
desktop_main_input_callback:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, lr}
	mov	r4, r1
	ldrb	r1, [r0, #5]	@ zero_extendqisi2
	subs	r3, r1, #2
	cmp	r3, #1
	mov	r5, r0
	bhi	.L2
	ldrb	r2, [r0, #4]	@ zero_extendqisi2
	ldr	r0, [r4, #8]
	cmp	r2, #4
	bne	.L3
	cmp	r1, #2
	ldr	r3, [r4, #4]
	mov	r1, r0
	ite	ne
	movne	r0, #32
	moveq	r0, #7
	blx	r3
.L2:
	ldrb	r3, [r5, #4]	@ zero_extendqisi2
	cmp	r3, #5
	bne	.L5
	ldrb	r3, [r5, #5]	@ zero_extendqisi2
	cmp	r3, #3
	bne	.L5
	ldrd	r3, r1, [r4, #4]
	movs	r0, #9
	blx	r3
.L5:
	movs	r0, #1
	pop	{r3, r4, r5, pc}
.L3:
	bl	desktop_run_keybind
	b	.L2
	.size	desktop_main_input_callback, .-desktop_main_input_callback
	.section	.text.desktop_main_set_callback,"ax",%progbits
	.align	1
	.global	desktop_main_set_callback
	.syntax unified
	.thumb
	.thumb_func
	.type	desktop_main_set_callback, %function
desktop_main_set_callback:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	strd	r1, r2, [r0, #4]
	bx	lr
	.size	desktop_main_set_callback, .-desktop_main_set_callback
	.section	.text.desktop_main_get_view,"ax",%progbits
	.align	1
	.global	desktop_main_get_view
	.syntax unified
	.thumb
	.thumb_func
	.type	desktop_main_get_view, %function
desktop_main_get_view:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	ldr	r0, [r0]
	bx	lr
	.size	desktop_main_get_view, .-desktop_main_get_view
	.section	.text.desktop_main_alloc,"ax",%progbits
	.align	1
	.global	desktop_main_alloc
	.syntax unified
	.thumb
	.thumb_func
	.type	desktop_main_alloc, %function
desktop_main_alloc:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	movs	r0, #20
	bl	malloc
	mov	r4, r0
	bl	view_alloc
	mov	r1, r4
	str	r0, [r4]
	bl	view_set_context
	ldr	r0, [r4]
	ldr	r1, .L10
	bl	view_set_input_callback
	mov	r0, r4
	pop	{r4, pc}
.L11:
	.align	2
.L10:
	.word	desktop_main_input_callback
	.size	desktop_main_alloc, .-desktop_main_alloc
	.section	.text.desktop_main_free,"ax",%progbits
	.align	1
	.global	desktop_main_free
	.syntax unified
	.thumb
	.thumb_func
	.type	desktop_main_free, %function
desktop_main_free:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	mov	r4, r0
	ldr	r0, [r0]
	bl	view_free
	mov	r0, r4
	pop	{r4, lr}
	b	free
	.size	desktop_main_free, .-desktop_main_free
