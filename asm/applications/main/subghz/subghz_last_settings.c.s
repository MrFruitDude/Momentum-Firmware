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
	ldr	r1, .L10
	movs	r2, #3
	mov	r0, r4
	bl	flipper_format_write_header_cstr
	cbz	r0, .L2
	ldr	r1, .L10+4
	mov	r3, r5
	movs	r2, #16
	mov	r0, r4
	bl	flipper_format_write_fields
	cbz	r0, .L2
	ldrb	r3, [r5, #56]	@ zero_extendqisi2
	str	r3, [sp, #4]
	ldr	r1, .L10+8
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
.L11:
	.align	2
.L10:
	.word	.LC0
	.word	subghz_last_settings_fields
	.word	.LC1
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
.LC2:
	.ascii	"storage\000"
.LC3:
	.ascii	"/ext/subghz/assets/last_subghz.settings\000"
@ Furi log format
.LC4:
	.ascii	"Error open file %s\000"
.LC5:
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
	ldr	r9, .L35+32
	ldr	r2, .L35
	str	r2, [r0, #12]	@ float
	movs	r3, #1
	strd	r9, r3, [r0]
	movs	r3, #2
	str	r3, [r0, #8]
	str	r3, [r0, #24]
	ldr	r3, .L35+4
	str	r3, [r0, #28]	@ float
	str	r3, [r0, #52]	@ float
	mov	r4, r0
	ldr	r0, .L35+8
	mov	r7, r1
	bl	furi_record_open
	mov	r6, r0
	bl	flipper_format_file_alloc
	mov	r5, r0
	bl	furi_string_alloc
	movs	r3, #0
	mov	r8, r0
	mov	r0, r6
	str	r3, [sp]
	bl	storage_sd_status
	cmp	r0, #0
	bne	.L15
	ldr	r1, .L35+12
	mov	r0, r5
	bl	flipper_format_file_open_existing
	cmp	r0, #0
	beq	.L15
	mov	r2, sp
	mov	r1, r8
	mov	r0, r5
	bl	flipper_format_read_header
	cbz	r0, .L20
	mov	r0, r8
	bl	furi_string_get_cstr
	ldr	r1, .L35+16
	bl	strcmp
	mov	r6, r0
	cbnz	r0, .L20
	ldr	r3, [sp]
	cmp	r3, #3
	bne	.L20
	ldr	r10, .L35+36
.L18:
	ldr	r1, [r10]
	mov	r3, r4
	mov	r2, r10
	mov	r0, r5
	bl	flipper_format_read_field
	cbnz	r0, .L17
	mov	r0, r5
	bl	flipper_format_rewind
.L17:
	adds	r6, r6, #1
	cmp	r6, #16
	add	r10, r10, #8
	bne	.L18
	movs	r3, #0
	str	r3, [sp, #4]
	ldr	r1, .L35+20
	movs	r3, #1
	add	r2, sp, #4
	mov	r0, r5
	bl	flipper_format_read_uint32
	cbnz	r0, .L19
	mov	r0, r5
	bl	flipper_format_rewind
.L19:
	ldr	r3, [sp, #4]
	strb	r3, [r4, #56]
.L20:
	mov	r0, r8
	bl	furi_string_free
	mov	r0, r5
	bl	flipper_format_file_close
	mov	r0, r5
	bl	flipper_format_free
	ldr	r0, .L35+8
	bl	furi_record_close
	ldr	r0, [r4]
	cbnz	r0, .L21
.L23:
	str	r9, [r4]
.L22:
	ldr	r3, [r4, #4]
	subs	r7, r7, #1
	cmp	r3, r7
	itt	hi
	movhi	r3, #1
	strhi	r3, [r4, #4]
	add	sp, sp, #8
	@ sp needed
	pop	{r4, r5, r6, r7, r8, r9, r10, pc}
.L15:
	ldr	r3, .L35+12
	ldr	r2, .L35+24
	ldr	r1, .L35+28
	movs	r0, #2
	bl	furi_log_print_format
	b	.L20
.L21:
	bl	furi_hal_subghz_is_frequency_valid
	cmp	r0, #0
	beq	.L23
	b	.L22
.L36:
	.align	2
.L35:
	.word	-1027997696
	.word	-1028390912
	.word	.LC2
	.word	.LC3
	.word	.LC0
	.word	.LC1
	.word	.LC4
	.word	.LC5
	.word	433920000
	.word	subghz_last_settings_fields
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
	bcc	.L44
	ldr	r0, .L52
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
	cbnz	r0, .L39
.L46:
	movs	r4, #0
	b	.L40
.L39:
	movs	r3, #1
	ldr	r1, .L52+4
	mov	r2, r3
	mov	r0, r5
	bl	storage_file_open
	mov	r4, r0
	cmp	r0, #0
	beq	.L46
	mov	r0, r5
	bl	storage_file_size
	mov	r9, r0
	mov	r0, r7
	mov	r6, r1
	bl	stream_size
	cmp	r6, #0
	it	eq
	cmpeq	r9, r0
	bne	.L46
	mov	r0, r7
	bl	stream_rewind
.L43:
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
	bne	.L46
	mov	r2, r0
	add	r1, sp, #128
	mov	r0, sp
	bl	memcmp
	cmp	r0, #0
	bne	.L46
	cmp	r6, #128
	beq	.L43
.L40:
	mov	r0, r8
	bl	flipper_format_free
	mov	r0, r5
	bl	storage_file_close
	mov	r0, r5
	bl	storage_file_free
	ldr	r0, .L52
	bl	furi_record_close
.L38:
	mov	r0, r4
	add	sp, sp, #260
	@ sp needed
	pop	{r4, r5, r6, r7, r8, r9, pc}
.L44:
	movs	r4, #0
	b	.L38
.L53:
	.align	2
.L52:
	.word	.LC2
	.word	.LC3
	.size	subghz_last_settings_is_saved, .-subghz_last_settings_is_saved
	.section	.rodata.subghz_last_settings_save.str1.1,"aMS",%progbits,1
@ Furi log format
.LC6:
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
	ldr	r0, .L64
	bl	furi_record_open
	mov	r6, r0
	bl	flipper_format_file_alloc
	mov	r4, r0
	mov	r0, r6
	bl	storage_sd_status
	cbz	r0, .L55
.L57:
	ldr	r3, .L64+4
	ldr	r2, .L64+8
	ldr	r1, .L64+12
	movs	r0, #2
	bl	furi_log_print_format
	movs	r5, #0
.L56:
	mov	r0, r4
	bl	flipper_format_file_close
	mov	r0, r4
	bl	flipper_format_free
	ldr	r0, .L64
	bl	furi_record_close
	mov	r0, r5
	pop	{r4, r5, r6, pc}
.L55:
	ldr	r1, .L64+4
	mov	r0, r4
	bl	flipper_format_file_open_always
	cmp	r0, #0
	beq	.L57
	mov	r0, r5
	mov	r1, r4
	bl	subghz_last_settings_write
	mov	r5, r0
	cmp	r0, #0
	beq	.L57
	b	.L56
.L65:
	.align	2
.L64:
	.word	.LC2
	.word	.LC3
	.word	.LC6
	.word	.LC5
	.size	subghz_last_settings_save, .-subghz_last_settings_save
	.section	.rodata.str1.1,"aMS",%progbits,1
.LC7:
	.ascii	"Frequency\000"
.LC8:
	.ascii	"Preset\000"
.LC9:
	.ascii	"FeedbackLevel\000"
.LC10:
	.ascii	"FATrigger\000"
.LC11:
	.ascii	"ProtocolNames\000"
.LC12:
	.ascii	"Hopping\000"
.LC13:
	.ascii	"IgnoreFilter\000"
.LC14:
	.ascii	"Filter\000"
.LC15:
	.ascii	"RSSI\000"
.LC16:
	.ascii	"DelOldSignals\000"
.LC17:
	.ascii	"GpsBaudrate\000"
.LC18:
	.ascii	"RemoveDuplicates\000"
.LC19:
	.ascii	"Repeater\000"
.LC20:
	.ascii	"Sound\000"
.LC21:
	.ascii	"Autosave\000"
.LC22:
	.ascii	"HoppingThreshold\000"
	.section	.rodata.subghz_last_settings_fields,"a"
	.align	2
	.type	subghz_last_settings_fields, %object
	.size	subghz_last_settings_fields, 128
subghz_last_settings_fields:
	.word	.LC7
	.byte	5
	.byte	1
	.short	0
	.word	.LC8
	.byte	5
	.byte	1
	.short	4
	.word	.LC9
	.byte	5
	.byte	1
	.short	8
	.word	.LC10
	.byte	3
	.byte	1
	.short	12
	.word	.LC11
	.byte	7
	.byte	1
	.short	16
	.word	.LC12
	.byte	7
	.byte	1
	.short	17
	.word	.LC13
	.byte	5
	.byte	1
	.short	20
	.word	.LC14
	.byte	5
	.byte	1
	.short	24
	.word	.LC15
	.byte	3
	.byte	1
	.short	28
	.word	.LC16
	.byte	7
	.byte	1
	.short	32
	.word	.LC17
	.byte	5
	.byte	1
	.short	36
	.word	.LC18
	.byte	7
	.byte	1
	.short	40
	.word	.LC19
	.byte	5
	.byte	1
	.short	44
	.word	.LC20
	.byte	7
	.byte	1
	.short	48
	.word	.LC21
	.byte	7
	.byte	1
	.short	49
	.word	.LC22
	.byte	3
	.byte	1
	.short	52
