@ Main firmware build of lib/toolbox/buffer_stream.c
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
	.file	"buffer_stream.c"
	.text
	.section	.text.buffer_write,"ax",%progbits
	.align	1
	.global	buffer_write
	.syntax unified
	.thumb
	.thumb_func
	.type	buffer_write, %function
buffer_write:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	ldrb	r3, [r0]	@ zero_extendqisi2
	push	{r4, r5, r6, lr}
	mov	r4, r0
	mov	r5, r2
	and	r0, r3, #255
	cbnz	r3, .L3
	ldr	r3, [r4, #4]
	ldr	r6, [r4, #12]
	add	r3, r3, r2
	cmp	r3, r6
	bhi	.L2
	ldr	r3, [r4, #4]
	ldr	r0, [r4, #8]
	add	r0, r0, r3
	bl	memcpy
	ldr	r3, [r4, #4]
	add	r5, r5, r3
	str	r5, [r4, #4]
	movs	r0, #1
.L2:
	pop	{r4, r5, r6, pc}
.L3:
	movs	r0, #0
	b	.L2
	.size	buffer_write, .-buffer_write
	.section	.text.buffer_get_data,"ax",%progbits
	.align	1
	.global	buffer_get_data
	.syntax unified
	.thumb
	.thumb_func
	.type	buffer_get_data, %function
buffer_get_data:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	ldr	r0, [r0, #8]
	bx	lr
	.size	buffer_get_data, .-buffer_get_data
	.section	.text.buffer_get_size,"ax",%progbits
	.align	1
	.global	buffer_get_size
	.syntax unified
	.thumb
	.thumb_func
	.type	buffer_get_size, %function
buffer_get_size:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	ldr	r0, [r0, #4]
	bx	lr
	.size	buffer_get_size, .-buffer_get_size
	.section	.text.buffer_reset,"ax",%progbits
	.align	1
	.global	buffer_reset
	.syntax unified
	.thumb
	.thumb_func
	.type	buffer_reset, %function
buffer_reset:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	movs	r3, #0
	strb	r3, [r0]
	str	r3, [r0, #4]
	bx	lr
	.size	buffer_reset, .-buffer_reset
	.section	.text.buffer_stream_alloc,"ax",%progbits
	.align	1
	.global	buffer_stream_alloc
	.syntax unified
	.thumb
	.thumb_func
	.type	buffer_stream_alloc, %function
buffer_stream_alloc:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, r6, r7, r8, r9, lr}
	mov	r8, r0
	adds	r0, r1, #1
	lsls	r0, r0, #4
	mov	r6, r1
	bl	malloc
	movs	r5, #0
	mov	r4, r0
	str	r6, [r0, #12]
	add	r7, r0, #24
	mov	r9, r5
.L8:
	cmp	r5, r6
	add	r7, r7, #16
	bne	.L9
	movs	r1, #4
	lsls	r0, r5, #2
	bl	furi_stream_buffer_alloc
	movs	r3, #0
	str	r0, [r4, #4]
	str	r3, [r4]
	str	r3, [r4, #8]
	mov	r0, r4
	pop	{r3, r4, r5, r6, r7, r8, r9, pc}
.L9:
	add	r3, r4, r5, lsl #4
	mov	r0, r8
	strb	r9, [r3, #16]
	str	r9, [r3, #20]
	bl	malloc
	adds	r5, r5, #1
	strd	r0, r8, [r7, #-16]
	b	.L8
	.size	buffer_stream_alloc, .-buffer_stream_alloc
	.section	.text.buffer_stream_free,"ax",%progbits
	.align	1
	.global	buffer_stream_free
	.syntax unified
	.thumb
	.thumb_func
	.type	buffer_stream_free, %function
buffer_stream_free:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, lr}
	mov	r4, r0
	movs	r5, #0
	add	r6, r0, #24
.L11:
	ldr	r3, [r4, #12]
	cmp	r3, r5
	bhi	.L12
	ldr	r0, [r4, #4]
	bl	furi_stream_buffer_free
	mov	r0, r4
	pop	{r4, r5, r6, lr}
	b	free
.L12:
	lsls	r3, r5, #4
	adds	r5, r5, #1
	ldr	r0, [r6, r3]
	bl	free
	b	.L11
	.size	buffer_stream_free, .-buffer_stream_free
	.section	.text.buffer_stream_send_from_isr,"ax",%progbits
	.align	1
	.global	buffer_stream_send_from_isr
	.syntax unified
	.thumb
	.thumb_func
	.type	buffer_stream_send_from_isr, %function
buffer_stream_send_from_isr:
	@ args = 0, pretend = 0, frame = 8
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r4, r5, r6, r7, r8, lr}
	mov	r4, r0
	ldr	r0, [r0, #8]
	adds	r0, r0, #1
	add	r0, r4, r0, lsl #4
	mov	r7, r1
	mov	r8, r2
	str	r0, [sp, #4]
	bl	buffer_write
	mov	r6, r0
	cbnz	r0, .L14
	ldr	r3, [sp, #4]
	movs	r2, #1
	strb	r2, [r3]
	movs	r2, #4
	mov	r3, r0
	add	r1, sp, r2
	ldr	r0, [r4, #4]
	bl	furi_stream_buffer_send
	ldr	r2, [r4, #12]
	mov	r5, r6
.L15:
	cmp	r5, r2
	beq	.L17
	adds	r3, r5, #1
	lsls	r1, r3, #4
	ldrb	r1, [r4, r1]	@ zero_extendqisi2
	cbnz	r1, .L16
	sxtb	r5, r5
	adds	r3, r5, #1
	bne	.L24
.L17:
	ldr	r3, [r4]
	adds	r3, r3, #1
	str	r3, [r4]
.L20:
	mov	r0, r6
	add	sp, sp, #8
	@ sp needed
	pop	{r4, r5, r6, r7, r8, pc}
.L16:
	mov	r5, r3
	b	.L15
.L24:
	str	r5, [r4, #8]
	adds	r5, r5, #1
	mov	r2, r8
	mov	r1, r7
	add	r0, r4, r5, lsl #4
	bl	buffer_write
.L14:
	movs	r6, #1
	b	.L20
	.size	buffer_stream_send_from_isr, .-buffer_stream_send_from_isr
	.section	.text.buffer_stream_receive,"ax",%progbits
	.align	1
	.global	buffer_stream_receive
	.syntax unified
	.thumb
	.thumb_func
	.type	buffer_stream_receive, %function
buffer_stream_receive:
	@ args = 0, pretend = 0, frame = 8
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r2, lr}
	movs	r2, #4
	mov	r3, r1
	ldr	r0, [r0, #4]
	add	r1, sp, r2
	bl	furi_stream_buffer_receive
	cmp	r0, #4
	ite	eq
	ldreq	r0, [sp, #4]
	movne	r0, #0
	add	sp, sp, #12
	@ sp needed
	ldr	pc, [sp], #4
	.size	buffer_stream_receive, .-buffer_stream_receive
	.section	.text.buffer_stream_get_overrun_count,"ax",%progbits
	.align	1
	.global	buffer_stream_get_overrun_count
	.syntax unified
	.thumb
	.thumb_func
	.type	buffer_stream_get_overrun_count, %function
buffer_stream_get_overrun_count:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	ldr	r0, [r0]
	bx	lr
	.size	buffer_stream_get_overrun_count, .-buffer_stream_get_overrun_count
	.section	.text.buffer_stream_reset,"ax",%progbits
	.align	1
	.global	buffer_stream_reset
	.syntax unified
	.thumb
	.thumb_func
	.type	buffer_stream_reset, %function
buffer_stream_reset:
	@ args = 0, pretend = 0, frame = 8
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r2, r4, r5, lr}
	mov	r4, r0
	mov	r5, sp
	mov	r0, r5
	bl	__furi_critical_enter
	ldr	r0, [r4, #4]
	bl	furi_stream_buffer_reset
	movs	r3, #0
	ldr	r0, [r4, #12]
	str	r3, [r4]
	mov	r2, r3
.L30:
	cmp	r0, r3
	bne	.L31
	ldm	r5, {r0, r1}
	add	sp, sp, #12
	@ sp needed
	pop	{r4, r5, lr}
	b	__furi_critical_exit
.L31:
	add	r1, r4, r3, lsl #4
	adds	r3, r3, #1
	strb	r2, [r1, #16]
	str	r2, [r1, #20]
	b	.L30
	.size	buffer_stream_reset, .-buffer_stream_reset
@ The same code is also used as:
	.global	cli_shell_line_get_editing
	.thumb_set	cli_shell_line_get_editing, buffer_get_data
	.global	cli_shell_line_get_line_position
	.thumb_set	cli_shell_line_get_line_position, buffer_get_size
