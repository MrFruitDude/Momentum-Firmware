@ Main firmware build of lib/toolbox/pulse_protocols/pulse_glue.c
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
	.file	"pulse_glue.c"
	.text
	.section	.text.pulse_glue_alloc,"ax",%progbits
	.align	1
	.global	pulse_glue_alloc
	.syntax unified
	.thumb
	.thumb_func
	.type	pulse_glue_alloc, %function
pulse_glue_alloc:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, lr}
	movs	r0, #12
	bl	malloc
	movs	r2, #0
	strd	r2, r2, [r0]
	str	r2, [r0, #8]
	pop	{r3, pc}
	.size	pulse_glue_alloc, .-pulse_glue_alloc
	.section	.text.pulse_glue_free,"ax",%progbits
	.align	1
	.global	pulse_glue_free
	.syntax unified
	.thumb
	.thumb_func
	.type	pulse_glue_free, %function
pulse_glue_free:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	b	free
	.size	pulse_glue_free, .-pulse_glue_free
	.section	.text.pulse_glue_reset,"ax",%progbits
	.align	1
	.global	pulse_glue_reset
	.syntax unified
	.thumb
	.thumb_func
	.type	pulse_glue_reset, %function
pulse_glue_reset:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	movs	r3, #0
	strd	r3, r3, [r0]
	str	r3, [r0, #8]
	bx	lr
	.size	pulse_glue_reset, .-pulse_glue_reset
	.section	.text.pulse_glue_push,"ax",%progbits
	.align	1
	.global	pulse_glue_push
	.syntax unified
	.thumb
	.thumb_func
	.type	pulse_glue_push, %function
pulse_glue_push:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	mov	r3, r0
	mov	r0, r1
	cbz	r1, .L5
	ldr	r1, [r3, #4]
	cbnz	r1, .L6
	ldr	r1, [r3]
	add	r1, r1, r2
	str	r1, [r3]
.L7:
	movs	r0, #0
	bx	lr
.L6:
	str	r2, [r3, #8]
	bx	lr
.L5:
	ldr	r1, [r3]
	cmp	r1, #0
	beq	.L7
	ldr	r1, [r3, #4]
	add	r1, r1, r2
	str	r1, [r3, #4]
	b	.L7
	.size	pulse_glue_push, .-pulse_glue_push
	.section	.text.pulse_glue_pop,"ax",%progbits
	.align	1
	.global	pulse_glue_pop
	.syntax unified
	.thumb
	.thumb_func
	.type	pulse_glue_pop, %function
pulse_glue_pop:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	ldrd	r3, r4, [r0]
	add	r3, r3, r4
	str	r3, [r1]
	ldr	r3, [r0]
	str	r3, [r2]
	ldr	r3, [r0, #8]
	str	r3, [r0]
	movs	r3, #0
	strd	r3, r3, [r0, #4]
	pop	{r4, pc}
	.size	pulse_glue_pop, .-pulse_glue_pop
