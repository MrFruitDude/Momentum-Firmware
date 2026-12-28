@ Main firmware build of lib/u8g2/u8g2_ll_hvline.c
@ hand-written: u8g2_ll_hvline_vertical_top_lsb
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
	.file	"u8g2_ll_hvline.c"
	.text
@ void u8g2_ll_hvline_vertical_top_lsb(u8g2_t*, uint16_t x, uint16_t y, uint16_t len, uint8_t dir)
@
@ Horizontal: 4 pixels at a time. Vertical: up to 8 pixels at a time.
@ Every byte becomes (byte | or) ^ xor. Color 0 uses both, 1 only or, 2 only xor.
	.section	.text.u8g2_ll_hvline_vertical_top_lsb,"ax",%progbits
	.align	2
	.global	u8g2_ll_hvline_vertical_top_lsb
	.syntax unified
	.thumb
	.thumb_func
	.type	u8g2_ll_hvline_vertical_top_lsb, %function
u8g2_ll_hvline_vertical_top_lsb:
	push	{r4, r5, r6, r7, lr}
	ldr	r7, [r0]		@ display_info
	ldr	r6, [r0, #52]		@ tile_buf_ptr
	ldrb	r7, [r7, #16]		@ tile_width
	ldrb	r5, [r0, #146]		@ draw_color
	bic	r4, r2, #7
	mul	r7, r7, r4
	add	r1, r1, r6
	uxtah	r1, r1, r7		@ r1 = first byte
	and	r2, r2, #7		@ r2 = first bit
	ldrb	r7, [sp, #20]		@ dir
	cbz	r3, 9f
	@ r4 = or, r5 = xor, each all ones or zero
	cmp	r5, #1
	ite	ls
	movls	r4, #-1
	movhi	r4, #0
	ite	ne
	movne	r5, #-1
	moveq	r5, #0
	cbnz	r7, 5f

	mov	r6, #0x01010101
	lsls	r6, r6, r2		@ same bit in 4 bytes
	ands	r4, r4, r6
	ands	r5, r5, r6
	cmp	r3, #8
	bhs	2f
1:	ldrb	r2, [r1]
	orrs	r2, r2, r4
	eors	r2, r2, r5
	strb	r2, [r1], #1
	subs	r3, r3, #1
	bne	1b
9:	pop	{r4, r5, r6, r7, pc}

2:	tst	r1, #3
	beq	3f
	ldrb	r2, [r1]
	orrs	r2, r2, r4
	eors	r2, r2, r5
	strb	r2, [r1], #1
	subs	r3, r3, #1
	b	2b
3:	subs	r3, r3, #4
4:	ldr	r2, [r1]
	orrs	r2, r2, r4
	eors	r2, r2, r5
	str	r2, [r1], #4
	subs	r3, r3, #4
	bhs	4b
	adds	r3, r3, #4
	bne	1b
	pop	{r4, r5, r6, r7, pc}

5:	ldrh	r0, [r0, #58]		@ pixel_buf_width
	add	r3, r3, r2		@ r3 = end bit, counted from this byte
	movs	r6, #255
	lsls	r6, r6, r2		@ r6 = bits to draw in this byte
	mov	ip, #-1
6:	cmp	r3, #8
	bhs	7f
	lsl	r2, ip, r3
	bics	r6, r6, r2
7:	and	lr, r6, r4
	ldrb	r2, [r1]
	and	r7, r6, r5
	orr	r2, r2, lr
	eors	r2, r2, r7
	strb	r2, [r1]
	add	r1, r1, r0
	movs	r6, #255
	subs	r3, r3, #8
	bhi	6b
	pop	{r4, r5, r6, r7, pc}
	.size	u8g2_ll_hvline_vertical_top_lsb, .-u8g2_ll_hvline_vertical_top_lsb
	.section	.text.u8g2_ll_hvline_horizontal_right_lsb,"ax",%progbits
	.align	1
	.global	u8g2_ll_hvline_horizontal_right_lsb
	.syntax unified
	.thumb
	.thumb_func
	.type	u8g2_ll_hvline_horizontal_right_lsb, %function
u8g2_ll_hvline_horizontal_right_lsb:
	@ args = 4, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, lr}
	ldr	r4, [r0]
	ldrb	r7, [sp, #20]	@ zero_extendqisi2
	ldrb	r6, [r4, #16]	@ zero_extendqisi2
	and	r5, r1, #7
	movs	r4, #128
	asrs	r4, r4, r5
	smulbb	r2, r6, r2
	ldr	r5, [r0, #52]
	lsrs	r1, r1, #3
	uxtah	r2, r1, r2
	uxtb	r4, r4
	uxtah	r2, r5, r2
	cbnz	r7, .L16
.L21:
	ldrb	r5, [r0, #146]	@ zero_extendqisi2
	ldrb	r1, [r2]	@ zero_extendqisi2
	cmp	r5, #1
	bls	.L17
.L19:
	ldrb	r1, [r2]	@ zero_extendqisi2
	eors	r1, r1, r4
	strb	r1, [r2]
.L18:
	subs	r3, r3, #1
	lsrs	r4, r4, #1
	uxth	r3, r3
	itt	eq
	addeq	r2, r2, #1
	moveq	r4, #128
	cmp	r3, #0
	bne	.L21
.L15:
	pop	{r4, r5, r6, r7, pc}
.L17:
	orrs	r1, r1, r4
	strb	r1, [r2]
	ldrb	r1, [r0, #146]	@ zero_extendqisi2
	cmp	r1, #1
	beq	.L18
	b	.L19
.L16:
	movs	r1, #0
.L25:
	ldrb	r7, [r0, #146]	@ zero_extendqisi2
	ldrb	r5, [r2, r1]	@ zero_extendqisi2
	cmp	r7, #1
	bls	.L22
.L24:
	ldrb	r5, [r2, r1]	@ zero_extendqisi2
	eors	r5, r5, r4
	strb	r5, [r2, r1]
.L23:
	subs	r3, r3, #1
	uxth	r3, r3
	add	r1, r1, r6
	cmp	r3, #0
	bne	.L25
	b	.L15
.L22:
	orrs	r5, r5, r4
	strb	r5, [r2, r1]
	ldrb	r5, [r0, #146]	@ zero_extendqisi2
	cmp	r5, #1
	beq	.L23
	b	.L24
	.size	u8g2_ll_hvline_horizontal_right_lsb, .-u8g2_ll_hvline_horizontal_right_lsb
