@ Main firmware build of lib/nfc/protocols/nfc_device_defs.c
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
	.file	"nfc_device_defs.c"
	.text
	.global	nfc_devices
	.section	.rodata.nfc_devices,"a"
	.align	2
	.type	nfc_devices, %object
	.size	nfc_devices, 60
nfc_devices:
	.word	nfc_device_iso14443_3a
	.word	nfc_device_iso14443_3b
	.word	nfc_device_iso14443_4a
	.word	nfc_device_iso14443_4b
	.word	nfc_device_iso15693_3
	.word	nfc_device_felica
	.word	nfc_device_mf_ultralight
	.word	nfc_device_mf_classic
	.word	nfc_device_mf_plus
	.word	nfc_device_mf_desfire
	.word	nfc_device_slix
	.word	nfc_device_st25tb
	.word	nfc_device_ntag4xx
	.word	nfc_device_type_4_tag
	.word	nfc_device_emv
