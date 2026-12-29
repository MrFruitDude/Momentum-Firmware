@ Main firmware build of lib/nfc/protocols/iso14443_3b/iso14443_3b_poller_i.c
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
	.file	"iso14443_3b_poller_i.c"
	.text
	.section	.text.iso14443_3b_poller_frame_exchange,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	iso14443_3b_poller_frame_exchange, %function
iso14443_3b_poller_frame_exchange:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, r6, r7, lr}
	mov	r4, r0
	mov	r0, r1
	mov	r6, r2
	mov	r7, r3
	mov	r5, r1
	bl	bit_buffer_get_size_bytes
	ldr	r0, [r4, #12]
	bl	bit_buffer_get_capacity_bytes
	mov	r1, r5
	ldr	r0, [r4, #12]
	bl	bit_buffer_copy
	ldr	r1, [r4, #12]
	movs	r0, #1
	bl	iso14443_crc_append
	ldrd	r1, r2, [r4, #12]
	ldr	r0, [r4]
	mov	r3, r7
	bl	nfc_poller_trx
	mov	r5, r0
	cbz	r0, .L2
	cmp	r0, #2
	ite	ne
	movne	r5, #1
	moveq	r5, #7
.L3:
	mov	r0, r5
	pop	{r3, r4, r5, r6, r7, pc}
.L2:
	ldr	r1, [r4, #16]
	mov	r0, r6
	bl	bit_buffer_copy
	ldr	r1, [r4, #16]
	movs	r0, #1
	bl	iso14443_crc_check
	cbz	r0, .L5
	mov	r0, r6
	bl	iso14443_crc_trim
	b	.L3
.L5:
	movs	r5, #6
	b	.L3
	.size	iso14443_3b_poller_frame_exchange, .-iso14443_3b_poller_frame_exchange
	.section	.rodata.iso14443_3b_poller_activate.str1.1,"aMS",%progbits,1
@ Furi log format
.LC0:
	.ascii	"Unexpected REQB response\000"
.LC1:
	.ascii	"Iso14443_3bPoller\000"
@ Furi log format
.LC2:
	.ascii	"Unexpected ATTRIB response length: %zu\000"
@ Furi log format
.LC3:
	.ascii	"Incorrect CID in ATTRIB response: %02X\000"
	.section	.text.iso14443_3b_poller_activate,"ax",%progbits
	.align	1
	.global	iso14443_3b_poller_activate
	.syntax unified
	.thumb
	.thumb_func
	.type	iso14443_3b_poller_activate, %function
iso14443_3b_poller_activate:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, r8, lr}
	mov	r8, r1
	mov	r4, r0
	cbnz	r0, .L7
.L21:
	mov	ip, #2
	.syntax unified
	sukima72:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L7:
	ldr	r3, [r0]
	cmp	r3, #0
	beq	.L21
	cmp	r1, #0
	beq	.L21
	mov	r0, r1
	movs	r7, #1
	bl	iso14443_3b_reset
	ldr	r0, [r4, #12]
	strb	r7, [r4, #4]
	bl	bit_buffer_reset
	ldr	r0, [r4, #16]
	bl	bit_buffer_reset
	ldr	r0, [r4, #12]
	movs	r1, #5
	bl	bit_buffer_append_byte
	ldr	r0, [r4, #12]
	movs	r1, #0
	bl	bit_buffer_append_byte
	ldr	r0, [r4, #12]
	movs	r1, #8
	bl	bit_buffer_append_byte
	ldrd	r1, r2, [r4, #12]
	movw	r3, #9000
	mov	r0, r4
	bl	iso14443_3b_poller_frame_exchange
	mov	r5, r0
	cmp	r0, #0
	bne	.L13
	ldr	r0, [r4, #16]
	bl	bit_buffer_get_size_bytes
	cmp	r0, #12
	beq	.L11
	ldr	r2, .L22
	ldr	r1, .L22+4
	movs	r0, #5
	bl	furi_log_print_format
	movs	r3, #2
.L19:
	movs	r5, #4
.L10:
	strb	r3, [r4, #4]
	mov	r0, r5
	pop	{r4, r5, r6, r7, r8, pc}
.L11:
	movs	r6, #3
	ldr	r0, [r4, #16]
	strb	r6, [r4, #4]
	bl	bit_buffer_get_data
	ldr	r3, [r0, #1]	@ unaligned
	str	r3, [r8]	@ unaligned
	ldr	r3, [r0, #5]	@ unaligned
	str	r3, [r8, #4]	@ unaligned
	ldrh	r3, [r0, #9]	@ unaligned
	strh	r3, [r8, #8]	@ unaligned
	ldrb	r3, [r0, #11]	@ zero_extendqisi2
	strb	r3, [r8, #10]
	ldr	r0, [r4, #12]
	bl	bit_buffer_reset
	ldr	r0, [r4, #16]
	bl	bit_buffer_reset
	ldr	r0, [r4, #12]
	movs	r1, #29
	bl	bit_buffer_append_byte
	movs	r2, #4
	ldr	r0, [r4, #12]
	mov	r1, r8
	bl	bit_buffer_append_bytes
	mov	r1, r5
	ldr	r0, [r4, #12]
	bl	bit_buffer_append_byte
	ldr	r0, [r4, #12]
	movs	r1, #8
	bl	bit_buffer_append_byte
	mov	r1, r7
	ldr	r0, [r4, #12]
	bl	bit_buffer_append_byte
	mov	r1, r5
	ldr	r0, [r4, #12]
	bl	bit_buffer_append_byte
	mov	r0, r8
	ldrd	r5, r7, [r4, #12]
	bl	iso14443_3b_get_fwt_fc_max
	mov	r1, r5
	mov	r3, r0
	mov	r2, r7
	mov	r0, r4
	bl	iso14443_3b_poller_frame_exchange
	mov	r5, r0
	cbnz	r0, .L14
	ldr	r0, [r4, #16]
	bl	bit_buffer_get_size_bytes
	cmp	r0, #1
	beq	.L12
	ldr	r0, [r4, #16]
	bl	bit_buffer_get_size_bytes
	ldr	r2, .L22+8
	ldr	r1, .L22+4
	mov	r3, r0
	mov	r0, r6
	bl	furi_log_print_format
.L12:
	ldr	r0, [r4, #16]
	movs	r1, #0
	bl	bit_buffer_get_byte
	ands	r5, r0, #127
	mov	r3, r0
	beq	.L15
	ldr	r2, .L22+12
	ldr	r1, .L22+4
	movs	r0, #5
	bl	furi_log_print_format
	movs	r3, #4
	b	.L19
.L13:
	movs	r3, #2
	b	.L10
.L14:
	movs	r3, #4
	b	.L10
.L15:
	movs	r3, #5
	b	.L10
.L23:
	.align	2
.L22:
	.word	.LC0
	.word	.LC1
	.word	.LC2
	.word	.LC3
	.size	iso14443_3b_poller_activate, .-iso14443_3b_poller_activate
	.section	.text.iso14443_3b_poller_halt,"ax",%progbits
	.align	1
	.global	iso14443_3b_poller_halt
	.syntax unified
	.thumb
	.thumb_func
	.type	iso14443_3b_poller_halt, %function
iso14443_3b_poller_halt:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, lr}
	mov	r4, r0
	cbnz	r0, .L25
	mov	ip, #2
	.syntax unified
	sukima250:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L25:
	ldr	r0, [r0, #12]
	bl	bit_buffer_reset
	ldr	r0, [r4, #16]
	bl	bit_buffer_reset
	ldr	r0, [r4, #12]
	movs	r1, #80
	bl	bit_buffer_append_byte
	ldrd	r1, r0, [r4, #8]
	movs	r2, #4
	bl	bit_buffer_append_bytes
	ldrd	r1, r2, [r4, #12]
	movw	r3, #9000
	mov	r0, r4
	bl	iso14443_3b_poller_frame_exchange
	mov	r5, r0
	cbnz	r0, .L26
	ldr	r0, [r4, #16]
	bl	bit_buffer_get_size_bytes
	cmp	r0, #1
	beq	.L27
.L28:
	movs	r5, #4
.L26:
	mov	r0, r5
	pop	{r3, r4, r5, pc}
.L27:
	mov	r1, r5
	ldr	r0, [r4, #16]
	bl	bit_buffer_get_byte
	mov	r5, r0
	cmp	r0, #0
	bne	.L28
	strb	r0, [r4, #4]
	b	.L26
	.size	iso14443_3b_poller_halt, .-iso14443_3b_poller_halt
	.section	.text.iso14443_3b_poller_send_frame,"ax",%progbits
	.align	1
	.global	iso14443_3b_poller_send_frame
	.syntax unified
	.thumb
	.thumb_func
	.type	iso14443_3b_poller_send_frame, %function
iso14443_3b_poller_send_frame:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, lr}
	mov	r5, r1
	mov	r6, r2
	mov	r4, r0
	cbnz	r0, .L30
.L39:
	mov	ip, #2
	.syntax unified
	sukima314:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L30:
	cmp	r1, #0
	beq	.L39
	cmp	r2, #0
	beq	.L39
	ldrb	r1, [r0, #4]	@ zero_extendqisi2
	cbz	r1, .L33
.L34:
	ldr	r0, [r4, #8]
	bl	iso14443_3b_get_fwt_fc_max
	mov	r2, r6
	mov	r3, r0
	mov	r1, r5
	mov	r0, r4
	pop	{r4, r5, r6, lr}
	b	iso14443_3b_poller_frame_exchange
.L33:
	bl	iso14443_3b_poller_activate
	cmp	r0, #0
	beq	.L34
	pop	{r4, r5, r6, pc}
	.size	iso14443_3b_poller_send_frame, .-iso14443_3b_poller_send_frame
