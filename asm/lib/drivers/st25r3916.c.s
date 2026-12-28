@ Main firmware build of lib/drivers/st25r3916.c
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
	.file	"st25r3916.c"
	.text
	.section	.text.st25r3916_mask_irq,"ax",%progbits
	.align	1
	.global	st25r3916_mask_irq
	.syntax unified
	.thumb
	.thumb_func
	.type	st25r3916_mask_irq, %function
st25r3916_mask_irq:
	@ args = 0, pretend = 0, frame = 8
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r2, lr}
	movs	r3, #4
	str	r1, [sp, #4]
	add	r2, sp, r3
	movs	r1, #22
	bl	st25r3916_write_burst_regs
	add	sp, sp, #12
	@ sp needed
	ldr	pc, [sp], #4
	.size	st25r3916_mask_irq, .-st25r3916_mask_irq
	.section	.text.st25r3916_get_irq,"ax",%progbits
	.align	1
	.global	st25r3916_get_irq
	.syntax unified
	.thumb
	.thumb_func
	.type	st25r3916_get_irq, %function
st25r3916_get_irq:
	@ args = 0, pretend = 0, frame = 8
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r4, lr}
	movs	r3, #0
	str	r3, [sp, #4]
	movs	r3, #4
	add	r2, sp, r3
	movs	r1, #22
	mov	r4, r0
	bl	st25r3916_read_burst_regs
	movs	r3, #4
	mov	r0, r4
	add	r2, sp, r3
	movs	r1, #26
	bl	st25r3916_read_burst_regs
	ldr	r0, [sp, #4]
	add	sp, sp, #8
	@ sp needed
	pop	{r4, pc}
	.size	st25r3916_get_irq, .-st25r3916_get_irq
	.section	.text.st25r3916_write_fifo,"ax",%progbits
	.align	1
	.global	st25r3916_write_fifo
	.syntax unified
	.thumb
	.thumb_func
	.type	st25r3916_write_fifo, %function
st25r3916_write_fifo:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, lr}
	mov	r5, r0
	mov	r4, r2
	mov	r6, r1
	uxtb	r2, r2
	movs	r1, #35
	bl	st25r3916_write_reg
	ubfx	r2, r4, #8, #8
	mov	r0, r5
	movs	r1, #34
	bl	st25r3916_write_reg
	adds	r2, r4, #7
	mov	r1, r6
	mov	r0, r5
	lsrs	r2, r2, #3
	pop	{r4, r5, r6, lr}
	b	st25r3916_reg_write_fifo
	.size	st25r3916_write_fifo, .-st25r3916_write_fifo
	.section	.text.st25r3916_read_fifo,"ax",%progbits
	.align	1
	.global	st25r3916_read_fifo
	.syntax unified
	.thumb
	.thumb_func
	.type	st25r3916_read_fifo, %function
st25r3916_read_fifo:
	@ args = 0, pretend = 0, frame = 8
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r4, r5, r6, r7, r8, r9, r10, lr}
	mov	r9, r1
	mov	r10, r2
	mov	r7, r3
	movs	r5, #0
	movs	r3, #2
	add	r2, sp, #4
	movs	r1, #30
	mov	r8, r0
	strh	r5, [sp, #4]	@ movhi
	bl	st25r3916_read_burst_regs
	ldrb	r6, [sp, #5]	@ zero_extendqisi2
	ldrb	r4, [sp, #4]	@ zero_extendqisi2
	lsrs	r3, r6, #6
	orrs	r4, r4, r3, lsl #8
	beq	.L8
	cmp	r4, r10
	bhi	.L9
	ubfx	r6, r6, #1, #3
	mov	r2, r4
	mov	r1, r9
	mov	r0, r8
	bl	st25r3916_reg_read_fifo
	cbz	r6, .L6
	subs	r4, r4, #1
	add	r4, r6, r4, lsl #3
.L7:
	str	r4, [r7]
	movs	r0, #1
.L5:
	add	sp, sp, #8
	@ sp needed
	pop	{r4, r5, r6, r7, r8, r9, r10, pc}
.L6:
	lsls	r4, r4, #3
	b	.L7
.L8:
	mov	r0, r4
	b	.L5
.L9:
	mov	r0, r5
	b	.L5
	.size	st25r3916_read_fifo, .-st25r3916_read_fifo
