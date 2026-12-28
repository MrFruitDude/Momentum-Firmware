@ Main firmware build of targets/f7/furi_hal/furi_hal_nfc_iso15693.c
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
	.file	"furi_hal_nfc_iso15693.c"
	.text
	.section	.text.furi_hal_nfc_iso15693_listener_sleep,"ax",%progbits
	.align	1
	.global	furi_hal_nfc_iso15693_listener_sleep
	.syntax unified
	.thumb
	.thumb_func
	.type	furi_hal_nfc_iso15693_listener_sleep, %function
furi_hal_nfc_iso15693_listener_sleep:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	movs	r0, #0
	bx	lr
	.size	furi_hal_nfc_iso15693_listener_sleep, .-furi_hal_nfc_iso15693_listener_sleep
	.section	.text.furi_hal_nfc_iso15693_wait_event,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	furi_hal_nfc_iso15693_wait_event, %function
furi_hal_nfc_iso15693_wait_event:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, lr}
	ldr	r5, .L11
	mov	r6, r0
	bl	furi_thread_get_current_id
	ldr	r3, [r5]
	ldr	r1, .L11+4
	mov	r2, r0
	ldr	r0, [r3, #4]
	bl	iso15693_parser_start
.L4:
	mov	r2, r6
	movs	r1, #0
	movs	r0, #17
	bl	furi_thread_flags_wait
	mov	r4, r0
	bl	furi_thread_flags_clear
	lsls	r2, r4, #31
	bmi	.L6
	lsls	r3, r4, #27
	bpl	.L4
	ldr	r3, [r5]
	ldr	r0, [r3, #4]
	bl	iso15693_parser_run
	cmp	r0, #0
	beq	.L4
	movs	r4, #128
.L3:
	ldr	r3, [r5]
	ldr	r0, [r3, #4]
	bl	iso15693_parser_stop
	mov	r0, r4
	pop	{r4, r5, r6, pc}
.L6:
	mov	r4, #4096
	b	.L3
.L12:
	.align	2
.L11:
	.word	furi_hal_nfc_iso15693_listener
	.word	furi_hal_nfc_iso15693_parser_callback
	.size	furi_hal_nfc_iso15693_wait_event, .-furi_hal_nfc_iso15693_wait_event
	.section	.text.furi_hal_nfc_iso15693_common_init,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	furi_hal_nfc_iso15693_common_init, %function
furi_hal_nfc_iso15693_common_init:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	movs	r2, #19
	mov	r4, r0
	movs	r1, #11
	bl	st25r3916_write_reg
	mov	r0, r4
	movs	r2, #45
	movs	r1, #12
	bl	st25r3916_write_reg
	mov	r0, r4
	movs	r2, #0
	movs	r1, #13
	bl	st25r3916_write_reg
	mov	r0, r4
	movs	r2, #0
	movs	r1, #14
	bl	st25r3916_write_reg
	mov	r0, r4
	movs	r2, #19
	movs	r1, #76
	bl	st25r3916_write_reg
	mov	r0, r4
	movs	r2, #1
	movs	r1, #77
	bl	st25r3916_write_reg
	movs	r0, #0
	pop	{r4, pc}
	.size	furi_hal_nfc_iso15693_common_init, .-furi_hal_nfc_iso15693_common_init
	.section	.text.furi_hal_nfc_iso15693_listener_init,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	furi_hal_nfc_iso15693_listener_init, %function
furi_hal_nfc_iso15693_listener_init:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, lr}
	ldr	r6, .L16
	ldr	r3, [r6]
	mov	r4, r0
	cbz	r3, .L15
	mov	ip, #2
	.syntax unified
	sukima121:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L15:
	movs	r0, #8
	bl	malloc
	mov	r5, r0
	ldr	r0, .L16+4
	bl	iso15693_signal_alloc
	mov	r1, #1024
	str	r0, [r5]
	ldr	r0, .L16+8
	bl	iso15693_parser_alloc
	movs	r3, #8
	str	r0, [r5, #4]
	movs	r2, #124
	mov	r0, r4
	movs	r1, #3
	str	r5, [r6]
	bl	st25r3916_change_reg_bits
	movs	r3, #64
	mov	r2, r3
	mov	r0, r4
	movs	r1, #2
	bl	st25r3916_change_reg_bits
	movs	r3, #128
	mov	r2, r3
	movs	r1, #3
	mov	r0, r4
	bl	st25r3916_change_reg_bits
	mov	r0, r4
	bl	furi_hal_nfc_iso15693_common_init
	movs	r1, #220
	mov	r5, r0
	mov	r0, r4
	bl	st25r3916_direct_cmd
	mov	r0, r4
	bl	furi_hal_spi_bus_handle_deinit
	bl	furi_hal_nfc_deinit_gpio_isr
	mov	r0, r5
	pop	{r4, r5, r6, pc}
.L17:
	.align	2
.L16:
	.word	furi_hal_nfc_iso15693_listener
	.word	gpio_spi_r_mosi
	.word	gpio_nfc_irq_rfid_pull
	.size	furi_hal_nfc_iso15693_listener_init, .-furi_hal_nfc_iso15693_listener_init
	.section	.text.furi_hal_nfc_iso15693_poller_init,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	furi_hal_nfc_iso15693_poller_init, %function
furi_hal_nfc_iso15693_poller_init:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, lr}
	ldr	r5, .L20
	ldr	r3, [r5]
	mov	r4, r0
	cbz	r3, .L19
	mov	ip, #2
	.syntax unified
	sukima189:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L19:
	mov	r0, #520
	bl	malloc
	movs	r3, #112
	str	r0, [r5]
	movs	r2, #124
	mov	r0, r4
	movs	r1, #3
	bl	st25r3916_change_reg_bits
	mov	r0, r4
	movs	r2, #56
	movs	r1, #9
	bl	st25r3916_write_reg
	mov	r0, r4
	movs	r2, #136
	movs	r1, #104
	bl	st25r3916_clear_reg_bits
	mov	r0, r4
	pop	{r3, r4, r5, lr}
	b	furi_hal_nfc_iso15693_common_init
.L21:
	.align	2
.L20:
	.word	furi_hal_nfc_iso15693_poller
	.size	furi_hal_nfc_iso15693_poller_init, .-furi_hal_nfc_iso15693_poller_init
	.section	.text.furi_hal_nfc_iso15693_listener_rx.part.0,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	furi_hal_nfc_iso15693_listener_rx.part.0, %function
furi_hal_nfc_iso15693_listener_rx.part.0:
	@ Volatile: function does not return.
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, lr}
	mov	ip, #2
	.syntax unified
	sukima229:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
	.size	furi_hal_nfc_iso15693_listener_rx.part.0, .-furi_hal_nfc_iso15693_listener_rx.part.0
	.thumb_set furi_hal_nfc_iso15693_poller_deinit.part.0,furi_hal_nfc_iso15693_listener_rx.part.0
	.thumb_set furi_hal_nfc_iso15693_listener_deinit.part.0,furi_hal_nfc_iso15693_listener_rx.part.0
	.thumb_set furi_hal_nfc_iso15693_parser_callback.part.0,furi_hal_nfc_iso15693_listener_rx.part.0
	.thumb_set furi_hal_nfc_iso15693_listener_tx.part.0,furi_hal_nfc_iso15693_listener_rx.part.0
	.section	.text.furi_hal_nfc_iso15693_listener_rx,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	furi_hal_nfc_iso15693_listener_rx, %function
furi_hal_nfc_iso15693_listener_rx:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, r6, r7, lr}
	ldr	r7, .L27
	mov	r6, r3
	ldr	r3, [r7]
	mov	r5, r1
	mov	r4, r2
	cbnz	r3, .L24
	bl	furi_hal_nfc_iso15693_listener_rx.part.0
.L24:
	ldr	r0, [r3, #4]
	bl	iso15693_parser_get_data_size_bytes
	cmp	r0, r4
	bhi	.L26
	ldr	r0, [r7]
	mov	r3, r6
	ldr	r0, [r0, #4]
	mov	r2, r4
	mov	r1, r5
	bl	iso15693_parser_get_data
	movs	r0, #0
.L25:
	pop	{r3, r4, r5, r6, r7, pc}
.L26:
	movs	r0, #5
	b	.L25
.L28:
	.align	2
.L27:
	.word	furi_hal_nfc_iso15693_listener
	.size	furi_hal_nfc_iso15693_listener_rx, .-furi_hal_nfc_iso15693_listener_rx
	.section	.text.furi_hal_nfc_iso15693_listener_tx,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	furi_hal_nfc_iso15693_listener_tx, %function
furi_hal_nfc_iso15693_listener_tx:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, lr}
	ldr	r3, .L31
	ldr	r0, [r3]
	cbnz	r0, .L30
	bl	furi_hal_nfc_iso15693_listener_tx.part.0
.L30:
	lsrs	r3, r2, #3
	ldr	r0, [r0]
	mov	r2, r1
	movs	r1, #0
	bl	iso15693_signal_tx
	movs	r0, #0
	pop	{r3, pc}
.L32:
	.align	2
.L31:
	.word	furi_hal_nfc_iso15693_listener
	.size	furi_hal_nfc_iso15693_listener_tx, .-furi_hal_nfc_iso15693_listener_tx
	.section	.text.furi_hal_nfc_iso15693_parser_callback,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	furi_hal_nfc_iso15693_parser_callback, %function
furi_hal_nfc_iso15693_parser_callback:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, lr}
	mov	r3, r0
	mov	r0, r1
	cbnz	r1, .L34
	bl	furi_hal_nfc_iso15693_parser_callback.part.0
.L34:
	cbnz	r3, .L33
	pop	{r3, lr}
	movs	r1, #16
	b	furi_thread_flags_set
.L33:
	pop	{r3, pc}
	.size	furi_hal_nfc_iso15693_parser_callback, .-furi_hal_nfc_iso15693_parser_callback
	.section	.text.furi_hal_nfc_iso15693_listener_deinit,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	furi_hal_nfc_iso15693_listener_deinit, %function
furi_hal_nfc_iso15693_listener_deinit:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, lr}
	ldr	r5, .L39
	ldr	r3, [r5]
	mov	r4, r0
	cbnz	r3, .L37
	bl	furi_hal_nfc_iso15693_listener_deinit.part.0
.L37:
	bl	furi_hal_nfc_init_gpio_isr
	mov	r0, r4
	bl	furi_hal_spi_bus_handle_init
	mov	r0, r4
	movs	r1, #209
	bl	st25r3916_direct_cmd
	ldr	r4, [r5]
	cbnz	r4, .L38
	mov	ip, #2
	.syntax unified
	sukima367:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L38:
	ldr	r0, [r4]
	bl	iso15693_signal_free
	ldr	r0, [r4, #4]
	bl	iso15693_parser_free
	mov	r0, r4
	bl	free
	movs	r0, #0
	str	r0, [r5]
	pop	{r3, r4, r5, pc}
.L40:
	.align	2
.L39:
	.word	furi_hal_nfc_iso15693_listener
	.size	furi_hal_nfc_iso15693_listener_deinit, .-furi_hal_nfc_iso15693_listener_deinit
	.section	.text.furi_hal_nfc_iso15693_poller_deinit,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	furi_hal_nfc_iso15693_poller_deinit, %function
furi_hal_nfc_iso15693_poller_deinit:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	ldr	r4, .L43
	ldr	r0, [r4]
	cbnz	r0, .L42
	bl	furi_hal_nfc_iso15693_poller_deinit.part.0
.L42:
	bl	free
	movs	r0, #0
	str	r0, [r4]
	pop	{r4, pc}
.L44:
	.align	2
.L43:
	.word	furi_hal_nfc_iso15693_poller
	.size	furi_hal_nfc_iso15693_poller_deinit, .-furi_hal_nfc_iso15693_poller_deinit
	.section	.text.furi_hal_nfc_iso15693_poller_rx,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	furi_hal_nfc_iso15693_poller_rx, %function
furi_hal_nfc_iso15693_poller_rx:
	@ args = 0, pretend = 0, frame = 8
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r2, r4, r5, r6, r7, r8, r9, r10, fp, lr}
	mov	r8, r3
	ldr	r3, .L62
	ldr	r4, [r3]
	strd	r1, r2, [sp]
	add	r3, r4, #256
	mov	r2, #256
	mov	r1, r4
	bl	furi_hal_nfc_common_fifo_rx
	mov	r5, r0
	cbnz	r0, .L57
	ldr	r7, [r4, #256]
	add	r9, r4, #260
	mov	r1, r0
	mov	r2, #256
	mov	r0, r9
	bl	memset
	cbnz	r7, .L47
.L48:
	movs	r5, #7
.L57:
	mov	r0, r5
	add	sp, sp, #12
	@ sp needed
	pop	{r4, r5, r6, r7, r8, r9, r10, fp, pc}
.L47:
	ldrb	r3, [r4]	@ zero_extendqisi2
	and	r3, r3, #31
	cmp	r3, #23
	bne	.L48
	cmp	r7, #8
	beq	.L55
	mov	ip, #1
	movs	r6, #5
	subs	r7, r7, #5
	mov	lr, ip
	movw	r10, #257
.L49:
	cmp	r6, r7
	add	r3, ip, #-1
	bcs	.L48
	add	r2, r4, r6, lsr #3
	lsrs	r0, r6, #3
	ldrb	fp, [r2, #1]	@ zero_extendqisi2
	ldrb	r0, [r4, r0]	@ zero_extendqisi2
	and	r1, r6, #7
	rsb	r2, r1, #8
	lsl	r2, fp, r2
	asrs	r0, r0, r1
	orrs	r2, r2, r0
	sxtb	r2, r2
	cmp	r2, #29
	beq	.L50
	and	r2, r2, #3
	cmp	r2, #1
	beq	.L51
	cmp	r2, #2
	bne	.L48
	lsrs	r2, r3, #3
	and	r3, r3, #7
	ldrb	r1, [r9, r2]	@ zero_extendqisi2
	lsl	r3, lr, r3
	orrs	r3, r3, r1
	strb	r3, [r9, r2]
.L51:
	lsr	r3, ip, #3
	cmp	r3, r10
	add	ip, ip, #1
	beq	.L48
	adds	r6, r6, #2
	b	.L49
.L55:
	movs	r5, #6
	b	.L57
.L56:
	movs	r5, #5
	b	.L57
.L50:
	ldr	r1, [sp, #4]
	str	r3, [r4, #516]
	cmp	r1, r3, lsr #3
	lsr	r2, r3, #3
	bcc	.L56
	ldr	r0, [sp]
	mov	r1, r9
	bl	memcpy
	ldr	r3, [r4, #516]
	str	r3, [r8]
	b	.L57
.L63:
	.align	2
.L62:
	.word	furi_hal_nfc_iso15693_poller
	.size	furi_hal_nfc_iso15693_poller_rx, .-furi_hal_nfc_iso15693_poller_rx
	.section	.text.furi_hal_nfc_iso15693_poller_tx,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	furi_hal_nfc_iso15693_poller_tx, %function
furi_hal_nfc_iso15693_poller_tx:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, r6, r7, r8, r9, lr}
	mov	r3, r1
	ldr	r1, .L70
	lsrs	r4, r2, #1
	ldr	r6, [r1]
	adds	r4, r4, #2
	cmp	r4, #256
	add	r1, r6, #260
	bls	.L65
	mov	ip, #2
	.syntax unified
	sukima564:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L65:
	lsrs	r2, r2, #3
	movs	r4, #33
	lsls	r2, r2, #2
	ldr	r9, .L70+4
	strb	r4, [r6, #260]
	add	r8, r2, #1
	movs	r4, #1
	addw	lr, r6, #259
.L66:
	cmp	r4, r8
	beq	.L68
	add	ip, lr, r4
	movs	r7, #0
.L67:
	ldrb	r5, [r3]	@ zero_extendqisi2
	asrs	r5, r5, r7
	and	r5, r5, #3
	adds	r7, r7, #2
	ldrb	r5, [r9, r5]	@ zero_extendqisi2
	strb	r5, [ip, #1]!
	cmp	r7, #8
	bne	.L67
	adds	r4, r4, #4
	adds	r3, r3, #1
	b	.L66
.L68:
	movs	r3, #4
	strb	r3, [r1, r4]
	adds	r2, r2, #2
	lsls	r2, r2, #3
	str	r2, [r6, #516]
	pop	{r3, r4, r5, r6, r7, r8, r9, lr}
	b	furi_hal_nfc_poller_tx_common
.L71:
	.align	2
.L70:
	.word	furi_hal_nfc_iso15693_poller
	.word	bit_patterns_1_out_of_4.0
	.size	furi_hal_nfc_iso15693_poller_tx, .-furi_hal_nfc_iso15693_poller_tx
	.section	.text.furi_hal_nfc_iso15693_listener_tx_sof,"ax",%progbits
	.align	1
	.global	furi_hal_nfc_iso15693_listener_tx_sof
	.syntax unified
	.thumb
	.thumb_func
	.type	furi_hal_nfc_iso15693_listener_tx_sof, %function
furi_hal_nfc_iso15693_listener_tx_sof:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, lr}
	ldr	r3, .L73
	ldr	r3, [r3]
	movs	r1, #0
	ldr	r0, [r3]
	bl	iso15693_signal_tx_sof
	movs	r0, #0
	pop	{r3, pc}
.L74:
	.align	2
.L73:
	.word	furi_hal_nfc_iso15693_listener
	.size	furi_hal_nfc_iso15693_listener_tx_sof, .-furi_hal_nfc_iso15693_listener_tx_sof
	.section	.rodata.bit_patterns_1_out_of_4.0,"a"
	.type	bit_patterns_1_out_of_4.0, %object
	.size	bit_patterns_1_out_of_4.0, 4
bit_patterns_1_out_of_4.0:
	.ascii	"\002\010 \200"
	.global	furi_hal_nfc_iso15693
	.section	.rodata.furi_hal_nfc_iso15693,"a"
	.align	2
	.type	furi_hal_nfc_iso15693, %object
	.size	furi_hal_nfc_iso15693, 60
furi_hal_nfc_iso15693:
	.word	-500
	.word	-1300
	.word	furi_hal_nfc_iso15693_poller_init
	.word	furi_hal_nfc_iso15693_poller_deinit
	.word	furi_hal_nfc_wait_event_common
	.word	furi_hal_nfc_iso15693_poller_tx
	.word	furi_hal_nfc_iso15693_poller_rx
	.word	2850
	.word	furi_hal_nfc_iso15693_listener_init
	.word	furi_hal_nfc_iso15693_listener_deinit
	.word	furi_hal_nfc_iso15693_wait_event
	.word	furi_hal_nfc_iso15693_listener_tx
	.word	furi_hal_nfc_iso15693_listener_rx
	.word	furi_hal_nfc_iso15693_listener_sleep
	.word	furi_hal_nfc_iso15693_listener_sleep
	.section	.bss.furi_hal_nfc_iso15693_poller,"aw",%nobits
	.align	2
	.type	furi_hal_nfc_iso15693_poller, %object
	.size	furi_hal_nfc_iso15693_poller, 4
furi_hal_nfc_iso15693_poller:
	.space	4
	.section	.bss.furi_hal_nfc_iso15693_listener,"aw",%nobits
	.align	2
	.type	furi_hal_nfc_iso15693_listener, %object
	.size	furi_hal_nfc_iso15693_listener, 4
furi_hal_nfc_iso15693_listener:
	.space	4
