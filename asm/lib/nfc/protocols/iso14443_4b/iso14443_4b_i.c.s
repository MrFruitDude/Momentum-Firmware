@ Main firmware build of lib/nfc/protocols/iso14443_4b/iso14443_4b_i.c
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
	.file	"iso14443_4b_i.c"
	.text
	.section	.text.iso14443_4b_process_error,"ax",%progbits
	.align	1
	.global	iso14443_4b_process_error
	.syntax unified
	.thumb
	.thumb_func
	.type	iso14443_4b_process_error, %function
iso14443_4b_process_error:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	cmp	r0, #7
	itte	ls
	ldrls	r3, .L4
	ldrbls	r0, [r3, r0]	@ zero_extendqisi2
	movhi	r0, #2
	bx	lr
.L5:
	.align	2
.L4:
	.word	CSWTCH.1
	.size	iso14443_4b_process_error, .-iso14443_4b_process_error
	.section	.rodata.CSWTCH.1,"a"
	.type	CSWTCH.1, %object
	.size	CSWTCH.1, 8
CSWTCH.1:
	.byte	0
	.byte	1
	.byte	2
	.byte	2
	.byte	2
	.byte	2
	.byte	2
	.byte	3
