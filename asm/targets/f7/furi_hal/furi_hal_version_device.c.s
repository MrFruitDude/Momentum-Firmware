@ Main firmware build of targets/f7/furi_hal/furi_hal_version_device.c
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
	.file	"furi_hal_version_device.c"
	.text
	.section	.text.furi_hal_version_do_i_belong_here,"ax",%progbits
	.align	1
	.global	furi_hal_version_do_i_belong_here
	.syntax unified
	.thumb
	.thumb_func
	.type	furi_hal_version_do_i_belong_here, %function
furi_hal_version_do_i_belong_here:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, lr}
	bl	furi_hal_version_get_hw_target
	cmp	r0, #7
	beq	.L3
	bl	furi_hal_version_get_hw_target
	clz	r0, r0
	lsrs	r0, r0, #5
.L2:
	pop	{r3, pc}
.L3:
	movs	r0, #1
	b	.L2
	.size	furi_hal_version_do_i_belong_here, .-furi_hal_version_do_i_belong_here
	.section	.rodata.furi_hal_version_get_model_name.str1.1,"aMS",%progbits,1
.LC0:
	.ascii	"Flipper Zero\000"
	.section	.text.furi_hal_version_get_model_name,"ax",%progbits
	.align	1
	.global	furi_hal_version_get_model_name
	.syntax unified
	.thumb
	.thumb_func
	.type	furi_hal_version_get_model_name, %function
furi_hal_version_get_model_name:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	ldr	r0, .L5
	bx	lr
.L6:
	.align	2
.L5:
	.word	.LC0
	.size	furi_hal_version_get_model_name, .-furi_hal_version_get_model_name
	.section	.rodata.furi_hal_version_get_model_code.str1.1,"aMS",%progbits,1
.LC1:
	.ascii	"FZ.1\000"
	.section	.text.furi_hal_version_get_model_code,"ax",%progbits
	.align	1
	.global	furi_hal_version_get_model_code
	.syntax unified
	.thumb
	.thumb_func
	.type	furi_hal_version_get_model_code, %function
furi_hal_version_get_model_code:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	ldr	r0, .L8
	bx	lr
.L9:
	.align	2
.L8:
	.word	.LC1
	.size	furi_hal_version_get_model_code, .-furi_hal_version_get_model_code
	.section	.rodata.furi_hal_version_get_fcc_id.str1.1,"aMS",%progbits,1
.LC2:
	.ascii	"2A2V6-FZ\000"
	.section	.text.furi_hal_version_get_fcc_id,"ax",%progbits
	.align	1
	.global	furi_hal_version_get_fcc_id
	.syntax unified
	.thumb
	.thumb_func
	.type	furi_hal_version_get_fcc_id, %function
furi_hal_version_get_fcc_id:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	ldr	r0, .L11
	bx	lr
.L12:
	.align	2
.L11:
	.word	.LC2
	.size	furi_hal_version_get_fcc_id, .-furi_hal_version_get_fcc_id
	.section	.rodata.furi_hal_version_get_ic_id.str1.1,"aMS",%progbits,1
.LC3:
	.ascii	"27624-FZ\000"
	.section	.text.furi_hal_version_get_ic_id,"ax",%progbits
	.align	1
	.global	furi_hal_version_get_ic_id
	.syntax unified
	.thumb
	.thumb_func
	.type	furi_hal_version_get_ic_id, %function
furi_hal_version_get_ic_id:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	ldr	r0, .L14
	bx	lr
.L15:
	.align	2
.L14:
	.word	.LC3
	.size	furi_hal_version_get_ic_id, .-furi_hal_version_get_ic_id
	.section	.rodata.furi_hal_version_get_mic_id.str1.1,"aMS",%progbits,1
.LC4:
	.ascii	"210-175991\000"
	.section	.text.furi_hal_version_get_mic_id,"ax",%progbits
	.align	1
	.global	furi_hal_version_get_mic_id
	.syntax unified
	.thumb
	.thumb_func
	.type	furi_hal_version_get_mic_id, %function
furi_hal_version_get_mic_id:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	ldr	r0, .L17
	bx	lr
.L18:
	.align	2
.L17:
	.word	.LC4
	.size	furi_hal_version_get_mic_id, .-furi_hal_version_get_mic_id
	.section	.rodata.furi_hal_version_get_srrc_id.str1.1,"aMS",%progbits,1
.LC5:
	.ascii	"2023DJ16420\000"
	.section	.text.furi_hal_version_get_srrc_id,"ax",%progbits
	.align	1
	.global	furi_hal_version_get_srrc_id
	.syntax unified
	.thumb
	.thumb_func
	.type	furi_hal_version_get_srrc_id, %function
furi_hal_version_get_srrc_id:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	ldr	r0, .L20
	bx	lr
.L21:
	.align	2
.L20:
	.word	.LC5
	.size	furi_hal_version_get_srrc_id, .-furi_hal_version_get_srrc_id
	.section	.rodata.furi_hal_version_get_ncc_id.str1.1,"aMS",%progbits,1
.LC6:
	.ascii	"CCAJ23LP34D0T3\000"
	.section	.text.furi_hal_version_get_ncc_id,"ax",%progbits
	.align	1
	.global	furi_hal_version_get_ncc_id
	.syntax unified
	.thumb
	.thumb_func
	.type	furi_hal_version_get_ncc_id, %function
furi_hal_version_get_ncc_id:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	ldr	r0, .L23
	bx	lr
.L24:
	.align	2
.L23:
	.word	.LC6
	.size	furi_hal_version_get_ncc_id, .-furi_hal_version_get_ncc_id
