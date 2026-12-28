@ Main firmware build of applications/services/cli/cli_main_shell.c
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
	.file	"cli_main_shell.c"
	.text
	.section	.rodata.cli_main_motd.str1.1,"aMS",%progbits,1
.LC0:
	.ascii	"-dirty\000"
.LC1:
	.ascii	"\000"
.LC2:
	.ascii	"\033[38;2;255;130;0m\015\012              _.-------"
	.ascii	".._                    -,\015\012          .-\"```\""
	.ascii	"--..,,_/ /`-,               -,  \\ \015\012       ."
	.ascii	":\"          /:/  /'\\  \\     ,_...,  `. |  |\015\012"
	.ascii	"      /       ,----/:/  /`\\ _\\~`_-\"`     _;\015\012"
	.ascii	"     '      / /`\"\"\"'\\ \\ \\.~`_-'      ,-\"'/ \015"
	.ascii	"\012    |      | |  0    | | .-'      ,/`  /\015\012"
	.ascii	"   |    ,..\\ \\     ,.-\"`       ,/`    /\015\012 "
	.ascii	" ;    :    `/`\"\"\\`           ,/--==,/-----,\015\012"
	.ascii	"  |    `-...|        -.___-Z:_______J...---;\015\012"
	.ascii	"  :         `                           _-'\015\012"
	.ascii	" _L_  _     ___  ___  ___  ___  ____--\"`___  _    "
	.ascii	" ___\015\012| __|| |   |_ _|| _ \\| _ \\| __|| _ \\"
	.ascii	"   / __|| |   |_ _|\015\012| _| | |__  | | |  _/|  "
	.ascii	"_/| _| |   /  | (__ | |__  | |\015\012|_|  |____||_"
	.ascii	"__||_|  |_|  |___||_|_\\   \\___||____||___|\015\012"
	.ascii	"\015\012\033[97mWelcome to Flipper Zero Command Lin"
	.ascii	"e Interface!\015\012Read the manual: https://docs.f"
	.ascii	"lipper.net/development/cli\015\012Run `help` or `?`"
	.ascii	" to list available commands\015\012\015\012\033[0m\000"
.LC3:
	.ascii	"Firmware version: %s %s (%s%s built on %s)\015\012\000"
	.section	.text.cli_main_motd,"ax",%progbits
	.align	1
	.global	cli_main_motd
	.syntax unified
	.thumb
	.thumb_func
	.type	cli_main_motd, %function
cli_main_motd:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r4, r5, r6, r7, r8, lr}
	ldr	r0, .L8
	bl	printf
	bl	furi_hal_version_get_firmware_version
	mov	r4, r0
	cbz	r0, .L1
	bl	version_get_gitbranch
	mov	r5, r0
	mov	r0, r4
	bl	version_get_version
	mov	r6, r0
	mov	r0, r4
	bl	version_get_githash
	mov	r7, r0
	mov	r0, r4
	bl	version_get_dirty_flag
	ldr	r3, .L8+4
	ldr	r2, .L8+8
	cmp	r0, #0
	ite	eq
	moveq	r8, r3
	movne	r8, r2
	mov	r0, r4
	bl	version_get_builddate
	mov	r3, r7
	strd	r8, r0, [sp]
	mov	r2, r6
	ldr	r0, .L8+12
	mov	r1, r5
	bl	printf
.L1:
	add	sp, sp, #8
	@ sp needed
	pop	{r4, r5, r6, r7, r8, pc}
.L9:
	.align	2
.L8:
	.word	.LC2
	.word	.LC1
	.word	.LC0
	.word	.LC3
	.size	cli_main_motd, .-cli_main_motd
	.global	cli_main_ext_config
	.section	.rodata.str1.1,"aMS",%progbits,1
.LC4:
	.ascii	"/ext/apps_data/cli/plugins\000"
.LC5:
	.ascii	"cli_\000"
.LC6:
	.ascii	"cli\000"
	.section	.rodata.cli_main_ext_config,"a"
	.align	2
	.type	cli_main_ext_config, %object
	.size	cli_main_ext_config, 12
cli_main_ext_config:
	.word	.LC4
	.word	.LC5
	.word	.LC6
