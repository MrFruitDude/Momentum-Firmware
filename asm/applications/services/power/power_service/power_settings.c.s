@ Main firmware build of applications/services/power/power_service/power_settings.c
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
	.file	"power_settings.c"
	.text
	.section	.rodata.power_settings_load.str1.1,"aMS",%progbits,1
.LC0:
	.ascii	"/int/.power.settings\000"
@ Furi log format
.LC1:
	.ascii	"Failed to load file, using defaults\000"
.LC2:
	.ascii	"PowerSettings\000"
	.section	.text.power_settings_load,"ax",%progbits
	.align	1
	.global	power_settings_load
	.syntax unified
	.thumb
	.thumb_func
	.type	power_settings_load, %function
power_settings_load:
	@ args = 0, pretend = 0, frame = 8
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r2, r3, r4, r5, r6, lr}
	movs	r3, #0
	mov	r4, r0
	add	r2, sp, #15
	ldr	r0, .L11
	mov	r1, r3
	bl	saved_struct_get_metadata
	cbz	r0, .L5
	ldrb	r6, [sp, #15]	@ zero_extendqisi2
	cmp	r6, #2
	bne	.L3
	ldr	r0, .L11
	str	r6, [sp]
	movs	r3, #33
	movs	r2, #8
	mov	r1, r4
	bl	saved_struct_load
	cbnz	r0, .L1
.L5:
	ldr	r2, .L11+4
	ldr	r1, .L11+8
	movs	r0, #3
	bl	furi_log_print_format
	movs	r3, #0
	str	r3, [r4]	@ unaligned
	str	r3, [r4, #4]	@ unaligned
.L1:
	add	sp, sp, #16
	@ sp needed
	pop	{r4, r5, r6, pc}
.L3:
	cmp	r6, #1
	bne	.L5
	movs	r0, #4
	bl	malloc
	str	r6, [sp]
	mov	r5, r0
	mov	r1, r0
	movs	r3, #33
	ldr	r0, .L11
	movs	r2, #4
	bl	saved_struct_load
	cbnz	r0, .L7
	mov	r0, r5
	bl	free
	b	.L5
.L7:
	ldr	r3, [r5]
	str	r3, [r4]
	mov	r0, r5
	movs	r3, #0
	strb	r3, [r4, #4]
	add	sp, sp, #16
	@ sp needed
	pop	{r4, r5, r6, lr}
	b	free
.L12:
	.align	2
.L11:
	.word	.LC0
	.word	.LC1
	.word	.LC2
	.size	power_settings_load, .-power_settings_load
	.section	.rodata.power_settings_save.str1.1,"aMS",%progbits,1
@ Furi log format
.LC3:
	.ascii	"Failed to save file\000"
	.section	.text.power_settings_save,"ax",%progbits
	.align	1
	.global	power_settings_save
	.syntax unified
	.thumb
	.thumb_func
	.type	power_settings_save, %function
power_settings_save:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r4, lr}
	movs	r4, #2
	mov	r1, r0
	str	r4, [sp]
	ldr	r0, .L15
	movs	r3, #33
	movs	r2, #8
	bl	saved_struct_save
	cbnz	r0, .L13
	ldr	r2, .L15+4
	ldr	r1, .L15+8
	mov	r0, r4
	add	sp, sp, #8
	@ sp needed
	pop	{r4, lr}
	b	furi_log_print_format
.L13:
	add	sp, sp, #8
	@ sp needed
	pop	{r4, pc}
.L16:
	.align	2
.L15:
	.word	.LC0
	.word	.LC3
	.word	.LC2
	.size	power_settings_save, .-power_settings_save
