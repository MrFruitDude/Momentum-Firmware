@ Main firmware build of applications/system/findmy/findmy_startup.c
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
	.file	"findmy_startup.c"
	.text
	.section	.text.findmy_startup_mount_callback,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	findmy_startup_mount_callback, %function
findmy_startup_mount_callback:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	ldrb	r1, [r0]	@ zero_extendqisi2
	cbnz	r1, .L1
	ldr	r0, .L3
	mov	r2, #2048
	b	run_parallel
.L1:
	bx	lr
.L4:
	.align	2
.L3:
	.word	findmy_startup_apply
	.size	findmy_startup_mount_callback, .-findmy_startup_mount_callback
	.section	.rodata.findmy_startup_apply.str1.1,"aMS",%progbits,1
@ Furi log format
.LC0:
	.ascii	"Loading state\000"
.LC1:
	.ascii	"FindMyStartup\000"
.LC2:
	.ascii	"bt\000"
@ Furi log format
.LC3:
	.ascii	"Activating beacon\000"
@ Furi log format
.LC4:
	.ascii	"Beacon not active, bailing\000"
	.section	.text.findmy_startup_apply,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	findmy_startup_apply, %function
findmy_startup_apply:
	@ args = 0, pretend = 0, frame = 48
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{lr}
	ldr	r2, .L11
	ldr	r1, .L11+4
	sub	sp, sp, #52
	movs	r0, #5
	bl	furi_log_print_format
	ldr	r0, .L11+8
	bl	furi_record_open
	ldr	r0, .L11+8
	bl	furi_record_close
	bl	furi_hal_bt_is_gatt_gap_supported
	cbz	r0, .L6
	add	r0, sp, #4
	bl	findmy_state_load
	cbz	r0, .L7
	movs	r0, #5
	ldr	r2, .L11+12
	ldr	r1, .L11+4
	bl	furi_log_print_format
	add	r0, sp, #4
	bl	findmy_state_apply
.L6:
	movs	r0, #0
	add	sp, sp, #52
	@ sp needed
	ldr	pc, [sp], #4
.L7:
	ldr	r2, .L11+16
	ldr	r1, .L11+4
	movs	r0, #5
	bl	furi_log_print_format
	b	.L6
.L12:
	.align	2
.L11:
	.word	.LC0
	.word	.LC1
	.word	.LC2
	.word	.LC3
	.word	.LC4
	.size	findmy_startup_apply, .-findmy_startup_apply
	.section	.rodata.findmy_startup.str1.1,"aMS",%progbits,1
.LC5:
	.ascii	"storage\000"
@ Furi log format
.LC6:
	.ascii	"SD Card not ready, skipping startup hoo"
	.ascii	"k\000"
	.section	.text.findmy_startup,"ax",%progbits
	.align	1
	.global	findmy_startup
	.syntax unified
	.thumb
	.thumb_func
	.type	findmy_startup, %function
findmy_startup:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	bl	furi_hal_is_normal_boot
	cbz	r0, .L13
	ldr	r0, .L17
	bl	furi_record_open
	mov	r4, r0
	bl	storage_get_pubsub
	ldr	r1, .L17+4
	movs	r2, #0
	bl	furi_pubsub_subscribe
	mov	r0, r4
	bl	storage_sd_status
	cbz	r0, .L15
	ldr	r2, .L17+8
	ldr	r1, .L17+12
	movs	r0, #5
	bl	furi_log_print_format
.L16:
	pop	{r4, lr}
	ldr	r0, .L17
	b	furi_record_close
.L15:
	bl	findmy_startup_apply
	b	.L16
.L13:
	pop	{r4, pc}
.L18:
	.align	2
.L17:
	.word	.LC5
	.word	findmy_startup_mount_callback
	.word	.LC6
	.word	.LC1
	.size	findmy_startup, .-findmy_startup
