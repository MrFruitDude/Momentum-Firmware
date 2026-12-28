@ Main firmware build of lib/u8g2/u8x8_cad.c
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
	.file	"u8x8_cad.c"
	.text
	.section	.text.u8x8_i2c_data_transfer,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	u8x8_i2c_data_transfer, %function
u8x8_i2c_data_transfer:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, r6, r7, lr}
	mov	r4, r0
	mov	r6, r2
	mov	r5, r1
	bl	u8x8_byte_StartTransfer
	movs	r1, #64
	mov	r0, r4
	bl	u8x8_byte_SendByte
	ldr	r7, [r4, #16]
	mov	r3, r6
	mov	r2, r5
	mov	r0, r4
	movs	r1, #23
	blx	r7
	mov	r0, r4
	pop	{r3, r4, r5, r6, r7, lr}
	b	u8x8_byte_EndTransfer
	.size	u8x8_i2c_data_transfer, .-u8x8_i2c_data_transfer
	.section	.text.u8x8_cad_SendCmd,"ax",%progbits
	.align	1
	.global	u8x8_cad_SendCmd
	.syntax unified
	.thumb
	.thumb_func
	.type	u8x8_cad_SendCmd, %function
u8x8_cad_SendCmd:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	push	{r4}
	ldr	r4, [r0, #12]
	mov	r2, r1
	mov	ip, r4
	movs	r3, #0
	ldr	r4, [sp], #4
	movs	r1, #21
	bx	ip
	.size	u8x8_cad_SendCmd, .-u8x8_cad_SendCmd
	.section	.text.u8x8_cad_SendArg,"ax",%progbits
	.align	1
	.global	u8x8_cad_SendArg
	.syntax unified
	.thumb
	.thumb_func
	.type	u8x8_cad_SendArg, %function
u8x8_cad_SendArg:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	push	{r4}
	ldr	r4, [r0, #12]
	mov	r2, r1
	mov	ip, r4
	movs	r3, #0
	ldr	r4, [sp], #4
	movs	r1, #22
	bx	ip
	.size	u8x8_cad_SendArg, .-u8x8_cad_SendArg
	.section	.text.u8x8_cad_SendMultipleArg,"ax",%progbits
	.align	1
	.global	u8x8_cad_SendMultipleArg
	.syntax unified
	.thumb
	.thumb_func
	.type	u8x8_cad_SendMultipleArg, %function
u8x8_cad_SendMultipleArg:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, r6, r7, lr}
	mov	r5, r0
	mov	r4, r1
	mov	r6, r2
.L5:
	cbnz	r4, .L6
	movs	r0, #1
	pop	{r3, r4, r5, r6, r7, pc}
.L6:
	ldr	r7, [r5, #12]
	movs	r3, #0
	mov	r2, r6
	movs	r1, #22
	mov	r0, r5
	subs	r4, r4, #1
	blx	r7
	uxtb	r4, r4
	b	.L5
	.size	u8x8_cad_SendMultipleArg, .-u8x8_cad_SendMultipleArg
	.section	.text.u8x8_cad_SendData,"ax",%progbits
	.align	1
	.global	u8x8_cad_SendData
	.syntax unified
	.thumb
	.thumb_func
	.type	u8x8_cad_SendData, %function
u8x8_cad_SendData:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	push	{r4}
	ldr	r4, [r0, #12]
	mov	r3, r2
	mov	ip, r4
	mov	r2, r1
	ldr	r4, [sp], #4
	movs	r1, #23
	bx	ip
	.size	u8x8_cad_SendData, .-u8x8_cad_SendData
	.section	.text.u8x8_cad_StartTransfer,"ax",%progbits
	.align	1
	.global	u8x8_cad_StartTransfer
	.syntax unified
	.thumb
	.thumb_func
	.type	u8x8_cad_StartTransfer, %function
u8x8_cad_StartTransfer:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	push	{r4}
	ldr	r4, [r0, #12]
	movs	r3, #0
	mov	ip, r4
	mov	r2, r3
	ldr	r4, [sp], #4
	movs	r1, #24
	bx	ip
	.size	u8x8_cad_StartTransfer, .-u8x8_cad_StartTransfer
	.section	.text.u8x8_cad_EndTransfer,"ax",%progbits
	.align	1
	.global	u8x8_cad_EndTransfer
	.syntax unified
	.thumb
	.thumb_func
	.type	u8x8_cad_EndTransfer, %function
u8x8_cad_EndTransfer:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	push	{r4}
	ldr	r4, [r0, #12]
	movs	r3, #0
	mov	ip, r4
	mov	r2, r3
	ldr	r4, [sp], #4
	movs	r1, #25
	bx	ip
	.size	u8x8_cad_EndTransfer, .-u8x8_cad_EndTransfer
	.section	.text.u8x8_cad_vsendf,"ax",%progbits
	.align	1
	.global	u8x8_cad_vsendf
	.syntax unified
	.thumb
	.thumb_func
	.type	u8x8_cad_vsendf, %function
u8x8_cad_vsendf:
	@ args = 0, pretend = 0, frame = 8
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r4, r5, r6, lr}
	mov	r5, r1
	mov	r4, r0
	mov	r6, r2
	bl	u8x8_cad_StartTransfer
	subs	r5, r5, #1
.L11:
	ldrb	r3, [r5, #1]!	@ zero_extendqisi2
	cbnz	r3, .L15
	mov	r0, r4
	bl	u8x8_cad_EndTransfer
	add	sp, sp, #8
	@ sp needed
	pop	{r4, r5, r6, pc}
.L15:
	ldrb	r1, [r6], #4	@ zero_extendqisi2
	strb	r1, [sp, #7]
	cmp	r3, #99
	beq	.L12
	cmp	r3, #100
	beq	.L13
	cmp	r3, #97
	bne	.L11
	mov	r0, r4
	bl	u8x8_cad_SendArg
	b	.L11
.L12:
	mov	r0, r4
	bl	u8x8_cad_SendCmd
	b	.L11
.L13:
	add	r2, sp, #7
	movs	r1, #1
	mov	r0, r4
	bl	u8x8_cad_SendData
	b	.L11
	.size	u8x8_cad_vsendf, .-u8x8_cad_vsendf
	.section	.text.u8x8_SendF,"ax",%progbits
	.align	1
	.global	u8x8_SendF
	.syntax unified
	.thumb
	.thumb_func
	.type	u8x8_SendF, %function
u8x8_SendF:
	@ args = 4, pretend = 12, frame = 8
	@ frame_needed = 0, uses_anonymous_args = 1
	push	{r1, r2, r3}
	push	{r0, r1, lr}
	add	r2, sp, #12
	ldr	r1, [r2], #4
	str	r2, [sp, #4]
	bl	u8x8_cad_vsendf
	add	sp, sp, #8
	@ sp needed
	ldr	lr, [sp], #4
	add	sp, sp, #12
	bx	lr
	.size	u8x8_SendF, .-u8x8_SendF
	.section	.text.u8x8_cad_SendSequence,"ax",%progbits
	.align	1
	.global	u8x8_cad_SendSequence
	.syntax unified
	.thumb
	.thumb_func
	.type	u8x8_cad_SendSequence, %function
u8x8_cad_SendSequence:
	@ args = 0, pretend = 0, frame = 8
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r4, r5, r6, lr}
	mov	r5, r0
	mov	r4, r1
.L18:
	ldrb	r1, [r4]	@ zero_extendqisi2
	cmp	r1, #25
	bhi	.L19
	cmp	r1, #23
	bhi	.L20
	beq	.L21
	cmp	r1, #20
	bls	.L17
	ldrb	r2, [r4, #1]	@ zero_extendqisi2
	ldr	r6, [r5, #12]
	strb	r2, [sp, #7]
	movs	r3, #0
	mov	r0, r5
	blx	r6
.L26:
	adds	r4, r4, #2
	b	.L18
.L19:
	cmp	r1, #254
	beq	.L24
.L17:
	add	sp, sp, #8
	@ sp needed
	pop	{r4, r5, r6, pc}
.L21:
	ldrb	r3, [r4, #1]	@ zero_extendqisi2
	strb	r3, [sp, #7]
	add	r2, sp, #7
	movs	r1, #1
	mov	r0, r5
	bl	u8x8_cad_SendData
	b	.L26
.L20:
	movs	r3, #0
	ldr	r6, [r5, #12]
	mov	r2, r3
	mov	r0, r5
	adds	r4, r4, #1
	blx	r6
	b	.L18
.L24:
	ldrb	r2, [r4, #1]	@ zero_extendqisi2
	strb	r2, [sp, #7]
	movs	r1, #41
	mov	r0, r5
	bl	u8x8_gpio_call
	b	.L26
	.size	u8x8_cad_SendSequence, .-u8x8_cad_SendSequence
	.section	.text.u8x8_cad_empty,"ax",%progbits
	.align	1
	.global	u8x8_cad_empty
	.syntax unified
	.thumb
	.thumb_func
	.type	u8x8_cad_empty, %function
u8x8_cad_empty:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	cmp	r1, #22
	push	{r4, r5, r6, lr}
	mov	r4, r0
	bhi	.L28
	cmp	r1, #20
	bhi	.L29
	beq	.L30
.L32:
	movs	r0, #0
	b	.L31
.L28:
	sub	r0, r1, #23
	cmp	r0, #2
	bhi	.L32
.L30:
	ldr	r5, [r4, #16]
	mov	r0, r4
	mov	ip, r5
	pop	{r4, r5, r6, lr}
	bx	ip
.L29:
	mov	r1, r2
	bl	u8x8_byte_SendByte
	movs	r0, #1
.L31:
	pop	{r4, r5, r6, pc}
	.size	u8x8_cad_empty, .-u8x8_cad_empty
	.section	.text.u8x8_cad_110,"ax",%progbits
	.align	1
	.global	u8x8_cad_110
	.syntax unified
	.thumb
	.thumb_func
	.type	u8x8_cad_110, %function
u8x8_cad_110:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, r8, lr}
	mov	r7, r3
	sub	r3, r1, #20
	mov	r4, r0
	mov	r5, r1
	mov	r6, r2
	cmp	r3, #5
	bhi	.L39
	tbb	[pc, r3]
.L36:
	.byte	(.L35-.L36)/2
	.byte	(.L38-.L36)/2
	.byte	(.L38-.L36)/2
	.byte	(.L37-.L36)/2
	.byte	(.L35-.L36)/2
	.byte	(.L35-.L36)/2
	.p2align 1
.L38:
	movs	r1, #1
	bl	u8x8_byte_SetDC
	mov	r1, r6
	mov	r0, r4
	bl	u8x8_byte_SendByte
	movs	r0, #1
.L34:
	pop	{r4, r5, r6, r7, r8, pc}
.L37:
	movs	r1, #0
	bl	u8x8_byte_SetDC
.L35:
	ldr	lr, [r4, #16]
	mov	r3, r7
	mov	r2, r6
	mov	r1, r5
	mov	r0, r4
	mov	ip, lr
	pop	{r4, r5, r6, r7, r8, lr}
	bx	ip
.L39:
	movs	r0, #0
	b	.L34
	.size	u8x8_cad_110, .-u8x8_cad_110
	.section	.text.u8x8_cad_100,"ax",%progbits
	.align	1
	.global	u8x8_cad_100
	.syntax unified
	.thumb
	.thumb_func
	.type	u8x8_cad_100, %function
u8x8_cad_100:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, r8, lr}
	mov	r7, r3
	sub	r3, r1, #20
	mov	r4, r0
	mov	r6, r1
	mov	r5, r2
	cmp	r3, #5
	bhi	.L49
	tbb	[pc, r3]
.L44:
	.byte	(.L43-.L44)/2
	.byte	(.L47-.L44)/2
	.byte	(.L46-.L44)/2
	.byte	(.L45-.L44)/2
	.byte	(.L43-.L44)/2
	.byte	(.L43-.L44)/2
	.p2align 1
.L47:
	movs	r1, #1
.L51:
	mov	r0, r4
	bl	u8x8_byte_SetDC
	mov	r1, r5
	mov	r0, r4
	bl	u8x8_byte_SendByte
	movs	r0, #1
.L42:
	pop	{r4, r5, r6, r7, r8, pc}
.L46:
	movs	r1, #0
	b	.L51
.L45:
	movs	r1, #0
	bl	u8x8_byte_SetDC
.L43:
	ldr	lr, [r4, #16]
	mov	r3, r7
	mov	r2, r5
	mov	r1, r6
	mov	r0, r4
	mov	ip, lr
	pop	{r4, r5, r6, r7, r8, lr}
	bx	ip
.L49:
	movs	r0, #0
	b	.L42
	.size	u8x8_cad_100, .-u8x8_cad_100
	.section	.text.u8x8_cad_001,"ax",%progbits
	.align	1
	.global	u8x8_cad_001
	.syntax unified
	.thumb
	.thumb_func
	.type	u8x8_cad_001, %function
u8x8_cad_001:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, r8, lr}
	mov	r7, r3
	sub	r3, r1, #20
	mov	r4, r0
	mov	r5, r1
	mov	r6, r2
	cmp	r3, #5
	bhi	.L58
	tbb	[pc, r3]
.L55:
	.byte	(.L54-.L55)/2
	.byte	(.L57-.L55)/2
	.byte	(.L57-.L55)/2
	.byte	(.L56-.L55)/2
	.byte	(.L54-.L55)/2
	.byte	(.L54-.L55)/2
	.p2align 1
.L57:
	movs	r1, #0
	bl	u8x8_byte_SetDC
	mov	r1, r6
	mov	r0, r4
	bl	u8x8_byte_SendByte
	movs	r0, #1
.L53:
	pop	{r4, r5, r6, r7, r8, pc}
.L56:
	movs	r1, #1
	bl	u8x8_byte_SetDC
.L54:
	ldr	lr, [r4, #16]
	mov	r3, r7
	mov	r2, r6
	mov	r1, r5
	mov	r0, r4
	mov	ip, lr
	pop	{r4, r5, r6, r7, r8, lr}
	bx	ip
.L58:
	movs	r0, #0
	b	.L53
	.size	u8x8_cad_001, .-u8x8_cad_001
	.section	.text.u8x8_cad_011,"ax",%progbits
	.align	1
	.global	u8x8_cad_011
	.syntax unified
	.thumb
	.thumb_func
	.type	u8x8_cad_011, %function
u8x8_cad_011:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, r8, lr}
	mov	r7, r3
	sub	r3, r1, #20
	mov	r4, r0
	mov	r6, r1
	mov	r5, r2
	cmp	r3, #5
	bhi	.L68
	tbb	[pc, r3]
.L63:
	.byte	(.L62-.L63)/2
	.byte	(.L66-.L63)/2
	.byte	(.L65-.L63)/2
	.byte	(.L64-.L63)/2
	.byte	(.L62-.L63)/2
	.byte	(.L62-.L63)/2
	.p2align 1
.L66:
	movs	r1, #0
.L70:
	mov	r0, r4
	bl	u8x8_byte_SetDC
	mov	r1, r5
	mov	r0, r4
	bl	u8x8_byte_SendByte
	movs	r0, #1
.L61:
	pop	{r4, r5, r6, r7, r8, pc}
.L65:
	movs	r1, #1
	b	.L70
.L64:
	movs	r1, #1
	bl	u8x8_byte_SetDC
.L62:
	ldr	lr, [r4, #16]
	mov	r3, r7
	mov	r2, r5
	mov	r1, r6
	mov	r0, r4
	mov	ip, lr
	pop	{r4, r5, r6, r7, r8, lr}
	bx	ip
.L68:
	movs	r0, #0
	b	.L61
	.size	u8x8_cad_011, .-u8x8_cad_011
	.section	.text.u8x8_cad_st7920_spi,"ax",%progbits
	.align	1
	.global	u8x8_cad_st7920_spi
	.syntax unified
	.thumb
	.thumb_func
	.type	u8x8_cad_st7920_spi, %function
u8x8_cad_st7920_spi:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, r8, r9, r10, lr}
	mov	r7, r3
	sub	r3, r1, #20
	mov	r4, r0
	mov	r5, r2
	cmp	r3, #5
	bhi	.L83
	tbb	[pc, r3]
.L74:
	.byte	(.L73-.L74)/2
	.byte	(.L77-.L74)/2
	.byte	(.L76-.L74)/2
	.byte	(.L75-.L74)/2
	.byte	(.L73-.L74)/2
	.byte	(.L73-.L74)/2
	.p2align 1
.L77:
	movs	r1, #248
	bl	u8x8_byte_SendByte
	movs	r2, #1
	movs	r1, #44
	mov	r0, r4
	bl	u8x8_gpio_call
	and	r1, r5, #240
	mov	r0, r4
	bl	u8x8_byte_SendByte
	movs	r1, #44
	mov	r0, r4
	movs	r2, #1
	bl	u8x8_gpio_call
	lsls	r1, r5, #4
	and	r1, r1, #240
	mov	r0, r4
	bl	u8x8_byte_SendByte
.L86:
	movs	r2, #1
	movs	r1, #44
	mov	r0, r4
	bl	u8x8_gpio_call
.L78:
	movs	r0, #1
.L72:
	pop	{r4, r5, r6, r7, r8, r9, r10, pc}
.L76:
	movs	r1, #248
	bl	u8x8_byte_SendByte
	and	r1, r5, #240
	mov	r0, r4
	bl	u8x8_byte_SendByte
	lsls	r1, r5, #4
	and	r1, r1, #240
	mov	r0, r4
	bl	u8x8_byte_SendByte
	b	.L78
.L75:
	movs	r1, #250
	bl	u8x8_byte_SendByte
	movs	r2, #1
	movs	r1, #44
	mov	r0, r4
	bl	u8x8_gpio_call
	ldr	r9, .L87
	mov	r6, r7
	mov	r8, r5
.L79:
	cmp	r8, #7
	bhi	.L84
	lsrs	r2, r5, #3
	and	r6, r5, #248
	rsb	r2, r2, r2, lsl #5
	add	r6, r6, r7
	add	r5, r5, r2, lsl #3
	uxtab	r5, r6, r5
.L81:
	cmp	r6, r5
	beq	.L86
	ldrb	r7, [r6], #1	@ zero_extendqisi2
	mov	r0, r4
	and	r1, r7, #240
	bl	u8x8_byte_SendByte
	lsls	r1, r7, #4
	and	r1, r1, #240
	mov	r0, r4
	bl	u8x8_byte_SendByte
	b	.L81
.L84:
	ldr	r2, .L87
	mov	r1, r6
	add	r0, r6, #8
.L80:
	ldrb	r3, [r1], #1	@ zero_extendqisi2
	bic	r6, r3, #15
	strb	r6, [r2], #2
	lsls	r3, r3, #4
	cmp	r1, r0
	strb	r3, [r2, #-1]
	bne	.L80
	mov	r6, r1
	sub	r8, r8, #8
	mov	r2, r9
	movs	r1, #16
	mov	r0, r4
	uxtb	r8, r8
	bl	u8x8_byte_SendBytes
	b	.L79
.L73:
	ldr	r6, [r0, #16]
	mov	r3, r7
	mov	r2, r5
	mov	ip, r6
	pop	{r4, r5, r6, r7, r8, r9, r10, lr}
	bx	ip
.L83:
	movs	r0, #0
	b	.L72
.L88:
	.align	2
.L87:
	.word	buf.4
	.size	u8x8_cad_st7920_spi, .-u8x8_cad_st7920_spi
	.section	.text.u8x8_cad_ssd13xx_i2c,"ax",%progbits
	.align	1
	.global	u8x8_cad_ssd13xx_i2c
	.syntax unified
	.thumb
	.thumb_func
	.type	u8x8_cad_ssd13xx_i2c, %function
u8x8_cad_ssd13xx_i2c:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	subs	r1, r1, #20
	push	{r4, r5, r6, r7, r8, lr}
	mov	r4, r0
	mov	r5, r2
	mov	r6, r3
	cmp	r1, #5
	bhi	.L98
	tbb	[pc, r1]
.L92:
	.byte	(.L95-.L92)/2
	.byte	(.L94-.L92)/2
	.byte	(.L94-.L92)/2
	.byte	(.L93-.L92)/2
	.byte	(.L91-.L92)/2
	.byte	(.L91-.L92)/2
	.p2align 1
.L94:
	bl	u8x8_byte_StartTransfer
	movs	r1, #0
	mov	r0, r4
	bl	u8x8_byte_SendByte
	mov	r1, r5
	mov	r0, r4
	bl	u8x8_byte_SendByte
	mov	r0, r4
	bl	u8x8_byte_EndTransfer
.L91:
	movs	r0, #1
.L90:
	pop	{r4, r5, r6, r7, r8, pc}
.L96:
	movs	r1, #24
	mov	r0, r4
	bl	u8x8_i2c_data_transfer
	subs	r5, r5, #24
	uxtb	r5, r5
	adds	r6, r6, #24
.L93:
	cmp	r5, #24
	mov	r2, r6
	bhi	.L96
	mov	r1, r5
	mov	r0, r4
	bl	u8x8_i2c_data_transfer
	b	.L91
.L95:
	ldrb	r3, [r0, #36]	@ zero_extendqisi2
	ldr	r7, [r0, #16]
	cmp	r3, #255
	itt	eq
	moveq	r3, #120
	strbeq	r3, [r0, #36]
	mov	ip, r7
	mov	r3, r6
	movs	r1, #20
	pop	{r4, r5, r6, r7, r8, lr}
	bx	ip
.L98:
	movs	r0, #0
	b	.L90
	.size	u8x8_cad_ssd13xx_i2c, .-u8x8_cad_ssd13xx_i2c
	.section	.text.u8x8_cad_ssd13xx_fast_i2c,"ax",%progbits
	.align	1
	.global	u8x8_cad_ssd13xx_fast_i2c
	.syntax unified
	.thumb
	.thumb_func
	.type	u8x8_cad_ssd13xx_fast_i2c, %function
u8x8_cad_ssd13xx_fast_i2c:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	subs	r1, r1, #20
	push	{r4, r5, r6, r7, r8, lr}
	mov	r4, r0
	mov	r5, r2
	mov	r6, r3
	cmp	r1, #5
	bhi	.L118
	tbb	[pc, r1]
.L105:
	.byte	(.L110-.L105)/2
	.byte	(.L109-.L105)/2
	.byte	(.L108-.L105)/2
	.byte	(.L107-.L105)/2
	.byte	(.L106-.L105)/2
	.byte	(.L104-.L105)/2
	.p2align 1
.L109:
	ldr	r6, .L128
	ldrb	r3, [r6]	@ zero_extendqisi2
	cbz	r3, .L111
	bl	u8x8_byte_EndTransfer
.L111:
	mov	r0, r4
	bl	u8x8_byte_StartTransfer
	movs	r1, #0
	mov	r0, r4
	bl	u8x8_byte_SendByte
	mov	r1, r5
	mov	r0, r4
	bl	u8x8_byte_SendByte
	movs	r3, #1
	strb	r3, [r6]
.L112:
	movs	r0, #1
.L103:
	pop	{r4, r5, r6, r7, r8, pc}
.L108:
	mov	r1, r2
	bl	u8x8_byte_SendByte
	b	.L112
.L107:
	ldr	r7, .L128
	ldrb	r3, [r7]	@ zero_extendqisi2
	cbz	r3, .L114
	bl	u8x8_byte_EndTransfer
.L114:
	cmp	r5, #24
	mov	r2, r6
	bhi	.L115
	mov	r1, r5
	mov	r0, r4
	bl	u8x8_i2c_data_transfer
	movs	r3, #0
	strb	r3, [r7]
	b	.L112
.L115:
	movs	r1, #24
	mov	r0, r4
	subs	r5, r5, #24
	bl	u8x8_i2c_data_transfer
	uxtb	r5, r5
	adds	r6, r6, #24
	b	.L114
.L110:
	ldrb	r3, [r0, #36]	@ zero_extendqisi2
	ldr	r7, [r0, #16]
	cmp	r3, #255
	itt	eq
	moveq	r3, #120
	strbeq	r3, [r0, #36]
	mov	ip, r7
	mov	r3, r6
	movs	r1, #20
	pop	{r4, r5, r6, r7, r8, lr}
	bx	ip
.L106:
	ldr	r3, .L128
	movs	r2, #0
	strb	r2, [r3]
	b	.L112
.L104:
	ldr	r5, .L128
	ldrb	r3, [r5]	@ zero_extendqisi2
	cbz	r3, .L117
	bl	u8x8_byte_EndTransfer
.L117:
	movs	r3, #0
	strb	r3, [r5]
	b	.L112
.L118:
	movs	r0, #0
	b	.L103
.L129:
	.align	2
.L128:
	.word	in_transfer.3
	.size	u8x8_cad_ssd13xx_fast_i2c, .-u8x8_cad_ssd13xx_fast_i2c
	.section	.text.u8x8_cad_st75256_i2c,"ax",%progbits
	.align	1
	.global	u8x8_cad_st75256_i2c
	.syntax unified
	.thumb
	.thumb_func
	.type	u8x8_cad_st75256_i2c, %function
u8x8_cad_st75256_i2c:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	subs	r1, r1, #20
	push	{r4, r5, r6, r7, r8, lr}
	mov	r4, r0
	mov	r5, r2
	mov	r6, r3
	cmp	r1, #5
	bhi	.L140
	tbb	[pc, r1]
.L133:
	.byte	(.L137-.L133)/2
	.byte	(.L136-.L133)/2
	.byte	(.L135-.L133)/2
	.byte	(.L134-.L133)/2
	.byte	(.L132-.L133)/2
	.byte	(.L132-.L133)/2
	.p2align 1
.L136:
	bl	u8x8_byte_StartTransfer
	movs	r1, #0
.L144:
	mov	r0, r4
	bl	u8x8_byte_SendByte
	mov	r1, r5
	mov	r0, r4
	bl	u8x8_byte_SendByte
	mov	r0, r4
	bl	u8x8_byte_EndTransfer
.L132:
	movs	r0, #1
.L131:
	pop	{r4, r5, r6, r7, r8, pc}
.L135:
	bl	u8x8_byte_StartTransfer
	movs	r1, #64
	b	.L144
.L138:
	movs	r1, #24
	mov	r0, r4
	bl	u8x8_i2c_data_transfer
	subs	r5, r5, #24
	uxtb	r5, r5
	adds	r6, r6, #24
.L134:
	cmp	r5, #24
	mov	r2, r6
	bhi	.L138
	mov	r1, r5
	mov	r0, r4
	bl	u8x8_i2c_data_transfer
	b	.L132
.L137:
	ldrb	r3, [r0, #36]	@ zero_extendqisi2
	ldr	r7, [r0, #16]
	cmp	r3, #255
	itt	eq
	moveq	r3, #120
	strbeq	r3, [r0, #36]
	mov	ip, r7
	mov	r3, r6
	movs	r1, #20
	pop	{r4, r5, r6, r7, r8, lr}
	bx	ip
.L140:
	movs	r0, #0
	b	.L131
	.size	u8x8_cad_st75256_i2c, .-u8x8_cad_st75256_i2c
	.section	.text.u8x8_cad_ld7032_i2c,"ax",%progbits
	.align	1
	.global	u8x8_cad_ld7032_i2c
	.syntax unified
	.thumb
	.thumb_func
	.type	u8x8_cad_ld7032_i2c, %function
u8x8_cad_ld7032_i2c:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	subs	r1, r1, #20
	push	{r4, r5, r6, r7, r8, lr}
	mov	r4, r0
	mov	r5, r2
	mov	r6, r3
	cmp	r1, #5
	bhi	.L158
	tbb	[pc, r1]
.L148:
	.byte	(.L153-.L148)/2
	.byte	(.L152-.L148)/2
	.byte	(.L151-.L148)/2
	.byte	(.L150-.L148)/2
	.byte	(.L149-.L148)/2
	.byte	(.L147-.L148)/2
	.p2align 1
.L152:
	ldr	r6, .L167
	ldrb	r3, [r6]	@ zero_extendqisi2
	cbz	r3, .L154
	bl	u8x8_byte_EndTransfer
.L154:
	mov	r0, r4
	bl	u8x8_byte_StartTransfer
	mov	r1, r5
	mov	r0, r4
	bl	u8x8_byte_SendByte
	movs	r3, #1
	strb	r3, [r6]
.L155:
	movs	r0, #1
.L146:
	pop	{r4, r5, r6, r7, r8, pc}
.L151:
	mov	r1, r2
	bl	u8x8_byte_SendByte
	b	.L155
.L156:
	movs	r1, #23
	movs	r2, #24
	mov	r0, r4
	blx	r7
	mov	r0, r4
	bl	u8x8_byte_EndTransfer
	mov	r0, r4
	bl	u8x8_byte_StartTransfer
	subs	r5, r5, #24
	movs	r1, #8
	mov	r0, r4
	uxtb	r5, r5
	adds	r6, r6, #24
	bl	u8x8_byte_SendByte
.L150:
	cmp	r5, #24
	ldr	r7, [r4, #16]
	mov	r3, r6
	bhi	.L156
	mov	r2, r5
	movs	r1, #23
	mov	r0, r4
	blx	r7
	b	.L155
.L153:
	ldrb	r3, [r0, #36]	@ zero_extendqisi2
	ldr	r7, [r0, #16]
	cmp	r3, #255
	itt	eq
	moveq	r3, #96
	strbeq	r3, [r0, #36]
	mov	ip, r7
	mov	r3, r6
	movs	r1, #20
	pop	{r4, r5, r6, r7, r8, lr}
	bx	ip
.L149:
	ldr	r3, .L167
	movs	r2, #0
	strb	r2, [r3]
	b	.L155
.L147:
	ldr	r3, .L167
	ldrb	r3, [r3]	@ zero_extendqisi2
	cmp	r3, #0
	beq	.L155
	bl	u8x8_byte_EndTransfer
	b	.L155
.L158:
	movs	r0, #0
	b	.L146
.L168:
	.align	2
.L167:
	.word	in_transfer.2
	.size	u8x8_cad_ld7032_i2c, .-u8x8_cad_ld7032_i2c
	.section	.text.u8x8_cad_uc16xx_i2c,"ax",%progbits
	.align	1
	.global	u8x8_cad_uc16xx_i2c
	.syntax unified
	.thumb
	.thumb_func
	.type	u8x8_cad_uc16xx_i2c, %function
u8x8_cad_uc16xx_i2c:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	subs	r1, r1, #20
	push	{r4, r5, r6, r7, r8, lr}
	mov	r4, r0
	mov	r5, r2
	mov	r6, r3
	cmp	r1, #5
	bhi	.L185
	tbb	[pc, r1]
.L172:
	.byte	(.L176-.L172)/2
	.byte	(.L175-.L172)/2
	.byte	(.L175-.L172)/2
	.byte	(.L174-.L172)/2
	.byte	(.L173-.L172)/2
	.byte	(.L171-.L172)/2
	.p2align 1
.L175:
	ldr	r6, .L189
	ldrb	r3, [r6]	@ zero_extendqisi2
	cbnz	r3, .L177
	ldrb	r3, [r0, #36]	@ zero_extendqisi2
	bic	r3, r3, #3
	strb	r3, [r0, #36]
	bl	u8x8_byte_StartTransfer
.L177:
	mov	r1, r5
	mov	r0, r4
	bl	u8x8_byte_SendByte
	movs	r3, #1
	strb	r3, [r6]
.L182:
	movs	r0, #1
.L170:
	pop	{r4, r5, r6, r7, r8, pc}
.L174:
	ldr	r7, .L189
	ldrb	r3, [r7]	@ zero_extendqisi2
	cbz	r3, .L178
	bl	u8x8_byte_EndTransfer
.L178:
	ldrb	r3, [r4, #36]	@ zero_extendqisi2
	bic	r3, r3, #3
	orr	r3, r3, #2
	strb	r3, [r4, #36]
	mov	r0, r4
	bl	u8x8_byte_StartTransfer
	movs	r3, #1
	strb	r3, [r7]
.L180:
	cmp	r5, #24
	ldr	r7, [r4, #16]
	mov	r3, r6
	bhi	.L181
	mov	r2, r5
	movs	r1, #23
	mov	r0, r4
	blx	r7
	b	.L182
.L181:
	movs	r2, #24
	movs	r1, #23
	mov	r0, r4
	blx	r7
	mov	r0, r4
	bl	u8x8_byte_EndTransfer
	subs	r5, r5, #24
	mov	r0, r4
	uxtb	r5, r5
	adds	r6, r6, #24
	bl	u8x8_byte_StartTransfer
	b	.L180
.L176:
	ldrb	r3, [r0, #36]	@ zero_extendqisi2
	ldr	r7, [r0, #16]
	cmp	r3, #255
	itt	eq
	moveq	r3, #112
	strbeq	r3, [r0, #36]
	mov	ip, r7
	mov	r3, r6
	movs	r1, #20
	pop	{r4, r5, r6, r7, r8, lr}
	bx	ip
.L173:
	ldr	r3, .L189
	movs	r2, #0
	strb	r2, [r3]
	b	.L182
.L171:
	ldr	r5, .L189
	ldrb	r3, [r5]	@ zero_extendqisi2
	cbz	r3, .L184
	bl	u8x8_byte_EndTransfer
.L184:
	movs	r3, #0
	strb	r3, [r5]
	b	.L182
.L185:
	movs	r0, #0
	b	.L170
.L190:
	.align	2
.L189:
	.word	in_transfer.1
	.size	u8x8_cad_uc16xx_i2c, .-u8x8_cad_uc16xx_i2c
	.section	.bss.in_transfer.1,"aw",%nobits
	.type	in_transfer.1, %object
	.size	in_transfer.1, 1
in_transfer.1:
	.space	1
	.section	.bss.in_transfer.2,"aw",%nobits
	.type	in_transfer.2, %object
	.size	in_transfer.2, 1
in_transfer.2:
	.space	1
	.section	.bss.in_transfer.3,"aw",%nobits
	.type	in_transfer.3, %object
	.size	in_transfer.3, 1
in_transfer.3:
	.space	1
	.section	.bss.buf.4,"aw",%nobits
	.type	buf.4, %object
	.size	buf.4, 16
buf.4:
	.space	16
