@ Main firmware build of applications/services/input/input_settings.c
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
	.file	"input_settings.c"
	.text
	.section	.rodata.input_settings_load.str1.1,"aMS",%progbits,1
.LC0:
	.ascii	"/int/.input.settings\000"
@ Furi log format
.LC1:
	.ascii	"Failed to load file, using defaults\000"
.LC2:
	.ascii	"InputSettings\000"
	.section	.text.input_settings_load,"ax",%progbits
	.align	1
	.global	input_settings_load
	.syntax unified
	.thumb
	.thumb_func
	.type	input_settings_load, %function
input_settings_load:
	@ args = 0, pretend = 0, frame = 8
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r2, r3, r4, lr}
	movs	r3, #0
	mov	r4, r0
	add	r2, sp, #15
	ldr	r0, .L15
	mov	r1, r3
	bl	saved_struct_get_metadata
	cbz	r0, .L6
	ldrb	r2, [sp, #15]	@ zero_extendqisi2
	cmp	r2, #1
	bne	.L3
	ldr	r0, .L15
	str	r2, [sp]
	movs	r3, #41
	add	r1, sp, #12
	bl	saved_struct_load
	cbz	r0, .L6
	ldrb	r3, [sp, #12]	@ zero_extendqisi2
	strb	r3, [r4]
.L14:
	movs	r3, #3
	strb	r3, [r4, #1]
.L1:
	add	sp, sp, #16
	@ sp needed
	pop	{r4, pc}
.L3:
	cmp	r2, #2
	bne	.L6
	ldr	r0, .L15
	str	r2, [sp]
	movs	r3, #41
	mov	r1, r4
	bl	saved_struct_load
	cmp	r0, #0
	bne	.L1
.L6:
	ldr	r2, .L15+4
	ldr	r1, .L15+8
	movs	r0, #3
	bl	furi_log_print_format
	movs	r3, #0
	strh	r3, [r4]	@ unaligned
	b	.L14
.L16:
	.align	2
.L15:
	.word	.LC0
	.word	.LC1
	.word	.LC2
	.size	input_settings_load, .-input_settings_load
	.section	.rodata.input_settings_save.str1.1,"aMS",%progbits,1
@ Furi log format
.LC3:
	.ascii	"Failed to save file\000"
	.section	.text.input_settings_save,"ax",%progbits
	.align	1
	.global	input_settings_save
	.syntax unified
	.thumb
	.thumb_func
	.type	input_settings_save, %function
input_settings_save:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r4, lr}
	movs	r4, #2
	mov	r1, r0
	str	r4, [sp]
	ldr	r0, .L19
	movs	r3, #41
	mov	r2, r4
	bl	saved_struct_save
	cbnz	r0, .L17
	ldr	r2, .L19+4
	ldr	r1, .L19+8
	mov	r0, r4
	add	sp, sp, #8
	@ sp needed
	pop	{r4, lr}
	b	furi_log_print_format
.L17:
	add	sp, sp, #8
	@ sp needed
	pop	{r4, pc}
.L20:
	.align	2
.L19:
	.word	.LC0
	.word	.LC3
	.word	.LC2
	.size	input_settings_save, .-input_settings_save
