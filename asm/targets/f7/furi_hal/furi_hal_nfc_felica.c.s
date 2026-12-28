@ Main firmware build of targets/f7/furi_hal/furi_hal_nfc_felica.c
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
	.file	"furi_hal_nfc_felica.c"
	.text
	.section	.text.furi_hal_nfc_felica_poller_deinit,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	furi_hal_nfc_felica_poller_deinit, %function
furi_hal_nfc_felica_poller_deinit:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	movs	r0, #0
	bx	lr
	.size	furi_hal_nfc_felica_poller_deinit, .-furi_hal_nfc_felica_poller_deinit
	.section	.text.furi_hal_nfc_felica_listener_tx,"ax",%progbits
	.align	1
	.global	furi_hal_nfc_felica_listener_tx
	.syntax unified
	.thumb
	.thumb_func
	.type	furi_hal_nfc_felica_listener_tx, %function
furi_hal_nfc_felica_listener_tx:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, lr}
	bl	furi_hal_nfc_common_fifo_tx
	movs	r0, #0
	pop	{r3, pc}
	.size	furi_hal_nfc_felica_listener_tx, .-furi_hal_nfc_felica_listener_tx
	.section	.text.furi_hal_nfc_felica_listener_wait_event,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	furi_hal_nfc_felica_listener_wait_event, %function
furi_hal_nfc_felica_listener_wait_event:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	b	furi_hal_nfc_wait_event_common
	.size	furi_hal_nfc_felica_listener_wait_event, .-furi_hal_nfc_felica_listener_wait_event
	.section	.text.furi_hal_nfc_felica_listener_init,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	furi_hal_nfc_felica_listener_init, %function
furi_hal_nfc_felica_listener_init:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	movs	r1, #193
	mov	r4, r0
	bl	st25r3916_direct_cmd
	mov	r0, r4
	movs	r2, #195
	movs	r1, #2
	bl	st25r3916_write_reg
	mov	r0, r4
	movs	r2, #164
	movs	r1, #3
	bl	st25r3916_write_reg
	movs	r3, #17
	mov	r0, r4
	movs	r2, #51
	movs	r1, #4
	bl	st25r3916_change_reg_bits
	mov	r0, r4
	movs	r2, #19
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
	movs	r2, #240
	movs	r1, #40
	bl	st25r3916_write_reg
	mov	r0, r4
	movs	r2, #84
	movs	r1, #76
	bl	st25r3916_write_reg
	mov	r0, r4
	movs	r2, #0
	movs	r1, #77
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
	movs	r2, #41
	mov	r0, r4
	movs	r1, #8
	bl	st25r3916_write_reg
	mov	r0, r4
	ldr	r1, .L5
	bl	st25r3916_mask_irq
	mov	r0, r4
	movs	r1, #205
	bl	st25r3916_direct_cmd
	movs	r0, #0
	pop	{r4, pc}
.L6:
	.align	2
.L5:
	.word	-66082937
	.size	furi_hal_nfc_felica_listener_init, .-furi_hal_nfc_felica_listener_init
	.section	.text.furi_hal_nfc_felica_poller_init,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	furi_hal_nfc_felica_poller_init, %function
furi_hal_nfc_felica_poller_init:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	movs	r3, #28
	mov	r4, r0
	movs	r2, #124
	movs	r1, #3
	bl	st25r3916_change_reg_bits
	movs	r3, #80
	mov	r0, r4
	movs	r2, #240
	movs	r1, #40
	bl	st25r3916_change_reg_bits
	mov	r0, r4
	movs	r2, #136
	movs	r1, #104
	bl	st25r3916_clear_reg_bits
	movs	r3, #17
	mov	r0, r4
	movs	r2, #51
	movs	r1, #4
	bl	st25r3916_change_reg_bits
	mov	r0, r4
	movs	r2, #19
	movs	r1, #11
	bl	st25r3916_write_reg
	mov	r0, r4
	movs	r2, #88
	movs	r1, #76
	bl	st25r3916_write_reg
	movs	r0, #0
	pop	{r4, pc}
	.size	furi_hal_nfc_felica_poller_init, .-furi_hal_nfc_felica_poller_init
	.section	.text.furi_hal_nfc_felica_listener_sleep,"ax",%progbits
	.align	1
	.global	furi_hal_nfc_felica_listener_sleep
	.syntax unified
	.thumb
	.thumb_func
	.type	furi_hal_nfc_felica_listener_sleep, %function
furi_hal_nfc_felica_listener_sleep:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	movs	r0, #0
	bx	lr
	.size	furi_hal_nfc_felica_listener_sleep, .-furi_hal_nfc_felica_listener_sleep
	.section	.text.furi_hal_nfc_felica_listener_idle,"ax",%progbits
	.align	1
	.global	furi_hal_nfc_felica_listener_idle
	.syntax unified
	.thumb
	.thumb_func
	.type	furi_hal_nfc_felica_listener_idle, %function
furi_hal_nfc_felica_listener_idle:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	movs	r0, #0
	bx	lr
	.size	furi_hal_nfc_felica_listener_idle, .-furi_hal_nfc_felica_listener_idle
	.section	.text.furi_hal_nfc_felica_listener_deinit,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	furi_hal_nfc_felica_listener_deinit, %function
furi_hal_nfc_felica_listener_deinit:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	movs	r0, #0
	bx	lr
	.size	furi_hal_nfc_felica_listener_deinit, .-furi_hal_nfc_felica_listener_deinit
	.section	.text.furi_hal_nfc_felica_listener_set_sensf_res_data,"ax",%progbits
	.align	1
	.global	furi_hal_nfc_felica_listener_set_sensf_res_data
	.syntax unified
	.thumb
	.thumb_func
	.type	furi_hal_nfc_felica_listener_set_sensf_res_data, %function
furi_hal_nfc_felica_listener_set_sensf_res_data:
	@ args = 4, pretend = 0, frame = 24
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	sub	sp, sp, #24
	cbnz	r0, .L12
.L17:
	mov	ip, #2
	.syntax unified
	sukima197:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L12:
	cmp	r2, #0
	beq	.L17
	cmp	r1, #8
	bne	.L17
	cmp	r3, #8
	bne	.L17
	ldrh	r3, [sp, #32]
	strh	r3, [sp]	@ movhi
	movs	r3, #1
	strb	r3, [sp, #2]
	mvn	r3, #124
	strb	r3, [sp, #20]
	ldr	r3, [r0]	@ unaligned
	str	r3, [sp, #3]	@ unaligned
	ldr	r3, [r0, #4]	@ unaligned
	str	r3, [sp, #7]	@ unaligned
	ldr	r3, [r2]	@ unaligned
	str	r3, [sp, #11]	@ unaligned
	movs	r4, #0
	ldr	r3, [r2, #4]	@ unaligned
	ldr	r0, .L18
	strb	r4, [sp, #19]
	movs	r2, #21
	mov	r1, sp
	str	r3, [sp, #15]	@ unaligned
	bl	st25r3916_write_ptf_mem
	mov	r0, r4
	add	sp, sp, #24
	@ sp needed
	pop	{r4, pc}
.L19:
	.align	2
.L18:
	.word	furi_hal_spi_bus_handle_nfc
	.size	furi_hal_nfc_felica_listener_set_sensf_res_data, .-furi_hal_nfc_felica_listener_set_sensf_res_data
	.global	furi_hal_nfc_felica
	.section	.rodata.furi_hal_nfc_felica,"a"
	.align	2
	.type	furi_hal_nfc_felica, %object
	.size	furi_hal_nfc_felica, 60
furi_hal_nfc_felica:
	.word	-500
	.word	-500
	.word	furi_hal_nfc_felica_poller_init
	.word	furi_hal_nfc_felica_poller_deinit
	.word	furi_hal_nfc_wait_event_common
	.word	furi_hal_nfc_poller_tx_common
	.word	furi_hal_nfc_common_fifo_rx
	.word	0
	.word	furi_hal_nfc_felica_listener_init
	.word	furi_hal_nfc_felica_listener_deinit
	.word	furi_hal_nfc_felica_listener_wait_event
	.word	furi_hal_nfc_felica_listener_tx
	.word	furi_hal_nfc_common_fifo_rx
	.word	furi_hal_nfc_felica_listener_sleep
	.word	furi_hal_nfc_felica_listener_idle
