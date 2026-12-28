@ Main firmware build of lib/nfc/protocols/ntag4xx/ntag4xx_poller_i.c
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
	.file	"ntag4xx_poller_i.c"
	.text
	.section	.text.ntag4xx_poller_send_chunks,"ax",%progbits
	.align	1
	.global	ntag4xx_poller_send_chunks
	.syntax unified
	.thumb
	.thumb_func
	.type	ntag4xx_poller_send_chunks, %function
ntag4xx_poller_send_chunks:
	@ args = 0, pretend = 0, frame = 8
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r2, r3, r4, r5, r6, lr}
	mov	r3, r2
	cbnz	r0, .L2
	mov	ip, #2
	.syntax unified
	sukima11:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L2:
	movs	r2, #0
	strb	r2, [sp, #23]
	ldr	r2, [r0, #16]
	str	r2, [sp, #8]
	ldr	r2, [r0, #12]
	str	r2, [sp, #4]
	movs	r2, #1
	str	r2, [sp]
	ldr	r0, [r0]
	mov	r2, r1
	add	r1, sp, #23
	bl	nxp_native_command_iso14443_4a_poller
	cbz	r0, .L3
	bl	ntag4xx_process_error
.L4:
	add	sp, sp, #28
	@ sp needed
	ldr	pc, [sp], #4
.L3:
	ldrb	r0, [sp, #23]	@ zero_extendqisi2
	bl	ntag4xx_process_status_code
	b	.L4
	.size	ntag4xx_poller_send_chunks, .-ntag4xx_poller_send_chunks
	.section	.text.ntag4xx_poller_read_version,"ax",%progbits
	.align	1
	.global	ntag4xx_poller_read_version
	.syntax unified
	.thumb
	.thumb_func
	.type	ntag4xx_poller_read_version, %function
ntag4xx_poller_read_version:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, lr}
	mov	r5, r1
	mov	r4, r0
	cbnz	r0, .L6
	mov	ip, #2
	.syntax unified
	sukima62:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L6:
	ldr	r0, [r0, #20]
	bl	bit_buffer_reset
	ldr	r0, [r4, #20]
	movs	r1, #96
	bl	bit_buffer_append_byte
	ldrd	r1, r2, [r4, #20]
	mov	r0, r4
	bl	ntag4xx_poller_send_chunks
	cbnz	r0, .L7
	ldr	r1, [r4, #24]
	mov	r0, r5
	bl	ntag4xx_version_parse
	eor	r0, r0, #1
	lsls	r0, r0, #1
	uxtb	r0, r0
.L7:
	pop	{r3, r4, r5, pc}
	.size	ntag4xx_poller_read_version, .-ntag4xx_poller_read_version
