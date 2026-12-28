@ Main firmware build of lib/nfc/helpers/nfc_util.c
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
	.file	"nfc_util.c"
	.text
	.section	.text.nfc_util_even_parity8,"ax",%progbits
	.align	1
	.global	nfc_util_even_parity8
	.syntax unified
	.thumb
	.thumb_func
	.type	nfc_util_even_parity8, %function
nfc_util_even_parity8:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	ldr	r3, .L2
	ldrb	r0, [r3, r0]	@ zero_extendqisi2
	clz	r0, r0
	lsrs	r0, r0, #5
	bx	lr
.L3:
	.align	2
.L2:
	.word	nfc_util_odd_byte_parity
	.size	nfc_util_even_parity8, .-nfc_util_even_parity8
	.global	__paritysi2
	.section	.text.nfc_util_even_parity32,"ax",%progbits
	.align	1
	.global	nfc_util_even_parity32
	.syntax unified
	.thumb
	.thumb_func
	.type	nfc_util_even_parity32, %function
nfc_util_even_parity32:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, lr}
	bl	__paritysi2
	uxtb	r0, r0
	pop	{r3, pc}
	.size	nfc_util_even_parity32, .-nfc_util_even_parity32
	.section	.text.nfc_util_odd_parity8,"ax",%progbits
	.align	1
	.global	nfc_util_odd_parity8
	.syntax unified
	.thumb
	.thumb_func
	.type	nfc_util_odd_parity8, %function
nfc_util_odd_parity8:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	ldr	r3, .L6
	ldrb	r0, [r3, r0]	@ zero_extendqisi2
	bx	lr
.L7:
	.align	2
.L6:
	.word	nfc_util_odd_byte_parity
	.size	nfc_util_odd_parity8, .-nfc_util_odd_parity8
	.section	.text.nfc_util_odd_parity,"ax",%progbits
	.align	1
	.global	nfc_util_odd_parity
	.syntax unified
	.thumb
	.thumb_func
	.type	nfc_util_odd_parity, %function
nfc_util_odd_parity:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, r6, r7, lr}
	cbnz	r0, .L9
.L10:
	mov	ip, #2
	.syntax unified
	sukima68:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L9:
	cmp	r1, #0
	beq	.L10
	movs	r3, #0
	ldr	r6, .L18
	subs	r0, r0, #1
	mov	r4, r3
.L11:
	subs	r2, r2, #1
	uxtb	r2, r2
	cmp	r2, #255
	bne	.L13
	cbz	r3, .L8
	strb	r4, [r1]
.L8:
	pop	{r3, r4, r5, r6, r7, pc}
.L13:
	ldrb	r5, [r0, #1]!	@ zero_extendqisi2
	ldrb	r5, [r6, r5]	@ zero_extendqisi2
	rsb	r7, r3, #7
	lsls	r5, r5, r7
	adds	r3, r3, #1
	uxtb	r3, r3
	orrs	r4, r4, r5
	uxtb	r4, r4
	cmp	r3, #8
	ittt	eq
	strbeq	r4, [r1], #1
	moveq	r4, #0
	moveq	r3, r4
	b	.L11
.L19:
	.align	2
.L18:
	.word	nfc_util_odd_byte_parity
	.size	nfc_util_odd_parity, .-nfc_util_odd_parity
	.section	.rodata.nfc_util_odd_byte_parity,"a"
	.type	nfc_util_odd_byte_parity, %object
	.size	nfc_util_odd_byte_parity, 256
nfc_util_odd_byte_parity:
	.ascii	"\001\000\000\001\000\001\001\000\000\001\001\000\001"
	.ascii	"\000\000\001\000\001\001\000\001\000\000\001\001\000"
	.ascii	"\000\001\000\001\001\000\000\001\001\000\001\000\000"
	.ascii	"\001\001\000\000\001\000\001\001\000\001\000\000\001"
	.ascii	"\000\001\001\000\000\001\001\000\001\000\000\001\000"
	.ascii	"\001\001\000\001\000\000\001\001\000\000\001\000\001"
	.ascii	"\001\000\001\000\000\001\000\001\001\000\000\001\001"
	.ascii	"\000\001\000\000\001\001\000\000\001\000\001\001\000"
	.ascii	"\000\001\001\000\001\000\000\001\000\001\001\000\001"
	.ascii	"\000\000\001\001\000\000\001\000\001\001\000\000\001"
	.ascii	"\001\000\001\000\000\001\001\000\000\001\000\001\001"
	.ascii	"\000\001\000\000\001\000\001\001\000\000\001\001\000"
	.ascii	"\001\000\000\001\001\000\000\001\000\001\001\000\000"
	.ascii	"\001\001\000\001\000\000\001\000\001\001\000\001\000"
	.ascii	"\000\001\001\000\000\001\000\001\001\000\001\000\000"
	.ascii	"\001\000\001\001\000\000\001\001\000\001\000\000\001"
	.ascii	"\000\001\001\000\001\000\000\001\001\000\000\001\000"
	.ascii	"\001\001\000\000\001\001\000\001\000\000\001\001\000"
	.ascii	"\000\001\000\001\001\000\001\000\000\001\000\001\001"
	.ascii	"\000\000\001\001\000\001\000\000\001"
