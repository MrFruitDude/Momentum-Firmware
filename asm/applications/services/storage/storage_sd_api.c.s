@ Main firmware build of applications/services/storage/storage_sd_api.c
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
	.file	"storage_sd_api.c"
	.text
	.section	.rodata.sd_api_get_fs_type_text.str1.1,"aMS",%progbits,1
.LC0:
	.ascii	"UNKNOWN\000"
	.section	.text.sd_api_get_fs_type_text,"ax",%progbits
	.align	1
	.global	sd_api_get_fs_type_text
	.syntax unified
	.thumb
	.thumb_func
	.type	sd_api_get_fs_type_text, %function
sd_api_get_fs_type_text:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	subs	r0, r0, #1
	uxtb	r0, r0
	cmp	r0, #3
	itte	ls
	ldrls	r3, .L4
	ldrls	r0, [r3, r0, lsl #2]
	ldrhi	r0, .L4+4
	bx	lr
.L5:
	.align	2
.L4:
	.word	CSWTCH.1
	.word	.LC0
	.size	sd_api_get_fs_type_text, .-sd_api_get_fs_type_text
	.section	.rodata.str1.1,"aMS",%progbits,1
.LC1:
	.ascii	"FAT12\000"
.LC2:
	.ascii	"FAT16\000"
.LC3:
	.ascii	"FAT32\000"
.LC4:
	.ascii	"EXFAT\000"
	.section	.rodata.CSWTCH.1,"a"
	.align	2
	.type	CSWTCH.1, %object
	.size	CSWTCH.1, 16
CSWTCH.1:
	.word	.LC1
	.word	.LC2
	.word	.LC3
	.word	.LC4
