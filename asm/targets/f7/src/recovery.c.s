@ Main firmware build of targets/f7/src/recovery.c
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
	.file	"recovery.c"
	.text
	.section	.text.flipper_boot_recovery_draw_splash,"ax",%progbits
	.align	1
	.global	flipper_boot_recovery_draw_splash
	.syntax unified
	.thumb
	.thumb_func
	.type	flipper_boot_recovery_draw_splash, %function
flipper_boot_recovery_draw_splash:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	movs	r1, #1
	mov	r4, r0
	bl	canvas_set_color
	mov	r0, r4
	movs	r1, #0
	bl	canvas_set_font
	movs	r2, #0
	mov	r0, r4
	ldr	r3, .L2
	mov	r1, r2
	bl	canvas_draw_icon
	mov	r0, r4
	pop	{r4, lr}
	b	canvas_commit
.L3:
	.align	2
.L2:
	.word	I_Erase_pin_128x64
	.size	flipper_boot_recovery_draw_splash, .-flipper_boot_recovery_draw_splash
	.section	.text.flipper_boot_recovery_exec,"ax",%progbits
	.align	1
	.global	flipper_boot_recovery_exec
	.syntax unified
	.thumb
	.thumb_func
	.type	flipper_boot_recovery_exec, %function
flipper_boot_recovery_exec:
	@ args = 0, pretend = 0, frame = 8
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r2, r3, r4, r5, r6, r7, r9, lr}
	bl	canvas_init
	ldr	r7, .L11
	ldr	r9, .L11+4
	mov	r4, r0
	bl	flipper_boot_recovery_draw_splash
	ldr	r3, [r7]
	str	r3, [sp, #12]
	movs	r5, #136
.L9:
	ldr	r3, [sp, #12]
	ldrh	r2, [r7, #4]
	ldr	r3, [r3, #16]
	tst	r2, r3
	beq	.L4
	ldr	r3, [r9]
	ldrh	r2, [r9, #4]
	ldr	r3, [r3, #16]
	tst	r2, r3
	mov	r6, #2
	mov	r3, #8
	bne	.L6
	strd	r3, r6, [sp]
	movs	r2, #41
	movs	r3, #69
	movs	r1, #59
	mov	r0, r4
	bl	canvas_draw_rframe
	subs	r5, r5, #1
	mvn	r2, #67
	movw	r3, #9248
	mla	r3, r2, r5, r3
	movs	r2, #6
	str	r2, [sp]
	mov	r0, r4
	movs	r2, #136
	movs	r1, #60
	udiv	r3, r3, r2
	movs	r2, #42
	bl	canvas_draw_box
	mov	r0, r4
	bl	canvas_commit
	cmp	r5, #0
	bne	.L9
	bl	furi_hal_rtc_reset_registers
	mov	r0, r6
	add	sp, sp, #16
	@ sp needed
	pop	{r4, r5, r6, r7, r9, lr}
	b	furi_hal_rtc_set_flag
.L6:
	movs	r2, #41
	strd	r3, r6, [sp]
	movs	r1, #59
	movs	r3, #69
	mov	r0, r4
	bl	canvas_draw_rframe
	movs	r1, #0
	mov	r0, r4
	bl	canvas_set_color
	movs	r3, #6
	movs	r2, #42
	str	r3, [sp]
	movs	r1, #60
	movs	r3, #67
	mov	r0, r4
	bl	canvas_draw_box
	movs	r1, #1
	mov	r0, r4
	bl	canvas_set_color
	mov	r0, r4
	bl	canvas_commit
	movs	r5, #136
	b	.L9
.L4:
	add	sp, sp, #16
	@ sp needed
	pop	{r4, r5, r6, r7, r9, pc}
.L12:
	.align	2
.L11:
	.word	gpio_button_down
	.word	gpio_button_right
	.size	flipper_boot_recovery_exec, .-flipper_boot_recovery_exec
