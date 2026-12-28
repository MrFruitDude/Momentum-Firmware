@ Main firmware build of applications/services/dolphin/helpers/dolphin_deed.c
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
	.file	"dolphin_deed.c"
	.text
	.section	.text.dolphin_deed_get_weight,"ax",%progbits
	.align	1
	.global	dolphin_deed_get_weight
	.syntax unified
	.thumb
	.thumb_func
	.type	dolphin_deed_get_weight, %function
dolphin_deed_get_weight:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	cmp	r0, #33
	push	{r3, lr}
	bls	.L2
	mov	ip, #2
	.syntax unified
	sukima10:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L2:
	ldr	r3, .L3
	ldrb	r0, [r3, r0, lsl #1]	@ zero_extendqisi2
	pop	{r3, pc}
.L4:
	.align	2
.L3:
	.word	dolphin_deed_weights
	.size	dolphin_deed_get_weight, .-dolphin_deed_get_weight
	.section	.text.dolphin_deed_get_app,"ax",%progbits
	.align	1
	.global	dolphin_deed_get_app
	.syntax unified
	.thumb
	.thumb_func
	.type	dolphin_deed_get_app, %function
dolphin_deed_get_app:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	cmp	r0, #33
	push	{r3, lr}
	bls	.L6
	mov	ip, #2
	.syntax unified
	sukima39:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L6:
	ldr	r3, .L7
	add	r3, r3, r0, lsl #1
	ldrb	r0, [r3, #1]	@ zero_extendqisi2
	pop	{r3, pc}
.L8:
	.align	2
.L7:
	.word	dolphin_deed_weights
	.size	dolphin_deed_get_app, .-dolphin_deed_get_app
	.section	.text.dolphin_deed_get_app_limit,"ax",%progbits
	.align	1
	.global	dolphin_deed_get_app_limit
	.syntax unified
	.thumb
	.thumb_func
	.type	dolphin_deed_get_app_limit, %function
dolphin_deed_get_app_limit:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	cmp	r0, #6
	push	{r3, lr}
	bls	.L10
	mov	ip, #2
	.syntax unified
	sukima70:
	.thumb
	.syntax unified
	bl	__furi_crash_implementation
.L10:
	ldr	r3, .L11
	ldrb	r0, [r3, r0]	@ zero_extendqisi2
	pop	{r3, pc}
.L12:
	.align	2
.L11:
	.word	dolphin_deed_limits
	.size	dolphin_deed_get_app_limit, .-dolphin_deed_get_app_limit
	.section	.rodata.dolphin_deed_limits,"a"
	.type	dolphin_deed_limits, %object
	.size	dolphin_deed_limits, 7
dolphin_deed_limits:
	.ascii	"EEEEEEE"
	.section	.rodata.dolphin_deed_weights,"a"
	.type	dolphin_deed_weights, %object
	.size	dolphin_deed_weights, 68
dolphin_deed_weights:
	.byte	1
	.byte	0
	.byte	3
	.byte	0
	.byte	1
	.byte	0
	.byte	2
	.byte	0
	.byte	2
	.byte	0
	.byte	1
	.byte	0
	.byte	1
	.byte	1
	.byte	3
	.byte	1
	.byte	3
	.byte	1
	.byte	2
	.byte	1
	.byte	2
	.byte	1
	.byte	1
	.byte	2
	.byte	3
	.byte	2
	.byte	3
	.byte	2
	.byte	1
	.byte	2
	.byte	2
	.byte	2
	.byte	2
	.byte	2
	.byte	1
	.byte	2
	.byte	1
	.byte	2
	.byte	1
	.byte	3
	.byte	3
	.byte	3
	.byte	3
	.byte	3
	.byte	1
	.byte	4
	.byte	3
	.byte	4
	.byte	3
	.byte	4
	.byte	2
	.byte	4
	.byte	2
	.byte	4
	.byte	3
	.byte	5
	.byte	3
	.byte	6
	.byte	1
	.byte	6
	.byte	0
	.byte	6
	.byte	0
	.byte	6
	.byte	0
	.byte	6
	.byte	2
	.byte	6
