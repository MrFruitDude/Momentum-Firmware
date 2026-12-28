@ Main firmware build of lib/nfc/protocols/ntag4xx/ntag4xx_i.c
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
	.file	"ntag4xx_i.c"
	.text
	.section	.text.ntag4xx_process_error,"ax",%progbits
	.align	1
	.global	ntag4xx_process_error
	.syntax unified
	.thumb
	.thumb_func
	.type	ntag4xx_process_error, %function
ntag4xx_process_error:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	cmp	r0, #4
	it	cs
	movcs	r0, #2
	bx	lr
	.size	ntag4xx_process_error, .-ntag4xx_process_error
	.section	.text.ntag4xx_process_status_code,"ax",%progbits
	.align	1
	.global	ntag4xx_process_status_code
	.syntax unified
	.thumb
	.thumb_func
	.type	ntag4xx_process_status_code, %function
ntag4xx_process_status_code:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	subs	r0, r0, #0
	it	ne
	movne	r0, #1
	lsls	r0, r0, #1
	bx	lr
	.size	ntag4xx_process_status_code, .-ntag4xx_process_status_code
	.section	.text.ntag4xx_version_parse,"ax",%progbits
	.align	1
	.global	ntag4xx_version_parse
	.syntax unified
	.thumb
	.thumb_func
	.type	ntag4xx_version_parse, %function
ntag4xx_version_parse:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, lr}
	mov	r4, r0
	mov	r0, r1
	mov	r6, r1
	bl	bit_buffer_get_size_bytes
	sub	r3, r0, #28
	cmp	r3, #1
	mov	r5, r0
	bhi	.L8
	mov	r0, r6
	movs	r2, #29
	mov	r1, r4
	bl	bit_buffer_write_bytes
	ldrb	r0, [r4, #1]	@ zero_extendqisi2
	cmp	r5, #28
	it	eq
	moveq	r3, #0
	and	r0, r0, #15
	it	eq
	strbeq	r3, [r4, #28]
	subs	r3, r0, #4
	rsbs	r0, r3, #0
	adcs	r0, r0, r3
.L6:
	pop	{r4, r5, r6, pc}
.L8:
	movs	r0, #0
	b	.L6
	.size	ntag4xx_version_parse, .-ntag4xx_version_parse
	.section	.rodata.ntag4xx_version_load.str1.1,"aMS",%progbits,1
.LC0:
	.ascii	"PICC Version\000"
	.section	.text.ntag4xx_version_load,"ax",%progbits
	.align	1
	.global	ntag4xx_version_load
	.syntax unified
	.thumb
	.thumb_func
	.type	ntag4xx_version_load, %function
ntag4xx_version_load:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	mov	r2, r0
	movs	r3, #29
	mov	r0, r1
	ldr	r1, .L10
	b	flipper_format_read_hex
.L11:
	.align	2
.L10:
	.word	.LC0
	.size	ntag4xx_version_load, .-ntag4xx_version_load
	.section	.text.ntag4xx_version_save,"ax",%progbits
	.align	1
	.global	ntag4xx_version_save
	.syntax unified
	.thumb
	.thumb_func
	.type	ntag4xx_version_save, %function
ntag4xx_version_save:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	mov	r2, r0
	movs	r3, #29
	mov	r0, r1
	ldr	r1, .L13
	b	flipper_format_write_hex
.L14:
	.align	2
.L13:
	.word	.LC0
	.size	ntag4xx_version_save, .-ntag4xx_version_save
