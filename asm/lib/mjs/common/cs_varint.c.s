@ Main firmware build of lib/mjs/common/cs_varint.c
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
	.file	"cs_varint.c"
	.text
	.section	.text.cs_varint_llen,"ax",%progbits
	.align	1
	.global	cs_varint_llen
	.syntax unified
	.thumb
	.thumb_func
	.type	cs_varint_llen, %function
cs_varint_llen:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	mov	r3, r0
	movs	r0, #0
.L2:
	lsrs	r3, r3, #7
	orr	r3, r3, r1, lsl #25
	lsrs	r1, r1, #7
	orrs	r2, r3, r1
	add	r0, r0, #1
	bne	.L2
	bx	lr
	.size	cs_varint_llen, .-cs_varint_llen
	.section	.text.cs_varint_encode,"ax",%progbits
	.align	1
	.global	cs_varint_encode
	.syntax unified
	.thumb
	.thumb_func
	.type	cs_varint_encode, %function
cs_varint_encode:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, lr}
	mov	r4, r0
	movs	r5, #0
.L8:
	and	r6, r4, #127
	lsrs	r4, r4, #7
	orr	r4, r4, r1, lsl #25
	lsrs	r1, r1, #7
	orrs	r0, r4, r1
	add	r0, r5, #1
	bne	.L5
	cmp	r5, r3
	bcs	.L6
	strb	r6, [r2]
.L6:
	pop	{r4, r5, r6, pc}
.L5:
	cmp	r5, r3
	itt	cc
	orncc	r6, r6, #127
	strbcc	r6, [r2], #1
	mov	r5, r0
	b	.L8
	.size	cs_varint_encode, .-cs_varint_encode
	.section	.text.cs_varint_decode,"ax",%progbits
	.align	1
	.global	cs_varint_decode
	.syntax unified
	.thumb
	.thumb_func
	.type	cs_varint_decode, %function
cs_varint_decode:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, r8, r9, lr}
	movs	r7, #0
	mov	lr, r7
	mov	r4, r7
.L12:
	cmp	r4, r1
	rsb	r8, r4, r4, lsl #3
	beq	.L13
	ldrb	ip, [r0, r4]	@ zero_extendqisi2
	sub	r5, r8, #32
	and	r6, ip, #127
	rsb	r9, r8, #32
	lsl	r5, r6, r5
	lsr	r9, r6, r9
	orr	r5, r5, r9
	lsl	r6, r6, r8
	adds	r4, r4, #1
	orrs	r6, r6, r7
	orr	r5, r5, lr
	cmp	r4, #10
	mov	r7, r6
	mov	lr, r5
	beq	.L11
	tst	ip, #128
	bne	.L12
.L11:
	strd	r6, r5, [r2]
	movs	r0, #1
	str	r4, [r3]
.L10:
	pop	{r4, r5, r6, r7, r8, r9, pc}
.L13:
	movs	r0, #0
	b	.L10
	.size	cs_varint_decode, .-cs_varint_decode
	.section	.text.cs_varint_decode_unsafe,"ax",%progbits
	.align	1
	.global	cs_varint_decode_unsafe
	.syntax unified
	.thumb
	.thumb_func
	.type	cs_varint_decode_unsafe, %function
cs_varint_decode_unsafe:
	@ args = 0, pretend = 0, frame = 16
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r2, r3, r4, lr}
	mov	r4, r1
	add	r3, sp, #4
	add	r2, sp, #8
	mov	r1, #-1
	bl	cs_varint_decode
	ldrd	r0, [sp, #8]
	ldr	r3, [sp, #4]
	str	r3, [r4]
	add	sp, sp, #16
	@ sp needed
	pop	{r4, pc}
	.size	cs_varint_decode_unsafe, .-cs_varint_decode_unsafe
