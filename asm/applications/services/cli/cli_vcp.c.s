@ Main firmware build of applications/services/cli/cli_vcp.c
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
	.file	"cli_vcp.c"
	.text
	.section	.text.cli_vcp_maybe_send_data,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	cli_vcp_maybe_send_data, %function
cli_vcp_maybe_send_data:
	@ args = 0, pretend = 0, frame = 64
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, lr}
	ldrb	r3, [r0, #28]	@ zero_extendqisi2
	sub	sp, sp, #68
	mov	r4, r0
	cbnz	r3, .L1
	ldr	r0, [r0, #20]
	cbz	r0, .L1
	bl	pipe_bytes_available
	cmp	r0, #64
	mov	r2, r0
	mov	r1, sp
	ldr	r0, [r4, #20]
	it	cs
	movcs	r2, #64
	bl	pipe_receive
	mov	r5, r0
	cbnz	r0, .L3
	ldr	r3, [r4, #32]
	cmp	r3, #64
	bne	.L4
.L3:
	movs	r3, #1
	strb	r3, [r4, #28]
	uxth	r2, r5
	mov	r1, sp
	movs	r0, #0
	bl	furi_hal_cdc_send
.L4:
	str	r5, [r4, #32]
.L1:
	add	sp, sp, #68
	@ sp needed
	pop	{r4, r5, pc}
	.size	cli_vcp_maybe_send_data, .-cli_vcp_maybe_send_data
	.section	.text.cli_vcp_data_from_shell,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	cli_vcp_data_from_shell, %function
cli_vcp_data_from_shell:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	mov	r0, r1
	b	cli_vcp_maybe_send_data
	.size	cli_vcp_data_from_shell, .-cli_vcp_data_from_shell
	.section	.rodata.cli_vcp_message_received.str1.1,"aMS",%progbits,1
@ Furi log format
.LC0:
	.ascii	"Enabling\000"
.LC1:
	.ascii	"CliVcp\000"
@ Furi log format
.LC2:
	.ascii	"Disabling\000"
	.section	.text.cli_vcp_message_received,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	cli_vcp_message_received, %function
cli_vcp_message_received:
	@ args = 0, pretend = 0, frame = 8
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r2, r4, r5, lr}
	mov	r4, r1
	movs	r2, #0
	mov	r1, sp
	bl	furi_message_queue_get
	mov	r5, r0
	cbz	r0, .L10
	mov	ip, #2
	.syntax unified
	sukima79:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L10:
	ldrb	r3, [sp]	@ zero_extendqisi2
	cbz	r3, .L11
	cmp	r3, #1
	beq	.L12
.L13:
	ldr	r0, [sp, #4]
	movs	r1, #1
	bl	furi_event_flag_set
	add	sp, sp, #12
	@ sp needed
	pop	{r4, r5, pc}
.L11:
	ldrb	r5, [r4, #12]	@ zero_extendqisi2
	cmp	r5, #0
	bne	.L13
	ldr	r2, .L17
	ldr	r1, .L17+4
	movs	r0, #5
	bl	furi_log_print_format
	movs	r3, #1
	strb	r3, [r4, #12]
	bl	furi_hal_usb_get_config
	mov	r1, r5
	str	r0, [r4, #16]
	ldr	r0, .L17+8
	bl	furi_hal_usb_set_config
	ldr	r1, .L17+12
	mov	r2, r4
	mov	r0, r5
	bl	furi_hal_cdc_set_callbacks
	b	.L13
.L12:
	ldrb	r3, [r4, #12]	@ zero_extendqisi2
	cmp	r3, #0
	beq	.L13
	ldr	r2, .L17+16
	ldr	r1, .L17+4
	movs	r0, #5
	bl	furi_log_print_format
	mov	r1, r5
	mov	r0, r5
	strb	r5, [r4, #12]
	mov	r2, r5
	bl	furi_hal_cdc_set_callbacks
	ldr	r0, [r4, #16]
	mov	r1, r5
	bl	furi_hal_usb_set_config
	b	.L13
.L18:
	.align	2
.L17:
	.word	.LC0
	.word	.LC1
	.word	usb_cdc_single
	.word	cdc_callbacks
	.word	.LC2
	.size	cli_vcp_message_received, .-cli_vcp_message_received
	.section	.text.cli_vcp_synchronous_request,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	cli_vcp_synchronous_request, %function
cli_vcp_synchronous_request:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, lr}
	mov	r4, r1
	mov	r5, r0
	bl	furi_event_flag_alloc
	mov	r1, r4
	str	r0, [r4, #4]
	mov	r2, #-1
	ldr	r0, [r5, #4]
	bl	furi_message_queue_put
	ldr	r0, [r4, #4]
	mov	r3, #-1
	movs	r2, #0
	movs	r1, #1
	bl	furi_event_flag_wait
	ldr	r0, [r4, #4]
	pop	{r3, r4, r5, lr}
	b	furi_event_flag_free
	.size	cli_vcp_synchronous_request, .-cli_vcp_synchronous_request
	.section	.text.cli_vcp_maybe_receive_data,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	cli_vcp_maybe_receive_data, %function
cli_vcp_maybe_receive_data:
	@ args = 0, pretend = 0, frame = 64
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, lr}
	mov	r5, r0
	ldr	r0, [r0, #20]
	sub	sp, sp, #68
	cbz	r0, .L20
	bl	pipe_spaces_available
	cmp	r0, #63
	bls	.L20
	movs	r2, #64
	mov	r1, sp
	movs	r0, #0
	bl	furi_hal_cdc_receive
	mov	r1, sp
	mov	r4, r0
	mov	r2, r0
	ldr	r0, [r5, #20]
	bl	pipe_send
	cmp	r0, r4
	beq	.L20
	mov	ip, #2
	.syntax unified
	sukima212:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L20:
	add	sp, sp, #68
	@ sp needed
	pop	{r4, r5, pc}
	.size	cli_vcp_maybe_receive_data, .-cli_vcp_maybe_receive_data
	.section	.text.cli_vcp_shell_ready,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	cli_vcp_shell_ready, %function
cli_vcp_shell_ready:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	mov	r0, r1
	b	cli_vcp_maybe_receive_data
	.size	cli_vcp_shell_ready, .-cli_vcp_shell_ready
	.section	.rodata.cli_vcp_internal_event_happened.str1.1,"aMS",%progbits,1
@ Furi log format
.LC3:
	.ascii	"Disconnected\000"
@ Furi log format
.LC4:
	.ascii	"Connected\000"
	.section	.text.cli_vcp_internal_event_happened,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	cli_vcp_internal_event_happened, %function
cli_vcp_internal_event_happened:
	@ args = 0, pretend = 0, frame = 16
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, lr}
	sub	sp, sp, #28
	mov	r4, r1
	movs	r2, #0
	add	r1, sp, #15
	bl	furi_message_queue_get
	cbz	r0, .L28
	mov	ip, #2
	.syntax unified
	sukima249:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L28:
	ldrb	r3, [sp, #15]	@ zero_extendqisi2
	cmp	r3, #3
	bhi	.L27
	tbb	[pc, r3]
.L31:
	.byte	(.L34-.L31)/2
	.byte	(.L33-.L31)/2
	.byte	(.L32-.L31)/2
	.byte	(.L30-.L31)/2
	.p2align 1
.L30:
	mov	r0, r4
	bl	cli_vcp_maybe_receive_data
.L27:
	add	sp, sp, #28
	@ sp needed
	pop	{r4, r5, pc}
.L32:
	mov	r0, r4
	bl	cli_vcp_maybe_send_data
	b	.L27
.L33:
	ldrb	r3, [r4, #13]	@ zero_extendqisi2
	cmp	r3, #0
	beq	.L27
	ldr	r2, .L42
	ldr	r1, .L42+4
	movs	r5, #0
	movs	r0, #5
	bl	furi_log_print_format
	ldr	r0, [r4, #20]
	strb	r5, [r4, #13]
	bl	pipe_detach_from_event_loop
	ldr	r0, [r4, #20]
	bl	pipe_free
	ldr	r0, [r4, #40]
	str	r5, [r4, #20]
	bl	cli_shell_join
	ldr	r0, [r4, #40]
	bl	cli_shell_free
	ldr	r0, [r4, #24]
	bl	pipe_free
	b	.L27
.L34:
	ldrb	r5, [r4, #13]	@ zero_extendqisi2
	cmp	r5, #0
	bne	.L27
	ldr	r2, .L42+8
	ldr	r1, .L42+4
	movs	r0, #5
	bl	furi_log_print_format
	movs	r2, #1
	strb	r2, [r4, #13]
	add	r0, sp, #16
	movs	r1, #192
	bl	pipe_alloc
	ldr	r3, [sp, #20]
	ldr	r0, [sp, #16]
	str	r3, [r4, #24]
	ldr	r1, [r4]
	str	r0, [r4, #20]
	bl	pipe_attach_to_event_loop
	ldr	r0, [r4, #20]
	mov	r1, r4
	bl	pipe_set_callback_context
	ldr	r0, [r4, #20]
	ldr	r1, .L42+12
	movs	r2, #4
	bl	pipe_set_data_arrived_callback
	ldr	r1, .L42+16
	ldr	r0, [r4, #20]
	movs	r2, #4
	bl	pipe_set_space_freed_callback
	movs	r0, #33
	bl	furi_delay_ms
	ldr	r3, .L42+20
	str	r3, [sp]
	ldr	r3, [r4, #36]
	ldr	r2, [r4, #24]
	ldr	r0, .L42+24
	mov	r1, r5
	bl	cli_shell_alloc
	str	r0, [r4, #40]
	bl	cli_shell_start
	b	.L27
.L43:
	.align	2
.L42:
	.word	.LC3
	.word	.LC1
	.word	.LC4
	.word	cli_vcp_data_from_shell
	.word	cli_vcp_shell_ready
	.word	cli_main_ext_config
	.word	cli_main_motd
	.size	cli_vcp_internal_event_happened, .-cli_vcp_internal_event_happened
	.section	.text.cli_vcp_signal_internal_event,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	cli_vcp_signal_internal_event, %function
cli_vcp_signal_internal_event:
	@ args = 0, pretend = 0, frame = 8
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r2, lr}
	ldr	r0, [r0, #8]
	strb	r1, [sp, #7]
	movs	r2, #0
	add	r1, sp, #7
	bl	furi_message_queue_put
	cbz	r0, .L44
	mov	ip, #2
	.syntax unified
	sukima380:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L44:
	add	sp, sp, #12
	@ sp needed
	ldr	pc, [sp], #4
	.size	cli_vcp_signal_internal_event, .-cli_vcp_signal_internal_event
	.section	.text.cli_vcp_cdc_ctrl_line_callback,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	cli_vcp_cdc_ctrl_line_callback, %function
cli_vcp_cdc_ctrl_line_callback:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	lsls	r3, r1, #31
	ite	mi
	movmi	r1, #0
	movpl	r1, #1
	b	cli_vcp_signal_internal_event
	.size	cli_vcp_cdc_ctrl_line_callback, .-cli_vcp_cdc_ctrl_line_callback
	.section	.text.cli_vcp_cdc_state_callback,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	cli_vcp_cdc_state_callback, %function
cli_vcp_cdc_state_callback:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	cbnz	r1, .L49
	movs	r1, #1
	b	cli_vcp_signal_internal_event
.L49:
	bx	lr
	.size	cli_vcp_cdc_state_callback, .-cli_vcp_cdc_state_callback
	.section	.text.cli_vcp_cdc_rx,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	cli_vcp_cdc_rx, %function
cli_vcp_cdc_rx:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	movs	r1, #3
	b	cli_vcp_signal_internal_event
	.size	cli_vcp_cdc_rx, .-cli_vcp_cdc_rx
	.section	.text.cli_vcp_cdc_tx_done,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	cli_vcp_cdc_tx_done, %function
cli_vcp_cdc_tx_done:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	movs	r2, #0
	strb	r2, [r0, #28]
	movs	r1, #2
	b	cli_vcp_signal_internal_event
	.size	cli_vcp_cdc_tx_done, .-cli_vcp_cdc_tx_done
	.section	.rodata.cli_vcp_srv.str1.1,"aMS",%progbits,1
@ Furi log format
.LC5:
	.ascii	"Skipping start in special boot mode\000"
.LC6:
	.ascii	"cli\000"
.LC7:
	.ascii	"cli_vcp\000"
	.section	.text.cli_vcp_srv,"ax",%progbits
	.align	1
	.global	cli_vcp_srv
	.syntax unified
	.thumb
	.thumb_func
	.type	cli_vcp_srv, %function
cli_vcp_srv:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r4, lr}
	bl	furi_hal_is_normal_boot
	cbnz	r0, .L54
	ldr	r2, .L56
	ldr	r1, .L56+4
	movs	r0, #3
	bl	furi_log_print_format
	bl	furi_thread_get_current_id
	bl	furi_thread_suspend
.L55:
	movs	r0, #0
	add	sp, sp, #8
	@ sp needed
	pop	{r4, pc}
.L54:
	movs	r0, #44
	bl	malloc
	mov	r4, r0
	bl	furi_event_loop_alloc
	movs	r1, #8
	str	r0, [r4]
	mov	r0, r1
	bl	furi_message_queue_alloc
	str	r0, [r4, #4]
	str	r4, [sp]
	ldr	r3, .L56+8
	mov	r1, r0
	movs	r2, #1
	ldr	r0, [r4]
	bl	furi_event_loop_subscribe_message_queue
	movs	r1, #1
	movs	r0, #8
	bl	furi_message_queue_alloc
	str	r0, [r4, #8]
	str	r4, [sp]
	ldr	r3, .L56+12
	mov	r1, r0
	movs	r2, #1
	ldr	r0, [r4]
	bl	furi_event_loop_subscribe_message_queue
	ldr	r0, .L56+16
	bl	furi_record_open
	mov	r1, r4
	str	r0, [r4, #36]
	ldr	r0, .L56+20
	bl	furi_record_create
	ldr	r0, [r4]
	bl	furi_event_loop_run
	b	.L55
.L57:
	.align	2
.L56:
	.word	.LC5
	.word	.LC1
	.word	cli_vcp_message_received
	.word	cli_vcp_internal_event_happened
	.word	.LC6
	.word	.LC7
	.size	cli_vcp_srv, .-cli_vcp_srv
	.section	.text.cli_vcp_enable,"ax",%progbits
	.align	1
	.global	cli_vcp_enable
	.syntax unified
	.thumb
	.thumb_func
	.type	cli_vcp_enable, %function
cli_vcp_enable:
	@ args = 0, pretend = 0, frame = 8
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r2, lr}
	cbnz	r0, .L59
	mov	ip, #2
	.syntax unified
	sukima527:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L59:
	movs	r3, #0
	mov	r1, sp
	strd	r3, r3, [sp]
	bl	cli_vcp_synchronous_request
	add	sp, sp, #12
	@ sp needed
	ldr	pc, [sp], #4
	.size	cli_vcp_enable, .-cli_vcp_enable
	.section	.text.cli_vcp_disable,"ax",%progbits
	.align	1
	.global	cli_vcp_disable
	.syntax unified
	.thumb
	.thumb_func
	.type	cli_vcp_disable, %function
cli_vcp_disable:
	@ args = 0, pretend = 0, frame = 8
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r2, lr}
	cbnz	r0, .L61
	mov	ip, #2
	.syntax unified
	sukima554:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L61:
	movs	r3, #0
	strd	r3, r3, [sp]
	mov	r1, sp
	movs	r3, #1
	strb	r3, [sp]
	bl	cli_vcp_synchronous_request
	add	sp, sp, #12
	@ sp needed
	ldr	pc, [sp], #4
	.size	cli_vcp_disable, .-cli_vcp_disable
	.section	.data.cdc_callbacks,"aw"
	.align	2
	.type	cdc_callbacks, %object
	.size	cdc_callbacks, 20
cdc_callbacks:
	.word	cli_vcp_cdc_tx_done
	.word	cli_vcp_cdc_rx
	.word	cli_vcp_cdc_state_callback
	.word	cli_vcp_cdc_ctrl_line_callback
	.word	0
