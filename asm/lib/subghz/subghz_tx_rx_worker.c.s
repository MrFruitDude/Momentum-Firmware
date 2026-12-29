@ Main firmware build of lib/subghz/subghz_tx_rx_worker.c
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
	.file	"subghz_tx_rx_worker.c"
	.text
	.section	.text.subghz_tx_rx_worker_write,"ax",%progbits
	.align	1
	.global	subghz_tx_rx_worker_write
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_tx_rx_worker_write, %function
subghz_tx_rx_worker_write:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, lr}
	mov	r6, r1
	mov	r4, r2
	mov	r5, r0
	cbnz	r0, .L2
	mov	ip, #2
	.syntax unified
	sukima13:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L2:
	ldr	r0, [r0, #4]
	bl	furi_stream_buffer_spaces_available
	cbz	r4, .L5
	cmp	r0, r4
	bcc	.L5
	movs	r3, #40
	ldr	r0, [r5, #4]
	mov	r2, r4
	mov	r1, r6
	bl	furi_stream_buffer_send
	subs	r3, r0, r4
	rsbs	r0, r3, #0
	adcs	r0, r0, r3
.L3:
	pop	{r4, r5, r6, pc}
.L5:
	movs	r0, #0
	b	.L3
	.size	subghz_tx_rx_worker_write, .-subghz_tx_rx_worker_write
	.section	.text.subghz_tx_rx_worker_available,"ax",%progbits
	.align	1
	.global	subghz_tx_rx_worker_available
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_tx_rx_worker_available, %function
subghz_tx_rx_worker_available:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, lr}
	cbnz	r0, .L7
	mov	ip, #2
	.syntax unified
	sukima58:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L7:
	pop	{r3, lr}
	ldr	r0, [r0, #8]
	b	furi_stream_buffer_bytes_available
	.size	subghz_tx_rx_worker_available, .-subghz_tx_rx_worker_available
	.section	.text.subghz_tx_rx_worker_read,"ax",%progbits
	.align	1
	.global	subghz_tx_rx_worker_read
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_tx_rx_worker_read, %function
subghz_tx_rx_worker_read:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	cbnz	r0, .L9
	mov	ip, #2
	.syntax unified
	sukima78:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L9:
	pop	{r4, lr}
	ldr	r0, [r0, #8]
	movs	r3, #0
	b	furi_stream_buffer_receive
	.size	subghz_tx_rx_worker_read, .-subghz_tx_rx_worker_read
	.section	.text.subghz_tx_rx_worker_set_callback_have_read,"ax",%progbits
	.align	1
	.global	subghz_tx_rx_worker_set_callback_have_read
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_tx_rx_worker_set_callback_have_read, %function
subghz_tx_rx_worker_set_callback_have_read:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, lr}
	cbnz	r0, .L11
.L15:
	mov	ip, #2
	.syntax unified
	sukima100:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L11:
	cmp	r1, #0
	beq	.L15
	cmp	r2, #0
	beq	.L15
	strd	r1, r2, [r0, #28]
	pop	{r3, pc}
	.size	subghz_tx_rx_worker_set_callback_have_read, .-subghz_tx_rx_worker_set_callback_have_read
	.section	.rodata.subghz_tx_rx_worker_rx.str1.1,"aMS",%progbits,1
@ Furi log format
.LC0:
	.ascii	"RX cc1101_g0 timeout\000"
.LC1:
	.ascii	"SubGhzTxRxWorker\000"
	.global	__aeabi_f2d
@ Furi log format
.LC2:
	.ascii	"RSSI: %03.1fdbm LQI: %d\000"
	.section	.text.subghz_tx_rx_worker_rx,"ax",%progbits
	.align	1
	.global	subghz_tx_rx_worker_rx
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_tx_rx_worker_rx, %function
subghz_tx_rx_worker_rx:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, r8, r9, lr}
	ldrb	r3, [r0, #14]	@ zero_extendqisi2
	cmp	r3, #2
	sub	sp, sp, #20
	mov	r4, r0
	mov	r6, r1
	mov	r7, r2
	beq	.L17
	ldr	r0, [r0, #20]
	bl	subghz_devices_set_rx
	movs	r3, #2
	strb	r3, [r4, #14]
	movs	r0, #1
	bl	furi_delay_tick
.L17:
	movs	r5, #100
.L18:
	ldr	r3, [r4, #24]
	ldr	r2, [r3]
	ldrh	r3, [r3, #4]
	ldr	r2, [r2, #16]
	tst	r3, r2
	beq	.L19
	movs	r0, #1
	subs	r5, r5, #1
	bl	furi_delay_tick
	ands	r5, r5, #255
	bne	.L18
	ldr	r2, .L35
	ldr	r1, .L35+4
	movs	r0, #3
	bl	furi_log_print_format
	ldr	r0, [r4, #20]
	bl	subghz_devices_flush_rx
	ldr	r0, [r4, #20]
	bl	subghz_devices_set_rx
.L19:
	ldr	r0, [r4, #20]
	bl	subghz_devices_rx_pipe_not_empty
	mov	r5, r0
	cbz	r0, .L21
	ldr	r0, [r4, #20]
	bl	subghz_devices_get_rssi
	vmov	r0, s0
	bl	__aeabi_f2d
	mov	r8, r0
	ldr	r0, [r4, #20]
	mov	r9, r1
	bl	subghz_devices_get_lqi
	ldr	r2, .L35+8
	ldr	r1, .L35+4
	str	r0, [sp, #8]
	strd	r8, [sp]
	movs	r0, #4
	bl	furi_log_print_format
	ldr	r0, [r4, #20]
	bl	subghz_devices_is_rx_data_crc_valid
	mov	r5, r0
	cbz	r0, .L22
	ldr	r0, [r4, #20]
	mov	r2, r7
	mov	r1, r6
	bl	subghz_devices_read_packet
.L22:
	ldr	r0, [r4, #20]
	bl	subghz_devices_flush_rx
	ldr	r0, [r4, #20]
	bl	subghz_devices_set_rx
.L21:
	mov	r0, r5
	add	sp, sp, #20
	@ sp needed
	pop	{r4, r5, r6, r7, r8, r9, pc}
.L36:
	.align	2
.L35:
	.word	.LC0
	.word	.LC1
	.word	.LC2
	.size	subghz_tx_rx_worker_rx, .-subghz_tx_rx_worker_rx
	.section	.rodata.subghz_tx_rx_worker_tx.str1.1,"aMS",%progbits,1
@ Furi log format
.LC3:
	.ascii	"TX !cc1101_g0 timeout\000"
@ Furi log format
.LC4:
	.ascii	"TX cc1101_g0 timeout\000"
	.section	.text.subghz_tx_rx_worker_tx,"ax",%progbits
	.align	1
	.global	subghz_tx_rx_worker_tx
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_tx_rx_worker_tx, %function
subghz_tx_rx_worker_tx:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, lr}
	ldrb	r3, [r0, #14]	@ zero_extendqisi2
	mov	r4, r0
	mov	r5, r1
	mov	r6, r2
	cbz	r3, .L38
	ldr	r0, [r0, #20]
	bl	subghz_devices_idle
.L38:
	mov	r1, r5
	ldr	r0, [r4, #20]
	uxtb	r2, r6
	bl	subghz_devices_write_packet
	ldr	r0, [r4, #20]
	bl	subghz_devices_set_tx
	movs	r3, #1
	strb	r3, [r4, #14]
	movs	r5, #200
.L39:
	ldr	r3, [r4, #24]
	ldr	r2, [r3]
	ldrh	r3, [r3, #4]
	ldr	r2, [r2, #16]
	tst	r3, r2
	bne	.L44
	movs	r0, #1
	subs	r5, r5, #1
	bl	furi_delay_tick
	ands	r5, r5, #255
	bne	.L39
	ldr	r2, .L51
	ldr	r1, .L51+4
	movs	r0, #3
	bl	furi_log_print_format
.L44:
	ldr	r3, [r4, #24]
	ldr	r2, [r3]
	ldrh	r3, [r3, #4]
	ldr	r2, [r2, #16]
	tst	r3, r2
	beq	.L42
	movs	r0, #1
	subs	r5, r5, #1
	bl	furi_delay_tick
	ands	r5, r5, #255
	bne	.L44
	ldr	r2, .L51+8
	ldr	r1, .L51+4
	movs	r0, #3
	bl	furi_log_print_format
.L42:
	ldr	r0, [r4, #20]
	bl	subghz_devices_idle
	movs	r3, #0
	strb	r3, [r4, #14]
	pop	{r4, r5, r6, pc}
.L52:
	.align	2
.L51:
	.word	.LC3
	.word	.LC1
	.word	.LC4
	.size	subghz_tx_rx_worker_tx, .-subghz_tx_rx_worker_tx
	.section	.rodata.subghz_tx_rx_worker_thread.str1.1,"aMS",%progbits,1
@ Furi log format
.LC5:
	.ascii	"Worker start\000"
@ Furi log format
.LC6:
	.ascii	"Worker stop\000"
	.section	.text.subghz_tx_rx_worker_thread,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_tx_rx_worker_thread, %function
subghz_tx_rx_worker_thread:
	@ args = 0, pretend = 0, frame = 72
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, lr}
	ldr	r3, [r0, #20]
	sub	sp, sp, #72
	mov	r4, r0
	cbnz	r3, .L54
	mov	ip, #2
	.syntax unified
	sukima320:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L54:
	ldr	r2, .L78
	ldr	r1, .L78+4
	movs	r0, #4
	bl	furi_log_print_format
	ldr	r0, [r4, #20]
	bl	subghz_devices_begin
	ldr	r0, [r4, #20]
	bl	subghz_devices_get_data_gpio
	str	r0, [r4, #24]
	ldr	r0, [r4, #20]
	bl	subghz_devices_reset
	ldr	r0, [r4, #20]
	bl	subghz_devices_idle
	ldr	r0, [r4, #20]
	movs	r2, #0
	movs	r1, #7
	bl	subghz_devices_load_preset
	movs	r3, #0
	mov	r2, r3
	mov	r1, r3
	ldr	r0, [r4, #24]
	bl	furi_hal_gpio_init
	ldrd	r1, r0, [r4, #16]
	bl	subghz_devices_set_frequency
	movs	r5, #0
	ldr	r0, [r4, #20]
	bl	subghz_devices_flush_rx
	movs	r2, #57
	mov	r1, r5
	add	r0, sp, #12
	str	r5, [sp, #8]
	bl	memset
	strb	r5, [sp, #4]
.L55:
	ldrb	r3, [r4, #12]	@ zero_extendqisi2
	and	r6, r3, #255
	cbnz	r3, .L69
	ldr	r0, [r4, #20]
	bl	subghz_devices_sleep
	ldr	r0, [r4, #20]
	bl	subghz_devices_end
	ldr	r2, .L78+8
	ldr	r1, .L78+4
	movs	r0, #4
	bl	furi_log_print_format
	mov	r0, r6
	add	sp, sp, #72
	@ sp needed
	pop	{r4, r5, r6, pc}
.L69:
	ldr	r0, [r4, #4]
	bl	furi_stream_buffer_bytes_available
	mov	r6, r0
	cbz	r0, .L56
	cbnz	r5, .L57
	cmp	r6, #60
	ldr	r0, [r4, #4]
	mov	r3, #40
	bls	.L58
	movs	r2, #60
	add	r1, sp, #8
	bl	furi_stream_buffer_receive
	movs	r2, #60
.L76:
	add	r1, sp, #8
	mov	r0, r4
	bl	subghz_tx_rx_worker_tx
	movs	r5, #10
.L59:
	subs	r5, r5, #1
	uxtb	r5, r5
	b	.L68
.L58:
	mov	r2, r6
	add	r1, sp, #8
	bl	furi_stream_buffer_receive
	mov	r2, r6
	b	.L76
.L57:
	add	r2, sp, #4
	add	r1, sp, #8
	mov	r0, r4
	bl	subghz_tx_rx_worker_rx
	cmp	r0, #0
	beq	.L59
	ldr	r0, [r4, #8]
	bl	furi_stream_buffer_spaces_available
	ldrb	r2, [sp, #4]	@ zero_extendqisi2
	cmp	r0, r2
	bcc	.L59
.L62:
	ldr	r3, [r4, #28]
	ldr	r0, [r4, #8]
	cbnz	r3, .L66
	movs	r3, #40
	add	r1, sp, #8
.L77:
	bl	furi_stream_buffer_send
	b	.L65
.L56:
	add	r2, sp, #4
	add	r1, sp, #8
	mov	r0, r4
	bl	subghz_tx_rx_worker_rx
	cbz	r0, .L65
	ldr	r0, [r4, #8]
	bl	furi_stream_buffer_spaces_available
	ldrb	r2, [sp, #4]	@ zero_extendqisi2
	cmp	r0, r2
	bcs	.L62
.L65:
	cmp	r5, #0
	bne	.L59
.L68:
	movs	r0, #1
	bl	furi_delay_tick
	b	.L55
.L67:
	ldr	r0, [r4, #8]
	b	.L77
.L66:
	bl	furi_stream_buffer_bytes_available
	ldrb	r2, [sp, #4]	@ zero_extendqisi2
	movs	r3, #40
	add	r1, sp, #8
	cmp	r0, #0
	bne	.L67
	ldr	r0, [r4, #8]
	bl	furi_stream_buffer_send
	ldrd	r3, r0, [r4, #28]
	blx	r3
	b	.L65
.L79:
	.align	2
.L78:
	.word	.LC5
	.word	.LC1
	.word	.LC6
	.size	subghz_tx_rx_worker_thread, .-subghz_tx_rx_worker_thread
	.section	.text.subghz_tx_rx_worker_alloc,"ax",%progbits
	.align	1
	.global	subghz_tx_rx_worker_alloc
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_tx_rx_worker_alloc, %function
subghz_tx_rx_worker_alloc:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	movs	r0, #36
	bl	malloc
	ldr	r2, .L81
	mov	r4, r0
	mov	r3, r0
	mov	r1, #2048
	ldr	r0, .L81+4
	bl	furi_thread_alloc_ex
	movs	r1, #1
	str	r0, [r4]
	mov	r0, #2048
	bl	furi_stream_buffer_alloc
	movs	r1, #1
	str	r0, [r4, #4]
	mov	r0, #2048
	bl	furi_stream_buffer_alloc
	movs	r3, #0
	strb	r3, [r4, #14]
	movs	r3, #1
	str	r0, [r4, #8]
	strb	r3, [r4, #13]
	mov	r0, r4
	pop	{r4, pc}
.L82:
	.align	2
.L81:
	.word	subghz_tx_rx_worker_thread
	.word	.LC1
	.size	subghz_tx_rx_worker_alloc, .-subghz_tx_rx_worker_alloc
	.section	.text.subghz_tx_rx_worker_free,"ax",%progbits
	.align	1
	.global	subghz_tx_rx_worker_free
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_tx_rx_worker_free, %function
subghz_tx_rx_worker_free:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	mov	r4, r0
	cbnz	r0, .L84
.L86:
	mov	ip, #2
	.syntax unified
	sukima566:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L84:
	ldrb	r3, [r0, #12]	@ zero_extendqisi2
	cmp	r3, #0
	bne	.L86
	ldr	r0, [r0, #4]
	bl	furi_stream_buffer_free
	ldr	r0, [r4, #8]
	bl	furi_stream_buffer_free
	ldr	r0, [r4]
	bl	furi_thread_free
	mov	r0, r4
	pop	{r4, lr}
	b	free
	.size	subghz_tx_rx_worker_free, .-subghz_tx_rx_worker_free
	.section	.text.subghz_tx_rx_worker_start,"ax",%progbits
	.align	1
	.global	subghz_tx_rx_worker_start
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_tx_rx_worker_start, %function
subghz_tx_rx_worker_start:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, r6, r7, lr}
	mov	r7, r1
	mov	r6, r2
	mov	r4, r0
	cbnz	r0, .L88
.L94:
	mov	ip, #2
	.syntax unified
	sukima601:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L88:
	ldrb	r3, [r0, #12]	@ zero_extendqisi2
	cmp	r3, #0
	bne	.L94
	ldr	r0, [r0, #4]
	bl	furi_stream_buffer_reset
	ldr	r0, [r4, #8]
	bl	furi_stream_buffer_reset
	movs	r3, #1
	strb	r3, [r4, #12]
	mov	r0, r6
	bl	furi_hal_subghz_is_tx_allowed
	mov	r5, r0
	cbz	r0, .L90
	strd	r6, r7, [r4, #16]
.L90:
	ldr	r0, [r4]
	bl	furi_thread_start
	mov	r0, r5
	pop	{r3, r4, r5, r6, r7, pc}
	.size	subghz_tx_rx_worker_start, .-subghz_tx_rx_worker_start
	.section	.text.subghz_tx_rx_worker_stop,"ax",%progbits
	.align	1
	.global	subghz_tx_rx_worker_stop
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_tx_rx_worker_stop, %function
subghz_tx_rx_worker_stop:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, lr}
	cbnz	r0, .L96
.L98:
	mov	ip, #2
	.syntax unified
	sukima644:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L96:
	ldrb	r3, [r0, #12]	@ zero_extendqisi2
	cmp	r3, #0
	beq	.L98
	movs	r3, #0
	strb	r3, [r0, #12]
	pop	{r3, lr}
	ldr	r0, [r0]
	b	furi_thread_join
	.size	subghz_tx_rx_worker_stop, .-subghz_tx_rx_worker_stop
	.section	.text.subghz_tx_rx_worker_is_running,"ax",%progbits
	.align	1
	.global	subghz_tx_rx_worker_is_running
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_tx_rx_worker_is_running, %function
subghz_tx_rx_worker_is_running:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, lr}
	cbnz	r0, .L100
	mov	ip, #2
	.syntax unified
	sukima671:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L100:
	ldrb	r0, [r0, #12]	@ zero_extendqisi2
	pop	{r3, pc}
	.size	subghz_tx_rx_worker_is_running, .-subghz_tx_rx_worker_is_running
