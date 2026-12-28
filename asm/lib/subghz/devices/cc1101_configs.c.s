@ Main firmware build of lib/subghz/devices/cc1101_configs.c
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
	.file	"cc1101_configs.c"
	.text
	.global	subghz_device_cc1101_preset_gfsk_9_99kb_async_regs
	.section	.rodata.subghz_device_cc1101_preset_gfsk_9_99kb_async_regs,"a"
	.type	subghz_device_cc1101_preset_gfsk_9_99kb_async_regs, %object
	.size	subghz_device_cc1101_preset_gfsk_9_99kb_async_regs, 46
subghz_device_cc1101_preset_gfsk_9_99kb_async_regs:
	.ascii	"\002\006\003G\010\005\013\006\004F\005L\011\000\006"
	.ascii	"\000\020\310\021\223\022\022\0254\030\030\031\026\033"
	.ascii	"C\034@\035\221 \373\000\000\300\000\000\000\000\000"
	.ascii	"\000\000"
	.global	subghz_device_cc1101_preset_msk_99_97kb_async_regs
	.section	.rodata.subghz_device_cc1101_preset_msk_99_97kb_async_regs,"a"
	.type	subghz_device_cc1101_preset_msk_99_97kb_async_regs, %object
	.size	subghz_device_cc1101_preset_msk_99_97kb_async_regs, 60
subghz_device_cc1101_preset_msk_99_97kb_async_regs:
	.ascii	"\002\006\003\007\004F\005L\011\000\006\000\012\000\010"
	.ascii	"\005\014#\013\006\024\370\023\"\022r\021\370\020[\025"
	.ascii	"G\030\030\031\026\035\262\034\000\033\307\"\020!V\032"
	.ascii	"\034)Y\000\000\300\000\000\000\000\000\000\000"
	.global	subghz_device_cc1101_preset_2fsk_dev47_6khz_async_regs
	.section	.rodata.subghz_device_cc1101_preset_2fsk_dev47_6khz_async_regs,"a"
	.type	subghz_device_cc1101_preset_2fsk_dev47_6khz_async_regs, %object
	.size	subghz_device_cc1101_preset_2fsk_dev47_6khz_async_regs, 46
subghz_device_cc1101_preset_2fsk_dev47_6khz_async_regs:
	.ascii	"\002\015\013\006\0102\007\004\024\000\023\002\022\004"
	.ascii	"\021\203\020g\025G\030\030\031\026\035\221\034\000\033"
	.ascii	"\007 \373\"\020!V\000\000\300\000\000\000\000\000\000"
	.ascii	"\000"
	.global	subghz_device_cc1101_preset_2fsk_dev12khz_async_regs
	.section	.rodata.subghz_device_cc1101_preset_2fsk_dev12khz_async_regs,"a"
	.type	subghz_device_cc1101_preset_2fsk_dev12khz_async_regs, %object
	.size	subghz_device_cc1101_preset_2fsk_dev12khz_async_regs, 46
subghz_device_cc1101_preset_2fsk_dev12khz_async_regs:
	.ascii	"\002\015\013\006\0102\007\004\024\000\023\002\022\004"
	.ascii	"\021\203\020g\0250\030\030\031\026\035\221\034\000\033"
	.ascii	"\007 \373\"\020!V\000\000\300\000\000\000\000\000\000"
	.ascii	"\000"
	.global	subghz_device_cc1101_preset_2fsk_dev2_38khz_async_regs
	.section	.rodata.subghz_device_cc1101_preset_2fsk_dev2_38khz_async_regs,"a"
	.type	subghz_device_cc1101_preset_2fsk_dev2_38khz_async_regs, %object
	.size	subghz_device_cc1101_preset_2fsk_dev2_38khz_async_regs, 46
subghz_device_cc1101_preset_2fsk_dev2_38khz_async_regs:
	.ascii	"\002\015\013\006\0102\007\004\024\000\023\002\022\004"
	.ascii	"\021\203\020g\025\004\030\030\031\026\035\221\034\000"
	.ascii	"\033\007 \373\"\020!V\000\000\300\000\000\000\000\000"
	.ascii	"\000\000"
	.global	subghz_device_cc1101_preset_ook_650khz_async_regs
	.section	.rodata.subghz_device_cc1101_preset_ook_650khz_async_regs,"a"
	.type	subghz_device_cc1101_preset_ook_650khz_async_regs, %object
	.size	subghz_device_cc1101_preset_ook_650khz_async_regs, 44
subghz_device_cc1101_preset_ook_650khz_async_regs:
	.ascii	"\002\015\003\007\0102\013\006\024\000\023\000\0220\021"
	.ascii	"2\020\027\030\030\031\030\035\221\034\000\033\007 \373"
	.ascii	"\"\021!\266\000\000\000\300\000\000\000\000\000\000"
	.global	subghz_device_cc1101_preset_ook_270khz_async_regs
	.section	.rodata.subghz_device_cc1101_preset_ook_270khz_async_regs,"a"
	.type	subghz_device_cc1101_preset_ook_270khz_async_regs, %object
	.size	subghz_device_cc1101_preset_ook_270khz_async_regs, 44
subghz_device_cc1101_preset_ook_270khz_async_regs:
	.ascii	"\002\015\003G\0102\013\006\024\000\023\000\0220\021"
	.ascii	"2\020g\030\030\031\030\035@\034\000\033\003 \373\"\021"
	.ascii	"!\266\000\000\000\300\000\000\000\000\000\000"
