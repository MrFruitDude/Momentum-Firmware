@ Main firmware build of lib/nfc/helpers/felica_crc.c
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
	.file	"felica_crc.c"
	.text
	.section	.text.felica_crc_calculate,"ax",%progbits
	.align	1
	.global	felica_crc_calculate
	.syntax unified
	.thumb
	.thumb_func
	.type	felica_crc_calculate, %function
felica_crc_calculate:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, lr}
	cbz	r0, .L2
	add	r1, r1, r0
	movs	r3, #0
	movw	r4, #4129
.L3:
	cmp	r1, r0
	bne	.L6
	rev16	r0, r3
	uxth	r0, r0
	pop	{r3, r4, r5, pc}
.L2:
	mov	ip, #2
	.syntax unified
	sukima27:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L6:
	ldrb	r2, [r0], #1	@ zero_extendqisi2
	eor	r3, r3, r2, lsl #8
	movs	r2, #8
.L5:
	sxth	r5, r3
	lsls	r3, r3, #1
	cmp	r5, #0
	uxth	r3, r3
	it	lt
	eorlt	r3, r3, r4
	subs	r2, r2, #1
	bne	.L5
	b	.L3
	.size	felica_crc_calculate, .-felica_crc_calculate
	.section	.text.felica_crc_append,"ax",%progbits
	.align	1
	.global	felica_crc_append
	.syntax unified
	.thumb
	.thumb_func
	.type	felica_crc_append, %function
felica_crc_append:
	@ args = 0, pretend = 0, frame = 8
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r2, r4, r5, lr}
	mov	r4, r0
	cbnz	r0, .L9
	mov	ip, #2
	.syntax unified
	sukima62:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L9:
	bl	bit_buffer_get_data
	mov	r5, r0
	mov	r0, r4
	bl	bit_buffer_get_size_bytes
	mov	r1, r0
	mov	r0, r5
	bl	felica_crc_calculate
	movs	r2, #2
	strh	r0, [sp, #6]	@ movhi
	add	r1, sp, #6
	mov	r0, r4
	bl	bit_buffer_append_bytes
	add	sp, sp, #12
	@ sp needed
	pop	{r4, r5, pc}
	.size	felica_crc_append, .-felica_crc_append
	.section	.text.felica_crc_check,"ax",%progbits
	.align	1
	.global	felica_crc_check
	.syntax unified
	.thumb
	.thumb_func
	.type	felica_crc_check, %function
felica_crc_check:
	@ args = 0, pretend = 0, frame = 8
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r2, r4, r5, lr}
	mov	r5, r0
	cbnz	r0, .L11
	mov	ip, #2
	.syntax unified
	sukima99:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L11:
	bl	bit_buffer_get_size_bytes
	cmp	r0, #2
	bls	.L13
	subs	r4, r0, #2
	movs	r3, #2
	mov	r2, r4
	add	r1, sp, #6
	mov	r0, r5
	bl	bit_buffer_write_bytes_mid
	mov	r0, r5
	bl	bit_buffer_get_data
	mov	r1, r4
	bl	felica_crc_calculate
	ldrh	r3, [sp, #6]
	subs	r3, r3, r0
	rsbs	r0, r3, #0
	adcs	r0, r0, r3
.L12:
	add	sp, sp, #12
	@ sp needed
	pop	{r4, r5, pc}
.L13:
	movs	r0, #0
	b	.L12
	.size	felica_crc_check, .-felica_crc_check
	.section	.text.felica_crc_trim,"ax",%progbits
	.align	1
	.global	felica_crc_trim
	.syntax unified
	.thumb
	.thumb_func
	.type	felica_crc_trim, %function
felica_crc_trim:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	mov	r4, r0
	cbnz	r0, .L15
	mov	ip, #2
	.syntax unified
	sukima151:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L15:
	bl	bit_buffer_get_size_bytes
	subs	r1, r0, #2
	mov	r0, r4
	pop	{r4, lr}
	b	bit_buffer_set_size_bytes
	.size	felica_crc_trim, .-felica_crc_trim
