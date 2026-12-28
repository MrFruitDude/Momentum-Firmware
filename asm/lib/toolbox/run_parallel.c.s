@ Main firmware build of lib/toolbox/run_parallel.c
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
	.file	"run_parallel.c"
	.text
	.section	.text.run_parallel_thread_state,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	run_parallel_thread_state, %function
run_parallel_thread_state:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	cbnz	r1, .L1
	b	furi_thread_free
.L1:
	bx	lr
	.size	run_parallel_thread_state, .-run_parallel_thread_state
	.section	.text.run_parallel,"ax",%progbits
	.align	1
	.global	run_parallel
	.syntax unified
	.thumb
	.thumb_func
	.type	run_parallel, %function
run_parallel:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	mov	r3, r1
	mov	r1, r2
	mov	r2, r0
	movs	r0, #0
	bl	furi_thread_alloc_ex
	ldr	r1, .L4
	mov	r4, r0
	bl	furi_thread_set_state_callback
	mov	r0, r4
	pop	{r4, lr}
	b	furi_thread_start
.L5:
	.align	2
.L4:
	.word	run_parallel_thread_state
	.size	run_parallel, .-run_parallel
