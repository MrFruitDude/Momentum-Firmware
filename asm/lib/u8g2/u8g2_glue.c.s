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
	push	{r3, lr}
	bne	.L34
	cbnz	r2, .L32
	ldr	r1, .L36
.L35:
	bl	u8x8_cad_SendSequence
	movs	r0, #1
.L31:
	pop	{r3, pc}
.L32:
	ldr	r1, .L36+4
	b	.L35
.L34:
	movs	r0, #0
	b	.L31
.L37:
	.align	2
.L36:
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
	cmp	r1, #11
	push	{r4, lr}
	mov	r4, r0
	bne	.L40
	cbnz	r2, .L41
	ldr	r1, .L49
.L47:
	bl	u8x8_cad_SendSequence
.L42:
	movs	r0, #1
.L43:
	pop	{r4, pc}
.L41:
	ldr	r1, .L49+4
	b	.L47
.L40:
	cmp	r1, #9
	beq	.L44
	cmp	r1, #10
	beq	.L45
	movs	r0, #0
	b	.L43
.L44:
	ldr	r1, .L49+8
	bl	u8x8_d_helper_display_setup_memory
	b	.L42
.L45:
	bl	u8x8_d_helper_display_init
	bl	furi_hal_version_get_hw_display
	cmp	r0, #2
	mov	r3, #0
	ittee	eq
	moveq	r2, #6
	moveq	r1, #28
	movne	r2, #5
	movne	r1, #32
	mov	r0, r4
	bl	u8x8_d_st756x_init
	b	.L42
.L50:
	.align	2
.L49:
	.word	u8x8_d_st756x_powersave0_seq
	.word	u8x8_d_st756x_powersave1_seq
	.word	u8x8_st756x_128x64_display_info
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
	ldr	r1, .L55
	mov	r3, r2
	ldr	r2, .L55+4
	mov	r4, r0
	bl	u8x8_Setup
	add	r0, sp, #15
	bl	u8g2_m_16_8_f
	ldr	r3, .L55+8
	ldrb	r2, [sp, #15]	@ zero_extendqisi2
	str	r5, [sp]
	mov	r1, r0
	mov	r0, r4
	bl	u8g2_SetupBuffer
	add	sp, sp, #20
	@ sp needed
	pop	{r4, r5, pc}
.L56:
	.align	2
.L55:
	.word	u8x8_d_st756x_flipper
	.word	u8x8_cad_001
	.word	u8g2_ll_hvline_vertical_top_lsb
	.size	u8g2_Setup_st756x_flipper, .-u8g2_Setup_st756x_flipper
	.section	.text.u8g2_send_frame_flipper,"ax",%progbits
	.align	1
	.global	u8g2_send_frame_flipper
	.syntax unified
	.thumb
	.thumb_func
	.type	u8g2_send_frame_flipper, %function
u8g2_send_frame_flipper:
	@ args = 0, pretend = 0, frame = 16
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, r8, r9, r10, fp, lr}
	ldr	r8, .L60+4
	ldrb	r9, [r0, #34]	@ zero_extendqisi2
	ldr	fp, [r0, #52]
	ldr	r0, .L60
	sub	sp, sp, #28
	bl	furi_hal_spi_acquire
	ldrh	r7, [r8, #4]
	lsr	r5, r9, #4
	orr	r5, r5, #16
	movs	r4, #0
	lsls	r6, r7, #16
.L58:
	and	r3, r9, #15
	strb	r3, [sp, #21]
	orn	r3, r4, #79
	strb	r3, [sp, #22]
	ldr	r3, [r8]
	str	r3, [sp, #12]
	str	r6, [r3, #24]
	movs	r2, #3
	movw	r3, #10000
	add	r1, sp, #20
	ldr	r0, .L60
	strb	r5, [sp, #20]
	bl	furi_hal_spi_bus_tx
	ldr	r3, [sp, #12]
	ldr	r0, .L60
	str	r7, [r3, #24]
	add	r10, fp, r4, lsl #7
	mov	r3, #1000
	str	r3, [sp]
	movs	r2, #0
	movs	r3, #128
	mov	r1, r10
	adds	r4, r4, #1
	bl	furi_hal_spi_bus_trx_dma
	cmp	r4, #8
	bne	.L58
	ldr	r0, .L60
	add	sp, sp, #28
	@ sp needed
	pop	{r4, r5, r6, r7, r8, r9, r10, fp, lr}
	b	furi_hal_spi_release
.L61:
	.align	2
.L60:
	.word	furi_hal_spi_bus_handle_display
	.word	gpio_display_di
	.size	u8g2_send_frame_flipper, .-u8g2_send_frame_flipper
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
