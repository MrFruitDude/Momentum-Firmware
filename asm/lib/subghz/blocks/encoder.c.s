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
