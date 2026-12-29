@ Main firmware build of lib/nfc/helpers/iso14443_crc.c
@ hand-written: iso14443_crc_calculate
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
	.file	"iso14443_crc.c"
	.text
	.section	.rodata.iso14443_crc_calculate.str1.1,"aMS",%progbits,1
.LC0:
	.ascii	"Wrong ISO14443 CRC type\000"
@ static uint16_t iso14443_crc_calculate(Iso14443CrcType type, const uint8_t* data, size_t data_size)
@
@ One byte at once and without a table. Let x be the CRC xor the next byte.
@ Taking multiples of the polynomial P away until these 8 bits are 0 needs the
@ multiple q = x / P modulo y^8, and the upper part of q * P is the new CRC.
@ Both are a few shifts and exclusive ors.
@
@ r0	type: 0 is A, 1 is B
@ r1	data
@ r2	bytes left
@ r3	CRC
@ r12	x << 24, then q << 24
	.section	.text.iso14443_crc_calculate,"ax",%progbits
	.align	2
	.syntax unified
	.thumb
	.thumb_func
	.type	iso14443_crc_calculate, %function

iso14443_crc_calculate:
	cmp	r0, #1
	bhi	4f
	ite	eq
	movweq	r3, #0xffff
	movwne	r3, #0x6363
	cbz	r2, 2f
	.align	3
1:	ldrb	r12, [r1], #1
	eor	r12, r12, r3
	lsl	r12, r12, #24
	eor	r12, r12, r12, lsl #4
	lsrs	r3, r3, #8
	eor	r3, r3, r12, lsr #16
	eor	r3, r3, r12, lsr #21
	eor	r3, r3, r12, lsr #28
	subs	r2, r2, #1
	bne	1b
2:	cbz	r0, 3f			@ type B is inverted
	mvns	r3, r3
3:	uxth	r0, r3
	bx	lr

4:	adr	r12, 5f
	bl	__furi_crash_implementation	@ does not return
	.align	2
5:	.asciz	"Wrong ISO14443 CRC type"
	.align	1
	.size	iso14443_crc_calculate, .-iso14443_crc_calculate
	.section	.text.iso14443_crc_append,"ax",%progbits
	.align	1
	.global	iso14443_crc_append
	.syntax unified
	.thumb
	.thumb_func
	.type	iso14443_crc_append, %function
iso14443_crc_append:
	@ args = 0, pretend = 0, frame = 8
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r4, r5, r6, lr}
	mov	r5, r0
	mov	r4, r1
	cbnz	r1, .L14
	mov	ip, #2
	.syntax unified
	sukima83:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L14:
	mov	r0, r1
	bl	bit_buffer_get_data
	mov	r6, r0
	mov	r0, r4
	bl	bit_buffer_get_size_bytes
	mov	r1, r6
	mov	r2, r0
	mov	r0, r5
	bl	iso14443_crc_calculate
	movs	r2, #2
	strh	r0, [sp, #6]	@ movhi
	add	r1, sp, #6
	mov	r0, r4
	bl	bit_buffer_append_bytes
	add	sp, sp, #8
	@ sp needed
	pop	{r4, r5, r6, pc}
	.size	iso14443_crc_append, .-iso14443_crc_append
	.section	.text.iso14443_crc_check,"ax",%progbits
	.align	1
	.global	iso14443_crc_check
	.syntax unified
	.thumb
	.thumb_func
	.type	iso14443_crc_check, %function
iso14443_crc_check:
	@ args = 0, pretend = 0, frame = 8
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r4, r5, r6, lr}
	mov	r6, r0
	mov	r5, r1
	cbnz	r1, .L16
	mov	ip, #2
	.syntax unified
	sukima123:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L16:
	mov	r0, r1
	bl	bit_buffer_get_size_bytes
	cmp	r0, #2
	bls	.L18
	subs	r4, r0, #2
	movs	r3, #2
	mov	r2, r4
	add	r1, sp, #6
	mov	r0, r5
	bl	bit_buffer_write_bytes_mid
	mov	r0, r5
	bl	bit_buffer_get_data
	mov	r2, r4
	mov	r1, r0
	mov	r0, r6
	bl	iso14443_crc_calculate
	ldrh	r3, [sp, #6]
	subs	r3, r3, r0
	rsbs	r0, r3, #0
	adcs	r0, r0, r3
.L17:
	add	sp, sp, #8
	@ sp needed
	pop	{r4, r5, r6, pc}
.L18:
	movs	r0, #0
	b	.L17
	.size	iso14443_crc_check, .-iso14443_crc_check
	.section	.text.iso14443_crc_trim,"ax",%progbits
	.align	1
	.global	iso14443_crc_trim
	.syntax unified
	.thumb
	.thumb_func
	.type	iso14443_crc_trim, %function
iso14443_crc_trim:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	mov	r4, r0
	cbnz	r0, .L20
.L22:
	mov	ip, #2
	.syntax unified
	sukima180:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L20:
	bl	bit_buffer_get_size_bytes
	cmp	r0, #2
	bls	.L22
	subs	r1, r0, #2
	mov	r0, r4
	pop	{r4, lr}
	b	bit_buffer_set_size_bytes
	.size	iso14443_crc_trim, .-iso14443_crc_trim
