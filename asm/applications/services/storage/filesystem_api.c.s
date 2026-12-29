@ Main firmware build of applications/services/storage/filesystem_api.c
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
	.file	"filesystem_api.c"
	.text
	.section	.rodata.filesystem_api_error_get_desc.str1.1,"aMS",%progbits,1
.LC0:
	.ascii	"unknown error\000"
	.section	.text.filesystem_api_error_get_desc,"ax",%progbits
	.align	1
	.global	filesystem_api_error_get_desc
	.syntax unified
	.thumb
	.thumb_func
	.type	filesystem_api_error_get_desc, %function
filesystem_api_error_get_desc:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	cmp	r0, #9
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
	.size	filesystem_api_error_get_desc, .-filesystem_api_error_get_desc
	.section	.text.file_info_is_dir,"ax",%progbits
	.align	1
	.global	file_info_is_dir
	.syntax unified
	.thumb
	.thumb_func
	.type	file_info_is_dir, %function
file_info_is_dir:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, lr}
	cbnz	r0, .L7
	mov	ip, #2
	.syntax unified
	sukima31:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L7:
	ldrb	r0, [r0]	@ zero_extendqisi2
	and	r0, r0, #1
	pop	{r3, pc}
	.size	file_info_is_dir, .-file_info_is_dir
	.section	.rodata.str1.1,"aMS",%progbits,1
.LC1:
	.ascii	"OK\000"
.LC2:
	.ascii	"filesystem not ready\000"
.LC3:
	.ascii	"file/dir already exist\000"
.LC4:
	.ascii	"file/dir not exist\000"
.LC5:
	.ascii	"invalid parameter\000"
.LC6:
	.ascii	"access denied\000"
.LC7:
	.ascii	"invalid name/path\000"
.LC8:
	.ascii	"internal error\000"
.LC9:
	.ascii	"function not implemented\000"
.LC10:
	.ascii	"file is already open\000"
	.section	.rodata.CSWTCH.1,"a"
	.align	2
	.type	CSWTCH.1, %object
	.size	CSWTCH.1, 40
CSWTCH.1:
	.word	.LC1
	.word	.LC2
	.word	.LC3
	.word	.LC4
	.word	.LC5
	.word	.LC6
	.word	.LC7
	.word	.LC8
	.word	.LC9
	.word	.LC10
