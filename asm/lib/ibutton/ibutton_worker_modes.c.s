@ Main firmware build of lib/ibutton/ibutton_worker_modes.c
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
	.file	"ibutton_worker_modes.c"
	.text
	.section	.text.ibutton_worker_mode_idle_start,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	ibutton_worker_mode_idle_start, %function
ibutton_worker_mode_idle_start:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	bx	lr
	.size	ibutton_worker_mode_idle_start, .-ibutton_worker_mode_idle_start
	.section	.text.ibutton_worker_mode_emulate_stop,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	ibutton_worker_mode_emulate_stop, %function
ibutton_worker_mode_emulate_stop:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, lr}
	ldrd	r1, r0, [r0]
	bl	ibutton_protocols_emulate_stop
	pop	{r3, lr}
	b	furi_hal_rfid_pins_reset
	.size	ibutton_worker_mode_emulate_stop, .-ibutton_worker_mode_emulate_stop
	.section	.text.ibutton_worker_mode_emulate_start,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	ibutton_worker_mode_emulate_start, %function
ibutton_worker_mode_emulate_start:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	mov	r4, r0
	bl	furi_hal_rfid_pins_reset
	bl	furi_hal_rfid_pin_pull_pulldown
	ldrd	r1, r0, [r4]
	pop	{r4, lr}
	b	ibutton_protocols_emulate_start
	.size	ibutton_worker_mode_emulate_start, .-ibutton_worker_mode_emulate_start
	.section	.text.ibutton_worker_mode_write_copy_tick,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	ibutton_worker_mode_write_copy_tick, %function
ibutton_worker_mode_write_copy_tick:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	mov	r4, r0
	ldrd	r1, r0, [r0]
	bl	ibutton_protocols_write_copy
	ldr	r3, [r4, #24]
	cbz	r3, .L4
	eor	r1, r0, #1
	lsls	r1, r1, #1
	ldr	r0, [r4, #32]
	and	r1, r1, #254
	pop	{r4, lr}
	bx	r3	@ indirect register sibling call
.L4:
	pop	{r4, pc}
	.size	ibutton_worker_mode_write_copy_tick, .-ibutton_worker_mode_write_copy_tick
	.section	.rodata.ibutton_worker_mode_read_stop.str1.1,"aMS",%progbits,1
.LC0:
	.ascii	"power\000"
	.section	.text.ibutton_worker_mode_read_stop,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	ibutton_worker_mode_read_stop, %function
ibutton_worker_mode_read_stop:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	ldr	r4, .L7
	mov	r0, r4
	bl	furi_record_open
	movs	r1, #0
	bl	power_enable_otg
	mov	r0, r4
	pop	{r4, lr}
	b	furi_record_close
.L8:
	.align	2
.L7:
	.word	.LC0
	.size	ibutton_worker_mode_read_stop, .-ibutton_worker_mode_read_stop
	.section	.text.ibutton_worker_mode_write_common_stop,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	ibutton_worker_mode_write_common_stop, %function
ibutton_worker_mode_write_common_stop:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	b	ibutton_worker_mode_read_stop
	.size	ibutton_worker_mode_write_common_stop, .-ibutton_worker_mode_write_common_stop
	.section	.text.ibutton_worker_mode_read_start,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	ibutton_worker_mode_read_start, %function
ibutton_worker_mode_read_start:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	ldr	r4, .L11
	mov	r0, r4
	bl	furi_record_open
	movs	r1, #1
	bl	power_enable_otg
	mov	r0, r4
	pop	{r4, lr}
	b	furi_record_close
.L12:
	.align	2
.L11:
	.word	.LC0
	.size	ibutton_worker_mode_read_start, .-ibutton_worker_mode_read_start
	.section	.text.ibutton_worker_mode_write_common_start,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	ibutton_worker_mode_write_common_start, %function
ibutton_worker_mode_write_common_start:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	b	ibutton_worker_mode_read_start
	.size	ibutton_worker_mode_write_common_start, .-ibutton_worker_mode_write_common_start
	.section	.text.ibutton_worker_mode_write_id_tick,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	ibutton_worker_mode_write_id_tick, %function
ibutton_worker_mode_write_id_tick:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	mov	r4, r0
	ldrd	r1, r0, [r0]
	bl	ibutton_protocols_write_id
	ldr	r3, [r4, #24]
	cbz	r3, .L14
	eor	r1, r0, #1
	lsls	r1, r1, #1
	ldr	r0, [r4, #32]
	and	r1, r1, #254
	pop	{r4, lr}
	bx	r3	@ indirect register sibling call
.L14:
	pop	{r4, pc}
	.size	ibutton_worker_mode_write_id_tick, .-ibutton_worker_mode_write_id_tick
	.section	.text.ibutton_worker_mode_read_tick,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	ibutton_worker_mode_read_tick, %function
ibutton_worker_mode_read_tick:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	mov	r4, r0
	ldrd	r1, r0, [r0]
	bl	ibutton_protocols_read
	cbz	r0, .L16
	ldr	r3, [r4, #20]
	cbz	r3, .L18
	ldr	r0, [r4, #32]
	blx	r3
.L18:
	mov	r0, r4
	movs	r1, #0
	pop	{r4, lr}
	b	ibutton_worker_switch_mode
.L16:
	pop	{r4, pc}
	.size	ibutton_worker_mode_read_tick, .-ibutton_worker_mode_read_tick
	.section	.text.ibutton_worker_mode_idle_stop,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	ibutton_worker_mode_idle_stop, %function
ibutton_worker_mode_idle_stop:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	bx	lr
	.size	ibutton_worker_mode_idle_stop, .-ibutton_worker_mode_idle_stop
	.section	.text.ibutton_worker_mode_emulate_tick,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	ibutton_worker_mode_emulate_tick, %function
ibutton_worker_mode_emulate_tick:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	bx	lr
	.size	ibutton_worker_mode_emulate_tick, .-ibutton_worker_mode_emulate_tick
	.section	.text.ibutton_worker_mode_idle_tick,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	ibutton_worker_mode_idle_tick, %function
ibutton_worker_mode_idle_tick:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	bx	lr
	.size	ibutton_worker_mode_idle_tick, .-ibutton_worker_mode_idle_tick
	.global	ibutton_worker_modes
	.section	.rodata.ibutton_worker_modes,"a"
	.align	2
	.type	ibutton_worker_modes, %object
	.size	ibutton_worker_modes, 80
ibutton_worker_modes:
	.word	-1
	.word	ibutton_worker_mode_idle_start
	.word	ibutton_worker_mode_idle_tick
	.word	ibutton_worker_mode_idle_stop
	.word	100
	.word	ibutton_worker_mode_read_start
	.word	ibutton_worker_mode_read_tick
	.word	ibutton_worker_mode_read_stop
	.word	1000
	.word	ibutton_worker_mode_write_common_start
	.word	ibutton_worker_mode_write_id_tick
	.word	ibutton_worker_mode_write_common_stop
	.word	1000
	.word	ibutton_worker_mode_write_common_start
	.word	ibutton_worker_mode_write_copy_tick
	.word	ibutton_worker_mode_write_common_stop
	.word	1000
	.word	ibutton_worker_mode_emulate_start
	.word	ibutton_worker_mode_emulate_tick
	.word	ibutton_worker_mode_emulate_stop
