@ Main firmware build of targets/f7/fatfs/fatfs.c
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
	.file	"fatfs.c"
	.text
	.section	.text.fatfs_init,"ax",%progbits
	.align	1
	.global	fatfs_init
	.syntax unified
	.thumb
	.thumb_func
	.type	fatfs_init, %function
fatfs_init:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	ldr	r1, .L2
	ldr	r0, .L2+4
	b	FATFS_LinkDriver
.L3:
	.align	2
.L2:
	.word	fatfs_path
	.word	sd_fatfs_driver
	.size	fatfs_init, .-fatfs_init
	.section	.text.get_fattime,"ax",%progbits
	.align	1
	.global	get_fattime
	.syntax unified
	.thumb
	.thumb_func
	.type	get_fattime, %function
get_fattime:
	@ args = 0, pretend = 0, frame = 16
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r2, r3, r4, lr}
	add	r0, sp, #4
	bl	furi_hal_rtc_get_datetime
	ldrb	r3, [sp, #7]	@ zero_extendqisi2
	ldrb	r2, [sp, #8]	@ zero_extendqisi2
	ldrh	r0, [sp, #10]
	lsls	r3, r3, #16
	orr	r3, r3, r2, lsl #21
	ldrb	r2, [sp, #6]	@ zero_extendqisi2
	orrs	r3, r3, r2
	ldrb	r2, [sp, #4]	@ zero_extendqisi2
	orr	r3, r3, r2, lsl #11
	ldrb	r2, [sp, #5]	@ zero_extendqisi2
	subw	r0, r0, #1980
	orr	r3, r3, r2, lsl #5
	orr	r0, r3, r0, lsl #25
	add	sp, sp, #20
	@ sp needed
	ldr	pc, [sp], #4
	.size	get_fattime, .-get_fattime
	.global	fatfs_object
	.section	.bss.fatfs_object,"aw",%nobits
	.align	2
	.type	fatfs_object, %object
	.size	fatfs_object, 568
fatfs_object:
	.space	568
	.global	fatfs_path
	.section	.bss.fatfs_path,"aw",%nobits
	.type	fatfs_path, %object
	.size	fatfs_path, 4
fatfs_path:
	.space	4
