@ Main firmware build of lib/nfc/protocols/iso14443_4a/iso14443_4a_i.c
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
	.file	"iso14443_4a_i.c"
	.text
	.section	.text.iso14443_4a_ats_parse,"ax",%progbits
	.align	1
	.global	iso14443_4a_ats_parse
	.syntax unified
	.thumb
	.thumb_func
	.type	iso14443_4a_ats_parse, %function
iso14443_4a_ats_parse:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, r8, r9, r10, lr}
	mov	r6, r0
	mov	r0, r1
	mov	r7, r1
	bl	bit_buffer_get_size_bytes
	mov	r4, r0
	cbnz	r0, .L2
.L4:
	movs	r0, #0
.L3:
	pop	{r4, r5, r6, r7, r8, r9, r10, pc}
.L2:
	movs	r1, #0
	mov	r0, r7
	bl	bit_buffer_get_byte
	cmp	r0, r4
	bne	.L4
	cmp	r4, #1
	strb	r4, [r6]
	bne	.L5
.L11:
	movs	r0, #1
	b	.L3
.L5:
	movs	r1, #1
	mov	r0, r7
	bl	bit_buffer_get_byte
	ubfx	r5, r0, #5, #1
	ubfx	r3, r0, #6, #1
	tst	r0, #16
	and	r9, r0, #32
	and	r8, r0, #64
	add	r5, r5, r3
	beq	.L6
	adds	r5, r5, #3
	uxtb	r5, r5
	cmp	r4, r5
	bcc	.L4
	strb	r0, [r6, #1]
	movs	r1, #2
	mov	r0, r7
	bl	bit_buffer_get_byte
	mov	r10, #3
	strb	r0, [r6, #2]
.L7:
	cmp	r9, #0
	beq	.L8
	mov	r1, r10
	mov	r0, r7
	bl	bit_buffer_get_byte
	add	r9, r10, #1
	strb	r0, [r6, #3]
	mov	r10, r9
.L8:
	cmp	r8, #0
	beq	.L9
	mov	r1, r10
	mov	r0, r7
	bl	bit_buffer_get_byte
	add	r8, r10, #1
	strb	r0, [r6, #4]
	mov	r10, r8
.L9:
	subs	r4, r4, r5
	ands	r4, r4, #255
	beq	.L11
	mov	r1, r4
	ldr	r0, [r6, #8]
	bl	simple_array_init
	ldr	r0, [r6, #8]
	bl	simple_array_get_data
	mov	r3, r4
	mov	r1, r0
	mov	r2, r10
	mov	r0, r7
	bl	bit_buffer_write_bytes_mid
	b	.L11
.L6:
	adds	r5, r5, #2
	uxtb	r5, r5
	cmp	r4, r5
	bcc	.L4
	strb	r0, [r6, #1]
	mov	r10, #2
	b	.L7
	.size	iso14443_4a_ats_parse, .-iso14443_4a_ats_parse
	.section	.text.iso14443_4a_process_error,"ax",%progbits
	.align	1
	.global	iso14443_4a_process_error
	.syntax unified
	.thumb
	.thumb_func
	.type	iso14443_4a_process_error, %function
iso14443_4a_process_error:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	cmp	r0, #7
	itte	ls
	ldrls	r3, .L24
	ldrbls	r0, [r3, r0]	@ zero_extendqisi2
	movhi	r0, #2
	bx	lr
.L25:
	.align	2
.L24:
	.word	CSWTCH.8
	.size	iso14443_4a_process_error, .-iso14443_4a_process_error
	.section	.rodata.CSWTCH.8,"a"
	.type	CSWTCH.8, %object
	.size	CSWTCH.8, 8
CSWTCH.8:
	.byte	0
	.byte	1
	.byte	2
	.byte	2
	.byte	2
	.byte	2
	.byte	2
	.byte	3
