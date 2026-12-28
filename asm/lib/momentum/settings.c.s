@ Main firmware build of lib/momentum/settings.c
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
	.file	"settings.c"
	.text
	.section	.rodata.momentum_settings_load.str1.1,"aMS",%progbits,1
.LC0:
	.ascii	"storage\000"
.LC1:
	.ascii	"/int/.momentum_settings.txt\000"
	.section	.text.momentum_settings_load,"ax",%progbits
	.align	1
	.global	momentum_settings_load
	.syntax unified
	.thumb
	.thumb_func
	.type	momentum_settings_load, %function
momentum_settings_load:
	@ args = 0, pretend = 0, frame = 16
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r2, r3, r4, r5, r6, r7, r8, lr}
	ldr	r0, .L29
	bl	furi_record_open
	bl	flipper_format_file_alloc
	ldr	r1, .L29+4
	mov	r5, r0
	bl	flipper_format_file_open_existing
	cbz	r0, .L2
	bl	furi_string_alloc
	ldr	r4, .L29+8
	mov	r6, r0
	movs	r7, #0
.L10:
	ldrb	r3, [r4]	@ zero_extendqisi2
	cmp	r3, #3
	bhi	.L3
	tbb	[pc, r3]
.L5:
	.byte	(.L8-.L5)/2
	.byte	(.L7-.L5)/2
	.byte	(.L6-.L5)/2
	.byte	(.L4-.L5)/2
	.p2align 1
.L8:
	ldr	r1, [r4, #4]
	mov	r2, r6
	mov	r0, r5
	bl	flipper_format_read_string
	cmp	r0, #0
	beq	.L9
	mov	r0, r6
	ldr	r8, [r4, #8]
	bl	furi_string_get_cstr
	ldr	r2, [r4, #12]
	mov	r1, r0
	mov	r0, r8
	bl	strlcpy
.L3:
	adds	r7, r7, #1
	cmp	r7, #40
	add	r4, r4, #24
	bne	.L10
	mov	r0, r6
	bl	furi_string_free
.L2:
	mov	r0, r5
	bl	flipper_format_free
	ldr	r0, .L29
	bl	furi_record_close
	ldr	r3, .L29+12
	ldrb	r0, [r3, #70]	@ zero_extendqisi2
	add	sp, sp, #16
	@ sp needed
	pop	{r4, r5, r6, r7, r8, lr}
	b	rgb_backlight_load_settings
.L7:
	movs	r3, #1
	add	r2, sp, #8
	ldr	r1, [r4, #4]
	mov	r0, r5
	bl	flipper_format_read_int32
	ldr	r2, [r4, #12]
	ldr	r3, [sp, #8]
	cmp	r3, r2
	it	lt
	movlt	r3, r2
	ldr	r2, [r4, #16]
	cmp	r3, r2
	ite	le
	strle	r3, [sp, #8]
	strgt	r2, [sp, #8]
	cbz	r0, .L9
	ldrb	r2, [r4, #20]	@ zero_extendqisi2
	add	r1, sp, #8
.L28:
	ldr	r0, [r4, #8]
	bl	memcpy
	b	.L3
.L6:
	movs	r3, #1
	add	r2, sp, #12
	ldr	r1, [r4, #4]
	mov	r0, r5
	bl	flipper_format_read_uint32
	ldr	r2, [r4, #12]
	ldr	r3, [sp, #12]
	cmp	r3, r2
	it	cc
	movcc	r3, r2
	ldr	r2, [r4, #16]
	cmp	r3, r2
	ite	ls
	strls	r3, [sp, #12]
	strhi	r2, [sp, #12]
	cbz	r0, .L9
	ldrb	r2, [r4, #20]	@ zero_extendqisi2
	add	r1, sp, #12
	b	.L28
.L4:
	ldr	r1, [r4, #4]
	movs	r3, #1
	add	r2, sp, #7
	mov	r0, r5
	bl	flipper_format_read_bool
	cbz	r0, .L9
	ldr	r3, [r4, #8]
	ldrb	r2, [sp, #7]	@ zero_extendqisi2
	strb	r2, [r3]
	b	.L3
.L9:
	mov	r0, r5
	bl	flipper_format_rewind
	b	.L3
.L30:
	.align	2
.L29:
	.word	.LC0
	.word	.LC1
	.word	momentum_settings_entries
	.word	momentum_settings
	.size	momentum_settings_load, .-momentum_settings_load
	.section	.text.momentum_settings_save,"ax",%progbits
	.align	1
	.global	momentum_settings_save
	.syntax unified
	.thumb
	.thumb_func
	.type	momentum_settings_save, %function
momentum_settings_save:
	@ args = 0, pretend = 0, frame = 8
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r2, r4, r5, r6, r7, lr}
	ldr	r0, .L45
	bl	furi_record_open
	bl	flipper_format_file_alloc
	ldr	r1, .L45+4
	mov	r5, r0
	bl	flipper_format_file_open_always
	cbz	r0, .L32
	movs	r6, #0
	ldr	r4, .L45+8
	mov	r7, r6
.L39:
	ldrb	r3, [r4]	@ zero_extendqisi2
	cmp	r3, #3
	bhi	.L33
	tbb	[pc, r3]
.L35:
	.byte	(.L38-.L35)/2
	.byte	(.L37-.L35)/2
	.byte	(.L36-.L35)/2
	.byte	(.L34-.L35)/2
	.p2align 1
.L38:
	ldrd	r1, r2, [r4, #4]
	mov	r0, r5
	bl	flipper_format_write_string_cstr
.L33:
	adds	r6, r6, #1
	cmp	r6, #40
	add	r4, r4, #24
	bne	.L39
.L32:
	mov	r0, r5
	bl	flipper_format_free
	ldr	r0, .L45
	add	sp, sp, #12
	@ sp needed
	pop	{r4, r5, r6, r7, lr}
	b	furi_record_close
.L37:
	ldrb	r2, [r4, #20]	@ zero_extendqisi2
	ldr	r1, [r4, #8]
	str	r7, [sp]
	mov	r0, sp
	bl	memcpy
	ldr	r1, [r4, #4]
	movs	r3, #1
	mov	r2, sp
	mov	r0, r5
	bl	flipper_format_write_int32
	b	.L33
.L36:
	ldrb	r2, [r4, #20]	@ zero_extendqisi2
	ldr	r1, [r4, #8]
	str	r7, [sp, #4]
	add	r0, sp, #4
	bl	memcpy
	ldr	r1, [r4, #4]
	movs	r3, #1
	add	r2, sp, #4
	mov	r0, r5
	bl	flipper_format_write_uint32
	b	.L33
.L34:
	ldrd	r1, r2, [r4, #4]
	movs	r3, #1
	mov	r0, r5
	bl	flipper_format_write_bool
	b	.L33
.L46:
	.align	2
.L45:
	.word	.LC0
	.word	.LC1
	.word	momentum_settings_entries
	.size	momentum_settings_save, .-momentum_settings_save
	.section	.rodata.str1.1,"aMS",%progbits,1
.LC2:
	.ascii	"asset_pack\000"
.LC3:
	.ascii	"anim_speed\000"
.LC4:
	.ascii	"cycle_anims\000"
.LC5:
	.ascii	"unlock_anims\000"
.LC6:
	.ascii	"menu_style\000"
.LC7:
	.ascii	"bad_pins_format\000"
.LC8:
	.ascii	"allow_locked_rpc_usb\000"
.LC9:
	.ascii	"allow_locked_rpc_ble\000"
.LC10:
	.ascii	"lock_on_boot\000"
.LC11:
	.ascii	"lockscreen_poweroff\000"
.LC12:
	.ascii	"lockscreen_time\000"
.LC13:
	.ascii	"lockscreen_seconds\000"
.LC14:
	.ascii	"lockscreen_date\000"
.LC15:
	.ascii	"lockscreen_statusbar\000"
.LC16:
	.ascii	"lockscreen_prompt\000"
.LC17:
	.ascii	"lockscreen_transparent\000"
.LC18:
	.ascii	"lockscreen_skip_animation\000"
.LC19:
	.ascii	"battery_icon\000"
.LC20:
	.ascii	"status_icons\000"
.LC21:
	.ascii	"bar_borders\000"
.LC22:
	.ascii	"bar_background\000"
.LC23:
	.ascii	"sort_dirs_first\000"
.LC24:
	.ascii	"show_hidden_files\000"
.LC25:
	.ascii	"show_internal_tab\000"
.LC26:
	.ascii	"browser_path_mode\000"
.LC27:
	.ascii	"favorite_timeout\000"
.LC28:
	.ascii	"scroll_marquee\000"
.LC29:
	.ascii	"dark_mode\000"
.LC30:
	.ascii	"rgb_backlight\000"
.LC31:
	.ascii	"butthurt_timer\000"
.LC32:
	.ascii	"midnight_format_00\000"
.LC33:
	.ascii	"popup_overlay\000"
.LC34:
	.ascii	"spi_cc1101_handle\000"
.LC35:
	.ascii	"spi_nrf24_handle\000"
.LC36:
	.ascii	"uart_esp_channel\000"
.LC37:
	.ascii	"uart_nmea_channel\000"
.LC38:
	.ascii	"file_naming_prefix_after\000"
.LC39:
	.ascii	"spoof_color\000"
.LC40:
	.ascii	"rpc_color_fg\000"
.LC41:
	.ascii	"rpc_color_bg\000"
	.section	.rodata.momentum_settings_entries,"a"
	.align	2
	.type	momentum_settings_entries, %object
	.size	momentum_settings_entries, 960
momentum_settings_entries:
	.byte	0
	.space	3
	.word	.LC2
	.word	momentum_settings
	.word	32
	.space	8
	.byte	2
	.space	3
	.word	.LC3
	.word	momentum_settings+32
	.word	25
	.word	300
	.byte	4
	.space	3
	.byte	1
	.space	3
	.word	.LC4
	.word	momentum_settings+36
	.word	-1
	.word	86400
	.byte	4
	.space	3
	.byte	3
	.space	3
	.word	.LC5
	.word	momentum_settings+40
	.space	12
	.byte	2
	.space	3
	.word	.LC6
	.word	momentum_settings+41
	.word	0
	.word	8
	.byte	1
	.space	3
	.byte	3
	.space	3
	.word	.LC7
	.word	momentum_settings+43
	.space	12
	.byte	3
	.space	3
	.word	.LC8
	.word	momentum_settings+44
	.space	12
	.byte	3
	.space	3
	.word	.LC9
	.word	momentum_settings+45
	.space	12
	.byte	3
	.space	3
	.word	.LC10
	.word	momentum_settings+42
	.space	12
	.byte	3
	.space	3
	.word	.LC11
	.word	momentum_settings+46
	.space	12
	.byte	3
	.space	3
	.word	.LC12
	.word	momentum_settings+47
	.space	12
	.byte	3
	.space	3
	.word	.LC13
	.word	momentum_settings+48
	.space	12
	.byte	3
	.space	3
	.word	.LC14
	.word	momentum_settings+49
	.space	12
	.byte	3
	.space	3
	.word	.LC15
	.word	momentum_settings+50
	.space	12
	.byte	3
	.space	3
	.word	.LC16
	.word	momentum_settings+51
	.space	12
	.byte	3
	.space	3
	.word	.LC17
	.word	momentum_settings+52
	.space	12
	.byte	3
	.space	3
	.word	.LC18
	.word	momentum_settings+53
	.space	12
	.byte	2
	.space	3
	.word	.LC19
	.word	momentum_settings+54
	.word	0
	.word	6
	.byte	1
	.space	3
	.byte	3
	.space	3
	.word	.LC20
	.word	momentum_settings+55
	.space	12
	.byte	3
	.space	3
	.word	.LC21
	.word	momentum_settings+56
	.space	12
	.byte	3
	.space	3
	.word	.LC22
	.word	momentum_settings+57
	.space	12
	.byte	3
	.space	3
	.word	.LC23
	.word	momentum_settings+58
	.space	12
	.byte	3
	.space	3
	.word	.LC24
	.word	momentum_settings+59
	.space	12
	.byte	3
	.space	3
	.word	.LC25
	.word	momentum_settings+60
	.space	12
	.byte	2
	.space	3
	.word	.LC26
	.word	momentum_settings+61
	.word	0
	.word	3
	.byte	1
	.space	3
	.byte	2
	.space	3
	.word	.LC27
	.word	momentum_settings+64
	.word	0
	.word	60
	.byte	4
	.space	3
	.byte	3
	.space	3
	.word	.LC28
	.word	momentum_settings+68
	.space	12
	.byte	3
	.space	3
	.word	.LC29
	.word	momentum_settings+69
	.space	12
	.byte	3
	.space	3
	.word	.LC30
	.word	momentum_settings+70
	.space	12
	.byte	2
	.space	3
	.word	.LC31
	.word	momentum_settings+72
	.word	0
	.word	172800
	.byte	4
	.space	3
	.byte	3
	.space	3
	.word	.LC32
	.word	momentum_settings+76
	.space	12
	.byte	3
	.space	3
	.word	.LC33
	.word	momentum_settings+77
	.space	12
	.byte	2
	.space	3
	.word	.LC34
	.word	momentum_settings+78
	.word	0
	.word	1
	.byte	1
	.space	3
	.byte	2
	.space	3
	.word	.LC35
	.word	momentum_settings+79
	.word	0
	.word	1
	.byte	1
	.space	3
	.byte	2
	.space	3
	.word	.LC36
	.word	momentum_settings+80
	.word	0
	.word	1
	.byte	1
	.space	3
	.byte	2
	.space	3
	.word	.LC37
	.word	momentum_settings+81
	.word	0
	.word	1
	.byte	1
	.space	3
	.byte	3
	.space	3
	.word	.LC38
	.word	momentum_settings+82
	.space	12
	.byte	2
	.space	3
	.word	.LC39
	.word	momentum_settings+83
	.word	0
	.word	3
	.byte	1
	.space	3
	.byte	2
	.space	3
	.word	.LC40
	.word	momentum_settings+84
	.word	0
	.word	16777215
	.byte	4
	.space	3
	.byte	2
	.space	3
	.word	.LC41
	.word	momentum_settings+88
	.word	0
	.word	16777215
	.byte	4
	.space	3
	.global	momentum_settings
	.section	.data.momentum_settings,"aw"
	.align	2
	.type	momentum_settings, %object
	.size	momentum_settings, 92
momentum_settings:
	.ascii	"\000"
	.space	31
	.word	100
	.word	0
	.byte	0
	.byte	2
	.byte	1
	.byte	0
	.byte	0
	.byte	0
	.byte	1
	.byte	1
	.byte	0
	.byte	1
	.byte	1
	.byte	1
	.byte	0
	.byte	0
	.byte	6
	.byte	1
	.byte	1
	.byte	0
	.byte	1
	.byte	0
	.byte	0
	.byte	0
	.space	2
	.word	0
	.byte	0
	.byte	0
	.byte	0
	.space	1
	.word	21600
	.byte	1
	.byte	1
	.byte	0
	.byte	0
	.byte	0
	.byte	0
	.byte	0
	.byte	0
	.byte	0
	.byte	0
	.byte	0
	.byte	0
	.byte	0
	.byte	0
	.byte	130
	.byte	255
