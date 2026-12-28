@ Main firmware build of lib/subghz/registry.c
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
	.file	"registry.c"
	.text
	.section	.text.subghz_protocol_registry_count,"ax",%progbits
	.align	1
	.global	subghz_protocol_registry_count
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_registry_count, %function
subghz_protocol_registry_count:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, lr}
	cbnz	r0, .L2
	mov	ip, #2
	.syntax unified
	sukima10:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L2:
	ldr	r0, [r0, #4]
	pop	{r3, pc}
	.size	subghz_protocol_registry_count, .-subghz_protocol_registry_count
	.section	.text.subghz_protocol_registry_get_by_name,"ax",%progbits
	.align	1
	.global	subghz_protocol_registry_get_by_name
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_registry_get_by_name, %function
subghz_protocol_registry_get_by_name:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, r6, r7, lr}
	mov	r7, r1
	mov	r4, r0
	cbnz	r0, .L7
	mov	ip, #2
	.syntax unified
	sukima33:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L6:
	ldr	r3, [r4]
	ldr	r6, [r3, r5, lsl #2]
	mov	r0, r7
	ldr	r1, [r6]
	bl	strcmp
	cbz	r0, .L3
	adds	r5, r5, #1
.L4:
	mov	r0, r4
	bl	subghz_protocol_registry_count
	cmp	r0, r5
	bhi	.L6
	movs	r6, #0
.L3:
	mov	r0, r6
	pop	{r3, r4, r5, r6, r7, pc}
.L7:
	movs	r5, #0
	b	.L4
	.size	subghz_protocol_registry_get_by_name, .-subghz_protocol_registry_get_by_name
	.section	.text.subghz_protocol_registry_get_by_index,"ax",%progbits
	.align	1
	.global	subghz_protocol_registry_get_by_index
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_protocol_registry_get_by_index, %function
subghz_protocol_registry_get_by_index:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, r4, r5, lr}
	mov	r4, r1
	mov	r5, r0
	cbnz	r0, .L12
	mov	ip, #2
	.syntax unified
	sukima81:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L12:
	bl	subghz_protocol_registry_count
	cmp	r0, r4
	itet	hi
	ldrhi	r3, [r5]
	movls	r0, #0
	ldrhi	r0, [r3, r4, lsl #2]
	pop	{r3, r4, r5, pc}
	.size	subghz_protocol_registry_get_by_index, .-subghz_protocol_registry_get_by_index
