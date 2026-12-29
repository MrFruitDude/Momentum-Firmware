@ Main firmware build of targets/f7/platform_specific/cxx_virtual_stub.c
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
	.file	"cxx_virtual_stub.c"
	.text
	.section	.rodata.__cxa_pure_virtual.str1.1,"aMS",%progbits,1
.LC0:
	.ascii	"C++ pure virtual call\000"
	.section	.text.__cxa_pure_virtual,"ax",%progbits
	.align	1
	.global	__cxa_pure_virtual
	.syntax unified
	.thumb
	.thumb_func
	.type	__cxa_pure_virtual, %function
__cxa_pure_virtual:
	@ Volatile: function does not return.
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, lr}
	ldr	ip, .L2
	.syntax unified
	sukima7:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L3:
	.align	2
.L2:
	.word	.LC0
	.size	__cxa_pure_virtual, .-__cxa_pure_virtual
