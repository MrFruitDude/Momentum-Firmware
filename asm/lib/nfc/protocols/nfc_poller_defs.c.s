@ Main firmware build of lib/nfc/protocols/nfc_poller_defs.c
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
	.file	"nfc_poller_defs.c"
	.text
	.global	nfc_pollers_api
	.section	.rodata.nfc_pollers_api,"a"
	.align	2
	.type	nfc_pollers_api, %object
	.size	nfc_pollers_api, 60
nfc_pollers_api:
	.word	nfc_poller_iso14443_3a
	.word	nfc_poller_iso14443_3b
	.word	nfc_poller_iso14443_4a
	.word	nfc_poller_iso14443_4b
	.word	nfc_poller_iso15693_3
	.word	nfc_poller_felica
	.word	mf_ultralight_poller
	.word	mf_classic_poller
	.word	mf_plus_poller
	.word	mf_desfire_poller
	.word	nfc_poller_slix
	.word	nfc_poller_st25tb
	.word	ntag4xx_poller
	.word	type_4_tag_poller
	.word	emv_poller
