@ Main firmware build of applications/system/updater/scenes/updater_scene.c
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
	.file	"updater_scene.c"
	.text
	.global	updater_scene_handlers
	.section	.rodata.updater_scene_handlers,"a"
	.align	2
	.type	updater_scene_handlers, %object
	.size	updater_scene_handlers, 16
updater_scene_handlers:
	.word	updater_on_enter_handlers
	.word	updater_on_event_handlers
	.word	updater_on_exit_handlers
	.word	3
	.global	updater_on_exit_handlers
	.section	.rodata.updater_on_exit_handlers,"a"
	.align	2
	.type	updater_on_exit_handlers, %object
	.size	updater_on_exit_handlers, 12
updater_on_exit_handlers:
	.word	updater_scene_main_on_exit
	.word	updater_scene_loadcfg_on_exit
	.word	updater_scene_error_on_exit
	.global	updater_on_event_handlers
	.section	.rodata.updater_on_event_handlers,"a"
	.align	2
	.type	updater_on_event_handlers, %object
	.size	updater_on_event_handlers, 12
updater_on_event_handlers:
	.word	updater_scene_main_on_event
	.word	updater_scene_loadcfg_on_event
	.word	updater_scene_error_on_event
	.global	updater_on_enter_handlers
	.section	.rodata.updater_on_enter_handlers,"a"
	.align	2
	.type	updater_on_enter_handlers, %object
	.size	updater_on_enter_handlers, 12
updater_on_enter_handlers:
	.word	updater_scene_main_on_enter
	.word	updater_scene_loadcfg_on_enter
	.word	updater_scene_error_on_enter
