@ Main firmware build of lib/stm32wb_copro/wpan/ble/core/template/osal.c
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
	.file	"osal.c"
	.text
	.section	.text.Osal_MemCpy,"ax",%progbits
	.align	1
	.global	Osal_MemCpy
	.syntax unified
	.thumb
	.thumb_func
	.type	Osal_MemCpy, %function
Osal_MemCpy:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	b	memcpy
	.size	Osal_MemCpy, .-Osal_MemCpy
	.section	.text.Osal_MemSet,"ax",%progbits
	.align	1
	.global	Osal_MemSet
	.syntax unified
	.thumb
	.thumb_func
	.type	Osal_MemSet, %function
Osal_MemSet:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	b	memset
	.size	Osal_MemSet, .-Osal_MemSet
	.section	.text.Osal_MemCmp,"ax",%progbits
	.align	1
	.global	Osal_MemCmp
	.syntax unified
	.thumb
	.thumb_func
	.type	Osal_MemCmp, %function
Osal_MemCmp:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	b	memcmp
	.size	Osal_MemCmp, .-Osal_MemCmp
