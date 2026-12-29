@ Main firmware build of lib/nfc/protocols/iso14443_4a/iso14443_4a_poller_i.c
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
	.file	"iso14443_4a_poller_i.c"
	.text
	.section	.text.iso14443_4a_poller_halt,"ax",%progbits
	.align	1
	.global	iso14443_4a_poller_halt
	.syntax unified
	.thumb
	.thumb_func
	.type	iso14443_4a_poller_halt, %function
iso14443_4a_poller_halt:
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
	bl	iso14443_3a_poller_halt
	movs	r0, #0
	strb	r0, [r4, #4]
	pop	{r4, pc}
	.size	iso14443_4a_poller_halt, .-iso14443_4a_poller_halt
	.section	.rodata.iso14443_4a_poller_read_ats.str1.1,"aMS",%progbits,1
@ Furi log format
.LC0:
	.ascii	"ATS request failed\000"
.LC1:
	.ascii	"Iso14443_4aPoller\000"
@ Furi log format
.LC2:
	.ascii	"Failed to parse ATS response\000"
	.section	.text.iso14443_4a_poller_read_ats,"ax",%progbits
	.align	1
	.global	iso14443_4a_poller_read_ats
	.syntax unified
	.thumb
	.thumb_func
	.type	iso14443_4a_poller_read_ats, %function
iso14443_4a_poller_read_ats:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, lr}
	mov	r6, r1
	mov	r4, r0
	cbnz	r0, .L4
.L8:
	mov	ip, #2
	.syntax unified
	sukima37:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L4:
	cmp	r1, #0
	beq	.L8
	ldr	r0, [r0, #16]
	bl	bit_buffer_reset
	ldr	r0, [r4, #16]
	movs	r1, #224
	bl	bit_buffer_append_byte
	ldr	r0, [r4, #16]
	movs	r1, #128
	bl	bit_buffer_append_byte
	ldrd	r1, r2, [r4, #16]
	ldr	r0, [r4]
	movw	r3, #40000
	bl	iso14443_3a_poller_send_standard_frame
	mov	r5, r0
	cbz	r0, .L6
	movs	r0, #2
	ldr	r2, .L9
	ldr	r1, .L9+4
	bl	furi_log_print_format
	mov	r0, r5
	pop	{r4, r5, r6, lr}
	b	iso14443_4a_process_error
.L6:
	ldr	r1, [r4, #20]
	mov	r0, r6
	bl	iso14443_4a_ats_parse
	cbnz	r0, .L7
	ldr	r2, .L9+8
	ldr	r1, .L9+4
	movs	r0, #2
	bl	furi_log_print_format
	movs	r5, #2
.L7:
	mov	r0, r5
	pop	{r4, r5, r6, pc}
.L10:
	.align	2
.L9:
	.word	.LC0
	.word	.LC1
	.word	.LC2
	.size	iso14443_4a_poller_read_ats, .-iso14443_4a_poller_read_ats
	.section	.text.iso14443_4a_poller_send_block,"ax",%progbits
	.align	1
	.global	iso14443_4a_poller_send_block
	.syntax unified
	.thumb
	.thumb_func
	.type	iso14443_4a_poller_send_block, %function
iso14443_4a_poller_send_block:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, r6, r7, r8, r9, lr}
	mov	r5, r1
	mov	r6, r2
	mov	r4, r0
	cbnz	r0, .L12
.L26:
	mov	ip, #2
	.syntax unified
	sukima113:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L12:
	cmp	r1, #0
	beq	.L26
	cmp	r2, #0
	beq	.L26
	ldr	r0, [r0, #16]
	bl	bit_buffer_reset
	mov	r1, r5
	ldr	r2, [r4, #16]
	ldr	r0, [r4, #12]
	bl	iso14443_4_layer_encode_command
	ldr	r0, [r4, #8]
	ldr	r5, [r4]
	ldrd	r7, r8, [r4, #16]
	bl	iso14443_4a_get_fwt_fc_max
	mov	r2, r8
	mov	r3, r0
	mov	r1, r7
	mov	r0, r5
.L28:
	bl	iso14443_3a_poller_send_standard_frame
	cbz	r0, .L15
	pop	{r3, r4, r5, r6, r7, r8, r9, lr}
	b	iso14443_4a_process_error
.L15:
	ldr	r0, [r4, #20]
	movs	r1, #242
	bl	bit_buffer_starts_with_byte
	cbz	r0, .L16
	ldr	r0, [r4, #20]
	movs	r1, #1
	bl	bit_buffer_get_byte
	and	r5, r0, #63
	cmp	r5, #59
	bhi	.L20
	ldr	r0, [r4, #16]
	bl	bit_buffer_reset
	movs	r2, #1
	ldrd	r0, r1, [r4, #16]
	bl	bit_buffer_copy_left
	mov	r1, r5
	ldr	r0, [r4, #16]
	bl	bit_buffer_append_byte
	ldr	r0, [r4, #8]
	ldr	r7, [r4]
	ldrd	r8, r9, [r4, #16]
	bl	iso14443_4a_get_fwt_fc_max
	mul	r3, r0, r5
	cmp	r3, #67108864
	it	cc
	movcc	r3, #67108864
	mov	r2, r9
	mov	r1, r8
	mov	r0, r7
	b	.L28
.L16:
	ldr	r2, [r4, #20]
	ldr	r0, [r4, #12]
	mov	r1, r6
	bl	iso14443_4_layer_decode_response
	eor	r0, r0, #1
	lsls	r0, r0, #1
	uxtb	r0, r0
.L17:
	pop	{r3, r4, r5, r6, r7, r8, r9, pc}
.L20:
	movs	r0, #2
	b	.L17
	.size	iso14443_4a_poller_send_block, .-iso14443_4a_poller_send_block
	.section	.text.iso14443_4a_poller_send_chain_block,"ax",%progbits
	.align	1
	.global	iso14443_4a_poller_send_chain_block
	.syntax unified
	.thumb
	.thumb_func
	.type	iso14443_4a_poller_send_chain_block, %function
iso14443_4a_poller_send_chain_block:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, lr}
	mov	r4, r0
	mov	r5, r1
	mov	r6, r2
	ldr	r0, [r0, #12]
	movs	r2, #0
	movs	r1, #1
	bl	iso14443_4_layer_set_i_block
	mov	r2, r6
	mov	r1, r5
	mov	r0, r4
	pop	{r4, r5, r6, lr}
	b	iso14443_4a_poller_send_block
	.size	iso14443_4a_poller_send_chain_block, .-iso14443_4a_poller_send_chain_block
	.section	.text.iso14443_4a_poller_send_receive_ready_block,"ax",%progbits
	.align	1
	.global	iso14443_4a_poller_send_receive_ready_block
	.syntax unified
	.thumb
	.thumb_func
	.type	iso14443_4a_poller_send_receive_ready_block, %function
iso14443_4a_poller_send_receive_ready_block:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, r6, r7, lr}
	mov	r4, r0
	mov	r0, r2
	mov	r5, r2
	mov	r6, r3
	mov	r7, r1
	bl	bit_buffer_get_size_bytes
	subs	r2, r0, #0
	mov	r1, r7
	ldr	r0, [r4, #12]
	it	ne
	movne	r2, #1
	bl	iso14443_4_layer_set_r_block
	mov	r2, r6
	mov	r1, r5
	mov	r0, r4
	pop	{r3, r4, r5, r6, r7, lr}
	b	iso14443_4a_poller_send_block
	.size	iso14443_4a_poller_send_receive_ready_block, .-iso14443_4a_poller_send_receive_ready_block
	.section	.text.iso14443_4a_poller_send_supervisory_block,"ax",%progbits
	.align	1
	.global	iso14443_4a_poller_send_supervisory_block
	.syntax unified
	.thumb
	.thumb_func
	.type	iso14443_4a_poller_send_supervisory_block, %function
iso14443_4a_poller_send_supervisory_block:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, r6, r7, lr}
	mov	r4, r0
	mov	r0, r2
	mov	r5, r2
	mov	r6, r3
	mov	r7, r1
	bl	bit_buffer_get_size_bytes
	subs	r2, r0, #0
	mov	r1, r7
	ldr	r0, [r4, #12]
	it	ne
	movne	r2, #1
	bl	iso14443_4_layer_set_s_block
	mov	r2, r6
	mov	r1, r5
	mov	r0, r4
	pop	{r3, r4, r5, r6, r7, lr}
	b	iso14443_4a_poller_send_block
	.size	iso14443_4a_poller_send_supervisory_block, .-iso14443_4a_poller_send_supervisory_block
	.section	.rodata.iso14443_4a_poller_send_block_pwt_ext.str1.1,"aMS",%progbits,1
@ Furi log format
.LC3:
	.ascii	"Attempt: %u\000"
.LC4:
	.ascii	"RAW RX(%d):\000"
.LC5:
	.ascii	"%02X \000"
.LC6:
	.ascii	"\015\012\000"
	.section	.text.iso14443_4a_poller_send_block_pwt_ext,"ax",%progbits
	.align	1
	.global	iso14443_4a_poller_send_block_pwt_ext
	.syntax unified
	.thumb
	.thumb_func
	.type	iso14443_4a_poller_send_block_pwt_ext, %function
iso14443_4a_poller_send_block_pwt_ext:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, r6, r7, r8, r9, lr}
	mov	r4, r0
	mov	r5, r1
	ldr	r0, [r0, #16]
	mov	r6, r2
	bl	bit_buffer_reset
	mov	r1, r5
	ldr	r2, [r4, #16]
	ldr	r0, [r4, #12]
	bl	iso14443_4_layer_encode_command
	movs	r5, #20
.L33:
	ldr	r0, [r4, #20]
	bl	bit_buffer_reset
	ldr	r0, [r4, #8]
	ldr	r7, [r4]
	ldrd	r8, r9, [r4, #16]
	bl	iso14443_4a_get_fwt_fc_max
	mov	r2, r9
	mov	r3, r0
	mov	r1, r8
	mov	r0, r7
	bl	iso14443_3a_poller_send_standard_frame
	mov	r7, r0
	cbz	r0, .L34
	rsb	r3, r5, #21
	ldr	r2, .L45
	ldr	r1, .L45+4
	ldr	r6, .L45+8
	movs	r0, #6
	bl	furi_log_print_format
	ldr	r0, [r4, #20]
	bl	bit_buffer_get_size_bytes
	ldr	r1, .L45+12
	mov	r2, r0
	movs	r0, #6
	bl	furi_log_print_raw_format
	movs	r5, #0
.L35:
	ldr	r0, [r4, #20]
	bl	bit_buffer_get_size_bytes
	cmp	r0, r5
	bhi	.L36
	movs	r0, #6
	ldr	r1, .L45+16
	bl	furi_log_print_raw_format
	mov	r0, r7
	pop	{r3, r4, r5, r6, r7, r8, r9, lr}
	b	iso14443_4a_process_error
.L36:
	mov	r1, r5
	ldr	r0, [r4, #20]
	bl	bit_buffer_get_byte
	mov	r1, r6
	mov	r2, r0
	movs	r0, #6
	bl	furi_log_print_raw_format
	adds	r5, r5, #1
	b	.L35
.L34:
	ldr	r2, [r4, #20]
	ldr	r0, [r4, #12]
	mov	r1, r6
	bl	iso14443_4_layer_decode_response_pwt_ext
	cmp	r0, #4
	bne	.L37
	subs	r5, r5, #1
	ands	r5, r5, #255
	beq	.L37
	mov	r0, r6
	bl	bit_buffer_get_size_bytes
	cmp	r0, #0
	beq	.L33
	ldr	r0, [r4, #16]
	mov	r1, r6
	bl	bit_buffer_copy
	b	.L33
.L37:
	pop	{r3, r4, r5, r6, r7, r8, r9, pc}
.L46:
	.align	2
.L45:
	.word	.LC3
	.word	.LC1
	.word	.LC5
	.word	.LC4
	.word	.LC6
	.size	iso14443_4a_poller_send_block_pwt_ext, .-iso14443_4a_poller_send_block_pwt_ext
