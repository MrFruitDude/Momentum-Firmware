@ Main firmware build of applications/main/subghz/subghz_extended_freq.c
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
	.file	"subghz_extended_freq.c"
	.text
	.section	.rodata.subghz_extended_freq_apply.str1.1,"aMS",%progbits,1
@ Furi log format
.LC0:
	.ascii	"Loading settings\000"
.LC1:
	.ascii	"SubGhzExtendedFreq\000"
.LC2:
	.ascii	"storage\000"
.LC3:
	.ascii	"/ext/subghz/assets/extend_range.txt\000"
.LC4:
	.ascii	"use_ext_range_at_own_risk\000"
.LC5:
	.ascii	"ignore_default_tx_region\000"
	.section	.text.subghz_extended_freq_apply,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_extended_freq_apply, %function
subghz_extended_freq_apply:
	@ args = 0, pretend = 0, frame = 8
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r0, r1, r4, lr}
	ldr	r2, .L6
	ldr	r1, .L6+4
	movs	r0, #5
	bl	furi_log_print_format
	movs	r3, #0
	ldr	r0, .L6+8
	strb	r3, [sp, #6]
	strb	r3, [sp, #7]
	bl	furi_record_open
	bl	flipper_format_file_alloc
	ldr	r1, .L6+12
	mov	r4, r0
	bl	flipper_format_file_open_existing
	cbz	r0, .L2
	ldr	r1, .L6+16
	movs	r3, #1
	add	r2, sp, #6
	mov	r0, r4
	bl	flipper_format_read_bool
	ldr	r1, .L6+20
	movs	r3, #1
	add	r2, sp, #7
	mov	r0, r4
	bl	flipper_format_read_bool
	mov	r0, r4
	bl	flipper_format_file_close
.L2:
	ldrb	r0, [sp, #6]	@ zero_extendqisi2
	bl	furi_hal_subghz_set_extended_range
	ldrb	r0, [sp, #7]	@ zero_extendqisi2
	bl	furi_hal_subghz_set_bypass_region
	mov	r0, r4
	bl	flipper_format_free
	ldr	r0, .L6+8
	bl	furi_record_close
	movs	r0, #0
	add	sp, sp, #8
	@ sp needed
	pop	{r4, pc}
.L7:
	.align	2
.L6:
	.word	.LC0
	.word	.LC1
	.word	.LC2
	.word	.LC3
	.word	.LC4
	.word	.LC5
	.size	subghz_extended_freq_apply, .-subghz_extended_freq_apply
	.section	.text.subghz_extended_freq_mount_callback,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_extended_freq_mount_callback, %function
subghz_extended_freq_mount_callback:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	ldrb	r1, [r0]	@ zero_extendqisi2
	cbnz	r1, .L8
	ldr	r0, .L10
	mov	r2, #1024
	b	run_parallel
.L8:
	bx	lr
.L11:
	.align	2
.L10:
	.word	subghz_extended_freq_apply
	.size	subghz_extended_freq_mount_callback, .-subghz_extended_freq_mount_callback
	.section	.rodata.subghz_extended_freq.str1.1,"aMS",%progbits,1
@ Furi log format
.LC6:
	.ascii	"SD Card not ready, skipping settings\000"
	.section	.text.subghz_extended_freq,"ax",%progbits
	.align	1
	.global	subghz_extended_freq
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_extended_freq, %function
subghz_extended_freq:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	bl	furi_hal_is_normal_boot
	cbz	r0, .L12
	ldr	r0, .L16
	bl	furi_record_open
	mov	r4, r0
	bl	storage_get_pubsub
	ldr	r1, .L16+4
	movs	r2, #0
	bl	furi_pubsub_subscribe
	mov	r0, r4
	bl	storage_sd_status
	cbz	r0, .L14
	ldr	r2, .L16+8
	ldr	r1, .L16+12
	movs	r0, #5
	bl	furi_log_print_format
.L15:
	pop	{r4, lr}
	ldr	r0, .L16
	b	furi_record_close
.L14:
	bl	subghz_extended_freq_apply
	b	.L15
.L12:
	pop	{r4, pc}
.L17:
	.align	2
.L16:
	.word	.LC2
	.word	subghz_extended_freq_mount_callback
	.word	.LC6
	.word	.LC1
	.size	subghz_extended_freq, .-subghz_extended_freq
