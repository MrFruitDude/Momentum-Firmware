@ Main firmware build of lib/ibutton/protocols/misc/protocol_group_misc_defs.c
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
	.file	"protocol_group_misc_defs.c"
	.text
	.global	ibutton_protocols_misc
	.section	.rodata.ibutton_protocols_misc,"a"
	.align	2
	.type	ibutton_protocols_misc, %object
	.size	ibutton_protocols_misc, 8
ibutton_protocols_misc:
	.word	ibutton_protocol_misc_cyfral
	.word	ibutton_protocol_misc_metakom
