@ Main firmware build of lib/ibutton/protocols/blanks/tm01x.c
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
	.file	"tm01x.c"
	.text
	.section	.text.tm01x_write_dallas,"ax",%progbits
	.align	1
	.global	tm01x_write_dallas
	.syntax unified
	.thumb
	.thumb_func
	.type	tm01x_write_dallas, %function
tm01x_write_dallas:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, r8, r9, r10, lr}
	mov	r4, r0
	mov	r6, r2
	mov	r5, r1
	bl	onewire_host_set_timings_tm01x
	mov	r0, r4
	bl	onewire_host_reset
	movs	r1, #193
	mov	r0, r4
	bl	onewire_host_write
	movs	r1, #1
	mov	r0, r4
	bl	onewire_host_write_bit
	movw	r0, #5000
	bl	furi_delay_us
	mov	r0, r4
	bl	onewire_host_reset
	movs	r1, #197
	mov	r0, r4
	bl	onewire_host_write
	add	r6, r6, r5
	mov	r8, r5
.L2:
	cmp	r8, r6
	bne	.L4
	mov	r0, r4
	bl	onewire_host_reset
	mov	r7, r0
	cbnz	r0, .L5
.L8:
	movs	r7, #0
.L6:
	mov	r0, r7
	pop	{r4, r5, r6, r7, r8, r9, r10, pc}
.L4:
	ldrb	r10, [r8], #1	@ zero_extendqisi2
	mov	r9, #8
	movs	r7, #1
.L3:
	tst	r10, r7
	ite	ne
	movne	r1, #1
	moveq	r1, #0
	mov	r0, r4
	bl	onewire_host_write_bit
	movw	r0, #5000
	bl	furi_delay_us
	lsls	r7, r7, #1
	subs	r9, r9, #1
	uxtb	r7, r7
	bne	.L3
	b	.L2
.L5:
	movs	r1, #51
	mov	r0, r4
	bl	onewire_host_write
.L7:
	cmp	r5, r6
	beq	.L6
	mov	r0, r4
	ldrb	r8, [r5], #1	@ zero_extendqisi2
	bl	onewire_host_read
	cmp	r8, r0
	beq	.L7
	b	.L8
	.size	tm01x_write_dallas, .-tm01x_write_dallas
