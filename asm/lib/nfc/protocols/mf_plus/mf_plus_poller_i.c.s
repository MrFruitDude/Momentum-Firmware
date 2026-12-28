@ Main firmware build of lib/nfc/protocols/mf_plus/mf_plus_poller_i.c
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
	.file	"mf_plus_poller_i.c"
	.text
	.section	.text.mf_plus_process_error,"ax",%progbits
	.align	1
	.global	mf_plus_process_error
	.syntax unified
	.thumb
	.thumb_func
	.type	mf_plus_process_error, %function
mf_plus_process_error:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	cmp	r0, #3
	itte	ls
	ldrls	r3, .L4
	ldrbls	r0, [r3, r0]	@ zero_extendqisi2
	movhi	r0, #3
	bx	lr
.L5:
	.align	2
.L4:
	.word	CSWTCH.2
	.size	mf_plus_process_error, .-mf_plus_process_error
	.section	.text.mf_plus_process_status_code,"ax",%progbits
	.align	1
	.global	mf_plus_process_status_code
	.syntax unified
	.thumb
	.thumb_func
	.type	mf_plus_process_status_code, %function
mf_plus_process_status_code:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	cmp	r0, #0
	it	ne
	movne	r0, #3
	bx	lr
	.size	mf_plus_process_status_code, .-mf_plus_process_status_code
	.section	.text.mf_plus_poller_send_chunks,"ax",%progbits
	.align	1
	.global	mf_plus_poller_send_chunks
	.syntax unified
	.thumb
	.thumb_func
	.type	mf_plus_poller_send_chunks, %function
mf_plus_poller_send_chunks:
	@ args = 0, pretend = 0, frame = 8
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	sub	sp, sp, #24
	mov	r3, r2
	ldr	r2, [r0, #16]
	str	r2, [sp, #8]
	ldr	r2, [r0, #12]
	movs	r4, #0
	strd	r4, r2, [sp]
	mov	r2, r1
	ldr	r0, [r0]
	strb	r4, [sp, #23]
	add	r1, sp, #23
	bl	nxp_native_command_iso14443_4a_poller
	cbz	r0, .L10
	add	sp, sp, #24
	@ sp needed
	pop	{r4, lr}
	b	mf_plus_process_error
.L10:
	ldrb	r0, [sp, #23]	@ zero_extendqisi2
	cmp	r0, #0
	it	ne
	movne	r0, #3
	add	sp, sp, #24
	@ sp needed
	pop	{r4, pc}
	.size	mf_plus_poller_send_chunks, .-mf_plus_poller_send_chunks
	.section	.text.mf_plus_poller_read_version,"ax",%progbits
	.align	1
	.global	mf_plus_poller_read_version
	.syntax unified
	.thumb
	.thumb_func
	.type	mf_plus_poller_read_version, %function
mf_plus_poller_read_version:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, lr}
	mov	r5, r1
	mov	r4, r0
	cbnz	r0, .L14
	mov	ip, #2
	.syntax unified
	sukima90:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L14:
	ldr	r0, [r0, #20]
	bl	bit_buffer_reset
	ldr	r0, [r4, #20]
	movs	r1, #96
	bl	bit_buffer_append_byte
	ldrd	r1, r2, [r4, #20]
	mov	r0, r4
	bl	mf_plus_poller_send_chunks
	cbnz	r0, .L15
	ldr	r1, [r4, #24]
	mov	r0, r5
	pop	{r3, r4, r5, lr}
	b	mf_plus_version_parse
.L15:
	pop	{r3, r4, r5, pc}
	.size	mf_plus_poller_read_version, .-mf_plus_poller_read_version
	.section	.rodata.CSWTCH.2,"a"
	.type	CSWTCH.2, %object
	.size	CSWTCH.2, 4
CSWTCH.2:
	.byte	0
	.byte	2
	.byte	3
	.byte	6
