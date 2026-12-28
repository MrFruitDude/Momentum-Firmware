@ Main firmware build of lib/lfrfid/tools/fsk_ocs.c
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
	.file	"fsk_ocs.c"
	.text
	.section	.text.fsk_osc_alloc,"ax",%progbits
	.align	1
	.global	fsk_osc_alloc
	.syntax unified
	.thumb
	.thumb_func
	.type	fsk_osc_alloc, %function
fsk_osc_alloc:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, lr}
	mov	r6, r0
	movs	r0, #16
	mov	r4, r2
	mov	r5, r1
	bl	malloc
	movs	r2, #0
	strd	r2, r2, [r0, #8]
	strh	r6, [r0]	@ movhi
	strh	r5, [r0, #2]	@ movhi
	strh	r4, [r0, #4]	@ movhi
	pop	{r4, r5, r6, pc}
	.size	fsk_osc_alloc, .-fsk_osc_alloc
	.section	.text.fsk_osc_free,"ax",%progbits
	.align	1
	.global	fsk_osc_free
	.syntax unified
	.thumb
	.thumb_func
	.type	fsk_osc_free, %function
fsk_osc_free:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	b	free
	.size	fsk_osc_free, .-fsk_osc_free
	.section	.text.fsk_osc_reset,"ax",%progbits
	.align	1
	.global	fsk_osc_reset
	.syntax unified
	.thumb
	.thumb_func
	.type	fsk_osc_reset, %function
fsk_osc_reset:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	movs	r3, #0
	strd	r3, r3, [r0, #8]
	bx	lr
	.size	fsk_osc_reset, .-fsk_osc_reset
	.section	.text.fsk_osc_next,"ax",%progbits
	.align	1
	.global	fsk_osc_next
	.syntax unified
	.thumb
	.thumb_func
	.type	fsk_osc_next, %function
fsk_osc_next:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	ldrh	r3, [r0, r1, lsl #1]
	str	r3, [r2]
	ldr	r2, [r0, #8]
	add	r3, r3, r2
	ldrh	r2, [r0, #4]
	str	r3, [r0, #8]
	cmp	r3, r2
	ittte	gt
	subgt	r3, r3, r2
	strgt	r3, [r0, #8]
	movgt	r0, #1
	movle	r0, #0
	bx	lr
	.size	fsk_osc_next, .-fsk_osc_next
	.section	.text.fsk_osc_next_half,"ax",%progbits
	.align	1
	.global	fsk_osc_next_half
	.syntax unified
	.thumb
	.thumb_func
	.type	fsk_osc_next_half, %function
fsk_osc_next_half:
	@ args = 0, pretend = 0, frame = 8
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r4, r5, r6, lr}
	mov	r6, r3
	ldr	r3, [r0, #12]
	mov	r4, r0
	mov	r5, r2
	cbnz	r3, .L8
	add	r2, sp, #4
	bl	fsk_osc_next
	ldr	r3, [sp, #4]
	lsrs	r3, r3, #1
	str	r3, [r6]
	str	r3, [r4, #12]
	movs	r3, #1
	strb	r3, [r5]
.L9:
	add	sp, sp, #8
	@ sp needed
	pop	{r4, r5, r6, pc}
.L8:
	movs	r0, #0
	str	r3, [r6]
	str	r0, [r4, #12]
	strb	r0, [r2]
	b	.L9
	.size	fsk_osc_next_half, .-fsk_osc_next_half
