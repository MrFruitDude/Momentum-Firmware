@ Main firmware build of applications/services/desktop/scenes/desktop_scene.c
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
	.file	"desktop_scene.c"
	.text
	.global	desktop_scene_handlers
	.section	.rodata.desktop_scene_handlers,"a"
	.align	2
	.type	desktop_scene_handlers, %object
	.size	desktop_scene_handlers, 16
desktop_scene_handlers:
	.word	desktop_on_enter_handlers
	.word	desktop_on_event_handlers
	.word	desktop_on_exit_handlers
	.word	9
	.global	desktop_on_exit_handlers
	.section	.rodata.desktop_on_exit_handlers,"a"
	.align	2
	.type	desktop_on_exit_handlers, %object
	.size	desktop_on_exit_handlers, 36
desktop_on_exit_handlers:
	.word	desktop_scene_main_on_exit
	.word	desktop_scene_lock_menu_on_exit
	.word	desktop_scene_hw_mismatch_on_exit
	.word	desktop_scene_fault_on_exit
	.word	desktop_scene_locked_on_exit
	.word	desktop_scene_pin_input_on_exit
	.word	desktop_scene_pin_timeout_on_exit
	.word	desktop_scene_slideshow_on_exit
	.word	desktop_scene_secure_enclave_on_exit
	.global	desktop_on_event_handlers
	.section	.rodata.desktop_on_event_handlers,"a"
	.align	2
	.type	desktop_on_event_handlers, %object
	.size	desktop_on_event_handlers, 36
desktop_on_event_handlers:
	.word	desktop_scene_main_on_event
	.word	desktop_scene_lock_menu_on_event
	.word	desktop_scene_hw_mismatch_on_event
	.word	desktop_scene_fault_on_event
	.word	desktop_scene_locked_on_event
	.word	desktop_scene_pin_input_on_event
	.word	desktop_scene_pin_timeout_on_event
	.word	desktop_scene_slideshow_on_event
	.word	desktop_scene_secure_enclave_on_event
	.global	desktop_on_enter_handlers
	.section	.rodata.desktop_on_enter_handlers,"a"
	.align	2
	.type	desktop_on_enter_handlers, %object
	.size	desktop_on_enter_handlers, 36
desktop_on_enter_handlers:
	.word	desktop_scene_main_on_enter
	.word	desktop_scene_lock_menu_on_enter
	.word	desktop_scene_hw_mismatch_on_enter
	.word	desktop_scene_fault_on_enter
	.word	desktop_scene_locked_on_enter
	.word	desktop_scene_pin_input_on_enter
	.word	desktop_scene_pin_timeout_on_enter
	.word	desktop_scene_slideshow_on_enter
	.word	desktop_scene_secure_enclave_on_enter
