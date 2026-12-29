@ Main firmware build of targets/f7/furi_hal/furi_hal_power_config.c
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
	.file	"furi_hal_power_config.c"
	.text
	.global	furi_hal_power_gauge_data_memory
	.section	.rodata.furi_hal_power_gauge_data_memory,"a"
	.align	2
	.type	furi_hal_power_gauge_data_memory, %object
	.size	furi_hal_power_gauge_data_memory, 216
furi_hal_power_gauge_data_memory:
	.short	10
	.short	-28005
	.word	furi_hal_power_gauge_data_memory_gauging_config
	.short	3
	.short	-28003
	.short	2100
	.space	2
	.short	3
	.short	-28001
	.short	2100
	.space	2
	.short	3
	.short	-27997
	.short	3679
	.space	2
	.short	3
	.short	-27991
	.short	430
	.space	2
	.short	3
	.short	-27989
	.short	334
	.space	2
	.short	3
	.short	-27987
	.short	4626
	.space	2
	.short	3
	.short	-27985
	.short	408
	.space	2
	.short	2
	.short	-27983
	.byte	11
	.space	3
	.short	2
	.short	-27982
	.byte	0
	.space	3
	.short	3
	.short	-27971
	.short	4044
	.space	2
	.short	3
	.short	-27969
	.short	3905
	.space	2
	.short	3
	.short	-27967
	.short	3807
	.space	2
	.short	3
	.short	-27965
	.short	3718
	.space	2
	.short	3
	.short	-27963
	.short	3642
	.space	2
	.short	3
	.short	-27961
	.short	3585
	.space	2
	.short	3
	.short	-27959
	.short	3546
	.space	2
	.short	3
	.short	-27957
	.short	3514
	.space	2
	.short	3
	.short	-27955
	.short	3477
	.space	2
	.short	3
	.short	-27953
	.short	3411
	.space	2
	.short	3
	.short	-27951
	.short	3299
	.space	2
	.short	3
	.short	-27980
	.short	3300
	.space	2
	.short	3
	.short	-27977
	.short	3321
	.space	2
	.short	3
	.short	-27974
	.short	3355
	.space	2
	.short	2
	.short	-28194
	.byte	1
	.space	3
	.short	6
	.short	-28137
	.short	1
	.space	2
	.short	0
	.space	6
	.global	furi_hal_power_gauge_data_memory_gauging_config
	.section	.rodata.furi_hal_power_gauge_data_memory_gauging_config,"a"
	.type	furi_hal_power_gauge_data_memory_gauging_config, %object
	.size	furi_hal_power_gauge_data_memory_gauging_config, 2
furi_hal_power_gauge_data_memory_gauging_config:
	.byte	49
	.byte	13
