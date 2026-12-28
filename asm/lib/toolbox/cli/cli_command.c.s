@ Main firmware build of lib/toolbox/cli/cli_command.c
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
	.file	"cli_command.c"
	.text
	.section	.text.cli_is_pipe_broken_or_is_etx_next_char,"ax",%progbits
	.align	1
	.global	cli_is_pipe_broken_or_is_etx_next_char
	.syntax unified
	.thumb
	.thumb_func
	.type	cli_is_pipe_broken_or_is_etx_next_char, %function
cli_is_pipe_broken_or_is_etx_next_char:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	mov	r4, r0
	bl	pipe_state
	cmp	r0, #1
	beq	.L2
	mov	r0, r4
	bl	pipe_bytes_available
	cbz	r0, .L2
	bl	getchar
	uxtb	r0, r0
	subs	r3, r0, #3
	rsbs	r0, r3, #0
	adcs	r0, r0, r3
.L2:
	pop	{r4, pc}
	.size	cli_is_pipe_broken_or_is_etx_next_char, .-cli_is_pipe_broken_or_is_etx_next_char
	.section	.rodata.cli_print_usage.str1.1,"aMS",%progbits,1
.LC0:
	.ascii	"%s: illegal option -- %s\015\012usage: %s %s\000"
	.section	.text.cli_print_usage,"ax",%progbits
	.align	1
	.global	cli_print_usage
	.syntax unified
	.thumb
	.thumb_func
	.type	cli_print_usage, %function
cli_print_usage:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r4, lr}
	mov	r3, r0
	cbnz	r0, .L6
.L10:
	mov	ip, #2
	.syntax unified
	sukima42:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L6:
	cmp	r2, #0
	beq	.L10
	cmp	r1, #0
	beq	.L10
	str	r1, [sp]
	mov	r1, r0
	ldr	r0, .L11
	bl	printf
	add	sp, sp, #8
	@ sp needed
	pop	{r4, pc}
.L12:
	.align	2
.L11:
	.word	.LC0
	.size	cli_print_usage, .-cli_print_usage
	.section	.text.cli_sleep,"ax",%progbits
	.align	1
	.global	cli_sleep
	.syntax unified
	.thumb
	.thumb_func
	.type	cli_sleep, %function
cli_sleep:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, r6, r7, lr}
	mov	r7, r0
	mov	r5, r1
	movs	r4, #0
.L15:
	subs	r6, r5, r4
	cmp	r6, #100
	it	cs
	movcs	r6, #100
	mov	r0, r6
	bl	furi_delay_ms
	mov	r0, r7
	add	r4, r4, r6
	bl	cli_is_pipe_broken_or_is_etx_next_char
	cbnz	r0, .L16
	cmp	r5, r4
	bhi	.L15
	movs	r0, #1
.L14:
	pop	{r3, r4, r5, r6, r7, pc}
.L16:
	movs	r0, #0
	b	.L14
	.size	cli_sleep, .-cli_sleep
