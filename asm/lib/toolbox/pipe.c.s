@ Main firmware build of lib/toolbox/pipe.c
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
	.file	"pipe.c"
	.text
	.section	.text.pipe_receiving_buffer_callback,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	pipe_receiving_buffer_callback, %function
pipe_receiving_buffer_callback:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	ldr	r3, [r1, #24]
	mov	r0, r1
	cbz	r3, .L1
	ldr	r1, [r1, #20]
	bx	r3	@ indirect register sibling call
.L1:
	bx	lr
	.size	pipe_receiving_buffer_callback, .-pipe_receiving_buffer_callback
	.section	.text.pipe_sending_buffer_callback,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	pipe_sending_buffer_callback, %function
pipe_sending_buffer_callback:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	ldr	r3, [r1, #28]
	mov	r0, r1
	cbz	r3, .L3
	ldr	r1, [r1, #20]
	bx	r3	@ indirect register sibling call
.L3:
	bx	lr
	.size	pipe_sending_buffer_callback, .-pipe_sending_buffer_callback
	.section	.text.pipe_semaphore_callback,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	pipe_semaphore_callback, %function
pipe_semaphore_callback:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	ldr	r3, [r1, #32]
	mov	r0, r1
	cbz	r3, .L5
	ldr	r1, [r1, #20]
	bx	r3	@ indirect register sibling call
.L5:
	bx	lr
	.size	pipe_semaphore_callback, .-pipe_semaphore_callback
	.section	.text.furi_event_loop_maybe_unsubscribe,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	furi_event_loop_maybe_unsubscribe, %function
furi_event_loop_maybe_unsubscribe:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, lr}
	mov	r4, r0
	mov	r5, r1
	bl	furi_event_loop_is_subscribed
	cbz	r0, .L7
	mov	r1, r5
	mov	r0, r4
	pop	{r3, r4, r5, lr}
	b	furi_event_loop_unsubscribe
.L7:
	pop	{r3, r4, r5, pc}
	.size	furi_event_loop_maybe_unsubscribe, .-furi_event_loop_maybe_unsubscribe
	.section	.text.pipe_alloc_ex,"ax",%progbits
	.align	1
	.global	pipe_alloc_ex
	.syntax unified
	.thumb
	.thumb_func
	.type	pipe_alloc_ex, %function
pipe_alloc_ex:
	@ args = 12, pretend = 8, frame = 8
	@ frame_needed = 0, uses_anonymous_args = 0
	sub	sp, sp, #8
	push	{r0, r1, r2, r4, r5, r6, r7, r8, r9, r10, fp, lr}
	mov	r7, r0
	add	r0, sp, #8
	stmdb	r0, {r1, r2}
	mov	r0, r3
	ldr	r1, [sp, #56]
	str	r3, [sp, #52]
	bl	furi_stream_buffer_alloc
	mov	r8, r0
	ldrd	r0, r1, [sp]
	bl	furi_stream_buffer_alloc
	mov	r9, r0
	movs	r0, #8
	bl	malloc
	movs	r1, #1
	mov	r6, r0
	mov	r0, r1
	bl	furi_semaphore_alloc
	mov	r4, r0
	movs	r0, #0
	bl	furi_mutex_alloc
	strd	r4, r0, [r6]
	movs	r0, #40
	bl	malloc
	mov	r5, r0
	movs	r0, #40
	bl	malloc
	mov	r4, r0
	movs	r0, #100
	bl	furi_ms_to_ticks
	mov	fp, #40
	mov	r2, fp
	mov	r10, r0
	movs	r1, #0
	mov	r0, r5
	bl	memset
	str	r10, [r5, #36]
	strd	r6, r8, [r5, #4]
	str	r9, [r5, #12]
	movs	r0, #100
	bl	furi_ms_to_ticks
	mov	r2, fp
	mov	r10, r0
	movs	r1, #0
	mov	r0, r4
	bl	memset
	movs	r3, #1
	mov	r0, r7
	strd	r6, r9, [r4, #4]
	strd	r5, r4, [r7]
	strb	r3, [r4]
	str	r8, [r4, #12]
	str	r10, [r4, #36]
	add	sp, sp, #12
	@ sp needed
	pop	{r4, r5, r6, r7, r8, r9, r10, fp, lr}
	add	sp, sp, #8
	bx	lr
	.size	pipe_alloc_ex, .-pipe_alloc_ex
	.section	.text.pipe_alloc,"ax",%progbits
	.align	1
	.global	pipe_alloc
	.syntax unified
	.thumb
	.thumb_func
	.type	pipe_alloc, %function
pipe_alloc:
	@ args = 0, pretend = 0, frame = 8
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r2, r3, r4, lr}
	strd	r1, r2, [sp, #8]
	str	r2, [sp]
	add	r2, sp, #16
	mov	r3, r1
	ldmdb	r2, {r1, r2}
	mov	r4, r0
	bl	pipe_alloc_ex
	mov	r0, r4
	add	sp, sp, #16
	@ sp needed
	pop	{r4, pc}
	.size	pipe_alloc, .-pipe_alloc
	.section	.text.pipe_role,"ax",%progbits
	.align	1
	.global	pipe_role
	.syntax unified
	.thumb
	.thumb_func
	.type	pipe_role, %function
pipe_role:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, lr}
	cbnz	r0, .L12
	mov	ip, #2
	.syntax unified
	sukima180:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L12:
	ldrb	r0, [r0]	@ zero_extendqisi2
	pop	{r3, pc}
	.size	pipe_role, .-pipe_role
	.section	.text.pipe_state,"ax",%progbits
	.align	1
	.global	pipe_state
	.syntax unified
	.thumb
	.thumb_func
	.type	pipe_state, %function
pipe_state:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, lr}
	cbnz	r0, .L14
	mov	ip, #2
	.syntax unified
	sukima202:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L14:
	ldr	r3, [r0, #4]
	ldr	r0, [r3]
	bl	furi_semaphore_get_count
	subs	r0, r0, #1
	it	ne
	movne	r0, #1
	pop	{r3, pc}
	.size	pipe_state, .-pipe_state
	.section	.text.pipe_free,"ax",%progbits
	.align	1
	.global	pipe_free
	.syntax unified
	.thumb
	.thumb_func
	.type	pipe_free, %function
pipe_free:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, lr}
	mov	r4, r0
	cbnz	r0, .L16
.L20:
	mov	ip, #2
	.syntax unified
	sukima232:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L16:
	ldr	r5, [r0, #16]
	cmp	r5, #0
	bne	.L20
	ldr	r3, [r0, #4]
	mov	r1, #-1
	ldr	r0, [r3, #4]
	bl	furi_mutex_acquire
	ldr	r3, [r4, #4]
	mov	r1, r5
	ldr	r0, [r3]
	bl	furi_semaphore_acquire
	cbnz	r0, .L18
	ldr	r3, [r4, #4]
	ldr	r0, [r3, #4]
	bl	furi_mutex_release
.L19:
	mov	r0, r4
	pop	{r3, r4, r5, lr}
	b	free
.L18:
	ldr	r0, [r4, #8]
	bl	furi_stream_buffer_free
	ldr	r0, [r4, #12]
	bl	furi_stream_buffer_free
	ldr	r3, [r4, #4]
	ldr	r0, [r3]
	bl	furi_semaphore_free
	ldr	r3, [r4, #4]
	ldr	r0, [r3, #4]
	bl	furi_mutex_free
	ldr	r0, [r4, #4]
	bl	free
	b	.L19
	.size	pipe_free, .-pipe_free
	.section	.text.pipe_install_as_stdio,"ax",%progbits
	.align	1
	.global	pipe_install_as_stdio
	.syntax unified
	.thumb
	.thumb_func
	.type	pipe_install_as_stdio, %function
pipe_install_as_stdio:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	mov	r4, r0
	cbnz	r0, .L22
	mov	ip, #2
	.syntax unified
	sukima290:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L22:
	mov	r1, r0
	ldr	r0, .L23
	bl	furi_thread_set_stdout_callback
	mov	r1, r4
	ldr	r0, .L23+4
	pop	{r4, lr}
	b	furi_thread_set_stdin_callback
.L24:
	.align	2
.L23:
	.word	pipe_stdout_cb
	.word	pipe_stdin_cb
	.size	pipe_install_as_stdio, .-pipe_install_as_stdio
	.section	.text.pipe_set_state_check_period,"ax",%progbits
	.align	1
	.global	pipe_set_state_check_period
	.syntax unified
	.thumb
	.thumb_func
	.type	pipe_set_state_check_period, %function
pipe_set_state_check_period:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, lr}
	cbnz	r0, .L26
	mov	ip, #2
	.syntax unified
	sukima321:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L26:
	str	r1, [r0, #36]
	pop	{r3, pc}
	.size	pipe_set_state_check_period, .-pipe_set_state_check_period
	.section	.text.pipe_receive,"ax",%progbits
	.align	1
	.global	pipe_receive
	.syntax unified
	.thumb
	.thumb_func
	.type	pipe_receive, %function
pipe_receive:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, r8, lr}
	mov	r7, r1
	mov	r4, r2
	mov	r5, r0
	cbnz	r0, .L33
	mov	ip, #2
	.syntax unified
	sukima343:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L31:
	ldr	r3, [r5, #36]
	ldr	r0, [r5, #12]
	mov	r2, r4
	mov	r1, r7
	bl	furi_stream_buffer_receive
	mov	r6, r0
	cbz	r0, .L29
.L30:
	add	r8, r8, r6
	subs	r4, r4, r6
	add	r7, r7, r6
.L28:
	cmp	r4, #0
	bne	.L31
	b	.L27
.L29:
	mov	r0, r5
	bl	pipe_state
	cmp	r0, #1
	bne	.L30
.L27:
	mov	r0, r8
	pop	{r4, r5, r6, r7, r8, pc}
.L33:
	mov	r8, #0
	b	.L28
	.size	pipe_receive, .-pipe_receive
	.section	.text.pipe_stdin_cb,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	pipe_stdin_cb, %function
pipe_stdin_cb:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	mov	r2, r1
	mov	r1, r0
	mov	r0, r3
	b	pipe_receive
	.size	pipe_stdin_cb, .-pipe_stdin_cb
	.section	.text.pipe_send,"ax",%progbits
	.align	1
	.global	pipe_send
	.syntax unified
	.thumb
	.thumb_func
	.type	pipe_send, %function
pipe_send:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, r8, lr}
	mov	r7, r1
	mov	r5, r2
	mov	r4, r0
	cbnz	r0, .L42
	mov	ip, #2
	.syntax unified
	sukima413:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L40:
	mov	r0, r4
	bl	pipe_state
	cmp	r0, #1
	it	ne
	ldrne	r3, [r4, #36]
	ldr	r0, [r4, #8]
	it	eq
	moveq	r3, #0
	mov	r2, r5
	mov	r1, r7
	bl	furi_stream_buffer_send
	mov	r6, r0
	cbz	r0, .L38
.L39:
	add	r8, r8, r6
	subs	r5, r5, r6
	add	r7, r7, r6
.L36:
	cmp	r5, #0
	bne	.L40
	b	.L35
.L38:
	mov	r0, r4
	bl	pipe_state
	cmp	r0, #1
	bne	.L39
.L35:
	mov	r0, r8
	pop	{r4, r5, r6, r7, r8, pc}
.L42:
	mov	r8, #0
	b	.L36
	.size	pipe_send, .-pipe_send
	.section	.text.pipe_stdout_cb,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	pipe_stdout_cb, %function
pipe_stdout_cb:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	mov	r3, r2
	mov	r2, r1
	mov	r1, r0
	mov	r0, r3
	b	pipe_send
	.size	pipe_stdout_cb, .-pipe_stdout_cb
	.section	.text.pipe_bytes_available,"ax",%progbits
	.align	1
	.global	pipe_bytes_available
	.syntax unified
	.thumb
	.thumb_func
	.type	pipe_bytes_available, %function
pipe_bytes_available:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, lr}
	cbnz	r0, .L46
	mov	ip, #2
	.syntax unified
	sukima486:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L46:
	pop	{r3, lr}
	ldr	r0, [r0, #12]
	b	furi_stream_buffer_bytes_available
	.size	pipe_bytes_available, .-pipe_bytes_available
	.section	.text.pipe_spaces_available,"ax",%progbits
	.align	1
	.global	pipe_spaces_available
	.syntax unified
	.thumb
	.thumb_func
	.type	pipe_spaces_available, %function
pipe_spaces_available:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, lr}
	cbnz	r0, .L48
	mov	ip, #2
	.syntax unified
	sukima506:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L48:
	pop	{r3, lr}
	ldr	r0, [r0, #8]
	b	furi_stream_buffer_spaces_available
	.size	pipe_spaces_available, .-pipe_spaces_available
	.section	.text.pipe_attach_to_event_loop,"ax",%progbits
	.align	1
	.global	pipe_attach_to_event_loop
	.syntax unified
	.thumb
	.thumb_func
	.type	pipe_attach_to_event_loop, %function
pipe_attach_to_event_loop:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, lr}
	cbnz	r0, .L50
.L54:
	mov	ip, #2
	.syntax unified
	sukima527:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L50:
	cmp	r1, #0
	beq	.L54
	ldr	r3, [r0, #16]
	cmp	r3, #0
	bne	.L54
	str	r1, [r0, #16]
	pop	{r3, pc}
	.size	pipe_attach_to_event_loop, .-pipe_attach_to_event_loop
	.section	.text.pipe_detach_from_event_loop,"ax",%progbits
	.align	1
	.global	pipe_detach_from_event_loop
	.syntax unified
	.thumb
	.thumb_func
	.type	pipe_detach_from_event_loop, %function
pipe_detach_from_event_loop:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	mov	r4, r0
	cbnz	r0, .L56
.L58:
	mov	ip, #2
	.syntax unified
	sukima555:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L56:
	ldr	r0, [r0, #16]
	cmp	r0, #0
	beq	.L58
	ldr	r1, [r4, #12]
	bl	furi_event_loop_maybe_unsubscribe
	ldr	r1, [r4, #8]
	ldr	r0, [r4, #16]
	bl	furi_event_loop_maybe_unsubscribe
	ldr	r3, [r4, #4]
	ldr	r0, [r4, #16]
	ldr	r1, [r3]
	bl	furi_event_loop_maybe_unsubscribe
	movs	r3, #0
	str	r3, [r4, #16]
	pop	{r4, pc}
	.size	pipe_detach_from_event_loop, .-pipe_detach_from_event_loop
	.section	.text.pipe_set_callback_context,"ax",%progbits
	.align	1
	.global	pipe_set_callback_context
	.syntax unified
	.thumb
	.thumb_func
	.type	pipe_set_callback_context, %function
pipe_set_callback_context:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, lr}
	cbnz	r0, .L60
	mov	ip, #2
	.syntax unified
	sukima588:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L60:
	str	r1, [r0, #20]
	pop	{r3, pc}
	.size	pipe_set_callback_context, .-pipe_set_callback_context
	.section	.text.pipe_set_data_arrived_callback,"ax",%progbits
	.align	1
	.global	pipe_set_data_arrived_callback
	.syntax unified
	.thumb
	.thumb_func
	.type	pipe_set_data_arrived_callback, %function
pipe_set_data_arrived_callback:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r4, r5, r6, lr}
	mov	r6, r1
	mov	r5, r2
	mov	r4, r0
	cbnz	r0, .L62
.L70:
	mov	ip, #2
	.syntax unified
	sukima611:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L62:
	ldr	r0, [r0, #16]
	cmp	r0, #0
	beq	.L70
	lsls	r3, r2, #30
	bne	.L70
	ldr	r1, [r4, #12]
	bl	furi_event_loop_maybe_unsubscribe
	str	r6, [r4, #24]
	cbz	r6, .L61
	str	r4, [sp]
	ldrd	r1, r0, [r4, #12]
	ldr	r3, .L71
	orr	r2, r5, #1
	bl	furi_event_loop_subscribe_stream_buffer
.L61:
	add	sp, sp, #8
	@ sp needed
	pop	{r4, r5, r6, pc}
.L72:
	.align	2
.L71:
	.word	pipe_receiving_buffer_callback
	.size	pipe_set_data_arrived_callback, .-pipe_set_data_arrived_callback
	.section	.text.pipe_set_space_freed_callback,"ax",%progbits
	.align	1
	.global	pipe_set_space_freed_callback
	.syntax unified
	.thumb
	.thumb_func
	.type	pipe_set_space_freed_callback, %function
pipe_set_space_freed_callback:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r4, r5, r6, lr}
	mov	r6, r1
	mov	r5, r2
	mov	r4, r0
	cbnz	r0, .L74
.L82:
	mov	ip, #2
	.syntax unified
	sukima664:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L74:
	ldr	r0, [r0, #16]
	cmp	r0, #0
	beq	.L82
	lsls	r3, r2, #30
	bne	.L82
	ldr	r1, [r4, #8]
	bl	furi_event_loop_maybe_unsubscribe
	str	r6, [r4, #28]
	cbz	r6, .L73
	str	r4, [sp]
	ldr	r3, .L83
	ldr	r1, [r4, #8]
	ldr	r0, [r4, #16]
	orr	r2, r5, #2
	bl	furi_event_loop_subscribe_stream_buffer
.L73:
	add	sp, sp, #8
	@ sp needed
	pop	{r4, r5, r6, pc}
.L84:
	.align	2
.L83:
	.word	pipe_sending_buffer_callback
	.size	pipe_set_space_freed_callback, .-pipe_set_space_freed_callback
	.section	.text.pipe_set_broken_callback,"ax",%progbits
	.align	1
	.global	pipe_set_broken_callback
	.syntax unified
	.thumb
	.thumb_func
	.type	pipe_set_broken_callback, %function
pipe_set_broken_callback:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r4, r5, r6, lr}
	mov	r6, r1
	mov	r5, r2
	mov	r4, r0
	cbnz	r0, .L86
.L94:
	mov	ip, #2
	.syntax unified
	sukima718:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L86:
	ldr	r0, [r0, #16]
	cmp	r0, #0
	beq	.L94
	lsls	r3, r2, #30
	bne	.L94
	ldr	r3, [r4, #4]
	ldr	r1, [r3]
	bl	furi_event_loop_maybe_unsubscribe
	str	r6, [r4, #32]
	cbz	r6, .L85
	ldr	r1, [r4, #4]
	str	r4, [sp]
	ldr	r3, .L95
	ldr	r1, [r1]
	ldr	r0, [r4, #16]
	orr	r2, r5, #2
	bl	furi_event_loop_subscribe_semaphore
.L85:
	add	sp, sp, #8
	@ sp needed
	pop	{r4, r5, r6, pc}
.L96:
	.align	2
.L95:
	.word	pipe_semaphore_callback
	.size	pipe_set_broken_callback, .-pipe_set_broken_callback
