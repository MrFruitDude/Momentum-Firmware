@ Main firmware build of lib/ibutton/ibutton_key.c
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
	.file	"ibutton_key.c"
	.text
	.section	.text.ibutton_key_alloc,"ax",%progbits
	.align	1
	.global	ibutton_key_alloc
	.syntax unified
	.thumb
	.thumb_func
	.type	ibutton_key_alloc, %function
ibutton_key_alloc:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, lr}
	mov	r5, r0
	movs	r0, #12
	bl	malloc
	mov	r3, #-1
	mov	r4, r0
	str	r3, [r0]
	mov	r0, r5
	bl	malloc
	strd	r0, r5, [r4, #4]
	mov	r0, r4
	pop	{r3, r4, r5, pc}
	.size	ibutton_key_alloc, .-ibutton_key_alloc
	.section	.text.ibutton_key_free,"ax",%progbits
	.align	1
	.global	ibutton_key_free
	.syntax unified
	.thumb
	.thumb_func
	.type	ibutton_key_free, %function
ibutton_key_free:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	mov	r4, r0
	cbnz	r0, .L3
	mov	ip, #2
	.syntax unified
	sukima32:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L3:
	ldr	r0, [r0, #4]
	bl	free
	mov	r0, r4
	pop	{r4, lr}
	b	free
	.size	ibutton_key_free, .-ibutton_key_free
	.section	.text.ibutton_key_reset,"ax",%progbits
	.align	1
	.global	ibutton_key_reset
	.syntax unified
	.thumb
	.thumb_func
	.type	ibutton_key_reset, %function
ibutton_key_reset:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, lr}
	cbnz	r0, .L5
	mov	ip, #2
	.syntax unified
	sukima54:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L5:
	mov	r3, #-1
	str	r3, [r0]
	ldr	r2, [r0, #8]
	ldr	r0, [r0, #4]
	pop	{r3, lr}
	movs	r1, #0
	b	memset
	.size	ibutton_key_reset, .-ibutton_key_reset
	.section	.text.ibutton_key_get_protocol_id,"ax",%progbits
	.align	1
	.global	ibutton_key_get_protocol_id
	.syntax unified
	.thumb
	.thumb_func
	.type	ibutton_key_get_protocol_id, %function
ibutton_key_get_protocol_id:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, lr}
	cbnz	r0, .L7
	mov	ip, #2
	.syntax unified
	sukima80:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L7:
	ldr	r0, [r0]
	pop	{r3, pc}
	.size	ibutton_key_get_protocol_id, .-ibutton_key_get_protocol_id
	.section	.text.ibutton_key_set_protocol_id,"ax",%progbits
	.align	1
	.global	ibutton_key_set_protocol_id
	.syntax unified
	.thumb
	.thumb_func
	.type	ibutton_key_set_protocol_id, %function
ibutton_key_set_protocol_id:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, lr}
	cbnz	r0, .L9
	mov	ip, #2
	.syntax unified
	sukima101:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L9:
	str	r1, [r0]
	pop	{r3, pc}
	.size	ibutton_key_set_protocol_id, .-ibutton_key_set_protocol_id
	.section	.text.ibutton_key_get_protocol_data,"ax",%progbits
	.align	1
	.global	ibutton_key_get_protocol_data
	.syntax unified
	.thumb
	.thumb_func
	.type	ibutton_key_get_protocol_data, %function
ibutton_key_get_protocol_data:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	ldr	r0, [r0, #4]
	bx	lr
	.size	ibutton_key_get_protocol_data, .-ibutton_key_get_protocol_data
	.section	.text.ibutton_key_get_protocol_data_size,"ax",%progbits
	.align	1
	.global	ibutton_key_get_protocol_data_size
	.syntax unified
	.thumb
	.thumb_func
	.type	ibutton_key_get_protocol_data_size, %function
ibutton_key_get_protocol_data_size:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	ldr	r0, [r0, #8]
	bx	lr
	.size	ibutton_key_get_protocol_data_size, .-ibutton_key_get_protocol_data_size
