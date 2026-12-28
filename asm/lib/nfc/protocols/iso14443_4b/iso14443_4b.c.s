@ Main firmware build of lib/nfc/protocols/iso14443_4b/iso14443_4b.c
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
	.file	"iso14443_4b.c"
	.text
	.section	.text.iso14443_4b_verify,"ax",%progbits
	.align	1
	.global	iso14443_4b_verify
	.syntax unified
	.thumb
	.thumb_func
	.type	iso14443_4b_verify, %function
iso14443_4b_verify:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	movs	r0, #0
	bx	lr
	.size	iso14443_4b_verify, .-iso14443_4b_verify
	.section	.rodata.iso14443_4b_get_device_name.str1.1,"aMS",%progbits,1
.LC0:
	.ascii	"ISO14443-4B (Unknown)\000"
	.section	.text.iso14443_4b_get_device_name,"ax",%progbits
	.align	1
	.global	iso14443_4b_get_device_name
	.syntax unified
	.thumb
	.thumb_func
	.type	iso14443_4b_get_device_name, %function
iso14443_4b_get_device_name:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	ldr	r0, .L3
	bx	lr
.L4:
	.align	2
.L3:
	.word	.LC0
	.size	iso14443_4b_get_device_name, .-iso14443_4b_get_device_name
	.section	.text.iso14443_4b_alloc,"ax",%progbits
	.align	1
	.global	iso14443_4b_alloc
	.syntax unified
	.thumb
	.thumb_func
	.type	iso14443_4b_alloc, %function
iso14443_4b_alloc:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	movs	r0, #4
	bl	malloc
	mov	r4, r0
	bl	iso14443_3b_alloc
	str	r0, [r4]
	mov	r0, r4
	pop	{r4, pc}
	.size	iso14443_4b_alloc, .-iso14443_4b_alloc
	.section	.text.iso14443_4b_get_base_data.part.0,"ax",%progbits
	.align	1
	.syntax unified
	.thumb
	.thumb_func
	.type	iso14443_4b_get_base_data.part.0, %function
iso14443_4b_get_base_data.part.0:
	@ Volatile: function does not return.
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, lr}
	mov	ip, #2
	.syntax unified
	sukima52:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
	.size	iso14443_4b_get_base_data.part.0, .-iso14443_4b_get_base_data.part.0
	.thumb_set iso14443_4b_set_uid.part.0,iso14443_4b_get_base_data.part.0
	.thumb_set iso14443_4b_get_uid.part.0,iso14443_4b_get_base_data.part.0
	.thumb_set iso14443_4b_is_equal.part.0,iso14443_4b_get_base_data.part.0
	.thumb_set iso14443_4b_save.part.0,iso14443_4b_get_base_data.part.0
	.thumb_set iso14443_4b_load.part.0,iso14443_4b_get_base_data.part.0
	.thumb_set iso14443_4b_copy.part.0,iso14443_4b_get_base_data.part.0
	.thumb_set iso14443_4b_reset.part.0,iso14443_4b_get_base_data.part.0
	.thumb_set iso14443_4b_free.part.0,iso14443_4b_get_base_data.part.0
	.section	.text.iso14443_4b_get_base_data,"ax",%progbits
	.align	1
	.global	iso14443_4b_get_base_data
	.syntax unified
	.thumb
	.thumb_func
	.type	iso14443_4b_get_base_data, %function
iso14443_4b_get_base_data:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, lr}
	cbnz	r0, .L8
	bl	iso14443_4b_get_base_data.part.0
.L8:
	ldr	r0, [r0]
	pop	{r3, pc}
	.size	iso14443_4b_get_base_data, .-iso14443_4b_get_base_data
	.section	.text.iso14443_4b_free,"ax",%progbits
	.align	1
	.global	iso14443_4b_free
	.syntax unified
	.thumb
	.thumb_func
	.type	iso14443_4b_free, %function
iso14443_4b_free:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	mov	r4, r0
	cbnz	r0, .L10
	bl	iso14443_4b_free.part.0
.L10:
	ldr	r0, [r0]
	bl	iso14443_3b_free
	mov	r0, r4
	pop	{r4, lr}
	b	free
	.size	iso14443_4b_free, .-iso14443_4b_free
	.section	.text.iso14443_4b_reset,"ax",%progbits
	.align	1
	.global	iso14443_4b_reset
	.syntax unified
	.thumb
	.thumb_func
	.type	iso14443_4b_reset, %function
iso14443_4b_reset:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, lr}
	cbnz	r0, .L12
	bl	iso14443_4b_reset.part.0
.L12:
	pop	{r3, lr}
	ldr	r0, [r0]
	b	iso14443_3b_reset
	.size	iso14443_4b_reset, .-iso14443_4b_reset
	.section	.text.iso14443_4b_copy,"ax",%progbits
	.align	1
	.global	iso14443_4b_copy
	.syntax unified
	.thumb
	.thumb_func
	.type	iso14443_4b_copy, %function
iso14443_4b_copy:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, lr}
	cbnz	r0, .L14
	mov	ip, #2
	.syntax unified
	sukima123:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L14:
	cbnz	r1, .L15
	bl	iso14443_4b_copy.part.0
.L15:
	pop	{r3, lr}
	ldr	r1, [r1]
	ldr	r0, [r0]
	b	iso14443_3b_copy
	.size	iso14443_4b_copy, .-iso14443_4b_copy
	.section	.text.iso14443_4b_load,"ax",%progbits
	.align	1
	.global	iso14443_4b_load
	.syntax unified
	.thumb
	.thumb_func
	.type	iso14443_4b_load, %function
iso14443_4b_load:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, lr}
	cbnz	r0, .L17
	mov	ip, #2
	.syntax unified
	sukima151:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L17:
	cbnz	r1, .L18
	bl	iso14443_4b_load.part.0
.L18:
	pop	{r3, lr}
	ldr	r0, [r0]
	b	iso14443_3b_load
	.size	iso14443_4b_load, .-iso14443_4b_load
	.section	.text.iso14443_4b_save,"ax",%progbits
	.align	1
	.global	iso14443_4b_save
	.syntax unified
	.thumb
	.thumb_func
	.type	iso14443_4b_save, %function
iso14443_4b_save:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, lr}
	cbnz	r0, .L20
	mov	ip, #2
	.syntax unified
	sukima178:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L20:
	cbnz	r1, .L21
	bl	iso14443_4b_save.part.0
.L21:
	pop	{r3, lr}
	ldr	r0, [r0]
	b	iso14443_3b_save
	.size	iso14443_4b_save, .-iso14443_4b_save
	.section	.text.iso14443_4b_is_equal,"ax",%progbits
	.align	1
	.global	iso14443_4b_is_equal
	.syntax unified
	.thumb
	.thumb_func
	.type	iso14443_4b_is_equal, %function
iso14443_4b_is_equal:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, lr}
	cbnz	r0, .L23
	mov	ip, #2
	.syntax unified
	sukima205:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L23:
	cbnz	r1, .L24
	bl	iso14443_4b_is_equal.part.0
.L24:
	pop	{r3, lr}
	ldr	r1, [r1]
	ldr	r0, [r0]
	b	iso14443_3b_is_equal
	.size	iso14443_4b_is_equal, .-iso14443_4b_is_equal
	.section	.text.iso14443_4b_get_uid,"ax",%progbits
	.align	1
	.global	iso14443_4b_get_uid
	.syntax unified
	.thumb
	.thumb_func
	.type	iso14443_4b_get_uid, %function
iso14443_4b_get_uid:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, lr}
	cbnz	r0, .L26
	mov	ip, #2
	.syntax unified
	sukima233:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L26:
	cbnz	r1, .L27
	bl	iso14443_4b_get_uid.part.0
.L27:
	pop	{r3, lr}
	ldr	r0, [r0]
	b	iso14443_3b_get_uid
	.size	iso14443_4b_get_uid, .-iso14443_4b_get_uid
	.section	.text.iso14443_4b_set_uid,"ax",%progbits
	.align	1
	.global	iso14443_4b_set_uid
	.syntax unified
	.thumb
	.thumb_func
	.type	iso14443_4b_set_uid, %function
iso14443_4b_set_uid:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, lr}
	cbnz	r0, .L29
	mov	ip, #2
	.syntax unified
	sukima260:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L29:
	cbnz	r1, .L30
	bl	iso14443_4b_set_uid.part.0
.L30:
	pop	{r3, lr}
	ldr	r0, [r0]
	b	iso14443_3b_set_uid
	.size	iso14443_4b_set_uid, .-iso14443_4b_set_uid
	.global	nfc_device_iso14443_4b
	.section	.rodata.str1.1,"aMS",%progbits,1
.LC1:
	.ascii	"ISO14443-4B\000"
	.section	.rodata.nfc_device_iso14443_4b,"a"
	.align	2
	.type	nfc_device_iso14443_4b, %object
	.size	nfc_device_iso14443_4b, 52
nfc_device_iso14443_4b:
	.word	.LC1
	.word	iso14443_4b_alloc
	.word	iso14443_4b_free
	.word	iso14443_4b_reset
	.word	iso14443_4b_copy
	.word	iso14443_4b_verify
	.word	iso14443_4b_load
	.word	iso14443_4b_save
	.word	iso14443_4b_is_equal
	.word	iso14443_4b_get_device_name
	.word	iso14443_4b_get_uid
	.word	iso14443_4b_set_uid
	.word	iso14443_4b_get_base_data
