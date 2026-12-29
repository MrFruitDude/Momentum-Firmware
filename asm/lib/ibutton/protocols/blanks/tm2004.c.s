@ Main firmware build of lib/ibutton/protocols/blanks/tm2004.c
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
	.file	"tm2004.c"
	.text
	.section	.text.tm2004_write,"ax",%progbits
	.align	1
	.global	tm2004_write
	.syntax unified
	.thumb
	.thumb_func
	.type	tm2004_write, %function
tm2004_write:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, r6, r7, r8, r9, lr}
	mov	r4, r0
	mov	r7, r2
	mov	r6, r1
	bl	onewire_host_set_timings_default
	mov	r0, r4
	bl	onewire_host_reset
	movs	r1, #60
	mov	r0, r4
	bl	onewire_host_write
	movs	r1, #0
	mov	r0, r4
	bl	onewire_host_write
	movs	r1, #0
	mov	r0, r4
	bl	onewire_host_write
	add	r9, r6, r7
	mov	r5, r6
.L2:
	cmp	r5, r9
	bne	.L3
.L4:
	subs	r0, r5, r6
	subs	r3, r0, r7
	rsbs	r0, r3, #0
	adcs	r0, r0, r3
	pop	{r3, r4, r5, r6, r7, r8, r9, pc}
.L3:
	ldrb	r1, [r5]	@ zero_extendqisi2
	mov	r0, r4
	bl	onewire_host_write
	mov	r0, r4
	bl	onewire_host_read
	mov	r0, #600
	bl	furi_delay_us
	movs	r1, #1
	mov	r0, r4
	bl	onewire_host_write_bit
	movw	r0, #50000
	bl	furi_delay_us
	mov	r8, r5
	mov	r0, r4
	bl	onewire_host_read
	ldrb	r3, [r8], #1	@ zero_extendqisi2
	cmp	r3, r0
	bne	.L4
	mov	r5, r8
	b	.L2
	.size	tm2004_write, .-tm2004_write
