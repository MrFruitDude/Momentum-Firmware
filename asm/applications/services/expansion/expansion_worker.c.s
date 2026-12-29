@ Main firmware build of applications/services/expansion/expansion_worker.c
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
	.file	"expansion_worker.c"
	.text
	.section	.text.expansion_worker_receive_callback,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	expansion_worker_receive_callback, %function
expansion_worker_receive_callback:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, r6, r7, lr}
	mov	r7, r0
	mov	r6, r1
	mov	r5, r2
	movs	r4, #0
.L6:
	subs	r2, r6, r4
	adds	r1, r7, r4
	ldr	r0, [r5, #4]
	movs	r3, #0
	bl	furi_stream_buffer_receive
	add	r4, r4, r0
	cmp	r6, r4
	beq	.L1
	movs	r0, #250
	bl	furi_ms_to_ticks
	movs	r1, #0
	mov	r2, r0
	movs	r0, #7
	bl	furi_thread_flags_wait
	subs	r3, r0, #0
	bge	.L3
	adds	r3, r3, #2
	bne	.L4
	movs	r3, #3
.L7:
	strb	r3, [r5, #25]
.L1:
	mov	r0, r4
	pop	{r3, r4, r5, r6, r7, pc}
.L3:
	lsls	r2, r3, #31
	bpl	.L5
	movs	r3, #1
	b	.L7
.L5:
	lsls	r3, r3, #29
	bpl	.L6
.L4:
	movs	r3, #2
	b	.L7
	.size	expansion_worker_receive_callback, .-expansion_worker_receive_callback
	.section	.rodata.expansion_worker_rpc_session_close.str1.1,"aMS",%progbits,1
.LC0:
	.ascii	"rpc\000"
	.section	.text.expansion_worker_rpc_session_close,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	expansion_worker_rpc_session_close, %function
expansion_worker_rpc_session_close:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	mov	r4, r0
	ldr	r0, [r0, #20]
	cbz	r0, .L9
	bl	rpc_session_close
	ldr	r0, [r4, #8]
	bl	furi_semaphore_free
.L9:
	pop	{r4, lr}
	ldr	r0, .L13
	b	furi_record_close
.L14:
	.align	2
.L13:
	.word	.LC0
	.size	expansion_worker_rpc_session_close, .-expansion_worker_rpc_session_close
	.section	.text.expansion_worker_serial_rx_callback,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	expansion_worker_serial_rx_callback, %function
expansion_worker_serial_rx_callback:
	@ args = 0, pretend = 0, frame = 8
	@ frame_needed = 0, uses_anonymous_args = 0
	tst	r1, #28
	push	{r0, r1, r2, r4, r5, lr}
	mov	r5, r0
	mov	r4, r2
	beq	.L16
	ldr	r0, [r2]
	bl	furi_thread_get_id
	movs	r1, #4
.L22:
	add	sp, sp, #12
	@ sp needed
	pop	{r4, r5, lr}
	b	furi_thread_flags_set
.L16:
	lsls	r3, r1, #31
	bpl	.L21
.L17:
	mov	r0, r5
	bl	furi_hal_serial_async_rx_available
	cbnz	r0, .L19
	ldr	r0, [r4]
	bl	furi_thread_get_id
	movs	r1, #2
	b	.L22
.L19:
	mov	r0, r5
	bl	furi_hal_serial_async_rx
	movs	r3, #0
	strb	r0, [sp, #7]
	movs	r2, #1
	ldr	r0, [r4, #4]
	add	r1, sp, #7
	bl	furi_stream_buffer_send
	b	.L17
.L21:
	add	sp, sp, #12
	@ sp needed
	pop	{r4, r5, pc}
	.size	expansion_worker_serial_rx_callback, .-expansion_worker_serial_rx_callback
	.section	.text.expansion_worker_send_frame,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	expansion_worker_send_frame, %function
expansion_worker_send_frame:
	@ args = 0, pretend = 0, frame = 8
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r4, r5, r6, lr}
	ldrb	r3, [r1]	@ zero_extendqisi2
	subs	r3, r3, #1
	mov	r4, r0
	cmp	r3, #4
	bhi	.L31
	tbb	[pc, r3]
.L26:
	.byte	(.L29-.L26)/2
	.byte	(.L32-.L26)/2
	.byte	(.L28-.L26)/2
	.byte	(.L32-.L26)/2
	.byte	(.L25-.L26)/2
	.p2align 1
.L28:
	movs	r2, #5
.L27:
	mov	r0, r1
	adds	r5, r1, r2
	movs	r3, #0
.L30:
	ldrb	r6, [r0], #1	@ zero_extendqisi2
	cmp	r5, r0
	eor	r3, r3, r6
	bne	.L30
	ldr	r0, [r4, #16]
	strb	r3, [sp, #7]
	bl	furi_hal_serial_tx
	ldr	r0, [r4, #16]
	bl	furi_hal_serial_tx_wait_complete
	ldr	r0, [r4, #16]
	movs	r2, #1
	add	r1, sp, #7
	bl	furi_hal_serial_tx
	ldr	r0, [r4, #16]
	bl	furi_hal_serial_tx_wait_complete
	movs	r0, #0
.L24:
	eor	r0, r0, #1
	add	sp, sp, #8
	@ sp needed
	pop	{r4, r5, r6, pc}
.L25:
	ldrb	r2, [r1, #1]	@ zero_extendqisi2
	adds	r2, r2, #2
	b	.L27
.L29:
	movs	r2, #1
	b	.L27
.L32:
	movs	r2, #2
	b	.L27
.L31:
	movs	r0, #1
	b	.L24
	.size	expansion_worker_send_frame, .-expansion_worker_send_frame
	.section	.text.expansion_worker_send_heartbeat,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	expansion_worker_send_heartbeat, %function
expansion_worker_send_heartbeat:
	@ args = 0, pretend = 0, frame = 72
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	sub	sp, sp, #72
	mov	r4, r0
	movs	r2, #65
	movs	r1, #0
	add	r0, sp, #5
	bl	memset
	movs	r3, #1
	add	r1, sp, #4
	mov	r0, r4
	strb	r3, [sp, #4]
	bl	expansion_worker_send_frame
	add	sp, sp, #72
	@ sp needed
	pop	{r4, pc}
	.size	expansion_worker_send_heartbeat, .-expansion_worker_send_heartbeat
	.section	.rodata.expansion_worker.str1.1,"aMS",%progbits,1
@ Furi log format
.LC1:
	.ascii	"Worker started\000"
.LC2:
	.ascii	"ExpansionSrv\000"
@ Furi log format
.LC3:
	.ascii	"Worker stopped\000"
	.section	.text.expansion_worker,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	expansion_worker, %function
expansion_worker:
	@ args = 0, pretend = 0, frame = 72
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, lr}
	mov	r4, r0
	sub	sp, sp, #76
	bl	furi_hal_power_insomnia_enter
	ldrb	r0, [r4, #12]	@ zero_extendqisi2
	bl	furi_hal_serial_control_acquire
	str	r0, [r4, #16]
	cbnz	r0, .L36
	mov	ip, #2
	.syntax unified
	sukima280:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L36:
	ldr	r2, .L74
	ldr	r1, .L74+4
	movs	r0, #5
	bl	furi_log_print_format
	movs	r3, #0
	ldr	r0, [r4, #16]
	strh	r3, [r4, #24]	@ movhi
	mov	r1, #9600
	bl	furi_hal_serial_init
	ldr	r0, [r4, #16]
	ldr	r1, .L74+8
	movs	r3, #1
	mov	r2, r4
	bl	furi_hal_serial_async_rx_start
	mov	r0, r4
	bl	expansion_worker_send_heartbeat
.L73:
	cmp	r0, #0
	beq	.L37
	movs	r5, #0
.L55:
	movs	r1, #1
	b	.L38
.L42:
	cmp	r1, #0
	beq	.L55
.L44:
	mov	r2, r4
	movs	r1, #1
	add	r0, sp, #3
	bl	expansion_worker_receive_callback
	cmp	r0, #1
	bne	.L37
	movs	r3, #0
	add	r1, sp, #4
	mov	r2, r3
.L48:
	ldrb	r0, [r1], #1	@ zero_extendqisi2
	adds	r2, r2, #1
	cmp	r5, r2
	eor	r3, r3, r0
	bhi	.L48
	ldrb	r2, [sp, #3]	@ zero_extendqisi2
	cmp	r2, r3
	bne	.L37
	ldrb	r2, [r4, #24]	@ zero_extendqisi2
	ldr	r3, .L74+12
	add	r1, sp, #4
	ldr	r3, [r3, r2, lsl #2]
	mov	r0, r4
	blx	r3
	b	.L73
.L43:
	cmp	r1, #3
	bhi	.L44
	rsb	r1, r1, #4
.L38:
	add	r3, sp, #4
	mov	r2, r4
	adds	r0, r3, r5
	bl	expansion_worker_receive_callback
	cbz	r0, .L37
	adds	r5, r5, r0
	beq	.L55
	ldrb	r3, [sp, #4]	@ zero_extendqisi2
	subs	r3, r3, #1
	subs	r1, r5, #1
	cmp	r3, #4
	bhi	.L37
	adr	r2, .L41
	ldr	pc, [r2, r3, lsl #2]
	.p2align 2
.L41:
	.word	.L44+1
	.word	.L42+1
	.word	.L43+1
	.word	.L42+1
	.word	.L40+1
	.p2align 1
.L40:
	cmp	r1, #0
	beq	.L55
	ldrb	r3, [sp, #5]	@ zero_extendqisi2
	cmp	r3, #64
	bhi	.L37
	adds	r3, r3, #1
	uxtb	r3, r3
	cmp	r1, r3
	bcs	.L44
	subs	r1, r3, r1
	b	.L38
.L37:
	ldr	r0, [r4, #16]
	bl	furi_hal_serial_async_rx_stop
	ldrb	r3, [r4, #24]	@ zero_extendqisi2
	cmp	r3, #2
	bne	.L51
	mov	r0, r4
	bl	expansion_worker_rpc_session_close
.L51:
	ldr	r2, .L74+16
	ldr	r1, .L74+4
	movs	r0, #5
	bl	furi_log_print_format
	ldr	r0, [r4, #16]
	bl	furi_hal_serial_control_release
	bl	furi_hal_power_insomnia_exit
	ldrb	r3, [r4, #25]	@ zero_extendqisi2
	cmp	r3, #1
	beq	.L52
	ldr	r3, [r4, #28]
	cbz	r3, .L52
	ldr	r0, [r4, #32]
	movs	r1, #0
	blx	r3
.L52:
	movs	r0, #0
	add	sp, sp, #76
	@ sp needed
	pop	{r4, r5, pc}
.L75:
	.align	2
.L74:
	.word	.LC1
	.word	.LC2
	.word	expansion_worker_serial_rx_callback
	.word	expansion_handlers
	.word	.LC3
	.size	expansion_worker, .-expansion_worker
	.section	.text.expansion_worker_send_status_response,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	expansion_worker_send_status_response, %function
expansion_worker_send_status_response:
	@ args = 0, pretend = 0, frame = 72
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, lr}
	sub	sp, sp, #76
	mov	r4, r0
	mov	r5, r1
	movs	r2, #64
	movs	r1, #0
	add	r0, sp, #6
	bl	memset
	movs	r3, #2
	add	r1, sp, #4
	mov	r0, r4
	strb	r3, [sp, #4]
	strb	r5, [sp, #5]
	bl	expansion_worker_send_frame
	add	sp, sp, #76
	@ sp needed
	pop	{r4, r5, pc}
	.size	expansion_worker_send_status_response, .-expansion_worker_send_status_response
	.section	.rodata.expansion_worker_handle_state_connected.str1.1,"aMS",%progbits,1
.LC4:
	.ascii	"power\000"
	.section	.text.expansion_worker_handle_state_connected,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	expansion_worker_handle_state_connected, %function
expansion_worker_handle_state_connected:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	ldrb	r3, [r1]	@ zero_extendqisi2
	cmp	r3, #4
	mov	r4, r0
	bne	.L78
	ldrb	r3, [r1, #1]	@ zero_extendqisi2
	cbnz	r3, .L79
	ldr	r0, .L89
	bl	furi_record_open
	movs	r1, #3
	bl	rpc_session_open
	str	r0, [r4, #20]
	cbz	r0, .L81
	movs	r1, #1
	mov	r0, r1
	bl	furi_semaphore_alloc
	mov	r1, r4
	str	r0, [r4, #8]
	ldr	r0, [r4, #20]
	bl	rpc_session_set_context
	ldr	r1, .L89+4
	ldr	r0, [r4, #20]
	bl	rpc_session_set_send_bytes_callback
	ldr	r3, [r4, #20]
	cbz	r3, .L81
	movs	r3, #2
	strb	r3, [r4, #24]
.L83:
	mov	r0, r4
	movs	r1, #0
	pop	{r4, lr}
	b	expansion_worker_send_status_response
.L79:
	cmp	r3, #2
	bne	.L84
	ldr	r0, .L89+8
	bl	furi_record_open
	movs	r1, #1
.L88:
	bl	power_enable_otg
	ldr	r0, .L89+8
	bl	furi_record_close
	b	.L83
.L84:
	cmp	r3, #3
	bne	.L81
	ldr	r0, .L89+8
	bl	furi_record_open
	movs	r1, #0
	b	.L88
.L78:
	cmp	r3, #1
	bne	.L81
	pop	{r4, lr}
	b	expansion_worker_send_heartbeat
.L81:
	movs	r0, #0
	pop	{r4, pc}
.L90:
	.align	2
.L89:
	.word	.LC0
	.word	expansion_worker_rpc_send_callback
	.word	.LC4
	.size	expansion_worker_handle_state_connected, .-expansion_worker_handle_state_connected
	.section	.rodata.expansion_worker_handle_state_handshake.str1.1,"aMS",%progbits,1
@ Furi log format
.LC5:
	.ascii	"Proposed baud rate: %lu\000"
@ Furi log format
.LC6:
	.ascii	"Bad baud rate\000"
	.section	.text.expansion_worker_handle_state_handshake,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	expansion_worker_handle_state_handshake, %function
expansion_worker_handle_state_handshake:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, lr}
	ldrb	r3, [r1]	@ zero_extendqisi2
	cmp	r3, #3
	mov	r4, r0
	beq	.L92
.L95:
	movs	r0, #0
.L93:
	pop	{r3, r4, r5, pc}
.L92:
	ldr	r5, [r1, #1]	@ unaligned
	ldr	r2, .L103
	ldr	r1, .L103+4
	movs	r0, #5
	mov	r3, r5
	bl	furi_log_print_format
	ldr	r0, [r4, #16]
	mov	r1, r5
	bl	furi_hal_serial_is_baud_rate_supported
	cbz	r0, .L94
	movs	r1, #1
	ldrd	r3, r0, [r4, #28]
	strb	r1, [r4, #24]
	blx	r3
	movs	r1, #0
	mov	r0, r4
	bl	expansion_worker_send_status_response
	cmp	r0, #0
	beq	.L95
	ldr	r0, [r4, #16]
	mov	r1, r5
	bl	furi_hal_serial_set_br
.L96:
	movs	r0, #1
	b	.L93
.L94:
	movs	r1, #2
	mov	r0, r4
	bl	expansion_worker_send_status_response
	cmp	r0, #0
	beq	.L95
	ldr	r2, .L103+8
	ldr	r1, .L103+4
	movs	r0, #2
	bl	furi_log_print_format
	b	.L96
.L104:
	.align	2
.L103:
	.word	.LC5
	.word	.LC2
	.word	.LC6
	.size	expansion_worker_handle_state_handshake, .-expansion_worker_handle_state_handshake
	.section	.text.expansion_worker_handle_state_rpc_active,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	expansion_worker_handle_state_rpc_active, %function
expansion_worker_handle_state_rpc_active:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, lr}
	ldrb	r3, [r1]	@ zero_extendqisi2
	cmp	r3, #5
	mov	r5, r0
	mov	r4, r1
	bne	.L106
	movs	r1, #0
	bl	expansion_worker_send_status_response
	cbnz	r0, .L107
.L110:
	movs	r0, #0
.L108:
	pop	{r3, r4, r5, pc}
.L107:
	movs	r3, #250
	ldrb	r2, [r4, #1]	@ zero_extendqisi2
	ldr	r0, [r5, #20]
	adds	r1, r4, #2
	bl	rpc_session_feed
	ldrb	r3, [r4, #1]	@ zero_extendqisi2
	subs	r3, r3, r0
	rsbs	r0, r3, #0
	adcs	r0, r0, r3
	b	.L108
.L106:
	cmp	r3, #4
	bne	.L109
	ldrb	r3, [r1, #1]	@ zero_extendqisi2
	cmp	r3, #1
	bne	.L110
	strb	r3, [r0, #24]
	bl	expansion_worker_rpc_session_close
	mov	r0, r5
	movs	r1, #0
	pop	{r3, r4, r5, lr}
	b	expansion_worker_send_status_response
.L109:
	cmp	r3, #2
	bne	.L111
	ldrb	r3, [r1, #1]	@ zero_extendqisi2
	cmp	r3, #0
	bne	.L110
	ldr	r0, [r0, #8]
	bl	furi_semaphore_release
	movs	r0, #1
	b	.L108
.L111:
	cmp	r3, #1
	bne	.L110
	pop	{r3, r4, r5, lr}
	b	expansion_worker_send_heartbeat
	.size	expansion_worker_handle_state_rpc_active, .-expansion_worker_handle_state_rpc_active
	.section	.text.expansion_worker_rpc_send_callback,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	expansion_worker_rpc_send_callback, %function
expansion_worker_rpc_send_callback:
	@ args = 0, pretend = 0, frame = 72
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, r8, lr}
	mov	r5, r0
	sub	sp, sp, #72
	mov	r8, r1
	mov	r7, r2
	movs	r4, #0
.L113:
	cmp	r4, r7
	bcc	.L117
.L112:
	add	sp, sp, #72
	@ sp needed
	pop	{r4, r5, r6, r7, r8, pc}
.L117:
	movs	r0, #250
	ldr	r6, [r5, #8]
	bl	furi_ms_to_ticks
	mov	r1, r0
	mov	r0, r6
	bl	furi_semaphore_acquire
	mov	r1, r0
	cbz	r0, .L114
	ldr	r0, [r5]
	bl	furi_thread_get_id
	movs	r1, #4
	add	sp, sp, #72
	@ sp needed
	pop	{r4, r5, r6, r7, r8, lr}
	b	furi_thread_flags_set
.L114:
	subs	r6, r7, r4
	cmp	r6, #64
	it	cs
	movcs	r6, #64
	movs	r2, #64
	add	r0, sp, #6
	bl	memset
	movs	r3, #5
	add	r1, r8, r4
	mov	r2, r6
	add	r0, sp, #6
	strb	r3, [sp, #4]
	strb	r6, [sp, #5]
	bl	memcpy
	add	r1, sp, #4
	mov	r0, r5
	bl	expansion_worker_send_frame
	cmp	r0, #0
	beq	.L112
	add	r4, r4, r6
	b	.L113
	.size	expansion_worker_rpc_send_callback, .-expansion_worker_rpc_send_callback
	.section	.rodata.expansion_worker_alloc.str1.1,"aMS",%progbits,1
.LC7:
	.ascii	"ExpansionSrvWorker\000"
	.section	.text.expansion_worker_alloc,"ax",%progbits
	.align	1
	.global	expansion_worker_alloc
	.syntax unified
	.thumb
	.thumb_func
	.type	expansion_worker_alloc, %function
expansion_worker_alloc:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, lr}
	mov	r5, r0
	movs	r0, #36
	bl	malloc
	ldr	r2, .L120
	mov	r4, r0
	mov	r3, r0
	mov	r1, #768
	ldr	r0, .L120+4
	bl	furi_thread_alloc_ex
	movs	r1, #1
	str	r0, [r4]
	movs	r0, #67
	bl	furi_stream_buffer_alloc
	strb	r5, [r4, #12]
	str	r0, [r4, #4]
	movs	r1, #15
	ldr	r0, [r4]
	bl	furi_thread_set_priority
	mov	r0, r4
	pop	{r3, r4, r5, pc}
.L121:
	.align	2
.L120:
	.word	expansion_worker
	.word	.LC7
	.size	expansion_worker_alloc, .-expansion_worker_alloc
	.section	.text.expansion_worker_free,"ax",%progbits
	.align	1
	.global	expansion_worker_free
	.syntax unified
	.thumb
	.thumb_func
	.type	expansion_worker_free, %function
expansion_worker_free:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	mov	r4, r0
	ldr	r0, [r0, #4]
	bl	furi_stream_buffer_free
	ldr	r0, [r4]
	bl	furi_thread_join
	ldr	r0, [r4]
	bl	furi_thread_free
	mov	r0, r4
	pop	{r4, lr}
	b	free
	.size	expansion_worker_free, .-expansion_worker_free
	.section	.text.expansion_worker_set_callback,"ax",%progbits
	.align	1
	.global	expansion_worker_set_callback
	.syntax unified
	.thumb
	.thumb_func
	.type	expansion_worker_set_callback, %function
expansion_worker_set_callback:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	strd	r1, r2, [r0, #28]
	bx	lr
	.size	expansion_worker_set_callback, .-expansion_worker_set_callback
	.section	.text.expansion_worker_start,"ax",%progbits
	.align	1
	.global	expansion_worker_start
	.syntax unified
	.thumb
	.thumb_func
	.type	expansion_worker_start, %function
expansion_worker_start:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	ldr	r0, [r0]
	b	furi_thread_start
	.size	expansion_worker_start, .-expansion_worker_start
	.section	.text.expansion_worker_stop,"ax",%progbits
	.align	1
	.global	expansion_worker_stop
	.syntax unified
	.thumb
	.thumb_func
	.type	expansion_worker_stop, %function
expansion_worker_stop:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	mov	r4, r0
	ldr	r0, [r0]
	bl	furi_thread_get_id
	movs	r1, #1
	bl	furi_thread_flags_set
	ldr	r0, [r4]
	pop	{r4, lr}
	b	furi_thread_join
	.size	expansion_worker_stop, .-expansion_worker_stop
	.section	.rodata.expansion_handlers,"a"
	.align	2
	.type	expansion_handlers, %object
	.size	expansion_handlers, 12
expansion_handlers:
	.word	expansion_worker_handle_state_handshake
	.word	expansion_worker_handle_state_connected
	.word	expansion_worker_handle_state_rpc_active
