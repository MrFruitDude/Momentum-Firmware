@ Main firmware build of applications/main/subghz/subghz_i.c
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
	.file	"subghz_i.c"
	.text
	.section	.text.subghz_blink_start,"ax",%progbits
	.align	1
	.global	subghz_blink_start
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_blink_start, %function
subghz_blink_start:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	mov	r4, r0
	ldr	r1, .L2
	ldr	r0, [r0, #4]
	bl	notification_message
	ldr	r0, [r4, #4]
	ldr	r1, .L2+4
	pop	{r4, lr}
	b	notification_message
.L3:
	.align	2
.L2:
	.word	sequence_blink_stop
	.word	sequence_blink_start_magenta
	.size	subghz_blink_start, .-subghz_blink_start
	.section	.text.subghz_blink_stop,"ax",%progbits
	.align	1
	.global	subghz_blink_stop
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_blink_stop, %function
subghz_blink_stop:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	ldr	r1, .L5
	ldr	r0, [r0, #4]
	b	notification_message
.L6:
	.align	2
.L5:
	.word	sequence_blink_stop
	.size	subghz_blink_stop, .-subghz_blink_stop
	.section	.text.subghz_dialog_message_freq_error,"ax",%progbits
	.align	1
	.global	subghz_dialog_message_freq_error
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_dialog_message_freq_error, %function
subghz_dialog_message_freq_error:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r4, r5, r6, r7, r8, lr}
	mov	r4, r1
	ldr	r7, [r0, #40]
	subs	r4, r4, #1
	bl	dialog_message_alloc
	uxtb	r4, r4
	cmp	r4, #3
	mov	r5, r0
	bhi	.L7
	ldr	r3, .L9
	ldr	r1, .L9+4
	ldr	r8, [r3, r4, lsl #2]
	ldr	r1, [r1, r4, lsl #2]
	movs	r6, #2
	movs	r3, #4
	strd	r3, r6, [sp]
	movs	r2, #64
	movs	r3, #3
	bl	dialog_message_set_header
	movs	r3, #0
	str	r3, [sp]
	mov	r1, r8
	mov	r0, r5
	str	r6, [sp, #4]
	movs	r3, #20
	movs	r2, #3
	bl	dialog_message_set_text
	movs	r3, #22
	movs	r2, #83
	mov	r0, r5
	ldr	r1, .L9+8
	bl	dialog_message_set_icon
	mov	r1, r5
	mov	r0, r7
	bl	dialog_message_show
	mov	r0, r5
	add	sp, sp, #8
	@ sp needed
	pop	{r4, r5, r6, r7, r8, lr}
	b	dialog_message_free
.L7:
	add	sp, sp, #8
	@ sp needed
	pop	{r4, r5, r6, r7, r8, pc}
.L10:
	.align	2
.L9:
	.word	CSWTCH.14
	.word	CSWTCH.13
	.word	I_WarningDolphinFlip_45x42
	.size	subghz_dialog_message_freq_error, .-subghz_dialog_message_freq_error
	.section	.rodata.subghz_tx_start.str1.1,"aMS",%progbits,1
.LC0:
	.ascii	"Error in protocol\012parameters\012description\000"
	.section	.text.subghz_tx_start,"ax",%progbits
	.align	1
	.global	subghz_tx_start
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_tx_start, %function
subghz_tx_start:
	@ args = 0, pretend = 0, frame = 24
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	mov	r4, r0
	sub	sp, sp, #24
	ldr	r0, [r0, #8]
	bl	subghz_txrx_tx_start
	cmp	r0, #1
	beq	.L12
	cmp	r0, #2
	bne	.L15
	ldr	r1, .L16
	ldr	r0, [r4, #40]
	bl	dialog_message_show_storage_error
.L14:
	movs	r0, #0
.L13:
	add	sp, sp, #24
	@ sp needed
	pop	{r4, pc}
.L12:
	ldr	r1, [r4, #8]
	mov	r0, sp
	bl	subghz_txrx_get_preset
	ldr	r1, [sp, #4]
	ldr	r0, [r4, #8]
	bl	subghz_txrx_radio_device_check_tx
	mov	r1, r0
	mov	r0, r4
	bl	subghz_dialog_message_freq_error
	b	.L14
.L15:
	movs	r0, #1
	b	.L13
.L17:
	.align	2
.L16:
	.word	.LC0
	.size	subghz_tx_start, .-subghz_tx_start
	.section	.rodata.subghz_key_load.str1.1,"aMS",%progbits,1
.LC1:
	.ascii	"storage\000"
@ Furi log format
.LC2:
	.ascii	"Error open file %s\000"
.LC3:
	.ascii	"SubGhz\000"
@ Furi log format
.LC4:
	.ascii	"Missing or incorrect header\000"
.LC5:
	.ascii	"Flipper SubGhz Key File\000"
.LC6:
	.ascii	"Flipper SubGhz RAW File\000"
@ Furi log format
.LC7:
	.ascii	"Type or version mismatch\000"
.LC8:
	.ascii	"Frequency\000"
@ Furi log format
.LC9:
	.ascii	"Missing Frequency\000"
@ Furi log format
.LC10:
	.ascii	"Frequency not supported on chosen radio"
	.ascii	" module\000"
@ Furi log format
.LC11:
	.ascii	"This frequency can only be used for RX\000"
.LC12:
	.ascii	"Preset\000"
@ Furi log format
.LC13:
	.ascii	"Missing Preset\000"
.LC14:
	.ascii	"CUSTOM\000"
@ Furi log format
.LC15:
	.ascii	"Missing Custom preset\000"
.LC16:
	.ascii	"Lat\000"
.LC17:
	.ascii	"Latitute\000"
.LC18:
	.ascii	"Lon\000"
@ Furi log format
.LC19:
	.ascii	"Missing Lat and Lon (optional)\000"
.LC20:
	.ascii	"Longitude\000"
.LC21:
	.ascii	"Protocol\000"
@ Furi log format
.LC22:
	.ascii	"Missing Protocol\000"
.LC23:
	.ascii	"RAW\000"
@ Furi log format
.LC24:
	.ascii	"Protocol not found\000"
.LC25:
	.ascii	"Cannot parse\012file\000"
	.section	.text.subghz_key_load,"ax",%progbits
	.align	1
	.global	subghz_key_load
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_key_load, %function
subghz_key_load:
	@ args = 0, pretend = 0, frame = 16
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, r8, r9, r10, fp, lr}
	vpush.64	{d8}
	mov	r6, r0
	sub	sp, sp, #28
	ldr	r0, .L65
	vldr.32	s16, .L65+4
	mov	r9, r1
	mov	r8, r2
	bl	furi_record_open
	bl	flipper_format_file_alloc
	mov	r5, r0
	ldr	r0, [r6, #8]
	bl	subghz_txrx_get_fff_data
	bl	flipper_format_get_raw_stream
	mov	r7, r0
	bl	furi_string_alloc
	mov	r4, r0
	mov	r0, r7
	vstr.32	s16, [sp, #16]
	vstr.32	s16, [sp, #20]
	bl	stream_clean
	mov	r1, r9
	mov	r0, r5
	bl	flipper_format_file_open_existing
	cbnz	r0, .L19
	ldr	r2, .L65+8
	ldr	r1, .L65+12
	mov	r3, r9
	movs	r0, #2
	bl	furi_log_print_format
.L62:
	mov	r0, r4
	bl	furi_string_free
	mov	r0, r5
	bl	flipper_format_free
	ldr	r0, .L65
	bl	furi_record_close
	cmp	r8, #0
	beq	.L46
	ldr	r1, .L65+16
.L64:
	ldr	r0, [r6, #40]
	bl	dialog_message_show_storage_error
.L46:
	movs	r7, #0
	b	.L47
.L19:
	add	r2, sp, #12
	mov	r1, r4
	mov	r0, r5
	bl	flipper_format_read_header
	cbnz	r0, .L21
	ldr	r2, .L65+20
.L63:
	ldr	r1, .L65+12
	movs	r0, #2
	bl	furi_log_print_format
	b	.L62
.L21:
	mov	r0, r4
	bl	furi_string_get_cstr
	ldr	r1, .L65+24
	bl	strcmp
	cbnz	r0, .L22
.L25:
	ldr	r3, [sp, #12]
	cmp	r3, #1
	bne	.L24
	ldr	r1, .L65+28
	add	r2, sp, #12
	mov	r0, r5
	bl	flipper_format_read_uint32
	cbnz	r0, .L26
	ldr	r2, .L65+32
	b	.L63
.L22:
	mov	r0, r4
	bl	furi_string_get_cstr
	ldr	r1, .L65+36
	bl	strcmp
	cmp	r0, #0
	beq	.L25
.L24:
	ldr	r2, .L65+40
	b	.L63
.L26:
	ldr	r1, [sp, #12]
	ldr	r0, [r6, #8]
	bl	subghz_txrx_radio_device_is_frequency_valid
	cbnz	r0, .L27
	ldr	r2, .L65+44
	ldr	r1, .L65+12
	movs	r0, #2
	bl	furi_log_print_format
	mov	r0, r4
	bl	furi_string_free
	mov	r0, r5
	bl	flipper_format_free
	ldr	r0, .L65
	bl	furi_record_close
	movs	r7, #4
.L28:
	cmp	r8, #0
	beq	.L46
	mov	r1, r7
	mov	r0, r6
	bl	subghz_dialog_message_freq_error
	b	.L46
.L27:
	ldr	r1, [sp, #12]
	ldr	r0, [r6, #8]
	bl	subghz_txrx_radio_device_check_tx
	mov	r7, r0
	cbz	r0, .L29
	ldr	r2, .L65+48
	ldr	r1, .L65+12
	movs	r0, #2
	bl	furi_log_print_format
	mov	r0, r4
	bl	furi_string_free
	mov	r0, r5
	bl	flipper_format_free
	ldr	r0, .L65
	bl	furi_record_close
	b	.L28
.L29:
	ldr	r1, .L65+52
	mov	r2, r4
	mov	r0, r5
	bl	flipper_format_read_string
	cbnz	r0, .L30
	ldr	r2, .L65+56
	b	.L63
.L30:
	mov	r0, r4
	ldr	r7, [r6, #8]
	bl	furi_string_get_cstr
	mov	r1, r0
	mov	r0, r7
	bl	subghz_txrx_get_preset_name
	mov	r1, r0
	mov	r0, r4
	bl	furi_string_set_str
	mov	r0, r4
	bl	furi_string_get_cstr
	ldrb	r3, [r0]	@ zero_extendqisi2
	cmp	r3, #0
	beq	.L62
	ldr	r0, [r6, #8]
	bl	subghz_txrx_get_setting
	mov	r7, r0
	mov	r0, r4
	bl	furi_string_get_cstr
	ldr	r1, .L65+60
	bl	strcmp
	cbnz	r0, .L32
	mov	r0, r4
	bl	furi_string_get_cstr
	mov	r1, r0
	mov	r0, r7
	bl	subghz_setting_delete_custom_preset
	mov	r0, r4
	bl	furi_string_get_cstr
	mov	r2, r5
	mov	r1, r0
	mov	r0, r7
	bl	subghz_setting_load_custom_preset
	cbnz	r0, .L32
	ldr	r2, .L65+64
	b	.L63
.L32:
	movs	r1, #1
	mov	r0, r5
	bl	flipper_format_set_strict_mode
	mov	r0, r5
	bl	flipper_format_get_raw_stream
	mov	r10, r0
	bl	stream_tell
	ldr	r1, .L65+68
	mov	fp, r0
	movs	r3, #1
	add	r2, sp, #16
	mov	r0, r5
	bl	flipper_format_read_float
	cbnz	r0, .L33
.L36:
	movs	r2, #1
	mov	r1, fp
	mov	r0, r10
	bl	stream_seek
	ldr	r1, .L65+72
	movs	r3, #1
	add	r2, sp, #16
	mov	r0, r5
	bl	flipper_format_read_float
	cmp	r0, #0
	bne	.L34
.L35:
	ldr	r2, .L65+76
	ldr	r1, .L65+12
	movs	r0, #3
	bl	furi_log_print_format
	movs	r2, #1
	mov	r1, fp
	mov	r0, r10
	bl	stream_seek
	b	.L37
.L33:
	ldr	r1, .L65+80
	movs	r3, #1
	add	r2, sp, #20
	mov	r0, r5
	bl	flipper_format_read_float
	cmp	r0, #0
	beq	.L36
.L37:
	movs	r1, #0
	mov	r0, r5
	bl	flipper_format_set_strict_mode
	vldr.32	s15, [sp, #16]
	vcmp.f32	s15, #0
	vmrs	APSR_nzcv, FPSCR
	bne	.L39
	vldr.32	s15, [sp, #20]
	vcmp.f32	s15, #0
	vmrs	APSR_nzcv, FPSCR
	itt	eq
	vstreq.32	s16, [sp, #16]
	vstreq.32	s16, [sp, #20]
.L39:
	mov	r0, r4
	bl	furi_string_get_cstr
	mov	r1, r0
	mov	r0, r7
	bl	subghz_setting_get_inx_preset_by_name
	mov	fp, r0
	mov	r1, r0
	mov	r0, r7
	bl	subghz_setting_get_preset_data
	mov	r1, fp
	mov	r10, r0
	mov	r0, r7
	bl	subghz_setting_get_preset_data_size
	ldrb	r2, [r6, #216]	@ zero_extendqisi2
	mov	r1, r0
	mov	r7, r0
	mov	r0, r10
	bl	subghz_txrx_set_tx_power
	mov	r0, r4
	ldr	fp, [r6, #8]
	bl	furi_string_get_cstr
	ldr	r2, [sp, #12]
	vldr.32	s1, [sp, #20]
	vldr.32	s0, [sp, #16]
	str	r7, [sp]
	mov	r1, r0
	mov	r3, r10
	mov	r0, fp
	bl	subghz_txrx_set_preset
	ldr	r1, .L65+84
	mov	r2, r4
	mov	r0, r5
	bl	flipper_format_read_string
	cbnz	r0, .L40
	ldr	r2, .L65+88
	b	.L63
.L34:
	ldr	r1, .L65+92
	movs	r3, #1
	add	r2, sp, #20
	mov	r0, r5
	bl	flipper_format_read_float
	cmp	r0, #0
	beq	.L35
	b	.L37
.L40:
	ldr	r0, [r6, #8]
	bl	subghz_txrx_get_fff_data
	mov	r10, r0
	mov	r0, r4
	bl	furi_string_get_cstr
	ldr	r1, .L65+96
	bl	strcmp
	cmp	r0, #0
	bne	.L41
	movs	r3, #2
	ldr	r0, [r6, #8]
	strb	r3, [r6, #208]
	bl	subghz_txrx_radio_device_get_name
	mov	r1, r9
	mov	r2, r0
	mov	r0, r10
	bl	subghz_protocol_raw_gen_fff_data
.L42:
	mov	r0, r4
	ldr	r7, [r6, #8]
	bl	furi_string_get_cstr
	mov	r1, r0
	mov	r0, r7
	bl	subghz_txrx_load_decoder_by_name_protocol
	mov	r7, r0
	cmp	r0, #0
	beq	.L43
	ldr	r0, [r6, #8]
	bl	subghz_txrx_get_decoder
	mov	r1, r10
	bl	subghz_protocol_decoder_base_deserialize
	cmp	r0, #0
	beq	.L44
	mov	r0, r4
	bl	furi_string_free
	mov	r0, r5
	bl	flipper_format_free
	ldr	r0, .L65
	bl	furi_record_close
	cmp	r8, #0
	beq	.L46
	ldr	r1, .L65+100
	b	.L64
.L66:
	.align	2
.L65:
	.word	.LC1
	.word	2143289344
	.word	.LC2
	.word	.LC3
	.word	.LC25
	.word	.LC4
	.word	.LC5
	.word	.LC8
	.word	.LC9
	.word	.LC6
	.word	.LC7
	.word	.LC10
	.word	.LC11
	.word	.LC12
	.word	.LC13
	.word	.LC14
	.word	.LC15
	.word	.LC16
	.word	.LC17
	.word	.LC19
	.word	.LC18
	.word	.LC21
	.word	.LC22
	.word	.LC20
	.word	.LC23
	.word	.LC0
.L41:
	movs	r3, #1
	strb	r3, [r6, #208]
	mov	r0, r5
	bl	flipper_format_get_raw_stream
	mov	r7, r0
	mov	r0, r10
	bl	flipper_format_get_raw_stream
	mov	r1, r0
	mov	r0, r7
	bl	stream_copy_full
	b	.L42
.L43:
	ldr	r2, .L67
	b	.L63
.L44:
	mov	r0, r4
	bl	furi_string_free
	mov	r0, r5
	bl	flipper_format_free
	ldr	r0, .L67+4
	bl	furi_record_close
.L47:
	mov	r0, r7
	add	sp, sp, #28
	@ sp needed
	vldm	sp!, {d8}
	pop	{r4, r5, r6, r7, r8, r9, r10, fp, pc}
.L68:
	.align	2
.L67:
	.word	.LC24
	.word	.LC1
	.size	subghz_key_load, .-subghz_key_load
	.section	.text.subghz_get_load_type_file,"ax",%progbits
	.align	1
	.global	subghz_get_load_type_file
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_get_load_type_file, %function
subghz_get_load_type_file:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	ldrb	r0, [r0, #208]	@ zero_extendqisi2
	bx	lr
	.size	subghz_get_load_type_file, .-subghz_get_load_type_file
	.section	.rodata.subghz_save_protocol_to_file.str1.1,"aMS",%progbits,1
.LC26:
	.ascii	"Repeat\000"
.LC27:
	.ascii	"Cannot create\012folder\000"
	.section	.text.subghz_save_protocol_to_file,"ax",%progbits
	.align	1
	.global	subghz_save_protocol_to_file
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_save_protocol_to_file, %function
subghz_save_protocol_to_file:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, r6, r7, r8, r9, lr}
	mov	r9, r0
	ldr	r0, .L75
	mov	r5, r2
	mov	r8, r1
	bl	furi_record_open
	mov	r4, r0
	mov	r0, r8
	bl	flipper_format_get_raw_stream
	mov	r7, r0
	bl	furi_string_alloc
	mov	r1, r0
	mov	r6, r0
	mov	r0, r5
	bl	path_extract_dirname
	ldr	r1, .L75+4
	mov	r0, r8
	bl	flipper_format_delete_key
	mov	r0, r6
	bl	furi_string_get_cstr
	mov	r1, r0
	mov	r0, r4
	bl	storage_simply_mkdir
	cbnz	r0, .L71
	ldr	r1, .L75+8
	ldr	r0, [r9, #40]
	bl	dialog_message_show_storage_error
.L72:
	movs	r4, #0
.L74:
	mov	r0, r6
	bl	furi_string_free
	ldr	r0, .L75
	bl	furi_record_close
	mov	r0, r4
	pop	{r3, r4, r5, r6, r7, r8, r9, pc}
.L71:
	mov	r1, r5
	mov	r0, r4
	bl	storage_simply_remove
	cmp	r0, #0
	beq	.L72
	movs	r2, #1
	movs	r1, #0
	mov	r0, r7
	bl	stream_seek
	mov	r1, r4
	movs	r3, #16
	mov	r2, r5
	mov	r0, r7
	bl	stream_save_to_file
	mov	r0, r4
	movs	r2, #0
	mov	r1, r5
	bl	storage_common_stat
	clz	r4, r0
	lsrs	r4, r4, #5
	b	.L74
.L76:
	.align	2
.L75:
	.word	.LC1
	.word	.LC26
	.word	.LC27
	.size	subghz_save_protocol_to_file, .-subghz_save_protocol_to_file
	.section	.rodata.subghz_load_protocol_from_file.str1.1,"aMS",%progbits,1
.LC28:
	.ascii	".sub\000"
.LC29:
	.ascii	"/ext/subghz\000"
	.section	.text.subghz_load_protocol_from_file,"ax",%progbits
	.align	1
	.global	subghz_load_protocol_from_file
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_load_protocol_from_file, %function
subghz_load_protocol_from_file:
	@ args = 0, pretend = 0, frame = 32
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, lr}
	sub	sp, sp, #32
	mov	r5, r0
	bl	furi_string_alloc
	ldr	r2, .L82
	ldr	r1, .L82+4
	mov	r6, r0
	mov	r0, sp
	bl	dialog_file_browser_set_basic_options
	ldr	r2, [r5, #44]
	ldr	r3, .L82+8
	str	r3, [sp, #4]
	ldr	r0, [r5, #40]
	mov	r3, sp
	mov	r1, r2
	bl	dialog_file_browser_show
	mov	r4, r0
	cbz	r0, .L78
	ldr	r0, [r5, #44]
	bl	furi_string_get_cstr
	movs	r2, #1
	mov	r1, r0
	mov	r0, r5
	bl	subghz_key_load
	mov	r4, r0
.L78:
	mov	r0, r6
	bl	furi_string_free
	mov	r0, r4
	add	sp, sp, #32
	@ sp needed
	pop	{r4, r5, r6, pc}
.L83:
	.align	2
.L82:
	.word	I_sub1_10px
	.word	.LC28
	.word	.LC29
	.size	subghz_load_protocol_from_file, .-subghz_load_protocol_from_file
	.section	.rodata.subghz_rename_file.str1.1,"aMS",%progbits,1
.LC30:
	.ascii	"Cannot rename\012 file/directory\000"
	.section	.text.subghz_rename_file,"ax",%progbits
	.align	1
	.global	subghz_rename_file
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_rename_file, %function
subghz_rename_file:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, lr}
	mov	r4, r0
	ldr	r0, .L91
	bl	furi_record_open
	mov	r5, r0
	ldrd	r1, r0, [r4, #44]
	bl	furi_string_cmp
	cbnz	r0, .L85
.L87:
	movs	r4, #1
.L86:
	ldr	r0, .L91
	bl	furi_record_close
	mov	r0, r4
	pop	{r4, r5, r6, pc}
.L85:
	ldr	r0, [r4, #48]
	bl	furi_string_get_cstr
	mov	r6, r0
	ldr	r0, [r4, #44]
	bl	furi_string_get_cstr
	mov	r1, r6
	mov	r2, r0
	mov	r0, r5
	bl	storage_common_rename
	cmp	r0, #0
	beq	.L87
	ldr	r0, [r4, #40]
	ldr	r1, .L91+4
	bl	dialog_message_show_storage_error
	movs	r4, #0
	b	.L86
.L92:
	.align	2
.L91:
	.word	.LC1
	.word	.LC30
	.size	subghz_rename_file, .-subghz_rename_file
	.section	.rodata.subghz_file_available.str1.1,"aMS",%progbits,1
.LC31:
	.ascii	"File not available\012 file/directory\000"
	.section	.text.subghz_file_available,"ax",%progbits
	.align	1
	.global	subghz_file_available
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_file_available, %function
subghz_file_available:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, lr}
	mov	r4, r0
	ldr	r0, .L96
	bl	furi_record_open
	mov	r5, r0
	ldr	r0, [r4, #44]
	bl	furi_string_get_cstr
	movs	r2, #0
	mov	r1, r0
	mov	r0, r5
	bl	storage_common_stat
	cbz	r0, .L95
	ldr	r0, [r4, #40]
	ldr	r1, .L96+4
	bl	dialog_message_show_storage_error
	movs	r4, #0
.L94:
	ldr	r0, .L96
	bl	furi_record_close
	mov	r0, r4
	pop	{r3, r4, r5, pc}
.L95:
	movs	r4, #1
	b	.L94
.L97:
	.align	2
.L96:
	.word	.LC1
	.word	.LC31
	.size	subghz_file_available, .-subghz_file_available
	.section	.text.subghz_file_name_clear,"ax",%progbits
	.align	1
	.global	subghz_file_name_clear
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_file_name_clear, %function
subghz_file_name_clear:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	mov	r4, r0
	ldr	r1, .L99
	ldr	r0, [r0, #44]
	bl	furi_string_set_str
	ldr	r0, [r4, #48]
	pop	{r4, lr}
	b	furi_string_reset
.L100:
	.align	2
.L99:
	.word	.LC29
	.size	subghz_file_name_clear, .-subghz_file_name_clear
	.section	.text.subghz_delete_file,"ax",%progbits
	.align	1
	.global	subghz_delete_file
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_delete_file, %function
subghz_delete_file:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, lr}
	ldr	r6, .L102
	mov	r4, r0
	mov	r0, r6
	bl	furi_record_open
	mov	r5, r0
	ldr	r0, [r4, #48]
	bl	furi_string_get_cstr
	mov	r1, r0
	mov	r0, r5
	bl	storage_simply_remove
	mov	r5, r0
	mov	r0, r6
	bl	furi_record_close
	mov	r0, r4
	bl	subghz_file_name_clear
	mov	r0, r5
	pop	{r4, r5, r6, pc}
.L103:
	.align	2
.L102:
	.word	.LC1
	.size	subghz_delete_file, .-subghz_delete_file
	.section	.text.subghz_path_is_file,"ax",%progbits
	.align	1
	.global	subghz_path_is_file
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_path_is_file, %function
subghz_path_is_file:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	ldr	r1, .L105
	b	furi_string_end_with_str
.L106:
	.align	2
.L105:
	.word	.LC28
	.size	subghz_path_is_file, .-subghz_path_is_file
	.section	.rodata.subghz_get_next_name_file.str1.1,"aMS",%progbits,1
.LC32:
	.ascii	"%s/%s%s\000"
	.section	.text.subghz_get_next_name_file,"ax",%progbits
	.align	1
	.global	subghz_get_next_name_file
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_get_next_name_file, %function
subghz_get_next_name_file:
	@ args = 0, pretend = 0, frame = 8
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, r8, r9, r10, fp, lr}
	mov	r6, r0
	sub	sp, sp, #20
	ldr	r0, .L112
	mov	fp, r1
	bl	furi_record_open
	mov	r9, r0
	bl	furi_string_alloc
	mov	r7, r0
	bl	furi_string_alloc
	mov	r4, r0
	bl	furi_string_alloc
	mov	r5, r0
	ldr	r0, [r6, #44]
	bl	subghz_path_is_file
	mov	r8, r0
	cbz	r0, .L108
	movs	r2, #1
	mov	r1, r4
	ldr	r0, [r6, #44]
	ldr	r10, .L112+8
	bl	path_extract_filename
	ldr	r0, [r6, #44]
	bl	furi_string_get_cstr
	mov	r1, r5
	bl	path_extract_dirname
	mov	r0, r5
	bl	furi_string_get_cstr
	str	r0, [sp, #12]
	mov	r0, r4
	bl	furi_string_get_cstr
	ldr	r1, [sp, #12]
	mov	r2, r0
	mov	r3, r10
	mov	r0, r9
	strd	r4, fp, [sp]
	bl	storage_get_next_filename
	mov	r0, r5
	bl	furi_string_get_cstr
	mov	r9, r0
	mov	r0, r4
	bl	furi_string_get_cstr
	ldr	r1, .L112+4
	str	r10, [sp]
	mov	r3, r0
	mov	r2, r9
	mov	r0, r7
	bl	furi_string_printf
	ldr	r0, [r6, #44]
	mov	r1, r7
	bl	furi_string_set
.L108:
	mov	r0, r7
	bl	furi_string_free
	mov	r0, r5
	bl	furi_string_free
	mov	r0, r4
	bl	furi_string_free
	ldr	r0, .L112
	bl	furi_record_close
	mov	r0, r8
	add	sp, sp, #20
	@ sp needed
	pop	{r4, r5, r6, r7, r8, r9, r10, fp, pc}
.L113:
	.align	2
.L112:
	.word	.LC1
	.word	.LC32
	.word	.LC28
	.size	subghz_get_next_name_file, .-subghz_get_next_name_file
	.section	.text.subghz_save_to_file,"ax",%progbits
	.align	1
	.global	subghz_save_to_file
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_save_to_file, %function
subghz_save_to_file:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, lr}
	mov	r4, r0
	ldr	r0, [r0, #44]
	bl	subghz_path_is_file
	cbz	r0, .L114
	ldr	r0, [r4, #8]
	bl	subghz_txrx_get_fff_data
	mov	r5, r0
	ldr	r0, [r4, #44]
	bl	furi_string_get_cstr
	mov	r1, r5
	mov	r2, r0
	mov	r0, r4
	pop	{r3, r4, r5, lr}
	b	subghz_save_protocol_to_file
.L114:
	pop	{r3, r4, r5, pc}
	.size	subghz_save_to_file, .-subghz_save_to_file
	.section	.text.subghz_lock,"ax",%progbits
	.align	1
	.global	subghz_lock
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_lock, %function
subghz_lock:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	movs	r3, #1
	strb	r3, [r0, #164]
	bx	lr
	.size	subghz_lock, .-subghz_lock
	.section	.text.subghz_unlock,"ax",%progbits
	.align	1
	.global	subghz_unlock
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_unlock, %function
subghz_unlock:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	movs	r3, #0
	strb	r3, [r0, #164]
	bx	lr
	.size	subghz_unlock, .-subghz_unlock
	.section	.text.subghz_is_locked,"ax",%progbits
	.align	1
	.global	subghz_is_locked
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_is_locked, %function
subghz_is_locked:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	ldrb	r0, [r0, #164]	@ zero_extendqisi2
	subs	r3, r0, #1
	rsbs	r0, r3, #0
	adcs	r0, r0, r3
	bx	lr
	.size	subghz_is_locked, .-subghz_is_locked
	.section	.text.subghz_rx_key_state_set,"ax",%progbits
	.align	1
	.global	subghz_rx_key_state_set
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_rx_key_state_set, %function
subghz_rx_key_state_set:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	strb	r1, [r0, #192]
	bx	lr
	.size	subghz_rx_key_state_set, .-subghz_rx_key_state_set
	.section	.text.subghz_rx_key_state_get,"ax",%progbits
	.align	1
	.global	subghz_rx_key_state_get
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_rx_key_state_get, %function
subghz_rx_key_state_get:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	ldrb	r0, [r0, #192]	@ zero_extendqisi2
	bx	lr
	.size	subghz_rx_key_state_get, .-subghz_rx_key_state_get
	.section	.text.subghz_setting_item_add,"ax",%progbits
	.align	1
	.global	subghz_setting_item_add
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_setting_item_add, %function
subghz_setting_item_add:
	@ args = 8, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r2, r4, r5, lr}
	str	r0, [sp]
	ldr	r0, [r0, #128]
	ldrb	r5, [sp, #24]	@ zero_extendqisi2
	bl	variable_item_list_add
	mov	r1, r5
	mov	r4, r0
	bl	variable_item_set_current_value_index
	ldr	r3, [sp, #28]
	mov	r0, r4
	ldr	r1, [r3, r5, lsl #2]
	bl	variable_item_set_current_value_text
	mov	r0, r4
	add	sp, sp, #12
	@ sp needed
	pop	{r4, r5, pc}
	.size	subghz_setting_item_add, .-subghz_setting_item_add
	.section	.text.subghz_setting_item_changed,"ax",%progbits
	.align	1
	.global	subghz_setting_item_changed
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_setting_item_changed, %function
subghz_setting_item_changed:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, lr}
	mov	r5, r0
	mov	r6, r1
	bl	variable_item_get_current_value_index
	sxth	r3, r0
	mov	r4, r0
	ldr	r1, [r6, r3, lsl #2]
	mov	r0, r5
	bl	variable_item_set_current_value_text
	mov	r0, r4
	pop	{r4, r5, r6, pc}
	.size	subghz_setting_item_changed, .-subghz_setting_item_changed
	.section	.rodata.str1.1,"aMS",%progbits,1
.LC33:
	.ascii	"Missing region file.\012Reinstall firmware\012with "
	.ascii	"Web/App\012or bypass region.\000"
.LC34:
	.ascii	"Frequency outside\012of region range.\012MNTM > Pro"
	.ascii	"tocols\012> Bypass Region\000"
.LC35:
	.ascii	"Frequency outside\012of default range.\012MNTM > Pr"
	.ascii	"otocols\012> Extend Bands\000"
.LC36:
	.ascii	"Frequency is\012outside of\012supported range.\000"
	.section	.rodata.CSWTCH.14,"a"
	.align	2
	.type	CSWTCH.14, %object
	.size	CSWTCH.14, 16
CSWTCH.14:
	.word	.LC33
	.word	.LC34
	.word	.LC35
	.word	.LC36
	.section	.rodata.str1.1
.LC37:
	.ascii	"Transmission is blocked\000"
.LC38:
	.ascii	"Frequency not supported\000"
	.section	.rodata.CSWTCH.13,"a"
	.align	2
	.type	CSWTCH.13, %object
	.size	CSWTCH.13, 16
CSWTCH.13:
	.word	.LC37
	.word	.LC37
	.word	.LC37
	.word	.LC38
