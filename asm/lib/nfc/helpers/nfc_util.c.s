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
	eor	r0, r0, r0, lsr #4
	movw	r3, #38505
	and	r0, r0, #15
	lsr	r0, r3, r0
	mvns	r0, r0
	and	r0, r0, #1
	bx	lr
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
	eor	r0, r0, r0, lsr #4
	movw	r3, #38505
	and	r0, r0, #15
	lsr	r0, r3, r0
	and	r0, r0, #1
	bx	lr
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
	cbnz	r0, .L5
.L6:
	mov	ip, #2
	.syntax unified
	sukima64:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L5:
	cmp	r1, #0
	beq	.L6
	movs	r4, #0
	subs	r0, r0, #1
	mov	r5, r4
	movw	r6, #38505
.L7:
	subs	r2, r2, #1
	uxtb	r2, r2
	cmp	r2, #255
	bne	.L9
	cbz	r4, .L4
	strb	r5, [r1]
.L4:
	pop	{r3, r4, r5, r6, r7, pc}
.L9:
	ldrb	r3, [r0, #1]!	@ zero_extendqisi2
	eor	r3, r3, r3, lsr #4
	and	r3, r3, #15
	lsr	r3, r6, r3
	rsb	r7, r4, #7
	and	r3, r3, #1
	lsls	r3, r3, r7
	adds	r4, r4, #1
	uxtb	r4, r4
	orrs	r3, r3, r5
	uxtb	r5, r3
	cmp	r4, #8
	ittt	eq
	strbeq	r5, [r1], #1
	moveq	r5, #0
	moveq	r4, r5
	b	.L7
	.size	nfc_util_odd_parity, .-nfc_util_odd_parity
