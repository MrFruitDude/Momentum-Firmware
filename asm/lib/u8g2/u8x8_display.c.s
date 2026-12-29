@ Main firmware build of lib/u8g2/u8x8_display.c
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
	.file	"u8x8_display.c"
	.text
	.section	.text.u8x8_d_helper_display_setup_memory,"ax",%progbits
	.align	1
	.global	u8x8_d_helper_display_setup_memory
	.syntax unified
	.thumb
	.thumb_func
	.type	u8x8_d_helper_display_setup_memory, %function
u8x8_d_helper_display_setup_memory:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	str	r1, [r0]
	ldrb	r3, [r1, #18]	@ zero_extendqisi2
	strb	r3, [r0, #34]
	bx	lr
	.size	u8x8_d_helper_display_setup_memory, .-u8x8_d_helper_display_setup_memory
	.section	.text.u8x8_d_helper_display_init,"ax",%progbits
	.align	1
	.global	u8x8_d_helper_display_init
	.syntax unified
	.thumb
	.thumb_func
	.type	u8x8_d_helper_display_init, %function
u8x8_d_helper_display_init:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, lr}
	movs	r3, #0
	mov	r4, r0
	mov	r2, r3
	ldr	r5, [r0, #20]
	movs	r1, #40
	blx	r5
	movs	r3, #0
	mov	r2, r3
	ldr	r5, [r4, #12]
	movs	r1, #20
	mov	r0, r4
	blx	r5
	mov	r0, r4
	movs	r2, #1
	movs	r1, #75
	bl	u8x8_gpio_call
	ldr	r3, [r4]
	mov	r0, r4
	ldrb	r2, [r3, #4]	@ zero_extendqisi2
	movs	r1, #41
	bl	u8x8_gpio_call
	mov	r0, r4
	movs	r2, #0
	movs	r1, #75
	bl	u8x8_gpio_call
	ldr	r3, [r4]
	mov	r0, r4
	ldrb	r2, [r3, #4]	@ zero_extendqisi2
	movs	r1, #41
	bl	u8x8_gpio_call
	mov	r0, r4
	movs	r2, #1
	movs	r1, #75
	bl	u8x8_gpio_call
	ldr	r3, [r4]
	mov	r0, r4
	ldrb	r2, [r3, #5]	@ zero_extendqisi2
	movs	r1, #41
	pop	{r3, r4, r5, lr}
	b	u8x8_gpio_call
	.size	u8x8_d_helper_display_init, .-u8x8_d_helper_display_init
	.section	.text.u8x8_DrawTile,"ax",%progbits
	.align	1
	.global	u8x8_DrawTile
	.syntax unified
	.thumb
	.thumb_func
	.type	u8x8_DrawTile, %function
u8x8_DrawTile:
	@ args = 4, pretend = 0, frame = 8
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r4, lr}
	strb	r3, [sp, #4]
	ldr	r3, [sp, #16]
	strb	r1, [sp, #5]
	strb	r2, [sp, #6]
	str	r3, [sp]
	ldr	r4, [r0, #8]
	mov	r3, sp
	movs	r2, #1
	movs	r1, #15
	blx	r4
	add	sp, sp, #8
	@ sp needed
	pop	{r4, pc}
	.size	u8x8_DrawTile, .-u8x8_DrawTile
	.section	.text.u8x8_SetupMemory,"ax",%progbits
	.align	1
	.global	u8x8_SetupMemory
	.syntax unified
	.thumb
	.thumb_func
	.type	u8x8_SetupMemory, %function
u8x8_SetupMemory:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	push	{r4}
	ldr	r4, [r0, #8]
	movs	r3, #0
	mov	ip, r4
	mov	r2, r3
	ldr	r4, [sp], #4
	movs	r1, #9
	bx	ip
	.size	u8x8_SetupMemory, .-u8x8_SetupMemory
	.section	.text.u8x8_InitDisplay,"ax",%progbits
	.align	1
	.global	u8x8_InitDisplay
	.syntax unified
	.thumb
	.thumb_func
	.type	u8x8_InitDisplay, %function
u8x8_InitDisplay:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	push	{r4}
	ldr	r4, [r0, #8]
	movs	r3, #0
	mov	ip, r4
	mov	r2, r3
	ldr	r4, [sp], #4
	movs	r1, #10
	bx	ip
	.size	u8x8_InitDisplay, .-u8x8_InitDisplay
	.section	.text.u8x8_SetPowerSave,"ax",%progbits
	.align	1
	.global	u8x8_SetPowerSave
	.syntax unified
	.thumb
	.thumb_func
	.type	u8x8_SetPowerSave, %function
u8x8_SetPowerSave:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	push	{r4}
	ldr	r4, [r0, #8]
	mov	r2, r1
	mov	ip, r4
	movs	r3, #0
	ldr	r4, [sp], #4
	movs	r1, #11
	bx	ip
	.size	u8x8_SetPowerSave, .-u8x8_SetPowerSave
	.section	.text.u8x8_SetFlipMode,"ax",%progbits
	.align	1
	.global	u8x8_SetFlipMode
	.syntax unified
	.thumb
	.thumb_func
	.type	u8x8_SetFlipMode, %function
u8x8_SetFlipMode:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	push	{r4}
	ldr	r4, [r0, #8]
	mov	r2, r1
	mov	ip, r4
	movs	r3, #0
	ldr	r4, [sp], #4
	movs	r1, #13
	bx	ip
	.size	u8x8_SetFlipMode, .-u8x8_SetFlipMode
	.section	.text.u8x8_SetContrast,"ax",%progbits
	.align	1
	.global	u8x8_SetContrast
	.syntax unified
	.thumb
	.thumb_func
	.type	u8x8_SetContrast, %function
u8x8_SetContrast:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	push	{r4}
	ldr	r4, [r0, #8]
	mov	r2, r1
	mov	ip, r4
	movs	r3, #0
	ldr	r4, [sp], #4
	movs	r1, #14
	bx	ip
	.size	u8x8_SetContrast, .-u8x8_SetContrast
	.section	.text.u8x8_RefreshDisplay,"ax",%progbits
	.align	1
	.global	u8x8_RefreshDisplay
	.syntax unified
	.thumb
	.thumb_func
	.type	u8x8_RefreshDisplay, %function
u8x8_RefreshDisplay:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	push	{r4}
	ldr	r4, [r0, #8]
	movs	r3, #0
	mov	ip, r4
	mov	r2, r3
	ldr	r4, [sp], #4
	movs	r1, #16
	bx	ip
	.size	u8x8_RefreshDisplay, .-u8x8_RefreshDisplay
	.section	.text.u8x8_ClearDisplayWithTile,"ax",%progbits
	.align	1
	.global	u8x8_ClearDisplayWithTile
	.syntax unified
	.thumb
	.thumb_func
	.type	u8x8_ClearDisplayWithTile, %function
u8x8_ClearDisplayWithTile:
	@ args = 0, pretend = 0, frame = 8
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r4, r5, r6, lr}
	ldr	r3, [r0]
	str	r1, [sp]
	ldrb	r5, [r3, #17]	@ zero_extendqisi2
	movs	r3, #1
	strh	r3, [sp, #4]	@ movhi
	movs	r3, #0
	mov	r4, r0
	strb	r3, [sp, #6]
.L11:
	ldr	r2, [r4]
	ldr	r6, [r4, #8]
	ldrb	r2, [r2, #16]	@ zero_extendqisi2
	mov	r3, sp
	movs	r1, #15
	mov	r0, r4
	blx	r6
	ldrb	r3, [sp, #6]	@ zero_extendqisi2
	adds	r3, r3, #1
	uxtb	r3, r3
	cmp	r3, r5
	strb	r3, [sp, #6]
	bcc	.L11
	add	sp, sp, #8
	@ sp needed
	pop	{r4, r5, r6, pc}
	.size	u8x8_ClearDisplayWithTile, .-u8x8_ClearDisplayWithTile
	.section	.text.u8x8_ClearDisplay,"ax",%progbits
	.align	1
	.global	u8x8_ClearDisplay
	.syntax unified
	.thumb
	.thumb_func
	.type	u8x8_ClearDisplay, %function
u8x8_ClearDisplay:
	@ args = 0, pretend = 0, frame = 8
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r4, lr}
	ldr	r2, .L14
	mov	r4, r0
	ldr	r1, [r2, #4]	@ unaligned
	ldr	r0, [r2]	@ unaligned
	mov	r3, sp
	stmia	r3!, {r0, r1}
	mov	r1, sp
	mov	r0, r4
	bl	u8x8_ClearDisplayWithTile
	add	sp, sp, #8
	@ sp needed
	pop	{r4, pc}
.L15:
	.align	2
.L14:
	.word	.LANCHOR0
	.size	u8x8_ClearDisplay, .-u8x8_ClearDisplay
	.section	.rodata.u8x8_FillDisplay.str1.1,"aMS",%progbits,1
.LC1:
	.ascii	"\377\377\377\377\377\377\377\377\000"
	.section	.text.u8x8_FillDisplay,"ax",%progbits
	.align	1
	.global	u8x8_FillDisplay
	.syntax unified
	.thumb
	.thumb_func
	.type	u8x8_FillDisplay, %function
u8x8_FillDisplay:
	@ args = 0, pretend = 0, frame = 8
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r4, lr}
	ldr	r2, .L17
	mov	r4, r0
	ldr	r1, [r2, #4]	@ unaligned
	ldr	r0, [r2]	@ unaligned
	mov	r3, sp
	stmia	r3!, {r0, r1}
	mov	r1, sp
	mov	r0, r4
	bl	u8x8_ClearDisplayWithTile
	add	sp, sp, #8
	@ sp needed
	pop	{r4, pc}
.L18:
	.align	2
.L17:
	.word	.LC1
	.size	u8x8_FillDisplay, .-u8x8_FillDisplay
	.section	.text.u8x8_ClearLine,"ax",%progbits
	.align	1
	.global	u8x8_ClearLine
	.syntax unified
	.thumb
	.thumb_func
	.type	u8x8_ClearLine, %function
u8x8_ClearLine:
	@ args = 0, pretend = 0, frame = 16
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, lr}
	mov	r3, r1
	ldr	r1, .L21
	mov	r4, r0
	sub	sp, sp, #20
	ldr	r0, [r1]	@ unaligned
	ldr	r1, [r1, #4]	@ unaligned
	mov	r2, sp
	stmia	r2!, {r0, r1}
	ldr	r2, [r4]
	ldrb	r1, [r2, #17]	@ zero_extendqisi2
	cmp	r1, r3
	bls	.L19
	strb	r3, [sp, #14]
	movs	r3, #1
	strh	r3, [sp, #12]	@ movhi
	ldr	r5, [r4, #8]
	ldrb	r2, [r2, #16]	@ zero_extendqisi2
	str	sp, [sp, #8]
	add	r3, sp, #8
	movs	r1, #15
	mov	r0, r4
	blx	r5
.L19:
	add	sp, sp, #20
	@ sp needed
	pop	{r4, r5, pc}
.L22:
	.align	2
.L21:
	.word	.LANCHOR0
	.size	u8x8_ClearLine, .-u8x8_ClearLine
	.section	.rodata
	.set	.LANCHOR0,. + 0
.LC0:
	.ascii	"\000\000\000\000\000\000\000\000"
