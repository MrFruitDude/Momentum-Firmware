@ Main firmware build of lib/lfrfid/tools/em4305.c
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
	.file	"em4305.c"
	.text
	.section	.text.em4305_write_bit.part.0,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	em4305_write_bit.part.0, %function
em4305_write_bit.part.0:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, lr}
	bl	furi_hal_rfid_tim_read_pause
	movs	r0, #184
	bl	furi_delay_us
	bl	furi_hal_rfid_tim_read_continue
	pop	{r3, lr}
	movs	r0, #144
	b	furi_delay_us
	.size	em4305_write_bit.part.0, .-em4305_write_bit.part.0
	.section	.text.em4305_write_bit,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	em4305_write_bit, %function
em4305_write_bit:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	cbz	r0, .L3
	mov	r0, #256
	b	furi_delay_us
.L3:
	b	em4305_write_bit.part.0
	.size	em4305_write_bit, .-em4305_write_bit
	.section	.text.em4305_write,"ax",%progbits
	.align	1
	.global	em4305_write
	.syntax unified
	.thumb
	.thumb_func
	.type	em4305_write, %function
em4305_write:
	@ args = 0, pretend = 0, frame = 8
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r2, r4, r5, r6, r7, r8, r9, r10, fp, lr}
	mov	r7, r0
	cbnz	r0, .L5
	mov	ip, #2
	.syntax unified
	sukima42:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L5:
	vldr.32	s0, .L26
	vmov.f32	s1, #5.0e-1
	mov	r8, sp
	bl	furi_hal_rfid_tim_read_start
	bl	furi_hal_rfid_pin_pull_release
	mov	r0, r8
	bl	__furi_critical_enter
	movs	r6, #0
.L15:
	ldrh	r3, [r7, #64]
	asrs	r3, r3, r6
	lsls	r3, r3, #31
	bpl	.L6
	movs	r1, #0
	ldr	r5, [r7, r6, lsl #2]
	mov	r3, r1
	mov	r2, r1
.L7:
	movs	r4, #0
.L8:
	adds	r0, r1, r4
	adds	r3, r3, r3
	lsr	r0, r5, r0
	add	r4, r4, #1
	adcs	r2, r2, r2
	and	r0, r0, #1
	cmp	r4, #8
	orr	r3, r3, r0
	bne	.L8
	adds	r3, r3, r3
	lsr	r4, r5, r1
	mov	r0, #0
	adcs	r2, r2, r2
	mov	ip, r0
	uxtb	r4, r4
.L9:
	asr	lr, r4, r0
	adds	r0, r0, #1
	and	lr, lr, #1
	cmp	r0, #8
	eor	ip, ip, lr
	bne	.L9
	adds	r1, r1, #8
	cmp	r1, #32
	orr	r3, ip, r3
	bne	.L7
	movs	r4, #0
.L10:
	movs	r1, #0
	mov	ip, r1
.L11:
	add	r0, r4, r1, lsl #3
	lsr	r0, r5, r0
	adds	r1, r1, #1
	and	r0, r0, #1
	cmp	r1, #4
	eor	ip, ip, r0
	bne	.L11
	adds	r3, r3, r3
	add	r4, r4, #1
	adcs	r2, r2, r2
	cmp	r4, #8
	orr	r3, ip, r3
	bne	.L10
	adds	r4, r3, r3
	mov	r0, #8000
	adc	r5, r2, r2
	bl	furi_delay_us
	bl	furi_hal_rfid_tim_read_pause
	mov	r0, #440
	bl	furi_delay_us
	bl	furi_hal_rfid_tim_read_continue
	movs	r0, #144
	bl	furi_delay_us
	bl	em4305_write_bit.part.0
	movs	r0, #0
	bl	em4305_write_bit
	movs	r0, #1
	bl	em4305_write_bit
	movs	r0, #0
	bl	em4305_write_bit
	movs	r0, #1
	bl	em4305_write_bit
	mov	r9, #0
	mov	r10, r9
.L13:
	asr	r0, r6, r9
	and	fp, r0, #1
	mov	r0, fp
	add	r9, r9, #1
	bl	em4305_write_bit
	cmp	r9, #4
	eor	r10, fp, r10
	bne	.L13
	bl	em4305_write_bit.part.0
	bl	em4305_write_bit.part.0
	mov	r0, r10
	bl	em4305_write_bit
	mov	r9, #44
.L14:
	rsb	r2, r9, #32
	sub	r3, r9, #32
	lsr	r0, r4, r9
	lsl	r2, r5, r2
	orrs	r0, r0, r2
	lsr	r3, r5, r3
	orrs	r0, r0, r3
	and	r0, r0, #1
	bl	em4305_write_bit
	subs	r9, r9, #1
	bcs	.L14
	mov	r0, #1480
	bl	furi_delay_us
	movw	r0, #9340
	bl	furi_delay_us
.L6:
	adds	r6, r6, #1
	cmp	r6, #16
	bne	.L15
	ldm	r8, {r0, r1}
	bl	__furi_critical_exit
	bl	furi_hal_rfid_tim_read_stop
	add	sp, sp, #12
	@ sp needed
	pop	{r4, r5, r6, r7, r8, r9, r10, fp, lr}
	b	furi_hal_rfid_pins_reset
.L27:
	.align	2
.L26:
	.word	1207182336
	.size	em4305_write, .-em4305_write
