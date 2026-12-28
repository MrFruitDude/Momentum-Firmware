@ Main firmware build of lib/flipper_application/application_manifest.c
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
	.file	"application_manifest.c"
	.text
	.section	.text.flipper_application_manifest_is_valid,"ax",%progbits
	.align	1
	.global	flipper_application_manifest_is_valid
	.syntax unified
	.thumb
	.thumb_func
	.type	flipper_application_manifest_is_valid, %function
flipper_application_manifest_is_valid:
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
	ldr	r2, [r0]	@ unaligned
	ldr	r3, .L5
	cmp	r2, r3
	bne	.L4
	ldr	r0, [r0, #4]	@ unaligned
	subs	r3, r0, #1
	rsbs	r0, r3, #0
	adcs	r0, r0, r3
.L3:
	pop	{r3, pc}
.L4:
	movs	r0, #0
	b	.L3
.L6:
	.align	2
.L5:
	.word	1380402248
	.size	flipper_application_manifest_is_valid, .-flipper_application_manifest_is_valid
	.section	.text.flipper_application_manifest_is_too_old,"ax",%progbits
	.align	1
	.global	flipper_application_manifest_is_too_old
	.syntax unified
	.thumb
	.thumb_func
	.type	flipper_application_manifest_is_too_old, %function
flipper_application_manifest_is_too_old:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, lr}
	cbnz	r0, .L8
.L10:
	mov	ip, #2
	.syntax unified
	sukima54:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L8:
	cmp	r1, #0
	beq	.L10
	ldrh	r0, [r0, #10]	@ unaligned
	ldrh	r3, [r1]
	cmp	r0, r3
	ite	cc
	movcc	r0, #0
	movcs	r0, #1
	pop	{r3, pc}
	.size	flipper_application_manifest_is_too_old, .-flipper_application_manifest_is_too_old
	.section	.text.flipper_application_manifest_is_too_new,"ax",%progbits
	.align	1
	.global	flipper_application_manifest_is_too_new
	.syntax unified
	.thumb
	.thumb_func
	.type	flipper_application_manifest_is_too_new, %function
flipper_application_manifest_is_too_new:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, lr}
	cbnz	r0, .L12
.L14:
	mov	ip, #2
	.syntax unified
	sukima87:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L12:
	cmp	r1, #0
	beq	.L14
	ldrh	r0, [r0, #10]	@ unaligned
	ldrh	r3, [r1]
	cmp	r0, r3
	ite	hi
	movhi	r0, #0
	movls	r0, #1
	pop	{r3, pc}
	.size	flipper_application_manifest_is_too_new, .-flipper_application_manifest_is_too_new
	.section	.text.flipper_application_manifest_is_target_compatible,"ax",%progbits
	.align	1
	.global	flipper_application_manifest_is_target_compatible
	.syntax unified
	.thumb
	.thumb_func
	.type	flipper_application_manifest_is_target_compatible, %function
flipper_application_manifest_is_target_compatible:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	mov	r4, r0
	cbnz	r0, .L16
	mov	ip, #2
	.syntax unified
	sukima120:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L16:
	bl	furi_hal_version_get_firmware_version
	bl	version_get_target
	ldrh	r3, [r4, #12]	@ unaligned
	subs	r3, r3, r0
	rsbs	r0, r3, #0
	adcs	r0, r0, r3
	pop	{r4, pc}
	.size	flipper_application_manifest_is_target_compatible, .-flipper_application_manifest_is_target_compatible
