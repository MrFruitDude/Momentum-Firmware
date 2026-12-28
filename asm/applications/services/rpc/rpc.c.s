@ Main firmware build of applications/services/rpc/rpc.c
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
	.file	"rpc.c"
	.text
	.section	.text.rpc_pb_stream_read,"ax",%progbits
	.align	1
	.global	rpc_pb_stream_read
	.syntax unified
	.thumb
	.thumb_func
	.type	rpc_pb_stream_read, %function
rpc_pb_stream_read:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, r6, r7, r8, r9, lr}
	ldr	r4, [r0, #4]
	ldrb	r5, [r4, #40]	@ zero_extendqisi2
	mov	r8, r0
	mov	r9, r1
	mov	r7, r2
	cmp	r5, #0
	bne	.L9
.L3:
	ldr	r0, [r4, #32]
	movs	r3, #0
	subs	r2, r7, r5
	add	r1, r9, r5
	bl	furi_stream_buffer_receive
	mov	r6, r0
	ldr	r0, [r4, #32]
	bl	furi_stream_buffer_is_empty
	cbz	r0, .L4
	ldr	r3, [r4, #60]
	cbz	r3, .L4
	ldr	r0, [r4, #76]
	blx	r3
.L4:
	ldrb	r3, [r4, #48]	@ zero_extendqisi2
	cbnz	r3, .L10
	add	r5, r5, r6
.L5:
	cmp	r5, r7
	beq	.L11
	mov	r2, #-1
	movs	r1, #0
	movs	r0, #3
	bl	furi_thread_flags_wait
	lsls	r2, r0, #30
	bpl	.L3
	ldr	r0, [r4, #32]
	bl	furi_stream_buffer_is_empty
	cbz	r0, .L8
	movs	r3, #1
	movs	r0, #0
	strb	r3, [r4, #40]
	str	r0, [r8, #8]
.L6:
	subs	r3, r0, r7
	rsbs	r0, r3, #0
	adcs	r0, r0, r3
.L2:
	pop	{r3, r4, r5, r6, r7, r8, r9, pc}
.L10:
	movs	r5, #0
	b	.L5
.L8:
	ldr	r0, [r4, #4]
	bl	furi_thread_get_id
	movs	r1, #2
	bl	furi_thread_flags_set
	b	.L3
.L11:
	mov	r0, r7
	b	.L6
.L9:
	movs	r0, #0
	b	.L2
	.size	rpc_pb_stream_read, .-rpc_pb_stream_read
	.section	.text.rpc_session_thread_state_callback,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	rpc_session_thread_state_callback, %function
rpc_session_thread_state_callback:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	mov	r3, r1
	mov	r1, r2
	mov	r2, r3
	cbnz	r3, .L21
	ldr	r0, .L23
	b	furi_timer_pending_callback
.L21:
	bx	lr
.L24:
	.align	2
.L23:
	.word	rpc_session_thread_pending_callback
	.size	rpc_session_thread_state_callback, .-rpc_session_thread_state_callback
	.section	.text.RpcHandlerDict_array_list_pair_resize,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	RpcHandlerDict_array_list_pair_resize, %function
RpcHandlerDict_array_list_pair_resize:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	ldr	r3, [r0]
	cmp	r3, r1
	push	{r4, r5, r6, r7, r8, lr}
	mov	r4, r0
	mov	r5, r1
	bhi	.L38
	bcs	.L25
	ldr	r3, [r0, #4]
	cmp	r1, r3
	bls	.L32
	cmp	r1, #1073741824
	bcc	.L33
.L34:
	bl	abort
.L30:
	ldr	r3, [r4, #8]
	ldr	r0, [r3, r6, lsl #2]
	str	r7, [r3, r6, lsl #2]
.L28:
	cbnz	r0, .L29
	adds	r6, r6, #1
.L26:
	ldr	r3, [r4]
	cmp	r3, r6
	bhi	.L30
.L37:
	str	r5, [r4]
.L25:
	pop	{r4, r5, r6, r7, r8, pc}
.L29:
	ldr	r8, [r0]
	bl	free
	mov	r0, r8
	b	.L28
.L38:
	mov	r6, r1
	movs	r7, #0
	b	.L26
.L33:
	ldr	r0, [r0, #8]
	lsls	r1, r1, #2
	bl	realloc
	cmp	r0, #0
	beq	.L34
	strd	r5, r0, [r4, #4]
.L32:
	ldr	r3, [r4]
	movs	r2, #0
.L35:
	cmp	r5, r3
	bls	.L37
	ldr	r1, [r4, #8]
	str	r2, [r1, r3, lsl #2]
	adds	r3, r3, #1
	b	.L35
	.size	RpcHandlerDict_array_list_pair_resize, .-RpcHandlerDict_array_list_pair_resize
	.section	.text.rpc_session_set_close_callback.part.0,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	rpc_session_set_close_callback.part.0, %function
rpc_session_set_close_callback.part.0:
	@ Volatile: function does not return.
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, lr}
	mov	ip, #2
	.syntax unified
	sukima219:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
	.size	rpc_session_set_close_callback.part.0, .-rpc_session_set_close_callback.part.0
	.thumb_set rpc_session_set_buffer_is_empty_callback.part.0,rpc_session_set_close_callback.part.0
	.thumb_set rpc_session_set_send_bytes_callback.part.0,rpc_session_set_close_callback.part.0
	.section	.text.m_core_hash.constprop.0,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	m_core_hash.constprop.0, %function
m_core_hash.constprop.0:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	ldrh	r3, [r0]
	ldr	r0, .L45
	eors	r0, r0, r3
	ldr	r3, .L45+4
	muls	r0, r3, r0
	eor	r0, r0, r0, lsr #16
	bx	lr
.L46:
	.align	2
.L45:
	.word	-2128831035
	.word	709607
	.size	m_core_hash.constprop.0, .-m_core_hash.constprop.0
	.section	.text.RpcHandlerDict_get,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	RpcHandlerDict_get, %function
RpcHandlerDict_get:
	@ args = 0, pretend = 0, frame = 8
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r2, lr}
	mov	r2, r0
	add	r0, sp, #6
	strh	r1, [sp, #6]	@ movhi
	bl	m_core_hash.constprop.0
	ldr	r3, [r2, #12]
	ldr	r2, [r2, #20]
	subs	r3, r3, #1
	ands	r3, r3, r0
	ldr	r0, [r2, r3, lsl #2]
	uxth	r3, r1
.L48:
	cbz	r0, .L47
	ldrh	r2, [r0, #4]
	cmp	r2, r3
	bne	.L49
	adds	r0, r0, #8
.L47:
	add	sp, sp, #12
	@ sp needed
	ldr	pc, [sp], #4
.L49:
	ldr	r0, [r0]
	b	.L48
	.size	RpcHandlerDict_get, .-RpcHandlerDict_get
	.section	.text.rpc_pb_content_callback,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	rpc_pb_content_callback, %function
rpc_pb_content_callback:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, lr}
	mov	r4, r0
	ldr	r0, [r0, #4]
	mov	r5, r1
	adds	r0, r0, #8
	ldrh	r1, [r1, #16]
	mov	r6, r2
	bl	RpcHandlerDict_get
	cbz	r0, .L53
	ldr	r3, [r0]
	cbz	r3, .L53
	mov	r2, r6
	mov	r1, r5
	mov	r0, r4
	blx	r3
.L53:
	movs	r0, #1
	pop	{r4, r5, r6, pc}
	.size	rpc_pb_content_callback, .-rpc_pb_content_callback
	.section	.text.rpc_session_thread_pending_callback,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	rpc_session_thread_pending_callback, %function
rpc_session_thread_pending_callback:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, r6, r7, lr}
	ldr	r6, .L75
	mov	r4, r0
	movs	r5, #0
.L62:
	ldr	r3, [r6, #4]
	cbz	r3, .L61
	ldr	r2, [r4, #44]
	ldr	r0, [r2, r5]
	blx	r3
.L61:
	adds	r5, r5, #4
	cmp	r5, #28
	add	r6, r6, #12
	bne	.L62
	ldr	r0, [r4, #44]
	bl	free
	ldr	r0, [r4, #36]
	bl	free
	movs	r5, #0
	mov	r6, r5
.L63:
	ldr	r3, [r4, #20]
	ldr	r0, [r4, #28]
	cmp	r5, r3
	bcc	.L66
	str	r6, [r4, #20]
	bl	free
	movs	r3, #1
	strd	r3, r6, [r4, #24]
	ldr	r0, [r4, #32]
	bl	furi_stream_buffer_free
	ldr	r0, [r4, #52]
	mov	r1, #-1
	bl	furi_mutex_acquire
	ldr	r3, [r4, #68]
	cbz	r3, .L67
	ldr	r0, [r4, #76]
	blx	r3
.L67:
	ldr	r0, [r4, #52]
	bl	furi_mutex_release
	ldr	r0, [r4, #52]
	bl	furi_mutex_free
	ldr	r0, [r4, #4]
	bl	furi_thread_join
	ldr	r0, [r4, #4]
	bl	furi_thread_free
	mov	r0, r4
	pop	{r3, r4, r5, r6, r7, lr}
	b	free
.L66:
	ldr	r3, [r0, r5, lsl #2]
	str	r6, [r0, r5, lsl #2]
.L64:
	cbnz	r3, .L65
	adds	r5, r5, #1
	b	.L63
.L65:
	ldr	r7, [r3]
	mov	r0, r3
	bl	free
	mov	r3, r7
	b	.L64
.L76:
	.align	2
.L75:
	.word	rpc_systems
	.size	rpc_session_thread_pending_callback, .-rpc_session_thread_pending_callback
	.section	.text.rpc_session_get_owner,"ax",%progbits
	.align	1
	.global	rpc_session_get_owner
	.syntax unified
	.thumb
	.thumb_func
	.type	rpc_session_get_owner, %function
rpc_session_get_owner:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, lr}
	cbnz	r0, .L78
	mov	ip, #2
	.syntax unified
	sukima429:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L78:
	ldrb	r0, [r0, #72]	@ zero_extendqisi2
	pop	{r3, pc}
	.size	rpc_session_get_owner, .-rpc_session_get_owner
	.section	.text.rpc_session_set_context,"ax",%progbits
	.align	1
	.global	rpc_session_set_context
	.syntax unified
	.thumb
	.thumb_func
	.type	rpc_session_set_context, %function
rpc_session_set_context:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, lr}
	mov	r5, r1
	mov	r4, r0
	cbnz	r0, .L80
	mov	ip, #2
	.syntax unified
	sukima453:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L80:
	ldr	r0, [r0, #52]
	mov	r1, #-1
	bl	furi_mutex_acquire
	ldr	r0, [r4, #52]
	str	r5, [r4, #76]
	pop	{r3, r4, r5, lr}
	b	furi_mutex_release
	.size	rpc_session_set_context, .-rpc_session_set_context
	.section	.text.rpc_session_set_close_callback,"ax",%progbits
	.align	1
	.global	rpc_session_set_close_callback
	.syntax unified
	.thumb
	.thumb_func
	.type	rpc_session_set_close_callback, %function
rpc_session_set_close_callback:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, lr}
	mov	r5, r1
	mov	r4, r0
	cbnz	r0, .L82
	bl	rpc_session_set_close_callback.part.0
.L82:
	ldr	r0, [r0, #52]
	mov	r1, #-1
	bl	furi_mutex_acquire
	ldr	r0, [r4, #52]
	str	r5, [r4, #64]
	pop	{r3, r4, r5, lr}
	b	furi_mutex_release
	.size	rpc_session_set_close_callback, .-rpc_session_set_close_callback
	.section	.text.rpc_session_set_send_bytes_callback,"ax",%progbits
	.align	1
	.global	rpc_session_set_send_bytes_callback
	.syntax unified
	.thumb
	.thumb_func
	.type	rpc_session_set_send_bytes_callback, %function
rpc_session_set_send_bytes_callback:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, lr}
	mov	r5, r1
	mov	r4, r0
	cbnz	r0, .L84
	bl	rpc_session_set_send_bytes_callback.part.0
.L84:
	ldr	r0, [r0, #52]
	mov	r1, #-1
	bl	furi_mutex_acquire
	ldr	r0, [r4, #52]
	str	r5, [r4, #56]
	pop	{r3, r4, r5, lr}
	b	furi_mutex_release
	.size	rpc_session_set_send_bytes_callback, .-rpc_session_set_send_bytes_callback
	.section	.text.rpc_session_set_buffer_is_empty_callback,"ax",%progbits
	.align	1
	.global	rpc_session_set_buffer_is_empty_callback
	.syntax unified
	.thumb
	.thumb_func
	.type	rpc_session_set_buffer_is_empty_callback, %function
rpc_session_set_buffer_is_empty_callback:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, lr}
	mov	r5, r1
	mov	r4, r0
	cbnz	r0, .L86
	bl	rpc_session_set_buffer_is_empty_callback.part.0
.L86:
	ldr	r0, [r0, #52]
	mov	r1, #-1
	bl	furi_mutex_acquire
	ldr	r0, [r4, #52]
	str	r5, [r4, #60]
	pop	{r3, r4, r5, lr}
	b	furi_mutex_release
	.size	rpc_session_set_buffer_is_empty_callback, .-rpc_session_set_buffer_is_empty_callback
	.section	.text.rpc_session_set_terminated_callback,"ax",%progbits
	.align	1
	.global	rpc_session_set_terminated_callback
	.syntax unified
	.thumb
	.thumb_func
	.type	rpc_session_set_terminated_callback, %function
rpc_session_set_terminated_callback:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, lr}
	mov	r5, r1
	mov	r4, r0
	cbnz	r0, .L88
	mov	ip, #2
	.syntax unified
	sukima551:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L88:
	ldr	r0, [r0, #52]
	mov	r1, #-1
	bl	furi_mutex_acquire
	ldr	r0, [r4, #52]
	str	r5, [r4, #68]
	pop	{r3, r4, r5, lr}
	b	furi_mutex_release
	.size	rpc_session_set_terminated_callback, .-rpc_session_set_terminated_callback
	.section	.text.rpc_session_feed,"ax",%progbits
	.align	1
	.global	rpc_session_feed
	.syntax unified
	.thumb
	.thumb_func
	.type	rpc_session_feed, %function
rpc_session_feed:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, lr}
	mov	r4, r2
	mov	r5, r0
	cbnz	r0, .L90
.L96:
	mov	ip, #2
	.syntax unified
	sukima578:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L90:
	cmp	r1, #0
	beq	.L96
	cbz	r2, .L92
	ldr	r0, [r0, #32]
	bl	furi_stream_buffer_send
	mov	r4, r0
	ldr	r0, [r5, #4]
	bl	furi_thread_get_id
	movs	r1, #1
	bl	furi_thread_flags_set
.L92:
	mov	r0, r4
	pop	{r4, r5, r6, pc}
	.size	rpc_session_feed, .-rpc_session_feed
	.section	.text.rpc_session_get_available_size,"ax",%progbits
	.align	1
	.global	rpc_session_get_available_size
	.syntax unified
	.thumb
	.thumb_func
	.type	rpc_session_get_available_size, %function
rpc_session_get_available_size:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, lr}
	cbnz	r0, .L98
	mov	ip, #2
	.syntax unified
	sukima613:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L98:
	pop	{r3, lr}
	ldr	r0, [r0, #32]
	b	furi_stream_buffer_spaces_available
	.size	rpc_session_get_available_size, .-rpc_session_get_available_size
	.section	.text.rpc_session_close,"ax",%progbits
	.align	1
	.global	rpc_session_close
	.syntax unified
	.thumb
	.thumb_func
	.type	rpc_session_close, %function
rpc_session_close:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	mov	r4, r0
	cbnz	r0, .L100
.L102:
	mov	ip, #2
	.syntax unified
	sukima635:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L100:
	ldr	r3, [r0]
	cmp	r3, #0
	beq	.L102
	ldr	r2, [r3, #4]
	subs	r2, r2, #1
	str	r2, [r3, #4]
	movs	r1, #0
	bl	rpc_session_set_send_bytes_callback
	mov	r0, r4
	movs	r1, #0
	bl	rpc_session_set_close_callback
	movs	r1, #0
	mov	r0, r4
	bl	rpc_session_set_buffer_is_empty_callback
	ldr	r0, [r4, #4]
	bl	furi_thread_get_id
	pop	{r4, lr}
	movs	r1, #2
	b	furi_thread_flags_set
	.size	rpc_session_close, .-rpc_session_close
	.section	.text.rpc_session_is_closed,"ax",%progbits
	.align	1
	.global	rpc_session_is_closed
	.syntax unified
	.thumb
	.thumb_func
	.type	rpc_session_is_closed, %function
rpc_session_is_closed:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, lr}
	mov	r5, r0
	mov	r1, #-1
	ldr	r0, [r0, #52]
	bl	furi_mutex_acquire
	ldr	r4, [r5, #56]
	ldr	r0, [r5, #52]
	clz	r4, r4
	lsrs	r4, r4, #5
	bl	furi_mutex_release
	mov	r0, r4
	pop	{r3, r4, r5, pc}
	.size	rpc_session_is_closed, .-rpc_session_is_closed
	.section	.rodata.rpc_on_system_start.str1.1,"aMS",%progbits,1
.LC0:
	.ascii	"cli\000"
.LC1:
	.ascii	"start_rpc_session\000"
.LC2:
	.ascii	"rpc\000"
	.section	.text.rpc_on_system_start,"ax",%progbits
	.align	1
	.global	rpc_on_system_start
	.syntax unified
	.thumb
	.thumb_func
	.type	rpc_on_system_start, %function
rpc_on_system_start:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r2, r4, r5, lr}
	movs	r0, #8
	bl	malloc
	mov	r4, r0
	movs	r0, #0
	bl	furi_mutex_alloc
	ldr	r5, .L105
	str	r0, [r4]
	mov	r0, r5
	bl	furi_record_open
	ldr	r3, .L105+4
	ldr	r1, .L105+8
	str	r4, [sp]
	movs	r2, #1
	bl	cli_registry_add_command
	mov	r0, r5
	bl	furi_record_close
	ldr	r0, .L105+12
	mov	r1, r4
	add	sp, sp, #12
	@ sp needed
	pop	{r4, r5, lr}
	b	furi_record_create
.L106:
	.align	2
.L105:
	.word	.LC0
	.word	rpc_cli_command_start_session
	.word	.LC1
	.word	.LC2
	.size	rpc_on_system_start, .-rpc_on_system_start
	.section	.text.rpc_add_handler,"ax",%progbits
	.align	1
	.global	rpc_add_handler
	.syntax unified
	.thumb
	.thumb_func
	.type	rpc_add_handler, %function
rpc_add_handler:
	@ args = 0, pretend = 0, frame = 40
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, r8, r9, r10, fp, lr}
	sub	sp, sp, #44
	mov	r6, r0
	mov	r4, r2
	adds	r0, r0, #8
	bl	RpcHandlerDict_get
	mov	r8, r1
	strh	r1, [sp, #14]	@ movhi
	ldm	r4, {r0, r1, r2}
	add	r5, sp, #16
	stm	r5, {r0, r1, r2}
	add	r0, sp, #14
	bl	m_core_hash.constprop.0
	ldr	r7, [r6, #20]
	ldr	r10, [r6, #28]
	add	r9, r7, #-1
	and	r9, r9, r0
	ldr	fp, [r10, r9, lsl #2]
	mov	r4, fp
.L108:
	cbnz	r4, .L111
	movs	r0, #20
	bl	malloc
	mov	r3, r0
	cbnz	r0, .L112
.L114:
	bl	abort
.L111:
	ldrh	r3, [r4, #4]
	cmp	r3, r8
	bne	.L109
	ldmia	r5!, {r0, r1}
	str	r0, [r4, #8]	@ unaligned
	ldr	r0, [r5]
	str	r1, [r4, #12]	@ unaligned
	str	r0, [r4, #16]	@ unaligned
.L107:
	add	sp, sp, #44
	@ sp needed
	pop	{r4, r5, r6, r7, r8, r9, r10, fp, pc}
.L109:
	ldr	r4, [r4]
	b	.L108
.L112:
	str	fp, [r0]
	str	r0, [r10, r9, lsl #2]
	ldm	r5, {r0, r1, r2}
	strh	r8, [r3, #4]	@ movhi
	adds	r3, r3, #8
	stm	r3, {r0, r1, r2}
	add	ip, sp, #28
	ldr	r3, [r6, #8]
	stm	ip, {r0, r1, r2}
	ldr	r2, [r6, #16]
	adds	r3, r3, #1
	cmp	r3, r2
	str	r3, [r6, #8]
	bls	.L107
	cmp	r7, r7, lsl #1
	lsl	r5, r7, #1
	bcs	.L114
	mov	r1, r5
	add	r0, r6, #20
	bl	RpcHandlerDict_array_list_pair_resize
	lsl	r8, r7, #2
	mov	r9, r8
	add	fp, r5, #-1
.L115:
	cmp	r7, r4
	bne	.L122
	cmp	r5, #16
	ite	hi
	lsrhi	r5, r5, #2
	movls	r5, #0
	movs	r3, #3
	str	r5, [r6, #12]
	udiv	r3, r8, r3
	str	r3, [r6, #16]
	b	.L107
.L122:
	ldr	r1, [r6, #28]
	ldr	r2, [r1, r4, lsl #2]
	add	r3, r1, r4, lsl #2
	str	r3, [sp, #4]
	cbnz	r2, .L116
.L121:
	adds	r4, r4, #1
	add	r9, r9, #4
	b	.L115
.L116:
	add	r1, r1, r9
	mov	r10, #0
.L120:
	adds	r0, r2, #4
	bl	m_core_hash.constprop.0
	and	r0, fp, r0
	cmp	r7, r0
	mov	r3, r2
	ldr	r2, [r2]
	bhi	.L124
	cmp	r10, #0
	bne	.L118
	ldr	r0, [sp, #4]
	str	r2, [r0]
.L119:
	ldr	r0, [r1]
	str	r0, [r3]
	str	r3, [r1]
.L117:
	cmp	r2, #0
	bne	.L120
	b	.L121
.L118:
	str	r2, [r10]
	b	.L119
.L124:
	mov	r10, r3
	b	.L117
	.size	rpc_add_handler, .-rpc_add_handler
	.section	.rodata.rpc_session_open.str1.1,"aMS",%progbits,1
.LC3:
	.ascii	"RpcSessionWorker\000"
	.section	.text.rpc_session_open,"ax",%progbits
	.align	1
	.global	rpc_session_open
	.syntax unified
	.thumb
	.thumb_func
	.type	rpc_session_open, %function
rpc_session_open:
	@ args = 0, pretend = 0, frame = 16
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r2, r3, r4, r5, r6, r7, r8, lr}
	mov	r6, r0
	movs	r0, #4
	mov	r7, r1
	bl	furi_hal_rtc_is_flag_set
	cbz	r0, .L128
	cmp	r7, #2
	bne	.L129
	ldr	r3, .L139
	ldrb	r4, [r3, #44]	@ zero_extendqisi2
.L138:
	cmp	r4, #0
	beq	.L127
.L128:
	cbnz	r6, .L131
	mov	ip, #2
	.syntax unified
	sukima924:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L129:
	cmp	r7, #1
	bne	.L128
	ldr	r3, .L139
	ldrb	r4, [r3, #45]	@ zero_extendqisi2
	b	.L138
.L131:
	movs	r0, #80
	bl	malloc
	mov	r4, r0
	movs	r0, #0
	bl	furi_mutex_alloc
	movs	r1, #1
	str	r0, [r4, #52]
	mov	r0, #1024
	bl	furi_stream_buffer_alloc
	movs	r5, #0
	movs	r1, #16
	str	r0, [r4, #32]
	strd	r5, r5, [r4, #20]
	add	r0, r4, #20
	str	r6, [r4]
	strb	r5, [r4, #40]
	strb	r5, [r4, #48]
	strb	r7, [r4, #72]
	str	r5, [r4, #8]
	str	r5, [r4, #28]
	bl	RpcHandlerDict_array_list_pair_resize
	movs	r3, #10
	str	r3, [r4, #16]
	str	r5, [r4, #12]
	mov	r0, #544
	bl	malloc
	ldr	r3, .L139+4
	str	r0, [r4, #36]
	strd	r3, r4, [r0, #8]
	movs	r0, #28
	bl	malloc
	ldr	r8, .L139+24
	str	r0, [r4, #44]
.L132:
	add	r3, r5, r5, lsl #1
	mov	r0, r4
	ldr	r3, [r8, r3]
	ldr	r7, [r4, #44]
	blx	r3
	str	r0, [r7, r5]
	adds	r5, r5, #4
	cmp	r5, #28
	bne	.L132
	movs	r3, #0
	str	r3, [sp, #4]
	ldr	r3, .L139+8
	add	r2, sp, #4
	movs	r1, #19
	mov	r0, r4
	strd	r3, r4, [sp, #8]
	bl	rpc_add_handler
	mov	r3, r4
	ldr	r2, .L139+12
	ldr	r0, .L139+16
	mov	r1, #3072
	bl	furi_thread_alloc_ex
	mov	r1, r4
	str	r0, [r4, #4]
	bl	furi_thread_set_state_context
	ldr	r1, .L139+20
	ldr	r0, [r4, #4]
	bl	furi_thread_set_state_callback
	ldr	r0, [r4, #4]
	bl	furi_thread_start
	ldr	r3, [r6, #4]
	adds	r3, r3, #1
	str	r3, [r6, #4]
.L127:
	mov	r0, r4
	add	sp, sp, #16
	@ sp needed
	pop	{r4, r5, r6, r7, r8, pc}
.L140:
	.align	2
.L139:
	.word	momentum_settings
	.word	rpc_pb_content_callback
	.word	rpc_close_session_process
	.word	rpc_session_worker
	.word	.LC3
	.word	rpc_session_thread_state_callback
	.word	rpc_systems
	.size	rpc_session_open, .-rpc_session_open
	.section	.text.rpc_send,"ax",%progbits
	.align	1
	.global	rpc_send
	.syntax unified
	.thumb
	.thumb_func
	.type	rpc_send, %function
rpc_send:
	@ args = 0, pretend = 0, frame = 48
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, r8, lr}
	sub	sp, sp, #48
	mov	r8, r1
	movs	r2, #20
	movs	r1, #0
	mov	r6, r0
	add	r0, sp, #28
	bl	memset
	ldr	r1, .L151
	movs	r3, #2
	mov	r2, r8
	add	r0, sp, #28
	bl	pb_encode_ex
	cbz	r0, .L142
	ldr	r4, [sp, #40]
	cbnz	r4, .L143
.L142:
	mov	ip, #2
	.syntax unified
	sukima1066:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L143:
	mov	r0, r4
	bl	malloc
	mov	r2, r4
	mov	r1, r0
	mov	r7, r0
	mov	r4, sp
	mov	r0, sp
	bl	pb_ostream_from_buffer
	ldmia	r4!, {r0, r1, r2, r3}
	add	r5, sp, #28
	stmia	r5!, {r0, r1, r2, r3}
	ldr	r3, [r4]
	ldr	r1, .L151
	str	r3, [r5]
	mov	r2, r8
	movs	r3, #2
	add	r0, sp, #28
	bl	pb_encode_ex
	ldr	r0, [r6, #52]
	mov	r1, #-1
	bl	furi_mutex_acquire
	ldr	r3, [r6, #56]
	cbz	r3, .L144
	ldr	r2, [sp, #40]
	ldr	r0, [r6, #76]
	mov	r1, r7
	blx	r3
.L144:
	ldr	r0, [r6, #52]
	bl	furi_mutex_release
	mov	r0, r7
	add	sp, sp, #48
	@ sp needed
	pop	{r4, r5, r6, r7, r8, lr}
	b	free
.L152:
	.align	2
.L151:
	.word	PB_Main_msg
	.size	rpc_send, .-rpc_send
	.section	.text.rpc_send_and_release,"ax",%progbits
	.align	1
	.global	rpc_send_and_release
	.syntax unified
	.thumb
	.thumb_func
	.type	rpc_send_and_release, %function
rpc_send_and_release:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	mov	r4, r1
	bl	rpc_send
	mov	r1, r4
	ldr	r0, .L154
	pop	{r4, lr}
	b	pb_release
.L155:
	.align	2
.L154:
	.word	PB_Main_msg
	.size	rpc_send_and_release, .-rpc_send_and_release
	.section	.text.rpc_send_and_release_empty,"ax",%progbits
	.align	1
	.global	rpc_send_and_release_empty
	.syntax unified
	.thumb
	.thumb_func
	.type	rpc_send_and_release_empty, %function
rpc_send_and_release_empty:
	@ args = 0, pretend = 0, frame = 544
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, lr}
	sub	sp, sp, #544
	mov	r4, r0
	mov	r6, r1
	mov	r5, r2
	movs	r1, #0
	mov	r2, #544
	mov	r0, sp
	bl	memset
	movs	r3, #4
	mov	r1, sp
	mov	r0, r4
	strh	r3, [sp, #16]	@ movhi
	str	r6, [sp]
	strb	r5, [sp, #4]
	bl	rpc_send_and_release
	ldr	r0, .L157
	mov	r1, sp
	bl	pb_release
	add	sp, sp, #544
	@ sp needed
	pop	{r4, r5, r6, pc}
.L158:
	.align	2
.L157:
	.word	PB_Main_msg
	.size	rpc_send_and_release_empty, .-rpc_send_and_release_empty
	.section	.rodata.rpc_session_worker.str1.1,"aMS",%progbits,1
.LC4:
	.ascii	"(none)\000"
.LC5:
	.ascii	"Session started\000"
.LC6:
	.ascii	"RpcSrv\000"
.LC7:
	.ascii	"Message(%d) decoded, but not implemented\000"
.LC8:
	.ascii	"Decode failed, error: '%.128s'\000"
.LC9:
	.ascii	"BLE session closed due to a decode error\000"
.LC10:
	.ascii	"RPC\000"
.LC11:
	.ascii	"bt\000"
.LC12:
	.ascii	"Finished disconnecting the BLE session\000"
.LC13:
	.ascii	"Session terminated\000"
	.section	.text.rpc_session_worker,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	rpc_session_worker, %function
rpc_session_worker:
	@ args = 0, pretend = 0, frame = 16
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, lr}
	ldr	r7, [r0]
	ldr	r2, .L188
	ldr	r1, .L188+4
	ldr	r8, .L188+40
	ldr	r6, .L188+8
	ldr	r9, .L188+44
	mov	r4, r0
	movs	r0, #5
	bl	furi_log_print_format
.L171:
	movs	r3, #0
	mov	r10, #-1
	strd	r10, r3, [sp, #8]
	ldr	r2, [r4, #36]
	movs	r3, #2
	mov	r1, r6
	mov	r0, sp
	strd	r8, r4, [sp]
	bl	pb_decode_ex
	cmp	r0, #0
	beq	.L160
	ldr	r3, [r4, #36]
	add	r0, r4, #8
	ldrh	r1, [r3, #16]
	bl	RpcHandlerDict_get
	mov	r5, r0
	cbz	r0, .L161
	ldr	r3, [r0, #4]
	cmp	r3, #0
	beq	.L162
	ldr	r0, [r7]
	mov	r1, r10
	bl	furi_mutex_acquire
	cbz	r0, .L163
.L187:
	mov	ip, #2
	.syntax unified
	sukima1232:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L163:
	ldr	r0, [r4, #36]
	ldrd	r3, r1, [r5, #4]
	blx	r3
	ldr	r0, [r7]
	bl	furi_mutex_release
	cmp	r0, #0
	bne	.L187
.L165:
	ldr	r1, [r4, #36]
	mov	r0, r6
	bl	pb_release
	ldrb	r3, [r4, #40]	@ zero_extendqisi2
	cmp	r3, #0
	beq	.L171
	ldr	r2, .L188+12
	ldr	r1, .L188+4
	movs	r0, #5
	bl	furi_log_print_format
	movs	r0, #0
	add	sp, sp, #16
	@ sp needed
	pop	{r4, r5, r6, r7, r8, r9, r10, pc}
.L161:
	cbz	r1, .L160
	ldrb	r3, [r4, #40]	@ zero_extendqisi2
	cmp	r3, #0
	bne	.L165
	mov	r3, r1
	ldr	r2, .L188+16
	ldr	r1, .L188+4
	movs	r0, #2
	bl	furi_log_print_format
	ldr	r3, [r4, #36]
	movs	r2, #3
	ldr	r1, [r3]
	mov	r0, r4
	bl	rpc_send_and_release_empty
	b	.L165
.L162:
	cmp	r1, #0
	bne	.L165
.L160:
	ldr	r0, [r4, #32]
	bl	furi_stream_buffer_reset
	ldrb	r5, [r4, #40]	@ zero_extendqisi2
	cmp	r5, #0
	bne	.L165
	ldr	r3, [sp, #12]
	ldr	r2, .L188+20
	ldr	r1, .L188+4
	cmp	r3, #0
	it	eq
	moveq	r3, r9
	movs	r0, #2
	bl	furi_log_print_format
	movs	r3, #1
	strb	r3, [r4, #48]
	movs	r2, #2
	mov	r1, r5
	mov	r0, r4
	bl	rpc_send_and_release_empty
	ldr	r0, [r4, #52]
	mov	r1, #-1
	bl	furi_mutex_acquire
	ldr	r3, [r4, #64]
	cbz	r3, .L169
	ldr	r0, [r4, #76]
	blx	r3
.L169:
	ldr	r0, [r4, #52]
	bl	furi_mutex_release
	ldrb	r3, [r4, #72]	@ zero_extendqisi2
	cmp	r3, #1
	bne	.L165
	ldr	r2, .L188+24
	ldr	r1, .L188+28
	movs	r0, #2
	bl	furi_log_print_format
	ldr	r0, .L188+32
	bl	furi_record_open
	bl	bt_profile_restore_default
	ldr	r0, .L188+32
	bl	furi_record_close
	ldr	r2, .L188+36
	ldr	r1, .L188+28
	movs	r0, #2
	bl	furi_log_print_format
	b	.L165
.L189:
	.align	2
.L188:
	.word	.LC5
	.word	.LC6
	.word	PB_Main_msg
	.word	.LC13
	.word	.LC7
	.word	.LC8
	.word	.LC9
	.word	.LC10
	.word	.LC11
	.word	.LC12
	.word	rpc_pb_stream_read
	.word	.LC4
	.size	rpc_session_worker, .-rpc_session_worker
	.section	.rodata.rpc_close_session_process.str1.1,"aMS",%progbits,1
.LC14:
	.ascii	"Session stop isn't processed by transport layer\000"
	.section	.text.rpc_close_session_process,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	rpc_close_session_process, %function
rpc_close_session_process:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	mov	r4, r1
	movs	r2, #0
	ldr	r1, [r0]
	mov	r0, r4
	bl	rpc_send_and_release_empty
	ldr	r0, [r4, #52]
	mov	r1, #-1
	bl	furi_mutex_acquire
	ldr	r3, [r4, #64]
	cbz	r3, .L191
	ldr	r0, [r4, #76]
	blx	r3
.L192:
	ldr	r0, [r4, #52]
	pop	{r4, lr}
	b	furi_mutex_release
.L191:
	ldr	r2, .L193
	ldr	r1, .L193+4
	movs	r0, #3
	bl	furi_log_print_format
	b	.L192
.L194:
	.align	2
.L193:
	.word	.LC14
	.word	.LC6
	.size	rpc_close_session_process, .-rpc_close_session_process
	.section	.text.rpc_get_sessions_count,"ax",%progbits
	.align	1
	.global	rpc_get_sessions_count
	.syntax unified
	.thumb
	.thumb_func
	.type	rpc_get_sessions_count, %function
rpc_get_sessions_count:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	ldr	r0, [r0, #4]
	bx	lr
	.size	rpc_get_sessions_count, .-rpc_get_sessions_count
	.section	.rodata.rpc_systems,"a"
	.align	2
	.type	rpc_systems, %object
	.size	rpc_systems, 84
rpc_systems:
	.word	rpc_system_system_alloc
	.word	0
	.space	4
	.word	rpc_system_storage_alloc
	.word	rpc_system_storage_free
	.space	4
	.word	rpc_system_app_alloc
	.word	rpc_system_app_free
	.space	4
	.word	rpc_system_gui_alloc
	.word	rpc_system_gui_free
	.space	4
	.word	rpc_system_gpio_alloc
	.word	0
	.space	4
	.word	rpc_system_property_alloc
	.word	0
	.space	4
	.word	rpc_desktop_alloc
	.word	rpc_desktop_free
	.space	4
