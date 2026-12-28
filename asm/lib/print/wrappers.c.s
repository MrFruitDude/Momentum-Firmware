@ Main firmware build of lib/print/wrappers.c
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
	.file	"wrappers.c"
	.text
	.section	.text._putchar,"ax",%progbits
	.align	1
	.global	_putchar
	.syntax unified
	.thumb
	.thumb_func
	.type	_putchar, %function
_putchar:
	@ args = 0, pretend = 0, frame = 8
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r2, lr}
	movs	r1, #1
	strb	r0, [sp, #7]
	add	r0, sp, #7
	bl	furi_thread_stdout_write
	add	sp, sp, #12
	@ sp needed
	ldr	pc, [sp], #4
	.size	_putchar, .-_putchar
	.section	.text.__wrap_printf,"ax",%progbits
	.align	1
	.global	__wrap_printf
	.syntax unified
	.thumb
	.thumb_func
	.type	__wrap_printf, %function
__wrap_printf:
	@ args = 4, pretend = 16, frame = 8
	@ frame_needed = 0, uses_anonymous_args = 1
	push	{r0, r1, r2, r3}
	push	{r0, r1, r2, lr}
	add	r1, sp, #16
	ldr	r0, [r1], #4
	str	r1, [sp, #4]
	bl	vprintf_
	add	sp, sp, #12
	@ sp needed
	ldr	lr, [sp], #4
	add	sp, sp, #16
	bx	lr
	.size	__wrap_printf, .-__wrap_printf
	.section	.text.__wrap_vsnprintf,"ax",%progbits
	.align	1
	.global	__wrap_vsnprintf
	.syntax unified
	.thumb
	.thumb_func
	.type	__wrap_vsnprintf, %function
__wrap_vsnprintf:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	b	vsnprintf_
	.size	__wrap_vsnprintf, .-__wrap_vsnprintf
	.section	.rodata.__wrap_puts.str1.1,"aMS",%progbits,1
.LC0:
	.ascii	"\012\000"
	.section	.text.__wrap_puts,"ax",%progbits
	.align	1
	.global	__wrap_puts
	.syntax unified
	.thumb
	.thumb_func
	.type	__wrap_puts, %function
__wrap_puts:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	mov	r4, r0
	bl	strlen
	mov	r1, r0
	mov	r0, r4
	bl	furi_thread_stdout_write
	movs	r1, #1
	mov	r4, r0
	ldr	r0, .L5
	bl	furi_thread_stdout_write
	add	r0, r0, r4
	pop	{r4, pc}
.L6:
	.align	2
.L5:
	.word	.LC0
	.size	__wrap_puts, .-__wrap_puts
	.section	.text.__wrap_putchar,"ax",%progbits
	.align	1
	.global	__wrap_putchar
	.syntax unified
	.thumb
	.thumb_func
	.type	__wrap_putchar, %function
__wrap_putchar:
	@ args = 0, pretend = 0, frame = 8
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r2, lr}
	movs	r1, #1
	str	r0, [sp, #4]
	add	r0, sp, #4
	bl	furi_thread_stdout_write
	add	sp, sp, #12
	@ sp needed
	ldr	pc, [sp], #4
	.size	__wrap_putchar, .-__wrap_putchar
	.section	.text.__wrap_putc,"ax",%progbits
	.align	1
	.global	__wrap_putc
	.syntax unified
	.thumb
	.thumb_func
	.type	__wrap_putc, %function
__wrap_putc:
	@ args = 0, pretend = 0, frame = 8
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r2, lr}
	movs	r1, #1
	str	r0, [sp, #4]
	add	r0, sp, #4
	bl	furi_thread_stdout_write
	add	sp, sp, #12
	@ sp needed
	ldr	pc, [sp], #4
	.size	__wrap_putc, .-__wrap_putc
	.section	.text.__wrap_snprintf,"ax",%progbits
	.align	1
	.global	__wrap_snprintf
	.syntax unified
	.thumb
	.thumb_func
	.type	__wrap_snprintf, %function
__wrap_snprintf:
	@ args = 4, pretend = 8, frame = 8
	@ frame_needed = 0, uses_anonymous_args = 1
	push	{r2, r3}
	push	{r0, r1, r2, lr}
	add	r3, sp, #16
	ldr	r2, [r3], #4
	str	r3, [sp, #4]
	bl	vsnprintf_
	add	sp, sp, #12
	@ sp needed
	ldr	lr, [sp], #4
	add	sp, sp, #8
	bx	lr
	.size	__wrap_snprintf, .-__wrap_snprintf
	.section	.text.__wrap_fflush,"ax",%progbits
	.align	1
	.global	__wrap_fflush
	.syntax unified
	.thumb
	.thumb_func
	.type	__wrap_fflush, %function
__wrap_fflush:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, lr}
	ldr	r3, .L12
	ldr	r3, [r3]
	ldr	r3, [r3, #8]
	cmp	r3, r0
	bne	.L11
	bl	furi_thread_stdout_flush
.L11:
	movs	r0, #0
	pop	{r3, pc}
.L13:
	.align	2
.L12:
	.word	_impure_ptr
	.size	__wrap_fflush, .-__wrap_fflush
	.section	.text.__wrap_fgetc,"ax",%progbits
	.align	1
	.global	__wrap_fgetc
	.syntax unified
	.thumb
	.thumb_func
	.type	__wrap_fgetc, %function
__wrap_fgetc:
	@ args = 0, pretend = 0, frame = 8
	@ frame_needed = 0, uses_anonymous_args = 0
	ldr	r3, .L21
	ldr	r3, [r3]
	ldr	r3, [r3, #4]
	cmp	r3, r0
	push	{r0, r1, r2, lr}
	beq	.L15
.L17:
	mov	r0, #-1
.L14:
	add	sp, sp, #12
	@ sp needed
	ldr	pc, [sp], #4
.L15:
	mov	r2, #-1
	movs	r1, #1
	add	r0, sp, #7
	bl	furi_thread_stdin_read
	cmp	r0, #0
	beq	.L17
	ldrb	r0, [sp, #7]	@ zero_extendqisi2
	b	.L14
.L22:
	.align	2
.L21:
	.word	_impure_ptr
	.size	__wrap_fgetc, .-__wrap_fgetc
	.section	.text.__wrap_getc,"ax",%progbits
	.align	1
	.global	__wrap_getc
	.syntax unified
	.thumb
	.thumb_func
	.type	__wrap_getc, %function
__wrap_getc:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	b	__wrap_fgetc
	.size	__wrap_getc, .-__wrap_getc
	.section	.text.__wrap_getchar,"ax",%progbits
	.align	1
	.global	__wrap_getchar
	.syntax unified
	.thumb
	.thumb_func
	.type	__wrap_getchar, %function
__wrap_getchar:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	ldr	r3, .L25
	ldr	r3, [r3]
	ldr	r0, [r3, #4]
	b	__wrap_fgetc
.L26:
	.align	2
.L25:
	.word	_impure_ptr
	.size	__wrap_getchar, .-__wrap_getchar
	.section	.text.__wrap_fgets,"ax",%progbits
	.align	1
	.global	__wrap_fgets
	.syntax unified
	.thumb
	.thumb_func
	.type	__wrap_fgets, %function
__wrap_fgets:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, lr}
	mov	r4, r0
	cbnz	r1, .L28
	mov	ip, #2
	.syntax unified
	sukima236:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L28:
	ldr	r6, .L41
	ldr	r3, [r6]
	ldr	r3, [r3, #4]
	cmp	r3, r2
	beq	.L29
.L33:
	movs	r3, #0
	strb	r3, [r4]
	mov	r0, r4
	pop	{r4, r5, r6, pc}
.L29:
	subs	r5, r1, #1
.L34:
	ldr	r3, [r6]
	ldr	r0, [r3, #4]
	bl	__wrap_fgetc
	cmp	r0, #0
	ble	.L31
	strb	r0, [r4], #1
	cmp	r0, #10
.L40:
	beq	.L33
	subs	r5, r5, #1
	bne	.L34
	b	.L33
.L31:
	adds	r0, r0, #1
	b	.L40
.L42:
	.align	2
.L41:
	.word	_impure_ptr
	.size	__wrap_fgets, .-__wrap_fgets
	.section	.text.__wrap_ungetc,"ax",%progbits
	.align	1
	.global	__wrap_ungetc
	.syntax unified
	.thumb
	.thumb_func
	.type	__wrap_ungetc, %function
__wrap_ungetc:
	@ args = 0, pretend = 0, frame = 8
	@ frame_needed = 0, uses_anonymous_args = 0
	ldr	r3, .L46
	push	{r0, r1, r4, lr}
	ldr	r3, [r3]
	strb	r0, [sp, #7]
	ldr	r3, [r3, #4]
	cmp	r3, r1
	mov	r4, r0
	bne	.L45
	movs	r1, #1
	add	r0, sp, #7
	bl	furi_thread_stdin_unread
.L44:
	mov	r0, r4
	add	sp, sp, #8
	@ sp needed
	pop	{r4, pc}
.L45:
	mov	r4, #-1
	b	.L44
.L47:
	.align	2
.L46:
	.word	_impure_ptr
	.size	__wrap_ungetc, .-__wrap_ungetc
	.section	.text.__wrap___assert,"ax",%progbits
	.align	1
	.global	__wrap___assert
	.syntax unified
	.thumb
	.thumb_func
	.type	__wrap___assert, %function
__wrap___assert:
	@ Volatile: function does not return.
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, lr}
	mov	ip, r2
	.syntax unified
	sukima338:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
	.size	__wrap___assert, .-__wrap___assert
	.section	.text.__wrap___assert_func,"ax",%progbits
	.align	1
	.global	__wrap___assert_func
	.syntax unified
	.thumb
	.thumb_func
	.type	__wrap___assert_func, %function
__wrap___assert_func:
	@ Volatile: function does not return.
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, lr}
	mov	ip, r3
	.syntax unified
	sukima349:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
	.size	__wrap___assert_func, .-__wrap___assert_func
