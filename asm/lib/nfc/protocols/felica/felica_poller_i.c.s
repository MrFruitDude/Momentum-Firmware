@ Main firmware build of lib/nfc/protocols/felica/felica_poller_i.c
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
	.file	"felica_poller_i.c"
	.text
	.section	.text.felica_poller_prepare_tx_buffer,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	felica_poller_prepare_tx_buffer, %function
felica_poller_prepare_tx_buffer:
	@ args = 12, pretend = 0, frame = 24
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, lr}
	sub	sp, sp, #28
	ldr	r6, [r0, #428]
	strb	r1, [sp, #8]
	mov	r5, r0
	ldmia	r6!, {r0, r1}
	strh	r2, [sp, #18]	@ movhi
	movs	r2, #0
	strd	r2, r2, [sp]
	str	r1, [sp, #13]	@ unaligned
	ldr	r4, [sp, #48]
	ldrb	r7, [sp, #52]	@ zero_extendqisi2
	str	r0, [sp, #9]	@ unaligned
	movs	r1, #1
	strb	r1, [sp, #17]
	strb	r3, [sp, #20]
.L2:
	uxtb	r1, r2
	cmp	r3, r1
	bhi	.L3
	lsls	r3, r3, #1
	uxtb	r4, r3
	add	r6, r4, r7, lsl #4
	adds	r6, r6, #14
	ldr	r0, [r5, #432]
	uxtb	r6, r6
	bl	bit_buffer_reset
	ldr	r0, [r5, #432]
	mov	r1, r6
	bl	bit_buffer_append_byte
	ldr	r0, [r5, #432]
	movs	r2, #13
	add	r1, sp, #8
	bl	bit_buffer_append_bytes
	ldr	r0, [r5, #432]
	mov	r2, r4
	mov	r1, sp
	bl	bit_buffer_append_bytes
	cbz	r7, .L1
	ldr	r1, [sp, #56]
	ldr	r0, [r5, #432]
	lsls	r2, r7, #4
	bl	bit_buffer_append_bytes
.L1:
	add	sp, sp, #28
	@ sp needed
	pop	{r4, r5, r6, r7, pc}
.L3:
	add	r1, sp, #24
	add	r0, r1, r2, lsl #1
	ldrb	r1, [r0, #-24]	@ zero_extendqisi2
	orr	r1, r1, #128
	strb	r1, [r0, #-24]
	add	r1, sp, r2, lsl #1
	ldrb	r0, [r4, r2]	@ zero_extendqisi2
	strb	r0, [r1, #1]
	adds	r2, r2, #1
	b	.L2
	.size	felica_poller_prepare_tx_buffer, .-felica_poller_prepare_tx_buffer
	.section	.text.felica_poller_frame_exchange,"ax",%progbits
	.align	1
	.global	felica_poller_frame_exchange
	.syntax unified
	.thumb
	.thumb_func
	.type	felica_poller_frame_exchange, %function
felica_poller_frame_exchange:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, lr}
	mov	r4, r0
	mov	r0, r1
	mov	r5, r3
	mov	r6, r2
	bl	bit_buffer_get_size_bytes
	ldr	r0, [r4, #432]
	bl	bit_buffer_get_capacity_bytes
	ldr	r0, [r4, #432]
	bl	felica_crc_append
	mov	r3, r5
	ldrd	r1, r2, [r4, #432]
	ldr	r0, [r4]
	bl	nfc_poller_trx
	mov	r5, r0
	cbz	r0, .L9
	cmp	r0, #2
	ite	ne
	movne	r5, #1
	moveq	r5, #8
.L10:
	mov	r0, r5
	pop	{r4, r5, r6, pc}
.L9:
	mov	r0, r6
	ldr	r1, [r4, #436]
	bl	bit_buffer_copy
	ldr	r0, [r4, #436]
	bl	felica_crc_check
	cbz	r0, .L12
	mov	r0, r6
	bl	felica_crc_trim
	b	.L10
.L12:
	movs	r5, #6
	b	.L10
	.size	felica_poller_frame_exchange, .-felica_poller_frame_exchange
	.section	.text.felica_poller_polling,"ax",%progbits
	.align	1
	.global	felica_poller_polling
	.syntax unified
	.thumb
	.thumb_func
	.type	felica_poller_polling, %function
felica_poller_polling:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, lr}
	mov	r4, r0
	mov	r5, r1
	ldr	r0, [r0, #432]
	movs	r1, #2
	mov	r6, r2
	bl	bit_buffer_set_size_bytes
	ldr	r0, [r4, #432]
	movs	r2, #6
	movs	r1, #0
	bl	bit_buffer_set_byte
	ldr	r0, [r4, #432]
	movs	r2, #0
	movs	r1, #1
	bl	bit_buffer_set_byte
	mov	r1, r5
	ldr	r0, [r4, #432]
	movs	r2, #4
	bl	bit_buffer_append_bytes
	ldrd	r1, r2, [r4, #432]
	ldr	r3, .L17
	mov	r0, r4
	bl	felica_poller_frame_exchange
	mov	r5, r0
	cbnz	r0, .L14
	ldr	r0, [r4, #436]
	movs	r1, #1
	bl	bit_buffer_get_byte
	cmp	r0, #1
	beq	.L15
.L16:
	movs	r5, #7
.L14:
	mov	r0, r5
	pop	{r4, r5, r6, pc}
.L15:
	ldr	r0, [r4, #436]
	bl	bit_buffer_get_size_bytes
	cmp	r0, #16
	bls	.L16
	ldr	r0, [r4, #436]
	mov	r1, r6
	movs	r3, #8
	movs	r2, #2
	bl	bit_buffer_write_bytes_mid
	movs	r3, #8
	ldr	r0, [r4, #436]
	movs	r2, #10
	adds	r1, r6, r3
	bl	bit_buffer_write_bytes_mid
	b	.L14
.L18:
	.align	2
.L17:
	.word	200000
	.size	felica_poller_polling, .-felica_poller_polling
	.section	.text.felica_poller_read_blocks,"ax",%progbits
	.align	1
	.global	felica_poller_read_blocks
	.syntax unified
	.thumb
	.thumb_func
	.type	felica_poller_read_blocks, %function
felica_poller_read_blocks:
	@ args = 4, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, lr}
	sub	sp, sp, #20
	mov	r4, r0
	mov	r5, r2
	mov	r2, r3
	movs	r3, #0
	strd	r3, r3, [sp, #4]
	str	r5, [sp]
	mov	r3, r1
	movs	r1, #6
	bl	felica_poller_prepare_tx_buffer
	ldr	r0, [r4, #436]
	bl	bit_buffer_reset
	ldrd	r1, r2, [r4, #432]
	ldr	r3, .L21
	mov	r0, r4
	bl	felica_poller_frame_exchange
	mov	r5, r0
	cbnz	r0, .L20
	ldr	r0, [r4, #436]
	bl	bit_buffer_get_data
	ldr	r3, [sp, #32]
	str	r0, [r3]
.L20:
	mov	r0, r5
	add	sp, sp, #20
	@ sp needed
	pop	{r4, r5, pc}
.L22:
	.align	2
.L21:
	.word	200000
	.size	felica_poller_read_blocks, .-felica_poller_read_blocks
	.section	.text.felica_poller_write_blocks,"ax",%progbits
	.align	1
	.global	felica_poller_write_blocks
	.syntax unified
	.thumb
	.thumb_func
	.type	felica_poller_write_blocks, %function
felica_poller_write_blocks:
	@ args = 4, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, lr}
	sub	sp, sp, #20
	mov	r4, r0
	strd	r1, r3, [sp, #4]
	str	r2, [sp]
	mov	r3, r1
	movs	r2, #9
	movs	r1, #8
	bl	felica_poller_prepare_tx_buffer
	ldr	r0, [r4, #436]
	bl	bit_buffer_reset
	ldrd	r1, r2, [r4, #432]
	ldr	r3, .L25
	mov	r0, r4
	bl	felica_poller_frame_exchange
	mov	r5, r0
	cbnz	r0, .L24
	ldr	r0, [r4, #436]
	bl	bit_buffer_get_data
	ldr	r3, [sp, #32]
	str	r0, [r3]
.L24:
	mov	r0, r5
	add	sp, sp, #20
	@ sp needed
	pop	{r4, r5, pc}
.L26:
	.align	2
.L25:
	.word	200000
	.size	felica_poller_write_blocks, .-felica_poller_write_blocks
	.section	.rodata.felica_poller_activate.str1.1,"aMS",%progbits,1
@ Furi log format
.LC0:
	.ascii	"Activation failed error: %d\000"
.LC1:
	.ascii	"FelicaPoller\000"
	.section	.text.felica_poller_activate,"ax",%progbits
	.align	1
	.global	felica_poller_activate
	.syntax unified
	.thumb
	.thumb_func
	.type	felica_poller_activate, %function
felica_poller_activate:
	@ args = 0, pretend = 0, frame = 24
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, lr}
	mov	r5, r0
	sub	sp, sp, #28
	ldr	r0, [r0, #432]
	mov	r4, r1
	add	r7, sp, #4
	bl	bit_buffer_reset
	ldr	r0, [r5, #436]
	bl	bit_buffer_reset
	movw	r3, #65535
	movs	r2, #18
	movs	r1, #0
	mov	r0, r7
	str	r3, [sp]
	bl	memset
	mov	r2, r7
	mov	r1, sp
	mov	r0, r5
	bl	felica_poller_polling
	mov	r6, r0
	cbz	r0, .L28
	mov	r3, r0
	ldr	r2, .L30
	ldr	r1, .L30+4
	movs	r0, #6
	bl	furi_log_print_format
.L29:
	mov	r0, r6
	add	sp, sp, #28
	@ sp needed
	pop	{r4, r5, r6, r7, pc}
.L28:
	ldm	r7, {r0, r1}
	stm	r4, {r0, r1}
	ldrd	r0, r1, [sp, #12]
	adds	r4, r4, #8
	movs	r3, #1
	stm	r4, {r0, r1}
	strb	r3, [r5, #4]
	b	.L29
.L31:
	.align	2
.L30:
	.word	.LC0
	.word	.LC1
	.size	felica_poller_activate, .-felica_poller_activate
	.section	.rodata.felica_poller_list_service_by_cursor.str1.1,"aMS",%progbits,1
@ Furi log format
.LC2:
	.ascii	"List service by cursor failed with erro"
	.ascii	"r: %d\000"
	.section	.text.felica_poller_list_service_by_cursor,"ax",%progbits
	.align	1
	.global	felica_poller_list_service_by_cursor
	.syntax unified
	.thumb
	.thumb_func
	.type	felica_poller_list_service_by_cursor, %function
felica_poller_list_service_by_cursor:
	@ args = 0, pretend = 0, frame = 16
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r2, r3, r4, r5, r6, lr}
	ldr	r3, [r0, #428]
	strh	r1, [sp]	@ movhi
	mov	r4, r0
	ldmia	r3!, {r0, r1}
	movw	r3, #2572
	str	r0, [sp, #6]	@ unaligned
	ldr	r0, [r4, #432]
	strh	r3, [sp, #4]	@ movhi
	mov	r6, r2
	str	r1, [sp, #10]	@ unaligned
	bl	bit_buffer_reset
	ldr	r0, [r4, #432]
	movs	r2, #10
	add	r1, sp, #4
	bl	bit_buffer_append_bytes
	movs	r2, #2
	mov	r1, sp
	ldr	r0, [r4, #432]
	bl	bit_buffer_append_bytes
	ldr	r0, [r4, #436]
	bl	bit_buffer_reset
	ldrd	r1, r2, [r4, #432]
	ldr	r3, .L36
	mov	r0, r4
	bl	felica_poller_frame_exchange
	mov	r5, r0
	cbz	r0, .L33
	mov	r3, r0
	ldr	r2, .L36+4
	ldr	r1, .L36+8
	movs	r0, #2
	bl	furi_log_print_format
.L34:
	mov	r0, r5
	add	sp, sp, #16
	@ sp needed
	pop	{r4, r5, r6, pc}
.L33:
	ldr	r0, [r4, #436]
	bl	bit_buffer_get_size_bytes
	cmp	r0, #11
	bls	.L35
	ldr	r0, [r4, #436]
	bl	bit_buffer_get_data
	str	r0, [r6]
	b	.L34
.L35:
	movs	r5, #7
	b	.L34
.L37:
	.align	2
.L36:
	.word	200000
	.word	.LC2
	.word	.LC1
	.size	felica_poller_list_service_by_cursor, .-felica_poller_list_service_by_cursor
	.section	.rodata.felica_poller_list_system_code.str1.1,"aMS",%progbits,1
@ Furi log format
.LC3:
	.ascii	"Request system code failed with error: "
	.ascii	"%d\000"
	.section	.text.felica_poller_list_system_code,"ax",%progbits
	.align	1
	.global	felica_poller_list_system_code
	.syntax unified
	.thumb
	.thumb_func
	.type	felica_poller_list_system_code, %function
felica_poller_list_system_code:
	@ args = 0, pretend = 0, frame = 16
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r2, r3, r4, r5, r6, lr}
	ldr	r3, [r0, #428]
	mov	r4, r0
	mov	r6, r1
	ldmia	r3!, {r0, r1}
	movw	r3, #3082
	str	r0, [sp, #6]	@ unaligned
	ldr	r0, [r4, #432]
	strh	r3, [sp, #4]	@ movhi
	str	r1, [sp, #10]	@ unaligned
	bl	bit_buffer_reset
	movs	r2, #10
	add	r1, sp, #4
	ldr	r0, [r4, #432]
	bl	bit_buffer_append_bytes
	ldr	r0, [r4, #436]
	bl	bit_buffer_reset
	ldrd	r1, r2, [r4, #432]
	ldr	r3, .L42
	mov	r0, r4
	bl	felica_poller_frame_exchange
	mov	r5, r0
	cbz	r0, .L39
	mov	r3, r0
	ldr	r2, .L42+4
	ldr	r1, .L42+8
	movs	r0, #2
	bl	furi_log_print_format
.L40:
	mov	r0, r5
	add	sp, sp, #16
	@ sp needed
	pop	{r4, r5, r6, pc}
.L39:
	ldr	r0, [r4, #436]
	bl	bit_buffer_get_size_bytes
	cmp	r0, #12
	bls	.L41
	ldr	r0, [r4, #436]
	bl	bit_buffer_get_data
	str	r0, [r6]
	b	.L40
.L41:
	movs	r5, #7
	b	.L40
.L43:
	.align	2
.L42:
	.word	200000
	.word	.LC3
	.word	.LC1
	.size	felica_poller_list_system_code, .-felica_poller_list_system_code
