@ Main firmware build of lib/u8g2/u8x8_byte.c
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
	.file	"u8x8_byte.c"
	.text
	.section	.text.i2c_delay,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	i2c_delay, %function
i2c_delay:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	ldr	r3, [r0]
	movs	r1, #45
	ldrb	r2, [r3, #13]	@ zero_extendqisi2
	b	u8x8_gpio_call
	.size	i2c_delay, .-i2c_delay
	.section	.text.i2c_read_scl_and_delay,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	i2c_read_scl_and_delay, %function
i2c_read_scl_and_delay:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	movs	r2, #1
	mov	r4, r0
	movs	r1, #76
	bl	u8x8_gpio_call
	mov	r0, r4
	pop	{r4, lr}
	b	i2c_delay
	.size	i2c_read_scl_and_delay, .-i2c_read_scl_and_delay
	.section	.text.i2c_read_sda,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	i2c_read_sda, %function
i2c_read_sda:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	movs	r2, #1
	movs	r1, #77
	b	u8x8_gpio_call
	.size	i2c_read_sda, .-i2c_read_sda
	.section	.text.i2c_write_bit,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	i2c_write_bit, %function
i2c_write_bit:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	mov	r2, r1
	mov	r4, r0
	cbz	r1, .L5
	bl	i2c_read_sda
.L6:
	mov	r0, r4
	bl	i2c_delay
	mov	r0, r4
	bl	i2c_read_scl_and_delay
	mov	r0, r4
	movs	r2, #0
	pop	{r4, lr}
	movs	r1, #76
	b	u8x8_gpio_call
.L5:
	movs	r1, #77
	bl	u8x8_gpio_call
	b	.L6
	.size	i2c_write_bit, .-i2c_write_bit
	.section	.text.i2c_write_byte,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	i2c_write_byte, %function
i2c_write_byte:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, lr}
	mov	r4, r0
	mov	r5, r1
	and	r1, r1, #128
	bl	i2c_write_bit
	and	r1, r5, #64
	mov	r0, r4
	bl	i2c_write_bit
	and	r1, r5, #32
	mov	r0, r4
	bl	i2c_write_bit
	and	r1, r5, #16
	mov	r0, r4
	bl	i2c_write_bit
	and	r1, r5, #8
	mov	r0, r4
	bl	i2c_write_bit
	and	r1, r5, #4
	mov	r0, r4
	bl	i2c_write_bit
	and	r1, r5, #2
	mov	r0, r4
	bl	i2c_write_bit
	and	r1, r5, #1
	mov	r0, r4
	bl	i2c_write_bit
	mov	r0, r4
	bl	i2c_read_sda
	mov	r0, r4
	bl	i2c_delay
	mov	r0, r4
	bl	i2c_read_scl_and_delay
	mov	r0, r4
	bl	i2c_read_sda
	mov	r0, r4
	bl	i2c_delay
	mov	r0, r4
	movs	r2, #0
	pop	{r3, r4, r5, lr}
	movs	r1, #76
	b	u8x8_gpio_call
	.size	i2c_write_byte, .-i2c_write_byte
	.section	.text.u8x8_byte_SetDC,"ax",%progbits
	.align	1
	.global	u8x8_byte_SetDC
	.syntax unified
	.thumb
	.thumb_func
	.type	u8x8_byte_SetDC, %function
u8x8_byte_SetDC:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	push	{r4}
	ldr	r4, [r0, #16]
	mov	r2, r1
	mov	ip, r4
	movs	r3, #0
	ldr	r4, [sp], #4
	movs	r1, #32
	bx	ip
	.size	u8x8_byte_SetDC, .-u8x8_byte_SetDC
	.section	.text.u8x8_byte_SendBytes,"ax",%progbits
	.align	1
	.global	u8x8_byte_SendBytes
	.syntax unified
	.thumb
	.thumb_func
	.type	u8x8_byte_SendBytes, %function
u8x8_byte_SendBytes:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	push	{r4}
	ldr	r4, [r0, #16]
	mov	r3, r2
	mov	ip, r4
	mov	r2, r1
	ldr	r4, [sp], #4
	movs	r1, #23
	bx	ip
	.size	u8x8_byte_SendBytes, .-u8x8_byte_SendBytes
	.section	.text.u8x8_byte_SendByte,"ax",%progbits
	.align	1
	.global	u8x8_byte_SendByte
	.syntax unified
	.thumb
	.thumb_func
	.type	u8x8_byte_SendByte, %function
u8x8_byte_SendByte:
	@ args = 0, pretend = 0, frame = 8
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r2, lr}
	strb	r1, [sp, #7]
	add	r2, sp, #7
	movs	r1, #1
	bl	u8x8_byte_SendBytes
	add	sp, sp, #12
	@ sp needed
	ldr	pc, [sp], #4
	.size	u8x8_byte_SendByte, .-u8x8_byte_SendByte
	.section	.text.u8x8_byte_StartTransfer,"ax",%progbits
	.align	1
	.global	u8x8_byte_StartTransfer
	.syntax unified
	.thumb
	.thumb_func
	.type	u8x8_byte_StartTransfer, %function
u8x8_byte_StartTransfer:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	push	{r4}
	ldr	r4, [r0, #16]
	movs	r3, #0
	mov	ip, r4
	mov	r2, r3
	ldr	r4, [sp], #4
	movs	r1, #24
	bx	ip
	.size	u8x8_byte_StartTransfer, .-u8x8_byte_StartTransfer
	.section	.text.u8x8_byte_EndTransfer,"ax",%progbits
	.align	1
	.global	u8x8_byte_EndTransfer
	.syntax unified
	.thumb
	.thumb_func
	.type	u8x8_byte_EndTransfer, %function
u8x8_byte_EndTransfer:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	push	{r4}
	ldr	r4, [r0, #16]
	movs	r3, #0
	mov	ip, r4
	mov	r2, r3
	ldr	r4, [sp], #4
	movs	r1, #25
	bx	ip
	.size	u8x8_byte_EndTransfer, .-u8x8_byte_EndTransfer
	.section	.text.u8x8_byte_empty,"ax",%progbits
	.align	1
	.global	u8x8_byte_empty
	.syntax unified
	.thumb
	.thumb_func
	.type	u8x8_byte_empty, %function
u8x8_byte_empty:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	movs	r0, #1
	bx	lr
	.size	u8x8_byte_empty, .-u8x8_byte_empty
	.section	.text.u8x8_byte_4wire_sw_spi,"ax",%progbits
	.align	1
	.global	u8x8_byte_4wire_sw_spi
	.syntax unified
	.thumb
	.thumb_func
	.type	u8x8_byte_4wire_sw_spi, %function
u8x8_byte_4wire_sw_spi:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, r8, r9, r10, lr}
	mov	r4, r0
	ldr	r0, [r0]
	subs	r1, r1, #20
	ldrb	r8, [r0, #12]	@ zero_extendqisi2
	mov	r6, r3
	cmp	r1, #12
	bhi	.L28
	tbb	[pc, r1]
.L17:
	.byte	(.L21-.L17)/2
	.byte	(.L28-.L17)/2
	.byte	(.L28-.L17)/2
	.byte	(.L20-.L17)/2
	.byte	(.L19-.L17)/2
	.byte	(.L18-.L17)/2
	.byte	(.L28-.L17)/2
	.byte	(.L28-.L17)/2
	.byte	(.L28-.L17)/2
	.byte	(.L28-.L17)/2
	.byte	(.L28-.L17)/2
	.byte	(.L28-.L17)/2
	.byte	(.L16-.L17)/2
	.p2align 1
.L20:
	and	r8, r8, #1
	eor	r9, r8, #1
	adds	r5, r6, r2
.L22:
	cmp	r6, r5
	bne	.L26
.L27:
	movs	r0, #1
.L15:
	pop	{r4, r5, r6, r7, r8, r9, r10, pc}
.L26:
	ldrb	r10, [r6], #1	@ zero_extendqisi2
	movs	r7, #8
.L25:
	tst	r10, #128
	ite	ne
	movne	r2, #1
	moveq	r2, #0
	movs	r1, #65
	mov	r0, r4
	bl	u8x8_gpio_call
	mov	r2, r9
	movs	r1, #64
	mov	r0, r4
	bl	u8x8_gpio_call
	ldr	r3, [r4]
	movs	r1, #44
	ldrb	r2, [r3, #6]	@ zero_extendqisi2
	mov	r0, r4
	bl	u8x8_gpio_call
	mov	r2, r8
	movs	r1, #64
	mov	r0, r4
	bl	u8x8_gpio_call
	ldr	r3, [r4]
	movs	r1, #44
	ldrb	r2, [r3, #7]	@ zero_extendqisi2
	mov	r0, r4
	subs	r7, r7, #1
	bl	u8x8_gpio_call
	lsl	r10, r10, #1
	ands	r7, r7, #255
	uxtb	r10, r10
	bne	.L25
	b	.L22
.L21:
	ldrb	r2, [r0, #1]	@ zero_extendqisi2
	movs	r1, #73
	mov	r0, r4
	bl	u8x8_gpio_call
	ldr	r3, [r4]
	ldrb	r2, [r3, #12]	@ zero_extendqisi2
	movs	r1, #64
	and	r2, r2, #1
.L31:
	mov	r0, r4
	bl	u8x8_gpio_call
	b	.L27
.L16:
	movs	r1, #74
	b	.L31
.L19:
	ldrb	r2, [r0]	@ zero_extendqisi2
	movs	r1, #73
	mov	r0, r4
	bl	u8x8_gpio_call
	ldr	r2, [r4]
	ldr	r5, [r4, #20]
	ldrb	r2, [r2, #2]	@ zero_extendqisi2
	movs	r3, #0
	movs	r1, #44
	mov	r0, r4
	blx	r5
	b	.L27
.L18:
	ldrb	r2, [r0, #3]	@ zero_extendqisi2
	ldr	r5, [r4, #20]
	movs	r3, #0
	movs	r1, #44
	mov	r0, r4
	blx	r5
	ldr	r3, [r4]
	movs	r1, #73
	ldrb	r2, [r3, #1]	@ zero_extendqisi2
	b	.L31
.L28:
	movs	r0, #0
	b	.L15
	.size	u8x8_byte_4wire_sw_spi, .-u8x8_byte_4wire_sw_spi
	.section	.text.u8x8_byte_8bit_6800mode,"ax",%progbits
	.align	1
	.global	u8x8_byte_8bit_6800mode
	.syntax unified
	.thumb
	.thumb_func
	.type	u8x8_byte_8bit_6800mode, %function
u8x8_byte_8bit_6800mode:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	subs	r1, r1, #20
	push	{r4, r5, r6, r7, r8, lr}
	mov	r4, r0
	mov	r7, r3
	cmp	r1, #12
	bhi	.L44
	tbb	[pc, r1]
.L35:
	.byte	(.L39-.L35)/2
	.byte	(.L44-.L35)/2
	.byte	(.L44-.L35)/2
	.byte	(.L38-.L35)/2
	.byte	(.L37-.L35)/2
	.byte	(.L36-.L35)/2
	.byte	(.L44-.L35)/2
	.byte	(.L44-.L35)/2
	.byte	(.L44-.L35)/2
	.byte	(.L44-.L35)/2
	.byte	(.L44-.L35)/2
	.byte	(.L44-.L35)/2
	.byte	(.L34-.L35)/2
	.p2align 1
.L38:
	adds	r6, r7, r2
.L40:
	cmp	r7, r6
	bne	.L42
.L43:
	movs	r0, #1
.L33:
	pop	{r4, r5, r6, r7, r8, pc}
.L42:
	ldrb	r8, [r7], #1	@ zero_extendqisi2
	movs	r5, #64
.L41:
	mov	r1, r5
	adds	r5, r5, #1
	and	r2, r8, #1
	mov	r0, r4
	uxtb	r5, r5
	bl	u8x8_gpio_call
	cmp	r5, #72
	lsr	r8, r8, #1
	bne	.L41
	ldr	r3, [r4]
	mov	r0, r4
	ldrb	r2, [r3, #14]	@ zero_extendqisi2
	movs	r1, #44
	bl	u8x8_gpio_call
	mov	r1, r5
	mov	r0, r4
	movs	r2, #1
	bl	u8x8_gpio_call
	ldr	r3, [r4]
	mov	r0, r4
	ldrb	r2, [r3, #15]	@ zero_extendqisi2
	movs	r1, #44
	bl	u8x8_gpio_call
	movs	r2, #0
	mov	r1, r5
	mov	r0, r4
	bl	u8x8_gpio_call
	b	.L40
.L39:
	ldr	r3, [r0]
	movs	r1, #73
	ldrb	r2, [r3, #1]	@ zero_extendqisi2
	bl	u8x8_gpio_call
	movs	r2, #0
	movs	r1, #72
.L46:
	mov	r0, r4
	bl	u8x8_gpio_call
	b	.L43
.L34:
	movs	r1, #74
	b	.L46
.L37:
	ldr	r3, [r0]
	movs	r1, #73
	ldrb	r2, [r3]	@ zero_extendqisi2
	bl	u8x8_gpio_call
	ldr	r2, [r4]
	ldr	r5, [r4, #20]
	ldrb	r2, [r2, #2]	@ zero_extendqisi2
	movs	r3, #0
	movs	r1, #44
	mov	r0, r4
	blx	r5
	b	.L43
.L36:
	ldr	r2, [r0]
	ldr	r5, [r0, #20]
	ldrb	r2, [r2, #3]	@ zero_extendqisi2
	movs	r3, #0
	movs	r1, #44
	blx	r5
	ldr	r3, [r4]
	movs	r1, #73
	ldrb	r2, [r3, #1]	@ zero_extendqisi2
	b	.L46
.L44:
	movs	r0, #0
	b	.L33
	.size	u8x8_byte_8bit_6800mode, .-u8x8_byte_8bit_6800mode
	.section	.text.u8x8_byte_8bit_8080mode,"ax",%progbits
	.align	1
	.global	u8x8_byte_8bit_8080mode
	.syntax unified
	.thumb
	.thumb_func
	.type	u8x8_byte_8bit_8080mode, %function
u8x8_byte_8bit_8080mode:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	subs	r1, r1, #20
	push	{r4, r5, r6, r7, r8, lr}
	mov	r4, r0
	mov	r7, r3
	cmp	r1, #12
	bhi	.L59
	tbb	[pc, r1]
.L50:
	.byte	(.L54-.L50)/2
	.byte	(.L59-.L50)/2
	.byte	(.L59-.L50)/2
	.byte	(.L53-.L50)/2
	.byte	(.L52-.L50)/2
	.byte	(.L51-.L50)/2
	.byte	(.L59-.L50)/2
	.byte	(.L59-.L50)/2
	.byte	(.L59-.L50)/2
	.byte	(.L59-.L50)/2
	.byte	(.L59-.L50)/2
	.byte	(.L59-.L50)/2
	.byte	(.L49-.L50)/2
	.p2align 1
.L53:
	adds	r6, r7, r2
.L55:
	cmp	r7, r6
	bne	.L57
.L58:
	movs	r0, #1
.L48:
	pop	{r4, r5, r6, r7, r8, pc}
.L57:
	ldrb	r8, [r7], #1	@ zero_extendqisi2
	movs	r5, #64
.L56:
	mov	r1, r5
	adds	r5, r5, #1
	and	r2, r8, #1
	mov	r0, r4
	uxtb	r5, r5
	bl	u8x8_gpio_call
	cmp	r5, #72
	lsr	r8, r8, #1
	bne	.L56
	ldr	r3, [r4]
	mov	r0, r4
	ldrb	r2, [r3, #14]	@ zero_extendqisi2
	movs	r1, #44
	bl	u8x8_gpio_call
	mov	r1, r5
	mov	r0, r4
	movs	r2, #0
	bl	u8x8_gpio_call
	ldr	r3, [r4]
	mov	r0, r4
	ldrb	r2, [r3, #15]	@ zero_extendqisi2
	movs	r1, #44
	bl	u8x8_gpio_call
	movs	r2, #1
	mov	r1, r5
	mov	r0, r4
	bl	u8x8_gpio_call
	b	.L55
.L54:
	ldr	r3, [r0]
	movs	r1, #73
	ldrb	r2, [r3, #1]	@ zero_extendqisi2
	bl	u8x8_gpio_call
	movs	r2, #1
	movs	r1, #72
.L61:
	mov	r0, r4
	bl	u8x8_gpio_call
	b	.L58
.L49:
	movs	r1, #74
	b	.L61
.L52:
	ldr	r3, [r0]
	movs	r1, #73
	ldrb	r2, [r3]	@ zero_extendqisi2
	bl	u8x8_gpio_call
	ldr	r2, [r4]
	ldr	r5, [r4, #20]
	ldrb	r2, [r2, #2]	@ zero_extendqisi2
	movs	r3, #0
	movs	r1, #44
	mov	r0, r4
	blx	r5
	b	.L58
.L51:
	ldr	r2, [r0]
	ldr	r5, [r0, #20]
	ldrb	r2, [r2, #3]	@ zero_extendqisi2
	movs	r3, #0
	movs	r1, #44
	blx	r5
	ldr	r3, [r4]
	movs	r1, #73
	ldrb	r2, [r3, #1]	@ zero_extendqisi2
	b	.L61
.L59:
	movs	r0, #0
	b	.L48
	.size	u8x8_byte_8bit_8080mode, .-u8x8_byte_8bit_8080mode
	.section	.text.u8x8_byte_3wire_sw_spi,"ax",%progbits
	.align	1
	.global	u8x8_byte_3wire_sw_spi
	.syntax unified
	.thumb
	.thumb_func
	.type	u8x8_byte_3wire_sw_spi, %function
u8x8_byte_3wire_sw_spi:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, r6, r7, r8, r9, r10, fp, lr}
	mov	r5, r2
	ldr	r2, [r0]
	subs	r1, r1, #20
	ldrb	r9, [r2, #12]	@ zero_extendqisi2
	mov	r4, r0
	cmp	r1, #12
	bhi	.L77
	tbb	[pc, r1]
.L65:
	.byte	(.L69-.L65)/2
	.byte	(.L77-.L65)/2
	.byte	(.L77-.L65)/2
	.byte	(.L68-.L65)/2
	.byte	(.L67-.L65)/2
	.byte	(.L66-.L65)/2
	.byte	(.L77-.L65)/2
	.byte	(.L77-.L65)/2
	.byte	(.L77-.L65)/2
	.byte	(.L77-.L65)/2
	.byte	(.L77-.L65)/2
	.byte	(.L77-.L65)/2
	.byte	(.L64-.L65)/2
	.p2align 1
.L68:
	and	r9, r9, #1
	ldr	fp, .L83
	eor	r10, r9, #1
	subs	r7, r3, #1
.L70:
	cbnz	r5, .L75
.L76:
	movs	r0, #1
.L63:
	pop	{r3, r4, r5, r6, r7, r8, r9, r10, fp, pc}
.L75:
	ldrb	r3, [fp]	@ zero_extendqisi2
	ldrb	r6, [r7, #1]!	@ zero_extendqisi2
	cbz	r3, .L71
	orr	r6, r6, #256
.L71:
	subs	r5, r5, #1
	uxtb	r5, r5
	mov	r8, #9
.L74:
	ands	r2, r6, #256
	it	ne
	movne	r2, #1
	movs	r1, #65
	mov	r0, r4
	bl	u8x8_gpio_call
	mov	r2, r10
	movs	r1, #64
	mov	r0, r4
	bl	u8x8_gpio_call
	ldr	r3, [r4]
	movs	r1, #44
	ldrb	r2, [r3, #6]	@ zero_extendqisi2
	mov	r0, r4
	bl	u8x8_gpio_call
	mov	r2, r9
	movs	r1, #64
	mov	r0, r4
	bl	u8x8_gpio_call
	ldr	r3, [r4]
	movs	r1, #44
	ldrb	r2, [r3, #7]	@ zero_extendqisi2
	mov	r0, r4
	add	r8, r8, #-1
	bl	u8x8_gpio_call
	lsls	r6, r6, #1
	ands	r8, r8, #255
	uxth	r6, r6
	bne	.L74
	b	.L70
.L69:
	ldrb	r2, [r2, #1]	@ zero_extendqisi2
	movs	r1, #73
	mov	r0, r4
	bl	u8x8_gpio_call
	ldr	r3, [r4]
	ldrb	r2, [r3, #12]	@ zero_extendqisi2
	movs	r1, #64
	and	r2, r2, #1
.L82:
	mov	r0, r4
	bl	u8x8_gpio_call
	b	.L76
.L64:
	ldr	r3, .L83
	strb	r5, [r3]
	b	.L76
.L67:
	mov	r0, r4
	ldrb	r2, [r2]	@ zero_extendqisi2
	movs	r1, #73
	bl	u8x8_gpio_call
	ldr	r2, [r4]
	ldr	r5, [r4, #20]
	ldrb	r2, [r2, #2]	@ zero_extendqisi2
	movs	r3, #0
	movs	r1, #44
	mov	r0, r4
	blx	r5
	b	.L76
.L66:
	ldrb	r2, [r2, #3]	@ zero_extendqisi2
	ldr	r5, [r4, #20]
	movs	r3, #0
	movs	r1, #44
	mov	r0, r4
	blx	r5
	ldr	r3, [r4]
	movs	r1, #73
	ldrb	r2, [r3, #1]	@ zero_extendqisi2
	b	.L82
.L77:
	movs	r0, #0
	b	.L63
.L84:
	.align	2
.L83:
	.word	last_dc.1
	.size	u8x8_byte_3wire_sw_spi, .-u8x8_byte_3wire_sw_spi
	.section	.text.u8x8_byte_set_ks0108_cs,"ax",%progbits
	.align	1
	.global	u8x8_byte_set_ks0108_cs
	.syntax unified
	.thumb
	.thumb_func
	.type	u8x8_byte_set_ks0108_cs, %function
u8x8_byte_set_ks0108_cs:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, lr}
	and	r2, r1, #1
	mov	r5, r0
	mov	r4, r1
	movs	r1, #73
	bl	u8x8_gpio_call
	ubfx	r2, r4, #1, #1
	mov	r0, r5
	movs	r1, #78
	bl	u8x8_gpio_call
	ubfx	r2, r4, #2, #1
	mov	r0, r5
	movs	r1, #79
	pop	{r3, r4, r5, lr}
	b	u8x8_gpio_call
	.size	u8x8_byte_set_ks0108_cs, .-u8x8_byte_set_ks0108_cs
	.section	.text.u8x8_byte_ks0108,"ax",%progbits
	.align	1
	.global	u8x8_byte_ks0108
	.syntax unified
	.thumb
	.thumb_func
	.type	u8x8_byte_ks0108, %function
u8x8_byte_ks0108:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	subs	r1, r1, #20
	push	{r4, r5, r6, r7, r8, lr}
	mov	r4, r0
	mov	r5, r2
	mov	r8, r3
	cmp	r1, #12
	bhi	.L98
	tbb	[pc, r1]
.L89:
	.byte	(.L93-.L89)/2
	.byte	(.L98-.L89)/2
	.byte	(.L98-.L89)/2
	.byte	(.L92-.L89)/2
	.byte	(.L91-.L89)/2
	.byte	(.L90-.L89)/2
	.byte	(.L98-.L89)/2
	.byte	(.L98-.L89)/2
	.byte	(.L98-.L89)/2
	.byte	(.L98-.L89)/2
	.byte	(.L98-.L89)/2
	.byte	(.L98-.L89)/2
	.byte	(.L88-.L89)/2
	.p2align 1
.L92:
	add	r5, r5, r8
.L94:
	cmp	r8, r5
	bne	.L96
.L97:
	movs	r0, #1
.L87:
	pop	{r4, r5, r6, r7, r8, pc}
.L96:
	ldrb	r7, [r8], #1	@ zero_extendqisi2
	movs	r6, #64
.L95:
	mov	r1, r6
	adds	r6, r6, #1
	and	r2, r7, #1
	mov	r0, r4
	uxtb	r6, r6
	bl	u8x8_gpio_call
	cmp	r6, #72
	lsr	r7, r7, #1
	bne	.L95
	ldr	r3, [r4]
	mov	r0, r4
	ldrb	r2, [r3, #14]	@ zero_extendqisi2
	movs	r1, #44
	bl	u8x8_gpio_call
	mov	r1, r6
	mov	r0, r4
	movs	r2, #1
	bl	u8x8_gpio_call
	ldr	r3, [r4]
	mov	r0, r4
	ldrb	r2, [r3, #15]	@ zero_extendqisi2
	movs	r1, #44
	bl	u8x8_gpio_call
	movs	r2, #0
	mov	r1, r6
	mov	r0, r4
	bl	u8x8_gpio_call
	b	.L94
.L93:
	ldr	r3, [r0]
	movs	r1, #73
	ldrb	r2, [r3, #1]	@ zero_extendqisi2
	bl	u8x8_gpio_call
	movs	r2, #0
	movs	r1, #72
.L100:
	mov	r0, r4
	bl	u8x8_gpio_call
	b	.L97
.L88:
	movs	r1, #74
	b	.L100
.L91:
	mov	r1, r2
	bl	u8x8_byte_set_ks0108_cs
	ldr	r2, [r4]
	ldr	r5, [r4, #20]
	ldrb	r2, [r2, #2]	@ zero_extendqisi2
	movs	r3, #0
	movs	r1, #44
	mov	r0, r4
	blx	r5
	b	.L97
.L90:
	ldr	r2, [r0]
	ldr	r6, [r0, #20]
	ldrb	r2, [r2, #3]	@ zero_extendqisi2
	movs	r3, #0
	movs	r1, #44
	blx	r6
	mov	r1, r5
	mov	r0, r4
	bl	u8x8_byte_set_ks0108_cs
	b	.L97
.L98:
	movs	r0, #0
	b	.L87
	.size	u8x8_byte_ks0108, .-u8x8_byte_ks0108
	.section	.text.u8x8_byte_sed1520,"ax",%progbits
	.align	1
	.global	u8x8_byte_sed1520
	.syntax unified
	.thumb
	.thumb_func
	.type	u8x8_byte_sed1520, %function
u8x8_byte_sed1520:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	subs	r1, r1, #20
	push	{r3, r4, r5, r6, r7, r8, r9, lr}
	mov	r4, r0
	mov	r6, r3
	cmp	r1, #12
	bhi	.L114
	tbb	[pc, r1]
.L104:
	.byte	(.L108-.L104)/2
	.byte	(.L114-.L104)/2
	.byte	(.L114-.L104)/2
	.byte	(.L107-.L104)/2
	.byte	(.L106-.L104)/2
	.byte	(.L105-.L104)/2
	.byte	(.L114-.L104)/2
	.byte	(.L114-.L104)/2
	.byte	(.L114-.L104)/2
	.byte	(.L114-.L104)/2
	.byte	(.L114-.L104)/2
	.byte	(.L114-.L104)/2
	.byte	(.L103-.L104)/2
	.p2align 1
.L107:
	ldr	r9, .L119
	adds	r5, r6, r2
.L109:
	cmp	r6, r5
	bne	.L111
.L105:
	movs	r0, #1
.L102:
	pop	{r3, r4, r5, r6, r7, r8, r9, pc}
.L111:
	ldrb	r8, [r6], #1	@ zero_extendqisi2
	movs	r7, #64
.L110:
	mov	r1, r7
	adds	r7, r7, #1
	and	r2, r8, #1
	mov	r0, r4
	uxtb	r7, r7
	bl	u8x8_gpio_call
	cmp	r7, #72
	lsr	r8, r8, #1
	bne	.L110
	ldr	r3, [r4]
	mov	r0, r4
	ldrb	r2, [r3, #14]	@ zero_extendqisi2
	movs	r1, #44
	bl	u8x8_gpio_call
	ldrb	r1, [r9]	@ zero_extendqisi2
	mov	r0, r4
	movs	r2, #1
	bl	u8x8_gpio_call
	mov	r0, r4
	movs	r2, #200
	movs	r1, #44
	bl	u8x8_gpio_call
	ldr	r3, [r4]
	mov	r0, r4
	ldrb	r2, [r3, #15]	@ zero_extendqisi2
	movs	r1, #44
	bl	u8x8_gpio_call
	ldrb	r1, [r9]	@ zero_extendqisi2
	movs	r2, #0
	mov	r0, r4
	bl	u8x8_gpio_call
	b	.L109
.L108:
	ldr	r3, [r0]
	movs	r1, #73
	ldrb	r2, [r3, #1]	@ zero_extendqisi2
	bl	u8x8_gpio_call
	movs	r2, #0
	movs	r1, #72
	mov	r0, r4
	bl	u8x8_gpio_call
	movs	r2, #0
	movs	r1, #73
	mov	r0, r4
	bl	u8x8_gpio_call
	ldr	r3, .L119
.L118:
	movs	r2, #72
.L117:
	strb	r2, [r3]
	b	.L105
.L103:
	movs	r1, #74
	bl	u8x8_gpio_call
	b	.L105
.L106:
	ldr	r3, .L119
	cmp	r2, #0
	beq	.L118
	movs	r2, #73
	b	.L117
.L114:
	movs	r0, #0
	b	.L102
.L120:
	.align	2
.L119:
	.word	enable_pin.0
	.size	u8x8_byte_sed1520, .-u8x8_byte_sed1520
	.section	.text.u8x8_byte_sw_i2c,"ax",%progbits
	.align	1
	.global	u8x8_byte_sw_i2c
	.syntax unified
	.thumb
	.thumb_func
	.type	u8x8_byte_sw_i2c, %function
u8x8_byte_sw_i2c:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	subs	r1, r1, #20
	push	{r4, r5, r6, lr}
	mov	r4, r0
	mov	r5, r3
	cmp	r1, #12
	bhi	.L132
	tbb	[pc, r1]
.L124:
	.byte	(.L128-.L124)/2
	.byte	(.L132-.L124)/2
	.byte	(.L132-.L124)/2
	.byte	(.L127-.L124)/2
	.byte	(.L126-.L124)/2
	.byte	(.L125-.L124)/2
	.byte	(.L132-.L124)/2
	.byte	(.L132-.L124)/2
	.byte	(.L132-.L124)/2
	.byte	(.L132-.L124)/2
	.byte	(.L132-.L124)/2
	.byte	(.L132-.L124)/2
	.byte	(.L123-.L124)/2
	.p2align 1
.L127:
	adds	r6, r5, r2
.L129:
	cmp	r6, r5
	bne	.L130
.L123:
	movs	r0, #1
.L122:
	pop	{r4, r5, r6, pc}
.L130:
	ldrb	r1, [r5], #1	@ zero_extendqisi2
	mov	r0, r4
	bl	i2c_write_byte
	b	.L129
.L128:
	movs	r2, #1
	movs	r1, #76
	bl	u8x8_gpio_call
	mov	r0, r4
	movs	r2, #1
	movs	r1, #77
	bl	u8x8_gpio_call
	mov	r0, r4
	bl	i2c_delay
	b	.L123
.L126:
	ldrb	r3, [r0, #37]	@ zero_extendqisi2
	cbz	r3, .L131
	bl	i2c_read_sda
	mov	r0, r4
	bl	i2c_delay
	mov	r0, r4
	bl	i2c_read_scl_and_delay
.L131:
	mov	r0, r4
	bl	i2c_read_sda
	movs	r2, #0
	movs	r1, #77
	mov	r0, r4
	bl	u8x8_gpio_call
	mov	r0, r4
	bl	i2c_delay
	mov	r0, r4
	movs	r2, #0
	movs	r1, #76
	bl	u8x8_gpio_call
	movs	r3, #1
	ldrb	r1, [r4, #36]	@ zero_extendqisi2
	strb	r3, [r4, #37]
	mov	r0, r4
	bl	i2c_write_byte
	b	.L123
.L125:
	movs	r2, #0
	movs	r1, #77
	bl	u8x8_gpio_call
	mov	r0, r4
	bl	i2c_delay
	mov	r0, r4
	bl	i2c_read_scl_and_delay
	mov	r0, r4
	bl	i2c_read_sda
	mov	r0, r4
	bl	i2c_delay
	movs	r3, #0
	strb	r3, [r4, #37]
	b	.L123
.L132:
	movs	r0, #0
	b	.L122
	.size	u8x8_byte_sw_i2c, .-u8x8_byte_sw_i2c
	.section	.bss.enable_pin.0,"aw",%nobits
	.type	enable_pin.0, %object
	.size	enable_pin.0, 1
enable_pin.0:
	.space	1
	.section	.bss.last_dc.1,"aw",%nobits
	.type	last_dc.1, %object
	.size	last_dc.1, 1
last_dc.1:
	.space	1
