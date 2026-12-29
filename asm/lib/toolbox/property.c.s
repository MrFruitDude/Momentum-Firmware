@ Main firmware build of lib/toolbox/property.c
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
	.file	"property.c"
	.text
	.section	.text.property_value_out,"ax",%progbits
	.align	1
	.global	property_value_out
	.syntax unified
	.thumb
	.thumb_func
	.type	property_value_out, %function
property_value_out:
	@ args = 4, pretend = 8, frame = 8
	@ frame_needed = 0, uses_anonymous_args = 1
	push	{r2, r3}
	push	{r0, r1, r4, r5, r6, r7, r8, lr}
	ldr	r7, [sp, #32]
	mov	r5, r1
	mov	r4, r0
	cbnz	r0, .L2
	mov	ip, #2
	.syntax unified
	sukima14:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L2:
	ldr	r0, [r0]
	bl	furi_string_reset
	add	r3, sp, #36
	str	r3, [sp, #4]
	movs	r6, #0
	add	r8, r7, #-1
.L3:
	cmp	r6, r7
	bne	.L5
	cbz	r5, .L6
	mov	r1, r5
	ldr	r2, [sp, #4]
	ldr	r0, [r4, #4]
	bl	furi_string_vprintf
	ldr	r0, [r4, #4]
	bl	furi_string_get_cstr
	mov	r5, r0
.L7:
	ldr	r0, [r4]
	ldr	r6, [r4, #8]
	bl	furi_string_get_cstr
	ldr	r3, [r4, #16]
	ldrb	r2, [r4, #13]	@ zero_extendqisi2
	mov	r1, r5
	blx	r6
	add	sp, sp, #8
	@ sp needed
	pop	{r4, r5, r6, r7, r8, lr}
	add	sp, sp, #8
	bx	lr
.L5:
	ldr	r3, [sp, #4]
	ldr	r0, [r4]
	ldr	r1, [r3]
	adds	r2, r3, #4
	str	r2, [sp, #4]
	bl	furi_string_cat_str
	cmp	r8, r6
	bls	.L4
	ldrb	r1, [r4, #12]	@ zero_extendqisi2
	ldr	r0, [r4]
	bl	furi_string_push_back
.L4:
	adds	r6, r6, #1
	b	.L3
.L6:
	ldr	r3, [sp, #4]
	ldr	r5, [r3]
	b	.L7
	.size	property_value_out, .-property_value_out
