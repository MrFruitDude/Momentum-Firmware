@ Main firmware build of applications/main/subghz/helpers/subghz_gps_plugin.c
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
	.file	"subghz_gps_plugin.c"
	.text
	.section	.rodata.subghz_gps_plugin_init.str1.1,"aMS",%progbits,1
.LC0:
	.ascii	"expansion\000"
.LC1:
	.ascii	"storage\000"
.LC2:
	.ascii	"/ext/apps_data/subghz_gps/plugins/subghz_gps.fal\000"
@ Furi log format
.LC3:
	.ascii	"Failed to preload GPS plugin. Code: %d\015"
	.ascii	"\012\000"
.LC4:
	.ascii	"SubGhzGPS\000"
@ Furi log format
.LC5:
	.ascii	"GPS plugin file is not a library\015\012"
	.ascii	"\000"
@ Furi log format
.LC6:
	.ascii	"Failed to load GPS plugin file. Code %d"
	.ascii	"\015\012\000"
.LC7:
	.ascii	"subghz_gps\000"
@ Furi log format
.LC8:
	.ascii	"GPS plugin type doesn't match\015\012\000"
@ Furi log format
.LC9:
	.ascii	"GPS plugin version %lu doesn't match\015"
	.ascii	"\012\000"
	.section	.text.subghz_gps_plugin_init,"ax",%progbits
	.align	1
	.global	subghz_gps_plugin_init
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_gps_plugin_init, %function
subghz_gps_plugin_init:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, r6, r7, lr}
	mov	r6, r0
	ldr	r0, .L12
	bl	furi_record_open
	bl	expansion_is_connected
	mov	r4, r0
	ldr	r0, .L12
	bl	furi_record_close
	cbnz	r4, .L2
	ldr	r0, .L12
	bl	furi_record_open
	bl	expansion_disable
	ldr	r0, .L12
	bl	furi_record_close
	ldr	r0, .L12+4
	bl	furi_record_open
	ldr	r3, .L12+8
	ldr	r1, [r3]
	bl	flipper_application_alloc
	ldr	r1, .L12+12
	mov	r4, r0
	bl	flipper_application_preload
	mov	r3, r0
	cbz	r0, .L3
	ldr	r2, .L12+16
.L10:
	ldr	r1, .L12+20
	movs	r0, #2
	bl	furi_log_print_format
.L4:
	mov	r0, r4
	bl	flipper_application_free
	ldr	r0, .L12+4
	bl	furi_record_close
	ldr	r0, .L12
	bl	furi_record_open
	bl	expansion_enable
	ldr	r0, .L12
	bl	furi_record_close
.L2:
	movs	r5, #0
	b	.L1
.L3:
	mov	r0, r4
	bl	flipper_application_is_plugin
	cbnz	r0, .L5
	ldr	r2, .L12+24
.L11:
	ldr	r1, .L12+20
	movs	r0, #2
	bl	furi_log_print_format
	b	.L4
.L5:
	mov	r0, r4
	bl	flipper_application_map_to_memory
	mov	r3, r0
	cbz	r0, .L6
	ldr	r2, .L12+28
	b	.L10
.L6:
	mov	r0, r4
	bl	flipper_application_plugin_get_descriptor
	ldr	r1, .L12+32
	mov	r5, r0
	ldr	r0, [r0]
	bl	strcmp
	cbz	r0, .L7
	ldr	r2, .L12+36
	b	.L11
.L7:
	ldr	r3, [r5, #4]
	cmp	r3, #1
	beq	.L8
	ldr	r2, .L12+40
	b	.L10
.L8:
	movw	r0, #1068
	ldr	r7, [r5, #8]
	bl	malloc
	mov	r1, r6
	str	r4, [r0]
	mov	r5, r0
	blx	r7
.L1:
	mov	r0, r5
	pop	{r3, r4, r5, r6, r7, pc}
.L13:
	.align	2
.L12:
	.word	.LC0
	.word	.LC1
	.word	firmware_api_interface
	.word	.LC2
	.word	.LC3
	.word	.LC4
	.word	.LC5
	.word	.LC6
	.word	.LC7
	.word	.LC8
	.word	.LC9
	.size	subghz_gps_plugin_init, .-subghz_gps_plugin_init
	.section	.text.subghz_gps_plugin_deinit,"ax",%progbits
	.align	1
	.global	subghz_gps_plugin_deinit
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_gps_plugin_deinit, %function
subghz_gps_plugin_deinit:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	mov	r4, r0
	ldr	r3, [r0, #1060]
	blx	r3
	ldr	r0, [r4]
	bl	flipper_application_free
	mov	r0, r4
	ldr	r4, .L15
	bl	free
	ldr	r0, .L15+4
	bl	furi_record_close
	mov	r0, r4
	bl	furi_record_open
	bl	expansion_enable
	mov	r0, r4
	pop	{r4, lr}
	b	furi_record_close
.L16:
	.align	2
.L15:
	.word	.LC0
	.word	.LC1
	.size	subghz_gps_plugin_deinit, .-subghz_gps_plugin_deinit
