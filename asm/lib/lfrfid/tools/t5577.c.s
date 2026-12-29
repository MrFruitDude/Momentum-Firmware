@ Main firmware build of lib/lfrfid/tools/t5577.c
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
	.file	"t5577.c"
	.text
	.section	.text.t5577_start,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	t5577_start, %function
t5577_start:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, lr}
	vldr.32	s0, .L2
	vmov.f32	s1, #5.0e-1
	bl	furi_hal_rfid_tim_read_start
	pop	{r3, lr}
	b	furi_hal_rfid_pin_pull_release
.L3:
	.align	2
.L2:
	.word	1207182336
	.size	t5577_start, .-t5577_start
	.section	.text.t5577_write_bit,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	t5577_write_bit, %function
t5577_write_bit:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, lr}
	cbz	r0, .L5
	mov	r0, #448
.L7:
	bl	furi_delay_us
	bl	furi_hal_rfid_tim_read_pause
	movs	r0, #144
	bl	furi_delay_us
	pop	{r3, lr}
	b	furi_hal_rfid_tim_read_continue
.L5:
	movs	r0, #192
	b	.L7
	.size	t5577_write_bit, .-t5577_write_bit
	.section	.text.t5577_write_reset,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	t5577_write_reset, %function
t5577_write_reset:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, lr}
	bl	furi_hal_rfid_tim_read_pause
	movs	r0, #240
	bl	furi_delay_us
	bl	furi_hal_rfid_tim_read_continue
	movs	r0, #1
	bl	t5577_write_bit
	pop	{r3, lr}
	movs	r0, #0
	b	t5577_write_bit
	.size	t5577_write_reset, .-t5577_write_reset
	.section	.text.t5577_write_block_pass.constprop.0,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	t5577_write_block_pass.constprop.0, %function
t5577_write_block_pass.constprop.0:
	@ args = 4, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, r8, lr}
	mov	r7, r0
	mov	r0, #3200
	mov	r5, r3
	mov	r4, r1
	mov	r6, r2
	ldr	r8, [sp, #24]
	bl	furi_delay_us
	bl	furi_hal_rfid_tim_read_pause
	movs	r0, #240
	bl	furi_delay_us
	bl	furi_hal_rfid_tim_read_continue
	cmp	r7, #1
	ite	ne
	movne	r7, #2
	moveq	r7, #3
	movs	r0, #1
	bl	t5577_write_bit
	and	r0, r7, #1
	bl	t5577_write_bit
	cbz	r5, .L11
	movs	r5, #31
.L12:
	lsr	r0, r8, r5
	and	r0, r0, #1
	bl	t5577_write_bit
	subs	r5, r5, #1
	bcs	.L12
.L11:
	movs	r0, #0
	bl	t5577_write_bit
	movs	r5, #31
.L13:
	lsr	r0, r6, r5
	and	r0, r0, #1
	bl	t5577_write_bit
	subs	r5, r5, #1
	bcs	.L13
	ubfx	r0, r4, #2, #1
	bl	t5577_write_bit
	ubfx	r0, r4, #1, #1
	bl	t5577_write_bit
	and	r0, r4, #1
	bl	t5577_write_bit
	mov	r0, #5600
	bl	furi_delay_us
	mov	r0, #3200
	bl	furi_delay_us
	pop	{r4, r5, r6, r7, r8, lr}
	b	t5577_write_reset
	.size	t5577_write_block_pass.constprop.0, .-t5577_write_block_pass.constprop.0
	.section	.text.t5577_write,"ax",%progbits
	.align	1
	.global	t5577_write
	.syntax unified
	.thumb
	.thumb_func
	.type	t5577_write, %function
t5577_write:
	@ args = 0, pretend = 0, frame = 8
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, lr}
	sub	sp, sp, #20
	add	r6, sp, #8
	mov	r5, r0
	bl	t5577_start
	mov	r0, r6
	bl	__furi_critical_enter
	movs	r4, #0
	mov	r7, r4
.L21:
	ldr	r3, [r5, #32]
	cmp	r3, r4
	bhi	.L22
	bl	t5577_write_reset
	ldm	r6, {r0, r1}
	bl	__furi_critical_exit
	bl	furi_hal_rfid_tim_read_stop
	add	sp, sp, #20
	@ sp needed
	pop	{r4, r5, r6, r7, lr}
	b	furi_hal_rfid_pins_reset
.L22:
	str	r7, [sp]
	movs	r3, #0
	ldr	r2, [r5, r4, lsl #2]
	uxtb	r1, r4
	mov	r0, r3
	bl	t5577_write_block_pass.constprop.0
	adds	r4, r4, #1
	b	.L21
	.size	t5577_write, .-t5577_write
	.section	.text.t5577_write_with_pass,"ax",%progbits
	.align	1
	.global	t5577_write_with_pass
	.syntax unified
	.thumb
	.thumb_func
	.type	t5577_write_with_pass, %function
t5577_write_with_pass:
	@ args = 0, pretend = 0, frame = 8
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, lr}
	sub	sp, sp, #20
	add	r6, sp, #8
	mov	r5, r0
	mov	r7, r1
	bl	t5577_start
	mov	r0, r6
	bl	__furi_critical_enter
	movs	r4, #0
.L24:
	ldr	r3, [r5, #32]
	cmp	r3, r4
	bhi	.L25
	bl	t5577_write_reset
	ldm	r6, {r0, r1}
	bl	__furi_critical_exit
	bl	furi_hal_rfid_tim_read_stop
	add	sp, sp, #20
	@ sp needed
	pop	{r4, r5, r6, r7, lr}
	b	furi_hal_rfid_pins_reset
.L25:
	str	r7, [sp]
	ldr	r2, [r5, r4, lsl #2]
	uxtb	r1, r4
	movs	r3, #1
	movs	r0, #0
	bl	t5577_write_block_pass.constprop.0
	adds	r4, r4, #1
	b	.L24
	.size	t5577_write_with_pass, .-t5577_write_with_pass
	.section	.text.t5577_write_with_mask,"ax",%progbits
	.align	1
	.global	t5577_write_with_mask
	.syntax unified
	.thumb
	.thumb_func
	.type	t5577_write_with_mask, %function
t5577_write_with_mask:
	@ args = 0, pretend = 0, frame = 8
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, r8, r9, r10, fp, lr}
	sub	sp, sp, #20
	mov	r5, r0
	add	r7, sp, #8
	mov	r6, r1
	mov	r9, r2
	mov	r10, r3
	bl	t5577_start
	mov	r0, r7
	bl	__furi_critical_enter
	cmp	r6, #0
	ldrb	r8, [r5, #36]	@ zero_extendqisi2
	ite	eq
	moveq	fp, #8
	movne	fp, #4
	movs	r4, #0
.L29:
	and	r3, r8, #1
	lsr	r8, r8, #1
	cbz	r3, .L28
	str	r10, [sp]
	ldr	r2, [r5, r4, lsl #2]
	mov	r3, r9
	uxtb	r1, r4
	mov	r0, r6
	bl	t5577_write_block_pass.constprop.0
.L28:
	adds	r4, r4, #1
	cmp	fp, r4
	bne	.L29
	bl	t5577_write_reset
	ldm	r7, {r0, r1}
	bl	__furi_critical_exit
	bl	furi_hal_rfid_tim_read_stop
	add	sp, sp, #20
	@ sp needed
	pop	{r4, r5, r6, r7, r8, r9, r10, fp, lr}
	b	furi_hal_rfid_pins_reset
	.size	t5577_write_with_mask, .-t5577_write_with_mask
