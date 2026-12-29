@ Main firmware build of lib/toolbox/str_buffer.c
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
	.file	"str_buffer.c"
	.text
	.section	.text.str_buffer_make_owned_clone,"ax",%progbits
	.align	1
	.global	str_buffer_make_owned_clone
	.syntax unified
	.thumb
	.thumb_func
	.type	str_buffer_make_owned_clone, %function
str_buffer_make_owned_clone:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, lr}
	mov	r4, r0
	mov	r0, r1
	bl	strdup
	ldr	r1, [r4, #4]
	adds	r1, r1, #1
	mov	r5, r0
	str	r1, [r4, #4]
	ldr	r0, [r4]
	lsls	r1, r1, #2
	bl	realloc
	ldr	r3, [r4, #4]
	str	r0, [r4]
	add	r3, r3, #1073741824
	subs	r3, r3, #1
	str	r5, [r0, r3, lsl #2]
	mov	r0, r5
	pop	{r3, r4, r5, pc}
	.size	str_buffer_make_owned_clone, .-str_buffer_make_owned_clone
	.section	.text.str_buffer_clear_all_clones,"ax",%progbits
	.align	1
	.global	str_buffer_clear_all_clones
	.syntax unified
	.thumb
	.thumb_func
	.type	str_buffer_clear_all_clones, %function
str_buffer_clear_all_clones:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, lr}
	mov	r4, r0
	movs	r5, #0
.L3:
	ldrd	r0, r3, [r4]
	cmp	r3, r5
	bhi	.L4
	bl	free
	movs	r3, #0
	str	r3, [r4]
	pop	{r3, r4, r5, pc}
.L4:
	ldr	r0, [r0, r5, lsl #2]
	bl	free
	adds	r5, r5, #1
	b	.L3
	.size	str_buffer_clear_all_clones, .-str_buffer_clear_all_clones
