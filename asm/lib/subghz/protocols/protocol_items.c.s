@ Main firmware build of lib/subghz/protocols/protocol_items.c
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
	.file	"protocol_items.c"
	.text
	.global	subghz_protocol_registry
	.section	.rodata.subghz_protocol_registry,"a"
	.align	2
	.type	subghz_protocol_registry, %object
	.size	subghz_protocol_registry, 8
subghz_protocol_registry:
	.word	subghz_protocol_registry_items
	.word	58
	.global	subghz_protocol_registry_items
	.section	.rodata.subghz_protocol_registry_items,"a"
	.align	2
	.type	subghz_protocol_registry_items, %object
	.size	subghz_protocol_registry_items, 232
subghz_protocol_registry_items:
	.word	subghz_protocol_gate_tx
	.word	subghz_protocol_keeloq
	.word	subghz_protocol_nice_flo
	.word	subghz_protocol_came
	.word	subghz_protocol_faac_slh
	.word	subghz_protocol_nice_flor_s
	.word	subghz_protocol_came_twee
	.word	subghz_protocol_came_atomo
	.word	subghz_protocol_nero_sketch
	.word	subghz_protocol_ido
	.word	subghz_protocol_hormann
	.word	subghz_protocol_nero_radio
	.word	subghz_protocol_somfy_telis
	.word	subghz_protocol_somfy_keytis
	.word	subghz_protocol_princeton
	.word	subghz_protocol_raw
	.word	subghz_protocol_linear
	.word	subghz_protocol_secplus_v2
	.word	subghz_protocol_secplus_v1
	.word	subghz_protocol_megacode
	.word	subghz_protocol_holtek
	.word	subghz_protocol_chamb_code
	.word	subghz_protocol_power_smart
	.word	subghz_protocol_marantec
	.word	subghz_protocol_bett
	.word	subghz_protocol_doitrand
	.word	subghz_protocol_phoenix_v2
	.word	subghz_protocol_honeywell
	.word	subghz_protocol_honeywell_wdb
	.word	subghz_protocol_magellan
	.word	subghz_protocol_intertechno_v3
	.word	subghz_protocol_clemsa
	.word	subghz_protocol_ansonic
	.word	subghz_protocol_smc5326
	.word	subghz_protocol_holtek_th12x
	.word	subghz_protocol_linear_delta3
	.word	subghz_protocol_dooya
	.word	subghz_protocol_alutech_at_4n
	.word	subghz_protocol_kinggates_stylo_4k
	.word	subghz_protocol_bin_raw
	.word	subghz_protocol_mastercode
	.word	subghz_protocol_legrand
	.word	subghz_protocol_dickert_mahs
	.word	subghz_protocol_gangqi
	.word	subghz_protocol_marantec24
	.word	subghz_protocol_hollarm
	.word	subghz_protocol_hay21
	.word	subghz_protocol_revers_rb2
	.word	subghz_protocol_feron
	.word	subghz_protocol_roger
	.word	subghz_protocol_elplast
	.word	subghz_protocol_treadmill37
	.word	subghz_protocol_beninca_arc
	.word	subghz_protocol_jarolift
	.word	subghz_protocol_ditec_gol4
	.word	subghz_protocol_keyfinder
	.word	subghz_protocol_nord_ice
	.word	subghz_protocol_allstar_firefly
