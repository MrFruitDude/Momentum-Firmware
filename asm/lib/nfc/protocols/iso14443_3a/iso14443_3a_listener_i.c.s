@ Main firmware build of lib/nfc/protocols/iso14443_3a/iso14443_3a_listener_i.c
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
	.file	"iso14443_3a_listener_i.c"
	.text
	.section	.rodata.iso14443_3a_listener_tx.str1.1,"aMS",%progbits,1
@ Furi log format
.LC0:
	.ascii	"Tx error: %d\000"
.LC1:
	.ascii	"Iso14443_3aListener\000"
	.section	.text.iso14443_3a_listener_tx,"ax",%progbits
	.align	1
	.global	iso14443_3a_listener_tx
	.syntax unified
	.thumb
	.thumb_func
	.type	iso14443_3a_listener_tx, %function
iso14443_3a_listener_tx:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	ldr	r0, [r0]
	bl	nfc_listener_tx
	mov	r4, r0
	cbz	r0, .L2
	mov	r3, r0
	ldr	r2, .L7
	ldr	r1, .L7+4
	movs	r0, #3
	bl	furi_log_print_format
	cmp	r4, #2
	ite	ne
	movne	r4, #5
	moveq	r4, #7
.L2:
	mov	r0, r4
	pop	{r4, pc}
.L8:
	.align	2
.L7:
	.word	.LC0
	.word	.LC1
	.size	iso14443_3a_listener_tx, .-iso14443_3a_listener_tx
	.section	.text.iso14443_3a_listener_tx_with_custom_parity,"ax",%progbits
	.align	1
	.global	iso14443_3a_listener_tx_with_custom_parity
	.syntax unified
	.thumb
	.thumb_func
	.type	iso14443_3a_listener_tx_with_custom_parity, %function
iso14443_3a_listener_tx_with_custom_parity:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	ldr	r0, [r0]
	bl	nfc_iso14443a_listener_tx_custom_parity
	mov	r4, r0
	cbz	r0, .L10
	mov	r3, r0
	ldr	r2, .L15
	ldr	r1, .L15+4
	movs	r0, #3
	bl	furi_log_print_format
	cmp	r4, #2
	ite	ne
	movne	r4, #5
	moveq	r4, #7
.L10:
	mov	r0, r4
	pop	{r4, pc}
.L16:
	.align	2
.L15:
	.word	.LC0
	.word	.LC1
	.size	iso14443_3a_listener_tx_with_custom_parity, .-iso14443_3a_listener_tx_with_custom_parity
	.section	.text.iso14443_3a_listener_send_standard_frame,"ax",%progbits
	.align	1
	.global	iso14443_3a_listener_send_standard_frame
	.syntax unified
	.thumb
	.thumb_func
	.type	iso14443_3a_listener_send_standard_frame, %function
iso14443_3a_listener_send_standard_frame:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	mov	r4, r0
	ldr	r0, [r0, #12]
	bl	bit_buffer_copy
	ldr	r1, [r4, #12]
	movs	r0, #0
	bl	iso14443_crc_append
	ldr	r1, [r4, #12]
	ldr	r0, [r4]
	bl	nfc_listener_tx
	mov	r4, r0
	cbz	r0, .L18
	mov	r3, r0
	ldr	r2, .L23
	ldr	r1, .L23+4
	movs	r0, #3
	bl	furi_log_print_format
	cmp	r4, #2
	ite	ne
	movne	r4, #5
	moveq	r4, #7
.L18:
	mov	r0, r4
	pop	{r4, pc}
.L24:
	.align	2
.L23:
	.word	.LC0
	.word	.LC1
	.size	iso14443_3a_listener_send_standard_frame, .-iso14443_3a_listener_send_standard_frame
