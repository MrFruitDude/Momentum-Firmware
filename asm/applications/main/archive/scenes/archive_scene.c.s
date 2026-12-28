@ Main firmware build of applications/main/archive/scenes/archive_scene.c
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
	.file	"archive_scene.c"
	.text
	.global	archive_scene_handlers
	.section	.rodata.archive_scene_handlers,"a"
	.align	2
	.type	archive_scene_handlers, %object
	.size	archive_scene_handlers, 16
archive_scene_handlers:
	.word	archive_on_enter_handlers
	.word	archive_on_event_handlers
	.word	archive_on_exit_handlers
	.word	6
	.global	archive_on_exit_handlers
	.section	.rodata.archive_on_exit_handlers,"a"
	.align	2
	.type	archive_on_exit_handlers, %object
	.size	archive_on_exit_handlers, 24
archive_on_exit_handlers:
	.word	archive_scene_browser_on_exit
	.word	archive_scene_new_dir_on_exit
	.word	archive_scene_rename_on_exit
	.word	archive_scene_delete_on_exit
	.word	archive_scene_search_on_exit
	.word	archive_scene_info_on_exit
	.global	archive_on_event_handlers
	.section	.rodata.archive_on_event_handlers,"a"
	.align	2
	.type	archive_on_event_handlers, %object
	.size	archive_on_event_handlers, 24
archive_on_event_handlers:
	.word	archive_scene_browser_on_event
	.word	archive_scene_new_dir_on_event
	.word	archive_scene_rename_on_event
	.word	archive_scene_delete_on_event
	.word	archive_scene_search_on_event
	.word	archive_scene_info_on_event
	.global	archive_on_enter_handlers
	.section	.rodata.archive_on_enter_handlers,"a"
	.align	2
	.type	archive_on_enter_handlers, %object
	.size	archive_on_enter_handlers, 24
archive_on_enter_handlers:
	.word	archive_scene_browser_on_enter
	.word	archive_scene_new_dir_on_enter
	.word	archive_scene_rename_on_enter
	.word	archive_scene_delete_on_enter
	.word	archive_scene_search_on_enter
	.word	archive_scene_info_on_enter
