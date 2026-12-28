@ Main firmware build of lib/nfc/helpers/iso14443_4_layer.c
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
	.file	"iso14443_4_layer.c"
	.text
	.section	.text.iso14443_4_layer_free,"ax",%progbits
	.align	1
	.global	iso14443_4_layer_free
	.syntax unified
	.thumb
	.thumb_func
	.type	iso14443_4_layer_free, %function
iso14443_4_layer_free:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	b	free
	.size	iso14443_4_layer_free, .-iso14443_4_layer_free
	.section	.text.iso14443_4_layer_reset,"ax",%progbits
	.align	1
	.global	iso14443_4_layer_reset
	.syntax unified
	.thumb
	.thumb_func
	.type	iso14443_4_layer_reset, %function
iso14443_4_layer_reset:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	movs	r3, #0
	strb	r3, [r0, #1]
	movs	r3, #2
	strb	r3, [r0]
	movs	r3, #255
	strb	r3, [r0, #2]
	strb	r3, [r0, #3]
	movs	r3, #1
	strb	r3, [r0, #4]
	bx	lr
	.size	iso14443_4_layer_reset, .-iso14443_4_layer_reset
	.section	.text.iso14443_4_layer_alloc,"ax",%progbits
	.align	1
	.global	iso14443_4_layer_alloc
	.syntax unified
	.thumb
	.thumb_func
	.type	iso14443_4_layer_alloc, %function
iso14443_4_layer_alloc:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, lr}
	movs	r0, #5
	bl	malloc
	bl	iso14443_4_layer_reset
	pop	{r3, pc}
	.size	iso14443_4_layer_alloc, .-iso14443_4_layer_alloc
	.section	.text.iso14443_4_layer_set_i_block,"ax",%progbits
	.align	1
	.global	iso14443_4_layer_set_i_block
	.syntax unified
	.thumb
	.thumb_func
	.type	iso14443_4_layer_set_i_block, %function
iso14443_4_layer_set_i_block:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	ldrb	r3, [r0]	@ zero_extendqisi2
	lsls	r2, r2, #3
	orr	r2, r2, r1, lsl #4
	and	r3, r3, #3
	orrs	r2, r2, r3
	strb	r2, [r0]
	bx	lr
	.size	iso14443_4_layer_set_i_block, .-iso14443_4_layer_set_i_block
	.section	.text.iso14443_4_layer_set_r_block,"ax",%progbits
	.align	1
	.global	iso14443_4_layer_set_r_block
	.syntax unified
	.thumb
	.thumb_func
	.type	iso14443_4_layer_set_r_block, %function
iso14443_4_layer_set_r_block:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	ldrb	r3, [r0]	@ zero_extendqisi2
	eor	r1, r1, #1
	and	r3, r3, #3
	orr	r3, r3, r1, lsl #4
	orr	r3, r3, r2, lsl #3
	orn	r3, r3, #95
	strb	r3, [r0]
	bx	lr
	.size	iso14443_4_layer_set_r_block, .-iso14443_4_layer_set_r_block
	.section	.text.iso14443_4_layer_set_s_block,"ax",%progbits
	.align	1
	.global	iso14443_4_layer_set_s_block
	.syntax unified
	.thumb
	.thumb_func
	.type	iso14443_4_layer_set_s_block, %function
iso14443_4_layer_set_s_block:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	cmp	r1, #0
	ite	ne
	movne	r3, #0
	moveq	r3, #48
	orr	r3, r3, r2, lsl #3
	orn	r3, r3, #61
	strb	r3, [r0]
	bx	lr
	.size	iso14443_4_layer_set_s_block, .-iso14443_4_layer_set_s_block
	.section	.text.iso14443_4_layer_encode_command,"ax",%progbits
	.align	1
	.global	iso14443_4_layer_encode_command
	.syntax unified
	.thumb
	.thumb_func
	.type	iso14443_4_layer_encode_command, %function
iso14443_4_layer_encode_command:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, lr}
	mov	r4, r0
	mov	r5, r2
	mov	r6, r1
	ldrb	r1, [r0]	@ zero_extendqisi2
	mov	r0, r2
	bl	bit_buffer_append_byte
	mov	r1, r6
	mov	r0, r5
	bl	bit_buffer_append
	ldrb	r3, [r4]	@ zero_extendqisi2
	strb	r3, [r4, #1]
	eor	r3, r3, #1
	strb	r3, [r4]
	pop	{r4, r5, r6, pc}
	.size	iso14443_4_layer_encode_command, .-iso14443_4_layer_encode_command
	.section	.text.iso14443_4_layer_decode_response,"ax",%progbits
	.align	1
	.global	iso14443_4_layer_decode_response
	.syntax unified
	.thumb
	.thumb_func
	.type	iso14443_4_layer_decode_response, %function
iso14443_4_layer_decode_response:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, r6, r7, lr}
	mov	r7, r1
	ldrb	r1, [r0, #1]	@ zero_extendqisi2
	and	r3, r1, #160
	cmp	r3, #160
	mov	r6, r0
	mov	r5, r2
	bne	.L11
	mov	r0, r2
	bl	bit_buffer_get_data
	ldrb	r4, [r0]	@ zero_extendqisi2
	ldrb	r3, [r6]	@ zero_extendqisi2
	and	r4, r4, #176
	sub	r1, r4, #160
	and	r3, r3, #3
	rsbs	r4, r1, #0
	strb	r3, [r6, #1]
	adcs	r4, r4, r1
	eor	r3, r3, #1
.L22:
	strb	r3, [r6]
.L12:
	mov	r0, r4
	pop	{r3, r4, r5, r6, r7, pc}
.L11:
	lsls	r2, r1, #27
	bpl	.L13
	mov	r0, r5
	bl	bit_buffer_get_data
	ldrb	r4, [r0]	@ zero_extendqisi2
	and	r4, r4, #176
	sub	r3, r4, #160
	rsbs	r4, r3, #0
	adcs	r4, r4, r3
	ldrb	r3, [r6]	@ zero_extendqisi2
	bic	r3, r3, #16
	b	.L22
.L13:
	and	r3, r1, #192
	cmp	r3, #192
	mov	r0, r5
	bne	.L14
	bl	bit_buffer_starts_with_byte
	mov	r4, r0
.L25:
	mov	r0, r5
	bl	bit_buffer_get_size_bytes
	cmp	r0, #1
	bls	.L12
	movs	r2, #1
	mov	r1, r5
	mov	r0, r7
	bl	bit_buffer_copy_right
	b	.L12
.L14:
	bl	bit_buffer_starts_with_byte
	mov	r4, r0
	cmp	r0, #0
	beq	.L12
	b	.L25
	.size	iso14443_4_layer_decode_response, .-iso14443_4_layer_decode_response
	.section	.rodata.iso14443_4_layer_decode_response_pwt_ext.str1.1,"aMS",%progbits,1
.LC0:
	.ascii	"RAW RX:\000"
.LC1:
	.ascii	"%02X \000"
.LC2:
	.ascii	"\015\012\000"
	.section	.text.iso14443_4_layer_decode_response_pwt_ext,"ax",%progbits
	.align	1
	.global	iso14443_4_layer_decode_response_pwt_ext
	.syntax unified
	.thumb
	.thumb_func
	.type	iso14443_4_layer_decode_response_pwt_ext, %function
iso14443_4_layer_decode_response_pwt_ext:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, r6, r7, lr}
	mov	r4, r2
	mov	r7, r0
	mov	r0, r1
	mov	r5, r1
	bl	bit_buffer_reset
	movs	r1, #0
	mov	r0, r4
	bl	bit_buffer_get_byte
	ands	r6, r0, #192
	beq	.L27
	cmp	r6, #192
	beq	.L28
.L34:
	movs	r6, #2
	b	.L29
.L27:
	ldrb	r3, [r7, #1]	@ zero_extendqisi2
	cmp	r3, r0
	bne	.L30
	movs	r2, #1
	mov	r1, r4
	mov	r0, r5
	bl	bit_buffer_copy_right
.L31:
	mov	r0, r6
	pop	{r3, r4, r5, r6, r7, pc}
.L28:
	and	r0, r0, #48
	cmp	r0, #48
	bne	.L34
	movs	r1, #1
	mov	r0, r4
	bl	bit_buffer_get_byte
	movs	r1, #242
	mov	r6, r0
	mov	r0, r5
	bl	bit_buffer_append_byte
	and	r1, r6, #63
	mov	r0, r5
	bl	bit_buffer_append_byte
.L30:
	movs	r6, #4
.L29:
	ldr	r1, .L35
	ldr	r7, .L35+4
	movs	r0, #6
	bl	furi_log_print_raw_format
	movs	r5, #0
.L32:
	mov	r0, r4
	bl	bit_buffer_get_size_bytes
	cmp	r0, r5
	bhi	.L33
	ldr	r1, .L35+8
	movs	r0, #6
	bl	furi_log_print_raw_format
	b	.L31
.L33:
	mov	r1, r5
	mov	r0, r4
	bl	bit_buffer_get_byte
	mov	r1, r7
	mov	r2, r0
	movs	r0, #6
	bl	furi_log_print_raw_format
	adds	r5, r5, #1
	b	.L32
.L36:
	.align	2
.L35:
	.word	.LC0
	.word	.LC1
	.word	.LC2
	.size	iso14443_4_layer_decode_response_pwt_ext, .-iso14443_4_layer_decode_response_pwt_ext
	.section	.text.iso14443_4_layer_set_cid,"ax",%progbits
	.align	1
	.global	iso14443_4_layer_set_cid
	.syntax unified
	.thumb
	.thumb_func
	.type	iso14443_4_layer_set_cid, %function
iso14443_4_layer_set_cid:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	strb	r1, [r0, #2]
	bx	lr
	.size	iso14443_4_layer_set_cid, .-iso14443_4_layer_set_cid
	.section	.text.iso14443_4_layer_set_nad_supported,"ax",%progbits
	.align	1
	.global	iso14443_4_layer_set_nad_supported
	.syntax unified
	.thumb
	.thumb_func
	.type	iso14443_4_layer_set_nad_supported, %function
iso14443_4_layer_set_nad_supported:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	subs	r1, r1, #1
	strb	r1, [r0, #3]
	bx	lr
	.size	iso14443_4_layer_set_nad_supported, .-iso14443_4_layer_set_nad_supported
	.section	.text.iso14443_4_layer_decode_command,"ax",%progbits
	.align	1
	.global	iso14443_4_layer_decode_command
	.syntax unified
	.thumb
	.thumb_func
	.type	iso14443_4_layer_decode_command, %function
iso14443_4_layer_decode_command:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, r8, lr}
	mov	r5, r1
	mov	r4, r0
	movs	r1, #0
	mov	r0, r5
	mov	r6, r2
	bl	bit_buffer_get_byte
	and	r3, r0, #240
	cmp	r3, #208
	mov	r7, r0
	bne	.L40
	ldrb	r3, [r4, #4]	@ zero_extendqisi2
	cbnz	r3, .L41
.L44:
	movs	r7, #0
.L42:
	mov	r0, r7
	pop	{r4, r5, r6, r7, r8, pc}
.L41:
	ldrb	r3, [r4, #2]	@ zero_extendqisi2
	cmp	r3, #255
	and	r2, r0, #15
	beq	.L43
	cmp	r3, r2
	bne	.L44
.L43:
	movs	r3, #0
	strb	r3, [r4, #4]
	movs	r1, #1
	mov	r0, r5
	bl	bit_buffer_get_byte
	lsls	r4, r0, #27
	bpl	.L45
	movs	r1, #2
	mov	r0, r5
	bl	bit_buffer_get_byte
.L45:
	mov	r0, r6
	bl	bit_buffer_reset
	mov	r1, r7
	mov	r0, r6
	bl	bit_buffer_append_byte
.L46:
	movs	r7, #4
	b	.L42
.L40:
	movs	r1, #0
	strb	r1, [r4, #4]
	mov	r0, r5
	bl	bit_buffer_get_byte
	and	r7, r0, #226
	cmp	r7, #2
	strb	r0, [r4]
	bne	.L47
	lsls	r0, r0, #28
	bpl	.L48
	movs	r1, #1
	mov	r0, r5
	bl	bit_buffer_get_byte
	ldrb	r3, [r4, #2]	@ zero_extendqisi2
	cmp	r3, #255
	and	r0, r0, #15
	beq	.L44
	cmp	r3, r0
	bne	.L44
	mov	r2, r7
.L49:
	ldrb	r3, [r4]	@ zero_extendqisi2
	lsls	r1, r3, #29
	bpl	.L50
	ldrb	r3, [r4, #3]	@ zero_extendqisi2
	cmp	r3, #255
	beq	.L44
	mov	r1, r2
	mov	r0, r5
	add	r8, r2, #1
	bl	bit_buffer_get_byte
	uxtb	r8, r8
	strb	r0, [r4, #3]
	mov	r2, r8
.L50:
	mov	r1, r5
	mov	r0, r6
	bl	bit_buffer_copy_right
	ldrb	r3, [r4]	@ zero_extendqisi2
	strb	r3, [r4, #1]
	b	.L42
.L48:
	ldrb	r3, [r4, #2]	@ zero_extendqisi2
	subs	r3, r3, #1
	uxtb	r3, r3
	cmp	r3, #253
	bls	.L44
	movs	r2, #1
	b	.L49
.L47:
	and	r3, r0, #192
	cmp	r3, #192
	bne	.L51
	lsls	r3, r0, #28
	bpl	.L52
	movs	r1, #1
	mov	r0, r5
	bl	bit_buffer_get_byte
	ldrb	r3, [r4, #2]	@ zero_extendqisi2
	cmp	r3, #255
	and	r0, r0, #15
	beq	.L44
	cmp	r3, r0
	bne	.L44
.L54:
	ldrb	r3, [r4]	@ zero_extendqisi2
	tst	r3, #48
	bne	.L44
	mov	r1, r5
	mov	r0, r6
	bl	bit_buffer_copy
	movs	r7, #12
	b	.L42
.L52:
	ldrb	r3, [r4, #2]	@ zero_extendqisi2
	subs	r3, r3, #1
	uxtb	r3, r3
	cmp	r3, #253
	bhi	.L54
	b	.L44
.L51:
	and	r3, r0, #160
	cmp	r3, #160
	bne	.L44
	eor	r3, r0, #1
	orr	r3, r3, #16
	strb	r3, [r4]
	strb	r0, [r4, #1]
	mov	r0, r6
	bl	bit_buffer_reset
	ldrb	r1, [r4]	@ zero_extendqisi2
	mov	r0, r6
	bl	bit_buffer_append_byte
	ldrb	r3, [r4]	@ zero_extendqisi2
	strb	r3, [r4, #1]
	b	.L46
	.size	iso14443_4_layer_decode_command, .-iso14443_4_layer_decode_command
	.section	.text.iso14443_4_layer_encode_response,"ax",%progbits
	.align	1
	.global	iso14443_4_layer_encode_response
	.syntax unified
	.thumb
	.thumb_func
	.type	iso14443_4_layer_encode_response, %function
iso14443_4_layer_encode_response:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, lr}
	ldrb	r3, [r0, #1]	@ zero_extendqisi2
	and	r3, r3, #226
	cmp	r3, #2
	mov	r4, r0
	mov	r6, r1
	mov	r5, r2
	bne	.L78
	mov	r0, r2
	movs	r1, #0
	bl	bit_buffer_append_byte
	ldrb	r3, [r4, #1]	@ zero_extendqisi2
	lsls	r2, r3, #28
	bpl	.L75
	ldrb	r1, [r4, #2]	@ zero_extendqisi2
	mov	r0, r5
	bl	bit_buffer_append_byte
.L75:
	ldrb	r3, [r4, #1]	@ zero_extendqisi2
	lsls	r3, r3, #29
	bpl	.L76
	ldrb	r1, [r4, #3]	@ zero_extendqisi2
	cmp	r1, #254
	beq	.L76
	mov	r0, r5
	bl	bit_buffer_append_byte
	movs	r3, #254
	strb	r3, [r4, #3]
.L77:
	ldrb	r2, [r4]	@ zero_extendqisi2
	and	r2, r2, #239
	strb	r2, [r4]
	movs	r1, #0
	mov	r0, r5
	bl	bit_buffer_set_byte
	mov	r0, r5
	mov	r1, r6
	bl	bit_buffer_append
	ldrb	r3, [r4]	@ zero_extendqisi2
	strb	r3, [r4, #1]
	movs	r0, #1
.L74:
	pop	{r4, r5, r6, pc}
.L76:
	ldrb	r3, [r4]	@ zero_extendqisi2
	bic	r3, r3, #4
	strb	r3, [r4]
	b	.L77
.L78:
	movs	r0, #0
	b	.L74
	.size	iso14443_4_layer_encode_response, .-iso14443_4_layer_encode_response
