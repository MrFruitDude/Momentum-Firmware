@ Main firmware build of lib/subghz/blocks/custom_btn.c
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
	.file	"custom_btn.c"
	.text
	.section	.text.subghz_custom_btn_set,"ax",%progbits
	.align	1
	.global	subghz_custom_btn_set
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_custom_btn_set, %function
subghz_custom_btn_set:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	ldr	r2, .L4
	ldrb	r2, [r2]	@ zero_extendqisi2
	cmp	r2, r0
	ldr	r2, .L4+4
	mov	r3, r0
	itte	cc
	movcc	r3, #0
	movcc	r0, r3
	movcs	r0, #1
	strb	r3, [r2]
	bx	lr
.L5:
	.align	2
.L4:
	.word	custom_btn_max_btns
	.word	custom_btn_id
	.size	subghz_custom_btn_set, .-subghz_custom_btn_set
	.section	.text.subghz_custom_btn_get,"ax",%progbits
	.align	1
	.global	subghz_custom_btn_get
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_custom_btn_get, %function
subghz_custom_btn_get:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	ldr	r3, .L7
	ldrb	r0, [r3]	@ zero_extendqisi2
	bx	lr
.L8:
	.align	2
.L7:
	.word	custom_btn_id
	.size	subghz_custom_btn_get, .-subghz_custom_btn_get
	.section	.text.subghz_custom_btn_set_original,"ax",%progbits
	.align	1
	.global	subghz_custom_btn_set_original
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_custom_btn_set_original, %function
subghz_custom_btn_set_original:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	ldr	r3, .L10
	strb	r0, [r3]
	bx	lr
.L11:
	.align	2
.L10:
	.word	custom_btn_original
	.size	subghz_custom_btn_set_original, .-subghz_custom_btn_set_original
	.section	.text.subghz_custom_btn_get_original,"ax",%progbits
	.align	1
	.global	subghz_custom_btn_get_original
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_custom_btn_get_original, %function
subghz_custom_btn_get_original:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	ldr	r3, .L13
	ldrb	r0, [r3]	@ zero_extendqisi2
	bx	lr
.L14:
	.align	2
.L13:
	.word	custom_btn_original
	.size	subghz_custom_btn_get_original, .-subghz_custom_btn_get_original
	.section	.text.subghz_custom_btn_set_max,"ax",%progbits
	.align	1
	.global	subghz_custom_btn_set_max
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_custom_btn_set_max, %function
subghz_custom_btn_set_max:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	ldr	r3, .L16
	strb	r0, [r3]
	bx	lr
.L17:
	.align	2
.L16:
	.word	custom_btn_max_btns
	.size	subghz_custom_btn_set_max, .-subghz_custom_btn_set_max
	.section	.text.subghz_custom_btns_reset,"ax",%progbits
	.align	1
	.global	subghz_custom_btns_reset
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_custom_btns_reset, %function
subghz_custom_btns_reset:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	ldr	r2, .L19
	movs	r3, #0
	strb	r3, [r2]
	ldr	r2, .L19+4
	strb	r3, [r2]
	ldr	r2, .L19+8
	strb	r3, [r2]
	ldr	r2, .L19+12
	strb	r3, [r2]
	bx	lr
.L20:
	.align	2
.L19:
	.word	custom_btn_original
	.word	custom_btn_max_btns
	.word	controller_programming_mode
	.word	custom_btn_id
	.size	subghz_custom_btns_reset, .-subghz_custom_btns_reset
	.section	.text.subghz_custom_btn_is_allowed,"ax",%progbits
	.align	1
	.global	subghz_custom_btn_is_allowed
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_custom_btn_is_allowed, %function
subghz_custom_btn_is_allowed:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	ldr	r3, .L22
	ldrb	r0, [r3]	@ zero_extendqisi2
	subs	r0, r0, #0
	it	ne
	movne	r0, #1
	bx	lr
.L23:
	.align	2
.L22:
	.word	custom_btn_max_btns
	.size	subghz_custom_btn_is_allowed, .-subghz_custom_btn_is_allowed
	.section	.text.subghz_custom_btn_set_prog_mode,"ax",%progbits
	.align	1
	.global	subghz_custom_btn_set_prog_mode
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_custom_btn_set_prog_mode, %function
subghz_custom_btn_set_prog_mode:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	ldr	r3, .L25
	strb	r0, [r3]
	bx	lr
.L26:
	.align	2
.L25:
	.word	controller_programming_mode
	.size	subghz_custom_btn_set_prog_mode, .-subghz_custom_btn_set_prog_mode
	.section	.text.subghz_custom_btn_get_prog_mode,"ax",%progbits
	.align	1
	.global	subghz_custom_btn_get_prog_mode
	.syntax unified
	.thumb
	.thumb_func
	.type	subghz_custom_btn_get_prog_mode, %function
subghz_custom_btn_get_prog_mode:
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	ldr	r3, .L28
	ldrb	r0, [r3]	@ zero_extendqisi2
	bx	lr
.L29:
	.align	2
.L28:
	.word	controller_programming_mode
	.size	subghz_custom_btn_get_prog_mode, .-subghz_custom_btn_get_prog_mode
	.section	.bss.controller_programming_mode,"aw",%nobits
	.type	controller_programming_mode, %object
	.size	controller_programming_mode, 1
controller_programming_mode:
	.space	1
	.section	.bss.custom_btn_max_btns,"aw",%nobits
	.type	custom_btn_max_btns, %object
	.size	custom_btn_max_btns, 1
custom_btn_max_btns:
	.space	1
	.section	.bss.custom_btn_original,"aw",%nobits
	.type	custom_btn_original, %object
	.size	custom_btn_original, 1
custom_btn_original:
	.space	1
	.section	.bss.custom_btn_id,"aw",%nobits
	.type	custom_btn_id, %object
	.size	custom_btn_id, 1
custom_btn_id:
	.space	1
