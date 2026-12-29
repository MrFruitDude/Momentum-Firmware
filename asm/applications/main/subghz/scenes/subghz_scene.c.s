@ Main firmware build of applications/main/subghz/scenes/subghz_scene.c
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
	.file	"subghz_scene.c"
	.text
	.global	subghz_scene_handlers
	.section	.rodata.subghz_scene_handlers,"a"
	.align	2
	.type	subghz_scene_handlers, %object
	.size	subghz_scene_handlers, 16
subghz_scene_handlers:
	.word	subghz_on_enter_handlers
	.word	subghz_on_event_handlers
	.word	subghz_on_exit_handlers
	.word	23
	.global	subghz_on_exit_handlers
	.section	.rodata.subghz_on_exit_handlers,"a"
	.align	2
	.type	subghz_on_exit_handlers, %object
	.size	subghz_on_exit_handlers, 92
subghz_on_exit_handlers:
	.word	subghz_scene_start_on_exit
	.word	subghz_scene_receiver_on_exit
	.word	subghz_scene_receiver_config_on_exit
	.word	subghz_scene_receiver_info_on_exit
	.word	subghz_scene_saved_on_exit
	.word	subghz_scene_transmitter_on_exit
	.word	subghz_scene_saved_menu_on_exit
	.word	subghz_scene_delete_on_exit
	.word	subghz_scene_delete_success_on_exit
	.word	subghz_scene_frequency_analyzer_on_exit
	.word	subghz_scene_radio_settings_on_exit
	.word	subghz_scene_read_raw_on_exit
	.word	subghz_scene_more_raw_on_exit
	.word	subghz_scene_decode_raw_on_exit
	.word	subghz_scene_delete_raw_on_exit
	.word	subghz_scene_need_saving_on_exit
	.word	subghz_scene_rpc_on_exit
	.word	subghz_scene_show_gps_on_exit
	.word	subghz_scene_signal_settings_on_exit
	.word	subghz_scene_save_name_on_exit
	.word	subghz_scene_save_success_on_exit
	.word	subghz_scene_show_error_on_exit
	.word	subghz_scene_show_error_sub_on_exit
	.global	subghz_on_event_handlers
	.section	.rodata.subghz_on_event_handlers,"a"
	.align	2
	.type	subghz_on_event_handlers, %object
	.size	subghz_on_event_handlers, 92
subghz_on_event_handlers:
	.word	subghz_scene_start_on_event
	.word	subghz_scene_receiver_on_event
	.word	subghz_scene_receiver_config_on_event
	.word	subghz_scene_receiver_info_on_event
	.word	subghz_scene_saved_on_event
	.word	subghz_scene_transmitter_on_event
	.word	subghz_scene_saved_menu_on_event
	.word	subghz_scene_delete_on_event
	.word	subghz_scene_delete_success_on_event
	.word	subghz_scene_frequency_analyzer_on_event
	.word	subghz_scene_radio_settings_on_event
	.word	subghz_scene_read_raw_on_event
	.word	subghz_scene_more_raw_on_event
	.word	subghz_scene_decode_raw_on_event
	.word	subghz_scene_delete_raw_on_event
	.word	subghz_scene_need_saving_on_event
	.word	subghz_scene_rpc_on_event
	.word	subghz_scene_show_gps_on_event
	.word	subghz_scene_signal_settings_on_event
	.word	subghz_scene_save_name_on_event
	.word	subghz_scene_save_success_on_event
	.word	subghz_scene_show_error_on_event
	.word	subghz_scene_show_error_sub_on_event
	.global	subghz_on_enter_handlers
	.section	.rodata.subghz_on_enter_handlers,"a"
	.align	2
	.type	subghz_on_enter_handlers, %object
	.size	subghz_on_enter_handlers, 92
subghz_on_enter_handlers:
	.word	subghz_scene_start_on_enter
	.word	subghz_scene_receiver_on_enter
	.word	subghz_scene_receiver_config_on_enter
	.word	subghz_scene_receiver_info_on_enter
	.word	subghz_scene_saved_on_enter
	.word	subghz_scene_transmitter_on_enter
	.word	subghz_scene_saved_menu_on_enter
	.word	subghz_scene_delete_on_enter
	.word	subghz_scene_delete_success_on_enter
	.word	subghz_scene_frequency_analyzer_on_enter
	.word	subghz_scene_radio_settings_on_enter
	.word	subghz_scene_read_raw_on_enter
	.word	subghz_scene_more_raw_on_enter
	.word	subghz_scene_decode_raw_on_enter
	.word	subghz_scene_delete_raw_on_enter
	.word	subghz_scene_need_saving_on_enter
	.word	subghz_scene_rpc_on_enter
	.word	subghz_scene_show_gps_on_enter
	.word	subghz_scene_signal_settings_on_enter
	.word	subghz_scene_save_name_on_enter
	.word	subghz_scene_save_success_on_enter
	.word	subghz_scene_show_error_on_enter
	.word	subghz_scene_show_error_sub_on_enter
