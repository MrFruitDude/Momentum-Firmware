@ Main firmware build of lib/mjs/common/platforms/platform_flipper.c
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
	.file	"platform_flipper.c"
	.text
	.section	.rodata.cs_read_file.str1.1,"aMS",%progbits,1
.LC0:
	.ascii	"storage\000"
	.section	.text.cs_read_file,"ax",%progbits
	.align	1
	.global	cs_read_file
	.syntax unified
	.thumb
	.thumb_func
	.type	cs_read_file, %function
cs_read_file:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, lr}
	mov	r4, r0
	ldr	r0, .L10
	mov	r6, r1
	bl	furi_record_open
	bl	file_stream_alloc
	movs	r3, #1
	mov	r2, r3
	mov	r1, r4
	mov	r5, r0
	bl	file_stream_open
	cbnz	r0, .L2
.L4:
	movs	r4, #0
.L3:
	mov	r0, r5
	bl	file_stream_close
	ldr	r0, .L10
	bl	furi_record_close
	mov	r0, r5
	bl	stream_free
	b	.L1
.L2:
	mov	r0, r5
	bl	stream_size
	str	r0, [r6]
	adds	r0, r0, #1
	bl	malloc
	mov	r4, r0
	cmp	r0, #0
	beq	.L4
	mov	r0, r5
	bl	stream_rewind
	ldr	r2, [r6]
	mov	r1, r4
	mov	r0, r5
	bl	stream_read
	ldr	r3, [r6]
	cmp	r0, r3
	beq	.L5
	mov	r0, r5
	bl	file_stream_close
	ldr	r0, .L10
	bl	furi_record_close
	mov	r0, r5
	bl	stream_free
	mov	r0, r4
	bl	free
	movs	r4, #0
.L1:
	mov	r0, r4
	pop	{r4, r5, r6, pc}
.L5:
	movs	r3, #0
	strb	r3, [r4, r0]
	b	.L3
.L11:
	.align	2
.L10:
	.word	.LC0
	.size	cs_read_file, .-cs_read_file
	.section	.text.json_fread,"ax",%progbits
	.align	1
	.global	json_fread
	.syntax unified
	.thumb
	.thumb_func
	.type	json_fread, %function
json_fread:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	movs	r0, #0
	bx	lr
	.size	json_fread, .-json_fread
	.section	.text.json_vfprintf,"ax",%progbits
	.align	1
	.global	json_vfprintf
	.syntax unified
	.thumb
	.thumb_func
	.type	json_vfprintf, %function
json_vfprintf:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	movs	r0, #0
	bx	lr
	.size	json_vfprintf, .-json_vfprintf
	.section	.text.json_prettify_file,"ax",%progbits
	.align	1
	.global	json_prettify_file
	.syntax unified
	.thumb
	.thumb_func
	.type	json_prettify_file, %function
json_prettify_file:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	movs	r0, #0
	bx	lr
	.size	json_prettify_file, .-json_prettify_file
	.section	.text.json_printer_file,"ax",%progbits
	.align	1
	.global	json_printer_file
	.syntax unified
	.thumb
	.thumb_func
	.type	json_printer_file, %function
json_printer_file:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	movs	r0, #0
	bx	lr
	.size	json_printer_file, .-json_printer_file
	.section	.text.cs_log_print_prefix,"ax",%progbits
	.align	1
	.global	cs_log_print_prefix
	.syntax unified
	.thumb
	.thumb_func
	.type	cs_log_print_prefix, %function
cs_log_print_prefix:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	movs	r0, #0
	bx	lr
	.size	cs_log_print_prefix, .-cs_log_print_prefix
	.section	.text.cs_log_printf,"ax",%progbits
	.align	1
	.global	cs_log_printf
	.syntax unified
	.thumb
	.thumb_func
	.type	cs_log_printf, %function
cs_log_printf:
	@ args = 4, pretend = 16, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 1
	@ link register save eliminated.
	push	{r0, r1, r2, r3}
	add	sp, sp, #16
	bx	lr
	.size	cs_log_printf, .-cs_log_printf
