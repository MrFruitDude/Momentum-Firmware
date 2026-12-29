@ Main firmware build of applications/system/updater/cli/updater_cli.c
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
	.file	"updater_cli.c"
	.text
	.section	.rodata.updater_cli_restore.str1.1,"aMS",%progbits,1
.LC0:
	.ascii	"OK\000"
.LC1:
	.ascii	"FAIL\000"
.LC2:
	.ascii	"Restore /int from '%s'\015\012\000"
.LC3:
	.ascii	"storage\000"
.LC4:
	.ascii	"Result: %s\015\012\000"
	.section	.text.updater_cli_restore,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	updater_cli_restore, %function
updater_cli_restore:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, lr}
	mov	r5, r0
	bl	furi_string_get_cstr
	mov	r1, r0
	ldr	r0, .L4
	bl	printf
	ldr	r0, .L4+4
	bl	furi_record_open
	mov	r4, r0
	mov	r0, r5
	bl	furi_string_get_cstr
	mov	r1, r0
	mov	r0, r4
	bl	int_backup_unpack
	mov	r4, r0
	ldr	r0, .L4+4
	bl	furi_record_close
	ldr	r3, .L4+8
	ldr	r1, .L4+12
	ldr	r0, .L4+16
	cmp	r4, #0
	it	ne
	movne	r1, r3
	pop	{r3, r4, r5, lr}
	b	printf
.L5:
	.align	2
.L4:
	.word	.LC2
	.word	.LC3
	.word	.LC0
	.word	.LC1
	.word	.LC4
	.size	updater_cli_restore, .-updater_cli_restore
	.section	.rodata.updater_cli_backup.str1.1,"aMS",%progbits,1
.LC5:
	.ascii	"Backup /int to '%s'\015\012\000"
	.section	.text.updater_cli_backup,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	updater_cli_backup, %function
updater_cli_backup:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, lr}
	mov	r5, r0
	bl	furi_string_get_cstr
	mov	r1, r0
	ldr	r0, .L9
	bl	printf
	ldr	r0, .L9+4
	bl	furi_record_open
	mov	r4, r0
	mov	r0, r5
	bl	furi_string_get_cstr
	mov	r1, r0
	mov	r0, r4
	bl	int_backup_create
	mov	r4, r0
	ldr	r0, .L9+4
	bl	furi_record_close
	ldr	r3, .L9+8
	ldr	r1, .L9+12
	ldr	r0, .L9+16
	cmp	r4, #0
	it	ne
	movne	r1, r3
	pop	{r3, r4, r5, lr}
	b	printf
.L10:
	.align	2
.L9:
	.word	.LC5
	.word	.LC3
	.word	.LC0
	.word	.LC1
	.word	.LC4
	.size	updater_cli_backup, .-updater_cli_backup
	.section	.rodata.updater_cli_help.str1.1,"aMS",%progbits,1
.LC6:
	.ascii	"Commands:\015\012\011install /ext/path/to/update.fu"
	.ascii	"f - verify & apply update package\015\012\011backup"
	.ascii	" /ext/path/to/backup.tar - create internal storage "
	.ascii	"backup\015\012\011restore /ext/path/to/backup.tar -"
	.ascii	" restore internal storage backup\015\000"
	.section	.text.updater_cli_help,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	updater_cli_help, %function
updater_cli_help:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	ldr	r0, .L12
	b	puts
.L13:
	.align	2
.L12:
	.word	.LC6
	.size	updater_cli_help, .-updater_cli_help
	.section	.text.updater_cli_ep,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	updater_cli_ep, %function
updater_cli_ep:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, r8, lr}
	mov	r6, r1
	bl	furi_string_alloc
	mov	r5, r0
	mov	r1, r0
	mov	r0, r6
	bl	args_read_string_and_trim
	cbnz	r0, .L15
.L16:
	ldr	r0, .L21
	bl	puts
.L20:
	mov	r0, r5
	pop	{r4, r5, r6, r7, r8, lr}
	b	furi_string_free
.L15:
	mov	r0, r6
	bl	furi_string_empty
	mov	r4, r0
	cmp	r0, #0
	bne	.L16
	ldr	r7, .L21+4
.L18:
	ldr	r1, [r7, r4, lsl #3]
	mov	r0, r5
	add	r8, r7, r4, lsl #3
	bl	furi_string_cmp_str
	cbnz	r0, .L17
	ldr	r3, [r8, #4]
	mov	r0, r6
	blx	r3
	b	.L20
.L17:
	adds	r4, r4, #1
	cmp	r4, #4
	bne	.L18
	mov	r0, r5
	bl	furi_string_free
	pop	{r4, r5, r6, r7, r8, lr}
	ldr	r0, .L21
	b	puts
.L22:
	.align	2
.L21:
	.word	.LC6
	.word	update_cli_subcommands
	.size	updater_cli_ep, .-updater_cli_ep
	.section	.rodata.updater_start_app.str1.1,"aMS",%progbits,1
.LC7:
	.ascii	"loader\000"
.LC8:
	.ascii	"UpdaterApp\000"
	.section	.text.updater_start_app,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	updater_start_app, %function
updater_start_app:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, lr}
	bl	furi_hal_rtc_get_boot_mode
	cmp	r0, #2
	beq	.L24
	cmp	r0, #4
	bne	.L23
.L24:
	ldr	r0, .L29
	bl	furi_record_open
	movs	r3, #0
	mov	r2, r3
	ldr	r1, .L29+4
	bl	loader_start
	pop	{r3, lr}
	ldr	r0, .L29
	b	furi_record_close
.L23:
	pop	{r3, pc}
.L30:
	.align	2
.L29:
	.word	.LC7
	.word	.LC8
	.size	updater_start_app, .-updater_start_app
	.section	.rodata.updater_cli_install.str1.1,"aMS",%progbits,1
.LC9:
	.ascii	"Verifying update package at '%s'\015\012\000"
.LC10:
	.ascii	"Error: %s. Stopping update.\015\012\000"
.LC11:
	.ascii	"OK.\015\012Restarting to apply update. BRB\015\000"
	.section	.text.updater_cli_install,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	updater_cli_install, %function
updater_cli_install:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	mov	r4, r0
	bl	furi_string_get_cstr
	mov	r1, r0
	ldr	r0, .L33
	bl	printf
	mov	r0, r4
	bl	furi_string_get_cstr
	bl	update_operation_prepare
	cbz	r0, .L32
	bl	update_operation_describe_preparation_result
	pop	{r4, lr}
	mov	r1, r0
	ldr	r0, .L33+4
	b	printf
.L32:
	ldr	r0, .L33+8
	bl	puts
	movs	r0, #100
	bl	furi_delay_ms
	bl	furi_hal_power_reset
.L34:
	.align	2
.L33:
	.word	.LC9
	.word	.LC10
	.word	.LC11
	.size	updater_cli_install, .-updater_cli_install
	.section	.rodata.updater_on_system_start.str1.1,"aMS",%progbits,1
.LC12:
	.ascii	"cli\000"
.LC13:
	.ascii	"update\000"
	.section	.text.updater_on_system_start,"ax",%progbits
	.align	1
	.global	updater_on_system_start
	.syntax unified
	.thumb
	.thumb_func
	.type	updater_on_system_start, %function
updater_on_system_start:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r2, r4, r5, lr}
	ldr	r5, .L36
	movs	r4, #0
	mov	r0, r5
	bl	furi_record_open
	mov	r2, r4
	ldr	r3, .L36+4
	ldr	r1, .L36+8
	str	r4, [sp]
	bl	cli_registry_add_command
	mov	r0, r5
	bl	furi_record_close
	ldr	r0, .L36+12
	mov	r2, r4
	mov	r1, r4
	add	sp, sp, #12
	@ sp needed
	pop	{r4, r5, lr}
	b	furi_timer_pending_callback
.L37:
	.align	2
.L36:
	.word	.LC12
	.word	updater_cli_ep
	.word	.LC13
	.word	updater_start_app
	.size	updater_on_system_start, .-updater_on_system_start
	.section	.rodata.str1.1,"aMS",%progbits,1
.LC14:
	.ascii	"install\000"
.LC15:
	.ascii	"backup\000"
.LC16:
	.ascii	"restore\000"
.LC17:
	.ascii	"help\000"
	.section	.rodata.update_cli_subcommands,"a"
	.align	2
	.type	update_cli_subcommands, %object
	.size	update_cli_subcommands, 32
update_cli_subcommands:
	.word	.LC14
	.word	updater_cli_install
	.word	.LC15
	.word	updater_cli_backup
	.word	.LC16
	.word	updater_cli_restore
	.word	.LC17
	.word	updater_cli_help
