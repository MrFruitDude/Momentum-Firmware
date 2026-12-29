@ Main firmware build of lib/one_wire/maxim_crc.c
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
	.file	"maxim_crc.c"
	.text
	.section	.text.maxim_crc8,"ax",%progbits
	.align	1
	.global	maxim_crc8
	.syntax unified
	.thumb
	.thumb_func
	.type	maxim_crc8, %function
maxim_crc8:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, lr}
	mov	r3, r0
	cbz	r0, .L2
	add	r1, r1, r0
	mov	r0, r2
.L3:
	cmp	r3, r1
	bne	.L6
	pop	{r3, r4, r5, pc}
.L2:
	mov	ip, #2
	.syntax unified
	sukima24:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L6:
	ldrb	r4, [r3], #1	@ zero_extendqisi2
	movs	r2, #8
.L5:
	eor	r5, r0, r4
	tst	r5, #1
	lsr	r0, r0, #1
	it	ne
	eorne	r0, r0, #140
	add	r2, r2, #-1
	it	ne
	uxtbne	r0, r0
	ands	r2, r2, #255
	lsr	r4, r4, #1
	bne	.L5
	b	.L3
	.size	maxim_crc8, .-maxim_crc8
