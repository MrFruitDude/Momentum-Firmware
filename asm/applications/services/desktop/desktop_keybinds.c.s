@ Main firmware build of applications/services/desktop/desktop_keybinds.c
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
	.file	"desktop_keybinds.c"
	.text
	.section	.rodata.desktop_keybinds_load.str1.1,"aMS",%progbits,1
.LC0:
	.ascii	"/int/.desktop_keybinds.txt\000"
.LC1:
	.ascii	"%s%s\000"
@ Furi log format
.LC2:
	.ascii	"Failed to load file, using defaults\000"
.LC3:
	.ascii	"DesktopKeybinds\000"
	.section	.text.desktop_keybinds_load,"ax",%progbits
	.align	1
	.global	desktop_keybinds_load
	.syntax unified
	.thumb
	.thumb_func
	.type	desktop_keybinds_load, %function
desktop_keybinds_load:
	@ args = 0, pretend = 0, frame = 8
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r2, r4, r5, r6, r7, r8, r9, r10, fp, lr}
	ldr	fp, .L15+20
	mov	r6, r0
	mov	r8, r1
	movs	r5, #0
.L2:
	add	r9, r5, fp
	add	r7, r5, r8
	movs	r4, #4
.L5:
	ldr	r0, [r7], #4
	ldr	r1, [r9], #4
	cbz	r0, .L3
	bl	furi_string_set_str
.L4:
	subs	r4, r4, #1
	bne	.L5
	cbnz	r5, .L6
	movs	r5, #16
	b	.L2
.L3:
	mov	r0, r1
	bl	furi_string_alloc_set_str
	str	r0, [r7, #-4]
	b	.L4
.L6:
	ldr	r0, [r6, #76]
	bl	flipper_format_file_alloc
	mov	r6, r0
	bl	furi_string_alloc
	ldr	r1, .L15
	mov	r7, r0
	mov	r0, r6
	bl	flipper_format_file_open_existing
	cbnz	r0, .L7
.L8:
	ldr	r2, .L15+4
	ldr	r1, .L15+8
	movs	r0, #3
	bl	furi_log_print_format
.L11:
	mov	r0, r7
	bl	furi_string_free
	mov	r0, r6
	add	sp, sp, #12
	@ sp needed
	pop	{r4, r5, r6, r7, r8, r9, r10, fp, lr}
	b	flipper_format_free
.L9:
	adds	r5, r5, #1
	cmp	r5, #4
	bne	.L10
	cmp	r4, #0
	bne	.L11
	movs	r4, #1
.L7:
	lsls	r3, r4, #2
	str	r3, [sp]
	ldr	r3, .L15+12
	ldr	r10, .L15+24
	add	r3, r3, r4, lsl #2
	add	r9, r8, r4, lsl #4
	movs	r5, #0
	str	r3, [sp, #4]
.L10:
	ldr	r2, [sp, #4]
	ldr	r1, .L15+16
	ldr	r2, [r2]
	ldr	r3, [r10], #4
	mov	r0, r7
	bl	furi_string_printf
	mov	r0, r7
	bl	furi_string_get_cstr
	ldr	r2, [r9], #4
	mov	r1, r0
	mov	r0, r6
	bl	flipper_format_read_string
	cmp	r0, #0
	bne	.L9
	ldr	r3, [sp]
	add	r3, r3, r5
	ldr	r1, [fp, r3, lsl #2]
	ldr	r0, [r8, r3, lsl #2]
	bl	furi_string_set_str
	b	.L8
.L16:
	.align	2
.L15:
	.word	.LC0
	.word	.LC2
	.word	.LC3
	.word	desktop_keybind_types
	.word	.LC1
	.word	desktop_keybinds_defaults
	.word	desktop_keybind_keys
	.size	desktop_keybinds_load, .-desktop_keybinds_load
	.section	.rodata.desktop_keybinds_save.str1.1,"aMS",%progbits,1
@ Furi log format
.LC4:
	.ascii	"Failed to save file\000"
	.section	.text.desktop_keybinds_save,"ax",%progbits
	.align	1
	.global	desktop_keybinds_save
	.syntax unified
	.thumb
	.thumb_func
	.type	desktop_keybinds_save, %function
desktop_keybinds_save:
	@ args = 0, pretend = 0, frame = 8
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r2, r4, r5, r6, r7, r8, r9, r10, fp, lr}
	ldr	r0, [r0, #76]
	mov	r4, r1
	bl	flipper_format_file_alloc
	mov	r5, r0
	bl	furi_string_alloc
	ldr	r1, .L29
	mov	r6, r0
	mov	r0, r5
	bl	flipper_format_file_open_always
	cbz	r0, .L18
	ldr	r7, .L29+4
	add	fp, r7, #8
.L19:
	ldr	r10, .L29+20
	mov	r9, r4
	mov	r8, #4
.L20:
	ldr	r2, [r7]
	ldr	r1, .L29+8
	ldr	r3, [r10], #4
	mov	r0, r6
	bl	furi_string_printf
	mov	r0, r6
	bl	furi_string_get_cstr
	str	r0, [sp, #4]
	ldr	r0, [r9], #4
	bl	furi_string_get_cstr
	ldr	r1, [sp, #4]
	mov	r2, r0
	mov	r0, r5
	bl	flipper_format_write_string_cstr
	cbz	r0, .L18
	subs	r8, r8, #1
	bne	.L20
	adds	r7, r7, #4
	cmp	r7, fp
	add	r4, r4, #16
	bne	.L19
.L21:
	mov	r0, r6
	bl	furi_string_free
	mov	r0, r5
	add	sp, sp, #12
	@ sp needed
	pop	{r4, r5, r6, r7, r8, r9, r10, fp, lr}
	b	flipper_format_free
.L18:
	ldr	r2, .L29+12
	ldr	r1, .L29+16
	movs	r0, #2
	bl	furi_log_print_format
	b	.L21
.L30:
	.align	2
.L29:
	.word	.LC0
	.word	desktop_keybind_types
	.word	.LC1
	.word	.LC4
	.word	.LC3
	.word	desktop_keybind_keys
	.size	desktop_keybinds_save, .-desktop_keybinds_save
	.section	.text.desktop_keybinds_free,"ax",%progbits
	.align	1
	.global	desktop_keybinds_free
	.syntax unified
	.thumb
	.thumb_func
	.type	desktop_keybinds_free, %function
desktop_keybinds_free:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, lr}
	mov	r5, r0
	subs	r4, r0, #4
	add	r6, r0, #12
.L32:
	ldr	r0, [r4, #4]!
	bl	furi_string_free
	cmp	r4, r6
	bne	.L32
	adds	r5, r5, #28
.L33:
	ldr	r0, [r4, #4]!
	bl	furi_string_free
	cmp	r4, r5
	bne	.L33
	pop	{r4, r5, r6, pc}
	.size	desktop_keybinds_free, .-desktop_keybinds_free
	.section	.rodata.desktop_keybinds_migrate.str1.1,"aMS",%progbits,1
.LC5:
	.ascii	"/int/.desktop.keybinds\000"
.LC6:
	.ascii	"_\000"
.LC7:
	.ascii	"/ext/apps/Misc/nightstand.fap\000"
.LC8:
	.ascii	"Clock\000"
.LC9:
	.ascii	"RFID\000"
.LC10:
	.ascii	"125 kHz RFID\000"
.LC11:
	.ascii	"SubGHz\000"
.LC12:
	.ascii	"Sub-GHz\000"
.LC13:
	.ascii	"Xtreme\000"
.LC14:
	.ascii	"Momentum\000"
	.section	.text.desktop_keybinds_migrate,"ax",%progbits
	.align	1
	.global	desktop_keybinds_migrate
	.syntax unified
	.thumb
	.thumb_func
	.type	desktop_keybinds_migrate, %function
desktop_keybinds_migrate:
	@ args = 0, pretend = 0, frame = 544
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, r8, r9, r10, fp, lr}
	ldr	r1, .L55
	sub	sp, sp, #556
	mov	r7, r0
	ldr	r0, [r0, #76]
	bl	storage_common_exists
	mov	r5, r0
	cmp	r0, #0
	bne	.L37
	movs	r3, #1
	str	r3, [sp]
	ldr	r0, .L55+4
	movs	r3, #20
	mov	r2, #512
	add	r1, sp, #40
	bl	saved_struct_load
	cmp	r0, #0
	beq	.L37
	add	r6, sp, #40
	add	r8, sp, #8
.L39:
	mov	fp, r8
	mov	r10, r6
	mov	r9, #4
.L45:
	mov	r0, r10
	bl	furi_string_alloc_set_str
	mov	r4, r0
	bl	furi_string_empty
	cbz	r0, .L40
	ldr	r1, .L55+8
.L54:
	mov	r0, r4
	bl	furi_string_set_str
.L41:
	subs	r9, r9, #1
	str	r4, [fp], #4
	add	r10, r10, #64
	bne	.L45
	add	r6, r6, #256
	add	r8, r8, #16
	cbnz	r5, .L46
	movs	r5, #4
	b	.L39
.L40:
	ldr	r1, .L55+12
	mov	r0, r4
	bl	furi_string_equal_str
	cbz	r0, .L42
	ldr	r1, .L55+16
	b	.L54
.L42:
	ldr	r1, .L55+20
	mov	r0, r4
	bl	furi_string_equal_str
	cbz	r0, .L43
	ldr	r1, .L55+24
	b	.L54
.L43:
	ldr	r1, .L55+28
	mov	r0, r4
	bl	furi_string_equal_str
	cbz	r0, .L44
	ldr	r1, .L55+32
	b	.L54
.L44:
	ldr	r1, .L55+36
	mov	r0, r4
	bl	furi_string_equal_str
	cmp	r0, #0
	beq	.L41
	ldr	r1, .L55+40
	b	.L54
.L46:
	mov	r0, r7
	add	r1, sp, #8
	bl	desktop_keybinds_save
	add	r0, sp, #8
	bl	desktop_keybinds_free
.L37:
	ldr	r1, .L55+4
	ldr	r0, [r7, #76]
	add	sp, sp, #556
	@ sp needed
	pop	{r4, r5, r6, r7, r8, r9, r10, fp, lr}
	b	storage_common_remove
.L56:
	.align	2
.L55:
	.word	.LC0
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
	.size	desktop_keybinds_migrate, .-desktop_keybinds_migrate
	.section	.rodata.desktop_run_keybind.str1.1,"aMS",%progbits,1
.LC15:
	.ascii	"Apps Menu\000"
.LC16:
	.ascii	"Apps\000"
.LC17:
	.ascii	"Archive\000"
.LC18:
	.ascii	"\000"
.LC19:
	.ascii	"/ext/apps/Tools/nightstand.fap\000"
.LC20:
	.ascii	"Device Info\000"
.LC21:
	.ascii	"about_battery\000"
.LC22:
	.ascii	"Power\000"
.LC23:
	.ascii	"Lock Menu\000"
.LC24:
	.ascii	"Lock Keypad\000"
.LC25:
	.ascii	"Lock with PIN\000"
.LC26:
	.ascii	"Wipe Device\000"
.LC27:
	.ascii	"Storage\000"
	.section	.text.desktop_run_keybind,"ax",%progbits
	.align	1
	.global	desktop_run_keybind
	.syntax unified
	.thumb
	.thumb_func
	.type	desktop_run_keybind, %function
desktop_run_keybind:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	subs	r3, r1, #2
	cmp	r3, #1
	push	{r4, r5, r6, r7, r8, r9, r10, lr}
	mov	r5, r0
	bhi	.L57
	cmp	r2, #3
	bhi	.L57
	ldr	r3, .L74
	ldrb	r9, [r3, r1]	@ zero_extendqisi2
	ldr	r3, .L74+4
	ldrb	r7, [r3, r2]	@ zero_extendqisi2
	bl	furi_string_alloc
	mov	r4, r0
	ldr	r0, [r5, #76]
	bl	flipper_format_file_alloc
	ldr	r1, .L74+8
	mov	r6, r0
	bl	flipper_format_file_open_existing
	cbnz	r0, .L59
	mov	r0, r6
	bl	flipper_format_free
.L60:
	ldr	r2, .L74+12
	ldr	r1, .L74+16
	movs	r0, #3
	bl	furi_log_print_format
	add	r7, r7, r9, lsl #2
	ldr	r3, .L74+20
	mov	r0, r4
	ldr	r1, [r3, r7, lsl #2]
	bl	furi_string_set_str
	b	.L61
.L59:
	ldr	r3, .L74+24
	ldr	r0, .L74+28
	ldr	r2, [r3, r7, lsl #2]
	ldr	r3, .L74+32
	ldr	r1, [r3, r9, lsl #2]
	bl	furi_string_alloc_printf
	mov	r10, r0
	bl	furi_string_get_cstr
	mov	r2, r4
	mov	r1, r0
	mov	r0, r6
	bl	flipper_format_read_string
	mov	r8, r0
	mov	r0, r10
	bl	furi_string_free
	mov	r0, r6
	bl	flipper_format_free
	cmp	r8, #0
	beq	.L60
.L61:
	ldr	r1, .L74+36
	mov	r0, r4
	bl	furi_string_equal_str
	mov	r7, r0
	cbnz	r0, .L62
	ldr	r1, .L74+40
	mov	r0, r4
	bl	furi_string_equal_str
	mov	r6, r0
	cbz	r0, .L63
	ldr	r1, .L74+44
	mov	r2, r7
.L72:
	ldr	r0, [r5, #72]
	bl	loader_start_detached_with_gui_error
	b	.L62
.L63:
	ldr	r1, .L74+48
	mov	r0, r4
	bl	furi_string_equal_str
	cbz	r0, .L64
	mov	r1, r6
	mov	r0, r5
	bl	desktop_launch_archive
.L62:
	mov	r0, r4
	pop	{r4, r5, r6, r7, r8, r9, r10, lr}
	b	furi_string_free
.L64:
	ldr	r1, .L74+52
	mov	r0, r4
	bl	furi_string_equal_str
	cbz	r0, .L65
	ldr	r2, .L74+56
	ldr	r1, .L74+60
	b	.L72
.L65:
	ldr	r1, .L74+64
	mov	r0, r4
	bl	furi_string_equal_str
	cbz	r0, .L66
	ldr	r2, .L74+68
	ldr	r1, .L74+72
	b	.L72
.L66:
	ldr	r1, .L74+76
	mov	r0, r4
	bl	furi_string_equal_str
	cbz	r0, .L67
	movs	r1, #1
.L73:
	ldr	r0, [r5, #8]
	bl	view_dispatcher_send_custom_event
	b	.L62
.L67:
	ldr	r1, .L74+80
	mov	r0, r4
	bl	furi_string_equal_str
	mov	r6, r0
	cbz	r0, .L68
	movs	r1, #44
	b	.L73
.L68:
	ldr	r1, .L74+84
	mov	r0, r4
	bl	furi_string_equal_str
	cbz	r0, .L69
	mov	r1, r6
	b	.L73
.L69:
	ldr	r1, .L74+88
	mov	r0, r4
	bl	furi_string_equal_str
	cbz	r0, .L70
	ldr	r2, .L74+88
	ldr	r1, .L74+92
	b	.L72
.L70:
	mov	r0, r4
	bl	furi_string_get_cstr
	mov	r6, r0
	mov	r1, r0
	ldr	r0, [r5, #76]
	bl	storage_common_exists
	cbz	r0, .L71
	mov	r0, r6
	bl	run_with_default_app
	b	.L62
.L71:
	movs	r2, #0
	mov	r1, r6
	b	.L72
.L57:
	pop	{r4, r5, r6, r7, r8, r9, r10, pc}
.L75:
	.align	2
.L74:
	.word	keybind_types
	.word	keybind_keys
	.word	.LC0
	.word	.LC2
	.word	.LC3
	.word	desktop_keybinds_defaults
	.word	desktop_keybind_keys
	.word	.LC1
	.word	desktop_keybind_types
	.word	.LC6
	.word	.LC15
	.word	.LC16
	.word	.LC17
	.word	.LC8
	.word	.LC18
	.word	.LC19
	.word	.LC20
	.word	.LC21
	.word	.LC22
	.word	.LC23
	.word	.LC24
	.word	.LC25
	.word	.LC26
	.word	.LC27
	.size	desktop_run_keybind, .-desktop_run_keybind
	.section	.rodata.keybind_keys,"a"
	.type	keybind_keys, %object
	.size	keybind_keys, 4
keybind_keys:
	.byte	0
	.byte	1
	.byte	2
	.byte	3
	.section	.rodata.keybind_types,"a"
	.type	keybind_types, %object
	.size	keybind_types, 4
keybind_types:
	.space	2
	.byte	0
	.byte	1
	.global	desktop_keybind_keys
	.section	.rodata.str1.1,"aMS",%progbits,1
.LC28:
	.ascii	"Up\000"
.LC29:
	.ascii	"Down\000"
.LC30:
	.ascii	"Right\000"
.LC31:
	.ascii	"Left\000"
	.section	.data.desktop_keybind_keys,"aw"
	.align	2
	.type	desktop_keybind_keys, %object
	.size	desktop_keybind_keys, 16
desktop_keybind_keys:
	.word	.LC28
	.word	.LC29
	.word	.LC30
	.word	.LC31
	.global	desktop_keybind_types
	.section	.rodata.str1.1
.LC32:
	.ascii	"Press\000"
.LC33:
	.ascii	"Hold\000"
	.section	.data.desktop_keybind_types,"aw"
	.align	2
	.type	desktop_keybind_types, %object
	.size	desktop_keybind_types, 8
desktop_keybind_types:
	.word	.LC32
	.word	.LC33
	.global	desktop_keybinds_defaults
	.section	.rodata.str1.1
.LC34:
	.ascii	"Passport\000"
	.section	.data.desktop_keybinds_defaults,"aw"
	.align	2
	.type	desktop_keybinds_defaults, %object
	.size	desktop_keybinds_defaults, 32
desktop_keybinds_defaults:
	.word	.LC23
	.word	.LC17
	.word	.LC34
	.word	.LC8
	.word	.LC6
	.word	.LC6
	.word	.LC20
	.word	.LC25
