@ Main firmware build of lib/ibutton/protocols/dallas/protocol_group_dallas_defs.c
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
	.file	"protocol_group_dallas_defs.c"
	.text
	.global	ibutton_protocols_dallas
	.section	.rodata.ibutton_protocols_dallas,"a"
	.align	2
	.type	ibutton_protocols_dallas, %object
	.size	ibutton_protocols_dallas, 24
ibutton_protocols_dallas:
	.word	ibutton_protocol_ds1990
	.word	ibutton_protocol_ds1992
	.word	ibutton_protocol_ds1996
	.word	ibutton_protocol_ds1971
	.word	ibutton_protocol_ds1420
	.word	ibutton_protocol_ds_generic
