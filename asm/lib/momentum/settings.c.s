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
	.section	.text.momentum_settings_value,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	momentum_settings_value, %function
momentum_settings_value:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	ldr	r3, .L2
	add	r3, r3, r0, lsl #4
	ldr	r0, .L2+4
	ldrh	r3, [r3, #6]
	add	r0, r0, r3
	bx	lr
.L3:
	.align	2
.L2:
	.word	momentum_settings_entries
	.word	momentum_settings
	.size	momentum_settings_value, .-momentum_settings_value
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
	ldr	r0, .L32
	bl	furi_record_open
	bl	flipper_format_file_alloc
	ldr	r1, .L32+4
	mov	r5, r0
	bl	flipper_format_file_open_existing
	cbz	r0, .L5
	bl	furi_string_alloc
	ldr	r4, .L32+8
	mov	r7, r0
	movs	r6, #0
.L13:
	ldrb	r3, [r4, #4]	@ zero_extendqisi2
	cmp	r3, #3
	bhi	.L6
	tbb	[pc, r3]
.L8:
	.byte	(.L11-.L8)/2
	.byte	(.L10-.L8)/2
	.byte	(.L9-.L8)/2
	.byte	(.L7-.L8)/2
	.p2align 1
.L11:
	ldr	r1, [r4]
	mov	r2, r7
	mov	r0, r5
	bl	flipper_format_read_string
	cmp	r0, #0
	beq	.L12
	mov	r0, r6
	bl	momentum_settings_value
	mov	r8, r0
	mov	r0, r7
	bl	furi_string_get_cstr
	ldrb	r2, [r4, #5]	@ zero_extendqisi2
	mov	r1, r0
	mov	r0, r8
	bl	strlcpy
.L6:
	adds	r6, r6, #1
	cmp	r6, #40
	add	r4, r4, #16
	bne	.L13
	mov	r0, r7
	bl	furi_string_free
.L5:
	mov	r0, r5
	bl	flipper_format_free
	ldr	r0, .L32
	bl	furi_record_close
	ldr	r3, .L32+12
	ldrb	r0, [r3, #70]	@ zero_extendqisi2
	add	sp, sp, #16
	@ sp needed
	pop	{r4, r5, r6, r7, r8, lr}
	b	rgb_backlight_load_settings
.L10:
	movs	r3, #1
	add	r2, sp, #8
	ldr	r1, [r4]
	mov	r0, r5
	bl	flipper_format_read_int32
	ldr	r2, [r4, #8]
	ldr	r3, [sp, #8]
	cmp	r3, r2
	it	lt
	movlt	r3, r2
	ldr	r2, [r4, #12]
	cmp	r3, r2
	ite	le
	strle	r3, [sp, #8]
	strgt	r2, [sp, #8]
	cbz	r0, .L12
	mov	r0, r6
	bl	momentum_settings_value
	ldrb	r2, [r4, #5]	@ zero_extendqisi2
	add	r1, sp, #8
.L31:
	bl	memcpy
	b	.L6
.L9:
	movs	r3, #1
	add	r2, sp, #12
	ldr	r1, [r4]
	mov	r0, r5
	bl	flipper_format_read_uint32
	ldr	r2, [r4, #8]
	ldr	r3, [sp, #12]
	cmp	r3, r2
	it	cc
	movcc	r3, r2
	ldr	r2, [r4, #12]
	cmp	r3, r2
	ite	ls
	strls	r3, [sp, #12]
	strhi	r2, [sp, #12]
	cbz	r0, .L12
	mov	r0, r6
	bl	momentum_settings_value
	add	r1, sp, #12
	ldrb	r2, [r4, #5]	@ zero_extendqisi2
	b	.L31
.L7:
	ldr	r1, [r4]
	movs	r3, #1
	add	r2, sp, #7
	mov	r0, r5
	bl	flipper_format_read_bool
	cbz	r0, .L12
	mov	r0, r6
	bl	momentum_settings_value
	ldrb	r3, [sp, #7]	@ zero_extendqisi2
	strb	r3, [r0]
	b	.L6
.L12:
	mov	r0, r5
	bl	flipper_format_rewind
	b	.L6
.L33:
	.align	2
.L32:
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
	ldr	r0, .L48
	bl	furi_record_open
	bl	flipper_format_file_alloc
	ldr	r1, .L48+4
	mov	r6, r0
	bl	flipper_format_file_open_always
	cbz	r0, .L35
	movs	r5, #0
	ldr	r4, .L48+8
	mov	r7, r5
.L42:
	ldrb	r3, [r4, #4]	@ zero_extendqisi2
	cmp	r3, #3
	bhi	.L36
	tbb	[pc, r3]
.L38:
	.byte	(.L41-.L38)/2
	.byte	(.L40-.L38)/2
	.byte	(.L39-.L38)/2
	.byte	(.L37-.L38)/2
	.p2align 1
.L41:
	mov	r0, r5
	bl	momentum_settings_value
	ldr	r1, [r4]
	mov	r2, r0
	mov	r0, r6
	bl	flipper_format_write_string_cstr
.L36:
	adds	r5, r5, #1
	cmp	r5, #40
	add	r4, r4, #16
	bne	.L42
.L35:
	mov	r0, r6
	bl	flipper_format_free
	ldr	r0, .L48
	add	sp, sp, #12
	@ sp needed
	pop	{r4, r5, r6, r7, lr}
	b	furi_record_close
.L40:
	mov	r0, r5
	str	r7, [sp]
	bl	momentum_settings_value
	ldrb	r2, [r4, #5]	@ zero_extendqisi2
	mov	r1, r0
	mov	r0, sp
	bl	memcpy
	ldr	r1, [r4]
	movs	r3, #1
	mov	r2, sp
	mov	r0, r6
	bl	flipper_format_write_int32
	b	.L36
.L39:
	mov	r0, r5
	str	r7, [sp, #4]
	bl	momentum_settings_value
	ldrb	r2, [r4, #5]	@ zero_extendqisi2
	mov	r1, r0
	add	r0, sp, #4
	bl	memcpy
	ldr	r1, [r4]
	movs	r3, #1
	add	r2, sp, #4
	mov	r0, r6
	bl	flipper_format_write_uint32
	b	.L36
.L37:
	mov	r0, r5
	bl	momentum_settings_value
	ldr	r1, [r4]
	mov	r2, r0
	movs	r3, #1
	mov	r0, r6
	bl	flipper_format_write_bool
	b	.L36
.L49:
	.align	2
.L48:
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
	.size	momentum_settings_entries, 640
momentum_settings_entries:
	.word	.LC2
	.byte	0
	.byte	32
	.short	0
	.space	8
	.word	.LC3
	.byte	2
	.byte	4
	.short	32
	.word	25
	.word	300
	.word	.LC4
	.byte	1
	.byte	4
	.short	36
	.word	-1
	.word	86400
	.word	.LC5
	.byte	3
	.byte	1
	.short	40
	.space	8
	.word	.LC6
	.byte	2
	.byte	1
	.short	41
	.word	0
	.word	8
	.word	.LC7
	.byte	3
	.byte	1
	.short	43
	.space	8
	.word	.LC8
	.byte	3
	.byte	1
	.short	44
	.space	8
	.word	.LC9
	.byte	3
	.byte	1
	.short	45
	.space	8
	.word	.LC10
	.byte	3
	.byte	1
	.short	42
	.space	8
	.word	.LC11
	.byte	3
	.byte	1
	.short	46
	.space	8
	.word	.LC12
	.byte	3
	.byte	1
	.short	47
	.space	8
	.word	.LC13
	.byte	3
	.byte	1
	.short	48
	.space	8
	.word	.LC14
	.byte	3
	.byte	1
	.short	49
	.space	8
	.word	.LC15
	.byte	3
	.byte	1
	.short	50
	.space	8
	.word	.LC16
	.byte	3
	.byte	1
	.short	51
	.space	8
	.word	.LC17
	.byte	3
	.byte	1
	.short	52
	.space	8
	.word	.LC18
	.byte	3
	.byte	1
	.short	53
	.space	8
	.word	.LC19
	.byte	2
	.byte	1
	.short	54
	.word	0
	.word	6
	.word	.LC20
	.byte	3
	.byte	1
	.short	55
	.space	8
	.word	.LC21
	.byte	3
	.byte	1
	.short	56
	.space	8
	.word	.LC22
	.byte	3
	.byte	1
	.short	57
	.space	8
	.word	.LC23
	.byte	3
	.byte	1
	.short	58
	.space	8
	.word	.LC24
	.byte	3
	.byte	1
	.short	59
	.space	8
	.word	.LC25
	.byte	3
	.byte	1
	.short	60
	.space	8
	.word	.LC26
	.byte	2
	.byte	1
	.short	61
	.word	0
	.word	3
	.word	.LC27
	.byte	2
	.byte	4
	.short	64
	.word	0
	.word	60
	.word	.LC28
	.byte	3
	.byte	1
	.short	68
	.space	8
	.word	.LC29
	.byte	3
	.byte	1
	.short	69
	.space	8
	.word	.LC30
	.byte	3
	.byte	1
	.short	70
	.space	8
	.word	.LC31
	.byte	2
	.byte	4
	.short	72
	.word	0
	.word	172800
	.word	.LC32
	.byte	3
	.byte	1
	.short	76
	.space	8
	.word	.LC33
	.byte	3
	.byte	1
	.short	77
	.space	8
	.word	.LC34
	.byte	2
	.byte	1
	.short	78
	.word	0
	.word	1
	.word	.LC35
	.byte	2
	.byte	1
	.short	79
	.word	0
	.word	1
	.word	.LC36
	.byte	2
	.byte	1
	.short	80
	.word	0
	.word	1
	.word	.LC37
	.byte	2
	.byte	1
	.short	81
	.word	0
	.word	1
	.word	.LC38
	.byte	3
	.byte	1
	.short	82
	.space	8
	.word	.LC39
	.byte	2
	.byte	1
	.short	83
	.word	0
	.word	3
	.word	.LC40
	.byte	2
	.byte	4
	.short	84
	.word	0
	.word	16777215
	.word	.LC41
	.byte	2
	.byte	4
	.short	88
	.word	0
	.word	16777215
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
