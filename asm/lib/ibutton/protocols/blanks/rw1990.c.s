@ Main firmware build of lib/ibutton/protocols/blanks/rw1990.c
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
	.file	"rw1990.c"
	.text
	.section	.text.rw1990_write_byte,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	rw1990_write_byte, %function
rw1990_write_byte:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, r6, r7, lr}
	mov	r6, r0
	mov	r7, r1
	movs	r5, #8
	movs	r4, #1
.L2:
	tst	r7, r4
	ite	ne
	movne	r1, #1
	moveq	r1, #0
	mov	r0, r6
	bl	onewire_host_write_bit
	movw	r0, #5000
	bl	furi_delay_us
	lsls	r4, r4, #1
	subs	r5, r5, #1
	uxtb	r4, r4
	bne	.L2
	pop	{r3, r4, r5, r6, r7, pc}
	.size	rw1990_write_byte, .-rw1990_write_byte
	.section	.text.rw1990_read_and_compare,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	rw1990_read_and_compare, %function
rw1990_read_and_compare:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, r8, lr}
	mov	r7, r0
	mov	r4, r1
	mov	r6, r2
	bl	onewire_host_reset
	mov	r5, r0
	cbnz	r0, .L5
.L8:
	movs	r5, #0
.L6:
	mov	r0, r5
	pop	{r4, r5, r6, r7, r8, pc}
.L5:
	movs	r1, #51
	mov	r0, r7
	bl	onewire_host_write
	add	r6, r6, r4
.L7:
	cmp	r4, r6
	beq	.L6
	mov	r0, r7
	ldrb	r8, [r4], #1	@ zero_extendqisi2
	bl	onewire_host_read
	cmp	r8, r0
	beq	.L7
	b	.L8
	.size	rw1990_read_and_compare, .-rw1990_read_and_compare
	.section	.text.rw1990_write_v1,"ax",%progbits
	.align	1
	.global	rw1990_write_v1
	.syntax unified
	.thumb
	.thumb_func
	.type	rw1990_write_v1, %function
rw1990_write_v1:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, r8, lr}
	mov	r4, r0
	mov	r6, r2
	mov	r5, r1
	bl	onewire_host_set_timings_default
	mov	r0, r4
	bl	onewire_host_reset
	movs	r1, #209
	mov	r0, r4
	bl	onewire_host_write
	movs	r0, #10
	bl	furi_delay_us
	movs	r1, #0
	mov	r0, r4
	bl	onewire_host_write_bit
	movw	r0, #5000
	bl	furi_delay_us
	mov	r0, r4
	bl	onewire_host_reset
	movs	r1, #213
	mov	r0, r4
	bl	onewire_host_write
	mov	r7, r5
	add	r8, r6, r5
.L11:
	cmp	r7, r8
	bne	.L12
	mov	r0, r4
	movs	r1, #209
	bl	onewire_host_write
	movs	r1, #1
	mov	r0, r4
	bl	onewire_host_write_bit
	movw	r0, #10000
	bl	furi_delay_us
	mov	r2, r6
	mov	r1, r5
	mov	r0, r4
	pop	{r4, r5, r6, r7, r8, lr}
	b	rw1990_read_and_compare
.L12:
	ldrb	r1, [r7], #1	@ zero_extendqisi2
	mvns	r1, r1
	mov	r0, r4
	uxtb	r1, r1
	bl	rw1990_write_byte
	movw	r0, #30000
	bl	furi_delay_us
	b	.L11
	.size	rw1990_write_v1, .-rw1990_write_v1
	.section	.text.rw1990_write_v2,"ax",%progbits
	.align	1
	.global	rw1990_write_v2
	.syntax unified
	.thumb
	.thumb_func
	.type	rw1990_write_v2, %function
rw1990_write_v2:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, r8, lr}
	mov	r4, r0
	mov	r6, r2
	mov	r5, r1
	bl	onewire_host_set_timings_default
	mov	r0, r4
	bl	onewire_host_reset
	movs	r1, #29
	mov	r0, r4
	bl	onewire_host_write
	movs	r0, #10
	bl	furi_delay_us
	movs	r1, #1
	mov	r0, r4
	bl	onewire_host_write_bit
	movw	r0, #5000
	bl	furi_delay_us
	mov	r0, r4
	bl	onewire_host_reset
	movs	r1, #213
	mov	r0, r4
	bl	onewire_host_write
	mov	r7, r5
	add	r8, r6, r5
.L14:
	cmp	r7, r8
	bne	.L15
	mov	r0, r4
	movs	r1, #29
	bl	onewire_host_write
	movs	r1, #0
	mov	r0, r4
	bl	onewire_host_write_bit
	movw	r0, #10000
	bl	furi_delay_us
	mov	r2, r6
	mov	r1, r5
	mov	r0, r4
	pop	{r4, r5, r6, r7, r8, lr}
	b	rw1990_read_and_compare
.L15:
	mov	r0, r4
	ldrb	r1, [r7], #1	@ zero_extendqisi2
	bl	rw1990_write_byte
	movw	r0, #30000
	bl	furi_delay_us
	b	.L14
	.size	rw1990_write_v2, .-rw1990_write_v2
