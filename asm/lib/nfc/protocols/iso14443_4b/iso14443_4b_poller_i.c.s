@ Main firmware build of lib/nfc/protocols/iso14443_4b/iso14443_4b_poller_i.c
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
	.file	"iso14443_4b_poller_i.c"
	.text
	.section	.text.iso14443_4b_poller_halt,"ax",%progbits
	.align	1
	.global	iso14443_4b_poller_halt
	.syntax unified
	.thumb
	.thumb_func
	.type	iso14443_4b_poller_halt, %function
iso14443_4b_poller_halt:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	mov	r4, r0
	cbnz	r0, .L2
	mov	ip, #2
	.syntax unified
	sukima11:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L2:
	ldr	r0, [r0]
	bl	iso14443_3b_poller_halt
	movs	r0, #0
	strb	r0, [r4, #4]
	pop	{r4, pc}
	.size	iso14443_4b_poller_halt, .-iso14443_4b_poller_halt
	.section	.text.iso14443_4b_poller_send_block,"ax",%progbits
	.align	1
	.global	iso14443_4b_poller_send_block
	.syntax unified
	.thumb
	.thumb_func
	.type	iso14443_4b_poller_send_block, %function
iso14443_4b_poller_send_block:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, lr}
	mov	r6, r1
	mov	r5, r2
	mov	r4, r0
	cbnz	r0, .L4
.L9:
	mov	ip, #2
	.syntax unified
	sukima38:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L4:
	cmp	r1, #0
	beq	.L9
	cmp	r2, #0
	beq	.L9
	ldr	r0, [r0, #16]
	bl	bit_buffer_reset
	ldr	r2, [r4, #16]
	ldr	r0, [r4, #12]
	mov	r1, r6
	bl	iso14443_4_layer_encode_command
	ldrd	r1, r2, [r4, #16]
	ldr	r0, [r4]
	bl	iso14443_3b_poller_send_frame
	cbz	r0, .L7
	pop	{r4, r5, r6, lr}
	b	iso14443_4b_process_error
.L7:
	ldr	r2, [r4, #20]
	ldr	r0, [r4, #12]
	mov	r1, r5
	bl	iso14443_4_layer_decode_response
	eor	r0, r0, #1
	lsls	r0, r0, #1
	and	r0, r0, #254
	pop	{r4, r5, r6, pc}
	.size	iso14443_4b_poller_send_block, .-iso14443_4b_poller_send_block
