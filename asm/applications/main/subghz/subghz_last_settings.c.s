@ Main firmware build of applications/main/subghz/subghz_last_settings.c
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
	.file	"subghz_last_settings.c"
	.text
	.section	.rodata.subghz_last_settings_write.str1.1,"aMS",%progbits,1
.LC0:
	.ascii	"Flipper SubGhz Last Setting File\000"
.LC1:
	.ascii	"Frequency\000"
.LC2:
	.ascii	"Preset\000"
.LC3:
	.ascii	"FeedbackLevel\000"
.LC4:
	.ascii	"FATrigger\000"
.LC5:
	.ascii	"ProtocolNames\000"
.LC6:
	.ascii	"Hopping\000"
.LC7:
	.ascii	"IgnoreFilter\000"
.LC8:
	.ascii	"Filter\000"
.LC9:
	.ascii	"RSSI\000"
.LC10:
	.ascii	"DelOldSignals\000"
.LC11:
	.ascii	"GpsBaudrate\000"
.LC12:
	.ascii	"RemoveDuplicates\000"
.LC13:
	.ascii	"Repeater\000"
.LC14:
	.ascii	"Sound\000"
.LC15:
	.ascii	"Autosave\000"
.LC16:
	.ascii	"HoppingThreshold\000"
.LC17:
	.ascii	"TXPower\000"
	.section	.text.subghz_last_settings_write,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_last_settings_write, %function
subghz_last_settings_write:
	@ args = 0, pretend = 0, frame = 8
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r2, r4, r5, lr}
	mov	r4, r1
	mov	r5, r0
	ldr	r1, .L55
	movs	r2, #3
	mov	r0, r4
	bl	flipper_format_write_header_cstr
	cmp	r0, #0
	beq	.L2
	ldr	r1, .L55+4
	movs	r3, #1
	mov	r2, r5
	mov	r0, r4
	bl	flipper_format_write_uint32
	cmp	r0, #0
	beq	.L2
	ldr	r1, .L55+8
	movs	r3, #1
	adds	r2, r5, #4
	mov	r0, r4
	bl	flipper_format_write_uint32
	cmp	r0, #0
	beq	.L2
	ldr	r1, .L55+12
	movs	r3, #1
	add	r2, r5, #8
	mov	r0, r4
	bl	flipper_format_write_uint32
	cmp	r0, #0
	beq	.L2
	ldr	r1, .L55+16
	movs	r3, #1
	add	r2, r5, #12
	mov	r0, r4
	bl	flipper_format_write_float
	cmp	r0, #0
	beq	.L2
	ldr	r1, .L55+20
	movs	r3, #1
	add	r2, r5, #16
	mov	r0, r4
	bl	flipper_format_write_bool
	cmp	r0, #0
	beq	.L2
	ldr	r1, .L55+24
	movs	r3, #1
	add	r2, r5, #17
	mov	r0, r4
	bl	flipper_format_write_bool
	cmp	r0, #0
	beq	.L2
	ldr	r1, .L55+28
	movs	r3, #1
	add	r2, r5, #20
	mov	r0, r4
	bl	flipper_format_write_uint32
	cmp	r0, #0
	beq	.L2
	ldr	r1, .L55+32
	movs	r3, #1
	add	r2, r5, #24
	mov	r0, r4
	bl	flipper_format_write_uint32
	cmp	r0, #0
	beq	.L2
	ldr	r1, .L55+36
	movs	r3, #1
	add	r2, r5, #28
	mov	r0, r4
	bl	flipper_format_write_float
	cmp	r0, #0
	beq	.L2
	ldr	r1, .L55+40
	movs	r3, #1
	add	r2, r5, #32
	mov	r0, r4
	bl	flipper_format_write_bool
	cmp	r0, #0
	beq	.L2
	ldr	r1, .L55+44
	movs	r3, #1
	add	r2, r5, #36
	mov	r0, r4
	bl	flipper_format_write_uint32
	cbz	r0, .L2
	ldr	r1, .L55+48
	movs	r3, #1
	add	r2, r5, #40
	mov	r0, r4
	bl	flipper_format_write_bool
	cbz	r0, .L2
	ldr	r1, .L55+52
	movs	r3, #1
	add	r2, r5, #44
	mov	r0, r4
	bl	flipper_format_write_uint32
	cbz	r0, .L2
	ldr	r1, .L55+56
	movs	r3, #1
	add	r2, r5, #48
	mov	r0, r4
	bl	flipper_format_write_bool
	cbz	r0, .L2
	ldr	r1, .L55+60
	movs	r3, #1
	add	r2, r5, #49
	mov	r0, r4
	bl	flipper_format_write_bool
	cbz	r0, .L2
	ldr	r1, .L55+64
	movs	r3, #1
	add	r2, r5, #52
	mov	r0, r4
	bl	flipper_format_write_float
	cbz	r0, .L2
	ldrb	r3, [r5, #56]	@ zero_extendqisi2
	str	r3, [sp, #4]
	ldr	r1, .L55+68
	movs	r3, #1
	add	r2, sp, #4
	mov	r0, r4
	bl	flipper_format_write_uint32
	cbnz	r0, .L3
.L2:
	movs	r0, #0
.L3:
	add	sp, sp, #12
	@ sp needed
	pop	{r4, r5, pc}
.L56:
	.align	2
.L55:
	.word	.LC0
	.word	.LC1
	.word	.LC2
	.word	.LC3
	.word	.LC4
	.word	.LC5
	.word	.LC6
	.word	.LC7
	.word	.LC8
	.word	.LC9
	.word	.LC10
	.word	.LC11
	.word	.LC12
	.word	.LC13
	.word	.LC14
	.word	.LC15
	.word	.LC16
	.word	.LC17
	.size	subghz_last_settings_write, .-subghz_last_settings_write
	.section	.text.subghz_last_settings_alloc,"ax",%progbits
	.align	1
	.global	subghz_last_settings_alloc
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_last_settings_alloc, %function
subghz_last_settings_alloc:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	movs	r0, #60
	b	malloc
	.size	subghz_last_settings_alloc, .-subghz_last_settings_alloc
	.section	.rodata.subghz_last_settings_load.str1.1,"aMS",%progbits,1
.LC18:
	.ascii	"storage\000"
.LC19:
	.ascii	"/ext/subghz/assets/last_subghz.settings\000"
.LC20:
	.ascii	"Error open file %s\000"
.LC21:
	.ascii	"SubGhzLastSettings\000"
	.section	.text.subghz_last_settings_load,"ax",%progbits
	.align	1
	.global	subghz_last_settings_load
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_last_settings_load, %function
subghz_last_settings_load:
	@ args = 0, pretend = 0, frame = 8
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r4, r5, r6, r7, r8, r9, r10, lr}
	movs	r3, #2
	ldr	r9, .L93+96
	ldr	r2, .L93
	str	r3, [r0, #8]
	str	r3, [r0, #24]
	mov	r10, #1
	ldr	r3, .L93+4
	str	r3, [r0, #28]	@ float
	str	r3, [r0, #52]	@ float
	str	r2, [r0, #12]	@ float
	strd	r9, r10, [r0]
	mov	r5, r0
	ldr	r0, .L93+8
	mov	r6, r1
	bl	furi_record_open
	mov	r8, r0
	bl	flipper_format_file_alloc
	mov	r4, r0
	bl	furi_string_alloc
	movs	r3, #0
	mov	r7, r0
	mov	r0, r8
	str	r3, [sp]
	bl	storage_sd_status
	cmp	r0, #0
	bne	.L60
	ldr	r1, .L93+12
	mov	r0, r4
	bl	flipper_format_file_open_existing
	cmp	r0, #0
	beq	.L60
	mov	r2, sp
	mov	r1, r7
	mov	r0, r4
	bl	flipper_format_read_header
	cmp	r0, #0
	beq	.L79
	mov	r0, r7
	bl	furi_string_get_cstr
	ldr	r1, .L93+16
	bl	strcmp
	cmp	r0, #0
	bne	.L79
	ldr	r3, [sp]
	cmp	r3, #3
	bne	.L79
	ldr	r1, .L93+20
	mov	r3, r10
	mov	r2, r5
	mov	r0, r4
	bl	flipper_format_read_uint32
	cbnz	r0, .L62
	mov	r0, r4
	bl	flipper_format_rewind
.L62:
	ldr	r1, .L93+24
	movs	r3, #1
	adds	r2, r5, #4
	mov	r0, r4
	bl	flipper_format_read_uint32
	cbnz	r0, .L63
	mov	r0, r4
	bl	flipper_format_rewind
.L63:
	ldr	r1, .L93+28
	movs	r3, #1
	add	r2, r5, #8
	mov	r0, r4
	bl	flipper_format_read_uint32
	cbnz	r0, .L64
	mov	r0, r4
	bl	flipper_format_rewind
.L64:
	ldr	r1, .L93+32
	movs	r3, #1
	add	r2, r5, #12
	mov	r0, r4
	bl	flipper_format_read_float
	cbnz	r0, .L65
	mov	r0, r4
	bl	flipper_format_rewind
.L65:
	ldr	r1, .L93+36
	movs	r3, #1
	add	r2, r5, #16
	mov	r0, r4
	bl	flipper_format_read_bool
	cbnz	r0, .L66
	mov	r0, r4
	bl	flipper_format_rewind
.L66:
	ldr	r1, .L93+40
	movs	r3, #1
	add	r2, r5, #17
	mov	r0, r4
	bl	flipper_format_read_bool
	cbnz	r0, .L67
	mov	r0, r4
	bl	flipper_format_rewind
.L67:
	ldr	r1, .L93+44
	movs	r3, #1
	add	r2, r5, #20
	mov	r0, r4
	bl	flipper_format_read_uint32
	cbnz	r0, .L68
	mov	r0, r4
	bl	flipper_format_rewind
.L68:
	ldr	r1, .L93+48
	movs	r3, #1
	add	r2, r5, #24
	mov	r0, r4
	bl	flipper_format_read_uint32
	cbnz	r0, .L69
	mov	r0, r4
	bl	flipper_format_rewind
.L69:
	ldr	r1, .L93+52
	movs	r3, #1
	add	r2, r5, #28
	mov	r0, r4
	bl	flipper_format_read_float
	cbnz	r0, .L70
	mov	r0, r4
	bl	flipper_format_rewind
.L70:
	ldr	r1, .L93+56
	movs	r3, #1
	add	r2, r5, #32
	mov	r0, r4
	bl	flipper_format_read_bool
	cbnz	r0, .L71
	mov	r0, r4
	bl	flipper_format_rewind
.L71:
	ldr	r1, .L93+60
	movs	r3, #1
	add	r2, r5, #36
	mov	r0, r4
	bl	flipper_format_read_uint32
	cbnz	r0, .L72
	mov	r0, r4
	bl	flipper_format_rewind
.L72:
	ldr	r1, .L93+64
	movs	r3, #1
	add	r2, r5, #40
	mov	r0, r4
	bl	flipper_format_read_bool
	cbnz	r0, .L73
	mov	r0, r4
	bl	flipper_format_rewind
.L73:
	ldr	r1, .L93+68
	movs	r3, #1
	add	r2, r5, #44
	mov	r0, r4
	bl	flipper_format_read_uint32
	cbnz	r0, .L74
	mov	r0, r4
	bl	flipper_format_rewind
.L74:
	ldr	r1, .L93+72
	movs	r3, #1
	add	r2, r5, #48
	mov	r0, r4
	bl	flipper_format_read_bool
	cbnz	r0, .L75
	mov	r0, r4
	bl	flipper_format_rewind
.L75:
	ldr	r1, .L93+76
	movs	r3, #1
	add	r2, r5, #49
	mov	r0, r4
	bl	flipper_format_read_bool
	cbnz	r0, .L76
	mov	r0, r4
	bl	flipper_format_rewind
.L76:
	ldr	r1, .L93+80
	movs	r3, #1
	add	r2, r5, #52
	mov	r0, r4
	bl	flipper_format_read_float
	cbnz	r0, .L77
	mov	r0, r4
	bl	flipper_format_rewind
.L77:
	movs	r3, #0
	str	r3, [sp, #4]
	ldr	r1, .L93+84
	movs	r3, #1
	add	r2, sp, #4
	mov	r0, r4
	bl	flipper_format_read_uint32
	cbnz	r0, .L78
	mov	r0, r4
	bl	flipper_format_rewind
.L78:
	ldr	r3, [sp, #4]
	strb	r3, [r5, #56]
.L79:
	mov	r0, r7
	bl	furi_string_free
	mov	r0, r4
	bl	flipper_format_file_close
	mov	r0, r4
	bl	flipper_format_free
	ldr	r0, .L93+8
	bl	furi_record_close
	ldr	r0, [r5]
	cbnz	r0, .L80
.L82:
	str	r9, [r5]
.L81:
	ldr	r3, [r5, #4]
	subs	r6, r6, #1
	cmp	r3, r6
	itt	hi
	movhi	r3, #1
	strhi	r3, [r5, #4]
	add	sp, sp, #8
	@ sp needed
	pop	{r4, r5, r6, r7, r8, r9, r10, pc}
.L60:
	ldr	r3, .L93+12
	ldr	r2, .L93+88
	ldr	r1, .L93+92
	movs	r0, #2
	bl	furi_log_print_format
	b	.L79
.L80:
	bl	furi_hal_subghz_is_frequency_valid
	cmp	r0, #0
	beq	.L82
	b	.L81
.L94:
	.align	2
.L93:
	.word	-1027997696
	.word	-1028390912
	.word	.LC18
	.word	.LC19
	.word	.LC0
	.word	.LC1
	.word	.LC2
	.word	.LC3
	.word	.LC4
	.word	.LC5
	.word	.LC6
	.word	.LC7
	.word	.LC8
	.word	.LC9
	.word	.LC10
	.word	.LC11
	.word	.LC12
	.word	.LC13
	.word	.LC14
	.word	.LC15
	.word	.LC16
	.word	.LC17
	.word	.LC20
	.word	.LC21
	.word	433920000
	.size	subghz_last_settings_load, .-subghz_last_settings_load
	.section	.text.subghz_last_settings_is_saved,"ax",%progbits
	.align	1
	.global	subghz_last_settings_is_saved
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_last_settings_is_saved, %function
subghz_last_settings_is_saved:
	@ args = 0, pretend = 0, frame = 256
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, r8, r9, lr}
	sub	sp, sp, #260
	mov	r4, r0
	bl	memmgr_heap_get_max_free_block
	cmp	r0, #4096
	bcc	.L102
	ldr	r0, .L110
	bl	furi_record_open
	bl	storage_file_alloc
	mov	r5, r0
	bl	flipper_format_string_alloc
	mov	r8, r0
	bl	flipper_format_get_raw_stream
	mov	r1, r8
	mov	r7, r0
	mov	r0, r4
	bl	subghz_last_settings_write
	cbnz	r0, .L97
.L104:
	movs	r4, #0
	b	.L98
.L97:
	movs	r3, #1
	ldr	r1, .L110+4
	mov	r2, r3
	mov	r0, r5
	bl	storage_file_open
	mov	r4, r0
	cmp	r0, #0
	beq	.L104
	mov	r0, r5
	bl	storage_file_size
	mov	r9, r0
	mov	r0, r7
	mov	r6, r1
	bl	stream_size
	cmp	r6, #0
	it	eq
	cmpeq	r9, r0
	bne	.L104
	mov	r0, r7
	bl	stream_rewind
.L101:
	movs	r2, #128
	mov	r1, sp
	mov	r0, r7
	bl	stream_read
	add	r1, sp, #128
	mov	r9, r0
	mov	r2, r0
	mov	r0, r5
	bl	storage_file_read
	cmp	r0, r9
	mov	r6, r0
	bne	.L104
	mov	r2, r0
	add	r1, sp, #128
	mov	r0, sp
	bl	memcmp
	cmp	r0, #0
	bne	.L104
	cmp	r6, #128
	beq	.L101
.L98:
	mov	r0, r8
	bl	flipper_format_free
	mov	r0, r5
	bl	storage_file_close
	mov	r0, r5
	bl	storage_file_free
	ldr	r0, .L110
	bl	furi_record_close
.L96:
	mov	r0, r4
	add	sp, sp, #260
	@ sp needed
	pop	{r4, r5, r6, r7, r8, r9, pc}
.L102:
	movs	r4, #0
	b	.L96
.L111:
	.align	2
.L110:
	.word	.LC18
	.word	.LC19
	.size	subghz_last_settings_is_saved, .-subghz_last_settings_is_saved
	.section	.rodata.subghz_last_settings_save.str1.1,"aMS",%progbits,1
.LC22:
	.ascii	"Error save file %s\000"
	.section	.text.subghz_last_settings_save,"ax",%progbits
	.align	1
	.global	subghz_last_settings_save
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_last_settings_save, %function
subghz_last_settings_save:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, lr}
	mov	r5, r0
	ldr	r0, .L122
	bl	furi_record_open
	mov	r6, r0
	bl	flipper_format_file_alloc
	mov	r4, r0
	mov	r0, r6
	bl	storage_sd_status
	cbz	r0, .L113
.L115:
	ldr	r3, .L122+4
	ldr	r2, .L122+8
	ldr	r1, .L122+12
	movs	r0, #2
	bl	furi_log_print_format
	movs	r5, #0
.L114:
	mov	r0, r4
	bl	flipper_format_file_close
	mov	r0, r4
	bl	flipper_format_free
	ldr	r0, .L122
	bl	furi_record_close
	mov	r0, r5
	pop	{r4, r5, r6, pc}
.L113:
	ldr	r1, .L122+4
	mov	r0, r4
	bl	flipper_format_file_open_always
	cmp	r0, #0
	beq	.L115
	mov	r0, r5
	mov	r1, r4
	bl	subghz_last_settings_write
	mov	r5, r0
	cmp	r0, #0
	beq	.L115
	b	.L114
.L123:
	.align	2
.L122:
	.word	.LC18
	.word	.LC19
	.word	.LC22
	.word	.LC21
	.size	subghz_last_settings_save, .-subghz_last_settings_save
