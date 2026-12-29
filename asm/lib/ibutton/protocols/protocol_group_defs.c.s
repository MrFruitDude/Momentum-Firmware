@ Main firmware build of lib/ibutton/protocols/protocol_group_defs.c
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
	.file	"protocol_group_defs.c"
	.text
	.global	ibutton_protocol_groups
	.section	.rodata.ibutton_protocol_groups,"a"
	.align	2
	.type	ibutton_protocol_groups, %object
	.size	ibutton_protocol_groups, 8
ibutton_protocol_groups:
	.word	ibutton_protocol_group_dallas
	.word	ibutton_protocol_group_misc
