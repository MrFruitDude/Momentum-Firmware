@ Main firmware build of lib/toolbox/hex.c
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
	.file	"hex.c"
	.text
	.section	.text.hex_char_to_hex_nibble,"ax",%progbits
	.align	1
	.global	hex_char_to_hex_nibble
	.syntax unified
	.thumb
	.thumb_func
	.type	hex_char_to_hex_nibble, %function
hex_char_to_hex_nibble:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, lr}
	cbnz	r1, .L2
	mov	ip, #2
	.syntax unified
	sukima10:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L2:
	sub	r3, r0, #48
	uxtb	r3, r3
	cmp	r3, #9
	bls	.L3
	sub	r3, r0, #65
	cmp	r3, #5
	bhi	.L4
	subs	r0, r0, #55
.L7:
	uxtb	r3, r0
.L3:
	strb	r3, [r1]
	movs	r0, #1
.L5:
	pop	{r3, pc}
.L4:
	sub	r3, r0, #97
	cmp	r3, #5
	bhi	.L6
	subs	r0, r0, #87
	b	.L7
.L6:
	movs	r0, #0
	b	.L5
	.size	hex_char_to_hex_nibble, .-hex_char_to_hex_nibble
	.section	.text.hex_char_to_uint8,"ax",%progbits
	.align	1
	.global	hex_char_to_uint8
	.syntax unified
	.thumb
	.thumb_func
	.type	hex_char_to_uint8, %function
hex_char_to_uint8:
	@ args = 0, pretend = 0, frame = 8
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r2, r4, r5, lr}
	mov	r5, r1
	mov	r4, r2
	cbnz	r2, .L9
	mov	ip, #2
	.syntax unified
	sukima66:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L9:
	add	r1, sp, #6
	bl	hex_char_to_hex_nibble
	cbnz	r0, .L10
.L12:
	movs	r0, #0
.L11:
	add	sp, sp, #12
	@ sp needed
	pop	{r4, r5, pc}
.L10:
	add	r1, sp, #7
	mov	r0, r5
	bl	hex_char_to_hex_nibble
	cmp	r0, #0
	beq	.L12
	ldrb	r2, [sp, #6]	@ zero_extendqisi2
	ldrb	r3, [sp, #7]	@ zero_extendqisi2
	orr	r3, r3, r2, lsl #4
	strb	r3, [r4]
	b	.L11
	.size	hex_char_to_uint8, .-hex_char_to_uint8
	.section	.text.hex_chars_to_uint8,"ax",%progbits
	.align	1
	.global	hex_chars_to_uint8
	.syntax unified
	.thumb
	.thumb_func
	.type	hex_chars_to_uint8, %function
hex_chars_to_uint8:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, lr}
	mov	r2, r1
	cbnz	r0, .L17
.L18:
	mov	ip, #2
	.syntax unified
	sukima117:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L17:
	cmp	r1, #0
	beq	.L18
	adds	r4, r0, #2
	movs	r0, #0
.L19:
	ldrb	r3, [r4, #-2]	@ zero_extendqisi2
	cbz	r3, .L20
	ldrb	r1, [r4, #-1]	@ zero_extendqisi2
	cbnz	r1, .L21
.L20:
	pop	{r3, r4, r5, pc}
.L21:
	mov	r0, r3
	adds	r5, r2, #1
	bl	hex_char_to_uint8
	adds	r4, r4, #2
	cmp	r0, #0
	beq	.L20
	mov	r2, r5
	b	.L19
	.size	hex_chars_to_uint8, .-hex_chars_to_uint8
	.section	.text.hex_chars_to_uint64,"ax",%progbits
	.align	1
	.global	hex_chars_to_uint64
	.syntax unified
	.thumb
	.thumb_func
	.type	hex_chars_to_uint64, %function
hex_chars_to_uint64:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, r6, r7, lr}
	mov	r6, r0
	cbnz	r0, .L29
.L37:
	mov	ip, #2
	.syntax unified
	sukima166:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L29:
	cmp	r1, #0
	beq	.L37
	movs	r4, #0
	adds	r5, r1, #7
	adds	r7, r0, #1
.L30:
	ldrb	r1, [r7, r4, lsl #1]	@ zero_extendqisi2
	ldrb	r0, [r6, r4, lsl #1]	@ zero_extendqisi2
	subs	r2, r5, r4
	bl	hex_char_to_uint8
	cbz	r0, .L31
	adds	r4, r4, #1
	cmp	r4, #8
	bne	.L30
.L31:
	pop	{r3, r4, r5, r6, r7, pc}
	.size	hex_chars_to_uint64, .-hex_chars_to_uint64
	.section	.rodata.uint8_to_hex_chars.str1.1,"aMS",%progbits,1
.LC0:
	.ascii	"0123456789ABCDEF\000"
	.section	.text.uint8_to_hex_chars,"ax",%progbits
	.align	1
	.global	uint8_to_hex_chars
	.syntax unified
	.thumb
	.thumb_func
	.type	uint8_to_hex_chars, %function
uint8_to_hex_chars:
	@ args = 0, pretend = 0, frame = 24
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, lr}
	mov	r5, r1
	sub	sp, sp, #28
	mov	r4, r0
	cbnz	r0, .L39
.L45:
	mov	ip, #2
	.syntax unified
	sukima212:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L39:
	cmp	r1, #0
	beq	.L45
	ldr	r3, .L46
	add	r6, sp, #4
	add	ip, r3, #16
.L41:
	ldr	r0, [r3]	@ unaligned
	ldr	r1, [r3, #4]	@ unaligned
	mov	r7, r6
	stmia	r7!, {r0, r1}
	adds	r3, r3, #8
	cmp	r3, ip
	mov	r6, r7
	bne	.L41
	ldrb	r3, [r3]	@ zero_extendqisi2
	strb	r3, [r7]
.L42:
	subs	r1, r2, #1
	bpl	.L43
	add	sp, sp, #28
	@ sp needed
	pop	{r4, r5, r6, r7, pc}
.L43:
	asrs	r3, r1, #1
	and	r2, r2, #1
	ldrb	r3, [r4, r3]	@ zero_extendqisi2
	lsls	r2, r2, #2
	asrs	r3, r3, r2
	and	r3, r3, #15
	adds	r3, r3, #24
	add	r3, sp, r3
	mov	r2, r1
	ldrb	r3, [r3, #-20]	@ zero_extendqisi2
	strb	r3, [r5, r1]
	b	.L42
.L47:
	.align	2
.L46:
	.word	.LC0
	.size	uint8_to_hex_chars, .-uint8_to_hex_chars
