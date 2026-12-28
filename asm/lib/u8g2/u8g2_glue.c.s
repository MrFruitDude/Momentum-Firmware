@ Main firmware build of lib/u8g2/u8g2_glue.c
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
	.file	"u8g2_glue.c"
	.text
	.section	.text.u8g2_gpio_and_delay_stm32,"ax",%progbits
	.align	1
	.global	u8g2_gpio_and_delay_stm32
	.syntax unified
	.thumb
	.thumb_func
	.type	u8g2_gpio_and_delay_stm32, %function
u8g2_gpio_and_delay_stm32:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	cmp	r1, #43
	push	{r3, lr}
	mov	r0, r2
	bhi	.L2
	cmp	r1, #39
	bls	.L11
	subs	r1, r1, #41
	cmp	r1, #2
	bhi	.L4
	tbb	[pc, r1]
.L6:
	.byte	(.L8-.L6)/2
	.byte	(.L7-.L6)/2
	.byte	(.L5-.L6)/2
	.p2align 1
.L2:
	cmp	r1, #75
	beq	.L9
.L11:
	movs	r0, #0
	b	.L3
.L8:
	bl	furi_delay_ms
.L4:
	movs	r0, #1
.L3:
	pop	{r3, pc}
.L7:
	movs	r0, #10
	bl	furi_delay_us
	b	.L4
.L5:
	.syntax unified
	nop
	.thumb
	.syntax unified
	b	.L4
.L9:
	ldr	r2, .L14
	ldrh	r3, [r2, #4]
	ldr	r2, [r2]
	cbz	r0, .L10
.L13:
	str	r3, [r2, #24]
	b	.L4
.L10:
	lsls	r3, r3, #16
	b	.L13
.L15:
	.align	2
.L14:
	.word	gpio_display_rst_n
	.size	u8g2_gpio_and_delay_stm32, .-u8g2_gpio_and_delay_stm32
	.section	.text.u8x8_hw_spi_stm32,"ax",%progbits
	.align	1
	.global	u8x8_hw_spi_stm32
	.syntax unified
	.thumb
	.thumb_func
	.type	u8x8_hw_spi_stm32, %function
u8x8_hw_spi_stm32:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	mov	r0, r1
	subs	r0, r0, #20
	push	{r3, lr}
	mov	r1, r3
	cmp	r0, #12
	bhi	.L25
	tbb	[pc, r0]
.L19:
	.byte	(.L23-.L19)/2
	.byte	(.L25-.L19)/2
	.byte	(.L25-.L19)/2
	.byte	(.L22-.L19)/2
	.byte	(.L21-.L19)/2
	.byte	(.L20-.L19)/2
	.byte	(.L25-.L19)/2
	.byte	(.L25-.L19)/2
	.byte	(.L25-.L19)/2
	.byte	(.L25-.L19)/2
	.byte	(.L25-.L19)/2
	.byte	(.L25-.L19)/2
	.byte	(.L18-.L19)/2
	.p2align 1
.L22:
	ldr	r0, .L28
	movw	r3, #10000
	bl	furi_hal_spi_bus_tx
.L23:
	movs	r0, #1
.L17:
	pop	{r3, pc}
.L18:
	ldr	r1, .L28+4
	ldrh	r3, [r1, #4]
	ldr	r1, [r1]
	cbz	r2, .L24
.L27:
	str	r3, [r1, #24]
	b	.L23
.L24:
	lsls	r3, r3, #16
	b	.L27
.L21:
	ldr	r0, .L28
	bl	furi_hal_spi_acquire
	b	.L23
.L20:
	ldr	r0, .L28
	bl	furi_hal_spi_release
	b	.L23
.L25:
	movs	r0, #0
	b	.L17
.L29:
	.align	2
.L28:
	.word	furi_hal_spi_bus_handle_display
	.word	gpio_display_di
	.size	u8x8_hw_spi_stm32, .-u8x8_hw_spi_stm32
	.section	.text.u8x8_d_st756x_common,"ax",%progbits
	.align	1
	.global	u8x8_d_st756x_common
	.syntax unified
	.thumb
	.thumb_func
	.type	u8x8_d_st756x_common, %function
u8x8_d_st756x_common:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	cmp	r1, #11
	push	{r4, r5, r6, r7, r8, lr}
	mov	r5, r0
	mov	r4, r2
	mov	r7, r3
	beq	.L31
	cmp	r1, #15
	bne	.L37
	bl	u8x8_cad_StartTransfer
	ldrb	r3, [r7, #5]	@ zero_extendqisi2
	ldrb	r1, [r5, #34]	@ zero_extendqisi2
	add	r1, r1, r3, lsl #3
	and	r8, r1, #255
	ubfx	r1, r1, #4, #4
	orr	r1, r1, #16
	mov	r0, r5
	bl	u8x8_cad_SendCmd
	and	r1, r8, #15
	mov	r0, r5
	bl	u8x8_cad_SendCmd
	ldrb	r1, [r7, #6]	@ zero_extendqisi2
	mov	r0, r5
	orr	r1, r1, #176
	bl	u8x8_cad_SendCmd
	ldrb	r6, [r7, #4]	@ zero_extendqisi2
	ldr	r7, [r7]
	lsls	r6, r6, #3
	uxtb	r6, r6
	add	r3, r6, r8
	cmp	r3, #132
	itt	gt
	rsbgt	r8, r8, #132
	uxtbgt	r6, r8
.L34:
	mov	r2, r7
	mov	r1, r6
	mov	r0, r5
	subs	r4, r4, #1
	bl	u8x8_cad_SendData
	ands	r4, r4, #255
	bne	.L34
	mov	r0, r5
	bl	u8x8_cad_EndTransfer
.L36:
	movs	r0, #1
.L32:
	pop	{r4, r5, r6, r7, r8, pc}
.L31:
	cbnz	r2, .L35
	ldr	r1, .L40
.L39:
	bl	u8x8_cad_SendSequence
	b	.L36
.L35:
	ldr	r1, .L40+4
	b	.L39
.L37:
	movs	r0, #0
	b	.L32
.L41:
	.align	2
.L40:
	.word	u8x8_d_st756x_powersave0_seq
	.word	u8x8_d_st756x_powersave1_seq
	.size	u8x8_d_st756x_common, .-u8x8_d_st756x_common
	.section	.text.u8x8_d_st756x_init,"ax",%progbits
	.align	1
	.global	u8x8_d_st756x_init
	.syntax unified
	.thumb
	.thumb_func
	.type	u8x8_d_st756x_init, %function
u8x8_d_st756x_init:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, r6, r7, lr}
	mov	r4, r0
	mov	r7, r3
	mov	r5, r2
	mov	r6, r1
	bl	u8x8_cad_StartTransfer
	movs	r1, #226
	mov	r0, r4
	bl	u8x8_cad_SendCmd
	orr	r1, r7, #162
	mov	r0, r4
	bl	u8x8_cad_SendCmd
	movs	r1, #160
	mov	r0, r4
	bl	u8x8_cad_SendCmd
	movs	r1, #200
	mov	r0, r4
	bl	u8x8_cad_SendCmd
	and	r5, r5, #7
	movs	r1, #64
	mov	r0, r4
	bl	u8x8_cad_SendCmd
	orr	r1, r5, #32
	mov	r0, r4
	bl	u8x8_cad_SendCmd
	movs	r1, #129
	mov	r0, r4
	bl	u8x8_cad_SendCmd
	and	r1, r6, #63
	mov	r0, r4
	bl	u8x8_cad_SendArg
	mov	r0, r4
	movs	r1, #47
	bl	u8x8_cad_SendCmd
	mov	r0, r4
	pop	{r3, r4, r5, r6, r7, lr}
	b	u8x8_cad_EndTransfer
	.size	u8x8_d_st756x_init, .-u8x8_d_st756x_init
	.section	.text.u8x8_d_st756x_flipper,"ax",%progbits
	.align	1
	.global	u8x8_d_st756x_flipper
	.syntax unified
	.thumb
	.thumb_func
	.type	u8x8_d_st756x_flipper, %function
u8x8_d_st756x_flipper:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, r6, r7, lr}
	mov	r4, r0
	mov	r6, r1
	mov	r7, r2
	bl	u8x8_d_st756x_common
	mov	r5, r0
	cbz	r0, .L44
.L48:
	movs	r5, #1
.L45:
	mov	r0, r5
	pop	{r3, r4, r5, r6, r7, pc}
.L44:
	cmp	r6, #10
	beq	.L46
	cmp	r6, #13
	beq	.L47
	cmp	r6, #9
	bne	.L45
	ldr	r1, .L53
	mov	r0, r4
	bl	u8x8_d_helper_display_setup_memory
	b	.L48
.L46:
	mov	r0, r4
	bl	u8x8_d_helper_display_init
	bl	furi_hal_version_get_hw_display
	cmp	r0, #2
	mov	r3, r5
	ittee	eq
	moveq	r2, #6
	moveq	r1, #28
	movne	r2, #5
	movne	r1, #32
	mov	r0, r4
	bl	u8x8_d_st756x_init
	b	.L48
.L47:
	cbnz	r7, .L50
	ldr	r1, .L53+4
	mov	r0, r4
	bl	u8x8_cad_SendSequence
	ldr	r3, [r4]
	ldrb	r3, [r3, #18]	@ zero_extendqisi2
.L52:
	strb	r3, [r4, #34]
	b	.L48
.L50:
	ldr	r1, .L53+8
	mov	r0, r4
	bl	u8x8_cad_SendSequence
	ldr	r3, [r4]
	ldrb	r3, [r3, #19]	@ zero_extendqisi2
	b	.L52
.L54:
	.align	2
.L53:
	.word	u8x8_st756x_128x64_display_info
	.word	u8x8_d_st756x_flip1_seq
	.word	u8x8_d_st756x_flip0_seq
	.size	u8x8_d_st756x_flipper, .-u8x8_d_st756x_flipper
	.section	.text.u8x8_d_st756x_set_contrast,"ax",%progbits
	.align	1
	.global	u8x8_d_st756x_set_contrast
	.syntax unified
	.thumb
	.thumb_func
	.type	u8x8_d_st756x_set_contrast, %function
u8x8_d_st756x_set_contrast:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, lr}
	mov	r4, r0
	mov	r6, r1
	bl	furi_hal_version_get_hw_display
	cmp	r0, #2
	ite	ne
	movne	r5, #32
	moveq	r5, #28
	add	r5, r5, r6
	mov	r0, r4
	bl	u8x8_cad_StartTransfer
	uxtb	r5, r5
	movs	r1, #129
	mov	r0, r4
	bl	u8x8_cad_SendCmd
	and	r1, r5, #63
	mov	r0, r4
	bl	u8x8_cad_SendArg
	mov	r0, r4
	pop	{r4, r5, r6, lr}
	b	u8x8_cad_EndTransfer
	.size	u8x8_d_st756x_set_contrast, .-u8x8_d_st756x_set_contrast
	.section	.text.u8g2_Setup_st756x_flipper,"ax",%progbits
	.align	1
	.global	u8g2_Setup_st756x_flipper
	.syntax unified
	.thumb
	.thumb_func
	.type	u8g2_Setup_st756x_flipper, %function
u8g2_Setup_st756x_flipper:
	@ args = 0, pretend = 0, frame = 8
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, lr}
	sub	sp, sp, #20
	mov	r5, r1
	str	r3, [sp]
	ldr	r1, .L59
	mov	r3, r2
	ldr	r2, .L59+4
	mov	r4, r0
	bl	u8x8_Setup
	add	r0, sp, #15
	bl	u8g2_m_16_8_f
	ldr	r3, .L59+8
	ldrb	r2, [sp, #15]	@ zero_extendqisi2
	str	r5, [sp]
	mov	r1, r0
	mov	r0, r4
	bl	u8g2_SetupBuffer
	add	sp, sp, #20
	@ sp needed
	pop	{r4, r5, pc}
.L60:
	.align	2
.L59:
	.word	u8x8_d_st756x_flipper
	.word	u8x8_cad_001
	.word	u8g2_ll_hvline_vertical_top_lsb
	.size	u8g2_Setup_st756x_flipper, .-u8g2_Setup_st756x_flipper
	.section	.rodata.u8x8_st756x_128x64_display_info,"a"
	.align	2
	.type	u8x8_st756x_128x64_display_info, %object
	.size	u8x8_st756x_128x64_display_info, 24
u8x8_st756x_128x64_display_info:
	.byte	0
	.byte	1
	.byte	-106
	.byte	50
	.byte	1
	.byte	1
	.byte	50
	.byte	120
	.word	4000000
	.byte	0
	.byte	4
	.byte	40
	.byte	80
	.byte	16
	.byte	8
	.byte	0
	.byte	4
	.short	128
	.short	64
	.section	.rodata.u8x8_d_st756x_flip1_seq,"a"
	.type	u8x8_d_st756x_flip1_seq, %object
	.size	u8x8_d_st756x_flip1_seq, 7
u8x8_d_st756x_flip1_seq:
	.ascii	"\030\025\240\025\310\031\377"
	.section	.rodata.u8x8_d_st756x_flip0_seq,"a"
	.type	u8x8_d_st756x_flip0_seq, %object
	.size	u8x8_d_st756x_flip0_seq, 7
u8x8_d_st756x_flip0_seq:
	.ascii	"\030\025\241\025\300\031\377"
	.section	.rodata.u8x8_d_st756x_powersave1_seq,"a"
	.type	u8x8_d_st756x_powersave1_seq, %object
	.size	u8x8_d_st756x_powersave1_seq, 7
u8x8_d_st756x_powersave1_seq:
	.ascii	"\030\025\256\025\245\031\377"
	.section	.rodata.u8x8_d_st756x_powersave0_seq,"a"
	.type	u8x8_d_st756x_powersave0_seq, %object
	.size	u8x8_d_st756x_powersave0_seq, 7
u8x8_d_st756x_powersave0_seq:
	.ascii	"\030\025\244\025\257\031\377"
