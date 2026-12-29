@ Main firmware build of applications/main/evil_portal/scenes/evil_portal_scene.c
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
	.file	"evil_portal_scene.c"
	.text
	.global	evil_portal_scene_handlers
	.section	.rodata.evil_portal_scene_handlers,"a"
	.align	2
	.type	evil_portal_scene_handlers, %object
	.size	evil_portal_scene_handlers, 16
evil_portal_scene_handlers:
	.word	evil_portal_scene_on_enter_handlers
	.word	evil_portal_scene_on_event_handlers
	.word	evil_portal_scene_on_exit_handlers
	.word	5
	.global	evil_portal_scene_on_exit_handlers
	.section	.rodata.evil_portal_scene_on_exit_handlers,"a"
	.align	2
	.type	evil_portal_scene_on_exit_handlers, %object
	.size	evil_portal_scene_on_exit_handlers, 20
evil_portal_scene_on_exit_handlers:
	.word	evil_portal_scene_start_on_exit
	.word	evil_portal_scene_console_output_on_exit
	.word	evil_portal_scene_rename_on_exit
	.word	evil_portal_scene_select_html_on_exit
	.word	evil_portal_scene_select_network_on_exit
	.global	evil_portal_scene_on_event_handlers
	.section	.rodata.evil_portal_scene_on_event_handlers,"a"
	.align	2
	.type	evil_portal_scene_on_event_handlers, %object
	.size	evil_portal_scene_on_event_handlers, 20
evil_portal_scene_on_event_handlers:
	.word	evil_portal_scene_start_on_event
	.word	evil_portal_scene_console_output_on_event
	.word	evil_portal_scene_rename_on_event
	.word	evil_portal_scene_select_html_on_event
	.word	evil_portal_scene_select_network_on_event
	.global	evil_portal_scene_on_enter_handlers
	.section	.rodata.evil_portal_scene_on_enter_handlers,"a"
	.align	2
	.type	evil_portal_scene_on_enter_handlers, %object
	.size	evil_portal_scene_on_enter_handlers, 20
evil_portal_scene_on_enter_handlers:
	.word	evil_portal_scene_start_on_enter
	.word	evil_portal_scene_console_output_on_enter
	.word	evil_portal_scene_rename_on_enter
	.word	evil_portal_scene_select_html_on_enter
	.word	evil_portal_scene_select_network_on_enter
