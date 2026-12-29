@ Main firmware build of lib/subghz/blocks/encoder.c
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
	.file	"encoder.c"
	.text
	.section	.text.subghz_protocol_blocks_set_bit_array,"ax",%progbits
	.align	1
	.global	subghz_protocol_blocks_set_bit_array
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_blocks_set_bit_array, %function
subghz_protocol_blocks_set_bit_array:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	cmp	r2, r3, lsl #3
	push	{r3, r4, r5, lr}
	bcc	.L2
	mov	ip, #2
	.syntax unified
	sukima12:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L2:
	lsrs	r5, r2, #3
	mvns	r2, r2
	and	r2, r2, #7
	movs	r4, #1
	ldrb	r3, [r1, r5]	@ zero_extendqisi2
	lsl	r2, r4, r2
	cbz	r0, .L3
	orrs	r3, r3, r2
	uxtb	r3, r3
.L4:
	strb	r3, [r1, r5]
	pop	{r3, r4, r5, pc}
.L3:
	bic	r3, r3, r2
	b	.L4
	.size	subghz_protocol_blocks_set_bit_array, .-subghz_protocol_blocks_set_bit_array
	.section	.text.subghz_protocol_blocks_get_bit_array,"ax",%progbits
	.align	1
	.global	subghz_protocol_blocks_get_bit_array
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_blocks_get_bit_array, %function
subghz_protocol_blocks_get_bit_array:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	lsrs	r3, r1, #3
	mvns	r1, r1
	ldrb	r0, [r0, r3]	@ zero_extendqisi2
	and	r1, r1, #7
	asrs	r0, r0, r1
	and	r0, r0, #1
	bx	lr
	.size	subghz_protocol_blocks_get_bit_array, .-subghz_protocol_blocks_get_bit_array
	.section	.rodata.subghz_protocol_blocks_get_upload_from_bit_array.str1.1,"aMS",%progbits,1
.LC0:
	.ascii	"SubGhz: Encoder buffer overflow\000"
	.section	.text.subghz_protocol_blocks_get_upload_from_bit_array,"ax",%progbits
	.align	1
	.global	subghz_protocol_blocks_get_upload_from_bit_array
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_blocks_get_upload_from_bit_array, %function
subghz_protocol_blocks_get_upload_from_bit_array:
	@ args = 8, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, r6, r7, r8, r9, r10, fp, lr}
	mov	r10, r3
	ldrb	r3, [sp, #44]	@ zero_extendqisi2
	cmp	r3, #1
	mov	r8, r0
	mov	r9, r1
	bne	.L13
	ands	r5, r1, #7
	beq	.L7
	rsb	r5, r5, #8
.L7:
	mov	r1, r5
	mov	r0, r8
	bl	subghz_protocol_blocks_get_bit_array
	ldr	r4, [sp, #40]
	add	fp, r5, #1
	mov	r6, r0
	movs	r7, #0
	add	r5, r5, r9
.L8:
	cmp	r5, fp
	bhi	.L12
	add	r1, fp, #-1
	mov	r0, r8
	bl	subghz_protocol_blocks_get_bit_array
	bic	r4, r4, #-1073741824
	adds	r0, r0, #1
	orr	r4, r4, r0, lsl #30
	str	r4, [r2, r7, lsl #2]
	adds	r0, r7, #1
	pop	{r3, r4, r5, r6, r7, r8, r9, r10, fp, pc}
.L13:
	movs	r5, #0
	b	.L7
.L12:
	mov	r1, fp
	mov	r0, r8
	bl	subghz_protocol_blocks_get_bit_array
	cmp	r0, r6
	bne	.L9
	ldr	r3, [sp, #40]
	add	r4, r4, r3
.L10:
	add	fp, fp, #1
	b	.L8
.L9:
	cmp	r7, r10
	bls	.L11
	ldr	ip, .L17
	.syntax unified
	sukima139:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L11:
	add	r1, fp, #-1
	mov	r0, r8
	bl	subghz_protocol_blocks_get_bit_array
	bic	r4, r4, #-1073741824
	adds	r0, r0, #1
	orr	r4, r4, r0, lsl #30
	eor	r6, r6, #1
	str	r4, [r2, r7, lsl #2]
	uxtb	r6, r6
	ldr	r4, [sp, #40]
	adds	r7, r7, #1
	b	.L10
.L18:
	.align	2
.L17:
	.word	.LC0
	.size	subghz_protocol_blocks_get_upload_from_bit_array, .-subghz_protocol_blocks_get_upload_from_bit_array
	.section	.text.subghz_block_encoder_alloc,"ax",%progbits
	.align	1
	.global	subghz_block_encoder_alloc
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_block_encoder_alloc, %function
subghz_block_encoder_alloc:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, r6, r7, lr}
	mov	r6, r0
	mov	r0, r1
	mov	r5, r2
	mov	r7, r3
	bl	malloc
	ldr	r3, [r6]
	str	r6, [r0]
	mov	r4, r0
	str	r3, [r0, #24]
	str	r7, [r0, #8]
	str	r5, [r0, #16]
	lsls	r0, r5, #2
	bl	malloc
	str	r0, [r4, #20]
	mov	r0, r4
	pop	{r3, r4, r5, r6, r7, pc}
	.size	subghz_block_encoder_alloc, .-subghz_block_encoder_alloc
	.section	.text.subghz_block_upload_bits,"ax",%progbits
	.align	1
	.global	subghz_block_upload_bits
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_block_upload_bits, %function
subghz_block_upload_bits:
	@ args = 8, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, r8, r9, r10, lr}
	ldrb	ip, [sp, #32]	@ zero_extendqisi2
	ldr	lr, [sp, #36]
	mov	r4, ip
	mov	r7, r0
.L21:
	cbnz	r4, .L23
	add	r0, r0, ip, lsl #3
	pop	{r4, r5, r6, r7, r8, r9, r10, pc}
.L23:
	subs	r4, r4, #1
	uxtb	r4, r4
	rsb	r8, r4, #32
	lsl	r8, r3, r8
	sub	r6, r4, #32
	lsr	r5, r2, r4
	orr	r5, r5, r8
	lsr	r6, r3, r6
	orrs	r5, r5, r6
	and	r5, r5, #1
	ldrb	r9, [r1, #8]	@ zero_extendqisi2
	ldrh	r6, [r1, r5, lsl #2]
	add	r8, r1, r5, lsl #2
	cmp	r9, #0
	ldrh	r5, [r8, #2]
	mul	r6, lr, r6
	mov	r8, r7
	ite	ne
	movne	r10, #2
	moveq	r10, #1
	bic	r6, r6, #-1073741824
	mul	r5, lr, r5
	orr	r6, r6, r10, lsl #30
	str	r6, [r8], #8
	ite	ne
	movne	r9, #1
	moveq	r9, #2
	bic	r5, r5, #-1073741824
	orr	r5, r5, r9, lsl #30
	str	r5, [r7, #4]
	mov	r7, r8
	b	.L21
	.size	subghz_block_upload_bits, .-subghz_block_upload_bits
	.section	.text.subghz_block_upload_pairs,"ax",%progbits
	.align	1
	.global	subghz_block_upload_pairs
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_block_upload_pairs, %function
subghz_block_upload_pairs:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, lr}
	mov	r5, r0
	mov	r3, r5
	mov	r0, r1
	bic	r2, r2, #-1073741824
	movs	r6, #2
	movs	r7, #1
.L26:
	subs	r0, r0, #1
	bcs	.L27
	add	r0, r5, r1, lsl #3
	pop	{r4, r5, r6, r7, pc}
.L27:
	ldr	r4, [r3]
	bfi	r4, r2, #0, #30
	str	r4, [r3]
	ubfx	r4, r4, #24, #8
	bfi	r4, r6, #6, #2
	strb	r4, [r3, #3]
	ldr	r4, [r3, #4]
	bfi	r4, r2, #0, #30
	str	r4, [r3, #4]
	ubfx	r4, r4, #24, #8
	bfi	r4, r7, #6, #2
	strb	r4, [r3, #7]
	adds	r3, r3, #8
	b	.L26
	.size	subghz_block_upload_pairs, .-subghz_block_upload_pairs
	.section	.text.subghz_block_upload_edges,"ax",%progbits
	.align	1
	.global	subghz_block_upload_edges
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_block_upload_edges, %function
subghz_block_upload_edges:
	@ args = 4, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, lr}
	ldr	r6, [sp, #20]
	mov	r7, r0
	mov	r5, r7
	add	r0, r2, r3, lsl #1
.L29:
	cmp	r2, r0
	bne	.L30
	add	r0, r7, r3, lsl #2
	pop	{r4, r5, r6, r7, pc}
.L30:
	ldrh	r4, [r2], #2
	muls	r4, r6, r4
	add	ip, r1, #1
	bic	r4, r4, #-1073741824
	orr	r4, r4, ip, lsl #30
	str	r4, [r5], #4
	eor	r1, r1, #1
	b	.L29
	.size	subghz_block_upload_edges, .-subghz_block_upload_edges
	.section	.text.subghz_block_upload_manchester,"ax",%progbits
	.align	1
	.global	subghz_block_upload_manchester
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_block_upload_manchester, %function
subghz_block_upload_manchester:
	@ args = 8, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, r8, lr}
	ldr	r7, [sp, #28]
	ldrb	r4, [sp, #24]	@ zero_extendqisi2
	bic	ip, r7, #-1073741824
.L32:
	cbnz	r4, .L36
	pop	{r4, r5, r6, r7, r8, pc}
.L36:
	subs	r4, r4, #1
	uxtb	r4, r4
	rsb	lr, r4, #32
	lsl	lr, r3, lr
	sub	r6, r4, #32
	lsr	r5, r2, r4
	orr	r5, r5, lr
	lsr	r6, r3, r6
	orrs	r5, r5, r6
	and	r5, r5, #1
	cmp	r5, r1, lsr #1
	ite	ne
	movne	lr, #1
	moveq	lr, #0
	mov	r8, #2
.L35:
	lsls	r5, r1, #31
	eor	lr, lr, #1
	bpl	.L33
	ldr	r5, [r0, #-4]
	ubfx	r6, r5, #24, #8
	and	r6, r6, #192
	cmp	r6, #128
	ite	ne
	movne	r6, #0
	moveq	r6, #1
	cmp	lr, r6
	bne	.L33
	ubfx	r6, r5, #0, #30
	add	r6, r6, r7
	bfi	r5, r6, #0, #30
	str	r5, [r0, #-4]
.L34:
	cmp	r8, #1
	orr	r1, r1, #1
	beq	.L32
	mov	r8, #1
	b	.L35
.L33:
	add	r5, lr, #1
	orr	r5, ip, r5, lsl #30
	str	r5, [r0], #4
	b	.L34
	.size	subghz_block_upload_manchester, .-subghz_block_upload_manchester
	.section	.text.subghz_block_upload_pause,"ax",%progbits
	.align	1
	.global	subghz_block_upload_pause
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_block_upload_pause, %function
subghz_block_upload_pause:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	ldrb	r3, [r0, #-1]	@ zero_extendqisi2
	and	r3, r3, #192
	cmp	r3, #128
	it	ne
	subne	r0, r0, #4
	bic	r1, r1, #-1073741824
	orr	r1, r1, #1073741824
	str	r1, [r0], #4
	bx	lr
	.size	subghz_block_upload_pause, .-subghz_block_upload_pause
	.section	.rodata.subghz_block_encoder_upload.str1.1,"aMS",%progbits,1
@ Furi log format
.LC1:
	.ascii	"Size upload exceeds allocated encoder b"
	.ascii	"uffer.\000"
.LC2:
	.ascii	"SubGhzBlockEncoder\000"
	.section	.text.subghz_block_encoder_upload,"ax",%progbits
	.align	1
	.global	subghz_block_encoder_upload
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_block_encoder_upload, %function
subghz_block_encoder_upload:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r2, r4, r5, r6, r7, r8, r9, r10, fp, lr}
	mov	r4, r1
	ldrb	r1, [r1, #13]	@ zero_extendqisi2
	ldrb	r7, [r4, #11]	@ zero_extendqisi2
	ldrh	r9, [r0, #52]
	ldrb	r8, [r4, #12]	@ zero_extendqisi2
	mov	r5, r0
	movs	r0, #2
	smlabb	r3, r0, r1, r7
	mov	r6, r2
	add	r3, r3, r9, lsl #1
	ldr	r2, [r5, #16]
	add	r3, r3, r8
	cmp	r2, r3
	bcs	.L47
	ldr	r2, .L53
	ldr	r1, .L53+4
	bl	furi_log_print_format
	movs	r0, #0
.L48:
	add	sp, sp, #12
	@ sp needed
	pop	{r4, r5, r6, r7, r8, r9, r10, fp, pc}
.L47:
	mov	fp, r4
	ldrb	r10, [r4, #8]	@ zero_extendqisi2
	ldrh	r2, [fp], #18
	str	r3, [r5, #16]
	muls	r2, r6, r2
	ldr	r0, [r5, #20]
	bl	subghz_block_upload_pairs
	eor	r1, r10, r7
	mov	r3, r7
	mov	r2, fp
	and	r1, r1, #1
	str	r6, [sp]
	bl	subghz_block_upload_edges
	uxtb	r3, r9
	str	r6, [sp, #4]
	str	r3, [sp]
	ldrd	r2, r3, [r5, #32]
	mov	r1, r4
	bl	subghz_block_upload_bits
	and	r2, r2, #1
	add	r2, r4, r2, lsl #1
	ldrh	r3, [r2, #14]
	cbz	r3, .L49
	ldr	r2, [r0, #-4]
	muls	r3, r6, r3
	bfi	r2, r3, #0, #30
	str	r2, [r0, #-4]
.L49:
	add	r2, r7, #9
	str	r6, [sp]
	mov	r3, r8
	add	r2, r4, r2, lsl #1
	mov	r1, r10
	bl	subghz_block_upload_edges
	movs	r0, #1
	b	.L48
.L54:
	.align	2
.L53:
	.word	.LC1
	.word	.LC2
	.size	subghz_block_encoder_upload, .-subghz_block_encoder_upload
	.section	.rodata.subghz_block_encoder_read_repeat.str1.1,"aMS",%progbits,1
.LC3:
	.ascii	"Repeat\000"
	.section	.text.subghz_block_encoder_read_repeat,"ax",%progbits
	.align	1
	.global	subghz_block_encoder_read_repeat
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_block_encoder_read_repeat, %function
subghz_block_encoder_read_repeat:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	mov	r2, r0
	movs	r3, #1
	mov	r0, r1
	adds	r2, r2, #8
	ldr	r1, .L56
	b	flipper_format_read_uint32
.L57:
	.align	2
.L56:
	.word	.LC3
	.size	subghz_block_encoder_read_repeat, .-subghz_block_encoder_read_repeat
	.section	.text.subghz_block_encoder_load,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_block_encoder_load, %function
subghz_block_encoder_load:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, lr}
	mov	r5, r0
	mov	r6, r1
	adds	r0, r0, #24
	cbz	r2, .L59
	bl	subghz_block_generic_deserialize_check_count_bit
.L62:
	mov	r4, r0
	cbnz	r0, .L58
	mov	r1, r6
	mov	r0, r5
	bl	subghz_block_encoder_read_repeat
.L58:
	mov	r0, r4
	pop	{r4, r5, r6, pc}
.L59:
	bl	subghz_block_generic_deserialize
	b	.L62
	.size	subghz_block_encoder_load, .-subghz_block_encoder_load
	.section	.text.subghz_block_encoder_deserialize,"ax",%progbits
	.align	1
	.global	subghz_block_encoder_deserialize
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_block_encoder_deserialize, %function
subghz_block_encoder_deserialize:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	b	subghz_block_encoder_load
	.size	subghz_block_encoder_deserialize, .-subghz_block_encoder_deserialize
	.section	.text.subghz_block_encoder_start,"ax",%progbits
	.align	1
	.global	subghz_block_encoder_start
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_block_encoder_start, %function
subghz_block_encoder_start:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	mov	r4, r0
	bl	subghz_block_encoder_upload
	cbz	r0, .L66
	movs	r3, #1
	strb	r3, [r4, #4]
	movs	r0, #0
.L64:
	pop	{r4, pc}
.L66:
	mvn	r0, #11
	b	.L64
	.size	subghz_block_encoder_start, .-subghz_block_encoder_start
	.section	.text.subghz_block_encoder_deserialize_pwm,"ax",%progbits
	.align	1
	.global	subghz_block_encoder_deserialize_pwm
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_block_encoder_deserialize_pwm, %function
subghz_block_encoder_deserialize_pwm:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, lr}
	mov	r4, r2
	ldrb	r2, [r2, #10]	@ zero_extendqisi2
	mov	r5, r0
	bl	subghz_block_encoder_load
	cbnz	r0, .L67
	mov	r1, r4
	mov	r0, r5
	movs	r2, #1
	pop	{r3, r4, r5, lr}
	b	subghz_block_encoder_start
.L67:
	pop	{r3, r4, r5, pc}
	.size	subghz_block_encoder_deserialize_pwm, .-subghz_block_encoder_deserialize_pwm
	.section	.rodata.subghz_block_encoder_save.str1.1,"aMS",%progbits,1
.LC4:
	.ascii	"Key\000"
	.section	.text.subghz_block_encoder_save,"ax",%progbits
	.align	1
	.global	subghz_block_encoder_save
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_block_encoder_save, %function
subghz_block_encoder_save:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, lr}
	mov	r4, r0
	mov	r0, r1
	mov	r5, r1
	bl	subghz_block_rewind
	cbnz	r0, .L70
.L72:
	movs	r0, #0
.L71:
	pop	{r3, r4, r5, pc}
.L70:
	ldrd	r2, [r4, #32]
	ldr	r1, .L76
	mov	r0, r5
	bl	subghz_block_update_hex64
	cmp	r0, #0
	beq	.L72
	movs	r3, #1
	strb	r3, [r4, #4]
	b	.L71
.L77:
	.align	2
.L76:
	.word	.LC4
	.size	subghz_block_encoder_save, .-subghz_block_encoder_save
