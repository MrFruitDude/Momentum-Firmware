@ Main firmware build of applications/services/notification/notification_messages.c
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
	.file	"notification_messages.c"
	.text
	.global	sequence_empty
	.section	.rodata.sequence_empty,"a"
	.align	2
	.type	sequence_empty, %object
	.size	sequence_empty, 4
sequence_empty:
	.space	4
	.global	sequence_lcd_contrast_update
	.section	.rodata.sequence_lcd_contrast_update,"a"
	.align	2
	.type	sequence_lcd_contrast_update, %object
	.size	sequence_lcd_contrast_update, 8
sequence_lcd_contrast_update:
	.word	message_lcd_contrast_update
	.word	0
	.global	sequence_audiovisual_alert
	.section	.rodata.sequence_audiovisual_alert,"a"
	.align	2
	.type	sequence_audiovisual_alert, %object
	.size	sequence_audiovisual_alert, 100
sequence_audiovisual_alert:
	.word	message_force_speaker_volume_setting_1f
	.word	message_force_vibro_setting_on
	.word	message_force_display_brightness_setting_1f
	.word	message_vibro_on
	.word	message_display_backlight_on
	.word	message_note_c7
	.word	message_delay_250
	.word	message_display_backlight_off
	.word	message_note_c4
	.word	message_delay_250
	.word	message_display_backlight_on
	.word	message_note_c7
	.word	message_delay_250
	.word	message_display_backlight_off
	.word	message_note_c4
	.word	message_delay_250
	.word	message_display_backlight_on
	.word	message_note_c7
	.word	message_delay_250
	.word	message_display_backlight_off
	.word	message_note_c4
	.word	message_delay_250
	.word	message_sound_off
	.word	message_vibro_off
	.word	0
	.global	sequence_error
	.section	.rodata.sequence_error,"a"
	.align	2
	.type	sequence_error, %object
	.size	sequence_error, 56
sequence_error:
	.word	message_display_backlight_on
	.word	message_red_255
	.word	message_vibro_on
	.word	message_note_c5
	.word	message_delay_100
	.word	message_vibro_off
	.word	message_sound_off
	.word	message_delay_100
	.word	message_vibro_on
	.word	message_note_c5
	.word	message_delay_100
	.word	message_vibro_off
	.word	message_sound_off
	.word	0
	.global	sequence_semi_success
	.section	.rodata.sequence_semi_success,"a"
	.align	2
	.type	sequence_semi_success, %object
	.size	sequence_semi_success, 60
sequence_semi_success:
	.word	message_display_backlight_on
	.word	message_green_255
	.word	message_vibro_on
	.word	message_note_c4
	.word	message_delay_50
	.word	message_note_e4
	.word	message_delay_50
	.word	message_note_g4
	.word	message_delay_50
	.word	message_sound_off
	.word	message_delay_50
	.word	message_note_c5
	.word	message_delay_50
	.word	message_sound_off
	.word	0
	.global	sequence_success
	.section	.rodata.sequence_success,"a"
	.align	2
	.type	sequence_success, %object
	.size	sequence_success, 56
sequence_success:
	.word	message_display_backlight_on
	.word	message_green_255
	.word	message_vibro_on
	.word	message_note_c5
	.word	message_delay_50
	.word	message_vibro_off
	.word	message_note_e5
	.word	message_delay_50
	.word	message_note_g5
	.word	message_delay_50
	.word	message_note_c6
	.word	message_delay_50
	.word	message_sound_off
	.word	0
	.global	sequence_double_vibro
	.section	.rodata.sequence_double_vibro,"a"
	.align	2
	.type	sequence_double_vibro, %object
	.size	sequence_double_vibro, 32
sequence_double_vibro:
	.word	message_vibro_on
	.word	message_delay_100
	.word	message_vibro_off
	.word	message_delay_100
	.word	message_vibro_on
	.word	message_delay_100
	.word	message_vibro_off
	.word	0
	.global	sequence_single_vibro
	.section	.rodata.sequence_single_vibro,"a"
	.align	2
	.type	sequence_single_vibro, %object
	.size	sequence_single_vibro, 16
sequence_single_vibro:
	.word	message_vibro_on
	.word	message_delay_100
	.word	message_vibro_off
	.word	0
	.global	sequence_blink_stop
	.section	.rodata.sequence_blink_stop,"a"
	.align	2
	.type	sequence_blink_stop, %object
	.size	sequence_blink_stop, 8
sequence_blink_stop:
	.word	message_blink_stop
	.word	0
	.global	sequence_blink_start_magenta
	.section	.rodata.sequence_blink_start_magenta,"a"
	.align	2
	.type	sequence_blink_start_magenta, %object
	.size	sequence_blink_start_magenta, 16
sequence_blink_start_magenta:
	.word	message_blink_start_10
	.word	message_blink_set_color_magenta
	.word	message_do_not_reset
	.word	0
	.global	sequence_blink_start_cyan
	.section	.rodata.sequence_blink_start_cyan,"a"
	.align	2
	.type	sequence_blink_start_cyan, %object
	.size	sequence_blink_start_cyan, 16
sequence_blink_start_cyan:
	.word	message_blink_start_10
	.word	message_blink_set_color_cyan
	.word	message_do_not_reset
	.word	0
	.global	sequence_blink_start_yellow
	.section	.rodata.sequence_blink_start_yellow,"a"
	.align	2
	.type	sequence_blink_start_yellow, %object
	.size	sequence_blink_start_yellow, 16
sequence_blink_start_yellow:
	.word	message_blink_start_10
	.word	message_blink_set_color_yellow
	.word	message_do_not_reset
	.word	0
	.global	sequence_blink_start_green
	.section	.rodata.sequence_blink_start_green,"a"
	.align	2
	.type	sequence_blink_start_green, %object
	.size	sequence_blink_start_green, 16
sequence_blink_start_green:
	.word	message_blink_start_10
	.word	message_blink_set_color_green
	.word	message_do_not_reset
	.word	0
	.global	sequence_blink_start_red
	.section	.rodata.sequence_blink_start_red,"a"
	.align	2
	.type	sequence_blink_start_red, %object
	.size	sequence_blink_start_red, 16
sequence_blink_start_red:
	.word	message_blink_start_10
	.word	message_blink_set_color_red
	.word	message_do_not_reset
	.word	0
	.global	sequence_blink_start_blue
	.section	.rodata.sequence_blink_start_blue,"a"
	.align	2
	.type	sequence_blink_start_blue, %object
	.size	sequence_blink_start_blue, 16
sequence_blink_start_blue:
	.word	message_blink_start_10
	.word	message_blink_set_color_blue
	.word	message_do_not_reset
	.word	0
	.global	sequence_blink_white_100
	.section	.rodata.sequence_blink_white_100,"a"
	.align	2
	.type	sequence_blink_white_100, %object
	.size	sequence_blink_white_100, 20
sequence_blink_white_100:
	.word	message_red_255
	.word	message_green_255
	.word	message_blue_255
	.word	message_delay_100
	.word	0
	.global	sequence_blink_magenta_100
	.section	.rodata.sequence_blink_magenta_100,"a"
	.align	2
	.type	sequence_blink_magenta_100, %object
	.size	sequence_blink_magenta_100, 16
sequence_blink_magenta_100:
	.word	message_red_255
	.word	message_blue_255
	.word	message_delay_100
	.word	0
	.global	sequence_blink_cyan_100
	.section	.rodata.sequence_blink_cyan_100,"a"
	.align	2
	.type	sequence_blink_cyan_100, %object
	.size	sequence_blink_cyan_100, 16
sequence_blink_cyan_100:
	.word	message_green_255
	.word	message_blue_255
	.word	message_delay_100
	.word	0
	.global	sequence_blink_yellow_100
	.section	.rodata.sequence_blink_yellow_100,"a"
	.align	2
	.type	sequence_blink_yellow_100, %object
	.size	sequence_blink_yellow_100, 16
sequence_blink_yellow_100:
	.word	message_red_255
	.word	message_green_255
	.word	message_delay_100
	.word	0
	.global	sequence_blink_blue_100
	.section	.rodata.sequence_blink_blue_100,"a"
	.align	2
	.type	sequence_blink_blue_100, %object
	.size	sequence_blink_blue_100, 12
sequence_blink_blue_100:
	.word	message_blue_255
	.word	message_delay_100
	.word	0
	.global	sequence_blink_green_100
	.section	.rodata.sequence_blink_green_100,"a"
	.align	2
	.type	sequence_blink_green_100, %object
	.size	sequence_blink_green_100, 12
sequence_blink_green_100:
	.word	message_green_255
	.word	message_delay_100
	.word	0
	.global	sequence_blink_red_100
	.section	.rodata.sequence_blink_red_100,"a"
	.align	2
	.type	sequence_blink_red_100, %object
	.size	sequence_blink_red_100, 12
sequence_blink_red_100:
	.word	message_red_255
	.word	message_delay_100
	.word	0
	.global	sequence_blink_magenta_10
	.section	.rodata.sequence_blink_magenta_10,"a"
	.align	2
	.type	sequence_blink_magenta_10, %object
	.size	sequence_blink_magenta_10, 16
sequence_blink_magenta_10:
	.word	message_red_255
	.word	message_blue_255
	.word	message_delay_10
	.word	0
	.global	sequence_blink_cyan_10
	.section	.rodata.sequence_blink_cyan_10,"a"
	.align	2
	.type	sequence_blink_cyan_10, %object
	.size	sequence_blink_cyan_10, 16
sequence_blink_cyan_10:
	.word	message_green_255
	.word	message_blue_255
	.word	message_delay_10
	.word	0
	.global	sequence_blink_yellow_10
	.section	.rodata.sequence_blink_yellow_10,"a"
	.align	2
	.type	sequence_blink_yellow_10, %object
	.size	sequence_blink_yellow_10, 16
sequence_blink_yellow_10:
	.word	message_red_255
	.word	message_green_255
	.word	message_delay_10
	.word	0
	.global	sequence_blink_green_10
	.section	.rodata.sequence_blink_green_10,"a"
	.align	2
	.type	sequence_blink_green_10, %object
	.size	sequence_blink_green_10, 12
sequence_blink_green_10:
	.word	message_green_255
	.word	message_delay_10
	.word	0
	.global	sequence_blink_red_10
	.section	.rodata.sequence_blink_red_10,"a"
	.align	2
	.type	sequence_blink_red_10, %object
	.size	sequence_blink_red_10, 12
sequence_blink_red_10:
	.word	message_red_255
	.word	message_delay_10
	.word	0
	.global	sequence_blink_blue_10
	.section	.rodata.sequence_blink_blue_10,"a"
	.align	2
	.type	sequence_blink_blue_10, %object
	.size	sequence_blink_blue_10, 12
sequence_blink_blue_10:
	.word	message_blue_255
	.word	message_delay_10
	.word	0
	.global	sequence_solid_yellow
	.section	.rodata.sequence_solid_yellow,"a"
	.align	2
	.type	sequence_solid_yellow, %object
	.size	sequence_solid_yellow, 20
sequence_solid_yellow:
	.word	message_red_255
	.word	message_green_255
	.word	message_blue_0
	.word	message_do_not_reset
	.word	0
	.global	sequence_set_blue_255
	.section	.rodata.sequence_set_blue_255,"a"
	.align	2
	.type	sequence_set_blue_255, %object
	.size	sequence_set_blue_255, 12
sequence_set_blue_255:
	.word	message_blue_255
	.word	message_do_not_reset
	.word	0
	.global	sequence_set_green_255
	.section	.rodata.sequence_set_green_255,"a"
	.align	2
	.type	sequence_set_green_255, %object
	.size	sequence_set_green_255, 12
sequence_set_green_255:
	.word	message_green_255
	.word	message_do_not_reset
	.word	0
	.global	sequence_set_red_255
	.section	.rodata.sequence_set_red_255,"a"
	.align	2
	.type	sequence_set_red_255, %object
	.size	sequence_set_red_255, 12
sequence_set_red_255:
	.word	message_red_255
	.word	message_do_not_reset
	.word	0
	.global	sequence_set_only_blue_255
	.section	.rodata.sequence_set_only_blue_255,"a"
	.align	2
	.type	sequence_set_only_blue_255, %object
	.size	sequence_set_only_blue_255, 20
sequence_set_only_blue_255:
	.word	message_red_0
	.word	message_green_0
	.word	message_blue_255
	.word	message_do_not_reset
	.word	0
	.global	sequence_set_only_green_255
	.section	.rodata.sequence_set_only_green_255,"a"
	.align	2
	.type	sequence_set_only_green_255, %object
	.size	sequence_set_only_green_255, 20
sequence_set_only_green_255:
	.word	message_red_0
	.word	message_green_255
	.word	message_blue_0
	.word	message_do_not_reset
	.word	0
	.global	sequence_set_only_red_255
	.section	.rodata.sequence_set_only_red_255,"a"
	.align	2
	.type	sequence_set_only_red_255, %object
	.size	sequence_set_only_red_255, 20
sequence_set_only_red_255:
	.word	message_red_255
	.word	message_green_0
	.word	message_blue_0
	.word	message_do_not_reset
	.word	0
	.global	sequence_not_charging
	.section	.rodata.sequence_not_charging,"a"
	.align	2
	.type	sequence_not_charging, %object
	.size	sequence_not_charging, 12
sequence_not_charging:
	.word	message_red_0
	.word	message_green_0
	.word	0
	.global	sequence_charged
	.section	.rodata.sequence_charged,"a"
	.align	2
	.type	sequence_charged, %object
	.size	sequence_charged, 12
sequence_charged:
	.word	message_green_255
	.word	message_red_0
	.word	0
	.global	sequence_charging
	.section	.rodata.sequence_charging,"a"
	.align	2
	.type	sequence_charging, %object
	.size	sequence_charging, 12
sequence_charging:
	.word	message_red_255
	.word	message_green_0
	.word	0
	.global	sequence_display_backlight_off_delay_1000
	.section	.rodata.sequence_display_backlight_off_delay_1000,"a"
	.align	2
	.type	sequence_display_backlight_off_delay_1000, %object
	.size	sequence_display_backlight_off_delay_1000, 12
sequence_display_backlight_off_delay_1000:
	.word	message_delay_1000
	.word	message_display_backlight_off
	.word	0
	.global	sequence_display_backlight_enforce_auto
	.section	.rodata.sequence_display_backlight_enforce_auto,"a"
	.align	2
	.type	sequence_display_backlight_enforce_auto, %object
	.size	sequence_display_backlight_enforce_auto, 8
sequence_display_backlight_enforce_auto:
	.word	message_display_backlight_enforce_auto
	.word	0
	.global	sequence_display_backlight_enforce_on
	.section	.rodata.sequence_display_backlight_enforce_on,"a"
	.align	2
	.type	sequence_display_backlight_enforce_on, %object
	.size	sequence_display_backlight_enforce_on, 8
sequence_display_backlight_enforce_on:
	.word	message_display_backlight_enforce_on
	.word	0
	.global	sequence_display_backlight_off
	.section	.rodata.sequence_display_backlight_off,"a"
	.align	2
	.type	sequence_display_backlight_off, %object
	.size	sequence_display_backlight_off, 8
sequence_display_backlight_off:
	.word	message_display_backlight_off
	.word	0
	.global	sequence_display_backlight_on
	.section	.rodata.sequence_display_backlight_on,"a"
	.align	2
	.type	sequence_display_backlight_on, %object
	.size	sequence_display_backlight_on, 8
sequence_display_backlight_on:
	.word	message_display_backlight_on
	.word	0
	.global	sequence_set_vibro_on
	.section	.rodata.sequence_set_vibro_on,"a"
	.align	2
	.type	sequence_set_vibro_on, %object
	.size	sequence_set_vibro_on, 12
sequence_set_vibro_on:
	.word	message_vibro_on
	.word	message_do_not_reset
	.word	0
	.global	sequence_reset_vibro
	.section	.rodata.sequence_reset_vibro,"a"
	.align	2
	.type	sequence_reset_vibro, %object
	.size	sequence_reset_vibro, 8
sequence_reset_vibro:
	.word	message_vibro_off
	.word	0
	.global	sequence_reset_sound
	.section	.rodata.sequence_reset_sound,"a"
	.align	2
	.type	sequence_reset_sound, %object
	.size	sequence_reset_sound, 8
sequence_reset_sound:
	.word	message_sound_off
	.word	0
	.global	sequence_reset_display
	.section	.rodata.sequence_reset_display,"a"
	.align	2
	.type	sequence_reset_display, %object
	.size	sequence_reset_display, 8
sequence_reset_display:
	.word	message_display_backlight_off
	.word	0
	.global	sequence_reset_rgb
	.section	.rodata.sequence_reset_rgb,"a"
	.align	2
	.type	sequence_reset_rgb, %object
	.size	sequence_reset_rgb, 16
sequence_reset_rgb:
	.word	message_red_0
	.word	message_blue_0
	.word	message_green_0
	.word	0
	.global	sequence_reset_blue
	.section	.rodata.sequence_reset_blue,"a"
	.align	2
	.type	sequence_reset_blue, %object
	.size	sequence_reset_blue, 8
sequence_reset_blue:
	.word	message_blue_0
	.word	0
	.global	sequence_reset_green
	.section	.rodata.sequence_reset_green,"a"
	.align	2
	.type	sequence_reset_green, %object
	.size	sequence_reset_green, 8
sequence_reset_green:
	.word	message_green_0
	.word	0
	.global	sequence_reset_red
	.section	.rodata.sequence_reset_red,"a"
	.align	2
	.type	sequence_reset_red, %object
	.size	sequence_reset_red, 8
sequence_reset_red:
	.word	message_red_0
	.word	0
	.global	message_lcd_contrast_update
	.section	.rodata.message_lcd_contrast_update,"a"
	.align	2
	.type	message_lcd_contrast_update, %object
	.size	message_lcd_contrast_update, 16
message_lcd_contrast_update:
	.byte	18
	.space	15
	.global	message_force_display_brightness_setting_1f
	.section	.rodata.message_force_display_brightness_setting_1f,"a"
	.align	2
	.type	message_force_display_brightness_setting_1f, %object
	.size	message_force_display_brightness_setting_1f, 16
message_force_display_brightness_setting_1f:
	.byte	16
	.space	3
	.space	8
	.word	1065353216
	.global	message_force_vibro_setting_off
	.section	.rodata.message_force_vibro_setting_off,"a"
	.align	2
	.type	message_force_vibro_setting_off, %object
	.size	message_force_vibro_setting_off, 16
message_force_vibro_setting_off:
	.byte	15
	.space	3
	.space	4
	.byte	0
	.space	7
	.global	message_force_vibro_setting_on
	.section	.rodata.message_force_vibro_setting_on,"a"
	.align	2
	.type	message_force_vibro_setting_on, %object
	.size	message_force_vibro_setting_on, 16
message_force_vibro_setting_on:
	.byte	15
	.space	3
	.space	4
	.byte	1
	.space	7
	.global	message_force_speaker_volume_setting_1f
	.section	.rodata.message_force_speaker_volume_setting_1f,"a"
	.align	2
	.type	message_force_speaker_volume_setting_1f, %object
	.size	message_force_speaker_volume_setting_1f, 16
message_force_speaker_volume_setting_1f:
	.byte	14
	.space	3
	.word	1065353216
	.space	8
	.global	message_do_not_reset
	.section	.rodata.message_do_not_reset,"a"
	.align	2
	.type	message_do_not_reset, %object
	.size	message_do_not_reset, 16
message_do_not_reset:
	.byte	13
	.space	15
	.global	message_vibro_off
	.section	.rodata.message_vibro_off,"a"
	.align	2
	.type	message_vibro_off, %object
	.size	message_vibro_off, 16
message_vibro_off:
	.space	16
	.global	message_vibro_on
	.section	.rodata.message_vibro_on,"a"
	.align	2
	.type	message_vibro_on, %object
	.size	message_vibro_on, 16
message_vibro_on:
	.byte	0
	.space	3
	.byte	1
	.space	11
	.global	message_sound_off
	.section	.rodata.message_sound_off,"a"
	.align	2
	.type	message_sound_off, %object
	.size	message_sound_off, 16
message_sound_off:
	.byte	2
	.space	15
	.global	message_delay_1000
	.section	.rodata.message_delay_1000,"a"
	.align	2
	.type	message_delay_1000, %object
	.size	message_delay_1000, 16
message_delay_1000:
	.byte	9
	.space	3
	.word	1000
	.space	8
	.global	message_delay_500
	.section	.rodata.message_delay_500,"a"
	.align	2
	.type	message_delay_500, %object
	.size	message_delay_500, 16
message_delay_500:
	.byte	9
	.space	3
	.word	500
	.space	8
	.global	message_delay_250
	.section	.rodata.message_delay_250,"a"
	.align	2
	.type	message_delay_250, %object
	.size	message_delay_250, 16
message_delay_250:
	.byte	9
	.space	3
	.word	250
	.space	8
	.global	message_delay_100
	.section	.rodata.message_delay_100,"a"
	.align	2
	.type	message_delay_100, %object
	.size	message_delay_100, 16
message_delay_100:
	.byte	9
	.space	3
	.word	100
	.space	8
	.global	message_delay_50
	.section	.rodata.message_delay_50,"a"
	.align	2
	.type	message_delay_50, %object
	.size	message_delay_50, 16
message_delay_50:
	.byte	9
	.space	3
	.word	50
	.space	8
	.global	message_delay_25
	.section	.rodata.message_delay_25,"a"
	.align	2
	.type	message_delay_25, %object
	.size	message_delay_25, 16
message_delay_25:
	.byte	9
	.space	3
	.word	25
	.space	8
	.global	message_delay_10
	.section	.rodata.message_delay_10,"a"
	.align	2
	.type	message_delay_10, %object
	.size	message_delay_10, 16
message_delay_10:
	.byte	9
	.space	3
	.word	10
	.space	8
	.global	message_delay_1
	.section	.rodata.message_delay_1,"a"
	.align	2
	.type	message_delay_1, %object
	.size	message_delay_1, 16
message_delay_1:
	.byte	9
	.space	3
	.word	1
	.space	8
	.global	message_blink_set_color_white
	.section	.rodata.message_blink_set_color_white,"a"
	.align	2
	.type	message_blink_set_color_white, %object
	.size	message_blink_set_color_white, 16
message_blink_set_color_white:
	.byte	8
	.space	3
	.space	4
	.byte	7
	.space	1
	.space	6
	.global	message_blink_set_color_yellow
	.section	.rodata.message_blink_set_color_yellow,"a"
	.align	2
	.type	message_blink_set_color_yellow, %object
	.size	message_blink_set_color_yellow, 16
message_blink_set_color_yellow:
	.byte	8
	.space	3
	.space	4
	.byte	3
	.space	1
	.space	6
	.global	message_blink_set_color_magenta
	.section	.rodata.message_blink_set_color_magenta,"a"
	.align	2
	.type	message_blink_set_color_magenta, %object
	.size	message_blink_set_color_magenta, 16
message_blink_set_color_magenta:
	.byte	8
	.space	3
	.space	4
	.byte	5
	.space	1
	.space	6
	.global	message_blink_set_color_cyan
	.section	.rodata.message_blink_set_color_cyan,"a"
	.align	2
	.type	message_blink_set_color_cyan, %object
	.size	message_blink_set_color_cyan, 16
message_blink_set_color_cyan:
	.byte	8
	.space	3
	.space	4
	.byte	6
	.space	1
	.space	6
	.global	message_blink_set_color_blue
	.section	.rodata.message_blink_set_color_blue,"a"
	.align	2
	.type	message_blink_set_color_blue, %object
	.size	message_blink_set_color_blue, 16
message_blink_set_color_blue:
	.byte	8
	.space	3
	.space	4
	.byte	4
	.space	1
	.space	6
	.global	message_blink_set_color_green
	.section	.rodata.message_blink_set_color_green,"a"
	.align	2
	.type	message_blink_set_color_green, %object
	.size	message_blink_set_color_green, 16
message_blink_set_color_green:
	.byte	8
	.space	3
	.space	4
	.byte	2
	.space	1
	.space	6
	.global	message_blink_set_color_red
	.section	.rodata.message_blink_set_color_red,"a"
	.align	2
	.type	message_blink_set_color_red, %object
	.size	message_blink_set_color_red, 16
message_blink_set_color_red:
	.byte	8
	.space	3
	.space	4
	.byte	1
	.space	1
	.space	6
	.global	message_blink_stop
	.section	.rodata.message_blink_stop,"a"
	.align	2
	.type	message_blink_stop, %object
	.size	message_blink_stop, 16
message_blink_stop:
	.byte	7
	.space	15
	.global	message_blink_start_100
	.section	.rodata.message_blink_start_100,"a"
	.align	2
	.type	message_blink_start_100, %object
	.size	message_blink_start_100, 16
message_blink_start_100:
	.byte	6
	.space	3
	.short	100
	.short	1000
	.byte	0
	.space	1
	.space	6
	.global	message_blink_start_10
	.section	.rodata.message_blink_start_10,"a"
	.align	2
	.type	message_blink_start_10, %object
	.size	message_blink_start_10, 16
message_blink_start_10:
	.byte	6
	.space	3
	.short	10
	.short	100
	.byte	0
	.space	1
	.space	6
	.global	message_blue_0
	.section	.rodata.message_blue_0,"a"
	.align	2
	.type	message_blue_0, %object
	.size	message_blue_0, 16
message_blue_0:
	.byte	5
	.space	3
	.byte	0
	.space	11
	.global	message_green_0
	.section	.rodata.message_green_0,"a"
	.align	2
	.type	message_green_0, %object
	.size	message_green_0, 16
message_green_0:
	.byte	4
	.space	3
	.byte	0
	.space	11
	.global	message_red_0
	.section	.rodata.message_red_0,"a"
	.align	2
	.type	message_red_0, %object
	.size	message_red_0, 16
message_red_0:
	.byte	3
	.space	3
	.byte	0
	.space	11
	.global	message_blue_255
	.section	.rodata.message_blue_255,"a"
	.align	2
	.type	message_blue_255, %object
	.size	message_blue_255, 16
message_blue_255:
	.byte	5
	.space	3
	.byte	-1
	.space	11
	.global	message_green_255
	.section	.rodata.message_green_255,"a"
	.align	2
	.type	message_green_255, %object
	.size	message_green_255, 16
message_green_255:
	.byte	4
	.space	3
	.byte	-1
	.space	11
	.global	message_red_255
	.section	.rodata.message_red_255,"a"
	.align	2
	.type	message_red_255, %object
	.size	message_red_255, 16
message_red_255:
	.byte	3
	.space	3
	.byte	-1
	.space	11
	.global	message_display_backlight_enforce_auto
	.section	.rodata.message_display_backlight_enforce_auto,"a"
	.align	2
	.type	message_display_backlight_enforce_auto, %object
	.size	message_display_backlight_enforce_auto, 16
message_display_backlight_enforce_auto:
	.byte	12
	.space	3
	.byte	0
	.space	11
	.global	message_display_backlight_enforce_on
	.section	.rodata.message_display_backlight_enforce_on,"a"
	.align	2
	.type	message_display_backlight_enforce_on, %object
	.size	message_display_backlight_enforce_on, 16
message_display_backlight_enforce_on:
	.byte	11
	.space	3
	.byte	-1
	.space	11
	.global	message_display_backlight_off
	.section	.rodata.message_display_backlight_off,"a"
	.align	2
	.type	message_display_backlight_off, %object
	.size	message_display_backlight_off, 16
message_display_backlight_off:
	.byte	10
	.space	3
	.byte	0
	.space	11
	.global	message_display_backlight_on
	.section	.rodata.message_display_backlight_on,"a"
	.align	2
	.type	message_display_backlight_on, %object
	.size	message_display_backlight_on, 16
message_display_backlight_on:
	.byte	10
	.space	3
	.byte	-1
	.space	11
