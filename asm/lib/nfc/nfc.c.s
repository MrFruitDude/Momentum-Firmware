@ Main firmware build of lib/nfc/nfc.c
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
	.file	"nfc.c"
	.text
	.section	.text.nfc_process_hal_error,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	nfc_process_hal_error, %function
nfc_process_hal_error:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	cmp	r0, #7
	itte	ls
	ldrls	r3, .L4
	ldrbls	r0, [r3, r0]	@ zero_extendqisi2
	movhi	r0, #1
	bx	lr
.L5:
	.align	2
.L4:
	.word	CSWTCH.1
	.size	nfc_process_hal_error, .-nfc_process_hal_error
	.section	.text.nfc_worker_poller_ready_handler,"ax",%progbits
	.align	1
	.global	nfc_worker_poller_ready_handler
	.syntax unified
	.thumb
	.thumb_func
	.type	nfc_worker_poller_ready_handler, %function
nfc_worker_poller_ready_handler:
	@ args = 0, pretend = 0, frame = 8
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r2, r4, r5, lr}
	mov	r3, sp
	movs	r2, #0
	str	r2, [sp]
	str	r2, [r3, #4]
	movs	r2, #8
	strb	r2, [sp]
	mov	r4, r0
	ldrd	r5, r2, [r0, #28]
	ldm	r3, {r0, r1}
	blx	r5
	cmp	r0, #1
	bne	.L7
	movs	r3, #2
.L9:
	strb	r3, [r4, #1]
.L8:
	movs	r0, #0
	add	sp, sp, #12
	@ sp needed
	pop	{r4, r5, pc}
.L7:
	cmp	r0, #2
	bne	.L8
	movs	r3, #3
	b	.L9
	.size	nfc_worker_poller_ready_handler, .-nfc_worker_poller_ready_handler
	.section	.text.nfc_worker_poller_start_handler,"ax",%progbits
	.align	1
	.global	nfc_worker_poller_start_handler
	.syntax unified
	.thumb
	.thumb_func
	.type	nfc_worker_poller_start_handler, %function
nfc_worker_poller_start_handler:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	mov	r4, r0
	bl	furi_hal_nfc_poller_field_on
	ldr	r0, [r4, #24]
	cbz	r0, .L11
	bl	furi_hal_nfc_timer_block_tx_start_us
	mov	r0, #-1
	bl	furi_hal_nfc_poller_wait_event
.L11:
	movs	r3, #1
	strb	r3, [r4, #1]
	movs	r0, #0
	pop	{r4, pc}
	.size	nfc_worker_poller_start_handler, .-nfc_worker_poller_start_handler
	.section	.text.nfc_worker_poller_reset_handler,"ax",%progbits
	.align	1
	.global	nfc_worker_poller_reset_handler
	.syntax unified
	.thumb
	.thumb_func
	.type	nfc_worker_poller_reset_handler, %function
nfc_worker_poller_reset_handler:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	mov	r4, r0
	bl	furi_hal_nfc_low_power_mode_start
	movs	r0, #100
	bl	furi_delay_ms
	bl	furi_hal_nfc_low_power_mode_stop
	movs	r0, #0
	strb	r0, [r4, #1]
	pop	{r4, pc}
	.size	nfc_worker_poller_reset_handler, .-nfc_worker_poller_reset_handler
	.section	.text.nfc_worker_poller_stop_handler,"ax",%progbits
	.align	1
	.global	nfc_worker_poller_stop_handler
	.syntax unified
	.thumb
	.thumb_func
	.type	nfc_worker_poller_stop_handler, %function
nfc_worker_poller_stop_handler:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, lr}
	mov	r4, r0
	movs	r5, #0
	bl	furi_hal_nfc_reset_mode
	strb	r5, [r4, #3]
	bl	furi_hal_nfc_low_power_mode_start
	movs	r0, #10
	bl	furi_delay_ms
	strb	r5, [r4, #1]
	movs	r0, #1
	pop	{r3, r4, r5, pc}
	.size	nfc_worker_poller_stop_handler, .-nfc_worker_poller_stop_handler
	.section	.text.nfc_worker_poller,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	nfc_worker_poller, %function
nfc_worker_poller:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, lr}
	movs	r3, #1
	strh	r3, [r0]	@ movhi
	mov	r4, r0
	bl	furi_hal_nfc_event_start
	ldr	r5, .L21
.L18:
	ldrb	r3, [r4, #1]	@ zero_extendqisi2
	mov	r0, r4
	ldr	r3, [r5, r3, lsl #2]
	blx	r3
	cmp	r0, #0
	beq	.L18
	movs	r0, #0
	pop	{r3, r4, r5, pc}
.L22:
	.align	2
.L21:
	.word	nfc_worker_poller_state_handlers
	.size	nfc_worker_poller, .-nfc_worker_poller
	.section	.text.nfc_worker_listener,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	nfc_worker_listener, %function
nfc_worker_listener:
	@ args = 0, pretend = 0, frame = 8
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r4, r5, r6, r7, r8, lr}
	mov	r8, #1
	strb	r8, [r0]
	mov	r4, r0
	bl	furi_hal_nfc_event_start
	mov	r0, #256
	bl	bit_buffer_alloc
	movs	r3, #0
	strd	r3, r0, [sp]
	mov	r7, r0
.L24:
	mov	r6, sp
.L30:
	mov	r0, #-1
	bl	furi_hal_nfc_listener_wait_event
	lsls	r3, r0, #19
	mov	r5, r0
	bpl	.L25
	movs	r3, #0
	strb	r3, [sp]
	add	r1, sp, #8
	ldrd	r3, r2, [r4, #28]
	ldmdb	r1, {r0, r1}
	blx	r3
.L26:
	movs	r5, #0
	bl	furi_hal_nfc_reset_mode
	mov	r0, r7
	strb	r5, [r4, #3]
	bl	bit_buffer_free
	bl	furi_hal_nfc_low_power_mode_start
	mov	r0, r5
	add	sp, sp, #8
	@ sp needed
	pop	{r4, r5, r6, r7, r8, pc}
.L25:
	lsls	r0, r5, #30
	bpl	.L27
	strb	r8, [sp]
	ldrd	r3, r2, [r4, #28]
	ldm	r6, {r0, r1}
	blx	r3
.L27:
	lsls	r1, r5, #29
	bpl	.L28
	movs	r3, #2
	strb	r3, [sp]
	ldm	r6, {r0, r1}
	ldrd	r3, r2, [r4, #28]
	blx	r3
	bl	furi_hal_nfc_listener_idle
.L28:
	lsls	r2, r5, #28
	bpl	.L29
	movs	r3, #7
	strb	r3, [sp]
	ldm	r6, {r0, r1}
	ldrd	r3, r2, [r4, #28]
	blx	r3
.L29:
	lsls	r3, r5, #24
	bpl	.L30
	ldr	r0, [r4, #8]
	add	r5, r4, #296
	bl	furi_hal_nfc_timer_block_tx_start
	movs	r3, #6
	add	r2, r4, #552
	mov	r1, #256
	mov	r0, r5
	strb	r3, [sp]
	bl	furi_hal_nfc_listener_rx
	ldr	r2, [r4, #552]
	mov	r1, r5
	mov	r0, r7
	bl	bit_buffer_copy_bits
	add	r1, sp, #8
	ldrd	r3, r2, [r4, #28]
	ldmdb	r1, {r0, r1}
	blx	r3
	cmp	r0, #2
	beq	.L26
	cmp	r0, #1
	bne	.L31
	bl	furi_hal_nfc_listener_enable_rx
	b	.L24
.L31:
	cmp	r0, #3
	bne	.L24
	bl	furi_hal_nfc_listener_idle
	b	.L24
	.size	nfc_worker_listener, .-nfc_worker_listener
	.section	.rodata.nfc_poller_trx_state_machine.constprop.0.str1.1,"aMS",%progbits,1
@ Furi log format
.LC0:
	.ascii	"FWT Timeout\000"
.LC1:
	.ascii	"Nfc\000"
	.section	.text.nfc_poller_trx_state_machine.constprop.0,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	nfc_poller_trx_state_machine.constprop.0, %function
nfc_poller_trx_state_machine.constprop.0:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, r8, lr}
	mov	r4, r0
	mov	r6, r1
	movs	r7, #2
	mov	r8, #4
.L64:
	mov	r0, #-1
	bl	furi_hal_nfc_poller_wait_event
	lsls	r3, r0, #21
	mov	r5, r0
	bpl	.L48
	ldrb	r3, [r4, #2]	@ zero_extendqisi2
	cmp	r3, #1
	it	eq
	strbeq	r7, [r4, #2]
.L48:
	lsls	r0, r5, #26
	bpl	.L49
	ldrb	r3, [r4, #2]	@ zero_extendqisi2
	cmp	r3, #3
	bne	.L49
	cbz	r6, .L50
	mov	r0, r6
	bl	furi_hal_nfc_timer_fwt_start
.L50:
	ldr	r0, [r4, #20]
	bl	furi_hal_nfc_timer_block_tx_start_us
	strb	r8, [r4, #2]
.L49:
	lsls	r1, r5, #25
	bpl	.L51
	ldrb	r3, [r4, #2]	@ zero_extendqisi2
	cmp	r3, #4
	bne	.L51
	bl	furi_hal_nfc_timer_block_tx_stop
	bl	furi_hal_nfc_timer_fwt_stop
	movs	r3, #5
	strb	r3, [r4, #2]
.L51:
	lsls	r2, r5, #24
	bpl	.L52
	ldr	r0, [r4, #16]
	bl	furi_hal_nfc_timer_block_tx_start
	bl	furi_hal_nfc_timer_fwt_stop
	movs	r3, #1
	movs	r0, #0
.L53:
	strb	r3, [r4, #2]
	pop	{r4, r5, r6, r7, r8, pc}
.L52:
	lsls	r3, r5, #22
	bpl	.L64
	ldrb	r3, [r4, #2]	@ zero_extendqisi2
	cmp	r3, #4
	bne	.L64
	ldr	r2, .L70
	ldr	r1, .L70+4
	movs	r0, #5
	bl	furi_log_print_format
	bl	furi_hal_nfc_timer_block_tx_is_running
	rsb	r3, r0, #2
	uxtb	r3, r3
	movs	r0, #2
	b	.L53
.L71:
	.align	2
.L70:
	.word	.LC0
	.word	.LC1
	.size	nfc_poller_trx_state_machine.constprop.0, .-nfc_poller_trx_state_machine.constprop.0
	.section	.rodata.nfc_alloc.str1.1,"aMS",%progbits,1
.LC2:
	.ascii	"NfcWorker\000"
	.section	.text.nfc_alloc,"ax",%progbits
	.align	1
	.global	nfc_alloc
	.syntax unified
	.thumb
	.thumb_func
	.type	nfc_alloc, %function
nfc_alloc:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, lr}
	bl	furi_hal_nfc_acquire
	mov	r5, r0
	cbz	r0, .L73
	mov	ip, #2
	.syntax unified
	sukima403:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L73:
	mov	r0, #560
	bl	malloc
	strb	r5, [r0]
	strh	r5, [r0, #2]	@ movhi
	mov	r4, r0
	bl	furi_thread_alloc
	ldr	r1, .L74
	str	r0, [r4, #556]
	bl	furi_thread_set_name
	ldr	r0, [r4, #556]
	mov	r1, r4
	bl	furi_thread_set_context
	ldr	r0, [r4, #556]
	movs	r1, #18
	bl	furi_thread_set_priority
	ldr	r0, [r4, #556]
	mov	r1, #8192
	bl	furi_thread_set_stack_size
	mov	r0, r4
	pop	{r3, r4, r5, pc}
.L75:
	.align	2
.L74:
	.word	.LC2
	.size	nfc_alloc, .-nfc_alloc
	.section	.text.nfc_free,"ax",%progbits
	.align	1
	.global	nfc_free
	.syntax unified
	.thumb
	.thumb_func
	.type	nfc_free, %function
nfc_free:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	mov	r4, r0
	cbnz	r0, .L77
.L79:
	mov	ip, #2
	.syntax unified
	sukima450:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L77:
	ldrb	r3, [r0]	@ zero_extendqisi2
	cmp	r3, #0
	bne	.L79
	ldr	r0, [r0, #556]
	bl	furi_thread_free
	mov	r0, r4
	bl	free
	pop	{r4, lr}
	b	furi_hal_nfc_release
	.size	nfc_free, .-nfc_free
	.section	.rodata.nfc_config.str1.1,"aMS",%progbits,1
.LC3:
	.ascii	"Unsupported mode for given tech\000"
	.section	.text.nfc_config,"ax",%progbits
	.align	1
	.global	nfc_config
	.syntax unified
	.thumb
	.thumb_func
	.type	nfc_config, %function
nfc_config:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, lr}
	mov	r5, r1
	mov	r4, r0
	cbnz	r0, .L81
.L88:
	mov	ip, #2
.L87:
	.syntax unified
	sukima482:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L81:
	cmp	r1, #1
	bhi	.L88
	cmp	r2, #3
	bhi	.L88
	ldrb	r3, [r0, #3]	@ zero_extendqisi2
	cmp	r3, #0
	bne	.L88
	ldr	r3, .L89
	add	r3, r3, r1, lsl #2
	ldrb	r6, [r3, r2]	@ zero_extendqisi2
	cmp	r6, #5
	bne	.L85
	ldr	ip, .L89+4
	b	.L87
.L85:
	bl	furi_hal_nfc_low_power_mode_stop
	mov	r1, r6
	mov	r0, r5
	bl	furi_hal_nfc_set_mode
	movs	r3, #1
	strb	r5, [r4, #4]
	strb	r3, [r4, #3]
	pop	{r4, r5, r6, pc}
.L90:
	.align	2
.L89:
	.word	nfc_tech_table
	.word	.LC3
	.size	nfc_config, .-nfc_config
	.section	.text.nfc_set_fdt_poll_fc,"ax",%progbits
	.align	1
	.global	nfc_set_fdt_poll_fc
	.syntax unified
	.thumb
	.thumb_func
	.type	nfc_set_fdt_poll_fc, %function
nfc_set_fdt_poll_fc:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, lr}
	cbnz	r0, .L92
	mov	ip, #2
	.syntax unified
	sukima536:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L92:
	str	r1, [r0, #16]
	pop	{r3, pc}
	.size	nfc_set_fdt_poll_fc, .-nfc_set_fdt_poll_fc
	.section	.text.nfc_set_fdt_listen_fc,"ax",%progbits
	.align	1
	.global	nfc_set_fdt_listen_fc
	.syntax unified
	.thumb
	.thumb_func
	.type	nfc_set_fdt_listen_fc, %function
nfc_set_fdt_listen_fc:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, lr}
	cbnz	r0, .L94
	mov	ip, #2
	.syntax unified
	sukima555:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L94:
	str	r1, [r0, #8]
	pop	{r3, pc}
	.size	nfc_set_fdt_listen_fc, .-nfc_set_fdt_listen_fc
	.section	.text.nfc_set_fdt_poll_poll_us,"ax",%progbits
	.align	1
	.global	nfc_set_fdt_poll_poll_us
	.syntax unified
	.thumb
	.thumb_func
	.type	nfc_set_fdt_poll_poll_us, %function
nfc_set_fdt_poll_poll_us:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, lr}
	cbnz	r0, .L96
	mov	ip, #2
	.syntax unified
	sukima574:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L96:
	str	r1, [r0, #20]
	pop	{r3, pc}
	.size	nfc_set_fdt_poll_poll_us, .-nfc_set_fdt_poll_poll_us
	.section	.text.nfc_set_guard_time_us,"ax",%progbits
	.align	1
	.global	nfc_set_guard_time_us
	.syntax unified
	.thumb
	.thumb_func
	.type	nfc_set_guard_time_us, %function
nfc_set_guard_time_us:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, lr}
	cbnz	r0, .L98
	mov	ip, #2
	.syntax unified
	sukima593:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L98:
	str	r1, [r0, #24]
	pop	{r3, pc}
	.size	nfc_set_guard_time_us, .-nfc_set_guard_time_us
	.section	.text.nfc_set_mask_receive_time_fc,"ax",%progbits
	.align	1
	.global	nfc_set_mask_receive_time_fc
	.syntax unified
	.thumb
	.thumb_func
	.type	nfc_set_mask_receive_time_fc, %function
nfc_set_mask_receive_time_fc:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, lr}
	cbnz	r0, .L100
	mov	ip, #2
	.syntax unified
	sukima612:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L100:
	str	r1, [r0, #12]
	pop	{r3, pc}
	.size	nfc_set_mask_receive_time_fc, .-nfc_set_mask_receive_time_fc
	.section	.text.nfc_start,"ax",%progbits
	.align	1
	.global	nfc_start
	.syntax unified
	.thumb
	.thumb_func
	.type	nfc_start, %function
nfc_start:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	mov	r4, r0
	cbnz	r0, .L102
.L110:
	mov	ip, #2
	.syntax unified
	sukima633:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L102:
	ldr	r0, [r0, #556]
	cmp	r0, #0
	beq	.L110
	cmp	r1, #0
	beq	.L110
	ldrb	r3, [r4, #3]	@ zero_extendqisi2
	cmp	r3, #1
	bne	.L110
	ldrb	r3, [r4, #4]	@ zero_extendqisi2
	strd	r1, r2, [r4, #28]
	cbnz	r3, .L106
	ldr	r1, .L111
.L108:
	bl	furi_thread_set_callback
	movs	r3, #0
	strb	r3, [r4, #2]
	ldr	r0, [r4, #556]
	pop	{r4, lr}
	b	furi_thread_start
.L106:
	ldr	r1, .L111+4
	b	.L108
.L112:
	.align	2
.L111:
	.word	nfc_worker_poller
	.word	nfc_worker_listener
	.size	nfc_start, .-nfc_start
	.section	.text.nfc_stop,"ax",%progbits
	.align	1
	.global	nfc_stop
	.syntax unified
	.thumb
	.thumb_func
	.type	nfc_stop, %function
nfc_stop:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	mov	r4, r0
	cbnz	r0, .L114
.L117:
	mov	ip, #2
	.syntax unified
	sukima689:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L114:
	ldrb	r3, [r0]	@ zero_extendqisi2
	cmp	r3, #1
	bne	.L117
	ldrb	r3, [r0, #4]	@ zero_extendqisi2
	cmp	r3, #1
	bne	.L116
	bl	furi_hal_nfc_abort
.L116:
	ldr	r0, [r4, #556]
	bl	furi_thread_join
	movs	r3, #0
	strb	r3, [r4]
	pop	{r4, pc}
	.size	nfc_stop, .-nfc_stop
	.section	.rodata.nfc_listener_tx.str1.1,"aMS",%progbits,1
@ Furi log format
.LC4:
	.ascii	"Failed in listener TX\000"
	.section	.text.nfc_listener_tx,"ax",%progbits
	.align	1
	.global	nfc_listener_tx
	.syntax unified
	.thumb
	.thumb_func
	.type	nfc_listener_tx, %function
nfc_listener_tx:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, lr}
	mov	r4, r1
	cbnz	r0, .L119
.L124:
	mov	ip, #2
	.syntax unified
	sukima725:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L119:
	cmp	r1, #0
	beq	.L124
.L120:
	bl	furi_hal_nfc_timer_block_tx_is_running
	cmp	r0, #0
	bne	.L120
	mov	r0, r4
	bl	bit_buffer_get_data
	mov	r5, r0
	mov	r0, r4
	bl	bit_buffer_get_size
	mov	r1, r0
	mov	r0, r5
	bl	furi_hal_nfc_listener_tx
	mov	r4, r0
	cbz	r0, .L121
	movs	r0, #5
	ldr	r2, .L125
	ldr	r1, .L125+4
	bl	furi_log_print_format
	mov	r0, r4
	pop	{r3, r4, r5, lr}
	b	nfc_process_hal_error
.L121:
	pop	{r3, r4, r5, pc}
.L126:
	.align	2
.L125:
	.word	.LC4
	.word	.LC1
	.size	nfc_listener_tx, .-nfc_listener_tx
	.section	.rodata.nfc_iso14443a_poller_trx_custom_parity.str1.1,"aMS",%progbits,1
@ Furi log format
.LC5:
	.ascii	"Failed in poller TX\000"
@ Furi log format
.LC6:
	.ascii	"Failed TRX state machine\000"
@ Furi log format
.LC7:
	.ascii	"Failed in poller RX\000"
	.section	.text.nfc_iso14443a_poller_trx_custom_parity,"ax",%progbits
	.align	1
	.global	nfc_iso14443a_poller_trx_custom_parity
	.syntax unified
	.thumb
	.thumb_func
	.type	nfc_iso14443a_poller_trx_custom_parity, %function
nfc_iso14443a_poller_trx_custom_parity:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, r8, lr}
	mov	r5, r1
	mov	r6, r2
	mov	r8, r3
	mov	r4, r0
	cbnz	r0, .L128
.L146:
	mov	ip, #2
	.syntax unified
	sukima789:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L128:
	cmp	r1, #0
	beq	.L146
	cmp	r2, #0
	beq	.L146
	ldrb	r3, [r0, #1]	@ zero_extendqisi2
	cmp	r3, #1
	bne	.L146
	bl	furi_hal_nfc_trx_reset
.L132:
	bl	furi_hal_nfc_timer_block_tx_is_running
	cbz	r0, .L136
	mov	r0, #-1
	bl	furi_hal_nfc_poller_wait_event
	lsls	r3, r0, #21
	bpl	.L132
.L136:
	add	r7, r4, #36
	mov	r0, r5
	add	r3, r4, #292
	mov	r2, #256
	mov	r1, r7
	bl	bit_buffer_write_bytes_with_parity
	ldr	r1, [r4, #292]
	mov	r0, r7
	bl	furi_hal_nfc_iso14443a_poller_tx_custom_parity
	mov	r5, r0
	cbnz	r0, .L133
	movs	r3, #3
	strb	r3, [r4, #2]
	mov	r1, r8
	mov	r0, r4
	bl	nfc_poller_trx_state_machine.constprop.0
	mov	r5, r0
	cbz	r0, .L137
	ldr	r2, .L147
	ldr	r1, .L147+4
	movs	r0, #6
	bl	furi_log_print_format
.L138:
	mov	r0, r5
	pop	{r4, r5, r6, r7, r8, pc}
.L133:
	ldr	r2, .L147+8
.L145:
	ldr	r1, .L147+4
	movs	r0, #5
	bl	furi_log_print_format
	mov	r0, r5
	pop	{r4, r5, r6, r7, r8, lr}
	b	nfc_process_hal_error
.L137:
	add	r7, r4, #296
	add	r2, r4, #552
	mov	r1, #256
	mov	r0, r7
	bl	furi_hal_nfc_poller_rx
	mov	r5, r0
	cbz	r0, .L139
	ldr	r2, .L147+12
	b	.L145
.L139:
	ldr	r2, [r4, #552]
	cmp	r2, #8
	bls	.L140
	movs	r3, #9
	udiv	r3, r2, r3
	add	r3, r3, r3, lsl #3
	cmp	r2, r3
	bne	.L141
.L140:
	mov	r1, r7
	mov	r0, r6
	bl	bit_buffer_copy_bytes_with_parity
	b	.L138
.L141:
	movs	r5, #4
	b	.L138
.L148:
	.align	2
.L147:
	.word	.LC6
	.word	.LC1
	.word	.LC5
	.word	.LC7
	.size	nfc_iso14443a_poller_trx_custom_parity, .-nfc_iso14443a_poller_trx_custom_parity
	.section	.text.nfc_poller_trx,"ax",%progbits
	.align	1
	.global	nfc_poller_trx
	.syntax unified
	.thumb
	.thumb_func
	.type	nfc_poller_trx, %function
nfc_poller_trx:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, r8, lr}
	mov	r4, r1
	mov	r6, r2
	mov	r7, r3
	mov	r5, r0
	cbnz	r0, .L150
.L166:
	mov	ip, #2
	.syntax unified
	sukima932:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L150:
	cmp	r1, #0
	beq	.L166
	cmp	r2, #0
	beq	.L166
	ldrb	r3, [r0, #1]	@ zero_extendqisi2
	cmp	r3, #1
	bne	.L166
	bl	furi_hal_nfc_trx_reset
.L154:
	bl	furi_hal_nfc_timer_block_tx_is_running
	cbz	r0, .L158
	mov	r0, #-1
	bl	furi_hal_nfc_poller_wait_event
	lsls	r3, r0, #21
	bpl	.L154
.L158:
	mov	r0, r4
	bl	bit_buffer_get_data
	mov	r8, r0
	mov	r0, r4
	bl	bit_buffer_get_size
	mov	r1, r0
	mov	r0, r8
	bl	furi_hal_nfc_poller_tx
	mov	r4, r0
	cbnz	r0, .L155
	movs	r3, #3
	strb	r3, [r5, #2]
	mov	r1, r7
	mov	r0, r5
	bl	nfc_poller_trx_state_machine.constprop.0
	mov	r4, r0
	cbz	r0, .L159
	ldr	r2, .L167
	ldr	r1, .L167+4
	movs	r0, #6
	bl	furi_log_print_format
.L160:
	mov	r0, r4
	pop	{r4, r5, r6, r7, r8, pc}
.L155:
	ldr	r2, .L167+8
.L165:
	ldr	r1, .L167+4
	movs	r0, #5
	bl	furi_log_print_format
	mov	r0, r4
	pop	{r4, r5, r6, r7, r8, lr}
	b	nfc_process_hal_error
.L159:
	add	r7, r5, #296
	add	r2, r5, #552
	mov	r1, #256
	mov	r0, r7
	bl	furi_hal_nfc_poller_rx
	mov	r4, r0
	cbz	r0, .L161
	ldr	r2, .L167+12
	b	.L165
.L161:
	ldr	r2, [r5, #552]
	mov	r1, r7
	mov	r0, r6
	bl	bit_buffer_copy_bits
	b	.L160
.L168:
	.align	2
.L167:
	.word	.LC6
	.word	.LC1
	.word	.LC5
	.word	.LC7
	.size	nfc_poller_trx, .-nfc_poller_trx
	.section	.text.nfc_iso14443a_listener_set_col_res_data,"ax",%progbits
	.align	1
	.global	nfc_iso14443a_listener_set_col_res_data
	.syntax unified
	.thumb
	.thumb_func
	.type	nfc_iso14443a_listener_set_col_res_data, %function
nfc_iso14443a_listener_set_col_res_data:
	@ args = 4, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	mov	r4, r0
	mov	r0, r1
	mov	r1, r2
	mov	r2, r3
	ldrb	r3, [sp, #8]	@ zero_extendqisi2
	cbnz	r4, .L170
	mov	ip, #2
	.syntax unified
	sukima1057:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L170:
	bl	furi_hal_nfc_iso14443a_listener_set_col_res_data
	movs	r3, #0
	strb	r3, [r4, #2]
	pop	{r4, lr}
	b	nfc_process_hal_error
	.size	nfc_iso14443a_listener_set_col_res_data, .-nfc_iso14443a_listener_set_col_res_data
	.section	.text.nfc_iso14443a_poller_trx_short_frame,"ax",%progbits
	.align	1
	.global	nfc_iso14443a_poller_trx_short_frame
	.syntax unified
	.thumb
	.thumb_func
	.type	nfc_iso14443a_poller_trx_short_frame, %function
nfc_iso14443a_poller_trx_short_frame:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, r6, r7, lr}
	mov	r6, r2
	mov	r7, r3
	mov	r5, r0
	cbnz	r0, .L172
.L187:
	mov	ip, #2
	.syntax unified
	sukima1083:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L172:
	cmp	r2, #0
	beq	.L187
	ldrb	r3, [r0, #1]	@ zero_extendqisi2
	subs	r4, r1, #1
	it	ne
	movne	r4, #1
	cmp	r3, #1
	bne	.L187
	bl	furi_hal_nfc_trx_reset
.L175:
	bl	furi_hal_nfc_timer_block_tx_is_running
	cbz	r0, .L179
	mov	r0, #-1
	bl	furi_hal_nfc_poller_wait_event
	lsls	r3, r0, #21
	bpl	.L175
.L179:
	mov	r0, r4
	bl	furi_hal_nfc_iso14443a_poller_trx_short_frame
	mov	r4, r0
	cbnz	r0, .L176
	movs	r3, #3
	strb	r3, [r5, #2]
	mov	r1, r7
	mov	r0, r5
	bl	nfc_poller_trx_state_machine.constprop.0
	mov	r4, r0
	cbz	r0, .L180
	ldr	r2, .L188
	ldr	r1, .L188+4
	movs	r0, #6
	bl	furi_log_print_format
.L181:
	mov	r0, r4
	pop	{r3, r4, r5, r6, r7, pc}
.L176:
	ldr	r2, .L188+8
.L186:
	ldr	r1, .L188+4
	movs	r0, #5
	bl	furi_log_print_format
	mov	r0, r4
	pop	{r3, r4, r5, r6, r7, lr}
	b	nfc_process_hal_error
.L180:
	add	r7, r5, #296
	add	r2, r5, #552
	mov	r1, #256
	mov	r0, r7
	bl	furi_hal_nfc_poller_rx
	mov	r4, r0
	cbz	r0, .L182
	ldr	r2, .L188+12
	b	.L186
.L182:
	ldr	r2, [r5, #552]
	mov	r1, r7
	mov	r0, r6
	bl	bit_buffer_copy_bits
	b	.L181
.L189:
	.align	2
.L188:
	.word	.LC6
	.word	.LC1
	.word	.LC5
	.word	.LC7
	.size	nfc_iso14443a_poller_trx_short_frame, .-nfc_iso14443a_poller_trx_short_frame
	.section	.text.nfc_iso14443a_poller_trx_sdd_frame,"ax",%progbits
	.align	1
	.global	nfc_iso14443a_poller_trx_sdd_frame
	.syntax unified
	.thumb
	.thumb_func
	.type	nfc_iso14443a_poller_trx_sdd_frame, %function
nfc_iso14443a_poller_trx_sdd_frame:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, r8, lr}
	mov	r4, r1
	mov	r6, r2
	mov	r7, r3
	mov	r5, r0
	cbnz	r0, .L191
.L207:
	mov	ip, #2
	.syntax unified
	sukima1202:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L191:
	cmp	r1, #0
	beq	.L207
	cmp	r2, #0
	beq	.L207
	ldrb	r3, [r0, #1]	@ zero_extendqisi2
	cmp	r3, #1
	bne	.L207
	bl	furi_hal_nfc_trx_reset
.L195:
	bl	furi_hal_nfc_timer_block_tx_is_running
	cbz	r0, .L199
	mov	r0, #-1
	bl	furi_hal_nfc_poller_wait_event
	lsls	r3, r0, #21
	bpl	.L195
.L199:
	mov	r0, r4
	bl	bit_buffer_get_data
	mov	r8, r0
	mov	r0, r4
	bl	bit_buffer_get_size
	mov	r1, r0
	mov	r0, r8
	bl	furi_hal_nfc_iso14443a_tx_sdd_frame
	mov	r4, r0
	cbnz	r0, .L196
	movs	r3, #3
	strb	r3, [r5, #2]
	mov	r1, r7
	mov	r0, r5
	bl	nfc_poller_trx_state_machine.constprop.0
	mov	r4, r0
	cbz	r0, .L200
	ldr	r2, .L208
	ldr	r1, .L208+4
	movs	r0, #6
	bl	furi_log_print_format
.L201:
	mov	r0, r4
	pop	{r4, r5, r6, r7, r8, pc}
.L196:
	ldr	r2, .L208+8
.L206:
	ldr	r1, .L208+4
	movs	r0, #5
	bl	furi_log_print_format
	mov	r0, r4
	pop	{r4, r5, r6, r7, r8, lr}
	b	nfc_process_hal_error
.L200:
	add	r7, r5, #296
	add	r2, r5, #552
	mov	r1, #256
	mov	r0, r7
	bl	furi_hal_nfc_poller_rx
	mov	r4, r0
	cbz	r0, .L202
	ldr	r2, .L208+12
	b	.L206
.L202:
	ldr	r2, [r5, #552]
	mov	r1, r7
	mov	r0, r6
	bl	bit_buffer_copy_bits
	b	.L201
.L209:
	.align	2
.L208:
	.word	.LC6
	.word	.LC1
	.word	.LC5
	.word	.LC7
	.size	nfc_iso14443a_poller_trx_sdd_frame, .-nfc_iso14443a_poller_trx_sdd_frame
	.section	.text.nfc_iso14443a_listener_tx_custom_parity,"ax",%progbits
	.align	1
	.global	nfc_iso14443a_listener_tx_custom_parity
	.syntax unified
	.thumb
	.thumb_func
	.type	nfc_iso14443a_listener_tx_custom_parity, %function
nfc_iso14443a_listener_tx_custom_parity:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, lr}
	mov	r4, r1
	cbnz	r0, .L211
.L213:
	mov	ip, #2
	.syntax unified
	sukima1325:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L211:
	cmp	r1, #0
	beq	.L213
	mov	r0, r1
	bl	bit_buffer_get_data
	mov	r5, r0
	mov	r0, r4
	bl	bit_buffer_get_parity
	mov	r6, r0
	mov	r0, r4
	bl	bit_buffer_get_size
	mov	r1, r6
	mov	r2, r0
	mov	r0, r5
	bl	furi_hal_nfc_iso14443a_listener_tx_custom_parity
	pop	{r4, r5, r6, lr}
	b	nfc_process_hal_error
	.size	nfc_iso14443a_listener_tx_custom_parity, .-nfc_iso14443a_listener_tx_custom_parity
	.section	.text.nfc_iso15693_listener_tx_sof,"ax",%progbits
	.align	1
	.global	nfc_iso15693_listener_tx_sof
	.syntax unified
	.thumb
	.thumb_func
	.type	nfc_iso15693_listener_tx_sof, %function
nfc_iso15693_listener_tx_sof:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, lr}
	cbnz	r0, .L215
	mov	ip, #2
	.syntax unified
	sukima1361:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L215:
	bl	furi_hal_nfc_timer_block_tx_is_running
	cmp	r0, #0
	bne	.L215
	bl	furi_hal_nfc_iso15693_listener_tx_sof
	pop	{r3, lr}
	b	nfc_process_hal_error
	.size	nfc_iso15693_listener_tx_sof, .-nfc_iso15693_listener_tx_sof
	.section	.text.nfc_felica_listener_set_sensf_res_data,"ax",%progbits
	.align	1
	.global	nfc_felica_listener_set_sensf_res_data
	.syntax unified
	.thumb
	.thumb_func
	.type	nfc_felica_listener_set_sensf_res_data, %function
nfc_felica_listener_set_sensf_res_data:
	@ args = 8, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r2, r4, r5, lr}
	mov	r4, r0
	ldrh	r5, [sp, #28]
	mov	r0, r1
	mov	r1, r2
	mov	r2, r3
	ldrb	r3, [sp, #24]	@ zero_extendqisi2
	cbnz	r4, .L219
	mov	ip, #2
	.syntax unified
	sukima1392:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L219:
	str	r5, [sp]
	bl	furi_hal_nfc_felica_listener_set_sensf_res_data
	movs	r3, #0
	strb	r3, [r4, #2]
	add	sp, sp, #12
	@ sp needed
	pop	{r4, r5, lr}
	b	nfc_process_hal_error
	.size	nfc_felica_listener_set_sensf_res_data, .-nfc_felica_listener_set_sensf_res_data
	.section	.text.nfc_felica_listener_timer_anticol_start,"ax",%progbits
	.align	1
	.global	nfc_felica_listener_timer_anticol_start
	.syntax unified
	.thumb
	.thumb_func
	.type	nfc_felica_listener_timer_anticol_start, %function
nfc_felica_listener_timer_anticol_start:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, lr}
	cbnz	r0, .L221
	mov	ip, #2
	.syntax unified
	sukima1419:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L221:
	adds	r1, r1, #2
	pop	{r3, lr}
	lsls	r0, r1, #14
	b	furi_hal_nfc_timer_block_tx_start
	.size	nfc_felica_listener_timer_anticol_start, .-nfc_felica_listener_timer_anticol_start
	.section	.text.nfc_felica_listener_timer_anticol_stop,"ax",%progbits
	.align	1
	.global	nfc_felica_listener_timer_anticol_stop
	.syntax unified
	.thumb
	.thumb_func
	.type	nfc_felica_listener_timer_anticol_stop, %function
nfc_felica_listener_timer_anticol_stop:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, lr}
	cbnz	r0, .L223
	mov	ip, #2
	.syntax unified
	sukima1442:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L223:
	bl	furi_hal_nfc_timer_block_tx_is_running
	cbz	r0, .L222
	pop	{r3, lr}
	b	furi_hal_nfc_timer_block_tx_stop
.L222:
	pop	{r3, pc}
	.size	nfc_felica_listener_timer_anticol_stop, .-nfc_felica_listener_timer_anticol_stop
	.section	.rodata.CSWTCH.1,"a"
	.type	CSWTCH.1, %object
	.size	CSWTCH.1, 8
CSWTCH.1:
	.byte	0
	.byte	1
	.byte	1
	.byte	1
	.byte	1
	.byte	1
	.byte	3
	.byte	4
	.section	.rodata.nfc_worker_poller_state_handlers,"a"
	.align	2
	.type	nfc_worker_poller_state_handlers, %object
	.size	nfc_worker_poller_state_handlers, 16
nfc_worker_poller_state_handlers:
	.word	nfc_worker_poller_start_handler
	.word	nfc_worker_poller_ready_handler
	.word	nfc_worker_poller_reset_handler
	.word	nfc_worker_poller_stop_handler
	.section	.rodata.nfc_tech_table,"a"
	.type	nfc_tech_table, %object
	.size	nfc_tech_table, 8
nfc_tech_table:
	.byte	0
	.byte	1
	.byte	2
	.byte	3
	.byte	0
	.byte	5
	.byte	2
	.byte	3
