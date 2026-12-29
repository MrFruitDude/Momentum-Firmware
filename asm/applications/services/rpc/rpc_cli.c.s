@ Main firmware build of applications/services/rpc/rpc_cli.c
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
	.file	"rpc_cli.c"
	.text
	.section	.text.rpc_cli_session_close_callback,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	rpc_cli_session_close_callback, %function
rpc_cli_session_close_callback:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	movs	r3, #1
	strb	r3, [r0, #4]
	bx	lr
	.size	rpc_cli_session_close_callback, .-rpc_cli_session_close_callback
	.section	.text.rpc_cli_send_bytes_callback,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	rpc_cli_send_bytes_callback, %function
rpc_cli_send_bytes_callback:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	ldr	r0, [r0]
	b	pipe_send
	.size	rpc_cli_send_bytes_callback, .-rpc_cli_send_bytes_callback
	.section	.text.rpc_cli_session_terminated_callback,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	rpc_cli_session_terminated_callback, %function
rpc_cli_session_terminated_callback:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, lr}
	cbnz	r0, .L4
	mov	ip, #2
	.syntax unified
	sukima30:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L4:
	pop	{r3, lr}
	ldr	r0, [r0, #8]
	b	furi_semaphore_release
	.size	rpc_cli_session_terminated_callback, .-rpc_cli_session_terminated_callback
	.section	.rodata.rpc_cli_command_start_session.str1.1,"aMS",%progbits,1
@ Furi log format
.LC0:
	.ascii	"Free memory %lu\000"
.LC1:
	.ascii	"RpcCli\000"
.LC2:
	.ascii	"Session start error\015\000"
	.section	.text.rpc_cli_command_start_session,"ax",%progbits
	.align	1
	.global	rpc_cli_command_start_session
	.syntax unified
	.thumb
	.thumb_func
	.type	rpc_cli_command_start_session, %function
rpc_cli_command_start_session:
	@ args = 0, pretend = 0, frame = 16
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r2, r3, r4, r5, r6, lr}
	mov	r4, r2
	mov	r5, r0
	bl	memmgr_get_free_heap
	ldr	r2, .L10
	ldr	r1, .L10+4
	mov	r3, r0
	movs	r0, #5
	bl	furi_log_print_format
	bl	furi_hal_usb_lock
	mov	r0, r4
	movs	r1, #2
	bl	rpc_session_open
	mov	r4, r0
	cbnz	r0, .L6
	ldr	r0, .L10+8
	bl	puts
	add	sp, sp, #16
	@ sp needed
	pop	{r4, r5, r6, lr}
	b	furi_hal_usb_unlock
.L6:
	movs	r1, #0
	movs	r0, #1
	strd	r1, r1, [sp, #8]
	str	r5, [sp, #4]
	bl	furi_semaphore_alloc
	add	r1, sp, #4
	str	r0, [sp, #12]
	mov	r0, r4
	bl	rpc_session_set_context
	ldr	r1, .L10+12
	mov	r0, r4
	bl	rpc_session_set_send_bytes_callback
	ldr	r1, .L10+16
	mov	r0, r4
	bl	rpc_session_set_close_callback
	ldr	r1, .L10+20
	mov	r0, r4
	bl	rpc_session_set_terminated_callback
	movs	r0, #64
	bl	malloc
	mov	r6, r0
.L8:
	ldr	r0, [sp, #4]
	bl	pipe_bytes_available
	cmp	r0, #1
	it	cc
	movcc	r0, #1
	cmp	r0, #64
	mov	r5, r0
	it	cs
	movcs	r5, #64
	mov	r2, r5
	ldr	r0, [sp, #4]
	mov	r1, r6
	bl	pipe_receive
	cmp	r5, r0
	mov	r2, r0
	bhi	.L7
	ldrb	r3, [sp, #8]	@ zero_extendqisi2
	cbnz	r3, .L7
	movw	r3, #3000
	mov	r1, r6
	mov	r0, r4
	bl	rpc_session_feed
	b	.L8
.L7:
	mov	r0, r4
	bl	rpc_session_close
	ldr	r0, [sp, #12]
	mov	r1, #-1
	bl	furi_semaphore_acquire
	cbz	r0, .L9
	mov	ip, #2
	.syntax unified
	sukima137:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L9:
	ldr	r0, [sp, #12]
	bl	furi_semaphore_free
	mov	r0, r6
	bl	free
	bl	furi_hal_usb_unlock
	add	sp, sp, #16
	@ sp needed
	pop	{r4, r5, r6, pc}
.L11:
	.align	2
.L10:
	.word	.LC0
	.word	.LC1
	.word	.LC2
	.word	rpc_cli_send_bytes_callback
	.word	rpc_cli_session_close_callback
	.word	rpc_cli_session_terminated_callback
	.size	rpc_cli_command_start_session, .-rpc_cli_command_start_session
