@ Main firmware build of lib/toolbox/manchester_decoder.c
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
	.file	"manchester_decoder.c"
	.text
	.section	.text.manchester_advance,"ax",%progbits
	.align	1
	.global	manchester_advance
	.syntax unified
	.thumb
	.thumb_func
	.type	manchester_advance, %function
manchester_advance:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	cmp	r1, #8
	push	{r4, lr}
	beq	.L7
	ldr	r4, .L10
	ldrb	r4, [r4, r0]	@ zero_extendqisi2
	asr	r1, r4, r1
	and	r1, r1, #3
	cmp	r0, r1
	beq	.L7
	cmp	r1, #2
	bne	.L3
	cbnz	r3, .L4
.L5:
	movs	r0, #1
.L2:
	strb	r1, [r2]
	pop	{r4, pc}
.L4:
	movs	r0, #0
	strb	r0, [r3]
	b	.L5
.L3:
	cmp	r1, #1
	bne	.L8
	cbz	r3, .L9
	strb	r1, [r3]
.L9:
	mov	r0, r1
	b	.L2
.L7:
	movs	r1, #1
.L8:
	movs	r0, #0
	b	.L2
.L11:
	.align	2
.L10:
	.word	transitions
	.size	manchester_advance, .-manchester_advance
	.section	.rodata.transitions,"a"
	.type	transitions, %object
	.size	transitions, 4
transitions:
	.ascii	"\001\221\233\373"
