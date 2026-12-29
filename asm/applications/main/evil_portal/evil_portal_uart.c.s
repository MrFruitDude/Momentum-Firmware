@ Main firmware build of applications/main/evil_portal/evil_portal_uart.c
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
	.file	"evil_portal_uart.c"
	.text
	.section	.text.uart_worker,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	uart_worker, %function
uart_worker:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, lr}
	mov	r4, r0
.L5:
	mov	r2, #-1
	movs	r1, #0
	movs	r0, #3
	bl	furi_thread_flags_wait
	cmp	r0, #0
	bge	.L3
	mov	ip, #2
	.syntax unified
	sukima18:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L3:
	ands	r3, r0, #1
	bne	.L4
	lsls	r2, r0, #30
	bpl	.L5
	add	r5, r4, #25
	mov	r1, r5
	ldr	r0, [r4, #8]
	mov	r2, #320
	bl	furi_stream_buffer_receive
	mov	r1, r0
	cmp	r0, #0
	beq	.L5
	ldr	r3, [r4, #348]
	ldr	r2, [r4]
	cbz	r3, .L7
	mov	r0, r5
	blx	r3
	ldr	r3, [r4]
	ldr	r0, [r3, #16]
	mov	r1, #-1
.L21:
	bl	furi_mutex_acquire
	ldr	r3, [r4]
	ldrb	r2, [r3, #88]	@ zero_extendqisi2
	cbnz	r2, .L11
	ldr	r0, [r3, #12]
	mov	r1, r5
	bl	furi_string_cat_str
.L11:
	ldr	r3, [r4]
	ldr	r0, [r3, #12]
	bl	furi_string_size
	cmp	r0, #4000
	bls	.L12
	ldr	r3, [r4]
	ldr	r0, [r3, #12]
	bl	write_logs
	ldr	r3, [r4]
	ldr	r0, [r3, #12]
	bl	furi_string_reset
.L12:
	ldr	r3, [r4]
	ldr	r0, [r3, #16]
	bl	furi_mutex_release
	b	.L5
.L7:
	add	r1, r1, r4
	strb	r3, [r1, #25]
	ldr	r0, [r2, #16]
	mov	r1, #-1
	b	.L21
.L4:
	ldr	r0, [r4, #8]
	bl	furi_stream_buffer_free
	movs	r0, #0
	pop	{r3, r4, r5, pc}
	.size	uart_worker, .-uart_worker
	.section	.rodata.evil_portal_uart_on_irq_cb.str1.1,"aMS",%progbits,1
.LC0:
	.ascii	"[BUF/BEGIN]\000"
.LC1:
	.ascii	"[BUF/CLOSE]\000"
	.section	.text.evil_portal_uart_on_irq_cb,"ax",%progbits
	.align	1
	.global	evil_portal_uart_on_irq_cb
	.syntax unified
	.thumb
	.thumb_func
	.type	evil_portal_uart_on_irq_cb, %function
evil_portal_uart_on_irq_cb:
	@ args = 0, pretend = 0, frame = 8
	@ frame_needed = 0, uses_anonymous_args = 0
	cmp	r1, #1
	push	{r0, r1, r4, r5, r6, lr}
	mov	r4, r2
	bne	.L22
	bl	furi_hal_serial_async_rx
	ldrb	r2, [r4, #24]	@ zero_extendqisi2
	strb	r0, [sp, #7]
	cmp	r2, #0
	beq	.L24
	ldr	r3, .L37
	ldrb	r3, [r3, r2]	@ zero_extendqisi2
	cmp	r3, r0
	beq	.L25
	ldr	r3, .L37+4
	ldrb	r3, [r3, r2]	@ zero_extendqisi2
	cmp	r3, r0
	bne	.L26
.L25:
	adds	r5, r2, #1
	uxtb	r5, r5
	adds	r1, r4, r2
	cmp	r5, #11
	strb	r5, [r4, #24]
	strb	r0, [r1, #13]
	bne	.L22
	add	r6, r4, #13
	ldr	r1, .L37
	mov	r2, r5
	mov	r0, r6
	bl	memcmp
	cbnz	r0, .L29
	movs	r3, #1
	strb	r3, [r4, #12]
.L30:
	movs	r3, #0
	strb	r3, [r4, #24]
.L22:
	add	sp, sp, #8
	@ sp needed
	pop	{r4, r5, r6, pc}
.L29:
	ldr	r1, .L37+4
	mov	r2, r5
	mov	r0, r6
	bl	memcmp
	cmp	r0, #0
	bne	.L30
	strb	r0, [r4, #12]
	b	.L30
.L26:
	ldrb	r3, [r4, #12]	@ zero_extendqisi2
	cbnz	r3, .L31
	add	r1, r4, #13
	ldr	r0, [r4, #8]
	bl	furi_stream_buffer_send
	ldr	r0, [r4, #4]
	bl	furi_thread_get_id
	movs	r1, #2
	bl	furi_thread_flags_set
.L31:
	movs	r3, #0
	strb	r3, [r4, #24]
.L24:
	ldrb	r2, [sp, #7]	@ zero_extendqisi2
	cmp	r2, #91
	bne	.L32
	ldrb	r3, [r4, #24]	@ zero_extendqisi2
	adds	r1, r3, #1
	add	r3, r3, r4
	strb	r1, [r4, #24]
	strb	r2, [r3, #13]
	b	.L22
.L32:
	ldrb	r3, [r4, #12]	@ zero_extendqisi2
	cmp	r3, #0
	bne	.L22
	add	r1, sp, #7
	movs	r2, #1
	ldr	r0, [r4, #8]
	bl	furi_stream_buffer_send
	ldr	r0, [r4, #4]
	bl	furi_thread_get_id
	movs	r1, #2
	bl	furi_thread_flags_set
	b	.L22
.L38:
	.align	2
.L37:
	.word	.LC0
	.word	.LC1
	.size	evil_portal_uart_on_irq_cb, .-evil_portal_uart_on_irq_cb
	.section	.text.evil_portal_uart_set_handle_rx_data_cb,"ax",%progbits
	.align	1
	.global	evil_portal_uart_set_handle_rx_data_cb
	.syntax unified
	.thumb
	.thumb_func
	.type	evil_portal_uart_set_handle_rx_data_cb, %function
evil_portal_uart_set_handle_rx_data_cb:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	str	r1, [r0, #348]
	bx	lr
	.size	evil_portal_uart_set_handle_rx_data_cb, .-evil_portal_uart_set_handle_rx_data_cb
	.section	.text.evil_portal_uart_tx,"ax",%progbits
	.align	1
	.global	evil_portal_uart_tx
	.syntax unified
	.thumb
	.thumb_func
	.type	evil_portal_uart_tx, %function
evil_portal_uart_tx:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	ldr	r0, [r0, #352]
	b	furi_hal_serial_tx
	.size	evil_portal_uart_tx, .-evil_portal_uart_tx
	.section	.rodata.evil_portal_uart_init.str1.1,"aMS",%progbits,1
.LC2:
	.ascii	"Evil_PortalUartRxThread\000"
	.section	.text.evil_portal_uart_init,"ax",%progbits
	.align	1
	.global	evil_portal_uart_init
	.syntax unified
	.thumb
	.thumb_func
	.type	evil_portal_uart_init, %function
evil_portal_uart_init:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, lr}
	mov	r5, r0
	mov	r0, #356
	bl	malloc
	movs	r1, #1
	mov	r4, r0
	str	r5, [r0]
	mov	r0, #320
	bl	furi_stream_buffer_alloc
	str	r0, [r4, #8]
	bl	furi_thread_alloc
	ldr	r1, .L44
	str	r0, [r4, #4]
	bl	furi_thread_set_name
	ldr	r0, [r4, #4]
	mov	r1, #1024
	bl	furi_thread_set_stack_size
	ldr	r0, [r4, #4]
	mov	r1, r4
	bl	furi_thread_set_context
	ldr	r1, .L44+4
	ldr	r0, [r4, #4]
	bl	furi_thread_set_callback
	ldr	r0, [r4, #4]
	bl	furi_thread_start
	ldr	r3, [r5, #92]
	cbnz	r3, .L42
	mov	r3, #115200
	str	r3, [r5, #92]
.L42:
	ldr	r3, .L44+8
	ldrb	r0, [r3, #80]	@ zero_extendqisi2
	bl	furi_hal_serial_control_acquire
	str	r0, [r4, #352]
	cbnz	r0, .L43
	mov	ip, #2
	.syntax unified
	sukima295:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L43:
	ldr	r1, [r5, #92]
	bl	furi_hal_serial_init
	ldr	r0, [r4, #352]
	ldr	r1, .L44+12
	movs	r3, #0
	mov	r2, r4
	bl	furi_hal_serial_async_rx_start
	mov	r0, r4
	pop	{r3, r4, r5, pc}
.L45:
	.align	2
.L44:
	.word	.LC2
	.word	uart_worker
	.word	momentum_settings
	.word	evil_portal_uart_on_irq_cb
	.size	evil_portal_uart_init, .-evil_portal_uart_init
	.section	.text.evil_portal_uart_free,"ax",%progbits
	.align	1
	.global	evil_portal_uart_free
	.syntax unified
	.thumb
	.thumb_func
	.type	evil_portal_uart_free, %function
evil_portal_uart_free:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	mov	r4, r0
	ldr	r0, [r0, #352]
	bl	furi_hal_serial_async_rx_stop
	ldr	r0, [r4, #352]
	bl	furi_hal_serial_deinit
	ldr	r0, [r4, #352]
	bl	furi_hal_serial_control_release
	ldr	r0, [r4, #4]
	bl	furi_thread_get_id
	movs	r1, #1
	bl	furi_thread_flags_set
	ldr	r0, [r4, #4]
	bl	furi_thread_join
	ldr	r0, [r4, #4]
	bl	furi_thread_free
	mov	r0, r4
	pop	{r4, lr}
	b	free
	.size	evil_portal_uart_free, .-evil_portal_uart_free
