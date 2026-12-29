@ Main firmware build of lib/lfrfid/protocols/lfrfid_protocols.c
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
	.file	"lfrfid_protocols.c"
	.text
	.global	lfrfid_protocols
	.section	.rodata.lfrfid_protocols,"a"
	.align	2
	.type	lfrfid_protocols, %object
	.size	lfrfid_protocols, 104
lfrfid_protocols:
	.word	protocol_em4100
	.word	protocol_em4100_32
	.word	protocol_em4100_16
	.word	protocol_electra
	.word	protocol_h10301
	.word	protocol_idteck
	.word	protocol_indala26
	.word	protocol_indala224
	.word	protocol_io_prox_xsf
	.word	protocol_awid
	.word	protocol_fdx_a
	.word	protocol_fdx_b
	.word	protocol_hid_generic
	.word	protocol_hid_ex_generic
	.word	protocol_pyramid
	.word	protocol_viking
	.word	protocol_jablotron
	.word	protocol_paradox
	.word	protocol_pac_stanley
	.word	protocol_keri
	.word	protocol_gallagher
	.word	protocol_nexwatch
	.word	protocol_securakey
	.word	protocol_gproxii
	.word	protocol_noralsy
	.word	protocol_insta_fob
