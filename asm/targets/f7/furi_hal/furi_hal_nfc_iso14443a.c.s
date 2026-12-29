@ Main firmware build of targets/f7/furi_hal/furi_hal_nfc_iso14443a.c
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
	.file	"furi_hal_nfc_iso14443a.c"
	.text
	.section	.text.furi_hal_nfc_iso14443a_poller_deinit,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	furi_hal_nfc_iso14443a_poller_deinit, %function
furi_hal_nfc_iso14443a_poller_deinit:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, lr}
	movs	r2, #192
	movs	r3, #0
	movs	r1, #5
	bl	st25r3916_change_reg_bits
	movs	r0, #0
	pop	{r3, pc}
	.size	furi_hal_nfc_iso14443a_poller_deinit, .-furi_hal_nfc_iso14443a_poller_deinit
	.section	.text.furi_hal_nfc_iso14443a_common_init,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	furi_hal_nfc_iso14443a_common_init, %function
furi_hal_nfc_iso14443a_common_init:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	movs	r2, #8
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
	movs	r2, #81
	movs	r1, #76
	bl	st25r3916_write_reg
	mov	r0, r4
	movs	r2, #0
	movs	r1, #77
	bl	st25r3916_write_reg
	movs	r0, #0
	pop	{r4, pc}
	.size	furi_hal_nfc_iso14443a_common_init, .-furi_hal_nfc_iso14443a_common_init
	.section	.text.furi_hal_nfc_iso14443a_poller_init,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	furi_hal_nfc_iso14443a_poller_init, %function
furi_hal_nfc_iso14443a_poller_init:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	movs	r3, #8
	mov	r4, r0
	movs	r2, #124
	movs	r1, #3
	bl	st25r3916_change_reg_bits
	mov	r0, r4
	movs	r3, #64
	movs	r2, #255
	movs	r1, #112
	bl	st25r3916_change_reg_bits
	mov	r0, r4
	movs	r3, #3
	movs	r2, #255
	movs	r1, #113
	bl	st25r3916_change_reg_bits
	mov	r0, r4
	movs	r3, #64
	movs	r2, #255
	movs	r1, #114
	bl	st25r3916_change_reg_bits
	mov	r0, r4
	movs	r3, #3
	movs	r2, #255
	movs	r1, #115
	bl	st25r3916_change_reg_bits
	mov	r0, r4
	pop	{r4, lr}
	b	furi_hal_nfc_iso14443a_common_init
	.size	furi_hal_nfc_iso14443a_poller_init, .-furi_hal_nfc_iso14443a_poller_init
	.section	.text.furi_hal_nfc_iso14443_3a_listener_sleep,"ax",%progbits
	.align	1
	.global	furi_hal_nfc_iso14443_3a_listener_sleep
	.syntax unified
	.thumb
	.thumb_func
	.type	furi_hal_nfc_iso14443_3a_listener_sleep, %function
furi_hal_nfc_iso14443_3a_listener_sleep:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	movs	r2, #1
	mov	r4, r0
	movs	r1, #8
	bl	st25r3916_clear_reg_bits
	mov	r0, r4
	movs	r1, #194
	bl	st25r3916_direct_cmd
	mov	r0, r4
	movs	r1, #206
	bl	st25r3916_direct_cmd
	movs	r0, #0
	pop	{r4, pc}
	.size	furi_hal_nfc_iso14443_3a_listener_sleep, .-furi_hal_nfc_iso14443_3a_listener_sleep
	.section	.text.furi_hal_nfc_iso14443_3a_listener_idle,"ax",%progbits
	.align	1
	.global	furi_hal_nfc_iso14443_3a_listener_idle
	.syntax unified
	.thumb
	.thumb_func
	.type	furi_hal_nfc_iso14443_3a_listener_idle, %function
furi_hal_nfc_iso14443_3a_listener_idle:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	movs	r2, #1
	mov	r4, r0
	movs	r1, #8
	bl	st25r3916_clear_reg_bits
	mov	r0, r4
	movs	r1, #194
	bl	st25r3916_direct_cmd
	mov	r0, r4
	movs	r1, #205
	bl	st25r3916_direct_cmd
	movs	r0, #0
	pop	{r4, pc}
	.size	furi_hal_nfc_iso14443_3a_listener_idle, .-furi_hal_nfc_iso14443_3a_listener_idle
	.section	.text.furi_hal_nfc_iso14443a_listener_deinit,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	furi_hal_nfc_iso14443a_listener_deinit, %function
furi_hal_nfc_iso14443a_listener_deinit:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	ldr	r4, .L11
	ldr	r0, [r4]
	cbz	r0, .L7
	bl	iso14443_3a_signal_free
	movs	r3, #0
	str	r3, [r4]
.L7:
	movs	r0, #0
	pop	{r4, pc}
.L12:
	.align	2
.L11:
	.word	iso14443_3a_signal
	.size	furi_hal_nfc_iso14443a_listener_deinit, .-furi_hal_nfc_iso14443a_listener_deinit
	.section	.text.furi_hal_nfc_iso14443a_listener_init,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	furi_hal_nfc_iso14443a_listener_init, %function
furi_hal_nfc_iso14443a_listener_init:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, lr}
	ldr	r5, .L15
	ldr	r3, [r5]
	mov	r4, r0
	cbz	r3, .L14
	mov	ip, #2
	.syntax unified
	sukima172:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L14:
	ldr	r0, .L15+4
	bl	iso14443_3a_signal_alloc
	movs	r2, #195
	str	r0, [r5]
	movs	r1, #2
	mov	r0, r4
	bl	st25r3916_write_reg
	mov	r0, r4
	movs	r2, #136
	movs	r1, #3
	bl	st25r3916_write_reg
	mov	r0, r4
	movs	r2, #92
	movs	r1, #8
	bl	st25r3916_write_reg
	movs	r2, #2
	mov	r0, r4
	movs	r1, #15
	bl	st25r3916_write_reg
	movs	r1, #194
	mov	r0, r4
	bl	st25r3916_direct_cmd
	mov	r0, r4
	bl	st25r3916_get_irq
	mov	r0, r4
	ldr	r1, .L15+8
	bl	st25r3916_mask_irq
	mov	r0, r4
	movs	r2, #1
	movs	r1, #8
	bl	st25r3916_clear_reg_bits
	mov	r0, r4
	movs	r1, #205
	bl	st25r3916_direct_cmd
	mov	r0, r4
	pop	{r3, r4, r5, lr}
	b	furi_hal_nfc_iso14443a_common_init
.L16:
	.align	2
.L15:
	.word	iso14443_3a_signal
	.word	gpio_spi_r_mosi
	.word	-66082937
	.size	furi_hal_nfc_iso14443a_listener_init, .-furi_hal_nfc_iso14443a_listener_init
	.section	.text.furi_hal_nfc_iso4443a_listener_tx,"ax",%progbits
	.align	1
	.global	furi_hal_nfc_iso4443a_listener_tx
	.syntax unified
	.thumb
	.thumb_func
	.type	furi_hal_nfc_iso4443a_listener_tx, %function
furi_hal_nfc_iso4443a_listener_tx:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	mov	r4, r0
	bl	furi_hal_nfc_common_fifo_tx
	cbnz	r0, .L18
	movs	r2, #10
	movs	r1, #8
	mov	r0, r4
	bl	furi_hal_nfc_event_wait_for_specific_irq
	eor	r0, r0, #1
	lsls	r0, r0, #2
	uxtb	r0, r0
.L18:
	pop	{r4, pc}
	.size	furi_hal_nfc_iso4443a_listener_tx, .-furi_hal_nfc_iso4443a_listener_tx
	.section	.text.furi_hal_nfc_iso14443_3a_listener_wait_event,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	furi_hal_nfc_iso14443_3a_listener_wait_event, %function
furi_hal_nfc_iso14443_3a_listener_wait_event:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	bl	furi_hal_nfc_wait_event_common
	lsls	r2, r0, #24
	itttt	mi
	ldrmi	r3, .L28
	ldrmi	r2, [r3, #4]
	ldrmi	r3, .L28+4
	strmi	r2, [r3]
	lsls	r3, r0, #28
	mov	r4, r0
	bpl	.L21
	ldr	r0, .L28+8
	movs	r2, #1
	movs	r1, #8
	bl	st25r3916_set_reg_bits
.L21:
	mov	r0, r4
	pop	{r4, pc}
.L29:
	.align	2
.L28:
	.word	-536866816
	.word	furi_hal_nfc_iso14443a_listener_rx_end
	.word	furi_hal_spi_bus_handle_nfc
	.size	furi_hal_nfc_iso14443_3a_listener_wait_event, .-furi_hal_nfc_iso14443_3a_listener_wait_event
	.section	.text.furi_hal_nfc_iso14443a_poller_trx_short_frame,"ax",%progbits
	.align	1
	.global	furi_hal_nfc_iso14443a_poller_trx_short_frame
	.syntax unified
	.thumb
	.thumb_func
	.type	furi_hal_nfc_iso14443a_poller_trx_short_frame, %function
furi_hal_nfc_iso14443a_poller_trx_short_frame:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	movs	r2, #128
	mov	r4, r0
	movs	r1, #10
	ldr	r0, .L34
	bl	st25r3916_set_reg_bits
	movs	r3, #0
	ldr	r0, .L34
	movs	r2, #192
	movs	r1, #5
	bl	st25r3916_change_reg_bits
	movs	r1, #35
	ldr	r0, .L34
	movs	r2, #0
	bl	st25r3916_write_reg
	ldr	r0, .L34
	bl	st25r3916_get_irq
	ldr	r1, .L34+4
	ldr	r0, .L34
	bl	st25r3916_mask_irq
	cbnz	r4, .L31
	movs	r1, #198
.L33:
	ldr	r0, .L34
	bl	st25r3916_direct_cmd
	movs	r0, #0
	pop	{r4, pc}
.L31:
	movs	r1, #199
	b	.L33
.L35:
	.align	2
.L34:
	.word	furi_hal_spi_bus_handle_nfc
	.word	-15745145
	.size	furi_hal_nfc_iso14443a_poller_trx_short_frame, .-furi_hal_nfc_iso14443a_poller_trx_short_frame
	.section	.text.furi_hal_nfc_iso14443a_tx_sdd_frame,"ax",%progbits
	.align	1
	.global	furi_hal_nfc_iso14443a_tx_sdd_frame
	.syntax unified
	.thumb
	.thumb_func
	.type	furi_hal_nfc_iso14443a_tx_sdd_frame, %function
furi_hal_nfc_iso14443a_tx_sdd_frame:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	b	furi_hal_nfc_poller_tx
	.size	furi_hal_nfc_iso14443a_tx_sdd_frame, .-furi_hal_nfc_iso14443a_tx_sdd_frame
	.section	.text.furi_hal_nfc_iso14443a_rx_sdd_frame,"ax",%progbits
	.align	1
	.global	furi_hal_nfc_iso14443a_rx_sdd_frame
	.syntax unified
	.thumb
	.thumb_func
	.type	furi_hal_nfc_iso14443a_rx_sdd_frame, %function
furi_hal_nfc_iso14443a_rx_sdd_frame:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	b	furi_hal_nfc_poller_rx
	.size	furi_hal_nfc_iso14443a_rx_sdd_frame, .-furi_hal_nfc_iso14443a_rx_sdd_frame
	.section	.text.furi_hal_nfc_iso14443a_poller_tx_custom_parity,"ax",%progbits
	.align	1
	.global	furi_hal_nfc_iso14443a_poller_tx_custom_parity
	.syntax unified
	.thumb
	.thumb_func
	.type	furi_hal_nfc_iso14443a_poller_tx_custom_parity, %function
furi_hal_nfc_iso14443a_poller_tx_custom_parity:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, lr}
	mov	r5, r1
	mov	r4, r0
	cbnz	r0, .L39
	mov	ip, #2
	.syntax unified
	sukima365:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L39:
	ldr	r0, .L40
	movs	r1, #219
	bl	st25r3916_direct_cmd
	ldr	r0, .L40
	movs	r2, #2
	movs	r1, #18
	bl	st25r3916_clear_reg_bits
	movs	r3, #192
	mov	r2, r3
	movs	r1, #5
	ldr	r0, .L40
	bl	st25r3916_change_reg_bits
	ldr	r0, .L40
	bl	st25r3916_get_irq
	ldr	r1, .L40+4
	ldr	r0, .L40
	bl	st25r3916_mask_irq
	mov	r2, r5
	mov	r1, r4
	ldr	r0, .L40
	bl	st25r3916_write_fifo
	ldr	r0, .L40
	movs	r1, #197
	bl	st25r3916_direct_cmd
	movs	r0, #0
	pop	{r3, r4, r5, pc}
.L41:
	.align	2
.L40:
	.word	furi_hal_spi_bus_handle_nfc
	.word	-15745145
	.size	furi_hal_nfc_iso14443a_poller_tx_custom_parity, .-furi_hal_nfc_iso14443a_poller_tx_custom_parity
	.section	.text.furi_hal_nfc_iso14443a_listener_set_col_res_data,"ax",%progbits
	.align	1
	.global	furi_hal_nfc_iso14443a_listener_set_col_res_data
	.syntax unified
	.thumb
	.thumb_func
	.type	furi_hal_nfc_iso14443a_listener_set_col_res_data, %function
furi_hal_nfc_iso14443a_listener_set_col_res_data:
	@ args = 0, pretend = 0, frame = 16
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r2, r3, r4, r5, r6, r7, r8, lr}
	mov	r6, r1
	mov	r7, r2
	mov	r4, r3
	mov	r8, r0
	cbnz	r0, .L43
.L50:
	mov	ip, #2
	.syntax unified
	sukima421:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L43:
	cmp	r2, #0
	beq	.L50
	cmp	r1, #4
	ite	eq
	moveq	r3, #0
	movne	r3, #16
	ldr	r0, .L51
	movs	r2, #48
	movs	r1, #10
	bl	st25r3916_change_reg_bits
	movs	r5, #0
	mov	r2, r6
	mov	r1, r8
	mov	r0, sp
	str	r5, [sp, #8]
	strd	r5, r5, [sp]
	str	r5, [sp, #11]	@ unaligned
	bl	memcpy
	ldrb	r3, [r7]	@ zero_extendqisi2
	strb	r3, [sp, #10]
	ldrb	r3, [r7, #1]	@ zero_extendqisi2
	strb	r3, [sp, #11]
	cmp	r6, #4
	and	r3, r4, #251
	ite	eq
	moveq	r2, r3
	movne	r2, #4
	strb	r2, [sp, #12]
	ldr	r0, .L51
	strb	r3, [sp, #13]
	movs	r2, #15
	mov	r1, sp
	strb	r3, [sp, #14]
	bl	st25r3916_write_pta_mem
	mov	r0, r5
	add	sp, sp, #16
	@ sp needed
	pop	{r4, r5, r6, r7, r8, pc}
.L52:
	.align	2
.L51:
	.word	furi_hal_spi_bus_handle_nfc
	.size	furi_hal_nfc_iso14443a_listener_set_col_res_data, .-furi_hal_nfc_iso14443a_listener_set_col_res_data
	.section	.text.furi_hal_nfc_iso14443a_listener_tx_custom_parity,"ax",%progbits
	.align	1
	.global	furi_hal_nfc_iso14443a_listener_tx_custom_parity
	.syntax unified
	.thumb
	.thumb_func
	.type	furi_hal_nfc_iso14443a_listener_tx_custom_parity, %function
furi_hal_nfc_iso14443a_listener_tx_custom_parity:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, r6, r7, lr}
	mov	r5, r1
	mov	r6, r2
	mov	r4, r0
	cbnz	r0, .L54
.L60:
	mov	ip, #2
	.syntax unified
	sukima489:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L54:
	cmp	r1, #0
	beq	.L60
	ldr	r7, .L61
	ldr	r3, [r7]
	cmp	r3, #0
	beq	.L60
	bl	furi_hal_cortex_instructions_per_microsecond
	movs	r3, #87
	muls	r0, r3, r0
	ldr	r3, .L61+4
	ldr	r1, .L61+8
	ldr	r2, [r3]
.L57:
	ldr	r3, [r1, #4]
	subs	r3, r3, r2
	cmp	r3, r0
	bcc	.L57
	movs	r1, #220
	ldr	r0, .L61+12
	bl	st25r3916_direct_cmd
	ldr	r0, .L61+12
	bl	furi_hal_spi_bus_handle_deinit
	mov	r1, r4
	ldr	r0, [r7]
	mov	r3, r6
	mov	r2, r5
	bl	iso14443_3a_signal_tx
	ldr	r3, .L61+16
	ldr	r0, .L61+12
	ldr	r2, [r3]
	ldrh	r3, [r3, #4]
	lsls	r3, r3, #16
	str	r3, [r2, #24]
	bl	furi_hal_spi_bus_handle_init
	ldr	r0, .L61+12
	movs	r1, #209
	bl	st25r3916_direct_cmd
	movs	r0, #0
	pop	{r3, r4, r5, r6, r7, pc}
.L62:
	.align	2
.L61:
	.word	iso14443_3a_signal
	.word	furi_hal_nfc_iso14443a_listener_rx_end
	.word	-536866816
	.word	furi_hal_spi_bus_handle_nfc
	.word	gpio_spi_r_mosi
	.size	furi_hal_nfc_iso14443a_listener_tx_custom_parity, .-furi_hal_nfc_iso14443a_listener_tx_custom_parity
	.global	furi_hal_nfc_iso14443a
	.section	.rodata.furi_hal_nfc_iso14443a,"a"
	.align	2
	.type	furi_hal_nfc_iso14443a, %object
	.size	furi_hal_nfc_iso14443a, 60
furi_hal_nfc_iso14443a:
	.word	-500
	.word	-500
	.word	furi_hal_nfc_iso14443a_poller_init
	.word	furi_hal_nfc_iso14443a_poller_deinit
	.word	furi_hal_nfc_wait_event_common
	.word	furi_hal_nfc_poller_tx_common
	.word	furi_hal_nfc_common_fifo_rx
	.word	2147483647
	.word	furi_hal_nfc_iso14443a_listener_init
	.word	furi_hal_nfc_iso14443a_listener_deinit
	.word	furi_hal_nfc_iso14443_3a_listener_wait_event
	.word	furi_hal_nfc_iso4443a_listener_tx
	.word	furi_hal_nfc_common_fifo_rx
	.word	furi_hal_nfc_iso14443_3a_listener_sleep
	.word	furi_hal_nfc_iso14443_3a_listener_idle
	.section	.bss.furi_hal_nfc_iso14443a_listener_rx_end,"aw",%nobits
	.align	2
	.type	furi_hal_nfc_iso14443a_listener_rx_end, %object
	.size	furi_hal_nfc_iso14443a_listener_rx_end, 4
furi_hal_nfc_iso14443a_listener_rx_end:
	.space	4
	.section	.bss.iso14443_3a_signal,"aw",%nobits
	.align	2
	.type	iso14443_3a_signal, %object
	.size	iso14443_3a_signal, 4
iso14443_3a_signal:
	.space	4
