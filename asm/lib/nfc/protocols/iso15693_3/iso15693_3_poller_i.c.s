@ Main firmware build of lib/nfc/protocols/iso15693_3/iso15693_3_poller_i.c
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
	.file	"iso15693_3_poller_i.c"
	.text
	.section	.text.iso15693_3_poller_send_frame,"ax",%progbits
	.align	1
	.global	iso15693_3_poller_send_frame
	.syntax unified
	.thumb
	.thumb_func
	.type	iso15693_3_poller_send_frame, %function
iso15693_3_poller_send_frame:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, r8, lr}
	mov	r4, r0
	mov	r6, r2
	mov	r7, r3
	mov	r5, r1
	cbnz	r1, .L2
.L9:
	mov	ip, #2
	.syntax unified
	sukima15:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L2:
	cmp	r2, #0
	beq	.L9
	mov	r0, r1
	bl	bit_buffer_get_size_bytes
	mov	r8, r0
	ldr	r0, [r4, #12]
	bl	bit_buffer_get_capacity_bytes
	subs	r3, r0, #2
	cmp	r8, r3
	bhi	.L6
	mov	r1, r5
	ldr	r0, [r4, #12]
	bl	bit_buffer_copy
	ldr	r1, [r4, #12]
	movs	r0, #0
	bl	iso13239_crc_append
	ldrd	r1, r2, [r4, #12]
	ldr	r0, [r4]
	mov	r3, r7
	bl	nfc_poller_trx
	mov	r5, r0
	cbz	r0, .L5
	cmp	r0, #2
	ite	ne
	movne	r5, #1
	moveq	r5, #6
.L4:
	mov	r0, r5
	pop	{r4, r5, r6, r7, r8, pc}
.L5:
	ldr	r1, [r4, #16]
	bl	iso13239_crc_check
	cbz	r0, .L8
	ldr	r0, [r4, #16]
	bl	iso13239_crc_trim
	ldr	r1, [r4, #16]
	mov	r0, r6
	bl	bit_buffer_copy
	b	.L4
.L6:
	movs	r5, #3
	b	.L4
.L8:
	movs	r5, #5
	b	.L4
	.size	iso15693_3_poller_send_frame, .-iso15693_3_poller_send_frame
	.section	.text.iso15693_3_poller_inventory,"ax",%progbits
	.align	1
	.global	iso15693_3_poller_inventory
	.syntax unified
	.thumb
	.thumb_func
	.type	iso15693_3_poller_inventory, %function
iso15693_3_poller_inventory:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, lr}
	mov	r4, r0
	ldr	r0, [r0, #12]
	mov	r5, r1
	bl	bit_buffer_reset
	ldr	r0, [r4, #16]
	bl	bit_buffer_reset
	ldr	r0, [r4, #12]
	movs	r1, #38
	bl	bit_buffer_append_byte
	ldr	r0, [r4, #12]
	movs	r1, #1
	bl	bit_buffer_append_byte
	ldr	r0, [r4, #12]
	movs	r1, #0
	bl	bit_buffer_append_byte
	ldrd	r1, r2, [r4, #12]
	movw	r3, #4202
	mov	r0, r4
	bl	iso15693_3_poller_send_frame
	cbnz	r0, .L11
	ldr	r1, [r4, #16]
	mov	r0, r5
	pop	{r3, r4, r5, lr}
	b	iso15693_3_inventory_response_parse
.L11:
	pop	{r3, r4, r5, pc}
	.size	iso15693_3_poller_inventory, .-iso15693_3_poller_inventory
	.section	.text.iso15693_3_poller_get_system_info,"ax",%progbits
	.align	1
	.global	iso15693_3_poller_get_system_info
	.syntax unified
	.thumb
	.thumb_func
	.type	iso15693_3_poller_get_system_info, %function
iso15693_3_poller_get_system_info:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, lr}
	mov	r4, r0
	ldr	r0, [r0, #12]
	mov	r5, r1
	bl	bit_buffer_reset
	ldr	r0, [r4, #16]
	bl	bit_buffer_reset
	ldr	r0, [r4, #12]
	movs	r1, #2
	bl	bit_buffer_append_byte
	ldr	r0, [r4, #12]
	movs	r1, #43
	bl	bit_buffer_append_byte
	ldrd	r1, r2, [r4, #12]
	movw	r3, #4202
	mov	r0, r4
	bl	iso15693_3_poller_send_frame
	cbnz	r0, .L13
	ldr	r1, [r4, #16]
	mov	r0, r5
	pop	{r3, r4, r5, lr}
	b	iso15693_3_system_info_response_parse
.L13:
	pop	{r3, r4, r5, pc}
	.size	iso15693_3_poller_get_system_info, .-iso15693_3_poller_get_system_info
	.section	.text.iso15693_3_poller_read_block,"ax",%progbits
	.align	1
	.global	iso15693_3_poller_read_block
	.syntax unified
	.thumb
	.thumb_func
	.type	iso15693_3_poller_read_block, %function
iso15693_3_poller_read_block:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, r6, r7, lr}
	mov	r4, r0
	ldr	r0, [r0, #12]
	mov	r7, r2
	mov	r6, r3
	mov	r5, r1
	bl	bit_buffer_reset
	ldr	r0, [r4, #16]
	bl	bit_buffer_reset
	ldr	r0, [r4, #12]
	movs	r1, #2
	bl	bit_buffer_append_byte
	ldr	r0, [r4, #12]
	movs	r1, #32
	bl	bit_buffer_append_byte
	ldr	r0, [r4, #12]
	mov	r1, r7
	bl	bit_buffer_append_byte
	ldrd	r1, r2, [r4, #12]
	movw	r3, #4202
	mov	r0, r4
	bl	iso15693_3_poller_send_frame
	cbnz	r0, .L15
	ldr	r2, [r4, #16]
	mov	r1, r6
	mov	r0, r5
	pop	{r3, r4, r5, r6, r7, lr}
	b	iso15693_3_read_block_response_parse
.L15:
	pop	{r3, r4, r5, r6, r7, pc}
	.size	iso15693_3_poller_read_block, .-iso15693_3_poller_read_block
	.section	.text.iso15693_3_poller_read_blocks,"ax",%progbits
	.align	1
	.global	iso15693_3_poller_read_blocks
	.syntax unified
	.thumb
	.thumb_func
	.type	iso15693_3_poller_read_blocks, %function
iso15693_3_poller_read_blocks:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, r8, lr}
	mov	r7, r0
	mov	r6, r2
	mov	r8, r3
	mov	r4, r1
	movs	r5, #0
.L17:
	cmp	r6, r5
	bhi	.L19
	movs	r0, #0
.L18:
	pop	{r4, r5, r6, r7, r8, pc}
.L19:
	mov	r1, r4
	mov	r3, r8
	uxtb	r2, r5
	mov	r0, r7
	bl	iso15693_3_poller_read_block
	add	r4, r4, r8
	cmp	r0, #0
	bne	.L18
	adds	r5, r5, #1
	b	.L17
	.size	iso15693_3_poller_read_blocks, .-iso15693_3_poller_read_blocks
	.section	.text.iso15693_3_poller_write_block,"ax",%progbits
	.align	1
	.global	iso15693_3_poller_write_block
	.syntax unified
	.thumb
	.thumb_func
	.type	iso15693_3_poller_write_block, %function
iso15693_3_poller_write_block:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, r6, r7, lr}
	mov	r4, r0
	ldr	r0, [r0, #12]
	mov	r6, r3
	mov	r7, r2
	mov	r5, r1
	bl	bit_buffer_reset
	ldr	r0, [r4, #16]
	bl	bit_buffer_reset
	ldr	r0, [r4, #12]
	movs	r1, #2
	bl	bit_buffer_append_byte
	ldr	r0, [r4, #12]
	movs	r1, #33
	bl	bit_buffer_append_byte
	ldr	r0, [r4, #12]
	mov	r1, r7
	bl	bit_buffer_append_byte
	ldr	r0, [r4, #12]
	mov	r2, r6
	mov	r1, r5
	bl	bit_buffer_append_bytes
	ldrd	r1, r2, [r4, #12]
	ldr	r3, .L22
	mov	r0, r4
	bl	iso15693_3_poller_send_frame
	cbnz	r0, .L21
	ldr	r0, [r4, #16]
	pop	{r3, r4, r5, r6, r7, lr}
	b	iso15693_3_write_block_response_parse
.L21:
	pop	{r3, r4, r5, r6, r7, pc}
.L23:
	.align	2
.L22:
	.word	271200
	.size	iso15693_3_poller_write_block, .-iso15693_3_poller_write_block
	.section	.text.iso15693_3_poller_write_blocks,"ax",%progbits
	.align	1
	.global	iso15693_3_poller_write_blocks
	.syntax unified
	.thumb
	.thumb_func
	.type	iso15693_3_poller_write_blocks, %function
iso15693_3_poller_write_blocks:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, r8, lr}
	mov	r7, r0
	mov	r6, r2
	mov	r8, r3
	mov	r4, r1
	movs	r5, #0
.L25:
	cmp	r6, r5
	bhi	.L27
	movs	r0, #0
.L26:
	pop	{r4, r5, r6, r7, r8, pc}
.L27:
	mov	r1, r4
	mov	r3, r8
	uxtb	r2, r5
	mov	r0, r7
	bl	iso15693_3_poller_write_block
	add	r4, r4, r8
	cmp	r0, #0
	bne	.L26
	adds	r5, r5, #1
	b	.L25
	.size	iso15693_3_poller_write_blocks, .-iso15693_3_poller_write_blocks
	.section	.text.iso15693_3_poller_get_blocks_security,"ax",%progbits
	.align	1
	.global	iso15693_3_poller_get_blocks_security
	.syntax unified
	.thumb
	.thumb_func
	.type	iso15693_3_poller_get_blocks_security, %function
iso15693_3_poller_get_blocks_security:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, r8, r9, r10, lr}
	ands	r6, r2, #31
	it	ne
	movne	r6, #1
	mov	r4, r0
	mov	r8, r1
	mov	r5, r2
	add	r6, r6, r2, lsr #5
	movs	r7, #0
.L29:
	cmp	r7, r6
	bne	.L31
	movs	r0, #0
.L30:
	pop	{r4, r5, r6, r7, r8, r9, r10, pc}
.L31:
	ldr	r0, [r4, #12]
	bl	bit_buffer_reset
	ldr	r0, [r4, #16]
	bl	bit_buffer_reset
	lsl	r10, r7, #5
	ldr	r0, [r4, #12]
	movs	r1, #2
	bl	bit_buffer_append_byte
	uxtb	r10, r10
	ldr	r0, [r4, #12]
	movs	r1, #44
	bl	bit_buffer_append_byte
	sub	r9, r5, r10
	ldr	r0, [r4, #12]
	mov	r1, r10
	bl	bit_buffer_append_byte
	cmp	r9, #32
	it	ge
	movge	r9, #32
	uxtb	r9, r9
	add	r1, r9, #-1
	ldr	r0, [r4, #12]
	uxtb	r1, r1
	bl	bit_buffer_append_byte
	ldrd	r1, r2, [r4, #12]
	movw	r3, #4202
	mov	r0, r4
	bl	iso15693_3_poller_send_frame
	cmp	r0, #0
	bne	.L30
	ldr	r2, [r4, #16]
	mov	r1, r9
	add	r0, r8, r10
	bl	iso15693_3_get_block_security_response_parse
	cmp	r0, #0
	bne	.L30
	adds	r7, r7, #1
	b	.L29
	.size	iso15693_3_poller_get_blocks_security, .-iso15693_3_poller_get_blocks_security
	.section	.text.iso15693_3_poller_activate,"ax",%progbits
	.align	1
	.global	iso15693_3_poller_activate
	.syntax unified
	.thumb
	.thumb_func
	.type	iso15693_3_poller_activate, %function
iso15693_3_poller_activate:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, lr}
	mov	r5, r0
	mov	r0, r1
	mov	r4, r1
	bl	iso15693_3_reset
	movs	r3, #1
	strb	r3, [r5, #4]
	mov	r1, r4
	mov	r0, r5
	bl	iso15693_3_poller_inventory
	cbz	r0, .L33
	movs	r3, #2
	strb	r3, [r5, #4]
.L34:
	pop	{r3, r4, r5, pc}
.L33:
	movs	r3, #3
	strb	r3, [r5, #4]
	add	r1, r4, #8
	mov	r0, r5
	bl	iso15693_3_poller_get_system_info
	cbz	r0, .L35
.L65:
	cmp	r0, #6
	beq	.L38
	cmp	r0, #9
	bne	.L34
.L38:
	movs	r0, #0
	b	.L34
.L35:
	ldrh	r3, [r4, #12]
	cmp	r3, #0
	beq	.L38
	ldrb	r1, [r4, #14]	@ zero_extendqisi2
	cmp	r1, #0
	beq	.L38
	muls	r1, r3, r1
	ldr	r0, [r4, #20]
	bl	simple_array_init
	ldrh	r1, [r4, #12]
	ldr	r0, [r4, #24]
	bl	simple_array_init
	ldr	r0, [r4, #20]
	bl	simple_array_get_data
	ldrb	r3, [r4, #14]	@ zero_extendqisi2
	ldrh	r2, [r4, #12]
	mov	r1, r0
	mov	r0, r5
	bl	iso15693_3_poller_read_blocks
	cmp	r0, #0
	bne	.L65
	ldr	r0, [r4, #24]
	bl	simple_array_get_data
	ldrh	r2, [r4, #12]
	mov	r1, r0
	mov	r0, r5
	bl	iso15693_3_poller_get_blocks_security
	cmp	r0, #0
	beq	.L38
	b	.L65
	.size	iso15693_3_poller_activate, .-iso15693_3_poller_activate
