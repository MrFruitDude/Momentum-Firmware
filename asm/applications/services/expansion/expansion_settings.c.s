@ Main firmware build of applications/services/expansion/expansion_settings.c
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
	.file	"expansion_settings.c"
	.text
	.section	.rodata.expansion_settings_load.str1.1,"aMS",%progbits,1
.LC0:
	.ascii	"/int/.expansion.settings\000"
@ Furi log format
.LC1:
	.ascii	"Failed to load file, using defaults\000"
.LC2:
	.ascii	"ExpansionSettings\000"
	.section	.text.expansion_settings_load,"ax",%progbits
	.align	1
	.global	expansion_settings_load
	.syntax unified
	.thumb
	.thumb_func
	.type	expansion_settings_load, %function
expansion_settings_load:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r2, r4, r5, lr}
	movs	r3, #0
	str	r3, [sp]
	mov	r1, r0
	mov	r4, r0
	movs	r3, #234
	ldr	r0, .L3
	movs	r2, #1
	bl	saved_struct_load
	mov	r5, r0
	cbnz	r0, .L1
	ldr	r2, .L3+4
	ldr	r1, .L3+8
	movs	r0, #3
	bl	furi_log_print_format
	strb	r5, [r4]
.L1:
	add	sp, sp, #12
	@ sp needed
	pop	{r4, r5, pc}
.L4:
	.align	2
.L3:
	.word	.LC0
	.word	.LC1
	.word	.LC2
	.size	expansion_settings_load, .-expansion_settings_load
	.section	.rodata.expansion_settings_save.str1.1,"aMS",%progbits,1
@ Furi log format
.LC3:
	.ascii	"Failed to save file\000"
	.section	.text.expansion_settings_save,"ax",%progbits
	.align	1
	.global	expansion_settings_save
	.syntax unified
	.thumb
	.thumb_func
	.type	expansion_settings_save, %function
expansion_settings_save:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r2, lr}
	movs	r3, #0
	mov	r1, r0
	str	r3, [sp]
	ldr	r0, .L7
	movs	r3, #234
	movs	r2, #1
	bl	saved_struct_save
	cbnz	r0, .L5
	ldr	r2, .L7+4
	ldr	r1, .L7+8
	movs	r0, #2
	add	sp, sp, #12
	@ sp needed
	ldr	lr, [sp], #4
	b	furi_log_print_format
.L5:
	add	sp, sp, #12
	@ sp needed
	ldr	pc, [sp], #4
.L8:
	.align	2
.L7:
	.word	.LC0
	.word	.LC3
	.word	.LC2
	.size	expansion_settings_save, .-expansion_settings_save
