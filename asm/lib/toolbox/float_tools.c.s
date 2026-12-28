@ Main firmware build of lib/toolbox/float_tools.c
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
	.file	"float_tools.c"
	.text
	.section	.text.float_is_equal,"ax",%progbits
	.align	1
	.global	float_is_equal
	.syntax unified
	.thumb
	.thumb_func
	.type	float_is_equal, %function
float_is_equal:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, lr}
	vpush.64	{d8}
	vmov.f32	s17, s1
	vmov.f32	s16, s0
	vabs.f32	s1, s1
	vabs.f32	s0, s0
	bl	fmaxf
	vldr.32	s15, .L2
	vsub.f32	s16, s16, s17
	vmul.f32	s0, s0, s15
	vabs.f32	s16, s16
	vcmpe.f32	s16, s0
	vldm	sp!, {d8}
	vmrs	APSR_nzcv, FPSCR
	ite	ls
	movls	r0, #1
	movhi	r0, #0
	pop	{r3, pc}
.L3:
	.align	2
.L2:
	.word	872415232
	.size	float_is_equal, .-float_is_equal
