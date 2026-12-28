@ Main firmware build of lib/nfc/protocols/iso14443_4a/iso14443_4a_listener_i.c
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
	.file	"iso14443_4a_listener_i.c"
	.text
	.section	.text.iso14443_4a_listener_send_ats,"ax",%progbits
	.align	1
	.global	iso14443_4a_listener_send_ats
	.syntax unified
	.thumb
	.thumb_func
	.type	iso14443_4a_listener_send_ats, %function
iso14443_4a_listener_send_ats:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, r6, r7, lr}
	mov	r4, r1
	mov	r5, r0
	ldr	r0, [r0, #20]
	bl	bit_buffer_reset
	ldrb	r1, [r4]	@ zero_extendqisi2
	ldr	r0, [r5, #20]
	bl	bit_buffer_append_byte
	ldrb	r3, [r4]	@ zero_extendqisi2
	cmp	r3, #1
	bls	.L3
	ldrb	r1, [r4, #1]	@ zero_extendqisi2
	ldr	r0, [r5, #20]
	bl	bit_buffer_append_byte
	ldrb	r3, [r4, #1]	@ zero_extendqisi2
	lsls	r1, r3, #27
	bpl	.L4
	ldrb	r1, [r4, #2]	@ zero_extendqisi2
	ldr	r0, [r5, #20]
	bl	bit_buffer_append_byte
.L4:
	ldrb	r3, [r4, #1]	@ zero_extendqisi2
	lsls	r2, r3, #26
	bpl	.L5
	ldrb	r1, [r4, #3]	@ zero_extendqisi2
	ldr	r0, [r5, #20]
	bl	bit_buffer_append_byte
.L5:
	ldrb	r3, [r4, #1]	@ zero_extendqisi2
	lsls	r3, r3, #25
	bpl	.L6
	ldrb	r1, [r4, #4]	@ zero_extendqisi2
	ldr	r0, [r5, #20]
	bl	bit_buffer_append_byte
.L6:
	ldr	r0, [r4, #8]
	bl	simple_array_get_count
	mov	r6, r0
	cbz	r0, .L3
	ldr	r0, [r4, #8]
	ldr	r7, [r5, #20]
	bl	simple_array_cget_data
	mov	r2, r6
	mov	r1, r0
	mov	r0, r7
	bl	bit_buffer_append_bytes
.L3:
	ldr	r1, [r5, #20]
	ldr	r0, [r5]
	bl	iso14443_3a_listener_send_standard_frame
	pop	{r3, r4, r5, r6, r7, lr}
	b	iso14443_4a_process_error
	.size	iso14443_4a_listener_send_ats, .-iso14443_4a_listener_send_ats
	.section	.text.iso14443_4a_listener_send_block,"ax",%progbits
	.align	1
	.global	iso14443_4a_listener_send_block
	.syntax unified
	.thumb
	.thumb_func
	.type	iso14443_4a_listener_send_block, %function
iso14443_4a_listener_send_block:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, lr}
	mov	r4, r0
	mov	r5, r1
	ldr	r0, [r0, #20]
	bl	bit_buffer_reset
	ldr	r2, [r4, #20]
	ldr	r0, [r4, #8]
	mov	r1, r5
	bl	iso14443_4_layer_encode_response
	cbz	r0, .L21
	ldr	r1, [r4, #20]
	ldr	r0, [r4]
	bl	iso14443_3a_listener_send_standard_frame
	pop	{r3, r4, r5, lr}
	b	iso14443_4a_process_error
.L21:
	movs	r0, #2
	pop	{r3, r4, r5, pc}
	.size	iso14443_4a_listener_send_block, .-iso14443_4a_listener_send_block
