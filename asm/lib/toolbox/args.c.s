@ Main firmware build of lib/toolbox/args.c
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
	.file	"args.c"
	.text
	.section	.text.args_get_first_word_length,"ax",%progbits
	.align	1
	.global	args_get_first_word_length
	.syntax unified
	.thumb
	.thumb_func
	.type	args_get_first_word_length, %function
args_get_first_word_length:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	movs	r2, #0
	movs	r1, #32
	mov	r4, r0
	bl	furi_string_search_char
	adds	r3, r0, #1
	bne	.L1
	mov	r0, r4
	pop	{r4, lr}
	b	furi_string_size
.L1:
	pop	{r4, pc}
	.size	args_get_first_word_length, .-args_get_first_word_length
	.section	.text.args_length,"ax",%progbits
	.align	1
	.global	args_length
	.syntax unified
	.thumb
	.thumb_func
	.type	args_length, %function
args_length:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	b	furi_string_size
	.size	args_length, .-args_length
	.section	.rodata.args_read_int_and_trim.str1.1,"aMS",%progbits,1
.LC0:
	.ascii	"  \012\015\011\000"
	.section	.text.args_read_int_and_trim,"ax",%progbits
	.align	1
	.global	args_read_int_and_trim
	.syntax unified
	.thumb
	.thumb_func
	.type	args_read_int_and_trim, %function
args_read_int_and_trim:
	@ args = 0, pretend = 0, frame = 8
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r4, r5, r6, lr}
	mov	r4, r0
	mov	r6, r1
	bl	args_get_first_word_length
	mov	r5, r0
	cbnz	r0, .L5
.L7:
	movs	r0, #0
.L6:
	add	sp, sp, #8
	@ sp needed
	pop	{r4, r5, r6, pc}
.L5:
	mov	r0, r4
	bl	furi_string_get_cstr
	movs	r3, #10
	add	r2, sp, #4
	movs	r1, #0
	bl	strint_to_int32
	cmp	r0, #0
	bne	.L7
	ldr	r3, [sp, #4]
	str	r3, [r6]
	mov	r1, r5
	mov	r0, r4
	bl	furi_string_right
	mov	r0, r4
	ldr	r1, .L8
	bl	furi_string_trim
	movs	r0, #1
	b	.L6
.L9:
	.align	2
.L8:
	.word	.LC0
	.size	args_read_int_and_trim, .-args_read_int_and_trim
	.section	.text.args_read_float_and_trim,"ax",%progbits
	.align	1
	.global	args_read_float_and_trim
	.syntax unified
	.thumb
	.thumb_func
	.type	args_read_float_and_trim, %function
args_read_float_and_trim:
	@ args = 0, pretend = 0, frame = 8
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, lr}
	vpush.64	{d8}
	sub	sp, sp, #8
	mov	r4, r0
	mov	r6, r1
	bl	args_get_first_word_length
	mov	r5, r0
	cbnz	r0, .L11
.L13:
	movs	r0, #0
.L12:
	add	sp, sp, #8
	@ sp needed
	vldm	sp!, {d8}
	pop	{r4, r5, r6, pc}
.L11:
	mov	r0, r4
	bl	furi_string_get_cstr
	add	r1, sp, #4
	bl	strtof
	mov	r0, r4
	vmov.f32	s16, s0
	bl	furi_string_get_cstr
	ldr	r3, [sp, #4]
	cmp	r3, r0
	beq	.L13
	mov	r1, r5
	mov	r0, r4
	vstr.32	s16, [r6]
	bl	furi_string_right
	mov	r0, r4
	ldr	r1, .L14
	bl	furi_string_trim
	movs	r0, #1
	b	.L12
.L15:
	.align	2
.L14:
	.word	.LC0
	.size	args_read_float_and_trim, .-args_read_float_and_trim
	.section	.text.args_read_string_and_trim,"ax",%progbits
	.align	1
	.global	args_read_string_and_trim
	.syntax unified
	.thumb
	.thumb_func
	.type	args_read_string_and_trim, %function
args_read_string_and_trim:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, lr}
	mov	r5, r0
	mov	r6, r1
	bl	args_get_first_word_length
	mov	r4, r0
	cbz	r0, .L17
	mov	r3, r0
	movs	r2, #0
	mov	r1, r5
	mov	r0, r6
	bl	furi_string_set_n
	mov	r1, r4
	mov	r0, r5
	bl	furi_string_right
	mov	r0, r5
	ldr	r1, .L19
	bl	furi_string_trim
	movs	r0, #1
.L17:
	pop	{r4, r5, r6, pc}
.L20:
	.align	2
.L19:
	.word	.LC0
	.size	args_read_string_and_trim, .-args_read_string_and_trim
	.section	.text.args_read_probably_quoted_string_and_trim,"ax",%progbits
	.align	1
	.global	args_read_probably_quoted_string_and_trim
	.syntax unified
	.thumb
	.thumb_func
	.type	args_read_probably_quoted_string_and_trim, %function
args_read_probably_quoted_string_and_trim:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, lr}
	mov	r5, r0
	mov	r6, r1
	bl	furi_string_size
	cmp	r0, #1
	bls	.L22
	movs	r1, #0
	mov	r0, r5
	bl	furi_string_get_char
	cmp	r0, #34
	mov	r1, r0
	bne	.L22
	movs	r2, #1
	mov	r0, r5
	bl	furi_string_search_char
	mov	r4, r0
	cbz	r0, .L23
	subs	r3, r0, #1
	movs	r2, #1
	mov	r1, r5
	mov	r0, r6
	bl	furi_string_set_n
	adds	r1, r4, #1
	mov	r0, r5
	bl	furi_string_right
	mov	r0, r5
	ldr	r1, .L25
	bl	furi_string_trim
	movs	r0, #1
.L23:
	pop	{r4, r5, r6, pc}
.L22:
	mov	r1, r6
	mov	r0, r5
	pop	{r4, r5, r6, lr}
	b	args_read_string_and_trim
.L26:
	.align	2
.L25:
	.word	.LC0
	.size	args_read_probably_quoted_string_and_trim, .-args_read_probably_quoted_string_and_trim
	.section	.text.args_char_to_hex,"ax",%progbits
	.align	1
	.global	args_char_to_hex
	.syntax unified
	.thumb
	.thumb_func
	.type	args_char_to_hex, %function
args_char_to_hex:
	@ args = 0, pretend = 0, frame = 8
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r2, r4, r5, lr}
	movs	r3, #0
	mov	r5, r1
	add	r1, sp, #6
	mov	r4, r2
	strb	r3, [sp, #6]
	strb	r3, [sp, #7]
	bl	hex_char_to_hex_nibble
	cbnz	r0, .L28
.L30:
	movs	r0, #0
.L29:
	add	sp, sp, #12
	@ sp needed
	pop	{r4, r5, pc}
.L28:
	add	r1, sp, #7
	mov	r0, r5
	bl	hex_char_to_hex_nibble
	cmp	r0, #0
	beq	.L30
	ldrb	r2, [sp, #6]	@ zero_extendqisi2
	ldrb	r3, [sp, #7]	@ zero_extendqisi2
	orr	r3, r3, r2, lsl #4
	strb	r3, [r4]
	b	.L29
	.size	args_char_to_hex, .-args_char_to_hex
	.section	.text.args_read_hex_bytes,"ax",%progbits
	.align	1
	.global	args_read_hex_bytes
	.syntax unified
	.thumb
	.thumb_func
	.type	args_read_hex_bytes, %function
args_read_hex_bytes:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, r6, r7, lr}
	mov	r6, r2
	mov	r7, r0
	mov	r4, r1
	bl	furi_string_get_cstr
	mov	r5, r0
	mov	r0, r7
	bl	args_get_first_word_length
	cmp	r0, r6, lsl #1
	beq	.L35
.L38:
	movs	r0, #0
.L36:
	pop	{r3, r4, r5, r6, r7, pc}
.L35:
	adds	r5, r5, #1
	add	r6, r6, r4
.L37:
	cmp	r4, r6
	bne	.L39
	movs	r0, #1
	b	.L36
.L39:
	ldrb	r1, [r5]	@ zero_extendqisi2
	ldrb	r0, [r5, #-1]	@ zero_extendqisi2
	mov	r2, r4
	bl	args_char_to_hex
	adds	r4, r4, #1
	adds	r5, r5, #2
	cmp	r0, #0
	bne	.L37
	b	.L38
	.size	args_read_hex_bytes, .-args_read_hex_bytes
	.global	__aeabi_dcmplt
	.section	.rodata.args_read_duration.str1.1,"aMS",%progbits,1
.LC1:
	.ascii	"ms\000"
.LC2:
	.ascii	"s\000"
.LC3:
	.ascii	"m\000"
.LC4:
	.ascii	"h\000"
	.global	__aeabi_ui2d
	.global	__aeabi_dmul
	.global	__aeabi_d2uiz
	.section	.text.args_read_duration,"ax",%progbits
	.align	1
	.global	args_read_duration
	.syntax unified
	.thumb
	.thumb_func
	.type	args_read_duration, %function
args_read_duration:
	@ args = 0, pretend = 0, frame = 8
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r4, r5, r6, r7, r8, lr}
	mov	r6, r2
	mov	r8, r1
	bl	furi_string_get_cstr
	mov	r7, r0
	bl	__errno
	movs	r3, #0
	str	r3, [r0]
	add	r1, sp, #4
	mov	r0, r7
	bl	strtod
	vmov	r4, r5, d0
	bl	__errno
	ldr	r3, [r0]
	cbz	r3, .L44
.L46:
	movs	r0, #0
.L45:
	add	sp, sp, #8
	@ sp needed
	pop	{r4, r5, r6, r7, r8, pc}
.L44:
	movs	r2, #0
	movs	r3, #0
	mov	r0, r4
	mov	r1, r5
	bl	__aeabi_dcmplt
	cmp	r0, #0
	bne	.L46
	ldr	r3, [sp, #4]
	cmp	r3, r7
	beq	.L46
	ldrb	r3, [r3]	@ zero_extendqisi2
	cbnz	r3, .L48
	cmp	r6, #0
	beq	.L49
	str	r6, [sp, #4]
.L48:
	ldr	r6, [sp, #4]
	ldr	r1, .L55
	mov	r0, r6
	bl	strcasecmp
	cbz	r0, .L52
	ldr	r1, .L55+4
	mov	r0, r6
	bl	strcasecmp
	cbz	r0, .L53
	ldr	r1, .L55+8
	mov	r0, r6
	bl	strcasecmp
	cbz	r0, .L54
	ldr	r1, .L55+12
	mov	r0, r6
	bl	strcasecmp
	cmp	r0, #0
	bne	.L46
	ldr	r6, .L55+16
.L51:
	mov	r0, #-1
	udiv	r0, r0, r6
	bl	__aeabi_ui2d
	mov	r2, r4
	mov	r3, r5
	bl	__aeabi_dcmplt
	cmp	r0, #0
	bne	.L46
	mov	r0, r6
	bl	__aeabi_ui2d
	mov	r2, r4
	mov	r3, r5
	bl	__aeabi_dmul
	vmov	d0, r0, r1
	bl	round
	vmov	r0, r1, d0
	bl	__aeabi_d2uiz
	str	r0, [r8]
	movs	r0, #1
	b	.L45
.L49:
	ldr	r3, .L55
	str	r3, [sp, #4]
	b	.L48
.L52:
	movs	r6, #1
	b	.L51
.L53:
	mov	r6, #1000
	b	.L51
.L54:
	movw	r6, #60000
	b	.L51
.L56:
	.align	2
.L55:
	.word	.LC1
	.word	.LC2
	.word	.LC3
	.word	.LC4
	.word	3600000
	.size	args_read_duration, .-args_read_duration
