@ Main firmware build of lib/u8g2/u8x8_setup.c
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
	.file	"u8x8_setup.c"
	.text
	.section	.text.u8x8_dummy_cb,"ax",%progbits
	.align	1
	.global	u8x8_dummy_cb
	.syntax unified
	.thumb
	.thumb_func
	.type	u8x8_dummy_cb, %function
u8x8_dummy_cb:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	movs	r0, #0
	bx	lr
	.size	u8x8_dummy_cb, .-u8x8_dummy_cb
	.section	.text.u8x8_d_null_cb,"ax",%progbits
	.align	1
	.global	u8x8_d_null_cb
	.syntax unified
	.thumb
	.thumb_func
	.type	u8x8_d_null_cb, %function
u8x8_d_null_cb:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	cmp	r1, #9
	push	{r3, lr}
	beq	.L3
	cmp	r1, #10
	beq	.L4
.L5:
	movs	r0, #1
	pop	{r3, pc}
.L3:
	ldr	r1, .L6
	bl	u8x8_d_helper_display_setup_memory
	b	.L5
.L4:
	bl	u8x8_d_helper_display_init
	b	.L5
.L7:
	.align	2
.L6:
	.word	u8x8_null_display_info
	.size	u8x8_d_null_cb, .-u8x8_d_null_cb
	.section	.text.u8x8_SetupDefaults,"ax",%progbits
	.align	1
	.global	u8x8_SetupDefaults
	.syntax unified
	.thumb
	.thumb_func
	.type	u8x8_SetupDefaults, %function
u8x8_SetupDefaults:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	movs	r3, #0
	ldr	r2, .L9
	str	r3, [r0]
	strb	r3, [r0, #35]
	strb	r3, [r0, #38]
	str	r3, [r0, #24]
	movs	r3, #255
	strd	r2, r2, [r0, #8]
	strd	r2, r2, [r0, #16]
	strb	r3, [r0, #36]
	strb	r3, [r0, #40]
	bx	lr
.L10:
	.align	2
.L9:
	.word	u8x8_dummy_cb
	.size	u8x8_SetupDefaults, .-u8x8_SetupDefaults
	.section	.text.u8x8_Setup,"ax",%progbits
	.align	1
	.global	u8x8_Setup
	.syntax unified
	.thumb
	.thumb_func
	.type	u8x8_Setup, %function
u8x8_Setup:
	@ args = 4, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, r6, r7, lr}
	ldr	r7, [sp, #24]
	mov	r6, r2
	mov	r5, r3
	bl	u8x8_SetupDefaults
	strd	r1, r6, [r0, #8]
	strd	r5, r7, [r0, #16]
	pop	{r3, r4, r5, r6, r7, lr}
	b	u8x8_SetupMemory
	.size	u8x8_Setup, .-u8x8_Setup
	.section	.rodata.u8x8_null_display_info,"a"
	.align	2
	.type	u8x8_null_display_info, %object
	.size	u8x8_null_display_info, 24
u8x8_null_display_info:
	.byte	0
	.byte	1
	.byte	0
	.byte	0
	.byte	0
	.byte	0
	.byte	0
	.byte	0
	.word	4000000
	.byte	0
	.byte	4
	.byte	0
	.byte	0
	.byte	1
	.byte	1
	.byte	0
	.byte	0
	.short	8
	.short	8
