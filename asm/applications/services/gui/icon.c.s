@ Main firmware build of applications/services/gui/icon.c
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
	.file	"icon.c"
	.text
	.section	.text.icon_get_width,"ax",%progbits
	.align	1
	.global	icon_get_width
	.syntax unified
	.thumb
	.thumb_func
	.type	icon_get_width, %function
icon_get_width:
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
	ldrh	r0, [r0]
	pop	{r3, pc}
	.size	icon_get_width, .-icon_get_width
	.section	.text.icon_get_height,"ax",%progbits
	.align	1
	.global	icon_get_height
	.syntax unified
	.thumb
	.thumb_func
	.type	icon_get_height, %function
icon_get_height:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, lr}
	cbnz	r0, .L4
	mov	ip, #2
	.syntax unified
	sukima32:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L4:
	ldrh	r0, [r0, #2]
	pop	{r3, pc}
	.size	icon_get_height, .-icon_get_height
	.section	.text.icon_get_frame_count,"ax",%progbits
	.align	1
	.global	icon_get_frame_count
	.syntax unified
	.thumb
	.thumb_func
	.type	icon_get_frame_count, %function
icon_get_frame_count:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	ldrb	r0, [r0, #4]	@ zero_extendqisi2
	bx	lr
	.size	icon_get_frame_count, .-icon_get_frame_count
	.section	.text.icon_get_frame_data,"ax",%progbits
	.align	1
	.global	icon_get_frame_data
	.syntax unified
	.thumb
	.thumb_func
	.type	icon_get_frame_data, %function
icon_get_frame_data:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, lr}
	ldrb	r3, [r0, #4]	@ zero_extendqisi2
	cmp	r3, r1
	bhi	.L7
	mov	ip, #2
	.syntax unified
	sukima67:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L7:
	ldr	r3, [r0, #8]
	ldr	r0, [r3, r1, lsl #2]
	pop	{r3, pc}
	.size	icon_get_frame_data, .-icon_get_frame_data
	.section	.text.icon_get_data,"ax",%progbits
	.align	1
	.global	icon_get_data
	.syntax unified
	.thumb
	.thumb_func
	.type	icon_get_data, %function
icon_get_data:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r3, lr}
	cbnz	r0, .L9
	mov	ip, #2
	.syntax unified
	sukima90:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L9:
	pop	{r3, lr}
	movs	r1, #0
	b	icon_get_frame_data
	.size	icon_get_data, .-icon_get_data
