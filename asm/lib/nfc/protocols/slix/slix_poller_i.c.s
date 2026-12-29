@ Main firmware build of lib/nfc/protocols/slix/slix_poller_i.c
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
	.file	"slix_poller_i.c"
	.text
	.section	.text.slix_poller_prepare_request,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	slix_poller_prepare_request, %function
slix_poller_prepare_request:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, lr}
	mov	r4, r0
	ldr	r0, [r0, #20]
	mov	r6, r1
	mov	r5, r2
	bl	bit_buffer_reset
	ldr	r0, [r4, #24]
	bl	bit_buffer_reset
	cmp	r5, #0
	ite	ne
	movne	r1, #2
	moveq	r1, #34
	ldr	r0, [r4, #20]
	bl	bit_buffer_append_byte
	ldr	r0, [r4, #20]
	mov	r1, r6
	bl	bit_buffer_append_byte
	ldr	r0, [r4, #20]
	movs	r1, #4
	bl	bit_buffer_append_byte
	cbnz	r5, .L1
	ldr	r3, [r4, #8]
	ldr	r1, [r4, #20]
	ldr	r0, [r3]
	pop	{r4, r5, r6, lr}
	b	iso15693_3_append_uid
.L1:
	pop	{r4, r5, r6, pc}
	.size	slix_poller_prepare_request, .-slix_poller_prepare_request
	.section	.text.slix_poller_send_frame,"ax",%progbits
	.align	1
	.global	slix_poller_send_frame
	.syntax unified
	.thumb
	.thumb_func
	.type	slix_poller_send_frame, %function
slix_poller_send_frame:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, lr}
	ldr	r0, [r0]
	bl	iso15693_3_poller_send_frame
	pop	{r3, lr}
	b	slix_process_iso15693_3_error
	.size	slix_poller_send_frame, .-slix_poller_send_frame
	.section	.text.slix_poller_get_nxp_system_info,"ax",%progbits
	.align	1
	.global	slix_poller_get_nxp_system_info
	.syntax unified
	.thumb
	.thumb_func
	.type	slix_poller_get_nxp_system_info, %function
slix_poller_get_nxp_system_info:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	movs	r2, #0
	mov	r4, r0
	movs	r1, #171
	bl	slix_poller_prepare_request
	ldrd	r1, r2, [r4, #20]
	movw	r3, #4202
	mov	r0, r4
	bl	slix_poller_send_frame
	cbnz	r0, .L7
	ldr	r1, [r4, #24]
	ldr	r0, [r4, #8]
	pop	{r4, lr}
	b	slix_get_nxp_system_info_response_parse
.L7:
	pop	{r4, pc}
	.size	slix_poller_get_nxp_system_info, .-slix_poller_get_nxp_system_info
	.section	.text.slix_poller_read_signature,"ax",%progbits
	.align	1
	.global	slix_poller_read_signature
	.syntax unified
	.thumb
	.thumb_func
	.type	slix_poller_read_signature, %function
slix_poller_read_signature:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	movs	r2, #0
	mov	r4, r0
	movs	r1, #189
	bl	slix_poller_prepare_request
	ldrd	r1, r2, [r4, #20]
	movw	r3, #8404
	mov	r0, r4
	bl	slix_poller_send_frame
	cbnz	r0, .L9
	ldr	r0, [r4, #8]
	ldr	r1, [r4, #24]
	adds	r0, r0, #8
	pop	{r4, lr}
	b	slix_read_signature_response_parse
.L9:
	pop	{r4, pc}
	.size	slix_poller_read_signature, .-slix_poller_read_signature
	.section	.text.slix_poller_get_random_number,"ax",%progbits
	.align	1
	.global	slix_poller_get_random_number
	.syntax unified
	.thumb
	.thumb_func
	.type	slix_poller_get_random_number, %function
slix_poller_get_random_number:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, lr}
	movs	r2, #1
	mov	r4, r0
	mov	r5, r1
	movs	r1, #178
	bl	slix_poller_prepare_request
	ldrd	r1, r2, [r4, #20]
	movw	r3, #4202
	mov	r0, r4
	bl	slix_poller_send_frame
	cbnz	r0, .L11
	ldr	r1, [r4, #24]
	mov	r0, r5
	pop	{r3, r4, r5, lr}
	b	slix_get_random_number_response_parse
.L11:
	pop	{r3, r4, r5, pc}
	.size	slix_poller_get_random_number, .-slix_poller_get_random_number
	.section	.text.slix_poller_set_password,"ax",%progbits
	.align	1
	.global	slix_poller_set_password
	.syntax unified
	.thumb
	.thumb_func
	.type	slix_poller_set_password, %function
slix_poller_set_password:
	@ args = 0, pretend = 0, frame = 8
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r2, r4, r5, r6, r7, lr}
	mov	r5, r3
	subs	r3, r1, #2
	mov	r7, r2
	rsbs	r2, r3, #0
	adcs	r2, r2, r3
	mov	r6, r1
	movs	r1, #179
	mov	r4, r0
	bl	slix_poller_prepare_request
	movs	r1, #1
	lsls	r1, r1, r6
	ldr	r0, [r4, #20]
	uxtb	r1, r1
	bl	bit_buffer_append_byte
	uxtb	r0, r5
	lsls	r0, r0, #8
	rev	r3, r5
	orr	r0, r0, r5, lsr #8
	orrs	r0, r0, r3
	movs	r1, #0
	add	r3, sp, #4
	movs	r2, #4
	eors	r0, r0, r7
	str	r1, [sp, #4]
	bl	bit_lib_num_to_bytes_be
	movs	r2, #4
	ldr	r0, [r4, #20]
	add	r1, sp, r2
	bl	bit_buffer_append_bytes
	ldrd	r1, r2, [r4, #20]
	ldr	r3, .L15
	mov	r0, r4
	bl	slix_poller_send_frame
	mov	r5, r0
	cbnz	r0, .L13
	ldr	r0, [r4, #24]
	bl	bit_buffer_get_size_bytes
	cmp	r0, #1
	it	ne
	movne	r5, #5
.L13:
	mov	r0, r5
	add	sp, sp, #12
	@ sp needed
	pop	{r4, r5, r6, r7, pc}
.L16:
	.align	2
.L15:
	.word	100000
	.size	slix_poller_set_password, .-slix_poller_set_password
	.section	.text.slix_poller_write_block,"ax",%progbits
	.align	1
	.global	slix_poller_write_block
	.syntax unified
	.thumb
	.thumb_func
	.type	slix_poller_write_block, %function
slix_poller_write_block:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, lr}
	ldr	r0, [r0]
	bl	iso15693_3_poller_write_block
	pop	{r3, lr}
	b	slix_process_iso15693_3_error
	.size	slix_poller_write_block, .-slix_poller_write_block
	.section	.text.slix_poller_write_blocks,"ax",%progbits
	.align	1
	.global	slix_poller_write_blocks
	.syntax unified
	.thumb
	.thumb_func
	.type	slix_poller_write_blocks, %function
slix_poller_write_blocks:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, lr}
	ldr	r0, [r0]
	bl	iso15693_3_poller_write_blocks
	pop	{r3, lr}
	b	slix_process_iso15693_3_error
	.size	slix_poller_write_blocks, .-slix_poller_write_blocks
